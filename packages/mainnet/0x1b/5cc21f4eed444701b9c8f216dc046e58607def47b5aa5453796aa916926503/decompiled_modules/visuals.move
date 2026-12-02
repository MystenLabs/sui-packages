module 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::visuals {
    struct Visuals has copy, drop, store {
        head: u256,
        face: u256,
        eyes: u256,
        body: u256,
        outfit: u256,
    }

    public fun default() : Visuals {
        Visuals{
            head   : 0,
            face   : 0,
            eyes   : 0,
            body   : 0,
            outfit : 0,
        }
    }

    public fun new(arg0: vector<u8>, arg1: vector<u8>, arg2: vector<u8>, arg3: vector<u8>, arg4: vector<u8>) : Visuals {
        Visuals{
            head   : pack(arg0),
            face   : pack(arg1),
            eyes   : pack(arg2),
            body   : pack(arg3),
            outfit : pack(arg4),
        }
    }

    public fun new_unchecked(arg0: u256, arg1: u256, arg2: u256, arg3: u256, arg4: u256) : Visuals {
        Visuals{
            head   : arg0,
            face   : arg1,
            eyes   : arg2,
            body   : arg3,
            outfit : arg4,
        }
    }

    fun pack(arg0: vector<u8>) : u256 {
        assert!(0x1::vector::length<u8>(&arg0) <= 32, 0);
        let v0 = 0;
        let v1 = 0;
        0x1::vector::reverse<u8>(&mut arg0);
        while (v1 < (0x1::vector::length<u8>(&arg0) as u8)) {
            v0 = v0 | (0x1::vector::pop_back<u8>(&mut arg0) as u256) << 8 * v1;
            v1 = v1 + 1;
        };
        v0
    }

    // decompiled from Move bytecode v7
}

