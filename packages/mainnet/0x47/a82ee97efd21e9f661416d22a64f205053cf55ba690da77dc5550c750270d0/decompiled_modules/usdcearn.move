module 0x47a82ee97efd21e9f661416d22a64f205053cf55ba690da77dc5550c750270d0::usdcearn {
    struct USDCEARN has drop {
        dummy_field: bool,
    }

    fun init(arg0: USDCEARN, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin_registry::new_currency_with_otw<USDCEARN>(arg0, 6, 0x1::string::utf8(b"USDC_EARN"), 0x1::string::utf8(b"CURRENT USDC EARN"), 0x1::string::utf8(b"CURRENT USDC EARN"), 0x1::string::utf8(b""), arg1);
        let v2 = v1;
        let v3 = v0;
        0x2::coin_registry::make_supply_fixed_init<USDCEARN>(&mut v3, v2);
        0x2::coin_registry::finalize_and_delete_metadata_cap<USDCEARN>(v3, arg1);
        0x2::transfer::public_transfer<0x2::coin::Coin<USDCEARN>>(0x2::coin::mint<USDCEARN>(&mut v2, 10000000000000, arg1), 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

