module 0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::emission {
    struct Emission<phantom T0> has key {
        id: 0x2::object::UID,
        pool: 0x2::balance::Balance<T0>,
        rollover: 0x2::balance::Balance<T0>,
        schedule: vector<u64>,
        start_ms: 0x1::option::Option<u64>,
        month: u64,
        month_remaining: u64,
        claimed: u64,
        max_claim_bps: u64,
        require_server_sig: bool,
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

    struct Claimed has copy, drop {
        claimer: address,
        month: u64,
        requested: u64,
        paid: u64,
    }

    struct RolledOver has copy, drop {
        month: u64,
        amount: u64,
    }

    public fun claim<T0>(arg0: &mut Emission<T0>, arg1: u64, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        let v0 = index<T0>(arg0, arg2);
        assert!(v0 < 48, 13906835106351874058);
        assert!(arg1 > 0, 13906835110646972428);
        sync<T0>(arg0, v0);
        let v1 = 0x1::u64::min(arg1, arg0.month_remaining * arg0.max_claim_bps / 10000);
        assert!(v1 > 0, 13906835140711874574);
        arg0.month_remaining = arg0.month_remaining - v1;
        arg0.claimed = arg0.claimed + v1;
        let v2 = Claimed{
            claimer   : 0x2::tx_context::sender(arg3),
            month     : v0 + 1,
            requested : arg1,
            paid      : v1,
        };
        0x2::event::emit<Claimed>(v2);
        0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg0.pool, v1), arg3)
    }

    public fun claimed<T0>(arg0: &Emission<T0>) : u64 {
        arg0.claimed
    }

    public(friend) fun create_and_share<T0>(arg0: 0x2::balance::Balance<T0>, arg1: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::balance::value<T0>(&arg0) == 4404683000000000, 13906834797115015190);
        let v0 = schedule();
        let v1 = Emission<T0>{
            id                 : 0x2::object::new(arg1),
            pool               : arg0,
            rollover           : 0x2::balance::zero<T0>(),
            schedule           : v0,
            start_ms           : 0x1::option::none<u64>(),
            month              : 0,
            month_remaining    : *0x1::vector::borrow<u64>(&v0, 0),
            claimed            : 0,
            max_claim_bps      : 1000,
            require_server_sig : false,
        };
        0x2::transfer::share_object<Emission<T0>>(v1);
    }

    public fun current_month<T0>(arg0: &Emission<T0>, arg1: &0x2::clock::Clock) : u64 {
        index<T0>(arg0, arg1)
    }

    fun index<T0>(arg0: &Emission<T0>, arg1: &0x2::clock::Clock) : u64 {
        assert!(0x1::option::is_some<u64>(&arg0.start_ms), 13906835510078537734);
        let v0 = *0x1::option::borrow<u64>(&arg0.start_ms);
        let v1 = 0x2::clock::timestamp_ms(arg1);
        assert!(v1 >= v0, 13906835522963439622);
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

    public fun month_ms() : u64 {
        2629800000
    }

    public fun months() : u64 {
        48
    }

    public fun pool<T0>(arg0: &Emission<T0>) : u64 {
        0x2::balance::value<T0>(&arg0.pool)
    }

    public(friend) fun register_liquidity_lock<T0>(arg0: &mut Emission<T0>, arg1: 0x2::object::ID) {
        let v0 = LiquidityLockKey{dummy_field: false};
        assert!(!0x2::dynamic_field::exists<LiquidityLockKey>(&arg0.id, v0), 13906834930258739218);
        let v1 = LiquidityLockKey{dummy_field: false};
        0x2::dynamic_field::add<LiquidityLockKey, 0x2::object::ID>(&mut arg0.id, v1, arg1);
    }

    public(friend) fun register_reward_pool<T0>(arg0: &mut Emission<T0>, arg1: 0x2::object::ID) {
        let v0 = RewardPoolKey{dummy_field: false};
        assert!(!0x2::dynamic_field::exists<RewardPoolKey>(&arg0.id, v0), 13906834878719131666);
        let v1 = RewardPoolKey{dummy_field: false};
        0x2::dynamic_field::add<RewardPoolKey, 0x2::object::ID>(&mut arg0.id, v1, arg1);
    }

    public(friend) fun register_vault<T0>(arg0: &mut Emission<T0>, arg1: 0x2::object::ID) {
        let v0 = VaultKey{dummy_field: false};
        assert!(!0x2::dynamic_field::exists<VaultKey>(&arg0.id, v0), 13906834904488935442);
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

    public fun require_server_sig<T0>(arg0: &Emission<T0>) : bool {
        arg0.require_server_sig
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
        let v0 = index<T0>(arg0, arg1);
        sync<T0>(arg0, v0);
    }

    public fun rollover<T0>(arg0: &Emission<T0>) : u64 {
        0x2::balance::value<T0>(&arg0.rollover)
    }

    public fun schedule() : vector<u64> {
        vector[172902994305974, 167666910045783, 162589392029570, 157665638338101, 152890992470406, 148260938940027, 143771099004628, 139417226524916, 135195203948981, 131101038418233, 127130857991272, 123280907982109, 119547547409272, 115927245552461, 112416578613458, 109012226478174, 105710969576743, 102509685838701, 99405347740384, 96395019441724, 93475854009768, 90645090726269, 87900052476812, 85238143219016, 82656845527391, 80153718212562, 77726394012578, 75372577354143, 73090042181642, 70876629851912, 68730247092766, 66648864023340, 64630512234391, 62673282926726, 60775325106016, 58934843832265, 57150098522298, 55419401303651, 53741115418320, 52113653674835, 50535476947224, 49005092719428, 47521053673792, 46081956322310, 44686439679312, 43333183974354, 42020909404080, 40748374921882]
    }

    public fun set_max_claim_bps<T0>(arg0: &0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::admin::AdminCap, arg1: &mut Emission<T0>, arg2: u64) {
        assert!(arg2 >= 1 && arg2 <= 10000, 13906835235201286160);
        arg1.max_claim_bps = arg2;
    }

    public(friend) fun start<T0>(arg0: &mut Emission<T0>, arg1: u64) {
        assert!(0x1::option::is_none<u64>(&arg0.start_ms), 13906835046222200840);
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
        let v0 = reward_pool_id<T0>(arg0);
        let v1 = &v0;
        assert!(0x1::option::is_some<0x2::object::ID>(v1) && *0x1::option::borrow<0x2::object::ID>(v1) == arg1, 13906834986093445140);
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

    // decompiled from Move bytecode v7
}

