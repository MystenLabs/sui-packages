module 0x1a296ad557b324c9ea888d735c78c61d380675d9083fe298b994c39dd66b316b::bench {
    public fun loop_n(arg0: u64) : u64 {
        let v0 = 0;
        let v1 = 0;
        while (v0 < arg0) {
            v1 = v1 + 1;
            v0 = v0 + 1;
        };
        v1
    }

    // decompiled from Move bytecode v7
}

