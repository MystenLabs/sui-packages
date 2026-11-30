module 0x3eec857cdad5345932bc4a3f7f50729a4e4a77ccc155260de78d4b27fea1e972::issuance {
    struct Issuance has key {
        id: 0x2::object::UID,
        parent_id: 0x2::object::ID,
        supply: u64,
        decimals: u8,
    }

    struct IssuanceKey has copy, drop, store {
        dummy_field: bool,
    }

    struct IssuanceCreatedEvent has copy, drop {
        issuance_id: 0x2::object::ID,
        parent_id: 0x2::object::ID,
        supply: u64,
        decimals: u8,
    }

    public fun derive_address(arg0: 0x2::object::ID) : address {
        let v0 = IssuanceKey{dummy_field: false};
        0x2::derived_object::derive_address<IssuanceKey>(arg0, v0)
    }

    public fun decimals(arg0: &Issuance) : u8 {
        arg0.decimals
    }

    public fun freeze_issuance(arg0: Issuance) {
        0x2::transfer::freeze_object<Issuance>(arg0);
    }

    public fun new(arg0: &mut 0x2::object::UID, arg1: u64, arg2: u8) : (Issuance, 0x3eec857cdad5345932bc4a3f7f50729a4e4a77ccc155260de78d4b27fea1e972::share::Share) {
        assert!(arg1 > 0, 0);
        let v0 = IssuanceKey{dummy_field: false};
        let v1 = Issuance{
            id        : 0x2::derived_object::claim<IssuanceKey>(arg0, v0),
            parent_id : 0x2::object::uid_to_inner(arg0),
            supply    : arg1,
            decimals  : arg2,
        };
        let v2 = 0x2::object::id<Issuance>(&v1);
        let v3 = IssuanceCreatedEvent{
            issuance_id : v2,
            parent_id   : v1.parent_id,
            supply      : arg1,
            decimals    : arg2,
        };
        0x2::event::emit<IssuanceCreatedEvent>(v3);
        (v1, 0x3eec857cdad5345932bc4a3f7f50729a4e4a77ccc155260de78d4b27fea1e972::share::new(v2, arg1))
    }

    public fun parent_id(arg0: &Issuance) : 0x2::object::ID {
        arg0.parent_id
    }

    public fun supply(arg0: &Issuance) : u64 {
        arg0.supply
    }

    public fun zero(arg0: &Issuance) : 0x3eec857cdad5345932bc4a3f7f50729a4e4a77ccc155260de78d4b27fea1e972::share::Share {
        0x3eec857cdad5345932bc4a3f7f50729a4e4a77ccc155260de78d4b27fea1e972::share::zero(0x2::object::id<Issuance>(arg0))
    }

    // decompiled from Move bytecode v7
}

