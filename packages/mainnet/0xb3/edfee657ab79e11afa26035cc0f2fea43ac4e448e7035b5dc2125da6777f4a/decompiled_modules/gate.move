module 0x922efd813059dd8fea6b3f2a2bde300362cf0efd619c3610d33b3e98a912c8a6::gate {
    fun best_price<T0, T1>(arg0: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &0x2::clock::Clock, arg2: bool) : u64 {
        let v0 = if (arg2) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::best_bid_price<T0, T1>(arg0, arg1)
        } else {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::best_ask_price<T0, T1>(arg0, arg1)
        };
        require_price(v0)
    }

    public fun bluefin_sqrt<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg1: u128, arg2: bool) {
        check_bound(0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_sqrt_price<T0, T1>(arg0), arg1, arg2);
    }

    public fun book_best<T0, T1>(arg0: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &0x2::clock::Clock, arg2: u64, arg3: bool) {
        check_bound((best_price<T0, T1>(arg0, arg1, arg3) as u128), (arg2 as u128), arg3);
    }

    public fun book_bluefin<T0, T1, T2, T3>(arg0: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T2, T3>, arg2: &0x2::clock::Clock, arg3: u64, arg4: bool, arg5: u128, arg6: bool) {
        book_best<T0, T1>(arg0, arg2, arg3, arg4);
        bluefin_sqrt<T2, T3>(arg1, arg5, arg6);
    }

    public fun book_bolt<T0, T1>(arg0: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::Oracle, arg2: &0x2::clock::Clock, arg3: bool, arg4: u16) {
        check_margin(arg4);
        let v0 = if (arg3) {
            let (v1, _) = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::get_price<T0, T1>(arg1, arg2);
            v1
        } else {
            let (v3, _) = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::get_price<T1, T0>(arg1, arg2);
            v3
        };
        check_bolt(best_price<T0, T1>(arg0, arg2, arg3), v0, arg3, arg4);
    }

    public fun book_cetus<T0, T1, T2, T3>(arg0: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, T3>, arg2: &0x2::clock::Clock, arg3: u64, arg4: bool, arg5: u128, arg6: bool) {
        book_best<T0, T1>(arg0, arg2, arg3, arg4);
        cetus_sqrt<T2, T3>(arg1, arg5, arg6);
    }

    public fun book_mid<T0, T1>(arg0: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &0x2::clock::Clock, arg2: u64, arg3: bool) {
        check_bound(midpoint(0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::best_bid_price<T0, T1>(arg0, arg1), 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::best_ask_price<T0, T1>(arg0, arg1)), (arg2 as u128), arg3);
    }

    public fun book_turbos<T0, T1, T2, T3, T4>(arg0: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T2, T3, T4>, arg2: &0x2::clock::Clock, arg3: u64, arg4: bool, arg5: u128, arg6: bool) {
        book_best<T0, T1>(arg0, arg2, arg3, arg4);
        turbos_sqrt<T2, T3, T4>(arg1, arg5, arg6);
    }

    public fun cetus_sqrt<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg1: u128, arg2: bool) {
        check_bound(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg0), arg1, arg2);
    }

    fun check_bolt(arg0: u64, arg1: u128, arg2: bool, arg3: u16) {
        assert!(arg1 > 0, 103);
        assert!(arg2 && (arg0 as u256) * 1000000000 * 10000 >= (arg1 as u256) * (10000 + (arg3 as u256)) || (arg0 as u256) * (arg1 as u256) * (10000 + (arg3 as u256)) <= 1000000000000000000000000000 * 10000, 101);
    }

    fun check_bound(arg0: u128, arg1: u128, arg2: bool) {
        assert!(arg2 && arg0 >= arg1 || arg0 <= arg1, 101);
    }

    fun check_margin(arg0: u16) {
        assert!((arg0 as u256) <= 10000, 104);
    }

    fun midpoint(arg0: 0x1::option::Option<u64>, arg1: 0x1::option::Option<u64>) : u128 {
        ((require_price(arg0) as u128) + (require_price(arg1) as u128)) / 2
    }

    fun require_price(arg0: 0x1::option::Option<u64>) : u64 {
        assert!(0x1::option::is_some<u64>(&arg0), 102);
        0x1::option::destroy_some<u64>(arg0)
    }

    public fun turbos_sqrt<T0, T1, T2>(arg0: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: u128, arg2: bool) {
        check_bound(0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_sqrt_price<T0, T1, T2>(arg0), arg1, arg2);
    }

    public fun two_books<T0, T1, T2, T3>(arg0: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T2, T3>, arg2: &0x2::clock::Clock, arg3: u64, arg4: bool, arg5: u64, arg6: bool) {
        book_best<T0, T1>(arg0, arg2, arg3, arg4);
        book_best<T2, T3>(arg1, arg2, arg5, arg6);
    }

    // decompiled from Move bytecode v7
}

