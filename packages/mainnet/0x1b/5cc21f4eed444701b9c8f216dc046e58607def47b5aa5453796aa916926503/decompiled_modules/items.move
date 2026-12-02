module 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::items {
    public(friend) fun armor(arg0: u8, arg1: &mut 0x2::tx_context::TxContext) : 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::armor::Armor {
        let v0 = &arg0;
        let v1 = if (*v0 == 1) {
            0x1::string::utf8(b"Light Armor")
        } else if (*v0 == 2) {
            0x1::string::utf8(b"Medium Armor")
        } else {
            assert!(*v0 == 3, 13906834316077301759);
            0x1::string::utf8(b"Heavy Armor")
        };
        0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::armor::new(v1, armor_stats(arg0), arg1)
    }

    public(friend) fun armor_stats(arg0: u8) : 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::Stats {
        let v0 = &arg0;
        let v1 = if (*v0 == 1) {
            x"000000010a"
        } else if (*v0 == 2) {
            x"0000000200"
        } else {
            assert!(*v0 == 3, 13906834384796778495);
            x"810001038a"
        };
        let v2 = v1;
        let v3 = 0;
        let v4 = 0;
        0x1::vector::reverse<u8>(&mut v2);
        while (v4 < (0x1::vector::length<u8>(&v2) as u8)) {
            v3 = v3 | (0x1::vector::pop_back<u8>(&mut v2) as u128) << 8 * v4;
            v4 = v4 + 1;
        };
        0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::new_unchecked(v3)
    }

    public(friend) fun expanded_clip(arg0: u8, arg1: &mut 0x2::tx_context::TxContext) : 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon_upgrade::WeaponUpgrade {
        let v0 = &arg0;
        let (v1, v2) = if (*v0 == 1) {
            (0x1::string::utf8(b"Basic Expanded Clip"), 5192296858534827628530496329220096)
        } else if (*v0 == 2) {
            (0x1::string::utf8(b"Advanced Expanded Clip"), 10384593717069655257060992658440192)
        } else {
            assert!(*v0 == 3, 13906834968912330751);
            (0x1::string::utf8(b"Superior Expanded Clip"), 15576890575604482885591488987660288)
        };
        0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon_upgrade::new(v1, 3, arg0, 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::new_unchecked(v2), arg1)
    }

    public(friend) fun flashbang(arg0: &mut 0x2::tx_context::TxContext) : 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility::Utility {
        utility(1, arg0)
    }

    public(friend) fun utility(arg0: u8, arg1: &mut 0x2::tx_context::TxContext) : 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility::Utility {
        let v0 = &arg0;
        let v1 = 0;
        let v2 = if (v0 == &v1) {
            0x1::string::utf8(b"Frag Grenade")
        } else {
            let v3 = 1;
            if (v0 == &v3) {
                0x1::string::utf8(b"Flashbang")
            } else {
                let v4 = 2;
                assert!(v0 == &v4, 13906834474991091711);
                0x1::string::utf8(b"Smoke Grenade")
            }
        };
        let (v5, v6) = utility_parts(arg0);
        0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility::new(v2, v5, v6, arg1)
    }

    public(friend) fun frag_grenade(arg0: &mut 0x2::tx_context::TxContext) : 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility::Utility {
        utility(0, arg0)
    }

    public(friend) fun is_utility(arg0: u8) : bool {
        arg0 <= 2
    }

    public(friend) fun laser_sight(arg0: u8, arg1: &mut 0x2::tx_context::TxContext) : 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon_upgrade::WeaponUpgrade {
        let v0 = &arg0;
        let (v1, v2) = if (*v0 == 1) {
            (0x1::string::utf8(b"Basic Laser Sight"), 23611832414348226068480)
        } else if (*v0 == 2) {
            (0x1::string::utf8(b"Advanced Laser Sight"), 47223664828696452136960)
        } else {
            assert!(*v0 == 3, 13906834840063311871);
            (0x1::string::utf8(b"Sniper Laser Sight"), 70835497243044678205440)
        };
        0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon_upgrade::new(v1, 1, arg0, 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::new_unchecked(v2), arg1)
    }

    public(friend) fun rifle(arg0: u8, arg1: &mut 0x2::tx_context::TxContext) : 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon::Weapon {
        let v0 = &arg0;
        let v1 = if (*v0 == 1) {
            0x1::string::utf8(b"Standard Rifle")
        } else if (*v0 == 2) {
            0x1::string::utf8(b"Sharpshooter Rifle")
        } else {
            assert!(*v0 == 3, 13906834642494816255);
            0x1::string::utf8(b"Plasma Rifle")
        };
        0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon::new(v1, rifle_stats(arg0), arg1)
    }

    public(friend) fun rifle_stats(arg0: u8) : 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::Stats {
        let v0 = &arg0;
        let v1 = if (*v0 == 1) {
            55628462601743761924
        } else if (*v0 == 2) {
            55700520195950117125
        } else {
            assert!(*v0 == 3, 13906834706919325695);
            55700520196118544646
        };
        0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::new_unchecked(v1 << 48)
    }

    public(friend) fun scope(arg0: u8, arg1: &mut 0x2::tx_context::TxContext) : 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon_upgrade::WeaponUpgrade {
        let v0 = &arg0;
        let (v1, v2) = if (*v0 == 1) {
            (0x1::string::utf8(b"Basic Scope"), 1280)
        } else if (*v0 == 2) {
            (0x1::string::utf8(b"Advanced Scope"), 2560)
        } else {
            assert!(*v0 == 3, 13906834775638802431);
            (0x1::string::utf8(b"Superior Scope"), 3840)
        };
        0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon_upgrade::new(v1, 0, arg0, 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::new_unchecked(v2), arg1)
    }

    public(friend) fun smoke_grenade(arg0: &mut 0x2::tx_context::TxContext) : 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility::Utility {
        utility(2, arg0)
    }

    public(friend) fun stock(arg0: u8, arg1: &mut 0x2::tx_context::TxContext) : 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon_upgrade::WeaponUpgrade {
        let v0 = &arg0;
        let (v1, v2) = if (*v0 == 1) {
            (0x1::string::utf8(b"Basic Stock"), 20282409603651670423947251286016)
        } else if (*v0 == 2) {
            (0x1::string::utf8(b"Advanced Stock"), 40564819207303340847894502572032)
        } else {
            assert!(*v0 == 3, 13906834904487821311);
            (0x1::string::utf8(b"Sniper Stock"), 60847228810955011271841753858048)
        };
        0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon_upgrade::new(v1, 2, arg0, 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::new_unchecked(v2), arg1)
    }

    public(friend) fun upgrade(arg0: u8, arg1: u8, arg2: &mut 0x2::tx_context::TxContext) : 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon_upgrade::WeaponUpgrade {
        let v0 = &arg0;
        let v1 = 0;
        if (v0 == &v1) {
            scope(arg1, arg2)
        } else {
            let v3 = 1;
            if (v0 == &v3) {
                laser_sight(arg1, arg2)
            } else {
                let v4 = 2;
                if (v0 == &v4) {
                    stock(arg1, arg2)
                } else {
                    let v5 = 3;
                    assert!(v0 == &v5, 13906835024746905599);
                    expanded_clip(arg1, arg2)
                }
            }
        }
    }

    public(friend) fun utility_parts(arg0: u8) : (0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::Stats, vector<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::Action>) {
        let v0 = &arg0;
        let v1 = 0;
        let v2 = if (v0 == &v1) {
            0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::new_grenade()
        } else {
            let v3 = 1;
            if (v0 == &v3) {
                0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::new_flashbang()
            } else {
                let v4 = 2;
                assert!(v0 == &v4, 13906834548005535743);
                0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::new_smoke_grenade()
            }
        };
        let v5 = 0x1::vector::empty<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::Action>();
        0x1::vector::push_back<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::Action>(&mut v5, 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::limited(v2, 1));
        (0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::new(0, 0, 0, 0, 0), v5)
    }

    // decompiled from Move bytecode v7
}

