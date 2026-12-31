module 0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::hub {
    struct Hub has drop {
        dummy_field: bool,
    }

    struct HubKey has copy, drop, store {
        dummy_field: bool,
    }

    struct HubStateV1 has store {
        version: u64,
    }

    public(friend) fun assert_live<T0>(arg0: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T0>) {
        assert!(installed_version<T0>(arg0) == 3, 13835058390289612801);
    }

    public(friend) fun auth<T0>(arg0: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T0>) : 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::access::Auth {
        let v0 = Hub{dummy_field: false};
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::hub_auth<Hub, T0>(v0, arg0)
    }

    public(friend) fun ext_name<T0: drop, T1>(arg0: T0, arg1: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::Config, arg2: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>) : 0x1::type_name::TypeName {
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::issue_bound<T0, T1>(arg0, arg1, arg2);
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        assert!(0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::access::primary(0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::uid<T1>(arg2)) != 0x1::option::some<0x1::type_name::TypeName>(v0), 13835621408962772997);
        assert!(v0 != 0x1::type_name::with_defining_ids<Hub>(), 13835621413257740293);
        v0
    }

    public fun install<T0>(arg0: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T0>, arg1: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::Config, arg2: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::authority::AuthorityCap<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::authority::PACKAGE, 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::authority::ADMIN>) {
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::assert_version(arg1);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::assert_version<T0>(arg0);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::authority::assert_admin(0x2::object::id<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::Config>(arg1), arg2);
        let v0 = uid_mut<T0>(arg0);
        let v1 = HubKey{dummy_field: false};
        assert!(!0x2::dynamic_field::exists<HubKey>(v0, v1), 13835339753597304835);
        let v2 = HubKey{dummy_field: false};
        let v3 = HubStateV1{version: 3};
        0x2::dynamic_field::add<HubKey, HubStateV1>(v0, v2, v3);
    }

    public fun installed_version<T0>(arg0: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T0>) : u64 {
        let v0 = 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::uid<T0>(arg0);
        let v1 = HubKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<HubKey>(v0, v1)) {
            return 0
        };
        let v2 = HubKey{dummy_field: false};
        0x2::dynamic_field::borrow<HubKey, HubStateV1>(v0, v2).version
    }

    public(friend) fun uid_mut<T0>(arg0: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T0>) : &mut 0x2::object::UID {
        let v0 = auth<T0>(arg0);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::uid_mut<T0>(&v0, arg0)
    }

    public fun upgrade_version<T0>(arg0: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T0>, arg1: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::Config, arg2: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::authority::AuthorityCap<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::authority::PACKAGE, 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::authority::ADMIN>) {
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::authority::assert_admin(0x2::object::id<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::Config>(arg1), arg2);
        let v0 = uid_mut<T0>(arg0);
        let v1 = HubKey{dummy_field: false};
        assert!(0x2::dynamic_field::exists<HubKey>(v0, v1), 13835058317275168769);
        let v2 = HubKey{dummy_field: false};
        let v3 = 0x2::dynamic_field::borrow_mut<HubKey, HubStateV1>(v0, v2);
        assert!(v3.version < 3, 13835058325865103361);
        v3.version = 3;
    }

    public fun version() : u64 {
        3
    }

    // decompiled from Move bytecode v7
}

