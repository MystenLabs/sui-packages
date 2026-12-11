module 0x267ebc91493d404211db2724b487969e6c1e1c0523effef40d04280754280109::suipump_love {
    struct SUIPUMP_LOVE has drop {
        dummy_field: bool,
    }

    fun init(arg0: SUIPUMP_LOVE, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::bcs::new(x"044c4f5645075355494c4f56459d01496e737069726564206279206d79207265616c20706574206c6f7665626972642c206e6f7720666c79696e672068696768206f6e2074686520537569206f6365616e2e204e6f20726f61646d61702c206e6f2070726f6d69736573e280946a75737420707572652076696265732c206272696768742066656174686572732c20616e6420636f6d6d756e697479206c6f76652e20f09fa69cf09f92a7224268747470733a2f2f63646e2e73756970756d702e6f72672f69636f6e732f34363534646630353930636463643765336535386630666561363262656636642e706e67");
        let v1 = 0x2::bcs::into_remainder_bytes(v0);
        assert!(0x1::vector::is_empty<u8>(&v1), 0);
        let (v2, v3) = 0x2::coin::create_currency<SUIPUMP_LOVE>(arg0, 6, 0x2::bcs::peel_vec_u8(&mut v0), 0x2::bcs::peel_vec_u8(&mut v0), 0x2::bcs::peel_vec_u8(&mut v0), 0x1::option::some<0x2::url::Url>(0x2::url::new_unsafe_from_bytes(0x2::bcs::peel_vec_u8(&mut v0))), arg1);
        0x2::transfer::public_share_object<0x2::coin::CoinMetadata<SUIPUMP_LOVE>>(v3);
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<SUIPUMP_LOVE>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

