module 0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::membership {
    struct RegistryKey has copy, drop, store {
        dummy_field: bool,
    }

    struct MemberKey has copy, drop, store {
        pos0: address,
    }

    struct Registry has key {
        id: 0x2::object::UID,
        treasury: address,
        coin_type: 0x1::type_name::TypeName,
    }

    struct Membership has key {
        id: 0x2::object::UID,
        member: address,
        tier: u8,
        expires_at_ms: u64,
        total_paid: u64,
        trying_count: u64,
    }

    struct TrialStarted has copy, drop {
        member: address,
        expires_at_ms: u64,
    }

    struct MembershipPaid has copy, drop {
        member: address,
        amount: u64,
        total_paid: u64,
        tier: u8,
        expires_at_ms: u64,
    }

    struct TryingPicked has copy, drop {
        member: address,
        trying_count: u64,
        expires_at_ms: u64,
    }

    public fun coin_type(arg0: &Registry) : 0x1::type_name::TypeName {
        arg0.coin_type
    }

    fun create(arg0: &mut Registry, arg1: address) : Membership {
        let v0 = now_ms() + 604800000;
        let v1 = MemberKey{pos0: arg1};
        let v2 = Membership{
            id            : 0x2::derived_object::claim<MemberKey>(&mut arg0.id, v1),
            member        : arg1,
            tier          : 0,
            expires_at_ms : v0,
            total_paid    : 0,
            trying_count  : 0,
        };
        let v3 = TrialStarted{
            member        : arg1,
            expires_at_ms : v0,
        };
        0x2::event::emit<TrialStarted>(v3);
        v2
    }

    public fun expires_at_ms(arg0: &Membership) : u64 {
        arg0.expires_at_ms
    }

    public fun grant_trial(arg0: &0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::config::Config, arg1: &mut Registry, arg2: address, arg3: &mut 0x2::tx_context::TxContext) {
        0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::config::assert_version(arg0);
        assert!(0x2::tx_context::sender(arg3) == 0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::config::recorder(arg0), 13906834745574752268);
        0x2::transfer::share_object<Membership>(create(arg1, arg2));
    }

    fun is_running(arg0: &Membership, arg1: u64) : bool {
        arg0.tier == 3 || arg1 < arg0.expires_at_ms
    }

    public fun member(arg0: &Membership) : address {
        arg0.member
    }

    fun now_ms() : u64 {
        0x2::clock::timestamp_ms(0x2::clock::borrow())
    }

    public fun pay<T0>(arg0: &0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::config::Config, arg1: &Registry, arg2: &mut Membership, arg3: 0x2::coin::Coin<T0>, arg4: &mut 0x2::tx_context::TxContext) {
        0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::config::assert_version(arg0);
        assert!(0x2::tx_context::sender(arg4) == arg2.member, 13906834900193705998);
        assert!(0x1::type_name::with_original_ids<T0>() == arg1.coin_type, 13906834904488804368);
        let v0 = 0x2::coin::value<T0>(&arg3);
        assert!(v0 >= 1000000, 13906834913078870034);
        0x2::coin::send_funds<T0>(arg3, arg1.treasury);
        arg2.total_paid = arg2.total_paid + v0;
        if (arg2.tier != 3) {
            if (arg2.total_paid >= 100000000) {
                arg2.tier = 3;
            } else {
                arg2.expires_at_ms = 0x1::u64::max(arg2.expires_at_ms, now_ms()) + 2592000000;
                arg2.tier = 2;
            };
        };
        let v1 = MembershipPaid{
            member        : arg2.member,
            amount        : v0,
            total_paid    : arg2.total_paid,
            tier          : arg2.tier,
            expires_at_ms : arg2.expires_at_ms,
        };
        0x2::event::emit<MembershipPaid>(v1);
    }

    public fun pick_trying(arg0: &0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::config::Config, arg1: &mut Membership, arg2: &mut 0x2::tx_context::TxContext) {
        0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::config::assert_version(arg0);
        assert!(0x2::tx_context::sender(arg2) == arg1.member, 13906835029042724878);
        let v0 = now_ms();
        assert!(!is_running(arg1, v0), 13906835037633052692);
        let v1 = if (arg1.trying_count == 0) {
            432000000
        } else if (arg1.trying_count == 1) {
            259200000
        } else {
            86400000
        };
        arg1.expires_at_ms = v0 + v1;
        arg1.tier = 1;
        arg1.trying_count = arg1.trying_count + 1;
        let v2 = TryingPicked{
            member        : arg1.member,
            trying_count  : arg1.trying_count,
            expires_at_ms : arg1.expires_at_ms,
        };
        0x2::event::emit<TryingPicked>(v2);
    }

    public fun set_treasury(arg0: &0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::config::AdminCap, arg1: &0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::config::Config, arg2: &mut Registry, arg3: address) {
        0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::config::assert_version(arg1);
        arg2.treasury = arg3;
    }

    public fun setup<T0>(arg0: &0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::config::AdminCap, arg1: &mut 0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::config::Config, arg2: address) {
        0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::config::assert_version(arg1);
        let v0 = RegistryKey{dummy_field: false};
        let v1 = Registry{
            id        : 0x2::derived_object::claim<RegistryKey>(0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::config::uid_mut(arg1), v0),
            treasury  : arg2,
            coin_type : 0x1::type_name::with_original_ids<T0>(),
        };
        0x2::transfer::share_object<Registry>(v1);
    }

    public fun share_record(arg0: Membership) {
        0x2::transfer::share_object<Membership>(arg0);
    }

    public fun start_trial(arg0: &0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::config::Config, arg1: &mut Registry, arg2: &mut 0x2::tx_context::TxContext) : Membership {
        0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::config::assert_version(arg0);
        create(arg1, 0x2::tx_context::sender(arg2))
    }

    public fun tier(arg0: &Membership) : u8 {
        arg0.tier
    }

    public fun total_paid(arg0: &Membership) : u64 {
        arg0.total_paid
    }

    public fun treasury(arg0: &Registry) : address {
        arg0.treasury
    }

    public fun trying_count(arg0: &Membership) : u64 {
        arg0.trying_count
    }

    // decompiled from Move bytecode v7
}

