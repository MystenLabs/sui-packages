module 0xc1fddf77794813a09d7ad7fc4c0f80c13768dadee4804da7a6568538ffd4afaf::yeti_climber {
    struct YetiClimber has key {
        id: 0x2::object::UID,
        number: u64,
        minted_at_ms: u64,
    }

    public fun create_display(arg0: &mut 0x2::display_registry::DisplayRegistry, arg1: &mut 0x2::package::Publisher, arg2: 0x1::string::String, arg3: 0x1::string::String, arg4: &mut 0x2::tx_context::TxContext) : 0x2::display_registry::DisplayCap<YetiClimber> {
        let (v0, v1) = 0x2::display_registry::new_with_publisher<YetiClimber>(arg0, arg1, arg4);
        let v2 = v1;
        let v3 = v0;
        0x2::display_registry::set<YetiClimber>(&mut v3, &v2, 0x1::string::utf8(b"name"), 0x1::string::utf8(b"Yeti Climber #{number}"));
        0x2::display_registry::set<YetiClimber>(&mut v3, &v2, 0x1::string::utf8(b"description"), 0x1::string::utf8(b"Ten verified climbs in Yeti Jump. Soulbound: it stays in the wallet that earned it."));
        0x2::display_registry::set<YetiClimber>(&mut v3, &v2, 0x1::string::utf8(b"image_url"), arg2);
        0x2::display_registry::set<YetiClimber>(&mut v3, &v2, 0x1::string::utf8(b"project_url"), arg3);
        0x2::display_registry::share<YetiClimber>(v3);
        v2
    }

    public fun mint_yeti_climber(arg0: &mut 0xc1fddf77794813a09d7ad7fc4c0f80c13768dadee4804da7a6568538ffd4afaf::registry::BadgeRegistry, arg1: vector<u8>, arg2: u64, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0xc1fddf77794813a09d7ad7fc4c0f80c13768dadee4804da7a6568538ffd4afaf::registry::claim(arg0, 0xc1fddf77794813a09d7ad7fc4c0f80c13768dadee4804da7a6568538ffd4afaf::registry::kind_climber(), arg1, arg2, arg3, arg4);
        let v2 = YetiClimber{
            id           : 0x2::object::new(arg4),
            number       : v0,
            minted_at_ms : v1,
        };
        0xc1fddf77794813a09d7ad7fc4c0f80c13768dadee4804da7a6568538ffd4afaf::registry::announce(0x2::object::id<YetiClimber>(&v2), 0x2::tx_context::sender(arg4), 0xc1fddf77794813a09d7ad7fc4c0f80c13768dadee4804da7a6568538ffd4afaf::registry::kind_climber(), v0);
        0x2::transfer::transfer<YetiClimber>(v2, 0x2::tx_context::sender(arg4));
    }

    public fun minted_at_ms(arg0: &YetiClimber) : u64 {
        arg0.minted_at_ms
    }

    public fun number(arg0: &YetiClimber) : u64 {
        arg0.number
    }

    // decompiled from Move bytecode v6
}

