module 0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::hub {
    struct Hub has drop {
        dummy_field: bool,
    }

    struct HubKey has copy, drop, store {
        dummy_field: bool,
    }

    struct HubStateV1 has store {
        version: u64,
    }

    public(friend) fun assert_live<T0>(arg0: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>) {
        assert!(installed_version<T0>(arg0) == 1, 13835058355929874433);
    }

    public(friend) fun auth<T0>(arg0: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>) : 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::access::Auth {
        let v0 = Hub{dummy_field: false};
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::hub_auth<Hub, T0>(v0, arg0)
    }

    public(friend) fun ext_name<T0: drop, T1>(arg0: T0, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T1>) : 0x1::type_name::TypeName {
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::issue_bound<T0, T1>(arg0, arg1, arg2);
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        assert!(0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::access::primary(0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::uid<T1>(arg2)) != 0x1::option::some<0x1::type_name::TypeName>(v0), 13835621374603034629);
        assert!(v0 != 0x1::type_name::with_defining_ids<Hub>(), 13835621378898001925);
        v0
    }

    public fun install<T0>(arg0: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>) {
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::assert_version(arg1);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::assert_version<T0>(arg0);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::assert_admin(0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config>(arg1), arg2);
        let v0 = uid_mut<T0>(arg0);
        let v1 = HubKey{dummy_field: false};
        assert!(!0x2::dynamic_field::exists<HubKey>(v0, v1), 13835339719237566467);
        let v2 = HubKey{dummy_field: false};
        let v3 = HubStateV1{version: 1};
        0x2::dynamic_field::add<HubKey, HubStateV1>(v0, v2, v3);
    }

    public fun installed_version<T0>(arg0: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>) : u64 {
        let v0 = 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::uid<T0>(arg0);
        let v1 = HubKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<HubKey>(v0, v1)) {
            return 0
        };
        let v2 = HubKey{dummy_field: false};
        0x2::dynamic_field::borrow<HubKey, HubStateV1>(v0, v2).version
    }

    public(friend) fun uid_mut<T0>(arg0: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>) : &mut 0x2::object::UID {
        let v0 = auth<T0>(arg0);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::uid_mut<T0>(&v0, arg0)
    }

    public fun upgrade_version<T0>(arg0: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>) {
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::assert_admin(0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config>(arg1), arg2);
        let v0 = uid_mut<T0>(arg0);
        let v1 = HubKey{dummy_field: false};
        assert!(0x2::dynamic_field::exists<HubKey>(v0, v1), 13835058282915430401);
        let v2 = HubKey{dummy_field: false};
        let v3 = 0x2::dynamic_field::borrow_mut<HubKey, HubStateV1>(v0, v2);
        assert!(v3.version < 1, 13835058291505364993);
        v3.version = 1;
    }

    public fun version() : u64 {
        1
    }

    // decompiled from Move bytecode v7
}

