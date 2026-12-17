module 0x538a8b7248e0bea76c34473344b35e95a6d38a5dacf9b161c1ce517c5bc34da3::pair {
    struct Debt<phantom T0, phantom T1> {
        first: 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>,
        second: 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>,
        left: u64,
        right: u64,
        out_a: bool,
    }

    public fun cover<T0, T1, T2>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T2>, arg4: &0x2::clock::Clock, arg5: u64, arg6: u64, arg7: u128, arg8: u128, arg9: u128, arg10: &mut 0x2::balance::Balance<T2>) : 0x2::balance::Balance<T1> {
        let (v0, v1, v2) = take_b<T0, T1>(arg0, arg1, arg2, arg4, arg5, arg6, arg7, arg8);
        let (v3, v4, v5) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T2>(arg0, arg3, false, false, v2, arg9, arg4);
        let v6 = v5;
        0x2::balance::destroy_zero<T2>(v4);
        let v7 = exact<T0>(v3, v2);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T2>(arg0, arg3, 0x2::balance::zero<T0>(), 0x2::balance::split<T2>(arg10, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T2>(&v6)), v6);
        let v8 = &mut v7;
        repay_b<T0, T1>(arg0, arg1, arg2, v1, v8);
        0x2::balance::destroy_zero<T0>(v7);
        v0
    }

    public(friend) fun exact<T0>(arg0: 0x2::balance::Balance<T0>, arg1: u64) : 0x2::balance::Balance<T0> {
        assert!(0x2::balance::value<T0>(&arg0) == arg1, 2);
        arg0
    }

    fun loan<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: &0x2::clock::Clock, arg4: u64, arg5: u64, arg6: u128, arg7: u128, arg8: bool) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>, Debt<T0, T1>, u64) {
        assert!(0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg1) != 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg2), 4);
        let v0 = rest(arg4, arg5);
        let (v1, v2, v3) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg0, arg1, !arg8, false, v0, arg6, arg3);
        let v4 = v3;
        let v5 = v2;
        let v6 = v1;
        let v7 = if (arg8) {
            0x2::balance::value<T0>(&v6)
        } else {
            0x2::balance::value<T1>(&v5)
        };
        assert!(v7 == v0, 2);
        let (v8, v9, v10) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg0, arg2, !arg8, false, arg5, arg7, arg3);
        let v11 = v10;
        let v12 = v9;
        let v13 = v8;
        let v14 = if (arg8) {
            0x2::balance::value<T0>(&v13)
        } else {
            0x2::balance::value<T1>(&v12)
        };
        assert!(v14 == arg5, 2);
        0x2::balance::join<T0>(&mut v6, v13);
        0x2::balance::join<T1>(&mut v5, v12);
        let v15 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v4);
        let v16 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v11);
        let v17 = Debt<T0, T1>{
            first  : v4,
            second : v11,
            left   : v15,
            right  : v16,
            out_a  : arg8,
        };
        (v6, v5, v17, v15 + v16)
    }

    public fun repay_a<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: Debt<T0, T1>, arg4: &mut 0x2::balance::Balance<T1>) {
        let Debt {
            first  : v0,
            second : v1,
            left   : v2,
            right  : v3,
            out_a  : v4,
        } = arg3;
        assert!(v4, 3);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(arg4, v2), v0);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg0, arg2, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(arg4, v3), v1);
    }

    public fun repay_b<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: Debt<T0, T1>, arg4: &mut 0x2::balance::Balance<T0>) {
        let Debt {
            first  : v0,
            second : v1,
            left   : v2,
            right  : v3,
            out_a  : v4,
        } = arg3;
        assert!(!v4, 3);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0x2::balance::split<T0>(arg4, v2), 0x2::balance::zero<T1>(), v0);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg0, arg2, 0x2::balance::split<T0>(arg4, v3), 0x2::balance::zero<T1>(), v1);
    }

    public(friend) fun rest(arg0: u64, arg1: u64) : u64 {
        assert!(arg1 > 0 && arg1 < arg0, 1);
        arg0 - arg1
    }

    public fun take_a<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: &0x2::clock::Clock, arg4: u64, arg5: u64, arg6: u128, arg7: u128) : (0x2::balance::Balance<T0>, Debt<T0, T1>, u64) {
        let (v0, v1, v2, v3) = loan<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, true);
        0x2::balance::destroy_zero<T1>(v1);
        (v0, v2, v3)
    }

    public fun take_b<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: &0x2::clock::Clock, arg4: u64, arg5: u64, arg6: u128, arg7: u128) : (0x2::balance::Balance<T1>, Debt<T0, T1>, u64) {
        let (v0, v1, v2, v3) = loan<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, false);
        0x2::balance::destroy_zero<T0>(v0);
        (v1, v2, v3)
    }

    // decompiled from Move bytecode v7
}

