module 0xe5ded025b6c3ab81742368e7a9af18bb15015a96ad1fc515ea80355e9c3a799::commissions {
    struct Registry has key {
        id: 0x2::object::UID,
        city: 0x2::object::ID,
        issued: u64,
    }

    struct Commission<phantom T0> has key {
        id: 0x2::object::UID,
        city: 0x2::object::ID,
        number: u64,
        buyer: address,
        amount: u64,
        blocks: u64,
        recipe: vector<u64>,
        prices: vector<u64>,
        until: u64,
        day: u64,
        mandate: u8,
        target: u8,
        minimum: u8,
        cap: u8,
        status: u8,
        supplied: vector<u64>,
        on_hand: vector<u64>,
        suppliers: u64,
        settled: u64,
        wallets: vector<address>,
        awards: vector<u64>,
        delivered: u64,
        available: 0x2::balance::Balance<T0>,
    }

    struct Provider has store {
        units: vector<u64>,
        value: u64,
        settled: bool,
    }

    struct Opened has copy, drop {
        commission: 0x2::object::ID,
        number: u64,
        buyer: address,
        amount: u64,
        blocks: u64,
        recipe: vector<u64>,
        prices: vector<u64>,
        until: u64,
        day: u64,
        mandate: u8,
        target: u8,
        minimum: u8,
        cap: u8,
    }

    struct Supplied has copy, drop {
        commission: 0x2::object::ID,
        number: u64,
        supplier: address,
        kind: u8,
        units: u64,
        lot: 0x2::object::ID,
        value: u64,
        remaining: u64,
    }

    struct Resolved has copy, drop {
        commission: 0x2::object::ID,
        number: u64,
        buyer: address,
        amount: u64,
        status: u8,
        recipients: u64,
        largest: u64,
        digest: vector<u8>,
        sender: address,
    }

    struct Settled has copy, drop {
        commission: 0x2::object::ID,
        number: u64,
        supplier: address,
        units: vector<u64>,
        payment: u64,
        sender: address,
    }

    struct Sent has copy, drop {
        commission: 0x2::object::ID,
        number: u64,
        recipient: address,
        blocks: u64,
        sender: address,
    }

    fun blank() : vector<u64> {
        vector[0, 0, 0, 0]
    }

    public fun buy<T0>(arg0: &mut Registry, arg1: &0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::City<T0>, arg2: 0x2::coin::Coin<T0>, arg3: u64, arg4: vector<u64>, arg5: vector<u64>, arg6: u64, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::now(arg7);
        assert!(arg6 > v0 && arg6 - v0 <= 4320, 2);
        open<T0>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, 0, 0, 0, 1, 100, arg8);
    }

    fun check_cost(arg0: u64, arg1: &vector<u64>, arg2: &vector<u64>, arg3: u64) {
        let v0 = if (arg0 > 0) {
            if (0x1::vector::length<u64>(arg1) == 4) {
                0x1::vector::length<u64>(arg2) == 4
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 3);
        let v1 = (arg3 as u128);
        let v2 = 0;
        let v3 = 0;
        while (v3 < 4) {
            assert!(*0x1::vector::borrow<u64>(arg1, v3) == 0 == *0x1::vector::borrow<u64>(arg2, v3) == 0, 3);
            let v4 = (*0x1::vector::borrow<u64>(arg1, v3) as u128) * (arg0 as u128);
            assert!(v4 <= 18446744073709551615, 4);
            let v5 = v4 * (*0x1::vector::borrow<u64>(arg2, v3) as u128);
            assert!(v5 <= v1, 4);
            v1 = v1 - v5;
            if (v4 > 0) {
                v2 = v2 + 1;
            };
            v3 = v3 + 1;
        };
        assert!(v2 >= 2, 3);
        assert!(v1 == 0, 4);
    }

    fun complete<T0>(arg0: &Commission<T0>) : bool {
        let v0 = 0;
        while (v0 < 4) {
            if (*0x1::vector::borrow<u64>(&arg0.supplied, v0) != *0x1::vector::borrow<u64>(&arg0.recipe, v0) * arg0.blocks) {
                return false
            };
            v0 = v0 + 1;
        };
        true
    }

    public fun deliver<T0>(arg0: &mut Commission<T0>, arg1: address, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.status == 1, 13);
        let (v0, v1) = 0x1::vector::index_of<address>(&arg0.wallets, &arg1);
        assert!(v0 && *0x1::vector::borrow<u64>(&arg0.awards, v1) > 0, 16);
        let v2 = 1 << (v1 as u8);
        assert!(arg0.delivered & v2 == 0, 17);
        let v3 = *0x1::vector::borrow<u64>(&arg0.awards, v1);
        arg0.delivered = arg0.delivered | v2;
        let v4 = 0;
        while (v4 < 4) {
            let v5 = *0x1::vector::borrow<u64>(&arg0.recipe, v4) * v3;
            if (v5 > 0) {
                let v6 = extract<T0>(arg0, v4, v5, arg2);
                0x2::transfer::public_transfer<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Lot>(v6, arg1);
            };
            v4 = v4 + 1;
        };
        let v7 = Sent{
            commission : 0x2::object::id<Commission<T0>>(arg0),
            number     : arg0.number,
            recipient  : arg1,
            blocks     : v3,
            sender     : 0x2::tx_context::sender(arg2),
        };
        0x2::event::emit<Sent>(v7);
    }

    fun divide(arg0: u64, arg1: &vector<u64>) : vector<u64> {
        let v0 = vector[];
        let v1 = vector[];
        let v2 = 0;
        let v3 = 0;
        while (v3 < 0x1::vector::length<u64>(arg1)) {
            v2 = v2 + (*0x1::vector::borrow<u64>(arg1, v3) as u128);
            v3 = v3 + 1;
        };
        if (v2 == 0) {
            return v0
        };
        let v4 = arg0;
        let v5 = 0;
        while (v5 < 0x1::vector::length<u64>(arg1)) {
            let v6 = (arg0 as u128) * (*0x1::vector::borrow<u64>(arg1, v5) as u128);
            let v7 = ((v6 / v2) as u64);
            0x1::vector::push_back<u64>(&mut v0, v7);
            0x1::vector::push_back<u128>(&mut v1, v6 % v2);
            v4 = v4 - v7;
            v5 = v5 + 1;
        };
        while (v4 > 0) {
            let v8 = 0;
            let v9 = 1;
            while (v9 < 0x1::vector::length<u128>(&v1)) {
                v9 = v9 + 1;
            };
            *0x1::vector::borrow_mut<u64>(&mut v0, v8) = *0x1::vector::borrow<u64>(&v0, v8) + 1;
            *0x1::vector::borrow_mut<u128>(&mut v1, v8) = 0;
            v4 = v4 - 1;
        };
        v0
    }

    public fun expire<T0>(arg0: &mut Commission<T0>, arg1: &0x2::clock::Clock, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.status == 0 && 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::now(arg1) >= arg0.until, 13);
        let v0 = if (complete<T0>(arg0)) {
            assert!(arg0.day > 0 && 0x2::clock::timestamp_ms(arg1) / 86400000 > arg0.day + 7, 13);
            6
        } else {
            2
        };
        resolve<T0>(arg0, v0, 0, 0, b"", arg2);
    }

    fun extract<T0>(arg0: &mut Commission<T0>, arg1: u64, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Lot {
        let v0 = *0x1::vector::borrow<u64>(&arg0.on_hand, arg1) - arg2;
        *0x1::vector::borrow_mut<u64>(&mut arg0.on_hand, arg1) = v0;
        if (v0 == 0) {
            0x2::dynamic_field::remove<u8, 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Lot>(&mut arg0.id, ((arg1 + 1) as u8))
        } else {
            0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::split(0x2::dynamic_field::borrow_mut<u8, 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Lot>(&mut arg0.id, ((arg1 + 1) as u8)), arg2, arg3)
        }
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        register(0x2::object::id_from_address(@0x6dbfeb1551c7a92392d0f7b14840b2142eb499d9e0cd44f2d9b71aba948c80d0), arg0);
    }

    fun open<T0>(arg0: &mut Registry, arg1: &0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::City<T0>, arg2: 0x2::coin::Coin<T0>, arg3: u64, arg4: vector<u64>, arg5: vector<u64>, arg6: u64, arg7: u64, arg8: u8, arg9: u8, arg10: u8, arg11: u8, arg12: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.city == 0x2::object::id<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::City<T0>>(arg1), 1);
        let v0 = 0x2::coin::value<T0>(&arg2);
        check_cost(arg3, &arg4, &arg5, v0);
        let v1 = 0x2::tx_context::sender(arg12);
        arg0.issued = arg0.issued + 1;
        let v2 = arg0.issued;
        let v3 = Commission<T0>{
            id        : 0x2::object::new(arg12),
            city      : arg0.city,
            number    : v2,
            buyer     : v1,
            amount    : v0,
            blocks    : arg3,
            recipe    : arg4,
            prices    : arg5,
            until     : arg6,
            day       : arg7,
            mandate   : arg8,
            target    : arg9,
            minimum   : arg10,
            cap       : arg11,
            status    : 0,
            supplied  : blank(),
            on_hand   : blank(),
            suppliers : 0,
            settled   : 0,
            wallets   : vector[],
            awards    : vector[],
            delivered : 0,
            available : 0x2::coin::into_balance<T0>(arg2),
        };
        let v4 = 0x2::object::id<Commission<T0>>(&v3);
        0x2::dynamic_field::add<u64, 0x2::object::ID>(&mut arg0.id, v2, v4);
        let v5 = Opened{
            commission : v4,
            number     : v2,
            buyer      : v1,
            amount     : v0,
            blocks     : arg3,
            recipe     : arg4,
            prices     : arg5,
            until      : arg6,
            day        : arg7,
            mandate    : arg8,
            target     : arg9,
            minimum    : arg10,
            cap        : arg11,
        };
        0x2::event::emit<Opened>(v5);
        0x2::transfer::share_object<Commission<T0>>(v3);
    }

    public fun record<T0>(arg0: &mut Commission<T0>, arg1: &mut 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::City<T0>, arg2: vector<address>, arg3: vector<u64>, arg4: vector<u64>, arg5: vector<u8>, arg6: vector<u8>, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        let v0 = if (arg0.status == 0) {
            if (arg0.day > 0) {
                complete<T0>(arg0)
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 13);
        assert!(arg0.city == 0x2::object::id<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::City<T0>>(arg1), 1);
        let v1 = 0x2::clock::timestamp_ms(arg7) / 86400000;
        assert!(v1 > arg0.day && v1 <= arg0.day + 7, 2);
        0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::seal<T0>(arg1, arg0.day, arg2, arg3, arg4, arg5, arg6, arg7);
        let v2 = divide(arg0.blocks, &arg3);
        let (v3, v4, v5) = ruling(arg0.blocks, &v2, &arg4, arg0.mandate, arg0.target, arg0.minimum, arg0.cap);
        if (v3 == 1) {
            arg0.wallets = arg2;
            arg0.awards = v2;
        };
        resolve<T0>(arg0, v3, v4, v5, arg5, arg8);
    }

    fun register(arg0: 0x2::object::ID, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = Registry{
            id     : 0x2::object::new(arg1),
            city   : arg0,
            issued : 0,
        };
        0x2::transfer::share_object<Registry>(v0);
    }

    fun resolve<T0>(arg0: &mut Commission<T0>, arg1: u8, arg2: u64, arg3: u64, arg4: vector<u8>, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.status == 0 && arg1 != 0, 8);
        arg0.status = arg1;
        if (arg1 != 1) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(0x2::balance::withdraw_all<T0>(&mut arg0.available), arg5), arg0.buyer);
        };
        let v0 = Resolved{
            commission : 0x2::object::id<Commission<T0>>(arg0),
            number     : arg0.number,
            buyer      : arg0.buyer,
            amount     : arg0.amount,
            status     : arg1,
            recipients : arg2,
            largest    : arg3,
            digest     : arg4,
            sender     : 0x2::tx_context::sender(arg5),
        };
        0x2::event::emit<Resolved>(v0);
    }

    fun ruling(arg0: u64, arg1: &vector<u64>, arg2: &vector<u64>, arg3: u8, arg4: u8, arg5: u8, arg6: u8) : (u8, u64, u64) {
        let v0 = 0;
        let v1 = 0;
        let v2 = v1;
        let v3 = 0;
        while (v3 < 0x1::vector::length<u64>(arg1)) {
            let v4 = *0x1::vector::borrow<u64>(arg1, v3);
            if (v4 > 0) {
                v0 = v0 + 1;
            };
            if (v4 > v1) {
                v2 = v4;
            };
            v3 = v3 + 1;
        };
        let v5 = (*0x1::vector::borrow<u64>(arg2, 0) as u128) + (*0x1::vector::borrow<u64>(arg2, 1) as u128) + (*0x1::vector::borrow<u64>(arg2, 2) as u128);
        let v6 = if (arg3 != 0 && (v5 == 0 || (*0x1::vector::borrow<u64>(arg2, (arg3 as u64) - 1) as u128) * 100 < v5 * (arg4 as u128))) {
            3
        } else if (v0 < (arg5 as u64)) {
            4
        } else if ((v2 as u128) * 100 > (arg0 as u128) * (arg6 as u128)) {
            5
        } else {
            1
        };
        (v6, v0, v2)
    }

    public fun settle<T0>(arg0: &mut Commission<T0>, arg1: address, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.status != 0, 13);
        assert!(0x2::dynamic_field::exists<address>(&arg0.id, arg1), 14);
        let v0 = 0x2::dynamic_field::borrow_mut<address, Provider>(&mut arg0.id, arg1);
        assert!(!v0.settled, 15);
        v0.settled = true;
        let v1 = v0.units;
        let v2 = v0.value;
        arg0.settled = arg0.settled + 1;
        let v3 = if (arg0.status == 1) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg0.available, v2), arg2), arg1);
            v2
        } else {
            let v4 = 0;
            while (v4 < 4) {
                if (*0x1::vector::borrow<u64>(&v1, v4) > 0) {
                    let v5 = extract<T0>(arg0, v4, *0x1::vector::borrow<u64>(&v1, v4), arg2);
                    0x2::transfer::public_transfer<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Lot>(v5, arg1);
                };
                v4 = v4 + 1;
            };
            0
        };
        let v6 = Settled{
            commission : 0x2::object::id<Commission<T0>>(arg0),
            number     : arg0.number,
            supplier   : arg1,
            units      : v1,
            payment    : v3,
            sender     : 0x2::tx_context::sender(arg2),
        };
        0x2::event::emit<Settled>(v6);
    }

    public fun sponsor<T0>(arg0: &mut Registry, arg1: &0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::City<T0>, arg2: 0x2::coin::Coin<T0>, arg3: u64, arg4: vector<u64>, arg5: vector<u64>, arg6: u64, arg7: u8, arg8: u8, arg9: u8, arg10: u8, arg11: &0x2::clock::Clock, arg12: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::clock::timestamp_ms(arg11) / 86400000;
        assert!(arg6 > v0 && arg6 - v0 <= 365, 2);
        let v1 = if (arg7 == 0 && arg8 == 0) {
            true
        } else if (arg8 > 0) {
            if (arg7 == 1 && arg8 <= 60) {
                true
            } else if (arg7 == 2 && arg8 <= 55) {
                true
            } else {
                arg7 == 3 && arg8 <= 50
            }
        } else {
            false
        };
        assert!(v1, 5);
        let v2 = if (arg9 > 0) {
            if ((arg9 as u64) <= 48) {
                (arg9 as u64) <= arg3
            } else {
                false
            }
        } else {
            false
        };
        assert!(v2, 6);
        assert!(arg10 <= 100 && (arg3 as u128) * (arg10 as u128) / 100 * (48 as u128) >= (arg3 as u128), 7);
        open<T0>(arg0, arg1, arg2, arg3, arg4, arg5, (arg6 + 1) * 144, arg6, arg7, arg8, arg9, arg10, arg12);
    }

    public fun supply<T0>(arg0: &mut Commission<T0>, arg1: 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Lot, arg2: u64, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.status == 0 && 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::now(arg3) < arg0.until, 8);
        assert!(0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::lot_city(&arg1) == arg0.city, 1);
        let v0 = 0x2::tx_context::sender(arg4);
        assert!(v0 != arg0.buyer, 12);
        let v1 = 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::resource(&arg1);
        assert!(v1 >= 1 && v1 <= 4, 9);
        let v2 = (v1 as u64) - 1;
        let v3 = 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::units(&arg1);
        let v4 = *0x1::vector::borrow<u64>(&arg0.recipe, v2) * arg0.blocks - *0x1::vector::borrow<u64>(&arg0.supplied, v2);
        assert!(v3 > 0 && v3 <= v4, 10);
        let v5 = *0x1::vector::borrow<u64>(&arg0.prices, v2) * v3;
        assert!(arg2 == v5, 11);
        if (!0x2::dynamic_field::exists<address>(&arg0.id, v0)) {
            arg0.suppliers = arg0.suppliers + 1;
            0x2::dynamic_field::add<u64, address>(&mut arg0.id, arg0.suppliers, v0);
            let v6 = Provider{
                units   : blank(),
                value   : 0,
                settled : false,
            };
            0x2::dynamic_field::add<address, Provider>(&mut arg0.id, v0, v6);
        };
        let v7 = 0x2::dynamic_field::borrow_mut<address, Provider>(&mut arg0.id, v0);
        *0x1::vector::borrow_mut<u64>(&mut v7.units, v2) = *0x1::vector::borrow<u64>(&v7.units, v2) + v3;
        v7.value = v7.value + v5;
        let v8 = *0x1::vector::borrow<u64>(&arg0.supplied, v2) + v3;
        *0x1::vector::borrow_mut<u64>(&mut arg0.supplied, v2) = v8;
        *0x1::vector::borrow_mut<u64>(&mut arg0.on_hand, v2) = v8;
        if (0x2::dynamic_field::exists<u8>(&arg0.id, v1)) {
            0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::merge(0x2::dynamic_field::borrow_mut<u8, 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Lot>(&mut arg0.id, v1), arg1);
        } else {
            0x2::dynamic_field::add<u8, 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Lot>(&mut arg0.id, v1, arg1);
        };
        let v9 = Supplied{
            commission : 0x2::object::id<Commission<T0>>(arg0),
            number     : arg0.number,
            supplier   : v0,
            kind       : v1,
            units      : v3,
            lot        : 0x2::object::id<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Lot>(&arg1),
            value      : v5,
            remaining  : v4 - v3,
        };
        0x2::event::emit<Supplied>(v9);
        if (arg0.day == 0 && complete<T0>(arg0)) {
            let v10 = 0x1::vector::empty<address>();
            0x1::vector::push_back<address>(&mut v10, arg0.buyer);
            arg0.wallets = v10;
            let v11 = arg0.blocks;
            let v12 = 0x1::vector::empty<u64>();
            0x1::vector::push_back<u64>(&mut v12, v11);
            arg0.awards = v12;
            resolve<T0>(arg0, 1, 1, v11, b"", arg4);
        };
    }

    // decompiled from Move bytecode v7
}

