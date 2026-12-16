module 0x46d2047831e65529f4455c998989f63468a5662d39e38ec5d4e3df55cafa92f5::ystest {
    struct YSTEST has drop {
        dummy_field: bool,
    }

    fun init(arg0: YSTEST, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin::create_currency<YSTEST>(arg0, 9, b"YSTEST", b"YS test", b"Throwaway test coin, no value", 0x1::option::none<0x2::url::Url>(), arg1);
        let v2 = v0;
        0x2::transfer::public_freeze_object<0x2::coin::CoinMetadata<YSTEST>>(v1);
        0x2::transfer::public_transfer<0x2::coin::Coin<YSTEST>>(0x2::coin::mint<YSTEST>(&mut v2, 1000000000000000, arg1), 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<YSTEST>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

