module 0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::bucket {
    struct Bucket has copy, drop, store {
        cap: u64,
        level: u128,
        at: u64,
    }

    public(friend) fun empty(arg0: u64, arg1: u64) : Bucket {
        Bucket{
            cap   : arg0,
            level : 0,
            at    : arg1,
        }
    }

    public fun available(arg0: &Bucket, arg1: u64) : u64 {
        ((level_at(arg0, arg1) / 86400000) as u64)
    }

    public fun cap(arg0: &Bucket) : u64 {
        arg0.cap
    }

    public(friend) fun give(arg0: &mut Bucket, arg1: u64, arg2: u64) {
        arg0.level = 0x1::u128::min(level_at(arg0, arg2) + (arg1 as u128) * 86400000, (arg0.cap as u128) * 86400000);
        arg0.at = arg2;
    }

    fun level_at(arg0: &Bucket, arg1: u64) : u128 {
        let v0 = if (arg1 > arg0.at) {
            0x1::u128::min(((arg1 - arg0.at) as u128), 86400000)
        } else {
            0
        };
        0x1::u128::min(arg0.level + (arg0.cap as u128) * v0, (arg0.cap as u128) * 86400000)
    }

    public(friend) fun set_cap(arg0: &mut Bucket, arg1: u64, arg2: u64) {
        arg0.level = 0x1::u128::min(level_at(arg0, arg2), (arg1 as u128) * 86400000);
        arg0.cap = arg1;
        arg0.at = arg2;
    }

    public(friend) fun take(arg0: &mut Bucket, arg1: u64, arg2: u64) {
        let v0 = level_at(arg0, arg2);
        let v1 = (arg1 as u128) * 86400000;
        assert!(v1 <= v0, 200);
        arg0.level = v0 - v1;
        arg0.at = arg2;
    }

    public(friend) fun take_upto(arg0: &mut Bucket, arg1: u64, arg2: u64) {
        let v0 = level_at(arg0, arg2);
        arg0.level = v0 - 0x1::u128::min((arg1 as u128) * 86400000, v0);
        arg0.at = arg2;
    }

    // decompiled from Move bytecode v7
}

