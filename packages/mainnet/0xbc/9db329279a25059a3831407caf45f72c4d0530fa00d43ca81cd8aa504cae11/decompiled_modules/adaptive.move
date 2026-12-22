module 0x6cfa61966e5268f99ad5bb8782c36249c1386f3f1bc48e0b3ef4317edefde93c::adaptive {
    struct Curve has drop {
        rate: u256,
        slope: u256,
    }

    fun ask<T0, T1>(arg0: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &0x2::clock::Clock) : u256 {
        let (_, _, v2, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_level2_ticks_from_mid<T0, T1>(arg0, 1, arg1);
        let v4 = v2;
        assert!(!0x1::vector::is_empty<u64>(&v4) && *0x1::vector::borrow<u64>(&v4, 0) > 0, 0);
        (*0x1::vector::borrow<u64>(&v4, 0) as u256) * 18446744073709551616 / 1000000000
    }

    fun b<T0, T1>(arg0: &mut Curve, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: bool) {
        fold(arg0, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::liquidity<T0, T1>(arg1), 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_sqrt_price<T0, T1>(arg1), 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_fee_rate<T0, T1>(arg1), arg2);
    }

    fun base_peak<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg1: u256, arg2: u64, arg3: bool) : (u256, Curve) {
        let v0 = start();
        let v1 = &mut v0;
        b<T0, T1>(v1, arg0, false);
        assert!(arg1 > 0 && arg1 <= 340282366920938463463374607431768211455, 0);
        let v2 = v0.slope >> 64;
        let v3 = v0.slope % 18446744073709551616;
        assert!(v2 <= (115792089237316195423570985008687907853269984665640564039457584007913129639935 - v3 * arg1 / 18446744073709551616) / arg1, 0);
        let v4 = Curve{
            rate  : v0.rate * arg1 / 18446744073709551616,
            slope : v2 * arg1 + v3 * arg1 / 18446744073709551616,
        };
        (peak(&v4, arg2, arg3), v0)
    }

    public fun bb<T0, T1, T2, T3>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg1: bool, arg2: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T2, T3>, arg3: bool, arg4: u64, arg5: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        b<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        b<T2, T3>(v2, arg2, arg3);
        size(v0, arg4, arg5)
    }

    public fun bbb<T0, T1, T2, T3, T4, T5>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg1: bool, arg2: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T2, T3>, arg3: bool, arg4: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T4, T5>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        b<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        b<T2, T3>(v2, arg2, arg3);
        let v3 = &mut v0;
        b<T4, T5>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun bbc<T0, T1, T2, T3, T4, T5>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg1: bool, arg2: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T2, T3>, arg3: bool, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T4, T5>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        b<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        b<T2, T3>(v2, arg2, arg3);
        let v3 = &mut v0;
        c<T4, T5>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun bbm<T0, T1, T2, T3, T4, T5>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg1: bool, arg2: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T2, T3>, arg3: bool, arg4: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T4, T5>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        b<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        b<T2, T3>(v2, arg2, arg3);
        let v3 = &mut v0;
        momentum_leg<T4, T5>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun bbt<T0, T1, T2, T3, T4, T5, T6>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg1: bool, arg2: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T2, T3>, arg3: bool, arg4: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T4, T5, T6>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        b<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        b<T2, T3>(v2, arg2, arg3);
        let v3 = &mut v0;
        t<T4, T5, T6>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun bc<T0, T1, T2, T3>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg1: bool, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, T3>, arg3: bool, arg4: u64, arg5: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        b<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        c<T2, T3>(v2, arg2, arg3);
        size(v0, arg4, arg5)
    }

    public fun bcb<T0, T1, T2, T3, T4, T5>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg1: bool, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, T3>, arg3: bool, arg4: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T4, T5>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        b<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        c<T2, T3>(v2, arg2, arg3);
        let v3 = &mut v0;
        b<T4, T5>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun bcc<T0, T1, T2, T3, T4, T5>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg1: bool, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, T3>, arg3: bool, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T4, T5>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        b<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        c<T2, T3>(v2, arg2, arg3);
        let v3 = &mut v0;
        c<T4, T5>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun bcm<T0, T1, T2, T3, T4, T5>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg1: bool, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, T3>, arg3: bool, arg4: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T4, T5>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        b<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        c<T2, T3>(v2, arg2, arg3);
        let v3 = &mut v0;
        momentum_leg<T4, T5>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun bct<T0, T1, T2, T3, T4, T5, T6>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg1: bool, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, T3>, arg3: bool, arg4: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T4, T5, T6>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        b<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        c<T2, T3>(v2, arg2, arg3);
        let v3 = &mut v0;
        t<T4, T5, T6>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun bd<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: &0x2::clock::Clock, arg3: u64, arg4: u64) : u64 {
        let (v0, v1) = base_peak<T0, T1>(arg0, bid<T0, T1>(arg1, arg2), arg3, true);
        let v2 = lots<T0, T1>(arg1, v0);
        let (v3, v4, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quote_quantity_out<T0, T1>(arg1, v2, arg2);
        require_exact_out(v1, lots<T0, T1>(arg1, ((v2 - v3) as u256)), v4, arg4)
    }

    public fun bdd<T0, T1, T2>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T2>, arg2: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T2>, arg3: &0x2::clock::Clock, arg4: u64, arg5: u64) : u64 {
        let (v0, v1) = base_peak<T0, T1>(arg0, bid<T0, T2>(arg1, arg3) * 18446744073709551616 / ask<T1, T2>(arg2, arg3), arg4, true);
        let v2 = lots<T0, T2>(arg1, v0);
        let (v3, v4, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quote_quantity_out<T0, T2>(arg1, v2, arg3);
        let (v6, _, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_base_quantity_out<T1, T2>(arg2, v4, arg3);
        require_exact_out(v1, lots<T0, T2>(arg1, ((v2 - v3) as u256)), v6, arg5)
    }

    fun bid<T0, T1>(arg0: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &0x2::clock::Clock) : u256 {
        let (v0, _, _, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_level2_ticks_from_mid<T0, T1>(arg0, 1, arg1);
        let v4 = v0;
        assert!(!0x1::vector::is_empty<u64>(&v4) && *0x1::vector::borrow<u64>(&v4, 0) > 0, 0);
        (*0x1::vector::borrow<u64>(&v4, 0) as u256) * 18446744073709551616 / 1000000000
    }

    public fun bm<T0, T1, T2, T3>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg1: bool, arg2: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T2, T3>, arg3: bool, arg4: u64, arg5: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        b<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        momentum_leg<T2, T3>(v2, arg2, arg3);
        size(v0, arg4, arg5)
    }

    public fun bmb<T0, T1, T2, T3, T4, T5>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg1: bool, arg2: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T2, T3>, arg3: bool, arg4: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T4, T5>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        b<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        momentum_leg<T2, T3>(v2, arg2, arg3);
        let v3 = &mut v0;
        b<T4, T5>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun bmc<T0, T1, T2, T3, T4, T5>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg1: bool, arg2: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T2, T3>, arg3: bool, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T4, T5>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        b<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        momentum_leg<T2, T3>(v2, arg2, arg3);
        let v3 = &mut v0;
        c<T4, T5>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun bmm<T0, T1, T2, T3, T4, T5>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg1: bool, arg2: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T2, T3>, arg3: bool, arg4: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T4, T5>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        b<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        momentum_leg<T2, T3>(v2, arg2, arg3);
        let v3 = &mut v0;
        momentum_leg<T4, T5>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun bmt<T0, T1, T2, T3, T4, T5, T6>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg1: bool, arg2: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T2, T3>, arg3: bool, arg4: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T4, T5, T6>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        b<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        momentum_leg<T2, T3>(v2, arg2, arg3);
        let v3 = &mut v0;
        t<T4, T5, T6>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun bt<T0, T1, T2, T3, T4>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg1: bool, arg2: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T2, T3, T4>, arg3: bool, arg4: u64, arg5: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        b<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        t<T2, T3, T4>(v2, arg2, arg3);
        size(v0, arg4, arg5)
    }

    public fun btb<T0, T1, T2, T3, T4, T5, T6>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg1: bool, arg2: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T2, T3, T4>, arg3: bool, arg4: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T5, T6>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        b<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        t<T2, T3, T4>(v2, arg2, arg3);
        let v3 = &mut v0;
        b<T5, T6>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun btc<T0, T1, T2, T3, T4, T5, T6>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg1: bool, arg2: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T2, T3, T4>, arg3: bool, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T5, T6>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        b<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        t<T2, T3, T4>(v2, arg2, arg3);
        let v3 = &mut v0;
        c<T5, T6>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun btm<T0, T1, T2, T3, T4, T5, T6>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg1: bool, arg2: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T2, T3, T4>, arg3: bool, arg4: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T5, T6>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        b<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        t<T2, T3, T4>(v2, arg2, arg3);
        let v3 = &mut v0;
        momentum_leg<T5, T6>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun btt<T0, T1, T2, T3, T4, T5, T6, T7>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg1: bool, arg2: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T2, T3, T4>, arg3: bool, arg4: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T5, T6, T7>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        b<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        t<T2, T3, T4>(v2, arg2, arg3);
        let v3 = &mut v0;
        t<T5, T6, T7>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    fun buy<T0, T1>(arg0: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &0x2::clock::Clock) : Curve {
        Curve{
            rate  : 18446744073709551616 * 18446744073709551616 / ask<T0, T1>(arg0, arg1),
            slope : 0,
        }
    }

    fun c<T0, T1>(arg0: &mut Curve, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: bool) {
        assert!(!0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::is_pause<T0, T1>(arg1), 0);
        fold(arg0, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::liquidity<T0, T1>(arg1), 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg1), 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::fee_rate<T0, T1>(arg1), arg2);
    }

    public fun cb<T0, T1, T2, T3>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg1: bool, arg2: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T2, T3>, arg3: bool, arg4: u64, arg5: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        c<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        b<T2, T3>(v2, arg2, arg3);
        size(v0, arg4, arg5)
    }

    public fun cbb<T0, T1, T2, T3, T4, T5>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg1: bool, arg2: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T2, T3>, arg3: bool, arg4: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T4, T5>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        c<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        b<T2, T3>(v2, arg2, arg3);
        let v3 = &mut v0;
        b<T4, T5>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun cbc<T0, T1, T2, T3, T4, T5>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg1: bool, arg2: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T2, T3>, arg3: bool, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T4, T5>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        c<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        b<T2, T3>(v2, arg2, arg3);
        let v3 = &mut v0;
        c<T4, T5>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun cbm<T0, T1, T2, T3, T4, T5>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg1: bool, arg2: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T2, T3>, arg3: bool, arg4: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T4, T5>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        c<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        b<T2, T3>(v2, arg2, arg3);
        let v3 = &mut v0;
        momentum_leg<T4, T5>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun cbt<T0, T1, T2, T3, T4, T5, T6>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg1: bool, arg2: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T2, T3>, arg3: bool, arg4: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T4, T5, T6>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        c<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        b<T2, T3>(v2, arg2, arg3);
        let v3 = &mut v0;
        t<T4, T5, T6>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun cc<T0, T1, T2, T3>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg1: bool, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, T3>, arg3: bool, arg4: u64, arg5: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        c<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        c<T2, T3>(v2, arg2, arg3);
        size(v0, arg4, arg5)
    }

    public fun ccb<T0, T1, T2, T3, T4, T5>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg1: bool, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, T3>, arg3: bool, arg4: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T4, T5>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        c<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        c<T2, T3>(v2, arg2, arg3);
        let v3 = &mut v0;
        b<T4, T5>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun ccc<T0, T1, T2, T3, T4, T5>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg1: bool, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, T3>, arg3: bool, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T4, T5>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        c<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        c<T2, T3>(v2, arg2, arg3);
        let v3 = &mut v0;
        c<T4, T5>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun ccm<T0, T1, T2, T3, T4, T5>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg1: bool, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, T3>, arg3: bool, arg4: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T4, T5>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        c<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        c<T2, T3>(v2, arg2, arg3);
        let v3 = &mut v0;
        momentum_leg<T4, T5>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun cct<T0, T1, T2, T3, T4, T5, T6>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg1: bool, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, T3>, arg3: bool, arg4: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T4, T5, T6>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        c<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        c<T2, T3>(v2, arg2, arg3);
        let v3 = &mut v0;
        t<T4, T5, T6>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun cm<T0, T1, T2, T3>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg1: bool, arg2: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T2, T3>, arg3: bool, arg4: u64, arg5: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        c<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        momentum_leg<T2, T3>(v2, arg2, arg3);
        size(v0, arg4, arg5)
    }

    public fun cmb<T0, T1, T2, T3, T4, T5>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg1: bool, arg2: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T2, T3>, arg3: bool, arg4: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T4, T5>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        c<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        momentum_leg<T2, T3>(v2, arg2, arg3);
        let v3 = &mut v0;
        b<T4, T5>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun cmc<T0, T1, T2, T3, T4, T5>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg1: bool, arg2: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T2, T3>, arg3: bool, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T4, T5>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        c<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        momentum_leg<T2, T3>(v2, arg2, arg3);
        let v3 = &mut v0;
        c<T4, T5>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun cmm<T0, T1, T2, T3, T4, T5>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg1: bool, arg2: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T2, T3>, arg3: bool, arg4: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T4, T5>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        c<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        momentum_leg<T2, T3>(v2, arg2, arg3);
        let v3 = &mut v0;
        momentum_leg<T4, T5>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun cmt<T0, T1, T2, T3, T4, T5, T6>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg1: bool, arg2: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T2, T3>, arg3: bool, arg4: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T4, T5, T6>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        c<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        momentum_leg<T2, T3>(v2, arg2, arg3);
        let v3 = &mut v0;
        t<T4, T5, T6>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun ct<T0, T1, T2, T3, T4>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg1: bool, arg2: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T2, T3, T4>, arg3: bool, arg4: u64, arg5: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        c<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        t<T2, T3, T4>(v2, arg2, arg3);
        size(v0, arg4, arg5)
    }

    public fun ctb<T0, T1, T2, T3, T4, T5, T6>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg1: bool, arg2: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T2, T3, T4>, arg3: bool, arg4: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T5, T6>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        c<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        t<T2, T3, T4>(v2, arg2, arg3);
        let v3 = &mut v0;
        b<T5, T6>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun ctc<T0, T1, T2, T3, T4, T5, T6>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg1: bool, arg2: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T2, T3, T4>, arg3: bool, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T5, T6>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        c<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        t<T2, T3, T4>(v2, arg2, arg3);
        let v3 = &mut v0;
        c<T5, T6>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun ctm<T0, T1, T2, T3, T4, T5, T6>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg1: bool, arg2: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T2, T3, T4>, arg3: bool, arg4: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T5, T6>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        c<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        t<T2, T3, T4>(v2, arg2, arg3);
        let v3 = &mut v0;
        momentum_leg<T5, T6>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun ctt<T0, T1, T2, T3, T4, T5, T6, T7>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg1: bool, arg2: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T2, T3, T4>, arg3: bool, arg4: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T5, T6, T7>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        c<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        t<T2, T3, T4>(v2, arg2, arg3);
        let v3 = &mut v0;
        t<T5, T6, T7>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun db<T0, T1>(arg0: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: &0x2::clock::Clock, arg3: u64, arg4: u64) : u64 {
        let (v0, v1) = base_peak<T0, T1>(arg1, bid<T0, T1>(arg0, arg2), arg3, false);
        let v2 = v1;
        let v3 = lots<T0, T1>(arg0, v0);
        let (v4, v5, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quote_quantity_out<T0, T1>(arg0, v3, arg2);
        let v7 = (v5 as u256);
        assert!(v2.rate * v7 / (18446744073709551616 + (v2.slope * v7 >> 64)) + (v4 as u256) >= (v3 as u256) + (arg4 as u256), 1);
        v3
    }

    public fun dfc<T0, T1, T2>(arg0: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool_manager::PoolRegistry, arg2: u64, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T2>, arg4: &0x2::clock::Clock, arg5: u64, arg6: u64) : u64 {
        let v0 = buy<T0, T1>(arg0, arg4);
        let v1 = &mut v0;
        f<T0, T2>(v1, arg1, arg2, true);
        let v2 = &mut v0;
        c<T1, T2>(v2, arg3, false);
        size(v0, arg5, arg6)
    }

    public fun dfs<T0, T1, T2>(arg0: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool_manager::PoolRegistry, arg2: u64, arg3: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T2, T1>, arg4: &0x2::clock::Clock, arg5: u64, arg6: u64) : u64 {
        let v0 = buy<T0, T1>(arg0, arg4);
        let v1 = &mut v0;
        f<T0, T2>(v1, arg1, arg2, true);
        let v2 = &mut v0;
        s<T2, T1>(v2, arg3, true);
        size(v0, arg5, arg6)
    }

    fun f<T0, T1>(arg0: &mut Curve, arg1: &0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool_manager::PoolRegistry, arg2: u64, arg3: bool) {
        let v0 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool_manager::borrow_pool<T0, T1>(arg1, arg2);
        fold(arg0, 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::liquidity<T0, T1>(v0), 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::sqrt_price_current<T0, T1>(v0), 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::swap_fee_rate<T0, T1>(v0), arg3);
    }

    fun fold(arg0: &mut Curve, arg1: u128, arg2: u128, arg3: u64, arg4: bool) {
        let v0 = (arg2 as u256);
        let v1 = (arg1 as u256);
        let v2 = if (v1 > 0) {
            if (v0 >= 4294967296) {
                if (v0 < 79228162514264337593543950336) {
                    (arg3 as u256) < 1000000
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v2, 0);
        let v3 = arg0.rate * (1000000 - (arg3 as u256)) / 1000000;
        if (arg4) {
            arg0.slope = arg0.slope + v3 * v0 / v1;
            arg0.rate = (v3 * v0 >> 64) * v0 >> 64;
        } else {
            arg0.slope = arg0.slope + (v3 << 128) / v0 / v1;
            arg0.rate = (v3 << 128) / v0 * v0;
        };
        assert!(arg0.rate <= 340282366920938463463374607431768211455, 0);
    }

    fun lots<T0, T1>(arg0: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: u256) : u64 {
        let (_, v1, v2) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_book_params<T0, T1>(arg0);
        assert!(v1 > 0, 0);
        let v3 = (arg1 as u64) / v1 * v1;
        assert!(v3 > 0 && v3 >= v2, 1);
        v3
    }

    public fun mb<T0, T1, T2, T3>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg1: bool, arg2: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T2, T3>, arg3: bool, arg4: u64, arg5: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        momentum_leg<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        b<T2, T3>(v2, arg2, arg3);
        size(v0, arg4, arg5)
    }

    public fun mbb<T0, T1, T2, T3, T4, T5>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg1: bool, arg2: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T2, T3>, arg3: bool, arg4: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T4, T5>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        momentum_leg<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        b<T2, T3>(v2, arg2, arg3);
        let v3 = &mut v0;
        b<T4, T5>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun mbc<T0, T1, T2, T3, T4, T5>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg1: bool, arg2: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T2, T3>, arg3: bool, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T4, T5>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        momentum_leg<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        b<T2, T3>(v2, arg2, arg3);
        let v3 = &mut v0;
        c<T4, T5>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun mbm<T0, T1, T2, T3, T4, T5>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg1: bool, arg2: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T2, T3>, arg3: bool, arg4: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T4, T5>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        momentum_leg<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        b<T2, T3>(v2, arg2, arg3);
        let v3 = &mut v0;
        momentum_leg<T4, T5>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun mbt<T0, T1, T2, T3, T4, T5, T6>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg1: bool, arg2: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T2, T3>, arg3: bool, arg4: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T4, T5, T6>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        momentum_leg<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        b<T2, T3>(v2, arg2, arg3);
        let v3 = &mut v0;
        t<T4, T5, T6>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun mc<T0, T1, T2, T3>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg1: bool, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, T3>, arg3: bool, arg4: u64, arg5: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        momentum_leg<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        c<T2, T3>(v2, arg2, arg3);
        size(v0, arg4, arg5)
    }

    public fun mcb<T0, T1, T2, T3, T4, T5>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg1: bool, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, T3>, arg3: bool, arg4: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T4, T5>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        momentum_leg<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        c<T2, T3>(v2, arg2, arg3);
        let v3 = &mut v0;
        b<T4, T5>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun mcc<T0, T1, T2, T3, T4, T5>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg1: bool, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, T3>, arg3: bool, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T4, T5>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        momentum_leg<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        c<T2, T3>(v2, arg2, arg3);
        let v3 = &mut v0;
        c<T4, T5>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun mcm<T0, T1, T2, T3, T4, T5>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg1: bool, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, T3>, arg3: bool, arg4: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T4, T5>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        momentum_leg<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        c<T2, T3>(v2, arg2, arg3);
        let v3 = &mut v0;
        momentum_leg<T4, T5>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun mct<T0, T1, T2, T3, T4, T5, T6>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg1: bool, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, T3>, arg3: bool, arg4: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T4, T5, T6>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        momentum_leg<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        c<T2, T3>(v2, arg2, arg3);
        let v3 = &mut v0;
        t<T4, T5, T6>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun mm<T0, T1, T2, T3>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg1: bool, arg2: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T2, T3>, arg3: bool, arg4: u64, arg5: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        momentum_leg<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        momentum_leg<T2, T3>(v2, arg2, arg3);
        size(v0, arg4, arg5)
    }

    public fun mmb<T0, T1, T2, T3, T4, T5>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg1: bool, arg2: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T2, T3>, arg3: bool, arg4: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T4, T5>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        momentum_leg<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        momentum_leg<T2, T3>(v2, arg2, arg3);
        let v3 = &mut v0;
        b<T4, T5>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun mmc<T0, T1, T2, T3, T4, T5>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg1: bool, arg2: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T2, T3>, arg3: bool, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T4, T5>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        momentum_leg<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        momentum_leg<T2, T3>(v2, arg2, arg3);
        let v3 = &mut v0;
        c<T4, T5>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun mmm<T0, T1, T2, T3, T4, T5>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg1: bool, arg2: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T2, T3>, arg3: bool, arg4: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T4, T5>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        momentum_leg<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        momentum_leg<T2, T3>(v2, arg2, arg3);
        let v3 = &mut v0;
        momentum_leg<T4, T5>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun mmt<T0, T1, T2, T3, T4, T5, T6>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg1: bool, arg2: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T2, T3>, arg3: bool, arg4: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T4, T5, T6>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        momentum_leg<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        momentum_leg<T2, T3>(v2, arg2, arg3);
        let v3 = &mut v0;
        t<T4, T5, T6>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    fun momentum_leg<T0, T1>(arg0: &mut Curve, arg1: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg2: bool) {
        fold(arg0, 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::liquidity<T0, T1>(arg1), 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::sqrt_price<T0, T1>(arg1), 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::swap_fee_rate<T0, T1>(arg1), arg2);
    }

    public fun mt<T0, T1, T2, T3, T4>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg1: bool, arg2: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T2, T3, T4>, arg3: bool, arg4: u64, arg5: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        momentum_leg<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        t<T2, T3, T4>(v2, arg2, arg3);
        size(v0, arg4, arg5)
    }

    public fun mtb<T0, T1, T2, T3, T4, T5, T6>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg1: bool, arg2: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T2, T3, T4>, arg3: bool, arg4: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T5, T6>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        momentum_leg<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        t<T2, T3, T4>(v2, arg2, arg3);
        let v3 = &mut v0;
        b<T5, T6>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun mtc<T0, T1, T2, T3, T4, T5, T6>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg1: bool, arg2: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T2, T3, T4>, arg3: bool, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T5, T6>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        momentum_leg<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        t<T2, T3, T4>(v2, arg2, arg3);
        let v3 = &mut v0;
        c<T5, T6>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun mtm<T0, T1, T2, T3, T4, T5, T6>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg1: bool, arg2: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T2, T3, T4>, arg3: bool, arg4: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T5, T6>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        momentum_leg<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        t<T2, T3, T4>(v2, arg2, arg3);
        let v3 = &mut v0;
        momentum_leg<T5, T6>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun mtt<T0, T1, T2, T3, T4, T5, T6, T7>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg1: bool, arg2: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T2, T3, T4>, arg3: bool, arg4: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T5, T6, T7>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        momentum_leg<T0, T1>(v1, arg0, arg1);
        let v2 = &mut v0;
        t<T2, T3, T4>(v2, arg2, arg3);
        let v3 = &mut v0;
        t<T5, T6, T7>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    fun peak(arg0: &Curve, arg1: u64, arg2: bool) : u256 {
        assert!(arg0.rate <= 340282366920938463463374607431768211455, 0);
        assert!(arg1 > 0 && arg0.rate > 18446744073709551616, 1);
        let v0 = if (arg0.rate < 4722366482869645213696) {
            (0x1::u128::sqrt(((arg0.rate << 56) as u128)) as u256) << 4
        } else {
            (0x1::u128::sqrt((arg0.rate as u128)) as u256) << 32
        };
        let v1 = if (arg2) {
            v0
        } else {
            18446744073709551616
        };
        if (arg0.slope == 0) {
            (arg1 as u256)
        } else {
            0x1::u256::min((arg1 as u256), (v0 - 18446744073709551616) * v1 / arg0.slope)
        }
    }

    fun require_exact_out(arg0: Curve, arg1: u64, arg2: u64, arg3: u64) : u64 {
        let v0 = arg0.slope * (arg1 as u256);
        let v1 = arg0.rate << 64;
        assert!(v1 > v0, 1);
        let v2 = v1 - v0;
        assert!((arg2 as u256) >= (((arg1 as u256) << 128) + v2 - 1) / v2 + (arg3 as u256), 1);
        arg1
    }

    fun s<T0, T1>(arg0: &mut Curve, arg1: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg2: bool) {
        fold(arg0, 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::liquidity<T0, T1>(arg1), 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::sqrt_price<T0, T1>(arg1), 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::swap_fee_rate<T0, T1>(arg1), arg2);
    }

    public fun sfd<T0, T1, T2>(arg0: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T2, T1>, arg1: &0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool_manager::PoolRegistry, arg2: u64, arg3: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg4: &0x2::clock::Clock, arg5: u64, arg6: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        s<T2, T1>(v1, arg0, false);
        let v2 = &mut v0;
        f<T0, T2>(v2, arg1, arg2, false);
        v0.rate = v0.rate * bid<T0, T1>(arg3, arg4) / 18446744073709551616;
        size(v0, arg5, arg6)
    }

    fun size(arg0: Curve, arg1: u64, arg2: u64) : u64 {
        let v0 = peak(&arg0, arg1, false);
        assert!(v0 > 0 && arg0.rate * v0 / (18446744073709551616 + (arg0.slope * v0 >> 64)) >= v0 + (arg2 as u256), 1);
        (v0 as u64)
    }

    fun start() : Curve {
        Curve{
            rate  : 18446744073709551616,
            slope : 0,
        }
    }

    fun t<T0, T1, T2>(arg0: &mut Curve, arg1: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg2: bool) {
        assert!(0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_unlocked<T0, T1, T2>(arg1), 0);
        fold(arg0, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_liquidity<T0, T1, T2>(arg1), 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_sqrt_price<T0, T1, T2>(arg1), (0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_fee<T0, T1, T2>(arg1) as u64), arg2);
    }

    public fun tb<T0, T1, T2, T3, T4>(arg0: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: bool, arg2: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T3, T4>, arg3: bool, arg4: u64, arg5: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        t<T0, T1, T2>(v1, arg0, arg1);
        let v2 = &mut v0;
        b<T3, T4>(v2, arg2, arg3);
        size(v0, arg4, arg5)
    }

    public fun tbb<T0, T1, T2, T3, T4, T5, T6>(arg0: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: bool, arg2: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T3, T4>, arg3: bool, arg4: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T5, T6>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        t<T0, T1, T2>(v1, arg0, arg1);
        let v2 = &mut v0;
        b<T3, T4>(v2, arg2, arg3);
        let v3 = &mut v0;
        b<T5, T6>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun tbc<T0, T1, T2, T3, T4, T5, T6>(arg0: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: bool, arg2: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T3, T4>, arg3: bool, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T5, T6>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        t<T0, T1, T2>(v1, arg0, arg1);
        let v2 = &mut v0;
        b<T3, T4>(v2, arg2, arg3);
        let v3 = &mut v0;
        c<T5, T6>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun tbm<T0, T1, T2, T3, T4, T5, T6>(arg0: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: bool, arg2: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T3, T4>, arg3: bool, arg4: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T5, T6>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        t<T0, T1, T2>(v1, arg0, arg1);
        let v2 = &mut v0;
        b<T3, T4>(v2, arg2, arg3);
        let v3 = &mut v0;
        momentum_leg<T5, T6>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun tbt<T0, T1, T2, T3, T4, T5, T6, T7>(arg0: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: bool, arg2: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T3, T4>, arg3: bool, arg4: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T5, T6, T7>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        t<T0, T1, T2>(v1, arg0, arg1);
        let v2 = &mut v0;
        b<T3, T4>(v2, arg2, arg3);
        let v3 = &mut v0;
        t<T5, T6, T7>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun tc<T0, T1, T2, T3, T4>(arg0: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: bool, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T3, T4>, arg3: bool, arg4: u64, arg5: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        t<T0, T1, T2>(v1, arg0, arg1);
        let v2 = &mut v0;
        c<T3, T4>(v2, arg2, arg3);
        size(v0, arg4, arg5)
    }

    public fun tcb<T0, T1, T2, T3, T4, T5, T6>(arg0: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: bool, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T3, T4>, arg3: bool, arg4: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T5, T6>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        t<T0, T1, T2>(v1, arg0, arg1);
        let v2 = &mut v0;
        c<T3, T4>(v2, arg2, arg3);
        let v3 = &mut v0;
        b<T5, T6>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun tcc<T0, T1, T2, T3, T4, T5, T6>(arg0: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: bool, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T3, T4>, arg3: bool, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T5, T6>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        t<T0, T1, T2>(v1, arg0, arg1);
        let v2 = &mut v0;
        c<T3, T4>(v2, arg2, arg3);
        let v3 = &mut v0;
        c<T5, T6>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun tcm<T0, T1, T2, T3, T4, T5, T6>(arg0: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: bool, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T3, T4>, arg3: bool, arg4: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T5, T6>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        t<T0, T1, T2>(v1, arg0, arg1);
        let v2 = &mut v0;
        c<T3, T4>(v2, arg2, arg3);
        let v3 = &mut v0;
        momentum_leg<T5, T6>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun tct<T0, T1, T2, T3, T4, T5, T6, T7>(arg0: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: bool, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T3, T4>, arg3: bool, arg4: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T5, T6, T7>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        t<T0, T1, T2>(v1, arg0, arg1);
        let v2 = &mut v0;
        c<T3, T4>(v2, arg2, arg3);
        let v3 = &mut v0;
        t<T5, T6, T7>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun tm<T0, T1, T2, T3, T4>(arg0: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: bool, arg2: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T3, T4>, arg3: bool, arg4: u64, arg5: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        t<T0, T1, T2>(v1, arg0, arg1);
        let v2 = &mut v0;
        momentum_leg<T3, T4>(v2, arg2, arg3);
        size(v0, arg4, arg5)
    }

    public fun tmb<T0, T1, T2, T3, T4, T5, T6>(arg0: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: bool, arg2: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T3, T4>, arg3: bool, arg4: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T5, T6>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        t<T0, T1, T2>(v1, arg0, arg1);
        let v2 = &mut v0;
        momentum_leg<T3, T4>(v2, arg2, arg3);
        let v3 = &mut v0;
        b<T5, T6>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun tmc<T0, T1, T2, T3, T4, T5, T6>(arg0: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: bool, arg2: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T3, T4>, arg3: bool, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T5, T6>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        t<T0, T1, T2>(v1, arg0, arg1);
        let v2 = &mut v0;
        momentum_leg<T3, T4>(v2, arg2, arg3);
        let v3 = &mut v0;
        c<T5, T6>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun tmm<T0, T1, T2, T3, T4, T5, T6>(arg0: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: bool, arg2: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T3, T4>, arg3: bool, arg4: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T5, T6>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        t<T0, T1, T2>(v1, arg0, arg1);
        let v2 = &mut v0;
        momentum_leg<T3, T4>(v2, arg2, arg3);
        let v3 = &mut v0;
        momentum_leg<T5, T6>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun tmt<T0, T1, T2, T3, T4, T5, T6, T7>(arg0: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: bool, arg2: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T3, T4>, arg3: bool, arg4: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T5, T6, T7>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        t<T0, T1, T2>(v1, arg0, arg1);
        let v2 = &mut v0;
        momentum_leg<T3, T4>(v2, arg2, arg3);
        let v3 = &mut v0;
        t<T5, T6, T7>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun tt<T0, T1, T2, T3, T4, T5>(arg0: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: bool, arg2: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T3, T4, T5>, arg3: bool, arg4: u64, arg5: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        t<T0, T1, T2>(v1, arg0, arg1);
        let v2 = &mut v0;
        t<T3, T4, T5>(v2, arg2, arg3);
        size(v0, arg4, arg5)
    }

    public fun ttb<T0, T1, T2, T3, T4, T5, T6, T7>(arg0: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: bool, arg2: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T3, T4, T5>, arg3: bool, arg4: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T6, T7>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        t<T0, T1, T2>(v1, arg0, arg1);
        let v2 = &mut v0;
        t<T3, T4, T5>(v2, arg2, arg3);
        let v3 = &mut v0;
        b<T6, T7>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun ttc<T0, T1, T2, T3, T4, T5, T6, T7>(arg0: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: bool, arg2: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T3, T4, T5>, arg3: bool, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T6, T7>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        t<T0, T1, T2>(v1, arg0, arg1);
        let v2 = &mut v0;
        t<T3, T4, T5>(v2, arg2, arg3);
        let v3 = &mut v0;
        c<T6, T7>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun ttm<T0, T1, T2, T3, T4, T5, T6, T7>(arg0: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: bool, arg2: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T3, T4, T5>, arg3: bool, arg4: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T6, T7>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        t<T0, T1, T2>(v1, arg0, arg1);
        let v2 = &mut v0;
        t<T3, T4, T5>(v2, arg2, arg3);
        let v3 = &mut v0;
        momentum_leg<T6, T7>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    public fun ttt<T0, T1, T2, T3, T4, T5, T6, T7, T8>(arg0: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: bool, arg2: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T3, T4, T5>, arg3: bool, arg4: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T6, T7, T8>, arg5: bool, arg6: u64, arg7: u64) : u64 {
        let v0 = start();
        let v1 = &mut v0;
        t<T0, T1, T2>(v1, arg0, arg1);
        let v2 = &mut v0;
        t<T3, T4, T5>(v2, arg2, arg3);
        let v3 = &mut v0;
        t<T6, T7, T8>(v3, arg4, arg5);
        size(v0, arg6, arg7)
    }

    // decompiled from Move bytecode v7
}

