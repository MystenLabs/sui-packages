module 0x7403b09026b22f9ae2e1f7481a7e2a5f63a84fc61b4d33c7d43e9d7b6d35000c::witness_lock {
    struct HotPotato<T0> {
        obj: T0,
        witness: 0x1::string::String,
    }

    fun invalid_witness() : u64 {
        abort 0
    }

    public fun unwrap<T0, T1: drop>(arg0: &0x7403b09026b22f9ae2e1f7481a7e2a5f63a84fc61b4d33c7d43e9d7b6d35000c::ecosystem::Version, arg1: HotPotato<T0>, arg2: T1) : T0 {
        0x7403b09026b22f9ae2e1f7481a7e2a5f63a84fc61b4d33c7d43e9d7b6d35000c::ecosystem::version_check(arg0);
        let HotPotato {
            obj     : v0,
            witness : v1,
        } = arg1;
        assert!(0x1::string::from_ascii(0x1::type_name::into_string(0x1::type_name::with_defining_ids<T1>())) == v1, invalid_witness());
        v0
    }

    public fun wrap<T0>(arg0: &0x7403b09026b22f9ae2e1f7481a7e2a5f63a84fc61b4d33c7d43e9d7b6d35000c::ecosystem::Version, arg1: T0, arg2: 0x1::string::String) : HotPotato<T0> {
        0x7403b09026b22f9ae2e1f7481a7e2a5f63a84fc61b4d33c7d43e9d7b6d35000c::ecosystem::version_check(arg0);
        HotPotato<T0>{
            obj     : arg1,
            witness : arg2,
        }
    }

    // decompiled from Move bytecode v7
}

