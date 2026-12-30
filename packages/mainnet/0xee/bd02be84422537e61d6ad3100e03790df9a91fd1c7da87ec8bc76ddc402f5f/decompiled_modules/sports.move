module 0xec6d86145fb802d0ef2a4baf7eb7b4a7305a73ddf5eb2596355644ea5349e690::sports {
    struct SettlementCap has key {
        id: 0x2::object::UID,
    }

    struct OracleConfig has key {
        id: 0x2::object::UID,
        public_key: vector<u8>,
    }

    struct RevenueConfig has key {
        id: 0x2::object::UID,
        recipient: address,
        fee_bps: u64,
    }

    struct Offer<phantom T0> has key {
        id: 0x2::object::UID,
        creator: address,
        event_id: vector<u8>,
        event_name: vector<u8>,
        home_team: vector<u8>,
        away_team: vector<u8>,
        league_name: vector<u8>,
        sport_name: vector<u8>,
        market_type: vector<u8>,
        prediction: u8,
        odds_bps: u64,
        taker_stake_required: u64,
        match_start_ms: u64,
        expires_at_ms: u64,
        maker_stake: 0x2::balance::Balance<T0>,
        taker_stake: 0x2::balance::Balance<T0>,
        taker: address,
        status: u8,
    }

    struct AccumulatorLeg has copy, drop, store {
        event_id: vector<u8>,
        event_name: vector<u8>,
        home_team: vector<u8>,
        away_team: vector<u8>,
        league_name: vector<u8>,
        sport_name: vector<u8>,
        market_type: vector<u8>,
        prediction: u8,
        odds_bps: u64,
        match_start_ms: u64,
    }

    struct AccumulatorOffer<phantom T0> has key {
        id: 0x2::object::UID,
        creator: address,
        legs: vector<AccumulatorLeg>,
        combined_odds_bps: u64,
        taker_stake_required: u64,
        expires_at_ms: u64,
        maker_stake: 0x2::balance::Balance<T0>,
        taker_stake: 0x2::balance::Balance<T0>,
        taker: address,
        status: u8,
    }

    struct HouseMarketLine has copy, drop, store {
        event_id: vector<u8>,
        event_name: vector<u8>,
        home_team: vector<u8>,
        away_team: vector<u8>,
        league_name: vector<u8>,
        sport_name: vector<u8>,
        market_type: vector<u8>,
        selection: u8,
        odds_bps: u64,
        match_start_ms: u64,
        expires_at_ms: u64,
        active: bool,
    }

    struct HouseMarketBook has key {
        id: 0x2::object::UID,
        lines: vector<HouseMarketLine>,
        paused: bool,
    }

    struct HouseBank<phantom T0> has key {
        id: 0x2::object::UID,
        vault: 0x2::balance::Balance<T0>,
        locked_liability: u64,
        max_bet: u64,
        max_liability: u64,
        paused: bool,
    }

    struct HouseBet<phantom T0> has key {
        id: 0x2::object::UID,
        bank_id: 0x2::object::ID,
        player: address,
        legs: vector<AccumulatorLeg>,
        combined_odds_bps: u64,
        stake: 0x2::balance::Balance<T0>,
        stake_amount: u64,
        locked_liability: u64,
        status: u8,
    }

    struct HouseMarketBookCreatedEvent has copy, drop {
        book_id: 0x2::object::ID,
        operator: address,
    }

    struct HouseMarketLineUpdatedEvent has copy, drop {
        book_id: 0x2::object::ID,
        line_index: u64,
        event_id: vector<u8>,
        market_type: vector<u8>,
        selection: u8,
        odds_bps: u64,
        active: bool,
    }

    struct HouseBankCreatedEvent has copy, drop {
        bank_id: 0x2::object::ID,
        max_bet: u64,
        max_liability: u64,
    }

    struct HouseBankFundedEvent has copy, drop {
        bank_id: 0x2::object::ID,
        amount: u64,
        vault_balance: u64,
    }

    struct HouseBetPlacedEvent has copy, drop {
        bet_id: 0x2::object::ID,
        bank_id: 0x2::object::ID,
        player: address,
        leg_count: u64,
        stake: u64,
        combined_odds_bps: u64,
        locked_liability: u64,
    }

    struct HouseBetSettledEvent has copy, drop {
        bet_id: 0x2::object::ID,
        player: address,
        won: bool,
        outcomes: vector<u8>,
        gross_profit: u64,
        fee: u64,
        payout: u64,
    }

    struct HouseBetVoidedEvent has copy, drop {
        bet_id: 0x2::object::ID,
        player: address,
        void_leg_index: u64,
        void_reason: u8,
        refund: u64,
    }

    struct HouseBankWithdrawalEvent has copy, drop {
        bank_id: 0x2::object::ID,
        amount: u64,
    }

    struct OfferCreatedEvent has copy, drop {
        offer_id: 0x2::object::ID,
        creator: address,
        match_start_ms: u64,
        expires_at_ms: u64,
        maker_stake: u64,
        taker_stake: u64,
        odds_bps: u64,
    }

    struct OfferAcceptedEvent has copy, drop {
        offer_id: 0x2::object::ID,
        taker: address,
        taker_stake: u64,
    }

    struct OfferSettledEvent has copy, drop {
        offer_id: 0x2::object::ID,
        winner: address,
        outcome: u8,
        payout: u64,
        fee: u64,
    }

    struct OracleKeyChangeEvent has copy, drop {
        old_key: vector<u8>,
        new_key: vector<u8>,
    }

    struct RevenueEvent has copy, drop {
        offer_id: 0x2::object::ID,
        recipient: address,
        fee_bps: u64,
        fee: u64,
    }

    struct OfferCancelledEvent has copy, drop {
        offer_id: 0x2::object::ID,
        creator: address,
    }

    struct OfferExpiredEvent has copy, drop {
        offer_id: 0x2::object::ID,
        caller: address,
    }

    struct AccumulatorOfferCreatedEvent has copy, drop {
        offer_id: 0x2::object::ID,
        creator: address,
        leg_count: u64,
        combined_odds_bps: u64,
        first_match_start_ms: u64,
        expires_at_ms: u64,
        maker_stake: u64,
        taker_stake: u64,
    }

    struct AccumulatorOfferAcceptedEvent has copy, drop {
        offer_id: 0x2::object::ID,
        taker: address,
        taker_stake: u64,
    }

    struct AccumulatorOfferSettledEvent has copy, drop {
        offer_id: 0x2::object::ID,
        winner: address,
        outcomes: vector<u8>,
        payout: u64,
        fee: u64,
    }

    struct AccumulatorOfferRefundedEvent has copy, drop {
        offer_id: 0x2::object::ID,
        void_leg_index: u64,
        void_reason: u8,
        maker_refund: u64,
        taker_refund: u64,
    }

    struct AccumulatorOfferCancelledEvent has copy, drop {
        offer_id: 0x2::object::ID,
        creator: address,
    }

    struct AccumulatorOfferExpiredEvent has copy, drop {
        offer_id: 0x2::object::ID,
        caller: address,
    }

    public entry fun accept_accumulator_offer<T0>(arg0: &mut AccumulatorOffer<T0>, arg1: 0x2::coin::Coin<T0>, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::clock::timestamp_ms(arg2);
        let (_, v2) = calculate_accumulator_odds(&arg0.legs);
        assert!(arg0.status == 0, 4);
        assert!(v0 < arg0.expires_at_ms, 5);
        assert!(v0 < v2, 6);
        let v3 = 0x2::tx_context::sender(arg3);
        assert!(v3 != arg0.creator, 7);
        assert!(0x2::coin::value<T0>(&arg1) == arg0.taker_stake_required, 8);
        0x2::balance::join<T0>(&mut arg0.taker_stake, 0x2::coin::into_balance<T0>(arg1));
        arg0.taker = v3;
        arg0.status = 1;
        let v4 = AccumulatorOfferAcceptedEvent{
            offer_id    : 0x2::object::uid_to_inner(&arg0.id),
            taker       : v3,
            taker_stake : 0x2::coin::value<T0>(&arg1),
        };
        0x2::event::emit<AccumulatorOfferAcceptedEvent>(v4);
    }

    public entry fun accept_offer<T0>(arg0: &mut Offer<T0>, arg1: 0x2::coin::Coin<T0>, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::clock::timestamp_ms(arg2);
        let v1 = 0x2::tx_context::sender(arg3);
        assert!(arg0.status == 0, 4);
        assert!(v0 < arg0.expires_at_ms, 5);
        assert!(v0 < arg0.match_start_ms, 6);
        assert!(v1 != arg0.creator, 7);
        assert!(0x2::coin::value<T0>(&arg1) == arg0.taker_stake_required, 8);
        0x2::balance::join<T0>(&mut arg0.taker_stake, 0x2::coin::into_balance<T0>(arg1));
        arg0.taker = v1;
        arg0.status = 1;
        let v2 = OfferAcceptedEvent{
            offer_id    : 0x2::object::uid_to_inner(&arg0.id),
            taker       : v1,
            taker_stake : 0x2::coin::value<T0>(&arg1),
        };
        0x2::event::emit<OfferAcceptedEvent>(v2);
    }

    fun accumulator_taker_stake(arg0: u64, arg1: u64) : u64 {
        assert!(arg1 > 10000, 0);
        let v0 = (arg0 as u128) * ((arg1 - 10000) as u128);
        assert!(v0 % (10000 as u128) == 0, 0);
        let v1 = v0 / (10000 as u128);
        assert!(v1 > 0 && v1 <= 18446744073709551615, 0);
        (v1 as u64)
    }

    fun calculate_accumulator_odds(arg0: &vector<AccumulatorLeg>) : (u64, u64) {
        let v0 = 0x1::vector::length<AccumulatorLeg>(arg0);
        assert!(v0 >= 2 && v0 <= 10, 15);
        let v1 = 10000;
        let v2 = 0x1::vector::borrow<AccumulatorLeg>(arg0, 0).match_start_ms;
        let v3 = 0;
        while (v3 < v0) {
            let v4 = 0x1::vector::borrow<AccumulatorLeg>(arg0, v3);
            let v5 = if (0x1::vector::length<u8>(&v4.event_id) > 0) {
                if (valid_market_selection(&v4.market_type, &v4.sport_name, v4.prediction)) {
                    if (v4.odds_bps >= 10000) {
                        v4.odds_bps <= 100000
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            };
            assert!(v5, 15);
            if (v4.match_start_ms < v2) {
                v2 = v4.match_start_ms;
            };
            let v6 = 0;
            while (v6 < v3) {
                assert!(0x1::vector::borrow<AccumulatorLeg>(arg0, v6).event_id != v4.event_id, 16);
                v6 = v6 + 1;
            };
            let v7 = (v1 as u128) * (v4.odds_bps as u128) / (10000 as u128);
            v1 = (v7 as u64);
            v3 = v3 + 1;
        };
        (v1, v2)
    }

    public entry fun cancel_accumulator_offer<T0>(arg0: AccumulatorOffer<T0>, arg1: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.status == 0, 4);
        assert!(0x2::tx_context::sender(arg1) == arg0.creator, 9);
        let AccumulatorOffer {
            id                   : v0,
            creator              : v1,
            legs                 : _,
            combined_odds_bps    : _,
            taker_stake_required : _,
            expires_at_ms        : _,
            maker_stake          : v6,
            taker_stake          : v7,
            taker                : _,
            status               : _,
        } = arg0;
        let v10 = v0;
        0x2::balance::destroy_zero<T0>(v7);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(v6, arg1), v1);
        0x2::object::delete(v10);
        let v11 = AccumulatorOfferCancelledEvent{
            offer_id : 0x2::object::uid_to_inner(&v10),
            creator  : v1,
        };
        0x2::event::emit<AccumulatorOfferCancelledEvent>(v11);
    }

    public entry fun cancel_house_bet<T0>(arg0: HouseBet<T0>, arg1: &mut HouseBank<T0>, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::clock::timestamp_ms(arg2);
        assert!(arg0.status == 0, 21);
        assert!(0x2::tx_context::sender(arg3) == arg0.player, 9);
        assert!(0x2::object::uid_to_inner(&arg1.id) == arg0.bank_id, 21);
        let (_, v2, _) = house_legs_from_snapshot(&arg0.legs);
        assert!(v0 < v2, 6);
        assert!(v2 - v0 >= 900000, 23);
        assert!(arg1.locked_liability >= arg0.locked_liability, 20);
        arg1.locked_liability = arg1.locked_liability - arg0.locked_liability;
        let HouseBet {
            id                : v4,
            bank_id           : _,
            player            : v6,
            legs              : _,
            combined_odds_bps : _,
            stake             : v9,
            stake_amount      : v10,
            locked_liability  : _,
            status            : _,
        } = arg0;
        let v13 = v9;
        let v14 = v4;
        let v15 = (((v10 as u128) * (500 as u128) / (10000 as u128)) as u64);
        if (v15 > 0) {
            0x2::balance::join<T0>(&mut arg1.vault, 0x2::balance::split<T0>(&mut v13, v15));
        };
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(v13, arg3), v6);
        0x2::object::delete(v14);
        let v16 = HouseBetVoidedEvent{
            bet_id         : 0x2::object::uid_to_inner(&v14),
            player         : v6,
            void_leg_index : 0,
            void_reason    : 0,
            refund         : 0x2::balance::value<T0>(&v13),
        };
        0x2::event::emit<HouseBetVoidedEvent>(v16);
    }

    public entry fun cancel_offer<T0>(arg0: Offer<T0>, arg1: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.status == 0, 4);
        assert!(0x2::tx_context::sender(arg1) == arg0.creator, 9);
        let Offer {
            id                   : v0,
            creator              : v1,
            event_id             : _,
            event_name           : _,
            home_team            : _,
            away_team            : _,
            league_name          : _,
            sport_name           : _,
            market_type          : _,
            prediction           : _,
            odds_bps             : _,
            taker_stake_required : _,
            match_start_ms       : _,
            expires_at_ms        : _,
            maker_stake          : v14,
            taker_stake          : v15,
            taker                : _,
            status               : _,
        } = arg0;
        let v18 = v0;
        0x2::balance::destroy_zero<T0>(v15);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(v14, arg1), v1);
        0x2::object::delete(v18);
        let v19 = OfferCancelledEvent{
            offer_id : 0x2::object::uid_to_inner(&v18),
            creator  : v1,
        };
        0x2::event::emit<OfferCancelledEvent>(v19);
    }

    public entry fun create_accumulator_offer<T0>(arg0: vector<AccumulatorLeg>, arg1: u64, arg2: 0x2::coin::Coin<T0>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::clock::timestamp_ms(arg3);
        let (v1, v2) = calculate_accumulator_odds(&arg0);
        assert!(v2 > v0, 6);
        assert!(arg1 > v0 && arg1 <= v2, 22);
        let v3 = 0x2::coin::value<T0>(&arg2);
        assert!(v3 > 0, 0);
        let v4 = accumulator_taker_stake(v3, v1);
        let v5 = 0x2::tx_context::sender(arg4);
        let v6 = 0x2::object::new(arg4);
        let v7 = AccumulatorOffer<T0>{
            id                   : v6,
            creator              : v5,
            legs                 : arg0,
            combined_odds_bps    : v1,
            taker_stake_required : v4,
            expires_at_ms        : arg1,
            maker_stake          : 0x2::coin::into_balance<T0>(arg2),
            taker_stake          : 0x2::balance::zero<T0>(),
            taker                : @0x0,
            status               : 0,
        };
        let v8 = AccumulatorOfferCreatedEvent{
            offer_id             : 0x2::object::uid_to_inner(&v6),
            creator              : v5,
            leg_count            : 0x1::vector::length<AccumulatorLeg>(&arg0),
            combined_odds_bps    : v1,
            first_match_start_ms : v2,
            expires_at_ms        : arg1,
            maker_stake          : v3,
            taker_stake          : v4,
        };
        0x2::event::emit<AccumulatorOfferCreatedEvent>(v8);
        0x2::transfer::share_object<AccumulatorOffer<T0>>(v7);
    }

    public entry fun create_house_bank<T0>(arg0: u64, arg1: u64, arg2: &SettlementCap, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(arg0 > 0 && arg1 >= arg0, 21);
        let v0 = HouseBank<T0>{
            id               : 0x2::object::new(arg3),
            vault            : 0x2::balance::zero<T0>(),
            locked_liability : 0,
            max_bet          : arg0,
            max_liability    : arg1,
            paused           : true,
        };
        let v1 = HouseBankCreatedEvent{
            bank_id       : 0x2::object::uid_to_inner(&v0.id),
            max_bet       : arg0,
            max_liability : arg1,
        };
        0x2::event::emit<HouseBankCreatedEvent>(v1);
        0x2::transfer::share_object<HouseBank<T0>>(v0);
    }

    public entry fun create_house_market_book(arg0: &SettlementCap, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = HouseMarketBook{
            id     : 0x2::object::new(arg1),
            lines  : 0x1::vector::empty<HouseMarketLine>(),
            paused : true,
        };
        let v1 = HouseMarketBookCreatedEvent{
            book_id  : 0x2::object::uid_to_inner(&v0.id),
            operator : 0x2::tx_context::sender(arg1),
        };
        0x2::event::emit<HouseMarketBookCreatedEvent>(v1);
        0x2::transfer::share_object<HouseMarketBook>(v0);
    }

    public entry fun create_offer<T0>(arg0: vector<u8>, arg1: vector<u8>, arg2: vector<u8>, arg3: vector<u8>, arg4: vector<u8>, arg5: vector<u8>, arg6: vector<u8>, arg7: u8, arg8: u64, arg9: u64, arg10: u64, arg11: u64, arg12: 0x2::coin::Coin<T0>, arg13: &0x2::clock::Clock, arg14: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::clock::timestamp_ms(arg13);
        let v1 = 0x2::coin::value<T0>(&arg12);
        assert!(v1 > 0 && arg11 > 0, 0);
        let v2 = if (arg9 > v0) {
            if (arg10 > v0) {
                arg10 <= arg9
            } else {
                false
            }
        } else {
            false
        };
        assert!(v2, 1);
        assert!(valid_market_selection(&arg6, &arg5, arg7), 3);
        assert!(arg8 >= 10000 && arg8 <= 100000, 2);
        let v3 = 0x2::tx_context::sender(arg14);
        let v4 = Offer<T0>{
            id                   : 0x2::object::new(arg14),
            creator              : v3,
            event_id             : arg0,
            event_name           : arg1,
            home_team            : arg2,
            away_team            : arg3,
            league_name          : arg4,
            sport_name           : arg5,
            market_type          : arg6,
            prediction           : arg7,
            odds_bps             : arg8,
            taker_stake_required : arg11,
            match_start_ms       : arg9,
            expires_at_ms        : arg10,
            maker_stake          : 0x2::coin::into_balance<T0>(arg12),
            taker_stake          : 0x2::balance::zero<T0>(),
            taker                : @0x0,
            status               : 0,
        };
        let v5 = OfferCreatedEvent{
            offer_id       : 0x2::object::uid_to_inner(&v4.id),
            creator        : v3,
            match_start_ms : arg9,
            expires_at_ms  : arg10,
            maker_stake    : v1,
            taker_stake    : arg11,
            odds_bps       : arg8,
        };
        0x2::event::emit<OfferCreatedEvent>(v5);
        0x2::transfer::share_object<Offer<T0>>(v4);
    }

    public entry fun expire_accumulator_offer<T0>(arg0: AccumulatorOffer<T0>, arg1: &0x2::clock::Clock, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.status == 0, 4);
        assert!(0x2::clock::timestamp_ms(arg1) >= arg0.expires_at_ms, 5);
        let AccumulatorOffer {
            id                   : v0,
            creator              : v1,
            legs                 : _,
            combined_odds_bps    : _,
            taker_stake_required : _,
            expires_at_ms        : _,
            maker_stake          : v6,
            taker_stake          : v7,
            taker                : _,
            status               : _,
        } = arg0;
        let v10 = v0;
        0x2::balance::destroy_zero<T0>(v7);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(v6, arg2), v1);
        0x2::object::delete(v10);
        let v11 = AccumulatorOfferExpiredEvent{
            offer_id : 0x2::object::uid_to_inner(&v10),
            caller   : 0x2::tx_context::sender(arg2),
        };
        0x2::event::emit<AccumulatorOfferExpiredEvent>(v11);
    }

    public entry fun expire_offer<T0>(arg0: Offer<T0>, arg1: &0x2::clock::Clock, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.status == 0, 4);
        assert!(0x2::clock::timestamp_ms(arg1) >= arg0.expires_at_ms, 5);
        let Offer {
            id                   : v0,
            creator              : v1,
            event_id             : _,
            event_name           : _,
            home_team            : _,
            away_team            : _,
            league_name          : _,
            sport_name           : _,
            market_type          : _,
            prediction           : _,
            odds_bps             : _,
            taker_stake_required : _,
            match_start_ms       : _,
            expires_at_ms        : _,
            maker_stake          : v14,
            taker_stake          : v15,
            taker                : _,
            status               : _,
        } = arg0;
        let v18 = v0;
        0x2::balance::destroy_zero<T0>(v15);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(v14, arg2), v1);
        0x2::object::delete(v18);
        let v19 = OfferExpiredEvent{
            offer_id : 0x2::object::uid_to_inner(&v18),
            caller   : 0x2::tx_context::sender(arg2),
        };
        0x2::event::emit<OfferExpiredEvent>(v19);
    }

    public entry fun fund_house_bank<T0>(arg0: &mut HouseBank<T0>, arg1: 0x2::coin::Coin<T0>, arg2: &SettlementCap) {
        let v0 = 0x2::coin::value<T0>(&arg1);
        assert!(v0 > 0, 0);
        0x2::balance::join<T0>(&mut arg0.vault, 0x2::coin::into_balance<T0>(arg1));
        let v1 = HouseBankFundedEvent{
            bank_id       : 0x2::object::uid_to_inner(&arg0.id),
            amount        : v0,
            vault_balance : 0x2::balance::value<T0>(&arg0.vault),
        };
        0x2::event::emit<HouseBankFundedEvent>(v1);
    }

    fun house_bet_liability(arg0: u64, arg1: u64) : u64 {
        let v0 = (arg0 as u128) * ((arg1 - 10000) as u128) / (10000 as u128);
        assert!(v0 > 0 && v0 <= 18446744073709551615, 21);
        (v0 as u64)
    }

    fun house_legs(arg0: &HouseMarketBook, arg1: &vector<u64>, arg2: u64) : (vector<AccumulatorLeg>, u64, u64) {
        let v0 = 0x1::vector::length<u64>(arg1);
        assert!(v0 > 0 && v0 <= 10, 21);
        let v1 = 0x1::vector::empty<AccumulatorLeg>();
        let v2 = 10000;
        let v3 = 0;
        let v4 = 0;
        while (v4 < v0) {
            let v5 = *0x1::vector::borrow<u64>(arg1, v4);
            assert!(v5 < 0x1::vector::length<HouseMarketLine>(&arg0.lines), 21);
            let v6 = 0x1::vector::borrow<HouseMarketLine>(&arg0.lines, v5);
            let v7 = if (v6.active) {
                if (v6.expires_at_ms > arg2) {
                    if (v6.match_start_ms > arg2) {
                        if (v6.expires_at_ms <= v6.match_start_ms) {
                            if (valid_market_selection(&v6.market_type, &v6.sport_name, v6.selection)) {
                                if (v6.odds_bps >= 10000) {
                                    v6.odds_bps <= 100000
                                } else {
                                    false
                                }
                            } else {
                                false
                            }
                        } else {
                            false
                        }
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            };
            assert!(v7, 21);
            if (v4 == 0 || v6.match_start_ms < v3) {
                v3 = v6.match_start_ms;
            };
            let v8 = 0;
            while (v8 < 0x1::vector::length<AccumulatorLeg>(&v1)) {
                assert!(0x1::vector::borrow<AccumulatorLeg>(&v1, v8).event_id != v6.event_id, 16);
                v8 = v8 + 1;
            };
            let v9 = (((v2 as u128) * (v6.odds_bps as u128) / (10000 as u128)) as u64);
            v2 = v9;
            assert!(v9 <= 1000000, 21);
            0x1::vector::push_back<AccumulatorLeg>(&mut v1, market_leg(v6.event_id, v6.event_name, v6.home_team, v6.away_team, v6.league_name, v6.sport_name, v6.market_type, v6.selection, v6.odds_bps, v6.match_start_ms));
            v4 = v4 + 1;
        };
        (v1, v2, v3)
    }

    fun house_legs_from_snapshot(arg0: &vector<AccumulatorLeg>) : (u64, u64, u64) {
        let v0 = 10000;
        let v1 = 0;
        let v2 = 0;
        while (v2 < 0x1::vector::length<AccumulatorLeg>(arg0)) {
            let v3 = 0x1::vector::borrow<AccumulatorLeg>(arg0, v2);
            if (v2 == 0 || v3.match_start_ms < v1) {
                v1 = v3.match_start_ms;
            };
            let v4 = (v0 as u128) * (v3.odds_bps as u128) / (10000 as u128);
            v0 = (v4 as u64);
            v2 = v2 + 1;
        };
        (v0, v1, 0x1::vector::length<AccumulatorLeg>(arg0))
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = SettlementCap{id: 0x2::object::new(arg0)};
        0x2::transfer::transfer<SettlementCap>(v0, 0x2::tx_context::sender(arg0));
        let v1 = OracleConfig{
            id         : 0x2::object::new(arg0),
            public_key : b"",
        };
        0x2::transfer::share_object<OracleConfig>(v1);
        let v2 = RevenueConfig{
            id        : 0x2::object::new(arg0),
            recipient : @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4,
            fee_bps   : 250,
        };
        0x2::transfer::share_object<RevenueConfig>(v2);
    }

    fun market_leg(arg0: vector<u8>, arg1: vector<u8>, arg2: vector<u8>, arg3: vector<u8>, arg4: vector<u8>, arg5: vector<u8>, arg6: vector<u8>, arg7: u8, arg8: u64, arg9: u64) : AccumulatorLeg {
        AccumulatorLeg{
            event_id       : arg0,
            event_name     : arg1,
            home_team      : arg2,
            away_team      : arg3,
            league_name    : arg4,
            sport_name     : arg5,
            market_type    : arg6,
            prediction     : arg7,
            odds_bps       : arg8,
            match_start_ms : arg9,
        }
    }

    public entry fun place_house_accumulator<T0>(arg0: &mut HouseBank<T0>, arg1: &HouseMarketBook, arg2: vector<u64>, arg3: 0x2::coin::Coin<T0>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x1::vector::length<u64>(&arg2);
        assert!(v0 >= 2 && v0 <= 10, 15);
        place_house_bet_internal<T0>(arg0, arg1, arg2, arg3, arg4, arg5, v0);
    }

    public entry fun place_house_bet<T0>(arg0: &mut HouseBank<T0>, arg1: &HouseMarketBook, arg2: u64, arg3: 0x2::coin::Coin<T0>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x1::vector::empty<u64>();
        0x1::vector::push_back<u64>(&mut v0, arg2);
        place_house_bet_internal<T0>(arg0, arg1, v0, arg3, arg4, arg5, 1);
    }

    fun place_house_bet_internal<T0>(arg0: &mut HouseBank<T0>, arg1: &HouseMarketBook, arg2: vector<u64>, arg3: 0x2::coin::Coin<T0>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext, arg6: u64) {
        assert!(!arg1.paused && !arg0.paused, 19);
        assert!(0x1::vector::length<u64>(&arg2) == arg6, 21);
        let (v0, v1, _) = house_legs(arg1, &arg2, 0x2::clock::timestamp_ms(arg4));
        let v3 = 0x2::coin::value<T0>(&arg3);
        assert!(v3 > 0 && v3 <= arg0.max_bet, 0);
        let v4 = house_bet_liability(v3, v1);
        assert!((v3 as u128) + (v4 as u128) <= 18446744073709551615, 21);
        let v5 = (arg0.locked_liability as u128) + (v4 as u128);
        assert!(v5 <= (arg0.max_liability as u128) && v5 <= (0x2::balance::value<T0>(&arg0.vault) as u128), 20);
        arg0.locked_liability = (v5 as u64);
        let v6 = 0x2::tx_context::sender(arg5);
        let v7 = HouseBet<T0>{
            id                : 0x2::object::new(arg5),
            bank_id           : 0x2::object::uid_to_inner(&arg0.id),
            player            : v6,
            legs              : v0,
            combined_odds_bps : v1,
            stake             : 0x2::coin::into_balance<T0>(arg3),
            stake_amount      : v3,
            locked_liability  : v4,
            status            : 0,
        };
        let v8 = HouseBetPlacedEvent{
            bet_id            : 0x2::object::uid_to_inner(&v7.id),
            bank_id           : v7.bank_id,
            player            : v6,
            leg_count         : arg6,
            stake             : v3,
            combined_odds_bps : v1,
            locked_liability  : v4,
        };
        0x2::event::emit<HouseBetPlacedEvent>(v8);
        0x2::transfer::share_object<HouseBet<T0>>(v7);
    }

    public entry fun set_house_bank_paused<T0>(arg0: &mut HouseBank<T0>, arg1: bool, arg2: &SettlementCap) {
        arg0.paused = arg1;
    }

    public entry fun set_house_market_book_paused(arg0: &mut HouseMarketBook, arg1: bool, arg2: &SettlementCap) {
        arg0.paused = arg1;
    }

    public entry fun set_house_market_line(arg0: &mut HouseMarketBook, arg1: vector<u8>, arg2: vector<u8>, arg3: vector<u8>, arg4: vector<u8>, arg5: vector<u8>, arg6: vector<u8>, arg7: vector<u8>, arg8: u8, arg9: u64, arg10: u64, arg11: u64, arg12: bool, arg13: &SettlementCap, arg14: &0x2::clock::Clock) {
        let v0 = 0x2::clock::timestamp_ms(arg14);
        assert!(0x1::vector::length<u8>(&arg1) > 0 && 0x1::vector::length<u8>(&arg2) > 0, 18);
        let v1 = if (arg10 > v0) {
            if (arg11 > v0) {
                arg11 <= arg10
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 1);
        assert!(valid_market_selection(&arg7, &arg6, arg8), 18);
        assert!(arg9 >= 10000 && arg9 <= 100000, 2);
        let v2 = 0;
        let v3 = 0x1::vector::length<HouseMarketLine>(&arg0.lines);
        let v4 = false;
        while (v2 < v3) {
            let v5 = 0x1::vector::borrow_mut<HouseMarketLine>(&mut arg0.lines, v2);
            let v6 = if (v5.event_id == arg1) {
                if (v5.market_type == arg7) {
                    v5.selection == arg8
                } else {
                    false
                }
            } else {
                false
            };
            if (v6) {
                v5.event_name = arg2;
                v5.home_team = arg3;
                v5.away_team = arg4;
                v5.league_name = arg5;
                v5.sport_name = arg6;
                v5.odds_bps = arg9;
                v5.match_start_ms = arg10;
                v5.expires_at_ms = arg11;
                v5.active = arg12;
                v4 = true;
                break
            };
            v2 = v2 + 1;
        };
        if (!v4) {
            assert!(v3 < 500, 18);
            let v7 = HouseMarketLine{
                event_id       : arg1,
                event_name     : arg2,
                home_team      : arg3,
                away_team      : arg4,
                league_name    : arg5,
                sport_name     : arg6,
                market_type    : arg7,
                selection      : arg8,
                odds_bps       : arg9,
                match_start_ms : arg10,
                expires_at_ms  : arg11,
                active         : arg12,
            };
            0x1::vector::push_back<HouseMarketLine>(&mut arg0.lines, v7);
        };
        let v8 = if (v4) {
            v2
        } else {
            v3
        };
        let v9 = HouseMarketLineUpdatedEvent{
            book_id     : 0x2::object::uid_to_inner(&arg0.id),
            line_index  : v8,
            event_id    : arg1,
            market_type : arg7,
            selection   : arg8,
            odds_bps    : arg9,
            active      : arg12,
        };
        0x2::event::emit<HouseMarketLineUpdatedEvent>(v9);
    }

    public entry fun set_oracle_public_key(arg0: &mut OracleConfig, arg1: vector<u8>, arg2: &SettlementCap) {
        assert!(0x1::vector::length<u8>(&arg1) == 32, 13);
        arg0.public_key = arg1;
        let v0 = OracleKeyChangeEvent{
            old_key : arg0.public_key,
            new_key : arg0.public_key,
        };
        0x2::event::emit<OracleKeyChangeEvent>(v0);
    }

    public entry fun settle_accumulator_offer<T0>(arg0: AccumulatorOffer<T0>, arg1: vector<u8>, arg2: vector<u8>, arg3: &OracleConfig, arg4: &RevenueConfig, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x1::vector::length<AccumulatorLeg>(&arg0.legs);
        assert!(arg0.status == 1, 10);
        assert!(0x1::vector::length<u8>(&arg1) == v0, 11);
        assert!(arg4.recipient == @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4 && arg4.fee_bps == 250, 14);
        assert!(0x1::vector::length<u8>(&arg3.public_key) == 32 && 0x1::vector::length<u8>(&arg2) == 64, 12);
        let v1 = true;
        let v2 = 0;
        while (v2 < v0) {
            let v3 = *0x1::vector::borrow<u8>(&arg1, v2);
            let v4 = 0x1::vector::borrow<AccumulatorLeg>(&arg0.legs, v2);
            assert!(0x2::clock::timestamp_ms(arg5) >= v4.match_start_ms, 6);
            assert!(valid_market_outcome(&v4.market_type, v3), 11);
            if (v3 != v4.prediction) {
                v1 = false;
            };
            v2 = v2 + 1;
        };
        let v5 = 0x2::object::uid_to_inner(&arg0.id);
        let v6 = b"JASON_SPORTS_ACCUMULATOR_SETTLEMENT_V1";
        0x1::vector::append<u8>(&mut v6, 0x2::object::id_to_bytes(&v5));
        0x1::vector::append<u8>(&mut v6, 0x2::bcs::to_bytes<vector<u8>>(&arg1));
        let v7 = 0x2::hash::blake2b256(&v6);
        assert!(0x2::ed25519::ed25519_verify(&arg2, &arg3.public_key, &v7), 12);
        let AccumulatorOffer {
            id                   : v8,
            creator              : v9,
            legs                 : _,
            combined_odds_bps    : _,
            taker_stake_required : _,
            expires_at_ms        : _,
            maker_stake          : v14,
            taker_stake          : v15,
            taker                : v16,
            status               : _,
        } = arg0;
        let v18 = v14;
        let v19 = v8;
        let v20 = 0x2::object::uid_to_inner(&v19);
        0x2::balance::join<T0>(&mut v18, v15);
        let v21 = 0x2::balance::value<T0>(&v18);
        let v22 = (((v21 as u128) * (arg4.fee_bps as u128) / (10000 as u128)) as u64);
        assert!(v22 < v21, 0);
        if (v22 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut v18, v22), arg6), arg4.recipient);
        };
        let v23 = if (v1) {
            v9
        } else {
            v16
        };
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(v18, arg6), v23);
        0x2::object::delete(v19);
        let v24 = AccumulatorOfferSettledEvent{
            offer_id : v20,
            winner   : v23,
            outcomes : arg1,
            payout   : v21 - v22,
            fee      : v22,
        };
        0x2::event::emit<AccumulatorOfferSettledEvent>(v24);
        let v25 = RevenueEvent{
            offer_id  : v20,
            recipient : arg4.recipient,
            fee_bps   : arg4.fee_bps,
            fee       : v22,
        };
        0x2::event::emit<RevenueEvent>(v25);
    }

    public entry fun settle_house_bet<T0>(arg0: HouseBet<T0>, arg1: vector<u8>, arg2: vector<u8>, arg3: &mut HouseBank<T0>, arg4: &OracleConfig, arg5: &RevenueConfig, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x1::vector::length<AccumulatorLeg>(&arg0.legs);
        assert!(arg0.status == 0, 21);
        assert!(0x1::vector::length<u8>(&arg1) == v0, 11);
        assert!(0x2::object::uid_to_inner(&arg3.id) == arg0.bank_id, 21);
        assert!(arg5.recipient == @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4 && arg5.fee_bps == 250, 14);
        assert!(0x1::vector::length<u8>(&arg4.public_key) == 32 && 0x1::vector::length<u8>(&arg2) == 64, 12);
        let v1 = true;
        let v2 = 0;
        while (v2 < v0) {
            let v3 = 0x1::vector::borrow<AccumulatorLeg>(&arg0.legs, v2);
            let v4 = *0x1::vector::borrow<u8>(&arg1, v2);
            assert!(0x2::clock::timestamp_ms(arg6) >= v3.match_start_ms, 6);
            assert!(valid_market_outcome(&v3.market_type, v4), 11);
            if (v4 != v3.prediction) {
                v1 = false;
            };
            v2 = v2 + 1;
        };
        let v5 = 0x2::object::uid_to_inner(&arg0.id);
        let v6 = b"JASON_SPORTS_HOUSE_BET_SETTLEMENT_V1";
        0x1::vector::append<u8>(&mut v6, 0x2::object::id_to_bytes(&v5));
        0x1::vector::append<u8>(&mut v6, 0x2::bcs::to_bytes<vector<u8>>(&arg1));
        let v7 = 0x2::hash::blake2b256(&v6);
        assert!(0x2::ed25519::ed25519_verify(&arg2, &arg4.public_key, &v7), 12);
        assert!(arg3.locked_liability >= arg0.locked_liability, 20);
        arg3.locked_liability = arg3.locked_liability - arg0.locked_liability;
        let HouseBet {
            id                : v8,
            bank_id           : _,
            player            : v10,
            legs              : _,
            combined_odds_bps : _,
            stake             : v13,
            stake_amount      : v14,
            locked_liability  : v15,
            status            : _,
        } = arg0;
        let v17 = 0;
        let v18 = 0;
        let v19 = 0;
        if (v1) {
            v17 = v15;
            let v20 = (((v15 as u128) * (arg5.fee_bps as u128) / (10000 as u128)) as u64);
            v18 = v20;
            v19 = v14 + v15 - v20;
            if (v20 > 0) {
                0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg3.vault, v20), arg7), arg5.recipient);
            };
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg3.vault, v15 - v20), arg7), v10);
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(v13, arg7), v10);
        } else {
            0x2::balance::join<T0>(&mut arg3.vault, v13);
        };
        0x2::object::delete(v8);
        let v21 = HouseBetSettledEvent{
            bet_id       : v5,
            player       : v10,
            won          : v1,
            outcomes     : arg1,
            gross_profit : v17,
            fee          : v18,
            payout       : v19,
        };
        0x2::event::emit<HouseBetSettledEvent>(v21);
    }

    public entry fun settle_offer<T0>(arg0: Offer<T0>, arg1: u8, arg2: vector<u8>, arg3: &OracleConfig, arg4: &RevenueConfig, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.status == 1, 10);
        assert!(valid_market_outcome(&arg0.market_type, arg1), 11);
        assert!(0x2::clock::timestamp_ms(arg5) >= arg0.match_start_ms, 6);
        assert!(arg4.recipient == @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4 && arg4.fee_bps == 250, 14);
        assert!(0x1::vector::length<u8>(&arg3.public_key) == 32 && 0x1::vector::length<u8>(&arg2) == 64, 12);
        let v0 = 0x2::object::uid_to_inner(&arg0.id);
        let v1 = b"JASON_SPORTS_SETTLEMENT_V1";
        0x1::vector::append<u8>(&mut v1, 0x2::object::id_to_bytes(&v0));
        0x1::vector::push_back<u8>(&mut v1, arg1);
        0x1::vector::append<u8>(&mut v1, 0x2::bcs::to_bytes<u64>(&arg0.match_start_ms));
        let v2 = 0x2::hash::blake2b256(&v1);
        assert!(0x2::ed25519::ed25519_verify(&arg2, &arg3.public_key, &v2), 12);
        let Offer {
            id                   : v3,
            creator              : v4,
            event_id             : _,
            event_name           : _,
            home_team            : _,
            away_team            : _,
            league_name          : _,
            sport_name           : _,
            market_type          : _,
            prediction           : v12,
            odds_bps             : _,
            taker_stake_required : _,
            match_start_ms       : _,
            expires_at_ms        : _,
            maker_stake          : v17,
            taker_stake          : v18,
            taker                : v19,
            status               : _,
        } = arg0;
        let v21 = v17;
        let v22 = v3;
        let v23 = 0x2::object::uid_to_inner(&v22);
        0x2::balance::join<T0>(&mut v21, v18);
        let v24 = 0x2::balance::value<T0>(&v21);
        let v25 = v24 * arg4.fee_bps / 10000;
        assert!(v25 > 0 && v25 < v24, 0);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut v21, v25), arg6), arg4.recipient);
        let v26 = if (v12 == arg1) {
            v4
        } else {
            v19
        };
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(v21, arg6), v26);
        0x2::object::delete(v22);
        let v27 = OfferSettledEvent{
            offer_id : v23,
            winner   : v26,
            outcome  : arg1,
            payout   : v24 - v25,
            fee      : v25,
        };
        0x2::event::emit<OfferSettledEvent>(v27);
        let v28 = RevenueEvent{
            offer_id  : v23,
            recipient : arg4.recipient,
            fee_bps   : arg4.fee_bps,
            fee       : v25,
        };
        0x2::event::emit<RevenueEvent>(v28);
    }

    fun valid_market_outcome(arg0: &vector<u8>, arg1: u8) : bool {
        *arg0 == b"match_winner" && arg1 <= 2 || *arg0 == b"total_goals_1_5" && arg1 <= 1
    }

    fun valid_market_selection(arg0: &vector<u8>, arg1: &vector<u8>, arg2: u8) : bool {
        *arg0 == b"match_winner" && arg2 <= 2 || *arg0 == b"total_goals_1_5" && *arg1 == b"soccer" && arg2 <= 1
    }

    public entry fun void_accumulator_offer<T0>(arg0: AccumulatorOffer<T0>, arg1: u64, arg2: u8, arg3: vector<u8>, arg4: &OracleConfig, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::clock::timestamp_ms(arg5);
        assert!(arg0.status == 1, 10);
        let v1 = if (arg2 == 0) {
            true
        } else if (arg2 == 1) {
            true
        } else {
            arg2 == 2
        };
        assert!(v1, 17);
        assert!(arg1 < 0x1::vector::length<AccumulatorLeg>(&arg0.legs), 17);
        assert!(0x1::vector::length<u8>(&arg4.public_key) == 32 && 0x1::vector::length<u8>(&arg3) == 64, 12);
        let v2 = 0x1::vector::borrow<AccumulatorLeg>(&arg0.legs, arg1);
        if (arg2 == 2) {
            assert!(v0 >= v2.match_start_ms && v0 - v2.match_start_ms >= 86400000, 17);
        };
        let v3 = 0x2::object::uid_to_inner(&arg0.id);
        let v4 = b"JASON_SPORTS_ACCUMULATOR_VOID_V1";
        0x1::vector::append<u8>(&mut v4, 0x2::object::id_to_bytes(&v3));
        0x1::vector::append<u8>(&mut v4, 0x2::bcs::to_bytes<u64>(&arg1));
        0x1::vector::push_back<u8>(&mut v4, arg2);
        0x1::vector::append<u8>(&mut v4, 0x2::bcs::to_bytes<u64>(&v2.match_start_ms));
        0x1::vector::append<u8>(&mut v4, v2.event_id);
        let v5 = 0x2::hash::blake2b256(&v4);
        assert!(0x2::ed25519::ed25519_verify(&arg3, &arg4.public_key, &v5), 12);
        let AccumulatorOffer {
            id                   : v6,
            creator              : v7,
            legs                 : _,
            combined_odds_bps    : _,
            taker_stake_required : _,
            expires_at_ms        : _,
            maker_stake          : v12,
            taker_stake          : v13,
            taker                : v14,
            status               : _,
        } = arg0;
        let v16 = v13;
        let v17 = v12;
        let v18 = v6;
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(v17, arg6), v7);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(v16, arg6), v14);
        0x2::object::delete(v18);
        let v19 = AccumulatorOfferRefundedEvent{
            offer_id       : 0x2::object::uid_to_inner(&v18),
            void_leg_index : arg1,
            void_reason    : arg2,
            maker_refund   : 0x2::balance::value<T0>(&v17),
            taker_refund   : 0x2::balance::value<T0>(&v16),
        };
        0x2::event::emit<AccumulatorOfferRefundedEvent>(v19);
    }

    public entry fun void_house_bet<T0>(arg0: HouseBet<T0>, arg1: u64, arg2: u8, arg3: vector<u8>, arg4: &mut HouseBank<T0>, arg5: &OracleConfig, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::clock::timestamp_ms(arg6);
        assert!(arg0.status == 0, 21);
        let v1 = if (arg2 == 0) {
            true
        } else if (arg2 == 1) {
            true
        } else {
            arg2 == 2
        };
        assert!(v1, 17);
        assert!(arg1 < 0x1::vector::length<AccumulatorLeg>(&arg0.legs), 17);
        assert!(0x2::object::uid_to_inner(&arg4.id) == arg0.bank_id, 21);
        let v2 = 0x1::vector::borrow<AccumulatorLeg>(&arg0.legs, arg1);
        if (arg2 == 2) {
            assert!(v0 >= v2.match_start_ms && v0 - v2.match_start_ms >= 86400000, 17);
        };
        assert!(0x1::vector::length<u8>(&arg5.public_key) == 32 && 0x1::vector::length<u8>(&arg3) == 64, 12);
        let v3 = 0x2::object::uid_to_inner(&arg0.id);
        let v4 = b"JASON_SPORTS_HOUSE_BET_VOID_V1";
        0x1::vector::append<u8>(&mut v4, 0x2::object::id_to_bytes(&v3));
        0x1::vector::append<u8>(&mut v4, 0x2::bcs::to_bytes<u64>(&arg1));
        0x1::vector::push_back<u8>(&mut v4, arg2);
        0x1::vector::append<u8>(&mut v4, 0x2::bcs::to_bytes<u64>(&v2.match_start_ms));
        0x1::vector::append<u8>(&mut v4, v2.event_id);
        let v5 = 0x2::hash::blake2b256(&v4);
        assert!(0x2::ed25519::ed25519_verify(&arg3, &arg5.public_key, &v5), 12);
        assert!(arg4.locked_liability >= arg0.locked_liability, 20);
        arg4.locked_liability = arg4.locked_liability - arg0.locked_liability;
        let HouseBet {
            id                : v6,
            bank_id           : _,
            player            : v8,
            legs              : _,
            combined_odds_bps : _,
            stake             : v11,
            stake_amount      : v12,
            locked_liability  : _,
            status            : _,
        } = arg0;
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(v11, arg7), v8);
        0x2::object::delete(v6);
        let v15 = HouseBetVoidedEvent{
            bet_id         : v3,
            player         : v8,
            void_leg_index : arg1,
            void_reason    : arg2,
            refund         : v12,
        };
        0x2::event::emit<HouseBetVoidedEvent>(v15);
    }

    public entry fun withdraw_house_bank<T0>(arg0: &mut HouseBank<T0>, arg1: u64, arg2: &SettlementCap, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.paused && arg1 > 0, 19);
        assert!((arg1 as u128) <= (0x2::balance::value<T0>(&arg0.vault) as u128) - (arg0.locked_liability as u128), 20);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg0.vault, arg1), arg3), 0x2::tx_context::sender(arg3));
        let v0 = HouseBankWithdrawalEvent{
            bank_id : 0x2::object::uid_to_inner(&arg0.id),
            amount  : arg1,
        };
        0x2::event::emit<HouseBankWithdrawalEvent>(v0);
    }

    // decompiled from Move bytecode v7
}

