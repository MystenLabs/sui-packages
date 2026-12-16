module 0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion {
    struct ExclusionDirectory has key {
        id: 0x2::object::UID,
        lineage: u8,
    }

    struct RegistryShard has copy, drop, store {
        recipient: address,
        shard: u8,
    }

    struct FieldCount has copy, drop, store {
        dummy_field: bool,
    }

    struct SpendPauseCap has key {
        id: 0x2::object::UID,
    }

    struct SpendPauseKey has copy, drop, store {
        dummy_field: bool,
    }

    struct DepositLimitCap has key {
        id: 0x2::object::UID,
    }

    struct DepositLimitKey has copy, drop, store {
        coin_type: 0x1::ascii::String,
    }

    struct DepositPauseCap has key {
        id: 0x2::object::UID,
    }

    struct DepositPauseKey has copy, drop, store {
        dummy_field: bool,
    }

    struct RecipientRegistry has key {
        id: 0x2::object::UID,
        recipient: address,
    }

    struct OfferExclusionKey has copy, drop, store {
        key: vector<u8>,
    }

    struct VaultKey has copy, drop, store {
        pos0: vector<u8>,
    }

    struct Consumed has store {
        dummy_field: bool,
    }

    struct OfferConsumed has copy, drop {
        key: vector<u8>,
        recipient: address,
    }

    struct RegistryDepth has copy, drop {
        recipient: address,
        shard: u8,
        count: u64,
    }

    struct SpendPauseSet has copy, drop {
        paused: bool,
    }

    struct DepositLimitSet has copy, drop {
        coin_type: 0x1::ascii::String,
        max_balance: u64,
    }

    struct DepositPauseSet has copy, drop {
        paused: bool,
    }

    public(friend) fun assert_deposit_within_limit<T0>(arg0: &ExclusionDirectory, arg1: u64) {
        assert_version(arg0);
        let v0 = DepositLimitKey{coin_type: 0x1::type_name::into_string(0x1::type_name::with_defining_ids<T0>())};
        if (0x2::dynamic_field::exists<DepositLimitKey>(&arg0.id, v0)) {
            assert!(arg1 <= *0x2::dynamic_field::borrow<DepositLimitKey, u64>(&arg0.id, v0), 9);
        };
    }

    public(friend) fun assert_deposits_not_paused(arg0: &ExclusionDirectory) {
        assert_version(arg0);
        assert!(!is_deposit_paused(arg0), 11);
    }

    public fun assert_version(arg0: &ExclusionDirectory) {
        assert!(0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::refund_vault::read_version(&arg0.id) == 0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::refund_vault::package_version(), 13);
    }

    public fun bound_shard(arg0: &ExclusionDirectory, arg1: address, arg2: u8) : 0x1::option::Option<0x2::object::ID> {
        assert!(arg2 < 16, 6);
        let v0 = RegistryShard{
            recipient : arg1,
            shard     : arg2,
        };
        if (0x2::dynamic_field::exists<RegistryShard>(&arg0.id, v0)) {
            0x1::option::some<0x2::object::ID>(*0x2::dynamic_field::borrow<RegistryShard, 0x2::object::ID>(&arg0.id, v0))
        } else {
            0x1::option::none<0x2::object::ID>()
        }
    }

    fun bump_field_count(arg0: &mut RecipientRegistry) : u64 {
        let v0 = FieldCount{dummy_field: false};
        if (!0x2::dynamic_field::exists<FieldCount>(&arg0.id, v0)) {
            let v2 = FieldCount{dummy_field: false};
            0x2::dynamic_field::add<FieldCount, u64>(&mut arg0.id, v2, 1);
            1
        } else {
            let v3 = FieldCount{dummy_field: false};
            let v4 = 0x2::dynamic_field::borrow_mut<FieldCount, u64>(&mut arg0.id, v3);
            *v4 = *v4 + 1;
            *v4
        }
    }

    public(friend) fun claim(arg0: &ExclusionDirectory, arg1: &mut RecipientRegistry, arg2: address, arg3: vector<u8>, arg4: u64, arg5: vector<u8>, arg6: u64, arg7: &0x2::clock::Clock) {
        let v0 = offer_exclusion_key(arg3, arg4, arg5, arg2);
        consume_on_shard(arg0, arg1, arg2, shard_index(&v0), v0, arg6, arg7);
    }

    public(friend) fun claim_for_vault(arg0: &ExclusionDirectory, arg1: &mut RecipientRegistry, arg2: address, arg3: vector<u8>, arg4: u64, arg5: vector<u8>, arg6: u64, arg7: &0x2::clock::Clock) : VaultKey {
        let v0 = offer_exclusion_key(arg3, arg4, arg5, arg2);
        consume_on_shard(arg0, arg1, arg2, shard_index(&v0), v0, arg6, arg7);
        VaultKey{pos0: v0}
    }

    public(friend) fun claim_with_scope(arg0: &ExclusionDirectory, arg1: &mut RecipientRegistry, arg2: address, arg3: vector<u8>, arg4: u64, arg5: vector<u8>, arg6: u64, arg7: vector<u8>, arg8: &0x2::clock::Clock) {
        let v0 = offer_exclusion_key(arg3, arg4, arg5, arg2);
        consume_on_shard(arg0, arg1, arg2, shard_index(&v0), scoped_exclusion_key(v0, arg7), arg6, arg8);
    }

    public(friend) fun claim_with_scope_for_vault(arg0: &ExclusionDirectory, arg1: &mut RecipientRegistry, arg2: address, arg3: vector<u8>, arg4: u64, arg5: vector<u8>, arg6: u64, arg7: vector<u8>, arg8: &0x2::clock::Clock) : VaultKey {
        let v0 = offer_exclusion_key(arg3, arg4, arg5, arg2);
        let v1 = scoped_exclusion_key(v0, arg7);
        consume_on_shard(arg0, arg1, arg2, shard_index(&v0), v1, arg6, arg8);
        VaultKey{pos0: v1}
    }

    fun consume_on_shard(arg0: &ExclusionDirectory, arg1: &mut RecipientRegistry, arg2: address, arg3: u8, arg4: vector<u8>, arg5: u64, arg6: &0x2::clock::Clock) {
        assert_version(arg0);
        assert!(!is_spend_paused(arg0), 8);
        assert!(0x2::clock::timestamp_ms(arg6) < arg5, 2);
        assert!(arg1.recipient == arg2, 4);
        let v0 = RegistryShard{
            recipient : arg2,
            shard     : arg3,
        };
        assert!(0x2::dynamic_field::exists<RegistryShard>(&arg0.id, v0), 4);
        assert!(*0x2::dynamic_field::borrow<RegistryShard, 0x2::object::ID>(&arg0.id, v0) == 0x2::object::id<RecipientRegistry>(arg1), 4);
        let v1 = OfferExclusionKey{key: arg4};
        assert!(!0x2::dynamic_field::exists<OfferExclusionKey>(&arg1.id, v1), 1);
        let v2 = Consumed{dummy_field: false};
        0x2::dynamic_field::add<OfferExclusionKey, Consumed>(&mut arg1.id, v1, v2);
        let v3 = OfferConsumed{
            key       : arg4,
            recipient : arg2,
        };
        0x2::event::emit<OfferConsumed>(v3);
        let v4 = RegistryDepth{
            recipient : arg2,
            shard     : arg3,
            count     : bump_field_count(arg1),
        };
        0x2::event::emit<RegistryDepth>(v4);
    }

    public fun deposit_limit<T0>(arg0: &ExclusionDirectory) : 0x1::option::Option<u64> {
        let v0 = DepositLimitKey{coin_type: 0x1::type_name::into_string(0x1::type_name::with_defining_ids<T0>())};
        if (0x2::dynamic_field::exists<DepositLimitKey>(&arg0.id, v0)) {
            0x1::option::some<u64>(*0x2::dynamic_field::borrow<DepositLimitKey, u64>(&arg0.id, v0))
        } else {
            0x1::option::none<u64>()
        }
    }

    public fun derive_vault_address(arg0: 0x2::object::ID, arg1: vector<u8>) : address {
        let v0 = VaultKey{pos0: arg1};
        0x2::derived_object::derive_address<VaultKey>(arg0, v0)
    }

    public fun directory_lineage(arg0: &ExclusionDirectory) : u8 {
        arg0.lineage
    }

    public fun directory_version(arg0: &ExclusionDirectory) : u64 {
        0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::refund_vault::read_version(&arg0.id)
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = ExclusionDirectory{
            id      : 0x2::object::new(arg0),
            lineage : 1,
        };
        0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::refund_vault::init_version(&mut v0.id);
        0x2::transfer::share_object<ExclusionDirectory>(v0);
        let v1 = SpendPauseCap{id: 0x2::object::new(arg0)};
        0x2::transfer::transfer<SpendPauseCap>(v1, 0x2::tx_context::sender(arg0));
        let v2 = DepositLimitCap{id: 0x2::object::new(arg0)};
        0x2::transfer::transfer<DepositLimitCap>(v2, 0x2::tx_context::sender(arg0));
        let v3 = DepositPauseCap{id: 0x2::object::new(arg0)};
        0x2::transfer::transfer<DepositPauseCap>(v3, 0x2::tx_context::sender(arg0));
    }

    public fun is_consumed(arg0: &RecipientRegistry, arg1: vector<u8>, arg2: u64, arg3: vector<u8>, arg4: address) : bool {
        let v0 = OfferExclusionKey{key: offer_exclusion_key(arg1, arg2, arg3, arg4)};
        0x2::dynamic_field::exists<OfferExclusionKey>(&arg0.id, v0)
    }

    public fun is_deposit_paused(arg0: &ExclusionDirectory) : bool {
        let v0 = DepositPauseKey{dummy_field: false};
        if (0x2::dynamic_field::exists<DepositPauseKey>(&arg0.id, v0)) {
            let v2 = DepositPauseKey{dummy_field: false};
            *0x2::dynamic_field::borrow<DepositPauseKey, bool>(&arg0.id, v2)
        } else {
            false
        }
    }

    public fun is_spend_paused(arg0: &ExclusionDirectory) : bool {
        let v0 = SpendPauseKey{dummy_field: false};
        if (0x2::dynamic_field::exists<SpendPauseKey>(&arg0.id, v0)) {
            let v2 = SpendPauseKey{dummy_field: false};
            *0x2::dynamic_field::borrow<SpendPauseKey, bool>(&arg0.id, v2)
        } else {
            false
        }
    }

    public(friend) fun migrate(arg0: &0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::refund_vault::AdminCap, arg1: &mut ExclusionDirectory) {
        0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::refund_vault::migrate_uid(arg0, &mut arg1.id);
    }

    public fun migrate_all(arg0: &0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::refund_vault::AdminCap, arg1: &mut ExclusionDirectory, arg2: &mut 0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::refund_vault::RefundConfig) {
        migrate(arg0, arg1);
        0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::refund_vault::migrate(arg0, arg2);
    }

    public fun offer_exclusion_key(arg0: vector<u8>, arg1: u64, arg2: vector<u8>, arg3: address) : vector<u8> {
        assert!(0x1::vector::length<u8>(&arg0) == 32, 3);
        let v0 = b"suipay:offer-exclusion:v1";
        let v1 = b"";
        0x1::vector::append<u8>(&mut v1, 0x2::bcs::to_bytes<vector<u8>>(&v0));
        0x1::vector::append<u8>(&mut v1, 0x2::bcs::to_bytes<vector<u8>>(&arg0));
        0x1::vector::append<u8>(&mut v1, 0x2::bcs::to_bytes<u64>(&arg1));
        0x1::vector::append<u8>(&mut v1, 0x2::bcs::to_bytes<vector<u8>>(&arg2));
        0x1::vector::append<u8>(&mut v1, 0x2::bcs::to_bytes<address>(&arg3));
        0x1::hash::sha2_256(v1)
    }

    public fun provision_registry(arg0: &mut ExclusionDirectory, arg1: address, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(arg1 != @0x0, 14);
        assert_version(arg0);
        let v0 = RegistryShard{
            recipient : arg1,
            shard     : 0,
        };
        assert!(!0x2::dynamic_field::exists<RegistryShard>(&arg0.id, v0), 5);
        let v1 = 0;
        while (v1 < 16) {
            let v2 = RecipientRegistry{
                id        : 0x2::object::new(arg2),
                recipient : arg1,
            };
            let v3 = RegistryShard{
                recipient : arg1,
                shard     : v1,
            };
            0x2::dynamic_field::add<RegistryShard, 0x2::object::ID>(&mut arg0.id, v3, 0x2::object::id<RecipientRegistry>(&v2));
            0x2::transfer::share_object<RecipientRegistry>(v2);
            v1 = v1 + 1;
        };
    }

    public fun recipient(arg0: &RecipientRegistry) : address {
        arg0.recipient
    }

    public fun registry_depth_count(arg0: &RegistryDepth) : u64 {
        arg0.count
    }

    public fun registry_depth_is_alert(arg0: u64) : bool {
        arg0 >= 1024
    }

    public fun registry_depth_recipient(arg0: &RegistryDepth) : address {
        arg0.recipient
    }

    public fun registry_depth_shard(arg0: &RegistryDepth) : u8 {
        arg0.shard
    }

    public fun registry_field_count(arg0: &RecipientRegistry) : u64 {
        let v0 = FieldCount{dummy_field: false};
        if (!0x2::dynamic_field::exists<FieldCount>(&arg0.id, v0)) {
            0
        } else {
            let v2 = FieldCount{dummy_field: false};
            *0x2::dynamic_field::borrow<FieldCount, u64>(&arg0.id, v2)
        }
    }

    public(friend) fun registry_uid_mut(arg0: &mut RecipientRegistry) : &mut 0x2::object::UID {
        &mut arg0.id
    }

    public fun scoped_exclusion_key(arg0: vector<u8>, arg1: vector<u8>) : vector<u8> {
        let v0 = b"";
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<vector<u8>>(&arg0));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<vector<u8>>(&arg1));
        0x1::hash::sha2_256(v0)
    }

    public fun set_deposit_limit<T0>(arg0: &DepositLimitCap, arg1: &mut ExclusionDirectory, arg2: u64) {
        assert_version(arg1);
        let v0 = 0x1::type_name::into_string(0x1::type_name::with_defining_ids<T0>());
        let v1 = DepositLimitKey{coin_type: v0};
        if (arg2 == 0) {
            if (0x2::dynamic_field::exists<DepositLimitKey>(&arg1.id, v1)) {
                0x2::dynamic_field::remove<DepositLimitKey, u64>(&mut arg1.id, v1);
            };
        } else if (0x2::dynamic_field::exists<DepositLimitKey>(&arg1.id, v1)) {
            *0x2::dynamic_field::borrow_mut<DepositLimitKey, u64>(&mut arg1.id, v1) = arg2;
        } else {
            0x2::dynamic_field::add<DepositLimitKey, u64>(&mut arg1.id, v1, arg2);
        };
        let v2 = DepositLimitSet{
            coin_type   : v0,
            max_balance : arg2,
        };
        0x2::event::emit<DepositLimitSet>(v2);
    }

    public fun set_deposit_paused(arg0: &DepositPauseCap, arg1: &mut ExclusionDirectory, arg2: bool) {
        assert_version(arg1);
        let v0 = DepositPauseKey{dummy_field: false};
        if (0x2::dynamic_field::exists<DepositPauseKey>(&arg1.id, v0)) {
            *0x2::dynamic_field::borrow_mut<DepositPauseKey, bool>(&mut arg1.id, v0) = arg2;
        } else {
            0x2::dynamic_field::add<DepositPauseKey, bool>(&mut arg1.id, v0, arg2);
        };
        let v1 = DepositPauseSet{paused: arg2};
        0x2::event::emit<DepositPauseSet>(v1);
    }

    public fun set_spend_paused(arg0: &SpendPauseCap, arg1: &mut ExclusionDirectory, arg2: bool) {
        assert_version(arg1);
        let v0 = SpendPauseKey{dummy_field: false};
        if (0x2::dynamic_field::exists<SpendPauseKey>(&arg1.id, v0)) {
            *0x2::dynamic_field::borrow_mut<SpendPauseKey, bool>(&mut arg1.id, v0) = arg2;
        } else {
            0x2::dynamic_field::add<SpendPauseKey, bool>(&mut arg1.id, v0, arg2);
        };
        let v1 = SpendPauseSet{paused: arg2};
        0x2::event::emit<SpendPauseSet>(v1);
    }

    public fun shard_index(arg0: &vector<u8>) : u8 {
        assert!(0x1::vector::length<u8>(arg0) == 32, 3);
        *0x1::vector::borrow<u8>(arg0, 0) % 16
    }

    public fun transfer_deposit_limit_cap(arg0: DepositLimitCap, arg1: address) {
        assert!(arg1 != @0x0, 14);
        0x2::transfer::transfer<DepositLimitCap>(arg0, arg1);
    }

    public fun transfer_deposit_pause_cap(arg0: DepositPauseCap, arg1: address) {
        assert!(arg1 != @0x0, 14);
        0x2::transfer::transfer<DepositPauseCap>(arg0, arg1);
    }

    public fun transfer_spend_pause_cap(arg0: SpendPauseCap, arg1: address) {
        assert!(arg1 != @0x0, 14);
        0x2::transfer::transfer<SpendPauseCap>(arg0, arg1);
    }

    // decompiled from Move bytecode v7
}

