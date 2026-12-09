module 0x18665d066c9826d2c89a34ecdaddf8b5e04d5027f235d4e51878365ed043ff67::liquidity {
    public(friend) fun by_amount_a() : bool {
        true
    }

    public(friend) fun by_amount_b() : bool {
        false
    }

    public(friend) fun capped(arg0: u64, arg1: u64) : u64 {
        0x1::u64::min(arg0, arg1)
    }

    // decompiled from Move bytecode v7
}

