module 0x7580f5cb74fd148ceebed5b581263f974db4257d8eede8ca4d32808d1d7d408::hbtcearn {
    struct HBTCEARN has drop {
        dummy_field: bool,
    }

    fun init(arg0: HBTCEARN, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin_registry::new_currency_with_otw<HBTCEARN>(arg0, 8, 0x1::string::utf8(b"HBTC_EARN"), 0x1::string::utf8(b"CURRENT HBTC EARN"), 0x1::string::utf8(b"CURRENT HBTC EARN"), 0x1::string::utf8(b""), arg1);
        let v2 = v1;
        let v3 = v0;
        0x2::coin_registry::make_supply_fixed_init<HBTCEARN>(&mut v3, v2);
        0x2::coin_registry::finalize_and_delete_metadata_cap<HBTCEARN>(v3, arg1);
        0x2::transfer::public_transfer<0x2::coin::Coin<HBTCEARN>>(0x2::coin::mint<HBTCEARN>(&mut v2, 1000000000000000, arg1), 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

