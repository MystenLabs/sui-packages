module 0x1591b4d3b8bef8ad45a59d98507f62066405a6c4599398d62ded5b634a6f9fcd::charge {
    public(friend) fun in_output(arg0: u64, arg1: u64, arg2: u64, arg3: u64) : u64 {
        if (arg1 == 0) {
            return 0
        };
        let v0 = (arg2 as u256) * (arg3 as u256);
        assert!(v0 > 0, 13835058141181575170);
        let v1 = ((arg0 as u256) * (arg1 as u256) * 1000000000 + v0 - 1) / v0;
        assert!(v1 <= (arg0 as u256), 13835339629043318788);
        (v1 as u64)
    }

    // decompiled from Move bytecode v7
}

