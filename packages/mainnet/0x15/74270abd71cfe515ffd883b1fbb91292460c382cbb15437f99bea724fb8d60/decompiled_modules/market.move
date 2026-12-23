module 0x1574270abd71cfe515ffd883b1fbb91292460c382cbb15437f99bea724fb8d60::market {
    struct PredictionMarket has store, key {
        id: 0x2::object::UID,
        creator: address,
        question: 0x1::string::String,
        category: 0x1::string::String,
        outcomes: vector<0x1::string::String>,
        outcome_pools: vector<u64>,
        outcome_shares: vector<u64>,
        total_collateral: 0x2::balance::Balance<0x2::sui::SUI>,
        fee_balance: 0x2::balance::Balance<0x2::sui::SUI>,
        total_volume_mist: u64,
        fee_bps: u16,
        close_time_ms: u64,
        resolved: bool,
        refund_mode: bool,
        winning_outcome: 0x1::option::Option<u64>,
    }

    struct MarketResolverCap has store, key {
        id: 0x2::object::UID,
        market_id: 0x2::object::ID,
    }

    struct OutcomePosition has store, key {
        id: 0x2::object::UID,
        market_id: 0x2::object::ID,
        outcome_index: u64,
        outcome_label: 0x1::string::String,
        shares: u64,
        cost_mist: u64,
    }

    struct MarketCreatedEvent has copy, drop {
        market_id: 0x2::object::ID,
        creator: address,
        question: 0x1::string::String,
        category: 0x1::string::String,
        outcome_count: u64,
        fee_bps: u16,
        close_time_ms: u64,
    }

    struct SharesPurchasedEvent has copy, drop {
        market_id: 0x2::object::ID,
        position_id: 0x2::object::ID,
        buyer: address,
        outcome_index: u64,
        cost_mist: u64,
        shares: u64,
    }

    struct MarketResolvedEvent has copy, drop {
        market_id: 0x2::object::ID,
        winning_outcome: u64,
        total_pool_mist: u64,
    }

    struct WinningsRedeemedEvent has copy, drop {
        market_id: 0x2::object::ID,
        position_id: 0x2::object::ID,
        redeemer: address,
        outcome_index: u64,
        payout_mist: u64,
    }

    struct FeesWithdrawnEvent has copy, drop {
        market_id: 0x2::object::ID,
        recipient: address,
        amount_mist: u64,
    }

    struct PositionRefundedEvent has copy, drop {
        market_id: 0x2::object::ID,
        position_id: 0x2::object::ID,
        redeemer: address,
        outcome_index: u64,
        refund_mist: u64,
    }

    struct PositionBurnedEvent has copy, drop {
        market_id: 0x2::object::ID,
        position_id: 0x2::object::ID,
        outcome_index: u64,
    }

    public fun burn_losing_position(arg0: &PredictionMarket, arg1: OutcomePosition) {
        assert!(arg0.resolved, 4);
        assert!(arg1.market_id == 0x2::object::id<PredictionMarket>(arg0), 8);
        assert!(arg1.outcome_index != *0x1::option::borrow<u64>(&arg0.winning_outcome), 15);
        assert!(!arg0.refund_mode, 11);
        let OutcomePosition {
            id            : v0,
            market_id     : _,
            outcome_index : v2,
            outcome_label : _,
            shares        : _,
            cost_mist     : _,
        } = arg1;
        0x2::object::delete(v0);
        let v6 = PositionBurnedEvent{
            market_id     : 0x2::object::id<PredictionMarket>(arg0),
            position_id   : 0x2::object::id<OutcomePosition>(&arg1),
            outcome_index : v2,
        };
        0x2::event::emit<PositionBurnedEvent>(v6);
    }

    public fun buy_shares(arg0: &mut PredictionMarket, arg1: u64, arg2: 0x2::coin::Coin<0x2::sui::SUI>, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : OutcomePosition {
        assert!(!arg0.resolved, 3);
        if (arg0.close_time_ms > 0) {
            assert!(0x2::clock::timestamp_ms(arg4) < arg0.close_time_ms, 12);
        };
        assert!(arg1 < 0x1::vector::length<0x1::string::String>(&arg0.outcomes), 2);
        let v0 = 0x2::coin::value<0x2::sui::SUI>(&arg2);
        assert!(v0 > 0, 5);
        let v1 = quote_shares(arg0, arg1, v0);
        assert!(v1 >= arg3, 6);
        let v2 = (((v0 as u128) * (arg0.fee_bps as u128) / 10000) as u64);
        let v3 = 0x2::coin::into_balance<0x2::sui::SUI>(arg2);
        if (v2 > 0) {
            0x2::balance::join<0x2::sui::SUI>(&mut arg0.fee_balance, 0x2::balance::split<0x2::sui::SUI>(&mut v3, v2));
        };
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.total_collateral, v3);
        let v4 = 0x1::vector::borrow_mut<u64>(&mut arg0.outcome_pools, arg1);
        *v4 = *v4 + v0 - v2;
        let v5 = 0x1::vector::borrow_mut<u64>(&mut arg0.outcome_shares, arg1);
        *v5 = *v5 + v1;
        arg0.total_volume_mist = arg0.total_volume_mist + v0;
        let v6 = OutcomePosition{
            id            : 0x2::object::new(arg5),
            market_id     : 0x2::object::id<PredictionMarket>(arg0),
            outcome_index : arg1,
            outcome_label : *0x1::vector::borrow<0x1::string::String>(&arg0.outcomes, arg1),
            shares        : v1,
            cost_mist     : v0,
        };
        let v7 = SharesPurchasedEvent{
            market_id     : 0x2::object::id<PredictionMarket>(arg0),
            position_id   : 0x2::object::id<OutcomePosition>(&v6),
            buyer         : 0x2::tx_context::sender(arg5),
            outcome_index : arg1,
            cost_mist     : v0,
            shares        : v1,
        };
        0x2::event::emit<SharesPurchasedEvent>(v7);
        v6
    }

    public fun create_market(arg0: address, arg1: 0x1::string::String, arg2: 0x1::string::String, arg3: vector<0x1::string::String>, arg4: u16, arg5: u64, arg6: &mut 0x2::tx_context::TxContext) : MarketResolverCap {
        let v0 = 0x1::vector::length<0x1::string::String>(&arg3);
        assert!(v0 >= 2 && v0 <= 8, 1);
        assert!(arg4 <= 500, 10);
        let v1 = vector[];
        let v2 = vector[];
        let v3 = 0;
        while (v3 < v0) {
            0x1::vector::push_back<u64>(&mut v1, 0);
            0x1::vector::push_back<u64>(&mut v2, 0);
            v3 = v3 + 1;
        };
        let v4 = PredictionMarket{
            id                : 0x2::object::new(arg6),
            creator           : arg0,
            question          : arg1,
            category          : arg2,
            outcomes          : arg3,
            outcome_pools     : v1,
            outcome_shares    : v2,
            total_collateral  : 0x2::balance::zero<0x2::sui::SUI>(),
            fee_balance       : 0x2::balance::zero<0x2::sui::SUI>(),
            total_volume_mist : 0,
            fee_bps           : arg4,
            close_time_ms     : arg5,
            resolved          : false,
            refund_mode       : false,
            winning_outcome   : 0x1::option::none<u64>(),
        };
        let v5 = 0x2::object::id<PredictionMarket>(&v4);
        let v6 = MarketCreatedEvent{
            market_id     : v5,
            creator       : arg0,
            question      : v4.question,
            category      : v4.category,
            outcome_count : v0,
            fee_bps       : arg4,
            close_time_ms : arg5,
        };
        0x2::event::emit<MarketCreatedEvent>(v6);
        0x2::transfer::public_share_object<PredictionMarket>(v4);
        MarketResolverCap{
            id        : 0x2::object::new(arg6),
            market_id : v5,
        }
    }

    public fun fee_balance_value(arg0: &PredictionMarket) : u64 {
        0x2::balance::value<0x2::sui::SUI>(&arg0.fee_balance)
    }

    public fun is_resolved(arg0: &PredictionMarket) : bool {
        arg0.resolved
    }

    public fun position_outcome_index(arg0: &OutcomePosition) : u64 {
        arg0.outcome_index
    }

    public fun position_shares(arg0: &OutcomePosition) : u64 {
        arg0.shares
    }

    public fun quote_shares(arg0: &PredictionMarket, arg1: u64, arg2: u64) : u64 {
        assert!(arg1 < 0x1::vector::length<0x1::string::String>(&arg0.outcomes), 2);
        if (arg2 == 0) {
            return 0
        };
        let v0 = arg2 - (((arg2 as u128) * (arg0.fee_bps as u128) / 10000) as u64);
        let v1 = 0;
        let v2 = 0;
        while (v2 < 0x1::vector::length<u64>(&arg0.outcome_pools)) {
            v1 = v1 + (*0x1::vector::borrow<u64>(&arg0.outcome_pools, v2) as u128) + (1000000000 as u128);
            v2 = v2 + 1;
        };
        let v3 = (v0 as u128) * v1 / ((*0x1::vector::borrow<u64>(&arg0.outcome_pools, arg1) as u128) + (1000000000 as u128) + (v0 as u128));
        if (v3 == 0) {
            v0
        } else {
            (v3 as u64)
        }
    }

    public fun redeem_winnings(arg0: &mut PredictionMarket, arg1: OutcomePosition, arg2: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0x2::sui::SUI> {
        assert!(arg0.resolved, 4);
        assert!(arg1.market_id == 0x2::object::id<PredictionMarket>(arg0), 8);
        let v0 = *0x1::option::borrow<u64>(&arg0.winning_outcome);
        assert!(arg1.outcome_index == v0, 9);
        let OutcomePosition {
            id            : v1,
            market_id     : _,
            outcome_index : v3,
            outcome_label : _,
            shares        : v5,
            cost_mist     : _,
        } = arg1;
        0x2::object::delete(v1);
        let v7 = *0x1::vector::borrow<u64>(&arg0.outcome_shares, v0);
        let v8 = 0x2::balance::value<0x2::sui::SUI>(&arg0.total_collateral);
        assert!(v7 > 0 && v8 > 0, 11);
        let v9 = (v8 as u128) * (v5 as u128) / (v7 as u128);
        let v10 = if (v9 > (v8 as u128)) {
            v8
        } else {
            (v9 as u64)
        };
        let v11 = 0x1::vector::borrow_mut<u64>(&mut arg0.outcome_shares, v0);
        *v11 = *v11 - v5;
        let v12 = WinningsRedeemedEvent{
            market_id     : 0x2::object::id<PredictionMarket>(arg0),
            position_id   : 0x2::object::id<OutcomePosition>(&arg1),
            redeemer      : 0x2::tx_context::sender(arg2),
            outcome_index : v3,
            payout_mist   : v10,
        };
        0x2::event::emit<WinningsRedeemedEvent>(v12);
        0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg0.total_collateral, v10), arg2)
    }

    public fun refund_position(arg0: &mut PredictionMarket, arg1: OutcomePosition, arg2: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0x2::sui::SUI> {
        assert!(arg0.resolved, 4);
        assert!(arg1.market_id == 0x2::object::id<PredictionMarket>(arg0), 8);
        assert!(arg0.refund_mode, 14);
        let OutcomePosition {
            id            : v0,
            market_id     : _,
            outcome_index : v2,
            outcome_label : _,
            shares        : v4,
            cost_mist     : _,
        } = arg1;
        0x2::object::delete(v0);
        let v6 = *0x1::vector::borrow<u64>(&arg0.outcome_shares, v2);
        let v7 = *0x1::vector::borrow<u64>(&arg0.outcome_pools, v2);
        let v8 = 0x2::balance::value<0x2::sui::SUI>(&arg0.total_collateral);
        let v9 = if (v6 > 0) {
            if (v7 > 0) {
                v8 > 0
            } else {
                false
            }
        } else {
            false
        };
        assert!(v9, 11);
        let v10 = (v7 as u128) * (v4 as u128) / (v6 as u128);
        let v11 = if (v10 > (v7 as u128)) {
            v7
        } else {
            (v10 as u64)
        };
        let v12 = v11;
        if (v11 > v8) {
            v12 = v8;
        };
        let v13 = 0x1::vector::borrow_mut<u64>(&mut arg0.outcome_shares, v2);
        *v13 = *v13 - v4;
        let v14 = 0x1::vector::borrow_mut<u64>(&mut arg0.outcome_pools, v2);
        *v14 = *v14 - v12;
        let v15 = PositionRefundedEvent{
            market_id     : 0x2::object::id<PredictionMarket>(arg0),
            position_id   : 0x2::object::id<OutcomePosition>(&arg1),
            redeemer      : 0x2::tx_context::sender(arg2),
            outcome_index : v2,
            refund_mist   : v12,
        };
        0x2::event::emit<PositionRefundedEvent>(v15);
        0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg0.total_collateral, v12), arg2)
    }

    public fun resolve_market(arg0: &mut PredictionMarket, arg1: &MarketResolverCap, arg2: u64) {
        assert!(arg1.market_id == 0x2::object::id<PredictionMarket>(arg0), 7);
        assert!(!arg0.resolved, 3);
        assert!(arg2 < 0x1::vector::length<0x1::string::String>(&arg0.outcomes), 2);
        arg0.resolved = true;
        arg0.refund_mode = *0x1::vector::borrow<u64>(&arg0.outcome_shares, arg2) == 0;
        arg0.winning_outcome = 0x1::option::some<u64>(arg2);
        let v0 = MarketResolvedEvent{
            market_id       : 0x2::object::id<PredictionMarket>(arg0),
            winning_outcome : arg2,
            total_pool_mist : 0x2::balance::value<0x2::sui::SUI>(&arg0.total_collateral),
        };
        0x2::event::emit<MarketResolvedEvent>(v0);
    }

    public fun total_collateral_value(arg0: &PredictionMarket) : u64 {
        0x2::balance::value<0x2::sui::SUI>(&arg0.total_collateral)
    }

    public fun withdraw_fees(arg0: &mut PredictionMarket, arg1: &MarketResolverCap, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0x2::sui::SUI> {
        assert!(arg1.market_id == 0x2::object::id<PredictionMarket>(arg0), 7);
        let v0 = 0x2::balance::value<0x2::sui::SUI>(&arg0.fee_balance);
        let v1 = if (arg2 == 0) {
            v0
        } else {
            arg2
        };
        assert!(v1 > 0 && v1 <= v0, 13);
        let v2 = FeesWithdrawnEvent{
            market_id   : 0x2::object::id<PredictionMarket>(arg0),
            recipient   : 0x2::tx_context::sender(arg3),
            amount_mist : v1,
        };
        0x2::event::emit<FeesWithdrawnEvent>(v2);
        0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg0.fee_balance, v1), arg3)
    }

    // decompiled from Move bytecode v7
}

