module 0xaefb21cbd39dffc3e7c147f4f4362346875cc6f5809105edaa3b35a843882e9e::OFFER {
    struct AdminCap has store, key {
        id: 0x2::object::UID,
    }

    struct Offer has key {
        id: 0x2::object::UID,
        name: 0x1::string::String,
        description: 0x1::string::String,
        url: 0x1::string::String,
    }

    struct OFFER has drop {
        dummy_field: bool,
    }

    struct MintNFTEvent has copy, drop {
        object_id: 0x2::object::ID,
        creator: address,
        name: 0x1::string::String,
        recipient: address,
    }

    public fun burn(arg0: Offer) {
        let Offer {
            id          : v0,
            name        : _,
            description : _,
            url         : _,
        } = arg0;
        0x2::object::delete(v0);
    }

    fun checked_string(arg0: vector<u8>, arg1: u64, arg2: u64) : 0x1::string::String {
        assert!(0x1::vector::length<u8>(&arg0) <= arg1, arg2);
        let v0 = 0x1::string::try_utf8(arg0);
        assert!(0x1::option::is_some<0x1::string::String>(&v0), 5);
        0x1::option::destroy_some<0x1::string::String>(v0)
    }

    public fun destroy_cap(arg0: AdminCap) {
        let AdminCap { id: v0 } = arg0;
        0x2::object::delete(v0);
    }

    fun init(arg0: OFFER, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg1);
        0x2::transfer::public_transfer<0x2::package::Publisher>(0x2::package::claim<OFFER>(arg0, arg1), v0);
        let v1 = AdminCap{id: 0x2::object::new(arg1)};
        0x2::transfer::public_transfer<AdminCap>(v1, v0);
    }

    public fun mint(arg0: &AdminCap, arg1: vector<u8>, arg2: vector<u8>, arg3: vector<u8>, arg4: address, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(!0x1::vector::is_empty<u8>(&arg1), 1);
        assert!(arg4 != @0x0, 6);
        let v0 = Offer{
            id          : 0x2::object::new(arg5),
            name        : checked_string(arg1, 400, 2),
            description : checked_string(arg2, 1000, 3),
            url         : checked_string(arg3, 400, 4),
        };
        let v1 = MintNFTEvent{
            object_id : 0x2::object::uid_to_inner(&v0.id),
            creator   : 0x2::tx_context::sender(arg5),
            name      : v0.name,
            recipient : arg4,
        };
        0x2::event::emit<MintNFTEvent>(v1);
        0x2::transfer::transfer<Offer>(v0, arg4);
    }

    public fun setup_display(arg0: &mut 0x2::display_registry::DisplayRegistry, arg1: &mut 0x2::package::Publisher, arg2: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::display_registry::new_with_publisher<Offer>(arg0, arg1, arg2);
        let v2 = v1;
        let v3 = v0;
        0x2::display_registry::set<Offer>(&mut v3, &v2, 0x1::string::utf8(b"name"), 0x1::string::utf8(b"{name}"));
        0x2::display_registry::set<Offer>(&mut v3, &v2, 0x1::string::utf8(b"description"), 0x1::string::utf8(b"{description}"));
        0x2::display_registry::set<Offer>(&mut v3, &v2, 0x1::string::utf8(b"image_url"), 0x1::string::utf8(b"{url}"));
        0x2::display_registry::share<Offer>(v3);
        0x2::transfer::public_transfer<0x2::display_registry::DisplayCap<Offer>>(v2, 0x2::tx_context::sender(arg2));
    }

    // decompiled from Move bytecode v7
}

