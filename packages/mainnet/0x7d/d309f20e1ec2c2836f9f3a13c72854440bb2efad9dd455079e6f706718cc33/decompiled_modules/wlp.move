module 0x7dd309f20e1ec2c2836f9f3a13c72854440bb2efad9dd455079e6f706718cc33::wlp {
    struct WLP has drop {
        dummy_field: bool,
    }

    fun init(arg0: WLP, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin::create_currency<WLP>(arg0, 6, b"WLP", b"WaterX test WLP", b"Fake WLP for localnet reproduction", 0x1::option::none<0x2::url::Url>(), arg1);
        0x2::transfer::public_freeze_object<0x2::coin::CoinMetadata<WLP>>(v1);
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<WLP>>(v0, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

