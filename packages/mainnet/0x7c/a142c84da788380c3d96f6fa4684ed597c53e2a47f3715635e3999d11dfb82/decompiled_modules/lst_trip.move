module 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lst_trip {
    struct RedemptionMarkKey has copy, drop, store {
        coin_type: 0x1::type_name::TypeName,
    }

    struct RedemptionMark has copy, drop, store {
        sui: u64,
        lst: u64,
    }

    public(friend) fun dropped(arg0: &mut 0x2::object::UID, arg1: 0x1::type_name::TypeName, arg2: 0x1::type_name::TypeName, arg3: u64, arg4: u64) : bool {
        assert!(arg1 == arg2, 0);
        let v0 = RedemptionMarkKey{coin_type: arg2};
        if (arg4 == 0 || !0x2::dynamic_field::exists_<RedemptionMarkKey>(arg0, v0)) {
            return false
        };
        let v1 = 0x2::dynamic_field::borrow_mut<RedemptionMarkKey, RedemptionMark>(arg0, v0);
        let v2 = (arg3 as u256) * (v1.lst as u256);
        let v3 = (v1.sui as u256) * (arg4 as u256);
        if (v2 > v3) {
            let v4 = RedemptionMark{
                sui : arg3,
                lst : arg4,
            };
            *v1 = v4;
            return false
        };
        v2 * 1000000 < v3 * (1000000 - 1)
    }

    public(friend) fun set(arg0: &mut 0x2::object::UID, arg1: 0x1::type_name::TypeName, arg2: 0x1::type_name::TypeName, arg3: u64, arg4: u64, arg5: bool) {
        assert!(arg1 == arg2, 0);
        let v0 = RedemptionMarkKey{coin_type: arg2};
        if (0x2::dynamic_field::exists_<RedemptionMarkKey>(arg0, v0)) {
            0x2::dynamic_field::remove<RedemptionMarkKey, RedemptionMark>(arg0, v0);
        };
        if (!arg5) {
            return
        };
        assert!(arg4 > 0, 1);
        let v1 = RedemptionMark{
            sui : arg3,
            lst : arg4,
        };
        0x2::dynamic_field::add<RedemptionMarkKey, RedemptionMark>(arg0, v0, v1);
    }

    // decompiled from Move bytecode v7
}

