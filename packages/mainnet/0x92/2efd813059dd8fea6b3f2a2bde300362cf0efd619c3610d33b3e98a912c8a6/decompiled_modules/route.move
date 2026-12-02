module 0x922efd813059dd8fea6b3f2a2bde300362cf0efd619c3610d33b3e98a912c8a6::route {
    struct Trade<phantom T0, phantom T1> {
        funds: 0x2::balance::Balance<T1>,
        loan: 0xa68b5415932fb44b1fc43fb7890175af15a5b378448d7943b24c239c16d007a4::deepbook::Loan,
        lender: 0x2::object::ID,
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
        let Trade {
            funds  : v0,
            loan   : v1,
            lender : v2,
        } = arg2;
        check_book(v2, 0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T2>>(arg0));
        let (v3, v4) = 0xa68b5415932fb44b1fc43fb7890175af15a5b378448d7943b24c239c16d007a4::deepbook::ask_direct<T1, T2>(arg0, arg1, v0, arg3);
        finish_book<T0, T1, T2>(v3, v4, v1, v2, arg3)
    }

    public fun book_bid<T0, T1, T2>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T2>, arg1: &0x2::clock::Clock, arg2: Trade<T0, T2>, arg3: &mut 0x2::tx_context::TxContext) : Trade<T0, T1> {
        let Trade {
            funds  : v0,
            loan   : v1,
            lender : v2,
        } = arg2;
        check_book(v2, 0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T2>>(arg0));
        let (v3, v4) = 0xa68b5415932fb44b1fc43fb7890175af15a5b378448d7943b24c239c16d007a4::deepbook::bid_direct<T1, T2>(arg0, arg1, v0, arg3);
        finish_book<T0, T2, T1>(v3, v4, v1, v2, arg3)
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

    fun check_book(arg0: 0x2::object::ID, arg1: 0x2::object::ID) {
        assert!(arg0 != arg1, 123);
    }

    fun check_floor<T0>(arg0: &0x2::balance::Balance<T0>, arg1: u64, arg2: u64) {
        assert!(arg1 > 0, 122);
        assert!((0x2::balance::value<T0>(arg0) as u128) >= (arg1 as u128) + (arg2 as u128), 121);
    }

    fun check_output(arg0: u64) {
        assert!(arg0 > 0, 125);
    }

    fun finish_book<T0, T1, T2>(arg0: 0x2::balance::Balance<T2>, arg1: 0x2::balance::Balance<T1>, arg2: 0xa68b5415932fb44b1fc43fb7890175af15a5b378448d7943b24c239c16d007a4::deepbook::Loan, arg3: 0x2::object::ID, arg4: &0x2::tx_context::TxContext) : Trade<T0, T2> {
        check_output(0x2::balance::value<T2>(&arg0));
        if (0x2::balance::value<T1>(&arg1) == 0) {
            0x2::balance::destroy_zero<T1>(arg1);
        } else {
            0x2::balance::send_funds<T1>(arg1, 0x2::tx_context::sender(arg4));
        };
        Trade<T0, T2>{
            funds  : arg0,
            loan   : arg2,
            lender : arg3,
        }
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

    public fun repay_base<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: Trade<T0, T0>, arg2: u64, arg3: u64, arg4: address, arg5: &mut 0x2::tx_context::TxContext) {
        let Trade {
            funds  : v0,
            loan   : v1,
            lender : _,
        } = arg1;
        settle_net<T0>(0xa68b5415932fb44b1fc43fb7890175af15a5b378448d7943b24c239c16d007a4::deepbook::repay_base<T0, T1>(arg0, v0, v1, arg5), arg2, arg3, arg4);
    }

    public fun repay_quote<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: Trade<T1, T1>, arg2: u64, arg3: u64, arg4: address, arg5: &mut 0x2::tx_context::TxContext) {
        let Trade {
            funds  : v0,
            loan   : v1,
            lender : _,
        } = arg1;
        settle_net<T1>(0xa68b5415932fb44b1fc43fb7890175af15a5b378448d7943b24c239c16d007a4::deepbook::repay_quote<T0, T1>(arg0, v0, v1, arg5), arg2, arg3, arg4);
    }

    fun require_size(arg0: u64) {
        assert!(arg0 > 0, 124);
    }

    fun settle_net<T0>(arg0: 0x2::balance::Balance<T0>, arg1: u64, arg2: u64, arg3: address) {
        check_floor<T0>(&arg0, arg1, arg2);
        0x2::balance::send_funds<T0>(arg0, arg3);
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

    // decompiled from Move bytecode v7
}

