module 0x71c2e7cbca1c067d3df0629dd0af62d82d38da079eab2e5b4b90a427a59e656::card {
    struct Card<phantom T0> has key {
        id: 0x2::object::UID,
        owner: address,
        funds: 0x2::balance::Balance<T0>,
        frozen: bool,
        single: bool,
        used: bool,
        per_payment: u64,
        daily: u64,
        weekly: u64,
        merchants: vector<address>,
        day: u64,
        week: u64,
        spent_day: u64,
        spent_week: u64,
    }

    struct Invoice has key {
        id: 0x2::object::UID,
        merchant: address,
        amount: u64,
        expires: u64,
        cancelled: bool,
        receipt: 0x1::option::Option<0x2::object::ID>,
    }

    struct Receipt has key {
        id: 0x2::object::UID,
        invoice: 0x2::object::ID,
        card: 0x2::object::ID,
        merchant: address,
        payer: address,
        amount: u64,
        paid_at: u64,
    }

    struct Paid has copy, drop {
        invoice: 0x2::object::ID,
        receipt: 0x2::object::ID,
        merchant: address,
        payer: address,
        amount: u64,
    }

    fun empty<T0>(arg0: bool, arg1: &mut 0x2::tx_context::TxContext) : Card<T0> {
        Card<T0>{
            id          : 0x2::object::new(arg1),
            owner       : 0x2::tx_context::sender(arg1),
            funds       : 0x2::balance::zero<T0>(),
            frozen      : false,
            single      : arg0,
            used        : false,
            per_payment : 0,
            daily       : 0,
            weekly      : 0,
            merchants   : vector[],
            day         : 0,
            week        : 0,
            spent_day   : 0,
            spent_week  : 0,
        }
    }

    public fun cancel(arg0: &mut Invoice, arg1: &0x2::tx_context::TxContext) {
        assert!(arg0.merchant == 0x2::tx_context::sender(arg1), 6);
        assert!(!arg0.cancelled && 0x1::option::is_none<0x2::object::ID>(&arg0.receipt), 4);
        arg0.cancelled = true;
    }

    public fun configure<T0>(arg0: &mut Card<T0>, arg1: u64, arg2: u64, arg3: u64, arg4: vector<address>, arg5: &0x2::tx_context::TxContext) {
        owner<T0>(arg0, arg5);
        let v0 = if (arg1 > 0) {
            if (arg2 >= arg1) {
                arg3 >= arg2
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 7);
        let v1 = if (0x1::vector::length<address>(&arg4) <= 32) {
            let v2 = @0x0;
            !0x1::vector::contains<address>(&arg4, &v2)
        } else {
            false
        };
        assert!(v1, 6);
        arg0.per_payment = arg1;
        arg0.daily = arg2;
        arg0.weekly = arg3;
        arg0.merchants = arg4;
    }

    public fun create<T0>(arg0: u64, arg1: u64, arg2: u64, arg3: bool, arg4: vector<address>, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(0x1::ascii::into_bytes(0x1::type_name::into_string(0x1::type_name::with_original_ids<T0>())) == b"dba34672e30cb065b1f93e3ab55318768fd6fef66c15942c9f7cb846e2f900e7::usdc::USDC", 1);
        let v0 = empty<T0>(arg3, arg5);
        let v1 = &mut v0;
        configure<T0>(v1, arg0, arg1, arg2, arg4, arg5);
        0x2::transfer::transfer<Card<T0>>(v0, 0x2::tx_context::sender(arg5));
    }

    public fun fund<T0>(arg0: &mut Card<T0>, arg1: 0x2::coin::Coin<T0>, arg2: &0x2::tx_context::TxContext) {
        owner<T0>(arg0, arg2);
        assert!(!arg0.used, 9);
        assert!(0x2::coin::value<T0>(&arg1) > 0, 3);
        0x2::balance::join<T0>(&mut arg0.funds, 0x2::coin::into_balance<T0>(arg1));
    }

    public fun invoice(arg0: u64, arg1: u64, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(arg0 > 0, 3);
        assert!(arg1 > 0x2::clock::timestamp_ms(arg2), 8);
        let v0 = Invoice{
            id        : 0x2::object::new(arg3),
            merchant  : 0x2::tx_context::sender(arg3),
            amount    : arg0,
            expires   : arg1,
            cancelled : false,
            receipt   : 0x1::option::none<0x2::object::ID>(),
        };
        0x2::transfer::share_object<Invoice>(v0);
    }

    fun owner<T0>(arg0: &Card<T0>, arg1: &0x2::tx_context::TxContext) {
        assert!(arg0.owner == 0x2::tx_context::sender(arg1), 2);
    }

    public fun pay<T0>(arg0: &mut Card<T0>, arg1: &mut Invoice, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        owner<T0>(arg0, arg3);
        assert!(!arg1.cancelled && 0x1::option::is_none<0x2::object::ID>(&arg1.receipt), 4);
        let v0 = 0x2::clock::timestamp_ms(arg2);
        assert!(v0 < arg1.expires, 8);
        assert!(!arg0.frozen, 5);
        assert!(!arg0.used, 9);
        let v1 = arg1.merchant;
        assert!(v1 != arg0.owner && (0x1::vector::is_empty<address>(&arg0.merchants) || 0x1::vector::contains<address>(&arg0.merchants, &v1)), 6);
        let v2 = arg1.amount;
        assert!(v2 > 0 && v2 <= 0x2::balance::value<T0>(&arg0.funds), 3);
        let v3 = v0 / 86400000;
        let v4 = (v3 + 3) / 7;
        if (v3 != arg0.day) {
            arg0.day = v3;
            arg0.spent_day = 0;
        };
        if (v4 != arg0.week) {
            arg0.week = v4;
            arg0.spent_week = 0;
        };
        let v5 = if (v2 <= arg0.per_payment) {
            if (arg0.spent_day <= arg0.daily - v2) {
                arg0.spent_week <= arg0.weekly - v2
            } else {
                false
            }
        } else {
            false
        };
        assert!(v5, 7);
        arg0.spent_day = arg0.spent_day + v2;
        arg0.spent_week = arg0.spent_week + v2;
        if (arg0.single) {
            arg0.used = true;
        };
        let v6 = 0x2::object::id<Invoice>(arg1);
        let v7 = arg0.owner;
        let v8 = Receipt{
            id       : 0x2::object::new(arg3),
            invoice  : v6,
            card     : 0x2::object::id<Card<T0>>(arg0),
            merchant : v1,
            payer    : v7,
            amount   : v2,
            paid_at  : v0,
        };
        let v9 = 0x2::object::id<Receipt>(&v8);
        arg1.receipt = 0x1::option::some<0x2::object::ID>(v9);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::take<T0>(&mut arg0.funds, v2, arg3), v1);
        0x2::transfer::freeze_object<Receipt>(v8);
        let v10 = Paid{
            invoice  : v6,
            receipt  : v9,
            merchant : v1,
            payer    : v7,
            amount   : v2,
        };
        0x2::event::emit<Paid>(v10);
    }

    public fun set_frozen<T0>(arg0: &mut Card<T0>, arg1: bool, arg2: &0x2::tx_context::TxContext) {
        owner<T0>(arg0, arg2);
        arg0.frozen = arg1;
    }

    public fun withdraw<T0>(arg0: &mut Card<T0>, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) {
        owner<T0>(arg0, arg2);
        assert!(arg1 > 0 && arg1 <= 0x2::balance::value<T0>(&arg0.funds), 3);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::take<T0>(&mut arg0.funds, arg1, arg2), arg0.owner);
    }

    // decompiled from Move bytecode v7
}

