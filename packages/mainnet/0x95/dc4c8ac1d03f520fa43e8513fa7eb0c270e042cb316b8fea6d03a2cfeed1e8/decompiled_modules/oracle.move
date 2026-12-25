module 0x1bf67608799fde65491147db8ec07fc93f3503c6266fb72c637f6fe9fd7f56bd::oracle {
    struct OracleCap has store, key {
        id: 0x2::object::UID,
    }

    struct PriceFeed has key {
        id: 0x2::object::UID,
        price_usd_micros: u64,
        peak_usd_micros: u64,
        observed_ms: u64,
        max_age_ms: u64,
    }

    struct PriceUpdated has copy, drop {
        price_usd_micros: u64,
        peak_usd_micros: u64,
        observed_ms: u64,
    }

    public fun assert_fresh(arg0: &PriceFeed, arg1: &0x2::clock::Clock) {
        assert!(arg0.price_usd_micros > 0, 1);
        let v0 = 0x2::clock::timestamp_ms(arg1);
        assert!(arg0.observed_ms <= v0, 3);
        assert!(v0 - arg0.observed_ms <= arg0.max_age_ms, 2);
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = PriceFeed{
            id               : 0x2::object::new(arg0),
            price_usd_micros : 0,
            peak_usd_micros  : 0,
            observed_ms      : 0,
            max_age_ms       : 60000,
        };
        0x2::transfer::share_object<PriceFeed>(v0);
        let v1 = OracleCap{id: 0x2::object::new(arg0)};
        0x2::transfer::transfer<OracleCap>(v1, 0x2::tx_context::sender(arg0));
    }

    public fun max_age_ms(arg0: &PriceFeed) : u64 {
        arg0.max_age_ms
    }

    public fun observed_ms(arg0: &PriceFeed) : u64 {
        arg0.observed_ms
    }

    public fun peak_usd_micros(arg0: &PriceFeed) : u64 {
        arg0.peak_usd_micros
    }

    public fun price_usd_micros(arg0: &PriceFeed) : u64 {
        arg0.price_usd_micros
    }

    public fun push_price(arg0: &OracleCap, arg1: &mut PriceFeed, arg2: u64, arg3: u64, arg4: &0x2::clock::Clock) {
        assert!(arg2 > 0, 1);
        let v0 = 0x2::clock::timestamp_ms(arg4);
        assert!(arg3 <= v0, 3);
        assert!(v0 - arg3 <= arg1.max_age_ms, 2);
        arg1.price_usd_micros = arg2;
        arg1.observed_ms = arg3;
        if (arg2 > arg1.peak_usd_micros) {
            arg1.peak_usd_micros = arg2;
        };
        let v1 = PriceUpdated{
            price_usd_micros : arg2,
            peak_usd_micros  : arg1.peak_usd_micros,
            observed_ms      : arg3,
        };
        0x2::event::emit<PriceUpdated>(v1);
    }

    public fun set_max_age(arg0: &0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::AdminCap, arg1: &mut PriceFeed, arg2: u64) {
        assert!(arg2 > 0, 4);
        arg1.max_age_ms = arg2;
    }

    // decompiled from Move bytecode v7
}

