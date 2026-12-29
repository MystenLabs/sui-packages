module 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::factory {
    struct FACTORY has drop {
        dummy_field: bool,
    }

    struct PoolSimpleInfo has copy, drop, store {
        pool_id: 0x2::object::ID,
        pool_key: 0x2::object::ID,
        coin_type_a: 0x1::type_name::TypeName,
        coin_type_b: 0x1::type_name::TypeName,
        tick_spacing: u32,
    }

    struct Pools has store, key {
        id: 0x2::object::UID,
        list: 0xf7d7d3acdd10c471cf647e5741a378ed6cdaa7fe124eb1fddffb4bd7db6157d::linked_table::LinkedTable<0x2::object::ID, PoolSimpleInfo>,
        index: u64,
        denied_coins: 0x2::table::Table<0x1::type_name::TypeName, bool>,
        locked_coins: 0x2::table::Table<0x1::type_name::TypeName, bool>,
        creation_caps: 0x2::table::Table<0x1::type_name::TypeName, 0x2::object::ID>,
        admin_only_caps: 0x2::table::Table<0x1::type_name::TypeName, bool>,
        permissionless_creation: bool,
        creator_caps: 0x2::table::Table<0x2::object::ID, u64>,
        creator_caps_generation: u64,
    }

    struct PoolCreatorCap has store, key {
        id: 0x2::object::UID,
        generation: u64,
    }

    struct MintPoolCreatorCapEvent has copy, drop {
        cap_id: 0x2::object::ID,
        minted_by: address,
        generation: u64,
    }

    struct RevokeAllPoolCreatorCapsEvent has copy, drop {
        new_generation: u64,
    }

    struct RevokePoolCreatorCapEvent has copy, drop {
        cap_id: 0x2::object::ID,
    }

    struct SetPermissionlessCreationEvent has copy, drop {
        enabled: bool,
    }

    struct PoolCreationCap has store, key {
        id: 0x2::object::UID,
        coin_type: 0x1::type_name::TypeName,
    }

    struct PoolCreationLockEvent has copy, drop {
        coin_type: 0x1::string::String,
        locked: bool,
    }

    struct RevokePoolCreationCapEvent has copy, drop {
        coin_type: 0x1::string::String,
        cap_id: 0x2::object::ID,
    }

    struct MintPoolCreationCapEvent has copy, drop {
        coin_type: 0x1::string::String,
        cap_id: 0x2::object::ID,
        by_admin: bool,
    }

    struct DenyCoinEvent has copy, drop {
        coin_type: 0x1::string::String,
        denied: bool,
    }

    struct InitFactoryEvent has copy, drop {
        pools_id: 0x2::object::ID,
    }

    struct CreatePoolEvent has copy, drop {
        pool_id: 0x2::object::ID,
        coin_type_a: 0x1::string::String,
        coin_type_b: 0x1::string::String,
        tick_spacing: u32,
    }

    public fun add_denied_coin<T0>(arg0: &mut Pools, arg1: &0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg2: &0x2::tx_context::TxContext) {
        0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::assert_package_version(arg1);
        0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::check_pool_manager_role(arg1, 0x2::tx_context::sender(arg2));
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        assert!(!0x2::table::contains<0x1::type_name::TypeName, bool>(&arg0.denied_coins, v0), 913468309285702398);
        0x2::table::add<0x1::type_name::TypeName, bool>(&mut arg0.denied_coins, v0, true);
        let v1 = DenyCoinEvent{
            coin_type : 0x1::string::from_ascii(0x1::type_name::into_string(v0)),
            denied    : true,
        };
        0x2::event::emit<DenyCoinEvent>(v1);
    }

    fun assert_cap_valid(arg0: &Pools, arg1: &PoolCreationCap) {
        assert!(is_pool_creation_cap_valid(arg0, arg1), 913468309285702407);
    }

    fun assert_creation_open_or_manager(arg0: &Pools, arg1: &0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg2: &0x2::tx_context::TxContext) {
        assert!(arg0.permissionless_creation || is_pool_manager(arg1, 0x2::tx_context::sender(arg2)), 913468309285702409);
    }

    fun assert_creator_valid(arg0: &Pools, arg1: &PoolCreatorCap) {
        assert!(arg1.generation == arg0.creator_caps_generation && is_pool_creator_cap_valid(arg0, 0x2::object::id<PoolCreatorCap>(arg1)), 913468309285702410);
    }

    fun assert_issuer_cap_covers_pair<T0, T1>(arg0: &Pools, arg1: &PoolCreationCap) {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        let v1 = 0x1::type_name::with_defining_ids<T1>();
        assert!(arg1.coin_type == v0 || arg1.coin_type == v1, 913468309285702401);
        assert_cap_valid(arg0, arg1);
        assert!(!is_locked<T0>(arg0) || arg1.coin_type == v0, 913468309285702400);
        assert!(!is_locked<T1>(arg0) || arg1.coin_type == v1, 913468309285702400);
    }

    public fun coin_types(arg0: &PoolSimpleInfo) : (0x1::type_name::TypeName, 0x1::type_name::TypeName) {
        (arg0.coin_type_a, arg0.coin_type_b)
    }

    public fun create_pool<T0, T1>(arg0: &mut Pools, arg1: &0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg2: u32, arg3: u128, arg4: 0x1::string::String, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::checked_package_version(arg1);
        0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::check_pool_manager_role(arg1, 0x2::tx_context::sender(arg6));
        assert!(!is_locked<T0>(arg0) && !is_locked<T1>(arg0), 913468309285702400);
        0x2::transfer::public_share_object<0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::pool::Pool<T0, T1>>(create_pool_internal<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6));
    }

    fun create_pool_internal<T0, T1>(arg0: &mut Pools, arg1: &0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg2: u32, arg3: u128, arg4: 0x1::string::String, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::pool::Pool<T0, T1> {
        assert!(arg3 > 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::tick_math::min_sqrt_price() && arg3 < 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::tick_math::max_sqrt_price(), 923692497321135234);
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        let v1 = 0x1::type_name::with_defining_ids<T1>();
        assert!(v0 != v1, 923969347438330212);
        if (!is_pool_manager(arg1, 0x2::tx_context::sender(arg6))) {
            assert!(!0x2::table::contains<0x1::type_name::TypeName, bool>(&arg0.denied_coins, v0) && !0x2::table::contains<0x1::type_name::TypeName, bool>(&arg0.denied_coins, v1), 913468309285702396);
        };
        let v2 = new_pool_key<T0, T1>(arg2);
        if (0xf7d7d3acdd10c471cf647e5741a378ed6cdaa7fe124eb1fddffb4bd7db6157d::linked_table::contains<0x2::object::ID, PoolSimpleInfo>(&arg0.list, v2)) {
            abort 924369306373425236
        };
        assert!(0x1::string::length(&arg4) <= 512, 913468309285702412);
        let v3 = 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::pool::new<T0, T1>(arg2, arg3, 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::get_fee_rate(arg2, arg1), arg4, arg0.index, arg5, arg6);
        arg0.index = arg0.index + 1;
        let v4 = 0x2::object::id<0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::pool::Pool<T0, T1>>(&v3);
        let v5 = PoolSimpleInfo{
            pool_id      : v4,
            pool_key     : v2,
            coin_type_a  : v0,
            coin_type_b  : v1,
            tick_spacing : arg2,
        };
        0xf7d7d3acdd10c471cf647e5741a378ed6cdaa7fe124eb1fddffb4bd7db6157d::linked_table::push_back<0x2::object::ID, PoolSimpleInfo>(&mut arg0.list, v2, v5);
        let v6 = CreatePoolEvent{
            pool_id      : v4,
            coin_type_a  : 0x1::string::from_ascii(0x1::type_name::into_string(v0)),
            coin_type_b  : 0x1::string::from_ascii(0x1::type_name::into_string(v1)),
            tick_spacing : arg2,
        };
        0x2::event::emit<CreatePoolEvent>(v6);
        v3
    }

    public fun create_pool_with_liquidity<T0, T1>(arg0: &mut Pools, arg1: &0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg2: u32, arg3: u128, arg4: 0x1::string::String, arg5: u32, arg6: u32, arg7: 0x2::coin::Coin<T0>, arg8: 0x2::coin::Coin<T1>, arg9: u64, arg10: u64, arg11: bool, arg12: &0x2::clock::Clock, arg13: &mut 0x2::tx_context::TxContext) : (0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::position::Position, 0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>) {
        0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::checked_package_version(arg1);
        assert_creation_open_or_manager(arg0, arg1, arg13);
        assert!(!is_locked<T0>(arg0) && !is_locked<T1>(arg0), 913468309285702400);
        let v0 = is_pool_manager(arg1, 0x2::tx_context::sender(arg13));
        create_pool_with_liquidity_internal<T0, T1>(arg0, arg1, arg2, arg3, arg4, v0, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13)
    }

    public fun create_pool_with_liquidity_by_creator<T0, T1>(arg0: &mut Pools, arg1: &0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg2: &mut PoolCreatorCap, arg3: u32, arg4: u128, arg5: 0x1::string::String, arg6: u32, arg7: u32, arg8: 0x2::coin::Coin<T0>, arg9: 0x2::coin::Coin<T1>, arg10: u64, arg11: u64, arg12: bool, arg13: &0x2::clock::Clock, arg14: &mut 0x2::tx_context::TxContext) : (0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::position::Position, 0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>) {
        0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::checked_package_version(arg1);
        assert_creator_valid(arg0, arg2);
        assert!(!is_locked<T0>(arg0) && !is_locked<T1>(arg0), 913468309285702400);
        create_pool_with_liquidity_internal<T0, T1>(arg0, arg1, arg3, arg4, arg5, true, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13, arg14)
    }

    public fun create_pool_with_liquidity_by_creator_with_cap<T0, T1>(arg0: &mut Pools, arg1: &0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg2: &mut PoolCreatorCap, arg3: &mut PoolCreationCap, arg4: u32, arg5: u128, arg6: 0x1::string::String, arg7: u32, arg8: u32, arg9: 0x2::coin::Coin<T0>, arg10: 0x2::coin::Coin<T1>, arg11: u64, arg12: u64, arg13: bool, arg14: &0x2::clock::Clock, arg15: &mut 0x2::tx_context::TxContext) : (0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::position::Position, 0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>) {
        0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::checked_package_version(arg1);
        assert_creator_valid(arg0, arg2);
        assert_issuer_cap_covers_pair<T0, T1>(arg0, arg3);
        create_pool_with_liquidity_internal<T0, T1>(arg0, arg1, arg4, arg5, arg6, true, arg7, arg8, arg9, arg10, arg11, arg12, arg13, arg14, arg15)
    }

    fun create_pool_with_liquidity_internal<T0, T1>(arg0: &mut Pools, arg1: &0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg2: u32, arg3: u128, arg4: 0x1::string::String, arg5: bool, arg6: u32, arg7: u32, arg8: 0x2::coin::Coin<T0>, arg9: 0x2::coin::Coin<T1>, arg10: u64, arg11: u64, arg12: bool, arg13: &0x2::clock::Clock, arg14: &mut 0x2::tx_context::TxContext) : (0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::position::Position, 0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>) {
        let v0 = if (arg5) {
            arg4
        } else {
            0x1::string::utf8(b"")
        };
        let v1 = create_pool_internal<T0, T1>(arg0, arg1, arg2, arg3, v0, arg13, arg14);
        let v2 = 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::pool::open_position<T0, T1>(arg1, &mut v1, arg6, arg7, arg14);
        let v3 = if (arg12) {
            arg10
        } else {
            arg11
        };
        let (v4, v5) = 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::pool::add_liquidity_fix_coin<T0, T1>(arg1, &mut v1, &mut v2, 0x2::coin::into_balance<T0>(arg8), 0x2::coin::into_balance<T1>(arg9), v3, arg12, arg10, arg11, 0, arg13);
        let v6 = v5;
        let v7 = v4;
        let v8 = if (0x2::coin::value<T0>(&arg8) - 0x2::balance::value<T0>(&v7) > 0) {
            if (0x2::coin::value<T1>(&arg9) - 0x2::balance::value<T1>(&v6) > 0) {
                0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::pool::liquidity<T0, T1>(&v1) > 0
            } else {
                false
            }
        } else {
            false
        };
        assert!(v8, 913468309285702397);
        assert!(0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::pool::liquidity<T0, T1>(&v1) >= 1000, 913468309285702413);
        0x2::transfer::public_share_object<0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::pool::Pool<T0, T1>>(v1);
        (v2, 0x2::coin::from_balance<T0>(v7, arg14), 0x2::coin::from_balance<T1>(v6, arg14))
    }

    public fun create_pool_with_liquidity_with_cap<T0, T1>(arg0: &mut Pools, arg1: &0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg2: &mut PoolCreationCap, arg3: u32, arg4: u128, arg5: 0x1::string::String, arg6: u32, arg7: u32, arg8: 0x2::coin::Coin<T0>, arg9: 0x2::coin::Coin<T1>, arg10: u64, arg11: u64, arg12: bool, arg13: &0x2::clock::Clock, arg14: &mut 0x2::tx_context::TxContext) : (0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::position::Position, 0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>) {
        0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::checked_package_version(arg1);
        assert_creation_open_or_manager(arg0, arg1, arg14);
        assert_issuer_cap_covers_pair<T0, T1>(arg0, arg2);
        let v0 = is_pool_manager(arg1, 0x2::tx_context::sender(arg14));
        create_pool_with_liquidity_internal<T0, T1>(arg0, arg1, arg3, arg4, arg5, v0, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13, arg14)
    }

    public fun creator_caps_generation(arg0: &Pools) : u64 {
        arg0.creator_caps_generation
    }

    public fun destroy_pool_creation_cap(arg0: &mut Pools, arg1: &0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg2: PoolCreationCap) {
        0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::assert_package_version(arg1);
        let v0 = is_pool_creation_cap_valid(arg0, &arg2);
        if (v0 && 0x2::table::contains<0x1::type_name::TypeName, bool>(&arg0.locked_coins, arg2.coin_type)) {
            0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::checked_package_version(arg1);
        };
        let PoolCreationCap {
            id        : v1,
            coin_type : v2,
        } = arg2;
        let v3 = v1;
        0x2::object::delete(v3);
        if (!v0) {
            return
        };
        0x2::table::remove<0x1::type_name::TypeName, 0x2::object::ID>(&mut arg0.creation_caps, v2);
        if (!0x2::table::contains<0x1::type_name::TypeName, bool>(&arg0.admin_only_caps, v2)) {
            0x2::table::add<0x1::type_name::TypeName, bool>(&mut arg0.admin_only_caps, v2, true);
        };
        if (0x2::table::contains<0x1::type_name::TypeName, bool>(&arg0.locked_coins, v2)) {
            0x2::table::remove<0x1::type_name::TypeName, bool>(&mut arg0.locked_coins, v2);
            let v4 = PoolCreationLockEvent{
                coin_type : 0x1::string::from_ascii(0x1::type_name::into_string(v2)),
                locked    : false,
            };
            0x2::event::emit<PoolCreationLockEvent>(v4);
        };
        let v5 = RevokePoolCreationCapEvent{
            coin_type : 0x1::string::from_ascii(0x1::type_name::into_string(v2)),
            cap_id    : 0x2::object::uid_to_inner(&v3),
        };
        0x2::event::emit<RevokePoolCreationCapEvent>(v5);
    }

    public fun destroy_pool_creator_cap(arg0: &mut Pools, arg1: &0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg2: PoolCreatorCap) {
        0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::assert_package_version(arg1);
        let PoolCreatorCap {
            id         : v0,
            generation : _,
        } = arg2;
        let v2 = v0;
        let v3 = 0x2::object::uid_to_inner(&v2);
        0x2::object::delete(v2);
        if (0x2::table::contains<0x2::object::ID, u64>(&arg0.creator_caps, v3)) {
            0x2::table::remove<0x2::object::ID, u64>(&mut arg0.creator_caps, v3);
            let v4 = RevokePoolCreatorCapEvent{cap_id: v3};
            0x2::event::emit<RevokePoolCreatorCapEvent>(v4);
        };
    }

    public fun fetch_pools(arg0: &Pools, arg1: 0x1::option::Option<0x2::object::ID>, arg2: u64) : vector<PoolSimpleInfo> {
        let v0 = 0x1::vector::empty<PoolSimpleInfo>();
        let v1 = if (0x1::option::is_none<0x2::object::ID>(&arg1)) {
            0xf7d7d3acdd10c471cf647e5741a378ed6cdaa7fe124eb1fddffb4bd7db6157d::linked_table::head<0x2::object::ID, PoolSimpleInfo>(&arg0.list)
        } else {
            let v2 = *0x1::option::borrow<0x2::object::ID>(&arg1);
            if (!0xf7d7d3acdd10c471cf647e5741a378ed6cdaa7fe124eb1fddffb4bd7db6157d::linked_table::contains<0x2::object::ID, PoolSimpleInfo>(&arg0.list, v2)) {
                return v0
            };
            0xf7d7d3acdd10c471cf647e5741a378ed6cdaa7fe124eb1fddffb4bd7db6157d::linked_table::next<0x2::object::ID, PoolSimpleInfo>(0xf7d7d3acdd10c471cf647e5741a378ed6cdaa7fe124eb1fddffb4bd7db6157d::linked_table::borrow_node<0x2::object::ID, PoolSimpleInfo>(&arg0.list, v2))
        };
        let v3 = v1;
        let v4 = 0;
        while (0x1::option::is_some<0x2::object::ID>(&v3) && v4 < arg2) {
            let v5 = 0xf7d7d3acdd10c471cf647e5741a378ed6cdaa7fe124eb1fddffb4bd7db6157d::linked_table::borrow_node<0x2::object::ID, PoolSimpleInfo>(&arg0.list, *0x1::option::borrow<0x2::object::ID>(&v3));
            v3 = 0xf7d7d3acdd10c471cf647e5741a378ed6cdaa7fe124eb1fddffb4bd7db6157d::linked_table::next<0x2::object::ID, PoolSimpleInfo>(v5);
            0x1::vector::push_back<PoolSimpleInfo>(&mut v0, *0xf7d7d3acdd10c471cf647e5741a378ed6cdaa7fe124eb1fddffb4bd7db6157d::linked_table::borrow_value<0x2::object::ID, PoolSimpleInfo>(v5));
            v4 = v4 + 1;
        };
        v0
    }

    public fun index(arg0: &Pools) : u64 {
        arg0.index
    }

    fun init(arg0: FACTORY, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = Pools{
            id                      : 0x2::object::new(arg1),
            list                    : 0xf7d7d3acdd10c471cf647e5741a378ed6cdaa7fe124eb1fddffb4bd7db6157d::linked_table::new<0x2::object::ID, PoolSimpleInfo>(arg1),
            index                   : 0,
            denied_coins            : 0x2::table::new<0x1::type_name::TypeName, bool>(arg1),
            locked_coins            : 0x2::table::new<0x1::type_name::TypeName, bool>(arg1),
            creation_caps           : 0x2::table::new<0x1::type_name::TypeName, 0x2::object::ID>(arg1),
            admin_only_caps         : 0x2::table::new<0x1::type_name::TypeName, bool>(arg1),
            permissionless_creation : false,
            creator_caps            : 0x2::table::new<0x2::object::ID, u64>(arg1),
            creator_caps_generation : 0,
        };
        0x2::transfer::share_object<Pools>(v0);
        let v1 = InitFactoryEvent{pools_id: 0x2::object::id<Pools>(&v0)};
        0x2::event::emit<InitFactoryEvent>(v1);
        0x2::package::claim_and_keep<FACTORY>(arg0, arg1);
    }

    public fun is_coin_denied<T0>(arg0: &Pools) : bool {
        0x2::table::contains<0x1::type_name::TypeName, bool>(&arg0.denied_coins, 0x1::type_name::with_defining_ids<T0>())
    }

    public fun is_locked<T0>(arg0: &Pools) : bool {
        0x2::table::contains<0x1::type_name::TypeName, bool>(&arg0.locked_coins, 0x1::type_name::with_defining_ids<T0>())
    }

    public fun is_permissionless_creation(arg0: &Pools) : bool {
        arg0.permissionless_creation
    }

    public fun is_pool_creation_cap_admin_only<T0>(arg0: &Pools) : bool {
        0x2::table::contains<0x1::type_name::TypeName, bool>(&arg0.admin_only_caps, 0x1::type_name::with_defining_ids<T0>())
    }

    public fun is_pool_creation_cap_minted<T0>(arg0: &Pools) : bool {
        0x2::table::contains<0x1::type_name::TypeName, 0x2::object::ID>(&arg0.creation_caps, 0x1::type_name::with_defining_ids<T0>())
    }

    public fun is_pool_creation_cap_valid(arg0: &Pools, arg1: &PoolCreationCap) : bool {
        0x2::table::contains<0x1::type_name::TypeName, 0x2::object::ID>(&arg0.creation_caps, arg1.coin_type) && *0x2::table::borrow<0x1::type_name::TypeName, 0x2::object::ID>(&arg0.creation_caps, arg1.coin_type) == 0x2::object::id<PoolCreationCap>(arg1)
    }

    public fun is_pool_creator_cap_valid(arg0: &Pools, arg1: 0x2::object::ID) : bool {
        0x2::table::contains<0x2::object::ID, u64>(&arg0.creator_caps, arg1) && *0x2::table::borrow<0x2::object::ID, u64>(&arg0.creator_caps, arg1) == arg0.creator_caps_generation
    }

    fun is_pool_manager(arg0: &0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg1: address) : bool {
        0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::acl::has_role(0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::acl(arg0), arg1, 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::acl::pool_manager_role())
    }

    public fun lock_pool_creation<T0>(arg0: &mut Pools, arg1: &0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg2: &mut PoolCreationCap) {
        0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::assert_package_version(arg1);
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        assert!(arg2.coin_type == v0, 913468309285702401);
        assert_cap_valid(arg0, arg2);
        assert!(!0x2::table::contains<0x1::type_name::TypeName, bool>(&arg0.locked_coins, v0), 913468309285702405);
        0x2::table::add<0x1::type_name::TypeName, bool>(&mut arg0.locked_coins, v0, true);
        let v1 = PoolCreationLockEvent{
            coin_type : 0x1::string::from_ascii(0x1::type_name::into_string(v0)),
            locked    : true,
        };
        0x2::event::emit<PoolCreationLockEvent>(v1);
    }

    public fun mint_pool_creation_cap<T0>(arg0: &mut Pools, arg1: &0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg2: &0x2::coin::TreasuryCap<T0>, arg3: &mut 0x2::tx_context::TxContext) : PoolCreationCap {
        0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::checked_package_version(arg1);
        assert!(!0x2::table::contains<0x1::type_name::TypeName, bool>(&arg0.admin_only_caps, 0x1::type_name::with_defining_ids<T0>()), 913468309285702408);
        assert!(0x2::coin::total_supply<T0>(arg2) == 0, 913468309285702414);
        mint_pool_creation_cap_internal<T0>(arg0, false, arg3)
    }

    public fun mint_pool_creation_cap_by_admin<T0>(arg0: &mut Pools, arg1: &0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg2: &mut 0x2::tx_context::TxContext) : PoolCreationCap {
        0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::checked_package_version(arg1);
        0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::check_pool_manager_role(arg1, 0x2::tx_context::sender(arg2));
        mint_pool_creation_cap_internal<T0>(arg0, true, arg2)
    }

    fun mint_pool_creation_cap_internal<T0>(arg0: &mut Pools, arg1: bool, arg2: &mut 0x2::tx_context::TxContext) : PoolCreationCap {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        assert!(!0x2::table::contains<0x1::type_name::TypeName, 0x2::object::ID>(&arg0.creation_caps, v0), 913468309285702402);
        let v1 = PoolCreationCap{
            id        : 0x2::object::new(arg2),
            coin_type : v0,
        };
        let v2 = 0x2::object::id<PoolCreationCap>(&v1);
        0x2::table::add<0x1::type_name::TypeName, 0x2::object::ID>(&mut arg0.creation_caps, v0, v2);
        let v3 = MintPoolCreationCapEvent{
            coin_type : 0x1::string::from_ascii(0x1::type_name::into_string(v0)),
            cap_id    : v2,
            by_admin  : arg1,
        };
        0x2::event::emit<MintPoolCreationCapEvent>(v3);
        v1
    }

    public fun mint_pool_creator_cap(arg0: &mut Pools, arg1: &0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg2: &mut 0x2::tx_context::TxContext) : PoolCreatorCap {
        0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::checked_package_version(arg1);
        0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::check_pool_manager_role(arg1, 0x2::tx_context::sender(arg2));
        let v0 = arg0.creator_caps_generation;
        let v1 = PoolCreatorCap{
            id         : 0x2::object::new(arg2),
            generation : v0,
        };
        let v2 = 0x2::object::id<PoolCreatorCap>(&v1);
        0x2::table::add<0x2::object::ID, u64>(&mut arg0.creator_caps, v2, v0);
        let v3 = MintPoolCreatorCapEvent{
            cap_id     : v2,
            minted_by  : 0x2::tx_context::sender(arg2),
            generation : v0,
        };
        0x2::event::emit<MintPoolCreatorCapEvent>(v3);
        v1
    }

    public fun new_pool_key<T0, T1>(arg0: u32) : 0x2::object::ID {
        let v0 = 0x1::type_name::into_string(0x1::type_name::with_defining_ids<T0>());
        let v1 = *0x1::ascii::as_bytes(&v0);
        let v2 = *0x1::ascii::as_bytes(&v0);
        let v3 = 0x1::type_name::into_string(0x1::type_name::with_defining_ids<T1>());
        let v4 = 0x1::ascii::as_bytes(&v3);
        let v5 = 0;
        let v6 = false;
        while (v5 < 0x1::vector::length<u8>(v4)) {
            let v7 = *0x1::vector::borrow<u8>(v4, v5);
            if (!v6 && v5 < 0x1::vector::length<u8>(&v1)) {
                let v8 = *0x1::vector::borrow<u8>(&v1, v5);
                if (v8 < v7) {
                    abort 923702346234613273
                };
                if (v8 > v7) {
                    v6 = true;
                };
            };
            0x1::vector::push_back<u8>(&mut v2, v7);
            v5 = v5 + 1;
        };
        if (!v6) {
            if (0x1::vector::length<u8>(&v1) < 0x1::vector::length<u8>(v4)) {
                abort 913468309285702395
            };
        };
        0x1::vector::append<u8>(&mut v2, 0x2::bcs::to_bytes<u32>(&arg0));
        0x2::object::id_from_bytes(0x2::hash::blake2b256(&v2))
    }

    public fun pool_creation_cap_coin_type(arg0: &PoolCreationCap) : 0x1::type_name::TypeName {
        arg0.coin_type
    }

    public fun pool_exists(arg0: &Pools, arg1: 0x2::object::ID) : bool {
        0xf7d7d3acdd10c471cf647e5741a378ed6cdaa7fe124eb1fddffb4bd7db6157d::linked_table::contains<0x2::object::ID, PoolSimpleInfo>(&arg0.list, arg1)
    }

    public fun pool_id(arg0: &PoolSimpleInfo) : 0x2::object::ID {
        arg0.pool_id
    }

    public fun pool_key(arg0: &PoolSimpleInfo) : 0x2::object::ID {
        arg0.pool_key
    }

    public fun pool_simple_info(arg0: &Pools, arg1: 0x2::object::ID) : &PoolSimpleInfo {
        0xf7d7d3acdd10c471cf647e5741a378ed6cdaa7fe124eb1fddffb4bd7db6157d::linked_table::borrow<0x2::object::ID, PoolSimpleInfo>(&arg0.list, arg1)
    }

    public fun remove_denied_coin<T0>(arg0: &mut Pools, arg1: &0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg2: &0x2::tx_context::TxContext) {
        0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::checked_package_version(arg1);
        0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::check_pool_manager_role(arg1, 0x2::tx_context::sender(arg2));
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        assert!(0x2::table::contains<0x1::type_name::TypeName, bool>(&arg0.denied_coins, v0), 913468309285702399);
        0x2::table::remove<0x1::type_name::TypeName, bool>(&mut arg0.denied_coins, v0);
        let v1 = DenyCoinEvent{
            coin_type : 0x1::string::from_ascii(0x1::type_name::into_string(v0)),
            denied    : false,
        };
        0x2::event::emit<DenyCoinEvent>(v1);
    }

    public fun revoke_all_pool_creator_caps(arg0: &mut Pools, arg1: &0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg2: &0x2::tx_context::TxContext) {
        0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::assert_package_version(arg1);
        0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::check_pool_manager_role(arg1, 0x2::tx_context::sender(arg2));
        arg0.creator_caps_generation = arg0.creator_caps_generation + 1;
        let v0 = RevokeAllPoolCreatorCapsEvent{new_generation: arg0.creator_caps_generation};
        0x2::event::emit<RevokeAllPoolCreatorCapsEvent>(v0);
    }

    public fun revoke_pool_creation_cap<T0>(arg0: &mut Pools, arg1: &0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg2: &0x2::tx_context::TxContext) {
        0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::assert_package_version(arg1);
        0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::check_pool_manager_role(arg1, 0x2::tx_context::sender(arg2));
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        if (!0x2::table::contains<0x1::type_name::TypeName, 0x2::object::ID>(&arg0.creation_caps, v0)) {
            abort if (0x2::table::contains<0x1::type_name::TypeName, bool>(&arg0.admin_only_caps, v0)) {
                913468309285702407
            } else {
                913468309285702403
            }
        };
        if (!0x2::table::contains<0x1::type_name::TypeName, bool>(&arg0.admin_only_caps, v0)) {
            0x2::table::add<0x1::type_name::TypeName, bool>(&mut arg0.admin_only_caps, v0, true);
        };
        let v2 = RevokePoolCreationCapEvent{
            coin_type : 0x1::string::from_ascii(0x1::type_name::into_string(v0)),
            cap_id    : 0x2::table::remove<0x1::type_name::TypeName, 0x2::object::ID>(&mut arg0.creation_caps, v0),
        };
        0x2::event::emit<RevokePoolCreationCapEvent>(v2);
    }

    public fun revoke_pool_creator_cap(arg0: &mut Pools, arg1: &0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg2: 0x2::object::ID, arg3: &0x2::tx_context::TxContext) {
        0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::assert_package_version(arg1);
        0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::check_pool_manager_role(arg1, 0x2::tx_context::sender(arg3));
        assert!(0x2::table::contains<0x2::object::ID, u64>(&arg0.creator_caps, arg2), 913468309285702410);
        0x2::table::remove<0x2::object::ID, u64>(&mut arg0.creator_caps, arg2);
        let v0 = RevokePoolCreatorCapEvent{cap_id: arg2};
        0x2::event::emit<RevokePoolCreatorCapEvent>(v0);
    }

    public fun set_permissionless_creation(arg0: &mut Pools, arg1: &0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg2: bool, arg3: &0x2::tx_context::TxContext) {
        if (arg2) {
            0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::checked_package_version(arg1);
        } else {
            0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::assert_package_version(arg1);
        };
        0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::check_pool_manager_role(arg1, 0x2::tx_context::sender(arg3));
        assert!(arg0.permissionless_creation != arg2, 913468309285702411);
        arg0.permissionless_creation = arg2;
        let v0 = SetPermissionlessCreationEvent{enabled: arg2};
        0x2::event::emit<SetPermissionlessCreationEvent>(v0);
    }

    public fun tick_spacing(arg0: &PoolSimpleInfo) : u32 {
        arg0.tick_spacing
    }

    public fun unlock_pool_creation<T0>(arg0: &mut Pools, arg1: &0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg2: &mut PoolCreationCap) {
        0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::checked_package_version(arg1);
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        assert!(arg2.coin_type == v0, 913468309285702401);
        assert_cap_valid(arg0, arg2);
        assert!(0x2::table::contains<0x1::type_name::TypeName, bool>(&arg0.locked_coins, v0), 913468309285702406);
        0x2::table::remove<0x1::type_name::TypeName, bool>(&mut arg0.locked_coins, v0);
        let v1 = PoolCreationLockEvent{
            coin_type : 0x1::string::from_ascii(0x1::type_name::into_string(v0)),
            locked    : false,
        };
        0x2::event::emit<PoolCreationLockEvent>(v1);
    }

    // decompiled from Move bytecode v7
}

