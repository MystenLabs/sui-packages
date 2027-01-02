module 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::quote {
    public fun bluefin<T0, T1>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: bool) {
        let v0 = if (arg2) {
            4295048017
        } else {
            79226673515401279992447579054
        };
        let v1 = 0;
        while (v1 < 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::grid_len(arg0)) {
            let v2 = 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::rung_amount(arg0, v1);
            if (v2 > 0) {
                let v3 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::calculate_swap_results<T0, T1>(arg1, arg2, true, v2, v0);
                let v4 = if (0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_swap_result_is_exceed(&v3)) {
                    0
                } else {
                    0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_swap_result_amount_calculated(&v3)
                };
                0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::set_rung_amount(arg0, v1, v4);
            };
            v1 = v1 + 1;
        };
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::finish_quote_hop(arg0);
    }

    public fun cetus<T0, T1>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: bool) {
        let v0 = 0;
        while (v0 < 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::grid_len(arg0)) {
            let v1 = 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::rung_amount(arg0, v0);
            if (v1 > 0) {
                let v2 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculate_swap_result<T0, T1>(arg1, arg2, true, v1);
                let v3 = if (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_is_exceed(&v2)) {
                    0
                } else {
                    0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_amount_out(&v2)
                };
                0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::set_rung_amount(arg0, v0, v3);
            };
            v0 = v0 + 1;
        };
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::finish_quote_hop(arg0);
    }

    fun decode_turbos_out(arg0: vector<u8>, arg1: bool, arg2: u64) : u64 {
        let v0 = 0x2::bcs::new(arg0);
        0x2::bcs::peel_u128(&mut v0);
        0x2::bcs::peel_u128(&mut v0);
        0x2::bcs::peel_u32(&mut v0);
        0x2::bcs::peel_u128(&mut v0);
        0x2::bcs::peel_u128(&mut v0);
        0x2::bcs::peel_u128(&mut v0);
        let v1 = 0x2::bcs::into_remainder_bytes(v0);
        assert!(0x1::vector::is_empty<u8>(&v1), 180);
        let (v2, v3) = if (arg1) {
            (0x2::bcs::peel_u128(&mut v0), 0x2::bcs::peel_u128(&mut v0))
        } else {
            (0x2::bcs::peel_u128(&mut v0), 0x2::bcs::peel_u128(&mut v0))
        };
        let v4 = if (0x2::bcs::peel_u128(&mut v0) != 0) {
            true
        } else if (v2 != (arg2 as u128)) {
            true
        } else if (0x2::bcs::peel_u128(&mut v0) == 0) {
            true
        } else {
            v3 > 18446744073709551615
        };
        if (v4) {
            0
        } else {
            (v3 as u64)
        }
    }

    public fun deepbook<T0, T1>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: bool, arg3: &0x2::clock::Clock) {
        let (_, v1, v2) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_book_params<T0, T1>(arg1);
        let v3 = 0;
        while (v3 < 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::grid_len(arg0)) {
            let v4 = 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::rung_amount(arg0, v3);
            if (v4 > 0) {
                let v5 = if (arg2) {
                    let v6 = if (v1 > 0) {
                        v4 / v1 * v1
                    } else {
                        v4
                    };
                    if (v6 < v2) {
                        0
                    } else {
                        let (_, v8, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quantity_out_input_fee<T0, T1>(arg1, v6, 0, arg3);
                        v8
                    }
                } else {
                    let (v10, _, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quantity_out_input_fee<T0, T1>(arg1, 0, v4, arg3);
                    let v13 = if (v1 > 0) {
                        v10 - v10 % v1
                    } else {
                        v10
                    };
                    if (v13 < v2) {
                        0
                    } else {
                        v13
                    }
                };
                0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::set_rung_amount(arg0, v3, v5);
            };
            v3 = v3 + 1;
        };
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::finish_quote_hop(arg0);
    }

    public fun deepbook_vip<T0, T1>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: bool, arg3: u64, arg4: &0x2::clock::Clock) {
        let (_, v1, v2) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_book_params<T0, T1>(arg1);
        let v3 = (0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::constants::float_scaling() as u128);
        let v4 = 0;
        while (v4 < 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::grid_len(arg0)) {
            let v5 = 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::rung_amount(arg0, v4);
            if (v5 > 0) {
                let v6 = if (arg2) {
                    let v7 = if (v1 > 0) {
                        v5 / v1 * v1
                    } else {
                        v5
                    };
                    if (v7 < v2) {
                        0
                    } else {
                        let (_, v9, v10) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quantity_out<T0, T1>(arg1, v7, 0, arg4);
                        let v11 = ((((v10 as u128) * (arg3 as u128) + v3 - 1) / v3) as u64);
                        if (v9 > v11) {
                            v9 - v11
                        } else {
                            0
                        }
                    }
                } else {
                    let (v12, _, v14) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quantity_out<T0, T1>(arg1, 0, v5, arg4);
                    let v15 = if (v1 > 0) {
                        v12 - v12 % v1
                    } else {
                        v12
                    };
                    if (v15 < v2) {
                        0
                    } else {
                        let v16 = ((((v14 as u128) * (arg3 as u128) + v3 - 1) / v3) as u64);
                        if (v15 > v16) {
                            v15 - v16
                        } else {
                            0
                        }
                    }
                };
                0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::set_rung_amount(arg0, v4, v6);
            };
            v4 = v4 + 1;
        };
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::finish_quote_hop(arg0);
    }

    public fun ferra<T0, T1>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::Pool<T0, T1>, arg2: bool) {
        let v0 = 0;
        while (v0 < 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::grid_len(arg0)) {
            let v1 = 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::rung_amount(arg0, v0);
            if (v1 > 0) {
                let v2 = 0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::calculate_swap_result<T0, T1>(arg1, arg2, true, v1);
                let v3 = if (0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::calculated_swap_result_is_exceed(&v2)) {
                    0
                } else {
                    0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::calculated_swap_result_amount_out(&v2)
                };
                0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::set_rung_amount(arg0, v0, v3);
            };
            v0 = v0 + 1;
        };
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::finish_quote_hop(arg0);
    }

    public fun magma<T0, T1>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg2: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg3: bool) {
        let v0 = 0;
        while (v0 < 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::grid_len(arg0)) {
            let v1 = 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::rung_amount(arg0, v0);
            if (v1 > 0) {
                let v2 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::calculate_swap_result<T0, T1>(arg1, arg2, arg3, true, v1);
                let v3 = if (0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::calculated_swap_result_is_exceed(&v2)) {
                    0
                } else {
                    0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::calculated_swap_result_amount_out(&v2)
                };
                0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::set_rung_amount(arg0, v0, v3);
            };
            v0 = v0 + 1;
        };
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::finish_quote_hop(arg0);
    }

    public fun momentum<T0, T1>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg2: bool) {
        let v0 = if (arg2) {
            4295048017
        } else {
            79226673515401279992447579054
        };
        let v1 = 0;
        while (v1 < 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::grid_len(arg0)) {
            let v2 = 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::rung_amount(arg0, v1);
            if (v2 > 0) {
                let v3 = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::compute_swap_result<T0, T1>(arg1, arg2, true, v0, v2);
                0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::set_rung_amount(arg0, v1, 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::get_state_amount_calculated(&v3));
            };
            v1 = v1 + 1;
        };
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::finish_quote_hop(arg0);
    }

    public fun suidex_v3<T0, T1>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg2: bool) {
        let v0 = if (arg2) {
            4295048017
        } else {
            79226673515401279992447579054
        };
        let v1 = 0;
        while (v1 < 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::grid_len(arg0)) {
            let v2 = 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::rung_amount(arg0, v1);
            if (v2 > 0) {
                let v3 = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::compute_swap_result<T0, T1>(arg1, arg2, true, v0, v2);
                0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::set_rung_amount(arg0, v1, 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::get_state_amount_calculated(&v3));
            };
            v1 = v1 + 1;
        };
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::finish_quote_hop(arg0);
    }

    public fun turbos<T0, T1, T2>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg2: bool, arg3: &0x2::clock::Clock, arg4: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg5: &mut 0x2::tx_context::TxContext) {
        let v0 = if (arg2) {
            4295048017
        } else {
            79226673515401279992447579054
        };
        let v1 = 0;
        while (v1 < 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::grid_len(arg0)) {
            let v2 = 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::rung_amount(arg0, v1);
            if (v2 > 0) {
                let v3 = if (!0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_unlocked<T0, T1, T2>(arg1)) {
                    0
                } else {
                    let v4 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool_fetcher::compute_swap_result<T0, T1, T2>(arg1, arg2, (v2 as u128), true, v0, arg3, arg4, arg5);
                    decode_turbos_out(0x2::bcs::to_bytes<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::ComputeSwapState>(&v4), arg2, v2)
                };
                0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::set_rung_amount(arg0, v1, v3);
            };
            v1 = v1 + 1;
        };
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::finish_quote_hop(arg0);
    }

    // decompiled from Move bytecode v7
}

