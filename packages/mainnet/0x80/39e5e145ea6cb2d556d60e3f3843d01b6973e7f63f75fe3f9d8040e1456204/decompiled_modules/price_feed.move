module 0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed {
    struct PriceFeedCreated has copy, drop {
        feed_id: 0x2::object::ID,
        price_cap_id: 0x2::object::ID,
        max_age_secs: u64,
        max_conf_bps: u64,
        timestamp_ms: u64,
        admin: address,
    }

    struct CoinFeedRegistered has copy, drop {
        coin_type: 0x1::type_name::TypeName,
        feed_id: vector<u8>,
        decimals: u8,
        replaced: bool,
        timestamp_ms: u64,
        admin: address,
    }

    struct CoinFeedRemoved has copy, drop {
        coin_type: 0x1::type_name::TypeName,
        timestamp_ms: u64,
        admin: address,
    }

    struct PriceLimitsUpdated has copy, drop {
        max_age_secs: u64,
        max_conf_bps: u64,
        timestamp_ms: u64,
        admin: address,
    }

    struct PriceFeed has key {
        id: 0x2::object::UID,
        version: u64,
        price_cap: 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::PriceCap,
        coins: 0x2::table::Table<0x1::type_name::TypeName, CoinFeed>,
        coins_by_feed: 0x2::table::Table<vector<u8>, vector<0x1::type_name::TypeName>>,
        max_age_secs: u64,
        max_conf_bps: u64,
    }

    struct CoinFeed has copy, drop, store {
        feed_id: vector<u8>,
        decimals: u8,
    }

    fun assert_version(arg0: &PriceFeed) {
        assert!(arg0.version <= 1, 5000);
    }

    fun checked_price(arg0: &PriceFeed, arg1: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg2: &0x2::clock::Clock) : (u64, 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::i64::I64) {
        let v0 = 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::pyth::get_price_unsafe(arg1);
        let v1 = 0x2::clock::timestamp_ms(arg2) / 1000;
        let v2 = 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price::get_timestamp(&v0);
        let v3 = if (v1 > v2) {
            v1 - v2
        } else {
            0
        };
        assert!(v3 <= arg0.max_age_secs, 5006);
        let v4 = 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price::get_price(&v0);
        assert!(!0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::i64::get_is_negative(&v4), 5007);
        let v5 = 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::i64::get_magnitude_if_positive(&v4);
        assert!(v5 > 0, 5007);
        assert!((0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price::get_conf(&v0) as u128) * (10000 as u128) <= (arg0.max_conf_bps as u128) * (v5 as u128), 5008);
        (v5, 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price::get_expo(&v0))
    }

    public fun coin_decimals(arg0: &PriceFeed, arg1: 0x1::type_name::TypeName) : u8 {
        assert_version(arg0);
        assert!(0x2::table::contains<0x1::type_name::TypeName, CoinFeed>(&arg0.coins, arg1), 5001);
        0x2::table::borrow<0x1::type_name::TypeName, CoinFeed>(&arg0.coins, arg1).decimals
    }

    public fun create_price_feed(arg0: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::AdminCap, arg1: &mut 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        let v0 = PriceFeed{
            id            : 0x2::object::new(arg3),
            version       : 1,
            price_cap     : 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::create_price_cap(arg0, arg1, arg2, arg3),
            coins         : 0x2::table::new<0x1::type_name::TypeName, CoinFeed>(arg3),
            coins_by_feed : 0x2::table::new<vector<u8>, vector<0x1::type_name::TypeName>>(arg3),
            max_age_secs  : 60,
            max_conf_bps  : 50,
        };
        let v1 = PriceFeedCreated{
            feed_id      : 0x2::object::id<PriceFeed>(&v0),
            price_cap_id : 0x2::object::id<0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::PriceCap>(&v0.price_cap),
            max_age_secs : v0.max_age_secs,
            max_conf_bps : v0.max_conf_bps,
            timestamp_ms : 0x2::clock::timestamp_ms(arg2),
            admin        : 0x2::tx_context::sender(arg3),
        };
        0x2::event::emit<PriceFeedCreated>(v1);
        0x2::transfer::share_object<PriceFeed>(v0);
    }

    public fun price_from_feed(arg0: &PriceFeed, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: &mut 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::RebalancePotato, arg3: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg4: &0x2::clock::Clock) {
        assert_version(arg0);
        let v0 = 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::get_price_info_from_price_info_object(arg3);
        let v1 = 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::get_price_identifier(&v0);
        let v2 = 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_identifier::get_bytes(&v1);
        assert!(0x2::table::contains<vector<u8>, vector<0x1::type_name::TypeName>>(&arg0.coins_by_feed, v2), 5004);
        let v3 = 0x1::vector::empty<0x1::type_name::TypeName>();
        let v4 = *0x2::table::borrow<vector<u8>, vector<0x1::type_name::TypeName>>(&arg0.coins_by_feed, v2);
        0x1::vector::reverse<0x1::type_name::TypeName>(&mut v4);
        let v5 = 0;
        while (v5 < 0x1::vector::length<0x1::type_name::TypeName>(&v4)) {
            let v6 = 0x1::vector::pop_back<0x1::type_name::TypeName>(&mut v4);
            if (0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::price_needed(arg2, v6)) {
                0x1::vector::push_back<0x1::type_name::TypeName>(&mut v3, v6);
            };
            v5 = v5 + 1;
        };
        0x1::vector::destroy_empty<0x1::type_name::TypeName>(v4);
        assert!(!0x1::vector::is_empty<0x1::type_name::TypeName>(&v3), 5005);
        let (v7, v8) = checked_price(arg0, arg3, arg4);
        let v9 = v8;
        0x1::vector::reverse<0x1::type_name::TypeName>(&mut v3);
        let v10 = 0;
        while (v10 < 0x1::vector::length<0x1::type_name::TypeName>(&v3)) {
            let v11 = 0x1::vector::pop_back<0x1::type_name::TypeName>(&mut v3);
            0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::set_price(arg2, &arg0.price_cap, arg1, v11, scale(v7, &v9, 0x2::table::borrow<0x1::type_name::TypeName, CoinFeed>(&arg0.coins, v11).decimals));
            v10 = v10 + 1;
        };
        0x1::vector::destroy_empty<0x1::type_name::TypeName>(v3);
    }

    public fun read_price(arg0: &PriceFeed, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: 0x1::type_name::TypeName, arg3: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg4: &0x2::clock::Clock) : u128 {
        assert_version(arg0);
        assert!(0x2::table::contains<0x1::type_name::TypeName, CoinFeed>(&arg0.coins, arg2), 5001);
        let v0 = 0x2::table::borrow<0x1::type_name::TypeName, CoinFeed>(&arg0.coins, arg2);
        let v1 = 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::get_price_info_from_price_info_object(arg3);
        let v2 = 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::get_price_identifier(&v1);
        assert!(0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_identifier::get_bytes(&v2) == v0.feed_id, 5010);
        let (v3, v4) = checked_price(arg0, arg3, arg4);
        let v5 = v4;
        scale(v3, &v5, v0.decimals)
    }

    public fun register_coin<T0>(arg0: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::AdminCap, arg1: &mut PriceFeed, arg2: &0x2::coin_registry::Currency<T0>, arg3: vector<u8>, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        assert_version(arg1);
        assert!(0x1::vector::length<u8>(&arg3) == 32, 5002);
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        let v1 = 0x2::table::contains<0x1::type_name::TypeName, CoinFeed>(&arg1.coins, v0);
        if (v1) {
            unregister(arg1, v0);
        };
        let v2 = 0x2::coin_registry::decimals<T0>(arg2);
        let v3 = CoinFeed{
            feed_id  : arg3,
            decimals : v2,
        };
        0x2::table::add<0x1::type_name::TypeName, CoinFeed>(&mut arg1.coins, v0, v3);
        if (!0x2::table::contains<vector<u8>, vector<0x1::type_name::TypeName>>(&arg1.coins_by_feed, arg3)) {
            0x2::table::add<vector<u8>, vector<0x1::type_name::TypeName>>(&mut arg1.coins_by_feed, arg3, 0x1::vector::empty<0x1::type_name::TypeName>());
        };
        0x1::vector::push_back<0x1::type_name::TypeName>(0x2::table::borrow_mut<vector<u8>, vector<0x1::type_name::TypeName>>(&mut arg1.coins_by_feed, arg3), v0);
        let v4 = CoinFeedRegistered{
            coin_type    : v0,
            feed_id      : arg3,
            decimals     : v2,
            replaced     : v1,
            timestamp_ms : 0x2::clock::timestamp_ms(arg4),
            admin        : 0x2::tx_context::sender(arg5),
        };
        0x2::event::emit<CoinFeedRegistered>(v4);
    }

    public fun remove_coin<T0>(arg0: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::AdminCap, arg1: &mut PriceFeed, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) {
        assert_version(arg1);
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        assert!(0x2::table::contains<0x1::type_name::TypeName, CoinFeed>(&arg1.coins, v0), 5001);
        unregister(arg1, v0);
        let v1 = CoinFeedRemoved{
            coin_type    : v0,
            timestamp_ms : 0x2::clock::timestamp_ms(arg2),
            admin        : 0x2::tx_context::sender(arg3),
        };
        0x2::event::emit<CoinFeedRemoved>(v1);
    }

    fun scale(arg0: u64, arg1: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::i64::I64, arg2: u8) : u128 {
        let (v0, v1) = if (0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::i64::get_is_negative(arg1)) {
            (18, (arg2 as u64) + 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::i64::get_magnitude_if_negative(arg1))
        } else {
            (18 + 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::i64::get_magnitude_if_positive(arg1), (arg2 as u64))
        };
        let v2 = if (v0 >= v1) {
            assert!(v0 - v1 <= 38, 5009);
            (arg0 as u256) * 0x1::u256::pow(10, ((v0 - v1) as u8))
        } else {
            assert!(v1 - v0 <= 20, 5009);
            (arg0 as u256) / 0x1::u256::pow(10, ((v1 - v0) as u8))
        };
        assert!(v2 > 0 && v2 <= 340282366920938463463374607431768211455, 5009);
        (v2 as u128)
    }

    public fun set_limits(arg0: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::AdminCap, arg1: &mut PriceFeed, arg2: u64, arg3: u64, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        assert_version(arg1);
        assert!(arg2 > 0 && arg2 <= 300, 5003);
        assert!(arg3 > 0 && arg3 <= 200, 5003);
        arg1.max_age_secs = arg2;
        arg1.max_conf_bps = arg3;
        let v0 = PriceLimitsUpdated{
            max_age_secs : arg2,
            max_conf_bps : arg3,
            timestamp_ms : 0x2::clock::timestamp_ms(arg4),
            admin        : 0x2::tx_context::sender(arg5),
        };
        0x2::event::emit<PriceLimitsUpdated>(v0);
    }

    fun unregister(arg0: &mut PriceFeed, arg1: 0x1::type_name::TypeName) {
        let CoinFeed {
            feed_id  : v0,
            decimals : _,
        } = 0x2::table::remove<0x1::type_name::TypeName, CoinFeed>(&mut arg0.coins, arg1);
        let v2 = 0x2::table::borrow_mut<vector<u8>, vector<0x1::type_name::TypeName>>(&mut arg0.coins_by_feed, v0);
        let (_, v4) = 0x1::vector::index_of<0x1::type_name::TypeName>(v2, &arg1);
        0x1::vector::remove<0x1::type_name::TypeName>(v2, v4);
        if (0x1::vector::is_empty<0x1::type_name::TypeName>(v2)) {
            0x2::table::remove<vector<u8>, vector<0x1::type_name::TypeName>>(&mut arg0.coins_by_feed, v0);
        };
    }

    public fun update_version(arg0: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::AdminCap, arg1: &mut PriceFeed) {
        assert_version(arg1);
        arg1.version = 1;
    }

    // decompiled from Move bytecode v7
}

