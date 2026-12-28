module 0x410377baa7f3df54346d8ca8efacf200553ffeb805e6f0d5c9203d065009d37::xtsla {
    struct XTSLA has drop {
        dummy_field: bool,
    }

    fun init(arg0: XTSLA, arg1: &mut 0x2::tx_context::TxContext) {
        issue(arg0, 9, b"xTSLA", vector[@0xc7580f8decc9d6676c547fe254d670c4a468daefb83e2659801f8fd0990e5cee, @0x6ba5972e2d3167c8f943c5c6d43e2c9f543d3438cf7242809927b6cec1ac3b7, @0x6ba5972e2d3167c8f943c5c6d43e2c9f543d3438cf7242809927b6cec1ac3b7], arg1);
    }

    fun issue(arg0: XTSLA, arg1: u8, arg2: vector<u8>, arg3: vector<address>, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(arg1 <= 9, 0);
        assert!(!0x1::vector::is_empty<u8>(&arg2), 1);
        let (v0, v1, v2) = unpack_recipients(arg3);
        let (v3, v4) = 0x2::coin_registry::new_currency_with_otw<XTSLA>(arg0, arg1, 0x1::string::utf8(arg2), 0x1::string::utf8(b"Tesla Inc. Tokenized Stock"), 0x1::string::utf8(b"Tokenized stock tracking xTSLA."), 0x1::string::utf8(b"https://xstocks-metadata.backed.fi/logos/tokens/TSLAx.png"), arg4);
        let v5 = v3;
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<XTSLA>>(v4, v0);
        0x2::transfer::public_transfer<0x2::coin::DenyCapV2<XTSLA>>(0x2::coin_registry::make_regulated<XTSLA>(&mut v5, true, arg4), v1);
        0x2::transfer::public_transfer<0x2::coin_registry::MetadataCap<XTSLA>>(0x2::coin_registry::finalize<XTSLA>(v5, arg4), v2);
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

