module 0x738b7d0de1fec440745065e332dd9837869939363e6c3e82b0fdf9352e62d33e::bs_navi {
    struct BS_NAVI has drop {
        dummy_field: bool,
    }

    fun init(arg0: BS_NAVI, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin::create_currency<BS_NAVI>(arg0, 6, b"jbsNAVI", b"JewelSwap Scallop to NAVI", b"Share of the JewelSwap Borrowing Strategy that borrows USDC on Scallop against sbUSDT and lends it on NAVI", 0x1::option::none<0x2::url::Url>(), arg1);
        0x2::transfer::public_freeze_object<0x2::coin::CoinMetadata<BS_NAVI>>(v1);
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<BS_NAVI>>(v0, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

