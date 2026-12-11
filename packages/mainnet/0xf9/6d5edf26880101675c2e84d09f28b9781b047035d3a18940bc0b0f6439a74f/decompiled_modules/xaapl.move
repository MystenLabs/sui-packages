module 0xf96d5edf26880101675c2e84d09f28b9781b047035d3a18940bc0b0f6439a74f::xaapl {
    struct XAAPL has drop {
        dummy_field: bool,
    }

    fun init(arg0: XAAPL, arg1: &mut 0x2::tx_context::TxContext) {
        issue(arg0, 9, b"xAAPL", vector[@0x4e28f0f46220306f88de0eebd74341684f0178390d5de6bcbcadd47d171d654f, @0x6ba5972e2d3167c8f943c5c6d43e2c9f543d3438cf7242809927b6cec1ac3b7, @0x6ba5972e2d3167c8f943c5c6d43e2c9f543d3438cf7242809927b6cec1ac3b7], arg1);
    }

    fun issue(arg0: XAAPL, arg1: u8, arg2: vector<u8>, arg3: vector<address>, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(arg1 <= 9, 0);
        assert!(!0x1::vector::is_empty<u8>(&arg2), 1);
        let (v0, v1, v2) = unpack_recipients(arg3);
        let (v3, v4) = 0x2::coin_registry::new_currency_with_otw<XAAPL>(arg0, arg1, 0x1::string::utf8(arg2), 0x1::string::utf8(b"Apple Inc. Tokenized Stock"), 0x1::string::utf8(b"Tokenized stock tracking Apple Inc. (AAPL)."), 0x1::string::utf8(b"https://example.com/icons/xaapl.png"), arg4);
        let v5 = v3;
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<XAAPL>>(v4, v0);
        0x2::transfer::public_transfer<0x2::coin::DenyCapV2<XAAPL>>(0x2::coin_registry::make_regulated<XAAPL>(&mut v5, true, arg4), v1);
        0x2::transfer::public_transfer<0x2::coin_registry::MetadataCap<XAAPL>>(0x2::coin_registry::finalize<XAAPL>(v5, arg4), v2);
    }

    fun unpack_recipients(arg0: vector<address>) : (address, address, address) {
        assert!(0x1::vector::length<address>(&arg0) == 3, 2);
        let v0 = *0x1::vector::borrow<address>(&arg0, 0);
        let v1 = *0x1::vector::borrow<address>(&arg0, 1);
        let v2 = *0x1::vector::borrow<address>(&arg0, 2);
        let v3 = 0x2::address::from_u256(0);
        let v4 = if (v0 != v3) {
            if (v1 != v3) {
                v2 != v3
            } else {
                false
            }
        } else {
            false
        };
        assert!(v4, 3);
        (v0, v1, v2)
    }

    // decompiled from Move bytecode v7
}

