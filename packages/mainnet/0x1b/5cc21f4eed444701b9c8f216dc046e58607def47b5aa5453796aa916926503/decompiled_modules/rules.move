module 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::rules {
    struct Rules has key {
        id: 0x2::object::UID,
        version: u32,
        weapons: vector<Item>,
        armor: vector<Item>,
        utilities: vector<Item>,
        tiers: vector<Tier>,
        sizes: vector<Size>,
        placement_games: u8,
        placement_tier: u8,
        reveal_limit_ms: u64,
        reset_cooldown_ms: u64,
    }

    struct Item has copy, drop, store {
        price: u16,
        min_tier: u8,
    }

    struct Tier has copy, drop, store {
        min_rating: u64,
        budgets: vector<u16>,
    }

    struct Size has copy, drop, store {
        units: u8,
        queue: 0x2::object::ID,
        level: 0x1::option::Option<0x2::object::ID>,
    }

    struct RulesCap has store, key {
        id: 0x2::object::UID,
    }

    public(friend) fun new(arg0: vector<Size>, arg1: &mut 0x2::tx_context::TxContext) : (Rules, RulesCap) {
        let v0 = 0x1::vector::empty<Item>();
        let v1 = &mut v0;
        0x1::vector::push_back<Item>(v1, item(20, 0));
        0x1::vector::push_back<Item>(v1, item(40, 1));
        0x1::vector::push_back<Item>(v1, item(60, 2));
        let v2 = 0x1::vector::empty<Item>();
        let v3 = &mut v2;
        0x1::vector::push_back<Item>(v3, item(10, 0));
        0x1::vector::push_back<Item>(v3, item(25, 0));
        0x1::vector::push_back<Item>(v3, item(45, 2));
        let v4 = 0x1::vector::empty<Item>();
        let v5 = &mut v4;
        0x1::vector::push_back<Item>(v5, item(10, 0));
        0x1::vector::push_back<Item>(v5, item(10, 0));
        0x1::vector::push_back<Item>(v5, item(10, 0));
        let v6 = Tier{
            min_rating : 0,
            budgets    : vector[125, 165],
        };
        let v7 = Tier{
            min_rating : 1400,
            budgets    : vector[150, 200],
        };
        let v8 = Tier{
            min_rating : 1650,
            budgets    : vector[190, 255],
        };
        let v9 = Tier{
            min_rating : 1900,
            budgets    : vector[240, 320],
        };
        let v10 = 0x1::vector::empty<Tier>();
        let v11 = &mut v10;
        0x1::vector::push_back<Tier>(v11, v6);
        0x1::vector::push_back<Tier>(v11, v7);
        0x1::vector::push_back<Tier>(v11, v8);
        0x1::vector::push_back<Tier>(v11, v9);
        let v12 = Rules{
            id                : 0x2::object::new(arg1),
            version           : 1,
            weapons           : v0,
            armor             : v2,
            utilities         : v4,
            tiers             : v10,
            sizes             : arg0,
            placement_games   : 5,
            placement_tier    : 1,
            reveal_limit_ms   : 60000,
            reset_cooldown_ms : 604800000,
        };
        let v13 = RulesCap{id: 0x2::object::new(arg1)};
        (v12, v13)
    }

    public fun budget(arg0: &Rules, arg1: u8, arg2: u8) : u64 {
        (*0x1::vector::borrow<u16>(&0x1::vector::borrow<Tier>(&arg0.tiers, (arg1 as u64)).budgets, size_index(arg0, arg2)) as u64)
    }

    public fun check_squad(arg0: &Rules, arg1: u8, arg2: u8, arg3: &vector<u8>) {
        assert!(0x1::vector::length<u8>(arg3) == 3 * (arg1 as u64), 0);
        let v0 = 0;
        let v1 = 0;
        while (v1 < (arg1 as u64)) {
            let v2 = *0x1::vector::borrow<u8>(arg3, 3 * v1 + 2);
            let v3 = v0 + price(&arg0.weapons, *0x1::vector::borrow<u8>(arg3, 3 * v1), 1, arg2) + price(&arg0.armor, *0x1::vector::borrow<u8>(arg3, 3 * v1 + 1), 1, arg2);
            v0 = v3;
            if (v2 != 255) {
                v0 = v3 + price(&arg0.utilities, v2, 0, arg2);
            };
            v1 = v1 + 1;
        };
        assert!(v0 <= budget(arg0, arg2, arg1), 3);
    }

    public(friend) fun destroy_cap(arg0: RulesCap) {
        let RulesCap { id: v0 } = arg0;
        0x2::object::delete(v0);
    }

    public(friend) fun destroy_rules(arg0: Rules) {
        let Rules {
            id                : v0,
            version           : _,
            weapons           : _,
            armor             : _,
            utilities         : _,
            tiers             : _,
            sizes             : _,
            placement_games   : _,
            placement_tier    : _,
            reveal_limit_ms   : _,
            reset_cooldown_ms : _,
        } = arg0;
        0x2::object::delete(v0);
    }

    fun item(arg0: u16, arg1: u8) : Item {
        Item{
            price    : arg0,
            min_tier : arg1,
        }
    }

    public fun level_of(arg0: &Rules, arg1: u8) : 0x2::object::ID {
        let v0 = 0x1::vector::borrow<Size>(&arg0.sizes, size_index(arg0, arg1)).level;
        if (0x1::option::is_some<0x2::object::ID>(&v0)) {
            return 0x1::option::destroy_some<0x2::object::ID>(v0)
        } else {
            0x1::option::destroy_none<0x2::object::ID>(v0);
            abort 5
        };
    }

    public(friend) fun new_size(arg0: u8, arg1: 0x2::object::ID, arg2: 0x1::option::Option<0x2::object::ID>) : Size {
        Size{
            units : arg0,
            queue : arg1,
            level : arg2,
        }
    }

    fun price(arg0: &vector<Item>, arg1: u8, arg2: u8, arg3: u8) : u64 {
        assert!(arg1 >= arg2 && ((arg1 - arg2) as u64) < 0x1::vector::length<Item>(arg0), 1);
        let v0 = *0x1::vector::borrow<Item>(arg0, ((arg1 - arg2) as u64));
        assert!(v0.min_tier <= arg3, 2);
        (v0.price as u64)
    }

    public fun reset_cooldown_ms(arg0: &Rules) : u64 {
        arg0.reset_cooldown_ms
    }

    public fun reveal_limit_ms(arg0: &Rules) : u64 {
        arg0.reveal_limit_ms
    }

    public fun set_item(arg0: &mut Rules, arg1: &RulesCap, arg2: u8, arg3: u64, arg4: u16, arg5: u8) {
        let v0 = if (arg2 == 0) {
            &mut arg0.weapons
        } else if (arg2 == 1) {
            &mut arg0.armor
        } else {
            assert!(arg2 == 2, 1);
            &mut arg0.utilities
        };
        assert!(arg3 < 0x1::vector::length<Item>(v0), 1);
        let v1 = Item{
            price    : arg4,
            min_tier : arg5,
        };
        *0x1::vector::borrow_mut<Item>(v0, arg3) = v1;
        arg0.version = arg0.version + 1;
    }

    public(friend) fun set_level_id(arg0: &mut Rules, arg1: &RulesCap, arg2: u8, arg3: 0x2::object::ID) {
        0x1::vector::borrow_mut<Size>(&mut arg0.sizes, size_index(arg0, arg2)).level = 0x1::option::some<0x2::object::ID>(arg3);
        arg0.version = arg0.version + 1;
    }

    public fun set_numbers(arg0: &mut Rules, arg1: &RulesCap, arg2: u8, arg3: u8, arg4: u64, arg5: u64) {
        assert!((arg3 as u64) < 0x1::vector::length<Tier>(&arg0.tiers), 6);
        arg0.placement_games = arg2;
        arg0.placement_tier = arg3;
        arg0.reveal_limit_ms = arg4;
        arg0.reset_cooldown_ms = arg5;
        arg0.version = arg0.version + 1;
    }

    public fun set_tier(arg0: &mut Rules, arg1: &RulesCap, arg2: u64, arg3: u64, arg4: vector<u16>) {
        let v0 = 0x1::vector::length<Tier>(&arg0.tiers);
        assert!(arg2 < v0 && 0x1::vector::length<u16>(&arg4) == 0x1::vector::length<Size>(&arg0.sizes), 6);
        assert!(arg2 == 0 || 0x1::vector::borrow<Tier>(&arg0.tiers, arg2 - 1).min_rating < arg3, 6);
        assert!(arg2 + 1 == v0 || arg3 < 0x1::vector::borrow<Tier>(&arg0.tiers, arg2 + 1).min_rating, 6);
        let v1 = Tier{
            min_rating : arg3,
            budgets    : arg4,
        };
        *0x1::vector::borrow_mut<Tier>(&mut arg0.tiers, arg2) = v1;
        arg0.version = arg0.version + 1;
    }

    public(friend) fun share(arg0: Rules) {
        0x2::transfer::share_object<Rules>(arg0);
    }

    fun size_index(arg0: &Rules, arg1: u8) : u64 {
        let v0 = &arg0.sizes;
        let v1 = 0;
        let v2;
        while (v1 < 0x1::vector::length<Size>(v0)) {
            if (0x1::vector::borrow<Size>(v0, v1).units == arg1) {
                v2 = 0x1::option::some<u64>(v1);
                /* label 6 */
                if (0x1::option::is_some<u64>(&v2)) {
                    return 0x1::option::destroy_some<u64>(v2)
                } else {
                    0x1::option::destroy_none<u64>(v2);
                    abort 7
                };
            };
            v1 = v1 + 1;
        };
        v2 = 0x1::option::none<u64>();
        /* goto 6 */
    }

    public fun size_of(arg0: &Rules, arg1: 0x2::object::ID) : u8 {
        let v0 = &arg0.sizes;
        let v1 = 0;
        let v2;
        while (v1 < 0x1::vector::length<Size>(v0)) {
            if (0x1::vector::borrow<Size>(v0, v1).queue == arg1) {
                v2 = 0x1::option::some<u64>(v1);
                /* label 6 */
                if (0x1::option::is_some<u64>(&v2)) {
                    return 0x1::vector::borrow<Size>(&arg0.sizes, 0x1::option::destroy_some<u64>(v2)).units
                } else {
                    0x1::option::destroy_none<u64>(v2);
                    abort 4
                };
            };
            v1 = v1 + 1;
        };
        v2 = 0x1::option::none<u64>();
        /* goto 6 */
    }

    public fun tier_of(arg0: &Rules, arg1: u64, arg2: u64) : u8 {
        let v0 = 0;
        let v1 = v0;
        let v2 = 0;
        while (v2 < 0x1::vector::length<Tier>(&arg0.tiers)) {
            if (0x1::vector::borrow<Tier>(&arg0.tiers, v2).min_rating <= arg1) {
                v1 = v2;
            };
            v2 = v2 + 1;
        };
        if (arg2 < (arg0.placement_games as u64)) {
            v1 = 0x1::u64::max(v0, (arg0.placement_tier as u64));
        };
        (v1 as u8)
    }

    public fun version(arg0: &Rules) : u32 {
        arg0.version
    }

    // decompiled from Move bytecode v7
}

