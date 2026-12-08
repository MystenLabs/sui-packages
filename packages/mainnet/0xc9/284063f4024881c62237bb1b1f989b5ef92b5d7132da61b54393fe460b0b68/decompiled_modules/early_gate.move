module 0xc9284063f4024881c62237bb1b1f989b5ef92b5d7132da61b54393fe460b0b68::early_gate {
    public fun check_clmm_ge(arg0: u128, arg1: u128, arg2: u128, arg3: u128) {
        assert!(arg0 >= arg1, 1001);
        assert!(arg2 >= arg3, 1003);
    }

    public fun check_clmm_le(arg0: u128, arg1: u128, arg2: u128, arg3: u128) {
        assert!(arg0 <= arg1, 1002);
        assert!(arg2 >= arg3, 1003);
    }

    public fun check_clmm_range(arg0: u128, arg1: u128, arg2: u128, arg3: u128, arg4: u128) {
        assert!(arg0 >= arg1, 1001);
        assert!(arg0 <= arg2, 1002);
        assert!(arg3 >= arg4, 1003);
    }

    public fun check_opt_u64_ge(arg0: 0x1::option::Option<u64>, arg1: u64) {
        assert!(0x1::option::is_some<u64>(&arg0), 1008);
        assert!(*0x1::option::borrow<u64>(&arg0) >= arg1, 1001);
    }

    public fun check_opt_u64_le(arg0: 0x1::option::Option<u64>, arg1: u64) {
        assert!(0x1::option::is_some<u64>(&arg0), 1008);
        assert!(*0x1::option::borrow<u64>(&arg0) <= arg1, 1002);
    }

    public fun check_reserves_min(arg0: u64, arg1: u64, arg2: u64, arg3: u64) {
        assert!(arg0 >= arg2 && arg1 >= arg3, 1004);
    }

    public fun check_reserves_ratio_ge(arg0: u64, arg1: u64, arg2: u128, arg3: u128, arg4: u64, arg5: u64) {
        assert!(arg0 >= arg4 && arg1 >= arg5, 1004);
        assert!((arg0 as u128) * arg3 >= arg2 * (arg1 as u128), 1001);
    }

    public fun check_u128_ge(arg0: u128, arg1: u128) {
        assert!(arg0 >= arg1, 1001);
    }

    public fun check_u128_le(arg0: u128, arg1: u128) {
        assert!(arg0 <= arg1, 1002);
    }

    public fun check_u32_range(arg0: u32, arg1: u32, arg2: u32) {
        assert!(arg0 >= arg1 && arg0 <= arg2, 1005);
    }

    public fun check_u64_ge(arg0: u64, arg1: u64) {
        assert!(arg0 >= arg1, 1006);
    }

    public fun check_u64_le(arg0: u64, arg1: u64) {
        assert!(arg0 <= arg1, 1006);
    }

    public fun check_u64_range(arg0: u64, arg1: u64, arg2: u64) {
        assert!(arg0 >= arg1 && arg0 <= arg2, 1006);
    }

    public fun check_vec_reserves_ge(arg0: vector<u64>, arg1: u64, arg2: u64, arg3: u128, arg4: u128, arg5: u64, arg6: u64) {
        let v0 = 0x1::vector::length<u64>(&arg0);
        assert!(arg1 < v0 && arg2 < v0, 1007);
        check_reserves_ratio_ge(*0x1::vector::borrow<u64>(&arg0, arg1), *0x1::vector::borrow<u64>(&arg0, arg2), arg3, arg4, arg5, arg6);
    }

    // decompiled from Move bytecode v7
}

