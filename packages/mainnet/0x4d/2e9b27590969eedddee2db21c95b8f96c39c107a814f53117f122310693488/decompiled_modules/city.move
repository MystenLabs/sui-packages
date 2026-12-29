module 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city {
    struct City<phantom T0> has key {
        id: 0x2::object::UID,
        genesis: u64,
        authority: vector<u8>,
        properties: u64,
        developments: u64,
        issued: u64,
        sealed: u64,
    }

    struct Index has copy, drop, store {
        day: u64,
    }

    struct Token has copy, drop, store {
        day: u64,
        slot: u64,
    }

    struct VaultKey<phantom T0> has copy, drop, store {
        day: u64,
    }

    struct VerdictKey has copy, drop, store {
        day: u64,
    }

    struct Vault<phantom T0> has store {
        deposited: u64,
        available: 0x2::balance::Balance<T0>,
        claimed: u64,
        rolled: bool,
    }

    struct Verdict has store {
        wallets: vector<address>,
        scores: vector<u64>,
        budget: vector<u64>,
        digest: vector<u8>,
        total: u128,
    }

    struct Certificate has drop {
        domain: vector<u8>,
        city: 0x2::object::ID,
        day: u64,
        wallets: vector<address>,
        scores: vector<u64>,
        budget: vector<u64>,
        digest: vector<u8>,
    }

    struct Deposit has copy, drop {
        day: u64,
        token: 0x1::type_name::TypeName,
        units: u64,
        contributor: address,
        rollover: bool,
    }

    struct Settlement has copy, drop {
        day: u64,
        count: u64,
        total: u128,
        digest: vector<u8>,
    }

    struct Paid has copy, drop {
        day: u64,
        token: 0x1::type_name::TypeName,
        units: u64,
        recipient: address,
    }

    struct KeyChanged has copy, drop {
        authority: vector<u8>,
    }

    public fun balance<T0, T1>(arg0: &City<T0>, arg1: u64) : u64 {
        let v0 = VaultKey<T1>{day: arg1};
        if (!0x2::dynamic_field::exists<VaultKey<T1>>(&arg0.id, v0)) {
            return 0
        };
        0x2::balance::value<T1>(&0x2::dynamic_field::borrow<VaultKey<T1>, Vault<T1>>(&arg0.id, v0).available)
    }

    public(friend) fun new<T0>(arg0: vector<u8>, arg1: &0x2::clock::Clock, arg2: &mut 0x2::tx_context::TxContext) : City<T0> {
        assert!(0x1::vector::length<u8>(&arg0) == 32, 1);
        City<T0>{
            id           : 0x2::object::new(arg2),
            genesis      : 0x2::clock::timestamp_ms(arg1) / 86400000,
            authority    : arg0,
            properties   : 0,
            developments : 0,
            issued       : 0,
            sealed       : 0,
        }
    }

    public fun claim<T0, T1>(arg0: &mut City<T0>, arg1: u64, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::clock::timestamp_ms(arg2) / 86400000;
        assert!(v0 > arg1 && v0 - arg1 <= 30, 4);
        let v1 = VerdictKey{day: arg1};
        assert!(0x2::dynamic_field::exists<VerdictKey>(&arg0.id, v1), 7);
        let v2 = 0x2::dynamic_field::borrow<VerdictKey, Verdict>(&arg0.id, v1);
        let v3 = 0x2::tx_context::sender(arg3);
        let (v4, v5) = 0x1::vector::index_of<address>(&v2.wallets, &v3);
        assert!(v4, 8);
        let v6 = v2.total;
        let v7 = VaultKey<T1>{day: arg1};
        assert!(0x2::dynamic_field::exists<VaultKey<T1>>(&arg0.id, v7), 12);
        let v8 = 0x2::dynamic_field::borrow_mut<VaultKey<T1>, Vault<T1>>(&mut arg0.id, v7);
        let v9 = 1 << (v5 as u8);
        assert!(!v8.rolled, 10);
        assert!(v8.claimed & v9 == 0, 9);
        let v10 = (((v8.deposited as u128) * (*0x1::vector::borrow<u64>(&v2.scores, v5) as u128) / v6) as u64);
        assert!(v10 > 0, 3);
        v8.claimed = v8.claimed | v9;
        0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(0x2::coin::from_balance<T1>(0x2::balance::split<T1>(&mut v8.available, v10), arg3), 0x2::tx_context::sender(arg3));
        let v11 = Paid{
            day       : arg1,
            token     : 0x1::type_name::with_original_ids<T1>(),
            units     : v10,
            recipient : 0x2::tx_context::sender(arg3),
        };
        0x2::event::emit<Paid>(v11);
    }

    fun credit<T0, T1>(arg0: &mut City<T0>, arg1: u64, arg2: 0x2::balance::Balance<T1>, arg3: address, arg4: bool) {
        let v0 = 0x2::balance::value<T1>(&arg2);
        assert!(v0 > 0, 3);
        let v1 = VaultKey<T1>{day: arg1};
        let v2 = 0x1::type_name::with_original_ids<T1>();
        if (!0x2::dynamic_field::exists<VaultKey<T1>>(&arg0.id, v1)) {
            let v3 = Index{day: arg1};
            if (!0x2::dynamic_field::exists<Index>(&arg0.id, v3)) {
                0x2::dynamic_field::add<Index, u64>(&mut arg0.id, v3, 0);
            };
            let v4 = 0x2::dynamic_field::borrow_mut<Index, u64>(&mut arg0.id, v3);
            let v5 = *v4;
            *v4 = v5 + 1;
            let v6 = Token{
                day  : arg1,
                slot : v5,
            };
            0x2::dynamic_field::add<Token, 0x1::type_name::TypeName>(&mut arg0.id, v6, v2);
            let v7 = Vault<T1>{
                deposited : v0,
                available : arg2,
                claimed   : 0,
                rolled    : false,
            };
            0x2::dynamic_field::add<VaultKey<T1>, Vault<T1>>(&mut arg0.id, v1, v7);
        } else {
            let v8 = 0x2::dynamic_field::borrow_mut<VaultKey<T1>, Vault<T1>>(&mut arg0.id, v1);
            assert!(!v8.rolled && v8.claimed == 0, 10);
            v8.deposited = v8.deposited + v0;
            0x2::balance::join<T1>(&mut v8.available, arg2);
        };
        let v9 = Deposit{
            day         : arg1,
            token       : v2,
            units       : v0,
            contributor : arg3,
            rollover    : arg4,
        };
        0x2::event::emit<Deposit>(v9);
    }

    public(friend) fun develop<T0>(arg0: &mut City<T0>) {
        arg0.developments = arg0.developments + 1;
    }

    public(friend) fun issued<T0>(arg0: &mut City<T0>) {
        arg0.issued = arg0.issued + 1;
    }

    public(friend) fun launch<T0>(arg0: City<T0>) {
        0x2::transfer::share_object<City<T0>>(arg0);
    }

    public(friend) fun pay<T0>(arg0: &mut City<T0>, arg1: u64, arg2: 0x2::coin::Coin<T0>, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        assert!(0x2::coin::value<T0>(&arg2) == arg1, 3);
        sponsor<T0, T0>(arg0, 0x2::clock::timestamp_ms(arg3) / 86400000, arg2, arg3, arg4);
    }

    public(friend) fun property<T0>(arg0: &mut City<T0>) {
        arg0.properties = arg0.properties + 1;
    }

    public fun roll<T0, T1>(arg0: &mut City<T0>, arg1: u64, arg2: &0x2::clock::Clock) {
        let v0 = 0x2::clock::timestamp_ms(arg2) / 86400000;
        assert!(arg1 < v0, 4);
        if (v0 - arg1 <= 30) {
            let v1 = VerdictKey{day: arg1};
            assert!(0x2::dynamic_field::exists<VerdictKey>(&arg0.id, v1), 7);
            assert!(0x1::vector::is_empty<address>(&0x2::dynamic_field::borrow<VerdictKey, Verdict>(&arg0.id, v1).wallets), 7);
        };
        let v2 = VaultKey<T1>{day: arg1};
        assert!(0x2::dynamic_field::exists<VaultKey<T1>>(&arg0.id, v2), 12);
        let v3 = 0x2::dynamic_field::borrow_mut<VaultKey<T1>, Vault<T1>>(&mut arg0.id, v2);
        assert!(!v3.rolled, 10);
        v3.rolled = true;
        let v4 = 0x2::balance::withdraw_all<T1>(&mut v3.available);
        if (0x2::balance::value<T1>(&v4) == 0) {
            0x2::balance::destroy_zero<T1>(v4);
        } else {
            credit<T0, T1>(arg0, v0, v4, @0x0, true);
        };
    }

    public(friend) fun rotate<T0>(arg0: &mut City<T0>, arg1: vector<u8>) {
        assert!(0x1::vector::is_empty<u8>(&arg1) || 0x1::vector::length<u8>(&arg1) == 32, 1);
        arg0.authority = arg1;
        let v0 = KeyChanged{authority: arg1};
        0x2::event::emit<KeyChanged>(v0);
    }

    public fun seal<T0>(arg0: &mut City<T0>, arg1: u64, arg2: vector<address>, arg3: vector<u64>, arg4: vector<u64>, arg5: vector<u8>, arg6: vector<u8>, arg7: &0x2::clock::Clock) {
        let v0 = 0x2::clock::timestamp_ms(arg7) / 86400000;
        let v1 = if (arg1 >= arg0.genesis) {
            if (v0 > arg1) {
                v0 - arg1 <= 30
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 4);
        let v2 = VerdictKey{day: arg1};
        if (0x2::dynamic_field::exists<VerdictKey>(&arg0.id, v2)) {
            let v3 = 0x2::dynamic_field::borrow<VerdictKey, Verdict>(&arg0.id, v2);
            let v4 = if (v3.digest == arg5) {
                if (v3.wallets == arg2) {
                    if (v3.scores == arg3) {
                        v3.budget == arg4
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            };
            assert!(v4, 11);
            return
        };
        let v5 = Certificate{
            domain  : b"takeoff/mainnet/day/v1",
            city    : 0x2::object::id<City<T0>>(arg0),
            day     : arg1,
            wallets : arg2,
            scores  : arg3,
            budget  : arg4,
            digest  : arg5,
        };
        verify<T0>(arg0, 0x1::bcs::to_bytes<Certificate>(&v5), arg6);
        store_result<T0>(arg0, arg1, arg2, arg3, arg4, arg5);
    }

    public fun sponsor<T0, T1>(arg0: &mut City<T0>, arg1: u64, arg2: 0x2::coin::Coin<T1>, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        let v0 = 0x2::clock::timestamp_ms(arg3) / 86400000;
        assert!(v0 <= arg1 && arg1 - v0 <= 365, 4);
        credit<T0, T1>(arg0, arg1, 0x2::coin::into_balance<T1>(arg2), 0x2::tx_context::sender(arg4), false);
    }

    fun store_result<T0>(arg0: &mut City<T0>, arg1: u64, arg2: vector<address>, arg3: vector<u64>, arg4: vector<u64>, arg5: vector<u8>) {
        let v0 = 0x1::vector::length<address>(&arg2);
        assert!(v0 <= 48 && v0 == 0x1::vector::length<u64>(&arg3), 5);
        assert!(0x1::vector::length<u8>(&arg5) == 32 && 0x1::vector::length<u64>(&arg4) == 3, 11);
        let v1 = 0;
        let v2 = 0;
        while (v2 < v0) {
            assert!(*0x1::vector::borrow<u64>(&arg3, v2) > 0 && *0x1::vector::borrow<address>(&arg2, v2) != @0x0, 5);
            let v3 = 0;
            while (v3 < v2) {
                assert!(*0x1::vector::borrow<address>(&arg2, v3) != *0x1::vector::borrow<address>(&arg2, v2), 6);
                v3 = v3 + 1;
            };
            v1 = v1 + (*0x1::vector::borrow<u64>(&arg3, v2) as u128);
            v2 = v2 + 1;
        };
        let v4 = VerdictKey{day: arg1};
        let v5 = Verdict{
            wallets : arg2,
            scores  : arg3,
            budget  : arg4,
            digest  : arg5,
            total   : v1,
        };
        0x2::dynamic_field::add<VerdictKey, Verdict>(&mut arg0.id, v4, v5);
        arg0.sealed = arg0.sealed + 1;
        let v6 = Settlement{
            day    : arg1,
            count  : v0,
            total  : v1,
            digest : arg5,
        };
        0x2::event::emit<Settlement>(v6);
    }

    public(friend) fun uid_mut<T0>(arg0: &mut City<T0>) : &mut 0x2::object::UID {
        &mut arg0.id
    }

    public(friend) fun verify<T0>(arg0: &City<T0>, arg1: vector<u8>, arg2: vector<u8>) {
        assert!(0x1::vector::length<u8>(&arg0.authority) == 32, 1);
        assert!(0x2::ed25519::ed25519_verify(&arg2, &arg0.authority, &arg1), 2);
    }

    // decompiled from Move bytecode v7
}

