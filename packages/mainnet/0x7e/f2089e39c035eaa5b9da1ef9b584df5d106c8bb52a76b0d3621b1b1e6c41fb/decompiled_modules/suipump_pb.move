module 0x7ef2089e39c035eaa5b9da1ef9b584df5d106c8bb52a76b0d3621b1b1e6c41fb::suipump_pb {
    struct SUIPUMP_PB has drop {
        dummy_field: bool,
    }

    fun init(arg0: SUIPUMP_PB, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::bcs::new(x"0250420950726520426c617374004268747470733a2f2f63646e2e73756970756d702e6f72672f69636f6e732f64316665643534656437326433643230353464306264363663303533663931332e706e67");
        let v1 = 0x2::bcs::into_remainder_bytes(v0);
        assert!(0x1::vector::is_empty<u8>(&v1), 0);
        let (v2, v3) = 0x2::coin::create_currency<SUIPUMP_PB>(arg0, 6, 0x2::bcs::peel_vec_u8(&mut v0), 0x2::bcs::peel_vec_u8(&mut v0), 0x2::bcs::peel_vec_u8(&mut v0), 0x1::option::some<0x2::url::Url>(0x2::url::new_unsafe_from_bytes(0x2::bcs::peel_vec_u8(&mut v0))), arg1);
        0x2::transfer::public_share_object<0x2::coin::CoinMetadata<SUIPUMP_PB>>(v3);
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<SUIPUMP_PB>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

