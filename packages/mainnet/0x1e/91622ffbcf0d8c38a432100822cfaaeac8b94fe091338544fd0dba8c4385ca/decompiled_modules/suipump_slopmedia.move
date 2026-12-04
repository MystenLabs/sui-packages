module 0x1e91622ffbcf0d8c38a432100822cfaaeac8b94fe091338544fd0dba8c4385ca::suipump_slopmedia {
    struct SUIPUMP_SLOPMEDIA has drop {
        dummy_field: bool,
    }

    fun init(arg0: SUIPUMP_SLOPMEDIA, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::bcs::new(x"09534c4f504d45444941064150455345593c596f75722066656c6c6f7720736c6f70206d656469612e7c7c7b2274776974746572223a2268747470733a2f2f782e636f6d2f6170657365795f227d4268747470733a2f2f63646e2e73756970756d702e6f72672f69636f6e732f64333862353363633135343537333534393831643961323635363665326434362e706e67");
        let v1 = 0x2::bcs::into_remainder_bytes(v0);
        assert!(0x1::vector::is_empty<u8>(&v1), 0);
        let (v2, v3) = 0x2::coin::create_currency<SUIPUMP_SLOPMEDIA>(arg0, 6, 0x2::bcs::peel_vec_u8(&mut v0), 0x2::bcs::peel_vec_u8(&mut v0), 0x2::bcs::peel_vec_u8(&mut v0), 0x1::option::some<0x2::url::Url>(0x2::url::new_unsafe_from_bytes(0x2::bcs::peel_vec_u8(&mut v0))), arg1);
        0x2::transfer::public_share_object<0x2::coin::CoinMetadata<SUIPUMP_SLOPMEDIA>>(v3);
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<SUIPUMP_SLOPMEDIA>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

