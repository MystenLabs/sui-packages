module 0x507ad97f3153c0c6bd0d351e03d3d540b5eff8781effa01dd983dc7546a6f315::party_featured_pressing {
    struct PartyFeaturedPressingKey has copy, drop, store {
        dummy_field: bool,
    }

    struct PartyFeaturedPressingSetEvent has copy, drop {
        party_id: 0x2::object::ID,
        pressing_id: 0x2::object::ID,
    }

    struct PartyFeaturedPressingClearedEvent has copy, drop {
        party_id: 0x2::object::ID,
    }

    public fun clear_featured_pressing(arg0: &mut 0x63c3ff806ddce83e190441b4f2c9aa39ca3eb4528ce9c9b0d63d6dbd43087e37::party::Party, arg1: &0x63c3ff806ddce83e190441b4f2c9aa39ca3eb4528ce9c9b0d63d6dbd43087e37::party::PartyAdminCap) {
        let v0 = 0x63c3ff806ddce83e190441b4f2c9aa39ca3eb4528ce9c9b0d63d6dbd43087e37::party::uid_mut(arg0, arg1);
        let v1 = PartyFeaturedPressingKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<PartyFeaturedPressingKey>(v0, v1)) {
            return
        };
        let v2 = PartyFeaturedPressingKey{dummy_field: false};
        0x2::dynamic_field::remove<PartyFeaturedPressingKey, 0x2::object::ID>(v0, v2);
        let v3 = PartyFeaturedPressingClearedEvent{party_id: 0x2::object::id<0x63c3ff806ddce83e190441b4f2c9aa39ca3eb4528ce9c9b0d63d6dbd43087e37::party::Party>(arg0)};
        0x2::event::emit<PartyFeaturedPressingClearedEvent>(v3);
    }

    public fun featured_pressing(arg0: &0x63c3ff806ddce83e190441b4f2c9aa39ca3eb4528ce9c9b0d63d6dbd43087e37::party::Party) : 0x1::option::Option<0x2::object::ID> {
        let v0 = PartyFeaturedPressingKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<PartyFeaturedPressingKey>(0x63c3ff806ddce83e190441b4f2c9aa39ca3eb4528ce9c9b0d63d6dbd43087e37::party::uid(arg0), v0)) {
            return 0x1::option::none<0x2::object::ID>()
        };
        let v1 = PartyFeaturedPressingKey{dummy_field: false};
        0x1::option::some<0x2::object::ID>(*0x2::dynamic_field::borrow<PartyFeaturedPressingKey, 0x2::object::ID>(0x63c3ff806ddce83e190441b4f2c9aa39ca3eb4528ce9c9b0d63d6dbd43087e37::party::uid(arg0), v1))
    }

    public fun set_featured_pressing(arg0: &mut 0x63c3ff806ddce83e190441b4f2c9aa39ca3eb4528ce9c9b0d63d6dbd43087e37::party::Party, arg1: &0x63c3ff806ddce83e190441b4f2c9aa39ca3eb4528ce9c9b0d63d6dbd43087e37::party::PartyAdminCap, arg2: &0x2182822572dd76f40703c7d374ac1f70d8519b2d506b88363067b7d2a4851b82::pressing::Pressing) {
        let v0 = 0x2::object::id<0x2182822572dd76f40703c7d374ac1f70d8519b2d506b88363067b7d2a4851b82::pressing::Pressing>(arg2);
        let v1 = 0x63c3ff806ddce83e190441b4f2c9aa39ca3eb4528ce9c9b0d63d6dbd43087e37::party::uid_mut(arg0, arg1);
        let v2 = PartyFeaturedPressingKey{dummy_field: false};
        if (0x2::dynamic_field::exists<PartyFeaturedPressingKey>(v1, v2)) {
            let v3 = PartyFeaturedPressingKey{dummy_field: false};
            let v4 = 0x2::dynamic_field::borrow_mut<PartyFeaturedPressingKey, 0x2::object::ID>(v1, v3);
            if (*v4 == v0) {
                return
            };
            *v4 = v0;
        } else {
            let v5 = PartyFeaturedPressingKey{dummy_field: false};
            0x2::dynamic_field::add<PartyFeaturedPressingKey, 0x2::object::ID>(v1, v5, v0);
        };
        let v6 = PartyFeaturedPressingSetEvent{
            party_id    : 0x2::object::id<0x63c3ff806ddce83e190441b4f2c9aa39ca3eb4528ce9c9b0d63d6dbd43087e37::party::Party>(arg0),
            pressing_id : v0,
        };
        0x2::event::emit<PartyFeaturedPressingSetEvent>(v6);
    }

    // decompiled from Move bytecode v7
}

