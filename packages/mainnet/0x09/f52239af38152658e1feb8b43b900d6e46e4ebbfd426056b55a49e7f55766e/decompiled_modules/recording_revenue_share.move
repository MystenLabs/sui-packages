module 0x9f52239af38152658e1feb8b43b900d6e46e4ebbfd426056b55a49e7f55766e::recording_revenue_share {
    struct RecordingRevenueShare has key {
        id: 0x2::object::UID,
        recording_id: 0x2::object::ID,
        composition_id: 0x2::object::ID,
        stake: 0x1::option::Option<0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool_stake::RoyaltyPoolStake>,
    }

    struct RecordingRevenueShareTerms has key {
        id: 0x2::object::UID,
        composition_id: 0x2::object::ID,
        rate: 0xc470410a4790a5a4a5af09599e3ffb5b2ed47433e265ce6f19c7160ab9ebb266::bps::BPS,
    }

    struct RecordingRevenueShareKey has copy, drop, store {
        dummy_field: bool,
    }

    struct RecordingRevenueShareTermsKey has copy, drop, store {
        dummy_field: bool,
    }

    struct RevenueShareRecordingKey has copy, drop, store {
        pos0: 0x2::object::ID,
    }

    struct RecordingRevenueShareCreatedEvent has copy, drop {
        revenue_share_id: 0x2::object::ID,
        recording_id: 0x2::object::ID,
        composition_id: 0x2::object::ID,
        rate_bps: u16,
        shares: u64,
        stake_id: 0x2::object::ID,
    }

    struct RecordingRevenueShareSweptEvent<phantom T0> has copy, drop {
        recording_id: 0x2::object::ID,
        composition_id: 0x2::object::ID,
        stake_id: 0x2::object::ID,
        value: u64,
    }

    struct RecordingRevenueShareStakeWithdrawnEvent has copy, drop {
        recording_id: 0x2::object::ID,
        composition_id: 0x2::object::ID,
        stake_id: 0x2::object::ID,
    }

    struct RecordingRevenueShareTermsCreatedEvent has copy, drop {
        terms_id: 0x2::object::ID,
        composition_id: 0x2::object::ID,
        rate_bps: u16,
    }

    struct RecordingRevenueShareTermsRateSetEvent has copy, drop {
        terms_id: 0x2::object::ID,
        composition_id: 0x2::object::ID,
        rate_bps: u16,
    }

    public fun derive_address(arg0: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording) : address {
        let v0 = RecordingRevenueShareKey{dummy_field: false};
        0x2::derived_object::derive_address<RecordingRevenueShareKey>(0x2::object::id<0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording>(arg0), v0)
    }

    public fun composition_id(arg0: &RecordingRevenueShare) : 0x2::object::ID {
        arg0.composition_id
    }

    public fun derive_terms_address(arg0: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::composition::Composition) : address {
        let v0 = RecordingRevenueShareTermsKey{dummy_field: false};
        0x2::derived_object::derive_address<RecordingRevenueShareTermsKey>(0x2::object::id<0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::composition::Composition>(arg0), v0)
    }

    public fun has_revenue_share(arg0: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording) : bool {
        let v0 = RecordingRevenueShareKey{dummy_field: false};
        0x2::derived_object::exists<RecordingRevenueShareKey>(0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::uid(arg0), v0)
    }

    public fun has_terms(arg0: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::composition::Composition) : bool {
        let v0 = RecordingRevenueShareTermsKey{dummy_field: false};
        0x2::derived_object::exists<RecordingRevenueShareTermsKey>(0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::composition::uid(arg0), v0)
    }

    public fun new(arg0: &mut RecordingRevenueShareTerms, arg1: &mut 0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording, arg2: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::RecordingAdminCap, arg3: &0x3eec857cdad5345932bc4a3f7f50729a4e4a77ccc155260de78d4b27fea1e972::issuance::Issuance, arg4: 0x3eec857cdad5345932bc4a3f7f50729a4e4a77ccc155260de78d4b27fea1e972::share::Share, arg5: 0xc470410a4790a5a4a5af09599e3ffb5b2ed47433e265ce6f19c7160ab9ebb266::bps::BPS, arg6: &mut 0x2::tx_context::TxContext) : RecordingRevenueShare {
        let v0 = RecordingRevenueShareKey{dummy_field: false};
        let v1 = 0x2::object::id<0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording>(arg1);
        let v2 = 0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::composition_id(arg1);
        assert!(arg0.composition_id == v2, 0);
        assert!(arg0.rate == arg5, 5);
        assert!(0x86d8e32bf32af246ce641fda3c054770f541e61715e652174b31ec6b168c95d3::recording_share::is_issuance(arg3, v1), 3);
        assert!(0x3eec857cdad5345932bc4a3f7f50729a4e4a77ccc155260de78d4b27fea1e972::share::issuance_id(&arg4) == 0x2::object::id<0x3eec857cdad5345932bc4a3f7f50729a4e4a77ccc155260de78d4b27fea1e972::issuance::Issuance>(arg3), 3);
        let v3 = 0x3eec857cdad5345932bc4a3f7f50729a4e4a77ccc155260de78d4b27fea1e972::share::value(&arg4);
        assert!(v3 == 0xc470410a4790a5a4a5af09599e3ffb5b2ed47433e265ce6f19c7160ab9ebb266::bps::apply(arg0.rate, 0x3eec857cdad5345932bc4a3f7f50729a4e4a77ccc155260de78d4b27fea1e972::issuance::supply(arg3)), 1);
        let v4 = 0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool_stake::new(arg4, arg6);
        let v5 = RecordingRevenueShare{
            id             : 0x2::derived_object::claim<RecordingRevenueShareKey>(0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::uid_mut(arg1, arg2), v0),
            recording_id   : v1,
            composition_id : v2,
            stake          : 0x1::option::some<0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool_stake::RoyaltyPoolStake>(v4),
        };
        let v6 = RevenueShareRecordingKey{pos0: v1};
        0x2::dynamic_field::add<RevenueShareRecordingKey, bool>(&mut arg0.id, v6, true);
        let v7 = RecordingRevenueShareCreatedEvent{
            revenue_share_id : 0x2::object::id<RecordingRevenueShare>(&v5),
            recording_id     : v1,
            composition_id   : v2,
            rate_bps         : 0xc470410a4790a5a4a5af09599e3ffb5b2ed47433e265ce6f19c7160ab9ebb266::bps::value(arg0.rate),
            shares           : v3,
            stake_id         : 0x2::object::id<0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool_stake::RoyaltyPoolStake>(&v4),
        };
        0x2::event::emit<RecordingRevenueShareCreatedEvent>(v7);
        v5
    }

    public fun share(arg0: RecordingRevenueShare) {
        0x2::transfer::share_object<RecordingRevenueShare>(arg0);
    }

    public fun new_terms(arg0: &mut 0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::composition::Composition, arg1: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::composition::CompositionAdminCap, arg2: 0xc470410a4790a5a4a5af09599e3ffb5b2ed47433e265ce6f19c7160ab9ebb266::bps::BPS) : RecordingRevenueShareTerms {
        let v0 = 0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::composition::uid_mut(arg0, arg1);
        assert!(0xc470410a4790a5a4a5af09599e3ffb5b2ed47433e265ce6f19c7160ab9ebb266::bps::value(arg2) > 0, 6);
        let v1 = 0x2::object::uid_to_inner(v0);
        let v2 = RecordingRevenueShareTermsKey{dummy_field: false};
        let v3 = RecordingRevenueShareTerms{
            id             : 0x2::derived_object::claim<RecordingRevenueShareTermsKey>(v0, v2),
            composition_id : v1,
            rate           : arg2,
        };
        let v4 = RecordingRevenueShareTermsCreatedEvent{
            terms_id       : 0x2::object::id<RecordingRevenueShareTerms>(&v3),
            composition_id : v1,
            rate_bps       : 0xc470410a4790a5a4a5af09599e3ffb5b2ed47433e265ce6f19c7160ab9ebb266::bps::value(arg2),
        };
        0x2::event::emit<RecordingRevenueShareTermsCreatedEvent>(v4);
        v3
    }

    public fun recording_id(arg0: &RecordingRevenueShare) : 0x2::object::ID {
        arg0.recording_id
    }

    public fun recording_revenue_share_terms_composition_id(arg0: &RecordingRevenueShareTerms) : 0x2::object::ID {
        arg0.composition_id
    }

    public fun recording_revenue_share_terms_has_recording(arg0: &RecordingRevenueShareTerms, arg1: 0x2::object::ID) : bool {
        let v0 = RevenueShareRecordingKey{pos0: arg1};
        0x2::dynamic_field::exists<RevenueShareRecordingKey>(&arg0.id, v0)
    }

    public fun recording_revenue_share_terms_rate(arg0: &RecordingRevenueShareTerms) : 0xc470410a4790a5a4a5af09599e3ffb5b2ed47433e265ce6f19c7160ab9ebb266::bps::BPS {
        arg0.rate
    }

    public fun register<T0>(arg0: &mut RecordingRevenueShare, arg1: &mut 0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool::RoyaltyPool<T0>, arg2: &0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool::RoyaltyPool<T0>, arg3: &0x2::accumulator::AccumulatorRoot) {
        assert!(0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool::work_id<T0>(arg2) == arg0.composition_id, 8);
        assert!(0x1::option::is_some<0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool_stake::RoyaltyPoolStake>(&arg0.stake), 2);
        0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool::register_stake<T0>(arg1, 0x1::option::borrow_mut<0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool_stake::RoyaltyPoolStake>(&mut arg0.stake), arg3);
    }

    public fun set_rate(arg0: &mut RecordingRevenueShareTerms, arg1: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::composition::CompositionAdminCap, arg2: 0xc470410a4790a5a4a5af09599e3ffb5b2ed47433e265ce6f19c7160ab9ebb266::bps::BPS) {
        assert!(0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::composition::composition_admin_cap_composition_id(arg1) == arg0.composition_id, 7);
        assert!(0xc470410a4790a5a4a5af09599e3ffb5b2ed47433e265ce6f19c7160ab9ebb266::bps::value(arg2) > 0, 6);
        if (arg0.rate == arg2) {
            return
        };
        arg0.rate = arg2;
        let v0 = RecordingRevenueShareTermsRateSetEvent{
            terms_id       : 0x2::object::id<RecordingRevenueShareTerms>(arg0),
            composition_id : arg0.composition_id,
            rate_bps       : 0xc470410a4790a5a4a5af09599e3ffb5b2ed47433e265ce6f19c7160ab9ebb266::bps::value(arg2),
        };
        0x2::event::emit<RecordingRevenueShareTermsRateSetEvent>(v0);
    }

    public fun share_terms(arg0: RecordingRevenueShareTerms) {
        0x2::transfer::share_object<RecordingRevenueShareTerms>(arg0);
    }

    public fun stake(arg0: &RecordingRevenueShare) : &0x1::option::Option<0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool_stake::RoyaltyPoolStake> {
        &arg0.stake
    }

    public fun sweep<T0>(arg0: &mut RecordingRevenueShare, arg1: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::composition::Composition, arg2: &mut 0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool::RoyaltyPool<T0>, arg3: &0x2::accumulator::AccumulatorRoot) : u64 {
        assert!(0x2::object::id<0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::composition::Composition>(arg1) == arg0.composition_id, 4);
        if (0x1::option::is_none<0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool_stake::RoyaltyPoolStake>(&arg0.stake)) {
            return 0
        };
        let v0 = 0x1::option::borrow_mut<0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool_stake::RoyaltyPoolStake>(&mut arg0.stake);
        if (!0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool_stake::has_registration(v0, 0x2::object::id<0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool::RoyaltyPool<T0>>(arg2))) {
            return 0
        };
        0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool::settle<T0>(arg2, arg3);
        let v1 = 0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool::claim_royalties<T0>(arg2, v0);
        let v2 = 0x2::balance::value<T0>(&v1);
        if (v2 == 0) {
            0x2::balance::destroy_zero<T0>(v1);
            return 0
        };
        0x2::balance::send_funds<T0>(v1, 0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool::derive_composition_pool_address<T0>(arg1));
        let v3 = RecordingRevenueShareSweptEvent<T0>{
            recording_id   : arg0.recording_id,
            composition_id : arg0.composition_id,
            stake_id       : 0x2::object::id<0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool_stake::RoyaltyPoolStake>(v0),
            value          : v2,
        };
        0x2::event::emit<RecordingRevenueShareSweptEvent<T0>>(v3);
        v2
    }

    public fun withdraw(arg0: &mut RecordingRevenueShare, arg1: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::composition::CompositionAdminCap) : 0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool_stake::RoyaltyPoolStake {
        assert!(0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::composition::composition_admin_cap_composition_id(arg1) == arg0.composition_id, 7);
        assert!(0x1::option::is_some<0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool_stake::RoyaltyPoolStake>(&arg0.stake), 2);
        let v0 = 0x1::option::extract<0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool_stake::RoyaltyPoolStake>(&mut arg0.stake);
        let v1 = RecordingRevenueShareStakeWithdrawnEvent{
            recording_id   : arg0.recording_id,
            composition_id : arg0.composition_id,
            stake_id       : 0x2::object::id<0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool_stake::RoyaltyPoolStake>(&v0),
        };
        0x2::event::emit<RecordingRevenueShareStakeWithdrawnEvent>(v1);
        v0
    }

    // decompiled from Move bytecode v7
}

