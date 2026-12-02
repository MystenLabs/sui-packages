module 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::display {
    public fun armor(arg0: &mut 0x2::display_registry::DisplayRegistry, arg1: &mut 0x2::tx_context::TxContext) : 0x2::display_registry::DisplayCap<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::armor::Armor> {
        let (v0, v1) = 0x2::display_registry::new<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::armor::Armor>(arg0, 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::armor::permit(), arg1);
        let v2 = v1;
        let v3 = v0;
        0x2::display_registry::set<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::armor::Armor>(&mut v3, &v2, 0x1::string::utf8(b"name"), 0x1::string::utf8(b"{name}"));
        0x2::display_registry::set<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::armor::Armor>(&mut v3, &v2, 0x1::string::utf8(b"description"), 0x1::string::utf8(b"Armor that Recruits can wear in battle."));
        0x2::display_registry::set<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::armor::Armor>(&mut v3, &v2, 0x1::string::utf8(b"image_url"), 0x1::string::utf8(b"https://suighosts.com/images/armor-light.webp"));
        0x2::display_registry::share<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::armor::Armor>(v3);
        v2
    }

    public fun dog_tag(arg0: &mut 0x2::display_registry::DisplayRegistry, arg1: &mut 0x2::tx_context::TxContext) : 0x2::display_registry::DisplayCap<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::recruit::DogTag> {
        let (v0, v1) = 0x2::display_registry::new<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::recruit::DogTag>(arg0, 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::recruit::dog_tag_permit(), arg1);
        let v2 = v1;
        let v3 = v0;
        0x2::display_registry::set<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::recruit::DogTag>(&mut v3, &v2, 0x1::string::utf8(b"name"), 0x1::string::utf8(b"{metadata.name}"));
        0x2::display_registry::set<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::recruit::DogTag>(&mut v3, &v2, 0x1::string::utf8(b"description"), 0x1::string::utf8(b"Fallen in the line of duty."));
        0x2::display_registry::set<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::recruit::DogTag>(&mut v3, &v2, 0x1::string::utf8(b"image_url"), 0x1::string::utf8(b"https://suighosts.com/images/recruit.webp"));
        0x2::display_registry::set<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::recruit::DogTag>(&mut v3, &v2, 0x1::string::utf8(b"link"), 0x1::string::utf8(b"https://suighosts.com"));
        0x2::display_registry::share<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::recruit::DogTag>(v3);
        v2
    }

    public fun recruit(arg0: &mut 0x2::display_registry::DisplayRegistry, arg1: &mut 0x2::tx_context::TxContext) : 0x2::display_registry::DisplayCap<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::recruit::Recruit> {
        let (v0, v1) = 0x2::display_registry::new<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::recruit::Recruit>(arg0, 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::recruit::permit(), arg1);
        let v2 = v1;
        let v3 = v0;
        0x2::display_registry::set<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::recruit::Recruit>(&mut v3, &v2, 0x1::string::utf8(b"name"), 0x1::string::utf8(b"{metadata.name}"));
        0x2::display_registry::set<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::recruit::Recruit>(&mut v3, &v2, 0x1::string::utf8(b"description"), 0x1::string::utf8(b"A Ghosts operative."));
        0x2::display_registry::set<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::recruit::Recruit>(&mut v3, &v2, 0x1::string::utf8(b"image_url"), 0x1::string::utf8(b"https://suighosts.com/images/recruit.webp"));
        0x2::display_registry::set<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::recruit::Recruit>(&mut v3, &v2, 0x1::string::utf8(b"link"), 0x1::string::utf8(b"https://suighosts.com"));
        0x2::display_registry::share<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::recruit::Recruit>(v3);
        v2
    }

    public fun utility(arg0: &mut 0x2::display_registry::DisplayRegistry, arg1: &mut 0x2::tx_context::TxContext) : 0x2::display_registry::DisplayCap<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility::Utility> {
        let (v0, v1) = 0x2::display_registry::new<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility::Utility>(arg0, 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility::permit(), arg1);
        let v2 = v1;
        let v3 = v0;
        0x2::display_registry::set<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility::Utility>(&mut v3, &v2, 0x1::string::utf8(b"name"), 0x1::string::utf8(b"{name}"));
        0x2::display_registry::set<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility::Utility>(&mut v3, &v2, 0x1::string::utf8(b"description"), 0x1::string::utf8(b"A utility that gives Recruits an action in battle."));
        0x2::display_registry::set<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility::Utility>(&mut v3, &v2, 0x1::string::utf8(b"image_url"), 0x1::string::utf8(b"https://suighosts.com/images/utility.webp"));
        0x2::display_registry::share<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility::Utility>(v3);
        v2
    }

    public fun weapon(arg0: &mut 0x2::display_registry::DisplayRegistry, arg1: &mut 0x2::tx_context::TxContext) : 0x2::display_registry::DisplayCap<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon::Weapon> {
        let (v0, v1) = 0x2::display_registry::new<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon::Weapon>(arg0, 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon::permit(), arg1);
        let v2 = v1;
        let v3 = v0;
        0x2::display_registry::set<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon::Weapon>(&mut v3, &v2, 0x1::string::utf8(b"name"), 0x1::string::utf8(b"{name}"));
        0x2::display_registry::set<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon::Weapon>(&mut v3, &v2, 0x1::string::utf8(b"description"), 0x1::string::utf8(b"A weapon that Recruits can use in battle."));
        0x2::display_registry::set<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon::Weapon>(&mut v3, &v2, 0x1::string::utf8(b"image_url"), 0x1::string::utf8(b"https://suighosts.com/images/weapon.webp"));
        0x2::display_registry::share<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon::Weapon>(v3);
        v2
    }

    public fun weapon_upgrade(arg0: &mut 0x2::display_registry::DisplayRegistry, arg1: &mut 0x2::tx_context::TxContext) : 0x2::display_registry::DisplayCap<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon_upgrade::WeaponUpgrade> {
        let (v0, v1) = 0x2::display_registry::new<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon_upgrade::WeaponUpgrade>(arg0, 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon_upgrade::permit(), arg1);
        let v2 = v1;
        let v3 = v0;
        0x2::display_registry::set<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon_upgrade::WeaponUpgrade>(&mut v3, &v2, 0x1::string::utf8(b"name"), 0x1::string::utf8(b"{name}"));
        0x2::display_registry::set<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon_upgrade::WeaponUpgrade>(&mut v3, &v2, 0x1::string::utf8(b"description"), 0x1::string::utf8(b"An upgrade module that fits a weapon."));
        0x2::display_registry::share<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon_upgrade::WeaponUpgrade>(v3);
        v2
    }

    // decompiled from Move bytecode v7
}

