module 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config {
    struct AdminCap has store, key {
        id: 0x2::object::UID,
    }

    struct FeeTier has copy, drop, store {
        tick_spacing: u32,
        fee_rate: u64,
    }

    struct GlobalConfig has store, key {
        id: 0x2::object::UID,
        protocol_fee_rate: u64,
        fee_tiers: 0x2::vec_map::VecMap<u32, FeeTier>,
        acl: 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::acl::ACL,
        package_version: u64,
        is_emergency_paused: bool,
    }

    struct InitConfigEvent has copy, drop {
        admin_cap_id: 0x2::object::ID,
        global_config_id: 0x2::object::ID,
    }

    struct UpdateFeeRateEvent has copy, drop {
        old_fee_rate: u64,
        new_fee_rate: u64,
    }

    struct AddFeeTierEvent has copy, drop {
        tick_spacing: u32,
        fee_rate: u64,
    }

    struct UpdateFeeTierEvent has copy, drop {
        tick_spacing: u32,
        old_fee_rate: u64,
        new_fee_rate: u64,
    }

    struct DeleteFeeTierEvent has copy, drop {
        tick_spacing: u32,
        fee_rate: u64,
    }

    struct SetRolesEvent has copy, drop {
        member: address,
        roles: u128,
    }

    struct AddRoleEvent has copy, drop {
        member: address,
        role: u8,
    }

    struct RemoveRoleEvent has copy, drop {
        member: address,
        role: u8,
    }

    struct RemoveMemberEvent has copy, drop {
        member: address,
    }

    struct EmergencyPauseEvent has copy, drop {
        paused: bool,
        sender: address,
    }

    struct SetPackageVersion has copy, drop {
        new_version: u64,
        old_version: u64,
    }

    public fun acl(arg0: &GlobalConfig) : &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::acl::ACL {
        &arg0.acl
    }

    public fun add_role(arg0: &mut AdminCap, arg1: &mut GlobalConfig, arg2: address, arg3: u8) {
        assert_package_version(arg1);
        if (0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::acl::add_role(&mut arg1.acl, arg2, arg3)) {
            let v0 = AddRoleEvent{
                member : arg2,
                role   : arg3,
            };
            0x2::event::emit<AddRoleEvent>(v0);
        };
    }

    public fun get_members(arg0: &GlobalConfig) : vector<0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::acl::Member> {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::acl::get_members(&arg0.acl)
    }

    public fun remove_member(arg0: &mut AdminCap, arg1: &mut GlobalConfig, arg2: address) {
        assert_package_version(arg1);
        if (0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::acl::remove_member(&mut arg1.acl, arg2)) {
            let v0 = RemoveMemberEvent{member: arg2};
            0x2::event::emit<RemoveMemberEvent>(v0);
        };
    }

    public fun remove_role(arg0: &mut AdminCap, arg1: &mut GlobalConfig, arg2: address, arg3: u8) {
        assert_package_version(arg1);
        if (0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::acl::remove_role(&mut arg1.acl, arg2, arg3)) {
            let v0 = RemoveRoleEvent{
                member : arg2,
                role   : arg3,
            };
            0x2::event::emit<RemoveRoleEvent>(v0);
        };
    }

    public fun set_roles(arg0: &mut AdminCap, arg1: &mut GlobalConfig, arg2: address, arg3: u128) {
        assert_package_version(arg1);
        if (0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::acl::set_roles(&mut arg1.acl, arg2, arg3)) {
            let v0 = SetRolesEvent{
                member : arg2,
                roles  : arg3,
            };
            0x2::event::emit<SetRolesEvent>(v0);
        };
    }

    public fun add_fee_tier(arg0: &mut GlobalConfig, arg1: u32, arg2: u64, arg3: &0x2::tx_context::TxContext) {
        assert!(arg2 <= max_fee_rate(), 987203974578045976);
        assert!(arg1 > 0 && arg1 <= max_tick_spacing(), 923050688745073434);
        assert!(!0x2::vec_map::contains<u32, FeeTier>(&arg0.fee_tiers, &arg1), 953206230673247475);
        checked_package_version(arg0);
        check_fee_tier_manager_role(arg0, 0x2::tx_context::sender(arg3));
        let v0 = FeeTier{
            tick_spacing : arg1,
            fee_rate     : arg2,
        };
        0x2::vec_map::insert<u32, FeeTier>(&mut arg0.fee_tiers, arg1, v0);
        let v1 = AddFeeTierEvent{
            tick_spacing : arg1,
            fee_rate     : arg2,
        };
        0x2::event::emit<AddFeeTierEvent>(v1);
    }

    public fun assert_package_version(arg0: &GlobalConfig) {
        assert!(arg0.package_version == 1, 912364792347312361);
    }

    public fun check_fee_rate_manager_role(arg0: &GlobalConfig, arg1: address) {
        assert!(0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::acl::has_role(&arg0.acl, arg1, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::acl::fee_rate_manager_role()), 923050688745073439);
    }

    public fun check_fee_tier_manager_role(arg0: &GlobalConfig, arg1: address) {
        assert!(0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::acl::has_role(&arg0.acl, arg1, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::acl::fee_tier_manager_role()), 921036925074205342);
    }

    public fun check_partner_manager_role(arg0: &GlobalConfig, arg1: address) {
        assert!(0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::acl::has_role(&arg0.acl, arg1, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::acl::partner_manager_role()), 939702934704358347);
    }

    public fun check_pool_manager_role(arg0: &GlobalConfig, arg1: address) {
        assert!(0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::acl::has_role(&arg0.acl, arg1, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::acl::pool_manager_role()), 929043972457242436);
    }

    public fun check_protocol_fee_claim_role(arg0: &GlobalConfig, arg1: address) {
        assert!(0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::acl::has_role(&arg0.acl, arg1, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::acl::protocol_fee_claim_role()), 930479450747042745);
    }

    public fun check_rewarder_manager_role(arg0: &GlobalConfig, arg1: address) {
        assert!(0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::acl::has_role(&arg0.acl, arg1, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::acl::rewarder_manager_role()), 921903470324972437);
    }

    public fun checked_package_version(arg0: &GlobalConfig) {
        assert!(arg0.package_version == 1, 912364792347312361);
        assert!(!arg0.is_emergency_paused, 923050688745073435);
    }

    public fun delete_fee_tier(arg0: &mut GlobalConfig, arg1: u32, arg2: &0x2::tx_context::TxContext) {
        assert!(0x2::vec_map::contains<u32, FeeTier>(&arg0.fee_tiers, &arg1), 957948657035926734);
        checked_package_version(arg0);
        check_fee_tier_manager_role(arg0, 0x2::tx_context::sender(arg2));
        let (_, v1) = 0x2::vec_map::remove<u32, FeeTier>(&mut arg0.fee_tiers, &arg1);
        let v2 = v1;
        let v3 = DeleteFeeTierEvent{
            tick_spacing : arg1,
            fee_rate     : v2.fee_rate,
        };
        0x2::event::emit<DeleteFeeTierEvent>(v3);
    }

    public fun emergency_pause(arg0: &mut GlobalConfig, arg1: &0x2::tx_context::TxContext) {
        assert_package_version(arg0);
        let v0 = 0x2::tx_context::sender(arg1);
        assert!(0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::acl::has_role(&arg0.acl, v0, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::acl::emergency_pause_role()), 923050688745073436);
        assert!(!arg0.is_emergency_paused, 923050688745073438);
        arg0.is_emergency_paused = true;
        let v1 = EmergencyPauseEvent{
            paused : true,
            sender : v0,
        };
        0x2::event::emit<EmergencyPauseEvent>(v1);
    }

    public fun emergency_unpause(arg0: &mut GlobalConfig, arg1: &0x2::tx_context::TxContext) {
        assert_package_version(arg0);
        let v0 = 0x2::tx_context::sender(arg1);
        assert!(0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::acl::has_role(&arg0.acl, v0, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::acl::emergency_unpause_role()), 923050688745073437);
        assert!(arg0.is_emergency_paused, 923050688745073438);
        arg0.is_emergency_paused = false;
        let v1 = EmergencyPauseEvent{
            paused : false,
            sender : v0,
        };
        0x2::event::emit<EmergencyPauseEvent>(v1);
    }

    public fun fee_rate(arg0: &FeeTier) : u64 {
        arg0.fee_rate
    }

    public fun fee_rate_denom() : u64 {
        1000000
    }

    public fun fee_tiers(arg0: &GlobalConfig) : &0x2::vec_map::VecMap<u32, FeeTier> {
        &arg0.fee_tiers
    }

    public fun get_fee_rate(arg0: u32, arg1: &GlobalConfig) : u64 {
        assert!(0x2::vec_map::contains<u32, FeeTier>(&arg1.fee_tiers, &arg0), 957948657035926734);
        0x2::vec_map::get<u32, FeeTier>(&arg1.fee_tiers, &arg0).fee_rate
    }

    public fun get_package_version(arg0: &GlobalConfig) : u64 {
        arg0.package_version
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = GlobalConfig{
            id                  : 0x2::object::new(arg0),
            protocol_fee_rate   : 2000,
            fee_tiers           : 0x2::vec_map::empty<u32, FeeTier>(),
            acl                 : 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::acl::new(arg0),
            package_version     : 1,
            is_emergency_paused : false,
        };
        let v1 = AdminCap{id: 0x2::object::new(arg0)};
        let v2 = &mut v1;
        let v3 = &mut v0;
        set_roles(v2, v3, 0x2::tx_context::sender(arg0), 1 << 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::acl::pool_manager_role() | 1 << 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::acl::fee_tier_manager_role() | 1 << 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::acl::partner_manager_role() | 1 << 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::acl::rewarder_manager_role() | 1 << 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::acl::emergency_pause_role() | 1 << 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::acl::emergency_unpause_role() | 1 << 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::acl::fee_rate_manager_role());
        let v4 = InitConfigEvent{
            admin_cap_id     : 0x2::object::id<AdminCap>(&v1),
            global_config_id : 0x2::object::id<GlobalConfig>(&v0),
        };
        0x2::transfer::transfer<AdminCap>(v1, 0x2::tx_context::sender(arg0));
        0x2::transfer::share_object<GlobalConfig>(v0);
        0x2::event::emit<InitConfigEvent>(v4);
    }

    public fun is_emergency_paused(arg0: &GlobalConfig) : bool {
        arg0.is_emergency_paused
    }

    public fun max_fee_rate() : u64 {
        200000
    }

    public fun max_protocol_fee_rate() : u64 {
        3000
    }

    public fun max_tick_spacing() : u32 {
        500
    }

    public fun protocol_fee_rate(arg0: &GlobalConfig) : u64 {
        arg0.protocol_fee_rate
    }

    public fun protocol_fee_rate_denom() : u64 {
        10000
    }

    public fun tick_spacing(arg0: &FeeTier) : u32 {
        arg0.tick_spacing
    }

    public fun update_fee_tier(arg0: &mut GlobalConfig, arg1: u32, arg2: u64, arg3: &0x2::tx_context::TxContext) {
        assert!(0x2::vec_map::contains<u32, FeeTier>(&arg0.fee_tiers, &arg1), 957948657035926734);
        assert!(arg2 <= max_fee_rate(), 987203974578045976);
        checked_package_version(arg0);
        check_fee_tier_manager_role(arg0, 0x2::tx_context::sender(arg3));
        let v0 = 0x2::vec_map::get_mut<u32, FeeTier>(&mut arg0.fee_tiers, &arg1);
        assert!(arg2 != v0.fee_rate, 937243762306036347);
        let v1 = UpdateFeeTierEvent{
            tick_spacing : arg1,
            old_fee_rate : v0.fee_rate,
            new_fee_rate : arg2,
        };
        v0.fee_rate = arg2;
        0x2::event::emit<UpdateFeeTierEvent>(v1);
    }

    public fun update_package_version(arg0: &mut AdminCap, arg1: &mut GlobalConfig, arg2: u64) {
        assert!(arg2 == arg1.package_version + 1, 945978293868888324);
        let v0 = SetPackageVersion{
            new_version : arg2,
            old_version : arg1.package_version,
        };
        arg1.package_version = arg2;
        assert_package_version(arg1);
        0x2::event::emit<SetPackageVersion>(v0);
    }

    public fun update_protocol_fee_rate(arg0: &mut GlobalConfig, arg1: u64, arg2: &0x2::tx_context::TxContext) {
        assert!(arg1 <= max_protocol_fee_rate(), 984056932037904879);
        assert!(arg1 != arg0.protocol_fee_rate, 939407943574545683);
        checked_package_version(arg0);
        check_fee_tier_manager_role(arg0, 0x2::tx_context::sender(arg2));
        let v0 = UpdateFeeRateEvent{
            old_fee_rate : arg0.protocol_fee_rate,
            new_fee_rate : arg1,
        };
        arg0.protocol_fee_rate = arg1;
        0x2::event::emit<UpdateFeeRateEvent>(v0);
    }

    // decompiled from Move bytecode v7
}

