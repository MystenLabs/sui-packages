module 0x3548cc77f3703e2a5ede355be462537b6ec636972bcc3faf2fd19b203444017d::price {
    struct Price has copy, drop, store {
        output: u64,
        input: u64,
    }

    public fun input(arg0: &Price) : u64 {
        arg0.input
    }

    public fun is_at_least(arg0: &Price, arg1: &Price) : bool {
        is_met_by(arg1, arg0.input, arg0.output)
    }

    public fun is_met_by(arg0: &Price, arg1: u64, arg2: u64) : bool {
        (arg2 as u128) * (arg0.input as u128) >= (arg1 as u128) * (arg0.output as u128)
    }

    public fun new(arg0: u64, arg1: u64) : Price {
        assert!(arg0 > 0 && arg1 > 0, 2);
        Price{
            output : arg0,
            input  : arg1,
        }
    }

    public fun output(arg0: &Price) : u64 {
        arg0.output
    }

    // decompiled from Move bytecode v7
}

