module 0x7daa38916835afff88285952c34d6269328e9ed5957f80390ce8a689da1e377d::prizes {
    struct Registry has key {
        id: 0x2::object::UID,
        city: 0x2::object::ID,
        issued: u64,
    }

    struct Prize<phantom T0> has key {
        id: 0x2::object::UID,
        city: 0x2::object::ID,
        number: u64,
        sponsor: address,
        amount: u64,
        first: u64,
        days: u8,
        mandate: u8,
        target: u8,
        minimum: u8,
        cap: u8,
        counted: u8,
        numerator: u128,
        denominator: u128,
        wallets: vector<address>,
        lows: vector<u64>,
        status: u8,
        awards: vector<u64>,
        paid: u64,
        available: 0x2::balance::Balance<T0>,
    }

    struct Funded has copy, drop {
        number: u64,
        prize: 0x2::object::ID,
        sponsor: address,
        token: 0x1::type_name::TypeName,
        amount: u64,
        first: u64,
        days: u8,
        mandate: u8,
        target: u8,
        minimum: u8,
        cap: u8,
    }

    struct Counted has copy, drop {
        number: u64,
        prize: 0x2::object::ID,
        day: u64,
        digest: vector<u8>,
        remaining: u64,
    }

    struct Decided has copy, drop {
        number: u64,
        prize: 0x2::object::ID,
        status: u8,
        recipients: u64,
        largest: u64,
    }

    struct Sent has copy, drop {
        number: u64,
        prize: 0x2::object::ID,
        recipient: address,
        units: u64,
        sender: address,
    }

    struct Returned has copy, drop {
        number: u64,
        prize: 0x2::object::ID,
        sponsor: address,
        units: u64,
        reason: u8,
        sender: address,
    }

    fun count<T0>(arg0: &mut Prize<T0>, arg1: &vector<address>, arg2: &vector<u64>, arg3: &vector<u64>) {
        arg0.denominator = arg0.denominator + (*0x1::vector::borrow<u64>(arg3, 0) as u128) + (*0x1::vector::borrow<u64>(arg3, 1) as u128) + (*0x1::vector::borrow<u64>(arg3, 2) as u128);
        if (arg0.mandate != 0) {
            arg0.numerator = arg0.numerator + (*0x1::vector::borrow<u64>(arg3, (arg0.mandate as u64) - 1) as u128);
        };
        let v0 = 0;
        let v1 = 0;
        while (v1 < 0x1::vector::length<u64>(arg2)) {
            v0 = v0 + (*0x1::vector::borrow<u64>(arg2, v1) as u128);
            v1 = v1 + 1;
        };
        let v2 = arg0.counted == 0;
        let v3 = if (v2) {
            arg1
        } else {
            &arg0.wallets
        };
        let v4 = vector[];
        let v5 = vector[];
        let v6 = 0;
        while (v6 < 0x1::vector::length<address>(v3)) {
            let v7 = *0x1::vector::borrow<address>(v3, v6);
            let (v8, v9) = if (v2) {
                (true, v6)
            } else {
                0x1::vector::index_of<address>(arg1, &v7)
            };
            if (v8) {
                let v10 = (((*0x1::vector::borrow<u64>(arg2, v9) as u128) * 1000000000 / v0) as u64);
                let v11 = if (v10 == 0) {
                    1
                } else {
                    v10
                };
                let v12 = if (v2 || v11 < *0x1::vector::borrow<u64>(&arg0.lows, v6)) {
                    v11
                } else {
                    *0x1::vector::borrow<u64>(&arg0.lows, v6)
                };
                0x1::vector::push_back<address>(&mut v4, v7);
                0x1::vector::push_back<u64>(&mut v5, v12);
            };
            v6 = v6 + 1;
        };
        arg0.wallets = v4;
        arg0.lows = v5;
        arg0.counted = arg0.counted + 1;
    }

    fun decide<T0>(arg0: &mut Prize<T0>) {
        let v0 = divide(arg0.amount, &arg0.lows);
        let v1 = 0;
        let v2 = 0;
        let v3 = 0;
        while (v3 < 0x1::vector::length<u64>(&v0)) {
            if (*0x1::vector::borrow<u64>(&v0, v3) > 0) {
                v1 = v1 + 1;
            };
            if (*0x1::vector::borrow<u64>(&v0, v3) > v2) {
                v2 = *0x1::vector::borrow<u64>(&v0, v3);
            };
            v3 = v3 + 1;
        };
        let v4 = if (arg0.mandate != 0 && (arg0.denominator == 0 || arg0.numerator * 100 < arg0.denominator * (arg0.target as u128))) {
            2
        } else if (v1 < (arg0.minimum as u64)) {
            3
        } else if ((v2 as u128) * 100 > (arg0.amount as u128) * (arg0.cap as u128)) {
            4
        } else {
            1
        };
        arg0.status = v4;
        if (v4 == 1) {
            arg0.awards = v0;
        };
        let v5 = Decided{
            number     : arg0.number,
            prize      : 0x2::object::id<Prize<T0>>(arg0),
            status     : v4,
            recipients : v1,
            largest    : v2,
        };
        0x2::event::emit<Decided>(v5);
    }

    public fun deliver<T0>(arg0: &mut Prize<T0>, arg1: address, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.status == 1, 10);
        let (v0, v1) = 0x1::vector::index_of<address>(&arg0.wallets, &arg1);
        assert!(v0 && *0x1::vector::borrow<u64>(&arg0.awards, v1) != 0, 11);
        let v2 = 1 << (v1 as u8);
        assert!(arg0.paid & v2 == 0, 12);
        let v3 = *0x1::vector::borrow<u64>(&arg0.awards, v1);
        arg0.paid = arg0.paid | v2;
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg0.available, v3), arg2), arg1);
        let v4 = Sent{
            number    : arg0.number,
            prize     : 0x2::object::id<Prize<T0>>(arg0),
            recipient : arg1,
            units     : v3,
            sender    : 0x2::tx_context::sender(arg2),
        };
        0x2::event::emit<Sent>(v4);
    }

    fun divide(arg0: u64, arg1: &vector<u64>) : vector<u64> {
        if (0x1::vector::is_empty<u64>(arg1)) {
            return vector[]
        };
        let v0 = 0;
        let v1 = 0;
        while (v1 < 0x1::vector::length<u64>(arg1)) {
            v0 = v0 + (*0x1::vector::borrow<u64>(arg1, v1) as u128);
            v1 = v1 + 1;
        };
        let v2 = arg0;
        let v3 = vector[];
        let v4 = vector[];
        let v5 = 0;
        while (v5 < 0x1::vector::length<u64>(arg1)) {
            let v6 = (arg0 as u128) * (*0x1::vector::borrow<u64>(arg1, v5) as u128);
            let v7 = ((v6 / v0) as u64);
            v2 = v2 - v7;
            0x1::vector::push_back<u64>(&mut v3, v7);
            0x1::vector::push_back<u128>(&mut v4, v6 % v0);
            v5 = v5 + 1;
        };
        while (v2 > 0) {
            let v8 = 0;
            let v9 = 1;
            while (v9 < 0x1::vector::length<u128>(&v4)) {
                v9 = v9 + 1;
            };
            *0x1::vector::borrow_mut<u64>(&mut v3, v8) = *0x1::vector::borrow<u64>(&v3, v8) + 1;
            *0x1::vector::borrow_mut<u128>(&mut v4, v8) = 0;
            v2 = v2 - 1;
        };
        v3
    }

    public fun fund<T0>(arg0: &mut Registry, arg1: 0x2::coin::Coin<T0>, arg2: u64, arg3: u8, arg4: u8, arg5: u8, arg6: u8, arg7: u8, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::clock::timestamp_ms(arg8) / 86400000;
        assert!(v0 < arg2 && arg2 - v0 <= 365, 1);
        assert!(arg3 >= 2 && arg3 <= 7, 2);
        let v1 = if (arg4 == 0 && arg5 == 0) {
            true
        } else if (arg5 > 0) {
            if (arg4 == 1 && arg5 <= 60) {
                true
            } else if (arg4 == 2 && arg5 <= 55) {
                true
            } else {
                arg4 == 3 && arg5 <= 50
            }
        } else {
            false
        };
        assert!(v1, 3);
        let v2 = 0x2::coin::value<T0>(&arg1);
        assert!(arg6 > 0 && (arg6 as u64) <= 48, 4);
        assert!(v2 >= (arg6 as u64), 6);
        assert!(arg7 <= 100 && (v2 as u128) * (arg7 as u128) / 100 * (48 as u128) >= (v2 as u128), 5);
        let v3 = 0x2::tx_context::sender(arg9);
        arg0.issued = arg0.issued + 1;
        let v4 = arg0.issued;
        let v5 = Prize<T0>{
            id          : 0x2::object::new(arg9),
            city        : arg0.city,
            number      : v4,
            sponsor     : v3,
            amount      : v2,
            first       : arg2,
            days        : arg3,
            mandate     : arg4,
            target      : arg5,
            minimum     : arg6,
            cap         : arg7,
            counted     : 0,
            numerator   : 0,
            denominator : 0,
            wallets     : vector[],
            lows        : vector[],
            status      : 0,
            awards      : vector[],
            paid        : 0,
            available   : 0x2::coin::into_balance<T0>(arg1),
        };
        let v6 = 0x2::object::id<Prize<T0>>(&v5);
        0x2::dynamic_field::add<u64, 0x2::object::ID>(&mut arg0.id, v4, v6);
        let v7 = Funded{
            number  : v4,
            prize   : v6,
            sponsor : v3,
            token   : 0x1::type_name::with_original_ids<T0>(),
            amount  : v2,
            first   : arg2,
            days    : arg3,
            mandate : arg4,
            target  : arg5,
            minimum : arg6,
            cap     : arg7,
        };
        0x2::event::emit<Funded>(v7);
        0x2::transfer::share_object<Prize<T0>>(v5);
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        register(0x2::object::id_from_address(@0x6dbfeb1551c7a92392d0f7b14840b2142eb499d9e0cd44f2d9b71aba948c80d0), arg0);
    }

    public fun record<T0, T1>(arg0: &mut Prize<T1>, arg1: &mut 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::City<T0>, arg2: u64, arg3: vector<address>, arg4: vector<u64>, arg5: vector<u64>, arg6: vector<u8>, arg7: vector<u8>, arg8: &0x2::clock::Clock) {
        assert!(0x2::object::id<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::City<T0>>(arg1) == arg0.city, 7);
        assert!(arg0.status == 0, 9);
        assert!(arg0.first + (arg0.counted as u64) == arg2, 8);
        assert!(0x2::clock::timestamp_ms(arg8) / 86400000 <= arg0.first + 30, 14);
        0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::seal<T0>(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8);
        count<T1>(arg0, &arg3, &arg4, &arg5);
        let v0 = Counted{
            number    : arg0.number,
            prize     : 0x2::object::id<Prize<T1>>(arg0),
            day       : arg2,
            digest    : arg6,
            remaining : 0x1::vector::length<address>(&arg0.wallets),
        };
        0x2::event::emit<Counted>(v0);
        if (arg0.counted == arg0.days) {
            decide<T1>(arg0);
        };
    }

    public fun refund<T0>(arg0: &mut Prize<T0>, arg1: &0x2::clock::Clock, arg2: &mut 0x2::tx_context::TxContext) {
        if (arg0.status == 0 && 0x2::clock::timestamp_ms(arg1) / 86400000 > arg0.first + 30) {
            arg0.status = 5;
        };
        assert!(arg0.status > 1 && 0x2::balance::value<T0>(&arg0.available) > 0, 13);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(0x2::balance::withdraw_all<T0>(&mut arg0.available), arg2), arg0.sponsor);
        let v0 = Returned{
            number  : arg0.number,
            prize   : 0x2::object::id<Prize<T0>>(arg0),
            sponsor : arg0.sponsor,
            units   : arg0.amount,
            reason  : arg0.status,
            sender  : 0x2::tx_context::sender(arg2),
        };
        0x2::event::emit<Returned>(v0);
    }

    fun register(arg0: 0x2::object::ID, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = Registry{
            id     : 0x2::object::new(arg1),
            city   : arg0,
            issued : 0,
        };
        0x2::transfer::share_object<Registry>(v0);
    }

    // decompiled from Move bytecode v7
}

