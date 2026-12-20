module 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::earned {
    struct EarnedKey<phantom T0> has copy, drop, store {
        slot: u64,
    }

    struct TreasuryShareKey<phantom T0> has copy, drop, store {
        dummy_field: bool,
    }

    public(friend) fun credit<T0>(arg0: &mut 0x2::object::UID, arg1: u64, arg2: 0x2::balance::Balance<T0>) {
        let v0 = EarnedKey<T0>{slot: arg1};
        put<EarnedKey<T0>, T0>(arg0, v0, arg2);
    }

    public(friend) fun credit_treasury<T0>(arg0: &mut 0x2::object::UID, arg1: 0x2::balance::Balance<T0>) {
        let v0 = TreasuryShareKey<T0>{dummy_field: false};
        put<TreasuryShareKey<T0>, T0>(arg0, v0, arg1);
    }

    public(friend) fun of<T0>(arg0: &0x2::object::UID, arg1: u64) : u64 {
        let v0 = EarnedKey<T0>{slot: arg1};
        if (0x2::dynamic_field::exists<EarnedKey<T0>>(arg0, v0)) {
            let v2 = EarnedKey<T0>{slot: arg1};
            0x2::balance::value<T0>(0x2::dynamic_field::borrow<EarnedKey<T0>, 0x2::balance::Balance<T0>>(arg0, v2))
        } else {
            0
        }
    }

    fun put<T0: copy + drop + store, T1>(arg0: &mut 0x2::object::UID, arg1: T0, arg2: 0x2::balance::Balance<T1>) {
        if (0x2::balance::value<T1>(&arg2) == 0) {
            0x2::balance::destroy_zero<T1>(arg2);
            return
        };
        if (0x2::dynamic_field::exists<T0>(arg0, arg1)) {
            0x2::balance::join<T1>(0x2::dynamic_field::borrow_mut<T0, 0x2::balance::Balance<T1>>(arg0, arg1), arg2);
        } else {
            0x2::dynamic_field::add<T0, 0x2::balance::Balance<T1>>(arg0, arg1, arg2);
        };
    }

    public(friend) fun take<T0>(arg0: &mut 0x2::object::UID, arg1: u64, arg2: u64) : 0x2::balance::Balance<T0> {
        assert!(arg2 > 0 && arg2 <= of<T0>(arg0, arg1), 1);
        let v0 = EarnedKey<T0>{slot: arg1};
        take_from<EarnedKey<T0>, T0>(arg0, v0, arg2)
    }

    fun take_from<T0: copy + drop + store, T1>(arg0: &mut 0x2::object::UID, arg1: T0, arg2: u64) : 0x2::balance::Balance<T1> {
        let v0 = 0x2::dynamic_field::borrow_mut<T0, 0x2::balance::Balance<T1>>(arg0, arg1);
        if (0x2::balance::value<T1>(v0) == 0) {
            0x2::balance::destroy_zero<T1>(0x2::dynamic_field::remove<T0, 0x2::balance::Balance<T1>>(arg0, arg1));
        };
        0x2::balance::split<T1>(v0, arg2)
    }

    public(friend) fun take_treasury<T0>(arg0: &mut 0x2::object::UID) : 0x2::balance::Balance<T0> {
        let v0 = treasury_of<T0>(arg0);
        if (v0 == 0) {
            return 0x2::balance::zero<T0>()
        };
        let v1 = TreasuryShareKey<T0>{dummy_field: false};
        take_from<TreasuryShareKey<T0>, T0>(arg0, v1, v0)
    }

    public(friend) fun treasury_of<T0>(arg0: &0x2::object::UID) : u64 {
        let v0 = TreasuryShareKey<T0>{dummy_field: false};
        if (0x2::dynamic_field::exists<TreasuryShareKey<T0>>(arg0, v0)) {
            let v2 = TreasuryShareKey<T0>{dummy_field: false};
            0x2::balance::value<T0>(0x2::dynamic_field::borrow<TreasuryShareKey<T0>, 0x2::balance::Balance<T0>>(arg0, v2))
        } else {
            0
        }
    }

    // decompiled from Move bytecode v7
}

