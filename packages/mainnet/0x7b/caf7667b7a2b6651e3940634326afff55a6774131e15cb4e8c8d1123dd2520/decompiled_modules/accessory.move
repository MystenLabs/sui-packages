module 0x7bcaf7667b7a2b6651e3940634326afff55a6774131e15cb4e8c8d1123dd2520::accessory {
    struct NftAccessory has store, key {
        id: 0x2::object::UID,
        slot: 0x1::string::String,
        name: 0x1::string::String,
        image_url: 0x1::string::String,
        bonus: 0x1::string::String,
    }

    public fun new(arg0: 0x1::string::String, arg1: 0x1::string::String, arg2: 0x1::string::String, arg3: 0x1::string::String, arg4: &mut 0x2::tx_context::TxContext) : NftAccessory {
        NftAccessory{
            id        : 0x2::object::new(arg4),
            slot      : arg0,
            name      : arg1,
            image_url : arg2,
            bonus     : arg3,
        }
    }

    public fun bonus(arg0: &NftAccessory) : &0x1::string::String {
        &arg0.bonus
    }

    public fun burn(arg0: NftAccessory) {
        let NftAccessory {
            id        : v0,
            slot      : _,
            name      : _,
            image_url : _,
            bonus     : _,
        } = arg0;
        0x2::object::delete(v0);
    }

    public fun image_url(arg0: &NftAccessory) : &0x1::string::String {
        &arg0.image_url
    }

    public fun name(arg0: &NftAccessory) : &0x1::string::String {
        &arg0.name
    }

    public fun slot(arg0: &NftAccessory) : &0x1::string::String {
        &arg0.slot
    }

    // decompiled from Move bytecode v7
}

