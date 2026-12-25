module 0x1bf67608799fde65491147db8ec07fc93f3503c6266fb72c637f6fe9fd7f56bd::config {
    struct OpsWalletKey has copy, drop, store {
        dummy_field: bool,
    }

    struct SettlementRules has drop, store {
        drop_t2_bps: u64,
        drop_t3_bps: u64,
        sell_t3_bps: u64,
        sell_reward_share_bps: u64,
        vault_full_withdraw_bps: u64,
        claim_v1_bps: u64,
        claim_mcap_bps: u64,
        claim_reverse_bps: u64,
    }

    struct EconomicConfig has key {
        id: 0x2::object::UID,
        vault_share_bps: u64,
        pool_share_bps: u64,
        ops_share_bps: u64,
        daily_release_bps: u64,
        daily_ops_bps: u64,
        daily_static_bps: u64,
        daily_dynamic_bps: u64,
        static_on_pool_bps: u64,
        direct_static_bps: u64,
        newbie_hash_bps: u64,
        newbie_days: u64,
        exit_x100: u64,
        v1_area_usd: u64,
        v2_area_usd: u64,
        v3_area_usd: u64,
        v4_area_usd: u64,
        v5_area_usd: u64,
        v1_share_bps: u64,
        v2_share_bps: u64,
        v3_share_bps: u64,
        v4_share_bps: u64,
        v5_share_bps: u64,
        buy_burn_bps: u64,
        buy_reward_bps: u64,
        buy_vault_bps: u64,
        max_sell_bps: u64,
        drop_t1_bps: u64,
        sell_t1_bps: u64,
        sell_t2_bps: u64,
        settlement: SettlementRules,
    }

    public fun claim_rules(arg0: &EconomicConfig) : (u64, u64, u64, u64) {
        (arg0.settlement.vault_full_withdraw_bps, arg0.settlement.claim_v1_bps, arg0.settlement.claim_mcap_bps, arg0.settlement.claim_reverse_bps)
    }

    public fun daily_release(arg0: &EconomicConfig) : (u64, u64, u64, u64) {
        (arg0.daily_release_bps, arg0.daily_ops_bps, arg0.daily_static_bps, arg0.daily_dynamic_bps)
    }

    public fun exit_x100(arg0: &EconomicConfig) : u64 {
        arg0.exit_x100
    }

    public fun fund_alloc(arg0: &EconomicConfig) : (u64, u64, u64) {
        (arg0.vault_share_bps, arg0.pool_share_bps, arg0.ops_share_bps)
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = SettlementRules{
            drop_t2_bps             : 2000,
            drop_t3_bps             : 3000,
            sell_t3_bps             : 2000,
            sell_reward_share_bps   : 5000,
            vault_full_withdraw_bps : 5000,
            claim_v1_bps            : 300,
            claim_mcap_bps          : 300,
            claim_reverse_bps       : 400,
        };
        let v1 = EconomicConfig{
            id                 : 0x2::object::new(arg0),
            vault_share_bps    : 5000,
            pool_share_bps     : 4500,
            ops_share_bps      : 500,
            daily_release_bps  : 442,
            daily_ops_bps      : 100,
            daily_static_bps   : 160,
            daily_dynamic_bps  : 182,
            static_on_pool_bps : 150,
            direct_static_bps  : 2000,
            newbie_hash_bps    : 10,
            newbie_days        : 10,
            exit_x100          : 230,
            v1_area_usd        : 3000,
            v2_area_usd        : 10000,
            v3_area_usd        : 50000,
            v4_area_usd        : 300000,
            v5_area_usd        : 2000000,
            v1_share_bps       : 4500,
            v2_share_bps       : 2500,
            v3_share_bps       : 1500,
            v4_share_bps       : 1000,
            v5_share_bps       : 500,
            buy_burn_bps       : 50,
            buy_reward_bps     : 100,
            buy_vault_bps      : 200,
            max_sell_bps       : 9900,
            drop_t1_bps        : 1000,
            sell_t1_bps        : 1000,
            sell_t2_bps        : 1500,
            settlement         : v0,
        };
        let v2 = OpsWalletKey{dummy_field: false};
        0x2::dynamic_field::add<OpsWalletKey, address>(&mut v1.id, v2, @0x87280a348a70ed1c9fa04a1a87af28ad0b60a726087ee50b032a8c55015704ad);
        0x2::transfer::share_object<EconomicConfig>(v1);
    }

    public fun levels(arg0: &EconomicConfig) : (u64, u64, u64, u64, u64, u64, u64, u64, u64, u64) {
        (arg0.v1_area_usd, arg0.v2_area_usd, arg0.v3_area_usd, arg0.v4_area_usd, arg0.v5_area_usd, arg0.v1_share_bps, arg0.v2_share_bps, arg0.v3_share_bps, arg0.v4_share_bps, arg0.v5_share_bps)
    }

    public fun ops_wallet(arg0: &EconomicConfig) : address {
        let v0 = OpsWalletKey{dummy_field: false};
        assert!(0x2::dynamic_field::exists<OpsWalletKey>(&arg0.id, v0), 3);
        *0x2::dynamic_field::borrow<OpsWalletKey, address>(&arg0.id, v0)
    }

    public fun rewards(arg0: &EconomicConfig) : (u64, u64, u64, u64) {
        (arg0.static_on_pool_bps, arg0.direct_static_bps, arg0.newbie_hash_bps, arg0.newbie_days)
    }

    public fun sell_reward_share_bps(arg0: &EconomicConfig) : u64 {
        arg0.settlement.sell_reward_share_bps
    }

    public fun set_ops_wallet(arg0: &0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::AdminCap, arg1: &mut EconomicConfig, arg2: address) {
        assert!(arg2 != @0x0, 3);
        let v0 = OpsWalletKey{dummy_field: false};
        if (0x2::dynamic_field::exists<OpsWalletKey>(&arg1.id, v0)) {
            *0x2::dynamic_field::borrow_mut<OpsWalletKey, address>(&mut arg1.id, v0) = arg2;
        } else {
            0x2::dynamic_field::add<OpsWalletKey, address>(&mut arg1.id, v0, arg2);
        };
    }

    public fun set_sell_reward_share_bps(arg0: &0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::AdminCap, arg1: &mut EconomicConfig, arg2: u64) {
        assert!(arg2 <= 10000, 1);
        arg1.settlement.sell_reward_share_bps = arg2;
    }

    public fun swap_rules(arg0: &EconomicConfig) : (u64, u64, u64, u64, u64, u64, u64, u64, u64, u64) {
        (arg0.buy_burn_bps, arg0.buy_reward_bps, arg0.buy_vault_bps, arg0.max_sell_bps, arg0.drop_t1_bps, arg0.sell_t1_bps, arg0.settlement.drop_t2_bps, arg0.sell_t2_bps, arg0.settlement.drop_t3_bps, arg0.settlement.sell_t3_bps)
    }

    public fun update_claim_rules(arg0: &0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::AdminCap, arg1: &mut EconomicConfig, arg2: u64, arg3: u64, arg4: u64, arg5: u64) {
        assert!(arg2 <= 10000, 1);
        assert!(arg3 + arg4 + arg5 <= 10000, 1);
        arg1.settlement.vault_full_withdraw_bps = arg2;
        arg1.settlement.claim_v1_bps = arg3;
        arg1.settlement.claim_mcap_bps = arg4;
        arg1.settlement.claim_reverse_bps = arg5;
    }

    public fun update_levels(arg0: &0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::AdminCap, arg1: &mut EconomicConfig, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: u64, arg10: u64, arg11: u64) {
        let v0 = if (arg2 <= arg3) {
            if (arg3 <= arg4) {
                if (arg4 <= arg5) {
                    arg5 <= arg6
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 2);
        assert!(arg7 + arg8 + arg9 + arg10 + arg11 == 10000, 1);
        arg1.v1_area_usd = arg2;
        arg1.v2_area_usd = arg3;
        arg1.v3_area_usd = arg4;
        arg1.v4_area_usd = arg5;
        arg1.v5_area_usd = arg6;
        arg1.v1_share_bps = arg7;
        arg1.v2_share_bps = arg8;
        arg1.v3_share_bps = arg9;
        arg1.v4_share_bps = arg10;
        arg1.v5_share_bps = arg11;
    }

    public fun update_mining(arg0: &0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::AdminCap, arg1: &mut EconomicConfig, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: u64, arg10: u64, arg11: u64, arg12: u64, arg13: u64) {
        assert!(arg2 + arg3 + arg4 == 10000, 1);
        assert!(arg6 + arg7 + arg8 == arg5, 1);
        assert!(arg5 > 0 && arg5 <= 10000, 1);
        let v0 = if (arg9 <= 10000) {
            if (arg10 <= 10000) {
                arg11 <= 10000
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 1);
        assert!(arg13 > 0, 1);
        arg1.vault_share_bps = arg2;
        arg1.pool_share_bps = arg3;
        arg1.ops_share_bps = arg4;
        arg1.daily_release_bps = arg5;
        arg1.daily_ops_bps = arg6;
        arg1.daily_static_bps = arg7;
        arg1.daily_dynamic_bps = arg8;
        arg1.static_on_pool_bps = arg9;
        arg1.direct_static_bps = arg10;
        arg1.newbie_hash_bps = arg11;
        arg1.newbie_days = arg12;
        arg1.exit_x100 = arg13;
    }

    public fun update_swap(arg0: &0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::AdminCap, arg1: &mut EconomicConfig, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: u64, arg10: u64, arg11: u64) {
        assert!(arg2 + arg3 + arg4 <= 10000, 1);
        assert!(arg5 > 0 && arg5 < 10000, 1);
        assert!(arg6 <= arg8 && arg8 <= arg10, 2);
        let v0 = if (arg7 <= 10000) {
            if (arg9 <= 10000) {
                arg11 <= 10000
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 1);
        arg1.buy_burn_bps = arg2;
        arg1.buy_reward_bps = arg3;
        arg1.buy_vault_bps = arg4;
        arg1.max_sell_bps = arg5;
        arg1.drop_t1_bps = arg6;
        arg1.sell_t1_bps = arg7;
        arg1.settlement.drop_t2_bps = arg8;
        arg1.sell_t2_bps = arg9;
        arg1.settlement.drop_t3_bps = arg10;
        arg1.settlement.sell_t3_bps = arg11;
    }

    // decompiled from Move bytecode v7
}

