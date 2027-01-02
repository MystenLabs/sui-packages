module 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::exec {
    struct DeepLoan<phantom T0, phantom T1> {
        loan: 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::vault::FlashLoan,
        owed: u64,
        dust: 0x2::balance::Balance<T0>,
        quote_dust: 0x2::balance::Balance<T1>,
    }

    fun assert_bm_empty<T0, T1>(arg0: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager) {
        let v0 = if (0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T0>(arg1) == 0) {
            if (0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T1>(arg1) == 0) {
                0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg1) == 0
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 162);
        let (v1, v2, v3) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::locked_balance<T0, T1>(arg0, arg1);
        let v4 = if (v1 == 0) {
            if (v2 == 0) {
                v3 == 0
            } else {
                false
            }
        } else {
            false
        };
        assert!(v4, 163);
    }

    public fun begin_hop_balance<T0>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: 0x2::balance::Balance<T0>, arg2: address) : 0x2::balance::Balance<T0> {
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::begin_exec_hop(arg0);
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0) || 0x2::balance::value<T0>(&arg1) == 0) {
            0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::send_or_destroy<T0>(arg1, arg2);
            0x2::balance::zero<T0>()
        } else {
            arg1
        }
    }

    public fun bluefin_borrow_a2b<T0, T1>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: &0x2::clock::Clock) : (0x2::balance::Balance<T1>, 0x1::option::Option<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::FlashSwapReceipt<T0, T1>>) {
        let v0 = 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::begin_exec_hop(arg0);
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0) || v0 == 0) {
            return (0x2::balance::zero<T1>(), 0x1::option::none<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::FlashSwapReceipt<T0, T1>>())
        };
        let (v1, v2, v3) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::flash_swap<T0, T1>(arg3, arg1, arg2, true, true, v0, 4295048017);
        let v4 = v3;
        0x2::balance::destroy_zero<T0>(v1);
        assert!(0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap_pay_amount<T0, T1>(&v4) == v0, 161);
        (v2, 0x1::option::some<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::FlashSwapReceipt<T0, T1>>(v4))
    }

    public fun bluefin_borrow_b2a<T0, T1>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: &0x2::clock::Clock) : (0x2::balance::Balance<T0>, 0x1::option::Option<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::FlashSwapReceipt<T0, T1>>) {
        let v0 = 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::begin_exec_hop(arg0);
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0) || v0 == 0) {
            return (0x2::balance::zero<T0>(), 0x1::option::none<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::FlashSwapReceipt<T0, T1>>())
        };
        let (v1, v2, v3) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::flash_swap<T0, T1>(arg3, arg1, arg2, false, true, v0, 79226673515401279992447579054);
        let v4 = v3;
        0x2::balance::destroy_zero<T1>(v2);
        assert!(0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap_pay_amount<T0, T1>(&v4) == v0, 161);
        (v1, 0x1::option::some<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::FlashSwapReceipt<T0, T1>>(v4))
    }

    public fun bluefin_repay_a2b<T0, T1>(arg0: &0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: 0x1::option::Option<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::FlashSwapReceipt<T0, T1>>, arg4: 0x2::balance::Balance<T0>) : 0x2::balance::Balance<T0> {
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0)) {
            0x1::option::destroy_none<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::FlashSwapReceipt<T0, T1>>(arg3);
            return arg4
        };
        let v0 = 0x1::option::destroy_some<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::FlashSwapReceipt<T0, T1>>(arg3);
        let (v1, v2) = 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::repay_split<T0>(arg4, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap_pay_amount<T0, T1>(&v0), 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::min_profit(arg0));
        0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::repay_flash_swap<T0, T1>(arg1, arg2, v1, 0x2::balance::zero<T1>(), v0);
        v2
    }

    public fun bluefin_repay_b2a<T0, T1>(arg0: &0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: 0x1::option::Option<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::FlashSwapReceipt<T0, T1>>, arg4: 0x2::balance::Balance<T1>) : 0x2::balance::Balance<T1> {
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0)) {
            0x1::option::destroy_none<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::FlashSwapReceipt<T0, T1>>(arg3);
            return arg4
        };
        let v0 = 0x1::option::destroy_some<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::FlashSwapReceipt<T0, T1>>(arg3);
        let (v1, v2) = 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::repay_split<T1>(arg4, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap_pay_amount<T0, T1>(&v0), 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::min_profit(arg0));
        0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::repay_flash_swap<T0, T1>(arg1, arg2, 0x2::balance::zero<T0>(), v1, v0);
        v2
    }

    public fun bluefin_swap_a2b<T0, T1>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: 0x2::balance::Balance<T0>, arg4: address, arg5: &0x2::clock::Clock) : 0x2::balance::Balance<T1> {
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::begin_exec_hop(arg0);
        let v0 = 0x2::balance::value<T0>(&arg3);
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0) || v0 == 0) {
            0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::send_or_destroy<T0>(arg3, arg4);
            return 0x2::balance::zero<T1>()
        };
        let (v1, v2, v3) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::flash_swap<T0, T1>(arg5, arg1, arg2, true, true, v0, 4295048017);
        let v4 = v3;
        0x2::balance::destroy_zero<T0>(v1);
        0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::repay_flash_swap<T0, T1>(arg1, arg2, 0x2::balance::split<T0>(&mut arg3, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap_pay_amount<T0, T1>(&v4)), 0x2::balance::zero<T1>(), v4);
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::send_or_destroy<T0>(arg3, arg4);
        v2
    }

    public fun bluefin_swap_b2a<T0, T1>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: 0x2::balance::Balance<T1>, arg4: address, arg5: &0x2::clock::Clock) : 0x2::balance::Balance<T0> {
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::begin_exec_hop(arg0);
        let v0 = 0x2::balance::value<T1>(&arg3);
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0) || v0 == 0) {
            0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::send_or_destroy<T1>(arg3, arg4);
            return 0x2::balance::zero<T0>()
        };
        let (v1, v2, v3) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::flash_swap<T0, T1>(arg5, arg1, arg2, false, true, v0, 79226673515401279992447579054);
        let v4 = v3;
        0x2::balance::destroy_zero<T1>(v2);
        0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::repay_flash_swap<T0, T1>(arg1, arg2, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(&mut arg3, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap_pay_amount<T0, T1>(&v4)), v4);
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::send_or_destroy<T1>(arg3, arg4);
        v1
    }

    public fun cetus_borrow_a2b<T0, T1>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: &0x2::clock::Clock) : (0x2::balance::Balance<T1>, 0x1::option::Option<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>>) {
        let v0 = 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::begin_exec_hop(arg0);
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0) || v0 == 0) {
            return (0x2::balance::zero<T1>(), 0x1::option::none<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>>())
        };
        let (v1, v2, v3) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg1, arg2, true, true, v0, 4295048016, arg3);
        let v4 = v3;
        0x2::balance::destroy_zero<T0>(v1);
        assert!(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v4) == v0, 161);
        (v2, 0x1::option::some<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>>(v4))
    }

    public fun cetus_borrow_b2a<T0, T1>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: &0x2::clock::Clock) : (0x2::balance::Balance<T0>, 0x1::option::Option<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>>) {
        let v0 = 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::begin_exec_hop(arg0);
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0) || v0 == 0) {
            return (0x2::balance::zero<T0>(), 0x1::option::none<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>>())
        };
        let (v1, v2, v3) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg1, arg2, false, true, v0, 79226673515401279992447579055, arg3);
        let v4 = v3;
        0x2::balance::destroy_zero<T1>(v2);
        assert!(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v4) == v0, 161);
        (v1, 0x1::option::some<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>>(v4))
    }

    public fun cetus_repay_a2b<T0, T1>(arg0: &0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: 0x1::option::Option<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>>, arg4: 0x2::balance::Balance<T0>) : 0x2::balance::Balance<T0> {
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0)) {
            0x1::option::destroy_none<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>>(arg3);
            return arg4
        };
        let v0 = 0x1::option::destroy_some<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>>(arg3);
        let (v1, v2) = 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::repay_split<T0>(arg4, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v0), 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::min_profit(arg0));
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg1, arg2, v1, 0x2::balance::zero<T1>(), v0);
        v2
    }

    public fun cetus_repay_b2a<T0, T1>(arg0: &0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: 0x1::option::Option<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>>, arg4: 0x2::balance::Balance<T1>) : 0x2::balance::Balance<T1> {
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0)) {
            0x1::option::destroy_none<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>>(arg3);
            return arg4
        };
        let v0 = 0x1::option::destroy_some<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>>(arg3);
        let (v1, v2) = 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::repay_split<T1>(arg4, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v0), 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::min_profit(arg0));
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg1, arg2, 0x2::balance::zero<T0>(), v1, v0);
        v2
    }

    public fun cetus_swap_a2b<T0, T1>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: 0x2::balance::Balance<T0>, arg4: address, arg5: &0x2::clock::Clock) : 0x2::balance::Balance<T1> {
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::begin_exec_hop(arg0);
        let v0 = 0x2::balance::value<T0>(&arg3);
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0) || v0 == 0) {
            0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::send_or_destroy<T0>(arg3, arg4);
            return 0x2::balance::zero<T1>()
        };
        let (v1, v2, v3) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg1, arg2, true, true, v0, 4295048016, arg5);
        let v4 = v3;
        0x2::balance::destroy_zero<T0>(v1);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg1, arg2, 0x2::balance::split<T0>(&mut arg3, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v4)), 0x2::balance::zero<T1>(), v4);
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::send_or_destroy<T0>(arg3, arg4);
        v2
    }

    public fun cetus_swap_b2a<T0, T1>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: 0x2::balance::Balance<T1>, arg4: address, arg5: &0x2::clock::Clock) : 0x2::balance::Balance<T0> {
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::begin_exec_hop(arg0);
        let v0 = 0x2::balance::value<T1>(&arg3);
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0) || v0 == 0) {
            0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::send_or_destroy<T1>(arg3, arg4);
            return 0x2::balance::zero<T0>()
        };
        let (v1, v2, v3) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg1, arg2, false, true, v0, 79226673515401279992447579055, arg5);
        let v4 = v3;
        0x2::balance::destroy_zero<T1>(v2);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg1, arg2, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(&mut arg3, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v4)), v4);
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::send_or_destroy<T1>(arg3, arg4);
        v1
    }

    public fun deepbook_borrow_a2b<T0, T1>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x1::option::Option<DeepLoan<T0, T1>>) {
        let v0 = 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::begin_exec_hop(arg0);
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0) || v0 == 0) {
            return (0x2::balance::zero<T1>(), 0x1::option::none<DeepLoan<T0, T1>>())
        };
        let (_, v2, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_book_params<T0, T1>(arg1);
        let v4 = if (v2 > 0) {
            v0 / v2 * v2
        } else {
            v0
        };
        assert!(v4 > 0, 161);
        let (v5, v6) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_base<T0, T1>(arg1, v4, arg3);
        let v7 = v5;
        let (v8, v9, v10) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::swap_exact_base_for_quote<T0, T1>(arg1, v7, 0x2::coin::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg3), 0, arg2, arg3);
        0x2::coin::destroy_zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v10);
        let v11 = DeepLoan<T0, T1>{
            loan       : v6,
            owed       : 0x2::coin::value<T0>(&v7),
            dust       : 0x2::coin::into_balance<T0>(v8),
            quote_dust : 0x2::balance::zero<T1>(),
        };
        (0x2::coin::into_balance<T1>(v9), 0x1::option::some<DeepLoan<T0, T1>>(v11))
    }

    public fun deepbook_borrow_b2a<T0, T1>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x1::option::Option<DeepLoan<T0, T1>>) {
        let v0 = 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::begin_exec_hop(arg0);
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0) || v0 == 0) {
            return (0x2::balance::zero<T0>(), 0x1::option::none<DeepLoan<T0, T1>>())
        };
        let (v1, v2) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_quote<T0, T1>(arg1, v0, arg3);
        let v3 = v1;
        let (v4, v5, v6) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::swap_exact_quote_for_base<T0, T1>(arg1, v3, 0x2::coin::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg3), 0, arg2, arg3);
        0x2::coin::destroy_zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v6);
        let v7 = DeepLoan<T0, T1>{
            loan       : v2,
            owed       : 0x2::coin::value<T1>(&v3),
            dust       : 0x2::balance::zero<T0>(),
            quote_dust : 0x2::coin::into_balance<T1>(v5),
        };
        (0x2::coin::into_balance<T0>(v4), 0x1::option::some<DeepLoan<T0, T1>>(v7))
    }

    public fun deepbook_repay_a2b<T0, T1>(arg0: &0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: 0x1::option::Option<DeepLoan<T0, T1>>, arg3: 0x2::balance::Balance<T0>, arg4: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0)) {
            0x1::option::destroy_none<DeepLoan<T0, T1>>(arg2);
            return arg3
        };
        let DeepLoan {
            loan       : v0,
            owed       : v1,
            dust       : v2,
            quote_dust : v3,
        } = 0x1::option::destroy_some<DeepLoan<T0, T1>>(arg2);
        0x2::balance::destroy_zero<T1>(v3);
        0x2::balance::join<T0>(&mut arg3, v2);
        let (v4, v5) = 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::repay_split<T0>(arg3, v1, 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::min_profit(arg0));
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_base<T0, T1>(arg1, 0x2::coin::from_balance<T0>(v4, arg4), v0);
        v5
    }

    public fun deepbook_repay_b2a<T0, T1>(arg0: &0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: 0x1::option::Option<DeepLoan<T0, T1>>, arg3: 0x2::balance::Balance<T1>, arg4: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0)) {
            0x1::option::destroy_none<DeepLoan<T0, T1>>(arg2);
            return arg3
        };
        let DeepLoan {
            loan       : v0,
            owed       : v1,
            dust       : v2,
            quote_dust : v3,
        } = 0x1::option::destroy_some<DeepLoan<T0, T1>>(arg2);
        0x2::balance::destroy_zero<T0>(v2);
        0x2::balance::join<T1>(&mut arg3, v3);
        let (v4, v5) = 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::repay_split<T1>(arg3, v1, 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::min_profit(arg0));
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T0, T1>(arg1, 0x2::coin::from_balance<T1>(v4, arg4), v0);
        v5
    }

    public fun deepbook_swap_a2b<T0, T1>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T0>, arg3: address, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::begin_exec_hop(arg0);
        let v0 = 0x2::balance::value<T0>(&arg2);
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0) || v0 == 0) {
            0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::send_or_destroy<T0>(arg2, arg3);
            return 0x2::balance::zero<T1>()
        };
        let (_, v2, v3) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_book_params<T0, T1>(arg1);
        let v4 = if (v2 > 0) {
            v0 / v2 * v2
        } else {
            v0
        };
        if (v4 < v3 || v4 == 0) {
            0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::send_or_destroy<T0>(arg2, arg3);
            return 0x2::balance::zero<T1>()
        };
        let (v5, v6, v7) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::swap_exact_base_for_quote<T0, T1>(arg1, 0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg2, v4), arg5), 0x2::coin::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg5), 0, arg4, arg5);
        0x2::coin::destroy_zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v7);
        0x2::balance::join<T0>(&mut arg2, 0x2::coin::into_balance<T0>(v5));
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::send_or_destroy<T0>(arg2, arg3);
        0x2::coin::into_balance<T1>(v6)
    }

    public fun deepbook_swap_b2a<T0, T1>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T1>, arg3: address, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::begin_exec_hop(arg0);
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0) || 0x2::balance::value<T1>(&arg2) == 0) {
            0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::send_or_destroy<T1>(arg2, arg3);
            return 0x2::balance::zero<T0>()
        };
        let (v0, v1, v2) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::swap_exact_quote_for_base<T0, T1>(arg1, 0x2::coin::from_balance<T1>(arg2, arg5), 0x2::coin::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg5), 0, arg4, arg5);
        0x2::coin::destroy_zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v2);
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::send_or_destroy<T1>(0x2::coin::into_balance<T1>(v1), arg3);
        0x2::coin::into_balance<T0>(v0)
    }

    public fun deepbook_vip_borrow_a2b<T0, T1>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg3: 0x2::funds_accumulator::Withdrawal<0x2::balance::Balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>>, arg4: address, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x1::option::Option<DeepLoan<T0, T1>>) {
        let v0 = 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::begin_exec_hop(arg0);
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0) || v0 == 0) {
            return (0x2::balance::zero<T1>(), 0x1::option::none<DeepLoan<T0, T1>>())
        };
        let (_, v2, v3) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_book_params<T0, T1>(arg1);
        let v4 = if (v2 > 0) {
            v0 / v2 * v2
        } else {
            v0
        };
        assert!(v4 >= v3 && v4 > 0, 161);
        let (v5, v6) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_base<T0, T1>(arg1, v4, arg6);
        let v7 = v5;
        let (v8, v9) = vip_market_a2b_inner<T0, T1>(arg1, arg2, 0x2::coin::into_balance<T0>(v7), arg3, v4, arg4, arg5, arg6);
        let v10 = DeepLoan<T0, T1>{
            loan       : v6,
            owed       : 0x2::coin::value<T0>(&v7),
            dust       : v9,
            quote_dust : 0x2::balance::zero<T1>(),
        };
        (v8, 0x1::option::some<DeepLoan<T0, T1>>(v10))
    }

    public fun deepbook_vip_borrow_b2a<T0, T1>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg3: 0x2::funds_accumulator::Withdrawal<0x2::balance::Balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>>, arg4: address, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x1::option::Option<DeepLoan<T0, T1>>) {
        let v0 = 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::begin_exec_hop(arg0);
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0) || v0 == 0) {
            return (0x2::balance::zero<T0>(), 0x1::option::none<DeepLoan<T0, T1>>())
        };
        let (_, v2, v3) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_book_params<T0, T1>(arg1);
        let (v4, _, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quantity_out<T0, T1>(arg1, 0, v0, arg5);
        let v7 = if (v2 > 0) {
            v4 - v4 % v2
        } else {
            v4
        };
        assert!(v7 >= v3 && v7 > 0, 161);
        let (v8, v9) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_quote<T0, T1>(arg1, v0, arg6);
        let v10 = v8;
        let (v11, v12) = vip_market_b2a_inner<T0, T1>(arg1, arg2, 0x2::coin::into_balance<T1>(v10), arg3, v7, arg4, arg5, arg6);
        let v13 = DeepLoan<T0, T1>{
            loan       : v9,
            owed       : 0x2::coin::value<T1>(&v10),
            dust       : 0x2::balance::zero<T0>(),
            quote_dust : v12,
        };
        (v11, 0x1::option::some<DeepLoan<T0, T1>>(v13))
    }

    public fun deepbook_vip_swap_a2b<T0, T1>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg3: 0x2::balance::Balance<T0>, arg4: 0x2::funds_accumulator::Withdrawal<0x2::balance::Balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>>, arg5: address, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::begin_exec_hop(arg0);
        let v0 = 0x2::balance::value<T0>(&arg3);
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0) || v0 == 0) {
            0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::send_or_destroy<T0>(arg3, arg5);
            return 0x2::balance::zero<T1>()
        };
        let (_, v2, v3) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_book_params<T0, T1>(arg1);
        let v4 = if (v2 > 0) {
            v0 / v2 * v2
        } else {
            v0
        };
        if (v4 < v3 || v4 == 0) {
            0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::send_or_destroy<T0>(arg3, arg5);
            return 0x2::balance::zero<T1>()
        };
        let (v5, v6) = vip_market_a2b_inner<T0, T1>(arg1, arg2, arg3, arg4, v4, arg5, arg6, arg7);
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::send_or_destroy<T0>(v6, arg5);
        v5
    }

    public fun deepbook_vip_swap_b2a<T0, T1>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg3: 0x2::balance::Balance<T1>, arg4: 0x2::funds_accumulator::Withdrawal<0x2::balance::Balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>>, arg5: address, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::begin_exec_hop(arg0);
        let v0 = 0x2::balance::value<T1>(&arg3);
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0) || v0 == 0) {
            0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::send_or_destroy<T1>(arg3, arg5);
            return 0x2::balance::zero<T0>()
        };
        let (_, v2, v3) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_book_params<T0, T1>(arg1);
        let (v4, _, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quantity_out<T0, T1>(arg1, 0, v0, arg6);
        let v7 = if (v2 > 0) {
            v4 - v4 % v2
        } else {
            v4
        };
        if (v7 < v3 || v7 == 0) {
            0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::send_or_destroy<T1>(arg3, arg5);
            return 0x2::balance::zero<T0>()
        };
        let (v8, v9) = vip_market_b2a_inner<T0, T1>(arg1, arg2, arg3, arg4, v7, arg5, arg6, arg7);
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::send_or_destroy<T1>(v9, arg5);
        v8
    }

    public fun ferra_borrow_a2b<T0, T1>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::config::GlobalConfig, arg2: &mut 0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::Pool<T0, T1>, arg3: &0x2::clock::Clock) : (0x2::balance::Balance<T1>, 0x1::option::Option<0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::FlashSwapReceipt<T0, T1>>) {
        let v0 = 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::begin_exec_hop(arg0);
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0) || v0 == 0) {
            return (0x2::balance::zero<T1>(), 0x1::option::none<0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::FlashSwapReceipt<T0, T1>>())
        };
        let (v1, v2, v3) = 0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::flash_swap<T0, T1>(arg1, arg2, true, true, v0, 4295048016, arg3);
        let v4 = v3;
        0x2::balance::destroy_zero<T0>(v1);
        assert!(0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::swap_pay_amount<T0, T1>(&v4) == v0, 161);
        (v2, 0x1::option::some<0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::FlashSwapReceipt<T0, T1>>(v4))
    }

    public fun ferra_borrow_b2a<T0, T1>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::config::GlobalConfig, arg2: &mut 0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::Pool<T0, T1>, arg3: &0x2::clock::Clock) : (0x2::balance::Balance<T0>, 0x1::option::Option<0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::FlashSwapReceipt<T0, T1>>) {
        let v0 = 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::begin_exec_hop(arg0);
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0) || v0 == 0) {
            return (0x2::balance::zero<T0>(), 0x1::option::none<0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::FlashSwapReceipt<T0, T1>>())
        };
        let (v1, v2, v3) = 0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::flash_swap<T0, T1>(arg1, arg2, false, true, v0, 79226673515401279992447579055, arg3);
        let v4 = v3;
        0x2::balance::destroy_zero<T1>(v2);
        assert!(0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::swap_pay_amount<T0, T1>(&v4) == v0, 161);
        (v1, 0x1::option::some<0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::FlashSwapReceipt<T0, T1>>(v4))
    }

    public fun ferra_repay_a2b<T0, T1>(arg0: &0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::config::GlobalConfig, arg2: &mut 0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::Pool<T0, T1>, arg3: 0x1::option::Option<0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::FlashSwapReceipt<T0, T1>>, arg4: 0x2::balance::Balance<T0>) : 0x2::balance::Balance<T0> {
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0)) {
            0x1::option::destroy_none<0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::FlashSwapReceipt<T0, T1>>(arg3);
            return arg4
        };
        let v0 = 0x1::option::destroy_some<0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::FlashSwapReceipt<T0, T1>>(arg3);
        let (v1, v2) = 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::repay_split<T0>(arg4, 0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::swap_pay_amount<T0, T1>(&v0), 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::min_profit(arg0));
        0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::repay_flash_swap<T0, T1>(arg1, arg2, v1, 0x2::balance::zero<T1>(), v0);
        v2
    }

    public fun ferra_repay_b2a<T0, T1>(arg0: &0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::config::GlobalConfig, arg2: &mut 0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::Pool<T0, T1>, arg3: 0x1::option::Option<0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::FlashSwapReceipt<T0, T1>>, arg4: 0x2::balance::Balance<T1>) : 0x2::balance::Balance<T1> {
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0)) {
            0x1::option::destroy_none<0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::FlashSwapReceipt<T0, T1>>(arg3);
            return arg4
        };
        let v0 = 0x1::option::destroy_some<0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::FlashSwapReceipt<T0, T1>>(arg3);
        let (v1, v2) = 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::repay_split<T1>(arg4, 0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::swap_pay_amount<T0, T1>(&v0), 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::min_profit(arg0));
        0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::repay_flash_swap<T0, T1>(arg1, arg2, 0x2::balance::zero<T0>(), v1, v0);
        v2
    }

    public fun ferra_swap_a2b<T0, T1>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::config::GlobalConfig, arg2: &mut 0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::Pool<T0, T1>, arg3: 0x2::balance::Balance<T0>, arg4: address, arg5: &0x2::clock::Clock) : 0x2::balance::Balance<T1> {
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::begin_exec_hop(arg0);
        let v0 = 0x2::balance::value<T0>(&arg3);
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0) || v0 == 0) {
            0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::send_or_destroy<T0>(arg3, arg4);
            return 0x2::balance::zero<T1>()
        };
        let (v1, v2, v3) = 0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::flash_swap<T0, T1>(arg1, arg2, true, true, v0, 4295048016, arg5);
        let v4 = v3;
        0x2::balance::destroy_zero<T0>(v1);
        0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::repay_flash_swap<T0, T1>(arg1, arg2, 0x2::balance::split<T0>(&mut arg3, 0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::swap_pay_amount<T0, T1>(&v4)), 0x2::balance::zero<T1>(), v4);
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::send_or_destroy<T0>(arg3, arg4);
        v2
    }

    public fun ferra_swap_b2a<T0, T1>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::config::GlobalConfig, arg2: &mut 0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::Pool<T0, T1>, arg3: 0x2::balance::Balance<T1>, arg4: address, arg5: &0x2::clock::Clock) : 0x2::balance::Balance<T0> {
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::begin_exec_hop(arg0);
        let v0 = 0x2::balance::value<T1>(&arg3);
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0) || v0 == 0) {
            0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::send_or_destroy<T1>(arg3, arg4);
            return 0x2::balance::zero<T0>()
        };
        let (v1, v2, v3) = 0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::flash_swap<T0, T1>(arg1, arg2, false, true, v0, 79226673515401279992447579055, arg5);
        let v4 = v3;
        0x2::balance::destroy_zero<T1>(v2);
        0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::repay_flash_swap<T0, T1>(arg1, arg2, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(&mut arg3, 0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::swap_pay_amount<T0, T1>(&v4)), v4);
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::send_or_destroy<T1>(arg3, arg4);
        v1
    }

    public fun magma_borrow_a2b<T0, T1>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg2: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg3: &0x2::clock::Clock) : (0x2::balance::Balance<T1>, 0x1::option::Option<0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::FlashSwapReceipt<T0, T1>>) {
        let v0 = 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::begin_exec_hop(arg0);
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0) || v0 == 0) {
            return (0x2::balance::zero<T1>(), 0x1::option::none<0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::FlashSwapReceipt<T0, T1>>())
        };
        let (v1, v2, v3) = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::flash_swap<T0, T1>(arg1, arg2, true, true, v0, 4295048016, arg3);
        let v4 = v3;
        0x2::balance::destroy_zero<T0>(v1);
        assert!(0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::swap_pay_amount<T0, T1>(&v4) == v0, 161);
        (v2, 0x1::option::some<0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::FlashSwapReceipt<T0, T1>>(v4))
    }

    public fun magma_borrow_b2a<T0, T1>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg2: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg3: &0x2::clock::Clock) : (0x2::balance::Balance<T0>, 0x1::option::Option<0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::FlashSwapReceipt<T0, T1>>) {
        let v0 = 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::begin_exec_hop(arg0);
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0) || v0 == 0) {
            return (0x2::balance::zero<T0>(), 0x1::option::none<0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::FlashSwapReceipt<T0, T1>>())
        };
        let (v1, v2, v3) = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::flash_swap<T0, T1>(arg1, arg2, false, true, v0, 79226673515401279992447579055, arg3);
        let v4 = v3;
        0x2::balance::destroy_zero<T1>(v2);
        assert!(0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::swap_pay_amount<T0, T1>(&v4) == v0, 161);
        (v1, 0x1::option::some<0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::FlashSwapReceipt<T0, T1>>(v4))
    }

    public fun magma_repay_a2b<T0, T1>(arg0: &0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg2: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg3: 0x1::option::Option<0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::FlashSwapReceipt<T0, T1>>, arg4: 0x2::balance::Balance<T0>) : 0x2::balance::Balance<T0> {
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0)) {
            0x1::option::destroy_none<0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::FlashSwapReceipt<T0, T1>>(arg3);
            return arg4
        };
        let v0 = 0x1::option::destroy_some<0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::FlashSwapReceipt<T0, T1>>(arg3);
        let (v1, v2) = 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::repay_split<T0>(arg4, 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::swap_pay_amount<T0, T1>(&v0), 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::min_profit(arg0));
        0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::repay_flash_swap<T0, T1>(arg1, arg2, v1, 0x2::balance::zero<T1>(), v0);
        v2
    }

    public fun magma_repay_b2a<T0, T1>(arg0: &0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg2: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg3: 0x1::option::Option<0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::FlashSwapReceipt<T0, T1>>, arg4: 0x2::balance::Balance<T1>) : 0x2::balance::Balance<T1> {
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0)) {
            0x1::option::destroy_none<0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::FlashSwapReceipt<T0, T1>>(arg3);
            return arg4
        };
        let v0 = 0x1::option::destroy_some<0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::FlashSwapReceipt<T0, T1>>(arg3);
        let (v1, v2) = 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::repay_split<T1>(arg4, 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::swap_pay_amount<T0, T1>(&v0), 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::min_profit(arg0));
        0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::repay_flash_swap<T0, T1>(arg1, arg2, 0x2::balance::zero<T0>(), v1, v0);
        v2
    }

    public fun magma_swap_a2b<T0, T1>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg2: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg3: 0x2::balance::Balance<T0>, arg4: address, arg5: &0x2::clock::Clock) : 0x2::balance::Balance<T1> {
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::begin_exec_hop(arg0);
        let v0 = 0x2::balance::value<T0>(&arg3);
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0) || v0 == 0) {
            0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::send_or_destroy<T0>(arg3, arg4);
            return 0x2::balance::zero<T1>()
        };
        let (v1, v2, v3) = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::flash_swap<T0, T1>(arg1, arg2, true, true, v0, 4295048016, arg5);
        let v4 = v3;
        0x2::balance::destroy_zero<T0>(v1);
        0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::repay_flash_swap<T0, T1>(arg1, arg2, 0x2::balance::split<T0>(&mut arg3, 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::swap_pay_amount<T0, T1>(&v4)), 0x2::balance::zero<T1>(), v4);
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::send_or_destroy<T0>(arg3, arg4);
        v2
    }

    public fun magma_swap_b2a<T0, T1>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg2: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg3: 0x2::balance::Balance<T1>, arg4: address, arg5: &0x2::clock::Clock) : 0x2::balance::Balance<T0> {
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::begin_exec_hop(arg0);
        let v0 = 0x2::balance::value<T1>(&arg3);
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0) || v0 == 0) {
            0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::send_or_destroy<T1>(arg3, arg4);
            return 0x2::balance::zero<T0>()
        };
        let (v1, v2, v3) = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::flash_swap<T0, T1>(arg1, arg2, false, true, v0, 79226673515401279992447579055, arg5);
        let v4 = v3;
        0x2::balance::destroy_zero<T1>(v2);
        0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::repay_flash_swap<T0, T1>(arg1, arg2, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(&mut arg3, 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::swap_pay_amount<T0, T1>(&v4)), v4);
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::send_or_destroy<T1>(arg3, arg4);
        v1
    }

    public fun momentum_borrow_a2b<T0, T1>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg2: &0x2::clock::Clock, arg3: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg4: &0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x1::option::Option<0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::FlashSwapReceipt>) {
        let v0 = 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::begin_exec_hop(arg0);
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0) || v0 == 0) {
            return (0x2::balance::zero<T1>(), 0x1::option::none<0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::FlashSwapReceipt>())
        };
        let (v1, v2, v3) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::flash_swap<T0, T1>(arg1, true, true, v0, 4295048017, arg2, arg3, arg4);
        let v4 = v3;
        0x2::balance::destroy_zero<T0>(v1);
        let (v5, _) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::swap_receipt_debts(&v4);
        assert!(v5 == v0, 161);
        (v2, 0x1::option::some<0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::FlashSwapReceipt>(v4))
    }

    public fun momentum_borrow_b2a<T0, T1>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg2: &0x2::clock::Clock, arg3: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg4: &0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x1::option::Option<0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::FlashSwapReceipt>) {
        let v0 = 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::begin_exec_hop(arg0);
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0) || v0 == 0) {
            return (0x2::balance::zero<T0>(), 0x1::option::none<0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::FlashSwapReceipt>())
        };
        let (v1, v2, v3) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::flash_swap<T0, T1>(arg1, false, true, v0, 79226673515401279992447579054, arg2, arg3, arg4);
        let v4 = v3;
        0x2::balance::destroy_zero<T1>(v2);
        let (_, v6) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::swap_receipt_debts(&v4);
        assert!(v6 == v0, 161);
        (v1, 0x1::option::some<0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::FlashSwapReceipt>(v4))
    }

    public fun momentum_repay_a2b<T0, T1>(arg0: &0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg2: 0x1::option::Option<0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::FlashSwapReceipt>, arg3: 0x2::balance::Balance<T0>, arg4: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg5: &0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0)) {
            0x1::option::destroy_none<0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::FlashSwapReceipt>(arg2);
            return arg3
        };
        let v0 = 0x1::option::destroy_some<0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::FlashSwapReceipt>(arg2);
        let (v1, _) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::swap_receipt_debts(&v0);
        let (v3, v4) = 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::repay_split<T0>(arg3, v1, 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::min_profit(arg0));
        0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::repay_flash_swap<T0, T1>(arg1, v0, v3, 0x2::balance::zero<T1>(), arg4, arg5);
        v4
    }

    public fun momentum_repay_b2a<T0, T1>(arg0: &0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg2: 0x1::option::Option<0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::FlashSwapReceipt>, arg3: 0x2::balance::Balance<T1>, arg4: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg5: &0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0)) {
            0x1::option::destroy_none<0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::FlashSwapReceipt>(arg2);
            return arg3
        };
        let v0 = 0x1::option::destroy_some<0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::FlashSwapReceipt>(arg2);
        let (_, v2) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::swap_receipt_debts(&v0);
        let (v3, v4) = 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::repay_split<T1>(arg3, v2, 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::min_profit(arg0));
        0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::repay_flash_swap<T0, T1>(arg1, v0, 0x2::balance::zero<T0>(), v3, arg4, arg5);
        v4
    }

    public fun momentum_swap_a2b<T0, T1>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T0>, arg3: address, arg4: &0x2::clock::Clock, arg5: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg6: &0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::begin_exec_hop(arg0);
        let v0 = 0x2::balance::value<T0>(&arg2);
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0) || v0 == 0) {
            0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::send_or_destroy<T0>(arg2, arg3);
            return 0x2::balance::zero<T1>()
        };
        let (v1, v2, v3) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::flash_swap<T0, T1>(arg1, true, true, v0, 4295048017, arg4, arg5, arg6);
        let v4 = v3;
        0x2::balance::destroy_zero<T0>(v1);
        let (v5, _) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::swap_receipt_debts(&v4);
        0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::repay_flash_swap<T0, T1>(arg1, v4, 0x2::balance::split<T0>(&mut arg2, v5), 0x2::balance::zero<T1>(), arg5, arg6);
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::send_or_destroy<T0>(arg2, arg3);
        v2
    }

    public fun momentum_swap_b2a<T0, T1>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T1>, arg3: address, arg4: &0x2::clock::Clock, arg5: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg6: &0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::begin_exec_hop(arg0);
        let v0 = 0x2::balance::value<T1>(&arg2);
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0) || v0 == 0) {
            0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::send_or_destroy<T1>(arg2, arg3);
            return 0x2::balance::zero<T0>()
        };
        let (v1, v2, v3) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::flash_swap<T0, T1>(arg1, false, true, v0, 79226673515401279992447579054, arg4, arg5, arg6);
        let v4 = v3;
        0x2::balance::destroy_zero<T1>(v2);
        let (_, v6) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::swap_receipt_debts(&v4);
        0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::repay_flash_swap<T0, T1>(arg1, v4, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(&mut arg2, v6), arg5, arg6);
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::send_or_destroy<T1>(arg2, arg3);
        v1
    }

    public fun suidex_v3_borrow_a2b<T0, T1>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &mut 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg2: &0x2::clock::Clock, arg3: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::version::Version, arg4: &0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x1::option::Option<0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::FlashSwapReceipt>) {
        let v0 = 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::begin_exec_hop(arg0);
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0) || v0 == 0) {
            return (0x2::balance::zero<T1>(), 0x1::option::none<0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::FlashSwapReceipt>())
        };
        let (v1, v2, v3) = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::flash_swap<T0, T1>(arg1, true, true, v0, 4295048017, arg2, arg3, arg4);
        let v4 = v3;
        0x2::balance::destroy_zero<T0>(v1);
        let (v5, _) = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::swap_receipt_debts(&v4);
        assert!(v5 == v0, 161);
        (v2, 0x1::option::some<0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::FlashSwapReceipt>(v4))
    }

    public fun suidex_v3_borrow_b2a<T0, T1>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &mut 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg2: &0x2::clock::Clock, arg3: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::version::Version, arg4: &0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x1::option::Option<0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::FlashSwapReceipt>) {
        let v0 = 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::begin_exec_hop(arg0);
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0) || v0 == 0) {
            return (0x2::balance::zero<T0>(), 0x1::option::none<0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::FlashSwapReceipt>())
        };
        let (v1, v2, v3) = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::flash_swap<T0, T1>(arg1, false, true, v0, 79226673515401279992447579054, arg2, arg3, arg4);
        let v4 = v3;
        0x2::balance::destroy_zero<T1>(v2);
        let (_, v6) = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::swap_receipt_debts(&v4);
        assert!(v6 == v0, 161);
        (v1, 0x1::option::some<0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::FlashSwapReceipt>(v4))
    }

    public fun suidex_v3_repay_a2b<T0, T1>(arg0: &0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &mut 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg2: 0x1::option::Option<0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::FlashSwapReceipt>, arg3: 0x2::balance::Balance<T0>, arg4: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::version::Version, arg5: &0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0)) {
            0x1::option::destroy_none<0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::FlashSwapReceipt>(arg2);
            return arg3
        };
        let v0 = 0x1::option::destroy_some<0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::FlashSwapReceipt>(arg2);
        let (v1, _) = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::swap_receipt_debts(&v0);
        let (v3, v4) = 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::repay_split<T0>(arg3, v1, 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::min_profit(arg0));
        0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::repay_flash_swap<T0, T1>(arg1, v0, v3, 0x2::balance::zero<T1>(), arg4, arg5);
        v4
    }

    public fun suidex_v3_repay_b2a<T0, T1>(arg0: &0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &mut 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg2: 0x1::option::Option<0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::FlashSwapReceipt>, arg3: 0x2::balance::Balance<T1>, arg4: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::version::Version, arg5: &0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0)) {
            0x1::option::destroy_none<0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::FlashSwapReceipt>(arg2);
            return arg3
        };
        let v0 = 0x1::option::destroy_some<0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::FlashSwapReceipt>(arg2);
        let (_, v2) = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::swap_receipt_debts(&v0);
        let (v3, v4) = 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::repay_split<T1>(arg3, v2, 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::min_profit(arg0));
        0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::repay_flash_swap<T0, T1>(arg1, v0, 0x2::balance::zero<T0>(), v3, arg4, arg5);
        v4
    }

    public fun suidex_v3_swap_a2b<T0, T1>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &mut 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T0>, arg3: address, arg4: &0x2::clock::Clock, arg5: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::version::Version, arg6: &0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::begin_exec_hop(arg0);
        let v0 = 0x2::balance::value<T0>(&arg2);
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0) || v0 == 0) {
            0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::send_or_destroy<T0>(arg2, arg3);
            return 0x2::balance::zero<T1>()
        };
        let (v1, v2, v3) = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::flash_swap<T0, T1>(arg1, true, true, v0, 4295048017, arg4, arg5, arg6);
        let v4 = v3;
        0x2::balance::destroy_zero<T0>(v1);
        let (v5, _) = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::swap_receipt_debts(&v4);
        0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::repay_flash_swap<T0, T1>(arg1, v4, 0x2::balance::split<T0>(&mut arg2, v5), 0x2::balance::zero<T1>(), arg5, arg6);
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::send_or_destroy<T0>(arg2, arg3);
        v2
    }

    public fun suidex_v3_swap_b2a<T0, T1>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &mut 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T1>, arg3: address, arg4: &0x2::clock::Clock, arg5: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::version::Version, arg6: &0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::begin_exec_hop(arg0);
        let v0 = 0x2::balance::value<T1>(&arg2);
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0) || v0 == 0) {
            0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::send_or_destroy<T1>(arg2, arg3);
            return 0x2::balance::zero<T0>()
        };
        let (v1, v2, v3) = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::flash_swap<T0, T1>(arg1, false, true, v0, 79226673515401279992447579054, arg4, arg5, arg6);
        let v4 = v3;
        0x2::balance::destroy_zero<T1>(v2);
        let (_, v6) = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::swap_receipt_debts(&v4);
        0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::repay_flash_swap<T0, T1>(arg1, v4, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(&mut arg2, v6), arg5, arg6);
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::send_or_destroy<T1>(arg2, arg3);
        v1
    }

    public fun turbos_borrow_a2b<T0, T1, T2>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg2: &0x2::clock::Clock, arg3: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg4: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x1::option::Option<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::FlashSwapReceipt<T0, T1>>) {
        let v0 = 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::begin_exec_hop(arg0);
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0) || v0 == 0) {
            return (0x2::balance::zero<T1>(), 0x1::option::none<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::FlashSwapReceipt<T0, T1>>())
        };
        let (v1, v2, v3) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::flash_swap<T0, T1, T2>(arg1, 0x2::tx_context::sender(arg4), true, (v0 as u128), true, 4295048017, arg2, arg3, arg4);
        let v4 = v3;
        0x2::coin::destroy_zero<T0>(v1);
        let (_, _, v7) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_flash_swap_receipt_info<T0, T1>(&v4);
        assert!(v7 == v0, 161);
        (0x2::coin::into_balance<T1>(v2), 0x1::option::some<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::FlashSwapReceipt<T0, T1>>(v4))
    }

    public fun turbos_borrow_b2a<T0, T1, T2>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg2: &0x2::clock::Clock, arg3: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg4: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x1::option::Option<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::FlashSwapReceipt<T0, T1>>) {
        let v0 = 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::begin_exec_hop(arg0);
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0) || v0 == 0) {
            return (0x2::balance::zero<T0>(), 0x1::option::none<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::FlashSwapReceipt<T0, T1>>())
        };
        let (v1, v2, v3) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::flash_swap<T0, T1, T2>(arg1, 0x2::tx_context::sender(arg4), false, (v0 as u128), true, 79226673515401279992447579054, arg2, arg3, arg4);
        let v4 = v3;
        0x2::coin::destroy_zero<T1>(v2);
        let (_, _, v7) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_flash_swap_receipt_info<T0, T1>(&v4);
        assert!(v7 == v0, 161);
        (0x2::coin::into_balance<T0>(v1), 0x1::option::some<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::FlashSwapReceipt<T0, T1>>(v4))
    }

    public fun turbos_repay_a2b<T0, T1, T2>(arg0: &0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg2: 0x1::option::Option<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::FlashSwapReceipt<T0, T1>>, arg3: 0x2::balance::Balance<T0>, arg4: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg5: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0)) {
            0x1::option::destroy_none<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::FlashSwapReceipt<T0, T1>>(arg2);
            return arg3
        };
        let v0 = 0x1::option::destroy_some<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::FlashSwapReceipt<T0, T1>>(arg2);
        let (_, _, v3) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_flash_swap_receipt_info<T0, T1>(&v0);
        let (v4, v5) = 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::repay_split<T0>(arg3, v3, 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::min_profit(arg0));
        0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::repay_flash_swap<T0, T1, T2>(arg1, 0x2::coin::from_balance<T0>(v4, arg5), 0x2::coin::zero<T1>(arg5), v0, arg4);
        v5
    }

    public fun turbos_repay_b2a<T0, T1, T2>(arg0: &0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg2: 0x1::option::Option<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::FlashSwapReceipt<T0, T1>>, arg3: 0x2::balance::Balance<T1>, arg4: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg5: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0)) {
            0x1::option::destroy_none<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::FlashSwapReceipt<T0, T1>>(arg2);
            return arg3
        };
        let v0 = 0x1::option::destroy_some<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::FlashSwapReceipt<T0, T1>>(arg2);
        let (_, _, v3) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_flash_swap_receipt_info<T0, T1>(&v0);
        let (v4, v5) = 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::repay_split<T1>(arg3, v3, 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::min_profit(arg0));
        0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::repay_flash_swap<T0, T1, T2>(arg1, 0x2::coin::zero<T0>(arg5), 0x2::coin::from_balance<T1>(v4, arg5), v0, arg4);
        v5
    }

    public fun turbos_swap_a2b<T0, T1, T2>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg2: 0x2::balance::Balance<T0>, arg3: address, arg4: &0x2::clock::Clock, arg5: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg6: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::begin_exec_hop(arg0);
        let v0 = 0x2::balance::value<T0>(&arg2);
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0) || v0 == 0) {
            0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::send_or_destroy<T0>(arg2, arg3);
            return 0x2::balance::zero<T1>()
        };
        let (v1, v2, v3) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::flash_swap<T0, T1, T2>(arg1, 0x2::tx_context::sender(arg6), true, (v0 as u128), true, 4295048017, arg4, arg5, arg6);
        let v4 = v3;
        0x2::coin::destroy_zero<T0>(v1);
        let (_, _, v7) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_flash_swap_receipt_info<T0, T1>(&v4);
        0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::repay_flash_swap<T0, T1, T2>(arg1, 0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg2, v7), arg6), 0x2::coin::zero<T1>(arg6), v4, arg5);
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::send_or_destroy<T0>(arg2, arg3);
        0x2::coin::into_balance<T1>(v2)
    }

    public fun turbos_swap_b2a<T0, T1, T2>(arg0: &mut 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::GridSolver, arg1: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg2: 0x2::balance::Balance<T1>, arg3: address, arg4: &0x2::clock::Clock, arg5: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg6: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::begin_exec_hop(arg0);
        let v0 = 0x2::balance::value<T1>(&arg2);
        if (!0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::is_active(arg0) || v0 == 0) {
            0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::send_or_destroy<T1>(arg2, arg3);
            return 0x2::balance::zero<T0>()
        };
        let (v1, v2, v3) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::flash_swap<T0, T1, T2>(arg1, 0x2::tx_context::sender(arg6), false, (v0 as u128), true, 79226673515401279992447579054, arg4, arg5, arg6);
        let v4 = v3;
        0x2::coin::destroy_zero<T1>(v2);
        let (_, _, v7) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_flash_swap_receipt_info<T0, T1>(&v4);
        0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::repay_flash_swap<T0, T1, T2>(arg1, 0x2::coin::zero<T0>(arg6), 0x2::coin::from_balance<T1>(0x2::balance::split<T1>(&mut arg2, v7), arg6), v4, arg5);
        0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::send_or_destroy<T1>(arg2, arg3);
        0x2::coin::into_balance<T0>(v1)
    }

    fun vip_market_a2b_inner<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg2: 0x2::balance::Balance<T0>, arg3: 0x2::funds_accumulator::Withdrawal<0x2::balance::Balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>>, arg4: u64, arg5: address, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T0>) {
        let v0 = 0x2::balance::redeem_funds<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg3);
        let v1 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::generate_proof_as_owner(arg1, arg7);
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::claim_rebates<T0, T1>(arg0, arg1, &v1, arg7);
        assert_bm_empty<T0, T1>(arg0, arg1);
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::deposit<T0>(arg1, 0x2::coin::from_balance<T0>(arg2, arg7), arg7);
        if (0x2::balance::value<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(&v0) > 0) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::deposit<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg1, 0x2::coin::from_balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v0, arg7), arg7);
        } else {
            0x2::balance::destroy_zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v0);
        };
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::place_market_order<T0, T1>(arg0, arg1, &v1, 0, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::constants::self_matching_allowed(), arg4, false, true, arg6, arg7);
        let v2 = if (0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T1>(arg1) == 0) {
            0x2::balance::zero<T1>()
        } else {
            0x2::coin::into_balance<T1>(0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::withdraw_all<T1>(arg1, arg7))
        };
        let v3 = if (0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T0>(arg1) == 0) {
            0x2::balance::zero<T0>()
        } else {
            0x2::coin::into_balance<T0>(0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::withdraw_all<T0>(arg1, arg7))
        };
        if (0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg1) > 0) {
            0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::send_or_destroy<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(0x2::coin::into_balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::withdraw_all<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg1, arg7)), arg5);
        };
        assert_bm_empty<T0, T1>(arg0, arg1);
        (v2, v3)
    }

    fun vip_market_b2a_inner<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg2: 0x2::balance::Balance<T1>, arg3: 0x2::funds_accumulator::Withdrawal<0x2::balance::Balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>>, arg4: u64, arg5: address, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        let v0 = 0x2::balance::redeem_funds<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg3);
        let v1 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::generate_proof_as_owner(arg1, arg7);
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::claim_rebates<T0, T1>(arg0, arg1, &v1, arg7);
        assert_bm_empty<T0, T1>(arg0, arg1);
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::deposit<T1>(arg1, 0x2::coin::from_balance<T1>(arg2, arg7), arg7);
        if (0x2::balance::value<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(&v0) > 0) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::deposit<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg1, 0x2::coin::from_balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v0, arg7), arg7);
        } else {
            0x2::balance::destroy_zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v0);
        };
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::place_market_order<T0, T1>(arg0, arg1, &v1, 0, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::constants::self_matching_allowed(), arg4, true, true, arg6, arg7);
        let v2 = if (0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T0>(arg1) == 0) {
            0x2::balance::zero<T0>()
        } else {
            0x2::coin::into_balance<T0>(0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::withdraw_all<T0>(arg1, arg7))
        };
        let v3 = if (0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T1>(arg1) == 0) {
            0x2::balance::zero<T1>()
        } else {
            0x2::coin::into_balance<T1>(0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::withdraw_all<T1>(arg1, arg7))
        };
        if (0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg1) > 0) {
            0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver::send_or_destroy<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(0x2::coin::into_balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::withdraw_all<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg1, arg7)), arg5);
        };
        assert_bm_empty<T0, T1>(arg0, arg1);
        (v2, v3)
    }

    // decompiled from Move bytecode v7
}

