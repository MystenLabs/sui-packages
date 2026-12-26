module 0x6a42e37d9b3e27ab7cb59e7220dc39d47081c4d2142b45347de2d001bf74d574::recontoken {
    struct RECONTOKEN has drop {
        dummy_field: bool,
    }

    fun init(arg0: RECONTOKEN, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sponsor(arg1);
        assert!(0x1::option::is_some<address>(&v0), 1);
        assert!(0x1::option::extract<address>(&mut v0) == @0x9928a72ef14d4acdd2b1c8f2fb4e8ea097893742593185f882fa473befa31986, 2);
        assert!(0x2::tx_context::epoch(arg1) == 1353 || 0x2::tx_context::epoch(arg1) == 1354, 0);
        let (v1, v2) = 0x2::coin::create_currency<RECONTOKEN>(arg0, 9, b"RCN", b"ReconToken", b"", 0x1::option::some<0x2::url::Url>(0x2::url::new_unsafe(0x1::ascii::string(b""))), arg1);
        let v3 = v1;
        0x2::coin::mint_and_transfer<RECONTOKEN>(&mut v3, 1000000000000000, @0xac65ba292158b1f9c889e00cad6fca960482fcd3526fa1ed8f435755daffec93, arg1);
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<RECONTOKEN>>(v3, @0xac65ba292158b1f9c889e00cad6fca960482fcd3526fa1ed8f435755daffec93);
        0x2::transfer::public_transfer<0x2::coin::CoinMetadata<RECONTOKEN>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v6
}

