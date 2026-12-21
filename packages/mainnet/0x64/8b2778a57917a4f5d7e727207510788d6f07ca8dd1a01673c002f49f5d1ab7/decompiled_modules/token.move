module 0x648b2778a57917a4f5d7e727207510788d6f07ca8dd1a01673c002f49f5d1ab7::token {
    struct TOKEN has key {
        id: 0x2::object::UID,
    }

    public fun launch(arg0: &mut 0x2::coin_registry::CoinRegistry, arg1: 0x1::string::String, arg2: 0x1::string::String, arg3: 0x1::string::String, arg4: 0x1::string::String, arg5: 0x1::string::String, arg6: 0x1::string::String, arg7: 0x1::string::String, arg8: u8, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin_registry::new_currency<TOKEN>(arg0, 6, arg2, arg1, arg3, arg4, arg10);
        0x144547d2084ea0edba39e704653541872a23fb49a11e36a2d3086b5a7fdb9a7d::curve_mainnet_3::launch<TOKEN>(v0, v1, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10);
    }

    // decompiled from Move bytecode v7
}

