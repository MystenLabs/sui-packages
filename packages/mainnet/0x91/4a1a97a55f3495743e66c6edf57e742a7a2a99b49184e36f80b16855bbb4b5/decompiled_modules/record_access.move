module 0x914a1a97a55f3495743e66c6edf57e742a7a2a99b49184e36f80b16855bbb4b5::record_access {
    struct RecordAccess has key {
        id: 0x2::object::UID,
        release_id: 0x2::object::ID,
        edition: u16,
        number: u32,
        owner: address,
        claimed_epoch: u64,
    }

    struct RecordAccessKey has copy, drop, store {
        dummy_field: bool,
    }

    struct RecordAccessCreatedEvent has copy, drop {
        record_access_id: 0x2::object::ID,
        record_id: 0x2::object::ID,
        release_id: 0x2::object::ID,
        edition: u16,
        number: u32,
        owner: address,
        claimed_epoch: u64,
    }

    struct RecordAccessClaimedEvent has copy, drop {
        record_access_id: 0x2::object::ID,
        record_id: 0x2::object::ID,
        owner: address,
        claimed_epoch: u64,
    }

    public fun claim(arg0: &mut RecordAccess, arg1: 0x2182822572dd76f40703c7d374ac1f70d8519b2d506b88363067b7d2a4851b82::record::Record, arg2: &mut 0x2::tx_context::TxContext) : 0x2182822572dd76f40703c7d374ac1f70d8519b2d506b88363067b7d2a4851b82::record::Record {
        let v0 = 0x2::object::id<0x2182822572dd76f40703c7d374ac1f70d8519b2d506b88363067b7d2a4851b82::record::Record>(&arg1);
        let v1 = 0x2::object::id<RecordAccess>(arg0);
        assert!(0x2::object::id_to_address(&v1) == derive_address(v0), 0);
        let v2 = 0x2::tx_context::sender(arg2);
        let v3 = 0x2::tx_context::epoch(arg2);
        if (arg0.owner != v2 || arg0.claimed_epoch != v3) {
            arg0.owner = v2;
            arg0.claimed_epoch = v3;
            let v4 = RecordAccessClaimedEvent{
                record_access_id : 0x2::object::id<RecordAccess>(arg0),
                record_id        : v0,
                owner            : v2,
                claimed_epoch    : v3,
            };
            0x2::event::emit<RecordAccessClaimedEvent>(v4);
        };
        arg1
    }

    public fun derive_address(arg0: 0x2::object::ID) : address {
        let v0 = RecordAccessKey{dummy_field: false};
        0x2::derived_object::derive_address<RecordAccessKey>(arg0, v0)
    }

    public fun edition(arg0: &RecordAccess) : u16 {
        arg0.edition
    }

    public fun number(arg0: &RecordAccess) : u32 {
        arg0.number
    }

    public fun release_id(arg0: &RecordAccess) : 0x2::object::ID {
        arg0.release_id
    }

    public fun claimed_epoch(arg0: &RecordAccess) : u64 {
        arg0.claimed_epoch
    }

    public fun new(arg0: 0x2182822572dd76f40703c7d374ac1f70d8519b2d506b88363067b7d2a4851b82::record::Record, arg1: &mut 0x2::tx_context::TxContext) : 0x2182822572dd76f40703c7d374ac1f70d8519b2d506b88363067b7d2a4851b82::record::Record {
        let v0 = 0x2::tx_context::sender(arg1);
        let v1 = 0x2::tx_context::epoch(arg1);
        let v2 = RecordAccessKey{dummy_field: false};
        let v3 = RecordAccess{
            id            : 0x2::derived_object::claim<RecordAccessKey>(0x2182822572dd76f40703c7d374ac1f70d8519b2d506b88363067b7d2a4851b82::record::uid_mut(&mut arg0), v2),
            release_id    : 0x2182822572dd76f40703c7d374ac1f70d8519b2d506b88363067b7d2a4851b82::record::release_id(&arg0),
            edition       : 0x2182822572dd76f40703c7d374ac1f70d8519b2d506b88363067b7d2a4851b82::record::edition(&arg0),
            number        : 0x2182822572dd76f40703c7d374ac1f70d8519b2d506b88363067b7d2a4851b82::record::number(&arg0),
            owner         : v0,
            claimed_epoch : v1,
        };
        let v4 = RecordAccessCreatedEvent{
            record_access_id : 0x2::object::id<RecordAccess>(&v3),
            record_id        : 0x2::object::id<0x2182822572dd76f40703c7d374ac1f70d8519b2d506b88363067b7d2a4851b82::record::Record>(&arg0),
            release_id       : v3.release_id,
            edition          : v3.edition,
            number           : v3.number,
            owner            : v0,
            claimed_epoch    : v1,
        };
        0x2::event::emit<RecordAccessCreatedEvent>(v4);
        0x2::transfer::share_object<RecordAccess>(v3);
        arg0
    }

    public fun owner(arg0: &RecordAccess) : address {
        arg0.owner
    }

    // decompiled from Move bytecode v7
}

