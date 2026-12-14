module 0x3ff9de33db46741d6b9abf0b02e3ea4c6f1815a3bfc2830c0fd9637c93089839::swap {
    struct Swapped has copy, drop {
        pool_id: 0x2::object::ID,
        x_to_y: bool,
        amount_in: u64,
        amount_out: u64,
        nonce: vector<u8>,
        sender: address,
    }

    public fun fill_amounts(arg0: u64, arg1: u64, arg2: u64) : (u64, u64) {
        let v0 = 0x1::u64::min(arg0, arg1);
        let v1 = (((arg2 as u128) * (v0 as u128) / (arg1 as u128)) as u64);
        assert!(v1 > 0, 8);
        (v0, v1)
    }

    fun is_low_s(arg0: &vector<u8>) : bool {
        let v0 = x"7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0";
        let v1 = 0;
        while (v1 < 32) {
            let v2 = *0x1::vector::borrow<u8>(arg0, 32 + v1);
            let v3 = *0x1::vector::borrow<u8>(&v0, v1);
            if (v2 < v3) {
                return true
            };
            if (v2 > v3) {
                return false
            };
            v1 = v1 + 1;
        };
        true
    }

    public fun quote_message<T0, T1>(arg0: 0x2::object::ID, arg1: u64, arg2: u64, arg3: u64, arg4: vector<u8>, arg5: 0x1::option::Option<address>) : vector<u8> {
        let v0 = b"FLOWX_PMM_V3";
        0x1::vector::append<u8>(&mut v0, 0x2::object::id_to_bytes(&arg0));
        let v1 = 0x1::type_name::with_original_ids<T0>();
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<vector<u8>>(0x1::ascii::as_bytes(0x1::type_name::as_string(&v1))));
        let v2 = 0x1::type_name::with_original_ids<T1>();
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<vector<u8>>(0x1::ascii::as_bytes(0x1::type_name::as_string(&v2))));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<u64>(&arg1));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<u64>(&arg2));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<u64>(&arg3));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<vector<u8>>(&arg4));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<0x1::option::Option<address>>(&arg5));
        v0
    }

    public fun swap_x_to_y<T0, T1>(arg0: &0x3ff9de33db46741d6b9abf0b02e3ea4c6f1815a3bfc2830c0fd9637c93089839::config::Config, arg1: &mut 0x3ff9de33db46741d6b9abf0b02e3ea4c6f1815a3bfc2830c0fd9637c93089839::pool::Pool<T0, T1>, arg2: &mut 0x2::coin::Coin<T0>, arg3: 0x3ff9de33db46741d6b9abf0b02e3ea4c6f1815a3bfc2830c0fd9637c93089839::quote::Quote<T0, T1>, arg4: vector<vector<u8>>, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T1> {
        let v0 = 0x3ff9de33db46741d6b9abf0b02e3ea4c6f1815a3bfc2830c0fd9637c93089839::quote::amount_in<T0, T1>(&arg3);
        let v1 = 0x3ff9de33db46741d6b9abf0b02e3ea4c6f1815a3bfc2830c0fd9637c93089839::quote::amount_out<T0, T1>(&arg3);
        let v2 = 0x3ff9de33db46741d6b9abf0b02e3ea4c6f1815a3bfc2830c0fd9637c93089839::quote::expiry_ms<T0, T1>(&arg3);
        let v3 = 0x2::clock::timestamp_ms(arg5);
        let v4 = 0x3ff9de33db46741d6b9abf0b02e3ea4c6f1815a3bfc2830c0fd9637c93089839::pool::signer_pubkey<T0, T1>(arg1);
        let v5 = verify<T0, T1>(arg0, 0x2::object::id<0x3ff9de33db46741d6b9abf0b02e3ea4c6f1815a3bfc2830c0fd9637c93089839::pool::Pool<T0, T1>>(arg1), &v4, v0, v1, v2, arg4, v3, 0x2::tx_context::sender(arg6));
        let (v6, v7) = fill_amounts(0x2::coin::value<T0>(arg2), v0, v1);
        let v8 = Swapped{
            pool_id    : 0x2::object::id<0x3ff9de33db46741d6b9abf0b02e3ea4c6f1815a3bfc2830c0fd9637c93089839::pool::Pool<T0, T1>>(arg1),
            x_to_y     : true,
            amount_in  : v6,
            amount_out : v7,
            nonce      : v5,
            sender     : 0x2::tx_context::sender(arg6),
        };
        0x2::event::emit<Swapped>(v8);
        0x2::coin::from_balance<T1>(0x3ff9de33db46741d6b9abf0b02e3ea4c6f1815a3bfc2830c0fd9637c93089839::pool::fill_x_to_y<T0, T1>(arg1, v5, v2, 0x2::balance::split<T0>(0x2::coin::balance_mut<T0>(arg2), v6), v7, v3), arg6)
    }

    public fun swap_y_to_x<T0, T1>(arg0: &0x3ff9de33db46741d6b9abf0b02e3ea4c6f1815a3bfc2830c0fd9637c93089839::config::Config, arg1: &mut 0x3ff9de33db46741d6b9abf0b02e3ea4c6f1815a3bfc2830c0fd9637c93089839::pool::Pool<T0, T1>, arg2: &mut 0x2::coin::Coin<T1>, arg3: 0x3ff9de33db46741d6b9abf0b02e3ea4c6f1815a3bfc2830c0fd9637c93089839::quote::Quote<T1, T0>, arg4: vector<vector<u8>>, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        let v0 = 0x3ff9de33db46741d6b9abf0b02e3ea4c6f1815a3bfc2830c0fd9637c93089839::quote::amount_in<T1, T0>(&arg3);
        let v1 = 0x3ff9de33db46741d6b9abf0b02e3ea4c6f1815a3bfc2830c0fd9637c93089839::quote::amount_out<T1, T0>(&arg3);
        let v2 = 0x3ff9de33db46741d6b9abf0b02e3ea4c6f1815a3bfc2830c0fd9637c93089839::quote::expiry_ms<T1, T0>(&arg3);
        let v3 = 0x2::clock::timestamp_ms(arg5);
        let v4 = 0x3ff9de33db46741d6b9abf0b02e3ea4c6f1815a3bfc2830c0fd9637c93089839::pool::signer_pubkey<T0, T1>(arg1);
        let v5 = verify<T1, T0>(arg0, 0x2::object::id<0x3ff9de33db46741d6b9abf0b02e3ea4c6f1815a3bfc2830c0fd9637c93089839::pool::Pool<T0, T1>>(arg1), &v4, v0, v1, v2, arg4, v3, 0x2::tx_context::sender(arg6));
        let (v6, v7) = fill_amounts(0x2::coin::value<T1>(arg2), v0, v1);
        let v8 = Swapped{
            pool_id    : 0x2::object::id<0x3ff9de33db46741d6b9abf0b02e3ea4c6f1815a3bfc2830c0fd9637c93089839::pool::Pool<T0, T1>>(arg1),
            x_to_y     : false,
            amount_in  : v6,
            amount_out : v7,
            nonce      : v5,
            sender     : 0x2::tx_context::sender(arg6),
        };
        0x2::event::emit<Swapped>(v8);
        0x2::coin::from_balance<T0>(0x3ff9de33db46741d6b9abf0b02e3ea4c6f1815a3bfc2830c0fd9637c93089839::pool::fill_y_to_x<T0, T1>(arg1, v5, v2, 0x2::balance::split<T1>(0x2::coin::balance_mut<T1>(arg2), v6), v7, v3), arg6)
    }

    fun verify<T0, T1>(arg0: &0x3ff9de33db46741d6b9abf0b02e3ea4c6f1815a3bfc2830c0fd9637c93089839::config::Config, arg1: 0x2::object::ID, arg2: &vector<u8>, arg3: u64, arg4: u64, arg5: u64, arg6: vector<vector<u8>>, arg7: u64, arg8: address) : vector<u8> {
        0x3ff9de33db46741d6b9abf0b02e3ea4c6f1815a3bfc2830c0fd9637c93089839::config::assert_active(arg0);
        assert!(arg7 <= arg5, 4);
        assert!(arg5 - arg7 <= 0x3ff9de33db46741d6b9abf0b02e3ea4c6f1815a3bfc2830c0fd9637c93089839::config::max_ttl_ms(arg0), 5);
        assert!(0x1::vector::length<vector<u8>>(&arg6) == 2 || 0x1::vector::length<vector<u8>>(&arg6) == 3, 0);
        let v0 = *0x1::vector::borrow<vector<u8>>(&arg6, 0);
        let v1 = *0x1::vector::borrow<vector<u8>>(&arg6, 1);
        let v2 = if (0x1::vector::length<vector<u8>>(&arg6) == 3) {
            assert!(0x1::vector::length<u8>(0x1::vector::borrow<vector<u8>>(&arg6, 2)) == 32, 0);
            let v3 = 0x2::address::from_bytes(*0x1::vector::borrow<vector<u8>>(&arg6, 2));
            assert!(v3 == arg8, 7);
            0x1::option::some<address>(v3)
        } else {
            0x1::option::none<address>()
        };
        assert!(0x1::vector::length<u8>(&v0) == 65, 0);
        assert!(0x1::vector::length<u8>(&v1) >= 16 && 0x1::vector::length<u8>(&v1) <= 32, 1);
        let v4 = b"";
        let v5 = 0;
        while (v5 < 64) {
            0x1::vector::push_back<u8>(&mut v4, *0x1::vector::borrow<u8>(&v0, v5));
            v5 = v5 + 1;
        };
        assert!(is_low_s(&v4), 2);
        let v6 = quote_message<T0, T1>(arg1, arg3, arg4, arg5, v1, v2);
        assert!(0x2::ecdsa_k1::secp256k1_verify(&v4, arg2, &v6, 0), 3);
        v1
    }

    // decompiled from Move bytecode v7
}

