module 0x55b19f3453bfc7f92d3721f80d3cade2679b45a429d964ea7fd87a7d550355f8::qcat {
    struct QCAT has drop {
        dummy_field: bool,
    }

    fun init(arg0: QCAT, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin_registry::new_currency_with_otw<QCAT>(arg0, 6, 0x1::string::utf8(b"QCAT"), 0x1::string::utf8(x"53636872c3b664696e67657220436174"), 0x1::string::utf8(b"Alive and dead until you buy. The first memecoin launched from a post-quantum wallet: ML-DSA-65 (FIPS 204) signatures on Sui."), 0x1::string::utf8(b"https://aggregator.walrus-mainnet.walrus.space/v1/blobs/by-quilt-patch-id/oLBsgDbAmVhtejfmcwfAbBItzLQ7kTXHI9VN6F5RzswBAQBaAQ"), arg1);
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<QCAT>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0x2::coin_registry::MetadataCap<QCAT>>(0x2::coin_registry::finalize<QCAT>(v0, arg1), 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

