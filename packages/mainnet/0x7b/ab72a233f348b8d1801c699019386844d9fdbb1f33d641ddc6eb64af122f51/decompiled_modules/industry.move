module 0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::industry {
    struct Released has copy, drop {
        foundry: 0x2::object::ID,
        key: u8,
        unlocks: u64,
    }

    struct Recipe has copy, drop, store {
        boom: u64,
        xp: u64,
        scrap: u64,
        alloy: u64,
        dust: u64,
    }

    struct PriceBook has store {
        recipes: vector<Recipe>,
        upgrades: vector<u64>,
    }

    struct Foundry has key {
        id: 0x2::object::UID,
        shop: 0x2::object::ID,
        boom: 0x1::type_name::TypeName,
        xp: 0x1::type_name::TypeName,
        xp_milli: u64,
        active: bool,
        recipes: vector<Recipe>,
        buildings: vector<0x2::object::ID>,
        orders: vector<0x2::object::ID>,
        vehicles: vector<0x2::object::ID>,
        fleet_limit: u64,
        model_counts: vector<u64>,
        unlocks: u64,
        latest: u8,
        emp_serial: u64,
    }

    struct Payment {
        code: u8,
        percent: u64,
    }

    struct Receipt has copy, drop {
        buyer: address,
        code: u8,
        percent: u64,
        amounts: Recipe,
    }

    public fun bank(arg0: &Foundry) : Payment {
        check(arg0);
        require_recipe(arg0, 13);
        Payment{
            code    : 13,
            percent : 0,
        }
    }

    fun bit(arg0: u8) : u64 {
        assert!(arg0 > 0 && arg0 <= 16, 27);
        1 << arg0 - 1
    }

    fun catalogue() : vector<Recipe> {
        let v0 = 0x1::vector::empty<Recipe>();
        let v1 = &mut v0;
        0x1::vector::push_back<Recipe>(v1, cost(0, 0, 0, 0, 0));
        0x1::vector::push_back<Recipe>(v1, cost(350, 50, 480, 0, 0));
        0x1::vector::push_back<Recipe>(v1, cost(1200, 200, 2400, 720, 90));
        0x1::vector::push_back<Recipe>(v1, cost(750, 50, 1200, 360, 0));
        0x1::vector::push_back<Recipe>(v1, cost(850, 350, 1200, 720, 90));
        0x1::vector::push_back<Recipe>(v1, cost(550, 50, 960, 144, 0));
        0x1::vector::push_back<Recipe>(v1, cost(500, 100, 720, 144, 0));
        0x1::vector::push_back<Recipe>(v1, cost(1400, 200, 2400, 720, 360));
        0x1::vector::push_back<Recipe>(v1, cost(1250, 250, 1920, 576, 288));
        0x1::vector::push_back<Recipe>(v1, cost(700, 100, 1440, 216, 0));
        0x1::vector::push_back<Recipe>(v1, cost(900, 100, 1200, 360, 72));
        0x1::vector::push_back<Recipe>(v1, cost(400, 0, 720, 72, 0));
        0x1::vector::push_back<Recipe>(v1, cost(450, 50, 960, 72, 0));
        0x1::vector::push_back<Recipe>(v1, cost(0, 30, 0, 72, 18));
        0x1::vector::push_back<Recipe>(v1, cost(1800, 400, 0, 1440, 720));
        0x1::vector::push_back<Recipe>(v1, cost(0, 50, 120, 36, 0));
        0x1::vector::push_back<Recipe>(v1, cost(0, 100, 240, 72, 18));
        0x1::vector::push_back<Recipe>(v1, cost(0, 175, 480, 144, 36));
        0x1::vector::push_back<Recipe>(v1, cost(0, 250, 720, 216, 108));
        0x1::vector::push_back<Recipe>(v1, cost(700, 100, 720, 144, 0));
        0x1::vector::push_back<Recipe>(v1, cost(1200, 200, 1440, 576, 72));
        0x1::vector::push_back<Recipe>(v1, cost(1000, 200, 1200, 360, 36));
        0x1::vector::push_back<Recipe>(v1, cost(1800, 400, 2400, 864, 216));
        0x1::vector::push_back<Recipe>(v1, cost(2000, 400, 2400, 1080, 360));
        0x1::vector::push_back<Recipe>(v1, cost(800, 300, 480, 288, 144));
        v0
    }

    public(friend) fun check(arg0: &Foundry) {
        assert!(arg0.active, 20);
    }

    fun collect<T0>(arg0: &0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::lootbox::Config, arg1: 0x2::coin::Coin<T0>, arg2: &mut 0x2::tx_context::TxContext) {
        if (0x2::coin::value<T0>(&arg1) == 0) {
            0x2::coin::destroy_zero<T0>(arg1);
            return
        };
        let v0 = 0x2::coin::value<T0>(&arg1) * 0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::lootbox::burn_bps(arg0) / 10000;
        if (v0 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::split<T0>(&mut arg1, v0, arg2), @0x0);
        };
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(arg1, 0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::lootbox::treasury(arg0));
    }

    public fun configure(arg0: &0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::lootbox::AdminCap, arg1: &mut Foundry, arg2: bool, arg3: u64) {
        assert!(arg3 > 0 && arg3 <= 1000000, 21);
        arg1.xp_milli = arg3;
        arg1.active = arg2;
    }

    public(friend) fun consume(arg0: Payment, arg1: u8, arg2: u64) {
        let Payment {
            code    : v0,
            percent : v1,
        } = arg0;
        assert!(v0 == payment_code(arg1) && v1 == arg2, 22);
    }

    fun cost(arg0: u64, arg1: u64, arg2: u64, arg3: u64, arg4: u64) : Recipe {
        Recipe{
            boom  : arg0,
            xp    : arg1,
            scrap : arg2,
            alloy : arg3,
            dust  : arg4,
        }
    }

    public fun fleet_limit(arg0: &0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::lootbox::AdminCap, arg1: &mut Foundry, arg2: u64) {
        assert!(arg2 <= 480 && arg2 >= 0x1::vector::length<0x2::object::ID>(&arg1.vehicles), 25);
        arg1.fleet_limit = arg2;
    }

    public fun install<T0, T1>(arg0: &0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::lootbox::AdminCap, arg1: &mut 0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::lootbox::Config, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(arg2 > 0 && arg2 <= 1000000, 21);
        assert!(0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::lootbox::price_for<T0>(arg1) > 0 && 0x1::type_name::with_original_ids<T0>() != 0x1::type_name::with_original_ids<T1>(), 24);
        let v0 = Foundry{
            id           : 0x2::object::new(arg3),
            shop         : 0x2::object::id<0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::lootbox::Config>(arg1),
            boom         : 0x1::type_name::with_original_ids<T0>(),
            xp           : 0x1::type_name::with_original_ids<T1>(),
            xp_milli     : arg2,
            active       : false,
            recipes      : catalogue(),
            buildings    : 0x1::vector::empty<0x2::object::ID>(),
            orders       : 0x1::vector::empty<0x2::object::ID>(),
            vehicles     : 0x1::vector::empty<0x2::object::ID>(),
            fleet_limit  : 0,
            model_counts : vector[0, 0, 0, 0, 0, 0],
            unlocks      : 0,
            latest       : 0,
            emp_serial   : 0,
        };
        0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::lootbox::attach_foundry(arg0, arg1, 0x2::object::id<Foundry>(&v0));
        let v1 = &mut v0;
        migrate_prices(arg0, v1);
        0x2::transfer::share_object<Foundry>(v0);
    }

    public fun migrate_prices(arg0: &0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::lootbox::AdminCap, arg1: &mut Foundry) {
        assert!(!0x2::dynamic_field::exists<vector<u8>>(&arg1.id, b"construction-v2") && arg1.recipes == catalogue(), 28);
        arg1.recipes = 0x1::vector::empty<Recipe>();
        let v0 = PriceBook{
            recipes  : arg1.recipes,
            upgrades : vector[200, 400],
        };
        0x2::dynamic_field::add<vector<u8>, PriceBook>(&mut arg1.id, b"construction-v2", v0);
    }

    public(friend) fun next_emp(arg0: &mut Foundry) : u64 {
        check(arg0);
        require_recipe(arg0, 14);
        arg0.emp_serial = arg0.emp_serial + 1;
        arg0.emp_serial
    }

    public fun pay<T0, T1>(arg0: &Foundry, arg1: &0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::lootbox::Config, arg2: &mut 0xe856eed89cd50fb342f5752c0fc5eaaf3946e3c107a172e4a469adc33a657994::mint::Mint, arg3: u8, arg4: u64, arg5: 0x2::coin::Coin<T0>, arg6: 0x2::coin::Coin<T1>, arg7: 0x2::coin::Coin<0xe856eed89cd50fb342f5752c0fc5eaaf3946e3c107a172e4a469adc33a657994::scrap::SCRAP>, arg8: 0x2::coin::Coin<0xe856eed89cd50fb342f5752c0fc5eaaf3946e3c107a172e4a469adc33a657994::alloy::ALLOY>, arg9: 0x2::coin::Coin<0xe856eed89cd50fb342f5752c0fc5eaaf3946e3c107a172e4a469adc33a657994::dust::DUST>, arg10: &mut 0x2::tx_context::TxContext) : Payment {
        check(arg0);
        require_recipe(arg0, arg3);
        assert!(0x1::type_name::with_original_ids<T1>() == arg0.xp, 24);
        let v0 = quote<T0>(arg0, arg1, arg3, arg4);
        assert!(v0 == cost(0x2::coin::value<T0>(&arg5), 0x2::coin::value<T1>(&arg6), 0x2::coin::value<0xe856eed89cd50fb342f5752c0fc5eaaf3946e3c107a172e4a469adc33a657994::scrap::SCRAP>(&arg7), 0x2::coin::value<0xe856eed89cd50fb342f5752c0fc5eaaf3946e3c107a172e4a469adc33a657994::alloy::ALLOY>(&arg8), 0x2::coin::value<0xe856eed89cd50fb342f5752c0fc5eaaf3946e3c107a172e4a469adc33a657994::dust::DUST>(&arg9)), 23);
        collect<T0>(arg1, arg5, arg10);
        collect<T1>(arg1, arg6, arg10);
        0xe856eed89cd50fb342f5752c0fc5eaaf3946e3c107a172e4a469adc33a657994::mint::burn_scrap(arg2, arg7);
        0xe856eed89cd50fb342f5752c0fc5eaaf3946e3c107a172e4a469adc33a657994::mint::burn_alloy(arg2, arg8);
        0xe856eed89cd50fb342f5752c0fc5eaaf3946e3c107a172e4a469adc33a657994::mint::burn_dust(arg2, arg9);
        let v1 = Receipt{
            buyer   : 0x2::tx_context::sender(arg10),
            code    : arg3,
            percent : arg4,
            amounts : v0,
        };
        0x2::event::emit<Receipt>(v1);
        payment(arg3, arg4)
    }

    fun payment(arg0: u8, arg1: u64) : Payment {
        Payment{
            code    : payment_code(arg0),
            percent : arg1,
        }
    }

    fun payment_code(arg0: u8) : u8 {
        if (arg0 >= 1 && arg0 <= 12) {
            arg0 | 128
        } else {
            arg0
        }
    }

    fun portion(arg0: u64, arg1: u64, arg2: u64, arg3: u64) : u64 {
        ((((arg0 as u128) * (arg1 as u128) * (arg2 as u128) * (arg3 as u128) + 219999) / 220000) as u64)
    }

    public fun quote<T0>(arg0: &Foundry, arg1: &0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::lootbox::Config, arg2: u8, arg3: u64) : Recipe {
        assert!(0x2::object::id<0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::lootbox::Config>(arg1) == arg0.shop && 0x1::type_name::with_original_ids<T0>() == arg0.boom, 24);
        let v0 = 0x2::dynamic_field::borrow<vector<u8>, PriceBook>(&arg0.id, b"construction-v2");
        let v1 = if (arg2 > 0) {
            if ((arg2 as u64) < 0x1::vector::length<Recipe>(&v0.recipes)) {
                arg3 <= 1500
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 22);
        let v2 = 0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::lootbox::price_for<T0>(arg1);
        assert!(v2 > 0, 21);
        let v3 = 0x1::vector::borrow<Recipe>(&v0.recipes, (arg2 as u64));
        cost(portion(v2, v3.boom, arg3, 1), portion(v2, v3.xp, arg3, arg0.xp_milli), v3.scrap * 10 * arg3, v3.alloy * 10 * arg3, v3.dust * 10 * arg3)
    }

    public(friend) fun register_building(arg0: &mut Foundry, arg1: 0x2::object::ID, arg2: u8) : u64 {
        check(arg0);
        require_recipe(arg0, arg2);
        assert!(0x1::vector::length<0x2::object::ID>(&arg0.buildings) < 2400, 25);
        0x1::vector::push_back<0x2::object::ID>(&mut arg0.buildings, arg1);
        0x1::vector::length<0x2::object::ID>(&arg0.buildings)
    }

    public(friend) fun register_orders(arg0: &mut Foundry, arg1: 0x2::object::ID, arg2: 0x2::object::ID) {
        check(arg0);
        require_release(arg0, 5);
        assert!(0x1::vector::length<0x2::object::ID>(&arg0.orders) < 1000, 25);
        0x2::dynamic_field::add<0x2::object::ID, 0x2::object::ID>(&mut arg0.id, arg1, arg2);
        0x1::vector::push_back<0x2::object::ID>(&mut arg0.orders, arg2);
    }

    public(friend) fun register_vehicle(arg0: &mut Foundry, arg1: 0x2::object::ID, arg2: u8) : u64 {
        check(arg0);
        require_recipe(arg0, 18 + arg2);
        let v0 = ((arg2 - 1) as u64);
        assert!(*0x1::vector::borrow<u64>(&arg0.model_counts, v0) < (arg0.fleet_limit + 5) / 6, 25);
        let v1 = 0x1::vector::borrow_mut<u64>(&mut arg0.model_counts, v0);
        *v1 = *v1 + 1;
        assert!(0x1::vector::length<0x2::object::ID>(&arg0.vehicles) < arg0.fleet_limit, 25);
        0x1::vector::push_back<0x2::object::ID>(&mut arg0.vehicles, arg1);
        0x1::vector::length<0x2::object::ID>(&arg0.vehicles)
    }

    public(friend) fun require_recipe(arg0: &Foundry, arg1: u8) {
        let v0 = x"00060b060907060808070a06070102090909090b0c0e0d0f10";
        assert!(arg1 > 0 && (arg1 as u64) < 0x1::vector::length<u8>(&v0), 22);
        require_release(arg0, *0x1::vector::borrow<u8>(&v0, (arg1 as u64)));
    }

    public(friend) fun require_release(arg0: &Foundry, arg1: u8) {
        assert!(arg0.unlocks & bit(arg1) != 0, 26);
    }

    public fun unlock(arg0: &0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::lootbox::AdminCap, arg1: &mut Foundry, arg2: u8) {
        check(arg1);
        let v0 = bit(arg2);
        assert!(arg1.unlocks & v0 == 0, 27);
        if (arg2 == 2) {
            require_release(arg1, 1);
        };
        if (arg2 >= 4 && arg2 <= 6) {
            require_release(arg1, arg2 - 1);
        };
        if (arg2 >= 7 && arg2 <= 11) {
            require_release(arg1, 6);
        };
        if (arg2 == 9) {
            require_release(arg1, 8);
            require_release(arg1, 2);
        };
        if (arg2 >= 11) {
            assert!(0x1::vector::length<0x2::object::ID>(&arg1.vehicles) < arg1.fleet_limit, 25);
        };
        if (arg2 >= 12 && arg2 <= 14) {
            require_release(arg1, 11);
        };
        if (arg2 == 13) {
            require_release(arg1, 8);
        };
        if (arg2 >= 15) {
            require_release(arg1, 14);
        };
        arg1.unlocks = arg1.unlocks | v0;
        arg1.latest = arg2;
        let v1 = Released{
            foundry : 0x2::object::id<Foundry>(arg1),
            key     : arg2,
            unlocks : arg1.unlocks,
        };
        0x2::event::emit<Released>(v1);
    }

    public(friend) fun upgrade_percent(arg0: u8) : u64 {
        let v0 = vector[200, 400];
        *0x1::vector::borrow<u64>(&v0, (arg0 as u64) - 1)
    }

    // decompiled from Move bytecode v7
}

