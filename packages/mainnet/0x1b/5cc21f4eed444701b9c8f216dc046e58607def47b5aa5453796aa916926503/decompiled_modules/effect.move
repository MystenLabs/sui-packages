module 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::effect {
    struct Effect has copy, drop, store {
        pos0: u8,
    }

    public fun daze() : Effect {
        Effect{pos0: 0 << 4 | 2}
    }

    public(friend) fun from_bcs(arg0: &mut 0x2::bcs::BCS) : Effect {
        let v0 = 0x2::bcs::peel_u8(arg0);
        new(v0 >> 4, v0 & 15)
    }

    public fun is_daze(arg0: &Effect) : bool {
        kind(arg0) == 0
    }

    public fun is_smoke(arg0: &Effect) : bool {
        kind(arg0) == 1
    }

    public fun kind(arg0: &Effect) : u8 {
        arg0.pos0 >> 4
    }

    public fun modifier(arg0: &Effect) : 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::Stats {
        let v0 = arg0.pos0 >> 4;
        let v1 = &v0;
        let v2 = 0;
        let v3 = if (v1 == &v2) {
            1095216725760
        } else {
            let v4 = 1;
            assert!(v1 == &v4, 13906834625314947071);
            32985348873728
        };
        0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::new_unchecked(v3)
    }

    public fun new(arg0: u8, arg1: u8) : Effect {
        let v0 = if (arg0 <= 1) {
            if (arg1 > 0) {
                arg1 <= 15
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 0);
        Effect{pos0: arg0 << 4 | arg1}
    }

    public(friend) fun refresh(arg0: &mut Effect, arg1: Effect) {
        arg0.pos0 = 0x1::u8::max(arg0.pos0, arg1.pos0);
    }

    public fun smoke() : Effect {
        Effect{pos0: 1 << 4 | 2}
    }

    public(friend) fun tick(arg0: &mut Effect) : bool {
        arg0.pos0 = arg0.pos0 - 1;
        arg0.pos0 & 15 != 0
    }

    public fun turns(arg0: &Effect) : u8 {
        arg0.pos0 & 15
    }

    // decompiled from Move bytecode v7
}

