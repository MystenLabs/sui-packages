module 0xa8cf970d17d8eccbc366c819034d93a3301af7b30759fb925cd1c00cbb2bb2ac::identity_display {
    struct IDENTITY_DISPLAY has drop {
        dummy_field: bool,
    }

    struct DisplaySetup has key {
        id: 0x2::object::UID,
        publisher: 0x2::package::Publisher,
    }

    struct DisplayEditor has key {
        id: 0x2::object::UID,
        cap: 0x2::display_registry::DisplayCap<0xa8cf970d17d8eccbc366c819034d93a3301af7b30759fb925cd1c00cbb2bb2ac::identity::BrickhouseIdentity>,
    }

    fun init(arg0: IDENTITY_DISPLAY, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = DisplaySetup{
            id        : 0x2::object::new(arg1),
            publisher : 0x2::package::claim<IDENTITY_DISPLAY>(arg0, arg1),
        };
        0x2::transfer::transfer<DisplaySetup>(v0, 0x2::tx_context::sender(arg1));
    }

    fun literal(arg0: 0x1::string::String) : 0x1::string::String {
        let v0 = 0x1::string::as_bytes(&arg0);
        let v1 = if (!0x1::string::is_empty(&arg0)) {
            let v2 = 123;
            if (!0x1::vector::contains<u8>(v0, &v2)) {
                let v3 = 125;
                if (!0x1::vector::contains<u8>(v0, &v3)) {
                    let v4 = 92;
                    !0x1::vector::contains<u8>(v0, &v4)
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 0);
        arg0
    }

    public fun register(arg0: DisplaySetup, arg1: &mut 0x2::display_registry::DisplayRegistry, arg2: 0x1::string::String, arg3: 0x1::string::String, arg4: 0x1::string::String, arg5: &mut 0x2::tx_context::TxContext) {
        let DisplaySetup {
            id        : v0,
            publisher : v1,
        } = arg0;
        let v2 = v1;
        let (v3, v4) = 0x2::display_registry::new_with_publisher<0xa8cf970d17d8eccbc366c819034d93a3301af7b30759fb925cd1c00cbb2bb2ac::identity::BrickhouseIdentity>(arg1, &mut v2, arg5);
        let v5 = v3;
        0x2::object::delete(v0);
        0x2::package::burn_publisher(v2);
        let v6 = DisplayEditor{
            id  : 0x2::object::new(arg5),
            cap : v4,
        };
        let v7 = &mut v6;
        let v8 = &mut v5;
        update(v7, v8, arg2, arg3, arg4);
        0x2::display_registry::share<0xa8cf970d17d8eccbc366c819034d93a3301af7b30759fb925cd1c00cbb2bb2ac::identity::BrickhouseIdentity>(v5);
        0x2::transfer::transfer<DisplayEditor>(v6, 0x2::tx_context::sender(arg5));
    }

    public fun transfer_editor(arg0: DisplayEditor, arg1: address) {
        0x2::transfer::transfer<DisplayEditor>(arg0, arg1);
    }

    public fun update(arg0: &mut DisplayEditor, arg1: &mut 0x2::display_registry::Display<0xa8cf970d17d8eccbc366c819034d93a3301af7b30759fb925cd1c00cbb2bb2ac::identity::BrickhouseIdentity>, arg2: 0x1::string::String, arg3: 0x1::string::String, arg4: 0x1::string::String) {
        let v0 = 0x1::string::utf8(b"https://");
        let v1 = 0x1::string::utf8(b"ipfs://");
        let v2 = 0x1::string::as_bytes(&arg4);
        let v3 = if (0x1::string::index_of(&arg4, &v0) == 0 && 0x1::vector::length<u8>(v2) > 0x1::string::length(&v0) || 0x1::string::index_of(&arg4, &v1) == 0 && 0x1::vector::length<u8>(v2) > 0x1::string::length(&v1)) {
            let v4 = 64;
            if (!0x1::vector::contains<u8>(v2, &v4)) {
                let v5 = 63;
                if (!0x1::vector::contains<u8>(v2, &v5)) {
                    let v6 = 35;
                    !0x1::vector::contains<u8>(v2, &v6)
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v3, 1);
        0x2::display_registry::set<0xa8cf970d17d8eccbc366c819034d93a3301af7b30759fb925cd1c00cbb2bb2ac::identity::BrickhouseIdentity>(arg1, &arg0.cap, 0x1::string::utf8(b"name"), literal(arg2));
        0x2::display_registry::set<0xa8cf970d17d8eccbc366c819034d93a3301af7b30759fb925cd1c00cbb2bb2ac::identity::BrickhouseIdentity>(arg1, &arg0.cap, 0x1::string::utf8(b"description"), literal(arg3));
        0x2::display_registry::set<0xa8cf970d17d8eccbc366c819034d93a3301af7b30759fb925cd1c00cbb2bb2ac::identity::BrickhouseIdentity>(arg1, &arg0.cap, 0x1::string::utf8(b"image_url"), literal(arg4));
    }

    // decompiled from Move bytecode v7
}

