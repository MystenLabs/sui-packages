module 0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm {
    struct Enrollment has key {
        id: 0x2::object::UID,
        version: u64,
        relay: address,
    }

    struct AdminCap has store, key {
        id: 0x2::object::UID,
    }

    struct CapKey has copy, drop, store {
        vault: 0x2::object::ID,
        generation: u64,
    }

    struct GenerationKey has copy, drop, store {
        vault: 0x2::object::ID,
    }

    struct MessageCap has key {
        id: 0x2::object::UID,
        vault: 0x2::object::ID,
        generation: u64,
    }

    struct Dm has key {
        id: 0x2::object::UID,
        group: 0x2::object::ID,
        first: 0x2::object::ID,
        second: 0x2::object::ID,
        first_generation: u64,
        second_generation: u64,
        fan: 0x2::object::ID,
        creator: 0x2::object::ID,
        open: bool,
        fan_nonce: u64,
        creator_nonce: u64,
    }

    struct Issued has copy, drop {
        vault: 0x2::object::ID,
        generation: u64,
        holder: address,
    }

    struct HandedOff has copy, drop {
        vault: 0x2::object::ID,
        generation: u64,
        from: address,
        to: address,
    }

    struct Reset has copy, drop {
        vault: 0x2::object::ID,
        generation: u64,
        holder: address,
    }

    struct RelaySet has copy, drop {
        relay: address,
    }

    struct DmCreated has copy, drop {
        dm: 0x2::object::ID,
        group: 0x2::object::ID,
        first: 0x2::object::ID,
        second: 0x2::object::ID,
        first_generation: u64,
        second_generation: u64,
        fan: 0x2::object::ID,
        creator: 0x2::object::ID,
    }

    public fun creator(arg0: &Dm) : 0x2::object::ID {
        arg0.creator
    }

    public fun fan(arg0: &Dm) : 0x2::object::ID {
        arg0.fan
    }

    fun authorize(arg0: &0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault, arg1: &MessageCap, arg2: &0x2::tx_context::TxContext) {
        assert!(arg1.vault == 0x2::object::id<0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault>(arg0), 1);
        let v0 = 0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::payment_principal(arg0);
        let v1 = 0x2::tx_context::sender(arg2);
        assert!(0x1::option::contains<address>(&v0, &v1), 2);
    }

    public fun cap_address(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: u64) : address {
        let v0 = CapKey{
            vault      : arg1,
            generation : arg2,
        };
        0x2::derived_object::derive_address<CapKey>(arg0, v0)
    }

    public fun cap_generation(arg0: &MessageCap) : u64 {
        arg0.generation
    }

    public fun cap_vault(arg0: &MessageCap) : 0x2::object::ID {
        arg0.vault
    }

    public fun create(arg0: &Enrollment, arg1: &0xcbd2f4c25c7f799c45c0c9f221850178b711b2c89916c8e99038aa8ac609a62e::version::Version, arg2: &mut 0xcbd2f4c25c7f799c45c0c9f221850178b711b2c89916c8e99038aa8ac609a62e::messaging::MessagingNamespace, arg3: &0xcbd2f4c25c7f799c45c0c9f221850178b711b2c89916c8e99038aa8ac609a62e::group_manager::GroupManager, arg4: &0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::VaultRole, arg5: &0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::access::Access, arg6: 0x1::string::String, arg7: vector<u8>, arg8: &0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault, arg9: &MessageCap, arg10: &0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault, arg11: &mut 0x2::tx_context::TxContext) {
        assert!(version_current(arg0), 11);
        authorize(arg8, arg9, arg11);
        let v0 = 0x2::object::id<0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault>(arg8);
        let v1 = 0x2::object::id<0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault>(arg10);
        assert!(v0 != v1, 1);
        let v2 = 0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::binding_vault_id(arg4);
        assert!(0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::binding_role(arg4) == 0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::creator_role() && (v2 == v0 || v2 == v1), 8);
        let v3 = if (v2 == v0) {
            let v4 = if (0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::access::creator(arg5) == v2) {
                if (0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::access::fan(arg5) == v1) {
                    0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::access::is_related(arg5)
                } else {
                    false
                }
            } else {
                false
            };
            assert!(v4, 10);
            v1
        } else {
            v0
        };
        let v5 = current_generation(arg0, v0);
        assert!(arg9.generation == v5, 6);
        let v6 = if (v3 == v0) {
            if (is_enrolled(arg0, v1)) {
                current_generation(arg0, v1)
            } else {
                0
            }
        } else {
            let v7 = if (is_enrolled(arg0, v1)) {
                let v8 = 0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::payment_principal(arg10);
                0x1::option::is_some<address>(&v8)
            } else {
                false
            };
            assert!(v7, 2);
            current_generation(arg0, v1)
        };
        let v9 = 0x1::vector::empty<address>();
        let v10 = &mut v9;
        0x1::vector::push_back<address>(v10, 0x2::object::id_to_address(&v0));
        0x1::vector::push_back<address>(v10, 0x2::object::id_to_address(&v1));
        let (v11, v12) = 0xcbd2f4c25c7f799c45c0c9f221850178b711b2c89916c8e99038aa8ac609a62e::messaging::create_group(arg1, arg2, arg3, arg6, arg6, arg7, 0x2::vec_set::from_keys<address>(v9), arg11);
        let v13 = v11;
        let v14 = Dm{
            id                : 0x2::object::new(arg11),
            group             : 0x2::object::id<0x541840ae7df705d1c6329c22415ed61f9140a18b79b13c1c9dc7415b115c1ba8::permissioned_group::PermissionedGroup<0xcbd2f4c25c7f799c45c0c9f221850178b711b2c89916c8e99038aa8ac609a62e::messaging::Messaging>>(&v13),
            first             : v0,
            second            : v1,
            first_generation  : v5,
            second_generation : v6,
            fan               : v3,
            creator           : v2,
            open              : true,
            fan_nonce         : 0,
            creator_nonce     : 0,
        };
        0x541840ae7df705d1c6329c22415ed61f9140a18b79b13c1c9dc7415b115c1ba8::permissioned_group::grant_permission<0xcbd2f4c25c7f799c45c0c9f221850178b711b2c89916c8e99038aa8ac609a62e::messaging::Messaging, 0xcbd2f4c25c7f799c45c0c9f221850178b711b2c89916c8e99038aa8ac609a62e::messaging::MessagingSender>(&mut v13, 0x2::object::id_to_address(&v0), arg11);
        0x541840ae7df705d1c6329c22415ed61f9140a18b79b13c1c9dc7415b115c1ba8::permissioned_group::grant_permission<0xcbd2f4c25c7f799c45c0c9f221850178b711b2c89916c8e99038aa8ac609a62e::messaging::Messaging, 0xcbd2f4c25c7f799c45c0c9f221850178b711b2c89916c8e99038aa8ac609a62e::messaging::MessagingSender>(&mut v13, 0x2::object::id_to_address(&v1), arg11);
        0x541840ae7df705d1c6329c22415ed61f9140a18b79b13c1c9dc7415b115c1ba8::permissioned_group::grant_permission<0xcbd2f4c25c7f799c45c0c9f221850178b711b2c89916c8e99038aa8ac609a62e::messaging::Messaging, 0x541840ae7df705d1c6329c22415ed61f9140a18b79b13c1c9dc7415b115c1ba8::permissioned_group::ExtensionPermissionsAdmin>(&mut v13, 0x2::object::id_address<Dm>(&v14), arg11);
        0x541840ae7df705d1c6329c22415ed61f9140a18b79b13c1c9dc7415b115c1ba8::permissioned_group::grant_permission<0xcbd2f4c25c7f799c45c0c9f221850178b711b2c89916c8e99038aa8ac609a62e::messaging::Messaging, 0x541840ae7df705d1c6329c22415ed61f9140a18b79b13c1c9dc7415b115c1ba8::permissioned_group::PermissionsAdmin>(&mut v13, 0x2::object::id_address<Dm>(&v14), arg11);
        0x541840ae7df705d1c6329c22415ed61f9140a18b79b13c1c9dc7415b115c1ba8::permissioned_group::remove_member<0xcbd2f4c25c7f799c45c0c9f221850178b711b2c89916c8e99038aa8ac609a62e::messaging::Messaging>(&mut v13, 0x2::tx_context::sender(arg11), arg11);
        let v15 = DmCreated{
            dm                : 0x2::object::id<Dm>(&v14),
            group             : v14.group,
            first             : v0,
            second            : v1,
            first_generation  : v5,
            second_generation : v6,
            fan               : v3,
            creator           : v2,
        };
        0x2::event::emit<DmCreated>(v15);
        0x2::transfer::public_share_object<0x541840ae7df705d1c6329c22415ed61f9140a18b79b13c1c9dc7415b115c1ba8::permissioned_group::PermissionedGroup<0xcbd2f4c25c7f799c45c0c9f221850178b711b2c89916c8e99038aa8ac609a62e::messaging::Messaging>>(v13);
        0x2::transfer::public_share_object<0xcbd2f4c25c7f799c45c0c9f221850178b711b2c89916c8e99038aa8ac609a62e::encryption_history::EncryptionHistory>(v12);
        0x2::transfer::share_object<Dm>(v14);
    }

    public fun creator_nonce(arg0: &Dm) : u64 {
        arg0.creator_nonce
    }

    public fun current_generation(arg0: &Enrollment, arg1: 0x2::object::ID) : u64 {
        assert!(is_enrolled(arg0, arg1), 4);
        let v0 = GenerationKey{vault: arg1};
        *0x2::dynamic_field::borrow<GenerationKey, u64>(&arg0.id, v0)
    }

    public fun enroll(arg0: &mut Enrollment, arg1: &0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::VaultRole, arg2: &0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault) {
        assert!(version_current(arg0), 11);
        if (is_enrolled(arg0, 0x2::object::id<0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault>(arg2))) {
            return
        };
        0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::assert_role(arg1, arg2, 0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::binding_financial_owner(arg1), 0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::binding_role(arg1));
        let v0 = 0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::payment_principal(arg2);
        if (0x1::option::is_some<address>(&v0)) {
            let v1 = 0x1::option::destroy_some<address>(v0);
            let v2 = 0x2::object::id<0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault>(arg2);
            let v3 = GenerationKey{vault: v2};
            0x2::dynamic_field::add<GenerationKey, u64>(&mut arg0.id, v3, 0);
            issue(arg0, v2, 0, v1);
            let v4 = Issued{
                vault      : v2,
                generation : 0,
                holder     : v1,
            };
            0x2::event::emit<Issued>(v4);
            return
        } else {
            0x1::option::destroy_none<address>(v0);
            abort 2
        };
    }

    public(friend) fun enrollment_uid_mut(arg0: &mut Enrollment, arg1: &AdminCap) : &mut 0x2::object::UID {
        &mut arg0.id
    }

    public fun fan_nonce(arg0: &Dm) : u64 {
        arg0.fan_nonce
    }

    public fun first(arg0: &Dm) : 0x2::object::ID {
        arg0.first
    }

    public fun group(arg0: &Dm) : 0x2::object::ID {
        arg0.group
    }

    public fun handoff(arg0: &0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault, arg1: MessageCap, arg2: address, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(arg1.vault == 0x2::object::id<0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault>(arg0), 1);
        assert!(arg2 != 0x2::tx_context::sender(arg3), 2);
        let v0 = 0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::payment_principal(arg0);
        assert!(0x1::option::contains<address>(&v0, &arg2), 2);
        let v1 = HandedOff{
            vault      : arg1.vault,
            generation : arg1.generation,
            from       : 0x2::tx_context::sender(arg3),
            to         : arg2,
        };
        0x2::event::emit<HandedOff>(v1);
        0x2::transfer::transfer<MessageCap>(arg1, arg2);
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = Enrollment{
            id      : 0x2::object::new(arg0),
            version : 2,
            relay   : @0x0,
        };
        0x2::transfer::share_object<Enrollment>(v0);
        let v1 = AdminCap{id: 0x2::object::new(arg0)};
        0x2::transfer::transfer<AdminCap>(v1, 0x2::tx_context::sender(arg0));
    }

    fun is_current(arg0: &Enrollment, arg1: 0x2::object::ID, arg2: u64) : bool {
        if (!is_enrolled(arg0, arg1)) {
            return arg2 == 0
        };
        let v0 = GenerationKey{vault: arg1};
        *0x2::dynamic_field::borrow<GenerationKey, u64>(&arg0.id, v0) == arg2
    }

    public fun is_enrolled(arg0: &Enrollment, arg1: 0x2::object::ID) : bool {
        let v0 = GenerationKey{vault: arg1};
        0x2::dynamic_field::exists<GenerationKey>(&arg0.id, v0)
    }

    public fun is_open(arg0: &Dm) : bool {
        arg0.open
    }

    fun issue(arg0: &mut Enrollment, arg1: 0x2::object::ID, arg2: u64, arg3: address) {
        let v0 = CapKey{
            vault      : arg1,
            generation : arg2,
        };
        let v1 = MessageCap{
            id         : 0x2::derived_object::claim<CapKey>(&mut arg0.id, v0),
            vault      : arg1,
            generation : arg2,
        };
        0x2::transfer::transfer<MessageCap>(v1, arg3);
    }

    public fun last_nonce(arg0: &Dm, arg1: 0x2::object::ID) : u64 {
        if (arg1 == arg0.fan) {
            arg0.fan_nonce
        } else if (arg1 == arg0.creator) {
            arg0.creator_nonce
        } else {
            0
        }
    }

    public fun member_generation(arg0: &Dm, arg1: 0x2::object::ID) : u64 {
        if (arg1 == arg0.first) {
            return arg0.first_generation
        };
        assert!(arg1 == arg0.second, 1);
        arg0.second_generation
    }

    public fun members_current(arg0: &Dm, arg1: &Enrollment) : bool {
        is_current(arg1, arg0.first, arg0.first_generation) && is_current(arg1, arg0.second, arg0.second_generation)
    }

    public fun migrate(arg0: &mut Enrollment, arg1: &AdminCap) {
        assert!(arg0.version < 2, 13);
        arg0.version = 2;
    }

    public(friend) fun record_nonce(arg0: &mut Dm, arg1: 0x2::object::ID, arg2: u64) {
        if (arg1 == arg0.fan) {
            arg0.fan_nonce = arg2;
        } else if (arg1 == arg0.creator) {
            arg0.creator_nonce = arg2;
        };
    }

    public fun relay(arg0: &Enrollment) : address {
        arg0.relay
    }

    public fun reset(arg0: &mut Enrollment, arg1: &0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(version_current(arg0), 11);
        let v0 = 0x2::tx_context::sender(arg3);
        let v1 = 0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::payment_principal(arg1);
        assert!(0x1::option::contains<address>(&v1, &v0), 2);
        let v2 = 0x2::object::id<0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault>(arg1);
        assert!(current_generation(arg0, v2) == arg2, 7);
        let v3 = arg2 + 1;
        let v4 = GenerationKey{vault: v2};
        *0x2::dynamic_field::borrow_mut<GenerationKey, u64>(&mut arg0.id, v4) = v3;
        issue(arg0, v2, v3, v0);
        let v5 = Reset{
            vault      : v2,
            generation : v3,
            holder     : v0,
        };
        0x2::event::emit<Reset>(v5);
    }

    public fun rotate_dm(arg0: &0xcbd2f4c25c7f799c45c0c9f221850178b711b2c89916c8e99038aa8ac609a62e::version::Version, arg1: &Dm, arg2: &mut 0x541840ae7df705d1c6329c22415ed61f9140a18b79b13c1c9dc7415b115c1ba8::permissioned_group::PermissionedGroup<0xcbd2f4c25c7f799c45c0c9f221850178b711b2c89916c8e99038aa8ac609a62e::messaging::Messaging>, arg3: &mut 0xcbd2f4c25c7f799c45c0c9f221850178b711b2c89916c8e99038aa8ac609a62e::encryption_history::EncryptionHistory, arg4: &0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault, arg5: &0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault, arg6: &MessageCap, arg7: u64, arg8: vector<u8>, arg9: &mut 0x2::tx_context::TxContext) {
        assert!(arg1.group == 0x2::object::id<0x541840ae7df705d1c6329c22415ed61f9140a18b79b13c1c9dc7415b115c1ba8::permissioned_group::PermissionedGroup<0xcbd2f4c25c7f799c45c0c9f221850178b711b2c89916c8e99038aa8ac609a62e::messaging::Messaging>>(arg2), 1);
        assert!(0x2::object::id<0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault>(arg4) == arg1.first && 0x2::object::id<0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault>(arg5) == arg1.second, 1);
        if (arg6.vault == arg1.first) {
            authorize(arg4, arg6, arg9);
        } else {
            authorize(arg5, arg6, arg9);
        };
        assert!(arg6.generation == member_generation(arg1, arg6.vault), 6);
        assert!(0xcbd2f4c25c7f799c45c0c9f221850178b711b2c89916c8e99038aa8ac609a62e::encryption_history::current_key_version(arg3) == arg7, 3);
        0x541840ae7df705d1c6329c22415ed61f9140a18b79b13c1c9dc7415b115c1ba8::permissioned_group::object_grant_permission<0xcbd2f4c25c7f799c45c0c9f221850178b711b2c89916c8e99038aa8ac609a62e::messaging::Messaging, 0xcbd2f4c25c7f799c45c0c9f221850178b711b2c89916c8e99038aa8ac609a62e::encryption_history::EncryptionKeyRotator>(arg2, &arg1.id, 0x2::tx_context::sender(arg9));
        0xcbd2f4c25c7f799c45c0c9f221850178b711b2c89916c8e99038aa8ac609a62e::messaging::rotate_encryption_key(arg0, arg3, arg2, arg8, arg9);
        0x541840ae7df705d1c6329c22415ed61f9140a18b79b13c1c9dc7415b115c1ba8::permissioned_group::object_revoke_permission<0xcbd2f4c25c7f799c45c0c9f221850178b711b2c89916c8e99038aa8ac609a62e::messaging::Messaging, 0xcbd2f4c25c7f799c45c0c9f221850178b711b2c89916c8e99038aa8ac609a62e::encryption_history::EncryptionKeyRotator>(arg2, &arg1.id, 0x2::tx_context::sender(arg9));
    }

    public(friend) entry fun seal_approve_dm(arg0: vector<u8>, arg1: &Dm, arg2: &0x541840ae7df705d1c6329c22415ed61f9140a18b79b13c1c9dc7415b115c1ba8::permissioned_group::PermissionedGroup<0xcbd2f4c25c7f799c45c0c9f221850178b711b2c89916c8e99038aa8ac609a62e::messaging::Messaging>, arg3: &0xcbd2f4c25c7f799c45c0c9f221850178b711b2c89916c8e99038aa8ac609a62e::encryption_history::EncryptionHistory, arg4: &0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault, arg5: &MessageCap, arg6: &0x2::tx_context::TxContext) {
        authorize(arg4, arg5, arg6);
        assert!(arg1.group == 0x2::object::id<0x541840ae7df705d1c6329c22415ed61f9140a18b79b13c1c9dc7415b115c1ba8::permissioned_group::PermissionedGroup<0xcbd2f4c25c7f799c45c0c9f221850178b711b2c89916c8e99038aa8ac609a62e::messaging::Messaging>>(arg2), 1);
        assert!(arg5.generation == member_generation(arg1, arg5.vault), 6);
        0xcbd2f4c25c7f799c45c0c9f221850178b711b2c89916c8e99038aa8ac609a62e::seal_policies::validate_identity(arg2, arg3, arg0);
        assert!(0x541840ae7df705d1c6329c22415ed61f9140a18b79b13c1c9dc7415b115c1ba8::permissioned_group::has_permission<0xcbd2f4c25c7f799c45c0c9f221850178b711b2c89916c8e99038aa8ac609a62e::messaging::Messaging, 0xcbd2f4c25c7f799c45c0c9f221850178b711b2c89916c8e99038aa8ac609a62e::messaging::MessagingReader>(arg2, 0x2::object::id_to_address(&arg5.vault)), 1);
    }

    public fun second(arg0: &Dm) : 0x2::object::ID {
        arg0.second
    }

    public fun set_relay(arg0: &mut Enrollment, arg1: &AdminCap, arg2: address) {
        assert!(version_current(arg0), 11);
        arg0.relay = arg2;
        let v0 = RelaySet{relay: arg2};
        0x2::event::emit<RelaySet>(v0);
    }

    public(friend) fun uid(arg0: &Dm) : &0x2::object::UID {
        &arg0.id
    }

    public(friend) fun uid_mut(arg0: &mut Dm) : &mut 0x2::object::UID {
        &mut arg0.id
    }

    public fun version_current(arg0: &Enrollment) : bool {
        arg0.version == 2
    }

    // decompiled from Move bytecode v7
}

