module 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_math {
    public fun get_sqrt_price_at_tick(arg0: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32) : 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::SqrtPriceX64 {
        let v0 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::value(arg0);
        assert!(v0 <= 443636, 13835058321570201602);
        let v1 = if (0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::is_negative(arg0)) {
            sqrt_price_at_negative_tick(v0)
        } else {
            sqrt_price_at_non_negative_tick(v0)
        };
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::from_raw_value(v1)
    }

    public fun get_tick_at_sqrt_price(arg0: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::SqrtPriceX64) : 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32 {
        let v0 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::value(arg0);
        assert!(v0 >= 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::value(0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::min_sqrt_price_x64()) && v0 <= 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::value(0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::max_sqrt_price_x64()), 13835340135849459716);
        let v1 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::bit_math::most_significant_bit((v0 as u256));
        let v2 = if (v1 >= 64) {
            v0 >> v1 - 63
        } else {
            v0 << 63 - v1
        };
        let v3 = v2;
        let v4 = (v1 as u128) << 32;
        let v5 = 31;
        while (v5 >= 18) {
            let v6 = v3 * v3 >> 63;
            let v7 = v6 >> 64;
            v4 = v4 | v7 << v5;
            v3 = v6 >> (v7 as u8);
            v5 = v5 - 1;
        };
        let v8 = 79211795220888330604833144832 + v4 * 59543866431366;
        let v9 = to_tick(v8 - 184467440737095516 >> 64);
        let v10 = to_tick(v8 + 15793534762490258745 >> 64);
        if (0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::eq(v9, v10)) {
            v9
        } else if (0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::lte(get_sqrt_price_at_tick(v10), arg0)) {
            v10
        } else {
            v9
        }
    }

    public fun max_tick() : u32 {
        443636
    }

    public fun min_tick() : u32 {
        443636
    }

    fun sqrt_price_at_negative_tick(arg0: u32) : u128 {
        let v0 = 18446744073709551616;
        let v1 = v0;
        if (arg0 & 1 != 0) {
            v1 = v0 * 18445821805675392311 >> 64;
        };
        if (arg0 & 2 != 0) {
            let v2 = v1 * 18444899583751176498;
            v1 = v2 >> 64;
        };
        if (arg0 & 4 != 0) {
            let v3 = v1 * 18443055278223354162;
            v1 = v3 >> 64;
        };
        if (arg0 & 8 != 0) {
            let v4 = v1 * 18439367220385604838;
            v1 = v4 >> 64;
        };
        if (arg0 & 16 != 0) {
            let v5 = v1 * 18431993317065449817;
            v1 = v5 >> 64;
        };
        if (arg0 & 32 != 0) {
            let v6 = v1 * 18417254355718160513;
            v1 = v6 >> 64;
        };
        if (arg0 & 64 != 0) {
            let v7 = v1 * 18387811781193591352;
            v1 = v7 >> 64;
        };
        if (arg0 & 128 != 0) {
            let v8 = v1 * 18329067761203520168;
            v1 = v8 >> 64;
        };
        if (arg0 & 256 != 0) {
            let v9 = v1 * 18212142134806087854;
            v1 = v9 >> 64;
        };
        if (arg0 & 512 != 0) {
            let v10 = v1 * 17980523815641551639;
            v1 = v10 >> 64;
        };
        if (arg0 & 1024 != 0) {
            let v11 = v1 * 17526086738831147013;
            v1 = v11 >> 64;
        };
        if (arg0 & 2048 != 0) {
            let v12 = v1 * 16651378430235024244;
            v1 = v12 >> 64;
        };
        if (arg0 & 4096 != 0) {
            let v13 = v1 * 15030750278693429944;
            v1 = v13 >> 64;
        };
        if (arg0 & 8192 != 0) {
            let v14 = v1 * 12247334978882834399;
            v1 = v14 >> 64;
        };
        if (arg0 & 16384 != 0) {
            let v15 = v1 * 8131365268884726200;
            v1 = v15 >> 64;
        };
        if (arg0 & 32768 != 0) {
            let v16 = v1 * 3584323654723342297;
            v1 = v16 >> 64;
        };
        if (arg0 & 65536 != 0) {
            let v17 = v1 * 696457651847595233;
            v1 = v17 >> 64;
        };
        if (arg0 & 131072 != 0) {
            let v18 = v1 * 26294789957452057;
            v1 = v18 >> 64;
        };
        if (arg0 & 262144 != 0) {
            let v19 = v1 * 37481735321082;
            v1 = v19 >> 64;
        };
        (v1 as u128)
    }

    fun sqrt_price_at_non_negative_tick(arg0: u32) : u128 {
        let v0 = 79228162514264337593543950336;
        let v1 = v0;
        if (arg0 & 1 != 0) {
            v1 = v0 * 79232123823359799118286999567 >> 96;
        };
        if (arg0 & 2 != 0) {
            let v2 = v1 * 79236085330515764027303304731;
            v1 = v2 >> 96;
        };
        if (arg0 & 4 != 0) {
            let v3 = v1 * 79244008939048815603706035061;
            v1 = v3 >> 96;
        };
        if (arg0 & 8 != 0) {
            let v4 = v1 * 79259858533276714757314932305;
            v1 = v4 >> 96;
        };
        if (arg0 & 16 != 0) {
            let v5 = v1 * 79291567232598584799939703904;
            v1 = v5 >> 96;
        };
        if (arg0 & 32 != 0) {
            let v6 = v1 * 79355022692464371645785046466;
            v1 = v6 >> 96;
        };
        if (arg0 & 64 != 0) {
            let v7 = v1 * 79482085999252804386437311141;
            v1 = v7 >> 96;
        };
        if (arg0 & 128 != 0) {
            let v8 = v1 * 79736823300114093921829183326;
            v1 = v8 >> 96;
        };
        if (arg0 & 256 != 0) {
            let v9 = v1 * 80248749790819932309965073892;
            v1 = v9 >> 96;
        };
        if (arg0 & 512 != 0) {
            let v10 = v1 * 81282483887344747381513967011;
            v1 = v10 >> 96;
        };
        if (arg0 & 1024 != 0) {
            let v11 = v1 * 83390072131320151908154831281;
            v1 = v11 >> 96;
        };
        if (arg0 & 2048 != 0) {
            let v12 = v1 * 87770609709833776024991924138;
            v1 = v12 >> 96;
        };
        if (arg0 & 4096 != 0) {
            let v13 = v1 * 97234110755111693312479820773;
            v1 = v13 >> 96;
        };
        if (arg0 & 8192 != 0) {
            let v14 = v1 * 119332217159966728226237229890;
            v1 = v14 >> 96;
        };
        if (arg0 & 16384 != 0) {
            let v15 = v1 * 179736315981702064433883588727;
            v1 = v15 >> 96;
        };
        if (arg0 & 32768 != 0) {
            let v16 = v1 * 407748233172238350107850275304;
            v1 = v16 >> 96;
        };
        if (arg0 & 65536 != 0) {
            let v17 = v1 * 2098478828474011932436660412517;
            v1 = v17 >> 96;
        };
        if (arg0 & 131072 != 0) {
            let v18 = v1 * 55581415166113811149459800483533;
            v1 = v18 >> 96;
        };
        if (arg0 & 262144 != 0) {
            let v19 = v1 * 38992368544603139932233054999993551;
            v1 = v19 >> 96;
        };
        ((v1 >> 32) as u128)
    }

    fun to_tick(arg0: u128) : 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32 {
        if (arg0 >= 4294967296) {
            0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::from(((arg0 - 4294967296) as u32), true)
        } else {
            0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::from(((4294967296 - arg0) as u32), false)
        }
    }

    // decompiled from Move bytecode v7
}

