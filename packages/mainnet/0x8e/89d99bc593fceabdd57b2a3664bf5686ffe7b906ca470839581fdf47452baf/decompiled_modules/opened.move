module 0x18665d066c9826d2c89a34ecdaddf8b5e04d5027f235d4e51878365ed043ff67::opened {
    struct Opened has copy, drop {
        pool_id: 0x2::object::ID,
        position_id: 0x2::object::ID,
        lower_tick: u32,
        upper_tick: u32,
        liquidity: u128,
    }

    public(friend) fun emit(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: u32, arg3: u32, arg4: u128) {
        let v0 = Opened{
            pool_id     : arg0,
            position_id : arg1,
            lower_tick  : arg2,
            upper_tick  : arg3,
            liquidity   : arg4,
        };
        0x2::event::emit<Opened>(v0);
    }

    // decompiled from Move bytecode v7
}

