module 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry {
    struct ReefRegistry has key {
        id: 0x2::object::UID,
        version: 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::gate::Min,
        moderators: 0x2::vec_set::VecSet<address>,
        extension_witnesses: 0x2::vec_set::VecSet<0x1::type_name::TypeName>,
        charger_witnesses: 0x2::vec_map::VecMap<0x1::type_name::TypeName, u64>,
        onramp_witnesses: 0x2::vec_set::VecSet<0x1::type_name::TypeName>,
        action_auth_witnesses: 0x2::vec_map::VecMap<0x1::type_name::TypeName, u64>,
        attestation_witnesses: 0x2::vec_set::VecSet<0x1::type_name::TypeName>,
    }

    struct AdminCap has store, key {
        id: 0x2::object::UID,
    }

    struct WitnessApproved has copy, drop {
        list: u8,
        witness: 0x1::type_name::TypeName,
        mask: u64,
    }

    struct WitnessRevoked has copy, drop {
        list: u8,
        witness: 0x1::type_name::TypeName,
    }

    struct ModeratorAdded has copy, drop {
        moderator: address,
    }

    struct ModeratorRemoved has copy, drop {
        moderator: address,
    }

    fun new(arg0: &mut 0x2::tx_context::TxContext) : ReefRegistry {
        ReefRegistry{
            id                    : 0x2::object::new(arg0),
            version               : 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::gate::new(),
            moderators            : 0x2::vec_set::singleton<address>(0x2::tx_context::sender(arg0)),
            extension_witnesses   : 0x2::vec_set::empty<0x1::type_name::TypeName>(),
            charger_witnesses     : 0x2::vec_map::empty<0x1::type_name::TypeName, u64>(),
            onramp_witnesses      : 0x2::vec_set::empty<0x1::type_name::TypeName>(),
            action_auth_witnesses : 0x2::vec_map::empty<0x1::type_name::TypeName, u64>(),
            attestation_witnesses : 0x2::vec_set::empty<0x1::type_name::TypeName>(),
        }
    }

    public fun action_auth_tags<T0: drop>(arg0: &ReefRegistry) : u64 {
        mask_of(&arg0.action_auth_witnesses, 0x1::type_name::with_defining_ids<T0>())
    }

    public fun add_moderator(arg0: &AdminCap, arg1: &mut ReefRegistry, arg2: address) {
        assert_current(arg1);
        if (!0x2::vec_set::contains<address>(&arg1.moderators, &arg2)) {
            0x2::vec_set::insert<address>(&mut arg1.moderators, arg2);
            let v0 = ModeratorAdded{moderator: arg2};
            0x2::event::emit<ModeratorAdded>(v0);
        };
    }

    public fun approve_action_auth<T0: drop>(arg0: &AdminCap, arg1: &mut ReefRegistry, arg2: u64) {
        assert_current(arg1);
        assert!(arg2 != 0 && arg2 & 65535 == 0, 3);
        let v0 = &mut arg1.action_auth_witnesses;
        approve_in_map(v0, 4, 0x1::type_name::with_defining_ids<T0>(), arg2);
    }

    public fun approve_attestation<T0: drop>(arg0: &AdminCap, arg1: &mut ReefRegistry) {
        assert_current(arg1);
        let v0 = &mut arg1.attestation_witnesses;
        approve_in_set(v0, 5, 0x1::type_name::with_defining_ids<T0>());
    }

    public fun approve_charger<T0: drop>(arg0: &AdminCap, arg1: &mut ReefRegistry, arg2: u64) {
        assert_current(arg1);
        assert!(arg2 != 0, 3);
        let v0 = &mut arg1.charger_witnesses;
        approve_in_map(v0, 2, 0x1::type_name::with_defining_ids<T0>(), arg2);
    }

    public fun approve_extension<T0: drop>(arg0: &AdminCap, arg1: &mut ReefRegistry) {
        assert_current(arg1);
        let v0 = &mut arg1.extension_witnesses;
        approve_in_set(v0, 1, 0x1::type_name::with_defining_ids<T0>());
    }

    fun approve_in_map(arg0: &mut 0x2::vec_map::VecMap<0x1::type_name::TypeName, u64>, arg1: u8, arg2: 0x1::type_name::TypeName, arg3: u64) {
        assert!(!0x2::vec_map::contains<0x1::type_name::TypeName, u64>(arg0, &arg2), 1);
        0x2::vec_map::insert<0x1::type_name::TypeName, u64>(arg0, arg2, arg3);
        let v0 = WitnessApproved{
            list    : arg1,
            witness : arg2,
            mask    : arg3,
        };
        0x2::event::emit<WitnessApproved>(v0);
    }

    fun approve_in_set(arg0: &mut 0x2::vec_set::VecSet<0x1::type_name::TypeName>, arg1: u8, arg2: 0x1::type_name::TypeName) {
        assert!(!0x2::vec_set::contains<0x1::type_name::TypeName>(arg0, &arg2), 1);
        0x2::vec_set::insert<0x1::type_name::TypeName>(arg0, arg2);
        let v0 = WitnessApproved{
            list    : arg1,
            witness : arg2,
            mask    : 0,
        };
        0x2::event::emit<WitnessApproved>(v0);
    }

    public fun approve_onramp<T0: drop>(arg0: &AdminCap, arg1: &mut ReefRegistry) {
        assert_current(arg1);
        let v0 = &mut arg1.onramp_witnesses;
        approve_in_set(v0, 3, 0x1::type_name::with_defining_ids<T0>());
    }

    public fun assert_action_auth<T0: drop>(arg0: &ReefRegistry, arg1: u8) {
        assert!(arg1 < 64, 4);
        assert!(is_action_auth<T0>(arg0, arg1), 2);
    }

    public fun assert_attestation<T0: drop>(arg0: &ReefRegistry) {
        assert!(is_attestation<T0>(arg0), 2);
    }

    public fun assert_charger<T0: drop>(arg0: &ReefRegistry, arg1: u8) {
        assert!(arg1 < 64, 4);
        assert!(is_charger<T0>(arg0, arg1), 2);
    }

    public(friend) fun assert_current(arg0: &ReefRegistry) {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::gate::check(&arg0.version);
    }

    public fun assert_earnings_payer<T0: drop>(arg0: &ReefRegistry) {
        assert!(is_earnings_payer<T0>(arg0), 2);
    }

    public fun assert_extension<T0: drop>(arg0: &ReefRegistry) {
        assert!(is_extension<T0>(arg0), 2);
    }

    public fun assert_onramp<T0: drop>(arg0: &ReefRegistry) {
        assert!(is_onramp<T0>(arg0), 2);
    }

    public fun charger_kinds<T0: drop>(arg0: &ReefRegistry) : u64 {
        mask_of(&arg0.charger_witnesses, 0x1::type_name::with_defining_ids<T0>())
    }

    fun in_mask(arg0: &0x2::vec_map::VecMap<0x1::type_name::TypeName, u64>, arg1: 0x1::type_name::TypeName, arg2: u8) : bool {
        if (arg2 < 64) {
            if (0x2::vec_map::contains<0x1::type_name::TypeName, u64>(arg0, &arg1)) {
                *0x2::vec_map::get<0x1::type_name::TypeName, u64>(arg0, &arg1) >> arg2 & 1 == 1
            } else {
                false
            }
        } else {
            false
        }
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = new(arg0);
        0x2::transfer::share_object<ReefRegistry>(v0);
        let v1 = AdminCap{id: 0x2::object::new(arg0)};
        0x2::transfer::transfer<AdminCap>(v1, 0x2::tx_context::sender(arg0));
    }

    public fun is_action_auth<T0: drop>(arg0: &ReefRegistry, arg1: u8) : bool {
        in_mask(&arg0.action_auth_witnesses, 0x1::type_name::with_defining_ids<T0>(), arg1)
    }

    public fun is_attestation<T0: drop>(arg0: &ReefRegistry) : bool {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        0x2::vec_set::contains<0x1::type_name::TypeName>(&arg0.attestation_witnesses, &v0)
    }

    public fun is_charger<T0: drop>(arg0: &ReefRegistry, arg1: u8) : bool {
        in_mask(&arg0.charger_witnesses, 0x1::type_name::with_defining_ids<T0>(), arg1)
    }

    public fun is_earnings_payer<T0: drop>(arg0: &ReefRegistry) : bool {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        0x2::vec_map::contains<0x1::type_name::TypeName, u64>(&arg0.charger_witnesses, &v0) || 0x2::vec_set::contains<0x1::type_name::TypeName>(&arg0.extension_witnesses, &v0)
    }

    public fun is_extension<T0: drop>(arg0: &ReefRegistry) : bool {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        0x2::vec_set::contains<0x1::type_name::TypeName>(&arg0.extension_witnesses, &v0)
    }

    public fun is_marked<T0: copy + drop + store>(arg0: &ReefRegistry, arg1: T0) : bool {
        0x2::dynamic_field::exists<T0>(&arg0.id, arg1)
    }

    public fun is_moderator(arg0: &ReefRegistry, arg1: address) : bool {
        0x2::vec_set::contains<address>(&arg0.moderators, &arg1)
    }

    public fun is_onramp<T0: drop>(arg0: &ReefRegistry) : bool {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        0x2::vec_set::contains<0x1::type_name::TypeName>(&arg0.onramp_witnesses, &v0)
    }

    public fun list_action_auth() : u8 {
        4
    }

    public fun list_attestation() : u8 {
        5
    }

    public fun list_charger() : u8 {
        2
    }

    public fun list_extension() : u8 {
        1
    }

    public fun list_onramp() : u8 {
        3
    }

    public(friend) fun mark<T0: copy + drop + store>(arg0: &mut ReefRegistry, arg1: T0) : bool {
        if (0x2::dynamic_field::exists<T0>(&arg0.id, arg1)) {
            return false
        };
        0x2::dynamic_field::add<T0, bool>(&mut arg0.id, arg1, true);
        true
    }

    public fun mark_for<T0: drop, T1: copy + drop + store>(arg0: T0, arg1: &mut ReefRegistry, arg2: T1) : bool {
        assert_current(arg1);
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        let v1 = if (0x2::vec_set::contains<0x1::type_name::TypeName>(&arg1.extension_witnesses, &v0)) {
            true
        } else if (0x2::vec_map::contains<0x1::type_name::TypeName, u64>(&arg1.charger_witnesses, &v0)) {
            true
        } else if (0x2::vec_set::contains<0x1::type_name::TypeName>(&arg1.onramp_witnesses, &v0)) {
            true
        } else if (0x2::vec_map::contains<0x1::type_name::TypeName, u64>(&arg1.action_auth_witnesses, &v0)) {
            true
        } else {
            0x2::vec_set::contains<0x1::type_name::TypeName>(&arg1.attestation_witnesses, &v0)
        };
        assert!(v1, 2);
        mark<T1>(arg1, arg2)
    }

    fun mask_of(arg0: &0x2::vec_map::VecMap<0x1::type_name::TypeName, u64>, arg1: 0x1::type_name::TypeName) : u64 {
        if (0x2::vec_map::contains<0x1::type_name::TypeName, u64>(arg0, &arg1)) {
            *0x2::vec_map::get<0x1::type_name::TypeName, u64>(arg0, &arg1)
        } else {
            0
        }
    }

    public fun min_version(arg0: &ReefRegistry) : u64 {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::gate::value(&arg0.version)
    }

    public fun remove_moderator(arg0: &AdminCap, arg1: &mut ReefRegistry, arg2: address) {
        assert_current(arg1);
        if (0x2::vec_set::contains<address>(&arg1.moderators, &arg2)) {
            0x2::vec_set::remove<address>(&mut arg1.moderators, &arg2);
            let v0 = ModeratorRemoved{moderator: arg2};
            0x2::event::emit_authenticated<ModeratorRemoved>(v0);
        };
    }

    public fun revoke_action_auth<T0: drop>(arg0: &AdminCap, arg1: &mut ReefRegistry) {
        assert_current(arg1);
        let v0 = &mut arg1.action_auth_witnesses;
        revoke_in_map(v0, 4, 0x1::type_name::with_defining_ids<T0>());
    }

    public fun revoke_attestation<T0: drop>(arg0: &AdminCap, arg1: &mut ReefRegistry) {
        assert_current(arg1);
        let v0 = &mut arg1.attestation_witnesses;
        revoke_in_set(v0, 5, 0x1::type_name::with_defining_ids<T0>());
    }

    public fun revoke_charger<T0: drop>(arg0: &AdminCap, arg1: &mut ReefRegistry) {
        assert_current(arg1);
        let v0 = &mut arg1.charger_witnesses;
        revoke_in_map(v0, 2, 0x1::type_name::with_defining_ids<T0>());
    }

    public fun revoke_extension<T0: drop>(arg0: &AdminCap, arg1: &mut ReefRegistry) {
        assert_current(arg1);
        let v0 = &mut arg1.extension_witnesses;
        revoke_in_set(v0, 1, 0x1::type_name::with_defining_ids<T0>());
    }

    fun revoke_in_map(arg0: &mut 0x2::vec_map::VecMap<0x1::type_name::TypeName, u64>, arg1: u8, arg2: 0x1::type_name::TypeName) {
        assert!(0x2::vec_map::contains<0x1::type_name::TypeName, u64>(arg0, &arg2), 2);
        let (_, _) = 0x2::vec_map::remove<0x1::type_name::TypeName, u64>(arg0, &arg2);
        let v2 = WitnessRevoked{
            list    : arg1,
            witness : arg2,
        };
        0x2::event::emit_authenticated<WitnessRevoked>(v2);
    }

    fun revoke_in_set(arg0: &mut 0x2::vec_set::VecSet<0x1::type_name::TypeName>, arg1: u8, arg2: 0x1::type_name::TypeName) {
        assert!(0x2::vec_set::contains<0x1::type_name::TypeName>(arg0, &arg2), 2);
        0x2::vec_set::remove<0x1::type_name::TypeName>(arg0, &arg2);
        let v0 = WitnessRevoked{
            list    : arg1,
            witness : arg2,
        };
        0x2::event::emit_authenticated<WitnessRevoked>(v0);
    }

    public fun revoke_onramp<T0: drop>(arg0: &AdminCap, arg1: &mut ReefRegistry) {
        assert_current(arg1);
        let v0 = &mut arg1.onramp_witnesses;
        revoke_in_set(v0, 3, 0x1::type_name::with_defining_ids<T0>());
    }

    public fun set_min_version(arg0: &AdminCap, arg1: &mut ReefRegistry, arg2: u64) {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::gate::raise(0x2::object::id<ReefRegistry>(arg1), &mut arg1.version, arg2);
    }

    public fun uid(arg0: &ReefRegistry) : &0x2::object::UID {
        &arg0.id
    }

    // decompiled from Move bytecode v7
}

