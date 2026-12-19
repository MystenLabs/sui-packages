module 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::emission {
    struct Emission<phantom T0> has key {
        id: 0x2::object::UID,
        version: u64,
        pool: 0x2::balance::Balance<T0>,
        rollover: 0x2::balance::Balance<T0>,
        schedule: vector<u64>,
        start_ms: 0x1::option::Option<u64>,
        month: u64,
        month_remaining: u64,
        claimed: u64,
        max_claim_bps: u64,
        claim_signer: 0x1::option::Option<SignerKey>,
        nonces: 0x2::table::Table<address, u64>,
        max_voucher_amount: u64,
        daily_cap_bps: u64,
        day_index: u64,
        day_claimed: u64,
    }

    struct SignerKey has copy, drop, store {
        scheme: u8,
        pubkey: vector<u8>,
    }

    struct ClaimVoucher has copy, drop {
        domain: vector<u8>,
        emission_id: 0x2::object::ID,
        recipient: address,
        amount: u64,
        nonce: u64,
        expires_ms: u64,
    }

    struct RewardPoolKey has copy, drop, store {
        dummy_field: bool,
    }

    struct VaultKey has copy, drop, store {
        dummy_field: bool,
    }

    struct SweptKey has copy, drop, store {
        dummy_field: bool,
    }

    struct LiquidityLockKey has copy, drop, store {
        dummy_field: bool,
    }

    struct GuardKey has copy, drop, store {
        dummy_field: bool,
    }

    struct StakingKey has copy, drop, store {
        dummy_field: bool,
    }

    struct VoucherClaimed has copy, drop {
        recipient: address,
        nonce: u64,
        month: u64,
        requested: u64,
        paid: u64,
    }

    struct ClaimSignerSet has copy, drop {
        scheme: u8,
        pubkey: vector<u8>,
    }

    struct MaxVoucherAmountSet has copy, drop {
        amount: u64,
    }

    struct DailyCapBpsSet has copy, drop {
        bps: u64,
    }

    struct RolledOver has copy, drop {
        month: u64,
        amount: u64,
    }

    public(friend) fun assert_version<T0>(arg0: &Emission<T0>) {
        0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::version::assert_current(arg0.version);
    }

    public fun claim_signer<T0>(arg0: &Emission<T0>) : 0x1::option::Option<SignerKey> {
        arg0.claim_signer
    }

    public fun claimed<T0>(arg0: &Emission<T0>) : u64 {
        arg0.claimed
    }

    public(friend) fun create_and_share<T0>(arg0: 0x2::balance::Balance<T0>, arg1: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::balance::value<T0>(&arg0) == 4404683000000000, 13906835183662399515);
        let v0 = schedule();
        let v1 = Emission<T0>{
            id                 : 0x2::object::new(arg1),
            version            : 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::version::current(),
            pool               : arg0,
            rollover           : 0x2::balance::zero<T0>(),
            schedule           : v0,
            start_ms           : 0x1::option::none<u64>(),
            month              : 0,
            month_remaining    : *0x1::vector::borrow<u64>(&v0, 0),
            claimed            : 0,
            max_claim_bps      : 1000,
            claim_signer       : 0x1::option::none<SignerKey>(),
            nonces             : 0x2::table::new<address, u64>(arg1),
            max_voucher_amount : 1000000000000,
            daily_cap_bps      : 1000,
            day_index          : 0,
            day_claimed        : 0,
        };
        0x2::transfer::share_object<Emission<T0>>(v1);
    }

    public fun current_month<T0>(arg0: &Emission<T0>, arg1: &0x2::clock::Clock) : u64 {
        index<T0>(arg0, arg1)
    }

    public fun daily_cap_bps<T0>(arg0: &Emission<T0>) : u64 {
        arg0.daily_cap_bps
    }

    public fun daily_cap_left<T0>(arg0: &Emission<T0>, arg1: &0x2::clock::Clock) : u64 {
        if (0x1::option::is_none<u64>(&arg0.start_ms)) {
            return 0
        };
        let v0 = *0x1::option::borrow<u64>(&arg0.start_ms);
        let v1 = 0x2::clock::timestamp_ms(arg1);
        if (v1 < v0) {
            return 0
        };
        let v2 = (v1 - v0) / 2629800000;
        if (v2 >= 48) {
            return 0
        };
        let v3 = if ((v1 - v0) / 86400000 == arg0.day_index) {
            arg0.day_claimed
        } else {
            0
        };
        day_cap_left<T0>(arg0, v2, v3)
    }

    fun day_cap_left<T0>(arg0: &Emission<T0>, arg1: u64, arg2: u64) : u64 {
        let v0 = *0x1::vector::borrow<u64>(&arg0.schedule, arg1) * arg0.daily_cap_bps / 10000;
        if (v0 > arg2) {
            v0 - arg2
        } else {
            0
        }
    }

    public fun guard_id<T0>(arg0: &Emission<T0>) : 0x1::option::Option<0x2::object::ID> {
        let v0 = GuardKey{dummy_field: false};
        if (0x2::dynamic_field::exists<GuardKey>(&arg0.id, v0)) {
            let v2 = GuardKey{dummy_field: false};
            0x1::option::some<0x2::object::ID>(*0x2::dynamic_field::borrow<GuardKey, 0x2::object::ID>(&arg0.id, v2))
        } else {
            0x1::option::none<0x2::object::ID>()
        }
    }

    fun index<T0>(arg0: &Emission<T0>, arg1: &0x2::clock::Clock) : u64 {
        assert!(0x1::option::is_some<u64>(&arg0.start_ms), 13906836716964675595);
        let v0 = *0x1::option::borrow<u64>(&arg0.start_ms);
        let v1 = 0x2::clock::timestamp_ms(arg1);
        assert!(v1 >= v0, 13906836729849577483);
        0x1::u64::min((v1 - v0) / 2629800000, 48)
    }

    public fun liquidity_lock_id<T0>(arg0: &Emission<T0>) : 0x1::option::Option<0x2::object::ID> {
        let v0 = LiquidityLockKey{dummy_field: false};
        if (0x2::dynamic_field::exists<LiquidityLockKey>(&arg0.id, v0)) {
            let v2 = LiquidityLockKey{dummy_field: false};
            0x1::option::some<0x2::object::ID>(*0x2::dynamic_field::borrow<LiquidityLockKey, 0x2::object::ID>(&arg0.id, v2))
        } else {
            0x1::option::none<0x2::object::ID>()
        }
    }

    public fun max_claim_bps<T0>(arg0: &Emission<T0>) : u64 {
        arg0.max_claim_bps
    }

    public fun max_voucher_amount<T0>(arg0: &Emission<T0>) : u64 {
        arg0.max_voucher_amount
    }

    public fun migrate<T0>(arg0: &0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::admin::AdminCap, arg1: &mut Emission<T0>) {
        arg1.version = 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::version::upgrade_from(0x2::object::id<Emission<T0>>(arg1), arg1.version);
    }

    public fun month_ms() : u64 {
        2629800000
    }

    public fun months() : u64 {
        48
    }

    public fun next_nonce<T0>(arg0: &Emission<T0>, arg1: address) : u64 {
        if (0x2::table::contains<address, u64>(&arg0.nonces, arg1)) {
            *0x2::table::borrow<address, u64>(&arg0.nonces, arg1)
        } else {
            0
        }
    }

    fun pay_out<T0>(arg0: &mut Emission<T0>, arg1: u64, arg2: address, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        sync<T0>(arg0, arg1);
        let v0 = (0x2::clock::timestamp_ms(arg4) - *0x1::option::borrow<u64>(&arg0.start_ms)) / 86400000;
        if (v0 != arg0.day_index) {
            arg0.day_index = v0;
            arg0.day_claimed = 0;
        };
        let v1 = 0x1::u64::min(0x1::u64::min(0x1::u64::min(arg3, arg0.max_voucher_amount), arg0.month_remaining * arg0.max_claim_bps / 10000), day_cap_left<T0>(arg0, arg1, arg0.day_claimed));
        assert!(v1 > 0, 13906836858699120659);
        let v2 = next_nonce<T0>(arg0, arg2);
        if (0x2::table::contains<address, u64>(&arg0.nonces, arg2)) {
            *0x2::table::borrow_mut<address, u64>(&mut arg0.nonces, arg2) = v2 + 1;
        } else {
            0x2::table::add<address, u64>(&mut arg0.nonces, arg2, v2 + 1);
        };
        arg0.month_remaining = arg0.month_remaining - v1;
        arg0.claimed = arg0.claimed + v1;
        arg0.day_claimed = arg0.day_claimed + v1;
        let v3 = VoucherClaimed{
            recipient : arg2,
            nonce     : v2,
            month     : arg1 + 1,
            requested : arg3,
            paid      : v1,
        };
        0x2::event::emit<VoucherClaimed>(v3);
        0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg0.pool, v1), arg5)
    }

    public(friend) fun pay_voucher_claim<T0>(arg0: &mut Emission<T0>, arg1: address, arg2: u64, arg3: u64, arg4: u64, arg5: vector<u8>, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        assert_version<T0>(arg0);
        let v0 = index<T0>(arg0, arg6);
        assert!(v0 < 48, 13906835621748277263);
        assert!(0x1::option::is_some<SignerKey>(&arg0.claim_signer), 13906835626044293151);
        assert!(0x2::clock::timestamp_ms(arg6) < arg4, 13906835630339391521);
        assert!(arg3 == next_nonce<T0>(arg0, arg1), 13906835634634489891);
        assert!(arg2 > 0, 13906835638928277521);
        let v1 = 0x1::option::borrow<SignerKey>(&arg0.claim_signer);
        assert!(v1.scheme == 0, 13906835651814621223);
        let v2 = voucher_message<T0>(arg0, arg1, arg2, arg3, arg4);
        assert!(0x2::ed25519::ed25519_verify(&arg5, &v1.pubkey, &v2), 13906835660404424741);
        pay_out<T0>(arg0, v0, arg1, arg2, arg6, arg7)
    }

    public fun pool<T0>(arg0: &Emission<T0>) : u64 {
        0x2::balance::value<T0>(&arg0.pool)
    }

    public fun pubkey(arg0: &SignerKey) : vector<u8> {
        arg0.pubkey
    }

    public(friend) fun register_guard<T0>(arg0: &mut Emission<T0>, arg1: 0x2::object::ID) {
        assert_version<T0>(arg0);
        let v0 = GuardKey{dummy_field: false};
        assert!(!0x2::dynamic_field::exists<GuardKey>(&arg0.id, v0), 13906835385525600279);
        let v1 = GuardKey{dummy_field: false};
        0x2::dynamic_field::add<GuardKey, 0x2::object::ID>(&mut arg0.id, v1, arg1);
    }

    public(friend) fun register_liquidity_lock<T0>(arg0: &mut Emission<T0>, arg1: 0x2::object::ID) {
        assert_version<T0>(arg0);
        let v0 = LiquidityLockKey{dummy_field: false};
        assert!(!0x2::dynamic_field::exists<LiquidityLockKey>(&arg0.id, v0), 13906835355460829207);
        let v1 = LiquidityLockKey{dummy_field: false};
        0x2::dynamic_field::add<LiquidityLockKey, 0x2::object::ID>(&mut arg0.id, v1, arg1);
    }

    public(friend) fun register_reward_pool<T0>(arg0: &mut Emission<T0>, arg1: 0x2::object::ID) {
        assert_version<T0>(arg0);
        let v0 = RewardPoolKey{dummy_field: false};
        assert!(!0x2::dynamic_field::exists<RewardPoolKey>(&arg0.id, v0), 13906835295331287063);
        let v1 = RewardPoolKey{dummy_field: false};
        0x2::dynamic_field::add<RewardPoolKey, 0x2::object::ID>(&mut arg0.id, v1, arg1);
    }

    public(friend) fun register_staking<T0>(arg0: &mut Emission<T0>, arg1: 0x2::object::ID) {
        assert_version<T0>(arg0);
        let v0 = StakingKey{dummy_field: false};
        assert!(!0x2::dynamic_field::exists<StakingKey>(&arg0.id, v0), 13906835415590371351);
        let v1 = StakingKey{dummy_field: false};
        0x2::dynamic_field::add<StakingKey, 0x2::object::ID>(&mut arg0.id, v1, arg1);
    }

    public(friend) fun register_vault<T0>(arg0: &mut Emission<T0>, arg1: 0x2::object::ID) {
        assert_version<T0>(arg0);
        let v0 = VaultKey{dummy_field: false};
        assert!(!0x2::dynamic_field::exists<VaultKey>(&arg0.id, v0), 13906835325396058135);
        let v1 = VaultKey{dummy_field: false};
        0x2::dynamic_field::add<VaultKey, 0x2::object::ID>(&mut arg0.id, v1, arg1);
    }

    public fun remaining<T0>(arg0: &Emission<T0>, arg1: &0x2::clock::Clock) : u64 {
        let v0 = index<T0>(arg0, arg1);
        if (v0 == arg0.month) {
            arg0.month_remaining
        } else if (v0 < 48) {
            *0x1::vector::borrow<u64>(&arg0.schedule, v0)
        } else {
            0
        }
    }

    public fun reward_pool_id<T0>(arg0: &Emission<T0>) : 0x1::option::Option<0x2::object::ID> {
        let v0 = RewardPoolKey{dummy_field: false};
        if (0x2::dynamic_field::exists<RewardPoolKey>(&arg0.id, v0)) {
            let v2 = RewardPoolKey{dummy_field: false};
            0x1::option::some<0x2::object::ID>(*0x2::dynamic_field::borrow<RewardPoolKey, 0x2::object::ID>(&arg0.id, v2))
        } else {
            0x1::option::none<0x2::object::ID>()
        }
    }

    public fun roll_over<T0>(arg0: &mut Emission<T0>, arg1: &0x2::clock::Clock) {
        assert_version<T0>(arg0);
        let v0 = index<T0>(arg0, arg1);
        sync<T0>(arg0, v0);
    }

    public fun rollover<T0>(arg0: &Emission<T0>) : u64 {
        0x2::balance::value<T0>(&arg0.rollover)
    }

    public fun schedule() : vector<u64> {
        vector[172902994305974, 167666910045783, 162589392029570, 157665638338101, 152890992470406, 148260938940027, 143771099004628, 139417226524916, 135195203948981, 131101038418233, 127130857991272, 123280907982109, 119547547409272, 115927245552461, 112416578613458, 109012226478174, 105710969576743, 102509685838701, 99405347740384, 96395019441724, 93475854009768, 90645090726269, 87900052476812, 85238143219016, 82656845527391, 80153718212562, 77726394012578, 75372577354143, 73090042181642, 70876629851912, 68730247092766, 66648864023340, 64630512234391, 62673282926726, 60775325106016, 58934843832265, 57150098522298, 55419401303651, 53741115418320, 52113653674835, 50535476947224, 49005092719428, 47521053673792, 46081956322310, 44686439679312, 43333183974354, 42020909404080, 40748374921882]
    }

    public fun scheme(arg0: &SignerKey) : u8 {
        arg0.scheme
    }

    public fun set_claim_signer<T0>(arg0: &0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::admin::AdminCap, arg1: &mut Emission<T0>, arg2: u8, arg3: vector<u8>) {
        assert_version<T0>(arg1);
        assert!(arg2 == 0 && 0x1::vector::length<u8>(&arg3) == 32, 13906835772073050141);
        let v0 = SignerKey{
            scheme : arg2,
            pubkey : arg3,
        };
        arg1.claim_signer = 0x1::option::some<SignerKey>(v0);
        let v1 = ClaimSignerSet{
            scheme : arg2,
            pubkey : arg3,
        };
        0x2::event::emit<ClaimSignerSet>(v1);
    }

    public fun set_daily_cap_bps<T0>(arg0: &0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::admin::AdminCap, arg1: &mut Emission<T0>, arg2: u64) {
        assert_version<T0>(arg1);
        assert!(arg2 >= 1 && arg2 <= 10000, 13906835840792002581);
        arg1.daily_cap_bps = arg2;
        let v0 = DailyCapBpsSet{bps: arg2};
        0x2::event::emit<DailyCapBpsSet>(v0);
    }

    public fun set_max_claim_bps<T0>(arg0: &0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::admin::AdminCap, arg1: &mut Emission<T0>, arg2: u64) {
        assert_version<T0>(arg1);
        assert!(arg2 >= 1 && arg2 <= 10000, 13906835737712787477);
        arg1.max_claim_bps = arg2;
    }

    public fun set_max_voucher_amount<T0>(arg0: &0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::admin::AdminCap, arg1: &mut Emission<T0>, arg2: u64) {
        assert_version<T0>(arg1);
        assert!(arg2 > 0, 13906835806432002065);
        arg1.max_voucher_amount = arg2;
        let v0 = MaxVoucherAmountSet{amount: arg2};
        0x2::event::emit<MaxVoucherAmountSet>(v0);
    }

    public fun staking_id<T0>(arg0: &Emission<T0>) : 0x1::option::Option<0x2::object::ID> {
        let v0 = StakingKey{dummy_field: false};
        if (0x2::dynamic_field::exists<StakingKey>(&arg0.id, v0)) {
            let v2 = StakingKey{dummy_field: false};
            0x1::option::some<0x2::object::ID>(*0x2::dynamic_field::borrow<StakingKey, 0x2::object::ID>(&arg0.id, v2))
        } else {
            0x1::option::none<0x2::object::ID>()
        }
    }

    public(friend) fun start<T0>(arg0: &mut Emission<T0>, arg1: u64) {
        assert_version<T0>(arg0);
        assert!(0x1::option::is_none<u64>(&arg0.start_ms), 13906835540143767565);
        arg0.start_ms = 0x1::option::some<u64>(arg1);
    }

    public fun start_ms<T0>(arg0: &Emission<T0>) : 0x1::option::Option<u64> {
        arg0.start_ms
    }

    public fun swept<T0>(arg0: &Emission<T0>) : u64 {
        let v0 = SweptKey{dummy_field: false};
        if (0x2::dynamic_field::exists<SweptKey>(&arg0.id, v0)) {
            let v2 = SweptKey{dummy_field: false};
            *0x2::dynamic_field::borrow<SweptKey, u64>(&arg0.id, v2)
        } else {
            0
        }
    }

    fun sync<T0>(arg0: &mut Emission<T0>, arg1: u64) {
        let v0 = arg0.month;
        let v1 = arg0.month_remaining;
        while (v0 < arg1) {
            if (v1 > 0) {
                0x2::balance::join<T0>(&mut arg0.rollover, 0x2::balance::split<T0>(&mut arg0.pool, v1));
                let v2 = RolledOver{
                    month  : v0 + 1,
                    amount : v1,
                };
                0x2::event::emit<RolledOver>(v2);
            };
            let v3 = v0 + 1;
            v0 = v3;
            let v4 = if (v3 < 48) {
                *0x1::vector::borrow<u64>(&arg0.schedule, v3)
            } else {
                0
            };
            v1 = v4;
        };
        arg0.month = v0;
        arg0.month_remaining = v1;
    }

    public(friend) fun take_rollover<T0>(arg0: &mut Emission<T0>, arg1: 0x2::object::ID, arg2: &0x2::clock::Clock) : 0x2::balance::Balance<T0> {
        assert_version<T0>(arg0);
        let v0 = reward_pool_id<T0>(arg0);
        let v1 = &v0;
        assert!(0x1::option::is_some<0x2::object::ID>(v1) && *0x1::option::borrow<0x2::object::ID>(v1) == arg1, 13906835475720044569);
        roll_over<T0>(arg0, arg2);
        let v2 = 0x2::balance::withdraw_all<T0>(&mut arg0.rollover);
        let v3 = swept<T0>(arg0) + 0x2::balance::value<T0>(&v2);
        let v4 = SweptKey{dummy_field: false};
        if (0x2::dynamic_field::exists<SweptKey>(&arg0.id, v4)) {
            let v5 = SweptKey{dummy_field: false};
            *0x2::dynamic_field::borrow_mut<SweptKey, u64>(&mut arg0.id, v5) = v3;
        } else if (v3 > 0) {
            let v6 = SweptKey{dummy_field: false};
            0x2::dynamic_field::add<SweptKey, u64>(&mut arg0.id, v6, v3);
        };
        v2
    }

    public fun total() : u64 {
        4404683000000000
    }

    public fun vault_id<T0>(arg0: &Emission<T0>) : 0x1::option::Option<0x2::object::ID> {
        let v0 = VaultKey{dummy_field: false};
        if (0x2::dynamic_field::exists<VaultKey>(&arg0.id, v0)) {
            let v2 = VaultKey{dummy_field: false};
            0x1::option::some<0x2::object::ID>(*0x2::dynamic_field::borrow<VaultKey, 0x2::object::ID>(&arg0.id, v2))
        } else {
            0x1::option::none<0x2::object::ID>()
        }
    }

    public fun voucher_message<T0>(arg0: &Emission<T0>, arg1: address, arg2: u64, arg3: u64, arg4: u64) : vector<u8> {
        let v0 = ClaimVoucher{
            domain      : b"DDEOK_CLAIM_V1",
            emission_id : 0x2::object::id<Emission<T0>>(arg0),
            recipient   : arg1,
            amount      : arg2,
            nonce       : arg3,
            expires_ms  : arg4,
        };
        0x2::bcs::to_bytes<ClaimVoucher>(&v0)
    }

    // decompiled from Move bytecode v7
}

