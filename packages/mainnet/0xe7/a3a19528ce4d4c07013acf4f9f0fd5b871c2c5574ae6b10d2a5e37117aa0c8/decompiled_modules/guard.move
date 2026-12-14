module 0xe7a3a19528ce4d4c07013acf4f9f0fd5b871c2c5574ae6b10d2a5e37117aa0c8::guard {
    struct Ticket<phantom T0, phantom T1> {
        min_return: u64,
        min_fee_change: u64,
    }

    public fun begin<T0, T1>(arg0: &0x2::clock::Clock, arg1: u64, arg2: &0x2::coin::Coin<T0>, arg3: &0x2::coin::Coin<T1>, arg4: u64, arg5: u64) : Ticket<T0, T1> {
        let v0 = 0x2::clock::timestamp_ms(arg0);
        assert!(arg1 >= v0, 101);
        assert!(arg1 - v0 <= 3000, 104);
        let v1 = 0x2::coin::value<T0>(arg2);
        let v2 = if (v1 > 0) {
            if (arg4 > 0) {
                arg4 <= 18446744073709551615 - v1
            } else {
                false
            }
        } else {
            false
        };
        assert!(v2, 105);
        let v3 = 0x2::coin::value<T1>(arg3);
        assert!(arg5 <= v3, 108);
        assert!(0x1::type_name::with_original_ids<T0>() != 0x1::type_name::with_original_ids<T1>(), 109);
        Ticket<T0, T1>{
            min_return     : v1 + arg4,
            min_fee_change : v3 - arg5,
        }
    }

    public fun finish<T0, T1>(arg0: Ticket<T0, T1>, arg1: &0x2::coin::Coin<T0>, arg2: &0x2::coin::Coin<T1>) {
        let Ticket {
            min_return     : v0,
            min_fee_change : v1,
        } = arg0;
        assert!(0x2::coin::value<T0>(arg1) >= v0, 106);
        assert!(0x2::coin::value<T1>(arg2) >= v1, 107);
    }

    public fun price_u128(arg0: u128, arg1: u128, arg2: bool) {
        let v0 = if (arg0 > 0) {
            if (arg1 > 0) {
                arg2 && arg0 <= arg1 || arg0 >= arg1
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 102);
    }

    public fun price_u64(arg0: u64, arg1: u64, arg2: bool) {
        let v0 = if (arg0 > 0) {
            if (arg1 > 0) {
                arg2 && arg0 <= arg1 || arg0 >= arg1
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 103);
    }

    // decompiled from Move bytecode v7
}

