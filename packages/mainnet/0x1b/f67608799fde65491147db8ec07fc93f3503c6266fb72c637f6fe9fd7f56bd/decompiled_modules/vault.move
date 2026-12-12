module 0x1bf67608799fde65491147db8ec07fc93f3503c6266fb72c637f6fe9fd7f56bd::vault {
    struct InsuranceVault has key {
        id: 0x2::object::UID,
        reserve: 0x2::balance::Balance<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>,
        total_deposited: u64,
        total_withdrawn: u64,
    }

    struct VaultShare has store, key {
        id: 0x2::object::UID,
        owner: address,
        balance: u64,
        exited: bool,
    }

    struct DepositEvent has copy, drop {
        user: address,
        amount: u64,
    }

    struct ExitEvent has copy, drop {
        user: address,
        withdrawn: u64,
        remaining: u64,
        withdraw_bps: u64,
        earn_bps: u64,
    }

    struct EntryInsuranceValue has copy, drop, store {
        dummy_field: bool,
    }

    public fun default_price_e6() : u64 {
        1000000
    }

    public fun deposit(arg0: &mut InsuranceVault, arg1: 0x2::coin::Coin<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>, arg2: &mut 0x2::tx_context::TxContext) : VaultShare {
        let v0 = 0x2::coin::value<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>(&arg1);
        assert!(v0 > 0, 2);
        0x2::balance::join<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>(&mut arg0.reserve, 0x2::coin::into_balance<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>(arg1));
        arg0.total_deposited = arg0.total_deposited + v0;
        let v1 = DepositEvent{
            user   : 0x2::tx_context::sender(arg2),
            amount : v0,
        };
        0x2::event::emit<DepositEvent>(v1);
        VaultShare{
            id      : 0x2::object::new(arg2),
            owner   : 0x2::tx_context::sender(arg2),
            balance : v0,
            exited  : false,
        }
    }

    public(friend) fun deposit_position(arg0: &mut InsuranceVault, arg1: 0x2::coin::Coin<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : VaultShare {
        assert!(arg2 > 0, 2);
        let v0 = deposit(arg0, arg1, arg3);
        let v1 = EntryInsuranceValue{dummy_field: false};
        0x2::dynamic_field::add<EntryInsuranceValue, u128>(&mut v0.id, v1, (v0.balance as u128) * (arg2 as u128));
        v0
    }

    public(friend) fun deposit_swap_income<T0>(arg0: &mut InsuranceVault, arg1: 0x2::balance::Balance<T0>) {
        if (!0x2::dynamic_field::exists_<0x1::type_name::TypeName>(&arg0.id, 0x1::type_name::with_defining_ids<T0>())) {
            0x2::dynamic_field::add<0x1::type_name::TypeName, 0x2::balance::Balance<T0>>(&mut arg0.id, 0x1::type_name::with_defining_ids<T0>(), 0x2::balance::zero<T0>());
        };
        0x2::balance::join<T0>(0x2::dynamic_field::borrow_mut<0x1::type_name::TypeName, 0x2::balance::Balance<T0>>(&mut arg0.id, 0x1::type_name::with_defining_ids<T0>()), arg1);
    }

    public fun earn_full_withdraw_bps() : u64 {
        5000
    }

    public(friend) fun exit(arg0: &mut InsuranceVault, arg1: &mut VaultShare, arg2: u64, arg3: u64, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN> {
        exit_at(arg0, arg1, arg2, arg3, 1000000, arg5)
    }

    public(friend) fun exit_at(arg0: &mut InsuranceVault, arg1: &mut VaultShare, arg2: u64, arg3: u64, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN> {
        settle_exit(arg0, arg1, arg2, arg3, arg4, arg5)
    }

    public(friend) fun exit_usd(arg0: &mut InsuranceVault, arg1: &mut VaultShare, arg2: u64, arg3: u64, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN> {
        assert!(arg1.owner == 0x2::tx_context::sender(arg5), 3);
        assert!(!arg1.exited, 4);
        let (v0, v1, _) = preview_exit_usd(arg1, arg2, arg3, arg4);
        finish_exit(arg0, arg1, v0, v1, arg5)
    }

    fun finish_exit(arg0: &mut InsuranceVault, arg1: &mut VaultShare, arg2: u64, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN> {
        assert!(0x2::balance::value<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>(&arg0.reserve) >= arg2, 1);
        arg1.balance = 0;
        arg1.exited = true;
        arg0.total_withdrawn = arg0.total_withdrawn + arg2;
        let v0 = ExitEvent{
            user         : 0x2::tx_context::sender(arg4),
            withdrawn    : arg2,
            remaining    : arg3,
            withdraw_bps : 0,
            earn_bps     : 0,
        };
        0x2::event::emit<ExitEvent>(v0);
        if (arg2 == 0) {
            0x2::coin::zero<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>(arg4)
        } else {
            0x2::coin::from_balance<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>(0x2::balance::split<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>(&mut arg0.reserve, arg2), arg4)
        }
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = InsuranceVault{
            id              : 0x2::object::new(arg0),
            reserve         : 0x2::balance::zero<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>(),
            total_deposited : 0,
            total_withdrawn : 0,
        };
        0x2::transfer::share_object<InsuranceVault>(v0);
    }

    public fun inject_fee(arg0: &mut InsuranceVault, arg1: 0x2::coin::Coin<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>) {
        let v0 = 0x2::coin::value<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>(&arg1);
        if (v0 == 0) {
            0x2::coin::destroy_zero<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>(arg1);
            return
        };
        0x2::balance::join<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>(&mut arg0.reserve, 0x2::coin::into_balance<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>(arg1));
        arg0.total_deposited = arg0.total_deposited + v0;
    }

    public fun is_exited(arg0: &VaultShare) : bool {
        arg0.exited
    }

    fun mul_div(arg0: u64, arg1: u64, arg2: u64) : u64 {
        (((arg0 as u128) * (arg1 as u128) / (arg2 as u128)) as u64)
    }

    public fun preview_exit(arg0: &VaultShare, arg1: u64, arg2: u64, arg3: u64) : (u64, u64, u64) {
        preview_exit_at(arg0, arg1, arg2, 1000000)
    }

    public fun preview_exit_at(arg0: &VaultShare, arg1: u64, arg2: u64, arg3: u64) : (u64, u64, u64) {
        if (arg0.exited) {
            return (0, 0, 0)
        };
        let v0 = principal_refund_coins(arg0.balance, arg1, arg2, arg3);
        (v0, arg0.balance - v0, 0)
    }

    public fun preview_exit_usd(arg0: &VaultShare, arg1: u64, arg2: u64, arg3: u64) : (u64, u64, u64) {
        if (arg0.exited) {
            return (0, 0, 0)
        };
        let v0 = refund_coins_usd(arg0.balance, arg1, arg2, arg3);
        (v0, arg0.balance - v0, 0)
    }

    public(friend) fun preview_personal_exit(arg0: &VaultShare, arg1: u64, arg2: u64, arg3: u64, arg4: u64) : (u64, u64, u64) {
        if (arg0.exited) {
            return (0, 0, 0)
        };
        assert!(arg4 > 0, 2);
        let v0 = EntryInsuranceValue{dummy_field: false};
        assert!(0x2::dynamic_field::exists_<EntryInsuranceValue>(&arg0.id, v0), 5);
        let v1 = EntryInsuranceValue{dummy_field: false};
        let v2 = (arg1 as u128) * (1000000 as u128);
        let v3 = (0x1::u128::min(0x1::u128::min(*0x2::dynamic_field::borrow<EntryInsuranceValue, u128>(&arg0.id, v1), v2 - 0x1::u128::min(v2, (arg2 as u128) * (1000000 as u128) + (arg3 as u128))) / (arg4 as u128), (arg0.balance as u128)) as u64);
        (v3, arg0.balance - v3, 0)
    }

    public fun principal_refund_coins(arg0: u64, arg1: u64, arg2: u64, arg3: u64) : u64 {
        refund_coins_usd(arg0, usd_of(arg1, arg3), usd_of(arg2, arg3), arg3)
    }

    public fun refund_coins_usd(arg0: u64, arg1: u64, arg2: u64, arg3: u64) : u64 {
        let v0 = if (arg2 >= arg1) {
            0
        } else {
            arg1 - arg2
        };
        if (v0 == 0 || arg0 == 0) {
            return 0
        };
        if (usd_of(arg0, arg3) <= v0) {
            arg0
        } else {
            let v2 = tokens_of(v0, arg3);
            if (v2 > arg0) {
                arg0
            } else {
                v2
            }
        }
    }

    fun settle_exit(arg0: &mut InsuranceVault, arg1: &mut VaultShare, arg2: u64, arg3: u64, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN> {
        assert!(arg1.owner == 0x2::tx_context::sender(arg5), 3);
        assert!(!arg1.exited, 4);
        let (v0, v1, _) = preview_exit_at(arg1, arg2, arg3, arg4);
        finish_exit(arg0, arg1, v0, v1, arg5)
    }

    public(friend) fun settle_personal_exit(arg0: &mut InsuranceVault, arg1: &mut VaultShare, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN> {
        assert!(arg1.owner == 0x2::tx_context::sender(arg6), 3);
        assert!(!arg1.exited, 4);
        let (v0, v1, _) = preview_personal_exit(arg1, arg2, arg3, arg4, arg5);
        finish_exit(arg0, arg1, v0, v1, arg6)
    }

    public fun share_balance(arg0: &VaultShare) : u64 {
        arg0.balance
    }

    public fun swap_income<T0>(arg0: &InsuranceVault) : u64 {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        if (!0x2::dynamic_field::exists_<0x1::type_name::TypeName>(&arg0.id, v0)) {
            return 0
        };
        0x2::balance::value<T0>(0x2::dynamic_field::borrow<0x1::type_name::TypeName, 0x2::balance::Balance<T0>>(&arg0.id, v0))
    }

    public fun tokens_of(arg0: u64, arg1: u64) : u64 {
        if (arg1 == 0) {
            0
        } else {
            mul_div(arg0, 1000000, arg1)
        }
    }

    public fun top_up(arg0: &mut InsuranceVault, arg1: &mut VaultShare, arg2: 0x2::coin::Coin<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(arg1.owner == 0x2::tx_context::sender(arg3), 3);
        assert!(!arg1.exited, 4);
        let v0 = 0x2::coin::value<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>(&arg2);
        assert!(v0 > 0, 2);
        0x2::balance::join<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>(&mut arg0.reserve, 0x2::coin::into_balance<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>(arg2));
        arg0.total_deposited = arg0.total_deposited + v0;
        arg1.balance = arg1.balance + v0;
    }

    public fun usd_of(arg0: u64, arg1: u64) : u64 {
        if (arg1 == 0) {
            0
        } else {
            mul_div(arg0, arg1, 1000000)
        }
    }

    public fun vault_balance(arg0: &InsuranceVault) : u64 {
        0x2::balance::value<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>(&arg0.reserve)
    }

    public fun withdraw_bps(arg0: u64, arg1: u64, arg2: u64) : u64 {
        if (arg0 == 0) {
            return 10000
        };
        let v0 = (arg1 as u128) * (10000 as u128) / (arg0 as u128);
        if (v0 < (arg2 as u128)) {
            10000
        } else if (v0 >= (10000 as u128)) {
            0
        } else {
            10000 - (v0 as u64)
        }
    }

    // decompiled from Move bytecode v7
}

