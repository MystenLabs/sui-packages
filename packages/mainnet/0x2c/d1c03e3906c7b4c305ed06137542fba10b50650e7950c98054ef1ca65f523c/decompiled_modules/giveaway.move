module 0x221d7b8844153db23b6f286b49091e0134d0a0a2dac66f354c5ad97205334c49::giveaway {
    struct Giveaway has copy, drop, store {
        dummy_field: bool,
    }

    struct GiveawayRegistryKey has copy, drop, store {
        dummy_field: bool,
    }

    struct GiveawayRegistry has store, key {
        id: 0x2::object::UID,
        version_set: 0x2::vec_set::VecSet<u64>,
        is_enabled: bool,
        next_giveaway_id: u64,
        active_giveaways: vector<u64>,
    }

    struct GiveawayKey has copy, drop, store {
        pos0: u64,
    }

    struct ArchivedGiveawayKey has copy, drop, store {
        pos0: u64,
    }

    struct ProtectedGiveawayKey has copy, drop, store {
        pos0: u64,
    }

    struct RecoveryUsedKey has copy, drop, store {
        dummy_field: bool,
    }

    struct GiveawayEntryKey has copy, drop, store {
        pos0: address,
    }

    struct GiveawayEntry has store, key {
        id: 0x2::object::UID,
        count: u64,
    }

    struct GiveawayObject has store, key {
        id: 0x2::object::UID,
        giveaway_id: u64,
        created_at_ms: u64,
        entry_deadline_ms: u64,
        claim_deadline_ms: 0x1::option::Option<u64>,
        min_daily_streak: 0x1::option::Option<u64>,
        min_vip_level: 0x1::option::Option<u64>,
        apply_anti_bot_penalty: bool,
        rewards: vector<GiveawayReward>,
        winners: vector<0x1::option::Option<address>>,
        reward_coin_claims: vector<vector<bool>>,
        candidate_players: vector<address>,
        total_participants: u64,
        is_settled: bool,
        settled_at_ms: 0x1::option::Option<u64>,
    }

    struct GiveawayReward has drop, store {
        coin_rewards: vector<GiveawayCoinReward>,
    }

    struct GiveawayCoinReward has drop, store {
        coin_type: 0x1::type_name::TypeName,
        amount: u64,
        sweet_house_id: 0x2::object::ID,
        rakeback_pool_total_snapshot: u64,
    }

    struct GiveawayRegistryCreatedEvent has copy, drop {
        is_enabled: bool,
    }

    struct GiveawayRegistryEnabledEvent has copy, drop {
        previous_is_enabled: bool,
        is_enabled: bool,
    }

    struct GiveawayRegistryVersionChangedEvent has copy, drop {
        version_number: u64,
        is_added: bool,
    }

    struct GiveawayCreatedEvent has copy, drop {
        giveaway_id: u64,
        entry_deadline_ms: u64,
        claim_deadline_ms: 0x1::option::Option<u64>,
        min_daily_streak: 0x1::option::Option<u64>,
        min_vip_level: 0x1::option::Option<u64>,
        apply_anti_bot_penalty: bool,
        reward_count: u64,
    }

    struct GiveawayRewardCoinUpsertedEvent has copy, drop {
        giveaway_id: u64,
        reward_index: u64,
        coin_type: 0x1::type_name::TypeName,
        previous_amount: u64,
        new_amount: u64,
        is_new_reward_index: bool,
        is_new_coin: bool,
    }

    struct GiveawayEntryEvent has copy, drop {
        giveaway_id: u64,
        player: address,
        total_participants: u64,
        candidate_count: u64,
    }

    struct GiveawayReplacedEvent has copy, drop {
        previous_id: u64,
        replacement_id: u64,
        players: vector<address>,
    }

    struct GiveawaySettledEvent has copy, drop {
        giveaway_id: u64,
        settled_at_ms: u64,
        winner_count: u64,
        winners: vector<0x1::option::Option<address>>,
    }

    struct GiveawayRewardClaimedEvent<phantom T0> has copy, drop {
        giveaway_id: u64,
        player: address,
        reward_index: u64,
        coin_type: 0x1::type_name::TypeName,
        amount: u64,
    }

    fun add_or_increase_giveaway_reward_coin_internal<T0>(arg0: &mut 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse, arg1: &0x2::clock::Clock, arg2: u64, arg3: u64, arg4: u64) {
        assert!(arg4 > 0, 13843787331502342209);
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        let v1 = 0x2::object::id<0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse>(arg0);
        let v2 = 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::total_rakeback_pool_balance<T0>(arg0);
        let v3 = borrow_giveaway_registry_mut(arg0);
        assert!(v3.is_enabled, 13835906057920839693);
        let v4 = ProtectedGiveawayKey{pos0: arg2};
        assert!(!0x2::dynamic_object_field::exists<ProtectedGiveawayKey>(&v3.id, v4), 13845757694994808909);
        let v5 = borrow_giveaway_mut(v3, arg2);
        assert!(!v5.is_settled, 13839002312730607647);
        assert!(0x2::clock::timestamp_ms(arg1) <= v5.entry_deadline_ms, 13836469042234261521);
        let v6 = 0x1::vector::length<GiveawayReward>(&v5.rewards);
        assert!(arg3 <= v6, 13843505929539944511);
        let v7 = 0;
        let v8 = false;
        let v9 = false;
        if (arg3 == v6) {
            assert!(v6 < 200, 13837313510114328597);
            let v10 = GiveawayCoinReward{
                coin_type                    : v0,
                amount                       : arg4,
                sweet_house_id               : v1,
                rakeback_pool_total_snapshot : v2,
            };
            let v11 = 0x1::vector::empty<GiveawayCoinReward>();
            0x1::vector::push_back<GiveawayCoinReward>(&mut v11, v10);
            0x1::vector::push_back<GiveawayReward>(&mut v5.rewards, make_reward(v11));
            v8 = true;
            v9 = true;
        } else {
            let v12 = 0x1::vector::borrow_mut<GiveawayReward>(&mut v5.rewards, arg3);
            let v13 = false;
            let v14 = 0;
            while (v14 < 0x1::vector::length<GiveawayCoinReward>(&v12.coin_rewards)) {
                let v15 = 0x1::vector::borrow_mut<GiveawayCoinReward>(&mut v12.coin_rewards, v14);
                if (v15.coin_type == v0) {
                    v7 = v15.amount;
                    assert!(arg4 > v15.amount, 13844350470434586693);
                    v15.amount = arg4;
                    v13 = true;
                    break
                };
                v14 = v14 + 1;
            };
            if (!v13) {
                assert!(0x1::vector::length<GiveawayCoinReward>(&v12.coin_rewards) < 100, 13837876593211998233);
                let v16 = GiveawayCoinReward{
                    coin_type                    : v0,
                    amount                       : arg4,
                    sweet_house_id               : v1,
                    rakeback_pool_total_snapshot : v2,
                };
                0x1::vector::push_back<GiveawayCoinReward>(&mut v12.coin_rewards, v16);
                v9 = true;
            };
        };
        let v17 = 0;
        let v18 = 0;
        while (v18 < 0x1::vector::length<GiveawayReward>(&v5.rewards)) {
            let v19 = 0x1::vector::borrow<GiveawayReward>(&v5.rewards, v18);
            let v20 = 0;
            while (v20 < 0x1::vector::length<GiveawayCoinReward>(&v19.coin_rewards)) {
                let v21 = 0x1::vector::borrow<GiveawayCoinReward>(&v19.coin_rewards, v20);
                if (v21.coin_type == v0) {
                    v17 = v17 + v21.amount;
                };
                v20 = v20 + 1;
            };
            v18 = v18 + 1;
        };
        assert!(0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::total_rakeback_pool_balance<T0>(arg0) >= v17, 13844069184436305987);
        let v22 = GiveawayRewardCoinUpsertedEvent{
            giveaway_id         : arg2,
            reward_index        : arg3,
            coin_type           : v0,
            previous_amount     : v7,
            new_amount          : arg4,
            is_new_reward_index : v8,
            is_new_coin         : v9,
        };
        0x2::event::emit<GiveawayRewardCoinUpsertedEvent>(v22);
    }

    public fun admin_add_or_increase_giveaway_reward_coin<T0>(arg0: &mut 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse, arg1: &0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::core::AdminCap, arg2: &0x2::clock::Clock, arg3: u64, arg4: u64, arg5: u64) {
        assert!(registry_exists(arg0), 13835343546053820425);
        add_or_increase_giveaway_reward_coin_internal<T0>(arg0, arg2, arg3, arg4, arg5);
    }

    public fun admin_add_version(arg0: &mut 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse, arg1: &0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::core::AdminCap, arg2: u64) {
        let v0 = borrow_giveaway_registry_mut_unchecked(arg0);
        if (!0x2::vec_set::contains<u64>(&v0.version_set, &arg2)) {
            0x2::vec_set::insert<u64>(&mut v0.version_set, arg2);
            let v1 = GiveawayRegistryVersionChangedEvent{
                version_number : arg2,
                is_added       : true,
            };
            0x2::event::emit<GiveawayRegistryVersionChangedEvent>(v1);
        };
    }

    public fun admin_create_giveaway(arg0: &mut 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse, arg1: &0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::core::AdminCap, arg2: &0x2::clock::Clock, arg3: u64, arg4: 0x1::option::Option<u64>, arg5: 0x1::option::Option<u64>, arg6: 0x1::option::Option<u64>, arg7: vector<GiveawayReward>, arg8: bool, arg9: &mut 0x2::tx_context::TxContext) : u64 {
        assert!(registry_exists(arg0), 13835342867448987657);
        create_giveaway_internal(arg0, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9)
    }

    public fun admin_create_registry(arg0: &mut 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse, arg1: &0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::core::AdminCap, arg2: &mut 0x2::tx_context::TxContext) {
        create_registry_internal(arg0, arg2);
    }

    public fun admin_remove_version(arg0: &mut 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse, arg1: &0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::core::AdminCap, arg2: u64) {
        let v0 = borrow_giveaway_registry_mut_unchecked(arg0);
        remove_version_internal(v0, arg2);
    }

    public fun admin_replace_unsettled_giveaway<T0>(arg0: &mut 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse, arg1: &0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::core::AdminCap, arg2: &0x2::clock::Clock, arg3: u64, arg4: 0x2::object::ID, arg5: u64, arg6: u64, arg7: u64, arg8: vector<address>, arg9: &mut 0x2::tx_context::TxContext) {
        assert!(registry_exists(arg0), 13835341604728602633);
        assert!(arg5 >= 25, 13845474708189478987);
        assert!(arg6 > 0x2::clock::timestamp_ms(arg2), 13840971112855109677);
        assert!(arg7 > arg6, 13841252592126918703);
        assert!(arg7 - arg6 >= 86400000, 13841534071398727729);
        assert!(0x1::vector::length<address>(&arg8) == 25, 13845474725369348171);
        let v0 = 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::total_rakeback_pool_balance<T0>(arg0);
        assert!(v0 >= 15 * 25000000, 13844067363370172483);
        let v1 = 0x2::object::id<0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse>(arg0);
        let v2 = borrow_giveaway_registry_mut_unchecked(arg0);
        assert!(!v2.is_enabled && 0x2::vec_set::is_empty<u64>(&v2.version_set), 13845474751139151947);
        let v3 = RecoveryUsedKey{dummy_field: false};
        assert!(!0x2::dynamic_field::exists<RecoveryUsedKey>(&v2.id, v3), 13845474755434119243);
        assert!(0x1::vector::length<u64>(&v2.active_giveaways) == 1, 13845474759729086539);
        assert!(*0x1::vector::borrow<u64>(&v2.active_giveaways, 0) == arg3, 13845474764024053835);
        assert!(v2.next_giveaway_id > arg3, 13845474768319021131);
        let v4 = GiveawayKey{pos0: arg3};
        let v5 = 0x2::dynamic_object_field::borrow<GiveawayKey, GiveawayObject>(&v2.id, v4);
        assert!(0x2::object::id<GiveawayObject>(v5) == arg4 && v5.total_participants == arg5, 13845474781203923019);
        let v6 = if (!v5.is_settled) {
            if (0x1::vector::is_empty<0x1::option::Option<address>>(&v5.winners)) {
                if (0x1::vector::is_empty<vector<bool>>(&v5.reward_coin_claims)) {
                    0x1::option::is_none<u64>(&v5.settled_at_ms)
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v6, 13845474789793857611);
        assert!(0x1::vector::length<GiveawayReward>(&v5.rewards) == 10, 13845474794088824907);
        let v7 = 0x1::type_name::with_defining_ids<T0>();
        let v8 = 0;
        while (v8 < 10) {
            let v9 = 0x1::vector::borrow<GiveawayReward>(&v5.rewards, v8);
            assert!(0x1::vector::length<GiveawayCoinReward>(&v9.coin_rewards) == 1, 13845474815563661387);
            let v10 = 0x1::vector::borrow<GiveawayCoinReward>(&v9.coin_rewards, 0);
            let v11 = if (v10.coin_type == v7) {
                if (v10.amount == 25000000) {
                    v10.sweet_house_id == v1
                } else {
                    false
                }
            } else {
                false
            };
            assert!(v11, 13845474828448563275);
            v8 = v8 + 1;
        };
        let v12 = 0;
        while (v12 < 25) {
            let v13 = *0x1::vector::borrow<address>(&arg8, v12);
            let v14 = GiveawayEntryKey{pos0: v13};
            assert!(0x2::dynamic_object_field::exists<GiveawayEntryKey>(&v5.id, v14), 13845474858513334347);
            let v15 = GiveawayEntryKey{pos0: v13};
            assert!(0x2::dynamic_object_field::borrow<GiveawayEntryKey, GiveawayEntry>(&v5.id, v15).count == 1, 13845474867103268939);
            let v16 = v12 + 1;
            while (v16 < 25) {
                assert!(v13 != *0x1::vector::borrow<address>(&arg8, v16), 13845474879988170827);
                v16 = v16 + 1;
            };
            v12 = v12 + 1;
        };
        let v17 = GiveawayKey{pos0: arg3};
        let v18 = ArchivedGiveawayKey{pos0: arg3};
        0x2::dynamic_object_field::add<ArchivedGiveawayKey, GiveawayObject>(&mut v2.id, v18, 0x2::dynamic_object_field::remove<GiveawayKey, GiveawayObject>(&mut v2.id, v17));
        0x1::vector::pop_back<u64>(&mut v2.active_giveaways);
        let v19 = v2.next_giveaway_id;
        v2.next_giveaway_id = v19 + 1;
        let v20 = 0x1::vector::empty<GiveawayReward>();
        let v21 = 0;
        while (v21 < 15) {
            let v22 = GiveawayCoinReward{
                coin_type                    : v7,
                amount                       : 25000000,
                sweet_house_id               : v1,
                rakeback_pool_total_snapshot : v0,
            };
            let v23 = 0x1::vector::empty<GiveawayCoinReward>();
            0x1::vector::push_back<GiveawayCoinReward>(&mut v23, v22);
            0x1::vector::push_back<GiveawayReward>(&mut v20, make_reward(v23));
            v21 = v21 + 1;
        };
        let v24 = GiveawayObject{
            id                     : 0x2::object::new(arg9),
            giveaway_id            : v19,
            created_at_ms          : 0x2::clock::timestamp_ms(arg2),
            entry_deadline_ms      : arg6,
            claim_deadline_ms      : 0x1::option::some<u64>(arg7),
            min_daily_streak       : 0x1::option::some<u64>(2),
            min_vip_level          : 0x1::option::none<u64>(),
            apply_anti_bot_penalty : false,
            rewards                : v20,
            winners                : 0x1::vector::empty<0x1::option::Option<address>>(),
            reward_coin_claims     : vector[],
            candidate_players      : arg8,
            total_participants     : 25,
            is_settled             : false,
            settled_at_ms          : 0x1::option::none<u64>(),
        };
        let v25 = 0;
        while (v25 < 25) {
            let v26 = GiveawayEntryKey{pos0: *0x1::vector::borrow<address>(&v24.candidate_players, v25)};
            let v27 = GiveawayEntry{
                id    : 0x2::object::new(arg9),
                count : 1,
            };
            0x2::dynamic_object_field::add<GiveawayEntryKey, GiveawayEntry>(&mut v24.id, v26, v27);
            v25 = v25 + 1;
        };
        let v28 = ProtectedGiveawayKey{pos0: v19};
        0x2::dynamic_object_field::add<ProtectedGiveawayKey, GiveawayObject>(&mut v2.id, v28, v24);
        push_active_giveaway(v2, v19);
        let v29 = RecoveryUsedKey{dummy_field: false};
        0x2::dynamic_field::add<RecoveryUsedKey, bool>(&mut v2.id, v29, true);
        0x2::vec_set::insert<u64>(&mut v2.version_set, package_version());
        set_registry_enabled_internal(arg0, true);
        let v30 = GiveawayReplacedEvent{
            previous_id    : arg3,
            replacement_id : v19,
            players        : arg8,
        };
        0x2::event::emit<GiveawayReplacedEvent>(v30);
        let v31 = GiveawayRegistryVersionChangedEvent{
            version_number : package_version(),
            is_added       : true,
        };
        0x2::event::emit<GiveawayRegistryVersionChangedEvent>(v31);
    }

    public fun admin_set_registry_enabled(arg0: &mut 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse, arg1: &0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::core::AdminCap, arg2: bool) {
        set_registry_enabled_internal(arg0, arg2);
    }

    fun apply_anti_bot_gas_penalty(arg0: &mut 0x2::tx_context::TxContext) {
        0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::core::create_and_transfer_gas_object(b"GIVEAWAY_ANTI_BOT", arg0);
    }

    fun assert_valid_version(arg0: &GiveawayRegistry) {
        let v0 = package_version();
        assert!(0x2::vec_set::contains<u64>(&arg0.version_set, &v0), 13842940608764313659);
    }

    fun assign_winners(arg0: &mut GiveawayObject, arg1: &0x2::random::Random, arg2: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x1::vector::empty<0x1::option::Option<address>>();
        let v1 = vector[];
        let v2 = vector[];
        let v3 = 0;
        while (v3 < 0x1::vector::length<address>(&arg0.candidate_players)) {
            0x1::vector::push_back<address>(&mut v2, *0x1::vector::borrow<address>(&arg0.candidate_players, v3));
            v3 = v3 + 1;
        };
        let v4 = 0x2::random::new_generator(arg1, arg2);
        let v5 = 0;
        while (v5 < 0x1::vector::length<GiveawayReward>(&arg0.rewards)) {
            let v6 = 0x1::vector::borrow<GiveawayReward>(&arg0.rewards, v5);
            let v7 = vector[];
            let v8 = 0;
            while (v8 < 0x1::vector::length<GiveawayCoinReward>(&v6.coin_rewards)) {
                0x1::vector::push_back<bool>(&mut v7, false);
                v8 = v8 + 1;
            };
            if (0x1::vector::length<address>(&v2) == 0 && 0x1::vector::length<address>(&arg0.candidate_players) > 0) {
                let v9 = 0;
                while (v9 < 0x1::vector::length<address>(&arg0.candidate_players)) {
                    0x1::vector::push_back<address>(&mut v2, *0x1::vector::borrow<address>(&arg0.candidate_players, v9));
                    v9 = v9 + 1;
                };
            };
            if (0x1::vector::length<address>(&v2) > 0) {
                0x1::vector::push_back<0x1::option::Option<address>>(&mut v0, 0x1::option::some<address>(0x1::vector::swap_remove<address>(&mut v2, 0x2::random::generate_u64_in_range(&mut v4, 0, 0x1::vector::length<address>(&v2) - 1))));
                0x1::vector::push_back<vector<bool>>(&mut v1, v7);
            } else {
                0x1::vector::push_back<0x1::option::Option<address>>(&mut v0, 0x1::option::none<address>());
                0x1::vector::push_back<vector<bool>>(&mut v1, v7);
            };
            v5 = v5 + 1;
        };
        arg0.winners = v0;
        arg0.reward_coin_claims = v1;
    }

    public fun borrow_giveaway(arg0: &GiveawayRegistry, arg1: u64) : &GiveawayObject {
        assert_valid_version(arg0);
        assert!(giveaway_exists(arg0, arg1), 13836185561507692559);
        let v0 = ProtectedGiveawayKey{pos0: arg1};
        if (0x2::dynamic_object_field::exists<ProtectedGiveawayKey>(&arg0.id, v0)) {
            let v2 = ProtectedGiveawayKey{pos0: arg1};
            0x2::dynamic_object_field::borrow<ProtectedGiveawayKey, GiveawayObject>(&arg0.id, v2)
        } else {
            let v3 = GiveawayKey{pos0: arg1};
            0x2::dynamic_object_field::borrow<GiveawayKey, GiveawayObject>(&arg0.id, v3)
        }
    }

    fun borrow_giveaway_mut(arg0: &mut GiveawayRegistry, arg1: u64) : &mut GiveawayObject {
        assert!(giveaway_exists(arg0, arg1), 13836185600162398223);
        let v0 = ProtectedGiveawayKey{pos0: arg1};
        if (0x2::dynamic_object_field::exists<ProtectedGiveawayKey>(&arg0.id, v0)) {
            let v2 = ProtectedGiveawayKey{pos0: arg1};
            0x2::dynamic_object_field::borrow_mut<ProtectedGiveawayKey, GiveawayObject>(&mut arg0.id, v2)
        } else {
            let v3 = GiveawayKey{pos0: arg1};
            0x2::dynamic_object_field::borrow_mut<GiveawayKey, GiveawayObject>(&mut arg0.id, v3)
        }
    }

    public fun borrow_giveaway_registry(arg0: &0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse) : &GiveawayRegistry {
        let v0 = borrow_giveaway_registry_unchecked(arg0);
        assert_valid_version(v0);
        v0
    }

    fun borrow_giveaway_registry_mut(arg0: &mut 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse) : &mut GiveawayRegistry {
        let v0 = borrow_giveaway_registry_mut_unchecked(arg0);
        assert_valid_version(v0);
        v0
    }

    fun borrow_giveaway_registry_mut_unchecked(arg0: &mut 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse) : &mut GiveawayRegistry {
        let v0 = Giveaway{dummy_field: false};
        let v1 = GiveawayRegistryKey{dummy_field: false};
        0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::operator_borrow_operator_dof_mut<Giveaway, GiveawayRegistryKey, GiveawayRegistry>(arg0, v0, v1)
    }

    fun borrow_giveaway_registry_unchecked(arg0: &0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse) : &GiveawayRegistry {
        let v0 = GiveawayRegistryKey{dummy_field: false};
        0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::borrow_operator_dof<Giveaway, GiveawayRegistryKey, GiveawayRegistry>(arg0, v0)
    }

    public fun claim_reward_coin<T0>(arg0: &mut 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse, arg1: &0x2::clock::Clock, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        assert!(registry_exists(arg0), 13835344727169826825);
        let v0 = 0x2::tx_context::sender(arg3);
        let v1 = borrow_giveaway_registry_mut(arg0);
        let v2 = borrow_giveaway_mut(v1, arg2);
        assert!(v2.is_settled, 13839285406910119969);
        if (0x1::option::is_some<u64>(&v2.claim_deadline_ms)) {
            assert!(0x2::clock::timestamp_ms(arg1) <= *0x1::option::borrow<u64>(&v2.claim_deadline_ms), 13839566899066830883);
        };
        let v3 = 0x1::type_name::with_defining_ids<T0>();
        let (v4, v5, v6, v7, v8, v9) = find_claimable_reward_coin_slot(&v2.winners, &v2.rewards, &v2.reward_coin_claims, v0, &v3);
        assert!(v4, 13840411401306767401);
        assert!(v5, 13840129930624892967);
        assert!(v6, 13839848459943018533);
        *0x1::vector::borrow_mut<bool>(0x1::vector::borrow_mut<vector<bool>>(&mut v2.reward_coin_claims, v7), v8) = true;
        if (v9 == 0) {
            return 0x2::coin::zero<T0>(arg3)
        };
        assert!(0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::total_rakeback_pool_balance<T0>(arg0) >= v9, 13842663269840977977);
        let v10 = Giveaway{dummy_field: false};
        let v11 = GiveawayRewardClaimedEvent<T0>{
            giveaway_id  : arg2,
            player       : v0,
            reward_index : v7,
            coin_type    : v3,
            amount       : v9,
        };
        0x2::event::emit<GiveawayRewardClaimedEvent<T0>>(v11);
        0x2::coin::from_balance<T0>(0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::operator_take_from_rakeback_pool<T0, Giveaway>(arg0, v10, v9), arg3)
    }

    fun copy_winner_slots(arg0: &vector<0x1::option::Option<address>>) : vector<0x1::option::Option<address>> {
        let v0 = 0x1::vector::empty<0x1::option::Option<address>>();
        let v1 = 0;
        while (v1 < 0x1::vector::length<0x1::option::Option<address>>(arg0)) {
            0x1::vector::push_back<0x1::option::Option<address>>(&mut v0, *0x1::vector::borrow<0x1::option::Option<address>>(arg0, v1));
            v1 = v1 + 1;
        };
        v0
    }

    fun count_winners(arg0: &vector<0x1::option::Option<address>>) : u64 {
        let v0 = 0;
        let v1 = 0;
        while (v1 < 0x1::vector::length<0x1::option::Option<address>>(arg0)) {
            if (0x1::option::is_some<address>(0x1::vector::borrow<0x1::option::Option<address>>(arg0, v1))) {
                v0 = v0 + 1;
            };
            v1 = v1 + 1;
        };
        v0
    }

    fun create_giveaway_internal(arg0: &mut 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse, arg1: &0x2::clock::Clock, arg2: u64, arg3: 0x1::option::Option<u64>, arg4: 0x1::option::Option<u64>, arg5: 0x1::option::Option<u64>, arg6: vector<GiveawayReward>, arg7: bool, arg8: &mut 0x2::tx_context::TxContext) : u64 {
        let v0 = 0x2::clock::timestamp_ms(arg1);
        assert!(arg2 > v0, 13840972001913339949);
        if (0x1::option::is_some<u64>(&arg3)) {
            let v1 = 0x1::option::borrow<u64>(&arg3);
            assert!(*v1 > arg2, 13841253494070050863);
            assert!(*v1 - arg2 >= 86400000, 13841534973341859889);
        };
        ensure_reward_shape(&arg6);
        validate_reward_coin_configuration_on_create(arg0, &arg6);
        let v2 = borrow_giveaway_registry_mut(arg0);
        assert!(v2.is_enabled, 13835905508165025805);
        let v3 = v2.next_giveaway_id;
        v2.next_giveaway_id = v3 + 1;
        let v4 = GiveawayObject{
            id                     : 0x2::object::new(arg8),
            giveaway_id            : v3,
            created_at_ms          : v0,
            entry_deadline_ms      : arg2,
            claim_deadline_ms      : arg3,
            min_daily_streak       : arg4,
            min_vip_level          : arg5,
            apply_anti_bot_penalty : arg7,
            rewards                : arg6,
            winners                : 0x1::vector::empty<0x1::option::Option<address>>(),
            reward_coin_claims     : vector[],
            candidate_players      : vector[],
            total_participants     : 0,
            is_settled             : false,
            settled_at_ms          : 0x1::option::none<u64>(),
        };
        let v5 = GiveawayKey{pos0: v3};
        0x2::dynamic_object_field::add<GiveawayKey, GiveawayObject>(&mut v2.id, v5, v4);
        push_active_giveaway(v2, v3);
        let v6 = GiveawayCreatedEvent{
            giveaway_id            : v3,
            entry_deadline_ms      : arg2,
            claim_deadline_ms      : arg3,
            min_daily_streak       : arg4,
            min_vip_level          : arg5,
            apply_anti_bot_penalty : arg7,
            reward_count           : 0x1::vector::length<GiveawayReward>(&arg6),
        };
        0x2::event::emit<GiveawayCreatedEvent>(v6);
        let v7 = borrow_giveaway(v2, v3);
        let v8 = 0;
        while (v8 < 0x1::vector::length<GiveawayReward>(&v7.rewards)) {
            let v9 = 0x1::vector::borrow<GiveawayReward>(&v7.rewards, v8);
            let v10 = 0;
            while (v10 < 0x1::vector::length<GiveawayCoinReward>(&v9.coin_rewards)) {
                let v11 = 0x1::vector::borrow<GiveawayCoinReward>(&v9.coin_rewards, v10);
                let v12 = GiveawayRewardCoinUpsertedEvent{
                    giveaway_id         : v3,
                    reward_index        : v8,
                    coin_type           : v11.coin_type,
                    previous_amount     : 0,
                    new_amount          : v11.amount,
                    is_new_reward_index : true,
                    is_new_coin         : true,
                };
                0x2::event::emit<GiveawayRewardCoinUpsertedEvent>(v12);
                v10 = v10 + 1;
            };
            v8 = v8 + 1;
        };
        v3
    }

    fun create_registry_internal(arg0: &mut 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse, arg1: &mut 0x2::tx_context::TxContext) {
        assert!(!registry_exists(arg0), 13835622697453355019);
        let v0 = GiveawayRegistry{
            id               : 0x2::object::new(arg1),
            version_set      : 0x2::vec_set::singleton<u64>(package_version()),
            is_enabled       : true,
            next_giveaway_id : 0,
            active_giveaways : vector[],
        };
        let v1 = Giveaway{dummy_field: false};
        let v2 = GiveawayRegistryKey{dummy_field: false};
        0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::operator_add_operator_dof<Giveaway, GiveawayRegistryKey, GiveawayRegistry>(arg0, v1, v2, v0);
        let v3 = GiveawayRegistryCreatedEvent{is_enabled: true};
        0x2::event::emit<GiveawayRegistryCreatedEvent>(v3);
    }

    fun ensure_player_eligible(arg0: &mut 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse, arg1: 0x1::option::Option<u64>, arg2: 0x1::option::Option<u64>, arg3: address, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        if (0x1::option::is_some<u64>(&arg1)) {
            let v0 = 0x1::option::borrow<u64>(&arg1);
            let (v1, _, _, _, v5) = 0x10cd0f1d830557ec565ca2efa018dcede8a9afcdfde98019e0c8c7726edd91f5::daily_streak::read_and_sync_user_daily_streak_state(arg0, arg3, arg4, arg5);
            assert!(!v5, 13841817925787451443);
            assert!(v1 >= *v0, 13842099405059260469);
        };
        if (0x1::option::is_some<u64>(&arg2)) {
            let (v6, _) = 0x12936bef50c5ce93fd6e0ec805ac760660d7c5c58a860e920a6fd8ff47c26af8::vip::read_player_vip_data(arg0, arg3, arg5);
            assert!(v6 >= *0x1::option::borrow<u64>(&arg2), 13842380905805905975);
        };
    }

    fun ensure_reward_shape(arg0: &vector<GiveawayReward>) {
        let v0 = 0x1::vector::length<GiveawayReward>(arg0);
        assert!(v0 <= 200, 13837312423487602709);
        if (v0 == 0) {
            return
        };
        let v1 = 0;
        while (v1 < v0) {
            let v2 = 0x1::vector::borrow<GiveawayReward>(arg0, v1);
            let v3 = 0x1::vector::length<GiveawayCoinReward>(&v2.coin_rewards);
            assert!(v3 > 0, 13838156882777866267);
            assert!(v3 <= 100, 13837875412095991833);
            let v4 = 0x1::vector::empty<0x1::type_name::TypeName>();
            let v5 = 0;
            while (v5 < v3) {
                let v6 = &0x1::vector::borrow<GiveawayCoinReward>(&v2.coin_rewards, v5).coin_type;
                let (v7, _) = 0x1::vector::index_of<0x1::type_name::TypeName>(&v4, v6);
                assert!(!v7, 13840690196224016427);
                0x1::vector::push_back<0x1::type_name::TypeName>(&mut v4, *v6);
                v5 = v5 + 1;
            };
            v1 = v1 + 1;
        };
    }

    entry fun enter_giveaway(arg0: &mut 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse, arg1: &0x2::clock::Clock, arg2: &0x2::random::Random, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg4);
        assert!(registry_exists(arg0), 13835343726442446857);
        let v1 = borrow_giveaway_registry(arg0);
        assert!(v1.is_enabled, 13835906702165934093);
        let v2 = borrow_giveaway(v1, arg3);
        let v3 = ProtectedGiveawayKey{pos0: arg3};
        if (0x2::dynamic_object_field::exists<ProtectedGiveawayKey>(&v1.id, v3)) {
            assert!(v2.min_daily_streak == 0x1::option::some<u64>(2), 13845758343534870605);
        };
        assert!(!v2.is_settled, 13839002952680734751);
        assert!(0x2::clock::timestamp_ms(arg1) <= v2.entry_deadline_ms, 13836469712249159697);
        ensure_player_eligible(arg0, v2.min_daily_streak, v2.min_vip_level, v0, arg1, arg4);
        let v4 = borrow_giveaway_registry_mut(arg0);
        let v5 = borrow_giveaway_mut(v4, arg3);
        assert!(!v5.is_settled, 13839003017105244191);
        assert!(0x2::clock::timestamp_ms(arg1) <= v5.entry_deadline_ms, 13836469746608898065);
        let v6 = GiveawayEntryKey{pos0: v0};
        assert!(!0x2::dynamic_object_field::exists<GiveawayEntryKey>(&v5.id, v6), 13836751234470641683);
        let v7 = GiveawayEntry{
            id    : 0x2::object::new(arg4),
            count : 1,
        };
        0x2::dynamic_object_field::add<GiveawayEntryKey, GiveawayEntry>(&mut v5.id, v6, v7);
        v5.total_participants = v5.total_participants + 1;
        reservoir_sample_player(v5, v0, arg2, arg4);
        let v8 = GiveawayEntryEvent{
            giveaway_id        : arg3,
            player             : v0,
            total_participants : v5.total_participants,
            candidate_count    : 0x1::vector::length<address>(&v5.candidate_players),
        };
        0x2::event::emit<GiveawayEntryEvent>(v8);
        if (v5.apply_anti_bot_penalty) {
            apply_anti_bot_gas_penalty(arg4);
        };
    }

    fun find_claimable_reward_coin_slot(arg0: &vector<0x1::option::Option<address>>, arg1: &vector<GiveawayReward>, arg2: &vector<vector<bool>>, arg3: address, arg4: &0x1::type_name::TypeName) : (bool, bool, bool, u64, u64, u64) {
        let v0 = false;
        let v1 = false;
        let v2 = 0;
        while (v2 < 0x1::vector::length<0x1::option::Option<address>>(arg0)) {
            let v3 = 0x1::vector::borrow<0x1::option::Option<address>>(arg0, v2);
            if (0x1::option::is_some<address>(v3)) {
                if (*0x1::option::borrow<address>(v3) == arg3) {
                    v0 = true;
                    let (v4, v5, v6) = find_reward_coin(0x1::vector::borrow<GiveawayReward>(arg1, v2), arg4);
                    if (v4) {
                        v1 = true;
                        if (!*0x1::vector::borrow<bool>(0x1::vector::borrow<vector<bool>>(arg2, v2), v5)) {
                            return (true, true, true, v2, v5, v6)
                        };
                    };
                };
            };
            v2 = v2 + 1;
        };
        (v0, v1, false, 0, 0, 0)
    }

    fun find_reward_coin(arg0: &GiveawayReward, arg1: &0x1::type_name::TypeName) : (bool, u64, u64) {
        let v0 = 0;
        while (v0 < 0x1::vector::length<GiveawayCoinReward>(&arg0.coin_rewards)) {
            let v1 = 0x1::vector::borrow<GiveawayCoinReward>(&arg0.coin_rewards, v0);
            if (&v1.coin_type == arg1) {
                return (true, v0, v1.amount)
            };
            v0 = v0 + 1;
        };
        (false, 0, 0)
    }

    fun giveaway_exists(arg0: &GiveawayRegistry, arg1: u64) : bool {
        let v0 = GiveawayKey{pos0: arg1};
        if (0x2::dynamic_object_field::exists<GiveawayKey>(&arg0.id, v0)) {
            true
        } else {
            let v2 = ProtectedGiveawayKey{pos0: arg1};
            0x2::dynamic_object_field::exists<ProtectedGiveawayKey>(&arg0.id, v2)
        }
    }

    public fun make_coin_reward<T0>(arg0: u64) : GiveawayCoinReward {
        GiveawayCoinReward{
            coin_type                    : 0x1::type_name::with_defining_ids<T0>(),
            amount                       : arg0,
            sweet_house_id               : 0x2::object::id_from_address(@0x0),
            rakeback_pool_total_snapshot : 0,
        }
    }

    public fun make_coin_reward_for_house<T0>(arg0: &0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse, arg1: u64) : GiveawayCoinReward {
        let v0 = if (0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::house_exists<T0>(arg0)) {
            0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::total_rakeback_pool_balance<T0>(arg0)
        } else {
            0
        };
        GiveawayCoinReward{
            coin_type                    : 0x1::type_name::with_defining_ids<T0>(),
            amount                       : arg1,
            sweet_house_id               : 0x2::object::id<0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse>(arg0),
            rakeback_pool_total_snapshot : v0,
        }
    }

    public fun make_reward(arg0: vector<GiveawayCoinReward>) : GiveawayReward {
        let v0 = 0x1::vector::length<GiveawayCoinReward>(&arg0);
        assert!(v0 > 0, 13838155160495980571);
        assert!(v0 <= 100, 13837873689814106137);
        let v1 = 0x1::vector::empty<0x1::type_name::TypeName>();
        let v2 = 0;
        while (v2 < v0) {
            let v3 = &0x1::vector::borrow<GiveawayCoinReward>(&arg0, v2).coin_type;
            let (v4, _) = 0x1::vector::index_of<0x1::type_name::TypeName>(&v1, v3);
            assert!(!v4, 13840688469647163435);
            0x1::vector::push_back<0x1::type_name::TypeName>(&mut v1, *v3);
            v2 = v2 + 1;
        };
        GiveawayReward{coin_rewards: arg0}
    }

    public fun manager_add_or_increase_giveaway_reward_coin<T0>(arg0: &mut 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse, arg1: &0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::core::ManagerRegistry, arg2: &0x2::clock::Clock, arg3: u64, arg4: u64, arg5: u64, arg6: &mut 0x2::tx_context::TxContext) {
        0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::core::assert_is_manager<Giveaway>(arg1, 0x2::tx_context::sender(arg6));
        assert!(registry_exists(arg0), 13835343631953166345);
        add_or_increase_giveaway_reward_coin_internal<T0>(arg0, arg2, arg3, arg4, arg5);
    }

    public fun manager_create_giveaway(arg0: &mut 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse, arg1: &0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::core::ManagerRegistry, arg2: &0x2::clock::Clock, arg3: u64, arg4: 0x1::option::Option<u64>, arg5: 0x1::option::Option<u64>, arg6: 0x1::option::Option<u64>, arg7: vector<GiveawayReward>, arg8: bool, arg9: &mut 0x2::tx_context::TxContext) : u64 {
        0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::core::assert_is_manager<Giveaway>(arg1, 0x2::tx_context::sender(arg9));
        assert!(registry_exists(arg0), 13835342983413104649);
        create_giveaway_internal(arg0, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9)
    }

    public fun manager_create_registry(arg0: &mut 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse, arg1: &0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::core::ManagerRegistry, arg2: &mut 0x2::tx_context::TxContext) {
        0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::core::assert_is_manager<Giveaway>(arg1, 0x2::tx_context::sender(arg2));
        create_registry_internal(arg0, arg2);
    }

    public fun manager_remove_version(arg0: &mut 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse, arg1: &0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::core::ManagerRegistry, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) {
        0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::core::assert_is_manager<Giveaway>(arg1, 0x2::tx_context::sender(arg3));
        let v0 = borrow_giveaway_registry_mut_unchecked(arg0);
        remove_version_internal(v0, arg2);
    }

    public fun manager_set_registry_enabled(arg0: &mut 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse, arg1: &0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::core::ManagerRegistry, arg2: bool, arg3: &mut 0x2::tx_context::TxContext) {
        0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::core::assert_is_manager<Giveaway>(arg1, 0x2::tx_context::sender(arg3));
        set_registry_enabled_internal(arg0, arg2);
    }

    fun move_to_settled(arg0: &mut GiveawayRegistry, arg1: u64) {
        let (v0, v1) = 0x1::vector::index_of<u64>(&arg0.active_giveaways, &arg1);
        if (v0) {
            0x1::vector::swap_remove<u64>(&mut arg0.active_giveaways, v1);
        };
    }

    fun package_version() : u64 {
        2
    }

    fun push_active_giveaway(arg0: &mut GiveawayRegistry, arg1: u64) {
        0x1::vector::push_back<u64>(&mut arg0.active_giveaways, arg1);
    }

    fun registry_exists(arg0: &0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse) : bool {
        let v0 = GiveawayRegistryKey{dummy_field: false};
        0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::dof_exists<GiveawayRegistryKey>(arg0, v0)
    }

    fun remove_version_internal(arg0: &mut GiveawayRegistry, arg1: u64) {
        assert!(0x2::vec_set::contains<u64>(&arg0.version_set, &arg1), 13843222319964356669);
        0x2::vec_set::remove<u64>(&mut arg0.version_set, &arg1);
        let v0 = GiveawayRegistryVersionChangedEvent{
            version_number : arg1,
            is_added       : false,
        };
        0x2::event::emit<GiveawayRegistryVersionChangedEvent>(v0);
    }

    fun reservoir_sample_player(arg0: &mut GiveawayObject, arg1: address, arg2: &0x2::random::Random, arg3: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::random::new_generator(arg2, arg3);
        if (0x1::vector::length<address>(&arg0.candidate_players) < 200) {
            0x1::vector::push_back<address>(&mut arg0.candidate_players, arg1);
            return
        };
        let v1 = arg0.total_participants;
        let v2 = if (v1 == 0) {
            0
        } else {
            v1 - 1
        };
        if (0x2::random::generate_u64_in_range(&mut v0, 0, v2) < 200) {
            *0x1::vector::borrow_mut<address>(&mut arg0.candidate_players, 0x2::random::generate_u64_in_range(&mut v0, 0, 200 - 1)) = arg1;
        };
    }

    fun set_registry_enabled_internal(arg0: &mut 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse, arg1: bool) {
        assert!(registry_exists(arg0), 13835341368505401353);
        let v0 = borrow_giveaway_registry_mut(arg0);
        let v1 = v0.is_enabled;
        v0.is_enabled = arg1;
        if (v1 != arg1) {
            let v2 = GiveawayRegistryEnabledEvent{
                previous_is_enabled : v1,
                is_enabled          : arg1,
            };
            0x2::event::emit<GiveawayRegistryEnabledEvent>(v2);
        };
    }

    entry fun settle_giveaway(arg0: &mut 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse, arg1: &0x2::clock::Clock, arg2: &0x2::random::Random, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(registry_exists(arg0), 13835344203183816713);
        let v0 = borrow_giveaway_registry_mut(arg0);
        let v1 = borrow_giveaway_mut(v0, arg3);
        assert!(!v1.is_settled, 13839003399357333535);
        assert!(0x2::clock::timestamp_ms(arg1) > v1.entry_deadline_ms, 13838721928675459101);
        assert!(0x1::vector::length<GiveawayReward>(&v1.rewards) > 0, 13837596033063190551);
        assign_winners(v1, arg2, arg4);
        let v2 = 0x2::clock::timestamp_ms(arg1);
        v1.is_settled = true;
        v1.settled_at_ms = 0x1::option::some<u64>(v2);
        let v3 = borrow_giveaway_registry_mut(arg0);
        move_to_settled(v3, arg3);
        let v4 = GiveawaySettledEvent{
            giveaway_id   : arg3,
            settled_at_ms : v2,
            winner_count  : count_winners(&v1.winners),
            winners       : copy_winner_slots(&v1.winners),
        };
        0x2::event::emit<GiveawaySettledEvent>(v4);
    }

    fun validate_reward_coin_configuration_on_create(arg0: &0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse, arg1: &vector<GiveawayReward>) {
        let v0 = 0x1::vector::empty<0x1::type_name::TypeName>();
        let v1 = vector[];
        let v2 = vector[];
        let v3 = 0;
        while (v3 < 0x1::vector::length<GiveawayReward>(arg1)) {
            let v4 = 0x1::vector::borrow<GiveawayReward>(arg1, v3);
            let v5 = 0;
            while (v5 < 0x1::vector::length<GiveawayCoinReward>(&v4.coin_rewards)) {
                let v6 = 0x1::vector::borrow<GiveawayCoinReward>(&v4.coin_rewards, v5);
                assert!(v6.amount > 0, 13843786515458555969);
                assert!(0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::house_exists_by_type(arg0, v6.coin_type), 13844630953273983047);
                assert!(v6.sweet_house_id == 0x2::object::id<0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse>(arg0), 13844912436840759369);
                let (v7, v8) = 0x1::vector::index_of<0x1::type_name::TypeName>(&v0, &v6.coin_type);
                if (v7) {
                    let v9 = 0x1::vector::borrow_mut<u64>(&mut v1, v8);
                    *v9 = *v9 + v6.amount;
                    let v10 = 0x1::vector::borrow_mut<u64>(&mut v2, v8);
                    if (v6.rakeback_pool_total_snapshot < *v10) {
                        *v10 = v6.rakeback_pool_total_snapshot;
                    };
                } else {
                    0x1::vector::push_back<0x1::type_name::TypeName>(&mut v0, v6.coin_type);
                    0x1::vector::push_back<u64>(&mut v1, v6.amount);
                    0x1::vector::push_back<u64>(&mut v2, v6.rakeback_pool_total_snapshot);
                };
                v5 = v5 + 1;
            };
            v3 = v3 + 1;
        };
        let v11 = 0;
        while (v11 < 0x1::vector::length<0x1::type_name::TypeName>(&v0)) {
            assert!(*0x1::vector::borrow<u64>(&v2, v11) >= *0x1::vector::borrow<u64>(&v1, v11), 13844068127874351171);
            v11 = v11 + 1;
        };
    }

    // decompiled from Move bytecode v7
}

