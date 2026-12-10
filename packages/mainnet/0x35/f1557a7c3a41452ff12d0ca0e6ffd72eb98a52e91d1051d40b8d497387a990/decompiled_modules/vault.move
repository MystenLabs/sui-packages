module 0x35f1557a7c3a41452ff12d0ca0e6ffd72eb98a52e91d1051d40b8d497387a990::vault {
    struct StandingOrder has copy, drop, store {
        kind: u8,
        max_amount: u64,
        paid: bool,
        last_period: u64,
        paid_through_day: u64,
    }

    struct Vault<phantom T0> has key {
        id: 0x2::object::UID,
        version: u64,
        owners: 0x2::vec_set::VecSet<address>,
        agent: address,
        balance: 0x2::balance::Balance<T0>,
        per_payment_cap: u64,
        weekly_cap: u64,
        window_start_ms: u64,
        spent_in_window: u64,
        frozen: bool,
        max_balance: u64,
        tz_shifted_min: u64,
        payees: 0x2::vec_set::VecSet<address>,
        orders: 0x2::table::Table<vector<u8>, StandingOrder>,
        used_keys: 0x2::table::Table<vector<u8>, bool>,
    }

    struct Created has copy, drop {
        vault: 0x2::object::ID,
        owner: address,
        agent: address,
        per_payment_cap: u64,
        weekly_cap: u64,
        tz_shifted_min: u64,
    }

    struct Deposited has copy, drop {
        vault: 0x2::object::ID,
        from: address,
        amount: u64,
    }

    struct RefundReceived has copy, drop {
        vault: 0x2::object::ID,
        amount: u64,
    }

    struct FundsReceived has copy, drop {
        vault: 0x2::object::ID,
        amount: u64,
    }

    struct Withdrawn has copy, drop {
        vault: 0x2::object::ID,
        key: vector<u8>,
        to: address,
        amount: u64,
        by: address,
    }

    struct Paid has copy, drop {
        vault: 0x2::object::ID,
        key: vector<u8>,
        to: address,
        amount: u64,
        by: u8,
        person: vector<u8>,
        period: u64,
        kind: u8,
        signer: address,
    }

    struct RulesChanged has copy, drop {
        vault: 0x2::object::ID,
        by: address,
        what: vector<u8>,
        subject: address,
        person: vector<u8>,
        amount: u64,
        kind: u8,
    }

    struct FrozenChanged has copy, drop {
        vault: 0x2::object::ID,
        frozen: bool,
        by: address,
    }

    struct Recovered has copy, drop {
        vault: 0x2::object::ID,
        object: 0x2::object::ID,
        to: address,
        by: address,
    }

    struct FundsRecovered has copy, drop {
        vault: 0x2::object::ID,
        coin_type: 0x1::ascii::String,
        amount: u64,
        to: address,
        by: address,
    }

    public fun new<T0>(arg0: address, arg1: u64, arg2: u64, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) : Vault<T0> {
        assert!(limits_ok(arg1, arg2), 10);
        0x35f1557a7c3a41452ff12d0ca0e6ffd72eb98a52e91d1051d40b8d497387a990::periods::check_tz(arg3);
        let v0 = 0x2::tx_context::sender(arg4);
        assert!(arg0 != v0, 18);
        let v1 = 0x2::vec_set::empty<address>();
        0x2::vec_set::insert<address>(&mut v1, v0);
        let v2 = Vault<T0>{
            id              : 0x2::object::new(arg4),
            version         : 1,
            owners          : v1,
            agent           : arg0,
            balance         : 0x2::balance::zero<T0>(),
            per_payment_cap : arg1,
            weekly_cap      : arg2,
            window_start_ms : 0,
            spent_in_window : 0,
            frozen          : false,
            max_balance     : 500000000,
            tz_shifted_min  : arg3,
            payees          : 0x2::vec_set::empty<address>(),
            orders          : 0x2::table::new<vector<u8>, StandingOrder>(arg4),
            used_keys       : 0x2::table::new<vector<u8>, bool>(arg4),
        };
        let v3 = Created{
            vault           : 0x2::object::id<Vault<T0>>(&v2),
            owner           : v0,
            agent           : arg0,
            per_payment_cap : arg1,
            weekly_cap      : arg2,
            tz_shifted_min  : arg3,
        };
        0x2::event::emit<Created>(v3);
        v2
    }

    public fun add_owner<T0>(arg0: &mut Vault<T0>, arg1: address, arg2: &0x2::tx_context::TxContext) {
        assert_current<T0>(arg0);
        assert_owner<T0>(arg0, arg2);
        assert!(arg1 != arg0.agent, 18);
        if (!0x2::vec_set::contains<address>(&arg0.owners, &arg1)) {
            0x2::vec_set::insert<address>(&mut arg0.owners, arg1);
            changed<T0>(arg0, b"owner_added", arg1, b"", 0, 255, arg2);
        };
    }

    public fun add_payee<T0>(arg0: &mut Vault<T0>, arg1: address, arg2: &0x2::tx_context::TxContext) {
        assert_current<T0>(arg0);
        assert_owner<T0>(arg0, arg2);
        if (!0x2::vec_set::contains<address>(&arg0.payees, &arg1)) {
            0x2::vec_set::insert<address>(&mut arg0.payees, arg1);
            changed<T0>(arg0, b"payee_added", arg1, b"", 0, 255, arg2);
        };
    }

    public fun agent<T0>(arg0: &Vault<T0>) : address {
        arg0.agent
    }

    fun agent_spend<T0>(arg0: &mut Vault<T0>, arg1: &0x2::clock::Clock, arg2: vector<u8>, arg3: u64, arg4: &0x2::tx_context::TxContext) {
        assert_current<T0>(arg0);
        assert!(0x2::tx_context::sender(arg4) == arg0.agent, 2);
        assert!(!arg0.frozen, 3);
        assert!(arg3 > 0, 4);
        assert!(!0x2::table::contains<vector<u8>, bool>(&arg0.used_keys, arg2), 5);
        assert!(arg3 <= arg0.per_payment_cap, 7);
        let v0 = 0x2::clock::timestamp_ms(arg1);
        if (v0 >= arg0.window_start_ms + 604800000) {
            arg0.window_start_ms = v0;
            arg0.spent_in_window = 0;
        };
        assert!(arg0.spent_in_window + arg3 <= arg0.weekly_cap, 8);
        assert!(0x2::balance::value<T0>(&arg0.balance) >= arg3, 9);
        arg0.spent_in_window = arg0.spent_in_window + arg3;
        0x2::table::add<vector<u8>, bool>(&mut arg0.used_keys, arg2, true);
    }

    fun assert_current<T0>(arg0: &Vault<T0>) {
        assert!(arg0.version == 1, 19);
    }

    fun assert_owner<T0>(arg0: &Vault<T0>, arg1: &0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg1);
        assert!(0x2::vec_set::contains<address>(&arg0.owners, &v0), 1);
    }

    public fun balance_value<T0>(arg0: &Vault<T0>) : u64 {
        0x2::balance::value<T0>(&arg0.balance)
    }

    fun changed<T0>(arg0: &Vault<T0>, arg1: vector<u8>, arg2: address, arg3: vector<u8>, arg4: u64, arg5: u8, arg6: &0x2::tx_context::TxContext) {
        let v0 = RulesChanged{
            vault   : 0x2::object::id<Vault<T0>>(arg0),
            by      : 0x2::tx_context::sender(arg6),
            what    : arg1,
            subject : arg2,
            person  : arg3,
            amount  : arg4,
            kind    : arg5,
        };
        0x2::event::emit<RulesChanged>(v0);
    }

    public fun create<T0>(arg0: address, arg1: u64, arg2: u64, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) {
        share<T0>(new<T0>(arg0, arg1, arg2, arg3, arg4));
    }

    public fun deposit<T0>(arg0: &mut Vault<T0>, arg1: 0x2::coin::Coin<T0>, arg2: &0x2::tx_context::TxContext) {
        assert_current<T0>(arg0);
        let v0 = 0x2::coin::value<T0>(&arg1);
        assert!(v0 > 0, 4);
        assert!(0x2::balance::value<T0>(&arg0.balance) + v0 <= arg0.max_balance, 11);
        0x2::balance::join<T0>(&mut arg0.balance, 0x2::coin::into_balance<T0>(arg1));
        let v1 = Deposited{
            vault  : 0x2::object::id<Vault<T0>>(arg0),
            from   : 0x2::tx_context::sender(arg2),
            amount : v0,
        };
        0x2::event::emit<Deposited>(v1);
    }

    public fun freeze_payments<T0>(arg0: &mut Vault<T0>, arg1: &0x2::tx_context::TxContext) {
        assert_current<T0>(arg0);
        let v0 = 0x2::tx_context::sender(arg1);
        assert!(0x2::vec_set::contains<address>(&arg0.owners, &v0) || v0 == arg0.agent, 1);
        arg0.frozen = true;
        let v1 = FrozenChanged{
            vault  : 0x2::object::id<Vault<T0>>(arg0),
            frozen : true,
            by     : v0,
        };
        0x2::event::emit<FrozenChanged>(v1);
    }

    public fun has_order<T0>(arg0: &Vault<T0>, arg1: vector<u8>) : bool {
        0x2::table::contains<vector<u8>, StandingOrder>(&arg0.orders, arg1) && 0x2::table::borrow<vector<u8>, StandingOrder>(&arg0.orders, arg1).max_amount > 0
    }

    public fun is_frozen<T0>(arg0: &Vault<T0>) : bool {
        arg0.frozen
    }

    public fun is_owner<T0>(arg0: &Vault<T0>, arg1: address) : bool {
        0x2::vec_set::contains<address>(&arg0.owners, &arg1)
    }

    public fun is_payee<T0>(arg0: &Vault<T0>, arg1: address) : bool {
        0x2::vec_set::contains<address>(&arg0.payees, &arg1)
    }

    public fun key_used<T0>(arg0: &Vault<T0>, arg1: vector<u8>) : bool {
        0x2::table::contains<vector<u8>, bool>(&arg0.used_keys, arg1)
    }

    public fun limits<T0>(arg0: &Vault<T0>) : (u64, u64) {
        (arg0.per_payment_cap, arg0.weekly_cap)
    }

    fun limits_ok(arg0: u64, arg1: u64) : bool {
        arg0 > 0 && arg0 <= arg1
    }

    public fun max_balance<T0>(arg0: &Vault<T0>) : u64 {
        arg0.max_balance
    }

    public fun migrate<T0>(arg0: &mut Vault<T0>, arg1: &0x2::tx_context::TxContext) {
        assert_owner<T0>(arg0, arg1);
        if (arg0.version < 1) {
            arg0.version = 1;
            changed<T0>(arg0, b"version", @0x0, b"", 1, 255, arg1);
        };
    }

    public fun order<T0>(arg0: &Vault<T0>, arg1: vector<u8>) : (u8, u64, bool, u64) {
        let v0 = 0x2::table::borrow<vector<u8>, StandingOrder>(&arg0.orders, arg1);
        (v0.kind, v0.max_amount, v0.paid, v0.last_period)
    }

    public fun order_paid_through_day<T0>(arg0: &Vault<T0>, arg1: vector<u8>) : u64 {
        0x2::table::borrow<vector<u8>, StandingOrder>(&arg0.orders, arg1).paid_through_day
    }

    public fun owner_pay<T0>(arg0: &mut Vault<T0>, arg1: vector<u8>, arg2: address, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) {
        assert_current<T0>(arg0);
        assert_owner<T0>(arg0, arg4);
        assert!(arg3 > 0, 4);
        assert!(!0x2::table::contains<vector<u8>, bool>(&arg0.used_keys, arg1), 5);
        assert!(0x2::balance::value<T0>(&arg0.balance) >= arg3, 9);
        0x2::table::add<vector<u8>, bool>(&mut arg0.used_keys, arg1, true);
        send<T0>(arg0, arg1, arg2, arg3, 2, b"", 0, 255, arg4);
    }

    public fun owner_pay_order<T0>(arg0: &mut Vault<T0>, arg1: &0x2::clock::Clock, arg2: vector<u8>, arg3: vector<u8>, arg4: u64, arg5: address, arg6: u64, arg7: &mut 0x2::tx_context::TxContext) {
        assert_current<T0>(arg0);
        assert_owner<T0>(arg0, arg7);
        assert!(arg6 > 0, 4);
        assert!(!0x2::table::contains<vector<u8>, bool>(&arg0.used_keys, arg2), 5);
        assert!(0x2::balance::value<T0>(&arg0.balance) >= arg6, 9);
        assert!(0x2::table::contains<vector<u8>, StandingOrder>(&arg0.orders, arg3), 12);
        let v0 = 0x2::table::borrow_mut<vector<u8>, StandingOrder>(&mut arg0.orders, arg3);
        assert!(arg4 <= 0x35f1557a7c3a41452ff12d0ca0e6ffd72eb98a52e91d1051d40b8d497387a990::periods::period_of(v0.kind, 0x2::clock::timestamp_ms(arg1), arg0.tz_shifted_min) + 1, 15);
        let v1 = 0x35f1557a7c3a41452ff12d0ca0e6ffd72eb98a52e91d1051d40b8d497387a990::periods::last_day_of(v0.kind, arg4);
        if (!v0.paid || arg4 > v0.last_period) {
            v0.last_period = arg4;
        };
        if (!v0.paid || v1 > v0.paid_through_day) {
            v0.paid_through_day = v1;
        };
        v0.paid = true;
        0x2::table::add<vector<u8>, bool>(&mut arg0.used_keys, arg2, true);
        send<T0>(arg0, arg2, arg5, arg6, 3, arg3, arg4, v0.kind, arg7);
    }

    public fun pay<T0>(arg0: &mut Vault<T0>, arg1: &0x2::clock::Clock, arg2: vector<u8>, arg3: address, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) {
        agent_spend<T0>(arg0, arg1, arg2, arg4, arg5);
        assert!(0x2::vec_set::contains<address>(&arg0.payees, &arg3), 6);
        send<T0>(arg0, arg2, arg3, arg4, 0, b"", 0, 255, arg5);
    }

    public fun pay_order<T0>(arg0: &mut Vault<T0>, arg1: &0x2::clock::Clock, arg2: vector<u8>, arg3: vector<u8>, arg4: u64, arg5: address, arg6: u64, arg7: &mut 0x2::tx_context::TxContext) {
        agent_spend<T0>(arg0, arg1, arg2, arg6, arg7);
        assert!(0x2::table::contains<vector<u8>, StandingOrder>(&arg0.orders, arg3), 12);
        let v0 = 0x2::table::borrow_mut<vector<u8>, StandingOrder>(&mut arg0.orders, arg3);
        assert!(v0.max_amount > 0, 12);
        assert!(arg6 <= v0.max_amount, 13);
        let v1 = 0x35f1557a7c3a41452ff12d0ca0e6ffd72eb98a52e91d1051d40b8d497387a990::periods::period_of(v0.kind, 0x2::clock::timestamp_ms(arg1), arg0.tz_shifted_min);
        assert!(arg4 <= v1 + 1, 15);
        assert!(!v0.paid || arg4 > v0.last_period, 14);
        assert!(arg4 >= v1, 20);
        v0.paid = true;
        v0.last_period = arg4;
        v0.paid_through_day = 0x35f1557a7c3a41452ff12d0ca0e6ffd72eb98a52e91d1051d40b8d497387a990::periods::last_day_of(v0.kind, arg4);
        send<T0>(arg0, arg2, arg5, arg6, 1, arg3, arg4, v0.kind, arg7);
    }

    public fun receive_funds<T0>(arg0: &mut Vault<T0>, arg1: u64, arg2: &0x2::tx_context::TxContext) {
        assert_current<T0>(arg0);
        assert!(arg1 > 0, 4);
        let v0 = 0x2::balance::redeem_funds<T0>(0x2::balance::withdraw_funds_from_object<T0>(&mut arg0.id, arg1));
        0x2::balance::join<T0>(&mut arg0.balance, v0);
        let v1 = FundsReceived{
            vault  : 0x2::object::id<Vault<T0>>(arg0),
            amount : 0x2::balance::value<T0>(&v0),
        };
        0x2::event::emit<FundsReceived>(v1);
    }

    public fun receive_refund<T0>(arg0: &mut Vault<T0>, arg1: 0x2::transfer::Receiving<0x2::coin::Coin<T0>>) {
        assert_current<T0>(arg0);
        let v0 = 0x2::transfer::public_receive<0x2::coin::Coin<T0>>(&mut arg0.id, arg1);
        0x2::balance::join<T0>(&mut arg0.balance, 0x2::coin::into_balance<T0>(v0));
        let v1 = RefundReceived{
            vault  : 0x2::object::id<Vault<T0>>(arg0),
            amount : 0x2::coin::value<T0>(&v0),
        };
        0x2::event::emit<RefundReceived>(v1);
    }

    public fun recover<T0, T1: store + key>(arg0: &mut Vault<T0>, arg1: 0x2::transfer::Receiving<T1>, arg2: address, arg3: &0x2::tx_context::TxContext) {
        assert_current<T0>(arg0);
        assert_owner<T0>(arg0, arg3);
        let v0 = 0x2::transfer::public_receive<T1>(&mut arg0.id, arg1);
        0x2::transfer::public_transfer<T1>(v0, arg2);
        let v1 = Recovered{
            vault  : 0x2::object::id<Vault<T0>>(arg0),
            object : 0x2::object::id<T1>(&v0),
            to     : arg2,
            by     : 0x2::tx_context::sender(arg3),
        };
        0x2::event::emit<Recovered>(v1);
    }

    public fun recover_funds<T0, T1>(arg0: &mut Vault<T0>, arg1: u64, arg2: address, arg3: &mut 0x2::tx_context::TxContext) {
        assert_current<T0>(arg0);
        assert_owner<T0>(arg0, arg3);
        assert!(arg1 > 0, 4);
        let v0 = 0x2::balance::redeem_funds<T1>(0x2::balance::withdraw_funds_from_object<T1>(&mut arg0.id, arg1));
        0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(0x2::coin::from_balance<T1>(v0, arg3), arg2);
        let v1 = FundsRecovered{
            vault     : 0x2::object::id<Vault<T0>>(arg0),
            coin_type : 0x1::type_name::into_string(0x1::type_name::with_defining_ids<T1>()),
            amount    : 0x2::balance::value<T1>(&v0),
            to        : arg2,
            by        : 0x2::tx_context::sender(arg3),
        };
        0x2::event::emit<FundsRecovered>(v1);
    }

    public fun remove_order<T0>(arg0: &mut Vault<T0>, arg1: vector<u8>, arg2: &0x2::tx_context::TxContext) {
        assert_current<T0>(arg0);
        assert_owner<T0>(arg0, arg2);
        let v0 = 255;
        if (0x2::table::contains<vector<u8>, StandingOrder>(&arg0.orders, arg1)) {
            let v1 = 0x2::table::borrow_mut<vector<u8>, StandingOrder>(&mut arg0.orders, arg1);
            v1.max_amount = 0;
            v0 = v1.kind;
        };
        changed<T0>(arg0, b"order_removed", @0x0, arg1, 0, v0, arg2);
    }

    public fun remove_owner<T0>(arg0: &mut Vault<T0>, arg1: address, arg2: &0x2::tx_context::TxContext) {
        assert_current<T0>(arg0);
        assert_owner<T0>(arg0, arg2);
        if (0x2::vec_set::contains<address>(&arg0.owners, &arg1)) {
            assert!(0x2::vec_set::length<address>(&arg0.owners) > 1, 16);
            0x2::vec_set::remove<address>(&mut arg0.owners, &arg1);
            changed<T0>(arg0, b"owner_removed", arg1, b"", 0, 255, arg2);
        };
    }

    public fun remove_payee<T0>(arg0: &mut Vault<T0>, arg1: address, arg2: &0x2::tx_context::TxContext) {
        assert_current<T0>(arg0);
        assert_owner<T0>(arg0, arg2);
        if (0x2::vec_set::contains<address>(&arg0.payees, &arg1)) {
            0x2::vec_set::remove<address>(&mut arg0.payees, &arg1);
            changed<T0>(arg0, b"payee_removed", arg1, b"", 0, 255, arg2);
        };
    }

    fun send<T0>(arg0: &mut Vault<T0>, arg1: vector<u8>, arg2: address, arg3: u64, arg4: u8, arg5: vector<u8>, arg6: u64, arg7: u8, arg8: &mut 0x2::tx_context::TxContext) {
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::take<T0>(&mut arg0.balance, arg3, arg8), arg2);
        let v0 = Paid{
            vault  : 0x2::object::id<Vault<T0>>(arg0),
            key    : arg1,
            to     : arg2,
            amount : arg3,
            by     : arg4,
            person : arg5,
            period : arg6,
            kind   : arg7,
            signer : 0x2::tx_context::sender(arg8),
        };
        0x2::event::emit<Paid>(v0);
    }

    public fun set_agent<T0>(arg0: &mut Vault<T0>, arg1: address, arg2: &0x2::tx_context::TxContext) {
        assert_current<T0>(arg0);
        assert_owner<T0>(arg0, arg2);
        assert!(!0x2::vec_set::contains<address>(&arg0.owners, &arg1), 18);
        arg0.agent = arg1;
        changed<T0>(arg0, b"agent", arg1, b"", 0, 255, arg2);
    }

    public fun set_limits<T0>(arg0: &mut Vault<T0>, arg1: u64, arg2: u64, arg3: &0x2::tx_context::TxContext) {
        assert_current<T0>(arg0);
        assert_owner<T0>(arg0, arg3);
        assert!(limits_ok(arg1, arg2), 10);
        arg0.per_payment_cap = arg1;
        arg0.weekly_cap = arg2;
        changed<T0>(arg0, b"limits", @0x0, b"", arg2, 255, arg3);
        changed<T0>(arg0, b"payment_cap", @0x0, b"", arg1, 255, arg3);
    }

    public fun set_max_balance<T0>(arg0: &mut Vault<T0>, arg1: u64, arg2: &0x2::tx_context::TxContext) {
        assert_current<T0>(arg0);
        assert_owner<T0>(arg0, arg2);
        arg0.max_balance = arg1;
        changed<T0>(arg0, b"max_balance", @0x0, b"", arg1, 255, arg2);
    }

    public fun set_order<T0>(arg0: &mut Vault<T0>, arg1: vector<u8>, arg2: u8, arg3: u64, arg4: &0x2::tx_context::TxContext) {
        assert_current<T0>(arg0);
        assert_owner<T0>(arg0, arg4);
        assert!(0x35f1557a7c3a41452ff12d0ca0e6ffd72eb98a52e91d1051d40b8d497387a990::periods::is_kind(arg2), 17);
        assert!(arg3 > 0, 4);
        if (0x2::table::contains<vector<u8>, StandingOrder>(&arg0.orders, arg1)) {
            let v0 = 0x2::table::borrow_mut<vector<u8>, StandingOrder>(&mut arg0.orders, arg1);
            if (v0.kind != arg2 && v0.paid) {
                v0.last_period = 0x35f1557a7c3a41452ff12d0ca0e6ffd72eb98a52e91d1051d40b8d497387a990::periods::period_of_day(arg2, v0.paid_through_day);
            };
            v0.kind = arg2;
            v0.max_amount = arg3;
        } else {
            let v1 = StandingOrder{
                kind             : arg2,
                max_amount       : arg3,
                paid             : false,
                last_period      : 0,
                paid_through_day : 0,
            };
            0x2::table::add<vector<u8>, StandingOrder>(&mut arg0.orders, arg1, v1);
        };
        changed<T0>(arg0, b"order", @0x0, arg1, arg3, arg2, arg4);
    }

    public fun set_time_zone<T0>(arg0: &mut Vault<T0>, arg1: u64, arg2: &0x2::tx_context::TxContext) {
        assert_current<T0>(arg0);
        assert_owner<T0>(arg0, arg2);
        0x35f1557a7c3a41452ff12d0ca0e6ffd72eb98a52e91d1051d40b8d497387a990::periods::check_tz(arg1);
        arg0.tz_shifted_min = arg1;
        changed<T0>(arg0, b"time_zone", @0x0, b"", arg1, 255, arg2);
    }

    public fun share<T0>(arg0: Vault<T0>) {
        0x2::transfer::share_object<Vault<T0>>(arg0);
    }

    public fun spent_this_window<T0>(arg0: &Vault<T0>, arg1: &0x2::clock::Clock) : u64 {
        if (0x2::clock::timestamp_ms(arg1) >= arg0.window_start_ms + 604800000) {
            0
        } else {
            arg0.spent_in_window
        }
    }

    public fun time_zone<T0>(arg0: &Vault<T0>) : u64 {
        arg0.tz_shifted_min
    }

    public fun unfreeze_payments<T0>(arg0: &mut Vault<T0>, arg1: &0x2::tx_context::TxContext) {
        assert_current<T0>(arg0);
        assert_owner<T0>(arg0, arg1);
        arg0.frozen = false;
        let v0 = FrozenChanged{
            vault  : 0x2::object::id<Vault<T0>>(arg0),
            frozen : false,
            by     : 0x2::tx_context::sender(arg1),
        };
        0x2::event::emit<FrozenChanged>(v0);
    }

    public fun version<T0>(arg0: &Vault<T0>) : u64 {
        arg0.version
    }

    public fun weekly_cap_left<T0>(arg0: &Vault<T0>, arg1: &0x2::clock::Clock) : u64 {
        let v0 = spent_this_window<T0>(arg0, arg1);
        if (v0 >= arg0.weekly_cap) {
            0
        } else {
            arg0.weekly_cap - v0
        }
    }

    public fun window_start<T0>(arg0: &Vault<T0>) : u64 {
        arg0.window_start_ms
    }

    public fun withdraw<T0>(arg0: &mut Vault<T0>, arg1: vector<u8>, arg2: address, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) {
        assert_current<T0>(arg0);
        assert_owner<T0>(arg0, arg4);
        assert!(arg3 > 0, 4);
        assert!(!0x2::table::contains<vector<u8>, bool>(&arg0.used_keys, arg1), 5);
        assert!(0x2::balance::value<T0>(&arg0.balance) >= arg3, 9);
        0x2::table::add<vector<u8>, bool>(&mut arg0.used_keys, arg1, true);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::take<T0>(&mut arg0.balance, arg3, arg4), arg2);
        let v0 = Withdrawn{
            vault  : 0x2::object::id<Vault<T0>>(arg0),
            key    : arg1,
            to     : arg2,
            amount : arg3,
            by     : 0x2::tx_context::sender(arg4),
        };
        0x2::event::emit<Withdrawn>(v0);
    }

    // decompiled from Move bytecode v7
}

