module 0x74a3fe7980184a308ea6983bc9048d683ceec50647617163deb8e96ac5199a2f::pool_creator {
    fun build_init_position_arg<T0, T1>(arg0: u128, arg1: u32, arg2: u32, arg3: &mut 0x2::coin::Coin<T0>, arg4: &mut 0x2::coin::Coin<T1>, arg5: bool, arg6: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>) {
        let v0 = 0x2::coin::value<T0>(arg3);
        let v1 = 0x2::coin::value<T1>(arg4);
        let v2 = if (arg5) {
            v0
        } else {
            v1
        };
        let (_, v4, v5) = 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::clmm_math::get_liquidity_by_amount(0xd4ecb036473f6195d7e57c32f9a1c1bb14ea631d2decec86bd28ab993824723f::i32::from_u32(arg1), 0xd4ecb036473f6195d7e57c32f9a1c1bb14ea631d2decec86bd28ab993824723f::i32::from_u32(arg2), 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::tick_math::get_tick_at_sqrt_price(arg0), arg0, v2, arg5);
        assert!(v4 <= v0, 1);
        assert!(v5 <= v1, 1);
        (0x2::coin::split<T0>(arg3, v4, arg6), 0x2::coin::split<T1>(arg4, v5, arg6))
    }

    public fun create_pool<T0, T1>(arg0: &0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg1: &mut 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::factory::Pools, arg2: u32, arg3: u128, arg4: 0x1::string::String, arg5: u32, arg6: u32, arg7: &mut 0x2::coin::Coin<T0>, arg8: &mut 0x2::coin::Coin<T1>, arg9: bool, arg10: &0x2::clock::Clock, arg11: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = build_init_position_arg<T0, T1>(arg3, arg5, arg6, arg7, arg8, arg9, arg11);
        let v2 = v1;
        let v3 = v0;
        let (v4, v5, v6) = 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::factory::create_pool_with_liquidity<T0, T1>(arg1, arg0, arg2, arg3, arg4, arg5, arg6, v3, v2, 0x2::coin::value<T0>(&v3), 0x2::coin::value<T1>(&v2), arg9, arg10, arg11);
        0x2::coin::destroy_zero<T0>(v5);
        0x2::coin::destroy_zero<T1>(v6);
        0x2::transfer::public_transfer<0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::position::Position>(v4, 0x2::tx_context::sender(arg11));
    }

    public fun create_pool_by_creator<T0, T1>(arg0: &0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg1: &mut 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::factory::Pools, arg2: &mut 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::factory::PoolCreatorCap, arg3: u32, arg4: u128, arg5: 0x1::string::String, arg6: u32, arg7: u32, arg8: &mut 0x2::coin::Coin<T0>, arg9: &mut 0x2::coin::Coin<T1>, arg10: bool, arg11: &0x2::clock::Clock, arg12: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = build_init_position_arg<T0, T1>(arg4, arg6, arg7, arg8, arg9, arg10, arg12);
        let v2 = v1;
        let v3 = v0;
        let (v4, v5, v6) = 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::factory::create_pool_with_liquidity_by_creator<T0, T1>(arg1, arg0, arg2, arg3, arg4, arg5, arg6, arg7, v3, v2, 0x2::coin::value<T0>(&v3), 0x2::coin::value<T1>(&v2), arg10, arg11, arg12);
        0x2::coin::destroy_zero<T0>(v5);
        0x2::coin::destroy_zero<T1>(v6);
        0x2::transfer::public_transfer<0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::position::Position>(v4, 0x2::tx_context::sender(arg12));
    }

    public fun create_pool_with_cap<T0, T1>(arg0: &0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg1: &mut 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::factory::Pools, arg2: &mut 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::factory::PoolCreationCap, arg3: u32, arg4: u128, arg5: 0x1::string::String, arg6: u32, arg7: u32, arg8: &mut 0x2::coin::Coin<T0>, arg9: &mut 0x2::coin::Coin<T1>, arg10: bool, arg11: &0x2::clock::Clock, arg12: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = build_init_position_arg<T0, T1>(arg4, arg6, arg7, arg8, arg9, arg10, arg12);
        let v2 = v1;
        let v3 = v0;
        let (v4, v5, v6) = 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::factory::create_pool_with_liquidity_with_cap<T0, T1>(arg1, arg0, arg2, arg3, arg4, arg5, arg6, arg7, v3, v2, 0x2::coin::value<T0>(&v3), 0x2::coin::value<T1>(&v2), arg10, arg11, arg12);
        0x2::coin::destroy_zero<T0>(v5);
        0x2::coin::destroy_zero<T1>(v6);
        0x2::transfer::public_transfer<0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::position::Position>(v4, 0x2::tx_context::sender(arg12));
    }

    public fun create_pool_with_cap_by_creator<T0, T1>(arg0: &0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg1: &mut 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::factory::Pools, arg2: &mut 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::factory::PoolCreatorCap, arg3: &mut 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::factory::PoolCreationCap, arg4: u32, arg5: u128, arg6: 0x1::string::String, arg7: u32, arg8: u32, arg9: &mut 0x2::coin::Coin<T0>, arg10: &mut 0x2::coin::Coin<T1>, arg11: bool, arg12: &0x2::clock::Clock, arg13: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = build_init_position_arg<T0, T1>(arg5, arg7, arg8, arg9, arg10, arg11, arg13);
        let v2 = v1;
        let v3 = v0;
        let (v4, v5, v6) = 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::factory::create_pool_with_liquidity_by_creator_with_cap<T0, T1>(arg1, arg0, arg2, arg3, arg4, arg5, arg6, arg7, arg8, v3, v2, 0x2::coin::value<T0>(&v3), 0x2::coin::value<T1>(&v2), arg11, arg12, arg13);
        0x2::coin::destroy_zero<T0>(v5);
        0x2::coin::destroy_zero<T1>(v6);
        0x2::transfer::public_transfer<0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::position::Position>(v4, 0x2::tx_context::sender(arg13));
    }

    public fun lock_pool_creation<T0>(arg0: &0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg1: &mut 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::factory::Pools, arg2: &mut 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::factory::PoolCreationCap) {
        0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::factory::lock_pool_creation<T0>(arg1, arg0, arg2);
    }

    public fun mint_pool_creation_cap<T0>(arg0: &0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg1: &mut 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::factory::Pools, arg2: &0x2::coin::TreasuryCap<T0>, arg3: bool, arg4: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::factory::mint_pool_creation_cap<T0>(arg1, arg0, arg2, arg4);
        if (arg3) {
            0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::factory::lock_pool_creation<T0>(arg1, arg0, &mut v0);
        };
        0x2::transfer::public_transfer<0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::factory::PoolCreationCap>(v0, 0x2::tx_context::sender(arg4));
    }

    public fun unlock_pool_creation<T0>(arg0: &0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg1: &mut 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::factory::Pools, arg2: &mut 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::factory::PoolCreationCap) {
        0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::factory::unlock_pool_creation<T0>(arg1, arg0, arg2);
    }

    // decompiled from Move bytecode v7
}

