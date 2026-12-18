module 0xf9bf8c1f585e10beb0145121237c7a2313e9513cc8c78c0acd3d5206f144c2a6::timelock {
    struct Timelock has key {
        id: 0x2::object::UID,
        version: u64,
        delay_ms: u64,
        next_proposal_id: u64,
        proposals: 0x2::bag::Bag,
        replacements: 0x2::table::Table<u64, Replacement>,
        owner_cap_id: 0x2::object::ID,
        guardian_cap_id: 0x2::object::ID,
        recovery_cap_id: 0x2::object::ID,
        replacement_nonces: vector<u64>,
        self_upgrade_cap_id: 0x2::object::ID,
        upgrade_cap_ids: vector<0x2::object::ID>,
        has_admin_cap: bool,
        revocations: 0x2::table::Table<address, u64>,
    }

    struct OwnerCap has store, key {
        id: 0x2::object::UID,
        timelock_id: 0x2::object::ID,
    }

    struct GuardianCap has store, key {
        id: 0x2::object::UID,
        timelock_id: 0x2::object::ID,
    }

    struct RecoveryCap has store, key {
        id: 0x2::object::UID,
        timelock_id: 0x2::object::ID,
    }

    struct Auth has drop {
        timelock_id: 0x2::object::ID,
        kind: u8,
        cap_id: 0x2::object::ID,
    }

    struct AdminCapKey has copy, drop, store {
        dummy_field: bool,
    }

    struct UpgradeCapKey has copy, drop, store {
        pos0: 0x2::object::ID,
    }

    struct Proposal<T0: copy + drop + store> has store {
        action: T0,
        queued_at_ms: u64,
        eta_ms: u64,
    }

    struct Replacement has store {
        action: ReplaceCap,
        approvals: 0x2::vec_map::VecMap<u8, 0x2::object::ID>,
        queued_at_ms: u64,
        eta_ms: u64,
    }

    struct AddRole has copy, drop, store {
        member: address,
        role: u8,
        from_roles: u128,
        revocations: u64,
    }

    struct SetRoles has copy, drop, store {
        member: address,
        roles: u128,
        from_roles: u128,
        revocations: u64,
    }

    struct UpdatePackageVersion has copy, drop, store {
        new_version: u64,
    }

    struct EmergentWithdraw has copy, drop, store {
        reward_type: 0x1::type_name::TypeName,
        amount: u64,
        recipient: address,
    }

    struct AuthorizeUpgrade has copy, drop, store {
        cap_id: 0x2::object::ID,
        from_version: u64,
        policy: u8,
        digest: vector<u8>,
    }

    struct RestrictUpgradePolicy has copy, drop, store {
        cap_id: 0x2::object::ID,
        policy: u8,
    }

    struct MakeImmutable has copy, drop, store {
        cap_id: 0x2::object::ID,
    }

    struct ReleaseAdminCap has copy, drop, store {
        recipient: address,
    }

    struct ReleaseUpgradeCap has copy, drop, store {
        cap_id: 0x2::object::ID,
        recipient: address,
    }

    struct SetDelay has copy, drop, store {
        delay_ms: u64,
    }

    struct ReplaceCap has copy, drop, store {
        kind: u8,
        recipient: address,
        queued_by: u8,
        queued_by_cap: 0x2::object::ID,
        nonce: u64,
    }

    struct TimelockCreated has copy, drop {
        timelock_id: 0x2::object::ID,
        owner_cap_id: 0x2::object::ID,
        guardian_cap_id: 0x2::object::ID,
        recovery_cap_id: 0x2::object::ID,
        admin_cap_id: 0x2::object::ID,
        self_upgrade_cap_id: 0x2::object::ID,
        delay_ms: u64,
    }

    struct UpgradeCapDeposited has copy, drop {
        timelock_id: 0x2::object::ID,
        cap_id: 0x2::object::ID,
        package: 0x2::object::ID,
    }

    struct AdminCapDeposited has copy, drop {
        timelock_id: 0x2::object::ID,
        admin_cap_id: 0x2::object::ID,
    }

    struct ProposalQueued<T0: copy + drop> has copy, drop {
        timelock_id: 0x2::object::ID,
        proposal_id: u64,
        action: T0,
        eta_ms: u64,
        expires_at_ms: u64,
    }

    struct ProposalExecuted<T0: copy + drop> has copy, drop {
        timelock_id: 0x2::object::ID,
        proposal_id: u64,
        action: T0,
    }

    struct ProposalCancelled<T0: copy + drop> has copy, drop {
        timelock_id: 0x2::object::ID,
        proposal_id: u64,
        action: T0,
        cancelled_by: 0x2::object::ID,
    }

    struct ProposalPruned<T0: copy + drop> has copy, drop {
        timelock_id: 0x2::object::ID,
        proposal_id: u64,
        action: T0,
    }

    struct UpgradeCommitted has copy, drop {
        timelock_id: 0x2::object::ID,
        cap_id: 0x2::object::ID,
        package: 0x2::object::ID,
        version: u64,
    }

    struct ReplacementApproved has copy, drop {
        timelock_id: 0x2::object::ID,
        proposal_id: u64,
        approved_by: u8,
        cap_id: 0x2::object::ID,
        eta_ms: u64,
        expires_at_ms: u64,
    }

    struct CapReplaced has copy, drop {
        timelock_id: 0x2::object::ID,
        kind: u8,
        old_cap_id: 0x2::object::ID,
        new_cap_id: 0x2::object::ID,
        recipient: address,
    }

    struct Migrated has copy, drop {
        timelock_id: 0x2::object::ID,
        from_version: u64,
        to_version: u64,
    }

    public fun new(arg0: 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::AdminCap, arg1: 0x2::package::UpgradeCap, arg2: &mut 0x2::tx_context::TxContext) : (OwnerCap, GuardianCap, RecoveryCap) {
        assert!(0x2::package::upgrade_package(&arg1) == 0x2::object::id_from_address(0x1::type_name::original_id<Timelock>()), 961000000000000019);
        assert!(0x2::package::upgrade_policy(&arg1) == 0x2::package::compatible_policy(), 961000000000000010);
        let v0 = 0x2::object::new(arg2);
        let v1 = 0x2::object::uid_to_inner(&v0);
        let v2 = OwnerCap{
            id          : 0x2::object::new(arg2),
            timelock_id : v1,
        };
        let v3 = GuardianCap{
            id          : 0x2::object::new(arg2),
            timelock_id : v1,
        };
        let v4 = RecoveryCap{
            id          : 0x2::object::new(arg2),
            timelock_id : v1,
        };
        let v5 = Timelock{
            id                  : v0,
            version             : 1,
            delay_ms            : 172800000,
            next_proposal_id    : 0,
            proposals           : 0x2::bag::new(arg2),
            replacements        : 0x2::table::new<u64, Replacement>(arg2),
            owner_cap_id        : 0x2::object::id<OwnerCap>(&v2),
            guardian_cap_id     : 0x2::object::id<GuardianCap>(&v3),
            recovery_cap_id     : 0x2::object::id<RecoveryCap>(&v4),
            replacement_nonces  : vector[0, 0, 0],
            self_upgrade_cap_id : 0x2::object::id<0x2::package::UpgradeCap>(&arg1),
            upgrade_cap_ids     : 0x1::vector::empty<0x2::object::ID>(),
            has_admin_cap       : true,
            revocations         : 0x2::table::new<address, u64>(arg2),
        };
        let v6 = TimelockCreated{
            timelock_id         : v1,
            owner_cap_id        : 0x2::object::id<OwnerCap>(&v2),
            guardian_cap_id     : 0x2::object::id<GuardianCap>(&v3),
            recovery_cap_id     : 0x2::object::id<RecoveryCap>(&v4),
            admin_cap_id        : 0x2::object::id<0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::AdminCap>(&arg0),
            self_upgrade_cap_id : 0x2::object::id<0x2::package::UpgradeCap>(&arg1),
            delay_ms            : 172800000,
        };
        0x2::event::emit<TimelockCreated>(v6);
        let v7 = AdminCapKey{dummy_field: false};
        0x2::dynamic_object_field::add<AdminCapKey, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::AdminCap>(&mut v5.id, v7, arg0);
        let v8 = &mut v5;
        add_upgrade_cap(v8, arg1);
        0x2::transfer::share_object<Timelock>(v5);
        (v2, v3, v4)
    }

    public fun commit_upgrade(arg0: &mut Timelock, arg1: 0x2::package::UpgradeReceipt) {
        assert_version(arg0);
        let v0 = 0x2::object::id<Timelock>(arg0);
        let v1 = 0x2::package::receipt_cap(&arg1);
        let v2 = upgrade_cap_mut(arg0, v1);
        0x2::package::commit_upgrade(v2, arg1);
        let v3 = UpgradeCommitted{
            timelock_id : v0,
            cap_id      : v1,
            package     : 0x2::package::upgrade_package(v2),
            version     : 0x2::package::version(v2),
        };
        0x2::event::emit<UpgradeCommitted>(v3);
    }

    public fun version(arg0: &Timelock) : u64 {
        arg0.version
    }

    public fun remove_member(arg0: &mut Timelock, arg1: &mut GuardianCap, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg3: address) {
        assert_guardian(arg0, arg1);
        assert_keeps_emergency_roles(arg2, arg3, 0);
        note_revocation(arg0, arg3);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::remove_member(admin_cap(arg0), arg2, arg3);
    }

    public fun remove_role(arg0: &mut Timelock, arg1: &mut GuardianCap, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg3: address, arg4: u8) {
        assert_guardian(arg0, arg1);
        assert_keeps_emergency_role(arg2, arg3, arg4);
        note_revocation(arg0, arg3);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::remove_role(admin_cap(arg0), arg2, arg3, arg4);
    }

    public fun add_role_fields(arg0: &AddRole) : (address, u8, u128) {
        (arg0.member, arg0.role, arg0.from_roles)
    }

    public fun add_role_revocations(arg0: &AddRole) : u64 {
        arg0.revocations
    }

    fun add_upgrade_cap(arg0: &mut Timelock, arg1: 0x2::package::UpgradeCap) {
        let v0 = 0x2::object::id<0x2::package::UpgradeCap>(&arg1);
        let v1 = UpgradeCapDeposited{
            timelock_id : 0x2::object::id<Timelock>(arg0),
            cap_id      : v0,
            package     : 0x2::package::upgrade_package(&arg1),
        };
        0x2::event::emit<UpgradeCapDeposited>(v1);
        let v2 = UpgradeCapKey{pos0: v0};
        0x2::dynamic_object_field::add<UpgradeCapKey, 0x2::package::UpgradeCap>(&mut arg0.id, v2, arg1);
        0x1::vector::push_back<0x2::object::ID>(&mut arg0.upgrade_cap_ids, v0);
    }

    fun admin_cap(arg0: &mut Timelock) : &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::AdminCap {
        assert!(arg0.has_admin_cap, 961000000000000012);
        let v0 = AdminCapKey{dummy_field: false};
        0x2::dynamic_object_field::borrow_mut<AdminCapKey, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::AdminCap>(&mut arg0.id, v0)
    }

    fun approvals_current(arg0: &Timelock, arg1: &0x2::vec_map::VecMap<u8, 0x2::object::ID>) : bool {
        let (v0, v1) = 0x2::vec_map::into_keys_values<u8, 0x2::object::ID>(*arg1);
        let v2 = vector[];
        let v3 = v0;
        let v4 = v1;
        0x1::vector::reverse<0x2::object::ID>(&mut v4);
        assert!(0x1::vector::length<u8>(&v3) == 0x1::vector::length<0x2::object::ID>(&v4), 13906838692648976383);
        0x1::vector::reverse<u8>(&mut v3);
        let v5 = 0;
        while (v5 < 0x1::vector::length<u8>(&v3)) {
            0x1::vector::push_back<bool>(&mut v2, cap_id_of(arg0, 0x1::vector::pop_back<u8>(&mut v3)) == 0x1::vector::pop_back<0x2::object::ID>(&mut v4));
            v5 = v5 + 1;
        };
        0x1::vector::destroy_empty<u8>(v3);
        0x1::vector::destroy_empty<0x2::object::ID>(v4);
        let v6 = &v2;
        let v7 = 0;
        let v8;
        while (v7 < 0x1::vector::length<bool>(v6)) {
            if (!*0x1::vector::borrow<bool>(v6, v7)) {
                v8 = false;
                return v8
            };
            v7 = v7 + 1;
        };
        v8 = true;
        v8
    }

    public fun approve_replacement(arg0: &mut Timelock, arg1: &Auth, arg2: u64, arg3: &0x2::clock::Clock) {
        assert_auth(arg0, arg1);
        assert!(0x2::table::contains<u64, Replacement>(&arg0.replacements, arg2), 961000000000000004);
        let v0 = 0x2::clock::timestamp_ms(arg3);
        let v1 = 0x2::table::borrow<u64, Replacement>(&arg0.replacements, arg2);
        assert!(*0x1::vector::borrow<u64>(&arg0.replacement_nonces, (v1.action.kind as u64)) == v1.action.nonce && approvals_current(arg0, &v1.approvals), 961000000000000023);
        let v2 = 0x2::table::borrow_mut<u64, Replacement>(&mut arg0.replacements, arg2);
        assert!(v0 <= expires_at_ms(v2), 961000000000000006);
        assert!(!0x2::vec_map::contains<u8, 0x2::object::ID>(&v2.approvals, &arg1.kind), 961000000000000021);
        0x2::vec_map::insert<u8, 0x2::object::ID>(&mut v2.approvals, arg1.kind, arg1.cap_id);
        if (0x2::vec_map::length<u8, 0x2::object::ID>(&v2.approvals) == 2) {
            v2.eta_ms = v0 + 172800000;
        };
        let v3 = v2.eta_ms;
        let v4 = ReplacementApproved{
            timelock_id   : 0x2::object::id<Timelock>(arg0),
            proposal_id   : arg2,
            approved_by   : arg1.kind,
            cap_id        : arg1.cap_id,
            eta_ms        : v3,
            expires_at_ms : v3 + 1209600000,
        };
        0x2::event::emit<ReplacementApproved>(v4);
    }

    fun assert_auth(arg0: &Timelock, arg1: &Auth) {
        assert_version(arg0);
        assert!(arg1.timelock_id == 0x2::object::id<Timelock>(arg0) && cap_id_of(arg0, arg1.kind) == arg1.cap_id, 961000000000000001);
    }

    fun assert_guardian(arg0: &Timelock, arg1: &GuardianCap) {
        assert_version(arg0);
        assert!(0x2::object::id<GuardianCap>(arg1) == arg0.guardian_cap_id, 961000000000000001);
    }

    fun assert_keeps_emergency_role(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: address, arg2: u8) {
        let v0 = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::acl::emergency_unpause_role();
        if (arg2 != v0 && arg2 != 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::acl::emergency_pause_role()) {
            return
        };
        if (!0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::acl::has_role(0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::acl(arg0), arg1, arg2)) {
            return
        };
        if (role_holders(arg0, arg2) > 1) {
            return
        } else {
            abort if (arg2 == v0) {
                961000000000000027
            } else {
                961000000000000028
            }
        };
    }

    fun assert_keeps_emergency_roles(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: address, arg2: u128) {
        let v0 = 0x1::vector::empty<u8>();
        let v1 = &mut v0;
        0x1::vector::push_back<u8>(v1, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::acl::emergency_unpause_role());
        0x1::vector::push_back<u8>(v1, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::acl::emergency_pause_role());
        0x1::vector::reverse<u8>(&mut v0);
        let v2 = 0;
        while (v2 < 0x1::vector::length<u8>(&v0)) {
            let v3 = 0x1::vector::pop_back<u8>(&mut v0);
            if (arg2 & 1 << v3 == 0) {
                assert_keeps_emergency_role(arg0, arg1, v3);
            };
            v2 = v2 + 1;
        };
        0x1::vector::destroy_empty<u8>(v0);
    }

    fun assert_member(arg0: &Timelock, arg1: address) {
        let v0 = if (arg1 != @0x0) {
            let v1 = 0x2::object::id<Timelock>(arg0);
            arg1 != 0x2::object::id_to_address(&v1)
        } else {
            false
        };
        assert!(v0, 961000000000000030);
    }

    fun assert_owner(arg0: &Timelock, arg1: &OwnerCap) {
        assert_version(arg0);
        assert!(0x2::object::id<OwnerCap>(arg1) == arg0.owner_cap_id, 961000000000000001);
    }

    fun assert_ready(arg0: u64, arg1: &0x2::clock::Clock) {
        let v0 = 0x2::clock::timestamp_ms(arg1);
        assert!(v0 >= arg0, 961000000000000005);
        assert!(v0 <= arg0 + 1209600000, 961000000000000006);
    }

    fun assert_recipient(arg0: &Timelock, arg1: address) {
        let v0 = if (arg1 != @0x0) {
            let v1 = 0x2::object::id<Timelock>(arg0);
            arg1 != 0x2::object::id_to_address(&v1)
        } else {
            false
        };
        assert!(v0, 961000000000000015);
    }

    fun assert_recovery(arg0: &Timelock, arg1: &RecoveryCap) {
        assert_version(arg0);
        assert!(0x2::object::id<RecoveryCap>(arg1) == arg0.recovery_cap_id, 961000000000000001);
    }

    fun assert_upgrade_cap_held(arg0: &Timelock, arg1: 0x2::object::ID) {
        let v0 = UpgradeCapKey{pos0: arg1};
        assert!(0x2::dynamic_object_field::exists<UpgradeCapKey>(&arg0.id, v0), 961000000000000008);
    }

    fun assert_version(arg0: &Timelock) {
        assert!(arg0.version == 1, 961000000000000002);
    }

    public fun authorize_upgrade_fields(arg0: &AuthorizeUpgrade) : (0x2::object::ID, u64, u8, vector<u8>) {
        (arg0.cap_id, arg0.from_version, arg0.policy, arg0.digest)
    }

    public fun cancel<T0: copy + drop + store>(arg0: &mut Timelock, arg1: &Auth, arg2: u64) {
        assert_auth(arg0, arg1);
        assert!(arg1.kind != 2, 961000000000000025);
        assert!(0x2::bag::contains_with_type<u64, Proposal<T0>>(&arg0.proposals, arg2), 961000000000000004);
        let Proposal {
            action       : v0,
            queued_at_ms : _,
            eta_ms       : _,
        } = 0x2::bag::remove<u64, Proposal<T0>>(&mut arg0.proposals, arg2);
        let v3 = ProposalCancelled<T0>{
            timelock_id  : 0x2::object::id<Timelock>(arg0),
            proposal_id  : arg2,
            action       : v0,
            cancelled_by : arg1.cap_id,
        };
        0x2::event::emit<ProposalCancelled<T0>>(v3);
    }

    public fun cancel_replacement(arg0: &mut Timelock, arg1: &Auth, arg2: u64) {
        assert_auth(arg0, arg1);
        assert!(0x2::table::contains<u64, Replacement>(&arg0.replacements, arg2), 961000000000000004);
        let Replacement {
            action       : v0,
            approvals    : _,
            queued_at_ms : _,
            eta_ms       : _,
        } = 0x2::table::remove<u64, Replacement>(&mut arg0.replacements, arg2);
        let v4 = v0;
        assert!(v4.kind != arg1.kind, 961000000000000018);
        let v5 = ProposalCancelled<ReplaceCap>{
            timelock_id  : 0x2::object::id<Timelock>(arg0),
            proposal_id  : arg2,
            action       : v4,
            cancelled_by : arg1.cap_id,
        };
        0x2::event::emit<ProposalCancelled<ReplaceCap>>(v5);
    }

    fun cap_id_of(arg0: &Timelock, arg1: u8) : 0x2::object::ID {
        if (arg1 == 0) {
            arg0.owner_cap_id
        } else if (arg1 == 1) {
            arg0.guardian_cap_id
        } else {
            arg0.recovery_cap_id
        }
    }

    public fun delay_ms(arg0: &Timelock) : u64 {
        arg0.delay_ms
    }

    public fun deposit_admin_cap(arg0: &mut Timelock, arg1: &mut OwnerCap, arg2: 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::AdminCap) {
        assert_owner(arg0, arg1);
        assert!(!arg0.has_admin_cap, 961000000000000033);
        arg0.has_admin_cap = true;
        let v0 = AdminCapDeposited{
            timelock_id  : 0x2::object::id<Timelock>(arg0),
            admin_cap_id : 0x2::object::id<0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::AdminCap>(&arg2),
        };
        0x2::event::emit<AdminCapDeposited>(v0);
        let v1 = AdminCapKey{dummy_field: false};
        0x2::dynamic_object_field::add<AdminCapKey, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::AdminCap>(&mut arg0.id, v1, arg2);
    }

    public fun deposit_upgrade_cap(arg0: &mut Timelock, arg1: &mut OwnerCap, arg2: 0x2::package::UpgradeCap) {
        assert_owner(arg0, arg1);
        assert!(0x2::package::upgrade_package(&arg2) != 0x2::object::id_from_address(@0x0), 961000000000000032);
        add_upgrade_cap(arg0, arg2);
    }

    public fun destroy_guardian_cap(arg0: &Timelock, arg1: GuardianCap) {
        assert!(arg1.timelock_id == 0x2::object::id<Timelock>(arg0) && 0x2::object::id<GuardianCap>(&arg1) != arg0.guardian_cap_id, 961000000000000001);
        let GuardianCap {
            id          : v0,
            timelock_id : _,
        } = arg1;
        0x2::object::delete(v0);
    }

    public fun destroy_owner_cap(arg0: &Timelock, arg1: OwnerCap) {
        assert!(arg1.timelock_id == 0x2::object::id<Timelock>(arg0) && 0x2::object::id<OwnerCap>(&arg1) != arg0.owner_cap_id, 961000000000000001);
        let OwnerCap {
            id          : v0,
            timelock_id : _,
        } = arg1;
        0x2::object::delete(v0);
    }

    public fun destroy_recovery_cap(arg0: &Timelock, arg1: RecoveryCap) {
        assert!(arg1.timelock_id == 0x2::object::id<Timelock>(arg0) && 0x2::object::id<RecoveryCap>(&arg1) != arg0.recovery_cap_id, 961000000000000001);
        let RecoveryCap {
            id          : v0,
            timelock_id : _,
        } = arg1;
        0x2::object::delete(v0);
    }

    public fun emergent_withdraw_fields(arg0: &EmergentWithdraw) : (0x1::type_name::TypeName, u64, address) {
        (arg0.reward_type, arg0.amount, arg0.recipient)
    }

    public fun execute_add_role(arg0: &mut Timelock, arg1: &mut OwnerCap, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg3: u64, arg4: &0x2::clock::Clock) {
        assert_owner(arg0, arg1);
        let v0 = take<AddRole>(arg0, arg3, arg4);
        let AddRole {
            member      : v1,
            role        : v2,
            from_roles  : v3,
            revocations : v4,
        } = v0;
        assert!(roles_of(arg2, v1) == v3, 961000000000000029);
        assert!(revocations_of(arg0, v1) == v4, 961000000000000029);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::add_role(admin_cap(arg0), arg2, v1, v2);
    }

    public fun execute_authorize_upgrade(arg0: &mut Timelock, arg1: &mut OwnerCap, arg2: u64, arg3: &0x2::clock::Clock) : 0x2::package::UpgradeTicket {
        assert_owner(arg0, arg1);
        let v0 = take<AuthorizeUpgrade>(arg0, arg2, arg3);
        let AuthorizeUpgrade {
            cap_id       : v1,
            from_version : v2,
            policy       : v3,
            digest       : v4,
        } = v0;
        let v5 = upgrade_cap_mut(arg0, v1);
        assert!(0x2::package::version(v5) == v2, 961000000000000016);
        0x2::package::authorize_upgrade(v5, v3, v4)
    }

    public fun execute_emergent_withdraw<T0>(arg0: &mut Timelock, arg1: &mut OwnerCap, arg2: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg3: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder::RewarderGlobalVault, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        assert_owner(arg0, arg1);
        let v0 = take<EmergentWithdraw>(arg0, arg4, arg5);
        let EmergentWithdraw {
            reward_type : v1,
            amount      : v2,
            recipient   : v3,
        } = v0;
        assert!(v1 == 0x1::type_name::with_defining_ids<T0>(), 961000000000000011);
        let v4 = 0x1::u64::min(v2, ((0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder::get_available_balance<T0>(arg3) >> 64) as u64));
        assert!(v4 > 0, 961000000000000013);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder::emergent_withdraw<T0>(admin_cap(arg0), arg2, arg3, v4), arg6), v3);
    }

    public fun execute_make_immutable(arg0: &mut Timelock, arg1: &mut OwnerCap, arg2: u64, arg3: &0x2::clock::Clock) {
        assert_owner(arg0, arg1);
        let v0 = take<MakeImmutable>(arg0, arg2, arg3);
        let MakeImmutable { cap_id: v1 } = v0;
        0x2::package::make_immutable(remove_upgrade_cap(arg0, v1));
    }

    public fun execute_release_admin_cap(arg0: &mut Timelock, arg1: &mut OwnerCap, arg2: u64, arg3: &0x2::clock::Clock) {
        assert_owner(arg0, arg1);
        let v0 = take<ReleaseAdminCap>(arg0, arg2, arg3);
        let ReleaseAdminCap { recipient: v1 } = v0;
        assert!(arg0.has_admin_cap, 961000000000000012);
        arg0.has_admin_cap = false;
        let v2 = AdminCapKey{dummy_field: false};
        0x2::transfer::public_transfer<0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::AdminCap>(0x2::dynamic_object_field::remove<AdminCapKey, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::AdminCap>(&mut arg0.id, v2), v1);
    }

    public fun execute_release_upgrade_cap(arg0: &mut Timelock, arg1: &mut OwnerCap, arg2: u64, arg3: &0x2::clock::Clock) {
        assert_owner(arg0, arg1);
        let v0 = take<ReleaseUpgradeCap>(arg0, arg2, arg3);
        let ReleaseUpgradeCap {
            cap_id    : v1,
            recipient : v2,
        } = v0;
        0x2::transfer::public_transfer<0x2::package::UpgradeCap>(remove_upgrade_cap(arg0, v1), v2);
    }

    public fun execute_replace_cap(arg0: &mut Timelock, arg1: u64, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        assert_version(arg0);
        let v0 = 0x2::object::id<Timelock>(arg0);
        assert!(0x2::table::contains<u64, Replacement>(&arg0.replacements, arg1), 961000000000000004);
        let Replacement {
            action       : v1,
            approvals    : v2,
            queued_at_ms : _,
            eta_ms       : v4,
        } = 0x2::table::remove<u64, Replacement>(&mut arg0.replacements, arg1);
        let v5 = v2;
        assert!(0x2::vec_map::length<u8, 0x2::object::ID>(&v5) >= 2, 961000000000000022);
        assert_ready(v4, arg2);
        assert!(approvals_current(arg0, &v5), 961000000000000023);
        let ReplaceCap {
            kind          : v6,
            recipient     : v7,
            queued_by     : _,
            queued_by_cap : _,
            nonce         : v10,
        } = v1;
        assert!(*0x1::vector::borrow<u64>(&arg0.replacement_nonces, (v6 as u64)) == v10, 961000000000000023);
        *0x1::vector::borrow_mut<u64>(&mut arg0.replacement_nonces, (v6 as u64)) = v10 + 1;
        let v11 = ProposalExecuted<ReplaceCap>{
            timelock_id : v0,
            proposal_id : arg1,
            action      : v1,
        };
        0x2::event::emit<ProposalExecuted<ReplaceCap>>(v11);
        let v12 = 0x2::object::new(arg3);
        let v13 = 0x2::object::uid_to_inner(&v12);
        if (v6 == 0) {
            arg0.owner_cap_id = v13;
            let v14 = OwnerCap{
                id          : v12,
                timelock_id : v0,
            };
            0x2::transfer::public_transfer<OwnerCap>(v14, v7);
        } else if (v6 == 1) {
            arg0.guardian_cap_id = v13;
            let v15 = GuardianCap{
                id          : v12,
                timelock_id : v0,
            };
            0x2::transfer::public_transfer<GuardianCap>(v15, v7);
        } else {
            arg0.recovery_cap_id = v13;
            let v16 = RecoveryCap{
                id          : v12,
                timelock_id : v0,
            };
            0x2::transfer::public_transfer<RecoveryCap>(v16, v7);
        };
        let v17 = CapReplaced{
            timelock_id : v0,
            kind        : v6,
            old_cap_id  : cap_id_of(arg0, v6),
            new_cap_id  : v13,
            recipient   : v7,
        };
        0x2::event::emit<CapReplaced>(v17);
    }

    public fun execute_restrict_upgrade_policy(arg0: &mut Timelock, arg1: &mut OwnerCap, arg2: u64, arg3: &0x2::clock::Clock) {
        assert_owner(arg0, arg1);
        let v0 = take<RestrictUpgradePolicy>(arg0, arg2, arg3);
        let RestrictUpgradePolicy {
            cap_id : v1,
            policy : v2,
        } = v0;
        assert!(v1 != arg0.self_upgrade_cap_id, 961000000000000024);
        if (v2 == 0x2::package::additive_policy()) {
            0x2::package::only_additive_upgrades(upgrade_cap_mut(arg0, v1));
        } else {
            0x2::package::only_dep_upgrades(upgrade_cap_mut(arg0, v1));
        };
    }

    public fun execute_set_delay(arg0: &mut Timelock, arg1: &mut OwnerCap, arg2: u64, arg3: &0x2::clock::Clock) {
        assert_owner(arg0, arg1);
        let v0 = take<SetDelay>(arg0, arg2, arg3);
        let SetDelay { delay_ms: v1 } = v0;
        assert!(v1 >= 172800000 && v1 <= 2592000000, 961000000000000007);
        arg0.delay_ms = v1;
    }

    public fun execute_set_roles(arg0: &mut Timelock, arg1: &mut OwnerCap, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg3: u64, arg4: &0x2::clock::Clock) {
        assert_owner(arg0, arg1);
        let v0 = take<SetRoles>(arg0, arg3, arg4);
        let SetRoles {
            member      : v1,
            roles       : v2,
            from_roles  : v3,
            revocations : v4,
        } = v0;
        assert!(roles_of(arg2, v1) == v3, 961000000000000029);
        assert!(revocations_of(arg0, v1) == v4, 961000000000000029);
        assert_keeps_emergency_roles(arg2, v1, v2);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::set_roles(admin_cap(arg0), arg2, v1, v2);
    }

    public fun execute_update_package_version(arg0: &mut Timelock, arg1: &mut OwnerCap, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg3: u64, arg4: &0x2::clock::Clock) {
        assert_owner(arg0, arg1);
        let v0 = take<UpdatePackageVersion>(arg0, arg3, arg4);
        let UpdatePackageVersion { new_version: v1 } = v0;
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::update_package_version(admin_cap(arg0), arg2, v1);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::assert_package_version(arg2);
    }

    fun expires_at_ms(arg0: &Replacement) : u64 {
        let v0 = if (0x2::vec_map::length<u8, 0x2::object::ID>(&arg0.approvals) < 2) {
            arg0.queued_at_ms
        } else {
            arg0.eta_ms
        };
        v0 + 1209600000
    }

    public fun grace_period_ms() : u64 {
        1209600000
    }

    public fun guardian_auth(arg0: &Timelock, arg1: &mut GuardianCap) : Auth {
        assert_guardian(arg0, arg1);
        Auth{
            timelock_id : 0x2::object::id<Timelock>(arg0),
            kind        : 1,
            cap_id      : 0x2::object::id<GuardianCap>(arg1),
        }
    }

    public fun guardian_cap_id(arg0: &Timelock) : 0x2::object::ID {
        arg0.guardian_cap_id
    }

    public fun has_admin_cap(arg0: &Timelock) : bool {
        arg0.has_admin_cap
    }

    fun in_window(arg0: u64, arg1: &0x2::clock::Clock) : bool {
        let v0 = 0x2::clock::timestamp_ms(arg1);
        v0 >= arg0 && v0 <= arg0 + 1209600000
    }

    fun is_policy(arg0: u8) : bool {
        if (arg0 == 0x2::package::compatible_policy()) {
            true
        } else if (arg0 == 0x2::package::additive_policy()) {
            true
        } else {
            arg0 == 0x2::package::dep_only_policy()
        }
    }

    public fun is_queued(arg0: &Timelock, arg1: u64) : bool {
        0x2::bag::contains<u64>(&arg0.proposals, arg1) || 0x2::table::contains<u64, Replacement>(&arg0.replacements, arg1)
    }

    public fun is_ready<T0: copy + drop + store>(arg0: &Timelock, arg1: u64, arg2: &0x2::clock::Clock) : bool {
        if (arg0.version != 1) {
            return false
        };
        if (!0x2::bag::contains_with_type<u64, Proposal<T0>>(&arg0.proposals, arg1)) {
            return false
        };
        in_window(0x2::bag::borrow<u64, Proposal<T0>>(&arg0.proposals, arg1).eta_ms, arg2)
    }

    public fun is_replacement_ready(arg0: &Timelock, arg1: u64, arg2: &0x2::clock::Clock) : bool {
        if (arg0.version != 1 || !0x2::table::contains<u64, Replacement>(&arg0.replacements, arg1)) {
            return false
        };
        let v0 = 0x2::table::borrow<u64, Replacement>(&arg0.replacements, arg1);
        if (0x2::vec_map::length<u8, 0x2::object::ID>(&v0.approvals) >= 2) {
            if (in_window(v0.eta_ms, arg2)) {
                if (approvals_current(arg0, &v0.approvals)) {
                    *0x1::vector::borrow<u64>(&arg0.replacement_nonces, (v0.action.kind as u64)) == v0.action.nonce
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        }
    }

    public fun make_immutable_cap_id(arg0: &MakeImmutable) : 0x2::object::ID {
        arg0.cap_id
    }

    public fun max_delay_ms() : u64 {
        2592000000
    }

    fun max_role() : u8 {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::acl::fee_rate_manager_role()
    }

    public fun member_revocations(arg0: &Timelock, arg1: address) : u64 {
        revocations_of(arg0, arg1)
    }

    public fun migrate(arg0: &mut Timelock, arg1: &mut OwnerCap) {
        assert!(0x2::object::id<OwnerCap>(arg1) == arg0.owner_cap_id, 961000000000000001);
        assert!(arg0.version < 1, 961000000000000003);
        let v0 = Migrated{
            timelock_id  : 0x2::object::id<Timelock>(arg0),
            from_version : arg0.version,
            to_version   : 1,
        };
        0x2::event::emit<Migrated>(v0);
        arg0.version = 1;
    }

    public fun min_delay_ms() : u64 {
        172800000
    }

    fun new_proposal<T0: copy + drop + store>(arg0: &mut Timelock, arg1: T0, arg2: &0x2::clock::Clock) : (u64, Proposal<T0>) {
        let v0 = 0x2::clock::timestamp_ms(arg2);
        let v1 = v0 + arg0.delay_ms;
        let v2 = arg0.next_proposal_id;
        arg0.next_proposal_id = v2 + 1;
        let v3 = ProposalQueued<T0>{
            timelock_id   : 0x2::object::id<Timelock>(arg0),
            proposal_id   : v2,
            action        : arg1,
            eta_ms        : v1,
            expires_at_ms : v1 + 1209600000,
        };
        0x2::event::emit<ProposalQueued<T0>>(v3);
        let v4 = Proposal<T0>{
            action       : arg1,
            queued_at_ms : v0,
            eta_ms       : v1,
        };
        (v2, v4)
    }

    public fun next_proposal_id(arg0: &Timelock) : u64 {
        arg0.next_proposal_id
    }

    fun note_revocation(arg0: &mut Timelock, arg1: address) {
        if (0x2::table::contains<address, u64>(&arg0.revocations, arg1)) {
            let v0 = 0x2::table::borrow_mut<address, u64>(&mut arg0.revocations, arg1);
            *v0 = *v0 + 1;
        } else {
            0x2::table::add<address, u64>(&mut arg0.revocations, arg1, 1);
        };
    }

    public fun owner_auth(arg0: &Timelock, arg1: &mut OwnerCap) : Auth {
        assert_owner(arg0, arg1);
        Auth{
            timelock_id : 0x2::object::id<Timelock>(arg0),
            kind        : 0,
            cap_id      : 0x2::object::id<OwnerCap>(arg1),
        }
    }

    public fun owner_cap_id(arg0: &Timelock) : 0x2::object::ID {
        arg0.owner_cap_id
    }

    public fun proposal<T0: copy + drop + store>(arg0: &Timelock, arg1: u64) : (T0, u64, u64) {
        assert!(0x2::bag::contains_with_type<u64, Proposal<T0>>(&arg0.proposals, arg1), 961000000000000004);
        let v0 = 0x2::bag::borrow<u64, Proposal<T0>>(&arg0.proposals, arg1);
        (v0.action, v0.queued_at_ms, v0.eta_ms)
    }

    public fun prune_expired<T0: copy + drop + store>(arg0: &mut Timelock, arg1: u64, arg2: &0x2::clock::Clock) {
        assert_version(arg0);
        assert!(0x2::bag::contains_with_type<u64, Proposal<T0>>(&arg0.proposals, arg1), 961000000000000004);
        assert!(0x2::clock::timestamp_ms(arg2) > 0x2::bag::borrow<u64, Proposal<T0>>(&arg0.proposals, arg1).eta_ms + 1209600000, 961000000000000017);
        let Proposal {
            action       : v0,
            queued_at_ms : _,
            eta_ms       : _,
        } = 0x2::bag::remove<u64, Proposal<T0>>(&mut arg0.proposals, arg1);
        let v3 = ProposalPruned<T0>{
            timelock_id : 0x2::object::id<Timelock>(arg0),
            proposal_id : arg1,
            action      : v0,
        };
        0x2::event::emit<ProposalPruned<T0>>(v3);
    }

    public fun prune_expired_replacement(arg0: &mut Timelock, arg1: u64, arg2: &0x2::clock::Clock) {
        assert_version(arg0);
        assert!(0x2::table::contains<u64, Replacement>(&arg0.replacements, arg1), 961000000000000004);
        assert!(0x2::clock::timestamp_ms(arg2) > expires_at_ms(0x2::table::borrow<u64, Replacement>(&arg0.replacements, arg1)), 961000000000000017);
        let Replacement {
            action       : v0,
            approvals    : _,
            queued_at_ms : _,
            eta_ms       : _,
        } = 0x2::table::remove<u64, Replacement>(&mut arg0.replacements, arg1);
        let v4 = ProposalPruned<ReplaceCap>{
            timelock_id : 0x2::object::id<Timelock>(arg0),
            proposal_id : arg1,
            action      : v0,
        };
        0x2::event::emit<ProposalPruned<ReplaceCap>>(v4);
    }

    fun queue<T0: copy + drop + store>(arg0: &mut Timelock, arg1: T0, arg2: &0x2::clock::Clock) : u64 {
        let (v0, v1) = new_proposal<T0>(arg0, arg1, arg2);
        0x2::bag::add<u64, Proposal<T0>>(&mut arg0.proposals, v0, v1);
        v0
    }

    public fun queue_add_role(arg0: &mut Timelock, arg1: &mut OwnerCap, arg2: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg3: address, arg4: u8, arg5: &0x2::clock::Clock) : u64 {
        assert_owner(arg0, arg1);
        assert!(arg0.has_admin_cap, 961000000000000012);
        assert_member(arg0, arg3);
        assert!(arg4 <= max_role(), 961000000000000014);
        let v0 = AddRole{
            member      : arg3,
            role        : arg4,
            from_roles  : roles_of(arg2, arg3),
            revocations : revocations_of(arg0, arg3),
        };
        queue<AddRole>(arg0, v0, arg5)
    }

    public fun queue_authorize_upgrade(arg0: &mut Timelock, arg1: &mut OwnerCap, arg2: 0x2::object::ID, arg3: u8, arg4: vector<u8>, arg5: &0x2::clock::Clock) : u64 {
        assert_owner(arg0, arg1);
        assert!(0x1::vector::length<u8>(&arg4) == 32, 961000000000000009);
        assert!(is_policy(arg3), 961000000000000010);
        let v0 = upgrade_cap(arg0, arg2);
        assert!(arg3 >= 0x2::package::upgrade_policy(v0), 961000000000000010);
        let v1 = AuthorizeUpgrade{
            cap_id       : arg2,
            from_version : 0x2::package::version(v0),
            policy       : arg3,
            digest       : arg4,
        };
        queue<AuthorizeUpgrade>(arg0, v1, arg5)
    }

    public fun queue_emergent_withdraw<T0>(arg0: &mut Timelock, arg1: &mut OwnerCap, arg2: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder::RewarderGlobalVault, arg3: u64, arg4: address, arg5: &0x2::clock::Clock) : u64 {
        assert_owner(arg0, arg1);
        assert!(arg0.has_admin_cap, 961000000000000012);
        assert!(arg3 > 0, 961000000000000013);
        assert_recipient(arg0, arg4);
        assert!(0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder::get_available_balance<T0>(arg2) >> 64 > 0, 961000000000000034);
        let v0 = EmergentWithdraw{
            reward_type : 0x1::type_name::with_defining_ids<T0>(),
            amount      : arg3,
            recipient   : arg4,
        };
        queue<EmergentWithdraw>(arg0, v0, arg5)
    }

    public fun queue_make_immutable(arg0: &mut Timelock, arg1: &mut OwnerCap, arg2: 0x2::object::ID, arg3: &0x2::clock::Clock) : u64 {
        assert_owner(arg0, arg1);
        assert_upgrade_cap_held(arg0, arg2);
        assert!(arg2 != arg0.self_upgrade_cap_id, 961000000000000024);
        let v0 = MakeImmutable{cap_id: arg2};
        queue<MakeImmutable>(arg0, v0, arg3)
    }

    public fun queue_release_admin_cap(arg0: &mut Timelock, arg1: &mut OwnerCap, arg2: address, arg3: &0x2::clock::Clock) : u64 {
        assert_owner(arg0, arg1);
        assert!(arg0.has_admin_cap, 961000000000000012);
        assert_recipient(arg0, arg2);
        let v0 = ReleaseAdminCap{recipient: arg2};
        queue<ReleaseAdminCap>(arg0, v0, arg3)
    }

    public fun queue_release_upgrade_cap(arg0: &mut Timelock, arg1: &mut OwnerCap, arg2: 0x2::object::ID, arg3: address, arg4: &0x2::clock::Clock) : u64 {
        assert_owner(arg0, arg1);
        assert_upgrade_cap_held(arg0, arg2);
        assert!(arg2 != arg0.self_upgrade_cap_id, 961000000000000024);
        assert_recipient(arg0, arg3);
        let v0 = ReleaseUpgradeCap{
            cap_id    : arg2,
            recipient : arg3,
        };
        queue<ReleaseUpgradeCap>(arg0, v0, arg4)
    }

    public fun queue_replace_cap(arg0: &mut Timelock, arg1: &Auth, arg2: u8, arg3: address, arg4: &0x2::clock::Clock) : u64 {
        assert_auth(arg0, arg1);
        assert!(arg2 <= 2, 961000000000000020);
        assert_recipient(arg0, arg3);
        let v0 = ReplaceCap{
            kind          : arg2,
            recipient     : arg3,
            queued_by     : arg1.kind,
            queued_by_cap : arg1.cap_id,
            nonce         : *0x1::vector::borrow<u64>(&arg0.replacement_nonces, (arg2 as u64)),
        };
        let v1 = 0x2::clock::timestamp_ms(arg4);
        let v2 = arg0.next_proposal_id;
        arg0.next_proposal_id = v2 + 1;
        let v3 = ProposalQueued<ReplaceCap>{
            timelock_id   : 0x2::object::id<Timelock>(arg0),
            proposal_id   : v2,
            action        : v0,
            eta_ms        : 0,
            expires_at_ms : v1 + 1209600000,
        };
        0x2::event::emit<ProposalQueued<ReplaceCap>>(v3);
        let v4 = 0x2::vec_map::empty<u8, 0x2::object::ID>();
        0x2::vec_map::insert<u8, 0x2::object::ID>(&mut v4, arg1.kind, arg1.cap_id);
        let v5 = Replacement{
            action       : v0,
            approvals    : v4,
            queued_at_ms : v1,
            eta_ms       : 0,
        };
        0x2::table::add<u64, Replacement>(&mut arg0.replacements, v2, v5);
        v2
    }

    public fun queue_restrict_upgrade_policy(arg0: &mut Timelock, arg1: &mut OwnerCap, arg2: 0x2::object::ID, arg3: u8, arg4: &0x2::clock::Clock) : u64 {
        assert_owner(arg0, arg1);
        assert!(arg3 == 0x2::package::additive_policy() || arg3 == 0x2::package::dep_only_policy(), 961000000000000010);
        assert!(arg3 > 0x2::package::upgrade_policy(upgrade_cap(arg0, arg2)), 961000000000000010);
        assert!(arg2 != arg0.self_upgrade_cap_id, 961000000000000024);
        let v0 = RestrictUpgradePolicy{
            cap_id : arg2,
            policy : arg3,
        };
        queue<RestrictUpgradePolicy>(arg0, v0, arg4)
    }

    public fun queue_set_delay(arg0: &mut Timelock, arg1: &mut OwnerCap, arg2: u64, arg3: &0x2::clock::Clock) : u64 {
        assert_owner(arg0, arg1);
        assert!(arg2 >= 172800000 && arg2 <= 2592000000, 961000000000000007);
        let v0 = SetDelay{delay_ms: arg2};
        queue<SetDelay>(arg0, v0, arg3)
    }

    public fun queue_set_roles(arg0: &mut Timelock, arg1: &mut OwnerCap, arg2: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg3: address, arg4: u128, arg5: &0x2::clock::Clock) : u64 {
        assert_owner(arg0, arg1);
        assert!(arg0.has_admin_cap, 961000000000000012);
        assert_member(arg0, arg3);
        assert!(arg4 >> max_role() + 1 == 0, 961000000000000014);
        let v0 = SetRoles{
            member      : arg3,
            roles       : arg4,
            from_roles  : roles_of(arg2, arg3),
            revocations : revocations_of(arg0, arg3),
        };
        queue<SetRoles>(arg0, v0, arg5)
    }

    public fun queue_update_package_version(arg0: &mut Timelock, arg1: &mut OwnerCap, arg2: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg3: u64, arg4: &0x2::clock::Clock) : u64 {
        assert_owner(arg0, arg1);
        assert!(arg0.has_admin_cap, 961000000000000012);
        assert!(arg3 == 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::get_package_version(arg2) + 1, 961000000000000031);
        let v0 = UpdatePackageVersion{new_version: arg3};
        queue<UpdatePackageVersion>(arg0, v0, arg4)
    }

    public fun recovery_auth(arg0: &Timelock, arg1: &mut RecoveryCap) : Auth {
        assert_recovery(arg0, arg1);
        Auth{
            timelock_id : 0x2::object::id<Timelock>(arg0),
            kind        : 2,
            cap_id      : 0x2::object::id<RecoveryCap>(arg1),
        }
    }

    public fun recovery_cap_id(arg0: &Timelock) : 0x2::object::ID {
        arg0.recovery_cap_id
    }

    public fun release_admin_cap_recipient(arg0: &ReleaseAdminCap) : address {
        arg0.recipient
    }

    public fun release_upgrade_cap_fields(arg0: &ReleaseUpgradeCap) : (0x2::object::ID, address) {
        (arg0.cap_id, arg0.recipient)
    }

    fun remove_upgrade_cap(arg0: &mut Timelock, arg1: 0x2::object::ID) : 0x2::package::UpgradeCap {
        assert_upgrade_cap_held(arg0, arg1);
        let (_, v1) = 0x1::vector::index_of<0x2::object::ID>(&arg0.upgrade_cap_ids, &arg1);
        0x1::vector::remove<0x2::object::ID>(&mut arg0.upgrade_cap_ids, v1);
        let v2 = UpgradeCapKey{pos0: arg1};
        0x2::dynamic_object_field::remove<UpgradeCapKey, 0x2::package::UpgradeCap>(&mut arg0.id, v2)
    }

    public fun renounce_role(arg0: &mut Timelock, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg2: u8, arg3: &0x2::tx_context::TxContext) {
        assert_version(arg0);
        let v0 = 0x2::tx_context::sender(arg3);
        assert!(0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::acl::has_role(0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::acl(arg1), v0, arg2), 961000000000000026);
        assert_keeps_emergency_role(arg1, v0, arg2);
        note_revocation(arg0, v0);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::remove_role(admin_cap(arg0), arg1, v0, arg2);
    }

    public fun replace_cap_kind(arg0: &ReplaceCap) : u8 {
        arg0.kind
    }

    public fun replace_cap_queued_by(arg0: &ReplaceCap) : u8 {
        arg0.queued_by
    }

    public fun replace_cap_queued_by_cap(arg0: &ReplaceCap) : 0x2::object::ID {
        arg0.queued_by_cap
    }

    public fun replace_cap_recipient(arg0: &ReplaceCap) : address {
        arg0.recipient
    }

    public fun replacement(arg0: &Timelock, arg1: u64) : (ReplaceCap, vector<u8>, u64, u64) {
        assert!(0x2::table::contains<u64, Replacement>(&arg0.replacements, arg1), 961000000000000004);
        let v0 = 0x2::table::borrow<u64, Replacement>(&arg0.replacements, arg1);
        (v0.action, 0x2::vec_map::keys<u8, 0x2::object::ID>(&v0.approvals), v0.queued_at_ms, v0.eta_ms)
    }

    public fun restrict_upgrade_policy_fields(arg0: &RestrictUpgradePolicy) : (0x2::object::ID, u8) {
        (arg0.cap_id, arg0.policy)
    }

    fun revocations_of(arg0: &Timelock, arg1: address) : u64 {
        if (0x2::table::contains<address, u64>(&arg0.revocations, arg1)) {
            *0x2::table::borrow<address, u64>(&arg0.revocations, arg1)
        } else {
            0
        }
    }

    fun role_holders(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: u8) : u64 {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::acl::role_holder_count(0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::acl(arg0), arg1)
    }

    fun roles_of(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: address) : u128 {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::acl::get_permission(0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::acl(arg0), arg1)
    }

    public fun self_upgrade_cap_id(arg0: &Timelock) : 0x2::object::ID {
        arg0.self_upgrade_cap_id
    }

    public fun set_delay_ms(arg0: &SetDelay) : u64 {
        arg0.delay_ms
    }

    public fun set_roles_fields(arg0: &SetRoles) : (address, u128, u128) {
        (arg0.member, arg0.roles, arg0.from_roles)
    }

    public fun set_roles_revocations(arg0: &SetRoles) : u64 {
        arg0.revocations
    }

    fun take<T0: copy + drop + store>(arg0: &mut Timelock, arg1: u64, arg2: &0x2::clock::Clock) : T0 {
        assert!(0x2::bag::contains_with_type<u64, Proposal<T0>>(&arg0.proposals, arg1), 961000000000000004);
        let Proposal {
            action       : v0,
            queued_at_ms : _,
            eta_ms       : v2,
        } = 0x2::bag::remove<u64, Proposal<T0>>(&mut arg0.proposals, arg1);
        assert_ready(v2, arg2);
        let v3 = ProposalExecuted<T0>{
            timelock_id : 0x2::object::id<Timelock>(arg0),
            proposal_id : arg1,
            action      : v0,
        };
        0x2::event::emit<ProposalExecuted<T0>>(v3);
        v0
    }

    public fun update_package_version_new_version(arg0: &UpdatePackageVersion) : u64 {
        arg0.new_version
    }

    fun upgrade_cap(arg0: &Timelock, arg1: 0x2::object::ID) : &0x2::package::UpgradeCap {
        assert_upgrade_cap_held(arg0, arg1);
        let v0 = UpgradeCapKey{pos0: arg1};
        0x2::dynamic_object_field::borrow<UpgradeCapKey, 0x2::package::UpgradeCap>(&arg0.id, v0)
    }

    public fun upgrade_cap_ids(arg0: &Timelock) : vector<0x2::object::ID> {
        arg0.upgrade_cap_ids
    }

    public fun upgrade_cap_info(arg0: &Timelock, arg1: 0x2::object::ID) : (0x2::object::ID, u64, u8) {
        let v0 = upgrade_cap(arg0, arg1);
        (0x2::package::upgrade_package(v0), 0x2::package::version(v0), 0x2::package::upgrade_policy(v0))
    }

    fun upgrade_cap_mut(arg0: &mut Timelock, arg1: 0x2::object::ID) : &mut 0x2::package::UpgradeCap {
        assert_upgrade_cap_held(arg0, arg1);
        let v0 = UpgradeCapKey{pos0: arg1};
        0x2::dynamic_object_field::borrow_mut<UpgradeCapKey, 0x2::package::UpgradeCap>(&mut arg0.id, v0)
    }

    // decompiled from Move bytecode v7
}

