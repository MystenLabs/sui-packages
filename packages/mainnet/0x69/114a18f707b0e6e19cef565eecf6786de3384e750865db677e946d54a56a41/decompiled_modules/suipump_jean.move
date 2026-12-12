module 0x69114a18f707b0e6e19cef565eecf6786de3384e750865db677e946d54a56a41::suipump_jean {
    struct SUIPUMP_JEAN has drop {
        dummy_field: bool,
    }

    fun init(arg0: SUIPUMP_JEAN, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::bcs::new(x"044a45414e0a4a65616e64656e697969a401546865206f6666696369616c2072656c61756e6368206f66204a65616e64656e6979692e20506169726564207769746820244f4e452e2054726164696e67206665657320676f20746f20686f6c646572737c7c7b2274656c656772616d223a2268747470733a2f2f742e6d652f677265656e7472656e63686573222c2274776974746572223a2268747470733a2f2f782e636f6d2f6a65616e64656e697969737569227d4268747470733a2f2f63646e2e73756970756d702e6f72672f69636f6e732f64653238326334316134646332386265303661316662363336363337376465382e706e67");
        let v1 = 0x2::bcs::into_remainder_bytes(v0);
        assert!(0x1::vector::is_empty<u8>(&v1), 0);
        let (v2, v3) = 0x2::coin::create_currency<SUIPUMP_JEAN>(arg0, 6, 0x2::bcs::peel_vec_u8(&mut v0), 0x2::bcs::peel_vec_u8(&mut v0), 0x2::bcs::peel_vec_u8(&mut v0), 0x1::option::some<0x2::url::Url>(0x2::url::new_unsafe_from_bytes(0x2::bcs::peel_vec_u8(&mut v0))), arg1);
        0x2::transfer::public_share_object<0x2::coin::CoinMetadata<SUIPUMP_JEAN>>(v3);
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<SUIPUMP_JEAN>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

