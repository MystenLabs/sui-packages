module 0xf281ce6cd7cc61b6d93643b8ee18e8f0357e134ecd709330b6ff27384f540baa::connector {
    struct ConnectorAdminCap has store, key {
        id: 0x2::object::UID,
    }

    struct Connector has key {
        id: 0x2::object::UID,
        version: u64,
        registry: 0x1::option::Option<0x2::object::ID>,
        registry_cap: 0x1::option::Option<0xac68d245b45ec00bf85c9b8da7e5199d9d6d6f77b88877ac04f059bb35181de9::registry::RegistryAdminCap>,
        keeper: address,
        guard: address,
        paused: bool,
        epoch: u64,
        networks: 0x2::vec_map::VecMap<u32, Network>,
        blocked: 0x2::table::Table<0x1::type_name::TypeName, bool>,
        approvals: 0x2::table::Table<PeerKey, Approval>,
    }

    struct Network has copy, drop, store {
        addr_kind: u8,
        enabled: bool,
    }

    struct PeerKey has copy, drop, store {
        coin_type: 0x1::type_name::TypeName,
        eid: u32,
    }

    struct Approval has copy, drop, store {
        peer: 0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::bytes32::Bytes32,
        by_keeper: bool,
        epoch: u64,
        expires_at_ms: u64,
    }

    struct ConnectorCreated has copy, drop {
        connector_id: 0x2::object::ID,
        admin_cap_id: 0x2::object::ID,
    }

    struct KeysSet has copy, drop {
        keeper: address,
        guard: address,
        epoch: u64,
    }

    struct PausedSet has copy, drop {
        paused: bool,
        epoch: u64,
    }

    struct NetworkSet has copy, drop {
        eid: u32,
        addr_kind: u8,
        enabled: bool,
    }

    struct TokenBlockedSet has copy, drop {
        coin_type: 0x1::type_name::TypeName,
        blocked: bool,
    }

    struct RegistryCapDeposited has copy, drop {
        registry_id: 0x2::object::ID,
        cap_id: 0x2::object::ID,
    }

    struct RegistryCapWithdrawn has copy, drop {
        cap_id: 0x2::object::ID,
    }

    struct ConnectorMigrated has copy, drop {
        from: u64,
        to: u64,
    }

    struct TokenAllowed has copy, drop {
        coin_type: 0x1::type_name::TypeName,
        by_keeper: bool,
    }

    struct PeerApproved has copy, drop {
        coin_type: 0x1::type_name::TypeName,
        eid: u32,
        peer: 0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::bytes32::Bytes32,
        by_keeper: bool,
        expires_at_ms: u64,
    }

    struct PeerConnected has copy, drop {
        coin_type: 0x1::type_name::TypeName,
        eid: u32,
        peer: 0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::bytes32::Bytes32,
        confirmed_by_keeper: bool,
    }

    struct ApprovalCancelled has copy, drop {
        coin_type: 0x1::type_name::TypeName,
        eid: u32,
        peer: 0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::bytes32::Bytes32,
        by_keeper: bool,
    }

    public fun is_paused(arg0: &Connector) : bool {
        arg0.paused
    }

    public fun addr_bytes32() : u8 {
        2
    }

    public fun addr_evm() : u8 {
        0
    }

    public fun addr_starknet() : u8 {
        1
    }

    public fun allow_token<T0, T1>(arg0: &Connector, arg1: &mut 0xac68d245b45ec00bf85c9b8da7e5199d9d6d6f77b88877ac04f059bb35181de9::registry::BridgeRegistry, arg2: &0x1af3978b328f6d5aa6654b7a21d7bb3e58a910076cee1f9aa3b122f704c727b2::qcurve::QCurve<T0, T1>, arg3: &0x9a9627eb225315e9fff7b183a4bbbeaa37f67365750268a0d5d8816af11f84c3::mc_config::McConfig, arg4: &0x2::tx_context::TxContext) {
        assert_registry(arg0, arg1);
        assert_eligible<T0, T1>(arg0, arg2, arg3);
        if (0xac68d245b45ec00bf85c9b8da7e5199d9d6d6f77b88877ac04f059bb35181de9::registry::is_enabled<T0>(arg1) || 0xac68d245b45ec00bf85c9b8da7e5199d9d6d6f77b88877ac04f059bb35181de9::registry::is_allowed<T0>(arg1)) {
            return
        };
        0xac68d245b45ec00bf85c9b8da7e5199d9d6d6f77b88877ac04f059bb35181de9::registry::set_allowed<T0>(arg1, 0x1::option::borrow<0xac68d245b45ec00bf85c9b8da7e5199d9d6d6f77b88877ac04f059bb35181de9::registry::RegistryAdminCap>(&arg0.registry_cap), true);
        let v0 = TokenAllowed{
            coin_type : 0x1::type_name::with_original_ids<T0>(),
            by_keeper : assert_key(arg0, arg4),
        };
        0x2::event::emit<TokenAllowed>(v0);
    }

    public fun approval<T0>(arg0: &Connector, arg1: u32, arg2: &0x2::clock::Clock) : (0x1::option::Option<0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::bytes32::Bytes32>, bool, u64) {
        let v0 = PeerKey{
            coin_type : 0x1::type_name::with_original_ids<T0>(),
            eid       : arg1,
        };
        if (!0x2::table::contains<PeerKey, Approval>(&arg0.approvals, v0)) {
            return (0x1::option::none<0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::bytes32::Bytes32>(), false, 0)
        };
        let v1 = 0x2::table::borrow<PeerKey, Approval>(&arg0.approvals, v0);
        if (!is_live(arg0, v1, 0x2::clock::timestamp_ms(arg2))) {
            return (0x1::option::none<0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::bytes32::Bytes32>(), false, 0)
        };
        (0x1::option::some<0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::bytes32::Bytes32>(v1.peer), v1.by_keeper, v1.expires_at_ms)
    }

    public fun approval_ttl_ms() : u64 {
        3600000
    }

    public fun approve_peer<T0, T1>(arg0: &mut Connector, arg1: &mut 0xac68d245b45ec00bf85c9b8da7e5199d9d6d6f77b88877ac04f059bb35181de9::registry::BridgeRegistry, arg2: &0x1af3978b328f6d5aa6654b7a21d7bb3e58a910076cee1f9aa3b122f704c727b2::qcurve::QCurve<T0, T1>, arg3: &0x9a9627eb225315e9fff7b183a4bbbeaa37f67365750268a0d5d8816af11f84c3::mc_config::McConfig, arg4: &0xac68d245b45ec00bf85c9b8da7e5199d9d6d6f77b88877ac04f059bb35181de9::oft::OFT<T0>, arg5: &mut 0x89382c8c3eb88ae26cf8b8e13a2e5b912b13ac29f4421323c485bf314e2a9d4d::oapp::OApp, arg6: &0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::endpoint_v2::EndpointV2, arg7: &mut 0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::messaging_channel::MessagingChannel, arg8: u32, arg9: 0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::bytes32::Bytes32, arg10: &0x2::clock::Clock, arg11: &mut 0x2::tx_context::TxContext) {
        let v0 = assert_key(arg0, arg11);
        assert_registry(arg0, arg1);
        assert_eligible<T0, T1>(arg0, arg2, arg3);
        let (v1, _) = 0x9a9627eb225315e9fff7b183a4bbbeaa37f67365750268a0d5d8816af11f84c3::mc_config::curve_networks<T0>(arg3);
        let v3 = v1;
        assert!(0x1::vector::contains<u32>(&v3, &arg8), 16);
        assert!(0x2::vec_map::contains<u32, Network>(&arg0.networks, &arg8), 11);
        let v4 = *0x2::vec_map::get<u32, Network>(&arg0.networks, &arg8);
        assert!(v4.enabled, 12);
        assert!(is_valid_peer(v4.addr_kind, arg9), 17);
        assert!(!0xac68d245b45ec00bf85c9b8da7e5199d9d6d6f77b88877ac04f059bb35181de9::registry::is_peer_active<T0>(arg1, arg8), 18);
        assert!(!0xac68d245b45ec00bf85c9b8da7e5199d9d6d6f77b88877ac04f059bb35181de9::registry::is_paused<T0>(arg1), 19);
        0xac68d245b45ec00bf85c9b8da7e5199d9d6d6f77b88877ac04f059bb35181de9::registry::assert_pathway_current<T0>(arg1, arg8);
        let v5 = 0x1::type_name::with_original_ids<T0>();
        let v6 = PeerKey{
            coin_type : v5,
            eid       : arg8,
        };
        let v7 = 0x2::clock::timestamp_ms(arg10);
        let v8 = if (0x2::table::contains<PeerKey, Approval>(&arg0.approvals, v6)) {
            0x1::option::some<Approval>(0x2::table::remove<PeerKey, Approval>(&mut arg0.approvals, v6))
        } else {
            0x1::option::none<Approval>()
        };
        let v9 = v8;
        let v10 = &v9;
        if (0x1::option::is_some<Approval>(v10) && is_live(arg0, 0x1::option::borrow<Approval>(v10), v7)) {
            let v11 = 0x1::option::destroy_some<Approval>(v9);
            assert!(v11.by_keeper != v0, 20);
            assert!(v11.peer == arg9, 21);
            0xac68d245b45ec00bf85c9b8da7e5199d9d6d6f77b88877ac04f059bb35181de9::registry::set_peer<T0>(arg1, 0x1::option::borrow<0xac68d245b45ec00bf85c9b8da7e5199d9d6d6f77b88877ac04f059bb35181de9::registry::RegistryAdminCap>(&arg0.registry_cap), arg4, arg5, arg6, arg7, arg8, arg9, arg11);
            let v12 = PeerConnected{
                coin_type           : v5,
                eid                 : arg8,
                peer                : arg9,
                confirmed_by_keeper : v0,
            };
            0x2::event::emit<PeerConnected>(v12);
        } else {
            let v13 = v7 + 3600000;
            let v14 = Approval{
                peer          : arg9,
                by_keeper     : v0,
                epoch         : arg0.epoch,
                expires_at_ms : v13,
            };
            0x2::table::add<PeerKey, Approval>(&mut arg0.approvals, v6, v14);
            let v15 = PeerApproved{
                coin_type     : v5,
                eid           : arg8,
                peer          : arg9,
                by_keeper     : v0,
                expires_at_ms : v13,
            };
            0x2::event::emit<PeerApproved>(v15);
        };
    }

    fun assert_eligible<T0, T1>(arg0: &Connector, arg1: &0x1af3978b328f6d5aa6654b7a21d7bb3e58a910076cee1f9aa3b122f704c727b2::qcurve::QCurve<T0, T1>, arg2: &0x9a9627eb225315e9fff7b183a4bbbeaa37f67365750268a0d5d8816af11f84c3::mc_config::McConfig) {
        assert!(!is_token_blocked<T0>(arg0), 13);
        assert!(0x1af3978b328f6d5aa6654b7a21d7bb3e58a910076cee1f9aa3b122f704c727b2::qcurve::is_multichain<T0, T1>(arg1) && 0x9a9627eb225315e9fff7b183a4bbbeaa37f67365750268a0d5d8816af11f84c3::mc_config::has_networks<T0>(arg2), 14);
        assert!(0x1af3978b328f6d5aa6654b7a21d7bb3e58a910076cee1f9aa3b122f704c727b2::qcurve::status<T0, T1>(arg1) == 2, 15);
    }

    fun assert_key(arg0: &Connector, arg1: &0x2::tx_context::TxContext) : bool {
        assert_version(arg0);
        assert!(!arg0.paused, 3);
        role(arg0, arg1)
    }

    fun assert_registry(arg0: &Connector, arg1: &0xac68d245b45ec00bf85c9b8da7e5199d9d6d6f77b88877ac04f059bb35181de9::registry::BridgeRegistry) {
        assert!(0x1::option::is_some<0xac68d245b45ec00bf85c9b8da7e5199d9d6d6f77b88877ac04f059bb35181de9::registry::RegistryAdminCap>(&arg0.registry_cap), 7);
        assert!(arg0.registry == 0x1::option::some<0x2::object::ID>(0x2::object::id<0xac68d245b45ec00bf85c9b8da7e5199d9d6d6f77b88877ac04f059bb35181de9::registry::BridgeRegistry>(arg1)), 6);
    }

    fun assert_version(arg0: &Connector) {
        assert!(arg0.version == 1, 1);
    }

    public fun cancel_approval<T0>(arg0: &mut Connector, arg1: u32, arg2: &0x2::tx_context::TxContext) {
        assert_version(arg0);
        let v0 = 0x1::type_name::with_original_ids<T0>();
        let v1 = PeerKey{
            coin_type : v0,
            eid       : arg1,
        };
        assert!(0x2::table::contains<PeerKey, Approval>(&arg0.approvals, v1), 22);
        let v2 = 0x2::table::remove<PeerKey, Approval>(&mut arg0.approvals, v1);
        let v3 = ApprovalCancelled{
            coin_type : v0,
            eid       : arg1,
            peer      : v2.peer,
            by_keeper : role(arg0, arg2),
        };
        0x2::event::emit<ApprovalCancelled>(v3);
    }

    public fun deposit_registry_cap(arg0: &mut Connector, arg1: &ConnectorAdminCap, arg2: &mut 0xac68d245b45ec00bf85c9b8da7e5199d9d6d6f77b88877ac04f059bb35181de9::registry::BridgeRegistry, arg3: 0xac68d245b45ec00bf85c9b8da7e5199d9d6d6f77b88877ac04f059bb35181de9::registry::RegistryAdminCap) {
        assert_version(arg0);
        assert!(0x1::option::is_none<0xac68d245b45ec00bf85c9b8da7e5199d9d6d6f77b88877ac04f059bb35181de9::registry::RegistryAdminCap>(&arg0.registry_cap), 8);
        let v0 = 0x2::object::id<0xac68d245b45ec00bf85c9b8da7e5199d9d6d6f77b88877ac04f059bb35181de9::registry::BridgeRegistry>(arg2);
        if (0x1::option::is_none<0x2::object::ID>(&arg0.registry)) {
            0x1::option::fill<0x2::object::ID>(&mut arg0.registry, v0);
        };
        assert!(arg0.registry == 0x1::option::some<0x2::object::ID>(v0), 6);
        let (v1, _) = 0xac68d245b45ec00bf85c9b8da7e5199d9d6d6f77b88877ac04f059bb35181de9::registry::default_limit_bps(arg2);
        0xac68d245b45ec00bf85c9b8da7e5199d9d6d6f77b88877ac04f059bb35181de9::registry::set_default_limit_bps(arg2, &arg3, true, v1);
        let v3 = RegistryCapDeposited{
            registry_id : v0,
            cap_id      : 0x2::object::id<0xac68d245b45ec00bf85c9b8da7e5199d9d6d6f77b88877ac04f059bb35181de9::registry::RegistryAdminCap>(&arg3),
        };
        0x2::event::emit<RegistryCapDeposited>(v3);
        0x1::option::fill<0xac68d245b45ec00bf85c9b8da7e5199d9d6d6f77b88877ac04f059bb35181de9::registry::RegistryAdminCap>(&mut arg0.registry_cap, arg3);
    }

    public fun epoch(arg0: &Connector) : u64 {
        arg0.epoch
    }

    public fun has_registry_cap(arg0: &Connector) : bool {
        0x1::option::is_some<0xac68d245b45ec00bf85c9b8da7e5199d9d6d6f77b88877ac04f059bb35181de9::registry::RegistryAdminCap>(&arg0.registry_cap)
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = ConnectorAdminCap{id: 0x2::object::new(arg0)};
        let v1 = Connector{
            id           : 0x2::object::new(arg0),
            version      : 1,
            registry     : 0x1::option::none<0x2::object::ID>(),
            registry_cap : 0x1::option::none<0xac68d245b45ec00bf85c9b8da7e5199d9d6d6f77b88877ac04f059bb35181de9::registry::RegistryAdminCap>(),
            keeper       : @0x0,
            guard        : @0x0,
            paused       : false,
            epoch        : 0,
            networks     : 0x2::vec_map::empty<u32, Network>(),
            blocked      : 0x2::table::new<0x1::type_name::TypeName, bool>(arg0),
            approvals    : 0x2::table::new<PeerKey, Approval>(arg0),
        };
        let v2 = ConnectorCreated{
            connector_id : 0x2::object::id<Connector>(&v1),
            admin_cap_id : 0x2::object::id<ConnectorAdminCap>(&v0),
        };
        0x2::event::emit<ConnectorCreated>(v2);
        0x2::transfer::share_object<Connector>(v1);
        0x2::transfer::transfer<ConnectorAdminCap>(v0, 0x2::tx_context::sender(arg0));
    }

    fun is_live(arg0: &Connector, arg1: &Approval, arg2: u64) : bool {
        arg1.epoch == arg0.epoch && arg2 < arg1.expires_at_ms
    }

    public fun is_token_blocked<T0>(arg0: &Connector) : bool {
        0x2::table::contains<0x1::type_name::TypeName, bool>(&arg0.blocked, 0x1::type_name::with_original_ids<T0>())
    }

    public fun is_valid_peer(arg0: u8, arg1: 0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::bytes32::Bytes32) : bool {
        let v0 = 0x2::address::to_u256(0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::bytes32::to_address(&arg1));
        if (v0 == 0) {
            return false
        };
        arg0 == 0 && v0 < 1461501637330902918203684832716283019655932542976 || arg0 == 1 && v0 < 3618502788666131106986593281521497120414687020801267626233049500247285301248 || arg0 == 2
    }

    public fun keys(arg0: &Connector) : (address, address) {
        (arg0.keeper, arg0.guard)
    }

    public fun migrate(arg0: &mut Connector, arg1: &ConnectorAdminCap) {
        assert!(arg0.version < 1, 2);
        let v0 = ConnectorMigrated{
            from : arg0.version,
            to   : 1,
        };
        0x2::event::emit<ConnectorMigrated>(v0);
        arg0.version = 1;
    }

    public fun network(arg0: &Connector, arg1: u32) : (0x1::option::Option<u8>, bool) {
        if (!0x2::vec_map::contains<u32, Network>(&arg0.networks, &arg1)) {
            return (0x1::option::none<u8>(), false)
        };
        let v0 = 0x2::vec_map::get<u32, Network>(&arg0.networks, &arg1);
        (0x1::option::some<u8>(v0.addr_kind), v0.enabled)
    }

    public fun registry_id(arg0: &Connector) : 0x1::option::Option<0x2::object::ID> {
        arg0.registry
    }

    fun role(arg0: &Connector, arg1: &0x2::tx_context::TxContext) : bool {
        let v0 = 0x2::tx_context::sender(arg1);
        assert!(v0 == arg0.keeper || v0 == arg0.guard, 4);
        v0 == arg0.keeper
    }

    public fun set_keys(arg0: &mut Connector, arg1: &ConnectorAdminCap, arg2: address, arg3: address) {
        assert_version(arg0);
        let v0 = if (arg2 != @0x0) {
            if (arg3 != @0x0) {
                arg2 != arg3
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 5);
        arg0.keeper = arg2;
        arg0.guard = arg3;
        arg0.epoch = arg0.epoch + 1;
        let v1 = KeysSet{
            keeper : arg2,
            guard  : arg3,
            epoch  : arg0.epoch,
        };
        0x2::event::emit<KeysSet>(v1);
    }

    public fun set_network(arg0: &mut Connector, arg1: &ConnectorAdminCap, arg2: u32, arg3: u8, arg4: bool) {
        assert_version(arg0);
        let v0 = if (arg2 != 0) {
            if (arg2 != 30378) {
                arg2 != 40378
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 9);
        assert!(arg3 <= 2, 10);
        if (0x2::vec_map::contains<u32, Network>(&arg0.networks, &arg2)) {
            let (_, _) = 0x2::vec_map::remove<u32, Network>(&mut arg0.networks, &arg2);
        };
        let v3 = Network{
            addr_kind : arg3,
            enabled   : arg4,
        };
        0x2::vec_map::insert<u32, Network>(&mut arg0.networks, arg2, v3);
        let v4 = NetworkSet{
            eid       : arg2,
            addr_kind : arg3,
            enabled   : arg4,
        };
        0x2::event::emit<NetworkSet>(v4);
    }

    public fun set_paused(arg0: &mut Connector, arg1: &ConnectorAdminCap, arg2: bool) {
        arg0.paused = arg2;
        if (arg2) {
            arg0.epoch = arg0.epoch + 1;
        };
        let v0 = PausedSet{
            paused : arg2,
            epoch  : arg0.epoch,
        };
        0x2::event::emit<PausedSet>(v0);
    }

    public fun set_token_blocked<T0>(arg0: &mut Connector, arg1: &ConnectorAdminCap, arg2: bool) {
        assert_version(arg0);
        let v0 = 0x1::type_name::with_original_ids<T0>();
        if (arg2) {
            if (!0x2::table::contains<0x1::type_name::TypeName, bool>(&arg0.blocked, v0)) {
                0x2::table::add<0x1::type_name::TypeName, bool>(&mut arg0.blocked, v0, true);
            };
        } else if (0x2::table::contains<0x1::type_name::TypeName, bool>(&arg0.blocked, v0)) {
            0x2::table::remove<0x1::type_name::TypeName, bool>(&mut arg0.blocked, v0);
        };
        let v1 = TokenBlockedSet{
            coin_type : v0,
            blocked   : arg2,
        };
        0x2::event::emit<TokenBlockedSet>(v1);
    }

    public fun version(arg0: &Connector) : u64 {
        arg0.version
    }

    public fun withdraw_registry_cap(arg0: &mut Connector, arg1: &ConnectorAdminCap) : 0xac68d245b45ec00bf85c9b8da7e5199d9d6d6f77b88877ac04f059bb35181de9::registry::RegistryAdminCap {
        assert!(0x1::option::is_some<0xac68d245b45ec00bf85c9b8da7e5199d9d6d6f77b88877ac04f059bb35181de9::registry::RegistryAdminCap>(&arg0.registry_cap), 7);
        let v0 = 0x1::option::extract<0xac68d245b45ec00bf85c9b8da7e5199d9d6d6f77b88877ac04f059bb35181de9::registry::RegistryAdminCap>(&mut arg0.registry_cap);
        let v1 = RegistryCapWithdrawn{cap_id: 0x2::object::id<0xac68d245b45ec00bf85c9b8da7e5199d9d6d6f77b88877ac04f059bb35181de9::registry::RegistryAdminCap>(&v0)};
        0x2::event::emit<RegistryCapWithdrawn>(v1);
        v0
    }

    // decompiled from Move bytecode v7
}

