module 0xb374c2b4b3e23342ed046ed06e029e551ae2d696f42e6a68314f2f0cf3bd54a1::party_genre {
    struct PartyGenreKey has copy, drop, store {
        pos0: 0x2::object::ID,
    }

    struct PartyGenreAddedEvent has copy, drop {
        party_id: 0x2::object::ID,
        genre_id: 0x2::object::ID,
        genre_name: 0x1::string::String,
    }

    struct PartyGenreRemovedEvent has copy, drop {
        party_id: 0x2::object::ID,
        genre_id: 0x2::object::ID,
    }

    public fun add_genre(arg0: &mut 0x63c3ff806ddce83e190441b4f2c9aa39ca3eb4528ce9c9b0d63d6dbd43087e37::party::Party, arg1: &0x63c3ff806ddce83e190441b4f2c9aa39ca3eb4528ce9c9b0d63d6dbd43087e37::party::PartyAdminCap, arg2: &0xb9b00e0f9fb43a612ad0e2ed64debd9b24ccd7b4eae14d3e26d2d19acf1ea2b7::genre::Genre) {
        let v0 = 0x2::object::id<0xb9b00e0f9fb43a612ad0e2ed64debd9b24ccd7b4eae14d3e26d2d19acf1ea2b7::genre::Genre>(arg2);
        let v1 = 0x63c3ff806ddce83e190441b4f2c9aa39ca3eb4528ce9c9b0d63d6dbd43087e37::party::uid_mut(arg0, arg1);
        let v2 = PartyGenreKey{pos0: v0};
        assert!(!0x2::dynamic_field::exists<PartyGenreKey>(v1, v2), 0);
        let v3 = PartyGenreKey{pos0: v0};
        0x2::dynamic_field::add<PartyGenreKey, bool>(v1, v3, true);
        let v4 = PartyGenreAddedEvent{
            party_id   : 0x2::object::id<0x63c3ff806ddce83e190441b4f2c9aa39ca3eb4528ce9c9b0d63d6dbd43087e37::party::Party>(arg0),
            genre_id   : v0,
            genre_name : *0xb9b00e0f9fb43a612ad0e2ed64debd9b24ccd7b4eae14d3e26d2d19acf1ea2b7::genre::name(arg2),
        };
        0x2::event::emit<PartyGenreAddedEvent>(v4);
    }

    public fun has_genre(arg0: &0x63c3ff806ddce83e190441b4f2c9aa39ca3eb4528ce9c9b0d63d6dbd43087e37::party::Party, arg1: 0x2::object::ID) : bool {
        let v0 = PartyGenreKey{pos0: arg1};
        0x2::dynamic_field::exists<PartyGenreKey>(0x63c3ff806ddce83e190441b4f2c9aa39ca3eb4528ce9c9b0d63d6dbd43087e37::party::uid(arg0), v0)
    }

    public fun remove_genre(arg0: &mut 0x63c3ff806ddce83e190441b4f2c9aa39ca3eb4528ce9c9b0d63d6dbd43087e37::party::Party, arg1: &0x63c3ff806ddce83e190441b4f2c9aa39ca3eb4528ce9c9b0d63d6dbd43087e37::party::PartyAdminCap, arg2: 0x2::object::ID) {
        let v0 = 0x63c3ff806ddce83e190441b4f2c9aa39ca3eb4528ce9c9b0d63d6dbd43087e37::party::uid_mut(arg0, arg1);
        let v1 = PartyGenreKey{pos0: arg2};
        assert!(0x2::dynamic_field::exists<PartyGenreKey>(v0, v1), 1);
        let v2 = PartyGenreKey{pos0: arg2};
        0x2::dynamic_field::remove<PartyGenreKey, bool>(v0, v2);
        let v3 = PartyGenreRemovedEvent{
            party_id : 0x2::object::id<0x63c3ff806ddce83e190441b4f2c9aa39ca3eb4528ce9c9b0d63d6dbd43087e37::party::Party>(arg0),
            genre_id : arg2,
        };
        0x2::event::emit<PartyGenreRemovedEvent>(v3);
    }

    // decompiled from Move bytecode v7
}

