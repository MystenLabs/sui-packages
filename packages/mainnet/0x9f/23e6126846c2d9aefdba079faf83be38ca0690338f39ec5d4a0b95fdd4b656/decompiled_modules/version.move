module 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::version {
    struct Migrated has copy, drop {
        object_id: 0x2::object::ID,
        from: u64,
        to: u64,
    }

    public(friend) fun assert_current(arg0: u64) {
        assert!(arg0 == 1, 13906834380501876738);
    }

    public(friend) fun current() : u64 {
        1
    }

    public(friend) fun upgrade_from(arg0: 0x2::object::ID, arg1: u64) : u64 {
        assert!(arg1 < 1, 13906834406271811588);
        let v0 = Migrated{
            object_id : arg0,
            from      : arg1,
            to        : 1,
        };
        0x2::event::emit<Migrated>(v0);
        1
    }

    // decompiled from Move bytecode v7
}

