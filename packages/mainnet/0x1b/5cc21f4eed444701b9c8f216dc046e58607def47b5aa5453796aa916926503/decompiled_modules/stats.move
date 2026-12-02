module 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats {
    struct Stats has copy, drop, store {
        pos0: u128,
    }

    public fun to_string(arg0: &Stats) : 0x1::string::String {
        let v0 = b"";
        let v1 = 0;
        while (v1 < (15 as u64)) {
            0x1::vector::push_back<u8>(&mut v0, ((arg0.pos0 >> 8 * (v1 as u8) & 255) as u8));
            v1 = v1 + 1;
        };
        let v2 = 0x1::vector::empty<0x1::string::String>();
        0x1::vector::reverse<u8>(&mut v0);
        let v3 = 0;
        while (v3 < 0x1::vector::length<u8>(&v0)) {
            let v4 = 0x1::vector::pop_back<u8>(&mut v0);
            let v5 = if (v4 >= 128) {
                let v6 = 0x1::string::utf8(b"-");
                0x1::string::append(&mut v6, 0x1::u8::to_string(v4 - 128));
                v6
            } else {
                0x1::u8::to_string(v4)
            };
            0x1::vector::push_back<0x1::string::String>(&mut v2, v5);
            v3 = v3 + 1;
        };
        0x1::vector::destroy_empty<u8>(v0);
        0xd3977293c984ff2f916870aa53aed338d4b2aab2952e98be70c62bc3a886173a::format::format(0x1::string::utf8(b"MOB:{} AIM:{} HP:{} ARM:{} DOG:{} DEF:{} DMG:{} SPR:{} PLO:{} CRT:{} IDG:{} ARS:{} ENV:{} RAN:{} AMM:{}"), v2)
    }

    public fun new(arg0: u8, arg1: u8, arg2: u8, arg3: u8, arg4: u8) : Stats {
        let v0 = 0x1::vector::empty<u8>();
        let v1 = &mut v0;
        0x1::vector::push_back<u8>(v1, arg0);
        0x1::vector::push_back<u8>(v1, arg1);
        0x1::vector::push_back<u8>(v1, arg2);
        0x1::vector::push_back<u8>(v1, arg3);
        0x1::vector::push_back<u8>(v1, arg4);
        let v2 = 0;
        let v3 = 0;
        0x1::vector::reverse<u8>(&mut v0);
        while (v3 < (0x1::vector::length<u8>(&v0) as u8)) {
            v2 = v2 | (0x1::vector::pop_back<u8>(&mut v0) as u128) << 8 * v3;
            v3 = v3 + 1;
        };
        Stats{pos0: v2}
    }

    public fun add(arg0: &Stats, arg1: &Stats) : Stats {
        let v0 = arg0.pos0;
        let v1 = arg1.pos0;
        let v2 = 128;
        let v3 = v0 & 1329227995784915872903807060280344575;
        let v4 = 0;
        while (v4 < 15 && v1 >> 8 * v4 != 0) {
            let v5 = 8 * v4;
            let v6 = ((v1 >> v5 & 255) as u8);
            v4 = v4 + 1;
            if (v6 == 0 || v6 == v2) {
                continue
            };
            let v7 = ((v0 >> v5 & 255) as u8);
            let v8 = if (v6 > v2) {
                v7 - 0x1::u8::min(v6 - v2, v7)
            } else {
                v7 + v6
            };
            let v9 = v3 & 0x1::u128::bitwise_not(255 << v5);
            v3 = v9 | (0x1::u8::min(v8, 128 - 1) as u128) << v5;
        };
        Stats{pos0: v3}
    }

    public fun aim(arg0: &Stats) : u8 {
        ((arg0.pos0 >> 8 & 255) as u8)
    }

    public fun ammo(arg0: &Stats) : u8 {
        ((arg0.pos0 >> 112 & 255) as u8)
    }

    public fun area_size(arg0: &Stats) : u8 {
        ((arg0.pos0 >> 88 & 255) as u8)
    }

    public fun armor(arg0: &Stats) : u8 {
        ((arg0.pos0 >> 24 & 255) as u8)
    }

    public fun can_be_dodged(arg0: &Stats) : u8 {
        ((arg0.pos0 >> 80 & 255) as u8)
    }

    public fun crit_chance(arg0: &Stats) : u8 {
        ((arg0.pos0 >> 72 & 255) as u8)
    }

    public fun damage(arg0: &Stats) : u8 {
        ((arg0.pos0 >> 48 & 255) as u8)
    }

    public fun default() : Stats {
        new(7, 65, 10, 0, 0)
    }

    public fun default_armor() : Stats {
        new(0, 0, 0, 0, 0)
    }

    public fun default_weapon() : Stats {
        Stats{pos0: 15658020215228015532142995150209024}
    }

    public fun defense(arg0: &Stats) : u8 {
        ((arg0.pos0 >> 40 & 255) as u8)
    }

    public fun dodge(arg0: &Stats) : u8 {
        ((arg0.pos0 >> 32 & 255) as u8)
    }

    public fun env_damage(arg0: &Stats) : u8 {
        ((arg0.pos0 >> 96 & 255) as u8)
    }

    public(friend) fun from_bcs(arg0: &mut 0x2::bcs::BCS) : Stats {
        Stats{pos0: 0x2::bcs::peel_u128(arg0)}
    }

    public fun from_bytes(arg0: vector<u8>) : Stats {
        let v0 = 0x2::bcs::new(arg0);
        let v1 = &mut v0;
        from_bcs(v1)
    }

    public fun health(arg0: &Stats) : u8 {
        ((arg0.pos0 >> 16 & 255) as u8)
    }

    public fun inner(arg0: &Stats) : u128 {
        arg0.pos0
    }

    public fun mobility(arg0: &Stats) : u8 {
        ((arg0.pos0 >> 0 & 255) as u8)
    }

    public fun negate(arg0: &Stats) : Stats {
        let v0 = 128;
        let v1 = b"";
        let v2 = 0;
        while (v2 < (15 as u64)) {
            0x1::vector::push_back<u8>(&mut v1, ((arg0.pos0 >> 8 * (v2 as u8) & 255) as u8));
            v2 = v2 + 1;
        };
        let v3 = b"";
        0x1::vector::reverse<u8>(&mut v1);
        let v4 = 0;
        while (v4 < 0x1::vector::length<u8>(&v1)) {
            let v5 = 0x1::vector::pop_back<u8>(&mut v1);
            let v6 = if (v5 > v0) {
                v5 - v0
            } else {
                v5 + v0
            };
            0x1::vector::push_back<u8>(&mut v3, v6);
            v4 = v4 + 1;
        };
        0x1::vector::destroy_empty<u8>(v1);
        let v7 = 0;
        let v8 = 0;
        0x1::vector::reverse<u8>(&mut v3);
        while (v8 < (0x1::vector::length<u8>(&v3) as u8)) {
            v7 = v7 | (0x1::vector::pop_back<u8>(&mut v3) as u128) << 8 * v8;
            v8 = v8 + 1;
        };
        Stats{pos0: v7}
    }

    public fun new_unchecked(arg0: u128) : Stats {
        Stats{pos0: arg0}
    }

    public fun plus_one(arg0: &Stats) : u8 {
        ((arg0.pos0 >> 64 & 255) as u8)
    }

    public fun range(arg0: &Stats) : u8 {
        ((arg0.pos0 >> 104 & 255) as u8)
    }

    public fun spread(arg0: &Stats) : u8 {
        ((arg0.pos0 >> 56 & 255) as u8)
    }

    // decompiled from Move bytecode v7
}

