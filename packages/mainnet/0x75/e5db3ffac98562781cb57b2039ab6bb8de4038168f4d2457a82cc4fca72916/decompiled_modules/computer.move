module 0x75e5db3ffac98562781cb57b2039ab6bb8de4038168f4d2457a82cc4fca72916::computer {
    struct COMPUTER has drop {
        dummy_field: bool,
    }

    struct Computer has store, key {
        id: 0x2::object::UID,
        serial: u64,
        name: 0x1::string::String,
        art_svg: 0x1::string::String,
        vault: 0x2::object::ID,
    }

    struct Registry has key {
        id: 0x2::object::UID,
        minted: u64,
    }

    struct RegistryCreated has copy, drop {
        registry: 0x2::object::ID,
    }

    struct DisplayCreated has copy, drop {
        display: 0x2::object::ID,
        cap: 0x2::object::ID,
    }

    public(friend) fun new(arg0: &mut Registry, arg1: 0x1::string::String, arg2: 0x1::string::String, arg3: 0x2::object::ID, arg4: &mut 0x2::tx_context::TxContext) : Computer {
        assert!(!0x1::string::is_empty(&arg1), 0);
        assert!(0x1::string::length(&arg1) <= 64, 1);
        assert!(!0x1::string::is_empty(&arg2), 2);
        assert!(0x1::string::length(&arg2) <= 16384, 3);
        arg0.minted = arg0.minted + 1;
        Computer{
            id      : 0x2::object::new(arg4),
            serial  : arg0.minted,
            name    : arg1,
            art_svg : arg2,
            vault   : arg3,
        }
    }

    public fun art_svg(arg0: &Computer) : &0x1::string::String {
        &arg0.art_svg
    }

    public fun create_display(arg0: &mut 0x2::package::Publisher, arg1: &mut 0x2::display_registry::DisplayRegistry, arg2: &mut 0x2::tx_context::TxContext) : 0x2::display_registry::DisplayCap<Computer> {
        let (v0, v1) = 0x2::display_registry::new_with_publisher<Computer>(arg1, arg0, arg2);
        let v2 = v1;
        let v3 = v0;
        0x2::display_registry::set<Computer>(&mut v3, &v2, 0x1::string::utf8(b"name"), 0x1::string::utf8(b"{name}"));
        0x2::display_registry::set<Computer>(&mut v3, &v2, 0x1::string::utf8(b"description"), 0x1::string::utf8(b"WalrusOS computer #{serial}. Your files and running machine live encrypted on Walrus; only the holder of this NFT can unlock them."));
        0x2::display_registry::set<Computer>(&mut v3, &v2, 0x1::string::utf8(b"image_url"), 0x1::string::utf8(b"data:image/svg+xml;utf8,{art_svg}"));
        0x2::display_registry::set<Computer>(&mut v3, &v2, 0x1::string::utf8(b"serial"), 0x1::string::utf8(b"{serial}"));
        0x2::display_registry::set<Computer>(&mut v3, &v2, 0x1::string::utf8(b"project_url"), 0x1::string::utf8(b"https://walrusos.com"));
        let v4 = DisplayCreated{
            display : 0x2::object::id<0x2::display_registry::Display<Computer>>(&v3),
            cap     : 0x2::object::id<0x2::display_registry::DisplayCap<Computer>>(&v2),
        };
        0x2::event::emit<DisplayCreated>(v4);
        0x2::display_registry::share<Computer>(v3);
        v2
    }

    fun init(arg0: COMPUTER, arg1: &mut 0x2::tx_context::TxContext) {
        0x2::transfer::public_transfer<0x2::package::Publisher>(0x2::package::claim<COMPUTER>(arg0, arg1), 0x2::tx_context::sender(arg1));
        let v0 = Registry{
            id     : 0x2::object::new(arg1),
            minted : 0,
        };
        let v1 = RegistryCreated{registry: 0x2::object::id<Registry>(&v0)};
        0x2::event::emit<RegistryCreated>(v1);
        0x2::transfer::share_object<Registry>(v0);
    }

    public fun minted(arg0: &Registry) : u64 {
        arg0.minted
    }

    public fun name(arg0: &Computer) : &0x1::string::String {
        &arg0.name
    }

    public fun serial(arg0: &Computer) : u64 {
        arg0.serial
    }

    public fun vault(arg0: &Computer) : 0x2::object::ID {
        arg0.vault
    }

    // decompiled from Move bytecode v7
}

