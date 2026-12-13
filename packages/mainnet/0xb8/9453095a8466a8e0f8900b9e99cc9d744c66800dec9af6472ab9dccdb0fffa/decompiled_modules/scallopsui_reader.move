module 0xb89453095a8466a8e0f8900b9e99cc9d744c66800dec9af6472ab9dccdb0fffa::scallopsui_reader {
    fun accrue(arg0: u64, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: u64) : (u128, u128, u128, bool) {
        let v0 = (arg6 as u256) + (arg6 as u256) * ((arg8 - arg7) as u256) * (arg4 as u256) / (4294967296 as u256) / (arg5 as u256);
        if (v0 > (18446744073709551615 as u256)) {
            return (0, 0, 0, false)
        };
        let v1 = (arg1 as u256) * (v0 * (4294967296 as u256) / (arg6 as u256) - (4294967296 as u256)) / (4294967296 as u256);
        let v2 = (arg1 as u256) + v1;
        let v3 = (arg2 as u256) + v1 * (arg9 as u256) / (4294967296 as u256);
        let v4 = if (v2 > (18446744073709551615 as u256)) {
            true
        } else if (v3 > (18446744073709551615 as u256)) {
            true
        } else if ((arg0 as u256) + v2 > (18446744073709551615 as u256)) {
            true
        } else {
            v3 > (arg0 as u256) + v2
        };
        if (v4) {
            return (0, 0, 0, false)
        };
        let v5 = (((arg0 as u256) + v2 - v3) as u128);
        let v6 = if (arg3 == 0) {
            1000000000000000000
        } else {
            v5 * 1000000000000000000 / (arg3 as u128)
        };
        (v6, (v3 as u128), v5, v6 > 0)
    }

    public fun current<T0>(arg0: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg1: &0x80ca577876dec91ae6d22090e56c39bc60dce9086ab0729930c6900bc4162b4c::s_coin_converter::SCoinTreasury<T0, 0x2::sui::SUI>, arg2: &0x2::clock::Clock, arg3: bool) : (u128, u128, u64, bool) {
        let v0 = 0x1::type_name::get<0x2::sui::SUI>();
        if (arg3 && !0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::is_base_asset_active(arg0, v0)) {
            return (0, 1, 0, false)
        };
        let (v1, v2, v3, v4) = 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::reserve::balance_sheet(0x779b5c547976899f5474f3a5bc0db36ddf4697ad7e5a901db0415c2281d28162::wit_table::borrow<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::reserve::BalanceSheets, 0x1::type_name::TypeName, 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::reserve::BalanceSheet>(0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::reserve::balance_sheets(0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::vault(arg0)), v0));
        let v5 = 0x779b5c547976899f5474f3a5bc0db36ddf4697ad7e5a901db0415c2281d28162::wit_table::borrow<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::borrow_dynamics::BorrowDynamics, 0x1::type_name::TypeName, 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::borrow_dynamics::BorrowDynamic>(0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::borrow_dynamics(arg0), v0);
        let (v6, v7, v8, v9) = accrue(v1, v2, v3, v4, 0x1::fixed_point32::get_raw_value(0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::borrow_dynamics::interest_rate(v5)), 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::borrow_dynamics::interest_rate_scale(v5), 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::borrow_dynamics::borrow_index(v5), 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::borrow_dynamics::last_updated(v5), 0x2::clock::timestamp_ms(arg2) / 1000, 0x1::fixed_point32::get_raw_value(0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::interest_model::revenue_factor(0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::interest_model(arg0, v0))));
        if (!v9) {
            return (0, 1, 0, false)
        };
        let v10 = 0x1::bcs::to_bytes<0x80ca577876dec91ae6d22090e56c39bc60dce9086ab0729930c6900bc4162b4c::s_coin_converter::SCoinTreasury<T0, 0x2::sui::SUI>>(arg1);
        let v11 = if (arg3) {
            let v12 = 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market_dynamic_keys::supply_limit_key(v0);
            if (!0x2::dynamic_field::exists_<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market_dynamic_keys::SupplyLimitKey>(0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::uid(arg0), v12)) {
                return (0, 1, 0, false)
            };
            let v13 = *0x2::dynamic_field::borrow<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market_dynamic_keys::SupplyLimitKey, u64>(0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::uid(arg0), v12);
            if ((v13 as u128) <= v8) {
                return (1000000000000000000, v6, 0, false)
            };
            (0x1::u128::min(0x1::u128::min(0x1::u128::min((v13 as u128) - v8, 18446744073709551615 - (v1 as u128)), (0x1::u256::min((0x1::u128::min(0x1::u128::min(18446744073709551615 - (v4 as u128), 18446744073709551615 - (0x80ca577876dec91ae6d22090e56c39bc60dce9086ab0729930c6900bc4162b4c::s_coin_converter::total_supply<T0, 0x2::sui::SUI>(arg1) as u128)), 18446744073709551615 - (u64_at(&v10, 40) as u128)) as u256) * (v6 as u256) / (1000000000000000000 as u256), (18446744073709551615 as u256)) as u128)), 18446744073709551615) as u64)
        } else {
            if ((v1 as u128) < v7) {
                return (v6, 1000000000000000000, 0, false)
            };
            (0x1::u128::min(0x1::u128::min(0x1::u128::min(((v1 as u128) - v7) * 1000000000000000000 / v6, (v4 as u128)), (0x80ca577876dec91ae6d22090e56c39bc60dce9086ab0729930c6900bc4162b4c::s_coin_converter::total_supply<T0, 0x2::sui::SUI>(arg1) as u128)), (u64_at(&v10, 40) as u128)) as u64)
        };
        let (v14, v15, v16) = if (arg3) {
            (1000000000000000000, v6, v11 > 0)
        } else {
            (v6, 1000000000000000000, v11 > 0)
        };
        (v14, v15, v11, v16)
    }

    public fun current_unless_selected<T0>(arg0: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg1: &0x80ca577876dec91ae6d22090e56c39bc60dce9086ab0729930c6900bc4162b4c::s_coin_converter::SCoinTreasury<T0, 0x2::sui::SUI>, arg2: &0x2::clock::Clock, arg3: bool, arg4: &vector<bool>) : (u128, u128, u64, bool) {
        let v0 = true;
        if (0x1::vector::contains<bool>(arg4, &v0)) {
            return (1, 1, 1, false)
        };
        current<T0>(arg0, arg1, arg2, arg3)
    }

    fun u64_at(arg0: &vector<u8>, arg1: u64) : u64 {
        let v0 = 0;
        let v1 = 0;
        while (v1 < 8) {
            v0 = v0 | (*0x1::vector::borrow<u8>(arg0, arg1 + v1) as u64) << ((v1 * 8) as u8);
            v1 = v1 + 1;
        };
        v0
    }

    // decompiled from Move bytecode v7
}

