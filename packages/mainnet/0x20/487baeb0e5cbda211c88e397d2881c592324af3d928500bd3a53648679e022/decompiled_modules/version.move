module 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version {
    struct VersionConfig has key {
        id: 0x2::object::UID,
        version: u64,
        pause_flags: u64,
        pausers: 0x2::vec_set::VecSet<address>,
    }

    public fun version(arg0: &VersionConfig) : u64 {
        arg0.version
    }

    public fun add_pauser(arg0: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::admin::UnpauseCap, arg1: &mut VersionConfig, arg2: address, arg3: &0x2::tx_context::TxContext) {
        assert_current(arg1);
        assert!(arg2 != @0x0, 13835903253306802183);
        assert!(!0x2::vec_set::contains<address>(&arg1.pausers, &arg2), 13836184732578611209);
        assert!(0x2::vec_set::length<address>(&arg1.pausers) < 16, 13836747686827261965);
        0x2::vec_set::insert<address>(&mut arg1.pausers, arg2);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::events::emit_pauser_added(arg2, 0x2::tx_context::sender(arg3));
    }

    public(friend) fun assert_current(arg0: &VersionConfig) {
        assert!(arg0.version == 1, 13835058540613468161);
    }

    public(friend) fun assert_pauser(arg0: &VersionConfig, arg1: address) {
        assert!(0x2::vec_set::contains<address>(&arg0.pausers, &arg1), 13835621529221857285);
    }

    public fun current() : u64 {
        1
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = VersionConfig{
            id          : 0x2::object::new(arg0),
            version     : 1,
            pause_flags : 0,
            pausers     : 0x2::vec_set::singleton<address>(0x2::tx_context::sender(arg0)),
        };
        0x2::transfer::share_object<VersionConfig>(v0);
    }

    public fun is_pauser(arg0: &VersionConfig, arg1: address) : bool {
        0x2::vec_set::contains<address>(&arg0.pausers, &arg1)
    }

    public fun max_pausers() : u64 {
        16
    }

    public fun migrate(arg0: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::admin::VersionCap, arg1: &mut VersionConfig) {
        let v0 = arg1.version;
        assert!(v0 < 1, 13835340097194688515);
        arg1.version = 1;
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::events::emit_version_migrated(v0, 1);
    }

    public fun pause_flags(arg0: &VersionConfig) : u64 {
        arg0.pause_flags
    }

    public fun pause_global(arg0: &mut VersionConfig, arg1: u64, arg2: &0x2::tx_context::TxContext) {
        assert_current(arg0);
        assert_pauser(arg0, 0x2::tx_context::sender(arg2));
        let v0 = arg0.pause_flags;
        arg0.pause_flags = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pause::set(v0, arg1);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::events::emit_global_pause_updated(v0, arg0.pause_flags, 0x2::tx_context::sender(arg2));
    }

    public fun pausers(arg0: &VersionConfig) : vector<address> {
        *0x2::vec_set::keys<address>(&arg0.pausers)
    }

    public fun remove_pauser(arg0: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::admin::UnpauseCap, arg1: &mut VersionConfig, arg2: address, arg3: &0x2::tx_context::TxContext) {
        assert_current(arg1);
        assert!(0x2::vec_set::contains<address>(&arg1.pausers, &arg2), 13836466276274929675);
        0x2::vec_set::remove<address>(&mut arg1.pausers, &arg2);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::events::emit_pauser_removed(arg2, 0x2::tx_context::sender(arg3));
    }

    public fun transfer_emergency_withdraw_cap(arg0: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::admin::EmergencyWithdrawCap, arg1: &VersionConfig, arg2: address, arg3: &0x2::tx_context::TxContext) {
        assert_current(arg1);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::admin::send_emergency_withdraw_cap(arg0, arg2, arg3);
    }

    public fun transfer_pool_admin_cap(arg0: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::admin::PoolAdminCap, arg1: &VersionConfig, arg2: address, arg3: &0x2::tx_context::TxContext) {
        assert_current(arg1);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::admin::send_pool_admin_cap(arg0, arg2, arg3);
    }

    public fun transfer_protocol_fee_cap(arg0: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::admin::ProtocolFeeCap, arg1: &VersionConfig, arg2: address, arg3: &0x2::tx_context::TxContext) {
        assert_current(arg1);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::admin::send_protocol_fee_cap(arg0, arg2, arg3);
    }

    public fun transfer_reward_cap(arg0: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::admin::RewardCap, arg1: &VersionConfig, arg2: address, arg3: &0x2::tx_context::TxContext) {
        assert_current(arg1);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::admin::send_reward_cap(arg0, arg2, arg3);
    }

    public fun transfer_unpause_cap(arg0: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::admin::UnpauseCap, arg1: &VersionConfig, arg2: address, arg3: &0x2::tx_context::TxContext) {
        assert_current(arg1);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::admin::send_unpause_cap(arg0, arg2, arg3);
    }

    public fun transfer_version_cap(arg0: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::admin::VersionCap, arg1: &VersionConfig, arg2: address, arg3: &0x2::tx_context::TxContext) {
        assert_current(arg1);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::admin::send_version_cap(arg0, arg2, arg3);
    }

    public fun unpause_global(arg0: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::admin::UnpauseCap, arg1: &mut VersionConfig, arg2: u64, arg3: &0x2::tx_context::TxContext) {
        assert_current(arg1);
        let v0 = arg1.pause_flags;
        arg1.pause_flags = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pause::clear(v0, arg2);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::events::emit_global_pause_updated(v0, arg1.pause_flags, 0x2::tx_context::sender(arg3));
    }

    // decompiled from Move bytecode v7
}

