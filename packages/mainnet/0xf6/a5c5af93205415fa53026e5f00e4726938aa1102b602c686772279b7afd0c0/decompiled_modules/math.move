module 0xf6a5c5af93205415fa53026e5f00e4726938aa1102b602c686772279b7afd0c0::math {
    public fun amount_to_usd(arg0: u64, arg1: u8, arg2: 0x308cded3c07953f1c721a20532d4397d04dbb26fdcf767b9f02412c7e57ea3a::float::Float) : 0x308cded3c07953f1c721a20532d4397d04dbb26fdcf767b9f02412c7e57ea3a::float::Float {
        0x308cded3c07953f1c721a20532d4397d04dbb26fdcf767b9f02412c7e57ea3a::float::mul(0x308cded3c07953f1c721a20532d4397d04dbb26fdcf767b9f02412c7e57ea3a::float::from_fraction(arg0, 0x1::u64::pow(10, arg1)), arg2)
    }

    public fun bp_scale() : u64 {
        10000
    }

    public fun saturating_sub(arg0: u64, arg1: u64) : u64 {
        if (arg0 > arg1) {
            arg0 - arg1
        } else {
            0
        }
    }

    public fun usd_to_amount(arg0: 0x308cded3c07953f1c721a20532d4397d04dbb26fdcf767b9f02412c7e57ea3a::float::Float, arg1: u8, arg2: 0x308cded3c07953f1c721a20532d4397d04dbb26fdcf767b9f02412c7e57ea3a::float::Float) : u64 {
        if (0x308cded3c07953f1c721a20532d4397d04dbb26fdcf767b9f02412c7e57ea3a::float::eq(arg2, 0x308cded3c07953f1c721a20532d4397d04dbb26fdcf767b9f02412c7e57ea3a::float::zero())) {
            return 0
        };
        0x308cded3c07953f1c721a20532d4397d04dbb26fdcf767b9f02412c7e57ea3a::float::floor(0x308cded3c07953f1c721a20532d4397d04dbb26fdcf767b9f02412c7e57ea3a::float::mul_u64(0x308cded3c07953f1c721a20532d4397d04dbb26fdcf767b9f02412c7e57ea3a::float::div(arg0, arg2), 0x1::u64::pow(10, arg1)))
    }

    // decompiled from Move bytecode v7
}

