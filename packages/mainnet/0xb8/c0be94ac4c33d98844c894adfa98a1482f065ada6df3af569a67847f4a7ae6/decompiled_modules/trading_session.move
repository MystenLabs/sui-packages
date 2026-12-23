module 0xb8c0be94ac4c33d98844c894adfa98a1482f065ada6df3af569a67847f4a7ae6::trading_session {
    struct VenueCapKey has copy, drop, store {
        label: 0x1::string::String,
    }

    struct TradingSessionVault has key {
        id: 0x2::object::UID,
        parent_identity_address: address,
        owner: address,
        keeper: address,
        status: u8,
        expires_at_ms: u64,
        max_slippage_bps: u64,
        max_daily_drawdown_bps: u64,
        allowed_assets: 0x2::vec_set::VecSet<0x1::string::String>,
        balances: 0x2::bag::Bag,
        total_rebalances: u64,
    }

    struct FlashTradeReceipt<phantom T0, phantom T1> {
        session_id: 0x2::object::ID,
        amount_in: u64,
        min_amount_out: u64,
    }

    struct SessionCreatedEvent has copy, drop {
        session_id: 0x2::object::ID,
        parent_identity_address: address,
        owner: address,
        keeper: address,
        initial_coin_type: 0x1::string::String,
        initial_amount: u64,
        max_slippage_bps: u64,
        max_daily_drawdown_bps: u64,
        expires_at_ms: u64,
    }

    struct SessionToppedUpEvent has copy, drop {
        session_id: 0x2::object::ID,
        coin_type: 0x1::string::String,
        amount: u64,
    }

    struct StrategySettledEvent has copy, drop {
        session_id: 0x2::object::ID,
        coin_in_type: 0x1::string::String,
        coin_out_type: 0x1::string::String,
        amount_in: u64,
        amount_out: u64,
        unused_in: u64,
        rebalance_seq: u64,
    }

    struct SessionUnwoundEvent has copy, drop {
        session_id: 0x2::object::ID,
        parent_identity_address: address,
        coin_type: 0x1::string::String,
        amount: u64,
        caller: address,
        closed_session: bool,
    }

    struct SessionStatusChangedEvent has copy, drop {
        session_id: 0x2::object::ID,
        old_status: u8,
        new_status: u8,
        expires_at_ms: u64,
    }

    public fun attach_venue_cap<T0: store + key>(arg0: &mut TradingSessionVault, arg1: 0x1::string::String, arg2: T0, arg3: &0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg3);
        assert!(v0 == arg0.owner || v0 == arg0.keeper, 102);
        assert!(arg0.status != 3, 105);
        let v1 = VenueCapKey{label: arg1};
        0x2::dynamic_object_field::add<VenueCapKey, T0>(&mut arg0.id, v1, arg2);
    }

    public fun balance_of<T0>(arg0: &TradingSessionVault) : u64 {
        let v0 = canonical_coin_key<T0>();
        if (!0x2::bag::contains<0x1::string::String>(&arg0.balances, v0)) {
            return 0
        };
        0x2::balance::value<T0>(0x2::bag::borrow<0x1::string::String, 0x2::balance::Balance<T0>>(&arg0.balances, v0))
    }

    public fun borrow_venue_cap<T0: store + key>(arg0: &TradingSessionVault, arg1: 0x1::string::String, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) : &T0 {
        assert!(0x2::tx_context::sender(arg3) == arg0.keeper || 0x2::tx_context::sender(arg3) == arg0.owner, 102);
        assert!(arg0.status == 1, 103);
        assert!(0x2::clock::timestamp_ms(arg2) <= arg0.expires_at_ms, 104);
        let v0 = VenueCapKey{label: arg1};
        0x2::dynamic_object_field::borrow<VenueCapKey, T0>(&arg0.id, v0)
    }

    public fun can_keeper_decrypt(arg0: vector<u8>, arg1: &TradingSessionVault, arg2: address, arg3: &0x2::clock::Clock) : bool {
        if (is_prefix(0x2::object::uid_to_bytes(&arg1.id), arg0)) {
            if (arg2 == arg1.keeper) {
                if (arg1.status == 1) {
                    0x2::clock::timestamp_ms(arg3) <= arg1.expires_at_ms
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        }
    }

    public fun canonical_coin_key<T0>() : 0x1::string::String {
        0x1::string::from_ascii(0x1::type_name::into_string(0x1::type_name::with_defining_ids<T0>()))
    }

    public fun create_and_fund_session<T0>(arg0: address, arg1: address, arg2: address, arg3: 0x2::coin::Coin<T0>, arg4: vector<0x1::string::String>, arg5: u64, arg6: u64, arg7: u64, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        let v0 = 0x2::coin::value<T0>(&arg3);
        assert!(arg0 != @0x0, 115);
        assert!(arg1 != @0x0, 115);
        assert!(arg2 != @0x0, 115);
        assert!(v0 > 0, 107);
        assert!(arg5 > 0 && arg5 <= 10000, 112);
        assert!(arg6 > 0 && arg6 <= 10000, 112);
        assert!(arg7 > 0x2::clock::timestamp_ms(arg8), 114);
        let v1 = 0x2::vec_set::empty<0x1::string::String>();
        let v2 = 0;
        while (v2 < 0x1::vector::length<0x1::string::String>(&arg4)) {
            let v3 = *0x1::vector::borrow<0x1::string::String>(&arg4, v2);
            if (!0x2::vec_set::contains<0x1::string::String>(&v1, &v3)) {
                0x2::vec_set::insert<0x1::string::String>(&mut v1, v3);
            };
            v2 = v2 + 1;
        };
        let v4 = canonical_coin_key<T0>();
        if (!0x2::vec_set::contains<0x1::string::String>(&v1, &v4)) {
            0x2::vec_set::insert<0x1::string::String>(&mut v1, v4);
        };
        let v5 = 0x2::bag::new(arg9);
        0x2::bag::add<0x1::string::String, 0x2::balance::Balance<T0>>(&mut v5, v4, 0x2::coin::into_balance<T0>(arg3));
        let v6 = TradingSessionVault{
            id                      : 0x2::object::new(arg9),
            parent_identity_address : arg0,
            owner                   : arg1,
            keeper                  : arg2,
            status                  : 1,
            expires_at_ms           : arg7,
            max_slippage_bps        : arg5,
            max_daily_drawdown_bps  : arg6,
            allowed_assets          : v1,
            balances                : v5,
            total_rebalances        : 0,
        };
        let v7 = 0x2::object::id<TradingSessionVault>(&v6);
        let v8 = SessionCreatedEvent{
            session_id              : v7,
            parent_identity_address : arg0,
            owner                   : arg1,
            keeper                  : arg2,
            initial_coin_type       : v4,
            initial_amount          : v0,
            max_slippage_bps        : arg5,
            max_daily_drawdown_bps  : arg6,
            expires_at_ms           : arg7,
        };
        0x2::event::emit<SessionCreatedEvent>(v8);
        0x2::transfer::share_object<TradingSessionVault>(v6);
        v7
    }

    fun deposit_balance_internal<T0>(arg0: &mut TradingSessionVault, arg1: 0x1::string::String, arg2: 0x2::balance::Balance<T0>) {
        if (0x2::bag::contains<0x1::string::String>(&arg0.balances, arg1)) {
            0x2::balance::join<T0>(0x2::bag::borrow_mut<0x1::string::String, 0x2::balance::Balance<T0>>(&mut arg0.balances, arg1), arg2);
        } else {
            0x2::bag::add<0x1::string::String, 0x2::balance::Balance<T0>>(&mut arg0.balances, arg1, arg2);
        };
    }

    fun drain_to_parent_internal<T0>(arg0: &mut TradingSessionVault, arg1: address, arg2: bool, arg3: &mut 0x2::tx_context::TxContext) {
        let v0 = canonical_coin_key<T0>();
        if (!0x2::bag::contains<0x1::string::String>(&arg0.balances, v0)) {
            return
        };
        let v1 = 0x2::bag::remove<0x1::string::String, 0x2::balance::Balance<T0>>(&mut arg0.balances, v0);
        let v2 = 0x2::balance::value<T0>(&v1);
        if (v2 > 0) {
            let v3 = SessionUnwoundEvent{
                session_id              : 0x2::object::id<TradingSessionVault>(arg0),
                parent_identity_address : arg0.parent_identity_address,
                coin_type               : v0,
                amount                  : v2,
                caller                  : arg1,
                closed_session          : arg2,
            };
            0x2::event::emit<SessionUnwoundEvent>(v3);
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(v1, arg3), arg0.parent_identity_address);
        } else {
            0x2::balance::destroy_zero<T0>(v1);
        };
    }

    public fun expires_at_ms(arg0: &TradingSessionVault) : u64 {
        arg0.expires_at_ms
    }

    public fun is_asset_allowed<T0>(arg0: &TradingSessionVault) : bool {
        let v0 = canonical_coin_key<T0>();
        0x2::vec_set::contains<0x1::string::String>(&arg0.allowed_assets, &v0)
    }

    fun is_prefix(arg0: vector<u8>, arg1: vector<u8>) : bool {
        if (0x1::vector::length<u8>(&arg0) > 0x1::vector::length<u8>(&arg1)) {
            return false
        };
        let v0 = 0;
        while (v0 < 0x1::vector::length<u8>(&arg0)) {
            if (*0x1::vector::borrow<u8>(&arg0, v0) != *0x1::vector::borrow<u8>(&arg1, v0)) {
                return false
            };
            v0 = v0 + 1;
        };
        true
    }

    public fun keeper(arg0: &TradingSessionVault) : address {
        arg0.keeper
    }

    public fun owner(arg0: &TradingSessionVault) : address {
        arg0.owner
    }

    public fun owner_close_session(arg0: &mut TradingSessionVault, arg1: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg1) == arg0.owner, 100);
        arg0.status = 3;
        let v0 = SessionStatusChangedEvent{
            session_id    : 0x2::object::id<TradingSessionVault>(arg0),
            old_status    : arg0.status,
            new_status    : 3,
            expires_at_ms : arg0.expires_at_ms,
        };
        0x2::event::emit<SessionStatusChangedEvent>(v0);
    }

    public fun owner_detach_venue_cap<T0: store + key>(arg0: &mut TradingSessionVault, arg1: 0x1::string::String, arg2: &0x2::tx_context::TxContext) : T0 {
        assert!(0x2::tx_context::sender(arg2) == arg0.owner, 100);
        let v0 = VenueCapKey{label: arg1};
        0x2::dynamic_object_field::remove<VenueCapKey, T0>(&mut arg0.id, v0)
    }

    public fun owner_pause_session(arg0: &mut TradingSessionVault, arg1: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg1) == arg0.owner, 100);
        assert!(arg0.status != 3, 105);
        arg0.status = 2;
        let v0 = SessionStatusChangedEvent{
            session_id    : 0x2::object::id<TradingSessionVault>(arg0),
            old_status    : arg0.status,
            new_status    : 2,
            expires_at_ms : arg0.expires_at_ms,
        };
        0x2::event::emit<SessionStatusChangedEvent>(v0);
    }

    public fun owner_recall_session<T0>(arg0: &mut TradingSessionVault, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg1);
        assert!(v0 == arg0.owner, 100);
        if (arg0.status != 3) {
            arg0.status = 3;
            let v1 = SessionStatusChangedEvent{
                session_id    : 0x2::object::id<TradingSessionVault>(arg0),
                old_status    : arg0.status,
                new_status    : 3,
                expires_at_ms : arg0.expires_at_ms,
            };
            0x2::event::emit<SessionStatusChangedEvent>(v1);
        };
        drain_to_parent_internal<T0>(arg0, v0, true, arg1);
    }

    public fun owner_resume_session(arg0: &mut TradingSessionVault, arg1: u64, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg3) == arg0.owner, 100);
        assert!(arg0.status != 3, 105);
        assert!(arg1 > 0x2::clock::timestamp_ms(arg2), 114);
        arg0.status = 1;
        arg0.expires_at_ms = arg1;
        let v0 = SessionStatusChangedEvent{
            session_id    : 0x2::object::id<TradingSessionVault>(arg0),
            old_status    : arg0.status,
            new_status    : 1,
            expires_at_ms : arg1,
        };
        0x2::event::emit<SessionStatusChangedEvent>(v0);
    }

    public fun owner_set_allowed_asset<T0>(arg0: &mut TradingSessionVault, arg1: bool, arg2: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg2) == arg0.owner, 100);
        assert!(arg0.status != 3, 105);
        let v0 = canonical_coin_key<T0>();
        if (arg1) {
            if (!0x2::vec_set::contains<0x1::string::String>(&arg0.allowed_assets, &v0)) {
                0x2::vec_set::insert<0x1::string::String>(&mut arg0.allowed_assets, v0);
            };
        } else if (0x2::vec_set::contains<0x1::string::String>(&arg0.allowed_assets, &v0)) {
            0x2::vec_set::remove<0x1::string::String>(&mut arg0.allowed_assets, &v0);
        };
    }

    public fun parent_identity_address(arg0: &TradingSessionVault) : address {
        arg0.parent_identity_address
    }

    public fun pause_and_unwind_all_to_identity<T0>(arg0: &mut TradingSessionVault, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg1);
        assert!(v0 == arg0.keeper || v0 == arg0.owner, 102);
        if (arg0.status == 1) {
            arg0.status = 2;
            let v1 = SessionStatusChangedEvent{
                session_id    : 0x2::object::id<TradingSessionVault>(arg0),
                old_status    : arg0.status,
                new_status    : 2,
                expires_at_ms : arg0.expires_at_ms,
            };
            0x2::event::emit<SessionStatusChangedEvent>(v1);
        };
        drain_to_parent_internal<T0>(arg0, v0, false, arg1);
    }

    entry fun seal_approve_autopilot(arg0: vector<u8>, arg1: &TradingSessionVault, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) {
        assert!(can_keeper_decrypt(arg0, arg1, 0x2::tx_context::sender(arg3), arg2), 113);
    }

    public fun settle_strategy_output<T0, T1>(arg0: &mut TradingSessionVault, arg1: 0x2::coin::Coin<T1>, arg2: 0x2::coin::Coin<T0>, arg3: FlashTradeReceipt<T0, T1>) {
        let FlashTradeReceipt {
            session_id     : v0,
            amount_in      : v1,
            min_amount_out : v2,
        } = arg3;
        assert!(v0 == 0x2::object::id<TradingSessionVault>(arg0), 110);
        let v3 = 0x2::coin::value<T1>(&arg1);
        assert!(v3 >= v2, 111);
        let v4 = canonical_coin_key<T0>();
        let v5 = canonical_coin_key<T1>();
        deposit_balance_internal<T1>(arg0, v5, 0x2::coin::into_balance<T1>(arg1));
        let v6 = 0x2::coin::value<T0>(&arg2);
        if (v6 > 0) {
            deposit_balance_internal<T0>(arg0, v4, 0x2::coin::into_balance<T0>(arg2));
        } else {
            0x2::coin::destroy_zero<T0>(arg2);
        };
        arg0.total_rebalances = arg0.total_rebalances + 1;
        let v7 = StrategySettledEvent{
            session_id    : v0,
            coin_in_type  : v4,
            coin_out_type : v5,
            amount_in     : v1,
            amount_out    : v3,
            unused_in     : v6,
            rebalance_seq : arg0.total_rebalances,
        };
        0x2::event::emit<StrategySettledEvent>(v7);
    }

    public fun settle_strategy_output_exact<T0, T1>(arg0: &mut TradingSessionVault, arg1: 0x2::coin::Coin<T1>, arg2: FlashTradeReceipt<T0, T1>, arg3: &mut 0x2::tx_context::TxContext) {
        settle_strategy_output<T0, T1>(arg0, arg1, 0x2::coin::zero<T0>(arg3), arg2);
    }

    public fun status(arg0: &TradingSessionVault) : u8 {
        arg0.status
    }

    public fun take_for_strategy<T0, T1>(arg0: &mut TradingSessionVault, arg1: u64, arg2: u64, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, FlashTradeReceipt<T0, T1>) {
        assert!(0x2::tx_context::sender(arg4) == arg0.keeper, 101);
        assert!(arg0.status == 1, 103);
        assert!(0x2::clock::timestamp_ms(arg3) <= arg0.expires_at_ms, 104);
        assert!(arg1 > 0, 107);
        assert!(arg2 > 0, 108);
        let v0 = canonical_coin_key<T0>();
        let v1 = canonical_coin_key<T1>();
        assert!(0x2::vec_set::contains<0x1::string::String>(&arg0.allowed_assets, &v0), 106);
        assert!(0x2::vec_set::contains<0x1::string::String>(&arg0.allowed_assets, &v1), 106);
        let v2 = withdraw_internal<T0>(arg0, v0, arg1, arg4);
        let v3 = FlashTradeReceipt<T0, T1>{
            session_id     : 0x2::object::id<TradingSessionVault>(arg0),
            amount_in      : arg1,
            min_amount_out : arg2,
        };
        (v2, v3)
    }

    public fun top_up_session<T0>(arg0: &mut TradingSessionVault, arg1: 0x2::coin::Coin<T0>) {
        assert!(arg0.status != 3, 105);
        let v0 = 0x2::coin::value<T0>(&arg1);
        assert!(v0 > 0, 107);
        let v1 = canonical_coin_key<T0>();
        assert!(0x2::vec_set::contains<0x1::string::String>(&arg0.allowed_assets, &v1), 106);
        deposit_balance_internal<T0>(arg0, v1, 0x2::coin::into_balance<T0>(arg1));
        let v2 = SessionToppedUpEvent{
            session_id : 0x2::object::id<TradingSessionVault>(arg0),
            coin_type  : v1,
            amount     : v0,
        };
        0x2::event::emit<SessionToppedUpEvent>(v2);
    }

    public fun total_rebalances(arg0: &TradingSessionVault) : u64 {
        arg0.total_rebalances
    }

    public fun unwind_all_to_identity<T0>(arg0: &mut TradingSessionVault, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg1);
        assert!(v0 == arg0.keeper || v0 == arg0.owner, 102);
        drain_to_parent_internal<T0>(arg0, v0, false, arg1);
    }

    public fun unwind_amount_to_identity<T0>(arg0: &mut TradingSessionVault, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg2);
        assert!(v0 == arg0.keeper || v0 == arg0.owner, 102);
        assert!(arg1 > 0, 107);
        let v1 = canonical_coin_key<T0>();
        let v2 = withdraw_internal<T0>(arg0, v1, arg1, arg2);
        let v3 = SessionUnwoundEvent{
            session_id              : 0x2::object::id<TradingSessionVault>(arg0),
            parent_identity_address : arg0.parent_identity_address,
            coin_type               : v1,
            amount                  : arg1,
            caller                  : v0,
            closed_session          : false,
        };
        0x2::event::emit<SessionUnwoundEvent>(v3);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(v2, arg0.parent_identity_address);
    }

    fun withdraw_internal<T0>(arg0: &mut TradingSessionVault, arg1: 0x1::string::String, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        assert!(0x2::bag::contains<0x1::string::String>(&arg0.balances, arg1), 109);
        let v0 = 0x2::bag::borrow_mut<0x1::string::String, 0x2::balance::Balance<T0>>(&mut arg0.balances, arg1);
        assert!(0x2::balance::value<T0>(v0) >= arg2, 109);
        0x2::coin::from_balance<T0>(0x2::balance::split<T0>(v0, arg2), arg3)
    }

    // decompiled from Move bytecode v7
}

