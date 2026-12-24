module 0xee9d1c0092f807c4d5aa166c7815b7aa874e8301f8e9ec9d8e9755d867c961f::hybrid {
    struct ProfitVault<phantom T0> has key {
        id: 0x2::object::UID,
        owner: address,
        coin: 0x2::coin::Coin<T0>,
    }

    struct Close<phantom T0> has copy, drop {
        result: u64,
    }

    public fun close<T0, T1, T2>(arg0: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::Positions, arg2: 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT, arg3: &mut 0x2::coin::Coin<T0>, arg4: &mut 0x2::coin::Coin<T1>, arg5: u64, arg6: &0x2::clock::Clock, arg7: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg8: &mut 0x2::tx_context::TxContext) {
        let (_, _, v2) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::get_position_info(arg1, 0x2::object::id_address<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(&arg2));
        if (v2 > 0) {
            let (v3, v4) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::decrease_liquidity_with_return_<T0, T1, T2>(arg0, arg1, &mut arg2, v2, 0, 0, arg5, arg6, arg7, arg8);
            0x2::coin::join<T0>(arg3, v3);
            0x2::coin::join<T1>(arg4, v4);
        };
        let (v5, v6) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::collect_with_return_<T0, T1, T2>(arg0, arg1, &mut arg2, 18446744073709551615, 18446744073709551615, 0x2::tx_context::sender(arg8), arg5, arg6, arg7, arg8);
        0x2::coin::join<T0>(arg3, v5);
        0x2::coin::join<T1>(arg4, v6);
        0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::burn<T0, T1, T2>(arg1, arg2, arg7, arg8);
    }

    public fun create_vault<T0>(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = ProfitVault<T0>{
            id    : 0x2::object::new(arg0),
            owner : 0x2::tx_context::sender(arg0),
            coin  : 0x2::coin::zero<T0>(arg0),
        };
        0x2::transfer::share_object<ProfitVault<T0>>(v0);
    }

    public fun flash_swap_batch<T0, T1, T2>(arg0: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: &mut 0x2::coin::Coin<T1>, arg2: u64, arg3: u64, arg4: &0x2::clock::Clock, arg5: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg6: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg6);
        let v1 = 0x2::coin::zero<T0>(arg6);
        let v2 = 0;
        while (v2 < arg2) {
            let (v3, v4, v5) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::flash_swap<T0, T1, T2>(arg0, v0, false, (arg3 as u128), false, 79226673515401279992447579055, arg4, arg5, arg6);
            0x2::coin::join<T0>(&mut v1, v3);
            0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::repay_flash_swap<T0, T1, T2>(arg0, 0x2::coin::zero<T0>(arg6), v4, v5, arg5);
            v2 = v2 + 1;
        };
        let (v6, v7, v8) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::flash_swap<T0, T1, T2>(arg0, v0, true, ((arg2 * arg3) as u128), true, 4295048016, arg4, arg5, arg6);
        0x2::coin::destroy_zero<T0>(v6);
        0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::repay_flash_swap<T0, T1, T2>(arg0, v1, 0x2::coin::zero<T1>(arg6), v8, arg5);
        0x2::coin::join<T1>(arg1, v7);
    }

    public fun flash_swap_batch_vault<T0, T1, T2>(arg0: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: &mut ProfitVault<T1>, arg2: u64, arg3: u64, arg4: &0x2::clock::Clock, arg5: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg6: &mut 0x2::tx_context::TxContext) {
        let v0 = &mut arg1.coin;
        flash_swap_batch<T0, T1, T2>(arg0, v0, arg2, arg3, arg4, arg5, arg6);
    }

    public fun flash_swap_batch_with_return<T0, T1, T2>(arg0: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: u64, arg2: u64, arg3: &0x2::clock::Clock, arg4: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg5: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T1> {
        assert!(0x2::tx_context::sender(arg5) == @0x3a560b5830090bb03874d04313aae5a85ef7f254009aa749a5982b7819207b7, 88);
        let v0 = 0x2::coin::zero<T1>(arg5);
        let v1 = &mut v0;
        flash_swap_batch<T0, T1, T2>(arg0, v1, arg1, arg2, arg3, arg4, arg5);
        let v2 = Close<T1>{result: 0x2::coin::value<T1>(&v0)};
        0x2::event::emit<Close<T1>>(v2);
        v0
    }

    public fun run_batch<T0, T1, T2>(arg0: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::Positions, arg2: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT, arg3: &mut 0x2::coin::Coin<T0>, arg4: &mut 0x2::coin::Coin<T1>, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock, arg10: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg11: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::coin::split<T0>(arg3, 0x2::coin::value<T0>(arg3), arg11);
        let v1 = 0x2::coin::zero<T1>(arg11);
        let v2 = 0;
        while (v2 < arg5) {
            let (v3, v4) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::increase_liquidity_with_return_<T0, T1, T2>(arg0, arg1, 0x1::vector::singleton<0x2::coin::Coin<T0>>(v0), 0x1::vector::singleton<0x2::coin::Coin<T1>>(v1), arg2, arg6, arg7, 0, 0, arg8, arg9, arg10, arg11);
            v0 = v3;
            v1 = v4;
            v2 = v2 + 1;
        };
        let (v5, v6, _) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::get_position_info(arg1, 0x2::object::id_address<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(arg2));
        let (v8, v9) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::decrease_liquidity_with_return_<T0, T1, T2>(arg0, arg1, arg2, (arg5 as u128) * 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::math_liquidity::get_liquidity_for_amounts(0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_sqrt_price<T0, T1, T2>(arg0), 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::math_tick::sqrt_price_from_tick_index(v5), 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::math_tick::sqrt_price_from_tick_index(v6), (arg6 as u128), (arg7 as u128)), 0, 0, arg8, arg9, arg10, arg11);
        0x2::coin::join<T0>(&mut v0, v8);
        0x2::coin::join<T0>(arg3, v0);
        0x2::coin::join<T1>(arg4, v9);
        0x2::coin::join<T1>(arg4, v1);
    }

    public fun setup<T0, T1, T2>(arg0: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::Positions, arg2: &mut 0x2::coin::Coin<T0>, arg3: u64, arg4: u64, arg5: u32, arg6: bool, arg7: u32, arg8: bool, arg9: u64, arg10: &0x2::clock::Clock, arg11: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg12: &mut 0x2::tx_context::TxContext) {
        let (v0, v1, v2) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::mint_with_return_<T0, T1, T2>(arg0, arg1, 0x1::vector::singleton<0x2::coin::Coin<T0>>(0x2::coin::split<T0>(arg2, arg3, arg12)), 0x1::vector::singleton<0x2::coin::Coin<T1>>(0x2::coin::zero<T1>(arg12)), arg5, arg6, arg7, arg8, arg3, arg4, 0, 0, arg9, arg10, arg11, arg12);
        0x2::coin::join<T0>(arg2, v1);
        let v3 = 0x2::tx_context::sender(arg12);
        0x2::transfer::public_transfer<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(v0, v3);
        0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(v2, v3);
    }

    public fun swap_a_to_b<T0, T1, T2>(arg0: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: 0x2::coin::Coin<T0>, arg2: u64, arg3: u64, arg4: u64, arg5: &0x2::clock::Clock, arg6: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg7: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg7);
        let (v1, v2) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::swap_router::swap_a_b_with_return_<T0, T1, T2>(arg0, 0x1::vector::singleton<0x2::coin::Coin<T0>>(arg1), arg2, arg3, 4295048016, true, v0, arg4, arg5, arg6, arg7);
        0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(v1, v0);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(v2, v0);
    }

    public fun swap_b_to_a<T0, T1, T2>(arg0: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: 0x2::coin::Coin<T1>, arg2: u64, arg3: u64, arg4: u64, arg5: &0x2::clock::Clock, arg6: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg7: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg7);
        let (v1, v2) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::swap_router::swap_b_a_with_return_<T0, T1, T2>(arg0, 0x1::vector::singleton<0x2::coin::Coin<T1>>(arg1), arg2, arg3, 79226673515401279992447579055, true, v0, arg4, arg5, arg6, arg7);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(v1, v0);
        0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(v2, v0);
    }

    public fun withdraw_vault<T0>(arg0: &mut ProfitVault<T0>, arg1: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        assert!(0x2::tx_context::sender(arg1) == arg0.owner, 0);
        0x2::coin::split<T0>(&mut arg0.coin, 0x2::coin::value<T0>(&arg0.coin), arg1)
    }

    // decompiled from Move bytecode v7
}

