module 0xe4141d095bebcb6b6c6ae4599631e03013c129500cfe75fbe4855ab7ce19f6cb::delivery {
    struct Witness has drop {
        dummy_field: bool,
    }

    struct RecordDeliveredEvent has copy, drop {
        pressing_id: 0x2::object::ID,
        record_id: 0x2::object::ID,
        recipient: address,
    }

    public fun deliver(arg0: &mut 0x4b96fe3442f2f6c4ddde773cbc4768e045e36ec40b024d82cd19b06e083ac188::pressing::Pressing, arg1: &0x4b96fe3442f2f6c4ddde773cbc4768e045e36ec40b024d82cd19b06e083ac188::pressing::PressingAdminCap, arg2: &0x3bcd064395b62c813290bca771571191b97622abc218f9f1ea0bf5bf9369fc03::release_license::ReleaseLicense, arg3: address) {
        let v0 = 0x2::object::id<0x4b96fe3442f2f6c4ddde773cbc4768e045e36ec40b024d82cd19b06e083ac188::pressing::Pressing>(arg0);
        assert!(0x4b96fe3442f2f6c4ddde773cbc4768e045e36ec40b024d82cd19b06e083ac188::pressing::pressing_admin_cap_pressing_id(arg1) == v0, 0);
        let v1 = Witness{dummy_field: false};
        let v2 = 0x4b96fe3442f2f6c4ddde773cbc4768e045e36ec40b024d82cd19b06e083ac188::record::new<Witness>(arg0, arg2, v1);
        let v3 = RecordDeliveredEvent{
            pressing_id : v0,
            record_id   : 0x2::object::id<0x4b96fe3442f2f6c4ddde773cbc4768e045e36ec40b024d82cd19b06e083ac188::record::Record>(&v2),
            recipient   : arg3,
        };
        0x2::event::emit<RecordDeliveredEvent>(v3);
        0x2::transfer::public_transfer<0x4b96fe3442f2f6c4ddde773cbc4768e045e36ec40b024d82cd19b06e083ac188::record::Record>(v2, arg3);
    }

    // decompiled from Move bytecode v7
}

