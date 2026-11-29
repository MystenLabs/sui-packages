module 0x599652f3ad6588bebb68c54672b59a1385cb934fd2fc48dbf9f7dcf3e4414d59::loopump {
    struct AdminCap has store, key {
        id: 0x2::object::UID,
    }

    public fun create_admin_display(arg0: &AdminCap, arg1: &mut 0x2::display_registry::DisplayRegistry, arg2: 0x1::string::String, arg3: 0x1::string::String, arg4: &mut 0x2::tx_context::TxContext) : 0x2::display_registry::DisplayCap<AdminCap> {
        let (v0, v1) = 0x2::display_registry::new<AdminCap>(arg1, 0x1::internal::permit<AdminCap>(), arg4);
        let v2 = v1;
        let v3 = v0;
        0x2::display_registry::set<AdminCap>(&mut v3, &v2, 0x1::string::utf8(b"name"), 0x1::string::utf8(b"LOOPUMP Admin Key"));
        0x2::display_registry::set<AdminCap>(&mut v3, &v2, 0x1::string::utf8(b"description"), 0x1::string::utf8(b"Administration key of LOOPUMP on Sui."));
        0x2::display_registry::set<AdminCap>(&mut v3, &v2, 0x1::string::utf8(b"image_url"), arg2);
        0x2::display_registry::set<AdminCap>(&mut v3, &v2, 0x1::string::utf8(b"project_url"), arg3);
        0x2::display_registry::share<AdminCap>(v3);
        v2
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = AdminCap{id: 0x2::object::new(arg0)};
        0x2::transfer::public_transfer<AdminCap>(v0, 0x2::tx_context::sender(arg0));
    }

    // decompiled from Move bytecode v7
}

