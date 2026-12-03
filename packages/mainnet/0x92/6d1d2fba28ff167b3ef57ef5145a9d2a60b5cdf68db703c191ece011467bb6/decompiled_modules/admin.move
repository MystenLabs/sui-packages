module 0xe74481697f432ddee8dd6f9bd13b9d0297a5b63d55f3db25c4d3b5d34dad85b7::admin {
    struct AdminCap has key {
        id: 0x2::object::UID,
    }

    struct CapReturn {
        timelock_id: 0x2::object::ID,
        cap_id: 0x2::object::ID,
        transferable: bool,
    }

    public fun activate_timelock<T0: store, T1: drop>(arg0: &mut 0xd20077b20ef3c8697d4294cc8b4be3d4169d6d674b416d78e781034ffddc1514::timelock::Timelock<T0>, arg1: T1, arg2: 0x2::transfer::Receiving<AdminCap>) {
        let (v0, v1) = 0xd20077b20ef3c8697d4294cc8b4be3d4169d6d674b416d78e781034ffddc1514::timelock::borrow_uid_mut_for_activation<T0, T1>(arg0, arg1);
        let v2 = 0x2::transfer::receive<AdminCap>(v0, arg2);
        0xd20077b20ef3c8697d4294cc8b4be3d4169d6d674b416d78e781034ffddc1514::timelock::confirm_activation<T0, AdminCap>(arg0, &v2, v1);
        0x2::transfer::transfer<AdminCap>(v2, 0xd20077b20ef3c8697d4294cc8b4be3d4169d6d674b416d78e781034ffddc1514::timelock::address_of<T0>(arg0));
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = AdminCap{id: 0x2::object::new(arg0)};
        transfer_admin_cap_for_pkg(v0, 0x2::tx_context::sender(arg0));
    }

    public fun receive_cap_for_timelock<T0: store>(arg0: &mut 0xd20077b20ef3c8697d4294cc8b4be3d4169d6d674b416d78e781034ffddc1514::timelock::Timelock<T0>, arg1: 0x2::transfer::Receiving<AdminCap>, arg2: &mut 0xd20077b20ef3c8697d4294cc8b4be3d4169d6d674b416d78e781034ffddc1514::timelock::AuthorizedPermit) : (AdminCap, CapReturn) {
        receive_cap_impl<T0>(arg0, arg1, arg2, false)
    }

    public fun receive_cap_for_transfer<T0: store>(arg0: &mut 0xd20077b20ef3c8697d4294cc8b4be3d4169d6d674b416d78e781034ffddc1514::timelock::Timelock<T0>, arg1: 0x2::transfer::Receiving<AdminCap>, arg2: &mut 0xd20077b20ef3c8697d4294cc8b4be3d4169d6d674b416d78e781034ffddc1514::timelock::AuthorizedPermit) : (AdminCap, CapReturn) {
        receive_cap_impl<T0>(arg0, arg1, arg2, true)
    }

    fun receive_cap_impl<T0: store>(arg0: &mut 0xd20077b20ef3c8697d4294cc8b4be3d4169d6d674b416d78e781034ffddc1514::timelock::Timelock<T0>, arg1: 0x2::transfer::Receiving<AdminCap>, arg2: &mut 0xd20077b20ef3c8697d4294cc8b4be3d4169d6d674b416d78e781034ffddc1514::timelock::AuthorizedPermit, arg3: bool) : (AdminCap, CapReturn) {
        assert!(0xd20077b20ef3c8697d4294cc8b4be3d4169d6d674b416d78e781034ffddc1514::timelock::id<T0>(arg0) == 0xd20077b20ef3c8697d4294cc8b4be3d4169d6d674b416d78e781034ffddc1514::timelock::auth_permit_timelock_id(arg2), 0xe74481697f432ddee8dd6f9bd13b9d0297a5b63d55f3db25c4d3b5d34dad85b7::errors::wrong_timelock());
        let v0 = 0x2::transfer::receive<AdminCap>(0xd20077b20ef3c8697d4294cc8b4be3d4169d6d674b416d78e781034ffddc1514::timelock::borrow_uid_mut_with_permit<T0>(arg0, arg2), arg1);
        0xd20077b20ef3c8697d4294cc8b4be3d4169d6d674b416d78e781034ffddc1514::timelock::assert_expected_cap<T0, AdminCap>(arg0, &v0);
        let v1 = CapReturn{
            timelock_id  : 0xd20077b20ef3c8697d4294cc8b4be3d4169d6d674b416d78e781034ffddc1514::timelock::id<T0>(arg0),
            cap_id       : 0x2::object::id<AdminCap>(&v0),
            transferable : arg3,
        };
        (v0, v1)
    }

    public fun return_cap_to_timelock<T0: store>(arg0: &0xd20077b20ef3c8697d4294cc8b4be3d4169d6d674b416d78e781034ffddc1514::timelock::Timelock<T0>, arg1: AdminCap, arg2: CapReturn) {
        let CapReturn {
            timelock_id  : v0,
            cap_id       : v1,
            transferable : _,
        } = arg2;
        assert!(0xd20077b20ef3c8697d4294cc8b4be3d4169d6d674b416d78e781034ffddc1514::timelock::id<T0>(arg0) == v0, 0xe74481697f432ddee8dd6f9bd13b9d0297a5b63d55f3db25c4d3b5d34dad85b7::errors::wrong_timelock());
        assert!(0x2::object::id<AdminCap>(&arg1) == v1, 0xe74481697f432ddee8dd6f9bd13b9d0297a5b63d55f3db25c4d3b5d34dad85b7::errors::cap_mismatch());
        0x2::transfer::transfer<AdminCap>(arg1, 0xd20077b20ef3c8697d4294cc8b4be3d4169d6d674b416d78e781034ffddc1514::timelock::address_of<T0>(arg0));
    }

    entry fun transfer_admin_cap(arg0: AdminCap, arg1: address) {
        transfer_admin_cap_for_pkg(arg0, arg1);
    }

    public(friend) fun transfer_admin_cap_for_pkg(arg0: AdminCap, arg1: address) {
        0x2::transfer::transfer<AdminCap>(arg0, arg1);
        0xe74481697f432ddee8dd6f9bd13b9d0297a5b63d55f3db25c4d3b5d34dad85b7::events::emit_admin_cap_transfer_event(arg1);
    }

    public fun transfer_cap_from_timelock<T0: store>(arg0: &0xd20077b20ef3c8697d4294cc8b4be3d4169d6d674b416d78e781034ffddc1514::timelock::Timelock<T0>, arg1: AdminCap, arg2: CapReturn, arg3: address) {
        let CapReturn {
            timelock_id  : v0,
            cap_id       : v1,
            transferable : v2,
        } = arg2;
        assert!(v2, 0xe74481697f432ddee8dd6f9bd13b9d0297a5b63d55f3db25c4d3b5d34dad85b7::errors::receipt_not_transferable());
        assert!(0xd20077b20ef3c8697d4294cc8b4be3d4169d6d674b416d78e781034ffddc1514::timelock::id<T0>(arg0) == v0, 0xe74481697f432ddee8dd6f9bd13b9d0297a5b63d55f3db25c4d3b5d34dad85b7::errors::wrong_timelock());
        assert!(0x2::object::id<AdminCap>(&arg1) == v1, 0xe74481697f432ddee8dd6f9bd13b9d0297a5b63d55f3db25c4d3b5d34dad85b7::errors::cap_mismatch());
        transfer_admin_cap_for_pkg(arg1, arg3);
    }

    // decompiled from Move bytecode v7
}

