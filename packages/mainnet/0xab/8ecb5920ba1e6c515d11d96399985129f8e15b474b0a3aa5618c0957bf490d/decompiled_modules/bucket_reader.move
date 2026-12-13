module 0xab8ecb5920ba1e6c515d11d96399985129f8e15b474b0a3aa5618c0957bf490d::bucket_reader {
    public fun current<T0>(arg0: &0xc2ae6693383e4a81285136effc8190c7baaf0e75aafa36d1c69cd2170cfc3803::pool::Pool<T0>, arg1: &0xe14726c336e81b32328e92afc37345d159f5b550b09fa92bd43640cfdd0a0cfd::usdb::Treasury, arg2: &0xf2ab9aa60c5e879675351a1a89f47131de9dea7cc927327dd0e7282e295c7f5e::result::PriceResult<T0>, arg3: bool) : (u8, u8, u64, u64, bool, bool) {
        let v0 = 0xc2ae6693383e4a81285136effc8190c7baaf0e75aafa36d1c69cd2170cfc3803::pool::decimal<T0>(arg0);
        let v1 = 0x665188033384920a5bb5dcfb2ef21f54b4568d08b431718b97e02e5c184b92cc::float::to_scaled_val(0xf2ab9aa60c5e879675351a1a89f47131de9dea7cc927327dd0e7282e295c7f5e::result::aggregated_price<T0>(arg2));
        let v2 = v1 > 0 && (v1 >= 1000000000 && v1 - 1000000000 <= 0x665188033384920a5bb5dcfb2ef21f54b4568d08b431718b97e02e5c184b92cc::float::to_scaled_val(0xc2ae6693383e4a81285136effc8190c7baaf0e75aafa36d1c69cd2170cfc3803::pool::price_tolerance<T0>(arg0)) || 1000000000 - v1 <= 0x665188033384920a5bb5dcfb2ef21f54b4568d08b431718b97e02e5c184b92cc::float::to_scaled_val(0xc2ae6693383e4a81285136effc8190c7baaf0e75aafa36d1c69cd2170cfc3803::pool::price_tolerance<T0>(arg0)));
        let v3 = 0x1::type_name::get<0xc2ae6693383e4a81285136effc8190c7baaf0e75aafa36d1c69cd2170cfc3803::witness::BucketV2PSM>();
        let v4 = 0xe14726c336e81b32328e92afc37345d159f5b550b09fa92bd43640cfdd0a0cfd::usdb::module_config_map(arg1);
        let v5 = 0x2::vec_map::get_idx_opt<0x1::type_name::TypeName, 0xe14726c336e81b32328e92afc37345d159f5b550b09fa92bd43640cfdd0a0cfd::usdb::ModuleConfig>(v4, &v3);
        if (0x1::option::is_none<u64>(&v5)) {
            return (0, 0, 0, 0, false, false)
        };
        let (_, v7) = 0x2::vec_map::get_entry_by_idx<0x1::type_name::TypeName, 0xe14726c336e81b32328e92afc37345d159f5b550b09fa92bd43640cfdd0a0cfd::usdb::ModuleConfig>(v4, 0x1::option::destroy_some<u64>(v5));
        let v8 = 2;
        if (!0x2::vec_set::contains<u16>(0xe14726c336e81b32328e92afc37345d159f5b550b09fa92bd43640cfdd0a0cfd::usdb::valid_versions(v7), &v8)) {
            return (0, 0, 0, 0, false, false)
        };
        let v9 = 0xe14726c336e81b32328e92afc37345d159f5b550b09fa92bd43640cfdd0a0cfd::usdb::limited_supply(v7);
        let v10 = 0xe14726c336e81b32328e92afc37345d159f5b550b09fa92bd43640cfdd0a0cfd::limited_supply::supply(v9);
        let v11 = 0xe14726c336e81b32328e92afc37345d159f5b550b09fa92bd43640cfdd0a0cfd::limited_supply::limit(v9);
        if (v10 > v11) {
            return (0, 0, 0, 0, false, false)
        };
        let v12 = if (arg3) {
            0xc2ae6693383e4a81285136effc8190c7baaf0e75aafa36d1c69cd2170cfc3803::pool::swap_in_fee_rate<T0>(arg0, 0x1::option::none<address>())
        } else {
            0xc2ae6693383e4a81285136effc8190c7baaf0e75aafa36d1c69cd2170cfc3803::pool::swap_out_fee_rate<T0>(arg0, 0x1::option::none<address>())
        };
        let v13 = 0x665188033384920a5bb5dcfb2ef21f54b4568d08b431718b97e02e5c184b92cc::float::to_scaled_val(v12);
        let v14 = if (arg3) {
            source_capacity(v11 - v10, 6, v0)
        } else {
            let v15 = 0xc2ae6693383e4a81285136effc8190c7baaf0e75aafa36d1c69cd2170cfc3803::pool::usdb_supply<T0>(arg0);
            let v16 = source_capacity(0xc2ae6693383e4a81285136effc8190c7baaf0e75aafa36d1c69cd2170cfc3803::pool::balance<T0>(arg0), v0, 6);
            let v17 = if (v15 < v10) {
                v15
            } else {
                v10
            };
            if (v17 < v16) {
                v17
            } else {
                v16
            }
        };
        let v18 = if (arg3) {
            v0
        } else {
            6
        };
        let v19 = if (arg3) {
            6
        } else {
            v0
        };
        let v20 = if (v13 <= 1000000000) {
            (v13 as u64)
        } else {
            0
        };
        (v18, v19, v20, v14, v13 <= 1000000000, v2)
    }

    public fun current_unless_selected<T0>(arg0: &0xc2ae6693383e4a81285136effc8190c7baaf0e75aafa36d1c69cd2170cfc3803::pool::Pool<T0>, arg1: &0xe14726c336e81b32328e92afc37345d159f5b550b09fa92bd43640cfdd0a0cfd::usdb::Treasury, arg2: &0xf2ab9aa60c5e879675351a1a89f47131de9dea7cc927327dd0e7282e295c7f5e::result::PriceResult<T0>, arg3: bool, arg4: &vector<bool>) : (u8, u8, u64, u64, bool, bool) {
        let v0 = true;
        if (0x1::vector::contains<bool>(arg4, &v0)) {
            return (1, 1, 1, 1, false, false)
        };
        current<T0>(arg0, arg1, arg2, arg3)
    }

    public fun current_with_oracles<T0>(arg0: &0xc2ae6693383e4a81285136effc8190c7baaf0e75aafa36d1c69cd2170cfc3803::pool::Pool<T0>, arg1: &0xe14726c336e81b32328e92afc37345d159f5b550b09fa92bd43640cfdd0a0cfd::usdb::Treasury, arg2: &0xf2ab9aa60c5e879675351a1a89f47131de9dea7cc927327dd0e7282e295c7f5e::aggregator::PriceAggregator<T0>, arg3: &0x6ee87742e673749a97f5fbe576b92d8dd294a482307d3a3fb2c6f73a56b906a0::pyth_rule::Config, arg4: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::state::State, arg5: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg6: &0x50a859ff33f5d82bc131f21b8a544a1e48cd61c88652f65c5ce7c6a6b091f98::supra_rule::Config, arg7: &0x5d8fbbf6f908a4af8c6d072669a462d53e03eb3c1d863bd0359dc818c69ea706::SupraSValueFeed::OracleHolder, arg8: &0x2::clock::Clock, arg9: bool) : (u8, u8, u64, u64, bool, bool) {
        let v0 = 0xf2ab9aa60c5e879675351a1a89f47131de9dea7cc927327dd0e7282e295c7f5e::collector::new<T0>();
        0x6ee87742e673749a97f5fbe576b92d8dd294a482307d3a3fb2c6f73a56b906a0::pyth_rule::feed<T0>(&mut v0, arg3, arg8, arg4, arg5);
        0x50a859ff33f5d82bc131f21b8a544a1e48cd61c88652f65c5ce7c6a6b091f98::supra_rule::feed<T0>(&mut v0, arg6, arg8, arg7);
        let v1 = 0xf2ab9aa60c5e879675351a1a89f47131de9dea7cc927327dd0e7282e295c7f5e::aggregator::aggregate<T0>(arg2, v0);
        current<T0>(arg0, arg1, &v1, arg9)
    }

    public fun current_with_oracles_unless_selected<T0>(arg0: &0xc2ae6693383e4a81285136effc8190c7baaf0e75aafa36d1c69cd2170cfc3803::pool::Pool<T0>, arg1: &0xe14726c336e81b32328e92afc37345d159f5b550b09fa92bd43640cfdd0a0cfd::usdb::Treasury, arg2: &0xf2ab9aa60c5e879675351a1a89f47131de9dea7cc927327dd0e7282e295c7f5e::aggregator::PriceAggregator<T0>, arg3: &0x6ee87742e673749a97f5fbe576b92d8dd294a482307d3a3fb2c6f73a56b906a0::pyth_rule::Config, arg4: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::state::State, arg5: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg6: &0x50a859ff33f5d82bc131f21b8a544a1e48cd61c88652f65c5ce7c6a6b091f98::supra_rule::Config, arg7: &0x5d8fbbf6f908a4af8c6d072669a462d53e03eb3c1d863bd0359dc818c69ea706::SupraSValueFeed::OracleHolder, arg8: &0x2::clock::Clock, arg9: bool, arg10: &vector<bool>) : (u8, u8, u64, u64, bool, bool) {
        let v0 = true;
        if (0x1::vector::contains<bool>(arg10, &v0)) {
            return (0, 0, 0, 0, false, false)
        };
        current_with_oracles<T0>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9)
    }

    fun source_capacity(arg0: u64, arg1: u8, arg2: u8) : u64 {
        if (arg2 == arg1) {
            return arg0
        };
        let v0 = 1;
        let v1 = 0;
        let v2 = if (arg2 > arg1) {
            arg2 - arg1
        } else {
            arg1 - arg2
        };
        while (v1 < v2) {
            v0 = v0 * 10;
            v1 = v1 + 1;
        };
        let v3 = if (arg2 > arg1) {
            ((arg0 as u128) + 1) * v0 - 1
        } else {
            (arg0 as u128) / v0
        };
        if (v3 > 18446744073709551615) {
            18446744073709551615
        } else {
            (v3 as u64)
        }
    }

    // decompiled from Move bytecode v7
}

