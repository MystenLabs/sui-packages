module 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::math {
    public fun calc_all_coin_deposit<T0>(arg0: &0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::Pool<T0>, arg1: &vector<0x1::ascii::String>, arg2: &vector<u64>) : (u64, vector<u64>) {
        let v0 = reorder_and_zero_out_empty_coins<T0>(arg0, arg1, arg2);
        let v1 = 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::normalize_amounts<T0>(arg0, &v0);
        let v2 = if (0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::flatness<T0>(arg0) == 0) {
            let v3 = 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::normalized_balances<T0>(arg0);
            0x712579292f80c11a0c9de4ff553d6e5c4757105e83a8a3129823d2b39e65d062::geometric_mean_calculations::calc_all_coin_deposit(&v3, &v1)
        } else {
            let v4 = 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::normalized_balances<T0>(arg0);
            0x712579292f80c11a0c9de4ff553d6e5c4757105e83a8a3129823d2b39e65d062::stable_calculations::calc_all_coin_deposit(&v4, &v1)
        };
        let v5 = 0x73baa782c55003b3a359dec04b189312565d18e7309d4a51f5f112f891e3b2ab::fixed::mul_by_fraction(0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::lp_supply_value<T0>(arg0), v2);
        assert!(v5 > 0, 56);
        let v6 = 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::normalized_balances<T0>(arg0);
        let v7 = vector[];
        let v8 = 0;
        while (v8 < 0x1::vector::length<u128>(&v6)) {
            let v9 = 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::unnormalize_amount_with_index_up<T0>(arg0, v8, (0x73baa782c55003b3a359dec04b189312565d18e7309d4a51f5f112f891e3b2ab::fixed::mul_up((*0x1::vector::borrow<u128>(&v6, v8) as u256), (0x73baa782c55003b3a359dec04b189312565d18e7309d4a51f5f112f891e3b2ab::fixed::div_up_by_fraction(v5, 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::lp_supply_value<T0>(arg0)) as u256)) as u128));
            assert!(v9 > 0, 54);
            0x1::vector::push_back<u64>(&mut v7, v9);
            v8 = v8 + 1;
        };
        (v5, reorder_by_order_of_calling_function<T0>(arg0, arg1, &v7))
    }

    public fun calc_invariant<T0>(arg0: &0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::Pool<T0>, arg1: &vector<u128>) : u128 {
        let v0 = if (0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::flatness<T0>(arg0) == 0) {
            let v1 = 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::weights<T0>(arg0);
            0x712579292f80c11a0c9de4ff553d6e5c4757105e83a8a3129823d2b39e65d062::geometric_mean_calculations::calc_invariant(arg1, &v1)
        } else {
            let v2 = 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::weights<T0>(arg0);
            0x712579292f80c11a0c9de4ff553d6e5c4757105e83a8a3129823d2b39e65d062::stable_calculations::calc_invariant(arg1, &v2, 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::flatness<T0>(arg0))
        };
        assert!(v0 > 0, 51);
        v0
    }

    public fun calc_spot_price<T0, T1, T2>(arg0: &0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::Pool<T0>) : u128 {
        if (0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::flatness<T0>(arg0) == 0) {
            0x712579292f80c11a0c9de4ff553d6e5c4757105e83a8a3129823d2b39e65d062::geometric_mean_calculations::calc_spot_price_with_fees(0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::normalized_balance_of<T0, T2>(arg0), 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::normalized_balance_of<T0, T1>(arg0), 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::weight_of<T0, T2>(arg0), 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::weight_of<T0, T1>(arg0), 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::fees_swap_in_for<T0, T2>(arg0), 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::fees_swap_out_for<T0, T1>(arg0))
        } else {
            let v1 = 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::normalized_balances<T0>(arg0);
            let v2 = 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::weights<T0>(arg0);
            0x712579292f80c11a0c9de4ff553d6e5c4757105e83a8a3129823d2b39e65d062::stable_calculations::calc_spot_price_with_fees(&v1, &v2, 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::fees_swap_in_for<T0, T2>(arg0), 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::fees_swap_out_for<T0, T1>(arg0), 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::type_to_index<T0, T2>(arg0), 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::type_to_index<T0, T1>(arg0), 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::flatness<T0>(arg0))
        }
    }

    fun assert_slippage_lower_bound(arg0: u64, arg1: u64) {
        assert!(arg0 >= 1000000000000000000 - arg1, 51);
    }

    fun assert_slippage_upper_bound(arg0: u64, arg1: u64) {
        assert!(0x73baa782c55003b3a359dec04b189312565d18e7309d4a51f5f112f891e3b2ab::fixed::mul_by_fraction(arg0, 1000000000000000000 - arg1) <= 1000000000000000000, 51);
    }

    public fun calc_all_coin_withdraw<T0>(arg0: &0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::Pool<T0>, arg1: u64) : vector<u64> {
        let v0 = 0x73baa782c55003b3a359dec04b189312565d18e7309d4a51f5f112f891e3b2ab::fixed::div_by_fraction(arg1, 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::lp_supply_value<T0>(arg0));
        assert!(v0 > 0, 57);
        let v1 = 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::normalized_balances<T0>(arg0);
        0x73baa782c55003b3a359dec04b189312565d18e7309d4a51f5f112f891e3b2ab::vector::scale_mut_vector_128_64(&mut v1, v0);
        0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::unnormalize_amounts<T0>(arg0, &v1)
    }

    public fun calc_deposit_exact_in<T0>(arg0: &0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::Pool<T0>, arg1: &vector<0x1::ascii::String>, arg2: &vector<u64>, arg3: u128, arg4: u64) : u64 {
        assert!(arg3 > 0, 57);
        let v0 = calc_deposit_exact_in_direct<T0>(arg0, arg1, arg2);
        let v1 = (0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::lp_supply_value<T0>(arg0) as u128);
        assert_slippage_upper_bound((0x73baa782c55003b3a359dec04b189312565d18e7309d4a51f5f112f891e3b2ab::fixed::div_down_128(0x73baa782c55003b3a359dec04b189312565d18e7309d4a51f5f112f891e3b2ab::fixed::div_down_128(v1, v1 + (v0 as u128)), arg3) as u64), arg4);
        v0
    }

    public fun calc_deposit_exact_in_direct<T0>(arg0: &0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::Pool<T0>, arg1: &vector<0x1::ascii::String>, arg2: &vector<u64>) : u64 {
        let v0 = reorder_and_zero_out_empty_coins<T0>(arg0, arg1, arg2);
        let v1 = 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::normalize_amounts<T0>(arg0, &v0);
        let v2 = if (0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::flatness<T0>(arg0) == 0) {
            let v3 = 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::normalized_balances<T0>(arg0);
            let v4 = 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::weights<T0>(arg0);
            let v5 = 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::fees_swap_in<T0>(arg0);
            let v6 = 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::fees_swap_out<T0>(arg0);
            0x712579292f80c11a0c9de4ff553d6e5c4757105e83a8a3129823d2b39e65d062::geometric_mean_calculations::calc_deposit_fixed_amounts_direct(&v3, &v4, &v5, &v6, &v1)
        } else {
            let v7 = 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::normalized_balances<T0>(arg0);
            let v8 = 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::weights<T0>(arg0);
            let v9 = 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::fees_swap_in<T0>(arg0);
            let v10 = 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::fees_swap_out<T0>(arg0);
            0x712579292f80c11a0c9de4ff553d6e5c4757105e83a8a3129823d2b39e65d062::stable_calculations::calc_deposit_fixed_amounts_direct(&v7, &v8, &v9, &v10, &v1, 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::flatness<T0>(arg0))
        };
        calc_lp_coins_to_mint_from_t<T0>(arg0, 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::lp_supply_value<T0>(arg0), v2)
    }

    public fun calc_lp_coins_to_mint_from_t<T0>(arg0: &0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::Pool<T0>, arg1: u64, arg2: u64) : u64 {
        let v0 = 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::normalize_lp_amount<T0>(arg0, arg1);
        0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::unnormalize_lp_amount<T0>(arg0, 0x73baa782c55003b3a359dec04b189312565d18e7309d4a51f5f112f891e3b2ab::fixed::div_by_fraction_128_64(v0, arg2) - v0)
    }

    public fun calc_lp_ratio_after_burning_lp_coin(arg0: u64, arg1: u64) : u64 {
        0x73baa782c55003b3a359dec04b189312565d18e7309d4a51f5f112f891e3b2ab::fixed::div_up_by_fraction(arg0 - arg1, arg0)
    }

    public fun calc_oracle_price<T0, T1, T2>(arg0: &0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::Pool<T0>) : u128 {
        if (0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::flatness<T0>(arg0) == 0) {
            0x712579292f80c11a0c9de4ff553d6e5c4757105e83a8a3129823d2b39e65d062::geometric_mean_calculations::calc_spot_price(0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::normalized_balance_of<T0, T2>(arg0), 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::normalized_balance_of<T0, T1>(arg0), 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::weight_of<T0, T2>(arg0), 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::weight_of<T0, T1>(arg0))
        } else {
            let v1 = 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::normalized_balances<T0>(arg0);
            let v2 = 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::weights<T0>(arg0);
            0x712579292f80c11a0c9de4ff553d6e5c4757105e83a8a3129823d2b39e65d062::stable_calculations::calc_spot_price(&v1, &v2, 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::type_to_index<T0, T2>(arg0), 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::type_to_index<T0, T1>(arg0), 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::flatness<T0>(arg0))
        }
    }

    public fun calc_swap_exact_in<T0, T1, T2>(arg0: &0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::Pool<T0>, arg1: u64, arg2: u64, arg3: u64) : u64 {
        let v0 = calc_swap_exact_in_direct<T0, T1, T2>(arg0, arg1);
        assert!(v0 > 0, 55);
        assert_slippage_lower_bound((0x73baa782c55003b3a359dec04b189312565d18e7309d4a51f5f112f891e3b2ab::fixed::div_down_128((v0 as u128), (arg2 as u128)) as u64), arg3);
        v0
    }

    public fun calc_swap_exact_in_direct<T0, T1, T2>(arg0: &0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::Pool<T0>, arg1: u64) : u64 {
        let v0 = if (0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::flatness<T0>(arg0) == 0) {
            0x712579292f80c11a0c9de4ff553d6e5c4757105e83a8a3129823d2b39e65d062::geometric_mean_calculations::calc_out_given_in_direct(0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::normalized_balance_of<T0, T1>(arg0), 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::normalized_balance_of<T0, T2>(arg0), 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::weight_of<T0, T1>(arg0), 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::weight_of<T0, T2>(arg0), 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::fees_swap_in_for<T0, T1>(arg0), 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::fees_swap_out_for<T0, T2>(arg0), 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::normalize_amount<T0, T1>(arg0, arg1))
        } else {
            let v1 = 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::normalized_balances<T0>(arg0);
            let v2 = 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::weights<T0>(arg0);
            0x712579292f80c11a0c9de4ff553d6e5c4757105e83a8a3129823d2b39e65d062::stable_calculations::calc_out_given_in_direct(&v1, &v2, 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::fees_swap_in_for<T0, T1>(arg0), 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::fees_swap_out_for<T0, T2>(arg0), 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::type_to_index<T0, T1>(arg0), 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::type_to_index<T0, T2>(arg0), 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::normalize_amount<T0, T1>(arg0, arg1), 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::flatness<T0>(arg0))
        };
        0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::unnormalize_amount<T0, T2>(arg0, v0)
    }

    public fun calc_swap_exact_out<T0, T1, T2>(arg0: &0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::Pool<T0>, arg1: u64, arg2: u64, arg3: u64) : u64 {
        let v0 = calc_swap_exact_out_direct<T0, T1, T2>(arg0, arg2);
        assert_slippage_upper_bound((0x73baa782c55003b3a359dec04b189312565d18e7309d4a51f5f112f891e3b2ab::fixed::div_down_128((v0 as u128), (arg1 as u128)) as u64), arg3);
        v0
    }

    public fun calc_swap_exact_out_direct<T0, T1, T2>(arg0: &0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::Pool<T0>, arg1: u64) : u64 {
        let v0 = if (0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::flatness<T0>(arg0) == 0) {
            0x712579292f80c11a0c9de4ff553d6e5c4757105e83a8a3129823d2b39e65d062::geometric_mean_calculations::calc_in_given_out_direct(0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::normalized_balance_of<T0, T1>(arg0), 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::normalized_balance_of<T0, T2>(arg0), 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::weight_of<T0, T1>(arg0), 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::weight_of<T0, T2>(arg0), 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::fees_swap_in_for<T0, T1>(arg0), 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::fees_swap_out_for<T0, T2>(arg0), 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::normalize_amount<T0, T2>(arg0, arg1))
        } else {
            let v1 = 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::normalized_balances<T0>(arg0);
            let v2 = 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::weights<T0>(arg0);
            0x712579292f80c11a0c9de4ff553d6e5c4757105e83a8a3129823d2b39e65d062::stable_calculations::calc_in_given_out_direct(&v1, &v2, 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::type_to_index<T0, T1>(arg0), 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::type_to_index<T0, T2>(arg0), 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::fees_swap_in_for<T0, T1>(arg0), 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::fees_swap_out_for<T0, T2>(arg0), 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::normalize_amount<T0, T2>(arg0, arg1), 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::flatness<T0>(arg0))
        };
        let v3 = 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::unnormalize_amount_up<T0, T1>(arg0, v0);
        assert!(v3 > 0, 54);
        v3
    }

    public fun calc_withdraw_exact_lp<T0>(arg0: &0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::Pool<T0>, arg1: &vector<0x1::ascii::String>, arg2: u64, arg3: &vector<u64>) : vector<u64> {
        let v0 = (calc_lp_ratio_after_burning_lp_coin(0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::lp_supply_value<T0>(arg0), arg2) as u128);
        assert!(v0 > 0, 57);
        let v1 = reorder_and_zero_out_empty_coins<T0>(arg0, arg1, arg3);
        let v2 = 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::normalize_amounts<T0>(arg0, &v1);
        let v3 = if (0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::flatness<T0>(arg0) == 0) {
            let v4 = 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::normalized_balances<T0>(arg0);
            let v5 = 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::weights<T0>(arg0);
            let v6 = 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::fees_swap_in<T0>(arg0);
            let v7 = 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::fees_swap_out<T0>(arg0);
            0x712579292f80c11a0c9de4ff553d6e5c4757105e83a8a3129823d2b39e65d062::geometric_mean_calculations::calc_withdraw_flp_amounts_out(&v4, &v5, &v6, &v7, &v2, v0)
        } else {
            let v8 = 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::normalized_balances<T0>(arg0);
            let v9 = 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::weights<T0>(arg0);
            let v10 = 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::fees_swap_in<T0>(arg0);
            let v11 = 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::fees_swap_out<T0>(arg0);
            0x712579292f80c11a0c9de4ff553d6e5c4757105e83a8a3129823d2b39e65d062::stable_calculations::calc_withdraw_flp_amounts_out(&v8, &v9, &v10, &v11, &v2, v0, 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::flatness<T0>(arg0))
        };
        0x73baa782c55003b3a359dec04b189312565d18e7309d4a51f5f112f891e3b2ab::vector::scale_mut_vector_128_64(&mut v2, v3);
        let v12 = 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::unnormalize_amounts<T0>(arg0, &v2);
        reorder_by_order_of_calling_function<T0>(arg0, arg1, &v12)
    }

    public fun reorder_and_zero_out_empty_coins<T0>(arg0: &0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::Pool<T0>, arg1: &vector<0x1::ascii::String>, arg2: &vector<u64>) : vector<u64> {
        let v0 = 0x73baa782c55003b3a359dec04b189312565d18e7309d4a51f5f112f891e3b2ab::vector::empty_vector(0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::size<T0>(arg0));
        let v1 = 0;
        while (v1 < 0x1::vector::length<0x1::ascii::String>(arg1)) {
            *0x1::vector::borrow_mut<u64>(&mut v0, 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::type_name_to_index<T0>(arg0, *0x1::vector::borrow<0x1::ascii::String>(arg1, v1))) = *0x1::vector::borrow<u64>(arg2, v1);
            v1 = v1 + 1;
        };
        v0
    }

    public fun reorder_by_order_of_calling_function<T0>(arg0: &0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::Pool<T0>, arg1: &vector<0x1::ascii::String>, arg2: &vector<u64>) : vector<u64> {
        let v0 = 0x73baa782c55003b3a359dec04b189312565d18e7309d4a51f5f112f891e3b2ab::vector::empty_vector(0x1::vector::length<0x1::ascii::String>(arg1));
        let v1 = 0;
        while (v1 < 0x1::vector::length<0x1::ascii::String>(arg1)) {
            *0x1::vector::borrow_mut<u64>(&mut v0, v1) = *0x1::vector::borrow<u64>(arg2, 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::type_name_to_index<T0>(arg0, *0x1::vector::borrow<0x1::ascii::String>(arg1, v1)));
            v1 = v1 + 1;
        };
        v0
    }

    // decompiled from Move bytecode v7
}

