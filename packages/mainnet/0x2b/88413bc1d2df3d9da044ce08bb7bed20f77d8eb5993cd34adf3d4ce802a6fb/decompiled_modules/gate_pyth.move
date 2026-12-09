module 0x2b88413bc1d2df3d9da044ce08bb7bed20f77d8eb5993cd34adf3d4ce802a6fb::gate_pyth {
    public fun check_feed(arg0: u64, arg1: u8, arg2: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg3: u64, arg4: u64, arg5: &0x2::clock::Clock) : u64 {
        assert!(arg1 < 64, 2);
        let v0 = 0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::get_price_info_from_price_info_object(arg2);
        let v1 = 0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_feed::get_price(0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::get_price_feed(&v0));
        if (should_update_ts(0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price::get_timestamp(&v1), 0x2::clock::timestamp_ms(arg5), arg3, arg4)) {
            arg0 | 1 << arg1
        } else {
            arg0
        }
    }

    public fun destroy_opt(arg0: 0x1::option::Option<0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::hot_potato_vector::HotPotatoVector<0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfo>>) {
        if (0x1::option::is_some<0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::hot_potato_vector::HotPotatoVector<0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfo>>(&arg0)) {
            0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::hot_potato_vector::destroy<0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfo>(0x1::option::destroy_some<0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::hot_potato_vector::HotPotatoVector<0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfo>>(arg0));
        } else {
            0x1::option::destroy_none<0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::hot_potato_vector::HotPotatoVector<0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfo>>(arg0);
        };
    }

    public fun dispose_fee(arg0: 0x2::coin::Coin<0x2::sui::SUI>, arg1: &0x2::tx_context::TxContext) {
        if (0x2::coin::value<0x2::sui::SUI>(&arg0) == 0) {
            0x2::coin::destroy_zero<0x2::sui::SUI>(arg0);
        } else {
            0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(arg0, 0x2::tx_context::sender(arg1));
        };
    }

    public fun dispose_fee_to_balance(arg0: 0x2::coin::Coin<0x2::sui::SUI>, arg1: &0x2::tx_context::TxContext) {
        if (0x2::coin::value<0x2::sui::SUI>(&arg0) == 0) {
            0x2::coin::destroy_zero<0x2::sui::SUI>(arg0);
        } else {
            0x2::balance::send_funds<0x2::sui::SUI>(0x2::coin::into_balance<0x2::sui::SUI>(arg0), 0x2::tx_context::sender(arg1));
        };
    }

    public fun redeem_for_mask(arg0: u64, arg1: 0x2::funds_accumulator::Withdrawal<0x2::balance::Balance<0x2::sui::SUI>>, arg2: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0x2::sui::SUI> {
        if (arg0 != 0) {
            0x2::coin::redeem_funds<0x2::sui::SUI>(arg1, arg2)
        } else {
            0x2::coin::zero<0x2::sui::SUI>(arg2)
        }
    }

    public fun should_update_ts(arg0: u64, arg1: u64, arg2: u64, arg3: u64) : bool {
        if (arg2 > 0 && arg0 < arg2) {
            return true
        };
        if (arg3 > 0) {
            return (arg1 as u128) >= (arg0 as u128) * 1000 + (arg3 as u128)
        };
        false
    }

    public fun slice_pnau(arg0: vector<u8>, arg1: u64) : vector<u8> {
        let v0 = 0x1::vector::length<u8>(&arg0);
        assert!(v0 >= 8, 1);
        let v1 = if (*0x1::vector::borrow<u8>(&arg0, 0) == 80) {
            if (*0x1::vector::borrow<u8>(&arg0, 1) == 78) {
                if (*0x1::vector::borrow<u8>(&arg0, 2) == 65) {
                    *0x1::vector::borrow<u8>(&arg0, 3) == 85
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 1);
        let v2 = 8 + (*0x1::vector::borrow<u8>(&arg0, 6) as u64);
        assert!(v2 + 2 <= v0, 1);
        let v3 = v2 + 2 + ((*0x1::vector::borrow<u8>(&arg0, v2) as u64) << 8 | (*0x1::vector::borrow<u8>(&arg0, v2 + 1) as u64));
        assert!(v3 < v0, 1);
        let v4 = (*0x1::vector::borrow<u8>(&arg0, v3) as u64);
        assert!(v4 > 0 && v4 <= 64, 1);
        let v5 = v3 + 1;
        let v6 = if (v4 == 64) {
            18446744073709551615
        } else {
            (1 << (v4 as u8)) - 1
        };
        assert!(arg1 & (18446744073709551615 ^ v6) == 0, 2);
        assert!(arg1 != 0, 1);
        if (arg1 == v6) {
            return arg0
        };
        let v7 = 0x1::vector::empty<u8>();
        let v8 = 0;
        while (v8 < v3) {
            0x1::vector::push_back<u8>(&mut v7, *0x1::vector::borrow<u8>(&arg0, v8));
            v8 = v8 + 1;
        };
        0x1::vector::push_back<u8>(&mut v7, 0);
        let v9 = 0;
        let v10 = 0;
        while (v10 < v4) {
            let v11 = v5;
            assert!(v5 + 2 <= v0, 1);
            let v12 = v5 + 2 + ((*0x1::vector::borrow<u8>(&arg0, v5) as u64) << 8 | (*0x1::vector::borrow<u8>(&arg0, v5 + 1) as u64));
            assert!(v12 < v0, 1);
            let v13 = v12 + 1 + (*0x1::vector::borrow<u8>(&arg0, v12) as u64) * 20;
            v5 = v13;
            assert!(v13 <= v0, 1);
            if (arg1 >> (v10 as u8) & 1 == 1) {
                let v14 = v11;
                while (v14 < v13) {
                    0x1::vector::push_back<u8>(&mut v7, *0x1::vector::borrow<u8>(&arg0, v14));
                    v14 = v14 + 1;
                };
                v9 = v9 + 1;
            };
            v10 = v10 + 1;
        };
        assert!(v5 == v0 && v9 > 0, 1);
        *0x1::vector::borrow_mut<u8>(&mut v7, v3) = v9;
        v7
    }

    public fun update_masked(arg0: u64, arg1: u8, arg2: &mut 0x2::coin::Coin<0x2::sui::SUI>, arg3: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::state::State, arg4: 0x1::option::Option<0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::hot_potato_vector::HotPotatoVector<0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfo>>, arg5: &mut 0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg6: u64, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : 0x1::option::Option<0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::hot_potato_vector::HotPotatoVector<0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfo>> {
        assert!(arg1 < 64, 2);
        if (arg0 >> arg1 & 1 == 1 && 0x1::option::is_some<0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::hot_potato_vector::HotPotatoVector<0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfo>>(&arg4)) {
            let v1 = 0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::pyth::get_total_update_fee(arg3, 1);
            let v2 = if (v1 > arg6) {
                v1
            } else {
                arg6
            };
            0x1::option::destroy_none<0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::hot_potato_vector::HotPotatoVector<0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfo>>(arg4);
            0x1::option::some<0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::hot_potato_vector::HotPotatoVector<0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfo>>(0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::pyth::update_single_price_feed(arg3, 0x1::option::extract<0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::hot_potato_vector::HotPotatoVector<0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfo>>(&mut arg4), arg5, 0x2::coin::split<0x2::sui::SUI>(arg2, v2, arg8), arg7))
        } else {
            arg4
        }
    }

    public fun verify_masked(arg0: u64, arg1: &0x5306f64e312b581766351c07af79c72fcb1cd25147157fdc2f8ad76de9a3fb6a::state::State, arg2: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::state::State, arg3: vector<u8>, arg4: vector<u8>, arg5: &0x2::clock::Clock) : 0x1::option::Option<0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::hot_potato_vector::HotPotatoVector<0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfo>> {
        if (arg0 != 0) {
            0x1::option::some<0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::hot_potato_vector::HotPotatoVector<0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfo>>(0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::pyth::create_authenticated_price_infos_using_accumulator(arg2, slice_pnau(arg4, arg0), 0x5306f64e312b581766351c07af79c72fcb1cd25147157fdc2f8ad76de9a3fb6a::vaa::parse_and_verify(arg1, arg3, arg5), arg5))
        } else {
            0x1::option::none<0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::hot_potato_vector::HotPotatoVector<0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfo>>()
        }
    }

    // decompiled from Move bytecode v7
}

