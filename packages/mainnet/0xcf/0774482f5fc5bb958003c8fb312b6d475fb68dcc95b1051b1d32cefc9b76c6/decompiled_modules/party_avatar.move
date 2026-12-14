module 0xcf0774482f5fc5bb958003c8fb312b6d475fb68dcc95b1051b1d32cefc9b76c6::party_avatar {
    struct PartyAvatarKey has copy, drop, store {
        dummy_field: bool,
    }

    struct PartyAvatarSetEvent has copy, drop {
        party_id: 0x2::object::ID,
        blob_id: u256,
    }

    struct PartyAvatarClearedEvent has copy, drop {
        party_id: 0x2::object::ID,
    }

    public fun avatar(arg0: &0x63c3ff806ddce83e190441b4f2c9aa39ca3eb4528ce9c9b0d63d6dbd43087e37::party::Party) : u256 {
        assert!(has_avatar(arg0), 0);
        let v0 = PartyAvatarKey{dummy_field: false};
        *0x2::dynamic_field::borrow<PartyAvatarKey, u256>(0x63c3ff806ddce83e190441b4f2c9aa39ca3eb4528ce9c9b0d63d6dbd43087e37::party::uid(arg0), v0)
    }

    public fun clear_avatar(arg0: &mut 0x63c3ff806ddce83e190441b4f2c9aa39ca3eb4528ce9c9b0d63d6dbd43087e37::party::Party, arg1: &0x63c3ff806ddce83e190441b4f2c9aa39ca3eb4528ce9c9b0d63d6dbd43087e37::party::PartyAdminCap) {
        let v0 = 0x63c3ff806ddce83e190441b4f2c9aa39ca3eb4528ce9c9b0d63d6dbd43087e37::party::uid_mut(arg0, arg1);
        let v1 = PartyAvatarKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<PartyAvatarKey>(v0, v1)) {
            return
        };
        let v2 = PartyAvatarKey{dummy_field: false};
        0x2::dynamic_field::remove<PartyAvatarKey, u256>(v0, v2);
        let v3 = PartyAvatarClearedEvent{party_id: 0x2::object::id<0x63c3ff806ddce83e190441b4f2c9aa39ca3eb4528ce9c9b0d63d6dbd43087e37::party::Party>(arg0)};
        0x2::event::emit<PartyAvatarClearedEvent>(v3);
    }

    public fun has_avatar(arg0: &0x63c3ff806ddce83e190441b4f2c9aa39ca3eb4528ce9c9b0d63d6dbd43087e37::party::Party) : bool {
        let v0 = PartyAvatarKey{dummy_field: false};
        0x2::dynamic_field::exists<PartyAvatarKey>(0x63c3ff806ddce83e190441b4f2c9aa39ca3eb4528ce9c9b0d63d6dbd43087e37::party::uid(arg0), v0)
    }

    public fun set_avatar(arg0: &mut 0x63c3ff806ddce83e190441b4f2c9aa39ca3eb4528ce9c9b0d63d6dbd43087e37::party::Party, arg1: &0x63c3ff806ddce83e190441b4f2c9aa39ca3eb4528ce9c9b0d63d6dbd43087e37::party::PartyAdminCap, arg2: u256) {
        let v0 = 0x63c3ff806ddce83e190441b4f2c9aa39ca3eb4528ce9c9b0d63d6dbd43087e37::party::uid_mut(arg0, arg1);
        let v1 = PartyAvatarKey{dummy_field: false};
        if (0x2::dynamic_field::exists<PartyAvatarKey>(v0, v1)) {
            let v2 = PartyAvatarKey{dummy_field: false};
            let v3 = 0x2::dynamic_field::borrow_mut<PartyAvatarKey, u256>(v0, v2);
            if (*v3 == arg2) {
                return
            };
            *v3 = arg2;
        } else {
            let v4 = PartyAvatarKey{dummy_field: false};
            0x2::dynamic_field::add<PartyAvatarKey, u256>(v0, v4, arg2);
        };
        let v5 = PartyAvatarSetEvent{
            party_id : 0x2::object::id<0x63c3ff806ddce83e190441b4f2c9aa39ca3eb4528ce9c9b0d63d6dbd43087e37::party::Party>(arg0),
            blob_id  : arg2,
        };
        0x2::event::emit<PartyAvatarSetEvent>(v5);
    }

    // decompiled from Move bytecode v7
}

