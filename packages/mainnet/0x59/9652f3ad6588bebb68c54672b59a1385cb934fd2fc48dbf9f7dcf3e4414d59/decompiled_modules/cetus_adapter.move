module 0x599652f3ad6588bebb68c54672b59a1385cb934fd2fc48dbf9f7dcf3e4414d59::cetus_adapter {
    public(friend) fun create_full_range_pool<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::factory::Pools, arg2: u32, arg3: 0x2::coin::Coin<T0>, arg4: 0x2::coin::Coin<T1>, arg5: &0x2::coin::CoinMetadata<T0>, arg6: &0x2::coin::CoinMetadata<T1>, arg7: 0x1::string::String, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) : (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position, 0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>) {
        let (v0, v1) = full_range(arg2);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool_creator::create_pool_v3<T0, T1>(arg0, arg1, arg2, sqrt_price_x64(0x2::coin::value<T0>(&arg3), 0x2::coin::value<T1>(&arg4)), arg7, v0, v1, arg3, arg4, true, arg8, arg9)
    }

    public fun full_range(arg0: u32) : (u32, u32) {
        assert!(is_allowed_tick_spacing(arg0), 400);
        let v0 = 443636 / arg0 * arg0;
        (((4294967296 - (v0 as u64)) as u32), v0)
    }

    public fun is_allowed_tick_spacing(arg0: u32) : bool {
        arg0 == 60 || arg0 == 200
    }

    public fun sqrt_price_x64(arg0: u64, arg1: u64) : u128 {
        (sqrt_u256(((arg1 as u256) << 128) / (arg0 as u256)) as u128)
    }

    fun sqrt_u256(arg0: u256) : u256 {
        if (arg0 == 0) {
            return 0
        };
        let v0 = (arg0 + 1) / 2;
        while (v0 < arg0) {
            let v1 = arg0 / v0 + v0;
            v0 = v1 / 2;
        };
        arg0
    }

    // decompiled from Move bytecode v7
}

