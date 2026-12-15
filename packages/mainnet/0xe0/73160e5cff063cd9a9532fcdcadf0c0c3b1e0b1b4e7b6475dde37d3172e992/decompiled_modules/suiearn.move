module 0xe073160e5cff063cd9a9532fcdcadf0c0c3b1e0b1b4e7b6475dde37d3172e992::suiearn {
    struct SUIEARN has drop {
        dummy_field: bool,
    }

    fun init(arg0: SUIEARN, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin_registry::new_currency_with_otw<SUIEARN>(arg0, 9, 0x1::string::utf8(b"SUI_EARN"), 0x1::string::utf8(b"CURRENT SUI EARN"), 0x1::string::utf8(b"CURRENT SUI EARN"), 0x1::string::utf8(b""), arg1);
        let v2 = v1;
        let v3 = v0;
        0x2::coin_registry::make_supply_fixed_init<SUIEARN>(&mut v3, v2);
        0x2::coin_registry::finalize_and_delete_metadata_cap<SUIEARN>(v3, arg1);
        0x2::transfer::public_transfer<0x2::coin::Coin<SUIEARN>>(0x2::coin::mint<SUIEARN>(&mut v2, 10000000000000000, arg1), 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

