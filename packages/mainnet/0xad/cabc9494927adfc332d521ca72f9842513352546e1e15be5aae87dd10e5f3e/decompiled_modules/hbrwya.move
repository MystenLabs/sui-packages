module 0xadcabc9494927adfc332d521ca72f9842513352546e1e15be5aae87dd10e5f3e::hbrwya {
    struct HBRWYA has key {
        id: 0x2::object::UID,
    }

    struct ShareCreatorCap has store, key {
        id: 0x2::object::UID,
    }

    public fun create_share(arg0: ShareCreatorCap, arg1: &mut 0x2::coin_registry::CoinRegistry, arg2: &mut 0x2::tx_context::TxContext) : (0x2::coin::TreasuryCap<HBRWYA>, 0x2::coin_registry::MetadataCap<HBRWYA>) {
        let (v0, v1) = 0x2::coin_registry::new_currency<HBRWYA>(arg1, 6, 0x1::string::utf8(b"HBRWYA"), 0x1::string::utf8(b"Real World Yield Vault A"), 0x1::string::utf8(b"Institutional Grade Yield on USDC curated by HoneyB"), 0x1::string::utf8(b"https://imagedelivery.net/JKqfgGWnlUbSJb3LhpWg6w/d7d00f5c-c7b2-4e73-a4c5-cffa1110dd00/public"), arg2);
        let ShareCreatorCap { id: v2 } = arg0;
        0x2::object::delete(v2);
        (v1, 0x2::coin_registry::finalize<HBRWYA>(v0, arg2))
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = ShareCreatorCap{id: 0x2::object::new(arg0)};
        0x2::transfer::public_transfer<ShareCreatorCap>(v0, 0x2::tx_context::sender(arg0));
    }

    // decompiled from Move bytecode v7
}

