module 0xc5a9d116959cb12848d745d7ee09150c7fe56e43df7d2a9b931190c0f84472f9::gate {
    public fun check_and_push_1(arg0: &0x99de5c967d8206ef4b75c0afab3df2a59eb02b05c282821db803831008ac25b4::state::State, arg1: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::state::State, arg2: vector<u8>, arg3: vector<u8>, arg4: &mut 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg5: u64, arg6: u64, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : u64 {
        let v0 = check_feed(0, 0, arg4, arg5, arg6, arg7);
        if (v0 == 0) {
            return 0
        };
        let v1 = verify_masked(v0, arg0, arg1, arg2, arg3, arg7);
        let v2 = 0x2::coin::zero<0x2::sui::SUI>(arg8);
        let v3 = &mut v1;
        let v4 = &mut v2;
        update_masked(v0, 0, arg1, v3, arg4, v4, 0, arg7, arg8);
        0x2::coin::destroy_zero<0x2::sui::SUI>(v2);
        destroy_opt(v1);
        v0
    }

    public fun check_and_push_2(arg0: &0x99de5c967d8206ef4b75c0afab3df2a59eb02b05c282821db803831008ac25b4::state::State, arg1: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::state::State, arg2: vector<u8>, arg3: vector<u8>, arg4: &mut 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg5: u64, arg6: &mut 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) : u64 {
        let v0 = check_feed(check_feed(0, 0, arg4, arg5, arg8, arg9), 1, arg6, arg7, arg8, arg9);
        if (v0 == 0) {
            return 0
        };
        let v1 = verify_masked(v0, arg0, arg1, arg2, arg3, arg9);
        let v2 = 0x2::coin::zero<0x2::sui::SUI>(arg10);
        let v3 = &mut v1;
        let v4 = &mut v2;
        update_masked(v0, 0, arg1, v3, arg4, v4, 0, arg9, arg10);
        let v5 = &mut v1;
        let v6 = &mut v2;
        update_masked(v0, 1, arg1, v5, arg6, v6, 0, arg9, arg10);
        0x2::coin::destroy_zero<0x2::sui::SUI>(v2);
        destroy_opt(v1);
        v0
    }

    public fun check_and_push_3(arg0: &0x99de5c967d8206ef4b75c0afab3df2a59eb02b05c282821db803831008ac25b4::state::State, arg1: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::state::State, arg2: vector<u8>, arg3: vector<u8>, arg4: &mut 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg5: u64, arg6: &mut 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg7: u64, arg8: &mut 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg9: u64, arg10: u64, arg11: &0x2::clock::Clock, arg12: &mut 0x2::tx_context::TxContext) : u64 {
        let v0 = check_feed(check_feed(check_feed(0, 0, arg4, arg5, arg10, arg11), 1, arg6, arg7, arg10, arg11), 2, arg8, arg9, arg10, arg11);
        if (v0 == 0) {
            return 0
        };
        let v1 = verify_masked(v0, arg0, arg1, arg2, arg3, arg11);
        let v2 = 0x2::coin::zero<0x2::sui::SUI>(arg12);
        let v3 = &mut v1;
        let v4 = &mut v2;
        update_masked(v0, 0, arg1, v3, arg4, v4, 0, arg11, arg12);
        let v5 = &mut v1;
        let v6 = &mut v2;
        update_masked(v0, 1, arg1, v5, arg6, v6, 0, arg11, arg12);
        let v7 = &mut v1;
        let v8 = &mut v2;
        update_masked(v0, 2, arg1, v7, arg8, v8, 0, arg11, arg12);
        0x2::coin::destroy_zero<0x2::sui::SUI>(v2);
        destroy_opt(v1);
        v0
    }

    public fun check_and_push_4(arg0: &0x99de5c967d8206ef4b75c0afab3df2a59eb02b05c282821db803831008ac25b4::state::State, arg1: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::state::State, arg2: vector<u8>, arg3: vector<u8>, arg4: &mut 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg5: u64, arg6: &mut 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg7: u64, arg8: &mut 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg9: u64, arg10: &mut 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg11: u64, arg12: u64, arg13: &0x2::clock::Clock, arg14: &mut 0x2::tx_context::TxContext) : u64 {
        let v0 = check_feed(check_feed(check_feed(check_feed(0, 0, arg4, arg5, arg12, arg13), 1, arg6, arg7, arg12, arg13), 2, arg8, arg9, arg12, arg13), 3, arg10, arg11, arg12, arg13);
        if (v0 == 0) {
            return 0
        };
        let v1 = verify_masked(v0, arg0, arg1, arg2, arg3, arg13);
        let v2 = 0x2::coin::zero<0x2::sui::SUI>(arg14);
        let v3 = &mut v1;
        let v4 = &mut v2;
        update_masked(v0, 0, arg1, v3, arg4, v4, 0, arg13, arg14);
        let v5 = &mut v1;
        let v6 = &mut v2;
        update_masked(v0, 1, arg1, v5, arg6, v6, 0, arg13, arg14);
        let v7 = &mut v1;
        let v8 = &mut v2;
        update_masked(v0, 2, arg1, v7, arg8, v8, 0, arg13, arg14);
        let v9 = &mut v1;
        let v10 = &mut v2;
        update_masked(v0, 3, arg1, v9, arg10, v10, 0, arg13, arg14);
        0x2::coin::destroy_zero<0x2::sui::SUI>(v2);
        destroy_opt(v1);
        v0
    }

    public fun check_and_push_paid_1(arg0: &0x99de5c967d8206ef4b75c0afab3df2a59eb02b05c282821db803831008ac25b4::state::State, arg1: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::state::State, arg2: vector<u8>, arg3: vector<u8>, arg4: &mut 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg5: u64, arg6: u64, arg7: u64, arg8: 0x2::funds_accumulator::Withdrawal<0x2::balance::Balance<0x2::sui::SUI>>, arg9: address, arg10: &0x2::clock::Clock, arg11: &mut 0x2::tx_context::TxContext) : u64 {
        let v0 = check_feed(0, 0, arg4, arg5, arg6, arg10);
        if (v0 == 0) {
            return 0
        };
        let v1 = redeem_for_mask(v0, arg7, arg8, arg11);
        let v2 = verify_masked(v0, arg0, arg1, arg2, arg3, arg10);
        let v3 = &mut v2;
        let v4 = &mut v1;
        update_masked(v0, 0, arg1, v3, arg4, v4, arg7, arg10, arg11);
        dispose_fee(v1, arg9);
        destroy_opt(v2);
        v0
    }

    public fun check_and_push_paid_2(arg0: &0x99de5c967d8206ef4b75c0afab3df2a59eb02b05c282821db803831008ac25b4::state::State, arg1: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::state::State, arg2: vector<u8>, arg3: vector<u8>, arg4: &mut 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg5: u64, arg6: &mut 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg7: u64, arg8: u64, arg9: u64, arg10: 0x2::funds_accumulator::Withdrawal<0x2::balance::Balance<0x2::sui::SUI>>, arg11: address, arg12: &0x2::clock::Clock, arg13: &mut 0x2::tx_context::TxContext) : u64 {
        let v0 = check_feed(check_feed(0, 0, arg4, arg5, arg8, arg12), 1, arg6, arg7, arg8, arg12);
        if (v0 == 0) {
            return 0
        };
        let v1 = redeem_for_mask(v0, arg9, arg10, arg13);
        let v2 = verify_masked(v0, arg0, arg1, arg2, arg3, arg12);
        let v3 = &mut v2;
        let v4 = &mut v1;
        update_masked(v0, 0, arg1, v3, arg4, v4, arg9, arg12, arg13);
        let v5 = &mut v2;
        let v6 = &mut v1;
        update_masked(v0, 1, arg1, v5, arg6, v6, arg9, arg12, arg13);
        dispose_fee(v1, arg11);
        destroy_opt(v2);
        v0
    }

    public fun check_and_push_paid_3(arg0: &0x99de5c967d8206ef4b75c0afab3df2a59eb02b05c282821db803831008ac25b4::state::State, arg1: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::state::State, arg2: vector<u8>, arg3: vector<u8>, arg4: &mut 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg5: u64, arg6: &mut 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg7: u64, arg8: &mut 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg9: u64, arg10: u64, arg11: u64, arg12: 0x2::funds_accumulator::Withdrawal<0x2::balance::Balance<0x2::sui::SUI>>, arg13: address, arg14: &0x2::clock::Clock, arg15: &mut 0x2::tx_context::TxContext) : u64 {
        let v0 = check_feed(check_feed(check_feed(0, 0, arg4, arg5, arg10, arg14), 1, arg6, arg7, arg10, arg14), 2, arg8, arg9, arg10, arg14);
        if (v0 == 0) {
            return 0
        };
        let v1 = redeem_for_mask(v0, arg11, arg12, arg15);
        let v2 = verify_masked(v0, arg0, arg1, arg2, arg3, arg14);
        let v3 = &mut v2;
        let v4 = &mut v1;
        update_masked(v0, 0, arg1, v3, arg4, v4, arg11, arg14, arg15);
        let v5 = &mut v2;
        let v6 = &mut v1;
        update_masked(v0, 1, arg1, v5, arg6, v6, arg11, arg14, arg15);
        let v7 = &mut v2;
        let v8 = &mut v1;
        update_masked(v0, 2, arg1, v7, arg8, v8, arg11, arg14, arg15);
        dispose_fee(v1, arg13);
        destroy_opt(v2);
        v0
    }

    public fun check_and_push_paid_4(arg0: &0x99de5c967d8206ef4b75c0afab3df2a59eb02b05c282821db803831008ac25b4::state::State, arg1: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::state::State, arg2: vector<u8>, arg3: vector<u8>, arg4: &mut 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg5: u64, arg6: &mut 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg7: u64, arg8: &mut 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg9: u64, arg10: &mut 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg11: u64, arg12: u64, arg13: u64, arg14: 0x2::funds_accumulator::Withdrawal<0x2::balance::Balance<0x2::sui::SUI>>, arg15: address, arg16: &0x2::clock::Clock, arg17: &mut 0x2::tx_context::TxContext) : u64 {
        let v0 = check_feed(check_feed(check_feed(check_feed(0, 0, arg4, arg5, arg12, arg16), 1, arg6, arg7, arg12, arg16), 2, arg8, arg9, arg12, arg16), 3, arg10, arg11, arg12, arg16);
        if (v0 == 0) {
            return 0
        };
        let v1 = redeem_for_mask(v0, arg13, arg14, arg17);
        let v2 = verify_masked(v0, arg0, arg1, arg2, arg3, arg16);
        let v3 = &mut v2;
        let v4 = &mut v1;
        update_masked(v0, 0, arg1, v3, arg4, v4, arg13, arg16, arg17);
        let v5 = &mut v2;
        let v6 = &mut v1;
        update_masked(v0, 1, arg1, v5, arg6, v6, arg13, arg16, arg17);
        let v7 = &mut v2;
        let v8 = &mut v1;
        update_masked(v0, 2, arg1, v7, arg8, v8, arg13, arg16, arg17);
        let v9 = &mut v2;
        let v10 = &mut v1;
        update_masked(v0, 3, arg1, v9, arg10, v10, arg13, arg16, arg17);
        dispose_fee(v1, arg15);
        destroy_opt(v2);
        v0
    }

    public fun check_feed(arg0: u64, arg1: u8, arg2: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg3: u64, arg4: u64, arg5: &0x2::clock::Clock) : u64 {
        assert!(arg1 < 64, 310);
        let v0 = 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::get_price_info_from_price_info_object(arg2);
        let v1 = 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_feed::get_price(0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::get_price_feed(&v0));
        let v2 = 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price::get_timestamp(&v1);
        let v3 = 0x2::clock::timestamp_ms(arg5) / 1000;
        let v4 = if (arg4 > 0) {
            if (v3 > v2) {
                v3 - v2 > arg4
            } else {
                false
            }
        } else {
            false
        };
        if (v2 < arg3 || v4) {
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

    public fun dispose_fee(arg0: 0x2::coin::Coin<0x2::sui::SUI>, arg1: address) {
        if (0x2::coin::value<0x2::sui::SUI>(&arg0) == 0) {
            0x2::coin::destroy_zero<0x2::sui::SUI>(arg0);
        } else {
            0x2::balance::send_funds<0x2::sui::SUI>(0x2::coin::into_balance<0x2::sui::SUI>(arg0), arg1);
        };
    }

    public fun redeem_for_mask(arg0: u64, arg1: u64, arg2: 0x2::funds_accumulator::Withdrawal<0x2::balance::Balance<0x2::sui::SUI>>, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0x2::sui::SUI> {
        let v0 = (0xc5a9d116959cb12848d745d7ee09150c7fe56e43df7d2a9b931190c0f84472f9::pnau::popcount(arg0) as u256) * (arg1 as u256);
        if (v0 == 0) {
            return 0x2::coin::zero<0x2::sui::SUI>(arg3)
        };
        if (v0 == 0x2::funds_accumulator::withdrawal_limit<0x2::balance::Balance<0x2::sui::SUI>>(&arg2)) {
            0x2::coin::redeem_funds<0x2::sui::SUI>(arg2, arg3)
        } else {
            0x2::coin::redeem_funds<0x2::sui::SUI>(0x2::funds_accumulator::withdrawal_split<0x2::balance::Balance<0x2::sui::SUI>>(&mut arg2, v0), arg3)
        }
    }

    public fun update_masked(arg0: u64, arg1: u8, arg2: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::state::State, arg3: &mut 0x1::option::Option<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::hot_potato_vector::HotPotatoVector<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfo>>, arg4: &mut 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg5: &mut 0x2::coin::Coin<0x2::sui::SUI>, arg6: u64, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        assert!(arg1 < 64, 310);
        if (arg0 >> arg1 & 1 == 0) {
            return
        };
        assert!(0x1::option::is_some<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::hot_potato_vector::HotPotatoVector<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfo>>(arg3), 311);
        let v0 = if (arg6 == 0) {
            0x2::coin::zero<0x2::sui::SUI>(arg8)
        } else {
            0x2::coin::split<0x2::sui::SUI>(arg5, arg6, arg8)
        };
        0x1::option::fill<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::hot_potato_vector::HotPotatoVector<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfo>>(arg3, 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::pyth::update_single_price_feed(arg2, 0x1::option::extract<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::hot_potato_vector::HotPotatoVector<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfo>>(arg3), arg4, v0, arg7));
    }

    public fun verify_masked(arg0: u64, arg1: &0x99de5c967d8206ef4b75c0afab3df2a59eb02b05c282821db803831008ac25b4::state::State, arg2: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::state::State, arg3: vector<u8>, arg4: vector<u8>, arg5: &0x2::clock::Clock) : 0x1::option::Option<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::hot_potato_vector::HotPotatoVector<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfo>> {
        if (arg0 == 0) {
            return 0x1::option::none<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::hot_potato_vector::HotPotatoVector<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfo>>()
        };
        0x1::option::some<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::hot_potato_vector::HotPotatoVector<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfo>>(0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::pyth::create_authenticated_price_infos_using_accumulator(arg2, 0xc5a9d116959cb12848d745d7ee09150c7fe56e43df7d2a9b931190c0f84472f9::pnau::slice_pnau(arg4, arg0), 0x99de5c967d8206ef4b75c0afab3df2a59eb02b05c282821db803831008ac25b4::vaa::parse_and_verify(arg1, arg3, arg5), arg5))
    }

    // decompiled from Move bytecode v7
}

