module 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::render {
    public fun assemble_bot(arg0: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot, arg2: u64) : 0x1::string::String {
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::assert_frozen(arg0);
        let v0 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::edition(arg1) == 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::edition_mythic();
        let v1 = if (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::has_layer(arg0, 0x1::string::utf8(b"shell:open"))) {
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::layer(arg0, 0x1::string::utf8(b"shell:open"))
        } else {
            0x1::string::utf8(b"<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\">")
        };
        let v2 = v1;
        let v3 = part(arg0, b"shell:defs");
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v3);
        if (v0) {
            let v4 = part(arg0, b"shell:mythic_style");
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v4);
        } else {
            let v5 = part(arg0, b"shell:style");
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v5);
        };
        let v6 = indexed(arg0, b"bg:", (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::bg(arg1) as u64));
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v6);
        if (v0) {
            let v7 = indexed(arg0, b"mythic:bg:", (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::bg(arg1) as u64));
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v7);
        };
        let v8 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::edition(arg1) == 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::edition_one();
        let v9 = if (v8) {
            crt_body_for(0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::body(arg1))
        } else {
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::body(arg1)
        };
        let v10 = indexed(arg0, b"body:", (v9 as u64));
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v10);
        let v11 = indexed(arg0, b"rig:", (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::rig(arg1) as u64));
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v11);
        if (v0) {
            let v12 = indexed(arg0, b"headm:", (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::head(arg1) as u64));
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v12);
            let v13 = part(arg0, b"mythic:eq");
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v13);
        } else {
            let v14 = indexed(arg0, b"head:", (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::head(arg1) as u64));
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v14);
        };
        let v15 = indexed(arg0, b"eyes:", (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::eyes(arg1) as u64));
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v15);
        if (v0) {
            let v16 = indexed(arg0, b"mythic:eyes:", (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::eyes(arg1) as u64));
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v16);
            let v17 = part(arg0, b"mythic:speakers");
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v17);
        };
        if (v8) {
            let v18 = indexed(arg0, b"eco:", (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::tribute(arg1) as u64));
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v18);
        } else if (is_crt_body(0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::body(arg1))) {
            if (v0) {
                let v19 = part(arg0, b"crt:live");
                0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v19);
            } else {
                let v20 = indexed(arg0, b"crt:", (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::crt(arg1) as u64));
                0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v20);
            };
        };
        if (v0) {
            let v21 = indexed(arg0, b"mythic:body:", (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::body(arg1) as u64));
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v21);
        };
        let v22 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::equipped_module(arg1);
        if (0x1::vector::length<u8>(0x1::string::as_bytes(0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::mixtape(arg1))) > 0) {
            let v23 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::mixtape_overlay_for_module(0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::mixtape(arg1), 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::mixtape_scrolls(0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::mixtape(arg1)), v22 == 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::module_cracker());
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v23);
        } else if (v22 == 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::module_chrome()) {
            let v24 = indexed(arg0, b"signal:chrome:", arg2 % 7);
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v24);
        } else if (v22 == 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::module_neon()) {
            let v25 = indexed(arg0, b"signal:neon:", arg2 % 7);
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v25);
        } else if (v22 == 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::module_cracker()) {
            let v26 = indexed(arg0, b"signal:gold:", arg2 % 7);
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v26);
        } else {
            let v27 = if (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::mood(arg1) != 1) {
                if (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::mood(arg1) != 2) {
                    !ticker_blocked_rig(0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::rig(arg1))
                } else {
                    false
                }
            } else {
                false
            };
            if (v27) {
                let v28 = indexed(arg0, b"ticker:", (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ticker(arg1) as u64));
                0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v28);
            };
        };
        if (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::mood(arg1) != 0) {
            if (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::mood(arg1) == 1) {
                let v29 = part(arg0, b"moodchip:bull");
                0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v29);
            } else if (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::mood(arg1) == 2) {
                let v30 = part(arg0, b"moodchip:bear");
                0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v30);
            } else {
                let v31 = part(arg0, b"moodchip:flat");
                0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v31);
            };
        };
        if (v22 == 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::module_chrome()) {
            let v32 = part(arg0, b"cassette:chrome");
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v32);
        } else if (v22 == 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::module_neon()) {
            let v33 = part(arg0, b"cassette:neon");
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v33);
        } else if (v22 == 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::module_cracker()) {
            let v34 = part(arg0, b"cassette:gold");
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v34);
        };
        if (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::stake_meter_on(arg1)) {
            let v35 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::stake_meter(0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::total_staked_mist(arg1), 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::earned_yield_mist(arg1));
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v35);
        };
        if (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::has_layer(arg0, 0x1::string::utf8(b"shell:close"))) {
            let v36 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::layer(arg0, 0x1::string::utf8(b"shell:close"));
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v36);
        } else {
            let v37 = 0x1::string::utf8(b"</svg>");
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v37);
        };
        assert!(0x1::string::length(&v2) <= 200000, 80);
        v2
    }

    public fun crt_body_for(arg0: u8) : u8 {
        if (is_crt_body(arg0)) {
            arg0
        } else {
            let v1 = arg0 % 3;
            if (v1 == 0) {
                0
            } else if (v1 == 1) {
                4
            } else {
                5
            }
        }
    }

    public fun crt_none() : u8 {
        20
    }

    fun indexed(arg0: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg1: vector<u8>, arg2: u64) : 0x1::string::String {
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::layer_or_empty(arg0, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::key_of(arg1, arg2))
    }

    public fun is_crt_body(arg0: u8) : bool {
        if (arg0 == 0) {
            true
        } else if (arg0 == 4) {
            true
        } else {
            arg0 == 5
        }
    }

    public fun max_svg_bytes() : u64 {
        200000
    }

    fun part(arg0: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg1: vector<u8>) : 0x1::string::String {
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::layer_or_empty(arg0, 0x1::string::utf8(arg1))
    }

    public fun standalone(arg0: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg1: vector<u8>, arg2: vector<u8>) : 0x1::string::String {
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::assert_frozen(arg0);
        let v0 = 0x1::string::utf8(arg1);
        if (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::has_layer(arg0, v0)) {
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::layer(arg0, v0)
        } else {
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::placeholder_svg(arg2)
        }
    }

    public fun ticker_blocked_rig(arg0: u8) : bool {
        arg0 == 5 || arg0 == 6
    }

    // decompiled from Move bytecode v7
}

