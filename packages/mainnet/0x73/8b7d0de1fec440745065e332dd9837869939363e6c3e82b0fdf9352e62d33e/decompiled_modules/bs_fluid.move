module 0x738b7d0de1fec440745065e332dd9837869939363e6c3e82b0fdf9352e62d33e::bs_fluid {
    struct BS_FLUID has drop {
        dummy_field: bool,
    }

    fun init(arg0: BS_FLUID, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin::create_currency<BS_FLUID>(arg0, 6, b"jbsFLUID", b"JewelSwap Scallop to Fluid", b"Share of the JewelSwap Borrowing Strategy that borrows USDC on Scallop against sbUSDT and lends it on Fluid", 0x1::option::none<0x2::url::Url>(), arg1);
        0x2::transfer::public_freeze_object<0x2::coin::CoinMetadata<BS_FLUID>>(v1);
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<BS_FLUID>>(v0, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

