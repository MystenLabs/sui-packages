module 0x29fd75d47a5776d692662d252f2b575f1cf37f7fc8a3ab517cbb1814610ad92b::card {
    struct CARD has drop {
        dummy_field: bool,
    }

    struct AdminCap has store, key {
        id: 0x2::object::UID,
    }

    struct AirdropCard has store, key {
        id: 0x2::object::UID,
    }

    fun init(arg0: CARD, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg1);
        0x2::transfer::public_transfer<0x2::package::Publisher>(0x2::package::claim<CARD>(arg0, arg1), v0);
        let v1 = AdminCap{id: 0x2::object::new(arg1)};
        0x2::transfer::transfer<AdminCap>(v1, v0);
    }

    public fun mint_and_transfer(arg0: &AdminCap, arg1: address, arg2: &mut 0x2::tx_context::TxContext) {
        let v0 = AirdropCard{id: 0x2::object::new(arg2)};
        0x2::transfer::public_transfer<AirdropCard>(v0, arg1);
    }

    public fun set_image(arg0: &mut 0x2::display_registry::Display<AirdropCard>, arg1: &0x2::display_registry::DisplayCap<AirdropCard>, arg2: 0x1::string::String) {
        0x2::display_registry::set<AirdropCard>(arg0, arg1, 0x1::string::utf8(b"image_url"), arg2);
    }

    public fun setup_display(arg0: &mut 0x2::display_registry::DisplayRegistry, arg1: &mut 0x2::package::Publisher, arg2: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::display_registry::new_with_publisher<AirdropCard>(arg0, arg1, arg2);
        let v2 = v1;
        let v3 = v0;
        0x2::display_registry::set<AirdropCard>(&mut v3, &v2, 0x1::string::utf8(b"name"), 0x1::string::utf8(b"LOFI x SH Airdrop"));
        0x2::display_registry::set<AirdropCard>(&mut v3, &v2, 0x1::string::utf8(b"description"), 0x1::string::utf8(b"Welcome to the family"));
        0x2::display_registry::set<AirdropCard>(&mut v3, &v2, 0x1::string::utf8(b"image_url"), 0x1::string::utf8(b"https://example.com/lofi-sh-airdrop-placeholder.png"));
        0x2::display_registry::set<AirdropCard>(&mut v3, &v2, 0x1::string::utf8(b"project_url"), 0x1::string::utf8(b"https://x.com/OfficialSHsui"));
        0x2::display_registry::share<AirdropCard>(v3);
        0x2::transfer::public_transfer<0x2::display_registry::DisplayCap<AirdropCard>>(v2, 0x2::tx_context::sender(arg2));
    }

    // decompiled from Move bytecode v7
}

