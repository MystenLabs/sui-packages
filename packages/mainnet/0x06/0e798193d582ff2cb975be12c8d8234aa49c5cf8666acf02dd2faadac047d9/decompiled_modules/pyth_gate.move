module 0x60e798193d582ff2cb975be12c8d8234aa49c5cf8666acf02dd2faadac047d9::pyth_gate {
    public fun check_feed(arg0: u64, arg1: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg2: u64, arg3: u8) : u64 {
        assert!(arg3 < 64, 201);
        let v0 = 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::get_price_info_from_price_info_object(arg1);
        let v1 = 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_feed::get_price(0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::get_price_feed(&v0));
        if (0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price::get_timestamp(&v1) < arg2) {
            arg0 | 1 << arg3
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

    public fun slice_pnau(arg0: vector<u8>, arg1: u64) : vector<u8> {
        let v0 = 0x1::vector::length<u8>(&arg0);
        assert!(v0 >= 4, 203);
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
        assert!(v1, 204);
        let v2 = 4;
        assert!(v2 < v0, 203);
        assert!(*0x1::vector::borrow<u8>(&arg0, v2) == 1, 205);
        let v3 = v2 + 1;
        assert!(v3 < v0, 203);
        let v4 = v3 + 1;
        assert!(v4 < v0, 203);
        let v5 = (*0x1::vector::borrow<u8>(&arg0, v4) as u64);
        let v6 = v4 + 1;
        assert!(v5 <= v0 - v6, 203);
        let v7 = v6 + v5;
        assert!(v7 < v0, 203);
        assert!(*0x1::vector::borrow<u8>(&arg0, v7) == 0, 206);
        let v8 = v7 + 1;
        assert!(2 <= v0 - v8, 203);
        let v9 = (*0x1::vector::borrow<u8>(&arg0, v8) as u64) << 8 | (*0x1::vector::borrow<u8>(&arg0, v8 + 1) as u64);
        let v10 = v8 + 2;
        assert!(v9 <= v0 - v10, 203);
        let v11 = v10 + v9;
        assert!(v11 < v0, 203);
        let v12 = (*0x1::vector::borrow<u8>(&arg0, v11) as u64);
        let v13 = v11 + 1;
        assert!(v12 > 0 && v12 <= 64, 203);
        let v14 = if (v12 == 64) {
            18446744073709551615
        } else {
            (1 << (v12 as u8)) - 1
        };
        let v15 = arg1 & v14;
        assert!(v15 != 0, 207);
        if (v15 == v14) {
            return arg0
        };
        let v16 = b"";
        let v17 = 0;
        while (v17 < v11) {
            0x1::vector::push_back<u8>(&mut v16, *0x1::vector::borrow<u8>(&arg0, v17));
            v17 = v17 + 1;
        };
        0x1::vector::push_back<u8>(&mut v16, 0);
        let v18 = 0;
        let v19 = 0;
        while (v19 < v12) {
            let v20 = v13;
            assert!(2 <= v0 - v13, 203);
            let v21 = (*0x1::vector::borrow<u8>(&arg0, v13) as u64) << 8 | (*0x1::vector::borrow<u8>(&arg0, v13 + 1) as u64);
            let v22 = v13 + 2;
            assert!(v21 <= v0 - v22, 203);
            let v23 = v22 + v21;
            assert!(v23 < v0, 203);
            let v24 = v23 + 1;
            let v25 = (*0x1::vector::borrow<u8>(&arg0, v23) as u64) * 20;
            assert!(v25 <= v0 - v24, 203);
            let v26 = v24 + v25;
            v13 = v26;
            if (v15 >> (v19 as u8) & 1 == 1) {
                let v27 = v20;
                while (v27 < v26) {
                    0x1::vector::push_back<u8>(&mut v16, *0x1::vector::borrow<u8>(&arg0, v27));
                    v27 = v27 + 1;
                };
                v18 = v18 + 1;
            };
            v19 = v19 + 1;
        };
        assert!(v13 == v0, 203);
        assert!(v18 > 0, 207);
        *0x1::vector::borrow_mut<u8>(&mut v16, v11) = (v18 as u8);
        v16
    }

    public fun update_masked(arg0: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::state::State, arg1: 0x1::option::Option<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::hot_potato_vector::HotPotatoVector<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfo>>, arg2: &mut 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg3: &0x2::clock::Clock, arg4: u64, arg5: u8, arg6: &mut 0x2::tx_context::TxContext) : 0x1::option::Option<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::hot_potato_vector::HotPotatoVector<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfo>> {
        assert!(arg5 < 64, 201);
        if (arg4 >> arg5 & 1 == 0) {
            return arg1
        };
        assert!(0x1::option::is_some<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::hot_potato_vector::HotPotatoVector<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfo>>(&arg1), 202);
        0x1::option::some<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::hot_potato_vector::HotPotatoVector<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfo>>(0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::pyth::update_single_price_feed(arg0, 0x1::option::destroy_some<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::hot_potato_vector::HotPotatoVector<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfo>>(arg1), arg2, 0x2::coin::zero<0x2::sui::SUI>(arg6), arg3))
    }

    public fun verify_masked(arg0: &0x99de5c967d8206ef4b75c0afab3df2a59eb02b05c282821db803831008ac25b4::state::State, arg1: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::state::State, arg2: vector<u8>, arg3: vector<u8>, arg4: u64, arg5: &0x2::clock::Clock) : 0x1::option::Option<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::hot_potato_vector::HotPotatoVector<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfo>> {
        if (arg4 == 0) {
            return 0x1::option::none<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::hot_potato_vector::HotPotatoVector<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfo>>()
        };
        0x1::option::some<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::hot_potato_vector::HotPotatoVector<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfo>>(0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::pyth::create_authenticated_price_infos_using_accumulator(arg1, slice_pnau(arg3, arg4), 0x99de5c967d8206ef4b75c0afab3df2a59eb02b05c282821db803831008ac25b4::vaa::parse_and_verify(arg0, arg2, arg5), arg5))
    }

    // decompiled from Move bytecode v7
}

