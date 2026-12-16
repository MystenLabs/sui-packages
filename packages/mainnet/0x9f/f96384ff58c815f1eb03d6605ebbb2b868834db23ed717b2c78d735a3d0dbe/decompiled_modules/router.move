module 0x9ff96384ff58c815f1eb03d6605ebbb2b868834db23ed717b2c78d735a3d0dbe::router {
    struct Choice<phantom T0> {
        count: u64,
        selected: u64,
        size: u64,
        floor: u64,
    }

    struct Cursor<phantom T0> {
        count: u64,
        selected: u64,
        size: u64,
        floor: u64,
        next: u64,
        issued: bool,
        balance: 0x1::option::Option<0x2::coin::Coin<T0>>,
    }

    struct Due<phantom T0> {
        floor: u64,
    }

    public fun begin<T0>(arg0: Choice<T0>, arg1: 0x2::coin::Coin<T0>) : Cursor<T0> {
        let Choice {
            count    : v0,
            selected : v1,
            size     : v2,
            floor    : v3,
        } = arg0;
        assert!(0x2::coin::value<T0>(&arg1) == v2, 18822);
        Cursor<T0>{
            count    : v0,
            selected : v1,
            size     : v2,
            floor    : v3,
            next     : 0,
            issued   : false,
            balance  : 0x1::option::some<0x2::coin::Coin<T0>>(arg1),
        }
    }

    public fun end<T0>(arg0: Cursor<T0>) : (0x2::coin::Coin<T0>, Due<T0>) {
        let Cursor {
            count    : v0,
            selected : _,
            size     : v2,
            floor    : v3,
            next     : v4,
            issued   : v5,
            balance  : v6,
        } = arg0;
        let v7 = v6;
        let v8 = if (!v5) {
            if (v4 == v0) {
                0x1::option::is_some<0x2::coin::Coin<T0>>(&v7)
            } else {
                false
            }
        } else {
            false
        };
        assert!(v8, 18823);
        let v9 = 0x1::option::destroy_some<0x2::coin::Coin<T0>>(v7);
        let v10 = 0x2::coin::value<T0>(&v9);
        assert!(v10 >= v2 && v10 - v2 >= v3, 18824);
        let v11 = Due<T0>{floor: v3};
        (v9, v11)
    }

    public fun finish<T0>(arg0: Due<T0>, arg1: 0x2::coin::Coin<T0>) : 0x2::coin::Coin<T0> {
        let Due { floor: v0 } = arg0;
        assert!(0x2::coin::value<T0>(&arg1) >= v0, 18825);
        arg1
    }

    public fun pick<T0>(arg0: u64, arg1: vector<u64>, arg2: vector<u64>, arg3: vector<u64>, arg4: vector<vector<bool>>, arg5: u64) : (u64, Choice<T0>) {
        let v0 = 0x1::vector::length<u64>(&arg1);
        let v1 = if (arg0 >= 1) {
            if (arg0 <= 10) {
                arg5 > 0
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 18820);
        let v2 = if (v0 >= arg0) {
            if (v0 <= arg0 * 4) {
                v0 <= 40
            } else {
                false
            }
        } else {
            false
        };
        assert!(v2, 18820);
        let v3 = if (v0 == 0x1::vector::length<u64>(&arg2)) {
            if (v0 == 0x1::vector::length<u64>(&arg3)) {
                v0 == 0x1::vector::length<vector<bool>>(&arg4)
            } else {
                false
            }
        } else {
            false
        };
        assert!(v3, 18820);
        let v4 = vector[];
        let v5 = vector[];
        let v6 = 0;
        while (v6 < arg0) {
            0x1::vector::push_back<vector<u64>>(&mut v4, vector[]);
            0x1::vector::push_back<u64>(&mut v5, 0);
            v6 = v6 + 1;
        };
        let v7 = 0;
        let v8 = 0;
        let v9 = v8;
        let v10 = 0;
        v6 = 0;
        while (v6 < v0) {
            let v11 = *0x1::vector::borrow<u64>(&arg1, v6);
            let v12 = *0x1::vector::borrow<u64>(&arg2, v6);
            let v13 = *0x1::vector::borrow<u64>(&arg3, v6);
            assert!(v11 < arg0 && v12 > 0, 18820);
            let v14 = 0x1::vector::borrow<vector<bool>>(&arg4, v6);
            let v15 = 0x1::vector::length<bool>(v14);
            assert!(v15 >= 2 && v15 <= 6, 18820);
            assert!(*0x1::vector::borrow<u64>(&v5, v11) == 0 || *0x1::vector::borrow<u64>(&v5, v11) == v15, 18820);
            *0x1::vector::borrow_mut<u64>(&mut v5, v11) = v15;
            let v16 = 0x1::vector::borrow_mut<vector<u64>>(&mut v4, v11);
            assert!(0x1::vector::length<u64>(v16) < 4 && !0x1::vector::contains<u64>(v16, &v12), 18820);
            0x1::vector::push_back<u64>(v16, v12);
            let v17 = true;
            let v18 = 0;
            while (v18 < v15) {
                if (*0x1::vector::borrow<bool>(v14, v18)) {
                    v17 = false;
                };
                v18 = v18 + 1;
            };
            if (v17 && v13 > v12) {
                let v19 = v13 - v12;
                if (v19 >= arg5 && (v19 > v8 || v19 == v8 && v12 < v10)) {
                    v10 = v12;
                    v9 = v19;
                    v7 = v11;
                };
            };
            v6 = v6 + 1;
        };
        v6 = 0;
        while (v6 < arg0) {
            assert!(!0x1::vector::is_empty<u64>(0x1::vector::borrow<vector<u64>>(&v4, v6)), 18820);
            v6 = v6 + 1;
        };
        assert!(v9 > 0, 18821);
        let v20 = Choice<T0>{
            count    : arg0,
            selected : v7,
            size     : v10,
            floor    : arg5,
        };
        (v10, v20)
    }

    public fun put<T0>(arg0: &mut Cursor<T0>, arg1: u64, arg2: 0x1::option::Option<0x2::coin::Coin<T0>>) {
        let v0 = if (arg1 == arg0.next) {
            if (arg1 < arg0.count) {
                arg0.issued
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 18823);
        assert!(0x1::option::is_some<0x2::coin::Coin<T0>>(&arg2) == arg1 == arg0.selected, 18823);
        if (arg1 == arg0.selected) {
            0x1::option::fill<0x2::coin::Coin<T0>>(&mut arg0.balance, 0x1::option::destroy_some<0x2::coin::Coin<T0>>(arg2));
        } else {
            0x1::option::destroy_none<0x2::coin::Coin<T0>>(arg2);
        };
        arg0.issued = false;
        arg0.next = arg1 + 1;
    }

    public fun take<T0>(arg0: &mut Cursor<T0>, arg1: u64) : 0x1::option::Option<0x2::coin::Coin<T0>> {
        let v0 = if (arg1 == arg0.next) {
            if (arg1 < arg0.count) {
                !arg0.issued
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 18823);
        arg0.issued = true;
        if (arg1 == arg0.selected) {
            0x1::option::some<0x2::coin::Coin<T0>>(0x1::option::extract<0x2::coin::Coin<T0>>(&mut arg0.balance))
        } else {
            0x1::option::none<0x2::coin::Coin<T0>>()
        }
    }

    // decompiled from Move bytecode v7
}

