module 0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::vault {
    struct InsuranceVault has key {
        id: 0x2::object::UID,
        reserve: 0x2::balance::Balance<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>,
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

    public fun deposit(arg0: &mut InsuranceVault, arg1: 0x2::coin::Coin<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>, arg2: &mut 0x2::tx_context::TxContext) : VaultShare {
        let v0 = 0x2::coin::value<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&arg1);
        assert!(v0 > 0, 2);
        0x2::balance::join<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&mut arg0.reserve, 0x2::coin::into_balance<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(arg1));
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

    public fun earn_full_withdraw_bps() : u64 {
        5000
    }

    public(friend) fun exit(arg0: &mut InsuranceVault, arg1: &mut VaultShare, arg2: u64, arg3: u64, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN> {
        assert!(arg1.owner == 0x2::tx_context::sender(arg5), 3);
        assert!(!arg1.exited, 4);
        let (v0, v1, v2) = preview_exit(arg1, arg2, arg3, arg4);
        let v3 = if (arg2 == 0) {
            0
        } else {
            (((arg3 as u128) * (10000 as u128) / (arg2 as u128)) as u64)
        };
        if (v0 == 0) {
            arg1.exited = true;
            let v4 = ExitEvent{
                user         : 0x2::tx_context::sender(arg5),
                withdrawn    : 0,
                remaining    : v1,
                withdraw_bps : v2,
                earn_bps     : v3,
            };
            0x2::event::emit<ExitEvent>(v4);
            return 0x2::coin::zero<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(arg5)
        };
        assert!(0x2::balance::value<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&arg0.reserve) >= v0, 1);
        arg1.balance = v1;
        arg1.exited = true;
        arg0.total_withdrawn = arg0.total_withdrawn + v0;
        let v5 = ExitEvent{
            user         : 0x2::tx_context::sender(arg5),
            withdrawn    : v0,
            remaining    : v1,
            withdraw_bps : v2,
            earn_bps     : v3,
        };
        0x2::event::emit<ExitEvent>(v5);
        0x2::coin::from_balance<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(0x2::balance::split<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&mut arg0.reserve, v0), arg5)
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = InsuranceVault{
            id              : 0x2::object::new(arg0),
            reserve         : 0x2::balance::zero<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(),
            total_deposited : 0,
            total_withdrawn : 0,
        };
        0x2::transfer::share_object<InsuranceVault>(v0);
    }

    public fun inject_fee(arg0: &mut InsuranceVault, arg1: 0x2::coin::Coin<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>) {
        let v0 = 0x2::coin::value<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&arg1);
        if (v0 == 0) {
            0x2::coin::destroy_zero<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(arg1);
            return
        };
        0x2::balance::join<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&mut arg0.reserve, 0x2::coin::into_balance<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(arg1));
        arg0.total_deposited = arg0.total_deposited + v0;
    }

    public fun is_exited(arg0: &VaultShare) : bool {
        arg0.exited
    }

    public fun preview_exit(arg0: &VaultShare, arg1: u64, arg2: u64, arg3: u64) : (u64, u64, u64) {
        let v0 = withdraw_bps(arg1, arg2, arg3);
        let v1 = (((arg0.balance as u128) * (v0 as u128) / (10000 as u128)) as u64);
        (v1, arg0.balance - v1, v0)
    }

    public fun share_balance(arg0: &VaultShare) : u64 {
        arg0.balance
    }

    public fun top_up(arg0: &mut InsuranceVault, arg1: &mut VaultShare, arg2: 0x2::coin::Coin<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(arg1.owner == 0x2::tx_context::sender(arg3), 3);
        assert!(!arg1.exited, 4);
        let v0 = 0x2::coin::value<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&arg2);
        assert!(v0 > 0, 2);
        0x2::balance::join<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&mut arg0.reserve, 0x2::coin::into_balance<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(arg2));
        arg0.total_deposited = arg0.total_deposited + v0;
        arg1.balance = arg1.balance + v0;
    }

    public fun vault_balance(arg0: &InsuranceVault) : u64 {
        0x2::balance::value<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&arg0.reserve)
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

