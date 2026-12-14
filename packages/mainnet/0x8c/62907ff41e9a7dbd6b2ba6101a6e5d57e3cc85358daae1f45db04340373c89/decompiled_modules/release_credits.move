module 0x8c62907ff41e9a7dbd6b2ba6101a6e5d57e3cc85358daae1f45db04340373c89::release_credits {
    struct ReleaseCredits has store {
        credits: 0x2::vec_map::VecMap<0x2::object::ID, 0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::Credit<0x8c62907ff41e9a7dbd6b2ba6101a6e5d57e3cc85358daae1f45db04340373c89::release_party_role::ReleasePartyRole>>,
    }

    struct ReleaseCreditsKey has copy, drop, store {
        dummy_field: bool,
    }

    struct ReleaseCreditAddedEvent has copy, drop {
        release_id: 0x2::object::ID,
        party_id: 0x2::object::ID,
        display_name: 0x1::string::String,
        role: 0x8c62907ff41e9a7dbd6b2ba6101a6e5d57e3cc85358daae1f45db04340373c89::release_party_role::ReleasePartyRole,
    }

    struct ReleaseCreditRemovedEvent has copy, drop {
        release_id: 0x2::object::ID,
        party_id: 0x2::object::ID,
    }

    public fun add_credit(arg0: &mut 0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::release::Release, arg1: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::release::ReleaseAdminCap, arg2: &0x63c3ff806ddce83e190441b4f2c9aa39ca3eb4528ce9c9b0d63d6dbd43087e37::party::Party, arg3: 0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::Credit<0x8c62907ff41e9a7dbd6b2ba6101a6e5d57e3cc85358daae1f45db04340373c89::release_party_role::ReleasePartyRole>) {
        assert!(0x1::vector::length<0x8c62907ff41e9a7dbd6b2ba6101a6e5d57e3cc85358daae1f45db04340373c89::release_party_role::ReleasePartyRole>(0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::roles<0x8c62907ff41e9a7dbd6b2ba6101a6e5d57e3cc85358daae1f45db04340373c89::release_party_role::ReleasePartyRole>(&arg3)) == 1, 4);
        let v0 = 0x2::object::id<0x63c3ff806ddce83e190441b4f2c9aa39ca3eb4528ce9c9b0d63d6dbd43087e37::party::Party>(arg2);
        let v1 = 0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::release::uid_mut(arg0, arg1);
        let v2 = ReleaseCreditsKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<ReleaseCreditsKey>(v1, v2)) {
            let v3 = ReleaseCreditsKey{dummy_field: false};
            let v4 = ReleaseCredits{credits: 0x2::vec_map::empty<0x2::object::ID, 0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::Credit<0x8c62907ff41e9a7dbd6b2ba6101a6e5d57e3cc85358daae1f45db04340373c89::release_party_role::ReleasePartyRole>>()};
            0x2::dynamic_field::add<ReleaseCreditsKey, ReleaseCredits>(v1, v3, v4);
        };
        let v5 = ReleaseCreditsKey{dummy_field: false};
        let v6 = 0x2::dynamic_field::borrow_mut<ReleaseCreditsKey, ReleaseCredits>(v1, v5);
        assert!(0x2::vec_map::length<0x2::object::ID, 0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::Credit<0x8c62907ff41e9a7dbd6b2ba6101a6e5d57e3cc85358daae1f45db04340373c89::release_party_role::ReleasePartyRole>>(&v6.credits) < 50, 0);
        assert!(!0x2::vec_map::contains<0x2::object::ID, 0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::Credit<0x8c62907ff41e9a7dbd6b2ba6101a6e5d57e3cc85358daae1f45db04340373c89::release_party_role::ReleasePartyRole>>(&v6.credits, &v0), 1);
        0x2::vec_map::insert<0x2::object::ID, 0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::Credit<0x8c62907ff41e9a7dbd6b2ba6101a6e5d57e3cc85358daae1f45db04340373c89::release_party_role::ReleasePartyRole>>(&mut v6.credits, v0, arg3);
        let v7 = ReleaseCreditAddedEvent{
            release_id   : 0x2::object::id<0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::release::Release>(arg0),
            party_id     : v0,
            display_name : *0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::display_name<0x8c62907ff41e9a7dbd6b2ba6101a6e5d57e3cc85358daae1f45db04340373c89::release_party_role::ReleasePartyRole>(&arg3),
            role         : *0x1::vector::borrow<0x8c62907ff41e9a7dbd6b2ba6101a6e5d57e3cc85358daae1f45db04340373c89::release_party_role::ReleasePartyRole>(0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::roles<0x8c62907ff41e9a7dbd6b2ba6101a6e5d57e3cc85358daae1f45db04340373c89::release_party_role::ReleasePartyRole>(&arg3), 0),
        };
        0x2::event::emit<ReleaseCreditAddedEvent>(v7);
    }

    public fun credits(arg0: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::release::Release) : &0x2::vec_map::VecMap<0x2::object::ID, 0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::Credit<0x8c62907ff41e9a7dbd6b2ba6101a6e5d57e3cc85358daae1f45db04340373c89::release_party_role::ReleasePartyRole>> {
        assert!(has_credits(arg0), 2);
        let v0 = ReleaseCreditsKey{dummy_field: false};
        &0x2::dynamic_field::borrow<ReleaseCreditsKey, ReleaseCredits>(0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::release::uid(arg0), v0).credits
    }

    public fun has_credits(arg0: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::release::Release) : bool {
        let v0 = ReleaseCreditsKey{dummy_field: false};
        0x2::dynamic_field::exists<ReleaseCreditsKey>(0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::release::uid(arg0), v0)
    }

    public fun remove_credit(arg0: &mut 0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::release::Release, arg1: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::release::ReleaseAdminCap, arg2: 0x2::object::ID) {
        let v0 = 0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::release::uid_mut(arg0, arg1);
        let v1 = ReleaseCreditsKey{dummy_field: false};
        assert!(0x2::dynamic_field::exists<ReleaseCreditsKey>(v0, v1), 2);
        let v2 = ReleaseCreditsKey{dummy_field: false};
        let v3 = 0x2::dynamic_field::borrow_mut<ReleaseCreditsKey, ReleaseCredits>(v0, v2);
        assert!(0x2::vec_map::contains<0x2::object::ID, 0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::Credit<0x8c62907ff41e9a7dbd6b2ba6101a6e5d57e3cc85358daae1f45db04340373c89::release_party_role::ReleasePartyRole>>(&v3.credits, &arg2), 3);
        let (_, _) = 0x2::vec_map::remove<0x2::object::ID, 0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::Credit<0x8c62907ff41e9a7dbd6b2ba6101a6e5d57e3cc85358daae1f45db04340373c89::release_party_role::ReleasePartyRole>>(&mut v3.credits, &arg2);
        if (0x2::vec_map::is_empty<0x2::object::ID, 0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::Credit<0x8c62907ff41e9a7dbd6b2ba6101a6e5d57e3cc85358daae1f45db04340373c89::release_party_role::ReleasePartyRole>>(&v3.credits)) {
            let v6 = ReleaseCreditsKey{dummy_field: false};
            let ReleaseCredits { credits: v7 } = 0x2::dynamic_field::remove<ReleaseCreditsKey, ReleaseCredits>(v0, v6);
            0x2::vec_map::destroy_empty<0x2::object::ID, 0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::Credit<0x8c62907ff41e9a7dbd6b2ba6101a6e5d57e3cc85358daae1f45db04340373c89::release_party_role::ReleasePartyRole>>(v7);
        };
        let v8 = ReleaseCreditRemovedEvent{
            release_id : 0x2::object::id<0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::release::Release>(arg0),
            party_id   : arg2,
        };
        0x2::event::emit<ReleaseCreditRemovedEvent>(v8);
    }

    // decompiled from Move bytecode v7
}

