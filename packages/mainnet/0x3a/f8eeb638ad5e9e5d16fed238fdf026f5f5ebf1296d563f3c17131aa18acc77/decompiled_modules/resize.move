module 0x3af8eeb638ad5e9e5d16fed238fdf026f5f5ebf1296d563f3c17131aa18acc77::resize {
    struct Previews {
        scales: vector<u64>,
        covered: vector<bool>,
        worth: vector<u128>,
    }

    public fun add(arg0: u64, arg1: u64) : u64 {
        arg0 + arg1
    }

    public fun begin() : Previews {
        Previews{
            scales  : vector[],
            covered : vector[],
            worth   : vector[],
        }
    }

    public fun code_no_scale() : u64 {
        2
    }

    public fun code_nothing() : u64 {
        1
    }

    public fun code_scale() : u64 {
        3
    }

    public fun coin(arg0: &mut Previews, arg1: u64, arg2: u64, arg3: u64) {
        let v0 = 0x1::vector::length<u64>(&arg0.scales);
        assert!(v0 > 0, 2);
        if (arg1 < arg2) {
            *0x1::vector::borrow_mut<bool>(&mut arg0.covered, v0 - 1) = false;
        } else {
            let v1 = 0x1::vector::borrow_mut<u128>(&mut arg0.worth, v0 - 1);
            *v1 = *v1 + ((arg1 - arg2) as u128) * (arg3 as u128);
        };
    }

    public fun decide(arg0: Previews, arg1: u128) : u64 {
        let v0 = decide_or_zero(arg0, arg1);
        nonzero(v0);
        v0
    }

    public fun decide_or_zero(arg0: Previews, arg1: u128) : u64 {
        let Previews {
            scales  : v0,
            covered : v1,
            worth   : v2,
        } = arg0;
        let v3 = v2;
        let v4 = v1;
        let v5 = v0;
        let v6 = 0;
        let v7 = 0;
        let v8 = 0;
        while (v8 < 0x1::vector::length<u64>(&v5)) {
            let v9 = if (*0x1::vector::borrow<bool>(&v4, v8)) {
                if (*0x1::vector::borrow<u128>(&v3, v8) >= arg1) {
                    v6 == 0 || *0x1::vector::borrow<u128>(&v3, v8) > v7
                } else {
                    false
                }
            } else {
                false
            };
            if (v9) {
                v6 = *0x1::vector::borrow<u64>(&v5, v8);
                v7 = *0x1::vector::borrow<u128>(&v3, v8);
            };
            v8 = v8 + 1;
        };
        v6
    }

    public fun max(arg0: u64, arg1: u64) : u64 {
        if (arg0 > arg1) {
            arg0
        } else {
            arg1
        }
    }

    public fun min(arg0: u64, arg1: u64) : u64 {
        if (arg0 < arg1) {
            arg0
        } else {
            arg1
        }
    }

    public fun nonzero(arg0: u64) {
        assert!(arg0 > 0, 1);
    }

    public fun of(arg0: u64, arg1: u64) : u64 {
        (((arg0 as u128) * (arg1 as u128) / (1000000 as u128)) as u64)
    }

    public fun scale(arg0: &mut Previews, arg1: u64) {
        assert!(arg1 > 0 && arg1 <= 1000000, 3);
        0x1::vector::push_back<u64>(&mut arg0.scales, arg1);
        0x1::vector::push_back<bool>(&mut arg0.covered, true);
        0x1::vector::push_back<u128>(&mut arg0.worth, 0);
    }

    public fun share(arg0: u64, arg1: u64, arg2: u64) : u64 {
        if (arg2 == 0 || arg1 >= arg2) {
            arg0
        } else {
            (((arg0 as u128) * (arg1 as u128) / (arg2 as u128)) as u64)
        }
    }

    public fun still_owed(arg0: u64, arg1: u64) : u64 {
        if (arg0 > arg1) {
            arg0 - arg1
        } else {
            0
        }
    }

    public fun sub(arg0: u64, arg1: u64) : u64 {
        if (arg0 > arg1) {
            arg0 - arg1
        } else {
            0
        }
    }

    // decompiled from Move bytecode v7
}

