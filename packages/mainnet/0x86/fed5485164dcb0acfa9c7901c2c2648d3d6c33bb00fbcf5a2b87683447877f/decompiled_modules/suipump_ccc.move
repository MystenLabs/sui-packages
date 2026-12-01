module 0x86fed5485164dcb0acfa9c7901c2c2648d3d6c33bb00fbcf5a2b87683447877f::suipump_ccc {
    struct SUIPUMP_CCC has drop {
        dummy_field: bool,
    }

    fun init(arg0: SUIPUMP_CCC, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::bcs::new(x"034343431143616c6c2043656e746572204375737379a201476f6f64206e6174757265642066756e206d656d6520617320612073686f7574206f757420746f2074686520477265656e205472656e6368657320666f756e6465722e2053686f7574206f757420746f20426f6f6769652c20646576206f66204f4e452c20666f7220636f696e696e6720746865207068726173652e20506169726564207769746820244f4e45207769746820686f6c64657220726577617264732e4268747470733a2f2f63646e2e73756970756d702e6f72672f69636f6e732f63396138343363376431313265663435356364383136633237363462333832642e706e67");
        let v1 = 0x2::bcs::into_remainder_bytes(v0);
        assert!(0x1::vector::is_empty<u8>(&v1), 0);
        let (v2, v3) = 0x2::coin::create_currency<SUIPUMP_CCC>(arg0, 6, 0x2::bcs::peel_vec_u8(&mut v0), 0x2::bcs::peel_vec_u8(&mut v0), 0x2::bcs::peel_vec_u8(&mut v0), 0x1::option::some<0x2::url::Url>(0x2::url::new_unsafe_from_bytes(0x2::bcs::peel_vec_u8(&mut v0))), arg1);
        0x2::transfer::public_share_object<0x2::coin::CoinMetadata<SUIPUMP_CCC>>(v3);
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<SUIPUMP_CCC>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

