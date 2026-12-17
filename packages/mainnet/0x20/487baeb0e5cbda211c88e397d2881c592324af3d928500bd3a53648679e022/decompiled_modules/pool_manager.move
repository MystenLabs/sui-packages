module 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool_manager {
    public fun swap<T0, T1>(arg0: &mut 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::Pool<T0, T1>, arg1: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::VersionConfig, arg2: 0x2::coin::Coin<T0>, arg3: 0x2::coin::Coin<T1>, arg4: u64, arg5: bool, arg6: bool, arg7: u64, arg8: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::SqrtPriceX64, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>) {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::assert_current(arg1);
        assert_allowed<T0, T1>(arg0, arg1, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pause::swap());
        let (v0, v1, v2) = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::swap<T0, T1>(arg0, 0x2::coin::into_balance<T0>(arg2), 0x2::coin::into_balance<T1>(arg3), 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::new_swap_params(arg4, arg5, arg6, arg8), arg9);
        let v3 = v2;
        assert!(meets_minimum_out(&v3, arg7), 13835058424649351169);
        (0x2::coin::from_balance<T0>(v0, arg10), 0x2::coin::from_balance<T1>(v1, arg10))
    }

    public fun add_liquidity<T0, T1>(arg0: &mut 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::Pool<T0, T1>, arg1: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::VersionConfig, arg2: &mut 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::Position<T0, T1>, arg3: u128, arg4: 0x2::coin::Coin<T0>, arg5: 0x2::coin::Coin<T1>, arg6: u64, arg7: u64, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>) {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::assert_current(arg1);
        assert_allowed<T0, T1>(arg0, arg1, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pause::add_liquidity());
        let (v0, v1, v2, v3) = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::add_liquidity<T0, T1>(arg0, arg2, arg3, 0x2::coin::into_balance<T0>(arg4), 0x2::coin::into_balance<T1>(arg5), fees_held<T0, T1>(arg0, arg1), arg8);
        assert!(v2 <= arg6, 13835340591115927555);
        assert!(v3 <= arg7, 13835340595410894851);
        (0x2::coin::from_balance<T0>(v0, arg9), 0x2::coin::from_balance<T1>(v1, arg9))
    }

    fun assert_allowed<T0, T1>(arg0: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::Pool<T0, T1>, arg1: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::VersionConfig, arg2: u64) {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pause::assert_allowed(0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::pause_flags<T0, T1>(arg0), 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::pause_flags(arg1), arg2);
    }

    fun fees_held<T0, T1>(arg0: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::Pool<T0, T1>, arg1: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::VersionConfig) : bool {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pause::fees_held(0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::pause_flags<T0, T1>(arg0), 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::pause_flags(arg1))
    }

    public fun remove_liquidity<T0, T1>(arg0: &mut 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::Pool<T0, T1>, arg1: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::VersionConfig, arg2: &mut 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::Position<T0, T1>, arg3: u128, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>) {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::assert_current(arg1);
        assert_allowed<T0, T1>(arg0, arg1, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pause::remove_liquidity());
        let (v0, v1) = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::remove_liquidity<T0, T1>(arg0, arg2, arg3, fees_held<T0, T1>(arg0, arg1), arg6);
        let v2 = v1;
        let v3 = v0;
        assert!(0x2::balance::value<T0>(&v3) >= arg4, 13835622203531722757);
        assert!(0x2::balance::value<T1>(&v2) >= arg5, 13835622207826690053);
        (0x2::coin::from_balance<T0>(v3, arg7), 0x2::coin::from_balance<T1>(v2, arg7))
    }

    public fun add_rewarder<T0, T1, T2>(arg0: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::admin::RewardCap, arg1: &mut 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::Pool<T0, T1>, arg2: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::VersionConfig, arg3: u128, arg4: 0x2::coin::Coin<T2>, arg5: &0x2::clock::Clock) : u64 {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::assert_current(arg2);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::add_rewarder<T0, T1, T2>(arg1, arg3, 0x2::coin::into_balance<T2>(arg4), arg5)
    }

    public fun bitmap_repair_begin<T0, T1>(arg0: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::admin::VersionCap, arg1: &mut 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::Pool<T0, T1>, arg2: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::VersionConfig, arg3: &0x2::tx_context::TxContext) {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::assert_current(arg2);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::bitmap_repair_begin<T0, T1>(arg1, 0x2::tx_context::sender(arg3));
    }

    public fun bitmap_repair_build<T0, T1>(arg0: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::admin::VersionCap, arg1: &mut 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::Pool<T0, T1>, arg2: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::VersionConfig, arg3: u64) {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::assert_current(arg2);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::bitmap_repair_build<T0, T1>(arg1, arg3);
    }

    public fun bitmap_repair_clear<T0, T1>(arg0: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::admin::VersionCap, arg1: &mut 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::Pool<T0, T1>, arg2: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::VersionConfig, arg3: u64) {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::assert_current(arg2);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::bitmap_repair_clear<T0, T1>(arg1, arg3);
    }

    public fun bitmap_repair_clear_finish<T0, T1>(arg0: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::admin::VersionCap, arg1: &mut 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::Pool<T0, T1>, arg2: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::VersionConfig) {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::assert_current(arg2);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::bitmap_repair_clear_finish<T0, T1>(arg1);
    }

    public fun bitmap_repair_finalize<T0, T1>(arg0: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::admin::VersionCap, arg1: &mut 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::Pool<T0, T1>, arg2: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::VersionConfig, arg3: &0x2::tx_context::TxContext) {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::assert_current(arg2);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::bitmap_repair_finalize<T0, T1>(arg1, 0x2::tx_context::sender(arg3));
    }

    public fun bitmap_repair_restart<T0, T1>(arg0: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::admin::VersionCap, arg1: &mut 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::Pool<T0, T1>, arg2: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::VersionConfig, arg3: &0x2::tx_context::TxContext) {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::assert_current(arg2);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::bitmap_repair_restart<T0, T1>(arg1, 0x2::tx_context::sender(arg3));
    }

    public fun claim_reward<T0, T1, T2>(arg0: &mut 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::Pool<T0, T1>, arg1: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::VersionConfig, arg2: &mut 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::Position<T0, T1>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T2> {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::assert_current(arg1);
        assert_allowed<T0, T1>(arg0, arg1, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pause::collect_reward());
        0x2::coin::from_balance<T2>(0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::claim_reward<T0, T1, T2>(arg0, arg2, arg3), arg4)
    }

    public fun close_position<T0, T1>(arg0: &mut 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::Pool<T0, T1>, arg1: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::VersionConfig, arg2: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::Position<T0, T1>) {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::assert_current(arg1);
        assert_allowed<T0, T1>(arg0, arg1, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pause::remove_liquidity());
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::close_position<T0, T1>(arg0, arg2);
    }

    public fun collect_fees<T0, T1>(arg0: &mut 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::Pool<T0, T1>, arg1: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::VersionConfig, arg2: &mut 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::Position<T0, T1>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>) {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::assert_current(arg1);
        assert_allowed<T0, T1>(arg0, arg1, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pause::collect_fee());
        let (v0, v1) = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::collect_fees<T0, T1>(arg0, arg2, arg3);
        (0x2::coin::from_balance<T0>(v0, arg4), 0x2::coin::from_balance<T1>(v1, arg4))
    }

    public fun collect_protocol_fee<T0, T1>(arg0: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::admin::ProtocolFeeCap, arg1: &mut 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::Pool<T0, T1>, arg2: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::VersionConfig, arg3: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>) {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::assert_current(arg2);
        assert_allowed<T0, T1>(arg1, arg2, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pause::protocol_fee_collection());
        let (v0, v1) = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::collect_protocol_fee<T0, T1>(arg1);
        (0x2::coin::from_balance<T0>(v0, arg3), 0x2::coin::from_balance<T1>(v1, arg3))
    }

    public fun donate<T0, T1>(arg0: &mut 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::Pool<T0, T1>, arg1: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::VersionConfig, arg2: 0x2::coin::Coin<T0>, arg3: 0x2::coin::Coin<T1>) {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::assert_current(arg1);
        assert_allowed<T0, T1>(arg0, arg1, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pause::add_liquidity());
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::donate<T0, T1>(arg0, 0x2::coin::into_balance<T0>(arg2), 0x2::coin::into_balance<T1>(arg3));
    }

    public fun emergency_withdraw_reward<T0, T1, T2>(arg0: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::admin::EmergencyWithdrawCap, arg1: &mut 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::Pool<T0, T1>, arg2: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::VersionConfig, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T2> {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::assert_current(arg2);
        0x2::coin::from_balance<T2>(0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::emergency_withdraw_reward<T0, T1, T2>(arg1, arg3, arg4, 0x2::tx_context::sender(arg5)), arg5)
    }

    public fun fund_rewarder<T0, T1, T2>(arg0: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::admin::RewardCap, arg1: &mut 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::Pool<T0, T1>, arg2: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::VersionConfig, arg3: 0x2::coin::Coin<T2>, arg4: &0x2::clock::Clock) {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::assert_current(arg2);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::fund_rewarder<T0, T1, T2>(arg1, 0x2::coin::into_balance<T2>(arg3), arg4);
    }

    public fun open_position<T0, T1>(arg0: &mut 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::Pool<T0, T1>, arg1: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::VersionConfig, arg2: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32, arg3: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32, arg4: &mut 0x2::tx_context::TxContext) : 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::Position<T0, T1> {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::assert_current(arg1);
        assert_allowed<T0, T1>(arg0, arg1, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pause::add_liquidity());
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::open_position<T0, T1>(arg0, arg2, arg3, arg4)
    }

    public fun raise_deposit_ceiling<T0, T1>(arg0: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::admin::PoolAdminCap, arg1: &mut 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::Pool<T0, T1>, arg2: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::VersionConfig, arg3: u64, arg4: u64) {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::assert_current(arg2);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::raise_deposit_ceiling<T0, T1>(arg1, arg3, arg4);
    }

    public fun reclaim_unemitted_rewards<T0, T1, T2>(arg0: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::admin::RewardCap, arg1: &mut 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::Pool<T0, T1>, arg2: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::VersionConfig, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T2> {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::assert_current(arg2);
        0x2::coin::from_balance<T2>(0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::reclaim_unemitted_rewards<T0, T1, T2>(arg1, arg3, arg4), arg5)
    }

    public fun set_protocol_fee_rate<T0, T1>(arg0: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::admin::ProtocolFeeCap, arg1: &mut 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::Pool<T0, T1>, arg2: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::VersionConfig, arg3: u8) {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::assert_current(arg2);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::set_protocol_fee_rate<T0, T1>(arg1, arg3);
    }

    public fun set_rewarder_emissions<T0, T1, T2>(arg0: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::admin::RewardCap, arg1: &mut 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::Pool<T0, T1>, arg2: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::VersionConfig, arg3: u128, arg4: &0x2::clock::Clock) {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::assert_current(arg2);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::set_rewarder_emissions<T0, T1, T2>(arg1, arg3, arg4);
    }

    public fun settle_rewards<T0, T1>(arg0: &mut 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::Pool<T0, T1>, arg1: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::VersionConfig, arg2: &0x2::clock::Clock) {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::assert_current(arg1);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::settle_rewards<T0, T1>(arg0, arg2);
    }

    public fun create_pool_with_liquidity<T0, T1>(arg0: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::admin::PoolAdminCap, arg1: &mut 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::factory::PoolRegistry, arg2: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::VersionConfig, arg3: u32, arg4: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::SqrtPriceX64, arg5: u64, arg6: u64, arg7: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32, arg8: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32, arg9: 0x2::coin::Coin<T0>, arg10: 0x2::coin::Coin<T1>, arg11: &0x2::clock::Clock, arg12: &mut 0x2::tx_context::TxContext) : (0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::Position<T0, T1>, 0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>) {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::assert_current(arg2);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pause::assert_allowed(0, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::pause_flags(arg2), 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pause::add_liquidity());
        let v0 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::factory::new_pool<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg11, arg12);
        let v1 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::tick_current<T0, T1>(&v0);
        assert!(0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::lte(arg7, v1) && 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::lt(v1, arg8), 13835903124457783303);
        let v2 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::open_position<T0, T1>(&mut v0, arg7, arg8, arg12);
        let v3 = 0x1::u128::min(0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::liquidity_for_amounts<T0, T1>(&v0, arg7, arg8, 0x2::coin::value<T0>(&arg9), 0x2::coin::value<T1>(&arg10)), 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick::max_liquidity_per_tick(arg3));
        assert!(v3 > 0, 13836184625204428809);
        let (v4, v5, _, _) = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::add_liquidity<T0, T1>(&mut v0, &mut v2, v3, 0x2::coin::into_balance<T0>(arg9), 0x2::coin::into_balance<T1>(arg10), 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pause::fees_held(0, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::pause_flags(arg2)), arg11);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::share<T0, T1>(v0);
        (v2, 0x2::coin::from_balance<T0>(v4, arg12), 0x2::coin::from_balance<T1>(v5, arg12))
    }

    public(friend) fun meets_minimum_out(arg0: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::SwapResult, arg1: u64) : bool {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::swap_amount_out(arg0) >= arg1
    }

    public fun pause_pool<T0, T1>(arg0: &mut 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::Pool<T0, T1>, arg1: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::VersionConfig, arg2: u64, arg3: &0x2::tx_context::TxContext) {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::assert_current(arg1);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::assert_pauser(arg1, 0x2::tx_context::sender(arg3));
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::pause<T0, T1>(arg0, arg2, 0x2::tx_context::sender(arg3));
    }

    public fun unpause_pool<T0, T1>(arg0: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::admin::UnpauseCap, arg1: &mut 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::Pool<T0, T1>, arg2: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::VersionConfig, arg3: u64, arg4: &0x2::tx_context::TxContext) {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::assert_current(arg2);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::unpause<T0, T1>(arg1, arg3, 0x2::tx_context::sender(arg4));
    }

    // decompiled from Move bytecode v7
}

