module 0xa8a234e9be2f6963435528cab9816f30601711b6fc17a82cc07c7483578a4086::af_lp_3 {
    struct AF_LP_3 has drop {
        dummy_field: bool,
    }

    fun init(arg0: AF_LP_3, arg1: &mut 0x2::tx_context::TxContext) {
        0x2::transfer::public_transfer<0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::CreatePoolCapV2>(0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::create_pool_cap_and_set_decimals<AF_LP_3>(arg0, b"TPLP3", b"TP Test AF LP 3", b"TradePort test LP receipt (3-coin)", 0x1::option::none<0x2::url::Url>(), 0x1::option::none<vector<u8>>(), false, vector[], 0, arg1), 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

