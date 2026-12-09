module 0x8611a78c5995b6e50c285d9b3ead15516d32737e01a4e28aff4dafd49f586583::mvault_gate {
    public fun cetus_tick_spacing() : u32 {
        0x8611a78c5995b6e50c285d9b3ead15516d32737e01a4e28aff4dafd49f586583::curve::cetus_tick_spacing()
    }

    fun check_ready<T0, T1, T2: drop>(arg0: &0x8611a78c5995b6e50c285d9b3ead15516d32737e01a4e28aff4dafd49f586583::qcurve::QCurve<T0, T1>, arg1: &0x8611a78c5995b6e50c285d9b3ead15516d32737e01a4e28aff4dafd49f586583::config::Config) {
        0x8611a78c5995b6e50c285d9b3ead15516d32737e01a4e28aff4dafd49f586583::config::assert_multichain_vault<T2>(arg1);
        assert!(0x8611a78c5995b6e50c285d9b3ead15516d32737e01a4e28aff4dafd49f586583::qcurve::is_multichain<T0, T1>(arg0), 1600);
        assert!(0x8611a78c5995b6e50c285d9b3ead15516d32737e01a4e28aff4dafd49f586583::qcurve::is_ready_to_graduate<T0, T1>(arg0), 1601);
    }

    public fun deposit_fees<T0, T1, T2: drop>(arg0: T2, arg1: &mut 0x8611a78c5995b6e50c285d9b3ead15516d32737e01a4e28aff4dafd49f586583::qcurve::QCurve<T0, T1>, arg2: &0x8611a78c5995b6e50c285d9b3ead15516d32737e01a4e28aff4dafd49f586583::config::Config, arg3: &mut 0x8611a78c5995b6e50c285d9b3ead15516d32737e01a4e28aff4dafd49f586583::config::Treasury, arg4: 0x2::balance::Balance<T1>, arg5: 0x2::balance::Balance<T1>) {
        0x8611a78c5995b6e50c285d9b3ead15516d32737e01a4e28aff4dafd49f586583::config::assert_multichain_vault<T2>(arg2);
        assert!(0x8611a78c5995b6e50c285d9b3ead15516d32737e01a4e28aff4dafd49f586583::qcurve::is_multichain<T0, T1>(arg1), 1600);
        0x8611a78c5995b6e50c285d9b3ead15516d32737e01a4e28aff4dafd49f586583::config::deposit_quote_platform<T1>(arg3, arg5);
        0x8611a78c5995b6e50c285d9b3ead15516d32737e01a4e28aff4dafd49f586583::qcurve::add_creator_fee<T0, T1>(arg1, arg4);
    }

    public fun deposit_platform_sui<T0: drop>(arg0: T0, arg1: &0x8611a78c5995b6e50c285d9b3ead15516d32737e01a4e28aff4dafd49f586583::config::Config, arg2: &mut 0x8611a78c5995b6e50c285d9b3ead15516d32737e01a4e28aff4dafd49f586583::config::Treasury, arg3: 0x2::balance::Balance<0x2::sui::SUI>) {
        0x8611a78c5995b6e50c285d9b3ead15516d32737e01a4e28aff4dafd49f586583::config::assert_multichain_vault<T0>(arg1);
        0x8611a78c5995b6e50c285d9b3ead15516d32737e01a4e28aff4dafd49f586583::config::deposit_platform(arg2, arg3);
    }

    public fun finish_graduation<T0, T1, T2: drop>(arg0: T2, arg1: &mut 0x8611a78c5995b6e50c285d9b3ead15516d32737e01a4e28aff4dafd49f586583::qcurve::QCurve<T0, T1>, arg2: &0x8611a78c5995b6e50c285d9b3ead15516d32737e01a4e28aff4dafd49f586583::config::Config, arg3: &mut 0x8611a78c5995b6e50c285d9b3ead15516d32737e01a4e28aff4dafd49f586583::config::Treasury, arg4: &mut 0x2::coin_registry::Currency<T0>, arg5: 0x2::balance::Balance<T0>, arg6: 0x2::balance::Balance<T1>) {
        check_ready<T0, T1, T2>(arg1, arg2);
        0x8611a78c5995b6e50c285d9b3ead15516d32737e01a4e28aff4dafd49f586583::qcurve::burn_balance<T0, T1>(arg1, arg5);
        0x8611a78c5995b6e50c285d9b3ead15516d32737e01a4e28aff4dafd49f586583::config::deposit_quote_season<T1>(arg3, arg6);
        0x2::coin_registry::make_supply_burn_only<T0>(arg4, 0x8611a78c5995b6e50c285d9b3ead15516d32737e01a4e28aff4dafd49f586583::qcurve::take_treasury_cap<T0, T1>(arg1));
        let v0 = 0x8611a78c5995b6e50c285d9b3ead15516d32737e01a4e28aff4dafd49f586583::qcurve::take_metadata_cap<T0, T1>(arg1);
        if (0x1::option::is_some<0x2::coin_registry::MetadataCap<T0>>(&v0)) {
            0x2::coin_registry::delete_metadata_cap<T0>(arg4, 0x1::option::destroy_some<0x2::coin_registry::MetadataCap<T0>>(v0));
        } else {
            0x1::option::destroy_none<0x2::coin_registry::MetadataCap<T0>>(v0);
        };
        0x8611a78c5995b6e50c285d9b3ead15516d32737e01a4e28aff4dafd49f586583::qcurve::mark_graduated<T0, T1>(arg1);
    }

    public fun launch<T0, T1, T2: drop>(arg0: T2, arg1: &0x8611a78c5995b6e50c285d9b3ead15516d32737e01a4e28aff4dafd49f586583::config::Config, arg2: &mut 0x8611a78c5995b6e50c285d9b3ead15516d32737e01a4e28aff4dafd49f586583::config::Treasury, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg4: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::factory::Pools, arg5: 0x2::coin::TreasuryCap<T0>, arg6: 0x2::coin_registry::MetadataCap<T0>, arg7: &0x2::coin_registry::Currency<T0>, arg8: 0x2::coin::Coin<T1>, arg9: u64, arg10: u64, arg11: u64, arg12: vector<u8>, arg13: u64, arg14: u64, arg15: u64, arg16: u64, arg17: 0x1::string::String, arg18: 0x1::string::String, arg19: 0x1::string::String, arg20: u64, arg21: vector<u32>, arg22: vector<u64>, arg23: &0x2::random::Random, arg24: &0x2::clock::Clock, arg25: &mut 0x2::tx_context::TxContext) {
        0x8611a78c5995b6e50c285d9b3ead15516d32737e01a4e28aff4dafd49f586583::config::assert_multichain_vault<T2>(arg1);
        0x8611a78c5995b6e50c285d9b3ead15516d32737e01a4e28aff4dafd49f586583::config::assert_multichain_version(arg1);
        0x8611a78c5995b6e50c285d9b3ead15516d32737e01a4e28aff4dafd49f586583::qcurve::launch_multichain<T0, T1>(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13, arg14, arg15, arg16, arg17, arg18, arg19, arg20, arg21, arg22, arg23, arg24, arg25);
    }

    public fun pool_creation_cap<T0, T1, T2: drop>(arg0: T2, arg1: &0x8611a78c5995b6e50c285d9b3ead15516d32737e01a4e28aff4dafd49f586583::qcurve::QCurve<T0, T1>, arg2: &0x8611a78c5995b6e50c285d9b3ead15516d32737e01a4e28aff4dafd49f586583::config::Config) : &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::factory::PoolCreationCap {
        check_ready<T0, T1, T2>(arg1, arg2);
        0x8611a78c5995b6e50c285d9b3ead15516d32737e01a4e28aff4dafd49f586583::qcurve::pool_creation_cap<T0, T1>(arg1)
    }

    public fun settle_graduation<T0, T1, T2: drop>(arg0: T2, arg1: &mut 0x8611a78c5995b6e50c285d9b3ead15516d32737e01a4e28aff4dafd49f586583::qcurve::QCurve<T0, T1>, arg2: &0x8611a78c5995b6e50c285d9b3ead15516d32737e01a4e28aff4dafd49f586583::config::Config, arg3: &mut 0x8611a78c5995b6e50c285d9b3ead15516d32737e01a4e28aff4dafd49f586583::config::Treasury, arg4: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T0>, u64, u64, u64, u64) {
        check_ready<T0, T1, T2>(arg1, arg2);
        let (v0, v1, v2, v3, v4, v5) = 0x8611a78c5995b6e50c285d9b3ead15516d32737e01a4e28aff4dafd49f586583::qcurve::settle_graduation<T0, T1>(arg1, arg3, 50);
        let v6 = v2;
        let v7 = 0x2::balance::value<T1>(&v6);
        if (v7 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(0x2::coin::from_balance<T1>(v6, arg4), 0x2::tx_context::sender(arg4));
        } else {
            0x2::balance::destroy_zero<T1>(v6);
        };
        (v0, v1, v3, v4, v5, v7)
    }

    // decompiled from Move bytecode v7
}

