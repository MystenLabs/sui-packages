module 0xfabf78a0edef0924f6b391277ccb56ec20761a2c88452e10c39242e384ff9c99::math {
    public fun bps() : u64 {
        10000
    }

    public fun fee_amount(arg0: u64, arg1: u64) : u64 {
        mul_bps(arg0, arg1)
    }

    public fun max_bet(arg0: u64, arg1: u64, arg2: u64) : u64 {
        0x1::u64::min(mul_bps(arg0, arg1), arg2)
    }

    public fun mul_bps(arg0: u64, arg1: u64) : u64 {
        (((arg0 as u128) * (arg1 as u128) / (10000 as u128)) as u64)
    }

    // decompiled from Move bytecode v6
}

