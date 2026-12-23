module 0xb0a61d65907a660c53c7e401140f5cd7b02f0ff53bf7ecb8340aae10184c8257::fpt1 {
    struct FPT1 has drop {
        dummy_field: bool,
    }

    fun init(arg0: FPT1, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin_registry::new_currency_with_otw<FPT1>(arg0, 6, 0x1::string::utf8(b"FPT1"), 0x1::string::utf8(b"OneFartTest"), 0x1::string::utf8(x"5465737420746f6b656e206c61756e6368696e6720616761696e737420626f7468206f6e6520616e642066617274636f696e2c20746869732077696c6c20626f6e6420696e746f2074776f206c697175696469747920706f6f6c732071756f74656420696e20626f7468206173736574730a0a746869732077696c6c20626f6e6420617420347573642072616973656420287465737420746f6b656e20746f20746573742066756e6374696f6e616c69747929"), 0x1::string::utf8(b"https://cdn.dexscreener.com/cms/images/5fNkF_HjLz1x7Y0e?width=64&height=64&fit=crop&quality=95&format=auto"), arg1);
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<FPT1>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0x2::coin_registry::MetadataCap<FPT1>>(0x2::coin_registry::finalize<FPT1>(v0, arg1), 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

