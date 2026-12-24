module 0x68957ea8b38f3f10082011cdc559983496eb7a14a5416e23c54f1bfa3f539edf::suipump_dragon {
    struct SUIPUMP_DRAGON has drop {
        dummy_field: bool,
    }

    fun init(arg0: SUIPUMP_DRAGON, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::bcs::new(x"06445241474f4e0a447261676f6e207375691e647261676f6e2048652072657475726e656420666f7220726576656e67654268747470733a2f2f63646e2e73756970756d702e6f72672f69636f6e732f64386334616335643137313063353035663331396561643063353633623434652e706e67");
        let v1 = 0x2::bcs::into_remainder_bytes(v0);
        assert!(0x1::vector::is_empty<u8>(&v1), 0);
        let (v2, v3) = 0x2::coin::create_currency<SUIPUMP_DRAGON>(arg0, 6, 0x2::bcs::peel_vec_u8(&mut v0), 0x2::bcs::peel_vec_u8(&mut v0), 0x2::bcs::peel_vec_u8(&mut v0), 0x1::option::some<0x2::url::Url>(0x2::url::new_unsafe_from_bytes(0x2::bcs::peel_vec_u8(&mut v0))), arg1);
        0x2::transfer::public_share_object<0x2::coin::CoinMetadata<SUIPUMP_DRAGON>>(v3);
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<SUIPUMP_DRAGON>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

