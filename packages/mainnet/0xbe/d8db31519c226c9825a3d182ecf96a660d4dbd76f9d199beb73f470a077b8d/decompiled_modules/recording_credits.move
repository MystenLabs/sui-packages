module 0xbed8db31519c226c9825a3d182ecf96a660d4dbd76f9d199beb73f470a077b8d::recording_credits {
    struct RecordingCredits has store {
        credits: 0x2::vec_map::VecMap<0x2::object::ID, 0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::Credit<0xbed8db31519c226c9825a3d182ecf96a660d4dbd76f9d199beb73f470a077b8d::recording_party_role::RecordingPartyRole>>,
    }

    struct RecordingCreditsKey has copy, drop, store {
        dummy_field: bool,
    }

    struct RecordingCreditAddedEvent has copy, drop {
        recording_id: 0x2::object::ID,
        party_id: 0x2::object::ID,
        display_name: 0x1::string::String,
        roles: vector<0xbed8db31519c226c9825a3d182ecf96a660d4dbd76f9d199beb73f470a077b8d::recording_party_role::RecordingPartyRole>,
    }

    struct RecordingCreditRemovedEvent has copy, drop {
        recording_id: 0x2::object::ID,
        party_id: 0x2::object::ID,
    }

    fun borrow(arg0: &0x2::object::UID) : &RecordingCredits {
        let v0 = RecordingCreditsKey{dummy_field: false};
        assert!(0x2::dynamic_field::exists<RecordingCreditsKey>(arg0, v0), 3);
        let v1 = RecordingCreditsKey{dummy_field: false};
        0x2::dynamic_field::borrow<RecordingCreditsKey, RecordingCredits>(arg0, v1)
    }

    public fun add_credit(arg0: &mut 0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording, arg1: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::RecordingAdminCap, arg2: &0x63c3ff806ddce83e190441b4f2c9aa39ca3eb4528ce9c9b0d63d6dbd43087e37::party::Party, arg3: 0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::Credit<0xbed8db31519c226c9825a3d182ecf96a660d4dbd76f9d199beb73f470a077b8d::recording_party_role::RecordingPartyRole>) {
        assert!(0x1::vector::length<0xbed8db31519c226c9825a3d182ecf96a660d4dbd76f9d199beb73f470a077b8d::recording_party_role::RecordingPartyRole>(0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::roles<0xbed8db31519c226c9825a3d182ecf96a660d4dbd76f9d199beb73f470a077b8d::recording_party_role::RecordingPartyRole>(&arg3)) <= 10, 0);
        let v0 = 0xbed8db31519c226c9825a3d182ecf96a660d4dbd76f9d199beb73f470a077b8d::recording_party_role::new_primary_role();
        let v1 = if (0x1::vector::contains<0xbed8db31519c226c9825a3d182ecf96a660d4dbd76f9d199beb73f470a077b8d::recording_party_role::RecordingPartyRole>(0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::roles<0xbed8db31519c226c9825a3d182ecf96a660d4dbd76f9d199beb73f470a077b8d::recording_party_role::RecordingPartyRole>(&arg3), &v0)) {
            let v2 = 0xbed8db31519c226c9825a3d182ecf96a660d4dbd76f9d199beb73f470a077b8d::recording_party_role::new_featured_role();
            0x1::vector::contains<0xbed8db31519c226c9825a3d182ecf96a660d4dbd76f9d199beb73f470a077b8d::recording_party_role::RecordingPartyRole>(0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::roles<0xbed8db31519c226c9825a3d182ecf96a660d4dbd76f9d199beb73f470a077b8d::recording_party_role::RecordingPartyRole>(&arg3), &v2)
        } else {
            false
        };
        assert!(!v1, 5);
        let v3 = 0x2::object::id<0x63c3ff806ddce83e190441b4f2c9aa39ca3eb4528ce9c9b0d63d6dbd43087e37::party::Party>(arg2);
        let v4 = 0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::uid_mut(arg0, arg1);
        let v5 = RecordingCreditsKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<RecordingCreditsKey>(v4, v5)) {
            let v6 = RecordingCreditsKey{dummy_field: false};
            let v7 = RecordingCredits{credits: 0x2::vec_map::empty<0x2::object::ID, 0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::Credit<0xbed8db31519c226c9825a3d182ecf96a660d4dbd76f9d199beb73f470a077b8d::recording_party_role::RecordingPartyRole>>()};
            0x2::dynamic_field::add<RecordingCreditsKey, RecordingCredits>(v4, v6, v7);
        };
        let v8 = RecordingCreditsKey{dummy_field: false};
        let v9 = 0x2::dynamic_field::borrow_mut<RecordingCreditsKey, RecordingCredits>(v4, v8);
        assert!(0x2::vec_map::length<0x2::object::ID, 0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::Credit<0xbed8db31519c226c9825a3d182ecf96a660d4dbd76f9d199beb73f470a077b8d::recording_party_role::RecordingPartyRole>>(&v9.credits) < 150, 1);
        assert!(!0x2::vec_map::contains<0x2::object::ID, 0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::Credit<0xbed8db31519c226c9825a3d182ecf96a660d4dbd76f9d199beb73f470a077b8d::recording_party_role::RecordingPartyRole>>(&v9.credits, &v3), 2);
        0x2::vec_map::insert<0x2::object::ID, 0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::Credit<0xbed8db31519c226c9825a3d182ecf96a660d4dbd76f9d199beb73f470a077b8d::recording_party_role::RecordingPartyRole>>(&mut v9.credits, v3, arg3);
        let v10 = RecordingCreditAddedEvent{
            recording_id : 0x2::object::id<0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording>(arg0),
            party_id     : v3,
            display_name : *0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::display_name<0xbed8db31519c226c9825a3d182ecf96a660d4dbd76f9d199beb73f470a077b8d::recording_party_role::RecordingPartyRole>(&arg3),
            roles        : *0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::roles<0xbed8db31519c226c9825a3d182ecf96a660d4dbd76f9d199beb73f470a077b8d::recording_party_role::RecordingPartyRole>(&arg3),
        };
        0x2::event::emit<RecordingCreditAddedEvent>(v10);
    }

    public fun credits(arg0: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording) : &0x2::vec_map::VecMap<0x2::object::ID, 0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::Credit<0xbed8db31519c226c9825a3d182ecf96a660d4dbd76f9d199beb73f470a077b8d::recording_party_role::RecordingPartyRole>> {
        &borrow(0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::uid(arg0)).credits
    }

    public fun has_credits(arg0: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording) : bool {
        let v0 = RecordingCreditsKey{dummy_field: false};
        0x2::dynamic_field::exists<RecordingCreditsKey>(0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::uid(arg0), v0)
    }

    fun has_role(arg0: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording, arg1: 0x2::object::ID, arg2: 0xbed8db31519c226c9825a3d182ecf96a660d4dbd76f9d199beb73f470a077b8d::recording_party_role::RecordingPartyRole) : bool {
        if (has_credits(arg0)) {
            let v1 = 0x2::vec_map::try_get<0x2::object::ID, 0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::Credit<0xbed8db31519c226c9825a3d182ecf96a660d4dbd76f9d199beb73f470a077b8d::recording_party_role::RecordingPartyRole>>(&borrow(0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::uid(arg0)).credits, &arg1);
            let v2 = &v1;
            0x1::option::is_some<0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::Credit<0xbed8db31519c226c9825a3d182ecf96a660d4dbd76f9d199beb73f470a077b8d::recording_party_role::RecordingPartyRole>>(v2) && 0x1::vector::contains<0xbed8db31519c226c9825a3d182ecf96a660d4dbd76f9d199beb73f470a077b8d::recording_party_role::RecordingPartyRole>(0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::roles<0xbed8db31519c226c9825a3d182ecf96a660d4dbd76f9d199beb73f470a077b8d::recording_party_role::RecordingPartyRole>(0x1::option::borrow<0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::Credit<0xbed8db31519c226c9825a3d182ecf96a660d4dbd76f9d199beb73f470a077b8d::recording_party_role::RecordingPartyRole>>(v2)), &arg2)
        } else {
            false
        }
    }

    public fun is_featured_artist(arg0: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording, arg1: 0x2::object::ID) : bool {
        has_role(arg0, arg1, 0xbed8db31519c226c9825a3d182ecf96a660d4dbd76f9d199beb73f470a077b8d::recording_party_role::new_featured_role())
    }

    public fun is_primary_artist(arg0: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording, arg1: 0x2::object::ID) : bool {
        has_role(arg0, arg1, 0xbed8db31519c226c9825a3d182ecf96a660d4dbd76f9d199beb73f470a077b8d::recording_party_role::new_primary_role())
    }

    public fun remove_credit(arg0: &mut 0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording, arg1: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::RecordingAdminCap, arg2: 0x2::object::ID) {
        let v0 = 0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::uid_mut(arg0, arg1);
        let v1 = RecordingCreditsKey{dummy_field: false};
        assert!(0x2::dynamic_field::exists<RecordingCreditsKey>(v0, v1), 3);
        let v2 = RecordingCreditsKey{dummy_field: false};
        let v3 = 0x2::dynamic_field::borrow_mut<RecordingCreditsKey, RecordingCredits>(v0, v2);
        assert!(0x2::vec_map::contains<0x2::object::ID, 0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::Credit<0xbed8db31519c226c9825a3d182ecf96a660d4dbd76f9d199beb73f470a077b8d::recording_party_role::RecordingPartyRole>>(&v3.credits, &arg2), 4);
        let (_, _) = 0x2::vec_map::remove<0x2::object::ID, 0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::Credit<0xbed8db31519c226c9825a3d182ecf96a660d4dbd76f9d199beb73f470a077b8d::recording_party_role::RecordingPartyRole>>(&mut v3.credits, &arg2);
        if (0x2::vec_map::is_empty<0x2::object::ID, 0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::Credit<0xbed8db31519c226c9825a3d182ecf96a660d4dbd76f9d199beb73f470a077b8d::recording_party_role::RecordingPartyRole>>(&v3.credits)) {
            let v6 = RecordingCreditsKey{dummy_field: false};
            let RecordingCredits { credits: v7 } = 0x2::dynamic_field::remove<RecordingCreditsKey, RecordingCredits>(v0, v6);
            0x2::vec_map::destroy_empty<0x2::object::ID, 0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::Credit<0xbed8db31519c226c9825a3d182ecf96a660d4dbd76f9d199beb73f470a077b8d::recording_party_role::RecordingPartyRole>>(v7);
        };
        let v8 = RecordingCreditRemovedEvent{
            recording_id : 0x2::object::id<0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording>(arg0),
            party_id     : arg2,
        };
        0x2::event::emit<RecordingCreditRemovedEvent>(v8);
    }

    // decompiled from Move bytecode v7
}

