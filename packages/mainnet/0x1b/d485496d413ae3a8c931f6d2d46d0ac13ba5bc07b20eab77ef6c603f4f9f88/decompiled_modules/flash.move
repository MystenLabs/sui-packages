module 0x922efd813059dd8fea6b3f2a2bde300362cf0efd619c3610d33b3e98a912c8a6::flash {
    struct Settlement has copy, drop {
        remainder: u64,
        gas_allowance: u64,
        deep_cost: u64,
    }

    public fun open_a2b<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &0x2::clock::Clock, arg3: u64, arg4: u128) : (0x2::balance::Balance<T1>, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>) {
        assert!(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg1) >= arg4, 140);
        0x823f2530c2e3371c27b86a31378ecb2fa31671f1b0f6bdf463673bbe0f09033d::cetus::open_a2b<T0, T1>(arg0, arg1, arg2, arg3)
    }

    public fun open_b2a<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &0x2::clock::Clock, arg3: u64, arg4: u128) : (0x2::balance::Balance<T0>, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>) {
        assert!(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg1) <= arg4, 140);
        0x823f2530c2e3371c27b86a31378ecb2fa31671f1b0f6bdf463673bbe0f09033d::cetus::open_b2a<T0, T1>(arg0, arg1, arg2, arg3)
    }

    public fun ask<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &0x2::clock::Clock, arg2: 0x2::balance::Balance<T0>, arg3: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        let (v0, v1) = 0xa68b5415932fb44b1fc43fb7890175af15a5b378448d7943b24c239c16d007a4::deepbook::ask_direct<T0, T1>(arg0, arg1, arg2, arg3);
        finish_book<T0, T1>(v0, v1, arg3)
    }

    public fun bid<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &0x2::clock::Clock, arg2: 0x2::balance::Balance<T1>, arg3: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        let (v0, v1) = 0xa68b5415932fb44b1fc43fb7890175af15a5b378448d7943b24c239c16d007a4::deepbook::bid_direct<T0, T1>(arg0, arg1, arg2, arg3);
        finish_book<T1, T0>(v0, v1, arg3)
    }

    fun check_floor(arg0: u64, arg1: u64, arg2: u64) {
        assert!(arg1 > 0, 143);
        assert!((arg0 as u128) >= (arg1 as u128) + (arg2 as u128), 142);
    }

    fun check_repay(arg0: u64, arg1: u64) {
        assert!(arg0 >= arg1, 141);
    }

    fun finish_book<T0, T1>(arg0: 0x2::balance::Balance<T1>, arg1: 0x2::balance::Balance<T0>, arg2: &0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        assert!(0x2::balance::value<T1>(&arg0) > 0, 144);
        if (0x2::balance::value<T0>(&arg1) == 0) {
            0x2::balance::destroy_zero<T0>(arg1);
        } else {
            0x2::balance::send_funds<T0>(arg1, 0x2::tx_context::sender(arg2));
        };
        arg0
    }

    public fun repay_a2b<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T0>, arg3: 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>, arg4: u64, arg5: u64, arg6: address) {
        check_repay(0x2::balance::value<T0>(&arg2), 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&arg3));
        settle<T0>(0x823f2530c2e3371c27b86a31378ecb2fa31671f1b0f6bdf463673bbe0f09033d::cetus::close_a2b<T0, T1>(arg0, arg1, arg2, arg3), arg4, arg5, arg6);
    }

    public fun repay_b2a<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T1>, arg3: 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>, arg4: u64, arg5: u64, arg6: address) {
        check_repay(0x2::balance::value<T1>(&arg2), 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&arg3));
        settle<T1>(0x823f2530c2e3371c27b86a31378ecb2fa31671f1b0f6bdf463673bbe0f09033d::cetus::close_b2a<T0, T1>(arg0, arg1, arg2, arg3), arg4, arg5, arg6);
    }

    fun settle<T0>(arg0: 0x2::balance::Balance<T0>, arg1: u64, arg2: u64, arg3: address) {
        check_floor(0x2::balance::value<T0>(&arg0), arg1, arg2);
        let v0 = Settlement{
            remainder     : 0x2::balance::value<T0>(&arg0),
            gas_allowance : arg1,
            deep_cost     : 0,
        };
        0x2::event::emit<Settlement>(v0);
        0x2::balance::send_funds<T0>(arg0, arg3);
    }

    // decompiled from Move bytecode v7
}

