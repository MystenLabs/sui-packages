module 0xf5facce54c142fc2219aeb1f234e5061b01df9510a01595c6154cdff66eaad9b::expect_swap {
    struct ExpectSwapResult has copy, drop, store {
        amount_in: u256,
        amount_out: u256,
        fee_amount: u256,
        fee_rate: u64,
        after_sqrt_price: u128,
        is_exceed: bool,
        step_results: vector<SwapStepResult>,
    }

    struct SwapStepResult has copy, drop, store {
        current_sqrt_price: u128,
        target_sqrt_price: u128,
        current_liquidity: u128,
        amount_in: u256,
        amount_out: u256,
        fee_amount: u256,
        remainder_amount: u64,
    }

    struct SwapResult has copy, drop {
        amount_in: u256,
        amount_out: u256,
        fee_amount: u256,
    }

    struct ExpectSwapResultEvent has copy, drop {
        pool: 0x2::object::ID,
        a2b: bool,
        by_amount_in: bool,
        amount: u64,
        data: ExpectSwapResult,
        current_sqrt_price: u128,
    }

    public fun expect_swap<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg1: bool, arg2: bool, arg3: u64) : ExpectSwapResult {
        expect_swap_capped<T0, T1>(arg0, arg1, arg2, arg3, 500)
    }

    fun check_remainer_amount_sub(arg0: u64, arg1: u64) : u64 {
        assert!(arg0 >= arg1, 4);
        arg0 - arg1
    }

    fun default_swap_result() : SwapResult {
        SwapResult{
            amount_in  : 0,
            amount_out : 0,
            fee_amount : 0,
        }
    }

    fun expect_swap_capped<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg1: bool, arg2: bool, arg3: u64, arg4: u64) : ExpectSwapResult {
        let v0 = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::current_sqrt_price<T0, T1>(arg0);
        let v1 = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::liquidity<T0, T1>(arg0);
        let v2 = default_swap_result();
        let v3 = arg3;
        let v4 = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick::first_score_for_swap(0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::tick_manager<T0, T1>(arg0), 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::current_tick_index<T0, T1>(arg0), arg1);
        let v5 = ExpectSwapResult{
            amount_in        : 0,
            amount_out       : 0,
            fee_amount       : 0,
            fee_rate         : 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::fee_rate<T0, T1>(arg0),
            after_sqrt_price : 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::current_sqrt_price<T0, T1>(arg0),
            is_exceed        : false,
            step_results     : 0x1::vector::empty<SwapStepResult>(),
        };
        while (v3 > 0) {
            if (0x3b3ad1c1f5aef9856bd302c9947dd210798865b4d4f54efb524ec00123931a8a::option_u64::is_none(&v4) || 0x1::vector::length<SwapStepResult>(&v5.step_results) >= arg4) {
                v5.is_exceed = true;
                break
            };
            let (v6, v7) = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick::borrow_tick_for_swap(0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::tick_manager<T0, T1>(arg0), 0x3b3ad1c1f5aef9856bd302c9947dd210798865b4d4f54efb524ec00123931a8a::option_u64::borrow(&v4), arg1);
            v4 = v7;
            let v8 = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick::sqrt_price(v6);
            let (v9, v10, v11, v12) = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::clmm_math::compute_swap_step(v0, v8, v1, v3, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::fee_rate<T0, T1>(arg0), arg1, arg2);
            let v13 = (v9 as u256);
            let v14 = (v10 as u256);
            let v15 = (v12 as u256);
            if (v13 != 0 || v15 != 0) {
                let v16 = if (arg2) {
                    check_remainer_amount_sub(check_remainer_amount_sub(v3, (v13 as u64)), (v15 as u64))
                } else {
                    check_remainer_amount_sub(v3, (v14 as u64))
                };
                v3 = v16;
                let v17 = &mut v2;
                update_swap_result(v17, v13, v14, v15);
            };
            let v18 = SwapStepResult{
                current_sqrt_price : v0,
                target_sqrt_price  : v8,
                current_liquidity  : v1,
                amount_in          : v13,
                amount_out         : v14,
                fee_amount         : v15,
                remainder_amount   : v3,
            };
            0x1::vector::push_back<SwapStepResult>(&mut v5.step_results, v18);
            if (v11 == v8) {
                v0 = v8;
                let v19 = if (arg1) {
                    0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i128::neg(0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick::liquidity_net(v6))
                } else {
                    0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick::liquidity_net(v6)
                };
                if (!0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i128::is_neg(v19)) {
                    let v20 = 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i128::abs_u128(v19);
                    assert!(0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::math_u128::add_check(v1, v20), 5);
                    v1 = v1 + v20;
                    continue
                };
                let v21 = 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i128::abs_u128(v19);
                assert!(v1 >= v21, 5);
                v1 = v1 - v21;
                continue
            };
            v0 = v11;
        };
        v5.amount_in = v2.amount_in;
        v5.amount_out = v2.amount_out;
        v5.fee_amount = v2.fee_amount;
        v5.after_sqrt_price = v0;
        v5
    }

    public fun expect_swap_result_after_sqrt_price(arg0: &ExpectSwapResult) : u128 {
        arg0.after_sqrt_price
    }

    public fun expect_swap_result_amount_in(arg0: &ExpectSwapResult) : u256 {
        arg0.amount_in
    }

    public fun expect_swap_result_amount_out(arg0: &ExpectSwapResult) : u256 {
        arg0.amount_out
    }

    public fun expect_swap_result_fee_amount(arg0: &ExpectSwapResult) : u256 {
        arg0.fee_amount
    }

    public fun expect_swap_result_fee_rate(arg0: &ExpectSwapResult) : u64 {
        arg0.fee_rate
    }

    public fun expect_swap_result_is_exceed(arg0: &ExpectSwapResult) : bool {
        arg0.is_exceed
    }

    public fun expect_swap_result_step_results(arg0: &ExpectSwapResult) : &vector<SwapStepResult> {
        &arg0.step_results
    }

    public fun expect_swap_result_step_swap_result(arg0: &ExpectSwapResult, arg1: u64) : &SwapStepResult {
        0x1::vector::borrow<SwapStepResult>(&arg0.step_results, arg1)
    }

    public fun expect_swap_result_steps_length(arg0: &ExpectSwapResult) : u64 {
        0x1::vector::length<SwapStepResult>(&arg0.step_results)
    }

    public fun get_expect_swap_result<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg1: bool, arg2: bool, arg3: u64) {
        let v0 = ExpectSwapResultEvent{
            pool               : 0x2::object::id<0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>>(arg0),
            a2b                : arg1,
            by_amount_in       : arg2,
            amount             : arg3,
            data               : expect_swap<T0, T1>(arg0, arg1, arg2, arg3),
            current_sqrt_price : 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::current_sqrt_price<T0, T1>(arg0),
        };
        0x2::event::emit<ExpectSwapResultEvent>(v0);
    }

    public fun max_swap_steps() : u64 {
        500
    }

    public fun step_swap_result_amount_in(arg0: &SwapStepResult) : u256 {
        arg0.amount_in
    }

    public fun step_swap_result_amount_out(arg0: &SwapStepResult) : u256 {
        arg0.amount_out
    }

    public fun step_swap_result_current_liquidity(arg0: &SwapStepResult) : u128 {
        arg0.current_liquidity
    }

    public fun step_swap_result_current_sqrt_price(arg0: &SwapStepResult) : u128 {
        arg0.current_sqrt_price
    }

    public fun step_swap_result_fee_amount(arg0: &SwapStepResult) : u256 {
        arg0.fee_amount
    }

    public fun step_swap_result_remainder_amount(arg0: &SwapStepResult) : u64 {
        arg0.remainder_amount
    }

    public fun step_swap_result_target_sqrt_price(arg0: &SwapStepResult) : u128 {
        arg0.target_sqrt_price
    }

    fun update_swap_result(arg0: &mut SwapResult, arg1: u256, arg2: u256, arg3: u256) {
        assert!(0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::math_u256::add_check(arg0.amount_in, arg1), 0);
        assert!(0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::math_u256::add_check(arg0.amount_out, arg2), 1);
        assert!(0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::math_u256::add_check(arg0.fee_amount, arg3), 2);
        arg0.amount_in = arg0.amount_in + arg1;
        arg0.amount_out = arg0.amount_out + arg2;
        arg0.fee_amount = arg0.fee_amount + arg3;
    }

    // decompiled from Move bytecode v7
}

