module 0x6585b7612232fd209ab9640904979219c81882ed6966fc99cc216f20c806b9f3::mock_usdc {
    struct MOCK_USDC has drop {
        dummy_field: bool,
    }

    public fun mint(arg0: &mut 0x2::coin::TreasuryCap<MOCK_USDC>, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<MOCK_USDC> {
        0x2::coin::mint<MOCK_USDC>(arg0, arg1, arg2)
    }

    fun init(arg0: MOCK_USDC, arg1: &mut 0x2::tx_context::TxContext) {
        publish(arg0, arg1);
    }

    fun publish(arg0: MOCK_USDC, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin::create_currency<MOCK_USDC>(arg0, 6, b"mUSDC", b"Mock USDC (Testnet demo)", b"Stand-in del USDC real para el MVP del firewall. Solo Testnet.", 0x1::option::none<0x2::url::Url>(), arg1);
        0x2::transfer::public_freeze_object<0x2::coin::CoinMetadata<MOCK_USDC>>(v1);
        0x2::transfer::public_freeze_object<0x2::coin::TreasuryCap<MOCK_USDC>>(v0);
    }

    // decompiled from Move bytecode v7
}

