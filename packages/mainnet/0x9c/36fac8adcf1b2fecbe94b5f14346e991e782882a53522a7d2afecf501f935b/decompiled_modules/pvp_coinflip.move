module 0x29162faf01a8135630e0a32bbe4ce47f69607b24dbb1edea3800861f91d0030a::pvp_coinflip {
    struct PvpCoinflipParametersSetEvent<phantom T0> has copy, drop {
        coin_type: 0x1::type_name::TypeName,
        house_edge_bps: u64,
        min_stake: u64,
        is_new: bool,
    }

    struct PvpCoinflipSettingsCreatedEvent has copy, drop {
        settings_id: 0x2::object::ID,
        registry_id: 0x2::object::ID,
        creator: address,
    }

    struct PvpCoinflipRegistryVersionChangedEvent has copy, drop {
        version_number: u64,
        is_added: bool,
    }

    struct GameCreatedEvent<phantom T0> has copy, drop {
        game_id: 0x2::object::ID,
        creator: address,
        creator_is_tails: bool,
        is_private: bool,
        joiner_is_tails: bool,
        stake_per_player: u64,
        house_edge_bps: u64,
        coin_type: 0x1::type_name::TypeName,
    }

    struct GameResolvedEvent<phantom T0> has copy, drop {
        game_id: 0x2::object::ID,
        creator: address,
        joiner: address,
        winner: address,
        creator_is_tails: bool,
        is_private: bool,
        joiner_is_tails: bool,
        stake_per_player: u64,
        total_pot: u64,
        house_edge_amount: u64,
        payout_amount: u64,
        coin_type: 0x1::type_name::TypeName,
    }

    struct GameCancelledEvent<phantom T0> has copy, drop {
        game_id: 0x2::object::ID,
        creator: address,
        creator_is_tails: bool,
        is_private: bool,
        stake_per_player: u64,
        coin_type: 0x1::type_name::TypeName,
    }

    struct PvpCoinflip has copy, drop, store {
        dummy_field: bool,
    }

    struct PvpCoinflipSettingsKey has copy, drop, store {
        dummy_field: bool,
    }

    struct PvpCoinflipSettings has store, key {
        id: 0x2::object::UID,
    }

    struct PvpCoinflipRegistryKey has copy, drop, store {
        dummy_field: bool,
    }

    struct PvpCoinflipRegistry has store, key {
        id: 0x2::object::UID,
        version_set: 0x2::vec_set::VecSet<u64>,
    }

    struct Parameters<phantom T0> has store, key {
        id: 0x2::object::UID,
        house_edge_bps: u64,
        min_stake: u64,
    }

    struct Game<phantom T0> has store, key {
        id: 0x2::object::UID,
        creator: address,
        creator_is_tails: bool,
        is_private: bool,
        creator_metadata: 0x2::vec_map::VecMap<0x1::string::String, vector<u8>>,
        joiner: address,
        winner: address,
        stake_per_player: u64,
        house_edge_bps: u64,
        stake_pot: 0x2::balance::Balance<T0>,
    }

    public fun admin_add_version(arg0: &mut 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse, arg1: &0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::core::AdminCap, arg2: u64) {
        let v0 = PvpCoinflip{dummy_field: false};
        let v1 = PvpCoinflipRegistryKey{dummy_field: false};
        assert!(0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::dof_exists_with_type<PvpCoinflip, PvpCoinflipRegistryKey, PvpCoinflipRegistry>(arg0, v0, v1), 13837593039470985239);
        let v2 = 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::operator_borrow_operator_dof_mut<PvpCoinflip, PvpCoinflipRegistryKey, PvpCoinflipRegistry>(arg0, v0, v1);
        if (!0x2::vec_set::contains<u64>(&v2.version_set, &arg2)) {
            0x2::vec_set::insert<u64>(&mut v2.version_set, arg2);
            let v3 = PvpCoinflipRegistryVersionChangedEvent{
                version_number : arg2,
                is_added       : true,
            };
            0x2::event::emit<PvpCoinflipRegistryVersionChangedEvent>(v3);
        };
    }

    public fun admin_create_pvp_coinflip_settings(arg0: &mut 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse, arg1: &0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::core::AdminCap, arg2: &mut 0x2::tx_context::TxContext) {
        create_pvp_coinflip_settings(arg0, arg2);
    }

    public fun admin_remove_version(arg0: &mut 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse, arg1: &0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::core::AdminCap, arg2: u64) {
        let v0 = PvpCoinflip{dummy_field: false};
        let v1 = PvpCoinflipRegistryKey{dummy_field: false};
        assert!(0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::dof_exists_with_type<PvpCoinflip, PvpCoinflipRegistryKey, PvpCoinflipRegistry>(arg0, v0, v1), 13837593198384775191);
        let v2 = 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::operator_borrow_operator_dof_mut<PvpCoinflip, PvpCoinflipRegistryKey, PvpCoinflipRegistry>(arg0, v0, v1);
        remove_version_internal(v2, arg2);
    }

    public fun admin_set_parameters<T0>(arg0: &mut 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse, arg1: &0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::core::AdminCap, arg2: u64, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) {
        set_parameters<T0>(arg0, arg2, arg3, arg4);
    }

    fun assert_metadata_bounded(arg0: &0x2::vec_map::VecMap<0x1::string::String, vector<u8>>) {
        let v0 = 0x2::vec_map::length<0x1::string::String, vector<u8>>(arg0);
        assert!(v0 <= 16, 13839845144228266021);
        let v1 = 0;
        let v2 = 0;
        while (v2 < v0) {
            let (v3, v4) = 0x2::vec_map::get_entry_by_idx<0x1::string::String, vector<u8>>(arg0, v2);
            let v5 = v1 + 0x1::string::length(v3);
            v1 = v5 + 0x1::vector::length<u8>(v4);
            v2 = v2 + 1;
        };
        assert!(v1 <= 2048, 13839845169998069797);
    }

    fun assert_valid_version(arg0: &PvpCoinflipRegistry) {
        let v0 = package_version();
        assert!(0x2::vec_set::contains<u64>(&arg0.version_set, &v0), 13838999465167421473);
    }

    public fun borrow_game<T0>(arg0: &0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse, arg1: 0x2::object::ID) : &Game<T0> {
        let v0 = borrow_pvp_coinflip_registry(arg0);
        assert!(game_exists<T0>(v0, arg1), 13837874033411489817);
        0x2::dynamic_object_field::borrow<0x2::object::ID, Game<T0>>(&v0.id, arg1)
    }

    fun borrow_mut_parameters<T0>(arg0: &mut PvpCoinflipSettings) : &mut Parameters<T0> {
        assert!(parameters_exist<T0>(arg0), 13835622156287344649);
        0x2::dynamic_object_field::borrow_mut<0x1::type_name::TypeName, Parameters<T0>>(&mut arg0.id, 0x1::type_name::with_defining_ids<T0>())
    }

    public fun borrow_parameters<T0>(arg0: &PvpCoinflipSettings) : &Parameters<T0> {
        assert!(parameters_exist<T0>(arg0), 13835622130517540873);
        0x2::dynamic_object_field::borrow<0x1::type_name::TypeName, Parameters<T0>>(&arg0.id, 0x1::type_name::with_defining_ids<T0>())
    }

    public fun borrow_pvp_coinflip_registry(arg0: &0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse) : &PvpCoinflipRegistry {
        let v0 = PvpCoinflipRegistryKey{dummy_field: false};
        let v1 = PvpCoinflip{dummy_field: false};
        assert!(0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::dof_exists_with_type<PvpCoinflip, PvpCoinflipRegistryKey, PvpCoinflipRegistry>(arg0, v1, v0), 13837592326506414103);
        let v2 = 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::borrow_operator_dof<PvpCoinflip, PvpCoinflipRegistryKey, PvpCoinflipRegistry>(arg0, v0);
        assert_valid_version(v2);
        v2
    }

    fun borrow_pvp_coinflip_registry_mut(arg0: &mut 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse) : &mut PvpCoinflipRegistry {
        let v0 = PvpCoinflip{dummy_field: false};
        let v1 = PvpCoinflipRegistryKey{dummy_field: false};
        assert!(0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::dof_exists_with_type<PvpCoinflip, PvpCoinflipRegistryKey, PvpCoinflipRegistry>(arg0, v0, v1), 13837592395225890839);
        let v2 = 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::operator_borrow_operator_dof_mut<PvpCoinflip, PvpCoinflipRegistryKey, PvpCoinflipRegistry>(arg0, v0, v1);
        assert_valid_version(v2);
        v2
    }

    public fun borrow_pvp_coinflip_settings(arg0: &0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse) : &PvpCoinflipSettings {
        borrow_pvp_coinflip_registry(arg0);
        let v0 = PvpCoinflipSettingsKey{dummy_field: false};
        let v1 = PvpCoinflip{dummy_field: false};
        assert!(0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::dof_exists_with_type<PvpCoinflip, PvpCoinflipSettingsKey, PvpCoinflipSettings>(arg0, v1, v0), 13835340346303053831);
        0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::borrow_operator_dof<PvpCoinflip, PvpCoinflipSettingsKey, PvpCoinflipSettings>(arg0, v0)
    }

    fun borrow_pvp_coinflip_settings_mut(arg0: &mut 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse) : &mut PvpCoinflipSettings {
        let v0 = PvpCoinflipRegistryKey{dummy_field: false};
        let v1 = PvpCoinflip{dummy_field: false};
        assert!(0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::dof_exists_with_type<PvpCoinflip, PvpCoinflipRegistryKey, PvpCoinflipRegistry>(arg0, v1, v0), 13837592210542297111);
        assert_valid_version(0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::borrow_operator_dof<PvpCoinflip, PvpCoinflipRegistryKey, PvpCoinflipRegistry>(arg0, v0));
        let v2 = PvpCoinflip{dummy_field: false};
        let v3 = PvpCoinflipSettingsKey{dummy_field: false};
        assert!(0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::dof_exists_with_type<PvpCoinflip, PvpCoinflipSettingsKey, PvpCoinflipSettings>(arg0, v2, v3), 13835340466562138119);
        0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::operator_borrow_operator_dof_mut<PvpCoinflip, PvpCoinflipSettingsKey, PvpCoinflipSettings>(arg0, v2, v3)
    }

    entry fun cancel_game<T0>(arg0: 0x2::object::ID, arg1: &mut 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse, arg2: &mut 0x2::tx_context::TxContext) {
        let v0 = cancel_game_internal<T0>(arg0, arg1, arg2);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(v0, 0x2::tx_context::sender(arg2));
    }

    fun cancel_game_internal<T0>(arg0: 0x2::object::ID, arg1: &mut 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse, arg2: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        let v0 = borrow_pvp_coinflip_registry_mut(arg1);
        assert!(game_exists<T0>(v0, arg0), 13837876387053568025);
        let v1 = 0x2::dynamic_object_field::borrow<0x2::object::ID, Game<T0>>(&v0.id, arg0);
        assert!(v1.creator == 0x2::tx_context::sender(arg2), 13838157870620344347);
        assert!(v1.joiner == @0x0, 13836750500031102993);
        let Game {
            id               : v2,
            creator          : v3,
            creator_is_tails : v4,
            is_private       : v5,
            creator_metadata : _,
            joiner           : v7,
            winner           : _,
            stake_per_player : v9,
            house_edge_bps   : _,
            stake_pot        : v11,
        } = 0x2::dynamic_object_field::remove<0x2::object::ID, Game<T0>>(&mut borrow_pvp_coinflip_registry_mut(arg1).id, arg0);
        let v12 = v11;
        assert!(v7 == @0x0, 13836750585930448913);
        0x2::balance::destroy_zero<T0>(v12);
        0x2::object::delete(v2);
        let v13 = GameCancelledEvent<T0>{
            game_id          : arg0,
            creator          : v3,
            creator_is_tails : v4,
            is_private       : v5,
            stake_per_player : v9,
            coin_type        : 0x1::type_name::with_defining_ids<T0>(),
        };
        0x2::event::emit<GameCancelledEvent<T0>>(v13);
        0x2::coin::from_balance<T0>(0x2::balance::withdraw_all<T0>(&mut v12), arg2)
    }

    fun compute_house_edge_amount(arg0: u64, arg1: u64) : u64 {
        (((arg0 as u128) * (arg1 as u128) / (10000 as u128)) as u64)
    }

    fun create_and_process_player_stake_ticket<T0>(arg0: &mut 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse, arg1: address, arg2: bool, arg3: bool, arg4: u64, arg5: u64, arg6: 0x2::balance::Balance<T0>, arg7: 0x2::vec_map::VecMap<0x1::string::String, vector<u8>>, arg8: 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::oracle::PriceQuote, arg9: &0x2::clock::Clock, arg10: &0x2::random::Random, arg11: &mut 0x2::tx_context::TxContext) : 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::core::StakeTicket<T0, PvpCoinflip> {
        let v0 = PvpCoinflip{dummy_field: false};
        let v1 = 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::operator_put_private_pool_and_get_stake_ticket_with_stake_amount<T0, PvpCoinflip>(arg0, v0, 0x2::coin::from_balance<T0>(arg6, arg11), arg4, 1, arg5, arg1, arg11);
        0x13a877d974d59f54d8affa4d345bf794cf8e9e936d9d22100c801c95b415930f::loyalty::process_stake_ticket_with_quote<T0, PvpCoinflip>(&mut v1, arg0, merge_player_side_metadata(arg7, arg2, arg3), arg8, arg9, arg10, arg11);
        v1
    }

    public fun create_game<T0>(arg0: &mut 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse, arg1: 0x2::coin::Coin<T0>, arg2: bool, arg3: bool, arg4: vector<0x1::string::String>, arg5: vector<vector<u8>>, arg6: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        let v0 = borrow_parameters<T0>(borrow_pvp_coinflip_settings(arg0));
        let v1 = v0.house_edge_bps;
        assert!(v1 >= 100 && v1 <= 2000, 13835904893984571403);
        assert!(0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::operator_stake_config_exists<T0, PvpCoinflip>(arg0), 13838719652342923295);
        let v2 = 0x2::coin::value<T0>(&arg1);
        assert!(v2 >= v0.min_stake, 13836467865413091343);
        assert!(v2 <= 9223372036854775807, 13838438194545950749);
        let v3 = 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::utils::build_metadata<0x1::string::String, vector<u8>>(arg4, arg5);
        assert_metadata_bounded(&v3);
        let v4 = Game<T0>{
            id               : 0x2::object::new(arg6),
            creator          : 0x2::tx_context::sender(arg6),
            creator_is_tails : arg2,
            is_private       : arg3,
            creator_metadata : v3,
            joiner           : @0x0,
            winner           : @0x0,
            stake_per_player : v2,
            house_edge_bps   : v1,
            stake_pot        : 0x2::coin::into_balance<T0>(arg1),
        };
        let v5 = 0x2::object::id<Game<T0>>(&v4);
        0x2::dynamic_object_field::add<0x2::object::ID, Game<T0>>(&mut borrow_pvp_coinflip_registry_mut(arg0).id, v5, v4);
        let v6 = GameCreatedEvent<T0>{
            game_id          : v5,
            creator          : 0x2::tx_context::sender(arg6),
            creator_is_tails : arg2,
            is_private       : arg3,
            joiner_is_tails  : !arg2,
            stake_per_player : v2,
            house_edge_bps   : v1,
            coin_type        : 0x1::type_name::with_defining_ids<T0>(),
        };
        0x2::event::emit<GameCreatedEvent<T0>>(v6);
        v5
    }

    fun create_pvp_coinflip_settings(arg0: &mut 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = PvpCoinflip{dummy_field: false};
        let v1 = PvpCoinflipSettings{id: 0x2::object::new(arg1)};
        let v2 = PvpCoinflipRegistry{
            id          : 0x2::object::new(arg1),
            version_set : 0x2::vec_set::singleton<u64>(package_version()),
        };
        let v3 = PvpCoinflipSettingsKey{dummy_field: false};
        0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::operator_add_operator_dof<PvpCoinflip, PvpCoinflipSettingsKey, PvpCoinflipSettings>(arg0, v0, v3, v1);
        let v4 = PvpCoinflipRegistryKey{dummy_field: false};
        0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::operator_add_operator_dof<PvpCoinflip, PvpCoinflipRegistryKey, PvpCoinflipRegistry>(arg0, v0, v4, v2);
        let v5 = PvpCoinflipSettingsCreatedEvent{
            settings_id : 0x2::object::id<PvpCoinflipSettings>(&v1),
            registry_id : 0x2::object::id<PvpCoinflipRegistry>(&v2),
            creator     : 0x2::tx_context::sender(arg1),
        };
        0x2::event::emit<PvpCoinflipSettingsCreatedEvent>(v5);
    }

    public fun creator<T0>(arg0: &Game<T0>) : address {
        arg0.creator
    }

    public fun creator_is_tails<T0>(arg0: &Game<T0>) : bool {
        arg0.creator_is_tails
    }

    fun game_exists<T0>(arg0: &PvpCoinflipRegistry, arg1: 0x2::object::ID) : bool {
        0x2::dynamic_object_field::exists_with_type<0x2::object::ID, Game<T0>>(&arg0.id, arg1)
    }

    public fun game_exists_in_registry<T0>(arg0: &0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse, arg1: 0x2::object::ID) : bool {
        game_exists<T0>(borrow_pvp_coinflip_registry(arg0), arg1)
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
    }

    public fun is_private<T0>(arg0: &Game<T0>) : bool {
        arg0.is_private
    }

    entry fun join_game<T0>(arg0: 0x2::object::ID, arg1: &mut 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse, arg2: 0x2::coin::Coin<T0>, arg3: vector<0x1::string::String>, arg4: vector<vector<u8>>, arg5: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg6: &0x2::clock::Clock, arg7: &0x2::random::Random, arg8: &mut 0x2::tx_context::TxContext) {
        let v0 = borrow_pvp_coinflip_registry_mut(arg1);
        assert!(game_exists<T0>(v0, arg0), 13837876009096445977);
        let (v1, v2, _, _, v5) = join_game_internal<T0>(0x2::dynamic_object_field::remove<0x2::object::ID, Game<T0>>(&mut v0.id, arg0), arg1, arg2, 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::utils::build_metadata<0x1::string::String, vector<u8>>(arg3, arg4), 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::oracle::read_price_quote(arg5), arg6, arg7, arg8);
        let Game {
            id               : v6,
            creator          : v7,
            creator_is_tails : _,
            is_private       : _,
            creator_metadata : _,
            joiner           : v11,
            winner           : _,
            stake_per_player : _,
            house_edge_bps   : _,
            stake_pot        : v15,
        } = v1;
        0x2::balance::destroy_zero<T0>(v15);
        0x2::object::delete(v6);
        pay_pot<T0>(0x2::coin::into_balance<T0>(v5), v2, v7, v11);
    }

    fun join_game_internal<T0>(arg0: Game<T0>, arg1: &mut 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse, arg2: 0x2::coin::Coin<T0>, arg3: 0x2::vec_map::VecMap<0x1::string::String, vector<u8>>, arg4: 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::oracle::PriceQuote, arg5: &0x2::clock::Clock, arg6: &0x2::random::Random, arg7: &mut 0x2::tx_context::TxContext) : (Game<T0>, address, u64, u64, 0x2::coin::Coin<T0>) {
        assert!(0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::operator_stake_config_exists<T0, PvpCoinflip>(arg1), 13838719867091288095);
        let v0 = 0x2::tx_context::sender(arg7);
        assert!(v0 != arg0.creator, 13837031030115139603);
        assert!(arg0.joiner == @0x0, 13836749559433265169);
        assert!(0x2::coin::value<T0>(&arg2) == arg0.stake_per_player, 13837312522271850517);
        assert!(arg0.stake_per_player <= 9223372036854775807, 13838438426474184733);
        assert_metadata_bounded(&arg0.creator_metadata);
        assert_metadata_bounded(&arg3);
        let v1 = arg0.stake_per_player * 2;
        let v2 = compute_house_edge_amount(v1, arg0.house_edge_bps);
        let v3 = v1 - v2;
        let v4 = !arg0.creator_is_tails;
        let v5 = create_and_process_player_stake_ticket<T0>(arg1, arg0.creator, arg0.creator_is_tails, v4, arg0.stake_per_player, v3, 0x2::balance::withdraw_all<T0>(&mut arg0.stake_pot), arg0.creator_metadata, arg4, arg5, arg6, arg7);
        let v6 = create_and_process_player_stake_ticket<T0>(arg1, v0, v4, arg0.creator_is_tails, arg0.stake_per_player, v3, 0x2::coin::into_balance<T0>(arg2), arg3, arg4, arg5, arg6, arg7);
        let v7 = 0x2::random::new_generator(arg6, arg7);
        let v8 = if (0x2::random::generate_u64_in_range(&mut v7, 0, 1) == 0) {
            arg0.creator
        } else {
            v0
        };
        let v9 = v8 == arg0.creator;
        if (!v9) {
            let v10 = 0;
            while (v10 < 100) {
                v10 = v10 + 1;
            };
        };
        let v11 = 0x2::vec_map::empty<0x1::string::String, vector<u8>>();
        0x2::vec_map::insert<0x1::string::String, vector<u8>>(&mut v11, 0x1::string::utf8(b"win"), 0x2::bcs::to_bytes<bool>(&v9));
        0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::core::add_game_details<T0, PvpCoinflip>(&mut v5, v11);
        let v12 = 0x2::vec_map::empty<0x1::string::String, vector<u8>>();
        let v13 = !v9;
        0x2::vec_map::insert<0x1::string::String, vector<u8>>(&mut v12, 0x1::string::utf8(b"win"), 0x2::bcs::to_bytes<bool>(&v13));
        0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::core::add_game_details<T0, PvpCoinflip>(&mut v6, v12);
        let v14 = if (v9) {
            v3
        } else {
            0
        };
        0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::core::add_outcome_amount<T0, PvpCoinflip>(&mut v5, v14);
        let v15 = if (v9) {
            0
        } else {
            v3
        };
        0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::core::add_outcome_amount<T0, PvpCoinflip>(&mut v6, v15);
        let v16 = PvpCoinflip{dummy_field: false};
        arg0.joiner = v0;
        arg0.winner = v8;
        let v17 = GameResolvedEvent<T0>{
            game_id           : 0x2::object::uid_to_inner(&arg0.id),
            creator           : arg0.creator,
            joiner            : v0,
            winner            : v8,
            creator_is_tails  : arg0.creator_is_tails,
            is_private        : arg0.is_private,
            joiner_is_tails   : v4,
            stake_per_player  : arg0.stake_per_player,
            total_pot         : v1,
            house_edge_amount : v2,
            payout_amount     : v3,
            coin_type         : 0x1::type_name::with_defining_ids<T0>(),
        };
        0x2::event::emit<GameResolvedEvent<T0>>(v17);
        (arg0, v8, v2, v3, 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::operator_take_and_destroy_duel_stake_tickets<T0, PvpCoinflip>(arg1, v16, v5, v6, v9, arg6, arg7))
    }

    entry fun join_game_v2<T0>(arg0: 0x2::object::ID, arg1: &mut 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse, arg2: 0x2::coin::Coin<T0>, arg3: vector<0x1::string::String>, arg4: vector<vector<u8>>, arg5: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg6: &0x2::clock::Clock, arg7: &0x2::random::Random, arg8: &mut 0x2::tx_context::TxContext) {
        let v0 = borrow_pvp_coinflip_registry_mut(arg1);
        assert!(game_exists<T0>(v0, arg0), 13837876215254876185);
        let (v1, v2, _, _, v5) = join_game_internal<T0>(0x2::dynamic_object_field::remove<0x2::object::ID, Game<T0>>(&mut v0.id, arg0), arg1, arg2, 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::utils::build_metadata<0x1::string::String, vector<u8>>(arg3, arg4), 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::oracle::read_price_quote_v2(arg5), arg6, arg7, arg8);
        let Game {
            id               : v6,
            creator          : v7,
            creator_is_tails : _,
            is_private       : _,
            creator_metadata : _,
            joiner           : v11,
            winner           : _,
            stake_per_player : _,
            house_edge_bps   : _,
            stake_pot        : v15,
        } = v1;
        0x2::balance::destroy_zero<T0>(v15);
        0x2::object::delete(v6);
        pay_pot<T0>(0x2::coin::into_balance<T0>(v5), v2, v7, v11);
    }

    public fun joiner<T0>(arg0: &Game<T0>) : address {
        arg0.joiner
    }

    public fun joiner_is_tails<T0>(arg0: &Game<T0>) : bool {
        !arg0.creator_is_tails
    }

    public fun manager_create_pvp_coinflip_settings(arg0: &mut 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse, arg1: &0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::core::ManagerRegistry, arg2: &mut 0x2::tx_context::TxContext) {
        0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::core::assert_is_manager<PvpCoinflip>(arg1, 0x2::tx_context::sender(arg2));
        create_pvp_coinflip_settings(arg0, arg2);
    }

    public fun manager_remove_version(arg0: &mut 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse, arg1: &0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::core::ManagerRegistry, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) {
        0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::core::assert_is_manager<PvpCoinflip>(arg1, 0x2::tx_context::sender(arg3));
        let v0 = PvpCoinflip{dummy_field: false};
        let v1 = PvpCoinflipRegistryKey{dummy_field: false};
        assert!(0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::dof_exists_with_type<PvpCoinflip, PvpCoinflipRegistryKey, PvpCoinflipRegistry>(arg0, v0, v1), 13837593288579088407);
        let v2 = 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::operator_borrow_operator_dof_mut<PvpCoinflip, PvpCoinflipRegistryKey, PvpCoinflipRegistry>(arg0, v0, v1);
        remove_version_internal(v2, arg2);
    }

    public fun manager_set_parameters<T0>(arg0: &mut 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse, arg1: &0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::core::ManagerRegistry, arg2: u64, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) {
        0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::core::assert_is_manager<PvpCoinflip>(arg1, 0x2::tx_context::sender(arg4));
        set_parameters<T0>(arg0, arg2, arg3, arg4);
    }

    fun merge_player_side_metadata(arg0: 0x2::vec_map::VecMap<0x1::string::String, vector<u8>>, arg1: bool, arg2: bool) : 0x2::vec_map::VecMap<0x1::string::String, vector<u8>> {
        let v0 = 0x1::string::utf8(b"coin_side");
        if (0x2::vec_map::contains<0x1::string::String, vector<u8>>(&arg0, &v0)) {
            let (_, _) = 0x2::vec_map::remove<0x1::string::String, vector<u8>>(&mut arg0, &v0);
        };
        let v3 = if (arg1) {
            b"tails"
        } else {
            b"heads"
        };
        0x2::vec_map::insert<0x1::string::String, vector<u8>>(&mut arg0, v0, v3);
        let v4 = 0x1::string::utf8(b"opponent_coin_side");
        if (0x2::vec_map::contains<0x1::string::String, vector<u8>>(&arg0, &v4)) {
            let (_, _) = 0x2::vec_map::remove<0x1::string::String, vector<u8>>(&mut arg0, &v4);
        };
        let v7 = if (arg2) {
            b"tails"
        } else {
            b"heads"
        };
        0x2::vec_map::insert<0x1::string::String, vector<u8>>(&mut arg0, v4, v7);
        arg0
    }

    fun package_version() : u64 {
        2
    }

    fun parameters_exist<T0>(arg0: &PvpCoinflipSettings) : bool {
        0x2::dynamic_object_field::exists_with_type<0x1::type_name::TypeName, Parameters<T0>>(&arg0.id, 0x1::type_name::with_defining_ids<T0>())
    }

    public fun parameters_house_edge_bps<T0>(arg0: &Parameters<T0>) : u64 {
        arg0.house_edge_bps
    }

    public fun parameters_min_stake<T0>(arg0: &Parameters<T0>) : u64 {
        arg0.min_stake
    }

    fun pay_pot<T0>(arg0: 0x2::balance::Balance<T0>, arg1: address, arg2: address, arg3: address) {
        let (v0, v1) = if (arg1 == arg2) {
            (arg0, 0x2::balance::zero<T0>())
        } else {
            (0x2::balance::zero<T0>(), arg0)
        };
        0x2::balance::send_funds<T0>(v0, arg2);
        0x2::balance::send_funds<T0>(v1, arg3);
    }

    fun remove_version_internal(arg0: &mut PvpCoinflipRegistry, arg1: u64) {
        assert!(0x2::vec_set::contains<u64>(&arg0.version_set, &arg1), 13839281975231381539);
        0x2::vec_set::remove<u64>(&mut arg0.version_set, &arg1);
        let v0 = PvpCoinflipRegistryVersionChangedEvent{
            version_number : arg1,
            is_added       : false,
        };
        0x2::event::emit<PvpCoinflipRegistryVersionChangedEvent>(v0);
    }

    fun set_parameters<T0>(arg0: &mut 0xcbb0929f21450013ebe5e86e7139f2409da2e3ed212c51126a7e6448b795a43f::sweethouse::SweetHouse, arg1: u64, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(arg1 >= 100 && arg1 <= 2000, 13835903923321962507);
        let v0 = borrow_pvp_coinflip_settings_mut(arg0);
        let v1 = 0x1::type_name::with_defining_ids<T0>();
        let v2 = parameters_exist<T0>(v0);
        if (v2) {
            let v3 = borrow_mut_parameters<T0>(v0);
            v3.house_edge_bps = arg1;
            v3.min_stake = arg2;
        } else {
            let v4 = Parameters<T0>{
                id             : 0x2::object::new(arg3),
                house_edge_bps : arg1,
                min_stake      : arg2,
            };
            0x2::dynamic_object_field::add<0x1::type_name::TypeName, Parameters<T0>>(&mut v0.id, v1, v4);
        };
        let v5 = PvpCoinflipParametersSetEvent<T0>{
            coin_type      : v1,
            house_edge_bps : arg1,
            min_stake      : arg2,
            is_new         : !v2,
        };
        0x2::event::emit<PvpCoinflipParametersSetEvent<T0>>(v5);
    }

    public fun stake_per_player<T0>(arg0: &Game<T0>) : u64 {
        arg0.stake_per_player
    }

    public fun winner<T0>(arg0: &Game<T0>) : address {
        arg0.winner
    }

    // decompiled from Move bytecode v7
}

