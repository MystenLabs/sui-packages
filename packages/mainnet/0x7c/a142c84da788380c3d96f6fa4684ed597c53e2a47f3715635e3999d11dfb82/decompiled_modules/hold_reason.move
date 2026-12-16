module 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::hold_reason {
    struct HoldReasonKey has copy, drop, store {
        operation: u8,
    }

    struct TrippedKey has copy, drop, store {
        operation: u8,
    }

    struct HoldReason has copy, drop, store {
        reason: u8,
        asset: 0x1::option::Option<0x1::type_name::TypeName>,
    }

    public(friend) fun asset(arg0: &HoldReason) : 0x1::option::Option<0x1::type_name::TypeName> {
        arg0.asset
    }

    public(friend) fun new(arg0: u8, arg1: 0x1::option::Option<0x1::type_name::TypeName>) : HoldReason {
        assert!(arg0 <= 5, 0);
        HoldReason{
            reason : arg0,
            asset  : arg1,
        }
    }

    public(friend) fun next_hold(arg0: bool, arg1: bool, arg2: bool, arg3: u64, arg4: u64) : (bool, u64, bool) {
        if (arg4 == 0 || !arg0) {
            return (true, arg4, true)
        };
        if (!arg1) {
            return (true, 0x1::u64::max(arg3, arg4), true)
        };
        if (!arg2) {
            return (false, arg3, false)
        };
        (false, arg4, arg4 != arg3)
    }

    public(friend) fun reason(arg0: &HoldReason) : u8 {
        arg0.reason
    }

    public(friend) fun reason_ema_gap() : u8 {
        2
    }

    public(friend) fun reason_lst() : u8 {
        4
    }

    public(friend) fun reason_manual() : u8 {
        0
    }

    public(friend) fun reason_stablecoin_depeg() : u8 {
        1
    }

    public(friend) fun record(arg0: &mut 0x2::object::UID, arg1: u8, arg2: HoldReason, arg3: bool, arg4: bool) {
        let v0 = HoldReasonKey{operation: arg1};
        let v1 = TrippedKey{operation: arg1};
        let v2 = if (0x2::dynamic_field::exists<TrippedKey>(arg0, v1)) {
            0x2::dynamic_field::remove<TrippedKey, vector<HoldReason>>(arg0, v1)
        } else {
            0x1::vector::empty<HoldReason>()
        };
        let v3 = v2;
        if (arg3) {
            if (0x2::dynamic_field::exists<HoldReasonKey>(arg0, v0)) {
                0x2::dynamic_field::remove<HoldReasonKey, HoldReason>(arg0, v0);
            };
            return
        };
        if (0x2::dynamic_field::exists<HoldReasonKey>(arg0, v0)) {
            *0x2::dynamic_field::borrow_mut<HoldReasonKey, HoldReason>(arg0, v0) = arg2;
        } else {
            0x2::dynamic_field::add<HoldReasonKey, HoldReason>(arg0, v0, arg2);
        };
        if (!arg4) {
            v3 = 0x1::vector::empty<HoldReason>();
        };
        if (arg2.reason != 0 && !0x1::vector::contains<HoldReason>(&v3, &arg2)) {
            0x1::vector::push_back<HoldReason>(&mut v3, arg2);
        };
        0x2::dynamic_field::add<TrippedKey, vector<HoldReason>>(arg0, v1, v3);
    }

    public(friend) fun stored(arg0: &0x2::object::UID, arg1: u8) : 0x1::option::Option<HoldReason> {
        let v0 = HoldReasonKey{operation: arg1};
        if (!0x2::dynamic_field::exists<HoldReasonKey>(arg0, v0)) {
            return 0x1::option::none<HoldReason>()
        };
        0x1::option::some<HoldReason>(*0x2::dynamic_field::borrow<HoldReasonKey, HoldReason>(arg0, v0))
    }

    public(friend) fun tripped_this_hold(arg0: &0x2::object::UID, arg1: u8, arg2: HoldReason) : bool {
        let v0 = TrippedKey{operation: arg1};
        0x2::dynamic_field::exists<TrippedKey>(arg0, v0) && 0x1::vector::contains<HoldReason>(0x2::dynamic_field::borrow<TrippedKey, vector<HoldReason>>(arg0, v0), &arg2)
    }

    // decompiled from Move bytecode v7
}

