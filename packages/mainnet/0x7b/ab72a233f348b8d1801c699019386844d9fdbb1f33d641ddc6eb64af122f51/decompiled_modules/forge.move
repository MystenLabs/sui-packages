module 0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::forge {
    struct WeaponLeveled has copy, drop {
        weapon_id: 0x2::object::ID,
        kind: u8,
        new_level: u8,
        burned: u64,
        owner: address,
    }

    struct ArmourLeveled has copy, drop {
        armour_id: 0x2::object::ID,
        kind: u8,
        new_level: u8,
        burned: u64,
        owner: address,
    }

    fun combine(arg0: u64, arg1: u64, arg2: u8, arg3: u64, arg4: 0x1::option::Option<0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::industry::Payment>) : (u64, u8) {
        let v0 = arg0 + arg1;
        assert!(v0 <= units_for_level(arg2), 5);
        let v1 = level_from_units(v0);
        if (0x1::option::is_some<0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::industry::Payment>(&arg4)) {
            0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::industry::consume(0x1::option::destroy_some<0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::industry::Payment>(arg4), 13, (invested(v1) - arg3) * 100);
        } else {
            0x1::option::destroy_none<0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::industry::Payment>(arg4);
            assert!(v1 <= 5, 1);
        };
        (v0, v1)
    }

    fun combine_armour(arg0: &mut 0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::armour::Armour, arg1: vector<0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::armour::Armour>, arg2: 0x1::option::Option<0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::industry::Payment>, arg3: &0x2::tx_context::TxContext) {
        let v0 = if (0x1::option::is_some<0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::industry::Payment>(&arg2)) {
            10
        } else {
            5
        };
        assert!(0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::armour::level(arg0) < v0, 1);
        assert!(!0x1::vector::is_empty<0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::armour::Armour>(&arg1), 2);
        let v1 = 0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::armour::kind(arg0);
        let v2 = invested(0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::armour::level(arg0));
        let v3 = 0;
        while (!0x1::vector::is_empty<0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::armour::Armour>(&arg1)) {
            let v4 = 0x1::vector::pop_back<0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::armour::Armour>(&mut arg1);
            assert!(0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::armour::kind(&v4) == v1, 3);
            v2 = v2 + invested(0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::armour::level(&v4));
            v3 = v3 + 0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::armour::units(&v4);
            0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::armour::burn(v4);
        };
        0x1::vector::destroy_empty<0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::armour::Armour>(arg1);
        let (v5, v6) = combine(0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::armour::units(arg0), v3, v0, v2, arg2);
        0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::armour::set_progress(arg0, v5, v6);
        let v7 = ArmourLeveled{
            armour_id : 0x2::object::id<0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::armour::Armour>(arg0),
            kind      : v1,
            new_level : v6,
            burned    : v3,
            owner     : 0x2::tx_context::sender(arg3),
        };
        0x2::event::emit<ArmourLeveled>(v7);
    }

    fun combine_weapon(arg0: &mut 0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::weapon::Weapon, arg1: vector<0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::weapon::Weapon>, arg2: 0x1::option::Option<0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::industry::Payment>, arg3: &0x2::tx_context::TxContext) {
        let v0 = 0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::weapon::level(arg0);
        let v1 = if (0x1::option::is_some<0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::industry::Payment>(&arg2) && 0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::weapon::kind(arg0) != 8) {
            10
        } else {
            5
        };
        assert!(v0 < v1, 1);
        assert!(!0x1::vector::is_empty<0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::weapon::Weapon>(&arg1), 2);
        let v2 = 0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::weapon::kind(arg0);
        let v3 = invested(v0);
        let v4 = 0;
        while (!0x1::vector::is_empty<0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::weapon::Weapon>(&arg1)) {
            let v5 = 0x1::vector::pop_back<0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::weapon::Weapon>(&mut arg1);
            assert!(0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::weapon::kind(&v5) == v2, 3);
            v3 = v3 + invested(0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::weapon::level(&v5));
            v4 = v4 + 0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::weapon::units(&v5);
            0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::weapon::burn(v5);
        };
        0x1::vector::destroy_empty<0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::weapon::Weapon>(arg1);
        let (v6, v7) = combine(0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::weapon::units(arg0), v4, v1, v3, arg2);
        0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::weapon::set_units(arg0, v6);
        if (v7 > v0) {
            0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::weapon::set_level(arg0, v7);
        };
        let v8 = WeaponLeveled{
            weapon_id : 0x2::object::id<0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::weapon::Weapon>(arg0),
            kind      : v2,
            new_level : v7,
            burned    : v4,
            owner     : 0x2::tx_context::sender(arg3),
        };
        0x2::event::emit<WeaponLeveled>(v8);
    }

    fun invested(arg0: u8) : u64 {
        if (arg0 > 5) {
            units_for_level(arg0 - 5)
        } else {
            0
        }
    }

    public fun level_from_units(arg0: u64) : u8 {
        let v0 = 1;
        while (v0 < 10 && units_for_level(v0 + 1) <= arg0) {
            v0 = v0 + 1;
        };
        v0
    }

    public fun level_up(arg0: &mut 0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::weapon::Weapon, arg1: vector<0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::weapon::Weapon>, arg2: &0x2::tx_context::TxContext) {
        combine_weapon(arg0, arg1, 0x1::option::none<0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::industry::Payment>(), arg2);
    }

    public fun level_up_armour(arg0: &mut 0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::armour::Armour, arg1: vector<0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::armour::Armour>, arg2: &0x2::tx_context::TxContext) {
        combine_armour(arg0, arg1, 0x1::option::none<0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::industry::Payment>(), arg2);
    }

    public fun master_armour(arg0: &mut 0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::armour::Armour, arg1: vector<0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::armour::Armour>, arg2: 0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::industry::Payment, arg3: &0x2::tx_context::TxContext) {
        combine_armour(arg0, arg1, 0x1::option::some<0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::industry::Payment>(arg2), arg3);
    }

    public fun master_weapon(arg0: &mut 0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::weapon::Weapon, arg1: vector<0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::weapon::Weapon>, arg2: 0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::industry::Payment, arg3: &0x2::tx_context::TxContext) {
        combine_weapon(arg0, arg1, 0x1::option::some<0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::industry::Payment>(arg2), arg3);
    }

    public fun required_for(arg0: u8) : u64 {
        (arg0 as u64)
    }

    public fun units_for_level(arg0: u8) : u64 {
        let v0 = (arg0 as u64);
        v0 * (v0 + 1) / 2
    }

    // decompiled from Move bytecode v7
}

