module 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::caps {
    struct AdminCap has key {
        id: 0x2::object::UID,
        config_id: 0x2::object::ID,
    }

    struct PauseCap has key {
        id: 0x2::object::UID,
        config_id: 0x2::object::ID,
    }

    struct ResumeCap has key {
        id: 0x2::object::UID,
        config_id: 0x2::object::ID,
    }

    struct RegistryCap has key {
        id: 0x2::object::UID,
        config_id: 0x2::object::ID,
    }

    struct FeeCap has key {
        id: 0x2::object::UID,
        config_id: 0x2::object::ID,
    }

    struct TreasuryAdminCap has key {
        id: 0x2::object::UID,
        config_id: 0x2::object::ID,
    }

    struct SignerCap has key {
        id: 0x2::object::UID,
        config_id: 0x2::object::ID,
    }

    public(friend) fun assert_admin(arg0: &AdminCap, arg1: 0x2::object::ID) {
        assert!(arg0.config_id == arg1, 13835058218490920961);
    }

    public(friend) fun assert_fee(arg0: &FeeCap, arg1: 0x2::object::ID) {
        assert!(arg0.config_id == arg1, 13835058244260724737);
    }

    public(friend) fun assert_pause(arg0: &PauseCap, arg1: 0x2::object::ID) {
        assert!(arg0.config_id == arg1, 13835058222785888257);
    }

    public(friend) fun assert_registry(arg0: &RegistryCap, arg1: 0x2::object::ID) {
        assert!(arg0.config_id == arg1, 13835058235670790145);
    }

    public(friend) fun assert_resume(arg0: &ResumeCap, arg1: 0x2::object::ID) {
        assert!(arg0.config_id == arg1, 13835058227080855553);
    }

    public(friend) fun assert_signer(arg0: &SignerCap, arg1: 0x2::object::ID) {
        assert!(arg0.config_id == arg1, 13835058261440593921);
    }

    public(friend) fun assert_treasury(arg0: &TreasuryAdminCap, arg1: 0x2::object::ID) {
        assert!(arg0.config_id == arg1, 13835058252850659329);
    }

    public(friend) fun mint_all(arg0: 0x2::object::ID, arg1: address, arg2: &mut 0x2::tx_context::TxContext) {
        let v0 = AdminCap{
            id        : 0x2::object::new(arg2),
            config_id : arg0,
        };
        0x2::transfer::transfer<AdminCap>(v0, arg1);
        let v1 = PauseCap{
            id        : 0x2::object::new(arg2),
            config_id : arg0,
        };
        0x2::transfer::transfer<PauseCap>(v1, arg1);
        let v2 = ResumeCap{
            id        : 0x2::object::new(arg2),
            config_id : arg0,
        };
        0x2::transfer::transfer<ResumeCap>(v2, arg1);
        let v3 = RegistryCap{
            id        : 0x2::object::new(arg2),
            config_id : arg0,
        };
        0x2::transfer::transfer<RegistryCap>(v3, arg1);
        let v4 = FeeCap{
            id        : 0x2::object::new(arg2),
            config_id : arg0,
        };
        0x2::transfer::transfer<FeeCap>(v4, arg1);
        let v5 = TreasuryAdminCap{
            id        : 0x2::object::new(arg2),
            config_id : arg0,
        };
        0x2::transfer::transfer<TreasuryAdminCap>(v5, arg1);
        let v6 = SignerCap{
            id        : 0x2::object::new(arg2),
            config_id : arg0,
        };
        0x2::transfer::transfer<SignerCap>(v6, arg1);
    }

    public fun transfer_admin_cap(arg0: AdminCap, arg1: address) {
        assert!(arg1 != @0x0, 13835339749302337539);
        0x2::transfer::transfer<AdminCap>(arg0, arg1);
    }

    public fun transfer_fee_cap(arg0: FeeCap, arg1: address) {
        assert!(arg1 != @0x0, 13835339818021814275);
        0x2::transfer::transfer<FeeCap>(arg0, arg1);
    }

    public fun transfer_pause_cap(arg0: PauseCap, arg1: address) {
        assert!(arg1 != @0x0, 13835339766482206723);
        0x2::transfer::transfer<PauseCap>(arg0, arg1);
    }

    public fun transfer_registry_cap(arg0: RegistryCap, arg1: address) {
        assert!(arg1 != @0x0, 13835339800841945091);
        0x2::transfer::transfer<RegistryCap>(arg0, arg1);
    }

    public fun transfer_resume_cap(arg0: ResumeCap, arg1: address) {
        assert!(arg1 != @0x0, 13835339783662075907);
        0x2::transfer::transfer<ResumeCap>(arg0, arg1);
    }

    public fun transfer_signer_cap(arg0: SignerCap, arg1: address) {
        assert!(arg1 != @0x0, 13835339852381552643);
        0x2::transfer::transfer<SignerCap>(arg0, arg1);
    }

    public fun transfer_treasury_admin_cap(arg0: TreasuryAdminCap, arg1: address) {
        assert!(arg1 != @0x0, 13835339835201683459);
        0x2::transfer::transfer<TreasuryAdminCap>(arg0, arg1);
    }

    // decompiled from Move bytecode v7
}

