module 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::origin {
    struct ORIGIN has drop {
        dummy_field: bool,
    }

    fun init(arg0: ORIGIN, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::package::claim<ORIGIN>(arg0, arg1);
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::create_state(&v0, arg1);
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::mood::create_anchor(arg1);
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::puzzle_vault::create(arg1);
        0x2::transfer::public_transfer<0x2::package::Publisher>(v0, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::admin::AdminCap>(0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::mint_admin(arg1), 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

