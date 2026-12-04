module 0x922efd813059dd8fea6b3f2a2bde300362cf0efd619c3610d33b3e98a912c8a6::route {
    struct Trade<phantom T0, phantom T1> {
        funds: 0x2::balance::Balance<T1>,
        loan: 0xa68b5415932fb44b1fc43fb7890175af15a5b378448d7943b24c239c16d007a4::deepbook::Loan,
        lender: 0x2::object::ID,
    }

    struct ManagedTrade<phantom T0, phantom T1> {
        trade: Trade<T0, T1>,
        deep_spent: u64,
        deep_cap: u64,
        deep_price: u64,
    }

    struct Settlement has copy, drop {
        remainder: u64,
        deep_spent: u64,
        deep_cost: u64,
    }

    public fun bluefin_a2b<T0, T1, T2>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T1, T2>, arg2: &0x2::clock::Clock, arg3: Trade<T0, T1>, arg4: u128) : Trade<T0, T2> {
        let Trade {
            funds  : v0,
            loan   : v1,
            lender : v2,
        } = arg3;
        Trade<T0, T2>{
            funds  : 0xacb6308b3fc27ddd455b3cb1ea33bb5b0b1328456ff7608671902109938d7588::bluefin::swap_a2b_bounded<T1, T2>(arg0, arg1, arg2, v0, arg4),
            loan   : v1,
            lender : v2,
        }
    }

    public fun bluefin_a2b_managed<T0, T1, T2>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T1, T2>, arg2: &0x2::clock::Clock, arg3: ManagedTrade<T0, T1>, arg4: u128) : ManagedTrade<T0, T2> {
        let ManagedTrade {
            trade      : v0,
            deep_spent : v1,
            deep_cap   : v2,
            deep_price : v3,
        } = arg3;
        ManagedTrade<T0, T2>{
            trade      : bluefin_a2b<T0, T1, T2>(arg0, arg1, arg2, v0, arg4),
            deep_spent : v1,
            deep_cap   : v2,
            deep_price : v3,
        }
    }

    public fun bluefin_b2a<T0, T1, T2>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T1, T2>, arg2: &0x2::clock::Clock, arg3: Trade<T0, T2>, arg4: u128) : Trade<T0, T1> {
        let Trade {
            funds  : v0,
            loan   : v1,
            lender : v2,
        } = arg3;
        Trade<T0, T1>{
            funds  : 0xacb6308b3fc27ddd455b3cb1ea33bb5b0b1328456ff7608671902109938d7588::bluefin::swap_b2a_bounded<T1, T2>(arg0, arg1, arg2, v0, arg4),
            loan   : v1,
            lender : v2,
        }
    }

    public fun bluefin_b2a_managed<T0, T1, T2>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T1, T2>, arg2: &0x2::clock::Clock, arg3: ManagedTrade<T0, T2>, arg4: u128) : ManagedTrade<T0, T1> {
        let ManagedTrade {
            trade      : v0,
            deep_spent : v1,
            deep_cap   : v2,
            deep_price : v3,
        } = arg3;
        ManagedTrade<T0, T1>{
            trade      : bluefin_b2a<T0, T1, T2>(arg0, arg1, arg2, v0, arg4),
            deep_spent : v1,
            deep_cap   : v2,
            deep_price : v3,
        }
    }

    public fun bolt_a2b<T0, T1, T2>(arg0: &mut 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::LiquidityPool<T1>, arg1: &0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::Oracle, arg2: &0x2::clock::Clock, arg3: Trade<T0, T1>, arg4: &mut 0x2::tx_context::TxContext) : Trade<T0, T2> {
        let Trade {
            funds  : v0,
            loan   : v1,
            lender : v2,
        } = arg3;
        Trade<T0, T2>{
            funds  : 0x74954382544b4822b7fa6af18b1bd3ef4d447cd235e254187a6dda31751bd28b::bolt::swap_a2b<T1, T2>(arg0, arg1, arg2, v0, arg4),
            loan   : v1,
            lender : v2,
        }
    }

    public fun bolt_b2a<T0, T1, T2>(arg0: &mut 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::LiquidityPool<T1>, arg1: &0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::Oracle, arg2: &0x2::clock::Clock, arg3: Trade<T0, T2>, arg4: &mut 0x2::tx_context::TxContext) : Trade<T0, T1> {
        let Trade {
            funds  : v0,
            loan   : v1,
            lender : v2,
        } = arg3;
        Trade<T0, T1>{
            funds  : 0x74954382544b4822b7fa6af18b1bd3ef4d447cd235e254187a6dda31751bd28b::bolt::swap_b2a<T1, T2>(arg0, arg1, arg2, v0, arg4),
            loan   : v1,
            lender : v2,
        }
    }

    public fun book_ask<T0, T1, T2>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T2>, arg1: &0x2::clock::Clock, arg2: Trade<T0, T1>, arg3: &mut 0x2::tx_context::TxContext) : Trade<T0, T2> {
        let (v0, v1) = book_ask_with_change<T0, T1, T2>(arg0, arg1, arg2, arg3);
        return_book_change<T1>(v1, arg3);
        v0
    }

    public fun book_ask_managed<T0, T1, T2>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T2>, arg1: &0x2::clock::Clock, arg2: ManagedTrade<T0, T1>, arg3: &mut 0x2::tx_context::TxContext) : ManagedTrade<T0, T2> {
        let ManagedTrade {
            trade      : v0,
            deep_spent : v1,
            deep_cap   : v2,
            deep_price : v3,
        } = arg2;
        ManagedTrade<T0, T2>{
            trade      : book_ask<T0, T1, T2>(arg0, arg1, v0, arg3),
            deep_spent : v1,
            deep_cap   : v2,
            deep_price : v3,
        }
    }

    public fun book_ask_with_change<T0, T1, T2>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T2>, arg1: &0x2::clock::Clock, arg2: Trade<T0, T1>, arg3: &mut 0x2::tx_context::TxContext) : (Trade<T0, T2>, 0x2::balance::Balance<T1>) {
        let Trade {
            funds  : v0,
            loan   : v1,
            lender : v2,
        } = arg2;
        check_book(v2, 0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T2>>(arg0));
        let (v3, v4) = 0xa68b5415932fb44b1fc43fb7890175af15a5b378448d7943b24c239c16d007a4::deepbook::ask_direct<T1, T2>(arg0, arg1, v0, arg3);
        (book_output<T0, T2>(v3, v1, v2), v4)
    }

    public fun book_bid<T0, T1, T2>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T2>, arg1: &0x2::clock::Clock, arg2: Trade<T0, T2>, arg3: &mut 0x2::tx_context::TxContext) : Trade<T0, T1> {
        let (v0, v1) = book_bid_with_change<T0, T1, T2>(arg0, arg1, arg2, arg3);
        return_book_change<T2>(v1, arg3);
        v0
    }

    public fun book_bid_managed<T0, T1, T2>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T2>, arg1: &0x2::clock::Clock, arg2: ManagedTrade<T0, T2>, arg3: &mut 0x2::tx_context::TxContext) : ManagedTrade<T0, T1> {
        let ManagedTrade {
            trade      : v0,
            deep_spent : v1,
            deep_cap   : v2,
            deep_price : v3,
        } = arg2;
        ManagedTrade<T0, T1>{
            trade      : book_bid<T0, T1, T2>(arg0, arg1, v0, arg3),
            deep_spent : v1,
            deep_cap   : v2,
            deep_price : v3,
        }
    }

    public fun book_bid_with_change<T0, T1, T2>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T2>, arg1: &0x2::clock::Clock, arg2: Trade<T0, T2>, arg3: &mut 0x2::tx_context::TxContext) : (Trade<T0, T1>, 0x2::balance::Balance<T2>) {
        let Trade {
            funds  : v0,
            loan   : v1,
            lender : v2,
        } = arg2;
        check_book(v2, 0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T2>>(arg0));
        let (v3, v4) = 0xa68b5415932fb44b1fc43fb7890175af15a5b378448d7943b24c239c16d007a4::deepbook::bid_direct<T1, T2>(arg0, arg1, v0, arg3);
        (book_output<T0, T1>(v3, v1, v2), v4)
    }

    fun book_output<T0, T1>(arg0: 0x2::balance::Balance<T1>, arg1: 0xa68b5415932fb44b1fc43fb7890175af15a5b378448d7943b24c239c16d007a4::deepbook::Loan, arg2: 0x2::object::ID) : Trade<T0, T1> {
        check_output(0x2::balance::value<T1>(&arg0));
        Trade<T0, T1>{
            funds  : arg0,
            loan   : arg1,
            lender : arg2,
        }
    }

    public fun cetus_a2b<T0, T1, T2>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T2>, arg2: &0x2::clock::Clock, arg3: Trade<T0, T1>) : Trade<T0, T2> {
        let Trade {
            funds  : v0,
            loan   : v1,
            lender : v2,
        } = arg3;
        Trade<T0, T2>{
            funds  : 0x823f2530c2e3371c27b86a31378ecb2fa31671f1b0f6bdf463673bbe0f09033d::cetus::swap_a2b<T1, T2>(arg0, arg1, arg2, v0),
            loan   : v1,
            lender : v2,
        }
    }

    public fun cetus_a2b_managed<T0, T1, T2>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T2>, arg2: &0x2::clock::Clock, arg3: ManagedTrade<T0, T1>) : ManagedTrade<T0, T2> {
        let ManagedTrade {
            trade      : v0,
            deep_spent : v1,
            deep_cap   : v2,
            deep_price : v3,
        } = arg3;
        ManagedTrade<T0, T2>{
            trade      : cetus_a2b<T0, T1, T2>(arg0, arg1, arg2, v0),
            deep_spent : v1,
            deep_cap   : v2,
            deep_price : v3,
        }
    }

    public fun cetus_b2a<T0, T1, T2>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T2>, arg2: &0x2::clock::Clock, arg3: Trade<T0, T2>) : Trade<T0, T1> {
        let Trade {
            funds  : v0,
            loan   : v1,
            lender : v2,
        } = arg3;
        Trade<T0, T1>{
            funds  : 0x823f2530c2e3371c27b86a31378ecb2fa31671f1b0f6bdf463673bbe0f09033d::cetus::swap_b2a<T1, T2>(arg0, arg1, arg2, v0),
            loan   : v1,
            lender : v2,
        }
    }

    public fun cetus_b2a_managed<T0, T1, T2>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T2>, arg2: &0x2::clock::Clock, arg3: ManagedTrade<T0, T2>) : ManagedTrade<T0, T1> {
        let ManagedTrade {
            trade      : v0,
            deep_spent : v1,
            deep_cap   : v2,
            deep_price : v3,
        } = arg3;
        ManagedTrade<T0, T1>{
            trade      : cetus_b2a<T0, T1, T2>(arg0, arg1, arg2, v0),
            deep_spent : v1,
            deep_cap   : v2,
            deep_price : v3,
        }
    }

    fun check_book(arg0: 0x2::object::ID, arg1: 0x2::object::ID) {
        assert!(arg0 != arg1, 123);
    }

    public(friend) fun check_fee_free_deep_assets<T0, T1>() {
        let v0 = 0x1::type_name::with_defining_ids<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>();
        assert!(0x1::type_name::with_defining_ids<T0>() == v0 != 0x1::type_name::with_defining_ids<T1>() == v0, 126);
    }

    fun check_fee_free_settlement(arg0: u64, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: u64) {
        assert!((arg2 as u128) == (arg0 as u128) + (arg1 as u128) && (arg5 as u128) == (arg3 as u128) + (arg4 as u128), 127);
    }

    fun check_fee_terms(arg0: u64, arg1: u64) {
        assert!(arg0 > 0, 128);
        assert!(arg1 > 0, 129);
    }

    fun check_floor<T0>(arg0: &0x2::balance::Balance<T0>, arg1: u64, arg2: u64) {
        assert!(arg1 > 0, 122);
        assert!((0x2::balance::value<T0>(arg0) as u128) >= (arg1 as u128) + (arg2 as u128), 121);
    }

    fun check_manager_assets<T0, T1>() {
        let v0 = 0x1::type_name::with_defining_ids<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>();
        let v1 = if (0x1::type_name::with_defining_ids<T0>() != v0) {
            if (0x1::type_name::with_defining_ids<T1>() != v0) {
                0x1::type_name::with_defining_ids<T0>() != 0x1::type_name::with_defining_ids<T1>()
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 126);
    }

    fun check_manager_settlement(arg0: u64, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: u64) {
        let v0 = if ((arg2 as u128) == (arg0 as u128) + (arg1 as u128)) {
            if ((arg5 as u128) == (arg3 as u128) + (arg4 as u128)) {
                arg8 == arg6 - arg7
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 127);
    }

    fun check_output(arg0: u64) {
        assert!(arg0 > 0, 125);
    }

    fun checked_left(arg0: u64, arg1: u64, arg2: u64, arg3: u64) : u64 {
        assert!(arg0 >= arg1 && arg2 >= arg3, 127);
        arg0 - arg1
    }

    fun count_deep(arg0: u64, arg1: u64, arg2: u64) : u64 {
        assert!((arg0 as u128) + (arg1 as u128) <= (arg2 as u128), 128);
        arg0 + arg1
    }

    fun fee_free_fill(arg0: u64, arg1: u64, arg2: bool, arg3: u64, arg4: u64, arg5: u64) : (u64, u64) {
        assert!(arg5 == 0, 131);
        assert!(arg3 == arg1, 130);
        let (v0, v1) = if (arg2) {
            (arg4, arg3)
        } else {
            (arg3, arg4)
        };
        check_output(v1);
        (v1, checked_left(arg0, v0, 0, 0))
    }

    fun fee_free_manager_order<T0, T1, T2, T3>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg2: &0x2::clock::Clock, arg3: 0x2::balance::Balance<T2>, arg4: u64, arg5: u64, arg6: bool, arg7: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T3>, 0x2::balance::Balance<T2>) {
        check_fee_free_deep_assets<T2, T3>();
        assert!(arg4 > 0 && arg4 >= arg5, 125);
        let v0 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::generate_proof_as_owner(arg1, arg7);
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::deposit<T2>(arg1, 0x2::coin::from_balance<T2>(arg3, arg7), arg7);
        let v1 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::place_market_order<T0, T1>(arg0, arg1, &v0, 0, 1, arg4, arg6, true, arg2, arg7);
        let (v2, v3) = fee_free_fill(0x2::balance::value<T2>(&arg3), arg4, arg6, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::order_info::executed_quantity(&v1), 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::order_info::cumulative_quote_quantity(&v1), 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::order_info::paid_fees(&v1));
        check_fee_free_settlement(0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T2>(arg1), v3, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T2>(arg1), 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T3>(arg1), v2, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T3>(arg1));
        let v4 = if (v3 == 0) {
            0x2::balance::zero<T2>()
        } else {
            0x2::coin::into_balance<T2>(0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::withdraw<T2>(arg1, v3, arg7))
        };
        (0x2::coin::into_balance<T3>(0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::withdraw<T3>(arg1, v2, arg7)), v4)
    }

    public fun join_change<T0>(arg0: Trade<T0, T0>, arg1: 0x2::balance::Balance<T0>) : Trade<T0, T0> {
        let v0 = &mut arg0.funds;
        rejoin<T0>(v0, arg1);
        arg0
    }

    public fun join_managed_change<T0>(arg0: ManagedTrade<T0, T0>, arg1: 0x2::balance::Balance<T0>) : ManagedTrade<T0, T0> {
        let v0 = &mut arg0.trade.funds;
        rejoin<T0>(v0, arg1);
        arg0
    }

    public fun loan_base<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) : Trade<T0, T0> {
        require_size(arg1);
        let (v0, v1) = 0xa68b5415932fb44b1fc43fb7890175af15a5b378448d7943b24c239c16d007a4::deepbook::loan_base<T0, T1>(arg0, arg1, arg2);
        Trade<T0, T0>{
            funds  : v0,
            loan   : v1,
            lender : 0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>>(arg0),
        }
    }

    public fun loan_quote<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) : Trade<T1, T1> {
        require_size(arg1);
        let (v0, v1) = 0xa68b5415932fb44b1fc43fb7890175af15a5b378448d7943b24c239c16d007a4::deepbook::loan_quote<T0, T1>(arg0, arg1, arg2);
        Trade<T1, T1>{
            funds  : v0,
            loan   : v1,
            lender : 0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>>(arg0),
        }
    }

    public fun manager_ask<T0, T1, T2>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T2>, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg2: &0x2::clock::Clock, arg3: ManagedTrade<T0, T1>, arg4: &mut 0x2::tx_context::TxContext) : ManagedTrade<T0, T2> {
        let (v0, v1) = manager_ask_with_change<T0, T1, T2>(arg0, arg1, arg2, arg3, arg4);
        return_book_change<T1>(v1, arg4);
        v0
    }

    public fun manager_ask_fee_free<T0, T1, T2>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T2>, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg2: &0x2::clock::Clock, arg3: ManagedTrade<T0, T1>, arg4: &mut 0x2::tx_context::TxContext) : ManagedTrade<T0, T2> {
        let (v0, v1) = manager_ask_fee_free_with_change<T0, T1, T2>(arg0, arg1, arg2, arg3, arg4);
        return_book_change<T1>(v1, arg4);
        v0
    }

    public fun manager_ask_fee_free_with_change<T0, T1, T2>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T2>, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg2: &0x2::clock::Clock, arg3: ManagedTrade<T0, T1>, arg4: &mut 0x2::tx_context::TxContext) : (ManagedTrade<T0, T2>, 0x2::balance::Balance<T1>) {
        let ManagedTrade {
            trade      : v0,
            deep_spent : v1,
            deep_cap   : v2,
            deep_price : v3,
        } = arg3;
        let Trade {
            funds  : v4,
            loan   : v5,
            lender : v6,
        } = v0;
        let v7 = v4;
        check_book(v6, 0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T2>>(arg0));
        let (_, v9, v10) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_book_params<T1, T2>(arg0);
        let (v11, v12) = fee_free_manager_order<T1, T2, T1, T2>(arg0, arg1, arg2, v7, 0x2::balance::value<T1>(&v7) / v9 * v9, v10, false, arg4);
        let v13 = ManagedTrade<T0, T2>{
            trade      : book_output<T0, T2>(v11, v5, v6),
            deep_spent : v1,
            deep_cap   : v2,
            deep_price : v3,
        };
        (v13, v12)
    }

    public fun manager_ask_with_change<T0, T1, T2>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T2>, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg2: &0x2::clock::Clock, arg3: ManagedTrade<T0, T1>, arg4: &mut 0x2::tx_context::TxContext) : (ManagedTrade<T0, T2>, 0x2::balance::Balance<T1>) {
        let ManagedTrade {
            trade      : v0,
            deep_spent : v1,
            deep_cap   : v2,
            deep_price : v3,
        } = arg3;
        let Trade {
            funds  : v4,
            loan   : v5,
            lender : v6,
        } = v0;
        let v7 = v4;
        check_book(v6, 0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T2>>(arg0));
        let (_, v9, v10) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_book_params<T1, T2>(arg0);
        let (v11, v12, v13) = manager_order<T1, T2, T1, T2>(arg0, arg1, arg2, v7, 0x2::balance::value<T1>(&v7) / v9 * v9, v10, false, arg4);
        let v14 = ManagedTrade<T0, T2>{
            trade      : book_output<T0, T2>(v11, v5, v6),
            deep_spent : count_deep(v1, v13, v2),
            deep_cap   : v2,
            deep_price : v3,
        };
        (v14, v12)
    }

    public fun manager_bid<T0, T1, T2>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T2>, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg2: &0x2::clock::Clock, arg3: ManagedTrade<T0, T2>, arg4: &mut 0x2::tx_context::TxContext) : ManagedTrade<T0, T1> {
        let (v0, v1) = manager_bid_with_change<T0, T1, T2>(arg0, arg1, arg2, arg3, arg4);
        return_book_change<T2>(v1, arg4);
        v0
    }

    public fun manager_bid_fee_free<T0, T1, T2>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T2>, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg2: &0x2::clock::Clock, arg3: ManagedTrade<T0, T2>, arg4: &mut 0x2::tx_context::TxContext) : ManagedTrade<T0, T1> {
        let (v0, v1) = manager_bid_fee_free_with_change<T0, T1, T2>(arg0, arg1, arg2, arg3, arg4);
        return_book_change<T2>(v1, arg4);
        v0
    }

    public fun manager_bid_fee_free_with_change<T0, T1, T2>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T2>, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg2: &0x2::clock::Clock, arg3: ManagedTrade<T0, T2>, arg4: &mut 0x2::tx_context::TxContext) : (ManagedTrade<T0, T1>, 0x2::balance::Balance<T2>) {
        let ManagedTrade {
            trade      : v0,
            deep_spent : v1,
            deep_cap   : v2,
            deep_price : v3,
        } = arg3;
        let Trade {
            funds  : v4,
            loan   : v5,
            lender : v6,
        } = v0;
        let v7 = v4;
        check_book(v6, 0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T2>>(arg0));
        let (_, v9, v10) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_book_params<T1, T2>(arg0);
        let (v11, _, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quantity_out<T1, T2>(arg0, 0, 0x2::balance::value<T2>(&v7), arg2);
        let (v14, v15) = fee_free_manager_order<T1, T2, T2, T1>(arg0, arg1, arg2, v7, v11 / v9 * v9, v10, true, arg4);
        let v16 = ManagedTrade<T0, T1>{
            trade      : book_output<T0, T1>(v14, v5, v6),
            deep_spent : v1,
            deep_cap   : v2,
            deep_price : v3,
        };
        (v16, v15)
    }

    public fun manager_bid_with_change<T0, T1, T2>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T2>, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg2: &0x2::clock::Clock, arg3: ManagedTrade<T0, T2>, arg4: &mut 0x2::tx_context::TxContext) : (ManagedTrade<T0, T1>, 0x2::balance::Balance<T2>) {
        let ManagedTrade {
            trade      : v0,
            deep_spent : v1,
            deep_cap   : v2,
            deep_price : v3,
        } = arg3;
        let Trade {
            funds  : v4,
            loan   : v5,
            lender : v6,
        } = v0;
        let v7 = v4;
        check_book(v6, 0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T2>>(arg0));
        let (_, v9, v10) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_book_params<T1, T2>(arg0);
        let (v11, _, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quantity_out<T1, T2>(arg0, 0, 0x2::balance::value<T2>(&v7), arg2);
        let (v14, v15, v16) = manager_order<T1, T2, T2, T1>(arg0, arg1, arg2, v7, v11 / v9 * v9, v10, true, arg4);
        let v17 = ManagedTrade<T0, T1>{
            trade      : book_output<T0, T1>(v14, v5, v6),
            deep_spent : count_deep(v1, v16, v2),
            deep_cap   : v2,
            deep_price : v3,
        };
        (v17, v15)
    }

    fun manager_floor(arg0: u64, arg1: u64, arg2: u64) : u64 {
        let v0 = (arg0 as u128) + ((arg1 as u128) * (arg2 as u128) + 999999999) / 1000000000;
        assert!(v0 <= 18446744073709551615, 121);
        (v0 as u64)
    }

    fun manager_order<T0, T1, T2, T3>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg2: &0x2::clock::Clock, arg3: 0x2::balance::Balance<T2>, arg4: u64, arg5: u64, arg6: bool, arg7: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T3>, 0x2::balance::Balance<T2>, u64) {
        check_manager_assets<T2, T3>();
        assert!(arg4 > 0 && arg4 >= arg5, 125);
        let v0 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg1);
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::deposit<T2>(arg1, 0x2::coin::from_balance<T2>(arg3, arg7), arg7);
        let v1 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::generate_proof_as_owner(arg1, arg7);
        let v2 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::place_market_order<T0, T1>(arg0, arg1, &v1, 0, 1, arg4, arg6, true, arg2, arg7);
        let (v3, v4) = if (arg6) {
            (0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::order_info::cumulative_quote_quantity(&v2), 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::order_info::executed_quantity(&v2))
        } else {
            (0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::order_info::executed_quantity(&v2), 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::order_info::cumulative_quote_quantity(&v2))
        };
        check_output(v4);
        let v5 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::order_info::paid_fees(&v2);
        let v6 = checked_left(0x2::balance::value<T2>(&arg3), v3, v0, v5);
        check_manager_settlement(0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T2>(arg1), v6, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T2>(arg1), 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T3>(arg1), v4, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T3>(arg1), v0, v5, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg1));
        let v7 = if (v6 == 0) {
            0x2::balance::zero<T2>()
        } else {
            0x2::coin::into_balance<T2>(0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::withdraw<T2>(arg1, v6, arg7))
        };
        (0x2::coin::into_balance<T3>(0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::withdraw<T3>(arg1, v4, arg7)), v7, v5)
    }

    fun rejoin<T0>(arg0: &mut 0x2::balance::Balance<T0>, arg1: 0x2::balance::Balance<T0>) {
        0x2::balance::join<T0>(arg0, arg1);
    }

    public fun repay_base<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: Trade<T0, T0>, arg2: u64, arg3: u64, arg4: address, arg5: &mut 0x2::tx_context::TxContext) {
        let Trade {
            funds  : v0,
            loan   : v1,
            lender : _,
        } = arg1;
        settle_net<T0>(0xa68b5415932fb44b1fc43fb7890175af15a5b378448d7943b24c239c16d007a4::deepbook::repay_base<T0, T1>(arg0, v0, v1, arg5), arg2, arg3, arg4);
    }

    public fun repay_base_managed<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: ManagedTrade<T0, T0>, arg2: u64, arg3: u64, arg4: address, arg5: &mut 0x2::tx_context::TxContext) {
        let ManagedTrade {
            trade      : v0,
            deep_spent : v1,
            deep_cap   : _,
            deep_price : v3,
        } = arg1;
        let Trade {
            funds  : v4,
            loan   : v5,
            lender : _,
        } = v0;
        settle_observed<T0>(0xa68b5415932fb44b1fc43fb7890175af15a5b378448d7943b24c239c16d007a4::deepbook::repay_base<T0, T1>(arg0, v4, v5, arg5), arg2, arg3, v1, v3, arg4);
    }

    public fun repay_base_observed<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: Trade<T0, T0>, arg2: u64, arg3: u64, arg4: address, arg5: &mut 0x2::tx_context::TxContext) {
        let Trade {
            funds  : v0,
            loan   : v1,
            lender : _,
        } = arg1;
        settle_observed<T0>(0xa68b5415932fb44b1fc43fb7890175af15a5b378448d7943b24c239c16d007a4::deepbook::repay_base<T0, T1>(arg0, v0, v1, arg5), arg2, arg3, 0, 0, arg4);
    }

    public fun repay_quote<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: Trade<T1, T1>, arg2: u64, arg3: u64, arg4: address, arg5: &mut 0x2::tx_context::TxContext) {
        let Trade {
            funds  : v0,
            loan   : v1,
            lender : _,
        } = arg1;
        settle_net<T1>(0xa68b5415932fb44b1fc43fb7890175af15a5b378448d7943b24c239c16d007a4::deepbook::repay_quote<T0, T1>(arg0, v0, v1, arg5), arg2, arg3, arg4);
    }

    public fun repay_quote_managed<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: ManagedTrade<T1, T1>, arg2: u64, arg3: u64, arg4: address, arg5: &mut 0x2::tx_context::TxContext) {
        let ManagedTrade {
            trade      : v0,
            deep_spent : v1,
            deep_cap   : _,
            deep_price : v3,
        } = arg1;
        let Trade {
            funds  : v4,
            loan   : v5,
            lender : _,
        } = v0;
        settle_observed<T1>(0xa68b5415932fb44b1fc43fb7890175af15a5b378448d7943b24c239c16d007a4::deepbook::repay_quote<T0, T1>(arg0, v4, v5, arg5), arg2, arg3, v1, v3, arg4);
    }

    public fun repay_quote_observed<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: Trade<T1, T1>, arg2: u64, arg3: u64, arg4: address, arg5: &mut 0x2::tx_context::TxContext) {
        let Trade {
            funds  : v0,
            loan   : v1,
            lender : _,
        } = arg1;
        settle_observed<T1>(0xa68b5415932fb44b1fc43fb7890175af15a5b378448d7943b24c239c16d007a4::deepbook::repay_quote<T0, T1>(arg0, v0, v1, arg5), arg2, arg3, 0, 0, arg4);
    }

    fun require_size(arg0: u64) {
        assert!(arg0 > 0, 124);
    }

    fun return_book_change<T0>(arg0: 0x2::balance::Balance<T0>, arg1: &0x2::tx_context::TxContext) {
        if (0x2::balance::value<T0>(&arg0) == 0) {
            0x2::balance::destroy_zero<T0>(arg0);
        } else {
            0x2::balance::send_funds<T0>(arg0, 0x2::tx_context::sender(arg1));
        };
    }

    fun settle_net<T0>(arg0: 0x2::balance::Balance<T0>, arg1: u64, arg2: u64, arg3: address) {
        check_floor<T0>(&arg0, arg1, arg2);
        0x2::balance::send_funds<T0>(arg0, arg3);
    }

    fun settle_observed<T0>(arg0: 0x2::balance::Balance<T0>, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: address) {
        check_floor<T0>(&arg0, arg1, manager_floor(arg2, arg3, arg4));
        let v0 = Settlement{
            remainder  : 0x2::balance::value<T0>(&arg0),
            deep_spent : arg3,
            deep_cost  : manager_floor(0, arg3, arg4),
        };
        0x2::event::emit<Settlement>(v0);
        0x2::balance::send_funds<T0>(arg0, arg5);
    }

    public fun sponsor_ask<T0, T1, T2>(arg0: &mut 0x79bd71317665179f4f6025df6c478d9ed47fd281c9335c4c51e1ba0996010519::global_config::GlobalConfig, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T2>, arg2: &0x2::clock::Clock, arg3: Trade<T0, T1>, arg4: &mut 0x2::tx_context::TxContext) : Trade<T0, T2> {
        let (v0, v1) = sponsor_ask_with_change<T0, T1, T2>(arg0, arg1, arg2, arg3, arg4);
        return_book_change<T1>(v1, arg4);
        v0
    }

    public fun sponsor_ask_managed<T0, T1, T2>(arg0: &mut 0x79bd71317665179f4f6025df6c478d9ed47fd281c9335c4c51e1ba0996010519::global_config::GlobalConfig, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T2>, arg2: &0x2::clock::Clock, arg3: ManagedTrade<T0, T1>, arg4: &mut 0x2::tx_context::TxContext) : ManagedTrade<T0, T2> {
        let ManagedTrade {
            trade      : v0,
            deep_spent : v1,
            deep_cap   : v2,
            deep_price : v3,
        } = arg3;
        ManagedTrade<T0, T2>{
            trade      : sponsor_ask<T0, T1, T2>(arg0, arg1, arg2, v0, arg4),
            deep_spent : v1,
            deep_cap   : v2,
            deep_price : v3,
        }
    }

    public fun sponsor_ask_with_change<T0, T1, T2>(arg0: &mut 0x79bd71317665179f4f6025df6c478d9ed47fd281c9335c4c51e1ba0996010519::global_config::GlobalConfig, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T2>, arg2: &0x2::clock::Clock, arg3: Trade<T0, T1>, arg4: &mut 0x2::tx_context::TxContext) : (Trade<T0, T2>, 0x2::balance::Balance<T1>) {
        let Trade {
            funds  : v0,
            loan   : v1,
            lender : v2,
        } = arg3;
        check_book(v2, 0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T2>>(arg1));
        let (v3, v4, v5) = 0x79bd71317665179f4f6025df6c478d9ed47fd281c9335c4c51e1ba0996010519::deepbook_v3::swap_a2b_<T1, T2>(arg0, arg1, 0x2::coin::from_balance<T1>(v0, arg4), 0x2::coin::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg4), arg2, arg4);
        0x2::coin::destroy_zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v5);
        (book_output<T0, T2>(0x2::coin::into_balance<T2>(v4), v1, v2), 0x2::coin::into_balance<T1>(v3))
    }

    public fun sponsor_bid<T0, T1, T2>(arg0: &mut 0x79bd71317665179f4f6025df6c478d9ed47fd281c9335c4c51e1ba0996010519::global_config::GlobalConfig, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T2>, arg2: &0x2::clock::Clock, arg3: Trade<T0, T2>, arg4: &mut 0x2::tx_context::TxContext) : Trade<T0, T1> {
        let (v0, v1) = sponsor_bid_with_change<T0, T1, T2>(arg0, arg1, arg2, arg3, arg4);
        return_book_change<T2>(v1, arg4);
        v0
    }

    public fun sponsor_bid_managed<T0, T1, T2>(arg0: &mut 0x79bd71317665179f4f6025df6c478d9ed47fd281c9335c4c51e1ba0996010519::global_config::GlobalConfig, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T2>, arg2: &0x2::clock::Clock, arg3: ManagedTrade<T0, T2>, arg4: &mut 0x2::tx_context::TxContext) : ManagedTrade<T0, T1> {
        let ManagedTrade {
            trade      : v0,
            deep_spent : v1,
            deep_cap   : v2,
            deep_price : v3,
        } = arg3;
        ManagedTrade<T0, T1>{
            trade      : sponsor_bid<T0, T1, T2>(arg0, arg1, arg2, v0, arg4),
            deep_spent : v1,
            deep_cap   : v2,
            deep_price : v3,
        }
    }

    public fun sponsor_bid_with_change<T0, T1, T2>(arg0: &mut 0x79bd71317665179f4f6025df6c478d9ed47fd281c9335c4c51e1ba0996010519::global_config::GlobalConfig, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T2>, arg2: &0x2::clock::Clock, arg3: Trade<T0, T2>, arg4: &mut 0x2::tx_context::TxContext) : (Trade<T0, T1>, 0x2::balance::Balance<T2>) {
        let Trade {
            funds  : v0,
            loan   : v1,
            lender : v2,
        } = arg3;
        check_book(v2, 0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T2>>(arg1));
        let (v3, v4, v5) = 0x79bd71317665179f4f6025df6c478d9ed47fd281c9335c4c51e1ba0996010519::deepbook_v3::swap_b2a_<T1, T2>(arg0, arg1, 0x2::coin::from_balance<T2>(v0, arg4), 0x2::coin::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg4), arg2, arg4);
        0x2::coin::destroy_zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v5);
        (book_output<T0, T1>(0x2::coin::into_balance<T1>(v3), v1, v2), 0x2::coin::into_balance<T2>(v4))
    }

    public fun turbos_a2b<T0, T1, T2, T3>(arg0: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T1, T2, T3>, arg1: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg2: &0x2::clock::Clock, arg3: Trade<T0, T1>, arg4: u128, arg5: &mut 0x2::tx_context::TxContext) : Trade<T0, T2> {
        let Trade {
            funds  : v0,
            loan   : v1,
            lender : v2,
        } = arg3;
        Trade<T0, T2>{
            funds  : 0xe8bb367882a48a19d523a0288011a38996ac9856fd4b485b761288ee88e816ed::turbos::swap_a2b_bounded<T1, T2, T3>(arg0, arg1, arg2, v0, arg4, arg5),
            loan   : v1,
            lender : v2,
        }
    }

    public fun turbos_a2b_managed<T0, T1, T2, T3>(arg0: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T1, T2, T3>, arg1: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg2: &0x2::clock::Clock, arg3: ManagedTrade<T0, T1>, arg4: u128, arg5: &mut 0x2::tx_context::TxContext) : ManagedTrade<T0, T2> {
        let ManagedTrade {
            trade      : v0,
            deep_spent : v1,
            deep_cap   : v2,
            deep_price : v3,
        } = arg3;
        ManagedTrade<T0, T2>{
            trade      : turbos_a2b<T0, T1, T2, T3>(arg0, arg1, arg2, v0, arg4, arg5),
            deep_spent : v1,
            deep_cap   : v2,
            deep_price : v3,
        }
    }

    public fun turbos_b2a<T0, T1, T2, T3>(arg0: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T1, T2, T3>, arg1: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg2: &0x2::clock::Clock, arg3: Trade<T0, T2>, arg4: u128, arg5: &mut 0x2::tx_context::TxContext) : Trade<T0, T1> {
        let Trade {
            funds  : v0,
            loan   : v1,
            lender : v2,
        } = arg3;
        Trade<T0, T1>{
            funds  : 0xe8bb367882a48a19d523a0288011a38996ac9856fd4b485b761288ee88e816ed::turbos::swap_b2a_bounded<T1, T2, T3>(arg0, arg1, arg2, v0, arg4, arg5),
            loan   : v1,
            lender : v2,
        }
    }

    public fun turbos_b2a_managed<T0, T1, T2, T3>(arg0: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T1, T2, T3>, arg1: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg2: &0x2::clock::Clock, arg3: ManagedTrade<T0, T2>, arg4: u128, arg5: &mut 0x2::tx_context::TxContext) : ManagedTrade<T0, T1> {
        let ManagedTrade {
            trade      : v0,
            deep_spent : v1,
            deep_cap   : v2,
            deep_price : v3,
        } = arg3;
        ManagedTrade<T0, T1>{
            trade      : turbos_b2a<T0, T1, T2, T3>(arg0, arg1, arg2, v0, arg4, arg5),
            deep_spent : v1,
            deep_cap   : v2,
            deep_price : v3,
        }
    }

    public fun with_manager_fees<T0, T1>(arg0: Trade<T0, T1>, arg1: u64, arg2: u64) : ManagedTrade<T0, T1> {
        check_fee_terms(arg1, arg2);
        ManagedTrade<T0, T1>{
            trade      : arg0,
            deep_spent : 0,
            deep_cap   : arg1,
            deep_price : arg2,
        }
    }

    // decompiled from Move bytecode v7
}

