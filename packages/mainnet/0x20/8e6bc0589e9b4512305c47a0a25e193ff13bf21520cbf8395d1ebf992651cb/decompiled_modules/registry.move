module 0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::registry {
    struct REGISTRY has drop {
        dummy_field: bool,
    }

    struct RegistryAdminCap has store, key {
        id: 0x2::object::UID,
    }

    struct KeeperCap has store, key {
        id: 0x2::object::UID,
    }

    struct BrakeCap has store, key {
        id: 0x2::object::UID,
    }

    struct BridgeRegistry has key {
        id: 0x2::object::UID,
        version: u64,
        admin_cap: address,
        keeper_cap: address,
        brake_caps: 0x2::vec_set::VecSet<address>,
        paused_all: bool,
        fee_deposit_address: address,
        default_inbound_bps: u64,
        default_outbound_bps: u64,
        remote_eids: 0x2::vec_map::VecMap<u32, u128>,
        uln_lib: address,
        required_dvns: vector<address>,
        confirmations: u64,
        dvn_config_version: u64,
        allowed: 0x2::table::Table<0x1::type_name::TypeName, bool>,
        tokens: 0x2::table::Table<0x1::type_name::TypeName, Token>,
        caps: 0x2::object_bag::ObjectBag,
    }

    struct Token has store {
        oft: address,
        oapp: address,
        oapp_cap_id: address,
        messaging_channel: address,
        paused: bool,
        eids: 0x2::vec_map::VecMap<u32, Pathway>,
        pending_peers: 0x2::vec_map::VecMap<u32, PendingPeer>,
    }

    struct Pathway has copy, drop, store {
        applied_version: u64,
        peer_active: bool,
    }

    struct PendingPeer has copy, drop, store {
        peer: 0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::bytes32::Bytes32,
        ready_at_ms: u64,
    }

    struct AdminKey<phantom T0> has copy, drop, store {
        dummy_field: bool,
    }

    struct MigrationKey<phantom T0> has copy, drop, store {
        dummy_field: bool,
    }

    struct TokenEnabledEvent has copy, drop {
        coin_type: 0x1::type_name::TypeName,
        oft: address,
        oapp: address,
        oapp_cap_id: address,
        messaging_channel: address,
        supply: u64,
    }

    struct EidConfiguredEvent has copy, drop {
        coin_type: 0x1::type_name::TypeName,
        eid: u32,
        inbound_limit: u64,
        outbound_limit: u64,
        lz_receive_gas: u128,
    }

    struct PeerProposedEvent has copy, drop {
        coin_type: 0x1::type_name::TypeName,
        eid: u32,
        peer: 0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::bytes32::Bytes32,
        ready_at_ms: u64,
    }

    struct PeerVetoedEvent has copy, drop {
        coin_type: 0x1::type_name::TypeName,
        eid: u32,
        peer: 0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::bytes32::Bytes32,
        by: vector<u8>,
    }

    struct PeerSetEvent has copy, drop {
        coin_type: 0x1::type_name::TypeName,
        eid: u32,
        peer: 0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::bytes32::Bytes32,
        by_admin: bool,
    }

    struct UserSendsSetEvent has copy, drop {
        coin_type: 0x1::type_name::TypeName,
        eid: u32,
        open: bool,
        by: vector<u8>,
    }

    struct PauseSetEvent has copy, drop {
        coin_type: 0x1::option::Option<0x1::type_name::TypeName>,
        paused: bool,
    }

    struct LimitSetEvent has copy, drop {
        coin_type: 0x1::type_name::TypeName,
        eid: u32,
        inbound: bool,
        bps: u64,
        limit: u64,
    }

    struct LiquidityLimitSetEvent has copy, drop {
        coin_type: 0x1::type_name::TypeName,
        eid: u32,
        inbound: bool,
        bps: u64,
        limit: u64,
    }

    struct ConfirmationsSetEvent has copy, drop {
        eid: u32,
        send: u64,
        receive: u64,
        version: u64,
    }

    struct LiquiditySenderSetEvent has copy, drop {
        eid: u32,
        sender: 0x1::option::Option<0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::bytes32::Bytes32>,
    }

    struct RegistryMigratedEvent has copy, drop {
        from: u64,
        to: u64,
    }

    struct FeeSetEvent has copy, drop {
        coin_type: 0x1::type_name::TypeName,
        fee_bps: u64,
    }

    struct FeeAddressSetEvent has copy, drop {
        coin_type: 0x1::option::Option<0x1::type_name::TypeName>,
        fee_deposit_address: address,
    }

    struct DvnConfigSetEvent has copy, drop {
        version: u64,
        uln_lib: address,
        required_dvns: vector<address>,
        confirmations: u64,
    }

    struct RemoteEidSetEvent has copy, drop {
        eid: u32,
        lz_receive_gas: u128,
    }

    struct PathwayAppliedEvent has copy, drop {
        coin_type: 0x1::type_name::TypeName,
        eid: u32,
        version: u64,
    }

    struct DefaultLimitSetEvent has copy, drop {
        inbound: bool,
        bps: u64,
    }

    struct KeeperRotatedEvent has copy, drop {
        keeper_cap: address,
    }

    struct BrakeCapSetEvent has copy, drop {
        brake_cap: address,
        valid: bool,
    }

    struct AllowListSetEvent has copy, drop {
        coin_type: 0x1::type_name::TypeName,
        allowed: bool,
    }

    struct LiquiditySenderKey has copy, drop, store {
        eid: u32,
    }

    struct FeeExemptSenderKey has copy, drop, store {
        dummy_field: bool,
    }

    struct FeeExemptSenderSetEvent has copy, drop {
        sender: 0x1::option::Option<address>,
    }

    struct ConfirmationsKey has copy, drop, store {
        eid: u32,
    }

    struct Confirmations has copy, drop, store {
        send: u64,
        receive: u64,
    }

    fun new(arg0: &mut 0x2::tx_context::TxContext) : (BridgeRegistry, RegistryAdminCap, KeeperCap) {
        let v0 = RegistryAdminCap{id: 0x2::object::new(arg0)};
        let v1 = KeeperCap{id: 0x2::object::new(arg0)};
        let v2 = BridgeRegistry{
            id                   : 0x2::object::new(arg0),
            version              : 2,
            admin_cap            : 0x2::object::id_address<RegistryAdminCap>(&v0),
            keeper_cap           : 0x2::object::id_address<KeeperCap>(&v1),
            brake_caps           : 0x2::vec_set::empty<address>(),
            paused_all           : false,
            fee_deposit_address  : @0x0,
            default_inbound_bps  : 500,
            default_outbound_bps : 2500,
            remote_eids          : 0x2::vec_map::empty<u32, u128>(),
            uln_lib              : @0x0,
            required_dvns        : vector[],
            confirmations        : 5,
            dvn_config_version   : 1,
            allowed              : 0x2::table::new<0x1::type_name::TypeName, bool>(arg0),
            tokens               : 0x2::table::new<0x1::type_name::TypeName, Token>(arg0),
            caps                 : 0x2::object_bag::new(arg0),
        };
        (v2, v0, v1)
    }

    public fun burn<T0>(arg0: &BridgeRegistry, arg1: &RegistryAdminCap, arg2: &0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::OFT<T0>, arg3: &0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::endpoint_v2::EndpointV2, arg4: &mut 0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::messaging_channel::MessagingChannel, arg5: u32, arg6: 0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::bytes32::Bytes32, arg7: u64, arg8: 0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::bytes32::Bytes32) {
        assert_admin(arg0, arg1);
        assert_channel<T0>(arg0, arg2, arg4);
        0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::endpoint_v2::burn(arg3, 0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::oft_cap<T0>(arg2), arg4, arg5, arg6, arg7, arg8);
    }

    public fun nilify<T0>(arg0: &BridgeRegistry, arg1: &RegistryAdminCap, arg2: &0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::OFT<T0>, arg3: &0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::endpoint_v2::EndpointV2, arg4: &mut 0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::messaging_channel::MessagingChannel, arg5: u32, arg6: 0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::bytes32::Bytes32, arg7: u64, arg8: 0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::bytes32::Bytes32) {
        assert_admin(arg0, arg1);
        assert_channel<T0>(arg0, arg2, arg4);
        0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::endpoint_v2::nilify(arg3, 0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::oft_cap<T0>(arg2), arg4, arg5, arg6, arg7, arg8);
    }

    public fun skip<T0>(arg0: &BridgeRegistry, arg1: &RegistryAdminCap, arg2: &0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::OFT<T0>, arg3: &0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::endpoint_v2::EndpointV2, arg4: &mut 0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::messaging_channel::MessagingChannel, arg5: u32, arg6: 0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::bytes32::Bytes32, arg7: u64) {
        assert_admin(arg0, arg1);
        assert_channel<T0>(arg0, arg2, arg4);
        0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::endpoint_v2::skip(arg3, 0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::oft_cap<T0>(arg2), arg4, arg5, arg6, arg7);
    }

    public fun messaging_channel<T0>(arg0: &BridgeRegistry) : address {
        token<T0>(arg0).messaging_channel
    }

    public fun is_paused<T0>(arg0: &BridgeRegistry) : bool {
        token<T0>(arg0).paused || arg0.paused_all
    }

    public fun liquidity_sender(arg0: &BridgeRegistry, arg1: u32) : 0x1::option::Option<0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::bytes32::Bytes32> {
        let v0 = LiquiditySenderKey{eid: arg1};
        if (0x2::dynamic_field::exists_<LiquiditySenderKey>(&arg0.id, v0)) {
            0x1::option::some<0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::bytes32::Bytes32>(*0x2::dynamic_field::borrow<LiquiditySenderKey, 0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::bytes32::Bytes32>(&arg0.id, v0))
        } else {
            0x1::option::none<0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::bytes32::Bytes32>()
        }
    }

    public fun set_fee_exempt_sender(arg0: &mut BridgeRegistry, arg1: &RegistryAdminCap, arg2: 0x1::option::Option<address>) {
        assert_admin(arg0, arg1);
        let v0 = FeeExemptSenderKey{dummy_field: false};
        if (0x2::dynamic_field::exists_<FeeExemptSenderKey>(&arg0.id, v0)) {
            let v1 = FeeExemptSenderKey{dummy_field: false};
            0x2::dynamic_field::remove<FeeExemptSenderKey, address>(&mut arg0.id, v1);
        };
        if (0x1::option::is_some<address>(&arg2)) {
            let v2 = FeeExemptSenderKey{dummy_field: false};
            0x2::dynamic_field::add<FeeExemptSenderKey, address>(&mut arg0.id, v2, *0x1::option::borrow<address>(&arg2));
        };
        let v3 = FeeExemptSenderSetEvent{sender: arg2};
        0x2::event::emit<FeeExemptSenderSetEvent>(v3);
    }

    public fun set_liquidity_sender(arg0: &mut BridgeRegistry, arg1: &RegistryAdminCap, arg2: u32, arg3: 0x1::option::Option<0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::bytes32::Bytes32>) {
        assert_admin(arg0, arg1);
        assert!(0x2::vec_map::contains<u32, u128>(&arg0.remote_eids, &arg2), 12);
        let v0 = LiquiditySenderKey{eid: arg2};
        if (0x2::dynamic_field::exists_<LiquiditySenderKey>(&arg0.id, v0)) {
            0x2::dynamic_field::remove<LiquiditySenderKey, 0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::bytes32::Bytes32>(&mut arg0.id, v0);
        };
        if (0x1::option::is_some<0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::bytes32::Bytes32>(&arg3)) {
            0x2::dynamic_field::add<LiquiditySenderKey, 0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::bytes32::Bytes32>(&mut arg0.id, v0, *0x1::option::borrow<0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::bytes32::Bytes32>(&arg3));
        };
        let v1 = LiquiditySenderSetEvent{
            eid    : arg2,
            sender : arg3,
        };
        0x2::event::emit<LiquiditySenderSetEvent>(v1);
    }

    public fun activate_peer<T0>(arg0: &mut BridgeRegistry, arg1: &0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::OFT<T0>, arg2: &mut 0xb61693a7b26089d4603006ce15657aef54af28f150213a6ef5d4c1d4710669ff::oapp::OApp, arg3: &0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::endpoint_v2::EndpointV2, arg4: &mut 0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::messaging_channel::MessagingChannel, arg5: u32, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        abort 35
    }

    fun admin_cap_of<T0>(arg0: &BridgeRegistry) : &0xb61693a7b26089d4603006ce15657aef54af28f150213a6ef5d4c1d4710669ff::oapp::AdminCap {
        let v0 = AdminKey<T0>{dummy_field: false};
        0x2::object_bag::borrow<AdminKey<T0>, 0xb61693a7b26089d4603006ce15657aef54af28f150213a6ef5d4c1d4710669ff::oapp::AdminCap>(&arg0.caps, v0)
    }

    public fun apply_enforced_options<T0>(arg0: &BridgeRegistry, arg1: &0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::OFT<T0>, arg2: &mut 0xb61693a7b26089d4603006ce15657aef54af28f150213a6ef5d4c1d4710669ff::oapp::OApp, arg3: u32) {
        assert_version(arg0);
        let v0 = token<T0>(arg0);
        assert_bound<T0>(v0, arg1, arg2);
        assert!(0x2::vec_map::contains<u32, Pathway>(&v0.eids, &arg3), 13);
        set_enforced_options(arg2, admin_cap_of<T0>(arg0), arg3, *0x2::vec_map::get<u32, u128>(&arg0.remote_eids, &arg3));
    }

    public fun apply_fee_exempt_sender<T0>(arg0: &BridgeRegistry, arg1: &mut 0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::OFT<T0>) {
        assert_version(arg0);
        assert_canonical<T0>(arg0, arg1);
        0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::set_fee_exempt_sender<T0>(arg1, fee_exempt_sender(arg0));
        apply_liquidity_senders<T0>(arg0, arg1);
    }

    public fun apply_liquidity_senders<T0>(arg0: &BridgeRegistry, arg1: &mut 0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::OFT<T0>) {
        assert_version(arg0);
        assert_canonical<T0>(arg0, arg1);
        let v0 = 0x2::vec_map::keys<u32, Pathway>(&token<T0>(arg0).eids);
        0x1::vector::reverse<u32>(&mut v0);
        let v1 = 0;
        while (v1 < 0x1::vector::length<u32>(&v0)) {
            let v2 = 0x1::vector::pop_back<u32>(&mut v0);
            let v3 = liquidity_sender(arg0, v2);
            if (0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::liquidity_sender<T0>(arg1, v2) != v3) {
                0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::set_liquidity_sender<T0>(arg1, v2, v3);
            };
            v1 = v1 + 1;
        };
        0x1::vector::destroy_empty<u32>(v0);
    }

    public fun apply_pathway<T0>(arg0: &mut BridgeRegistry, arg1: &0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::OFT<T0>, arg2: &mut 0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::endpoint_v2::EndpointV2, arg3: u32, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : (0x28de9e8e087a6347001907fb698fdf8ab0467b342229b74b19264067aebc4ae9::call::Call<0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::message_lib_set_config::SetConfigParam, 0x28de9e8e087a6347001907fb698fdf8ab0467b342229b74b19264067aebc4ae9::call::Void>, 0x28de9e8e087a6347001907fb698fdf8ab0467b342229b74b19264067aebc4ae9::call::Call<0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::message_lib_set_config::SetConfigParam, 0x28de9e8e087a6347001907fb698fdf8ab0467b342229b74b19264067aebc4ae9::call::Void>) {
        assert_version(arg0);
        assert!(arg0.uln_lib != @0x0 && !0x1::vector::is_empty<address>(&arg0.required_dvns), 6);
        let (v0, v1) = confirmations(arg0, arg3);
        assert!(v0 > 0 && v1 > 0, 34);
        let v2 = arg0.uln_lib;
        let v3 = arg0.dvn_config_version;
        let v4 = 0x1::type_name::with_original_ids<T0>();
        let v5 = 0x2::table::borrow_mut<0x1::type_name::TypeName, Token>(&mut arg0.tokens, v4);
        assert!(0x2::object::id_address<0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::OFT<T0>>(arg1) == v5.oft, 9);
        assert!(0x2::vec_map::contains<u32, Pathway>(&v5.eids, &arg3), 13);
        assert!(!0x2::vec_map::get<u32, Pathway>(&v5.eids, &arg3).peer_active || (v5.paused || arg0.paused_all) && 0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::is_paused<T0>(arg1), 29);
        let v6 = v5.oapp_cap_id;
        pin_libraries<T0>(arg1, arg2, v6, arg3, v2, arg4);
        0x2::vec_map::get_mut<u32, Pathway>(&mut v5.eids, &arg3).applied_version = v3;
        let v7 = PathwayAppliedEvent{
            coin_type : v4,
            eid       : arg3,
            version   : v3,
        };
        0x2::event::emit<PathwayAppliedEvent>(v7);
        (0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::endpoint_v2::set_config(arg2, 0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::oft_cap<T0>(arg1), v6, v2, arg3, 2, uln_config_bytes(v0, arg0.required_dvns), arg5), 0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::endpoint_v2::set_config(arg2, 0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::oft_cap<T0>(arg1), v6, v2, arg3, 3, uln_config_bytes(v1, arg0.required_dvns), arg5))
    }

    fun assert_admin(arg0: &BridgeRegistry, arg1: &RegistryAdminCap) {
        assert_version(arg0);
        assert!(0x2::object::id_address<RegistryAdminCap>(arg1) == arg0.admin_cap, 7);
    }

    fun assert_bound<T0>(arg0: &Token, arg1: &0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::OFT<T0>, arg2: &0xb61693a7b26089d4603006ce15657aef54af28f150213a6ef5d4c1d4710669ff::oapp::OApp) {
        assert!(0x2::object::id_address<0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::OFT<T0>>(arg1) == arg0.oft, 9);
        assert!(0x2::object::id_address<0xb61693a7b26089d4603006ce15657aef54af28f150213a6ef5d4c1d4710669ff::oapp::OApp>(arg2) == arg0.oapp, 10);
    }

    public fun assert_canonical<T0>(arg0: &BridgeRegistry, arg1: &0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::OFT<T0>) {
        assert!(0x2::object::id_address<0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::OFT<T0>>(arg1) == token<T0>(arg0).oft, 9);
    }

    fun assert_channel<T0>(arg0: &BridgeRegistry, arg1: &0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::OFT<T0>, arg2: &0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::messaging_channel::MessagingChannel) {
        let v0 = token<T0>(arg0);
        assert!(0x2::object::id_address<0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::OFT<T0>>(arg1) == v0.oft, 9);
        assert!(0x2::object::id_address<0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::messaging_channel::MessagingChannel>(arg2) == v0.messaging_channel, 31);
    }

    fun assert_eligible<T0>(arg0: &BridgeRegistry, arg1: &0x2::coin_registry::Currency<T0>) : u64 {
        assert!(0x2::table::contains<0x1::type_name::TypeName, bool>(&arg0.allowed, 0x1::type_name::with_original_ids<T0>()), 3);
        let v0 = 0x2::coin_registry::total_supply<T0>(arg1);
        assert!(0x1::option::is_some<u64>(&v0), 4);
        assert!(is_unregulated<T0>(arg1), 5);
        0x1::option::destroy_some<u64>(v0)
    }

    fun assert_limit_cap(arg0: bool, arg1: u64) {
        let v0 = if (arg0) {
            1000
        } else {
            5000
        };
        assert!(arg1 <= v0, 17);
    }

    public fun assert_pathway_current<T0>(arg0: &BridgeRegistry, arg1: u32) {
        assert!(is_pathway_current<T0>(arg0, arg1), 16);
    }

    fun assert_version(arg0: &BridgeRegistry) {
        assert!(arg0.version == 2, 21);
    }

    public fun clear_receive_timeout<T0>(arg0: &BridgeRegistry, arg1: &RegistryAdminCap, arg2: &0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::OFT<T0>, arg3: &mut 0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::endpoint_v2::EndpointV2, arg4: u32, arg5: &0x2::clock::Clock) {
        assert_admin(arg0, arg1);
        let v0 = token<T0>(arg0);
        assert!(0x2::object::id_address<0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::OFT<T0>>(arg2) == v0.oft, 9);
        let v1 = v0.oapp_cap_id;
        let v2 = 0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::endpoint_v2::get_receive_library_timeout(arg3, v1, arg4);
        assert!(0x1::option::is_some<0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::timeout::Timeout>(&v2), 30);
        let v3 = 0x1::option::destroy_some<0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::timeout::Timeout>(v2);
        0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::endpoint_v2::set_receive_library_timeout(arg3, 0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::oft_cap<T0>(arg2), v1, arg4, 0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::timeout::fallback_lib(&v3), 0, arg5);
    }

    public fun configure_eid<T0>(arg0: &mut BridgeRegistry, arg1: &mut 0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::OFT<T0>, arg2: &mut 0xb61693a7b26089d4603006ce15657aef54af28f150213a6ef5d4c1d4710669ff::oapp::OApp, arg3: &0x2::coin_registry::Currency<T0>, arg4: u32, arg5: &0x2::clock::Clock) {
        assert_version(arg0);
        let v0 = 0x1::type_name::with_original_ids<T0>();
        assert!(0x2::object::id_address<0x2::coin_registry::Currency<T0>>(arg3) == 0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::coin_metadata<T0>(arg1), 11);
        let v1 = 0x2::coin_registry::total_supply<T0>(arg3);
        assert!(0x1::option::is_some<u64>(&v1), 4);
        let v2 = 0x2::table::remove<0x1::type_name::TypeName, Token>(&mut arg0.tokens, v0);
        assert_bound<T0>(&v2, arg1, arg2);
        let v3 = AdminKey<T0>{dummy_field: false};
        let v4 = &mut v2;
        configure_eid_internal<T0>(arg0, v4, arg1, arg2, 0x2::object_bag::borrow<AdminKey<T0>, 0xb61693a7b26089d4603006ce15657aef54af28f150213a6ef5d4c1d4710669ff::oapp::AdminCap>(&arg0.caps, v3), v0, 0x1::option::destroy_some<u64>(v1), arg4, arg5);
        0x2::table::add<0x1::type_name::TypeName, Token>(&mut arg0.tokens, v0, v2);
    }

    fun configure_eid_internal<T0>(arg0: &BridgeRegistry, arg1: &mut Token, arg2: &mut 0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::OFT<T0>, arg3: &mut 0xb61693a7b26089d4603006ce15657aef54af28f150213a6ef5d4c1d4710669ff::oapp::OApp, arg4: &0xb61693a7b26089d4603006ce15657aef54af28f150213a6ef5d4c1d4710669ff::oapp::AdminCap, arg5: 0x1::type_name::TypeName, arg6: u64, arg7: u32, arg8: &0x2::clock::Clock) {
        assert!(0x2::vec_map::contains<u32, u128>(&arg0.remote_eids, &arg7), 12);
        assert!(!0x2::vec_map::contains<u32, Pathway>(&arg1.eids, &arg7), 14);
        let v0 = limit_of(arg6, arg0.default_outbound_bps);
        let v1 = limit_of(arg6, arg0.default_inbound_bps);
        0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::set_rate_limit<T0>(arg2, arg4, arg7, false, v0, 86400, arg8);
        0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::set_rate_limit<T0>(arg2, arg4, arg7, true, v1, 86400, arg8);
        0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::set_liquidity_rate_limit<T0>(arg2, arg7, false, v0, 86400, arg8);
        0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::set_liquidity_rate_limit<T0>(arg2, arg7, true, v1, 86400, arg8);
        0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::set_liquidity_sender<T0>(arg2, arg7, liquidity_sender(arg0, arg7));
        let v2 = *0x2::vec_map::get<u32, u128>(&arg0.remote_eids, &arg7);
        set_enforced_options(arg3, arg4, arg7, v2);
        let v3 = Pathway{
            applied_version : 0,
            peer_active     : false,
        };
        0x2::vec_map::insert<u32, Pathway>(&mut arg1.eids, arg7, v3);
        0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::set_user_send_closed<T0>(arg2, arg7, true);
        let v4 = EidConfiguredEvent{
            coin_type      : arg5,
            eid            : arg7,
            inbound_limit  : v1,
            outbound_limit : v0,
            lz_receive_gas : v2,
        };
        0x2::event::emit<EidConfiguredEvent>(v4);
    }

    public fun configured_eids<T0>(arg0: &BridgeRegistry) : vector<u32> {
        0x2::vec_map::keys<u32, Pathway>(&token<T0>(arg0).eids)
    }

    public fun confirmations(arg0: &BridgeRegistry, arg1: u32) : (u64, u64) {
        let v0 = ConfirmationsKey{eid: arg1};
        if (!0x2::dynamic_field::exists_<ConfirmationsKey>(&arg0.id, v0)) {
            return (0, 0)
        };
        let v1 = 0x2::dynamic_field::borrow<ConfirmationsKey, Confirmations>(&arg0.id, v0);
        (v1.send, v1.receive)
    }

    public fun default_limit_bps(arg0: &BridgeRegistry) : (u64, u64) {
        (arg0.default_inbound_bps, arg0.default_outbound_bps)
    }

    public fun default_lz_receive_gas() : u128 {
        200000
    }

    public fun dvn_config(arg0: &BridgeRegistry) : (address, vector<address>, u64, u64) {
        (arg0.uln_lib, arg0.required_dvns, arg0.confirmations, arg0.dvn_config_version)
    }

    public fun dvn_config_version(arg0: &BridgeRegistry) : u64 {
        arg0.dvn_config_version
    }

    public fun enable<T0>(arg0: &mut BridgeRegistry, arg1: &0x2::coin_registry::Currency<T0>, arg2: &mut 0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::endpoint_v2::EndpointV2, arg3: &0xdcedfbd5aa43274ada0a8416766cc18718b5ee8be151ad5ed43ff941343395d9::oft_composer_manager::OFTComposerManager, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        assert_version(arg0);
        assert!(!arg0.paused_all, 24);
        let v0 = 0x1::type_name::with_original_ids<T0>();
        assert!(!0x2::table::contains<0x1::type_name::TypeName, Token>(&arg0.tokens, v0), 1);
        assert!(arg0.fee_deposit_address != @0x0 && !0x2::vec_map::is_empty<u32, u128>(&arg0.remote_eids), 6);
        let v1 = assert_eligible<T0>(arg0, arg1);
        let v2 = 0x28de9e8e087a6347001907fb698fdf8ab0467b342229b74b19264067aebc4ae9::call_cap::new_individual_cap(arg5);
        let (v3, v4) = 0xb61693a7b26089d4603006ce15657aef54af28f150213a6ef5d4c1d4710669ff::oapp::new_individual(&v2, arg5);
        let v5 = v4;
        let v6 = v3;
        let (v7, v8) = 0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::new_oft_adapter<T0>(&v5, v2, arg1, 6, arg5);
        let v9 = v7;
        let v10 = 0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft_info_v1::create(0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft_info_v1::oft_package_address(), 0x2::object::id_address<0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::OFT<T0>>(&v9));
        let v11 = 0xb61693a7b26089d4603006ce15657aef54af28f150213a6ef5d4c1d4710669ff::oapp_info_v1::create(0x2::object::id_address<0xb61693a7b26089d4603006ce15657aef54af28f150213a6ef5d4c1d4710669ff::oapp::OApp>(&v5), b"", 0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft_ptb_builder::lz_receive_info<T0>(&v9, arg2, arg3, arg4), 0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft_info_v1::encode(&v10));
        let v12 = 0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::endpoint_v2::register_oapp(arg2, 0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::oft_cap<T0>(&v9), 0xb61693a7b26089d4603006ce15657aef54af28f150213a6ef5d4c1d4710669ff::oapp_info_v1::encode(&v11), arg5);
        0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::create_liquidity_limiters<T0>(&mut v9, arg5);
        0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::set_fee_deposit_address<T0>(&mut v9, &v6, arg0.fee_deposit_address);
        0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::set_default_fee_bps<T0>(&mut v9, &v6, 10);
        let v13 = Token{
            oft               : 0x2::object::id_address<0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::OFT<T0>>(&v9),
            oapp              : 0x2::object::id_address<0xb61693a7b26089d4603006ce15657aef54af28f150213a6ef5d4c1d4710669ff::oapp::OApp>(&v5),
            oapp_cap_id       : 0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::oft_cap_id<T0>(&v9),
            messaging_channel : v12,
            paused            : false,
            eids              : 0x2::vec_map::empty<u32, Pathway>(),
            pending_peers     : 0x2::vec_map::empty<u32, PendingPeer>(),
        };
        let v14 = 0x2::vec_map::keys<u32, u128>(&arg0.remote_eids);
        0x1::vector::reverse<u32>(&mut v14);
        let v15 = 0;
        while (v15 < 0x1::vector::length<u32>(&v14)) {
            let v16 = &mut v13;
            let v17 = &mut v9;
            let v18 = &mut v5;
            configure_eid_internal<T0>(arg0, v16, v17, v18, &v6, v0, v1, 0x1::vector::pop_back<u32>(&mut v14), arg4);
            v15 = v15 + 1;
        };
        0x1::vector::destroy_empty<u32>(v14);
        let v19 = TokenEnabledEvent{
            coin_type         : v0,
            oft               : v13.oft,
            oapp              : v13.oapp,
            oapp_cap_id       : v13.oapp_cap_id,
            messaging_channel : v12,
            supply            : v1,
        };
        0x2::event::emit<TokenEnabledEvent>(v19);
        0x2::table::add<0x1::type_name::TypeName, Token>(&mut arg0.tokens, v0, v13);
        let v20 = AdminKey<T0>{dummy_field: false};
        0x2::object_bag::add<AdminKey<T0>, 0xb61693a7b26089d4603006ce15657aef54af28f150213a6ef5d4c1d4710669ff::oapp::AdminCap>(&mut arg0.caps, v20, v6);
        let v21 = MigrationKey<T0>{dummy_field: false};
        0x2::object_bag::add<MigrationKey<T0>, 0xdcedfbd5aa43274ada0a8416766cc18718b5ee8be151ad5ed43ff941343395d9::migration::MigrationCap>(&mut arg0.caps, v21, v8);
        0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::share_oft<T0>(v9);
        0xb61693a7b26089d4603006ce15657aef54af28f150213a6ef5d4c1d4710669ff::oapp::share(v5);
    }

    public fun fee_address(arg0: &BridgeRegistry) : address {
        arg0.fee_deposit_address
    }

    public fun fee_exempt_sender(arg0: &BridgeRegistry) : 0x1::option::Option<address> {
        let v0 = FeeExemptSenderKey{dummy_field: false};
        if (0x2::dynamic_field::exists_<FeeExemptSenderKey>(&arg0.id, v0)) {
            let v2 = FeeExemptSenderKey{dummy_field: false};
            0x1::option::some<address>(*0x2::dynamic_field::borrow<FeeExemptSenderKey, address>(&arg0.id, v2))
        } else {
            0x1::option::none<address>()
        }
    }

    fun init(arg0: REGISTRY, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1, v2) = new(arg1);
        0x2::transfer::share_object<BridgeRegistry>(v0);
        0x2::transfer::transfer<RegistryAdminCap>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::transfer<KeeperCap>(v2, 0x2::tx_context::sender(arg1));
    }

    public fun is_allowed<T0>(arg0: &BridgeRegistry) : bool {
        0x2::table::contains<0x1::type_name::TypeName, bool>(&arg0.allowed, 0x1::type_name::with_original_ids<T0>())
    }

    public fun is_brake_cap(arg0: &BridgeRegistry, arg1: address) : bool {
        0x2::vec_set::contains<address>(&arg0.brake_caps, &arg1)
    }

    public fun is_enabled<T0>(arg0: &BridgeRegistry) : bool {
        0x2::table::contains<0x1::type_name::TypeName, Token>(&arg0.tokens, 0x1::type_name::with_original_ids<T0>())
    }

    public fun is_pathway_current<T0>(arg0: &BridgeRegistry, arg1: u32) : bool {
        let v0 = 0x2::vec_map::try_get<u32, Pathway>(&token<T0>(arg0).eids, &arg1);
        if (0x1::option::is_some<Pathway>(&v0)) {
            let v2 = 0x1::option::destroy_some<Pathway>(v0);
            v2.applied_version == arg0.dvn_config_version
        } else {
            false
        }
    }

    public fun is_paused_all(arg0: &BridgeRegistry) : bool {
        arg0.paused_all
    }

    public fun is_peer_active<T0>(arg0: &BridgeRegistry, arg1: u32) : bool {
        let v0 = 0x2::vec_map::try_get<u32, Pathway>(&token<T0>(arg0).eids, &arg1);
        if (0x1::option::is_some<Pathway>(&v0)) {
            let v2 = 0x1::option::destroy_some<Pathway>(v0);
            v2.peer_active
        } else {
            false
        }
    }

    public fun is_unregulated<T0>(arg0: &0x2::coin_registry::Currency<T0>) : bool {
        let v0 = 0x2::bcs::new(0x2::bcs::to_bytes<0x2::coin_registry::Currency<T0>>(arg0));
        0x2::bcs::peel_address(&mut v0);
        0x2::bcs::peel_u8(&mut v0);
        0x2::bcs::peel_vec_u8(&mut v0);
        0x2::bcs::peel_vec_u8(&mut v0);
        0x2::bcs::peel_vec_u8(&mut v0);
        0x2::bcs::peel_vec_u8(&mut v0);
        if (0x2::bcs::peel_vec_length(&mut v0) == 1) {
            if (0x2::bcs::peel_vec_length(&mut v0) < 2) {
                0x2::bcs::peel_u64(&mut v0);
            };
        };
        0x2::bcs::peel_vec_length(&mut v0) == 1
    }

    public fun is_user_sends_open<T0>(arg0: &0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::OFT<T0>, arg1: u32) : bool {
        !0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::is_user_send_closed<T0>(arg0, arg1)
    }

    public fun keeper_cap(arg0: &BridgeRegistry) : address {
        arg0.keeper_cap
    }

    public fun limit_of(arg0: u64, arg1: u64) : u64 {
        (((arg0 as u128) * (arg1 as u128) / 10000) as u64)
    }

    public fun lz_receive_gas(arg0: &BridgeRegistry, arg1: u32) : u128 {
        *0x2::vec_map::get<u32, u128>(&arg0.remote_eids, &arg1)
    }

    public fun lz_receive_options(arg0: u128) : vector<u8> {
        let v0 = 0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::buffer_writer::new();
        0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::buffer_writer::write_u128(0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::buffer_writer::write_u8(0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::buffer_writer::write_u16(0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::buffer_writer::write_u8(0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::buffer_writer::write_u16(&mut v0, 3), 1), 17), 1), arg0);
        0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::buffer_writer::to_bytes(v0)
    }

    public fun max_fee_bps() : u64 {
        100
    }

    public fun max_limit_bps() : (u64, u64) {
        (1000, 5000)
    }

    public fun migrate_version(arg0: &mut BridgeRegistry, arg1: &RegistryAdminCap) {
        assert!(0x2::object::id_address<RegistryAdminCap>(arg1) == arg0.admin_cap, 7);
        assert!(arg0.version < 2, 33);
        let v0 = RegistryMigratedEvent{
            from : arg0.version,
            to   : 2,
        };
        0x2::event::emit<RegistryMigratedEvent>(v0);
        arg0.version = 2;
    }

    public fun new_brake_cap(arg0: &mut BridgeRegistry, arg1: &RegistryAdminCap, arg2: &mut 0x2::tx_context::TxContext) : BrakeCap {
        assert_admin(arg0, arg1);
        let v0 = BrakeCap{id: 0x2::object::new(arg2)};
        0x2::vec_set::insert<address>(&mut arg0.brake_caps, 0x2::object::id_address<BrakeCap>(&v0));
        let v1 = BrakeCapSetEvent{
            brake_cap : 0x2::object::id_address<BrakeCap>(&v0),
            valid     : true,
        };
        0x2::event::emit<BrakeCapSetEvent>(v1);
        v0
    }

    public fun oapp_address<T0>(arg0: &BridgeRegistry) : address {
        token<T0>(arg0).oapp
    }

    public fun oapp_cap_id<T0>(arg0: &BridgeRegistry) : address {
        token<T0>(arg0).oapp_cap_id
    }

    public fun oft_address<T0>(arg0: &BridgeRegistry) : address {
        token<T0>(arg0).oft
    }

    public fun open_user_sends<T0>(arg0: &BridgeRegistry, arg1: &KeeperCap, arg2: &mut 0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::OFT<T0>, arg3: u32) {
        assert_version(arg0);
        assert!(0x2::object::id_address<KeeperCap>(arg1) == arg0.keeper_cap, 8);
        assert!(!0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::is_admin_closed<T0>(arg2, arg3), 32);
        set_user_sends<T0>(arg0, arg2, arg3, true, b"keeper");
    }

    public fun pathway_version<T0>(arg0: &BridgeRegistry, arg1: u32) : u64 {
        0x2::vec_map::get<u32, Pathway>(&token<T0>(arg0).eids, &arg1).applied_version
    }

    public fun pause_token_by_brake<T0>(arg0: &mut BridgeRegistry, arg1: &BrakeCap, arg2: &mut 0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::OFT<T0>) {
        assert_version(arg0);
        let v0 = 0x2::object::id_address<BrakeCap>(arg1);
        assert!(0x2::vec_set::contains<address>(&arg0.brake_caps, &v0), 28);
        let v1 = 0x1::type_name::with_original_ids<T0>();
        let v2 = 0x2::table::borrow_mut<0x1::type_name::TypeName, Token>(&mut arg0.tokens, v1);
        if (!v2.paused) {
            v2.paused = true;
            let v3 = PauseSetEvent{
                coin_type : 0x1::option::some<0x1::type_name::TypeName>(v1),
                paused    : true,
            };
            0x2::event::emit<PauseSetEvent>(v3);
        };
        sync_pause<T0>(arg0, arg2);
    }

    public fun peer_delay_ms() : u64 {
        86400000
    }

    public fun pending_peer<T0>(arg0: &BridgeRegistry, arg1: u32) : 0x1::option::Option<0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::bytes32::Bytes32> {
        let v0 = 0x2::vec_map::try_get<u32, PendingPeer>(&token<T0>(arg0).pending_peers, &arg1);
        if (0x1::option::is_some<PendingPeer>(&v0)) {
            let v2 = 0x1::option::destroy_some<PendingPeer>(v0);
            0x1::option::some<0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::bytes32::Bytes32>(v2.peer)
        } else {
            0x1::option::destroy_none<PendingPeer>(v0);
            0x1::option::none<0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::bytes32::Bytes32>()
        }
    }

    public fun pending_peer_ready_at_ms<T0>(arg0: &BridgeRegistry, arg1: u32) : u64 {
        0x2::vec_map::get<u32, PendingPeer>(&token<T0>(arg0).pending_peers, &arg1).ready_at_ms
    }

    fun pin_libraries<T0>(arg0: &0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::OFT<T0>, arg1: &mut 0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::endpoint_v2::EndpointV2, arg2: address, arg3: u32, arg4: address, arg5: &0x2::clock::Clock) {
        let (v0, v1) = 0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::endpoint_v2::get_send_library(arg1, arg2, arg3);
        if (v1 || v0 != arg4) {
            0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::endpoint_v2::set_send_library(arg1, 0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::oft_cap<T0>(arg0), arg2, arg3, arg4);
        };
        let (v2, v3) = 0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::endpoint_v2::get_receive_library(arg1, arg2, arg3);
        if (v3) {
            0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::endpoint_v2::set_receive_library(arg1, 0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::oft_cap<T0>(arg0), arg2, arg3, arg4, 0, arg5);
        } else if (v2 != arg4) {
            0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::endpoint_v2::set_receive_library(arg1, 0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::oft_cap<T0>(arg0), arg2, arg3, arg4, 86400, arg5);
        };
    }

    public fun propose_peer<T0>(arg0: &mut BridgeRegistry, arg1: &KeeperCap, arg2: &0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::OFT<T0>, arg3: &0xb61693a7b26089d4603006ce15657aef54af28f150213a6ef5d4c1d4710669ff::oapp::OApp, arg4: u32, arg5: 0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::bytes32::Bytes32, arg6: &0x2::clock::Clock) {
        abort 35
    }

    public fun receive_lib_grace_seconds() : u64 {
        86400
    }

    public fun remote_eids(arg0: &BridgeRegistry) : vector<u32> {
        0x2::vec_map::keys<u32, u128>(&arg0.remote_eids)
    }

    public fun revoke_brake_cap(arg0: &mut BridgeRegistry, arg1: &RegistryAdminCap, arg2: address) {
        assert_admin(arg0, arg1);
        0x2::vec_set::remove<address>(&mut arg0.brake_caps, &arg2);
        let v0 = BrakeCapSetEvent{
            brake_cap : arg2,
            valid     : false,
        };
        0x2::event::emit<BrakeCapSetEvent>(v0);
    }

    public fun rotate_keeper(arg0: &mut BridgeRegistry, arg1: &RegistryAdminCap, arg2: &mut 0x2::tx_context::TxContext) : KeeperCap {
        assert_admin(arg0, arg1);
        let v0 = KeeperCap{id: 0x2::object::new(arg2)};
        arg0.keeper_cap = 0x2::object::id_address<KeeperCap>(&v0);
        let v1 = KeeperRotatedEvent{keeper_cap: arg0.keeper_cap};
        0x2::event::emit<KeeperRotatedEvent>(v1);
        v0
    }

    public fun set_allowed<T0>(arg0: &mut BridgeRegistry, arg1: &RegistryAdminCap, arg2: bool) {
        assert_admin(arg0, arg1);
        let v0 = 0x1::type_name::with_original_ids<T0>();
        if (arg2) {
            if (!0x2::table::contains<0x1::type_name::TypeName, bool>(&arg0.allowed, v0)) {
                0x2::table::add<0x1::type_name::TypeName, bool>(&mut arg0.allowed, v0, true);
            };
        } else if (0x2::table::contains<0x1::type_name::TypeName, bool>(&arg0.allowed, v0)) {
            0x2::table::remove<0x1::type_name::TypeName, bool>(&mut arg0.allowed, v0);
        };
        let v1 = AllowListSetEvent{
            coin_type : v0,
            allowed   : arg2,
        };
        0x2::event::emit<AllowListSetEvent>(v1);
    }

    public fun set_confirmations(arg0: &mut BridgeRegistry, arg1: &RegistryAdminCap, arg2: u32, arg3: u64, arg4: u64) {
        assert_admin(arg0, arg1);
        assert!(0x2::vec_map::contains<u32, u128>(&arg0.remote_eids, &arg2), 12);
        assert!(arg3 > 0 && arg4 > 0, 34);
        let v0 = ConfirmationsKey{eid: arg2};
        let v1 = Confirmations{
            send    : arg3,
            receive : arg4,
        };
        if (0x2::dynamic_field::exists_<ConfirmationsKey>(&arg0.id, v0)) {
            let v2 = 0x2::dynamic_field::borrow_mut<ConfirmationsKey, Confirmations>(&mut arg0.id, v0);
            if (*v2 != v1) {
                *v2 = v1;
                arg0.dvn_config_version = arg0.dvn_config_version + 1;
            };
        } else {
            0x2::dynamic_field::add<ConfirmationsKey, Confirmations>(&mut arg0.id, v0, v1);
        };
        let v3 = ConfirmationsSetEvent{
            eid     : arg2,
            send    : arg3,
            receive : arg4,
            version : arg0.dvn_config_version,
        };
        0x2::event::emit<ConfirmationsSetEvent>(v3);
    }

    public fun set_default_limit_bps(arg0: &mut BridgeRegistry, arg1: &RegistryAdminCap, arg2: bool, arg3: u64) {
        assert_admin(arg0, arg1);
        assert_limit_cap(arg2, arg3);
        if (arg2) {
            arg0.default_inbound_bps = arg3;
        } else {
            arg0.default_outbound_bps = arg3;
        };
        let v0 = DefaultLimitSetEvent{
            inbound : arg2,
            bps     : arg3,
        };
        0x2::event::emit<DefaultLimitSetEvent>(v0);
    }

    public fun set_dvn_config(arg0: &mut BridgeRegistry, arg1: &RegistryAdminCap, arg2: address, arg3: vector<address>, arg4: u64) {
        assert_admin(arg0, arg1);
        let v0 = if (arg2 != @0x0) {
            if (0x1::vector::length<address>(&arg3) >= 2) {
                arg4 > 0
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 20);
        let v1 = 0;
        while (v1 < 0x1::vector::length<address>(&arg3)) {
            let v2 = v1 + 1;
            while (v2 < 0x1::vector::length<address>(&arg3)) {
                assert!(*0x1::vector::borrow<address>(&arg3, v1) != *0x1::vector::borrow<address>(&arg3, v2), 20);
                v2 = v2 + 1;
            };
            v1 = v1 + 1;
        };
        arg0.uln_lib = arg2;
        arg0.required_dvns = arg3;
        arg0.confirmations = arg4;
        arg0.dvn_config_version = arg0.dvn_config_version + 1;
        let v3 = DvnConfigSetEvent{
            version       : arg0.dvn_config_version,
            uln_lib       : arg2,
            required_dvns : arg3,
            confirmations : arg4,
        };
        0x2::event::emit<DvnConfigSetEvent>(v3);
    }

    fun set_enforced_options(arg0: &mut 0xb61693a7b26089d4603006ce15657aef54af28f150213a6ef5d4c1d4710669ff::oapp::OApp, arg1: &0xb61693a7b26089d4603006ce15657aef54af28f150213a6ef5d4c1d4710669ff::oapp::AdminCap, arg2: u32, arg3: u128) {
        let v0 = lz_receive_options(arg3);
        0xb61693a7b26089d4603006ce15657aef54af28f150213a6ef5d4c1d4710669ff::oapp::set_enforced_options(arg0, arg1, arg2, 1, v0);
        0xb61693a7b26089d4603006ce15657aef54af28f150213a6ef5d4c1d4710669ff::oapp::set_enforced_options(arg0, arg1, arg2, 2, v0);
    }

    public fun set_fee_address(arg0: &mut BridgeRegistry, arg1: &RegistryAdminCap, arg2: address) {
        assert_admin(arg0, arg1);
        assert!(arg2 != @0x0, 19);
        arg0.fee_deposit_address = arg2;
        let v0 = FeeAddressSetEvent{
            coin_type           : 0x1::option::none<0x1::type_name::TypeName>(),
            fee_deposit_address : arg2,
        };
        0x2::event::emit<FeeAddressSetEvent>(v0);
    }

    public fun set_fee_bps<T0>(arg0: &BridgeRegistry, arg1: &RegistryAdminCap, arg2: &mut 0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::OFT<T0>, arg3: u64) {
        assert_admin(arg0, arg1);
        assert!(arg3 <= 100, 18);
        assert!(0x2::object::id_address<0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::OFT<T0>>(arg2) == token<T0>(arg0).oft, 9);
        0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::set_default_fee_bps<T0>(arg2, admin_cap_of<T0>(arg0), arg3);
        let v0 = FeeSetEvent{
            coin_type : 0x1::type_name::with_original_ids<T0>(),
            fee_bps   : arg3,
        };
        0x2::event::emit<FeeSetEvent>(v0);
    }

    public fun set_limit_bps<T0>(arg0: &BridgeRegistry, arg1: &RegistryAdminCap, arg2: &mut 0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::OFT<T0>, arg3: &0x2::coin_registry::Currency<T0>, arg4: u32, arg5: bool, arg6: u64, arg7: &0x2::clock::Clock) {
        assert_admin(arg0, arg1);
        assert_limit_cap(arg5, arg6);
        let v0 = token<T0>(arg0);
        assert!(0x2::object::id_address<0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::OFT<T0>>(arg2) == v0.oft, 9);
        assert!(0x2::object::id_address<0x2::coin_registry::Currency<T0>>(arg3) == 0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::coin_metadata<T0>(arg2), 11);
        assert!(0x2::vec_map::contains<u32, Pathway>(&v0.eids, &arg4), 13);
        let v1 = 0x2::coin_registry::total_supply<T0>(arg3);
        assert!(0x1::option::is_some<u64>(&v1), 4);
        let v2 = limit_of(0x1::option::destroy_some<u64>(v1), arg6);
        0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::set_rate_limit<T0>(arg2, admin_cap_of<T0>(arg0), arg4, arg5, v2, 86400, arg7);
        let v3 = LimitSetEvent{
            coin_type : 0x1::type_name::with_original_ids<T0>(),
            eid       : arg4,
            inbound   : arg5,
            bps       : arg6,
            limit     : v2,
        };
        0x2::event::emit<LimitSetEvent>(v3);
    }

    public fun set_liquidity_limit_bps<T0>(arg0: &BridgeRegistry, arg1: &RegistryAdminCap, arg2: &mut 0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::OFT<T0>, arg3: &0x2::coin_registry::Currency<T0>, arg4: u32, arg5: bool, arg6: u64, arg7: &0x2::clock::Clock) {
        assert_admin(arg0, arg1);
        assert_limit_cap(arg5, arg6);
        let v0 = token<T0>(arg0);
        assert!(0x2::object::id_address<0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::OFT<T0>>(arg2) == v0.oft, 9);
        assert!(0x2::object::id_address<0x2::coin_registry::Currency<T0>>(arg3) == 0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::coin_metadata<T0>(arg2), 11);
        assert!(0x2::vec_map::contains<u32, Pathway>(&v0.eids, &arg4), 13);
        let v1 = 0x2::coin_registry::total_supply<T0>(arg3);
        assert!(0x1::option::is_some<u64>(&v1), 4);
        let v2 = limit_of(0x1::option::destroy_some<u64>(v1), arg6);
        0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::set_liquidity_rate_limit<T0>(arg2, arg4, arg5, v2, 86400, arg7);
        let v3 = LiquidityLimitSetEvent{
            coin_type : 0x1::type_name::with_original_ids<T0>(),
            eid       : arg4,
            inbound   : arg5,
            bps       : arg6,
            limit     : v2,
        };
        0x2::event::emit<LiquidityLimitSetEvent>(v3);
    }

    public fun set_pause_all(arg0: &mut BridgeRegistry, arg1: &RegistryAdminCap, arg2: bool) {
        assert_admin(arg0, arg1);
        assert!(arg0.paused_all != arg2, 22);
        arg0.paused_all = arg2;
        let v0 = PauseSetEvent{
            coin_type : 0x1::option::none<0x1::type_name::TypeName>(),
            paused    : arg2,
        };
        0x2::event::emit<PauseSetEvent>(v0);
    }

    public fun set_peer<T0>(arg0: &mut BridgeRegistry, arg1: &RegistryAdminCap, arg2: &0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::OFT<T0>, arg3: &mut 0xb61693a7b26089d4603006ce15657aef54af28f150213a6ef5d4c1d4710669ff::oapp::OApp, arg4: &0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::endpoint_v2::EndpointV2, arg5: &mut 0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::messaging_channel::MessagingChannel, arg6: u32, arg7: 0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::bytes32::Bytes32, arg8: &mut 0x2::tx_context::TxContext) {
        assert_admin(arg0, arg1);
        let v0 = 0x2::table::borrow_mut<0x1::type_name::TypeName, Token>(&mut arg0.tokens, 0x1::type_name::with_original_ids<T0>());
        assert!(0x2::vec_map::contains<u32, Pathway>(&v0.eids, &arg6), 13);
        assert!(0x2::vec_map::get<u32, Pathway>(&v0.eids, &arg6).applied_version == arg0.dvn_config_version, 16);
        if (0x2::vec_map::contains<u32, PendingPeer>(&v0.pending_peers, &arg6)) {
            let (_, _) = 0x2::vec_map::remove<u32, PendingPeer>(&mut v0.pending_peers, &arg6);
        };
        0x2::vec_map::get_mut<u32, Pathway>(&mut v0.eids, &arg6).peer_active = true;
        set_peer_internal<T0>(arg0, arg2, arg3, arg4, arg5, arg6, arg7, true, arg8);
    }

    fun set_peer_internal<T0>(arg0: &BridgeRegistry, arg1: &0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::OFT<T0>, arg2: &mut 0xb61693a7b26089d4603006ce15657aef54af28f150213a6ef5d4c1d4710669ff::oapp::OApp, arg3: &0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::endpoint_v2::EndpointV2, arg4: &mut 0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::messaging_channel::MessagingChannel, arg5: u32, arg6: 0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::bytes32::Bytes32, arg7: bool, arg8: &mut 0x2::tx_context::TxContext) {
        assert_bound<T0>(token<T0>(arg0), arg1, arg2);
        if (!0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::endpoint_v2::is_channel_inited(arg4, arg5, arg6)) {
            0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::endpoint_v2::init_channel(arg3, 0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::oft_cap<T0>(arg1), arg4, arg5, arg6, arg8);
        };
        0xb61693a7b26089d4603006ce15657aef54af28f150213a6ef5d4c1d4710669ff::oapp::set_peer(arg2, admin_cap_of<T0>(arg0), arg3, arg4, arg5, arg6, arg8);
        let v0 = PeerSetEvent{
            coin_type : 0x1::type_name::with_original_ids<T0>(),
            eid       : arg5,
            peer      : arg6,
            by_admin  : arg7,
        };
        0x2::event::emit<PeerSetEvent>(v0);
    }

    public fun set_remote_eid(arg0: &mut BridgeRegistry, arg1: &RegistryAdminCap, arg2: u32, arg3: u128) {
        assert_admin(arg0, arg1);
        assert!(arg3 > 0, 23);
        if (0x2::vec_map::contains<u32, u128>(&arg0.remote_eids, &arg2)) {
            *0x2::vec_map::get_mut<u32, u128>(&mut arg0.remote_eids, &arg2) = arg3;
        } else {
            0x2::vec_map::insert<u32, u128>(&mut arg0.remote_eids, arg2, arg3);
        };
        let v0 = RemoteEidSetEvent{
            eid            : arg2,
            lz_receive_gas : arg3,
        };
        0x2::event::emit<RemoteEidSetEvent>(v0);
    }

    public fun set_token_fee_address<T0>(arg0: &BridgeRegistry, arg1: &RegistryAdminCap, arg2: &mut 0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::OFT<T0>, arg3: address) {
        assert_admin(arg0, arg1);
        assert!(0x2::object::id_address<0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::OFT<T0>>(arg2) == token<T0>(arg0).oft, 9);
        0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::set_fee_deposit_address<T0>(arg2, admin_cap_of<T0>(arg0), arg3);
        let v0 = FeeAddressSetEvent{
            coin_type           : 0x1::option::some<0x1::type_name::TypeName>(0x1::type_name::with_original_ids<T0>()),
            fee_deposit_address : arg3,
        };
        0x2::event::emit<FeeAddressSetEvent>(v0);
    }

    public fun set_token_pause<T0>(arg0: &mut BridgeRegistry, arg1: &RegistryAdminCap, arg2: &mut 0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::OFT<T0>, arg3: bool) {
        assert_admin(arg0, arg1);
        let v0 = 0x1::type_name::with_original_ids<T0>();
        let v1 = 0x2::table::borrow_mut<0x1::type_name::TypeName, Token>(&mut arg0.tokens, v0);
        if (arg3) {
            if (!v1.paused) {
                v1.paused = true;
                let v2 = PauseSetEvent{
                    coin_type : 0x1::option::some<0x1::type_name::TypeName>(v0),
                    paused    : arg3,
                };
                0x2::event::emit<PauseSetEvent>(v2);
            };
        } else {
            assert!(v1.paused, 22);
            let v3 = 0x2::vec_map::keys<u32, Pathway>(&v1.eids);
            0x1::vector::reverse<u32>(&mut v3);
            let v4 = 0;
            while (v4 < 0x1::vector::length<u32>(&v3)) {
                let v5 = 0x1::vector::pop_back<u32>(&mut v3);
                let v6 = 0x2::vec_map::get<u32, Pathway>(&v1.eids, &v5);
                assert!(!v6.peer_active || v6.applied_version == arg0.dvn_config_version, 16);
                v4 = v4 + 1;
            };
            0x1::vector::destroy_empty<u32>(v3);
            v1.paused = false;
            let v7 = PauseSetEvent{
                coin_type : 0x1::option::some<0x1::type_name::TypeName>(v0),
                paused    : arg3,
            };
            0x2::event::emit<PauseSetEvent>(v7);
        };
        sync_pause<T0>(arg0, arg2);
    }

    fun set_user_sends<T0>(arg0: &BridgeRegistry, arg1: &mut 0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::OFT<T0>, arg2: u32, arg3: bool, arg4: vector<u8>) {
        let v0 = token<T0>(arg0);
        assert!(0x2::object::id_address<0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::OFT<T0>>(arg1) == v0.oft, 9);
        assert!(0x2::vec_map::contains<u32, Pathway>(&v0.eids, &arg2), 13);
        0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::set_user_send_closed<T0>(arg1, arg2, !arg3);
        let v1 = UserSendsSetEvent{
            coin_type : 0x1::type_name::with_original_ids<T0>(),
            eid       : arg2,
            open      : arg3,
            by        : arg4,
        };
        0x2::event::emit<UserSendsSetEvent>(v1);
    }

    public fun set_user_sends_open<T0>(arg0: &BridgeRegistry, arg1: &RegistryAdminCap, arg2: &mut 0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::OFT<T0>, arg3: u32, arg4: bool) {
        assert_admin(arg0, arg1);
        set_user_sends<T0>(arg0, arg2, arg3, arg4, b"admin");
        0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::set_admin_closed<T0>(arg2, arg3, !arg4);
    }

    public fun shared_decimals() : u8 {
        6
    }

    public fun sync_pause<T0>(arg0: &BridgeRegistry, arg1: &mut 0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::OFT<T0>) {
        assert_version(arg0);
        let v0 = token<T0>(arg0);
        assert!(0x2::object::id_address<0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::OFT<T0>>(arg1) == v0.oft, 9);
        let v1 = v0.paused || arg0.paused_all;
        if (0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::is_paused<T0>(arg1) != v1) {
            0x58f1a97fcbdb42da4bd56be0e1d13be973c63e1670247c14cb9e9eee8d654438::oft::set_pause<T0>(arg1, admin_cap_of<T0>(arg0), v1);
        };
    }

    fun token<T0>(arg0: &BridgeRegistry) : &Token {
        let v0 = 0x1::type_name::with_original_ids<T0>();
        assert!(0x2::table::contains<0x1::type_name::TypeName, Token>(&arg0.tokens, v0), 2);
        0x2::table::borrow<0x1::type_name::TypeName, Token>(&arg0.tokens, v0)
    }

    public fun uln_config_bytes(arg0: u64, arg1: vector<address>) : vector<u8> {
        let v0 = false;
        let v1 = 0x2::bcs::to_bytes<bool>(&v0);
        let v2 = false;
        0x1::vector::append<u8>(&mut v1, 0x2::bcs::to_bytes<bool>(&v2));
        let v3 = false;
        0x1::vector::append<u8>(&mut v1, 0x2::bcs::to_bytes<bool>(&v3));
        0x1::vector::append<u8>(&mut v1, 0x2::bcs::to_bytes<u64>(&arg0));
        0x1::vector::append<u8>(&mut v1, 0x2::bcs::to_bytes<vector<address>>(&arg1));
        let v4 = vector[];
        0x1::vector::append<u8>(&mut v1, 0x2::bcs::to_bytes<vector<address>>(&v4));
        let v5 = 0;
        0x1::vector::append<u8>(&mut v1, 0x2::bcs::to_bytes<u8>(&v5));
        v1
    }

    fun veto_peer<T0>(arg0: &mut BridgeRegistry, arg1: u32, arg2: vector<u8>) {
        let v0 = 0x1::type_name::with_original_ids<T0>();
        let v1 = 0x2::table::borrow_mut<0x1::type_name::TypeName, Token>(&mut arg0.tokens, v0);
        assert!(0x2::vec_map::contains<u32, PendingPeer>(&v1.pending_peers, &arg1), 26);
        let (_, v3) = 0x2::vec_map::remove<u32, PendingPeer>(&mut v1.pending_peers, &arg1);
        let v4 = v3;
        let v5 = PeerVetoedEvent{
            coin_type : v0,
            eid       : arg1,
            peer      : v4.peer,
            by        : arg2,
        };
        0x2::event::emit<PeerVetoedEvent>(v5);
    }

    public fun veto_peer_by_admin<T0>(arg0: &mut BridgeRegistry, arg1: &RegistryAdminCap, arg2: u32) {
        assert_admin(arg0, arg1);
        veto_peer<T0>(arg0, arg2, b"admin");
    }

    public fun veto_peer_by_brake<T0>(arg0: &mut BridgeRegistry, arg1: &BrakeCap, arg2: u32) {
        assert_version(arg0);
        let v0 = 0x2::object::id_address<BrakeCap>(arg1);
        assert!(0x2::vec_set::contains<address>(&arg0.brake_caps, &v0), 28);
        veto_peer<T0>(arg0, arg2, b"brake");
    }

    public fun veto_peer_by_keeper<T0>(arg0: &mut BridgeRegistry, arg1: &KeeperCap, arg2: u32) {
        assert_version(arg0);
        assert!(0x2::object::id_address<KeeperCap>(arg1) == arg0.keeper_cap, 8);
        veto_peer<T0>(arg0, arg2, b"keeper");
    }

    public fun window_seconds() : u64 {
        86400
    }

    // decompiled from Move bytecode v7
}

