module 0x780ac9b75bbfbab67286419bc198d15c385ee465ebaaec30e30fcbd92dc907e8::arb_guardian {
    struct AdminCap has store, key {
        id: 0x2::object::UID,
    }

    struct ArbVault<phantom T0> has key {
        id: 0x2::object::UID,
        paused: bool,
        balance: 0x2::balance::Balance<T0>,
        total_trades: u64,
        total_gross_profit: u128,
        total_tips_paid: u128,
        total_net_profit: u128,
    }

    struct ArbSession<phantom T0> {
        vault_id: 0x2::object::ID,
        principal: u64,
        min_profit: u64,
        deadline_ms: u64,
    }

    struct ArbExecutedEvent has copy, drop {
        vault_id: 0x2::object::ID,
        principal: u64,
        gross_profit: u64,
        tip_paid: u64,
        net_profit: u64,
        timestamp_ms: u64,
    }

    struct VaultCreatedEvent has copy, drop {
        vault_id: 0x2::object::ID,
    }

    public fun begin_session<T0>(arg0: &ArbVault<T0>, arg1: u64, arg2: u64, arg3: u64, arg4: &0x2::clock::Clock) : ArbSession<T0> {
        assert!(!arg0.paused, 1);
        assert!(0x2::clock::timestamp_ms(arg4) <= arg3, 2);
        ArbSession<T0>{
            vault_id    : 0x2::object::id<ArbVault<T0>>(arg0),
            principal   : arg1,
            min_profit  : arg2,
            deadline_ms : arg3,
        }
    }

    public fun create_vault<T0>(arg0: &AdminCap, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = ArbVault<T0>{
            id                 : 0x2::object::new(arg1),
            paused             : false,
            balance            : 0x2::balance::zero<T0>(),
            total_trades       : 0,
            total_gross_profit : 0,
            total_tips_paid    : 0,
            total_net_profit   : 0,
        };
        let v1 = VaultCreatedEvent{vault_id: 0x2::object::id<ArbVault<T0>>(&v0)};
        0x2::event::emit<VaultCreatedEvent>(v1);
        0x2::transfer::share_object<ArbVault<T0>>(v0);
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = AdminCap{id: 0x2::object::new(arg0)};
        0x2::transfer::transfer<AdminCap>(v0, 0x2::tx_context::sender(arg0));
    }

    public fun is_paused<T0>(arg0: &ArbVault<T0>) : bool {
        arg0.paused
    }

    public fun set_paused<T0>(arg0: &AdminCap, arg1: &mut ArbVault<T0>, arg2: bool) {
        arg1.paused = arg2;
    }

    public fun settle_and_deposit<T0>(arg0: &mut ArbVault<T0>, arg1: ArbSession<T0>, arg2: 0x2::coin::Coin<T0>, arg3: u64, arg4: address, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        assert!(!arg0.paused, 1);
        assert!(arg3 <= 9500, 4);
        let ArbSession {
            vault_id    : v0,
            principal   : v1,
            min_profit  : v2,
            deadline_ms : v3,
        } = arg1;
        assert!(v0 == 0x2::object::id<ArbVault<T0>>(arg0), 5);
        let v4 = 0x2::clock::timestamp_ms(arg5);
        assert!(v4 <= v3, 2);
        let v5 = 0x2::coin::value<T0>(&arg2);
        assert!(v5 >= v1, 3);
        let v6 = v5 - v1;
        let v7 = (((v6 as u128) * (arg3 as u128) / (10000 as u128)) as u64);
        let v8 = v6 - v7;
        assert!(v8 >= v2, 3);
        if (v7 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::split<T0>(&mut arg2, v7, arg6), arg4);
        };
        0x2::balance::join<T0>(&mut arg0.balance, 0x2::coin::into_balance<T0>(arg2));
        arg0.total_trades = arg0.total_trades + 1;
        arg0.total_gross_profit = arg0.total_gross_profit + (v6 as u128);
        arg0.total_tips_paid = arg0.total_tips_paid + (v7 as u128);
        arg0.total_net_profit = arg0.total_net_profit + (v8 as u128);
        let v9 = ArbExecutedEvent{
            vault_id     : v0,
            principal    : v1,
            gross_profit : v6,
            tip_paid     : v7,
            net_profit   : v8,
            timestamp_ms : v4,
        };
        0x2::event::emit<ArbExecutedEvent>(v9);
        0x2::coin::split<T0>(&mut arg2, v1, arg6)
    }

    public fun settle_fixed_tip<T0>(arg0: &mut ArbVault<T0>, arg1: ArbSession<T0>, arg2: 0x2::coin::Coin<T0>, arg3: u64, arg4: address, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        assert!(!arg0.paused, 1);
        let ArbSession {
            vault_id    : v0,
            principal   : v1,
            min_profit  : v2,
            deadline_ms : v3,
        } = arg1;
        assert!(v0 == 0x2::object::id<ArbVault<T0>>(arg0), 5);
        let v4 = 0x2::clock::timestamp_ms(arg5);
        assert!(v4 <= v3, 2);
        let v5 = 0x2::coin::value<T0>(&arg2);
        assert!(v5 >= v1, 3);
        let v6 = v5 - v1;
        assert!(v6 >= arg3, 7);
        let v7 = v6 - arg3;
        assert!(v7 >= v2, 3);
        if (arg3 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::split<T0>(&mut arg2, arg3, arg6), arg4);
        };
        0x2::balance::join<T0>(&mut arg0.balance, 0x2::coin::into_balance<T0>(arg2));
        arg0.total_trades = arg0.total_trades + 1;
        arg0.total_gross_profit = arg0.total_gross_profit + (v6 as u128);
        arg0.total_tips_paid = arg0.total_tips_paid + (arg3 as u128);
        arg0.total_net_profit = arg0.total_net_profit + (v7 as u128);
        let v8 = ArbExecutedEvent{
            vault_id     : v0,
            principal    : v1,
            gross_profit : v6,
            tip_paid     : arg3,
            net_profit   : v7,
            timestamp_ms : v4,
        };
        0x2::event::emit<ArbExecutedEvent>(v8);
        0x2::coin::split<T0>(&mut arg2, v1, arg6)
    }

    public fun total_net_profit<T0>(arg0: &ArbVault<T0>) : u128 {
        arg0.total_net_profit
    }

    public fun total_trades<T0>(arg0: &ArbVault<T0>) : u64 {
        arg0.total_trades
    }

    public fun vault_balance<T0>(arg0: &ArbVault<T0>) : u64 {
        0x2::balance::value<T0>(&arg0.balance)
    }

    public fun withdraw_profit<T0>(arg0: &AdminCap, arg1: &mut ArbVault<T0>, arg2: u64, arg3: address, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::balance::value<T0>(&arg1.balance) >= arg2, 6);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg1.balance, arg2), arg4), arg3);
    }

    // decompiled from Move bytecode v7
}

