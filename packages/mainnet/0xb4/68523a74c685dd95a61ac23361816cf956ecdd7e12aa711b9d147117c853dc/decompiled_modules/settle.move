module 0xb468523a74c685dd95a61ac23361816cf956ecdd7e12aa711b9d147117c853dc::settle {
    public fun dust<T0>(arg0: 0x2::balance::Balance<T0>, arg1: address) {
        if (0x2::balance::value<T0>(&arg0) == 0) {
            0x2::balance::destroy_zero<T0>(arg0);
        } else {
            0x2::balance::send_funds<T0>(arg0, arg1);
        };
    }

    public fun settle_ab<T0>(arg0: 0x2::balance::Balance<T0>, arg1: u64, arg2: address) {
        let v0 = 0x2::balance::value<T0>(&arg0);
        assert!(v0 > 0 && v0 >= arg1, 30);
        0x2::balance::send_funds<T0>(arg0, arg2);
    }

    public fun settle_self_funded<T0>(arg0: 0x2::balance::Balance<T0>, arg1: u64, arg2: u64, arg3: address) {
        let v0 = (0x2::balance::value<T0>(&arg0) as u128);
        let v1 = (arg1 as u128);
        assert!(v0 > v1 && v0 >= v1 + (arg2 as u128), 30);
        0x2::balance::send_funds<T0>(arg0, arg3);
    }

    public fun settle_sui_to_gas(arg0: 0x2::balance::Balance<0x2::sui::SUI>, arg1: u64, arg2: &mut 0x2::coin::Coin<0x2::sui::SUI>) {
        let v0 = 0x2::balance::value<0x2::sui::SUI>(&arg0);
        assert!(v0 > 0 && v0 >= arg1, 30);
        0x2::balance::join<0x2::sui::SUI>(0x2::coin::balance_mut<0x2::sui::SUI>(arg2), arg0);
    }

    // decompiled from Move bytecode v7
}

