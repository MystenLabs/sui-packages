module 0x838eed4e8f5546ed01a5ce7d68d542f90308de80882a17d930d86c68ec5a4909::gate {
    public fun check_feed(arg0: u64, arg1: u8, arg2: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg3: u64, arg4: u64, arg5: &0x2::clock::Clock) : u64 {
        assert!(arg1 < 64, 1);
        let v0 = 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::get_price_info_from_price_info_object(arg2);
        let v1 = 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_feed::get_price(0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::get_price_feed(&v0));
        if (needs_update(0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price::get_timestamp(&v1), 0x2::clock::timestamp_ms(arg5), arg3, arg4)) {
            arg0 | 1 << arg1
        } else {
            arg0
        }
    }

    public fun destroy_opt(arg0: 0x1::option::Option<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::hot_potato_vector::HotPotatoVector<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfo>>) {
        if (0x1::option::is_some<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::hot_potato_vector::HotPotatoVector<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfo>>(&arg0)) {
            0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::hot_potato_vector::destroy<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfo>(0x1::option::destroy_some<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::hot_potato_vector::HotPotatoVector<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfo>>(arg0));
        } else {
            0x1::option::destroy_none<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::hot_potato_vector::HotPotatoVector<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfo>>(arg0);
        };
    }

    public(friend) fun needs_update(arg0: u64, arg1: u64, arg2: u64, arg3: u64) : bool {
        if (arg2 > 0 && arg0 < arg2) {
            return true
        };
        arg3 > 0 && (arg1 as u128) >= (arg0 as u128) * 1000 + (arg3 as u128)
    }

    public(friend) fun slice_pnau(arg0: vector<u8>, arg1: u64) : vector<u8> {
        let v0 = 0x1::vector::length<u8>(&arg0);
        let v1 = if (v0 >= 8) {
            if (*0x1::vector::borrow<u8>(&arg0, 0) == 80) {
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
            }
        } else {
            false
        };
        assert!(v1, 2);
        let v2 = 7 + (*0x1::vector::borrow<u8>(&arg0, 6) as u64) + 1;
        assert!(v2 + 2 <= v0, 2);
        let v3 = v2 + 2 + u16_at(&arg0, v2);
        assert!(v3 < v0, 2);
        let v4 = *0x1::vector::borrow<u8>(&arg0, v3);
        assert!(v4 > 0 && v4 <= 64, 2);
        let v5 = if (v4 == 64) {
            18446744073709551615
        } else {
            (1 << v4) - 1
        };
        assert!(arg1 != 0 && arg1 & (v5 ^ 18446744073709551615) == 0, 3);
        if (arg1 == v5) {
            return arg0
        };
        let v6 = b"";
        let v7 = 0;
        while (v7 < v3) {
            0x1::vector::push_back<u8>(&mut v6, *0x1::vector::borrow<u8>(&arg0, v7));
            v7 = v7 + 1;
        };
        0x1::vector::push_back<u8>(&mut v6, 0);
        let v8 = 0;
        let v9 = v3 + 1;
        let v10 = 0;
        while (v10 < v4) {
            let v11 = v9;
            assert!(v9 + 2 <= v0, 2);
            let v12 = v9 + 2 + u16_at(&arg0, v9);
            assert!(v12 < v0, 2);
            let v13 = v12 + 1 + (*0x1::vector::borrow<u8>(&arg0, v12) as u64) * 20;
            v9 = v13;
            assert!(v13 <= v0, 2);
            if (arg1 >> v10 & 1 == 1) {
                let v14 = v11;
                while (v14 < v13) {
                    0x1::vector::push_back<u8>(&mut v6, *0x1::vector::borrow<u8>(&arg0, v14));
                    v14 = v14 + 1;
                };
                v8 = v8 + 1;
            };
            v10 = v10 + 1;
        };
        assert!(v9 == v0, 2);
        *0x1::vector::borrow_mut<u8>(&mut v6, v3) = v8;
        v6
    }

    fun u16_at(arg0: &vector<u8>, arg1: u64) : u64 {
        (*0x1::vector::borrow<u8>(arg0, arg1) as u64) << 8 | (*0x1::vector::borrow<u8>(arg0, arg1 + 1) as u64)
    }

    public fun update_masked(arg0: u64, arg1: u8, arg2: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::state::State, arg3: 0x1::option::Option<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::hot_potato_vector::HotPotatoVector<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfo>>, arg4: &mut 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : 0x1::option::Option<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::hot_potato_vector::HotPotatoVector<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfo>> {
        assert!(arg1 < 64, 1);
        if (arg0 >> arg1 & 1 == 0 || 0x1::option::is_none<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::hot_potato_vector::HotPotatoVector<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfo>>(&arg3)) {
            return arg3
        };
        assert!(0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::state::get_base_update_fee(arg2) == 0, 4);
        0x1::option::some<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::hot_potato_vector::HotPotatoVector<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfo>>(0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::pyth::update_single_price_feed(arg2, 0x1::option::destroy_some<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::hot_potato_vector::HotPotatoVector<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfo>>(arg3), arg4, 0x2::coin::zero<0x2::sui::SUI>(arg6), arg5))
    }

    public fun verify_masked(arg0: u64, arg1: &0x99de5c967d8206ef4b75c0afab3df2a59eb02b05c282821db803831008ac25b4::state::State, arg2: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::state::State, arg3: vector<u8>, arg4: vector<u8>, arg5: &0x2::clock::Clock) : 0x1::option::Option<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::hot_potato_vector::HotPotatoVector<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfo>> {
        if (arg0 == 0) {
            return 0x1::option::none<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::hot_potato_vector::HotPotatoVector<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfo>>()
        };
        0x1::option::some<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::hot_potato_vector::HotPotatoVector<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfo>>(0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::pyth::create_authenticated_price_infos_using_accumulator(arg2, slice_pnau(arg4, arg0), 0x99de5c967d8206ef4b75c0afab3df2a59eb02b05c282821db803831008ac25b4::vaa::parse_and_verify(arg1, arg3, arg5), arg5))
    }

    // decompiled from Move bytecode v7
}

