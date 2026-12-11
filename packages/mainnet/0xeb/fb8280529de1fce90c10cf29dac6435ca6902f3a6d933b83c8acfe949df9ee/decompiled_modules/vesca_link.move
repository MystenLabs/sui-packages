module 0xebfb8280529de1fce90c10cf29dac6435ca6902f3a6d933b83c8acfe949df9ee::vesca_link {
    struct LinkRegistry has key {
        id: 0x2::object::UID,
        version: u64,
        binding_registry_id: 0x1::option::Option<0x2::object::ID>,
        authority_caps: vector<0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VeScaAuthorityCap>,
        lock_enabled: bool,
        subscriber_table_id: 0x1::option::Option<0x2::object::ID>,
        subscriber_whitelist_id: 0x1::option::Option<0x2::object::ID>,
        relink_cooldown_ms: u64,
        linked_count: u64,
        u64_padding: vector<u64>,
    }

    struct PerpsVeScaSubscriber has drop {
        dummy_field: bool,
    }

    struct UserKey has copy, drop, store {
        user: address,
    }

    struct KeyKey has copy, drop, store {
        key_id: 0x2::object::ID,
    }

    struct KeyRecord has store {
        user: address,
        linked: bool,
        assigned_ts_ms: u64,
        subscribed: bool,
    }

    struct LockAction has copy, drop {
        key_id: 0x2::object::ID,
        subscribe: bool,
    }

    struct LinkRegistryCreated has copy, drop {
        link_registry_id: 0x2::object::ID,
    }

    struct BindingRegistrySet has copy, drop {
        link_registry_id: 0x2::object::ID,
        binding_registry_id: 0x2::object::ID,
    }

    struct SubscriberObjectsPinned has copy, drop {
        link_registry_id: 0x2::object::ID,
        subscriber_table_id: 0x2::object::ID,
        subscriber_whitelist_id: 0x2::object::ID,
    }

    struct AuthorityCapInstalled has copy, drop {
        link_registry_id: 0x2::object::ID,
        cap_id: 0x2::object::ID,
    }

    struct LinkConfigUpdated has copy, drop {
        link_registry_id: 0x2::object::ID,
        lock_enabled: bool,
        relink_cooldown_ms: u64,
    }

    struct VeScaLinked has copy, drop {
        link_registry_id: 0x2::object::ID,
        user: address,
        key_id: 0x2::object::ID,
        voting_power: u64,
        replaced_key_id: 0x1::option::Option<0x2::object::ID>,
    }

    struct VeScaUnlinked has copy, drop {
        link_registry_id: 0x2::object::ID,
        user: address,
        key_id: 0x2::object::ID,
    }

    fun apply_lock_actions(arg0: vector<LockAction>, arg1: &mut 0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca_subscriber::VeScaSubscriberTable, arg2: &0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca_subscriber::VeScaSubscriberWhitelist) {
        0x1::vector::reverse<LockAction>(&mut arg0);
        let v0 = 0;
        while (v0 < 0x1::vector::length<LockAction>(&arg0)) {
            let v1 = 0x1::vector::pop_back<LockAction>(&mut arg0);
            if (v1.subscribe) {
                let v2 = PerpsVeScaSubscriber{dummy_field: false};
                0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca_subscriber::subscribe<PerpsVeScaSubscriber>(v2, arg1, arg2, v1.key_id);
            } else if (0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca_subscriber::has_subscribers(arg1, v1.key_id)) {
                let v3 = PerpsVeScaSubscriber{dummy_field: false};
                0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca_subscriber::unsubscribe<PerpsVeScaSubscriber>(v3, arg1, arg2, v1.key_id);
            };
            v0 = v0 + 1;
        };
        0x1::vector::destroy_empty<LockAction>(arg0);
    }

    fun assert_registry(arg0: &LinkRegistry, arg1: &0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VeScaBindingRegistry) {
        version_check(arg0);
        let v0 = 0x2::object::id<0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VeScaBindingRegistry>(arg1);
        assert!(0x1::option::contains<0x2::object::ID>(&arg0.binding_registry_id, &v0), 3101);
    }

    fun assert_subscriber_objects(arg0: &LinkRegistry, arg1: &0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca_subscriber::VeScaSubscriberTable, arg2: &0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca_subscriber::VeScaSubscriberWhitelist) {
        if (0x1::option::is_none<0x2::object::ID>(&arg0.subscriber_table_id)) {
            return
        };
        let v0 = 0x2::object::id<0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca_subscriber::VeScaSubscriberTable>(arg1);
        assert!(0x1::option::contains<0x2::object::ID>(&arg0.subscriber_table_id, &v0), 3114);
        let v1 = 0x2::object::id<0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca_subscriber::VeScaSubscriberWhitelist>(arg2);
        assert!(0x1::option::contains<0x2::object::ID>(&arg0.subscriber_whitelist_id, &v1), 3114);
    }

    fun assert_usable(arg0: &LinkRegistry, arg1: &0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VeScaBindingRegistry) {
        assert_registry(arg0, arg1);
        assert!(!0x1::vector::is_empty<0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VeScaAuthorityCap>(&arg0.authority_caps), 3102);
    }

    fun authority_cap(arg0: &LinkRegistry) : &0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VeScaAuthorityCap {
        0x1::vector::borrow<0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VeScaAuthorityCap>(&arg0.authority_caps, 0x1::vector::length<0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VeScaAuthorityCap>(&arg0.authority_caps) - 1)
    }

    public fun binding_registry_id(arg0: &LinkRegistry) : 0x1::option::Option<0x2::object::ID> {
        arg0.binding_registry_id
    }

    fun current_ve_sca_amount(arg0: 0x2::object::ID, arg1: &0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::VeScaTable, arg2: &0x2::clock::Clock) : u64 {
        if (rounds_to_zero(0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::locked_sca_amount(arg0, arg1), 0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::unlock_at(arg0, arg1), 0x2::clock::timestamp_ms(arg2) / 1000, 0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::constants::max_lock_duration())) {
            return 0
        };
        0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::ve_sca_amount(arg0, arg1, arg2)
    }

    fun emit_config(arg0: &LinkRegistry) {
        let v0 = LinkConfigUpdated{
            link_registry_id   : 0x2::object::id<LinkRegistry>(arg0),
            lock_enabled       : arg0.lock_enabled,
            relink_cooldown_ms : arg0.relink_cooldown_ms,
        };
        0x2::event::emit<LinkConfigUpdated>(v0);
    }

    public fun has_authority_cap(arg0: &LinkRegistry) : bool {
        !0x1::vector::is_empty<0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VeScaAuthorityCap>(&arg0.authority_caps)
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = LinkRegistry{
            id                      : 0x2::object::new(arg0),
            version                 : 1,
            binding_registry_id     : 0x1::option::none<0x2::object::ID>(),
            authority_caps          : 0x1::vector::empty<0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VeScaAuthorityCap>(),
            lock_enabled            : false,
            subscriber_table_id     : 0x1::option::none<0x2::object::ID>(),
            subscriber_whitelist_id : 0x1::option::none<0x2::object::ID>(),
            relink_cooldown_ms      : 86400000,
            linked_count            : 0,
            u64_padding             : vector[],
        };
        let v1 = LinkRegistryCreated{link_registry_id: 0x2::object::id<LinkRegistry>(&v0)};
        0x2::event::emit<LinkRegistryCreated>(v1);
        0x2::transfer::share_object<LinkRegistry>(v0);
    }

    public fun install_authority_cap(arg0: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::admin::Version, arg1: &mut LinkRegistry, arg2: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::cap_revocation::CapRevocationRegistry, arg3: 0x2::transfer::Receiving<0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VeScaAuthorityCap>, arg4: &0x2::tx_context::TxContext) {
        0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::admin::assert_authority(arg0, arg4);
        version_check(arg1);
        assert!(!0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::cap_revocation::is_revoked(arg2, 0x2::transfer::receiving_object_id<0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VeScaAuthorityCap>(&arg3)), 3110);
        let v0 = 0x2::transfer::public_receive<0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VeScaAuthorityCap>(&mut arg1.id, arg3);
        assert!(!0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::cap_revocation::is_revoked(arg2, 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::authority_cap_minted_by(&v0)), 3110);
        let v1 = 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::authority_cap_registry_id(&v0);
        assert!(0x1::option::contains<0x2::object::ID>(&arg1.binding_registry_id, &v1), 3101);
        let v2 = AuthorityCapInstalled{
            link_registry_id : 0x2::object::id<LinkRegistry>(arg1),
            cap_id           : 0x2::object::id<0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VeScaAuthorityCap>(&v0),
        };
        0x2::event::emit<AuthorityCapInstalled>(v2);
        0x1::vector::push_back<0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VeScaAuthorityCap>(&mut arg1.authority_caps, v0);
    }

    public fun is_key_locked(arg0: &LinkRegistry, arg1: 0x2::object::ID) : bool {
        let v0 = KeyKey{key_id: arg1};
        0x2::dynamic_field::exists<KeyKey>(&arg0.id, v0) && 0x2::dynamic_field::borrow<KeyKey, KeyRecord>(&arg0.id, v0).subscribed
    }

    public fun is_linked(arg0: &LinkRegistry, arg1: address) : bool {
        let v0 = UserKey{user: arg1};
        0x2::dynamic_field::exists<UserKey>(&arg0.id, v0)
    }

    fun is_whitelisted(arg0: &0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca_subscriber::VeScaSubscriberWhitelist) : bool {
        0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca_subscriber::is_subscriber_whitelisted<PerpsVeScaSubscriber>(arg0)
    }

    public fun link(arg0: &mut LinkRegistry, arg1: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::admin::Version, arg2: &0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::rewards_admin::Version, arg3: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::cap_revocation::CapRevocationRegistry, arg4: &mut 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VeScaBindingRegistry, arg5: &mut 0x3f2639b1158168915808765c5f4d42438d20682d846911093e9ceefb37d542bc::fee_discount::FeeDiscountTable, arg6: &0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::VeScaKey, arg7: &0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::VeScaTable, arg8: &mut 0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca_subscriber::VeScaSubscriberTable, arg9: &0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca_subscriber::VeScaSubscriberWhitelist, arg10: &0x2::clock::Clock, arg11: &0x2::tx_context::TxContext) {
        assert_subscriber_objects(arg0, arg8, arg9);
        let v0 = 0x2::object::id<0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::VeScaKey>(arg6);
        apply_lock_actions(link_plain_core(arg0, arg1, arg2, arg3, arg4, arg5, 0x2::tx_context::sender(arg11), v0, current_ve_sca_amount(v0, arg7, arg10), is_whitelisted(arg9), arg10), arg8, arg9);
    }

    fun link_core(arg0: &mut LinkRegistry, arg1: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::admin::Version, arg2: &0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::rewards_admin::Version, arg3: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::cap_revocation::CapRevocationRegistry, arg4: &mut 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VeScaBindingRegistry, arg5: &mut 0x3f2639b1158168915808765c5f4d42438d20682d846911093e9ceefb37d542bc::fee_discount::FeeDiscountTable, arg6: 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VpUpdateTicket, arg7: address, arg8: 0x2::object::ID, arg9: u64, arg10: bool, arg11: &0x2::clock::Clock) : (0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VpUpdateTicket, vector<LockAction>) {
        assert_usable(arg0, arg4);
        assert!(arg9 > 0, 3103);
        assert!(arg0.lock_enabled || 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::revenue_coin_count(arg4) == 0, 3115);
        let v0 = 0x2::clock::timestamp_ms(arg11);
        let v1 = 0x1::vector::empty<LockAction>();
        let v2 = KeyKey{key_id: arg8};
        let v3 = 0x2::dynamic_field::exists<KeyKey>(&arg0.id, v2);
        if (v3) {
            let v4 = KeyKey{key_id: arg8};
            let v5 = 0x2::dynamic_field::borrow<KeyKey, KeyRecord>(&arg0.id, v4);
            if (v5.user != arg7) {
                assert!(!v5.linked, 3104);
                assert!(v0 >= v5.assigned_ts_ms + arg0.relink_cooldown_ms, 3105);
            };
        };
        let v6 = 0x1::option::none<0x2::object::ID>();
        let v7 = UserKey{user: arg7};
        if (0x2::dynamic_field::exists<UserKey>(&arg0.id, v7)) {
            let v8 = *0x2::dynamic_field::borrow<UserKey, 0x2::object::ID>(&arg0.id, v7);
            if (v8 != arg8) {
                0x2::dynamic_field::remove<UserKey, 0x2::object::ID>(&mut arg0.id, v7);
                arg0.linked_count = arg0.linked_count - 1;
                let v9 = &mut v1;
                release_key(arg0, v8, arg10, v9);
                v6 = 0x1::option::some<0x2::object::ID>(v8);
            };
        };
        if (!v3) {
            let v10 = KeyKey{key_id: arg8};
            let v11 = KeyRecord{
                user           : arg7,
                linked         : false,
                assigned_ts_ms : v0,
                subscribed     : false,
            };
            0x2::dynamic_field::add<KeyKey, KeyRecord>(&mut arg0.id, v10, v11);
        };
        let v12 = KeyKey{key_id: arg8};
        let v13 = 0x2::dynamic_field::borrow_mut<KeyKey, KeyRecord>(&mut arg0.id, v12);
        if (v13.user != arg7) {
            v13.user = arg7;
            v13.assigned_ts_ms = v0;
        };
        v13.linked = true;
        if (arg0.lock_enabled && !v13.subscribed) {
            assert!(arg10, 3108);
            v13.subscribed = true;
            let v14 = LockAction{
                key_id    : arg8,
                subscribe : true,
            };
            0x1::vector::push_back<LockAction>(&mut v1, v14);
        };
        if (!v13.linked) {
            0x2::dynamic_field::add<UserKey, 0x2::object::ID>(&mut arg0.id, v7, arg8);
            arg0.linked_count = arg0.linked_count + 1;
        };
        let v15 = VeScaLinked{
            link_registry_id : 0x2::object::id<LinkRegistry>(arg0),
            user             : arg7,
            key_id           : arg8,
            voting_power     : arg9,
            replaced_key_id  : v6,
        };
        0x2::event::emit<VeScaLinked>(v15);
        (write_voting_power(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg9, arg11), v1)
    }

    fun link_plain_core(arg0: &mut LinkRegistry, arg1: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::admin::Version, arg2: &0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::rewards_admin::Version, arg3: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::cap_revocation::CapRevocationRegistry, arg4: &mut 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VeScaBindingRegistry, arg5: &mut 0x3f2639b1158168915808765c5f4d42438d20682d846911093e9ceefb37d542bc::fee_discount::FeeDiscountTable, arg6: address, arg7: 0x2::object::ID, arg8: u64, arg9: bool, arg10: &0x2::clock::Clock) : vector<LockAction> {
        let v0 = 0x1::vector::empty<LockAction>();
        let v1 = linked_user_of(arg0, arg7);
        if (0x1::option::is_some<address>(&v1) && *0x1::option::borrow<address>(&v1) != arg6) {
            let v2 = *0x1::option::borrow<address>(&v1);
            let v3 = 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::begin_vp_update(arg4, v2);
            let v4 = remove_link(arg0, arg1, arg2, arg3, arg4, arg5, v3, v2, arg9);
            0x1::vector::append<LockAction>(&mut v0, v4);
        };
        let v5 = 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::begin_vp_update(arg4, arg6);
        let (v6, v7) = link_core(arg0, arg1, arg2, arg3, arg4, arg5, v5, arg6, arg7, arg8, arg9, arg10);
        0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::consume_ticket(arg4, v6);
        0x1::vector::append<LockAction>(&mut v0, v7);
        v0
    }

    public fun link_with_ticket(arg0: &mut LinkRegistry, arg1: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::admin::Version, arg2: &0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::rewards_admin::Version, arg3: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::cap_revocation::CapRevocationRegistry, arg4: &mut 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VeScaBindingRegistry, arg5: &mut 0x3f2639b1158168915808765c5f4d42438d20682d846911093e9ceefb37d542bc::fee_discount::FeeDiscountTable, arg6: &0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::VeScaKey, arg7: &0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::VeScaTable, arg8: &mut 0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca_subscriber::VeScaSubscriberTable, arg9: &0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca_subscriber::VeScaSubscriberWhitelist, arg10: 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VpUpdateTicket, arg11: &0x2::clock::Clock, arg12: &0x2::tx_context::TxContext) : 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VpUpdateTicket {
        assert_subscriber_objects(arg0, arg8, arg9);
        let v0 = 0x2::object::id<0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::VeScaKey>(arg6);
        let (v1, v2) = link_core(arg0, arg1, arg2, arg3, arg4, arg5, arg10, 0x2::tx_context::sender(arg12), v0, current_ve_sca_amount(v0, arg7, arg11), is_whitelisted(arg9), arg11);
        apply_lock_actions(v2, arg8, arg9);
        v1
    }

    public fun linked_count(arg0: &LinkRegistry) : u64 {
        arg0.linked_count
    }

    public fun linked_key_of(arg0: &LinkRegistry, arg1: address) : 0x1::option::Option<0x2::object::ID> {
        let v0 = UserKey{user: arg1};
        if (!0x2::dynamic_field::exists<UserKey>(&arg0.id, v0)) {
            return 0x1::option::none<0x2::object::ID>()
        };
        0x1::option::some<0x2::object::ID>(*0x2::dynamic_field::borrow<UserKey, 0x2::object::ID>(&arg0.id, v0))
    }

    public fun linked_user_of(arg0: &LinkRegistry, arg1: 0x2::object::ID) : 0x1::option::Option<address> {
        let v0 = KeyKey{key_id: arg1};
        if (!0x2::dynamic_field::exists<KeyKey>(&arg0.id, v0)) {
            return 0x1::option::none<address>()
        };
        let v1 = 0x2::dynamic_field::borrow<KeyKey, KeyRecord>(&arg0.id, v0);
        if (v1.linked) {
            0x1::option::some<address>(v1.user)
        } else {
            0x1::option::none<address>()
        }
    }

    public fun lock_enabled(arg0: &LinkRegistry) : bool {
        arg0.lock_enabled
    }

    fun pin_subscriber_ids(arg0: &mut LinkRegistry, arg1: 0x2::object::ID, arg2: 0x2::object::ID) {
        version_check(arg0);
        assert!(0x1::option::is_none<0x2::object::ID>(&arg0.subscriber_table_id), 3112);
        0x1::option::fill<0x2::object::ID>(&mut arg0.subscriber_table_id, arg1);
        0x1::option::fill<0x2::object::ID>(&mut arg0.subscriber_whitelist_id, arg2);
        let v0 = SubscriberObjectsPinned{
            link_registry_id        : 0x2::object::id<LinkRegistry>(arg0),
            subscriber_table_id     : arg1,
            subscriber_whitelist_id : arg2,
        };
        0x2::event::emit<SubscriberObjectsPinned>(v0);
    }

    public fun pin_subscriber_objects(arg0: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::admin::Version, arg1: &mut LinkRegistry, arg2: &0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca_subscriber::VeScaSubscriberTable, arg3: &0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca_subscriber::VeScaSubscriberWhitelist, arg4: &0x2::tx_context::TxContext) {
        0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::admin::assert_authority(arg0, arg4);
        pin_subscriber_ids(arg1, 0x2::object::id<0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca_subscriber::VeScaSubscriberTable>(arg2), 0x2::object::id<0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca_subscriber::VeScaSubscriberWhitelist>(arg3));
    }

    public fun refresh(arg0: &LinkRegistry, arg1: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::admin::Version, arg2: &0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::rewards_admin::Version, arg3: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::cap_revocation::CapRevocationRegistry, arg4: &mut 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VeScaBindingRegistry, arg5: &mut 0x3f2639b1158168915808765c5f4d42438d20682d846911093e9ceefb37d542bc::fee_discount::FeeDiscountTable, arg6: &0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::VeScaTable, arg7: &0x2::clock::Clock, arg8: address) {
        let v0 = 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::begin_vp_update(arg4, arg8);
        let v1 = refresh_with_ticket(arg0, arg1, arg2, arg3, arg4, arg5, arg6, v0, arg7, arg8);
        0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::consume_ticket(arg4, v1);
    }

    fun refresh_core(arg0: &LinkRegistry, arg1: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::admin::Version, arg2: &0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::rewards_admin::Version, arg3: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::cap_revocation::CapRevocationRegistry, arg4: &mut 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VeScaBindingRegistry, arg5: &mut 0x3f2639b1158168915808765c5f4d42438d20682d846911093e9ceefb37d542bc::fee_discount::FeeDiscountTable, arg6: 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VpUpdateTicket, arg7: address, arg8: u64, arg9: &0x2::clock::Clock) : 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VpUpdateTicket {
        assert_registry(arg0, arg4);
        if (!is_linked(arg0, arg7)) {
            0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::consume_ticket(arg4, arg6);
            return 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::begin_vp_update(arg4, arg7)
        };
        assert_usable(arg0, arg4);
        let v0 = UserKey{user: arg7};
        let v1 = if (0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::revenue_coin_count(arg4) > 0 && !is_key_locked(arg0, *0x2::dynamic_field::borrow<UserKey, 0x2::object::ID>(&arg0.id, v0))) {
            0
        } else {
            arg8
        };
        write_voting_power(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, v1, arg9)
    }

    public fun refresh_with_ticket(arg0: &LinkRegistry, arg1: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::admin::Version, arg2: &0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::rewards_admin::Version, arg3: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::cap_revocation::CapRevocationRegistry, arg4: &mut 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VeScaBindingRegistry, arg5: &mut 0x3f2639b1158168915808765c5f4d42438d20682d846911093e9ceefb37d542bc::fee_discount::FeeDiscountTable, arg6: &0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::VeScaTable, arg7: 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VpUpdateTicket, arg8: &0x2::clock::Clock, arg9: address) : 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VpUpdateTicket {
        let v0 = linked_key_of(arg0, arg9);
        let v1 = if (0x1::option::is_some<0x2::object::ID>(&v0)) {
            current_ve_sca_amount(*0x1::option::borrow<0x2::object::ID>(&v0), arg6, arg8)
        } else {
            0
        };
        refresh_core(arg0, arg1, arg2, arg3, arg4, arg5, arg7, arg9, v1, arg8)
    }

    fun release_key(arg0: &mut LinkRegistry, arg1: 0x2::object::ID, arg2: bool, arg3: &mut vector<LockAction>) {
        let v0 = KeyKey{key_id: arg1};
        let v1 = 0x2::dynamic_field::borrow_mut<KeyKey, KeyRecord>(&mut arg0.id, v0);
        v1.linked = false;
        if (v1.subscribed && arg2) {
            v1.subscribed = false;
            let v2 = LockAction{
                key_id    : arg1,
                subscribe : false,
            };
            0x1::vector::push_back<LockAction>(arg3, v2);
        };
    }

    public fun relink_allowed_at_ms(arg0: &LinkRegistry, arg1: 0x2::object::ID, arg2: address) : u64 {
        let v0 = KeyKey{key_id: arg1};
        if (!0x2::dynamic_field::exists<KeyKey>(&arg0.id, v0)) {
            return 0
        };
        let v1 = 0x2::dynamic_field::borrow<KeyKey, KeyRecord>(&arg0.id, v0);
        if (v1.user == arg2) {
            0
        } else {
            v1.assigned_ts_ms + arg0.relink_cooldown_ms
        }
    }

    public fun relink_cooldown_ms(arg0: &LinkRegistry) : u64 {
        arg0.relink_cooldown_ms
    }

    fun remove_link(arg0: &mut LinkRegistry, arg1: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::admin::Version, arg2: &0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::rewards_admin::Version, arg3: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::cap_revocation::CapRevocationRegistry, arg4: &mut 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VeScaBindingRegistry, arg5: &mut 0x3f2639b1158168915808765c5f4d42438d20682d846911093e9ceefb37d542bc::fee_discount::FeeDiscountTable, arg6: 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VpUpdateTicket, arg7: address, arg8: bool) : vector<LockAction> {
        let v0 = UserKey{user: arg7};
        let v1 = 0x2::dynamic_field::remove<UserKey, 0x2::object::ID>(&mut arg0.id, v0);
        arg0.linked_count = arg0.linked_count - 1;
        let v2 = 0x1::vector::empty<LockAction>();
        let v3 = &mut v2;
        release_key(arg0, v1, arg8, v3);
        if (0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::is_bound(arg4, arg7)) {
            0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::unbind_for(arg1, arg2, authority_cap(arg0), arg3, arg4, arg5, arg6, arg7);
        } else {
            0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::consume_ticket(arg4, arg6);
        };
        let v4 = VeScaUnlinked{
            link_registry_id : 0x2::object::id<LinkRegistry>(arg0),
            user             : arg7,
            key_id           : v1,
        };
        0x2::event::emit<VeScaUnlinked>(v4);
        v2
    }

    fun rounds_to_zero(arg0: u64, arg1: u64, arg2: u64, arg3: u64) : bool {
        if (arg0 == 0 || arg2 >= arg1) {
            return true
        };
        (arg0 as u128) * ((arg1 - arg2) as u128) < (arg3 as u128)
    }

    public fun set_binding_registry(arg0: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::admin::Version, arg1: &mut LinkRegistry, arg2: &0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VeScaBindingRegistry, arg3: &0x2::tx_context::TxContext) {
        0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::admin::assert_authority(arg0, arg3);
        version_check(arg1);
        assert!(0x1::option::is_none<0x2::object::ID>(&arg1.binding_registry_id), 3111);
        0x1::option::fill<0x2::object::ID>(&mut arg1.binding_registry_id, 0x2::object::id<0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VeScaBindingRegistry>(arg2));
        let v0 = BindingRegistrySet{
            link_registry_id    : 0x2::object::id<LinkRegistry>(arg1),
            binding_registry_id : 0x2::object::id<0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VeScaBindingRegistry>(arg2),
        };
        0x2::event::emit<BindingRegistrySet>(v0);
    }

    public fun set_lock_enabled(arg0: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::admin::Version, arg1: &mut LinkRegistry, arg2: bool, arg3: &0x2::tx_context::TxContext) {
        0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::admin::assert_authority(arg0, arg3);
        version_check(arg1);
        assert!(!arg2 || 0x1::option::is_some<0x2::object::ID>(&arg1.subscriber_table_id), 3113);
        arg1.lock_enabled = arg2;
        emit_config(arg1);
    }

    public fun set_relink_cooldown_ms(arg0: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::admin::Version, arg1: &mut LinkRegistry, arg2: u64, arg3: &0x2::tx_context::TxContext) {
        0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::admin::assert_authority(arg0, arg3);
        version_check(arg1);
        assert!(arg2 <= 2592000000, 3109);
        arg1.relink_cooldown_ms = arg2;
        emit_config(arg1);
    }

    public fun subscriber_table_id(arg0: &LinkRegistry) : 0x1::option::Option<0x2::object::ID> {
        arg0.subscriber_table_id
    }

    public fun subscriber_whitelist_id(arg0: &LinkRegistry) : 0x1::option::Option<0x2::object::ID> {
        arg0.subscriber_whitelist_id
    }

    public fun sync_lock(arg0: &mut LinkRegistry, arg1: 0x2::object::ID, arg2: &mut 0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca_subscriber::VeScaSubscriberTable, arg3: &0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca_subscriber::VeScaSubscriberWhitelist) {
        assert_subscriber_objects(arg0, arg2, arg3);
        apply_lock_actions(sync_lock_core(arg0, arg1, is_whitelisted(arg3)), arg2, arg3);
    }

    fun sync_lock_core(arg0: &mut LinkRegistry, arg1: 0x2::object::ID, arg2: bool) : vector<LockAction> {
        version_check(arg0);
        let v0 = 0x1::vector::empty<LockAction>();
        let v1 = KeyKey{key_id: arg1};
        if (!0x2::dynamic_field::exists<KeyKey>(&arg0.id, v1)) {
            return v0
        };
        let v2 = KeyKey{key_id: arg1};
        let v3 = 0x2::dynamic_field::borrow_mut<KeyKey, KeyRecord>(&mut arg0.id, v2);
        let v4 = v3.linked && arg0.lock_enabled;
        if (v4 && !v3.subscribed) {
            assert!(arg2, 3108);
            v3.subscribed = true;
            let v5 = LockAction{
                key_id    : arg1,
                subscribe : true,
            };
            0x1::vector::push_back<LockAction>(&mut v0, v5);
        } else {
            let v6 = if (!v4) {
                if (v3.subscribed) {
                    arg2
                } else {
                    false
                }
            } else {
                false
            };
            if (v6) {
                v3.subscribed = false;
                let v7 = LockAction{
                    key_id    : arg1,
                    subscribe : false,
                };
                0x1::vector::push_back<LockAction>(&mut v0, v7);
            };
        };
        v0
    }

    public fun unlink(arg0: &mut LinkRegistry, arg1: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::admin::Version, arg2: &0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::rewards_admin::Version, arg3: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::cap_revocation::CapRevocationRegistry, arg4: &mut 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VeScaBindingRegistry, arg5: &mut 0x3f2639b1158168915808765c5f4d42438d20682d846911093e9ceefb37d542bc::fee_discount::FeeDiscountTable, arg6: &mut 0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca_subscriber::VeScaSubscriberTable, arg7: &0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca_subscriber::VeScaSubscriberWhitelist, arg8: &0x2::tx_context::TxContext) {
        let v0 = 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::begin_vp_update(arg4, 0x2::tx_context::sender(arg8));
        unlink_with_ticket(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, v0, arg8);
    }

    fun unlink_core(arg0: &mut LinkRegistry, arg1: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::admin::Version, arg2: &0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::rewards_admin::Version, arg3: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::cap_revocation::CapRevocationRegistry, arg4: &mut 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VeScaBindingRegistry, arg5: &mut 0x3f2639b1158168915808765c5f4d42438d20682d846911093e9ceefb37d542bc::fee_discount::FeeDiscountTable, arg6: 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VpUpdateTicket, arg7: address, arg8: bool) : vector<LockAction> {
        assert_usable(arg0, arg4);
        assert!(is_linked(arg0, arg7), 3106);
        remove_link(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8)
    }

    public fun unlink_for(arg0: &mut LinkRegistry, arg1: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::admin::Version, arg2: &0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::rewards_admin::Version, arg3: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::cap_revocation::CapRevocationRegistry, arg4: &mut 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VeScaBindingRegistry, arg5: &mut 0x3f2639b1158168915808765c5f4d42438d20682d846911093e9ceefb37d542bc::fee_discount::FeeDiscountTable, arg6: &mut 0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca_subscriber::VeScaSubscriberTable, arg7: &0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca_subscriber::VeScaSubscriberWhitelist, arg8: address, arg9: &0x2::tx_context::TxContext) {
        let v0 = 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::begin_vp_update(arg4, arg8);
        unlink_for_with_ticket(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, v0, arg8, arg9);
    }

    fun unlink_for_core(arg0: &mut LinkRegistry, arg1: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::admin::Version, arg2: &0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::rewards_admin::Version, arg3: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::cap_revocation::CapRevocationRegistry, arg4: &mut 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VeScaBindingRegistry, arg5: &mut 0x3f2639b1158168915808765c5f4d42438d20682d846911093e9ceefb37d542bc::fee_discount::FeeDiscountTable, arg6: 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VpUpdateTicket, arg7: address, arg8: bool, arg9: &0x2::tx_context::TxContext) : vector<LockAction> {
        0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::admin::assert_authority(arg1, arg9);
        unlink_core(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8)
    }

    public fun unlink_for_with_ticket(arg0: &mut LinkRegistry, arg1: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::admin::Version, arg2: &0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::rewards_admin::Version, arg3: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::cap_revocation::CapRevocationRegistry, arg4: &mut 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VeScaBindingRegistry, arg5: &mut 0x3f2639b1158168915808765c5f4d42438d20682d846911093e9ceefb37d542bc::fee_discount::FeeDiscountTable, arg6: &mut 0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca_subscriber::VeScaSubscriberTable, arg7: &0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca_subscriber::VeScaSubscriberWhitelist, arg8: 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VpUpdateTicket, arg9: address, arg10: &0x2::tx_context::TxContext) {
        assert_subscriber_objects(arg0, arg6, arg7);
        apply_lock_actions(unlink_for_core(arg0, arg1, arg2, arg3, arg4, arg5, arg8, arg9, is_whitelisted(arg7), arg10), arg6, arg7);
    }

    public fun unlink_key(arg0: &mut LinkRegistry, arg1: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::admin::Version, arg2: &0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::rewards_admin::Version, arg3: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::cap_revocation::CapRevocationRegistry, arg4: &mut 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VeScaBindingRegistry, arg5: &mut 0x3f2639b1158168915808765c5f4d42438d20682d846911093e9ceefb37d542bc::fee_discount::FeeDiscountTable, arg6: &0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::VeScaKey, arg7: &mut 0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca_subscriber::VeScaSubscriberTable, arg8: &0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca_subscriber::VeScaSubscriberWhitelist) {
        let v0 = linked_user_of(arg0, 0x2::object::id<0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::VeScaKey>(arg6));
        assert!(0x1::option::is_some<address>(&v0), 3107);
        let v1 = 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::begin_vp_update(arg4, *0x1::option::borrow<address>(&v0));
        unlink_key_with_ticket(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, v1);
    }

    fun unlink_key_core(arg0: &mut LinkRegistry, arg1: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::admin::Version, arg2: &0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::rewards_admin::Version, arg3: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::cap_revocation::CapRevocationRegistry, arg4: &mut 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VeScaBindingRegistry, arg5: &mut 0x3f2639b1158168915808765c5f4d42438d20682d846911093e9ceefb37d542bc::fee_discount::FeeDiscountTable, arg6: 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VpUpdateTicket, arg7: 0x2::object::ID, arg8: bool) : vector<LockAction> {
        assert_usable(arg0, arg4);
        let v0 = linked_user_of(arg0, arg7);
        assert!(0x1::option::is_some<address>(&v0), 3107);
        remove_link(arg0, arg1, arg2, arg3, arg4, arg5, arg6, 0x1::option::destroy_some<address>(v0), arg8)
    }

    public fun unlink_key_with_ticket(arg0: &mut LinkRegistry, arg1: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::admin::Version, arg2: &0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::rewards_admin::Version, arg3: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::cap_revocation::CapRevocationRegistry, arg4: &mut 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VeScaBindingRegistry, arg5: &mut 0x3f2639b1158168915808765c5f4d42438d20682d846911093e9ceefb37d542bc::fee_discount::FeeDiscountTable, arg6: &0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::VeScaKey, arg7: &mut 0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca_subscriber::VeScaSubscriberTable, arg8: &0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca_subscriber::VeScaSubscriberWhitelist, arg9: 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VpUpdateTicket) {
        assert_subscriber_objects(arg0, arg7, arg8);
        apply_lock_actions(unlink_key_core(arg0, arg1, arg2, arg3, arg4, arg5, arg9, 0x2::object::id<0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::VeScaKey>(arg6), is_whitelisted(arg8)), arg7, arg8);
    }

    public fun unlink_with_ticket(arg0: &mut LinkRegistry, arg1: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::admin::Version, arg2: &0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::rewards_admin::Version, arg3: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::cap_revocation::CapRevocationRegistry, arg4: &mut 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VeScaBindingRegistry, arg5: &mut 0x3f2639b1158168915808765c5f4d42438d20682d846911093e9ceefb37d542bc::fee_discount::FeeDiscountTable, arg6: &mut 0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca_subscriber::VeScaSubscriberTable, arg7: &0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca_subscriber::VeScaSubscriberWhitelist, arg8: 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VpUpdateTicket, arg9: &0x2::tx_context::TxContext) {
        assert_subscriber_objects(arg0, arg6, arg7);
        apply_lock_actions(unlink_core(arg0, arg1, arg2, arg3, arg4, arg5, arg8, 0x2::tx_context::sender(arg9), is_whitelisted(arg7)), arg6, arg7);
    }

    public fun upgrade(arg0: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::admin::Version, arg1: &mut LinkRegistry, arg2: &0x2::tx_context::TxContext) {
        0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::admin::assert_authority(arg0, arg2);
        version_check(arg1);
        arg1.version = 1;
    }

    public fun ve_sca_amount_of(arg0: 0x2::object::ID, arg1: &0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::VeScaTable, arg2: &0x2::clock::Clock) : u64 {
        current_ve_sca_amount(arg0, arg1, arg2)
    }

    public fun version(arg0: &LinkRegistry) : u64 {
        arg0.version
    }

    fun version_check(arg0: &LinkRegistry) {
        assert!(1 >= arg0.version, 3100);
    }

    fun write_voting_power(arg0: &LinkRegistry, arg1: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::admin::Version, arg2: &0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::rewards_admin::Version, arg3: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::cap_revocation::CapRevocationRegistry, arg4: &mut 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VeScaBindingRegistry, arg5: &mut 0x3f2639b1158168915808765c5f4d42438d20682d846911093e9ceefb37d542bc::fee_discount::FeeDiscountTable, arg6: 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VpUpdateTicket, arg7: address, arg8: u64, arg9: &0x2::clock::Clock) : 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VpUpdateTicket {
        let v0 = authority_cap(arg0);
        if (0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::is_bound(arg4, arg7)) {
            return 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::refresh_voting_power_for(arg1, arg2, v0, arg3, arg4, arg5, arg6, arg7, arg8)
        };
        0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::consume_ticket(arg4, arg6);
        if (arg8 == 0) {
            return 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::begin_vp_update(arg4, arg7)
        };
        0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::bind_for(arg1, arg2, v0, arg3, arg4, arg5, arg7, arg8, arg9)
    }

    // decompiled from Move bytecode v7
}

