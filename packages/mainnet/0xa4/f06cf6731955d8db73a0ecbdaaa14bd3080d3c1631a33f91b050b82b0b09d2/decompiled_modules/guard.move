module 0xa4f06cf6731955d8db73a0ecbdaaa14bd3080d3c1631a33f91b050b82b0b09d2::guard {
    public fun assert_scallop_debt<T0>(arg0: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg1: u64) {
        let v0 = 0x1::type_name::get<T0>();
        assert!(0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::has_coin_x_as_debt(arg0, v0), 1);
        let (v1, _) = 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::debt(arg0, v0);
        assert!(v1 > 0 && v1 >= arg1, 1);
    }

    public fun assert_scallop_position<T0, T1>(arg0: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg1: u64, arg2: u64) {
        let v0 = 0x1::type_name::get<T0>();
        assert!(0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::has_coin_x_as_debt(arg0, v0), 1);
        let (v1, _) = 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::debt(arg0, v0);
        assert!(v1 > 0 && v1 >= arg1, 1);
        let v3 = 0x1::type_name::get<T1>();
        assert!(0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::has_coin_x_as_collateral(arg0, v3), 5);
        let v4 = 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::collateral(arg0, v3);
        assert!(v4 > 0 && v4 >= arg2, 5);
    }

    public fun assert_scallop_position_compounded<T0, T1>(arg0: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg1: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg2: u64, arg3: u64) {
        let v0 = 0x1::type_name::get<T0>();
        assert!(0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::has_coin_x_as_debt(arg0, v0), 1);
        let (v1, v2) = 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::debt(arg0, v0);
        let v3 = 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::borrow_index(arg1, v0);
        let v4 = if (v2 > 0 && v3 > v2) {
            let v5 = (v1 as u128) * (v3 as u128) / (v2 as u128);
            if (v5 > 18446744073709551615) {
                18446744073709551615
            } else {
                (v5 as u64)
            }
        } else {
            v1
        };
        assert!(v4 > 0 && v4 >= arg2, 1);
        let v6 = 0x1::type_name::get<T1>();
        assert!(0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::has_coin_x_as_collateral(arg0, v6), 5);
        let v7 = 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::collateral(arg0, v6);
        assert!(v7 > 0 && v7 >= arg3, 5);
    }

    // decompiled from Move bytecode v7
}

