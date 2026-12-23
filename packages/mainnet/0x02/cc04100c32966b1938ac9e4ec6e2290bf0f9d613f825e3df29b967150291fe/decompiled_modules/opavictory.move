module 0x2cc04100c32966b1938ac9e4ec6e2290bf0f9d613f825e3df29b967150291fe::opavictory {
    struct OPAVICTORY has drop {
        dummy_field: bool,
    }

    fun init(arg0: OPAVICTORY, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin_registry::new_currency_with_otw<OPAVICTORY>(arg0, 9, 0x1::string::utf8(b"OPAVICTORY"), 0x1::string::utf8(b"OPA VICTORY"), 0x1::string::utf8(b"OPA VICTORY: the OPA VICTORY reward token, paired with VICTORY on SuiDex. Fixed supply of 21,000,000."), 0x1::string::utf8(b"https://opavictory.com/brand/opa-victory-mark-512.png"), arg1);
        let v2 = v1;
        let v3 = v0;
        0x2::transfer::public_transfer<0x2::coin::Coin<OPAVICTORY>>(0x2::coin::mint<OPAVICTORY>(&mut v2, 21000000000000000, arg1), 0x2::tx_context::sender(arg1));
        0x2::coin_registry::make_supply_fixed_init<OPAVICTORY>(&mut v3, v2);
        0x2::transfer::public_transfer<0x2::coin_registry::MetadataCap<OPAVICTORY>>(0x2::coin_registry::finalize<OPAVICTORY>(v3, arg1), 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v6
}

