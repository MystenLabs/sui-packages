module 0x841b587202eeb5abd0cc51effd5193950ffef185aba86a6ffef452c552ca3ee6::record_access {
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

    public fun claim(arg0: &mut RecordAccess, arg1: 0x4b96fe3442f2f6c4ddde773cbc4768e045e36ec40b024d82cd19b06e083ac188::record::Record, arg2: &mut 0x2::tx_context::TxContext) : 0x4b96fe3442f2f6c4ddde773cbc4768e045e36ec40b024d82cd19b06e083ac188::record::Record {
        let v0 = 0x2::object::id<0x4b96fe3442f2f6c4ddde773cbc4768e045e36ec40b024d82cd19b06e083ac188::record::Record>(&arg1);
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

    public fun new(arg0: 0x4b96fe3442f2f6c4ddde773cbc4768e045e36ec40b024d82cd19b06e083ac188::record::Record, arg1: &mut 0x2::tx_context::TxContext) : 0x4b96fe3442f2f6c4ddde773cbc4768e045e36ec40b024d82cd19b06e083ac188::record::Record {
        let v0 = 0x2::tx_context::sender(arg1);
        let v1 = 0x2::tx_context::epoch(arg1);
        let v2 = RecordAccessKey{dummy_field: false};
        let v3 = RecordAccess{
            id            : 0x2::derived_object::claim<RecordAccessKey>(0x4b96fe3442f2f6c4ddde773cbc4768e045e36ec40b024d82cd19b06e083ac188::record::uid_mut(&mut arg0), v2),
            release_id    : 0x4b96fe3442f2f6c4ddde773cbc4768e045e36ec40b024d82cd19b06e083ac188::record::release_id(&arg0),
            edition       : 0x4b96fe3442f2f6c4ddde773cbc4768e045e36ec40b024d82cd19b06e083ac188::record::edition(&arg0),
            number        : 0x4b96fe3442f2f6c4ddde773cbc4768e045e36ec40b024d82cd19b06e083ac188::record::number(&arg0),
            owner         : v0,
            claimed_epoch : v1,
        };
        let v4 = RecordAccessCreatedEvent{
            record_access_id : 0x2::object::id<RecordAccess>(&v3),
            record_id        : 0x2::object::id<0x4b96fe3442f2f6c4ddde773cbc4768e045e36ec40b024d82cd19b06e083ac188::record::Record>(&arg0),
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

