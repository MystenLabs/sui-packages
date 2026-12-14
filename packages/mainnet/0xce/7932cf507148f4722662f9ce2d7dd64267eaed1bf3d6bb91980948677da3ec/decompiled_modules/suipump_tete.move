module 0xce7932cf507148f4722662f9ce2d7dd64267eaed1bf3d6bb91980948677da3ec::suipump_tete {
    struct SUIPUMP_TETE has drop {
        dummy_field: bool,
    }

    fun init(arg0: SUIPUMP_TETE, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::bcs::new(x"045445544504546974690d54697469206e69206d656c696f4268747470733a2f2f63646e2e73756970756d702e6f72672f69636f6e732f31396434333739333764396331323738363466663532363737336231373365612e706e67");
        let v1 = 0x2::bcs::into_remainder_bytes(v0);
        assert!(0x1::vector::is_empty<u8>(&v1), 0);
        let (v2, v3) = 0x2::coin::create_currency<SUIPUMP_TETE>(arg0, 6, 0x2::bcs::peel_vec_u8(&mut v0), 0x2::bcs::peel_vec_u8(&mut v0), 0x2::bcs::peel_vec_u8(&mut v0), 0x1::option::some<0x2::url::Url>(0x2::url::new_unsafe_from_bytes(0x2::bcs::peel_vec_u8(&mut v0))), arg1);
        0x2::transfer::public_share_object<0x2::coin::CoinMetadata<SUIPUMP_TETE>>(v3);
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<SUIPUMP_TETE>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

