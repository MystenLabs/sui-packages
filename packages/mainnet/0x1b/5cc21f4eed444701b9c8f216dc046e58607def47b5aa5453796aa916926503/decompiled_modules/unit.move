module 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::unit {
    struct Unit has copy, store {
        recruit: 0x2::object::ID,
        owner: 0x2::object::ID,
        ap: 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::param::Param,
        hp: 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::param::Param,
        ammo: 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::param::Param,
        stats: 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::Stats,
        actions: vector<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::Action>,
        effects: vector<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::effect::Effect>,
    }

    fun new(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::Stats, arg3: vector<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::Action>) : Unit {
        Unit{
            recruit : arg0,
            owner   : arg1,
            ap      : 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::param::new(2),
            hp      : 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::param::new((0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::health(&arg2) as u16)),
            ammo    : 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::param::new((0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::ammo(&arg2) as u16)),
            stats   : arg2,
            actions : arg3,
            effects : 0x1::vector::empty<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::effect::Effect>(),
        }
    }

    public(friend) fun from_bcs(arg0: &mut 0x2::bcs::BCS) : Unit {
        let v0 = 0x1::vector::empty<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::Action>();
        let v1 = 0;
        while (v1 < 0x2::bcs::peel_vec_length(arg0)) {
            0x1::vector::push_back<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::Action>(&mut v0, 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::from_bcs(arg0));
            v1 = v1 + 1;
        };
        let v2 = 0x1::vector::empty<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::effect::Effect>();
        let v3 = 0;
        while (v3 < 0x2::bcs::peel_vec_length(arg0)) {
            0x1::vector::push_back<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::effect::Effect>(&mut v2, 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::effect::from_bcs(arg0));
            v3 = v3 + 1;
        };
        Unit{
            recruit : 0x2::object::id_from_address(0x2::bcs::peel_address(arg0)),
            owner   : 0x2::object::id_from_address(0x2::bcs::peel_address(arg0)),
            ap      : 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::param::from_bcs(arg0),
            hp      : 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::param::from_bcs(arg0),
            ammo    : 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::param::from_bcs(arg0),
            stats   : 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::from_bcs(arg0),
            actions : v0,
            effects : v2,
        }
    }

    public fun stats(arg0: &Unit) : &0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::Stats {
        &arg0.stats
    }

    public fun to_string(arg0: &Unit) : 0x1::string::String {
        let v0 = 0x1::string::utf8(b"HP ");
        0x1::string::append(&mut v0, 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::param::to_string(&arg0.hp));
        0x1::string::append_utf8(&mut v0, b" AP ");
        0x1::string::append(&mut v0, 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::param::to_string(&arg0.ap));
        0x1::string::append_utf8(&mut v0, b" AMMO ");
        0x1::string::append(&mut v0, 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::param::to_string(&arg0.ammo));
        v0
    }

    public fun ammo(arg0: &Unit) : u16 {
        0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::param::value(&arg0.ammo)
    }

    public fun actions(arg0: &Unit) : &vector<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::Action> {
        &arg0.actions
    }

    public fun ap(arg0: &Unit) : u16 {
        0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::param::value(&arg0.ap)
    }

    public fun apply_damage(arg0: &mut Unit, arg1: &mut 0x2::random::RandomGenerator, arg2: u8, arg3: bool) : (bool, u8, bool) {
        let v0 = effective_stats(arg0);
        let v1 = 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::armor(&v0);
        let v2 = if (v1 >= arg2) {
            1
        } else {
            arg2 - v1
        };
        if (arg3 && 0x2::random::generate_u8_in_range(arg1, 0, 99) < 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::dodge(&v0)) {
            return (true, 0, false)
        };
        (false, v2, 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::param::decrease(&mut arg0.hp, (v2 as u16)) == 0)
    }

    public(friend) fun apply_effect(arg0: &mut Unit, arg1: 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::effect::Effect) : 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::effect::Effect {
        let v0 = &arg0.effects;
        let v1 = 0;
        let v2;
        while (v1 < 0x1::vector::length<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::effect::Effect>(v0)) {
            if (0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::effect::kind(0x1::vector::borrow<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::effect::Effect>(v0, v1)) == 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::effect::kind(&arg1)) {
                v2 = 0x1::option::some<u64>(v1);
                /* label 6 */
                if (0x1::option::is_none<u64>(&v2)) {
                    0x1::vector::push_back<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::effect::Effect>(&mut arg0.effects, arg1);
                    return arg1
                };
                let v3 = 0x1::option::destroy_some<u64>(v2);
                0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::effect::refresh(0x1::vector::borrow_mut<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::effect::Effect>(&mut arg0.effects, v3), arg1);
                return *0x1::vector::borrow<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::effect::Effect>(&arg0.effects, v3)
            };
            v1 = v1 + 1;
        };
        v2 = 0x1::option::none<u64>();
        /* goto 6 */
    }

    fun base_actions(arg0: bool) : vector<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::Action> {
        let v0 = 0x1::vector::empty<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::Action>();
        0x1::vector::push_back<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::Action>(&mut v0, 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::unlimited(0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::new_move()));
        if (arg0) {
            0x1::vector::push_back<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::Action>(&mut v0, 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::unlimited(0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::new_attack()));
            0x1::vector::push_back<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::Action>(&mut v0, 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::unlimited(0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::new_reload()));
        };
        v0
    }

    public fun destroy(arg0: Unit) : 0x2::object::ID {
        let Unit {
            recruit : v0,
            owner   : _,
            ap      : _,
            hp      : _,
            ammo    : _,
            stats   : _,
            actions : _,
            effects : _,
        } = arg0;
        v0
    }

    public fun effective_stats(arg0: &Unit) : 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::Stats {
        if (0x1::vector::is_empty<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::effect::Effect>(&arg0.effects)) {
            return arg0.stats
        };
        let v0 = arg0.stats;
        let v1 = &arg0.effects;
        let v2 = 0;
        while (v2 < 0x1::vector::length<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::effect::Effect>(v1)) {
            let v3 = &v0;
            let v4 = 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::effect::modifier(0x1::vector::borrow<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::effect::Effect>(v1, v2));
            v0 = 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::add(v3, &v4);
            v2 = v2 + 1;
        };
        v0
    }

    public fun effects(arg0: &Unit) : &vector<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::effect::Effect> {
        &arg0.effects
    }

    public fun from_bytes(arg0: vector<u8>) : Unit {
        let v0 = 0x2::bcs::new(arg0);
        let v1 = &mut v0;
        from_bcs(v1)
    }

    public(friend) fun from_loadout(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: u8, arg3: u8, arg4: u8) : Unit {
        let v0 = 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::default();
        let v1 = 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::items::rifle_stats(arg2);
        let v2 = 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::add(&v0, &v1);
        let v3 = 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::items::armor_stats(arg3);
        let v4 = 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::add(&v2, &v3);
        let v5 = base_actions(true);
        if (0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::items::is_utility(arg4)) {
            let (v6, v7) = 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::items::utility_parts(arg4);
            let v8 = v6;
            let v9 = &v4;
            v4 = 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::add(v9, &v8);
            0x1::vector::append<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::Action>(&mut v5, v7);
        };
        new(arg0, arg1, v4, v5)
    }

    public fun from_recruit(arg0: &0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::recruit::Recruit) : Unit {
        let v0 = *0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::recruit::stats(arg0);
        let v1 = 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::default_armor();
        let v2 = 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::default_weapon();
        let v3 = 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::recruit::weapon(arg0);
        if (0x1::option::is_some<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon::Weapon>(v3)) {
            v2 = *0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon::stats(0x1::option::borrow<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon::Weapon>(v3));
        };
        let v4 = 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::recruit::armor(arg0);
        if (0x1::option::is_some<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::armor::Armor>(v4)) {
            v1 = *0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::armor::stats(0x1::option::borrow<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::armor::Armor>(v4));
        };
        let v5 = 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::add(&v0, &v2);
        v0 = 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::add(&v5, &v1);
        let v6 = 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::recruit::utilities(arg0);
        let v7 = 0;
        while (v7 < 0x1::vector::length<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility::Utility>(v6)) {
            let v8 = &v0;
            v0 = 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::add(v8, 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility::stats(0x1::vector::borrow<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility::Utility>(v6, v7)));
            v7 = v7 + 1;
        };
        let v9 = base_actions(0x1::option::is_some<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon::Weapon>(0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::recruit::weapon(arg0)));
        let v10 = 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::recruit::utilities(arg0);
        let v11 = 0;
        while (v11 < 0x1::vector::length<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility::Utility>(v10)) {
            0x1::vector::append<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::Action>(&mut v9, *0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility::actions(0x1::vector::borrow<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility::Utility>(v10, v11)));
            v11 = v11 + 1;
        };
        new(0x2::object::id<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::recruit::Recruit>(arg0), 0x2::object::id_from_address(0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::recruit::leader(arg0)), v0, v9)
    }

    public fun has_action(arg0: &Unit, arg1: 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::ActionKind) : bool {
        let v0 = &arg0.actions;
        let v1 = 0;
        let v2;
        while (v1 < 0x1::vector::length<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::Action>(v0)) {
            if (0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::kind(0x1::vector::borrow<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::Action>(v0, v1)) == arg1) {
                v2 = true;
                return v2
            };
            v1 = v1 + 1;
        };
        v2 = false;
        v2
    }

    public fun has_effects(arg0: &Unit) : bool {
        !0x1::vector::is_empty<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::effect::Effect>(&arg0.effects)
    }

    public fun hp(arg0: &Unit) : u16 {
        0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::param::value(&arg0.hp)
    }

    public(friend) fun next_turn(arg0: &mut Unit, arg1: 0x2::object::ID) : bool {
        if (arg0.owner == arg1) {
            0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::param::reset(&mut arg0.ap);
        };
        !0x1::vector::is_empty<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::effect::Effect>(&arg0.effects)
    }

    public fun owner(arg0: &Unit) : 0x2::object::ID {
        arg0.owner
    }

    public fun perform_attack(arg0: &mut Unit, arg1: &mut 0x2::random::RandomGenerator, arg2: u8, arg3: u8) : (bool, bool, bool, u8, u8) {
        assert!(has_action(arg0, 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::new_attack()), 5);
        assert!(0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::param::value(&arg0.ap) > 0, 3);
        assert!(0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::param::value(&arg0.ammo) > 0, 2);
        spend_use(arg0, 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::new_attack());
        0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::param::deplete(&mut arg0.ap);
        0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::param::decrease(&mut arg0.ammo, 1);
        let v0 = effective_stats(arg0);
        let v1 = 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::damage(&v0);
        let v2 = 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::range(&v0);
        let v3 = 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::aim(&v0);
        assert!(v2 + 3 >= arg2, 1);
        let v4 = if (v2 == arg2) {
            v3
        } else if (v2 > arg2) {
            (0x1::u16::min((v3 as u16) + (5 as u16) * ((v2 - arg2) as u16), 100) as u8)
        } else {
            v3 - 0x1::u8::min(10 * (arg2 - v2), v3)
        };
        let v5 = v4 - 0x1::u8::min(v4, arg3);
        if (!(0x2::random::generate_u8_in_range(arg1, 0, 99) < v5)) {
            return (false, false, false, 0, v5)
        };
        let v6 = 0x2::random::generate_u8_in_range(arg1, 0, 99) < 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::crit_chance(&v0);
        let v7 = 0x2::random::generate_bool(arg1);
        let v8 = if (v7) {
            (v1 as u16) + (0x2::random::generate_u8_in_range(arg1, 0, 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::spread(&v0)) as u16)
        } else {
            ((v1 - 0x2::random::generate_u8_in_range(arg1, 0, 0x1::u8::min(0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::spread(&v0), v1))) as u16)
        };
        let v9 = 0x2::random::generate_u8_in_range(arg1, 0, 99) < 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::plus_one(&v0);
        let v10 = if (v9) {
            v8 + 1
        } else {
            v8
        };
        let v11 = if (v6) {
            v10 + (v1 as u16) / 2
        } else {
            v10
        };
        (true, v9, v6, (0x1::u16::min(v11, 255) as u8), v5)
    }

    public fun perform_flashbang(arg0: &mut Unit) {
        throw(arg0, 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::new_flashbang());
    }

    public fun perform_grenade(arg0: &mut Unit) {
        throw(arg0, 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::new_grenade());
    }

    public fun perform_move(arg0: &mut Unit, arg1: u8) {
        assert!(has_action(arg0, 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::new_move()), 5);
        let v0 = effective_stats(arg0);
        assert!(0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::mobility(&v0) >= arg1, 1);
        assert!(0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::param::value(&arg0.ap) > 0, 3);
        spend_use(arg0, 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::new_move());
        0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::param::decrease(&mut arg0.ap, 1);
    }

    public fun perform_reload(arg0: &mut Unit) {
        assert!(has_action(arg0, 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::new_reload()), 5);
        assert!(0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::param::value(&arg0.ap) > 0, 3);
        assert!(!0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::param::is_full(&arg0.ammo), 4);
        spend_use(arg0, 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::new_reload());
        0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::param::decrease(&mut arg0.ap, 1);
        0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::param::reset(&mut arg0.ammo);
    }

    public fun perform_smoke_grenade(arg0: &mut Unit) {
        throw(arg0, 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::new_smoke_grenade());
    }

    public fun recruit_id(arg0: &Unit) : 0x2::object::ID {
        arg0.recruit
    }

    public fun reset_ap(arg0: &mut Unit) {
        0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::param::reset(&mut arg0.ap);
    }

    fun spend_use(arg0: &mut Unit, arg1: 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::ActionKind) {
        let v0 = &arg0.actions;
        let v1 = 0;
        let v2;
        while (v1 < 0x1::vector::length<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::Action>(v0)) {
            let v3 = 0x1::vector::borrow<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::Action>(v0, v1);
            if (0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::kind(v3) == arg1 && 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::has_uses(v3)) {
                v2 = 0x1::option::some<u64>(v1);
                /* label 10 */
                assert!(0x1::option::is_some<u64>(&v2), 6);
                0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::spend(0x1::vector::borrow_mut<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::Action>(&mut arg0.actions, 0x1::option::destroy_some<u64>(v2)));
                return
            };
            v1 = v1 + 1;
        };
        v2 = 0x1::option::none<u64>();
        /* goto 10 */
    }

    fun throw(arg0: &mut Unit, arg1: 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::ActionKind) {
        assert!(has_action(arg0, arg1), 5);
        assert!(0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::param::value(&arg0.ap) > 0, 3);
        spend_use(arg0, arg1);
        0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::param::decrease(&mut arg0.ap, 1);
    }

    public(friend) fun tick_effects(arg0: &mut Unit) : vector<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::effect::Effect> {
        let v0 = 0x1::vector::empty<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::effect::Effect>();
        let v1 = &mut arg0.effects;
        let v2 = 0;
        while (v2 < 0x1::vector::length<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::effect::Effect>(v1)) {
            if (0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::effect::tick(0x1::vector::borrow_mut<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::effect::Effect>(v1, v2))) {
                v2 = v2 + 1;
                continue
            };
            0x1::vector::push_back<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::effect::Effect>(&mut v0, 0x1::vector::remove<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::effect::Effect>(v1, v2));
        };
        v0
    }

    // decompiled from Move bytecode v7
}

