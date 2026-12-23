module 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors {
    public fun bad_fee_bps() : u64 {
        3
    }

    public fun bad_fee_param() : u64 {
        102
    }

    public fun bad_oracle_param() : u64 {
        220
    }

    public fun bad_period_ms() : u64 {
        4
    }

    public fun bad_risk_param() : u64 {
        7
    }

    public fun bad_share_amount() : u64 {
        60
    }

    public fun batch_too_large() : u64 {
        136
    }

    public fun boost_nav_shortfall() : u64 {
        314
    }

    public fun bootstrap_too_small() : u64 {
        70
    }

    public fun buy_fee_period_exceeded() : u64 {
        100
    }

    public fun buy_fee_trade_exceeded() : u64 {
        101
    }

    public fun cap_already_in_list() : u64 {
        33
    }

    public fun cap_not_in_allowlist() : u64 {
        32
    }

    public fun cap_revoked() : u64 {
        30
    }

    public fun cap_vault_mismatch() : u64 {
        31
    }

    public fun custody_not_empty() : u64 {
        254
    }

    public fun deepbook_retired() : u64 {
        310
    }

    public fun deposit_too_large() : u64 {
        138
    }

    public fun dex_not_allowed() : u64 {
        6
    }

    public fun direct_deposit_disabled() : u64 {
        67
    }

    public fun drip_exists() : u64 {
        74
    }

    public fun drip_missing() : u64 {
        73
    }

    public fun drip_stale() : u64 {
        72
    }

    public fun executor_not_allowed() : u64 {
        230
    }

    public fun executor_policy_missing() : u64 {
        231
    }

    public fun force_mark_bound() : u64 {
        231
    }

    public fun insufficient_balance() : u64 {
        62
    }

    public fun insufficient_shares() : u64 {
        61
    }

    public fun lending_asset_mismatch() : u64 {
        285
    }

    public fun lending_binding() : u64 {
        280
    }

    public fun lending_health_param() : u64 {
        282
    }

    public fun lending_mark_incomplete() : u64 {
        284
    }

    public fun lending_mark_unknown() : u64 {
        283
    }

    public fun lending_nothing_to_repay() : u64 {
        286
    }

    public fun lending_unhealthy() : u64 {
        281
    }

    public fun locked_allocation() : u64 {
        305
    }

    public fun locked_not_proposed() : u64 {
        307
    }

    public fun locked_nothing_due() : u64 {
        308
    }

    public fun locked_phase() : u64 {
        302
    }

    public fun locked_position() : u64 {
        304
    }

    public fun locked_setup() : u64 {
        306
    }

    public fun locked_terms() : u64 {
        303
    }

    public fun locked_vault() : u64 {
        300
    }

    public fun locked_venue() : u64 {
        311
    }

    public fun locked_venue_open() : u64 {
        312
    }

    public fun marks_stale() : u64 {
        225
    }

    public fun no_shares_outstanding() : u64 {
        69
    }

    public fun not_depositor() : u64 {
        272
    }

    public fun not_locked_vault() : u64 {
        301
    }

    public fun not_private_vault() : u64 {
        271
    }

    public fun not_proposed_depositor() : u64 {
        273
    }

    public fun not_solvent() : u64 {
        230
    }

    public fun oracle_bad_source() : u64 {
        224
    }

    public fun oracle_confidence() : u64 {
        229
    }

    public fun oracle_mismatch() : u64 {
        226
    }

    public fun oracle_move_rejected() : u64 {
        228
    }

    public fun oracle_not_designated() : u64 {
        253
    }

    public fun oracle_primary_live() : u64 {
        227
    }

    public fun oracle_quorum() : u64 {
        221
    }

    public fun oracle_spread() : u64 {
        222
    }

    public fun oracle_stale() : u64 {
        223
    }

    public fun order_too_large() : u64 {
        131
    }

    public fun overflow() : u64 {
        137
    }

    public fun perp_bad_mark() : u64 {
        253
    }

    public fun perp_binding() : u64 {
        250
    }

    public fun perp_mark_divergence() : u64 {
        251
    }

    public fun perp_negative_equity() : u64 {
        252
    }

    public fun perp_orders_left() : u64 {
        255
    }

    public fun pool_not_allowed() : u64 {
        192
    }

    public fun priced_vault() : u64 {
        309
    }

    public fun private_fee() : u64 {
        274
    }

    public fun private_vault() : u64 {
        270
    }

    public fun protocol_frozen() : u64 {
        2
    }

    public fun protocol_paused() : u64 {
        1
    }

    public fun ptb_too_many_ops() : u64 {
        130
    }

    public fun reward_not_allowed() : u64 {
        71
    }

    public fun same_transaction_exit() : u64 {
        75
    }

    public fun setup_already_finalized() : u64 {
        9
    }

    public fun share_owner_mismatch() : u64 {
        66
    }

    public fun swap_debt_mismatch() : u64 {
        201
    }

    public fun swap_min_output() : u64 {
        200
    }

    public fun swap_shortfall() : u64 {
        232
    }

    public fun unknown_dex() : u64 {
        5
    }

    public fun vault_cap_exceeded() : u64 {
        76
    }

    public fun vault_mismatch() : u64 {
        63
    }

    public fun venue_leg_exists() : u64 {
        289
    }

    public fun venue_leg_owner() : u64 {
        288
    }

    public fun venue_not_registered() : u64 {
        287
    }

    public fun venue_still_registered() : u64 {
        290
    }

    public fun withdraw_too_large() : u64 {
        139
    }

    public fun wrong_version() : u64 {
        0
    }

    public fun zero_value() : u64 {
        68
    }

    // decompiled from Move bytecode v7
}

