module 0x74a3fe7980184a308ea6983bc9048d683ceec50647617163deb8e96ac5199a2f::utils {
    public(friend) fun assert_no_rewards_owed<T0, T1>(arg0: &0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::pool::Pool<T0, T1>, arg1: 0x2::object::ID) {
        let v0 = 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::pool::get_position_rewards<T0, T1>(arg0, arg1);
        let v1 = 0;
        while (v1 < 0x1::vector::length<u64>(&v0)) {
            assert!(*0x1::vector::borrow<u64>(&v0, v1) == 0, 1);
            v1 = v1 + 1;
        };
    }

    public(friend) fun send_coin<T0>(arg0: 0x2::coin::Coin<T0>, arg1: address) {
        if (0x2::coin::value<T0>(&arg0) > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(arg0, arg1);
        } else {
            0x2::coin::destroy_zero<T0>(arg0);
        };
    }

    // decompiled from Move bytecode v7
}

