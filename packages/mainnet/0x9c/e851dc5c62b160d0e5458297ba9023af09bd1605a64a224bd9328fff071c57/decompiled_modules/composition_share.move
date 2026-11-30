module 0x9ce851dc5c62b160d0e5458297ba9023af09bd1605a64a224bd9328fff071c57::composition_share {
    struct CompositionSharesIssuedEvent has copy, drop {
        composition_id: 0x2::object::ID,
        issuance_id: 0x2::object::ID,
        supply: u64,
        decimals: u8,
    }

    public fun decimals() : u8 {
        6
    }

    public fun supply() : u64 {
        100000000000000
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

    public fun issue(arg0: &mut 0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::composition::Composition, arg1: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::composition::CompositionAdminCap) : (0x3eec857cdad5345932bc4a3f7f50729a4e4a77ccc155260de78d4b27fea1e972::issuance::Issuance, 0x3eec857cdad5345932bc4a3f7f50729a4e4a77ccc155260de78d4b27fea1e972::share::Share) {
        let (v0, v1) = 0x3eec857cdad5345932bc4a3f7f50729a4e4a77ccc155260de78d4b27fea1e972::issuance::new(0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::composition::uid_mut(arg0, arg1), 100000000000000, 6);
        let v2 = v0;
        let v3 = CompositionSharesIssuedEvent{
            composition_id : 0x2::object::id<0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::composition::Composition>(arg0),
            issuance_id    : 0x2::object::id<0x3eec857cdad5345932bc4a3f7f50729a4e4a77ccc155260de78d4b27fea1e972::issuance::Issuance>(&v2),
            supply         : 100000000000000,
            decimals       : 6,
        };
        0x2::event::emit<CompositionSharesIssuedEvent>(v3);
        (v2, v1)
    }

    // decompiled from Move bytecode v7
}

