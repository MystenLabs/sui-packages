module 0x88801ac37e7f2dc310c62e165b01c931781279a5930c17b285e5345384941e9::cyro {
    struct CYRO has drop {
        dummy_field: bool,
    }

    fun init(arg0: CYRO, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin_registry::new_currency_with_otw<CYRO>(arg0, 6, 0x1::string::utf8(b"CYRO"), 0x1::string::utf8(b"Cyro"), 0x1::string::utf8(b"Cyro is a Web3 cybersecurity project focused on AI-driven security, blockchain forensics, digital asset protection and quantum-inspired security research."), 0x1::string::utf8(b"https://cyro.tr/assets/CyroX.png"), arg1);
        let v2 = v1;
        let v3 = v0;
        0x2::coin_registry::make_supply_fixed_init<CYRO>(&mut v3, v2);
        0x2::transfer::public_transfer<0x2::coin_registry::MetadataCap<CYRO>>(0x2::coin_registry::finalize<CYRO>(v3, arg1), 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0x2::coin::Coin<CYRO>>(0x2::coin::mint<CYRO>(&mut v2, 1000000000000000000, arg1), 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

