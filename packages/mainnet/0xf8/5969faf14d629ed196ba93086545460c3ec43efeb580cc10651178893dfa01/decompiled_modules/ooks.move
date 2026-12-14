module 0xf85969faf14d629ed196ba93086545460c3ec43efeb580cc10651178893dfa01::ooks {
    struct OOKS has drop {
        dummy_field: bool,
    }

    fun init(arg0: OOKS, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin_registry::new_currency_with_otw<OOKS>(arg0, 6, 0x1::string::utf8(b"OOK"), 0x1::string::utf8(b"Ooks"), 0x1::string::utf8(b"Birthday Ooks token"), 0x1::string::utf8(b"https://i.ibb.co/chdLyYNV/ooks0.png"), arg1);
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<OOKS>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0x2::coin_registry::MetadataCap<OOKS>>(0x2::coin_registry::finalize<OOKS>(v0, arg1), 0x2::tx_context::sender(arg1));
    }

    public fun mint_coin(arg0: &mut 0x2::coin::TreasuryCap<OOKS>, arg1: u64, arg2: address, arg3: &mut 0x2::tx_context::TxContext) {
        0x2::coin::mint_and_transfer<OOKS>(arg0, arg1, arg2, arg3);
    }

    public fun mint_to_balance(arg0: &mut 0x2::coin::TreasuryCap<OOKS>, arg1: u64, arg2: address, arg3: &mut 0x2::tx_context::TxContext) {
        0x2::coin::send_funds<OOKS>(0x2::coin::mint<OOKS>(arg0, arg1, arg3), arg2);
    }

    // decompiled from Move bytecode v7
}

