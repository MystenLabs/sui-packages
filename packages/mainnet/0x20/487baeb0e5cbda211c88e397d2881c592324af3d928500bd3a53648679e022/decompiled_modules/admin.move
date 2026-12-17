module 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::admin {
    struct VersionCap has key {
        id: 0x2::object::UID,
    }

    struct RewardCap has key {
        id: 0x2::object::UID,
    }

    struct UnpauseCap has key {
        id: 0x2::object::UID,
    }

    struct EmergencyWithdrawCap has key {
        id: 0x2::object::UID,
    }

    struct ProtocolFeeCap has key {
        id: 0x2::object::UID,
    }

    struct PoolAdminCap has key {
        id: 0x2::object::UID,
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg0);
        let v1 = VersionCap{id: 0x2::object::new(arg0)};
        0x2::transfer::transfer<VersionCap>(v1, v0);
        let v2 = RewardCap{id: 0x2::object::new(arg0)};
        0x2::transfer::transfer<RewardCap>(v2, v0);
        let v3 = UnpauseCap{id: 0x2::object::new(arg0)};
        0x2::transfer::transfer<UnpauseCap>(v3, v0);
        let v4 = EmergencyWithdrawCap{id: 0x2::object::new(arg0)};
        0x2::transfer::transfer<EmergencyWithdrawCap>(v4, v0);
        let v5 = ProtocolFeeCap{id: 0x2::object::new(arg0)};
        0x2::transfer::transfer<ProtocolFeeCap>(v5, v0);
        let v6 = PoolAdminCap{id: 0x2::object::new(arg0)};
        0x2::transfer::transfer<PoolAdminCap>(v6, v0);
    }

    public(friend) fun send_emergency_withdraw_cap(arg0: EmergencyWithdrawCap, arg1: address, arg2: &0x2::tx_context::TxContext) {
        assert!(arg1 != @0x0, 13835058647987650561);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::events::emit_capability_transferred(4, 0x2::object::id<EmergencyWithdrawCap>(&arg0), 0x2::tx_context::sender(arg2), arg1);
        0x2::transfer::transfer<EmergencyWithdrawCap>(arg0, arg1);
    }

    public(friend) fun send_pool_admin_cap(arg0: PoolAdminCap, arg1: address, arg2: &0x2::tx_context::TxContext) {
        assert!(arg1 != @0x0, 13835058742476931073);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::events::emit_capability_transferred(6, 0x2::object::id<PoolAdminCap>(&arg0), 0x2::tx_context::sender(arg2), arg1);
        0x2::transfer::transfer<PoolAdminCap>(arg0, arg1);
    }

    public(friend) fun send_protocol_fee_cap(arg0: ProtocolFeeCap, arg1: address, arg2: &0x2::tx_context::TxContext) {
        assert!(arg1 != @0x0, 13835058695232290817);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::events::emit_capability_transferred(5, 0x2::object::id<ProtocolFeeCap>(&arg0), 0x2::tx_context::sender(arg2), arg1);
        0x2::transfer::transfer<ProtocolFeeCap>(arg0, arg1);
    }

    public(friend) fun send_reward_cap(arg0: RewardCap, arg1: address, arg2: &0x2::tx_context::TxContext) {
        assert!(arg1 != @0x0, 13835058553498370049);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::events::emit_capability_transferred(1, 0x2::object::id<RewardCap>(&arg0), 0x2::tx_context::sender(arg2), arg1);
        0x2::transfer::transfer<RewardCap>(arg0, arg1);
    }

    public(friend) fun send_unpause_cap(arg0: UnpauseCap, arg1: address, arg2: &0x2::tx_context::TxContext) {
        assert!(arg1 != @0x0, 13835058600743010305);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::events::emit_capability_transferred(3, 0x2::object::id<UnpauseCap>(&arg0), 0x2::tx_context::sender(arg2), arg1);
        0x2::transfer::transfer<UnpauseCap>(arg0, arg1);
    }

    public(friend) fun send_version_cap(arg0: VersionCap, arg1: address, arg2: &0x2::tx_context::TxContext) {
        assert!(arg1 != @0x0, 13835058506253729793);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::events::emit_capability_transferred(0, 0x2::object::id<VersionCap>(&arg0), 0x2::tx_context::sender(arg2), arg1);
        0x2::transfer::transfer<VersionCap>(arg0, arg1);
    }

    // decompiled from Move bytecode v7
}

