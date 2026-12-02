module 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon {
    struct Weapon has store, key {
        id: 0x2::object::UID,
        name: 0x1::string::String,
        stats: 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::Stats,
        upgrades: vector<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon_upgrade::WeaponUpgrade>,
    }

    public(friend) fun permit() : 0x1::internal::Permit<Weapon> {
        0x1::internal::permit<Weapon>()
    }

    public(friend) fun new(arg0: 0x1::string::String, arg1: 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::Stats, arg2: &mut 0x2::tx_context::TxContext) : Weapon {
        Weapon{
            id       : 0x2::object::new(arg2),
            name     : arg0,
            stats    : arg1,
            upgrades : 0x1::vector::empty<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon_upgrade::WeaponUpgrade>(),
        }
    }

    public fun stats(arg0: &Weapon) : &0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::Stats {
        &arg0.stats
    }

    public fun add_upgrade(arg0: &mut Weapon, arg1: 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon_upgrade::WeaponUpgrade) {
        assert!(0x1::vector::length<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon_upgrade::WeaponUpgrade>(&arg0.upgrades) < 3, 1);
        let v0 = &arg0.upgrades;
        let v1 = 0;
        let v2;
        while (v1 < 0x1::vector::length<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon_upgrade::WeaponUpgrade>(v0)) {
            if (0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon_upgrade::kind(0x1::vector::borrow<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon_upgrade::WeaponUpgrade>(v0, v1)) == 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon_upgrade::kind(&arg1)) {
                v2 = true;
                /* label 8 */
                assert!(!v2, 3);
                arg0.stats = 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::add(&arg0.stats, 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon_upgrade::modifier(&arg1));
                0x1::vector::push_back<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon_upgrade::WeaponUpgrade>(&mut arg0.upgrades, arg1);
                return
            };
            v1 = v1 + 1;
        };
        v2 = false;
        /* goto 8 */
    }

    public fun destroy(arg0: Weapon) {
        let Weapon {
            id       : v0,
            name     : _,
            stats    : _,
            upgrades : v3,
        } = arg0;
        let v4 = v3;
        let v5 = 0;
        while (v5 < 0x1::vector::length<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon_upgrade::WeaponUpgrade>(&v4)) {
            0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon_upgrade::destroy(0x1::vector::pop_back<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon_upgrade::WeaponUpgrade>(&mut v4));
            v5 = v5 + 1;
        };
        0x1::vector::destroy_empty<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon_upgrade::WeaponUpgrade>(v4);
        0x2::object::delete(v0);
    }

    public fun name(arg0: &Weapon) : 0x1::string::String {
        arg0.name
    }

    public fun remove_upgrade(arg0: &mut Weapon, arg1: u8) : 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon_upgrade::WeaponUpgrade {
        assert!(0x1::vector::length<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon_upgrade::WeaponUpgrade>(&arg0.upgrades) > (arg1 as u64), 2);
        let v0 = 0x1::vector::remove<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon_upgrade::WeaponUpgrade>(&mut arg0.upgrades, (arg1 as u64));
        let v1 = 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::negate(0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon_upgrade::modifier(&v0));
        arg0.stats = 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::add(&arg0.stats, &v1);
        v0
    }

    public fun upgrades(arg0: &Weapon) : &vector<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon_upgrade::WeaponUpgrade> {
        &arg0.upgrades
    }

    // decompiled from Move bytecode v7
}

