module 0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config {
    struct McConfig has key {
        id: 0x2::object::UID,
        version: u64,
        paused: bool,
        resumed_at_ms: u64,
        dispatcher: 0x1::option::Option<0x1::type_name::TypeName>,
        bridge_reporter: 0x1::option::Option<0x1::type_name::TypeName>,
        keeper: 0x1::option::Option<address>,
        quote: 0x1::option::Option<0x1::type_name::TypeName>,
        platform_recipient: 0x1::option::Option<address>,
        bot_stock: 0x1::option::Option<BotStock>,
        destinations: 0x2::table::Table<u32, Destination>,
        deliveries: 0x2::table::Table<u32, u64>,
        curves: 0x2::table::Table<0x1::type_name::TypeName, CurveNetworks>,
    }

    struct Destination has copy, drop, store {
        enabled: bool,
        disabled_at_ms: u64,
    }

    struct BotStock has copy, drop, store {
        recipient: address,
        quote_bps: u64,
    }

    struct CurveNetworks has copy, drop, store {
        dst_eids: vector<u32>,
        shares: vector<u64>,
        bot_quote_bps: u64,
        fee_mode: u8,
    }

    struct RemoteCreatorKey has copy, drop, store {
        token: 0x1::type_name::TypeName,
        eid: u32,
    }

    struct RemoteCreator has copy, drop, store {
        creator: address,
        remote: address,
    }

    struct McConfigCreated has copy, drop {
        config_id: 0x2::object::ID,
    }

    struct MigrationDispatcherSet has copy, drop {
        dispatcher: 0x1::option::Option<0x1::ascii::String>,
    }

    struct BridgeReporterSet has copy, drop {
        reporter: 0x1::option::Option<0x1::ascii::String>,
    }

    struct MigrationKeeperSet has copy, drop {
        keeper: address,
    }

    struct MigrationDestinationSet has copy, drop {
        eid: u32,
        enabled: bool,
        disabled_at_ms: u64,
    }

    struct MigrationDeliverySet has copy, drop {
        eid: u32,
        amount: u64,
    }

    struct MultichainQuoteSet has copy, drop {
        quote: 0x1::ascii::String,
    }

    struct PlatformRecipientSet has copy, drop {
        recipient: address,
    }

    struct BotStockSet has copy, drop {
        recipient: address,
        quote_bps: u64,
    }

    struct CurveNetworksSet has copy, drop {
        token: 0x1::ascii::String,
        dst_eids: vector<u32>,
        shares: vector<u64>,
        bot_quote_bps: u64,
        fee_mode: u8,
    }

    struct RemoteCreatorSet has copy, drop {
        token: 0x1::ascii::String,
        curve_id: 0x2::object::ID,
        eid: u32,
        creator: address,
        remote: address,
    }

    struct McConfigMigrated has copy, drop {
        from: u64,
        to: u64,
    }

    struct McPausedSet has copy, drop {
        paused: bool,
        at_ms: u64,
    }

    fun new(arg0: &mut 0x2::tx_context::TxContext) : McConfig {
        McConfig{
            id                 : 0x2::object::new(arg0),
            version            : 1,
            paused             : false,
            resumed_at_ms      : 0,
            dispatcher         : 0x1::option::none<0x1::type_name::TypeName>(),
            bridge_reporter    : 0x1::option::none<0x1::type_name::TypeName>(),
            keeper             : 0x1::option::none<address>(),
            quote              : 0x1::option::none<0x1::type_name::TypeName>(),
            platform_recipient : 0x1::option::none<address>(),
            bot_stock          : 0x1::option::none<BotStock>(),
            destinations       : 0x2::table::new<u32, Destination>(arg0),
            deliveries         : 0x2::table::new<u32, u64>(arg0),
            curves             : 0x2::table::new<0x1::type_name::TypeName, CurveNetworks>(arg0),
        }
    }

    public(friend) fun append_network<T0>(arg0: &mut McConfig, arg1: u32) {
        let v0 = 0x2::table::borrow_mut<0x1::type_name::TypeName, CurveNetworks>(&mut arg0.curves, 0x1::type_name::with_original_ids<T0>());
        0x1::vector::push_back<u32>(&mut v0.dst_eids, arg1);
        0x1::vector::push_back<u64>(&mut v0.shares, 0);
    }

    public fun assert_live(arg0: &McConfig) {
        assert!(arg0.version == 1, 1705);
        assert!(!arg0.paused, 1707);
    }

    public fun assert_version(arg0: &McConfig) {
        assert!(arg0.version == 1, 1705);
    }

    public fun bot_stock(arg0: &McConfig) : (0x1::option::Option<address>, u64) {
        if (0x1::option::is_none<BotStock>(&arg0.bot_stock)) {
            return (0x1::option::none<address>(), 0)
        };
        let v0 = 0x1::option::borrow<BotStock>(&arg0.bot_stock);
        (0x1::option::some<address>(v0.recipient), v0.quote_bps)
    }

    public(friend) fun bot_terms<T0>(arg0: &McConfig) : (address, u64) {
        assert!(0x1::option::is_some<BotStock>(&arg0.bot_stock), 1709);
        (0x1::option::borrow<BotStock>(&arg0.bot_stock).recipient, 0x2::table::borrow<0x1::type_name::TypeName, CurveNetworks>(&arg0.curves, 0x1::type_name::with_original_ids<T0>()).bot_quote_bps)
    }

    public fun bridge_reporter(arg0: &McConfig) : 0x1::option::Option<0x1::type_name::TypeName> {
        arg0.bridge_reporter
    }

    public fun clear_bridge_reporter(arg0: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::AdminCap, arg1: &mut McConfig) {
        assert_version(arg1);
        arg1.bridge_reporter = 0x1::option::none<0x1::type_name::TypeName>();
        let v0 = BridgeReporterSet{reporter: 0x1::option::none<0x1::ascii::String>()};
        0x2::event::emit<BridgeReporterSet>(v0);
    }

    public fun clear_migration_dispatcher(arg0: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::AdminCap, arg1: &mut McConfig) {
        assert_version(arg1);
        arg1.dispatcher = 0x1::option::none<0x1::type_name::TypeName>();
        let v0 = MigrationDispatcherSet{dispatcher: 0x1::option::none<0x1::ascii::String>()};
        0x2::event::emit<MigrationDispatcherSet>(v0);
    }

    public fun curve_fee_mode<T0>(arg0: &McConfig) : u8 {
        let v0 = 0x1::type_name::with_original_ids<T0>();
        if (0x2::table::contains<0x1::type_name::TypeName, CurveNetworks>(&arg0.curves, v0)) {
            0x2::table::borrow<0x1::type_name::TypeName, CurveNetworks>(&arg0.curves, v0).fee_mode
        } else {
            0
        }
    }

    public fun curve_networks<T0>(arg0: &McConfig) : (vector<u32>, vector<u64>) {
        let v0 = 0x1::type_name::with_original_ids<T0>();
        if (!0x2::table::contains<0x1::type_name::TypeName, CurveNetworks>(&arg0.curves, v0)) {
            return (vector[], vector[])
        };
        let v1 = 0x2::table::borrow<0x1::type_name::TypeName, CurveNetworks>(&arg0.curves, v0);
        (v1.dst_eids, v1.shares)
    }

    public fun curve_share_bps<T0>(arg0: &McConfig) : 0x1::option::Option<u64> {
        let v0 = 0x1::type_name::with_original_ids<T0>();
        if (!0x2::table::contains<0x1::type_name::TypeName, CurveNetworks>(&arg0.curves, v0)) {
            return 0x1::option::none<u64>()
        };
        let v1 = 0;
        let v2 = &0x2::table::borrow<0x1::type_name::TypeName, CurveNetworks>(&arg0.curves, v0).shares;
        let v3 = 0;
        while (v3 < 0x1::vector::length<u64>(v2)) {
            v1 = v1 + *0x1::vector::borrow<u64>(v2, v3);
            v3 = v3 + 1;
        };
        0x1::option::some<u64>(v1)
    }

    public fun default_migration_delivery() : u64 {
        500000000
    }

    public fun has_networks<T0>(arg0: &McConfig) : bool {
        0x2::table::contains<0x1::type_name::TypeName, CurveNetworks>(&arg0.curves, 0x1::type_name::with_original_ids<T0>())
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = new(arg0);
        let v1 = McConfigCreated{config_id: 0x2::object::id<McConfig>(&v0)};
        0x2::event::emit<McConfigCreated>(v1);
        0x2::transfer::share_object<McConfig>(v0);
    }

    public fun is_bridge_reporter<T0>(arg0: &McConfig) : bool {
        0x1::option::is_some<0x1::type_name::TypeName>(&arg0.bridge_reporter) && *0x1::option::borrow<0x1::type_name::TypeName>(&arg0.bridge_reporter) == 0x1::type_name::with_original_ids<T0>()
    }

    public fun is_migration_destination(arg0: &McConfig, arg1: u32) : bool {
        0x2::table::contains<u32, Destination>(&arg0.destinations, arg1) && 0x2::table::borrow<u32, Destination>(&arg0.destinations, arg1).enabled
    }

    public fun is_migration_dispatcher<T0>(arg0: &McConfig) : bool {
        0x1::option::is_some<0x1::type_name::TypeName>(&arg0.dispatcher) && *0x1::option::borrow<0x1::type_name::TypeName>(&arg0.dispatcher) == 0x1::type_name::with_original_ids<T0>()
    }

    public fun is_multichain_quote<T0>(arg0: &McConfig) : bool {
        0x1::option::is_some<0x1::type_name::TypeName>(&arg0.quote) && *0x1::option::borrow<0x1::type_name::TypeName>(&arg0.quote) == 0x1::type_name::with_original_ids<T0>()
    }

    public fun is_paused(arg0: &McConfig) : bool {
        arg0.paused
    }

    public fun migrate(arg0: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::AdminCap, arg1: &mut McConfig) {
        assert!(arg1.version < 1, 1706);
        let v0 = McConfigMigrated{
            from : arg1.version,
            to   : 1,
        };
        0x2::event::emit<McConfigMigrated>(v0);
        arg1.version = 1;
    }

    public fun migration_delivery(arg0: &McConfig, arg1: u32) : u64 {
        if (0x2::table::contains<u32, u64>(&arg0.deliveries, arg1)) {
            *0x2::table::borrow<u32, u64>(&arg0.deliveries, arg1)
        } else {
            500000000
        }
    }

    public fun migration_destination_disabled_since(arg0: &McConfig, arg1: u32) : 0x1::option::Option<u64> {
        if (!0x2::table::contains<u32, Destination>(&arg0.destinations, arg1)) {
            return 0x1::option::none<u64>()
        };
        let v0 = 0x2::table::borrow<u32, Destination>(&arg0.destinations, arg1);
        if (v0.enabled) {
            0x1::option::none<u64>()
        } else {
            0x1::option::some<u64>(v0.disabled_at_ms)
        }
    }

    public fun migration_dispatcher(arg0: &McConfig) : 0x1::option::Option<0x1::type_name::TypeName> {
        arg0.dispatcher
    }

    public fun migration_keeper(arg0: &McConfig) : 0x1::option::Option<address> {
        arg0.keeper
    }

    public fun multichain_quote(arg0: &McConfig) : 0x1::option::Option<0x1::type_name::TypeName> {
        arg0.quote
    }

    public fun package_version() : u64 {
        1
    }

    public fun platform_recipient(arg0: &McConfig) : 0x1::option::Option<address> {
        arg0.platform_recipient
    }

    public fun platform_recipient_or_abort(arg0: &McConfig) : address {
        assert!(0x1::option::is_some<address>(&arg0.platform_recipient), 1702);
        *0x1::option::borrow<address>(&arg0.platform_recipient)
    }

    public(friend) fun record_networks<T0>(arg0: &mut McConfig, arg1: vector<u32>, arg2: vector<u64>, arg3: u8) {
        assert_live(arg0);
        let v0 = 0x1::type_name::with_original_ids<T0>();
        assert!(!0x2::table::contains<0x1::type_name::TypeName, CurveNetworks>(&arg0.curves, v0), 1703);
        assert!(0x1::option::is_some<BotStock>(&arg0.bot_stock), 1709);
        let v1 = 0x1::option::borrow<BotStock>(&arg0.bot_stock).quote_bps;
        let v2 = CurveNetworksSet{
            token         : 0x1::type_name::into_string(v0),
            dst_eids      : arg1,
            shares        : arg2,
            bot_quote_bps : v1,
            fee_mode      : arg3,
        };
        0x2::event::emit<CurveNetworksSet>(v2);
        let v3 = CurveNetworks{
            dst_eids      : arg1,
            shares        : arg2,
            bot_quote_bps : v1,
            fee_mode      : arg3,
        };
        0x2::table::add<0x1::type_name::TypeName, CurveNetworks>(&mut arg0.curves, v0, v3);
    }

    public fun remote_creator<T0, T1>(arg0: &McConfig, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg2: u32) : 0x1::option::Option<address> {
        let v0 = RemoteCreatorKey{
            token : 0x1::type_name::with_original_ids<T0>(),
            eid   : arg2,
        };
        if (!0x2::dynamic_field::exists_<RemoteCreatorKey>(&arg0.id, v0)) {
            return 0x1::option::none<address>()
        };
        let v1 = 0x2::dynamic_field::borrow<RemoteCreatorKey, RemoteCreator>(&arg0.id, v0);
        if (v1.creator == 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::creator<T0, T1>(arg1)) {
            0x1::option::some<address>(v1.remote)
        } else {
            0x1::option::none<address>()
        }
    }

    public fun resumed_at_ms(arg0: &McConfig) : u64 {
        arg0.resumed_at_ms
    }

    public fun set_bot_stock(arg0: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::AdminCap, arg1: &mut McConfig, arg2: address, arg3: u64) {
        assert_version(arg1);
        assert!(arg2 != @0x0, 1704);
        assert!(arg3 <= 500, 1708);
        let v0 = BotStock{
            recipient : arg2,
            quote_bps : arg3,
        };
        arg1.bot_stock = 0x1::option::some<BotStock>(v0);
        let v1 = BotStockSet{
            recipient : arg2,
            quote_bps : arg3,
        };
        0x2::event::emit<BotStockSet>(v1);
    }

    public fun set_bridge_reporter<T0: drop>(arg0: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::AdminCap, arg1: &mut McConfig) {
        assert_version(arg1);
        let v0 = 0x1::type_name::with_original_ids<T0>();
        arg1.bridge_reporter = 0x1::option::some<0x1::type_name::TypeName>(v0);
        let v1 = BridgeReporterSet{reporter: 0x1::option::some<0x1::ascii::String>(0x1::type_name::into_string(v0))};
        0x2::event::emit<BridgeReporterSet>(v1);
    }

    public fun set_migration_delivery(arg0: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::AdminCap, arg1: &mut McConfig, arg2: u32, arg3: u64) {
        assert_version(arg1);
        assert!(arg3 <= 100 * 1000000000, 1701);
        if (0x2::table::contains<u32, u64>(&arg1.deliveries, arg2)) {
            *0x2::table::borrow_mut<u32, u64>(&mut arg1.deliveries, arg2) = arg3;
        } else {
            0x2::table::add<u32, u64>(&mut arg1.deliveries, arg2, arg3);
        };
        let v0 = MigrationDeliverySet{
            eid    : arg2,
            amount : arg3,
        };
        0x2::event::emit<MigrationDeliverySet>(v0);
    }

    public fun set_migration_destination(arg0: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::AdminCap, arg1: &mut McConfig, arg2: u32, arg3: bool, arg4: &0x2::clock::Clock) {
        assert_version(arg1);
        let v0 = if (arg2 != 0) {
            if (arg2 != 30378) {
                arg2 != 40378
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 1700);
        if (!0x2::table::contains<u32, Destination>(&arg1.destinations, arg2)) {
            let v1 = Destination{
                enabled        : true,
                disabled_at_ms : 0,
            };
            0x2::table::add<u32, Destination>(&mut arg1.destinations, arg2, v1);
        };
        let v2 = 0x2::table::borrow_mut<u32, Destination>(&mut arg1.destinations, arg2);
        if (arg3) {
            v2.enabled = true;
            v2.disabled_at_ms = 0;
        } else if (v2.enabled) {
            v2.enabled = false;
            v2.disabled_at_ms = 0x2::clock::timestamp_ms(arg4);
        };
        let v3 = MigrationDestinationSet{
            eid            : arg2,
            enabled        : arg3,
            disabled_at_ms : v2.disabled_at_ms,
        };
        0x2::event::emit<MigrationDestinationSet>(v3);
    }

    public fun set_migration_dispatcher<T0: drop>(arg0: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::AdminCap, arg1: &mut McConfig) {
        assert_version(arg1);
        let v0 = 0x1::type_name::with_original_ids<T0>();
        arg1.dispatcher = 0x1::option::some<0x1::type_name::TypeName>(v0);
        let v1 = MigrationDispatcherSet{dispatcher: 0x1::option::some<0x1::ascii::String>(0x1::type_name::into_string(v0))};
        0x2::event::emit<MigrationDispatcherSet>(v1);
    }

    public fun set_migration_keeper(arg0: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::AdminCap, arg1: &mut McConfig, arg2: address) {
        assert_version(arg1);
        assert!(arg2 != @0x0, 1704);
        arg1.keeper = 0x1::option::some<address>(arg2);
        let v0 = MigrationKeeperSet{keeper: arg2};
        0x2::event::emit<MigrationKeeperSet>(v0);
    }

    public fun set_multichain_quote<T0>(arg0: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::AdminCap, arg1: &mut McConfig) {
        assert_version(arg1);
        let v0 = 0x1::type_name::with_original_ids<T0>();
        arg1.quote = 0x1::option::some<0x1::type_name::TypeName>(v0);
        let v1 = MultichainQuoteSet{quote: 0x1::type_name::into_string(v0)};
        0x2::event::emit<MultichainQuoteSet>(v1);
    }

    public fun set_paused(arg0: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::AdminCap, arg1: &mut McConfig, arg2: bool, arg3: &0x2::clock::Clock) {
        let v0 = 0x2::clock::timestamp_ms(arg3);
        if (arg1.paused && !arg2) {
            arg1.resumed_at_ms = v0;
        };
        arg1.paused = arg2;
        let v1 = McPausedSet{
            paused : arg2,
            at_ms  : v0,
        };
        0x2::event::emit<McPausedSet>(v1);
    }

    public fun set_platform_recipient(arg0: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::AdminCap, arg1: &mut McConfig, arg2: address) {
        assert_version(arg1);
        assert!(arg2 != @0x0, 1704);
        arg1.platform_recipient = 0x1::option::some<address>(arg2);
        let v0 = PlatformRecipientSet{recipient: arg2};
        0x2::event::emit<PlatformRecipientSet>(v0);
    }

    public fun set_remote_creator<T0, T1>(arg0: &mut McConfig, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: u32, arg4: address, arg5: &0x2::tx_context::TxContext) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg2);
        assert_live(arg0);
        let v0 = 0x2::tx_context::sender(arg5);
        assert!(v0 == 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::creator<T0, T1>(arg1), 1710);
        let (v1, _, _, _) = 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::cto_state<T0, T1>(arg1);
        assert!(!v1, 1711);
        let (v5, _) = curve_networks<T0>(arg0);
        let v7 = v5;
        assert!(0x1::vector::contains<u32>(&v7, &arg3), 1712);
        assert!(arg4 != @0x0, 1704);
        let v8 = 0x1::type_name::with_original_ids<T0>();
        let v9 = RemoteCreatorKey{
            token : v8,
            eid   : arg3,
        };
        if (0x2::dynamic_field::exists_<RemoteCreatorKey>(&arg0.id, v9)) {
            0x2::dynamic_field::remove<RemoteCreatorKey, RemoteCreator>(&mut arg0.id, v9);
        };
        let v10 = RemoteCreator{
            creator : v0,
            remote  : arg4,
        };
        0x2::dynamic_field::add<RemoteCreatorKey, RemoteCreator>(&mut arg0.id, v9, v10);
        let v11 = RemoteCreatorSet{
            token    : 0x1::type_name::into_string(v8),
            curve_id : 0x2::object::id<0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>>(arg1),
            eid      : arg3,
            creator  : v0,
            remote   : arg4,
        };
        0x2::event::emit<RemoteCreatorSet>(v11);
    }

    public fun version(arg0: &McConfig) : u64 {
        arg0.version
    }

    // decompiled from Move bytecode v7
}

