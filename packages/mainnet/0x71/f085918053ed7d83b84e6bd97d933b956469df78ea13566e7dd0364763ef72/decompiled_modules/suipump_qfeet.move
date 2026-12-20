module 0x71f085918053ed7d83b84e6bd97d933b956469df78ea13566e7dd0364763ef72::suipump_qfeet {
    struct SUIPUMP_QFEET has drop {
        dummy_field: bool,
    }

    fun init(arg0: SUIPUMP_QFEET, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::bcs::new(x"0551464545540c5175616e74756d204665657451546865206669727374205175616e74756d20736166652066656574206f6e207375697c7c7b2274656c656772616d223a2268747470733a2f2f742e6d652f2b314161303445654e45615668596a4668227d4268747470733a2f2f63646e2e73756970756d702e6f72672f69636f6e732f62663337613731643066363065343235356164333065313930636264663439382e706e67");
        let v1 = 0x2::bcs::into_remainder_bytes(v0);
        assert!(0x1::vector::is_empty<u8>(&v1), 0);
        let (v2, v3) = 0x2::coin::create_currency<SUIPUMP_QFEET>(arg0, 6, 0x2::bcs::peel_vec_u8(&mut v0), 0x2::bcs::peel_vec_u8(&mut v0), 0x2::bcs::peel_vec_u8(&mut v0), 0x1::option::some<0x2::url::Url>(0x2::url::new_unsafe_from_bytes(0x2::bcs::peel_vec_u8(&mut v0))), arg1);
        0x2::transfer::public_share_object<0x2::coin::CoinMetadata<SUIPUMP_QFEET>>(v3);
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<SUIPUMP_QFEET>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

