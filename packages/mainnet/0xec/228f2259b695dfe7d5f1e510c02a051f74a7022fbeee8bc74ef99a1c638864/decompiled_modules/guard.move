module 0xec228f2259b695dfe7d5f1e510c02a051f74a7022fbeee8bc74ef99a1c638864::guard {
    public fun limits<T0>(arg0: u64, arg1: u64, arg2: &0x2::balance::Balance<T0>, arg3: u64) {
        assert!(arg0 >= arg1, 8);
        assert!(0x2::balance::value<T0>(arg2) >= arg3, 9);
    }

    public fun prices(arg0: &0x2::clock::Clock, arg1: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg2: vector<u8>, arg3: vector<u8>, arg4: vector<u256>) {
        let v0 = 0x1::vector::length<u8>(&arg2);
        let v1 = if (v0 > 0) {
            if (v0 == 0x1::vector::length<u8>(&arg3)) {
                v0 == 0x1::vector::length<u256>(&arg4)
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 4);
        let v2 = true;
        let v3 = true;
        let v4 = 0;
        while (v4 < v0) {
            let (v5, v6, v7) = 0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::get_token_price(arg0, arg1, *0x1::vector::borrow<u8>(&arg2, v4));
            assert!(v5, 5);
            let v8 = v2 && v7 == *0x1::vector::borrow<u8>(&arg3, v4);
            v2 = v8;
            let v9 = v3 && v6 == *0x1::vector::borrow<u256>(&arg4, v4);
            v3 = v9;
            v4 = v4 + 1;
        };
        assert!(v2, 6);
        assert!(v3, 7);
    }

    public fun residual<T0>(arg0: &0x2::balance::Balance<T0>, arg1: u64, arg2: u64) {
        let v0 = 0x2::balance::value<T0>(arg0);
        assert!(v0 >= arg1, 10);
        assert!(v0 - arg1 >= arg2, 11);
    }

    // decompiled from Move bytecode v7
}

