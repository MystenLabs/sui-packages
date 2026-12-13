module 0xab8ecb5920ba1e6c515d11d96399985129f8e15b474b0a3aa5618c0957bf490d::obric_reader {
    fun read_u64(arg0: &vector<u8>, arg1: u64) : u64 {
        (*0x1::vector::borrow<u8>(arg0, arg1) as u64) | (*0x1::vector::borrow<u8>(arg0, arg1 + 1) as u64) << 8 | (*0x1::vector::borrow<u8>(arg0, arg1 + 2) as u64) << 16 | (*0x1::vector::borrow<u8>(arg0, arg1 + 3) as u64) << 24 | (*0x1::vector::borrow<u8>(arg0, arg1 + 4) as u64) << 32 | (*0x1::vector::borrow<u8>(arg0, arg1 + 5) as u64) << 40 | (*0x1::vector::borrow<u8>(arg0, arg1 + 6) as u64) << 48 | (*0x1::vector::borrow<u8>(arg0, arg1 + 7) as u64) << 56
    }

    public fun current<T0, T1>(arg0: &0xb84e63d22ea4822a0a333c250e790f69bf5c2ef0c63f4e120e05a6415991368f::v2::TradingPair<T0, T1>) : (u64, u64, u64, u64, u64, u64, u64, u64, bool, bool) {
        let v0 = 0x1::bcs::to_bytes<0xb84e63d22ea4822a0a333c250e790f69bf5c2ef0c63f4e120e05a6415991368f::v2::TradingPair<T0, T1>>(arg0);
        let v1 = 0x1::vector::length<u8>(&v0);
        let v2 = 0xab8ecb5920ba1e6c515d11d96399985129f8e15b474b0a3aa5618c0957bf490d::cursor::new(v0);
        0xab8ecb5920ba1e6c515d11d96399985129f8e15b474b0a3aa5618c0957bf490d::cursor::skip(&mut v2, 32);
        0xab8ecb5920ba1e6c515d11d96399985129f8e15b474b0a3aa5618c0957bf490d::cursor::skip(&mut v2, 16);
        (0xab8ecb5920ba1e6c515d11d96399985129f8e15b474b0a3aa5618c0957bf490d::cursor::read_u64(&mut v2), 0xab8ecb5920ba1e6c515d11d96399985129f8e15b474b0a3aa5618c0957bf490d::cursor::read_u64(&mut v2), 0xab8ecb5920ba1e6c515d11d96399985129f8e15b474b0a3aa5618c0957bf490d::cursor::read_u64(&mut v2), 0xab8ecb5920ba1e6c515d11d96399985129f8e15b474b0a3aa5618c0957bf490d::cursor::read_u64(&mut v2), 0xab8ecb5920ba1e6c515d11d96399985129f8e15b474b0a3aa5618c0957bf490d::cursor::read_u64(&mut v2), read_u64(&v0, v1 - 25), 0xab8ecb5920ba1e6c515d11d96399985129f8e15b474b0a3aa5618c0957bf490d::cursor::read_u64(&mut v2), 0xab8ecb5920ba1e6c515d11d96399985129f8e15b474b0a3aa5618c0957bf490d::cursor::read_u64(&mut v2), *0x1::vector::borrow<u8>(&v0, v1 - 26) == 1, *0x1::vector::borrow<u8>(&v0, v1 - 17) == 1)
    }

    public fun current_unless_selected<T0, T1>(arg0: &0xb84e63d22ea4822a0a333c250e790f69bf5c2ef0c63f4e120e05a6415991368f::v2::TradingPair<T0, T1>, arg1: &vector<bool>) : (u64, u64, u64, u64, u64, u64, u64, u64, bool, bool) {
        let v0 = true;
        if (0x1::vector::contains<bool>(arg1, &v0)) {
            return (1, 1, 1, 1, 1, 1, 1, 1, false, false)
        };
        current<T0, T1>(arg0)
    }

    public fun pair_bcs<T0, T1>(arg0: &0xb84e63d22ea4822a0a333c250e790f69bf5c2ef0c63f4e120e05a6415991368f::v2::TradingPair<T0, T1>) : vector<u8> {
        0x1::bcs::to_bytes<0xb84e63d22ea4822a0a333c250e790f69bf5c2ef0c63f4e120e05a6415991368f::v2::TradingPair<T0, T1>>(arg0)
    }

    // decompiled from Move bytecode v7
}

