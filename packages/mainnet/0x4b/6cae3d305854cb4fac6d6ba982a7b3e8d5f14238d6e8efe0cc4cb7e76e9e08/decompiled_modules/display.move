module 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::display {
    fun image_template() : 0x1::string::String {
        0x1::string::utf8(b"data:image/svg+xml;base64,{svg:base64}")
    }

    fun set_common<T0: key>(arg0: &mut 0x2::display_registry::DisplayRegistry, arg1: &mut 0x2::package::Publisher, arg2: vector<u8>, arg3: vector<u8>, arg4: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::display_registry::new_with_publisher<T0>(arg0, arg1, arg4);
        let v2 = v1;
        let v3 = v0;
        0x2::display_registry::set<T0>(&mut v3, &v2, 0x1::string::utf8(b"name"), 0x1::string::utf8(arg2));
        0x2::display_registry::set<T0>(&mut v3, &v2, 0x1::string::utf8(b"description"), 0x1::string::utf8(arg3));
        0x2::display_registry::set<T0>(&mut v3, &v2, 0x1::string::utf8(b"image_url"), image_template());
        0x2::display_registry::set<T0>(&mut v3, &v2, 0x1::string::utf8(b"thumbnail_url"), image_template());
        0x2::display_registry::set<T0>(&mut v3, &v2, 0x1::string::utf8(b"animation_url"), image_template());
        0x2::display_registry::set<T0>(&mut v3, &v2, 0x1::string::utf8(b"creator"), 0x1::string::utf8(b"Knuffipuffi"));
        0x2::display_registry::set<T0>(&mut v3, &v2, 0x1::string::utf8(b"project_url"), 0x1::string::utf8(b"https://boomboxbots.xyz"));
        0x2::display_registry::set<T0>(&mut v3, &v2, 0x1::string::utf8(b"link"), 0x1::string::utf8(b"https://boomboxbots.xyz"));
        0x2::display_registry::share<T0>(v3);
        0x2::transfer::public_transfer<0x2::display_registry::DisplayCap<T0>>(v2, 0x2::tx_context::sender(arg4));
    }

    entry fun setup_display(arg0: &mut 0x2::display_registry::DisplayRegistry, arg1: &mut 0x2::package::Publisher, arg2: &mut 0x2::tx_context::TxContext) {
        set_common<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot>(arg0, arg1, b"Boombox Bot #{slot}", b"On-chain SVG Boombox. Isolated stake meter. Slot {slot}.", arg2);
        set_common<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::CreatorBot>(arg0, arg1, b"Boombox Creator #0000", b"Admin-transfer-only Creator Bot outside the 2,222 supply.", arg2);
        set_common<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeCassette>(arg0, arg1, b"Chrome TDK-90 #{slot}", b"Standalone Chrome cassette module.", arg2);
        set_common<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::NeonMixtape>(arg0, arg1, b"Neon Mixtape #{serial}", b"Animated standalone Neon Mixtape.", arg2);
        set_common<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::MoodChip>(arg0, arg1, b"Mood Chip #{serial}", b"Standalone Mood Chip. Syncs SUI/USD DEX spot.", arg2);
        set_common<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::FrequencyCracker>(arg0, arg1, b"Frequency Cracker 1/1", b"Animated Gold Frequency Cracker.", arg2);
    }

    // decompiled from Move bytecode v7
}

