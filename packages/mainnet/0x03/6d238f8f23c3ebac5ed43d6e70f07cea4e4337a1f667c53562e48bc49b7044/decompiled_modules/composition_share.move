module 0x36d238f8f23c3ebac5ed43d6e70f07cea4e4337a1f667c53562e48bc49b7044::composition_share {
    struct CompositionSharesIssuedEvent has copy, drop {
        composition_id: 0x2::object::ID,
        issuance_id: 0x2::object::ID,
        supply: u64,
        decimals: u8,
    }

    public fun decimals() : u8 {
        6
    }

    public fun is_issuance(arg0: &0x3eec857cdad5345932bc4a3f7f50729a4e4a77ccc155260de78d4b27fea1e972::issuance::Issuance, arg1: 0x2::object::ID) : bool {
        if (0x3eec857cdad5345932bc4a3f7f50729a4e4a77ccc155260de78d4b27fea1e972::issuance::parent_id(arg0) == arg1) {
            if (0x3eec857cdad5345932bc4a3f7f50729a4e4a77ccc155260de78d4b27fea1e972::issuance::supply(arg0) == 100000000000000) {
                0x3eec857cdad5345932bc4a3f7f50729a4e4a77ccc155260de78d4b27fea1e972::issuance::decimals(arg0) == 6
            } else {
                false
            }
        } else {
            false
        }
    }

    public fun issue(arg0: &mut 0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::composition::Composition, arg1: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::composition::CompositionAdminCap) : (0x3eec857cdad5345932bc4a3f7f50729a4e4a77ccc155260de78d4b27fea1e972::issuance::Issuance, 0x3eec857cdad5345932bc4a3f7f50729a4e4a77ccc155260de78d4b27fea1e972::share::Share) {
        let (v0, v1) = 0x3eec857cdad5345932bc4a3f7f50729a4e4a77ccc155260de78d4b27fea1e972::issuance::new(0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::composition::uid_mut(arg0, arg1), 100000000000000, 6);
        let v2 = v0;
        let v3 = CompositionSharesIssuedEvent{
            composition_id : 0x2::object::id<0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::composition::Composition>(arg0),
            issuance_id    : 0x2::object::id<0x3eec857cdad5345932bc4a3f7f50729a4e4a77ccc155260de78d4b27fea1e972::issuance::Issuance>(&v2),
            supply         : 100000000000000,
            decimals       : 6,
        };
        0x2::event::emit<CompositionSharesIssuedEvent>(v3);
        (v2, v1)
    }

    public fun supply() : u64 {
        100000000000000
    }

    // decompiled from Move bytecode v7
}

