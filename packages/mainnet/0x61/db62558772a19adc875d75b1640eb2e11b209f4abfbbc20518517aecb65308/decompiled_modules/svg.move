module 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg {
    public fun append(arg0: &mut 0x1::string::String, arg1: &0x1::string::String) {
        0x1::string::append(arg0, *arg1);
    }

    fun compact_amount(arg0: u64) : 0x1::string::String {
        let v0 = arg0 / 10000000;
        let v1 = 0x1::string::utf8(b"");
        if (v0 >= 100000000000) {
            let v2 = &mut v1;
            push_2dp(v2, v0 / 1000000000);
            0x1::string::append(&mut v1, 0x1::string::utf8(b"B"));
        } else if (v0 >= 100000000) {
            let v3 = &mut v1;
            push_2dp(v3, v0 / 1000000);
            0x1::string::append(&mut v1, 0x1::string::utf8(b"M"));
        } else if (v0 >= 1000000) {
            let v4 = &mut v1;
            push_2dp(v4, v0 / 1000);
            0x1::string::append(&mut v1, 0x1::string::utf8(b"K"));
        } else {
            let v5 = &mut v1;
            push_2dp(v5, v0);
        };
        v1
    }

    public fun contains_xmlns(arg0: &0x1::string::String) : bool {
        let v0 = 0x1::string::as_bytes(arg0);
        let v1 = b"xmlns=\"http://www.w3.org/2000/svg\"";
        let v2 = 0x1::vector::length<u8>(v0);
        let v3 = 0x1::vector::length<u8>(&v1);
        if (v2 < v3) {
            return false
        };
        let v4 = 0;
        while (v4 + v3 <= v2) {
            let v5 = 0;
            let v6 = true;
            while (v5 < v3) {
                if (*0x1::vector::borrow<u8>(v0, v4 + v5) != *0x1::vector::borrow<u8>(&v1, v5)) {
                    v6 = false;
                    break
                };
                v5 = v5 + 1;
            };
            if (v6) {
                return true
            };
            v4 = v4 + 1;
        };
        false
    }

    public fun empty_layer() : 0x1::string::String {
        0x1::string::utf8(b"<g/>")
    }

    public fun format_sui(arg0: u64) : 0x1::string::String {
        let v0 = arg0 % 1000000000 / 10000000;
        let v1 = u64_to_string(arg0 / 1000000000);
        0x1::string::append(&mut v1, 0x1::string::utf8(b"."));
        if (v0 < 10) {
            0x1::string::append(&mut v1, 0x1::string::utf8(b"0"));
        };
        0x1::string::append(&mut v1, u64_to_string(v0));
        0x1::string::append(&mut v1, 0x1::string::utf8(b" SUI"));
        v1
    }

    public fun format_sui_compact(arg0: u64) : 0x1::string::String {
        let v0 = compact_amount(arg0);
        0x1::string::append(&mut v0, 0x1::string::utf8(b" SUI"));
        v0
    }

    public fun format_yield(arg0: u64) : 0x1::string::String {
        let v0 = 0x1::string::utf8(b"+");
        let v1 = arg0 % 1000000000 / 10000000;
        0x1::string::append(&mut v0, u64_to_string(arg0 / 1000000000));
        0x1::string::append(&mut v0, 0x1::string::utf8(b"."));
        if (v1 < 10) {
            0x1::string::append(&mut v0, 0x1::string::utf8(b"0"));
        };
        0x1::string::append(&mut v0, u64_to_string(v1));
        v0
    }

    public fun format_yield_compact(arg0: u64) : 0x1::string::String {
        let v0 = 0x1::string::utf8(b"+");
        0x1::string::append(&mut v0, compact_amount(arg0));
        v0
    }

    public fun is_printable_mixtape(arg0: &0x1::string::String) : bool {
        let v0 = 0x1::string::as_bytes(arg0);
        let v1 = 0x1::vector::length<u8>(v0);
        if (v1 == 0 || v1 > 64) {
            return false
        };
        let v2 = 0;
        while (v2 < v1) {
            let v3 = *0x1::vector::borrow<u8>(v0, v2);
            if (v3 < 32 || v3 > 126) {
                return false
            };
            let v4 = if (v3 == 60) {
                true
            } else if (v3 == 62) {
                true
            } else if (v3 == 38) {
                true
            } else if (v3 == 34) {
                true
            } else {
                v3 == 39
            };
            if (v4) {
                return false
            };
            v2 = v2 + 1;
        };
        true
    }

    public fun mixtape_overlay(arg0: &0x1::string::String, arg1: bool) : 0x1::string::String {
        mixtape_overlay_for_module(arg0, arg1, false)
    }

    public fun mixtape_overlay_for_module(arg0: &0x1::string::String, arg1: bool, arg2: bool) : 0x1::string::String {
        let (v0, v1) = if (arg2) {
            (b"#eaaa34", b"#ffd268")
        } else {
            (b"#ff4fd8", b"#4ce0ff")
        };
        let v2 = 0x1::string::utf8(b"<g><rect x=\"96\" y=\"12\" width=\"320\" height=\"32\" rx=\"16\" fill=\"#0c121e\" class=\"ink\"/><rect x=\"100\" y=\"16\" width=\"312\" height=\"24\" rx=\"12\" fill=\"none\" stroke=\"");
        0x1::string::append(&mut v2, 0x1::string::utf8(v0));
        0x1::string::append(&mut v2, 0x1::string::utf8(b"\" stroke-width=\"1.4\" opacity=\".9\"/><rect x=\"108\" y=\"23.2\" width=\"16\" height=\"9.6\" rx=\"1.8\" fill=\"none\" stroke=\""));
        0x1::string::append(&mut v2, 0x1::string::utf8(v1));
        0x1::string::append(&mut v2, 0x1::string::utf8(b"\" stroke-width=\"1.2\"/><circle cx=\"112.4\" cy=\"28\" r=\"1.7\" fill=\"none\" stroke=\""));
        0x1::string::append(&mut v2, 0x1::string::utf8(v1));
        0x1::string::append(&mut v2, 0x1::string::utf8(b"\" stroke-width=\"1.1\"/><circle cx=\"119.6\" cy=\"28\" r=\"1.7\" fill=\"none\" stroke=\""));
        0x1::string::append(&mut v2, 0x1::string::utf8(v1));
        0x1::string::append(&mut v2, 0x1::string::utf8(b"\" stroke-width=\"1.1\"/><g clip-path=\"url(#cl-tick)\">"));
        let v3 = 0x1::vector::length<u8>(0x1::string::as_bytes(arg0)) * 13;
        let v4 = u64_to_string(v3 / 2);
        let v5 = if (v3 % 2 == 0) {
            b".0"
        } else {
            b".5"
        };
        0x1::string::append(&mut v4, 0x1::string::utf8(v5));
        if (arg1) {
            let v6 = (v3 + 1) / 2;
            let v7 = if (v6 > 126) {
                v6 - 126
            } else {
                0
            };
            0x1::string::append(&mut v2, 0x1::string::utf8(b"<text x=\"404\" y=\"33\" fill=\""));
            0x1::string::append(&mut v2, 0x1::string::utf8(v1));
            0x1::string::append(&mut v2, 0x1::string::utf8(b"\" font-size=\"10.5\" font-weight=\"700\" letter-spacing=\".15\" class=\"mono\" textLength=\""));
            0x1::string::append(&mut v2, v4);
            0x1::string::append(&mut v2, 0x1::string::utf8(b"\"><animate attributeName=\"x\" from=\"404\" to=\"-"));
            0x1::string::append(&mut v2, u64_to_string(v7));
            0x1::string::append(&mut v2, 0x1::string::utf8(b"\" dur=\""));
            0x1::string::append(&mut v2, tenths_to_string((404 + v7) * 10 / 55));
            0x1::string::append(&mut v2, 0x1::string::utf8(b"s\" repeatCount=\"indefinite\"/>"));
        } else {
            0x1::string::append(&mut v2, 0x1::string::utf8(b"<text x=\"268\" y=\"33\" text-anchor=\"middle\" fill=\""));
            0x1::string::append(&mut v2, 0x1::string::utf8(v1));
            0x1::string::append(&mut v2, 0x1::string::utf8(b"\" font-size=\"10.5\" font-weight=\"700\" letter-spacing=\".15\" class=\"mono\" textLength=\""));
            0x1::string::append(&mut v2, v4);
            0x1::string::append(&mut v2, 0x1::string::utf8(b"\">"));
        };
        0x1::string::append(&mut v2, *arg0);
        0x1::string::append(&mut v2, 0x1::string::utf8(b"</text></g></g>"));
        v2
    }

    public fun mixtape_scrolls(arg0: &0x1::string::String) : bool {
        0x1::vector::length<u8>(0x1::string::as_bytes(arg0)) > 36
    }

    fun push_2dp(arg0: &mut 0x1::string::String, arg1: u64) {
        0x1::string::append(arg0, u64_to_string(arg1 / 100));
        0x1::string::append(arg0, 0x1::string::utf8(b"."));
        let v0 = arg1 % 100;
        if (v0 < 10) {
            0x1::string::append(arg0, 0x1::string::utf8(b"0"));
        };
        0x1::string::append(arg0, u64_to_string(v0));
    }

    public fun stake_meter(arg0: u64, arg1: u64) : 0x1::string::String {
        let v0 = format_sui_compact(arg0);
        0x1::string::append(&mut v0, 0x1::string::utf8(b" | "));
        0x1::string::append(&mut v0, format_yield_compact(arg1));
        let v1 = 0x1::string::utf8(b"<g><rect x=\"168\" y=\"492\" width=\"176\" height=\"16\" rx=\"4\" fill=\"#0c121e\" class=\"ink2\"/><circle cx=\"178\" cy=\"500\" r=\"3.2\" fill=\"#3dff8a\" filter=\"url(#gl)\" class=\"pulse\"/><text x=\"256\" y=\"504\" text-anchor=\"middle\" fill=\"#c8f6ff\" font-size=\"8.5\" class=\"mono\" textLength=\"");
        0x1::string::append(&mut v1, tenths_to_string(0x1::vector::length<u8>(0x1::string::as_bytes(&v0)) * 52));
        0x1::string::append(&mut v1, 0x1::string::utf8(b"\">"));
        0x1::string::append(&mut v1, v0);
        0x1::string::append(&mut v1, 0x1::string::utf8(b"</text></g>"));
        v1
    }

    fun tenths_to_string(arg0: u64) : 0x1::string::String {
        let v0 = u64_to_string(arg0 / 10);
        0x1::string::append(&mut v0, 0x1::string::utf8(b"."));
        0x1::string::append(&mut v0, u64_to_string(arg0 % 10));
        v0
    }

    public fun u128_to_string(arg0: u128) : 0x1::string::String {
        if (arg0 == 0) {
            return 0x1::string::utf8(b"0")
        };
        let v0 = b"";
        while (arg0 > 0) {
            0x1::vector::push_back<u8>(&mut v0, ((arg0 % 10) as u8) + 48);
            arg0 = arg0 / 10;
        };
        let v1 = b"";
        let v2 = 0x1::vector::length<u8>(&v0);
        while (v2 > 0) {
            v2 = v2 - 1;
            0x1::vector::push_back<u8>(&mut v1, *0x1::vector::borrow<u8>(&v0, v2));
        };
        0x1::string::utf8(v1)
    }

    public fun u64_to_string(arg0: u64) : 0x1::string::String {
        if (arg0 == 0) {
            return 0x1::string::utf8(b"0")
        };
        let v0 = b"";
        while (arg0 > 0) {
            0x1::vector::push_back<u8>(&mut v0, ((arg0 % 10) as u8) + 48);
            arg0 = arg0 / 10;
        };
        let v1 = b"";
        let v2 = 0x1::vector::length<u8>(&v0);
        while (v2 > 0) {
            v2 = v2 - 1;
            0x1::vector::push_back<u8>(&mut v1, *0x1::vector::borrow<u8>(&v0, v2));
        };
        0x1::string::utf8(v1)
    }

    // decompiled from Move bytecode v7
}

