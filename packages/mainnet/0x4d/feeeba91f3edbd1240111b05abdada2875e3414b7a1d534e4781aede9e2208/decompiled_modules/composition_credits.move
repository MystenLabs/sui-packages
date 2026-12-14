module 0x4dfeeeba91f3edbd1240111b05abdada2875e3414b7a1d534e4781aede9e2208::composition_credits {
    struct CompositionCredits has store {
        credits: 0x2::vec_map::VecMap<0x2::object::ID, 0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::Credit<0x4dfeeeba91f3edbd1240111b05abdada2875e3414b7a1d534e4781aede9e2208::composition_party_role::CompositionPartyRole>>,
    }

    struct CompositionCreditsKey has copy, drop, store {
        dummy_field: bool,
    }

    struct CompositionCreditAddedEvent has copy, drop {
        composition_id: 0x2::object::ID,
        party_id: 0x2::object::ID,
        display_name: 0x1::string::String,
        roles: vector<0x4dfeeeba91f3edbd1240111b05abdada2875e3414b7a1d534e4781aede9e2208::composition_party_role::CompositionPartyRole>,
    }

    struct CompositionCreditRemovedEvent has copy, drop {
        composition_id: 0x2::object::ID,
        party_id: 0x2::object::ID,
    }

    public fun add_credit(arg0: &mut 0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::composition::Composition, arg1: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::composition::CompositionAdminCap, arg2: &0x63c3ff806ddce83e190441b4f2c9aa39ca3eb4528ce9c9b0d63d6dbd43087e37::party::Party, arg3: 0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::Credit<0x4dfeeeba91f3edbd1240111b05abdada2875e3414b7a1d534e4781aede9e2208::composition_party_role::CompositionPartyRole>) {
        let v0 = 0x2::object::id<0x63c3ff806ddce83e190441b4f2c9aa39ca3eb4528ce9c9b0d63d6dbd43087e37::party::Party>(arg2);
        let v1 = 0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::composition::uid_mut(arg0, arg1);
        let v2 = CompositionCreditsKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<CompositionCreditsKey>(v1, v2)) {
            let v3 = CompositionCreditsKey{dummy_field: false};
            let v4 = CompositionCredits{credits: 0x2::vec_map::empty<0x2::object::ID, 0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::Credit<0x4dfeeeba91f3edbd1240111b05abdada2875e3414b7a1d534e4781aede9e2208::composition_party_role::CompositionPartyRole>>()};
            0x2::dynamic_field::add<CompositionCreditsKey, CompositionCredits>(v1, v3, v4);
        };
        let v5 = CompositionCreditsKey{dummy_field: false};
        let v6 = 0x2::dynamic_field::borrow_mut<CompositionCreditsKey, CompositionCredits>(v1, v5);
        assert!(0x2::vec_map::length<0x2::object::ID, 0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::Credit<0x4dfeeeba91f3edbd1240111b05abdada2875e3414b7a1d534e4781aede9e2208::composition_party_role::CompositionPartyRole>>(&v6.credits) < 50, 0);
        assert!(!0x2::vec_map::contains<0x2::object::ID, 0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::Credit<0x4dfeeeba91f3edbd1240111b05abdada2875e3414b7a1d534e4781aede9e2208::composition_party_role::CompositionPartyRole>>(&v6.credits, &v0), 1);
        0x2::vec_map::insert<0x2::object::ID, 0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::Credit<0x4dfeeeba91f3edbd1240111b05abdada2875e3414b7a1d534e4781aede9e2208::composition_party_role::CompositionPartyRole>>(&mut v6.credits, v0, arg3);
        let v7 = CompositionCreditAddedEvent{
            composition_id : 0x2::object::id<0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::composition::Composition>(arg0),
            party_id       : v0,
            display_name   : *0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::display_name<0x4dfeeeba91f3edbd1240111b05abdada2875e3414b7a1d534e4781aede9e2208::composition_party_role::CompositionPartyRole>(&arg3),
            roles          : *0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::roles<0x4dfeeeba91f3edbd1240111b05abdada2875e3414b7a1d534e4781aede9e2208::composition_party_role::CompositionPartyRole>(&arg3),
        };
        0x2::event::emit<CompositionCreditAddedEvent>(v7);
    }

    public fun credits(arg0: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::composition::Composition) : &0x2::vec_map::VecMap<0x2::object::ID, 0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::Credit<0x4dfeeeba91f3edbd1240111b05abdada2875e3414b7a1d534e4781aede9e2208::composition_party_role::CompositionPartyRole>> {
        let v0 = CompositionCreditsKey{dummy_field: false};
        assert!(0x2::dynamic_field::exists<CompositionCreditsKey>(0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::composition::uid(arg0), v0), 2);
        let v1 = CompositionCreditsKey{dummy_field: false};
        &0x2::dynamic_field::borrow<CompositionCreditsKey, CompositionCredits>(0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::composition::uid(arg0), v1).credits
    }

    public fun has_credits(arg0: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::composition::Composition) : bool {
        let v0 = CompositionCreditsKey{dummy_field: false};
        0x2::dynamic_field::exists<CompositionCreditsKey>(0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::composition::uid(arg0), v0)
    }

    public fun remove_credit(arg0: &mut 0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::composition::Composition, arg1: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::composition::CompositionAdminCap, arg2: 0x2::object::ID) {
        let v0 = 0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::composition::uid_mut(arg0, arg1);
        let v1 = CompositionCreditsKey{dummy_field: false};
        assert!(0x2::dynamic_field::exists<CompositionCreditsKey>(v0, v1), 2);
        let v2 = CompositionCreditsKey{dummy_field: false};
        let v3 = 0x2::dynamic_field::borrow_mut<CompositionCreditsKey, CompositionCredits>(v0, v2);
        assert!(0x2::vec_map::contains<0x2::object::ID, 0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::Credit<0x4dfeeeba91f3edbd1240111b05abdada2875e3414b7a1d534e4781aede9e2208::composition_party_role::CompositionPartyRole>>(&v3.credits, &arg2), 3);
        let (_, _) = 0x2::vec_map::remove<0x2::object::ID, 0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::Credit<0x4dfeeeba91f3edbd1240111b05abdada2875e3414b7a1d534e4781aede9e2208::composition_party_role::CompositionPartyRole>>(&mut v3.credits, &arg2);
        if (0x2::vec_map::is_empty<0x2::object::ID, 0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::Credit<0x4dfeeeba91f3edbd1240111b05abdada2875e3414b7a1d534e4781aede9e2208::composition_party_role::CompositionPartyRole>>(&v3.credits)) {
            let v6 = CompositionCreditsKey{dummy_field: false};
            let CompositionCredits { credits: v7 } = 0x2::dynamic_field::remove<CompositionCreditsKey, CompositionCredits>(v0, v6);
            0x2::vec_map::destroy_empty<0x2::object::ID, 0xd130ab7ef0625ca1483a573aaba127d2cb650786b200c7ea50f12a64cc8c433::credit::Credit<0x4dfeeeba91f3edbd1240111b05abdada2875e3414b7a1d534e4781aede9e2208::composition_party_role::CompositionPartyRole>>(v7);
        };
        let v8 = CompositionCreditRemovedEvent{
            composition_id : 0x2::object::id<0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::composition::Composition>(arg0),
            party_id       : arg2,
        };
        0x2::event::emit<CompositionCreditRemovedEvent>(v8);
    }

    // decompiled from Move bytecode v7
}

