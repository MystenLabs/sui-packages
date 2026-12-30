module 0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::guard {
    public fun clamp(arg0: 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::I32, arg1: 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::I32, arg2: 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::I32) : 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::I32 {
        if (0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::lt(arg0, arg1)) {
            arg1
        } else if (0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::gt(arg0, arg2)) {
            arg2
        } else {
            arg0
        }
    }

    public fun fair_out(arg0: 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::I32, arg1: u64, arg2: bool) : u64 {
        let v0 = (0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::tick_math::get_sqrt_price_at_tick(arg0) as u256);
        let v1 = if (arg2) {
            (arg1 as u256) * v0 * v0 >> 128
        } else {
            ((arg1 as u256) << 128) / v0 * v0
        };
        assert!(v1 <= 18446744073709551615, 100);
        (v1 as u64)
    }

    public fun in_band(arg0: 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::I32, arg1: 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::I32, arg2: 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::I32) : bool {
        0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::gte(arg0, arg1) && 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::lte(arg0, arg2)
    }

    public fun loan_floor(arg0: 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::I32, arg1: u64, arg2: bool, arg3: u64) : u64 {
        let v0 = (((fair_out(arg0, arg1, arg2) as u128) + 1) * (10000 - (arg3 as u128)) + 10000 - 1) / 10000;
        assert!((v0 as u256) <= 18446744073709551615, 100);
        (v0 as u64)
    }

    public fun min_out(arg0: 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::I32, arg1: u64, arg2: bool, arg3: u64) : u64 {
        (((fair_out(arg0, arg1, arg2) as u128) * (10000 - (arg3 as u128)) / 10000) as u64)
    }

    public fun step_toward(arg0: 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::I32, arg1: 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::I32, arg2: u32) : 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::I32 {
        if (tick_distance(arg0, arg1) <= arg2) {
            arg1
        } else if (0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::gt(arg1, arg0)) {
            0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::add(arg0, 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::from(arg2))
        } else {
            0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::sub(arg0, 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::from(arg2))
        }
    }

    public fun tick_distance(arg0: 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::I32, arg1: 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::I32) : u32 {
        0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::abs_u32(0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::sub(arg0, arg1))
    }

    public fun worth(arg0: 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::I32, arg1: u64, arg2: u64) : u64 {
        let v0 = (0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::tick_math::get_sqrt_price_at_tick(arg0) as u256);
        (0x1::u256::min(((arg1 as u256) * v0 * v0 >> 128) + (arg2 as u256), 18446744073709551615) as u64)
    }

    // decompiled from Move bytecode v7
}

