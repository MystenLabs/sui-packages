module 0x6641f73dd6411ffd01802158dc0ea22cc87dc76fba2672e1c7e4214e9ec9369f::suipump_bfag {
    struct SUIPUMP_BFAG has drop {
        dummy_field: bool,
    }

    fun init(arg0: SUIPUMP_BFAG, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::bcs::new(x"04424641471142727574616c2054686520466167676f744342727574616c20697320746865206269676765737420666167676f74206f6e205375692e204973206b6e6f776e20746f207375636b206469636b20666f72204b4f4c734268747470733a2f2f63646e2e73756970756d702e6f72672f69636f6e732f61346562386131393761653263356539336532383930373931623361613532322e706e67");
        let v1 = 0x2::bcs::into_remainder_bytes(v0);
        assert!(0x1::vector::is_empty<u8>(&v1), 0);
        let (v2, v3) = 0x2::coin::create_currency<SUIPUMP_BFAG>(arg0, 6, 0x2::bcs::peel_vec_u8(&mut v0), 0x2::bcs::peel_vec_u8(&mut v0), 0x2::bcs::peel_vec_u8(&mut v0), 0x1::option::some<0x2::url::Url>(0x2::url::new_unsafe_from_bytes(0x2::bcs::peel_vec_u8(&mut v0))), arg1);
        0x2::transfer::public_share_object<0x2::coin::CoinMetadata<SUIPUMP_BFAG>>(v3);
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<SUIPUMP_BFAG>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

