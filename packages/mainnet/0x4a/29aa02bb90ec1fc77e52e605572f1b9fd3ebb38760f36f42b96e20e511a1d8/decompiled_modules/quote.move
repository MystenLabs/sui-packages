module 0x3ff9de33db46741d6b9abf0b02e3ea4c6f1815a3bfc2830c0fd9637c93089839::quote {
    struct Quote<phantom T0, phantom T1> has copy, drop, store {
        amount_in: u64,
        amount_out: u64,
        expiry_ms: u64,
    }

    public fun amount_in<T0, T1>(arg0: &Quote<T0, T1>) : u64 {
        arg0.amount_in
    }

    public fun amount_out<T0, T1>(arg0: &Quote<T0, T1>) : u64 {
        arg0.amount_out
    }

    public fun expiry_ms<T0, T1>(arg0: &Quote<T0, T1>) : u64 {
        arg0.expiry_ms
    }

    public fun new<T0, T1>(arg0: u64, arg1: u64, arg2: u64) : Quote<T0, T1> {
        assert!(arg0 > 0 && arg1 > 0, 1);
        assert!(0x1::type_name::with_original_ids<T0>() != 0x1::type_name::with_original_ids<T1>(), 0);
        Quote<T0, T1>{
            amount_in  : arg0,
            amount_out : arg1,
            expiry_ms  : arg2,
        }
    }

    // decompiled from Move bytecode v7
}

