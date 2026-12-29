module 0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::events {
    struct KeeperAdded has copy, drop {
        global_config_id: address,
        keeper: address,
    }

    struct KeeperRemoved has copy, drop {
        global_config_id: address,
        keeper: address,
    }

    struct TransferOperatorAdded has copy, drop {
        global_config_id: address,
        operator: address,
    }

    struct TransferOperatorRemoved has copy, drop {
        global_config_id: address,
        operator: address,
    }

    struct VoucherGranterAdded has copy, drop {
        global_config_id: address,
        granter: address,
    }

    struct VoucherGranterRemoved has copy, drop {
        global_config_id: address,
        granter: address,
    }

    struct MarketCreated has copy, drop {
        market_registry_id: address,
        market_key: u64,
        market_id: vector<u8>,
        by_admin: bool,
        event_ts: u64,
    }

    struct OrderPlaced has copy, drop {
        market_registry_id: address,
        order_id: u64,
        account_id: 0x2::object::ID,
        receiver_account_id: 0x2::object::ID,
        market_key: u64,
        market_id: vector<u8>,
        selection: 0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::position::Selection,
        max_spend: u64,
        min_shares: u64,
        price_cap: u64,
        expiry_ts: u64,
        self_cancel_after_ts: u64,
        created_ts: u64,
        by_admin: bool,
        event_ts: u64,
    }

    struct OrderFilled has copy, drop {
        market_registry_id: address,
        order_id: u64,
        account_id: 0x2::object::ID,
        position_id: u64,
        market_key: u64,
        market_id: vector<u8>,
        selection: 0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::position::Selection,
        filled_shares: u64,
        filled_cost: u64,
        event_ts: u64,
    }

    struct OrderCancelled has copy, drop {
        market_registry_id: address,
        order_id: u64,
        account_id: 0x2::object::ID,
        market_key: u64,
        market_id: vector<u8>,
        selection: 0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::position::Selection,
        refund_amount: u64,
        by_self: bool,
        event_ts: u64,
    }

    struct MarketResolved has copy, drop {
        market_registry_id: address,
        market_key: u64,
        market_id: vector<u8>,
        outcome: 0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::outcome::Outcome,
        unclaimed_count: u64,
        event_ts: u64,
    }

    struct MarketResolvedByOracle has copy, drop {
        market_registry_id: address,
        market_key: u64,
        market_id: vector<u8>,
        outcome: 0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::outcome::Outcome,
        settle_ticker: 0x1::string::String,
        settle_timestamp_ms: u64,
        price: u128,
        threshold: u128,
        comparison: u8,
        unclaimed_count: u64,
        event_ts: u64,
    }

    struct MarketSettlementSnapshot has copy, drop {
        market_registry_id: address,
        market_key: u64,
        market_id: vector<u8>,
        outcome: 0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::outcome::Outcome,
        unclaimed_count: u64,
        yes_shares: u64,
        yes_cost: u64,
        no_shares: u64,
        no_cost: u64,
        cost_basis: u128,
        payout_liability: u128,
        settlement_pnl: u128,
        settlement_pnl_is_profit: bool,
        pool_balance: u64,
        event_ts: u64,
        settlement_coin_type: 0x1::type_name::TypeName,
    }

    struct PriceSettlementSet has copy, drop {
        market_registry_id: address,
        market_id: vector<u8>,
        settle_ticker: 0x1::string::String,
        settle_timestamp_ms: u64,
        threshold: u128,
        comparison: u8,
        event_ts: u64,
    }

    struct PositionClaimed has copy, drop {
        market_registry_id: address,
        account_id: 0x2::object::ID,
        position_id: u64,
        market_key: u64,
        market_id: vector<u8>,
        selection: 0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::position::Selection,
        outcome: 0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::outcome::Outcome,
        filled_shares: u64,
        filled_cost: u64,
        payout: u64,
        event_ts: u64,
    }

    struct PositionTransferred has copy, drop {
        market_registry_id: address,
        position_id: u64,
        from_account_id: 0x2::object::ID,
        to_account_id: 0x2::object::ID,
        market_key: u64,
        market_id: vector<u8>,
        selection: 0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::position::Selection,
        filled_shares: u64,
        filled_cost: u64,
        event_ts: u64,
    }

    struct PositionSplit has copy, drop {
        market_registry_id: address,
        source_position_id: u64,
        split_position_id: u64,
        from_account_id: 0x2::object::ID,
        to_account_id: 0x2::object::ID,
        market_key: u64,
        market_id: vector<u8>,
        selection: 0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::position::Selection,
        split_shares: u64,
        split_cost: u64,
        remaining_shares: u64,
        remaining_cost: u64,
        event_ts: u64,
    }

    struct CloseRequested has copy, drop {
        market_registry_id: address,
        order_id: u64,
        account_id: 0x2::object::ID,
        position_id: u64,
        market_key: u64,
        market_id: vector<u8>,
        selection: 0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::position::Selection,
        min_proceeds: u64,
        expiry_ts: u64,
        self_cancel_after_ts: u64,
        created_ts: u64,
        event_ts: u64,
    }

    struct PartialCloseRequested has copy, drop {
        market_registry_id: address,
        source_position_id: u64,
        new_position_id: u64,
        close_order_id: u64,
        account_id: 0x2::object::ID,
        market_key: u64,
        market_id: vector<u8>,
        selection: 0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::position::Selection,
        close_shares: u64,
        close_cost: u64,
        remaining_shares: u64,
        remaining_cost: u64,
        min_proceeds: u64,
        expiry_ts: u64,
        event_ts: u64,
    }

    struct CloseConfirmed has copy, drop {
        market_registry_id: address,
        order_id: u64,
        account_id: 0x2::object::ID,
        position_id: u64,
        market_key: u64,
        market_id: vector<u8>,
        selection: 0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::position::Selection,
        filled_shares: u64,
        filled_cost: u64,
        proceeds: u64,
        event_ts: u64,
    }

    struct CloseCancelled has copy, drop {
        market_registry_id: address,
        order_id: u64,
        account_id: 0x2::object::ID,
        position_id: u64,
        market_key: u64,
        market_id: vector<u8>,
        selection: 0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::position::Selection,
        by_self: bool,
        event_ts: u64,
    }

    struct PositionForceClosed has copy, drop {
        market_registry_id: address,
        account_id: 0x2::object::ID,
        position_id: u64,
        market_key: u64,
        market_id: vector<u8>,
        selection: 0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::position::Selection,
        cancelled_close_order_id: 0x1::option::Option<u64>,
        filled_shares: u64,
        filled_cost: u64,
        proceeds: u64,
        is_voucher: bool,
        gross_proceeds: u64,
        operator: address,
        event_ts: u64,
    }

    struct MarketPaused has copy, drop {
        market_registry_id: address,
        market_key: u64,
        market_id: vector<u8>,
    }

    struct MarketUnpaused has copy, drop {
        market_registry_id: address,
        market_key: u64,
        market_id: vector<u8>,
    }

    struct MarketRegistryDeposited has copy, drop {
        market_registry_id: address,
        amount: u64,
        new_balance: u64,
        from_account_id: 0x1::option::Option<0x2::object::ID>,
    }

    struct MarketRegistryWithdrawn has copy, drop {
        market_registry_id: address,
        amount: u64,
        recipient: address,
        new_balance: u64,
    }

    struct MinReserveUpdated has copy, drop {
        market_registry_id: address,
        old_reserve: u64,
        new_reserve: u64,
    }

    struct OrderCancelCooldownUpdated has copy, drop {
        market_registry_id: address,
        old_cooldown_ms: u64,
        new_cooldown_ms: u64,
    }

    struct MarketRegistryCreated has copy, drop {
        market_registry_id: address,
        id_block_index: u64,
        id_base: u64,
    }

    struct RegistryIdsRebased has copy, drop {
        market_registry_id: address,
        id_block_index: u64,
        id_base: u64,
    }

    struct VoucherGranted has copy, drop {
        market_registry_id: address,
        account_id: 0x2::object::ID,
        granter: address,
        amount: u64,
        available: u64,
        reserved: u64,
        grant_budget: u64,
        event_ts: u64,
        settlement_coin_type: 0x1::type_name::TypeName,
    }

    struct VoucherRevoked has copy, drop {
        market_registry_id: address,
        account_id: 0x2::object::ID,
        amount: u64,
        available: u64,
        reserved: u64,
        event_ts: u64,
        settlement_coin_type: 0x1::type_name::TypeName,
    }

    struct VoucherReserved has copy, drop {
        market_registry_id: address,
        account_id: 0x2::object::ID,
        order_id: u64,
        amount: u64,
        available: u64,
        reserved: u64,
        event_ts: u64,
        settlement_coin_type: 0x1::type_name::TypeName,
    }

    struct VoucherConsumed has copy, drop {
        market_registry_id: address,
        account_id: 0x2::object::ID,
        order_id: u64,
        position_id: u64,
        amount: u64,
        released_amount: u64,
        available: u64,
        reserved: u64,
        event_ts: u64,
        settlement_coin_type: 0x1::type_name::TypeName,
    }

    struct VoucherReleased has copy, drop {
        market_registry_id: address,
        account_id: 0x2::object::ID,
        order_id: u64,
        amount: u64,
        available: u64,
        reserved: u64,
        event_ts: u64,
        settlement_coin_type: 0x1::type_name::TypeName,
    }

    struct VoucherRestored has copy, drop {
        market_registry_id: address,
        account_id: 0x2::object::ID,
        position_id: u64,
        amount: u64,
        available: u64,
        reserved: u64,
        event_ts: u64,
        settlement_coin_type: 0x1::type_name::TypeName,
    }

    struct VoucherPauseChanged has copy, drop {
        market_registry_id: address,
        paused: bool,
    }

    struct VoucherGrantBudgetChanged has copy, drop {
        market_registry_id: address,
        grant_budget: u64,
    }

    struct VoucherOrderPlaced has copy, drop {
        market_registry_id: address,
        order_id: u64,
        account_id: 0x2::object::ID,
        event_ts: u64,
    }

    struct VoucherPositionCreated has copy, drop {
        market_registry_id: address,
        position_id: u64,
        account_id: 0x2::object::ID,
        event_ts: u64,
    }

    struct VoucherPositionSettled has copy, drop {
        market_registry_id: address,
        account_id: 0x2::object::ID,
        position_id: u64,
        market_key: u64,
        market_id: vector<u8>,
        outcome: 0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::outcome::Outcome,
        filled_cost: u64,
        gross_payout: u64,
        cash_paid: u64,
        voucher_returned: u64,
        event_ts: u64,
        settlement_coin_type: 0x1::type_name::TypeName,
    }

    struct ParlayPlaced has copy, drop {
        market_registry_id: address,
        parlay_id: u64,
        account_id: 0x2::object::ID,
        legs: vector<0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::parlay::ParlayLeg>,
        stake: u64,
        expires_at_ms: u64,
        use_voucher: bool,
        event_ts: u64,
    }

    struct ParlayFilled has copy, drop {
        market_registry_id: address,
        parlay_id: u64,
        position_id: u64,
        stake: u64,
        gross_payout: u64,
        leg_prices: vector<u128>,
        event_ts: u64,
    }

    struct ParlayCancelled has copy, drop {
        market_registry_id: address,
        parlay_id: u64,
        account_id: 0x2::object::ID,
        event_ts: u64,
    }

    struct ParlayCloseRequested has copy, drop {
        market_registry_id: address,
        parlay_id: u64,
        account_id: 0x2::object::ID,
        expires_at_ms: u64,
        event_ts: u64,
    }

    struct ParlayCloseRequestedV2 has copy, drop {
        market_registry_id: address,
        parlay_id: u64,
        close_order_id: u64,
        account_id: 0x2::object::ID,
        expires_at_ms: u64,
        event_ts: u64,
    }

    struct ParlayCloseCancelled has copy, drop {
        market_registry_id: address,
        parlay_id: u64,
        account_id: 0x2::object::ID,
        event_ts: u64,
    }

    struct ParlayCloseCancelledV2 has copy, drop {
        market_registry_id: address,
        parlay_id: u64,
        close_order_id: u64,
        account_id: 0x2::object::ID,
        event_ts: u64,
    }

    struct ParlayClosed has copy, drop {
        market_registry_id: address,
        parlay_id: u64,
        account_id: 0x2::object::ID,
        proceeds: u64,
        event_ts: u64,
    }

    struct ParlayClosedV2 has copy, drop {
        market_registry_id: address,
        parlay_id: u64,
        close_order_id: u64,
        account_id: 0x2::object::ID,
        proceeds: u64,
        event_ts: u64,
    }

    struct ParlayResolved has copy, drop {
        market_registry_id: address,
        parlay_id: u64,
        outcome: 0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::outcome::Outcome,
        gross_payout: u64,
        event_ts: u64,
    }

    struct ParlayClaimed has copy, drop {
        market_registry_id: address,
        parlay_id: u64,
        account_id: 0x2::object::ID,
        position_id: u64,
        gross_payout: u64,
        cash_paid: u64,
        voucher_returned: u64,
        event_ts: u64,
    }

    struct VoucherParlayPositionSettled has copy, drop {
        market_registry_id: address,
        parlay_id: u64,
        account_id: 0x2::object::ID,
        position_id: u64,
        outcome: 0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::outcome::Outcome,
        stake: u64,
        gross_payout: u64,
        cash_paid: u64,
        voucher_returned: u64,
        event_ts: u64,
        settlement_coin_type: 0x1::type_name::TypeName,
    }

    public(friend) fun emit_close_cancelled(arg0: address, arg1: u64, arg2: 0x2::object::ID, arg3: u64, arg4: u64, arg5: vector<u8>, arg6: 0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::position::Selection, arg7: bool, arg8: u64) {
        let v0 = CloseCancelled{
            market_registry_id : arg0,
            order_id           : arg1,
            account_id         : arg2,
            position_id        : arg3,
            market_key         : arg4,
            market_id          : arg5,
            selection          : arg6,
            by_self            : arg7,
            event_ts           : arg8,
        };
        0x2::event::emit<CloseCancelled>(v0);
    }

    public(friend) fun emit_close_confirmed(arg0: address, arg1: u64, arg2: 0x2::object::ID, arg3: u64, arg4: u64, arg5: vector<u8>, arg6: 0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::position::Selection, arg7: u64, arg8: u64, arg9: u64, arg10: u64) {
        let v0 = CloseConfirmed{
            market_registry_id : arg0,
            order_id           : arg1,
            account_id         : arg2,
            position_id        : arg3,
            market_key         : arg4,
            market_id          : arg5,
            selection          : arg6,
            filled_shares      : arg7,
            filled_cost        : arg8,
            proceeds           : arg9,
            event_ts           : arg10,
        };
        0x2::event::emit<CloseConfirmed>(v0);
    }

    public(friend) fun emit_close_requested(arg0: address, arg1: u64, arg2: 0x2::object::ID, arg3: u64, arg4: u64, arg5: vector<u8>, arg6: 0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::position::Selection, arg7: u64, arg8: u64, arg9: u64, arg10: u64, arg11: u64) {
        let v0 = CloseRequested{
            market_registry_id   : arg0,
            order_id             : arg1,
            account_id           : arg2,
            position_id          : arg3,
            market_key           : arg4,
            market_id            : arg5,
            selection            : arg6,
            min_proceeds         : arg7,
            expiry_ts            : arg8,
            self_cancel_after_ts : arg9,
            created_ts           : arg10,
            event_ts             : arg11,
        };
        0x2::event::emit<CloseRequested>(v0);
    }

    public(friend) fun emit_keeper_added(arg0: address, arg1: address) {
        let v0 = KeeperAdded{
            global_config_id : arg0,
            keeper           : arg1,
        };
        0x2::event::emit<KeeperAdded>(v0);
    }

    public(friend) fun emit_keeper_removed(arg0: address, arg1: address) {
        let v0 = KeeperRemoved{
            global_config_id : arg0,
            keeper           : arg1,
        };
        0x2::event::emit<KeeperRemoved>(v0);
    }

    public(friend) fun emit_market_created(arg0: address, arg1: u64, arg2: vector<u8>, arg3: bool, arg4: u64) {
        let v0 = MarketCreated{
            market_registry_id : arg0,
            market_key         : arg1,
            market_id          : arg2,
            by_admin           : arg3,
            event_ts           : arg4,
        };
        0x2::event::emit<MarketCreated>(v0);
    }

    public(friend) fun emit_market_paused(arg0: address, arg1: u64, arg2: vector<u8>) {
        let v0 = MarketPaused{
            market_registry_id : arg0,
            market_key         : arg1,
            market_id          : arg2,
        };
        0x2::event::emit<MarketPaused>(v0);
    }

    public(friend) fun emit_market_registry_created(arg0: address, arg1: u64, arg2: u64) {
        let v0 = MarketRegistryCreated{
            market_registry_id : arg0,
            id_block_index     : arg1,
            id_base            : arg2,
        };
        0x2::event::emit<MarketRegistryCreated>(v0);
    }

    public(friend) fun emit_market_registry_deposited(arg0: address, arg1: u64, arg2: u64, arg3: 0x1::option::Option<0x2::object::ID>) {
        let v0 = MarketRegistryDeposited{
            market_registry_id : arg0,
            amount             : arg1,
            new_balance        : arg2,
            from_account_id    : arg3,
        };
        0x2::event::emit<MarketRegistryDeposited>(v0);
    }

    public(friend) fun emit_market_registry_withdrawn(arg0: address, arg1: u64, arg2: address, arg3: u64) {
        let v0 = MarketRegistryWithdrawn{
            market_registry_id : arg0,
            amount             : arg1,
            recipient          : arg2,
            new_balance        : arg3,
        };
        0x2::event::emit<MarketRegistryWithdrawn>(v0);
    }

    public(friend) fun emit_market_resolved(arg0: address, arg1: u64, arg2: vector<u8>, arg3: 0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::outcome::Outcome, arg4: u64, arg5: u64) {
        let v0 = MarketResolved{
            market_registry_id : arg0,
            market_key         : arg1,
            market_id          : arg2,
            outcome            : arg3,
            unclaimed_count    : arg4,
            event_ts           : arg5,
        };
        0x2::event::emit<MarketResolved>(v0);
    }

    public(friend) fun emit_market_resolved_by_oracle(arg0: address, arg1: u64, arg2: vector<u8>, arg3: 0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::outcome::Outcome, arg4: 0x1::string::String, arg5: u64, arg6: u128, arg7: u128, arg8: u8, arg9: u64, arg10: u64) {
        let v0 = MarketResolvedByOracle{
            market_registry_id  : arg0,
            market_key          : arg1,
            market_id           : arg2,
            outcome             : arg3,
            settle_ticker       : arg4,
            settle_timestamp_ms : arg5,
            price               : arg6,
            threshold           : arg7,
            comparison          : arg8,
            unclaimed_count     : arg9,
            event_ts            : arg10,
        };
        0x2::event::emit<MarketResolvedByOracle>(v0);
    }

    public(friend) fun emit_market_settlement_snapshot<T0>(arg0: address, arg1: u64, arg2: vector<u8>, arg3: 0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::outcome::Outcome, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: u128, arg10: u128, arg11: u128, arg12: bool, arg13: u64, arg14: u64) {
        let v0 = MarketSettlementSnapshot{
            market_registry_id       : arg0,
            market_key               : arg1,
            market_id                : arg2,
            outcome                  : arg3,
            unclaimed_count          : arg4,
            yes_shares               : arg5,
            yes_cost                 : arg6,
            no_shares                : arg7,
            no_cost                  : arg8,
            cost_basis               : arg9,
            payout_liability         : arg10,
            settlement_pnl           : arg11,
            settlement_pnl_is_profit : arg12,
            pool_balance             : arg13,
            event_ts                 : arg14,
            settlement_coin_type     : 0x1::type_name::with_defining_ids<T0>(),
        };
        0x2::event::emit<MarketSettlementSnapshot>(v0);
    }

    public(friend) fun emit_market_unpaused(arg0: address, arg1: u64, arg2: vector<u8>) {
        let v0 = MarketUnpaused{
            market_registry_id : arg0,
            market_key         : arg1,
            market_id          : arg2,
        };
        0x2::event::emit<MarketUnpaused>(v0);
    }

    public(friend) fun emit_min_reserve_updated(arg0: address, arg1: u64, arg2: u64) {
        let v0 = MinReserveUpdated{
            market_registry_id : arg0,
            old_reserve        : arg1,
            new_reserve        : arg2,
        };
        0x2::event::emit<MinReserveUpdated>(v0);
    }

    public(friend) fun emit_order_cancel_cooldown_updated(arg0: address, arg1: u64, arg2: u64) {
        let v0 = OrderCancelCooldownUpdated{
            market_registry_id : arg0,
            old_cooldown_ms    : arg1,
            new_cooldown_ms    : arg2,
        };
        0x2::event::emit<OrderCancelCooldownUpdated>(v0);
    }

    public(friend) fun emit_order_cancelled(arg0: address, arg1: u64, arg2: 0x2::object::ID, arg3: u64, arg4: vector<u8>, arg5: 0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::position::Selection, arg6: u64, arg7: bool, arg8: u64) {
        let v0 = OrderCancelled{
            market_registry_id : arg0,
            order_id           : arg1,
            account_id         : arg2,
            market_key         : arg3,
            market_id          : arg4,
            selection          : arg5,
            refund_amount      : arg6,
            by_self            : arg7,
            event_ts           : arg8,
        };
        0x2::event::emit<OrderCancelled>(v0);
    }

    public(friend) fun emit_order_filled(arg0: address, arg1: u64, arg2: 0x2::object::ID, arg3: u64, arg4: u64, arg5: vector<u8>, arg6: 0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::position::Selection, arg7: u64, arg8: u64, arg9: u64) {
        let v0 = OrderFilled{
            market_registry_id : arg0,
            order_id           : arg1,
            account_id         : arg2,
            position_id        : arg3,
            market_key         : arg4,
            market_id          : arg5,
            selection          : arg6,
            filled_shares      : arg7,
            filled_cost        : arg8,
            event_ts           : arg9,
        };
        0x2::event::emit<OrderFilled>(v0);
    }

    public(friend) fun emit_order_placed(arg0: address, arg1: u64, arg2: 0x2::object::ID, arg3: 0x2::object::ID, arg4: u64, arg5: vector<u8>, arg6: 0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::position::Selection, arg7: u64, arg8: u64, arg9: u64, arg10: u64, arg11: u64, arg12: u64, arg13: bool, arg14: u64) {
        let v0 = OrderPlaced{
            market_registry_id   : arg0,
            order_id             : arg1,
            account_id           : arg2,
            receiver_account_id  : arg3,
            market_key           : arg4,
            market_id            : arg5,
            selection            : arg6,
            max_spend            : arg7,
            min_shares           : arg8,
            price_cap            : arg9,
            expiry_ts            : arg10,
            self_cancel_after_ts : arg11,
            created_ts           : arg12,
            by_admin             : arg13,
            event_ts             : arg14,
        };
        0x2::event::emit<OrderPlaced>(v0);
    }

    public(friend) fun emit_parlay_cancelled(arg0: address, arg1: u64, arg2: 0x2::object::ID, arg3: u64) {
        let v0 = ParlayCancelled{
            market_registry_id : arg0,
            parlay_id          : arg1,
            account_id         : arg2,
            event_ts           : arg3,
        };
        0x2::event::emit<ParlayCancelled>(v0);
    }

    public(friend) fun emit_parlay_claimed(arg0: address, arg1: u64, arg2: 0x2::object::ID, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64) {
        let v0 = ParlayClaimed{
            market_registry_id : arg0,
            parlay_id          : arg1,
            account_id         : arg2,
            position_id        : arg3,
            gross_payout       : arg4,
            cash_paid          : arg5,
            voucher_returned   : arg6,
            event_ts           : arg7,
        };
        0x2::event::emit<ParlayClaimed>(v0);
    }

    public(friend) fun emit_parlay_close_cancelled(arg0: address, arg1: u64, arg2: 0x2::object::ID, arg3: u64) {
        let v0 = ParlayCloseCancelled{
            market_registry_id : arg0,
            parlay_id          : arg1,
            account_id         : arg2,
            event_ts           : arg3,
        };
        0x2::event::emit<ParlayCloseCancelled>(v0);
    }

    public(friend) fun emit_parlay_close_cancelled_v2(arg0: address, arg1: u64, arg2: u64, arg3: 0x2::object::ID, arg4: u64) {
        let v0 = ParlayCloseCancelledV2{
            market_registry_id : arg0,
            parlay_id          : arg1,
            close_order_id     : arg2,
            account_id         : arg3,
            event_ts           : arg4,
        };
        0x2::event::emit<ParlayCloseCancelledV2>(v0);
    }

    public(friend) fun emit_parlay_close_requested(arg0: address, arg1: u64, arg2: 0x2::object::ID, arg3: u64, arg4: u64) {
        let v0 = ParlayCloseRequested{
            market_registry_id : arg0,
            parlay_id          : arg1,
            account_id         : arg2,
            expires_at_ms      : arg3,
            event_ts           : arg4,
        };
        0x2::event::emit<ParlayCloseRequested>(v0);
    }

    public(friend) fun emit_parlay_close_requested_v2(arg0: address, arg1: u64, arg2: u64, arg3: 0x2::object::ID, arg4: u64, arg5: u64) {
        let v0 = ParlayCloseRequestedV2{
            market_registry_id : arg0,
            parlay_id          : arg1,
            close_order_id     : arg2,
            account_id         : arg3,
            expires_at_ms      : arg4,
            event_ts           : arg5,
        };
        0x2::event::emit<ParlayCloseRequestedV2>(v0);
    }

    public(friend) fun emit_parlay_closed(arg0: address, arg1: u64, arg2: 0x2::object::ID, arg3: u64, arg4: u64) {
        let v0 = ParlayClosed{
            market_registry_id : arg0,
            parlay_id          : arg1,
            account_id         : arg2,
            proceeds           : arg3,
            event_ts           : arg4,
        };
        0x2::event::emit<ParlayClosed>(v0);
    }

    public(friend) fun emit_parlay_closed_v2(arg0: address, arg1: u64, arg2: u64, arg3: 0x2::object::ID, arg4: u64, arg5: u64) {
        let v0 = ParlayClosedV2{
            market_registry_id : arg0,
            parlay_id          : arg1,
            close_order_id     : arg2,
            account_id         : arg3,
            proceeds           : arg4,
            event_ts           : arg5,
        };
        0x2::event::emit<ParlayClosedV2>(v0);
    }

    public(friend) fun emit_parlay_filled(arg0: address, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: vector<u128>, arg6: u64) {
        let v0 = ParlayFilled{
            market_registry_id : arg0,
            parlay_id          : arg1,
            position_id        : arg2,
            stake              : arg3,
            gross_payout       : arg4,
            leg_prices         : arg5,
            event_ts           : arg6,
        };
        0x2::event::emit<ParlayFilled>(v0);
    }

    public(friend) fun emit_parlay_placed(arg0: address, arg1: u64, arg2: 0x2::object::ID, arg3: vector<0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::parlay::ParlayLeg>, arg4: u64, arg5: u64, arg6: bool, arg7: u64) {
        let v0 = ParlayPlaced{
            market_registry_id : arg0,
            parlay_id          : arg1,
            account_id         : arg2,
            legs               : arg3,
            stake              : arg4,
            expires_at_ms      : arg5,
            use_voucher        : arg6,
            event_ts           : arg7,
        };
        0x2::event::emit<ParlayPlaced>(v0);
    }

    public(friend) fun emit_parlay_resolved(arg0: address, arg1: u64, arg2: 0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::outcome::Outcome, arg3: u64, arg4: u64) {
        let v0 = ParlayResolved{
            market_registry_id : arg0,
            parlay_id          : arg1,
            outcome            : arg2,
            gross_payout       : arg3,
            event_ts           : arg4,
        };
        0x2::event::emit<ParlayResolved>(v0);
    }

    public(friend) fun emit_partial_close_requested(arg0: address, arg1: u64, arg2: u64, arg3: u64, arg4: 0x2::object::ID, arg5: u64, arg6: vector<u8>, arg7: 0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::position::Selection, arg8: u64, arg9: u64, arg10: u64, arg11: u64, arg12: u64, arg13: u64, arg14: u64) {
        let v0 = PartialCloseRequested{
            market_registry_id : arg0,
            source_position_id : arg1,
            new_position_id    : arg2,
            close_order_id     : arg3,
            account_id         : arg4,
            market_key         : arg5,
            market_id          : arg6,
            selection          : arg7,
            close_shares       : arg8,
            close_cost         : arg9,
            remaining_shares   : arg10,
            remaining_cost     : arg11,
            min_proceeds       : arg12,
            expiry_ts          : arg13,
            event_ts           : arg14,
        };
        0x2::event::emit<PartialCloseRequested>(v0);
    }

    public(friend) fun emit_position_claimed(arg0: address, arg1: 0x2::object::ID, arg2: u64, arg3: u64, arg4: vector<u8>, arg5: 0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::position::Selection, arg6: 0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::outcome::Outcome, arg7: u64, arg8: u64, arg9: u64, arg10: u64) {
        let v0 = PositionClaimed{
            market_registry_id : arg0,
            account_id         : arg1,
            position_id        : arg2,
            market_key         : arg3,
            market_id          : arg4,
            selection          : arg5,
            outcome            : arg6,
            filled_shares      : arg7,
            filled_cost        : arg8,
            payout             : arg9,
            event_ts           : arg10,
        };
        0x2::event::emit<PositionClaimed>(v0);
    }

    public(friend) fun emit_position_force_closed(arg0: address, arg1: 0x2::object::ID, arg2: u64, arg3: u64, arg4: vector<u8>, arg5: 0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::position::Selection, arg6: 0x1::option::Option<u64>, arg7: u64, arg8: u64, arg9: u64, arg10: bool, arg11: u64, arg12: address, arg13: u64) {
        let v0 = PositionForceClosed{
            market_registry_id       : arg0,
            account_id               : arg1,
            position_id              : arg2,
            market_key               : arg3,
            market_id                : arg4,
            selection                : arg5,
            cancelled_close_order_id : arg6,
            filled_shares            : arg7,
            filled_cost              : arg8,
            proceeds                 : arg9,
            is_voucher               : arg10,
            gross_proceeds           : arg11,
            operator                 : arg12,
            event_ts                 : arg13,
        };
        0x2::event::emit<PositionForceClosed>(v0);
    }

    public(friend) fun emit_position_split(arg0: address, arg1: u64, arg2: u64, arg3: 0x2::object::ID, arg4: 0x2::object::ID, arg5: u64, arg6: vector<u8>, arg7: 0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::position::Selection, arg8: u64, arg9: u64, arg10: u64, arg11: u64, arg12: u64) {
        let v0 = PositionSplit{
            market_registry_id : arg0,
            source_position_id : arg1,
            split_position_id  : arg2,
            from_account_id    : arg3,
            to_account_id      : arg4,
            market_key         : arg5,
            market_id          : arg6,
            selection          : arg7,
            split_shares       : arg8,
            split_cost         : arg9,
            remaining_shares   : arg10,
            remaining_cost     : arg11,
            event_ts           : arg12,
        };
        0x2::event::emit<PositionSplit>(v0);
    }

    public(friend) fun emit_position_transferred(arg0: address, arg1: u64, arg2: 0x2::object::ID, arg3: 0x2::object::ID, arg4: u64, arg5: vector<u8>, arg6: 0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::position::Selection, arg7: u64, arg8: u64, arg9: u64) {
        let v0 = PositionTransferred{
            market_registry_id : arg0,
            position_id        : arg1,
            from_account_id    : arg2,
            to_account_id      : arg3,
            market_key         : arg4,
            market_id          : arg5,
            selection          : arg6,
            filled_shares      : arg7,
            filled_cost        : arg8,
            event_ts           : arg9,
        };
        0x2::event::emit<PositionTransferred>(v0);
    }

    public(friend) fun emit_price_settlement_set(arg0: address, arg1: vector<u8>, arg2: 0x1::string::String, arg3: u64, arg4: u128, arg5: u8, arg6: u64) {
        let v0 = PriceSettlementSet{
            market_registry_id  : arg0,
            market_id           : arg1,
            settle_ticker       : arg2,
            settle_timestamp_ms : arg3,
            threshold           : arg4,
            comparison          : arg5,
            event_ts            : arg6,
        };
        0x2::event::emit<PriceSettlementSet>(v0);
    }

    public(friend) fun emit_registry_ids_rebased(arg0: address, arg1: u64, arg2: u64) {
        let v0 = RegistryIdsRebased{
            market_registry_id : arg0,
            id_block_index     : arg1,
            id_base            : arg2,
        };
        0x2::event::emit<RegistryIdsRebased>(v0);
    }

    public(friend) fun emit_transfer_operator_added(arg0: address, arg1: address) {
        let v0 = TransferOperatorAdded{
            global_config_id : arg0,
            operator         : arg1,
        };
        0x2::event::emit<TransferOperatorAdded>(v0);
    }

    public(friend) fun emit_transfer_operator_removed(arg0: address, arg1: address) {
        let v0 = TransferOperatorRemoved{
            global_config_id : arg0,
            operator         : arg1,
        };
        0x2::event::emit<TransferOperatorRemoved>(v0);
    }

    public(friend) fun emit_voucher_consumed<T0>(arg0: address, arg1: 0x2::object::ID, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: u64) {
        let v0 = VoucherConsumed{
            market_registry_id   : arg0,
            account_id           : arg1,
            order_id             : arg2,
            position_id          : arg3,
            amount               : arg4,
            released_amount      : arg5,
            available            : arg6,
            reserved             : arg7,
            event_ts             : arg8,
            settlement_coin_type : 0x1::type_name::with_defining_ids<T0>(),
        };
        0x2::event::emit<VoucherConsumed>(v0);
    }

    public(friend) fun emit_voucher_grant_budget_changed(arg0: address, arg1: u64) {
        let v0 = VoucherGrantBudgetChanged{
            market_registry_id : arg0,
            grant_budget       : arg1,
        };
        0x2::event::emit<VoucherGrantBudgetChanged>(v0);
    }

    public(friend) fun emit_voucher_granted<T0>(arg0: address, arg1: 0x2::object::ID, arg2: address, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64) {
        let v0 = VoucherGranted{
            market_registry_id   : arg0,
            account_id           : arg1,
            granter              : arg2,
            amount               : arg3,
            available            : arg4,
            reserved             : arg5,
            grant_budget         : arg6,
            event_ts             : arg7,
            settlement_coin_type : 0x1::type_name::with_defining_ids<T0>(),
        };
        0x2::event::emit<VoucherGranted>(v0);
    }

    public(friend) fun emit_voucher_granter_added(arg0: address, arg1: address) {
        let v0 = VoucherGranterAdded{
            global_config_id : arg0,
            granter          : arg1,
        };
        0x2::event::emit<VoucherGranterAdded>(v0);
    }

    public(friend) fun emit_voucher_granter_removed(arg0: address, arg1: address) {
        let v0 = VoucherGranterRemoved{
            global_config_id : arg0,
            granter          : arg1,
        };
        0x2::event::emit<VoucherGranterRemoved>(v0);
    }

    public(friend) fun emit_voucher_order_placed(arg0: address, arg1: u64, arg2: 0x2::object::ID, arg3: u64) {
        let v0 = VoucherOrderPlaced{
            market_registry_id : arg0,
            order_id           : arg1,
            account_id         : arg2,
            event_ts           : arg3,
        };
        0x2::event::emit<VoucherOrderPlaced>(v0);
    }

    public(friend) fun emit_voucher_parlay_position_settled<T0>(arg0: address, arg1: u64, arg2: 0x2::object::ID, arg3: u64, arg4: 0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::outcome::Outcome, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: u64) {
        let v0 = VoucherParlayPositionSettled{
            market_registry_id   : arg0,
            parlay_id            : arg1,
            account_id           : arg2,
            position_id          : arg3,
            outcome              : arg4,
            stake                : arg5,
            gross_payout         : arg6,
            cash_paid            : arg7,
            voucher_returned     : arg8,
            event_ts             : arg9,
            settlement_coin_type : 0x1::type_name::with_defining_ids<T0>(),
        };
        0x2::event::emit<VoucherParlayPositionSettled>(v0);
    }

    public(friend) fun emit_voucher_pause_changed(arg0: address, arg1: bool) {
        let v0 = VoucherPauseChanged{
            market_registry_id : arg0,
            paused             : arg1,
        };
        0x2::event::emit<VoucherPauseChanged>(v0);
    }

    public(friend) fun emit_voucher_position_created(arg0: address, arg1: u64, arg2: 0x2::object::ID, arg3: u64) {
        let v0 = VoucherPositionCreated{
            market_registry_id : arg0,
            position_id        : arg1,
            account_id         : arg2,
            event_ts           : arg3,
        };
        0x2::event::emit<VoucherPositionCreated>(v0);
    }

    public(friend) fun emit_voucher_position_settled<T0>(arg0: address, arg1: 0x2::object::ID, arg2: u64, arg3: u64, arg4: vector<u8>, arg5: 0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::outcome::Outcome, arg6: u64, arg7: u64, arg8: u64, arg9: u64, arg10: u64) {
        let v0 = VoucherPositionSettled{
            market_registry_id   : arg0,
            account_id           : arg1,
            position_id          : arg2,
            market_key           : arg3,
            market_id            : arg4,
            outcome              : arg5,
            filled_cost          : arg6,
            gross_payout         : arg7,
            cash_paid            : arg8,
            voucher_returned     : arg9,
            event_ts             : arg10,
            settlement_coin_type : 0x1::type_name::with_defining_ids<T0>(),
        };
        0x2::event::emit<VoucherPositionSettled>(v0);
    }

    public(friend) fun emit_voucher_released<T0>(arg0: address, arg1: 0x2::object::ID, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64) {
        let v0 = VoucherReleased{
            market_registry_id   : arg0,
            account_id           : arg1,
            order_id             : arg2,
            amount               : arg3,
            available            : arg4,
            reserved             : arg5,
            event_ts             : arg6,
            settlement_coin_type : 0x1::type_name::with_defining_ids<T0>(),
        };
        0x2::event::emit<VoucherReleased>(v0);
    }

    public(friend) fun emit_voucher_reserved<T0>(arg0: address, arg1: 0x2::object::ID, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64) {
        let v0 = VoucherReserved{
            market_registry_id   : arg0,
            account_id           : arg1,
            order_id             : arg2,
            amount               : arg3,
            available            : arg4,
            reserved             : arg5,
            event_ts             : arg6,
            settlement_coin_type : 0x1::type_name::with_defining_ids<T0>(),
        };
        0x2::event::emit<VoucherReserved>(v0);
    }

    public(friend) fun emit_voucher_restored<T0>(arg0: address, arg1: 0x2::object::ID, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64) {
        let v0 = VoucherRestored{
            market_registry_id   : arg0,
            account_id           : arg1,
            position_id          : arg2,
            amount               : arg3,
            available            : arg4,
            reserved             : arg5,
            event_ts             : arg6,
            settlement_coin_type : 0x1::type_name::with_defining_ids<T0>(),
        };
        0x2::event::emit<VoucherRestored>(v0);
    }

    public(friend) fun emit_voucher_revoked<T0>(arg0: address, arg1: 0x2::object::ID, arg2: u64, arg3: u64, arg4: u64, arg5: u64) {
        let v0 = VoucherRevoked{
            market_registry_id   : arg0,
            account_id           : arg1,
            amount               : arg2,
            available            : arg3,
            reserved             : arg4,
            event_ts             : arg5,
            settlement_coin_type : 0x1::type_name::with_defining_ids<T0>(),
        };
        0x2::event::emit<VoucherRevoked>(v0);
    }

    // decompiled from Move bytecode v7
}

