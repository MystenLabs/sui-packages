module 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::recruit {
    struct Metadata has drop, store {
        name: 0x1::string::String,
        visuals: 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::visuals::Visuals,
        voice: u8,
    }

    struct Recruit has store, key {
        id: 0x2::object::UID,
        metadata: Metadata,
        rank: 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::rank::Rank,
        xp: u16,
        stats: 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::Stats,
        weapon: 0x1::option::Option<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon::Weapon>,
        armor: 0x1::option::Option<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::armor::Armor>,
        utilities: vector<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility::Utility>,
        leader: address,
    }

    struct DogTag has store, key {
        id: 0x2::object::UID,
        rank: 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::rank::Rank,
        metadata: Metadata,
    }

    public(friend) fun permit() : 0x1::internal::Permit<Recruit> {
        0x1::internal::permit<Recruit>()
    }

    public(friend) fun new(arg0: 0x1::string::String, arg1: &mut 0x2::tx_context::TxContext) : Recruit {
        let v0 = Metadata{
            name    : arg0,
            visuals : 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::visuals::default(),
            voice   : 0,
        };
        Recruit{
            id        : 0x2::object::new(arg1),
            metadata  : v0,
            rank      : 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::rank::rookie(),
            xp        : 0,
            stats     : 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::default(),
            weapon    : 0x1::option::none<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon::Weapon>(),
            armor     : 0x1::option::none<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::armor::Armor>(),
            utilities : 0x1::vector::empty<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility::Utility>(),
            leader    : 0x2::tx_context::sender(arg1),
        }
    }

    public fun armor(arg0: &Recruit) : &0x1::option::Option<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::armor::Armor> {
        &arg0.armor
    }

    public(friend) fun destroy(arg0: Recruit) {
        let Recruit {
            id        : v0,
            metadata  : _,
            rank      : _,
            xp        : _,
            stats     : _,
            weapon    : v5,
            armor     : v6,
            utilities : v7,
            leader    : _,
        } = arg0;
        0x2::object::delete(v0);
        let v9 = v5;
        if (0x1::option::is_some<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon::Weapon>(&v9)) {
            0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon::destroy(0x1::option::destroy_some<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon::Weapon>(v9));
        } else {
            0x1::option::destroy_none<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon::Weapon>(v9);
        };
        let v10 = v6;
        if (0x1::option::is_some<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::armor::Armor>(&v10)) {
            0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::armor::destroy(0x1::option::destroy_some<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::armor::Armor>(v10));
        } else {
            0x1::option::destroy_none<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::armor::Armor>(v10);
        };
        let v11 = v7;
        let v12 = 0;
        while (v12 < 0x1::vector::length<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility::Utility>(&v11)) {
            0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility::destroy(0x1::vector::pop_back<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility::Utility>(&mut v11));
            v12 = v12 + 1;
        };
        0x1::vector::destroy_empty<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility::Utility>(v11);
    }

    public fun rank(arg0: &Recruit) : &0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::rank::Rank {
        &arg0.rank
    }

    public(friend) fun default(arg0: &mut 0x2::tx_context::TxContext) : Recruit {
        let v0 = Metadata{
            name    : 0x1::string::utf8(b"John Doe"),
            visuals : 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::visuals::default(),
            voice   : 0,
        };
        Recruit{
            id        : 0x2::object::new(arg0),
            metadata  : v0,
            rank      : 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::rank::default(),
            xp        : 0,
            stats     : 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::default(),
            weapon    : 0x1::option::none<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon::Weapon>(),
            armor     : 0x1::option::none<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::armor::Armor>(),
            utilities : 0x1::vector::empty<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility::Utility>(),
            leader    : 0x2::tx_context::sender(arg0),
        }
    }

    public(friend) fun rank_up(arg0: &mut Recruit) {
        0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::rank::rank_up(&mut arg0.rank);
    }

    public(friend) fun add_armor(arg0: &mut Recruit, arg1: 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::armor::Armor) {
        assert!(0x1::option::is_none<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::armor::Armor>(&arg0.armor), 3);
        0x1::option::fill<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::armor::Armor>(&mut arg0.armor, arg1);
    }

    public(friend) fun add_utility(arg0: &mut Recruit, arg1: 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility::Utility) {
        assert!(0x1::vector::length<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility::Utility>(&arg0.utilities) < 1, 5);
        0x1::vector::push_back<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility::Utility>(&mut arg0.utilities, arg1);
    }

    public(friend) fun add_weapon(arg0: &mut Recruit, arg1: 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon::Weapon) {
        assert!(0x1::option::is_none<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon::Weapon>(&arg0.weapon), 1);
        0x1::option::fill<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon::Weapon>(&mut arg0.weapon, arg1);
    }

    public fun weapon(arg0: &Recruit) : &0x1::option::Option<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon::Weapon> {
        &arg0.weapon
    }

    public(friend) fun add_xp(arg0: &mut Recruit, arg1: u16) {
        arg0.xp = arg0.xp + arg1;
        loop {
            let v0 = 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::rank::next_rank_xp(&arg0.rank);
            if (0x1::option::is_none<u16>(&v0) || arg0.xp < 0x1::option::destroy_some<u16>(v0)) {
                break
            };
            0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::rank::rank_up(&mut arg0.rank);
            let v1 = if (0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::rank::ordinal(&arg0.rank) % 2 == 0) {
                1
            } else {
                0
            };
            let v2 = 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::new(0, 2, v1, 0, 0);
            arg0.stats = 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::add(&arg0.stats, &v2);
        };
    }

    public(friend) fun dismiss(arg0: Recruit) : (0x1::option::Option<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon::Weapon>, 0x1::option::Option<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::armor::Armor>, vector<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility::Utility>) {
        let Recruit {
            id        : v0,
            metadata  : _,
            rank      : _,
            xp        : _,
            stats     : _,
            weapon    : v5,
            armor     : v6,
            utilities : v7,
            leader    : _,
        } = arg0;
        0x2::object::delete(v0);
        (v5, v6, v7)
    }

    public(friend) fun dog_tag_permit() : 0x1::internal::Permit<DogTag> {
        0x1::internal::permit<DogTag>()
    }

    public(friend) fun kill(arg0: Recruit, arg1: &mut 0x2::tx_context::TxContext) : DogTag {
        let Recruit {
            id        : v0,
            metadata  : v1,
            rank      : v2,
            xp        : _,
            stats     : _,
            weapon    : v5,
            armor     : v6,
            utilities : v7,
            leader    : _,
        } = arg0;
        0x2::object::delete(v0);
        let v9 = v5;
        if (0x1::option::is_some<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon::Weapon>(&v9)) {
            0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon::destroy(0x1::option::destroy_some<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon::Weapon>(v9));
        } else {
            0x1::option::destroy_none<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon::Weapon>(v9);
        };
        let v10 = v6;
        if (0x1::option::is_some<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::armor::Armor>(&v10)) {
            0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::armor::destroy(0x1::option::destroy_some<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::armor::Armor>(v10));
        } else {
            0x1::option::destroy_none<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::armor::Armor>(v10);
        };
        let v11 = v7;
        let v12 = 0;
        while (v12 < 0x1::vector::length<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility::Utility>(&v11)) {
            0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility::destroy(0x1::vector::pop_back<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility::Utility>(&mut v11));
            v12 = v12 + 1;
        };
        0x1::vector::destroy_empty<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility::Utility>(v11);
        DogTag{
            id       : 0x2::object::new(arg1),
            rank     : v2,
            metadata : v1,
        }
    }

    public fun leader(arg0: &Recruit) : address {
        arg0.leader
    }

    public fun max_utilities() : u64 {
        1
    }

    public fun metadata(arg0: &Recruit) : &Metadata {
        &arg0.metadata
    }

    public(friend) fun remove_armor(arg0: &mut Recruit) : 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::armor::Armor {
        assert!(0x1::option::is_some<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::armor::Armor>(&arg0.armor), 4);
        0x1::option::extract<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::armor::Armor>(&mut arg0.armor)
    }

    public(friend) fun remove_utility(arg0: &mut Recruit, arg1: 0x2::object::ID) : 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility::Utility {
        let v0 = &arg0.utilities;
        let v1 = 0;
        let v2;
        while (v1 < 0x1::vector::length<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility::Utility>(v0)) {
            if (0x2::object::id<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility::Utility>(0x1::vector::borrow<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility::Utility>(v0, v1)) == arg1) {
                v2 = 0x1::option::some<u64>(v1);
                /* label 6 */
                assert!(0x1::option::is_some<u64>(&v2), 6);
                return 0x1::vector::remove<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility::Utility>(&mut arg0.utilities, 0x1::option::destroy_some<u64>(v2))
            };
            v1 = v1 + 1;
        };
        v2 = 0x1::option::none<u64>();
        /* goto 6 */
    }

    public(friend) fun remove_weapon(arg0: &mut Recruit) : 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon::Weapon {
        assert!(0x1::option::is_some<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon::Weapon>(&arg0.weapon), 2);
        0x1::option::extract<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon::Weapon>(&mut arg0.weapon)
    }

    public(friend) fun set_leader(arg0: &mut Recruit, arg1: address) {
        arg0.leader = arg1;
    }

    public(friend) fun set_visuals(arg0: &mut Recruit, arg1: 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::visuals::Visuals) {
        arg0.metadata.visuals = arg1;
    }

    public(friend) fun set_voice(arg0: &mut Recruit, arg1: u8) {
        arg0.metadata.voice = arg1;
    }

    public fun stats(arg0: &Recruit) : &0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::Stats {
        &arg0.stats
    }

    public fun throw_away(arg0: DogTag) {
        let DogTag {
            id       : v0,
            rank     : _,
            metadata : _,
        } = arg0;
        0x2::object::delete(v0);
    }

    public fun utilities(arg0: &Recruit) : &vector<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility::Utility> {
        &arg0.utilities
    }

    public fun xp(arg0: &Recruit) : u16 {
        arg0.xp
    }

    // decompiled from Move bytecode v7
}

