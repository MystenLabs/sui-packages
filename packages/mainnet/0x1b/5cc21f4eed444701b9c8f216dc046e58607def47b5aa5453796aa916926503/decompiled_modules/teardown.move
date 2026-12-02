module 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::teardown {
    public fun destroy_registry(arg0: &0x2::package::UpgradeCap, arg1: 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::Registry) {
        check(arg0);
        0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::destroy_registry(arg1);
    }

    public fun destroy_preset(arg0: &0x2::package::UpgradeCap, arg1: 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::ghosts::Preset) {
        check(arg0);
        0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::ghosts::destroy_preset(arg1);
    }

    public fun destroy_ranked_queue(arg0: &0x2::package::UpgradeCap, arg1: 0x43557424001a6e43016206e6025968116dea967b2b91beb1c7c733e59b773e53::matchmaker::Matchmaker<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::ghosts::Ranked>) {
        check(arg0);
        0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::ghosts::destroy_ranked_queue(arg1);
    }

    public fun destroy_stakes_queue(arg0: &0x2::package::UpgradeCap, arg1: 0x43557424001a6e43016206e6025968116dea967b2b91beb1c7c733e59b773e53::matchmaker::Matchmaker<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::ghosts::Ghosts>) {
        check(arg0);
        0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::ghosts::destroy_stakes_queue(arg1);
    }

    public fun drain_ranked_queue(arg0: &0x2::package::UpgradeCap, arg1: &mut 0x43557424001a6e43016206e6025968116dea967b2b91beb1c7c733e59b773e53::matchmaker::Matchmaker<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::ghosts::Ranked>, arg2: u64) : u64 {
        check(arg0);
        0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::ghosts::drain_ranked_queue(arg1, arg2)
    }

    public fun drain_stakes_queue(arg0: &0x2::package::UpgradeCap, arg1: &mut 0x43557424001a6e43016206e6025968116dea967b2b91beb1c7c733e59b773e53::matchmaker::Matchmaker<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::ghosts::Ghosts>, arg2: u64) : u64 {
        check(arg0);
        0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::ghosts::drain_stakes_queue(arg1, arg2)
    }

    public fun destroy_rules(arg0: &0x2::package::UpgradeCap, arg1: 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::rules::Rules) {
        check(arg0);
        0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::rules::destroy_rules(arg1);
    }

    fun check(arg0: &0x2::package::UpgradeCap) {
        let v0 = 0x2::package::upgrade_package(arg0);
        assert!(0x2::object::id_to_address(&v0) == 0x1::type_name::original_id<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::Registry>(), 0);
    }

    public fun destroy_account(arg0: &0x2::package::UpgradeCap, arg1: 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::Account) {
        check(arg0);
        0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::destroy(arg1);
    }

    public fun destroy_game(arg0: &0x2::package::UpgradeCap, arg1: 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::ghosts::Game) {
        check(arg0);
        0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::ghosts::destroy(arg1);
    }

    public fun destroy_lobbies(arg0: &0x2::package::UpgradeCap, arg1: 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::lobby::Lobbies) {
        check(arg0);
        0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::lobby::destroy(arg1);
    }

    public fun destroy_rules_cap(arg0: &0x2::package::UpgradeCap, arg1: 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::rules::RulesCap) {
        check(arg0);
        0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::rules::destroy_cap(arg1);
    }

    public fun forget_accounts(arg0: &0x2::package::UpgradeCap, arg1: &mut 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::Registry, arg2: vector<address>) {
        check(arg0);
        0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::forget(arg1, arg2);
    }

    public fun purge_armor(arg0: &0x2::package::UpgradeCap, arg1: &mut 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::Account, arg2: vector<0x2::transfer::Receiving<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::armor::Armor>>) {
        check(arg0);
        let v0 = 0;
        while (v0 < 0x1::vector::length<0x2::transfer::Receiving<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::armor::Armor>>(&arg2)) {
            0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::armor::destroy(0x2::transfer::public_receive<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::armor::Armor>(0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::uid_mut(arg1), 0x1::vector::pop_back<0x2::transfer::Receiving<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::armor::Armor>>(&mut arg2)));
            v0 = v0 + 1;
        };
        0x1::vector::destroy_empty<0x2::transfer::Receiving<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::armor::Armor>>(arg2);
    }

    public fun purge_dog_tags(arg0: &0x2::package::UpgradeCap, arg1: &mut 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::Account, arg2: vector<0x2::transfer::Receiving<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::recruit::DogTag>>) {
        check(arg0);
        let v0 = 0;
        while (v0 < 0x1::vector::length<0x2::transfer::Receiving<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::recruit::DogTag>>(&arg2)) {
            0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::recruit::throw_away(0x2::transfer::public_receive<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::recruit::DogTag>(0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::uid_mut(arg1), 0x1::vector::pop_back<0x2::transfer::Receiving<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::recruit::DogTag>>(&mut arg2)));
            v0 = v0 + 1;
        };
        0x1::vector::destroy_empty<0x2::transfer::Receiving<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::recruit::DogTag>>(arg2);
    }

    public fun purge_recruits(arg0: &0x2::package::UpgradeCap, arg1: &mut 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::Account, arg2: vector<0x2::transfer::Receiving<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::recruit::Recruit>>) {
        check(arg0);
        let v0 = 0;
        while (v0 < 0x1::vector::length<0x2::transfer::Receiving<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::recruit::Recruit>>(&arg2)) {
            0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::recruit::destroy(0x2::transfer::public_receive<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::recruit::Recruit>(0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::uid_mut(arg1), 0x1::vector::pop_back<0x2::transfer::Receiving<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::recruit::Recruit>>(&mut arg2)));
            v0 = v0 + 1;
        };
        0x1::vector::destroy_empty<0x2::transfer::Receiving<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::recruit::Recruit>>(arg2);
    }

    public fun purge_seats(arg0: &0x2::package::UpgradeCap, arg1: &mut 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::Account, arg2: vector<0x2::transfer::Receiving<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::ghosts::Seat>>) {
        check(arg0);
        let v0 = 0;
        while (v0 < 0x1::vector::length<0x2::transfer::Receiving<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::ghosts::Seat>>(&arg2)) {
            0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::ghosts::destroy_seat(arg1, 0x1::vector::pop_back<0x2::transfer::Receiving<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::ghosts::Seat>>(&mut arg2));
            v0 = v0 + 1;
        };
        0x1::vector::destroy_empty<0x2::transfer::Receiving<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::ghosts::Seat>>(arg2);
    }

    public fun purge_upgrades(arg0: &0x2::package::UpgradeCap, arg1: &mut 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::Account, arg2: vector<0x2::transfer::Receiving<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon_upgrade::WeaponUpgrade>>) {
        check(arg0);
        let v0 = 0;
        while (v0 < 0x1::vector::length<0x2::transfer::Receiving<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon_upgrade::WeaponUpgrade>>(&arg2)) {
            0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon_upgrade::destroy(0x2::transfer::public_receive<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon_upgrade::WeaponUpgrade>(0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::uid_mut(arg1), 0x1::vector::pop_back<0x2::transfer::Receiving<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon_upgrade::WeaponUpgrade>>(&mut arg2)));
            v0 = v0 + 1;
        };
        0x1::vector::destroy_empty<0x2::transfer::Receiving<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon_upgrade::WeaponUpgrade>>(arg2);
    }

    public fun purge_utilities(arg0: &0x2::package::UpgradeCap, arg1: &mut 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::Account, arg2: vector<0x2::transfer::Receiving<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility::Utility>>) {
        check(arg0);
        let v0 = 0;
        while (v0 < 0x1::vector::length<0x2::transfer::Receiving<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility::Utility>>(&arg2)) {
            0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility::destroy(0x2::transfer::public_receive<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility::Utility>(0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::uid_mut(arg1), 0x1::vector::pop_back<0x2::transfer::Receiving<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility::Utility>>(&mut arg2)));
            v0 = v0 + 1;
        };
        0x1::vector::destroy_empty<0x2::transfer::Receiving<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility::Utility>>(arg2);
    }

    public fun purge_weapons(arg0: &0x2::package::UpgradeCap, arg1: &mut 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::Account, arg2: vector<0x2::transfer::Receiving<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon::Weapon>>) {
        check(arg0);
        let v0 = 0;
        while (v0 < 0x1::vector::length<0x2::transfer::Receiving<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon::Weapon>>(&arg2)) {
            0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon::destroy(0x2::transfer::public_receive<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon::Weapon>(0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::uid_mut(arg1), 0x1::vector::pop_back<0x2::transfer::Receiving<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon::Weapon>>(&mut arg2)));
            v0 = v0 + 1;
        };
        0x1::vector::destroy_empty<0x2::transfer::Receiving<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon::Weapon>>(arg2);
    }

    public fun remove_lobbies(arg0: &0x2::package::UpgradeCap, arg1: &mut 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::lobby::Lobbies, arg2: vector<0x2::object::ID>, arg3: vector<address>) {
        check(arg0);
        0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::lobby::remove_all(arg1, arg2, arg3);
    }

    // decompiled from Move bytecode v7
}

