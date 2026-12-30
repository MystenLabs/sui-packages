module 0x3f139f81d47679ce20779e66df56d59e25d772c48a32082817b9193dc3d32205::mining_adapter {
    struct Stake has key {
        id: 0x2::object::UID,
        market: 0x2::object::ID,
        position: 0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::mining::MinerPosition,
        share: 0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::vault::VaultShare,
        deposited: u64,
        lots: vector<0x3f139f81d47679ce20779e66df56d59e25d772c48a32082817b9193dc3d32205::trade::StakedLot>,
    }

    struct Joined has copy, drop {
        stake: 0x2::object::ID,
        market: 0x2::object::ID,
        owner: address,
        share_id: 0x2::object::ID,
    }

    struct Paid has copy, drop {
        stake: 0x2::object::ID,
        owner: address,
        units: u64,
        reward: bool,
    }

    public fun accrue_legacy_with_referrer(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::config::EconomicConfig, arg2: &mut 0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::mining::MinerPosition, arg3: &mut Stake, arg4: &mut 0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::mining::MiningPool, arg5: &0x2::clock::Clock) {
        check_pool(arg4, arg1);
        0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::mining::accrue_static_with_referral(arg0, arg1, arg2, &mut arg3.position, arg4, arg5);
    }

    public fun accrue_static_day(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut Stake, arg2: &mut 0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::mining::MiningPool, arg3: &0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::config::EconomicConfig, arg4: &0x2::clock::Clock) {
        check_pool(arg2, arg3);
        0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::mining::accrue_static_day(arg0, &mut arg1.position, arg2, arg3, arg4);
    }

    public fun accrue_with_legacy_referrer(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::config::EconomicConfig, arg2: &mut Stake, arg3: &mut 0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::mining::MinerPosition, arg4: &mut 0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::mining::MiningPool, arg5: &0x2::clock::Clock) {
        check_pool(arg4, arg1);
        0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::mining::accrue_static_with_referral(arg0, arg1, &mut arg2.position, arg3, arg4, arg5);
    }

    public fun accrue_with_referrer(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::config::EconomicConfig, arg2: &mut Stake, arg3: &mut Stake, arg4: &mut 0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::mining::MiningPool, arg5: &0x2::clock::Clock) {
        check_pool(arg4, arg1);
        0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::mining::accrue_static_with_referral(arg0, arg1, &mut arg2.position, &mut arg3.position, arg4, arg5);
    }

    public fun add_active_share(arg0: &mut 0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::mining::OwnerProof, arg1: &0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::mining::MiningPool, arg2: &Stake) {
        0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::mining::add_active_share(arg0, arg1, &arg2.position);
    }

    public fun allocate_signed_cycle_member(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut 0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::mining::MiningPool, arg2: &mut Stake, arg3: &mut 0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::mining::DynamicCycle) {
        assert!(0x2::object::id_address<0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::mining::MiningPool>(arg1) == @0x1e996979bb14a40cedfa7b8c214d4168408a000d9f49d11bffe13e506a0282ed, 1);
        0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::mining::allocate_signed_cycle_member(arg0, arg1, &mut arg2.position, arg3);
    }

    fun check_holder<T0>(arg0: &Stake, arg1: &0x3f139f81d47679ce20779e66df56d59e25d772c48a32082817b9193dc3d32205::trade::Market<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN, T0>, arg2: &0x2::tx_context::TxContext) {
        assert!(arg0.market == 0x2::object::id<0x3f139f81d47679ce20779e66df56d59e25d772c48a32082817b9193dc3d32205::trade::Market<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN, T0>>(arg1), 1);
        assert!(0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::mining::position_owner(&arg0.position) == 0x2::tx_context::sender(arg2), 2);
    }

    fun check_pool(arg0: &0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::mining::MiningPool, arg1: &0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::config::EconomicConfig) {
        assert!(0x2::object::id_address<0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::mining::MiningPool>(arg0) == @0x1e996979bb14a40cedfa7b8c214d4168408a000d9f49d11bffe13e506a0282ed && 0x2::object::id_address<0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::config::EconomicConfig>(arg1) == @0x1c68b45c1cc3cc5d7e303ca5447c1b5859e517338e7674a78789db35f7f41dfc, 1);
    }

    public fun claim<T0>(arg0: &mut Stake, arg1: &mut 0x3f139f81d47679ce20779e66df56d59e25d772c48a32082817b9193dc3d32205::trade::Market<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN, T0>, arg2: &mut 0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::mining::MiningPool, arg3: &0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::config::EconomicConfig, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) {
        check_pool(arg2, arg3);
        check_holder<T0>(arg0, arg1, arg5);
        let v0 = 0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::mining::claim(arg2, arg3, &mut arg0.position, arg5);
        let v1 = 0x2::coin::value<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&v0);
        assert!(v1 > 0 && v1 >= arg4, 3);
        0x3f139f81d47679ce20779e66df56d59e25d772c48a32082817b9193dc3d32205::trade::pay_reward<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN, T0>(arg1, 0x2::coin::into_balance<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(v0), arg5);
        let v2 = Paid{
            stake  : 0x2::object::id<Stake>(arg0),
            owner  : 0x2::tx_context::sender(arg5),
            units  : v1,
            reward : true,
        };
        0x2::event::emit<Paid>(v2);
    }

    public fun deposit<T0>(arg0: &mut 0x3f139f81d47679ce20779e66df56d59e25d772c48a32082817b9193dc3d32205::trade::Market<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN, T0>, arg1: &mut 0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::mining::MiningPool, arg2: &mut 0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::vault::InsuranceVault, arg3: &0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::config::EconomicConfig, arg4: vector<0x3f139f81d47679ce20779e66df56d59e25d772c48a32082817b9193dc3d32205::trade::Position<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>>, arg5: u64, arg6: address, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        check_pool(arg1, arg3);
        assert!(0x2::object::id_address<0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::vault::InsuranceVault>(arg2) == @0x9fe656b03381d6a7fef564147f9c497d6889ff4d725fb27e29eedf9556bd692e, 1);
        let (v0, v1) = 0x3f139f81d47679ce20779e66df56d59e25d772c48a32082817b9193dc3d32205::trade::stake<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN, T0>(arg0, arg4, arg5, arg8);
        let (v2, v3) = 0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::mining::join(arg1, arg2, arg3, v0, arg7, arg8);
        let v4 = v2;
        if (arg6 != @0x0) {
            0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::mining::set_referrer(&mut v4, arg6, arg8);
        };
        share_stake(0x2::object::id<0x3f139f81d47679ce20779e66df56d59e25d772c48a32082817b9193dc3d32205::trade::Market<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN, T0>>(arg0), v4, v3, arg5, v1, arg8);
    }

    public fun exit<T0>(arg0: &mut Stake, arg1: &mut 0x3f139f81d47679ce20779e66df56d59e25d772c48a32082817b9193dc3d32205::trade::Market<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN, T0>, arg2: &0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::mining::MiningPool, arg3: &mut 0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::vault::InsuranceVault, arg4: &0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::config::EconomicConfig, arg5: u64, arg6: &mut 0x2::tx_context::TxContext) {
        check_pool(arg2, arg4);
        check_holder<T0>(arg0, arg1, arg6);
        assert!(0x2::object::id_address<0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::vault::InsuranceVault>(arg3) == @0x9fe656b03381d6a7fef564147f9c497d6889ff4d725fb27e29eedf9556bd692e && !0x1::vector::is_empty<0x3f139f81d47679ce20779e66df56d59e25d772c48a32082817b9193dc3d32205::trade::StakedLot>(&arg0.lots), 1);
        let v0 = 0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::mining::exit_vault_at(arg3, arg4, &mut arg0.position, &mut arg0.share, arg2, arg6);
        let v1 = 0x2::coin::value<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&v0);
        assert!(v1 >= arg5, 3);
        0x3f139f81d47679ce20779e66df56d59e25d772c48a32082817b9193dc3d32205::trade::redeem_stake<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN, T0>(arg1, &mut arg0.lots, arg0.deposited, 0x2::coin::into_balance<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(v0), arg6);
        let v2 = Paid{
            stake  : 0x2::object::id<Stake>(arg0),
            owner  : 0x2::tx_context::sender(arg6),
            units  : v1,
            reward : false,
        };
        0x2::event::emit<Paid>(v2);
    }

    public fun open_next<T0>(arg0: &mut Stake, arg1: &mut 0x3f139f81d47679ce20779e66df56d59e25d772c48a32082817b9193dc3d32205::trade::Market<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN, T0>, arg2: &mut 0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::mining::MiningPool, arg3: &mut 0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::vault::InsuranceVault, arg4: &0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::config::EconomicConfig, arg5: vector<0x3f139f81d47679ce20779e66df56d59e25d772c48a32082817b9193dc3d32205::trade::Position<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>>, arg6: u64, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        check_pool(arg2, arg4);
        check_holder<T0>(arg0, arg1, arg8);
        assert!(0x2::object::id_address<0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::vault::InsuranceVault>(arg3) == @0x9fe656b03381d6a7fef564147f9c497d6889ff4d725fb27e29eedf9556bd692e, 1);
        let (v0, v1) = 0x3f139f81d47679ce20779e66df56d59e25d772c48a32082817b9193dc3d32205::trade::stake<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN, T0>(arg1, arg5, arg6, arg8);
        let (v2, v3) = 0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::mining::open_next_warehouse(arg2, arg3, arg4, &mut arg0.position, &mut arg0.share, v0, arg7, arg8);
        share_stake(arg0.market, v2, v3, arg6, v1, arg8);
    }

    fun share_stake(arg0: 0x2::object::ID, arg1: 0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::mining::MinerPosition, arg2: 0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::vault::VaultShare, arg3: u64, arg4: vector<0x3f139f81d47679ce20779e66df56d59e25d772c48a32082817b9193dc3d32205::trade::StakedLot>, arg5: &mut 0x2::tx_context::TxContext) {
        let v0 = Stake{
            id        : 0x2::object::new(arg5),
            market    : arg0,
            position  : arg1,
            share     : arg2,
            deposited : arg3,
            lots      : arg4,
        };
        let v1 = Joined{
            stake    : 0x2::object::id<Stake>(&v0),
            market   : v0.market,
            owner    : 0x2::tx_context::sender(arg5),
            share_id : 0x2::object::id<0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::vault::VaultShare>(&v0.share),
        };
        0x2::event::emit<Joined>(v1);
        0x2::transfer::share_object<Stake>(v0);
    }

    public fun start_owner_proof(arg0: &0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::mining::MiningPool, arg1: &Stake) : 0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::mining::OwnerProof {
        0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::mining::start_owner_proof(arg0, &arg1.position)
    }

    public fun submit_member_source(arg0: &mut 0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::mining::DynamicCycle, arg1: &0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::mining::MiningPool, arg2: &Stake, arg3: u64, arg4: vector<u8>, arg5: &0x2::tx_context::TxContext) {
        assert!(0x2::object::id_address<0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::mining::MiningPool>(arg1) == @0x1e996979bb14a40cedfa7b8c214d4168408a000d9f49d11bffe13e506a0282ed, 1);
        0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::mining::submit_member_source(arg0, arg1, &arg2.position, arg3, arg4, arg5);
    }

    public fun sync_metrics(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::config::EconomicConfig, arg2: &mut Stake, arg3: &0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::mining::MiningPool, arg4: u64, arg5: u64, arg6: u64, arg7: u64) {
        check_pool(arg3, arg1);
        0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::mining::sync_metrics(arg0, arg1, &mut arg2.position, arg3, arg4, arg5, arg6, arg7);
    }

    public fun sync_owner_metrics(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::config::EconomicConfig, arg2: &mut Stake, arg3: &0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::mining::MiningPool, arg4: 0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::mining::OwnerProof, arg5: vector<address>, arg6: vector<u64>, arg7: u64, arg8: u64, arg9: u64) {
        check_pool(arg3, arg1);
        0x778db4daad71c238e0ae36472346425cc9039f6c85edfa26a0eb6dc01f8324d3::mining::sync_owner_metrics(arg0, arg1, &mut arg2.position, arg3, arg4, arg5, arg6, arg7, arg8, arg9);
    }

    // decompiled from Move bytecode v7
}

