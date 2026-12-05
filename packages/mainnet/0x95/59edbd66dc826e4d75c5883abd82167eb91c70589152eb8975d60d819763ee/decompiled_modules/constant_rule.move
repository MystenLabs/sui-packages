module 0x9559edbd66dc826e4d75c5883abd82167eb91c70589152eb8975d60d819763ee::constant_rule {
    struct ConstantRule has drop {
        dummy_field: bool,
    }

    struct Config has key {
        id: 0x2::object::UID,
        prices: 0x2::vec_map::VecMap<0x1::string::String, 0x308cded3c07953f1c721a20532d4397d04dbb26fdcf767b9f02412c7e57ea3a::float::Float>,
    }

    struct ConstantPriceSet has copy, drop {
        symbol: 0x1::string::String,
        scaled_price: 0x1::option::Option<u128>,
    }

    public fun feed(arg0: &mut 0x66c0b8094b22052c05463081472cc11f6b422ab2d96ddabebafd6d508c64d836::collector::PriceCollector, arg1: &Config) {
        let v0 = 0x66c0b8094b22052c05463081472cc11f6b422ab2d96ddabebafd6d508c64d836::collector::symbol(arg0);
        let v1 = if (0x2::vec_map::contains<0x1::string::String, 0x308cded3c07953f1c721a20532d4397d04dbb26fdcf767b9f02412c7e57ea3a::float::Float>(&arg1.prices, &v0)) {
            0x1::option::some<0x308cded3c07953f1c721a20532d4397d04dbb26fdcf767b9f02412c7e57ea3a::float::Float>(*0x2::vec_map::get<0x1::string::String, 0x308cded3c07953f1c721a20532d4397d04dbb26fdcf767b9f02412c7e57ea3a::float::Float>(&arg1.prices, &v0))
        } else {
            0x1::option::none<0x308cded3c07953f1c721a20532d4397d04dbb26fdcf767b9f02412c7e57ea3a::float::Float>()
        };
        let v2 = ConstantRule{dummy_field: false};
        0x66c0b8094b22052c05463081472cc11f6b422ab2d96ddabebafd6d508c64d836::collector::collect<ConstantRule>(arg0, v2, v1);
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = Config{
            id     : 0x2::object::new(arg0),
            prices : 0x2::vec_map::empty<0x1::string::String, 0x308cded3c07953f1c721a20532d4397d04dbb26fdcf767b9f02412c7e57ea3a::float::Float>(),
        };
        0x2::transfer::share_object<Config>(v0);
    }

    public fun set_constant_price(arg0: &mut Config, arg1: &0x66c0b8094b22052c05463081472cc11f6b422ab2d96ddabebafd6d508c64d836::oracle::ListingCap, arg2: 0x1::string::String, arg3: 0x1::option::Option<u128>) {
        let v0 = &mut arg0.prices;
        if (0x1::option::is_none<u128>(&arg3)) {
            if (0x2::vec_map::contains<0x1::string::String, 0x308cded3c07953f1c721a20532d4397d04dbb26fdcf767b9f02412c7e57ea3a::float::Float>(v0, &arg2)) {
                let (_, _) = 0x2::vec_map::remove<0x1::string::String, 0x308cded3c07953f1c721a20532d4397d04dbb26fdcf767b9f02412c7e57ea3a::float::Float>(v0, &arg2);
            };
        } else if (0x2::vec_map::contains<0x1::string::String, 0x308cded3c07953f1c721a20532d4397d04dbb26fdcf767b9f02412c7e57ea3a::float::Float>(v0, &arg2)) {
            *0x2::vec_map::get_mut<0x1::string::String, 0x308cded3c07953f1c721a20532d4397d04dbb26fdcf767b9f02412c7e57ea3a::float::Float>(v0, &arg2) = 0x308cded3c07953f1c721a20532d4397d04dbb26fdcf767b9f02412c7e57ea3a::float::from_scaled_val(*0x1::option::borrow<u128>(&arg3));
        } else {
            0x2::vec_map::insert<0x1::string::String, 0x308cded3c07953f1c721a20532d4397d04dbb26fdcf767b9f02412c7e57ea3a::float::Float>(v0, arg2, 0x308cded3c07953f1c721a20532d4397d04dbb26fdcf767b9f02412c7e57ea3a::float::from_scaled_val(*0x1::option::borrow<u128>(&arg3)));
        };
        let v3 = ConstantPriceSet{
            symbol       : arg2,
            scaled_price : arg3,
        };
        0x2::event::emit<ConstantPriceSet>(v3);
    }

    // decompiled from Move bytecode v7
}

