module 0x70456695676c1c8b47481e253ca3d040030565d8062f257115c67a7d440d1c7c::composition_title {
    struct CompositionTitleKey has copy, drop, store {
        dummy_field: bool,
    }

    struct CompositionTitleSetEvent has copy, drop {
        composition_id: 0x2::object::ID,
        title: 0x1::string::String,
    }

    struct CompositionTitleClearedEvent has copy, drop {
        composition_id: 0x2::object::ID,
    }

    public fun clear_title(arg0: &mut 0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::composition::Composition, arg1: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::composition::CompositionAdminCap) {
        let v0 = 0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::composition::uid_mut(arg0, arg1);
        let v1 = CompositionTitleKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<CompositionTitleKey>(v0, v1)) {
            return
        };
        let v2 = CompositionTitleKey{dummy_field: false};
        0x2::dynamic_field::remove<CompositionTitleKey, 0x1::string::String>(v0, v2);
        let v3 = CompositionTitleClearedEvent{composition_id: 0x2::object::id<0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::composition::Composition>(arg0)};
        0x2::event::emit<CompositionTitleClearedEvent>(v3);
    }

    public fun has_title(arg0: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::composition::Composition) : bool {
        let v0 = CompositionTitleKey{dummy_field: false};
        0x2::dynamic_field::exists<CompositionTitleKey>(0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::composition::uid(arg0), v0)
    }

    public fun set_title(arg0: &mut 0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::composition::Composition, arg1: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::composition::CompositionAdminCap, arg2: 0x1::string::String) {
        let v0 = 0x1::string::as_bytes(&arg2);
        assert!(!0x1::vector::is_empty<u8>(v0), 1);
        assert!(0x1::vector::length<u8>(v0) <= 300, 2);
        let v1 = 0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::composition::uid_mut(arg0, arg1);
        let v2 = CompositionTitleKey{dummy_field: false};
        if (0x2::dynamic_field::exists<CompositionTitleKey>(v1, v2)) {
            let v3 = CompositionTitleKey{dummy_field: false};
            let v4 = 0x2::dynamic_field::borrow_mut<CompositionTitleKey, 0x1::string::String>(v1, v3);
            if (*v4 == arg2) {
                return
            };
            *v4 = arg2;
        } else {
            let v5 = CompositionTitleKey{dummy_field: false};
            0x2::dynamic_field::add<CompositionTitleKey, 0x1::string::String>(v1, v5, arg2);
        };
        let v6 = CompositionTitleSetEvent{
            composition_id : 0x2::object::id<0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::composition::Composition>(arg0),
            title          : arg2,
        };
        0x2::event::emit<CompositionTitleSetEvent>(v6);
    }

    public fun title(arg0: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::composition::Composition) : &0x1::string::String {
        assert!(has_title(arg0), 0);
        let v0 = CompositionTitleKey{dummy_field: false};
        0x2::dynamic_field::borrow<CompositionTitleKey, 0x1::string::String>(0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::composition::uid(arg0), v0)
    }

    // decompiled from Move bytecode v7
}

