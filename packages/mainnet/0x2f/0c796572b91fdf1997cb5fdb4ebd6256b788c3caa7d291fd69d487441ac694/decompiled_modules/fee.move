module 0x78a13a0eb94d4370ad8e4f3c238b83c5e61a866350ca233e3811131c07de42df::fee {
    public fun after_discount(arg0: u64, arg1: u64) : u64 {
        arg0 - on_price(arg0, arg1)
    }

    public fun max_fee_bps() : u64 {
        300
    }

    public fun max_price() : u64 {
        10000000000000000000
    }

    public fun on_price(arg0: u64, arg1: u64) : u64 {
        (((arg0 as u128) * (arg1 as u128) / 10000) as u64)
    }

    // decompiled from Move bytecode v6
}

