module 0xff8b25ba408eb52d921bd729bf218e0879fe9d3c1fee63c7e7468980a9ba93f5::m3c5bb0168ec97863fdf317b7 {
    public fun fb6b7b20849d154c4a7756747(arg0: &0xe84b649199654d18c38e727212f5d8dacfc3cf78d60d0a7fc85fd589f280eb2b::oracles::OracleRegistry, arg1: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg2: u64, arg3: &0x2::clock::Clock) : 0xe84b649199654d18c38e727212f5d8dacfc3cf78d60d0a7fc85fd589f280eb2b::oracles::OraclePriceUpdate {
        0xe84b649199654d18c38e727212f5d8dacfc3cf78d60d0a7fc85fd589f280eb2b::oracles::get_pyth_price_pro_compatible(arg0, arg1, arg2, arg3)
    }

    // decompiled from Move bytecode v7
}

