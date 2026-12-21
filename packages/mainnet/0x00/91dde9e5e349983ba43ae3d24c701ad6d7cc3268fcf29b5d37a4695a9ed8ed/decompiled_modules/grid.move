module 0x91dde9e5e349983ba43ae3d24c701ad6d7cc3268fcf29b5d37a4695a9ed8ed::grid {
    struct Grid has drop {
        inputs: vector<u64>,
        outputs: vector<u64>,
        hops: u64,
    }

    public fun bluefin<T0, T1>(arg0: &mut Grid, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: bool, arg3: u128) {
        let v0 = &mut arg0.outputs;
        let v1 = 0;
        while (v1 < 0x1::vector::length<u64>(v0)) {
            let v2 = 0x1::vector::borrow_mut<u64>(v0, v1);
            if (*v2 > 0) {
                let v3 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::calculate_swap_results<T0, T1>(arg1, arg2, true, *v2, arg3);
                let v4 = if (0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_swap_result_is_exceed(&v3)) {
                    0
                } else {
                    0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_swap_result_amount_calculated(&v3)
                };
                *v2 = v4;
            };
            v1 = v1 + 1;
        };
        arg0.hops = arg0.hops + 1;
    }

    public fun book<T0, T1>(arg0: &mut Grid, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: bool, arg3: &0x2::clock::Clock) {
        let v0 = &mut arg0.outputs;
        let v1 = 0;
        while (v1 < 0x1::vector::length<u64>(v0)) {
            let v2 = 0x1::vector::borrow_mut<u64>(v0, v1);
            if (*v2 > 0) {
                let v3 = if (arg2) {
                    *v2
                } else {
                    0
                };
                let v4 = if (arg2) {
                    0
                } else {
                    *v2
                };
                let (v5, v6, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quantity_out_input_fee<T0, T1>(arg1, v3, v4, arg3);
                let v8 = if (arg2) {
                    v6
                } else {
                    v5
                };
                *v2 = v8;
            };
            v1 = v1 + 1;
        };
        arg0.hops = arg0.hops + 1;
    }

    public fun cetus<T0, T1>(arg0: &mut Grid, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: bool) {
        let v0 = &mut arg0.outputs;
        let v1 = 0;
        while (v1 < 0x1::vector::length<u64>(v0)) {
            let v2 = 0x1::vector::borrow_mut<u64>(v0, v1);
            if (*v2 > 0) {
                let v3 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculate_swap_result<T0, T1>(arg1, arg2, true, *v2);
                let v4 = if (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_is_exceed(&v3)) {
                    0
                } else {
                    0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_amount_out(&v3)
                };
                *v2 = v4;
            };
            v1 = v1 + 1;
        };
        arg0.hops = arg0.hops + 1;
    }

    public fun momentum<T0, T1>(arg0: &mut Grid, arg1: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg2: bool, arg3: u128) {
        let v0 = &mut arg0.outputs;
        let v1 = 0;
        while (v1 < 0x1::vector::length<u64>(v0)) {
            let v2 = 0x1::vector::borrow_mut<u64>(v0, v1);
            if (*v2 > 0) {
                let v3 = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::compute_swap_result<T0, T1>(arg1, arg2, true, arg3, *v2);
                let v4 = if (0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::get_state_amount_specified(&v3) > 0) {
                    0
                } else {
                    0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::get_state_amount_calculated(&v3)
                };
                *v2 = v4;
            };
            v1 = v1 + 1;
        };
        arg0.hops = arg0.hops + 1;
    }

    public fun pick(arg0: Grid, arg1: u64) : u64 {
        let v0 = if (arg0.hops >= 2) {
            if (arg0.hops <= 4) {
                arg1 > 0
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 3);
        let v1 = 0;
        let v2 = 0;
        let v3 = 0;
        while (v1 < 0x1::vector::length<u64>(&arg0.inputs)) {
            let v4 = *0x1::vector::borrow<u64>(&arg0.inputs, v1);
            let v5 = *0x1::vector::borrow<u64>(&arg0.outputs, v1);
            if (v5 > v4 && v5 - v4 > v3) {
                v2 = v4;
                v3 = v5 - v4;
            };
            v1 = v1 + 1;
        };
        assert!(v3 >= arg1, 4);
        v2
    }

    public fun start(arg0: vector<u64>) : Grid {
        let v0 = 0x1::vector::length<u64>(&arg0);
        assert!(v0 > 0 && v0 <= 6, 1);
        let v1 = 0;
        let v2 = &arg0;
        let v3 = 0;
        while (v3 < 0x1::vector::length<u64>(v2)) {
            let v4 = 0x1::vector::borrow<u64>(v2, v3);
            assert!(*v4 > v1, 2);
            v1 = *v4;
            v3 = v3 + 1;
        };
        Grid{
            inputs  : arg0,
            outputs : arg0,
            hops    : 0,
        }
    }

    public fun suidexv3<T0, T1>(arg0: &mut Grid, arg1: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg2: bool, arg3: u128) {
        let v0 = &mut arg0.outputs;
        let v1 = 0;
        while (v1 < 0x1::vector::length<u64>(v0)) {
            let v2 = 0x1::vector::borrow_mut<u64>(v0, v1);
            if (*v2 > 0) {
                let v3 = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::compute_swap_result<T0, T1>(arg1, arg2, true, arg3, *v2);
                let v4 = if (0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::get_state_amount_specified(&v3) > 0) {
                    0
                } else {
                    0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::get_state_amount_calculated(&v3)
                };
                *v2 = v4;
            };
            v1 = v1 + 1;
        };
        arg0.hops = arg0.hops + 1;
    }

    // decompiled from Move bytecode v7
}

