module 0x7f1f6740fce7fc9f12a9e6b80bb10b48a8d85803df0f0737fb834a653b2f3a28::pyth_lazer_rule {
    struct PythLazerRule has drop {
        dummy_field: bool,
    }

    struct Config has key {
        id: 0x2::object::UID,
        feed_id_map: 0x2::vec_map::VecMap<0x1::type_name::TypeName, u32>,
        tolerance_ms_map: 0x2::vec_map::VecMap<0x1::type_name::TypeName, u64>,
        max_confidence_bps_map: 0x2::vec_map::VecMap<0x1::type_name::TypeName, u64>,
        default_max_confidence_bps: u64,
        require_confidence_map: 0x2::vec_map::VecMap<0x1::type_name::TypeName, bool>,
        require_feed_timestamp_map: 0x2::vec_map::VecMap<0x1::type_name::TypeName, bool>,
    }

    struct FeedIdUpdated has copy, drop {
        coin_type: 0x1::ascii::String,
        feed_id: 0x1::option::Option<u32>,
    }

    struct ToleranceUpdated has copy, drop {
        coin_type: 0x1::ascii::String,
        tolerance_ms: u64,
    }

    struct MaxConfidenceUpdated has copy, drop {
        coin_type: 0x1::ascii::String,
        max_confidence_bps: 0x1::option::Option<u64>,
        default_max_confidence_bps: u64,
    }

    struct DefaultMaxConfidenceUpdated has copy, drop {
        max_confidence_bps: u64,
    }

    struct RequireConfidenceUpdated has copy, drop {
        coin_type: 0x1::ascii::String,
        require_confidence: bool,
    }

    struct RequireFeedTimestampUpdated has copy, drop {
        coin_type: 0x1::ascii::String,
        require_feed_timestamp: bool,
    }

    public fun feed<T0>(arg0: &mut 0xf2ab9aa60c5e879675351a1a89f47131de9dea7cc927327dd0e7282e295c7f5e::collector::PriceCollector<T0>, arg1: &Config, arg2: &0x2::clock::Clock, arg3: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::update_v2::Update) {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        if (!0x2::vec_map::contains<0x1::type_name::TypeName, u32>(&arg1.feed_id_map, &v0)) {
            err_unsupported_coin_type();
        };
        let v1 = find_feed(arg3, *0x2::vec_map::get<0x1::type_name::TypeName, u32>(&arg1.feed_id_map, &v0));
        let v2 = if (0x1::option::is_none<0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::feed::Feed>(&v1)) {
            0x1::option::none<0x665188033384920a5bb5dcfb2ef21f54b4568d08b431718b97e02e5c184b92cc::float::Float>()
        } else {
            let v3 = 0x1::option::destroy_some<0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::feed::Feed>(v1);
            let v4 = 0x2::vec_map::try_get<0x1::type_name::TypeName, u64>(&arg1.tolerance_ms_map, &v0);
            let v5 = if (0x1::option::is_some<u64>(&v4)) {
                0x1::option::destroy_some<u64>(v4)
            } else {
                0x1::option::destroy_none<u64>(v4);
                30000
            };
            let v6 = 0x2::clock::timestamp_ms(arg2);
            if (is_fresh(v6, 0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::update_v2::timestamp(arg3), v5) && feed_timestamp_gate_passes(flatten_u64(0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::feed::feed_update_timestamp(&v3)), requires_feed_timestamp(arg1, &v0), v6, v5)) {
                price_or_abstain(arg1, &v3, &v0)
            } else {
                0x1::option::none<0x665188033384920a5bb5dcfb2ef21f54b4568d08b431718b97e02e5c184b92cc::float::Float>()
            }
        };
        let v7 = PythLazerRule{dummy_field: false};
        0xf2ab9aa60c5e879675351a1a89f47131de9dea7cc927327dd0e7282e295c7f5e::collector::collect<T0, PythLazerRule>(arg0, v7, v2);
    }

    public fun feed_id<T0>(arg0: &Config) : 0x1::option::Option<u32> {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        0x2::vec_map::try_get<0x1::type_name::TypeName, u32>(&arg0.feed_id_map, &v0)
    }

    fun assert_valid_max_confidence_bps(arg0: u64) {
        if (arg0 == 0 || arg0 > 10000) {
            err_invalid_max_confidence();
        };
    }

    fun confidence_gate_passes(arg0: u64, arg1: 0x1::option::Option<u64>, arg2: u64, arg3: bool) : bool {
        0x1::option::is_none<u64>(&arg1) && !arg3 || confidence_ok(arg0, 0x1::option::destroy_some<u64>(arg1), arg2)
    }

    fun confidence_ok(arg0: u64, arg1: u64, arg2: u64) : bool {
        0x665188033384920a5bb5dcfb2ef21f54b4568d08b431718b97e02e5c184b92cc::float::lte(0x665188033384920a5bb5dcfb2ef21f54b4568d08b431718b97e02e5c184b92cc::float::from_fraction(arg1, arg0), 0x665188033384920a5bb5dcfb2ef21f54b4568d08b431718b97e02e5c184b92cc::float::from_bps(arg2))
    }

    public fun default_max_confidence_bps(arg0: &Config) : u64 {
        arg0.default_max_confidence_bps
    }

    fun err_invalid_max_confidence() {
        abort 2
    }

    fun err_invalid_tolerance() {
        abort 1
    }

    fun err_unsupported_coin_type() {
        abort 0
    }

    fun feed_timestamp_gate_passes(arg0: 0x1::option::Option<u64>, arg1: bool, arg2: u64, arg3: u64) : bool {
        0x1::option::is_none<u64>(&arg0) && !arg1 || is_fresh(arg2, 0x1::option::destroy_some<u64>(arg0), arg3)
    }

    fun find_feed(arg0: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::update_v2::Update, arg1: u32) : 0x1::option::Option<0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::feed::Feed> {
        let v0 = 0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::update_v2::feeds_ref(arg0);
        let v1 = 0;
        let v2;
        while (v1 < 0x1::vector::length<0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::feed::Feed>(v0)) {
            if (0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::feed::feed_id(0x1::vector::borrow<0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::feed::Feed>(v0, v1)) == arg1) {
                v2 = 0x1::option::some<u64>(v1);
                /* label 4 */
                return if (0x1::option::is_some<u64>(&v2)) {
                    0x1::option::some<0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::feed::Feed>(*0x1::vector::borrow<0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::feed::Feed>(v0, 0x1::option::destroy_some<u64>(v2)))
                } else {
                    0x1::option::destroy_none<u64>(v2);
                    0x1::option::none<0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::feed::Feed>()
                }
            };
            v1 = v1 + 1;
        };
        v2 = 0x1::option::none<u64>();
        /* goto 4 */
    }

    fun flatten_i64_positive(arg0: 0x1::option::Option<0x1::option::Option<0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::i64::I64>>) : 0x1::option::Option<u64> {
        if (0x1::option::is_none<0x1::option::Option<0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::i64::I64>>(&arg0)) {
            return 0x1::option::none<u64>()
        };
        let v0 = 0x1::option::destroy_some<0x1::option::Option<0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::i64::I64>>(arg0);
        if (0x1::option::is_none<0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::i64::I64>(&v0)) {
            return 0x1::option::none<u64>()
        };
        let v1 = 0x1::option::destroy_some<0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::i64::I64>(v0);
        if (0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::i64::get_is_negative(&v1)) {
            return 0x1::option::none<u64>()
        };
        let v2 = 0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::i64::get_magnitude_if_positive(&v1);
        if (v2 == 0) {
            return 0x1::option::none<u64>()
        };
        0x1::option::some<u64>(v2)
    }

    fun flatten_u64(arg0: 0x1::option::Option<0x1::option::Option<u64>>) : 0x1::option::Option<u64> {
        if (0x1::option::is_none<0x1::option::Option<u64>>(&arg0)) {
            return 0x1::option::none<u64>()
        };
        0x1::option::destroy_some<0x1::option::Option<u64>>(arg0)
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = Config{
            id                         : 0x2::object::new(arg0),
            feed_id_map                : 0x2::vec_map::empty<0x1::type_name::TypeName, u32>(),
            tolerance_ms_map           : 0x2::vec_map::empty<0x1::type_name::TypeName, u64>(),
            max_confidence_bps_map     : 0x2::vec_map::empty<0x1::type_name::TypeName, u64>(),
            default_max_confidence_bps : 10000,
            require_confidence_map     : 0x2::vec_map::empty<0x1::type_name::TypeName, bool>(),
            require_feed_timestamp_map : 0x2::vec_map::empty<0x1::type_name::TypeName, bool>(),
        };
        0x2::transfer::share_object<Config>(v0);
    }

    fun is_fresh(arg0: u64, arg1: u64, arg2: u64) : bool {
        0x1::u64::diff(arg0, arg1 / 1000) <= arg2
    }

    public fun max_confidence_bps<T0>(arg0: &Config) : u64 {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        resolve_max_confidence_bps(arg0, &v0)
    }

    fun price_or_abstain(arg0: &Config, arg1: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::feed::Feed, arg2: &0x1::type_name::TypeName) : 0x1::option::Option<0x665188033384920a5bb5dcfb2ef21f54b4568d08b431718b97e02e5c184b92cc::float::Float> {
        to_float(0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::feed::price(arg1), 0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::feed::confidence(arg1), 0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::feed::exponent(arg1), resolve_max_confidence_bps(arg0, arg2), requires_confidence(arg0, arg2))
    }

    public fun remove_feed_id<T0>(arg0: &mut Config, arg1: &0xf2ab9aa60c5e879675351a1a89f47131de9dea7cc927327dd0e7282e295c7f5e::listing::ListingCap) {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        let v1 = &mut arg0.feed_id_map;
        if (0x2::vec_map::contains<0x1::type_name::TypeName, u32>(v1, &v0)) {
            let (_, _) = 0x2::vec_map::remove<0x1::type_name::TypeName, u32>(v1, &v0);
            let v4 = FeedIdUpdated{
                coin_type : 0x1::type_name::into_string(v0),
                feed_id   : 0x1::option::none<u32>(),
            };
            0x2::event::emit<FeedIdUpdated>(v4);
        };
    }

    public fun remove_max_confidence_bps<T0>(arg0: &mut Config, arg1: &0xf2ab9aa60c5e879675351a1a89f47131de9dea7cc927327dd0e7282e295c7f5e::listing::ListingCap) {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        let v1 = &mut arg0.max_confidence_bps_map;
        if (0x2::vec_map::contains<0x1::type_name::TypeName, u64>(v1, &v0)) {
            let (_, _) = 0x2::vec_map::remove<0x1::type_name::TypeName, u64>(v1, &v0);
            let v4 = MaxConfidenceUpdated{
                coin_type                  : 0x1::type_name::into_string(v0),
                max_confidence_bps         : 0x1::option::none<u64>(),
                default_max_confidence_bps : arg0.default_max_confidence_bps,
            };
            0x2::event::emit<MaxConfidenceUpdated>(v4);
        };
    }

    public fun require_confidence<T0>(arg0: &Config) : bool {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        requires_confidence(arg0, &v0)
    }

    public fun require_feed_timestamp<T0>(arg0: &Config) : bool {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        requires_feed_timestamp(arg0, &v0)
    }

    fun requires_confidence(arg0: &Config, arg1: &0x1::type_name::TypeName) : bool {
        let v0 = 0x2::vec_map::try_get<0x1::type_name::TypeName, bool>(&arg0.require_confidence_map, arg1);
        if (0x1::option::is_some<bool>(&v0)) {
            0x1::option::destroy_some<bool>(v0)
        } else {
            0x1::option::destroy_none<bool>(v0);
            true
        }
    }

    fun requires_feed_timestamp(arg0: &Config, arg1: &0x1::type_name::TypeName) : bool {
        let v0 = 0x2::vec_map::try_get<0x1::type_name::TypeName, bool>(&arg0.require_feed_timestamp_map, arg1);
        if (0x1::option::is_some<bool>(&v0)) {
            0x1::option::destroy_some<bool>(v0)
        } else {
            0x1::option::destroy_none<bool>(v0);
            true
        }
    }

    fun resolve_max_confidence_bps(arg0: &Config, arg1: &0x1::type_name::TypeName) : u64 {
        let v0 = 0x2::vec_map::try_get<0x1::type_name::TypeName, u64>(&arg0.max_confidence_bps_map, arg1);
        if (0x1::option::is_some<u64>(&v0)) {
            0x1::option::destroy_some<u64>(v0)
        } else {
            0x1::option::destroy_none<u64>(v0);
            arg0.default_max_confidence_bps
        }
    }

    public fun set_default_max_confidence_bps(arg0: &mut Config, arg1: &0xf2ab9aa60c5e879675351a1a89f47131de9dea7cc927327dd0e7282e295c7f5e::listing::ListingCap, arg2: u64) {
        assert_valid_max_confidence_bps(arg2);
        arg0.default_max_confidence_bps = arg2;
        let v0 = DefaultMaxConfidenceUpdated{max_confidence_bps: arg2};
        0x2::event::emit<DefaultMaxConfidenceUpdated>(v0);
    }

    public fun set_feed_id<T0>(arg0: &mut Config, arg1: &0xf2ab9aa60c5e879675351a1a89f47131de9dea7cc927327dd0e7282e295c7f5e::listing::ListingCap, arg2: u32) {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        let v1 = &mut arg0.feed_id_map;
        if (0x2::vec_map::contains<0x1::type_name::TypeName, u32>(v1, &v0)) {
            *0x2::vec_map::get_mut<0x1::type_name::TypeName, u32>(v1, &v0) = arg2;
        } else {
            0x2::vec_map::insert<0x1::type_name::TypeName, u32>(v1, v0, arg2);
        };
        let v2 = FeedIdUpdated{
            coin_type : 0x1::type_name::into_string(v0),
            feed_id   : 0x1::option::some<u32>(arg2),
        };
        0x2::event::emit<FeedIdUpdated>(v2);
    }

    public fun set_max_confidence_bps<T0>(arg0: &mut Config, arg1: &0xf2ab9aa60c5e879675351a1a89f47131de9dea7cc927327dd0e7282e295c7f5e::listing::ListingCap, arg2: u64) {
        assert_valid_max_confidence_bps(arg2);
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        let v1 = &mut arg0.max_confidence_bps_map;
        if (0x2::vec_map::contains<0x1::type_name::TypeName, u64>(v1, &v0)) {
            *0x2::vec_map::get_mut<0x1::type_name::TypeName, u64>(v1, &v0) = arg2;
        } else {
            0x2::vec_map::insert<0x1::type_name::TypeName, u64>(v1, v0, arg2);
        };
        let v2 = MaxConfidenceUpdated{
            coin_type                  : 0x1::type_name::into_string(v0),
            max_confidence_bps         : 0x1::option::some<u64>(arg2),
            default_max_confidence_bps : arg0.default_max_confidence_bps,
        };
        0x2::event::emit<MaxConfidenceUpdated>(v2);
    }

    public fun set_require_confidence<T0>(arg0: &mut Config, arg1: &0xf2ab9aa60c5e879675351a1a89f47131de9dea7cc927327dd0e7282e295c7f5e::listing::ListingCap, arg2: bool) {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        let v1 = &mut arg0.require_confidence_map;
        if (0x2::vec_map::contains<0x1::type_name::TypeName, bool>(v1, &v0)) {
            *0x2::vec_map::get_mut<0x1::type_name::TypeName, bool>(v1, &v0) = arg2;
        } else {
            0x2::vec_map::insert<0x1::type_name::TypeName, bool>(v1, v0, arg2);
        };
        let v2 = RequireConfidenceUpdated{
            coin_type          : 0x1::type_name::into_string(v0),
            require_confidence : arg2,
        };
        0x2::event::emit<RequireConfidenceUpdated>(v2);
    }

    public fun set_require_feed_timestamp<T0>(arg0: &mut Config, arg1: &0xf2ab9aa60c5e879675351a1a89f47131de9dea7cc927327dd0e7282e295c7f5e::listing::ListingCap, arg2: bool) {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        let v1 = &mut arg0.require_feed_timestamp_map;
        if (0x2::vec_map::contains<0x1::type_name::TypeName, bool>(v1, &v0)) {
            *0x2::vec_map::get_mut<0x1::type_name::TypeName, bool>(v1, &v0) = arg2;
        } else {
            0x2::vec_map::insert<0x1::type_name::TypeName, bool>(v1, v0, arg2);
        };
        let v2 = RequireFeedTimestampUpdated{
            coin_type              : 0x1::type_name::into_string(v0),
            require_feed_timestamp : arg2,
        };
        0x2::event::emit<RequireFeedTimestampUpdated>(v2);
    }

    public fun set_tolerance_ms<T0>(arg0: &mut Config, arg1: &0xf2ab9aa60c5e879675351a1a89f47131de9dea7cc927327dd0e7282e295c7f5e::listing::ListingCap, arg2: u64) {
        if (arg2 == 0) {
            err_invalid_tolerance();
        };
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        let v1 = &mut arg0.tolerance_ms_map;
        if (0x2::vec_map::contains<0x1::type_name::TypeName, u64>(v1, &v0)) {
            *0x2::vec_map::get_mut<0x1::type_name::TypeName, u64>(v1, &v0) = arg2;
        } else {
            0x2::vec_map::insert<0x1::type_name::TypeName, u64>(v1, v0, arg2);
        };
        let v2 = ToleranceUpdated{
            coin_type    : 0x1::type_name::into_string(v0),
            tolerance_ms : arg2,
        };
        0x2::event::emit<ToleranceUpdated>(v2);
    }

    fun to_float(arg0: 0x1::option::Option<0x1::option::Option<0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::i64::I64>>, arg1: 0x1::option::Option<0x1::option::Option<0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::i64::I64>>, arg2: 0x1::option::Option<0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::i16::I16>, arg3: u64, arg4: bool) : 0x1::option::Option<0x665188033384920a5bb5dcfb2ef21f54b4568d08b431718b97e02e5c184b92cc::float::Float> {
        let v0 = flatten_i64_positive(arg0);
        if (0x1::option::is_none<u64>(&v0)) {
            return 0x1::option::none<0x665188033384920a5bb5dcfb2ef21f54b4568d08b431718b97e02e5c184b92cc::float::Float>()
        };
        let v1 = 0x1::option::destroy_some<u64>(v0);
        if (!confidence_gate_passes(v1, flatten_i64_positive(arg1), arg3, arg4)) {
            return 0x1::option::none<0x665188033384920a5bb5dcfb2ef21f54b4568d08b431718b97e02e5c184b92cc::float::Float>()
        };
        if (0x1::option::is_none<0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::i16::I16>(&arg2)) {
            return 0x1::option::none<0x665188033384920a5bb5dcfb2ef21f54b4568d08b431718b97e02e5c184b92cc::float::Float>()
        };
        let v2 = 0x1::option::destroy_some<0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::i16::I16>(arg2);
        if (!0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::i16::get_is_negative(&v2)) {
            return 0x1::option::none<0x665188033384920a5bb5dcfb2ef21f54b4568d08b431718b97e02e5c184b92cc::float::Float>()
        };
        let v3 = (0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::i16::get_magnitude_if_negative(&v2) as u64);
        if (v3 > 18) {
            return 0x1::option::none<0x665188033384920a5bb5dcfb2ef21f54b4568d08b431718b97e02e5c184b92cc::float::Float>()
        };
        let v4 = 0x665188033384920a5bb5dcfb2ef21f54b4568d08b431718b97e02e5c184b92cc::float::from_fraction(v1, 0x1::u64::pow(10, (v3 as u8)));
        if (0x665188033384920a5bb5dcfb2ef21f54b4568d08b431718b97e02e5c184b92cc::float::to_scaled_val(v4) == 0) {
            return 0x1::option::none<0x665188033384920a5bb5dcfb2ef21f54b4568d08b431718b97e02e5c184b92cc::float::Float>()
        };
        0x1::option::some<0x665188033384920a5bb5dcfb2ef21f54b4568d08b431718b97e02e5c184b92cc::float::Float>(v4)
    }

    public fun tolerance_ms<T0>(arg0: &Config) : u64 {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        let v1 = 0x2::vec_map::try_get<0x1::type_name::TypeName, u64>(&arg0.tolerance_ms_map, &v0);
        if (0x1::option::is_some<u64>(&v1)) {
            0x1::option::destroy_some<u64>(v1)
        } else {
            0x1::option::destroy_none<u64>(v1);
            30000
        }
    }

    // decompiled from Move bytecode v7
}

