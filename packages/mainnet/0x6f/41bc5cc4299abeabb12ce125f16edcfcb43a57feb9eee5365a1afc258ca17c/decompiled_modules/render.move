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
        let v6 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::egg(arg1);
        if (v6 == 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::egg_matrix()) {
            let v7 = part(arg0, b"egg:matrix");
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v7);
        } else {
            let v8 = indexed(arg0, b"bg:", (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::bg(arg1) as u64));
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v8);
        };
        if (v0) {
            let v9 = indexed(arg0, b"mythic:bg:", (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::bg(arg1) as u64));
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v9);
        };
        let v10 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::edition(arg1) == 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::edition_one();
        let v11 = indexed(arg0, b"body:", (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::body(arg1) as u64));
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v11);
        let v12 = indexed(arg0, b"rig:", (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::rig(arg1) as u64));
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v12);
        if (v0 && 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::slot(arg1) % 2 == 1) {
            let v13 = indexed(arg0, b"headm:", (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::head(arg1) as u64));
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v13);
            let v14 = part(arg0, b"mythic:eq");
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v14);
        } else {
            let v15 = indexed(arg0, b"head:", (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::head(arg1) as u64));
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v15);
        };
        let v16 = indexed(arg0, b"eyes:", (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::eyes(arg1) as u64));
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v16);
        if (v0) {
            let v17 = indexed(arg0, b"mythic:eyes:", (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::eyes(arg1) as u64));
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v17);
            let v18 = part(arg0, b"mythic:speakers");
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v18);
        };
        if (v10) {
            let v19 = indexed(arg0, b"eco:", (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::tribute(arg1) as u64));
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v19);
        } else if (is_crt_body(0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::body(arg1))) {
            if (v0) {
                let v20 = part(arg0, b"crt:live");
                0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v20);
            } else {
                let v21 = indexed(arg0, b"crt:", (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::crt(arg1) as u64));
                0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v21);
            };
        };
        if (v0) {
            let v22 = indexed(arg0, b"mythic:body:", (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::body(arg1) as u64));
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v22);
        };
        let v23 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::equipped_module(arg1);
        if (0x1::vector::length<u8>(0x1::string::as_bytes(0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::mixtape(arg1))) > 0) {
            let v24 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::mixtape_overlay_for_module(0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::mixtape(arg1), 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::mixtape_scrolls(0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::mixtape(arg1)), v23 == 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::module_cracker());
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v24);
        } else if (v23 == 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::module_chrome()) {
            let v25 = indexed(arg0, b"signal:chrome:", arg2 % 7);
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v25);
        } else if (v23 == 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::module_neon()) {
            let v26 = indexed(arg0, b"signal:neon:", arg2 % 7);
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v26);
        } else if (v23 == 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::module_cracker()) {
            let v27 = indexed(arg0, b"signal:gold:", arg2 % 7);
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v27);
        } else {
            let v28 = if (v10) {
                if (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::mood(arg1) != 1) {
                    0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::mood(arg1) != 2
                } else {
                    false
                }
            } else {
                false
            };
            if (v28) {
                let v29 = indexed(arg0, b"quote:", (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::tribute(arg1) as u64));
                0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v29);
            } else {
                let v30 = if (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::mood(arg1) != 1) {
                    if (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::mood(arg1) != 2) {
                        !ticker_blocked_rig(0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::rig(arg1))
                    } else {
                        false
                    }
                } else {
                    false
                };
                if (v30) {
                    let v31 = indexed(arg0, b"ticker:", (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ticker(arg1) as u64));
                    0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v31);
                };
            };
        };
        if (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::mood(arg1) != 0 || 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::has_mood_chip(arg1)) {
            if (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::mood(arg1) == 1) {
                let v32 = part(arg0, b"moodchip:bull");
                0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v32);
            } else if (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::mood(arg1) == 2) {
                let v33 = part(arg0, b"moodchip:bear");
                0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v33);
            } else {
                let v34 = part(arg0, b"moodchip:flat");
                0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v34);
            };
        };
        if (v23 == 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::module_chrome()) {
            let v35 = part(arg0, b"cassette:chrome");
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v35);
        } else if (v23 == 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::module_neon()) {
            let v36 = part(arg0, b"cassette:neon");
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v36);
        } else if (v23 == 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::module_cracker()) {
            let v37 = part(arg0, b"cassette:gold");
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v37);
        };
        if (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::stake_meter_on(arg1)) {
            let v38 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::stake_meter(0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::total_staked_mist(arg1), 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::earned_yield_mist(arg1));
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v38);
        };
        if (v6 == 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::egg_morse()) {
            let v39 = part(arg0, b"egg:morse");
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v39);
        };
        let v40 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::egg_slots();
        let v41 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::slot(arg1);
        if (0x1::vector::contains<u64>(&v40, &v41)) {
            let v42 = indexed(arg0, b"egg:", 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::slot(arg1));
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v42);
        };
        if (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::has_layer(arg0, 0x1::string::utf8(b"shell:close"))) {
            let v43 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::layer(arg0, 0x1::string::utf8(b"shell:close"));
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v43);
        } else {
            let v44 = 0x1::string::utf8(b"</svg>");
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::append(&mut v2, &v44);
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

