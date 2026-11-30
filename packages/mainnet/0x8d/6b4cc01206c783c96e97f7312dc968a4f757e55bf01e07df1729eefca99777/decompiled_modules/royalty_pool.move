module 0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool {
    struct RoyaltyPool<phantom T0> has key {
        id: 0x2::object::UID,
        work_id: 0x2::object::ID,
        issuance_id: 0x2::object::ID,
        balance: 0x2::balance::Balance<T0>,
        staked_shares: u64,
        cumulative_royalty_per_share: u256,
        remainder: u128,
        last_settled_at_ms: u64,
    }

    struct RoyaltyPoolKey<phantom T0> has copy, drop, store {
        dummy_field: bool,
    }

    struct RoyaltyPoolCreatedEvent<phantom T0> has copy, drop {
        pool_id: 0x2::object::ID,
        work_id: 0x2::object::ID,
        issuance_id: 0x2::object::ID,
    }

    struct RoyaltyPoolStakeRegisteredEvent<phantom T0> has copy, drop {
        pool_id: 0x2::object::ID,
        stake_id: 0x2::object::ID,
        shares: u64,
        staked_shares: u64,
    }

    struct RoyaltyDepositedEvent<phantom T0> has copy, drop {
        pool_id: 0x2::object::ID,
        value: u64,
        balance: u64,
        cumulative_royalty_per_share: u256,
    }

    struct RoyaltyClaimedEvent<phantom T0> has copy, drop {
        pool_id: 0x2::object::ID,
        stake_id: 0x2::object::ID,
        value: u64,
        balance: u64,
    }

    struct RoyaltyPoolStakeUnregisteredEvent<phantom T0> has copy, drop {
        pool_id: 0x2::object::ID,
        stake_id: 0x2::object::ID,
        shares: u64,
        value: u64,
        balance: u64,
        staked_shares: u64,
    }

    public fun balance_value<T0>(arg0: &RoyaltyPool<T0>) : u64 {
        0x2::balance::value<T0>(&arg0.balance)
    }

    public fun claim_royalties<T0>(arg0: &mut RoyaltyPool<T0>, arg1: &mut 0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool_stake::RoyaltyPoolStake) : 0x2::balance::Balance<T0> {
        let v0 = 0x2::object::uid_to_inner(&arg0.id);
        assert!(0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool_stake::has_registration(arg1, v0), 2);
        let v1 = 0x2::vec_map::get_mut<0x2::object::ID, u256>(0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool_stake::registrations_mut(arg1), &v0);
        let v2 = royalty(0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool_stake::value(arg1), *v1, arg0.cumulative_royalty_per_share);
        if (v2 == 0) {
            return 0x2::balance::zero<T0>()
        };
        *v1 = *v1 + (v2 as u256) * (1000000000000000000 as u256);
        let v3 = RoyaltyClaimedEvent<T0>{
            pool_id  : v0,
            stake_id : 0x2::object::id<0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool_stake::RoyaltyPoolStake>(arg1),
            value    : v2,
            balance  : 0x2::balance::value<T0>(&arg0.balance),
        };
        0x2::event::emit<RoyaltyClaimedEvent<T0>>(v3);
        0x2::balance::split<T0>(&mut arg0.balance, v2)
    }

    public fun cumulative_royalty_per_share<T0>(arg0: &RoyaltyPool<T0>) : u256 {
        arg0.cumulative_royalty_per_share
    }

    public fun deposit<T0>(arg0: &mut RoyaltyPool<T0>, arg1: 0x2::balance::Balance<T0>) {
        if (0x2::balance::value<T0>(&arg1) == 0) {
            0x2::balance::destroy_zero<T0>(arg1);
            return
        };
        assert!(arg0.staked_shares > 0, 0);
        fold<T0>(arg0, arg1);
    }

    public fun derive_composition_pool_address<T0>(arg0: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::composition::Composition) : address {
        let v0 = RoyaltyPoolKey<T0>{dummy_field: false};
        0x2::derived_object::derive_address<RoyaltyPoolKey<T0>>(0x2::object::id<0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::composition::Composition>(arg0), v0)
    }

    public fun derive_recording_pool_address<T0>(arg0: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording) : address {
        let v0 = RoyaltyPoolKey<T0>{dummy_field: false};
        0x2::derived_object::derive_address<RoyaltyPoolKey<T0>>(0x2::object::id<0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording>(arg0), v0)
    }

    public fun derive_release_recording_pool_addresses<T0>(arg0: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::release::Release) : vector<address> {
        let v0 = 0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::release::recording_ids(arg0);
        let v1 = vector[];
        let v2 = 0;
        while (v2 < 0x1::vector::length<0x2::object::ID>(v0)) {
            let v3 = RoyaltyPoolKey<T0>{dummy_field: false};
            0x1::vector::push_back<address>(&mut v1, 0x2::derived_object::derive_address<RoyaltyPoolKey<T0>>(*0x1::vector::borrow<0x2::object::ID>(v0, v2), v3));
            v2 = v2 + 1;
        };
        v1
    }

    fun fold<T0>(arg0: &mut RoyaltyPool<T0>, arg1: 0x2::balance::Balance<T0>) {
        let v0 = 0x2::balance::value<T0>(&arg1);
        let v1 = (arg0.staked_shares as u128);
        let v2 = (v0 as u128) * 1000000000000000000 + arg0.remainder;
        arg0.cumulative_royalty_per_share = arg0.cumulative_royalty_per_share + ((v2 / v1) as u256);
        arg0.remainder = v2 % v1;
        0x2::balance::join<T0>(&mut arg0.balance, arg1);
        let v3 = RoyaltyDepositedEvent<T0>{
            pool_id                      : 0x2::object::uid_to_inner(&arg0.id),
            value                        : v0,
            balance                      : 0x2::balance::value<T0>(&arg0.balance),
            cumulative_royalty_per_share : arg0.cumulative_royalty_per_share,
        };
        0x2::event::emit<RoyaltyDepositedEvent<T0>>(v3);
    }

    public fun issuance_id<T0>(arg0: &RoyaltyPool<T0>) : 0x2::object::ID {
        arg0.issuance_id
    }

    public fun last_settled_at_ms<T0>(arg0: &RoyaltyPool<T0>) : u64 {
        arg0.last_settled_at_ms
    }

    fun new<T0>(arg0: &mut 0x2::object::UID, arg1: 0x2::object::ID) : RoyaltyPool<T0> {
        let v0 = 0x2::object::uid_to_inner(arg0);
        let v1 = RoyaltyPoolKey<T0>{dummy_field: false};
        let v2 = RoyaltyPool<T0>{
            id                           : 0x2::derived_object::claim<RoyaltyPoolKey<T0>>(arg0, v1),
            work_id                      : v0,
            issuance_id                  : arg1,
            balance                      : 0x2::balance::zero<T0>(),
            staked_shares                : 0,
            cumulative_royalty_per_share : 0,
            remainder                    : 0,
            last_settled_at_ms           : 0,
        };
        let v3 = RoyaltyPoolCreatedEvent<T0>{
            pool_id     : 0x2::object::id<RoyaltyPool<T0>>(&v2),
            work_id     : v0,
            issuance_id : arg1,
        };
        0x2::event::emit<RoyaltyPoolCreatedEvent<T0>>(v3);
        v2
    }

    public fun new_for_composition<T0>(arg0: &mut 0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::composition::Composition, arg1: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::composition::CompositionAdminCap, arg2: &0x3eec857cdad5345932bc4a3f7f50729a4e4a77ccc155260de78d4b27fea1e972::issuance::Issuance) : RoyaltyPool<T0> {
        let v0 = 0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::composition::uid_mut(arg0, arg1);
        assert!(0x9ce851dc5c62b160d0e5458297ba9023af09bd1605a64a224bd9328fff071c57::composition_share::is_issuance(arg2, 0x2::object::uid_to_inner(v0)), 3);
        new<T0>(v0, 0x2::object::id<0x3eec857cdad5345932bc4a3f7f50729a4e4a77ccc155260de78d4b27fea1e972::issuance::Issuance>(arg2))
    }

    public fun new_for_recording<T0>(arg0: &mut 0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording, arg1: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::RecordingAdminCap, arg2: &0x3eec857cdad5345932bc4a3f7f50729a4e4a77ccc155260de78d4b27fea1e972::issuance::Issuance) : RoyaltyPool<T0> {
        let v0 = 0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::uid_mut(arg0, arg1);
        assert!(0x86d8e32bf32af246ce641fda3c054770f541e61715e652174b31ec6b168c95d3::recording_share::is_issuance(arg2, 0x2::object::uid_to_inner(v0)), 3);
        new<T0>(v0, 0x2::object::id<0x3eec857cdad5345932bc4a3f7f50729a4e4a77ccc155260de78d4b27fea1e972::issuance::Issuance>(arg2))
    }

    public fun pending_royalties<T0>(arg0: &RoyaltyPool<T0>, arg1: &0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool_stake::RoyaltyPoolStake) : u64 {
        let v0 = 0x2::object::uid_to_inner(&arg0.id);
        if (!0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool_stake::has_registration(arg1, v0)) {
            return 0
        };
        royalty(0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool_stake::value(arg1), *0x2::vec_map::get<0x2::object::ID, u256>(0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool_stake::registrations(arg1), &v0), arg0.cumulative_royalty_per_share)
    }

    public fun receive_coins<T0>(arg0: &mut RoyaltyPool<T0>, arg1: vector<0x2::transfer::Receiving<0x2::coin::Coin<T0>>>) : u64 {
        0x2ccb0ff53146ac5830f92c0c9f8e5260160705e1f15c7f6606340a1c94c2ab98::hikida::receive_coins_and_send_funds<T0>(&mut arg0.id, arg1, 0x2::object::uid_to_address(&arg0.id))
    }

    public fun register_stake<T0>(arg0: &mut RoyaltyPool<T0>, arg1: &mut 0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool_stake::RoyaltyPoolStake, arg2: &0x2::accumulator::AccumulatorRoot) {
        assert!(0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool_stake::issuance_id(arg1) == arg0.issuance_id, 3);
        let v0 = 0x2::object::uid_to_inner(&arg0.id);
        assert!(!0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool_stake::has_registration(arg1, v0), 1);
        settle<T0>(arg0, arg2);
        let v1 = 0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool_stake::value(arg1);
        0x2::vec_map::insert<0x2::object::ID, u256>(0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool_stake::registrations_mut(arg1), v0, (v1 as u256) * arg0.cumulative_royalty_per_share);
        arg0.staked_shares = arg0.staked_shares + v1;
        let v2 = RoyaltyPoolStakeRegisteredEvent<T0>{
            pool_id       : v0,
            stake_id      : 0x2::object::id<0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool_stake::RoyaltyPoolStake>(arg1),
            shares        : v1,
            staked_shares : arg0.staked_shares,
        };
        0x2::event::emit<RoyaltyPoolStakeRegisteredEvent<T0>>(v2);
    }

    fun royalty(arg0: u64, arg1: u256, arg2: u256) : u64 {
        ((((arg0 as u256) * arg2 - arg1) / (1000000000000000000 as u256)) as u64)
    }

    public fun settle<T0>(arg0: &mut RoyaltyPool<T0>, arg1: &0x2::accumulator::AccumulatorRoot) : u64 {
        let v0 = 0x2::clock::timestamp_ms(0x2::clock::borrow());
        if (v0 == arg0.last_settled_at_ms) {
            return 0
        };
        arg0.last_settled_at_ms = v0;
        if (arg0.staked_shares == 0) {
            return 0
        };
        let v1 = 0x2ccb0ff53146ac5830f92c0c9f8e5260160705e1f15c7f6606340a1c94c2ab98::hikida::redeem_settled_balance<T0>(&mut arg0.id, arg1);
        let v2 = 0x2::balance::value<T0>(&v1);
        if (v2 == 0) {
            0x2::balance::destroy_zero<T0>(v1);
            return 0
        };
        fold<T0>(arg0, v1);
        v2
    }

    public fun share<T0>(arg0: RoyaltyPool<T0>) {
        0x2::transfer::share_object<RoyaltyPool<T0>>(arg0);
    }

    public fun staked_shares<T0>(arg0: &RoyaltyPool<T0>) : u64 {
        arg0.staked_shares
    }

    public fun unregister_stake<T0>(arg0: &mut RoyaltyPool<T0>, arg1: &mut 0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool_stake::RoyaltyPoolStake, arg2: &0x2::accumulator::AccumulatorRoot) : 0x2::balance::Balance<T0> {
        let v0 = 0x2::object::uid_to_inner(&arg0.id);
        assert!(0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool_stake::has_registration(arg1, v0), 2);
        settle<T0>(arg0, arg2);
        let (_, v2) = 0x2::vec_map::remove<0x2::object::ID, u256>(0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool_stake::registrations_mut(arg1), &v0);
        let v3 = 0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool_stake::value(arg1);
        let v4 = (v3 as u256) * arg0.cumulative_royalty_per_share - v2;
        let v5 = ((v4 / (1000000000000000000 as u256)) as u64);
        arg0.remainder = arg0.remainder + ((v4 % (1000000000000000000 as u256)) as u128);
        arg0.staked_shares = arg0.staked_shares - v3;
        let v6 = RoyaltyPoolStakeUnregisteredEvent<T0>{
            pool_id       : v0,
            stake_id      : 0x2::object::id<0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool_stake::RoyaltyPoolStake>(arg1),
            shares        : v3,
            value         : v5,
            balance       : 0x2::balance::value<T0>(&arg0.balance),
            staked_shares : arg0.staked_shares,
        };
        0x2::event::emit<RoyaltyPoolStakeUnregisteredEvent<T0>>(v6);
        0x2::balance::split<T0>(&mut arg0.balance, v5)
    }

    public fun work_id<T0>(arg0: &RoyaltyPool<T0>) : 0x2::object::ID {
        arg0.work_id
    }

    // decompiled from Move bytecode v7
}

