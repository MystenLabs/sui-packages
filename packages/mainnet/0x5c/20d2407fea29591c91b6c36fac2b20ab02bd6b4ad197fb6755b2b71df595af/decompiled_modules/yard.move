module 0xf98cb135d4f0d2a363dc2df0e6bf13528ee78a175ef4fe038b97557ff9b818bd::yard {
    struct Hour has copy, drop, store {
        index: u64,
        buys: u128,
        sales: u128,
    }

    struct Yard<phantom T0, phantom T1> has key {
        id: 0x2::object::UID,
        boom: 0x2::balance::Balance<T0>,
        stock: 0x2::balance::Balance<T1>,
        rewards: 0x2::balance::Balance<T0>,
        burns: 0x2::balance::Balance<T0>,
        target: u64,
        buffer: u64,
        start: u64,
        last_day: u64,
        hours: vector<Hour>,
        paused: bool,
    }

    struct Trade has copy, drop {
        yard: 0x2::object::ID,
        owner: address,
        buying: bool,
        units: u64,
        boom: u64,
        retained: u64,
        reward: u64,
        burn: u64,
        at: u64,
    }

    struct Delivery has copy, drop {
        yard: 0x2::object::ID,
        day: u64,
        units: u64,
        at: u64,
    }

    public(friend) entry fun activate<T0, T1>(arg0: &mut Yard<T0, T1>, arg1: &0x2::tx_context::TxContext) {
        admin(arg1);
        assert!(!arg0.paused, 5);
        0x2::dynamic_field::add<vector<u8>, bool>(&mut arg0.id, b"rig-floor", true);
        arg0.paused = true;
    }

    fun admin(arg0: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg0) == @0xd27e48a5973c33e70504393e97fe1a935780c8f780dfb8dcd1b12f7a0a8a6946, 1);
    }

    public fun ask<T0, T1>(arg0: &Yard<T0, T1>, arg1: u64, arg2: &0x283ec22de8e5a2c998f71e818a1583d76791bcb64a7bc42eecd22ee99eb6b3e2::foundry::Config, arg3: &0x2::clock::Clock) : u64 {
        live<T0, T1>(arg0);
        let v0 = 0x283ec22de8e5a2c998f71e818a1583d76791bcb64a7bc42eecd22ee99eb6b3e2::foundry::price_for<T0>(arg2);
        assert!(v0 > 0, 2);
        let v1 = (arg0.target as u256) * 6;
        let v2 = ((v0 as u256) * (arg1 as u256) + v1 - 1) / v1;
        assert!(v2 <= 18446744073709551615, 2);
        0x1::u64::max(curve<T0, T1>(arg0, true, arg1, arg3), (v2 as u64))
    }

    fun available<T0, T1>(arg0: &Yard<T0, T1>, arg1: u64) : u64 {
        0x2::balance::value<T1>(&arg0.stock) - arg0.buffer - (((arg0.buffer as u128) * (0x1::u64::min(arg1 - arg0.start, 86400000) as u128) / (86400000 as u128)) as u64)
    }

    public fun bid<T0, T1>(arg0: &Yard<T0, T1>, arg1: u64, arg2: &0x2::clock::Clock) : u64 {
        live<T0, T1>(arg0);
        curve<T0, T1>(arg0, false, arg1, arg2)
    }

    public fun buy<T0, T1>(arg0: &mut Yard<T0, T1>, arg1: u64, arg2: 0x2::coin::Coin<T0>, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T1> {
        let v0 = quote<T0, T1>(arg0, true, arg1, arg4);
        purchase<T0, T1>(arg0, arg1, arg2, arg3, v0, arg4, arg5)
    }

    public fun buy_v2<T0, T1>(arg0: &mut Yard<T0, T1>, arg1: u64, arg2: 0x2::coin::Coin<T0>, arg3: u64, arg4: &0x2::clock::Clock, arg5: &0x283ec22de8e5a2c998f71e818a1583d76791bcb64a7bc42eecd22ee99eb6b3e2::foundry::Config, arg6: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T1> {
        let v0 = ask<T0, T1>(arg0, arg1, arg5, arg4);
        purchase<T0, T1>(arg0, arg1, arg2, arg3, v0, arg4, arg6)
    }

    fun create<T0, T1>(arg0: 0x2::coin::Coin<T0>, arg1: 0x2::coin::Coin<T1>, arg2: u64, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::coin::value<T1>(&arg1) == arg2 && 0x2::coin::value<T0>(&arg0) == 100000000000, 6);
        let v0 = 0x1::vector::empty<Hour>();
        while (0x1::vector::length<Hour>(&v0) < 25) {
            let v1 = Hour{
                index : 0,
                buys  : 0,
                sales : 0,
            };
            0x1::vector::push_back<Hour>(&mut v0, v1);
        };
        let v2 = Yard<T0, T1>{
            id       : 0x2::object::new(arg4),
            boom     : 0x2::coin::into_balance<T0>(arg0),
            stock    : 0x2::coin::into_balance<T1>(arg1),
            rewards  : 0x2::balance::zero<T0>(),
            burns    : 0x2::balance::zero<T0>(),
            target   : arg2,
            buffer   : 0,
            start    : arg3,
            last_day : 0,
            hours    : v0,
            paused   : false,
        };
        0x2::transfer::share_object<Yard<T0, T1>>(v2);
    }

    fun curve<T0, T1>(arg0: &Yard<T0, T1>, arg1: bool, arg2: u64, arg3: &0x2::clock::Clock) : u64 {
        assert!(arg2 > 0, 2);
        let v0 = 0x2::clock::timestamp_ms(arg3);
        let v1 = (available<T0, T1>(arg0, v0) as u256);
        let v2 = (0x2::balance::value<T0>(&arg0.boom) as u256);
        let v3 = (arg2 as u256);
        let v4 = (arg0.target as u256);
        if (arg1) {
            assert!(v3 < v1, 3);
            let v6 = (v1 - v3) * v4 * 4;
            let v7 = (v2 * v3 * (v4 + (pressure<T0, T1>(arg0, arg1, v0) as u256)) * 5 + v6 - 1) / v6;
            assert!(v7 <= 18446744073709551615, 2);
            (v7 as u64)
        } else {
            let v8 = v2 * v3 * v4 / (v1 + v3) * (v4 + (pressure<T0, T1>(arg0, arg1, v0) as u256));
            assert!(v8 > 0 && v8 < v2, 2);
            (v8 as u64)
        }
    }

    fun deliver<T0>(arg0: 0x2::coin::Coin<T0>, arg1: address) {
        if (0x2::coin::value<T0>(&arg0) > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(arg0, arg1);
        } else {
            0x2::coin::destroy_zero<T0>(arg0);
        };
    }

    fun live<T0, T1>(arg0: &Yard<T0, T1>) {
        assert!(arg0.paused && *0x2::dynamic_field::borrow<vector<u8>, bool>(&arg0.id, b"rig-floor"), 5);
    }

    public(friend) entry fun pause<T0, T1>(arg0: &mut Yard<T0, T1>, arg1: bool, arg2: &0x2::tx_context::TxContext) {
        admin(arg2);
        if (0x2::dynamic_field::exists<vector<u8>>(&arg0.id, b"rig-floor")) {
            *0x2::dynamic_field::borrow_mut<vector<u8>, bool>(&mut arg0.id, b"rig-floor") = !arg1;
        } else {
            arg0.paused = arg1;
        };
    }

    fun pressure<T0, T1>(arg0: &Yard<T0, T1>, arg1: bool, arg2: u64) : u64 {
        let v0 = 0;
        let v1 = 0;
        let v2 = 0;
        while (v2 < 25) {
            let v3 = 0x1::vector::borrow<Hour>(&arg0.hours, v2);
            let v4 = arg2 / 3600000 - v3.index;
            if (v4 < 24) {
                v0 = v0 + v3.buys;
                v1 = v1 + v3.sales;
            } else if (v4 == 24) {
                let v5 = ((3600000 - arg2 % 3600000) as u128);
                v0 = v0 + v3.buys * v5 / (3600000 as u128);
                v1 = v1 + v3.sales * v5 / (3600000 as u128);
            };
            v2 = v2 + 1;
        };
        let (v6, v7) = if (arg1) {
            (v0, v1)
        } else {
            (v1, v0)
        };
        (0x1::u128::min(v6 - 0x1::u128::min(v6, v7), (arg0.target as u128)) as u64)
    }

    fun purchase<T0, T1>(arg0: &mut Yard<T0, T1>, arg1: u64, arg2: 0x2::coin::Coin<T0>, arg3: u64, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T1> {
        let v0 = 0x2::clock::timestamp_ms(arg5);
        assert!(v0 <= arg3 && arg4 <= 0x2::coin::value<T0>(&arg2), 4);
        let v1 = (((arg4 as u128) * 4 / 5) as u64);
        let v2 = arg4 / 25;
        let v3 = arg4 - v1 - v2;
        0x2::balance::join<T0>(&mut arg0.boom, 0x2::coin::into_balance<T0>(0x2::coin::split<T0>(&mut arg2, v1, arg6)));
        0x2::balance::join<T0>(&mut arg0.burns, 0x2::coin::into_balance<T0>(0x2::coin::split<T0>(&mut arg2, v2, arg6)));
        0x2::balance::join<T0>(&mut arg0.rewards, 0x2::coin::into_balance<T0>(0x2::coin::split<T0>(&mut arg2, v3, arg6)));
        deliver<T0>(arg2, 0x2::tx_context::sender(arg6));
        record<T0, T1>(arg0, true, arg1, v0);
        let v4 = Trade{
            yard     : 0x2::object::id<Yard<T0, T1>>(arg0),
            owner    : 0x2::tx_context::sender(arg6),
            buying   : true,
            units    : arg1,
            boom     : arg4,
            retained : v1,
            reward   : v3,
            burn     : v2,
            at       : v0,
        };
        0x2::event::emit<Trade>(v4);
        0x2::coin::from_balance<T1>(0x2::balance::split<T1>(&mut arg0.stock, arg1), arg6)
    }

    public fun quote<T0, T1>(arg0: &Yard<T0, T1>, arg1: bool, arg2: u64, arg3: &0x2::clock::Clock) : u64 {
        assert!(!arg0.paused, 5);
        curve<T0, T1>(arg0, arg1, arg2, arg3)
    }

    fun record<T0, T1>(arg0: &mut Yard<T0, T1>, arg1: bool, arg2: u64, arg3: u64) {
        let v0 = arg3 / 3600000;
        let v1 = 0x1::vector::borrow_mut<Hour>(&mut arg0.hours, v0 % 25);
        if (v1.index != v0) {
            let v2 = Hour{
                index : v0,
                buys  : 0,
                sales : 0,
            };
            *v1 = v2;
        };
        if (arg1) {
            v1.buys = v1.buys + (arg2 as u128);
        } else {
            v1.sales = v1.sales + (arg2 as u128);
        };
    }

    public(friend) entry fun restock<T0, T1>(arg0: &mut Yard<T0, T1>, arg1: 0x2::coin::Coin<T1>, arg2: u64, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg5) == @0x5077e43c411dec5ef5464ae9b337c2644d0300140b9caecad860a14fd7a22711, 1);
        let v0 = 0x2::clock::timestamp_ms(arg4);
        assert!(arg2 > arg0.last_day && arg2 < v0 / 86400000, 7);
        assert!(arg3 > 0 && arg3 == 0x2::coin::value<T1>(&arg1), 2);
        0x2::balance::join<T1>(&mut arg0.stock, 0x2::coin::into_balance<T1>(arg1));
        arg0.buffer = 0x2::balance::value<T1>(&arg0.stock) - available<T0, T1>(arg0, v0) + arg3;
        arg0.start = v0;
        arg0.last_day = arg2;
        sweep<T0, T1>(arg0, arg5);
        let v1 = Delivery{
            yard  : 0x2::object::id<Yard<T0, T1>>(arg0),
            day   : arg2,
            units : arg3,
            at    : v0,
        };
        0x2::event::emit<Delivery>(v1);
    }

    public(friend) entry fun retire<T0, T1>(arg0: Yard<T0, T1>, arg1: &mut 0x2::tx_context::TxContext) {
        admin(arg1);
        if (0x2::dynamic_field::exists<vector<u8>>(&arg0.id, b"rig-floor")) {
            assert!(!0x2::dynamic_field::remove<vector<u8>, bool>(&mut arg0.id, b"rig-floor"), 5);
        };
        let Yard {
            id       : v0,
            boom     : v1,
            stock    : v2,
            rewards  : v3,
            burns    : v4,
            target   : _,
            buffer   : _,
            start    : _,
            last_day : _,
            hours    : _,
            paused   : v10,
        } = arg0;
        assert!(v10, 5);
        0x2::object::delete(v0);
        deliver<T0>(0x2::coin::from_balance<T0>(v4, arg1), @0x0);
        deliver<T0>(0x2::coin::from_balance<T0>(v3, arg1), @0x5077e43c411dec5ef5464ae9b337c2644d0300140b9caecad860a14fd7a22711);
        deliver<T0>(0x2::coin::from_balance<T0>(v1, arg1), @0xd27e48a5973c33e70504393e97fe1a935780c8f780dfb8dcd1b12f7a0a8a6946);
        deliver<T1>(0x2::coin::from_balance<T1>(v2, arg1), @0xd27e48a5973c33e70504393e97fe1a935780c8f780dfb8dcd1b12f7a0a8a6946);
    }

    fun sale<T0, T1>(arg0: &mut Yard<T0, T1>, arg1: 0x2::coin::Coin<T1>, arg2: u64, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        let v0 = 0x2::clock::timestamp_ms(arg4);
        let v1 = 0x2::coin::value<T1>(&arg1);
        let v2 = curve<T0, T1>(arg0, false, v1, arg4);
        let v3 = if (v0 <= arg3) {
            if (arg2 > 0) {
                v2 >= arg2
            } else {
                false
            }
        } else {
            false
        };
        assert!(v3, 4);
        0x2::balance::join<T1>(&mut arg0.stock, 0x2::coin::into_balance<T1>(arg1));
        record<T0, T1>(arg0, false, v1, v0);
        let v4 = Trade{
            yard     : 0x2::object::id<Yard<T0, T1>>(arg0),
            owner    : 0x2::tx_context::sender(arg5),
            buying   : false,
            units    : v1,
            boom     : v2,
            retained : 0,
            reward   : 0,
            burn     : 0,
            at       : v0,
        };
        0x2::event::emit<Trade>(v4);
        0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg0.boom, v2), arg5)
    }

    public(friend) entry fun seed<T0>(arg0: 0x2::coin::Coin<T0>, arg1: 0x2::coin::Coin<0xe856eed89cd50fb342f5752c0fc5eaaf3946e3c107a172e4a469adc33a657994::scrap::SCRAP>, arg2: 0x2::coin::Coin<0xe856eed89cd50fb342f5752c0fc5eaaf3946e3c107a172e4a469adc33a657994::alloy::ALLOY>, arg3: 0x2::coin::Coin<0xe856eed89cd50fb342f5752c0fc5eaaf3946e3c107a172e4a469adc33a657994::dust::DUST>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        admin(arg5);
        let v0 = 0x2::clock::timestamp_ms(arg4);
        let v1 = 0x2::coin::split<T0>(&mut arg0, 100000000000, arg5);
        create<T0, 0xe856eed89cd50fb342f5752c0fc5eaaf3946e3c107a172e4a469adc33a657994::scrap::SCRAP>(v1, arg1, 12000000, v0, arg5);
        let v2 = 0x2::coin::split<T0>(&mut arg0, 100000000000, arg5);
        create<T0, 0xe856eed89cd50fb342f5752c0fc5eaaf3946e3c107a172e4a469adc33a657994::alloy::ALLOY>(v2, arg2, 3600000, v0, arg5);
        create<T0, 0xe856eed89cd50fb342f5752c0fc5eaaf3946e3c107a172e4a469adc33a657994::dust::DUST>(arg0, arg3, 1800000, v0, arg5);
    }

    public fun sell<T0, T1>(arg0: &mut Yard<T0, T1>, arg1: 0x2::coin::Coin<T1>, arg2: u64, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        assert!(!arg0.paused, 5);
        sale<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5)
    }

    public fun sell_v2<T0, T1>(arg0: &mut Yard<T0, T1>, arg1: 0x2::coin::Coin<T1>, arg2: u64, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        live<T0, T1>(arg0);
        sale<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5)
    }

    public(friend) entry fun sweep<T0, T1>(arg0: &mut Yard<T0, T1>, arg1: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg1) == @0x5077e43c411dec5ef5464ae9b337c2644d0300140b9caecad860a14fd7a22711 || 0x2::tx_context::sender(arg1) == @0xd27e48a5973c33e70504393e97fe1a935780c8f780dfb8dcd1b12f7a0a8a6946, 1);
        deliver<T0>(0x2::coin::from_balance<T0>(0x2::balance::withdraw_all<T0>(&mut arg0.burns), arg1), @0x0);
        deliver<T0>(0x2::coin::from_balance<T0>(0x2::balance::withdraw_all<T0>(&mut arg0.rewards), arg1), @0x5077e43c411dec5ef5464ae9b337c2644d0300140b9caecad860a14fd7a22711);
    }

    // decompiled from Move bytecode v7
}

