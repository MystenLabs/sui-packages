module 0x9c5d06546efb866f6aeeaae4362ebed50734fc8931a3044a669a8e62dc70fc4c::run {
    struct RUN has drop {
        dummy_field: bool,
    }

    fun init(arg0: RUN, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin_registry::new_currency_with_otw<RUN>(arg0, 6, 0x1::string::utf8(b"RUN"), 0x1::string::utf8(b"RUNNER"), 0x1::string::utf8(x"4f6e652052756e6e65722e204669766520436861696e732e0a426f726e206f6e205375692c2072756e6e696e67206163726f737320426173652c204176616c616e6368652c20457468657265756d2c20616e6420487970657245564d2e0a4e6f206c696d6974732e204e6f20626f72646572732e204a757374206b6565702072756e6e696e672e0a2452554e20e280942052756e204265796f6e6420426f72646572732e"), 0x1::string::utf8(b"https://aggregator.walrus-mainnet.walrus.space/v1/blobs/by-quilt-patch-id/KRRXksSCrHiM9TaMaiyiB2LGWrfSWVMgfJNlZ9s2mDIBAQCDAQ"), arg1);
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<RUN>>(v1, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0x2::coin_registry::MetadataCap<RUN>>(0x2::coin_registry::finalize<RUN>(v0, arg1), 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

