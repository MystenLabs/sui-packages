module 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::mining_sui {
    struct ArchivedWarehouse has store {
        reserve: 0x2::balance::Balance<0x2::sui::SUI>,
        static_budget: 0x2::balance::Balance<0x2::sui::SUI>,
        dynamic_pool: 0x2::balance::Balance<0x2::sui::SUI>,
        last_release_day: u64,
        day_effective: u64,
        day_static_budget: u64,
        last_effective_snapshot_day: u64,
        static_bps: u64,
        dynamic_bps: u64,
        ops_bps: u64,
        sealed_ms: u64,
        sealed_by: address,
    }

    struct MiningPool has key {
        id: 0x2::object::UID,
        reserve: 0x2::balance::Balance<0x2::sui::SUI>,
        dynamic_pool: 0x2::balance::Balance<0x2::sui::SUI>,
        static_budget: 0x2::balance::Balance<0x2::sui::SUI>,
        ops_reserve: 0x2::balance::Balance<0x2::sui::SUI>,
        claim_v1_reserve: 0x2::balance::Balance<0x2::sui::SUI>,
        claim_mcap_reserve: 0x2::balance::Balance<0x2::sui::SUI>,
        reverse_insurance: 0x2::balance::Balance<0x2::sui::SUI>,
        usd_e6_per_token: u64,
        quote_ms: u64,
        quote_key: vector<u8>,
        payable: 0x2::balance::Balance<0x2::sui::SUI>,
        day_effective: u64,
        day_static_budget: u64,
        last_effective_snapshot_day: u64,
        daily_release_bps: u64,
        levels: PoolLevels,
        total_static: u64,
        total_dynamic: u64,
        total_ops: u64,
        total_claim_fee: u64,
        participants: u64,
        member_order: 0x2::table::Table<0x2::object::ID, u64>,
        release_members: u64,
        last_snapshot_day: u64,
        active_cycle: address,
        last_joiner: address,
        last_release_day: u64,
        warehouse: WarehouseState,
    }

    struct PoolLevels has store {
        v1_area_usd: u64,
        v2_area_usd: u64,
        v3_area_usd: u64,
        v4_area_usd: u64,
        v5_area_usd: u64,
        v1_share_bps: u64,
        v2_share_bps: u64,
        v3_share_bps: u64,
        v4_share_bps: u64,
        v5_share_bps: u64,
    }

    struct WarehouseState has store {
        current_round: u64,
        current_sealed: bool,
        sealed_static_bps: u64,
        sealed_dynamic_bps: u64,
        sealed_ops_bps: u64,
        sealed_ms: u64,
        sealed_by: address,
        opened_ms: u64,
        opened_by: address,
        archived: 0x2::table::Table<u64, ArchivedWarehouse>,
    }

    struct WarehouseSealed has copy, drop {
        round: u64,
        operator: address,
        static_bps: u64,
        dynamic_bps: u64,
        ops_bps: u64,
        at_ms: u64,
    }

    struct WarehouseOpened has copy, drop {
        round: u64,
        operator: address,
        at_ms: u64,
    }

    struct MinerPosition has store, key {
        id: 0x2::object::UID,
        owner: address,
        vault_share_id: 0x2::object::ID,
        principal: u64,
        principal_usd: u64,
        claimed_usd: u64,
        entry_price_e6: u64,
        fraction: u64,
        pool_principal: u64,
        claimed_gross: u64,
        claimed: u64,
        level: u8,
        exit_x100: u64,
        exited: bool,
        insurance_exited: bool,
        pending_static: u64,
        pending_dynamic: u64,
        valid_invites: u64,
        holding_usd: u64,
        network_usd: u64,
        small_area_usd: u64,
        referrer: address,
        warehouse_round: u64,
        pool_round: u64,
        next_opened: bool,
        newbie_days_left: u64,
        last_settled_day: u64,
        last_dynamic_release_day: u64,
        member_number: u64,
        source_day: u64,
    }

    struct JoinedEvent has copy, drop {
        user: address,
        amount: u64,
        pool_principal: u64,
        level: u8,
    }

    struct SharedPositionCreated has copy, drop {
        owner: address,
        position_id: 0x2::object::ID,
        share_id: 0x2::object::ID,
        round: u64,
    }

    struct PositionMigrated has copy, drop {
        owner: address,
        old_position_id: 0x2::object::ID,
        new_position_id: 0x2::object::ID,
        share_id: 0x2::object::ID,
    }

    struct RewardCredited has copy, drop {
        owner: address,
        position_id: 0x2::object::ID,
        static_base: u64,
        newbie_bonus: u64,
        referral_bonus: u64,
        dynamic_reward: u64,
        reverse_compensation: u64,
    }

    struct ClaimedEvent has copy, drop {
        user: address,
        gross: u64,
        fee: u64,
        net: u64,
        to_v1: u64,
        to_mcap: u64,
        to_reverse: u64,
    }

    struct DailyReleaseEvent has copy, drop {
        total: u64,
        to_ops: u64,
        to_static: u64,
        to_dynamic: u64,
        daily_release_bps: u64,
    }

    struct WarehouseKey has copy, drop, store {
        dummy_field: bool,
    }

    struct WarehouseGrant has drop, store {
        operator: address,
        max_static: u64,
        max_dynamic: u64,
        max_ops: u64,
    }

    struct WarehouseAccessChanged has copy, drop {
        pool: 0x2::object::ID,
        operator: address,
        max_static: u64,
        max_dynamic: u64,
        max_ops: u64,
    }

    struct OwnerProof {
        owner: address,
        pool: 0x2::object::ID,
        shares: vector<0x2::object::ID>,
        principal: u128,
    }

    struct UsdcQuoteUpdated has copy, drop {
        pool: 0x2::object::ID,
        price_e6: u64,
        observed_ms: u64,
    }

    struct UsdcValuation has copy, drop {
        share: 0x2::object::ID,
        deposit: bool,
        sui_mist: u64,
        price_e6: u64,
        observed_ms: u64,
        principal_usdc_e9: u64,
        claimed_usdc_e9: u64,
        fraction: u64,
    }

    struct QuoteAuthorityChanged has copy, drop {
        pool: 0x2::object::ID,
        public_key: vector<u8>,
    }

    struct DynamicCycle has key {
        id: 0x2::object::UID,
        pool: 0x2::object::ID,
        period: u64,
        expected_members: u64,
        observed: u64,
        opened_by: address,
        sealed: bool,
        budget: vector<u64>,
        thresholds: vector<u64>,
        counts: vector<u64>,
        performance: vector<u64>,
        rows: 0x2::table::Table<0x2::object::ID, MemberPerformance>,
        applied_count: u64,
        qualifying_count: u64,
        finalized: bool,
    }

    struct MemberPerformance has store {
        position_id: 0x2::object::ID,
        level: u8,
        area_usd: u64,
        evidence_digest: vector<u8>,
        applied: bool,
    }

    struct CycleReviewCap has key {
        id: 0x2::object::UID,
    }

    struct CycleSigned has copy, drop {
        cycle: 0x2::object::ID,
        pool: 0x2::object::ID,
        period: u64,
        members: u64,
        signer: address,
    }

    struct DynamicApplied has copy, drop {
        cycle: 0x2::object::ID,
        share: 0x2::object::ID,
        position: 0x2::object::ID,
        period: u64,
        gross: u64,
    }

    struct CycleOwnerKey has copy, drop, store {
        owner: address,
    }

    struct CycleOwner has store {
        principal: u128,
        count: u64,
        area: u64,
        level: u8,
    }

    struct MemberSourceSubmitted has copy, drop {
        cycle: 0x2::object::ID,
        position: 0x2::object::ID,
        owner: address,
        area: u64,
        evidence_digest: vector<u8>,
    }

    struct NodeSeat has store, key {
        id: 0x2::object::UID,
        owner: address,
        claimed_usd: u64,
        cap_usd: u64,
    }

    struct NodeRegistryKey has copy, drop, store {
        dummy_field: bool,
    }

    struct NodeFractionKey has copy, drop, store {
        dummy_field: bool,
    }

    struct NodeRegistry has store {
        seats: 0x2::table::Table<address, 0x2::object::ID>,
        unfinished: u64,
    }

    struct DailyOperatorKey has copy, drop, store {
        dummy_field: bool,
    }

    struct DailyOperator has drop, store {
        account: address,
        config: 0x2::object::ID,
        round: u64,
        until_ms: u64,
        max_release: u64,
        ops: address,
        key: vector<u8>,
        ops_bps: u64,
        static_bps: u64,
        dynamic_bps: u64,
        direct_bps: u64,
    }

    struct DailyAuthorizationChanged has copy, drop {
        pool: 0x2::object::ID,
        account: address,
        until_ms: u64,
        max_release: u64,
    }

    struct DailyRoster {
        pool: 0x2::object::ID,
        day: u64,
        seen: u64,
        effective: u64,
        eligible: vector<0x2::object::ID>,
        owners: vector<address>,
        shares: vector<0x2::object::ID>,
        paying: bool,
    }

    struct NoActiveReferrer has copy, drop {
        position_id: 0x2::object::ID,
        referrer: address,
        day: u64,
    }

    struct MemberBook has drop {
        pool: 0x2::object::ID,
        round: u64,
        seen: u64,
        owners: vector<address>,
        refs: vector<address>,
        amounts: vector<u64>,
        shares: vector<0x2::object::ID>,
    }

    struct ReferralGap has copy, drop, store {
        child: address,
    }

    struct GapConfirmed has copy, drop {
        pool: 0x2::object::ID,
        child: address,
        parent: address,
    }

    struct GradeUpdated has copy, drop {
        position_id: 0x2::object::ID,
        owner: address,
        level: u8,
        area: u64,
        network: u64,
    }

    struct FirstAdvanceKey has copy, drop, store {
        dummy_field: bool,
    }

    struct FirstPeriodFunded has copy, drop {
        pool: 0x2::object::ID,
        day: u64,
        basis: u64,
        supplemental: bool,
    }

    struct DividendKey has copy, drop, store {
        dummy_field: bool,
    }

    struct DividendGrant has drop, store {
        account: address,
        vault: 0x2::object::ID,
        round: u64,
        processed: u64,
    }

    struct DividendPermission has copy, drop {
        pool: 0x2::object::ID,
        vault: 0x2::object::ID,
        account: address,
        round: u64,
    }

    struct GradeCredit has copy, drop {
        pool: 0x2::object::ID,
        day: u64,
        position: 0x2::object::ID,
        owner: address,
        level: u8,
        area: u64,
        gross: u64,
    }

    struct DividendClosed has copy, drop {
        pool: 0x2::object::ID,
        day: u64,
        members: u64,
        budget: u64,
        credited: u64,
        static_left: u64,
        to_hashi: u64,
        vault: 0x2::object::ID,
    }

    struct DividendBatch {
        book: MemberBook,
        day: u64,
        end: u64,
        skip: u64,
        budget: u64,
        paid: u64,
        index: u64,
        locked: bool,
        users: vector<address>,
        levels: vector<u8>,
        areas: vector<u64>,
        teams: vector<u64>,
        weights: vector<u64>,
        left: vector<u64>,
        stakes: vector<u64>,
        eligible: vector<bool>,
    }

    struct WithdrawalPolicy has store {
        config: 0x2::object::ID,
        reviewer: address,
        limit_e9: u64,
        revision: u64,
        quote_key: vector<u8>,
        quote_ms: u64,
    }

    struct WithdrawalRulesChanged has copy, drop {
        pool: 0x2::object::ID,
        reviewer: address,
        limit_e9: u64,
        revision: u64,
        actor: address,
    }

    struct WithdrawalLock has copy, drop, store {
        share: 0x2::object::ID,
    }

    struct WithdrawalRequest has key {
        id: 0x2::object::UID,
        pool: 0x2::object::ID,
        share: 0x2::object::ID,
        owner: address,
        gross: u64,
        price_e6: u64,
        requested_ms: u64,
        revision: u64,
    }

    struct WithdrawalEvent has copy, drop {
        pool: 0x2::object::ID,
        share: 0x2::object::ID,
        owner: address,
        actor: address,
        request: 0x2::object::ID,
        status: u8,
        gross: u64,
        net: u64,
        price_e6: u64,
        revision: u64,
    }

    public(friend) fun join(arg0: &mut MiningPool, arg1: &mut 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::InsuranceVault, arg2: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg3: 0x2::coin::Coin<0x2::sui::SUI>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : (MinerPosition, 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::VaultShare) {
        join_internal(arg0, arg1, arg2, arg3, arg4, true, arg5)
    }

    public fun exit_x100() : u64 {
        230
    }

    public fun accrue_static_day(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut MinerPosition, arg2: &mut MiningPool, arg3: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg4: &0x2::clock::Clock) {
        assert!(!is_exited(arg1), 6);
        assert!(arg1.referrer == @0x0, 11);
        let (_, _) = credit_static_for_day(arg3, arg1, arg2, arg4);
    }

    public fun accrue_static_with_referral(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg2: &mut MinerPosition, arg3: &mut MinerPosition, arg4: &mut MiningPool, arg5: &0x2::clock::Clock) {
        assert!(!is_exited(arg2), 6);
        assert!(arg2.referrer != @0x0 && arg3.owner == arg2.referrer, 11);
        let (v0, v1) = credit_static_for_day(arg1, arg2, arg4, arg5);
        if (v0 == 0) {
            return
        };
        pay_referral_from_dynamic(arg1, arg2, arg3, arg4, v1);
    }

    public fun add_active_share(arg0: &mut OwnerProof, arg1: &MiningPool, arg2: &MinerPosition) {
        let v0 = if (0x2::object::id<MiningPool>(arg1) == arg0.pool) {
            if (arg2.owner == arg0.owner) {
                !is_exited(arg2)
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 12);
        assert!(0x2::table::contains<0x2::object::ID, u64>(&arg1.member_order, arg2.vault_share_id) && !0x1::vector::contains<0x2::object::ID>(&arg0.shares, &arg2.vault_share_id), 12);
        0x1::vector::push_back<0x2::object::ID>(&mut arg0.shares, arg2.vault_share_id);
        arg0.principal = arg0.principal + (arg2.principal_usd as u128);
    }

    public fun advance_first_six(arg0: &mut MiningPool, arg1: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg2: &mut MinerPosition, arg3: &mut MinerPosition, arg4: &mut MinerPosition, arg5: &mut MinerPosition, arg6: &mut MinerPosition, arg7: &mut MinerPosition, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) {
        let v0 = if (0x2::object::id_address<MiningPool>(arg0) == @0x9ec2a405509dad1ad303e1033fbdf963358c7e575d6fec26e346d635afd6e109) {
            if (0x2::object::id_address<0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig>(arg1) == @0x1b3226dfc1334326cbbccdf369f600951b39aa9d88a8ef162c7bf043b9611e1c) {
                if (0x2::tx_context::sender(arg9) == @0xdf235c517a2fec126fb2ff6df917c3ce7c1d09f37730bea187c690f70d7cad61) {
                    if (0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::ops_wallet(arg1) == @0x4d7831dc4ca314e752025525bb94b68c0dbdee95179692ccb64d13a1f5851ae0) {
                        arg2.referrer == @0x19aae207f0509c6ad8d737c3b1b80677b7d158a778d940cab97e2ee332f7a1eb
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 621);
        first_six(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9);
    }

    public fun allocate_dynamic(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut MiningPool, arg2: &mut MinerPosition, arg3: u64) {
        abort 12
    }

    public fun allocate_dynamic_for_member(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg2: &mut MiningPool, arg3: &mut MinerPosition, arg4: u64, arg5: u64, arg6: u64) {
        abort 12
    }

    public fun allocate_signed_cycle_member(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut MiningPool, arg2: &mut MinerPosition, arg3: &mut DynamicCycle, arg4: &0x2::clock::Clock) {
        check_time(live_ms(arg1), arg4);
        let v0 = if (arg3.pool == 0x2::object::id<MiningPool>(arg1)) {
            if (arg3.period == arg1.last_release_day) {
                arg3.sealed
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 12);
        let v1 = arg2.vault_share_id;
        let v2 = CycleOwnerKey{owner: arg2.owner};
        let v3 = 0x2::dynamic_field::borrow<CycleOwnerKey, CycleOwner>(&arg3.id, v2);
        let v4 = 0x2::table::borrow_mut<0x2::object::ID, MemberPerformance>(&mut arg3.rows, v1);
        assert!(v4.position_id == 0x2::object::id<MinerPosition>(arg2), 12);
        assert!(!v4.applied && arg2.last_dynamic_release_day < arg3.period, 7);
        let v5 = if (v3.level > 0) {
            if (!is_exited(arg2)) {
                v4.area_usd == v3.area
            } else {
                false
            }
        } else {
            false
        };
        assert!(v5, 6);
        v4.level = v3.level;
        let v6 = (v4.level as u64);
        let (_, _, v9) = same_level_member_share(*0x1::vector::borrow<u64>(&arg3.budget, v6), *0x1::vector::borrow<u64>(&arg3.counts, v6), v4.area_usd, *0x1::vector::borrow<u64>(&arg3.performance, v6));
        let v10 = remaining_gross_credit(arg2, arg1, arg2.pending_static + arg2.pending_dynamic);
        let v11 = if (v9 > v10) {
            v10
        } else {
            v9
        };
        assert!(v11 > 0 && 0x2::balance::value<0x2::sui::SUI>(&arg1.dynamic_pool) >= v11, 3);
        v4.applied = true;
        arg2.last_dynamic_release_day = arg3.period;
        0x2::balance::join<0x2::sui::SUI>(&mut arg1.payable, 0x2::balance::split<0x2::sui::SUI>(&mut arg1.dynamic_pool, v11));
        arg2.pending_dynamic = arg2.pending_dynamic + v11;
        arg3.applied_count = arg3.applied_count + 1;
        emit_reward(arg2, 0, 0, 0, v11, 0);
        let v12 = DynamicApplied{
            cycle    : 0x2::object::id<DynamicCycle>(arg3),
            share    : v1,
            position : 0x2::object::id<MinerPosition>(arg2),
            period   : arg3.period,
            gross    : v11,
        };
        0x2::event::emit<DynamicApplied>(v12);
    }

    public fun apply_quote(arg0: &mut MiningPool, arg1: u64, arg2: u64, arg3: vector<u8>, arg4: &0x2::clock::Clock) {
        let v0 = live_key(arg0);
        verify_quote(&v0, 0x2::object::id<MiningPool>(arg0), arg1, arg2, &arg3);
        check_time(arg2, arg4);
        if (live_ms(arg0) == arg2 && arg0.usd_e6_per_token == arg1) {
            return
        };
        update_quote(arg0, arg1, arg2, arg4);
    }

    public fun approve_withdrawal(arg0: &mut MiningPool, arg1: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg2: &mut MinerPosition, arg3: WithdrawalRequest, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        let v0 = rules(arg0);
        assert!(0x2::tx_context::sender(arg7) == v0.reviewer && arg4 == v0.revision, 802);
        validate_withdrawal(arg0, arg1, arg2, arg6);
        let v1 = if (arg2.owner == arg3.owner) {
            if (arg2.vault_share_id == arg3.share) {
                if (arg2.pending_static + arg2.pending_dynamic >= arg3.gross) {
                    arg0.usd_e6_per_token == arg5
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 801);
        let v2 = capped(arg0, arg1, arg2, arg3.gross);
        assert!(v2 > 0, 3);
        let v3 = consume_order(arg0, arg3);
        pay_to_owner(arg0, arg1, arg2, v2, v3, 2, arg7);
    }

    public fun authorize_recurring(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut MiningPool, arg2: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg3: address) {
        let (v0, v1, v2, v3) = 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::daily_release(arg2);
        let (_, v5, _, _) = 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::rewards(arg2);
        let v8 = if (arg3 != @0x0) {
            if (v0 == 442) {
                if (v1 == 100) {
                    if (v2 == 160) {
                        if (v3 == 182) {
                            v5 == 2000
                        } else {
                            false
                        }
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v8, 620);
        grant_operator(arg1, arg2, arg3, 0, 0);
    }

    public fun begin_cycle(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut MiningPool, arg2: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg3: &mut 0x2::tx_context::TxContext) {
        let v0 = arg1.last_release_day;
        assert!(v0 > arg1.last_snapshot_day && arg1.release_members > 0, 7);
        arg1.last_snapshot_day = v0;
        let (v1, v2, v3, v4, v5, _, _, _, _, _) = 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::levels(arg2);
        let v11 = vector[0];
        let v12 = 1;
        while (v12 <= 5) {
            0x1::vector::push_back<u64>(&mut v11, level_pool_amount(arg1, arg2, v12));
            v12 = v12 + 1;
        };
        let v13 = 0x2::object::new(arg3);
        arg1.active_cycle = 0x2::object::uid_to_address(&v13);
        let v14 = 0x1::vector::empty<u64>();
        let v15 = &mut v14;
        0x1::vector::push_back<u64>(v15, v1);
        0x1::vector::push_back<u64>(v15, v2);
        0x1::vector::push_back<u64>(v15, v3);
        0x1::vector::push_back<u64>(v15, v4);
        0x1::vector::push_back<u64>(v15, v5);
        let v16 = DynamicCycle{
            id               : v13,
            pool             : 0x2::object::id<MiningPool>(arg1),
            period           : v0,
            expected_members : arg1.release_members,
            observed         : 0,
            opened_by        : 0x2::tx_context::sender(arg3),
            sealed           : false,
            budget           : v11,
            thresholds       : v14,
            counts           : vector[0, 0, 0, 0, 0, 0],
            performance      : vector[0, 0, 0, 0, 0, 0],
            rows             : 0x2::table::new<0x2::object::ID, MemberPerformance>(arg3),
            applied_count    : 0,
            qualifying_count : 0,
            finalized        : false,
        };
        0x2::transfer::share_object<DynamicCycle>(v16);
    }

    fun budget_snapshot_ready(arg0: &MiningPool) : bool {
        if (arg0.day_effective > 0) {
            if (arg0.last_effective_snapshot_day == arg0.last_release_day) {
                arg0.last_release_day > 0
            } else {
                false
            }
        } else {
            false
        }
    }

    fun calc_level_by_area(arg0: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg1: u64) : u8 {
        let (v0, v1, v2, v3, v4, _, _, _, _, _) = 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::levels(arg0);
        if (arg1 >= v4) {
            5
        } else if (arg1 >= v3) {
            4
        } else if (arg1 >= v2) {
            3
        } else if (arg1 >= v1) {
            2
        } else if (arg1 >= v0) {
            1
        } else {
            0
        }
    }

    fun cap_usd(arg0: &MinerPosition) : u64 {
        mul_div(arg0.principal_usd, arg0.exit_x100, 100)
    }

    fun capped(arg0: &MiningPool, arg1: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg2: &MinerPosition, arg3: u64) : u64 {
        let v0 = remaining_net_tokens(arg2, arg0);
        let (_, _, _, _, v5) = split_claim_fee(arg1, arg3);
        if (v5 <= v0) {
            arg3
        } else {
            let v7 = 0;
            while (arg3 - v7 > 1) {
                let v8 = v7 + (arg3 - v7) / 2;
                let (_, _, _, _, v13) = split_claim_fee(arg1, v8);
                if (v13 <= v0) {
                    v7 = v8;
                    continue
                };
                arg3 = v8;
            };
            assert!(v0 > 0, 3);
            v7
        }
    }

    fun check_daily_operator(arg0: &MiningPool, arg1: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) {
        check_operator(arg0, arg1, arg2, arg3);
        assert!(0x2::clock::timestamp_ms(arg2) % 86400000 < 1800000, 620);
    }

    fun check_operator(arg0: &MiningPool, arg1: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) {
        let v0 = DailyOperatorKey{dummy_field: false};
        assert!(0x2::dynamic_field::exists<DailyOperatorKey>(&arg0.id, v0), 620);
        let v1 = 0x2::dynamic_field::borrow<DailyOperatorKey, DailyOperator>(&arg0.id, v0);
        let (_, v3, v4, v5) = 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::daily_release(arg1);
        let (_, v7, _, _) = 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::rewards(arg1);
        check_terms(arg1);
        check_time(live_ms(arg0), arg2);
        let v10 = if (v1.account == 0x2::tx_context::sender(arg3)) {
            if (v1.until_ms == 0 || 0x2::clock::timestamp_ms(arg2) < v1.until_ms) {
                if (v1.round == arg0.warehouse.current_round) {
                    if (v1.config == 0x2::object::id<0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig>(arg1)) {
                        if (v1.ops == 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::ops_wallet(arg1)) {
                            if (v1.key == live_key(arg0)) {
                                if (v1.ops_bps == v3) {
                                    if (v1.static_bps == v4) {
                                        if (v1.dynamic_bps == v5) {
                                            if (v1.direct_bps == v7) {
                                                if (!arg0.warehouse.current_sealed) {
                                                    arg0.active_cycle == @0x0
                                                } else {
                                                    false
                                                }
                                            } else {
                                                false
                                            }
                                        } else {
                                            false
                                        }
                                    } else {
                                        false
                                    }
                                } else {
                                    false
                                }
                            } else {
                                false
                            }
                        } else {
                            false
                        }
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v10, 620);
    }

    public fun check_payout(arg0: &0x2::coin::Coin<0x2::sui::SUI>, arg1: u64) {
        assert!(0x2::coin::value<0x2::sui::SUI>(arg0) == arg1, 505);
    }

    public fun check_quote(arg0: &MiningPool, arg1: u64, arg2: &0x2::clock::Clock) {
        check_time(live_ms(arg0), arg2);
        assert!(arg1 > 0 && arg0.usd_e6_per_token == arg1, 505);
    }

    public fun check_roster(arg0: &MiningPool, arg1: u64, arg2: u64, arg3: u64) {
        let v0 = if (arg0.warehouse.current_round == arg1) {
            if (arg0.participants == arg2) {
                arg0.last_release_day == arg3
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 505);
    }

    public fun check_terms(arg0: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig) {
        let (v0, v1, v2) = 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::fund_alloc(arg0);
        let (_, v4, v5, v6) = 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::claim_rules(arg0);
        let v7 = if (0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::exit_x100(arg0) == 230) {
            if (v0 == 4500) {
                if (v1 == 5000) {
                    if (v2 == 500) {
                        if (v4 == 300) {
                            if (v5 == 300) {
                                v6 == 400
                            } else {
                                false
                            }
                        } else {
                            false
                        }
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v7, 505);
    }

    fun check_time(arg0: u64, arg1: &0x2::clock::Clock) {
        let v0 = 0x2::clock::timestamp_ms(arg1);
        let v1 = if (arg0 > 0) {
            if (arg0 <= v0) {
                v0 - arg0 <= 60000
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 504);
    }

    fun check_warehouse_operator(arg0: &MiningPool, arg1: u64, arg2: &0x2::tx_context::TxContext) : &WarehouseGrant {
        let v0 = WarehouseKey{dummy_field: false};
        assert!(0x2::dynamic_field::exists<WarehouseKey>(&arg0.id, v0), 501);
        let v1 = 0x2::dynamic_field::borrow<WarehouseKey, WarehouseGrant>(&arg0.id, v0);
        assert!(v1.operator == 0x2::tx_context::sender(arg2), 501);
        assert!(arg0.warehouse.current_round == arg1, 502);
        v1
    }

    public fun claim(arg0: &mut MiningPool, arg1: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg2: &mut MinerPosition, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0x2::sui::SUI> {
        check_time(live_ms(arg0), arg3);
        claim_internal(arg0, arg1, arg2, true, arg4)
    }

    public fun claim_and_exit_vault(arg0: &mut MiningPool, arg1: &mut 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::InsuranceVault, arg2: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg3: &mut MinerPosition, arg4: &mut 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::VaultShare, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<0x2::sui::SUI>, 0x2::coin::Coin<0x2::sui::SUI>) {
        check_time(live_ms(arg0), arg5);
        assert!(arg3.owner == 0x2::tx_context::sender(arg6), 2);
        let v0 = claim_internal(arg0, arg2, arg3, false, arg6);
        (v0, exit_vault_at(arg1, arg2, arg3, arg4, arg0, arg5, arg6))
    }

    public fun claim_fee_bps() : u64 {
        1000
    }

    public fun claim_fee_split_bps() : (u64, u64, u64) {
        (300, 300, 400)
    }

    fun claim_internal(arg0: &mut MiningPool, arg1: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg2: &mut MinerPosition, arg3: bool, arg4: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0x2::sui::SUI> {
        assert!(!enabled(arg0), 800);
        assert!(arg2.owner == 0x2::tx_context::sender(arg4), 2);
        assert!(!arg2.exited && !arg2.insurance_exited, 6);
        let v0 = arg2.pending_static + arg2.pending_dynamic;
        assert!(v0 > 0, 3);
        assert!(0x2::table::contains<0x2::object::ID, u64>(&arg0.member_order, arg2.vault_share_id), 9);
        let v1 = capped(arg0, arg1, arg2, v0);
        pay_claim(arg0, arg1, arg2, v1, arg4)
    }

    public fun claim_mcap_balance(arg0: &MiningPool) : u64 {
        0x2::balance::value<0x2::sui::SUI>(&arg0.claim_mcap_reserve)
    }

    public fun claim_v1_balance(arg0: &MiningPool) : u64 {
        0x2::balance::value<0x2::sui::SUI>(&arg0.claim_v1_reserve)
    }

    fun claimed_fraction(arg0: &MinerPosition, arg1: &MiningPool) : u64 {
        arg0.fraction
    }

    fun complete_book(arg0: &MemberBook, arg1: &MiningPool, arg2: &MinerPosition) {
        let v0 = if (arg0.pool == 0x2::object::id<MiningPool>(arg1)) {
            if (arg0.round == arg1.warehouse.current_round) {
                if (arg0.seen == arg1.participants) {
                    if (0x1::vector::contains<0x2::object::ID>(&arg0.shares, &arg2.vault_share_id)) {
                        !is_exited(arg2)
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 620);
    }

    public fun configure_quote_key(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut MiningPool, arg2: vector<u8>) {
        assert!(0x1::vector::length<u8>(&arg2) == 32 || 0x1::vector::is_empty<u8>(&arg2), 506);
        if (enabled(arg1)) {
            let v0 = rules_mut(arg1);
            v0.quote_key = arg2;
            v0.quote_ms = 0;
        } else {
            arg1.quote_key = arg2;
            arg1.quote_ms = 0;
        };
        arg1.usd_e6_per_token = 0;
        let v1 = QuoteAuthorityChanged{
            pool       : 0x2::object::id<MiningPool>(arg1),
            public_key : arg2,
        };
        0x2::event::emit<QuoteAuthorityChanged>(v1);
    }

    fun configured_static_on_pool_bps(arg0: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig) : u64 {
        let (v0, _, _, _) = 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::rewards(arg0);
        v0
    }

    public fun confirm_gap(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut MiningPool, arg2: address, arg3: address) {
        let v0 = ReferralGap{child: arg2};
        let v1 = if (arg2 != @0x0) {
            if (arg2 != arg3) {
                !0x2::dynamic_field::exists<ReferralGap>(&arg1.id, v0)
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 620);
        0x2::dynamic_field::add<ReferralGap, address>(&mut arg1.id, v0, arg3);
        let v2 = GapConfirmed{
            pool   : 0x2::object::id<MiningPool>(arg1),
            child  : arg2,
            parent : arg3,
        };
        0x2::event::emit<GapConfirmed>(v2);
    }

    fun consume_order(arg0: &mut MiningPool, arg1: WithdrawalRequest) : 0x2::object::ID {
        let WithdrawalRequest {
            id           : v0,
            pool         : v1,
            share        : v2,
            owner        : _,
            gross        : _,
            price_e6     : _,
            requested_ms : _,
            revision     : _,
        } = arg1;
        let v8 = v0;
        let v9 = WithdrawalLock{share: v2};
        let v10 = 0x2::dynamic_field::remove<WithdrawalLock, 0x2::object::ID>(&mut arg0.id, v9);
        assert!(v1 == 0x2::object::id<MiningPool>(arg0) && v10 == 0x2::object::uid_to_inner(&v8), 801);
        0x2::object::delete(v8);
        v10
    }

    fun credit_for_period(arg0: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg1: &mut MinerPosition, arg2: &mut MiningPool, arg3: u64) : (u64, u64) {
        if (arg2.last_release_day > 0) {
            assert!(budget_snapshot_ready(arg2), 13);
        };
        assert!(arg3 > arg1.last_settled_day, 7);
        arg1.last_settled_day = arg1.last_settled_day + 1;
        let v0 = budget_snapshot_ready(arg2);
        let v1 = if (v0) {
            static_share_from_budget(arg2, arg1.pool_principal)
        } else {
            static_daily_for_pool_principal(arg0, arg1.pool_principal)
        };
        let v2 = v1;
        let v3 = 0;
        if (!v0 && arg1.newbie_days_left > 0) {
            let v4 = newbie_hashpower_bonus(arg0, arg1.pool_principal);
            v3 = v4;
            v2 = v1 + v4;
            arg1.newbie_days_left = arg1.newbie_days_left - 1;
        } else if (v0 && arg1.newbie_days_left > 0) {
            arg1.newbie_days_left = arg1.newbie_days_left - 1;
        };
        let v5 = remaining_gross_credit(arg1, arg2, arg1.pending_static + arg1.pending_dynamic);
        let v6 = if (v2 > v5) {
            v5
        } else {
            v2
        };
        let v7 = v6;
        if (v6 == 0) {
            return (0, 0)
        };
        if (v0) {
            let v8 = 0x2::balance::value<0x2::sui::SUI>(&arg2.static_budget);
            if (v6 > v8) {
                v7 = v8;
            };
            if (v7 > 0) {
                0x2::balance::join<0x2::sui::SUI>(&mut arg2.payable, 0x2::balance::split<0x2::sui::SUI>(&mut arg2.static_budget, v7));
            };
        };
        if (v7 == 0) {
            return (0, 0)
        };
        arg1.pending_static = arg1.pending_static + v7;
        arg2.total_static = arg2.total_static + v7;
        let v9 = if (v0) {
            v7
        } else {
            referral_eligible_static(v2 - v3, v7)
        };
        let v10 = if (v7 > v9) {
            v7 - v9
        } else {
            0
        };
        emit_reward(arg1, v9, v10, 0, 0, 0);
        (v7, v9)
    }

    fun credit_static_for_day(arg0: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg1: &mut MinerPosition, arg2: &mut MiningPool, arg3: &0x2::clock::Clock) : (u64, u64) {
        check_time(live_ms(arg2), arg3);
        if (arg1.pool_round != arg2.warehouse.current_round) {
            return credit_static_from_archived(arg0, arg1, arg2, arg3)
        };
        credit_for_period(arg0, arg1, arg2, 0x2::clock::timestamp_ms(arg3) / 86400000)
    }

    fun credit_static_from_archived(arg0: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg1: &mut MinerPosition, arg2: &mut MiningPool, arg3: &0x2::clock::Clock) : (u64, u64) {
        assert!(0x2::table::contains<u64, ArchivedWarehouse>(&arg2.warehouse.archived, arg1.pool_round), 16);
        let v0 = 0x2::table::borrow<u64, ArchivedWarehouse>(&arg2.warehouse.archived, arg1.pool_round);
        let v1 = if (v0.day_effective > 0) {
            if (v0.last_effective_snapshot_day == v0.last_release_day) {
                v0.last_release_day > 0
            } else {
                false
            }
        } else {
            false
        };
        if (v0.last_release_day > 0) {
            assert!(v1, 13);
        };
        assert!(0x2::clock::timestamp_ms(arg3) / 86400000 > arg1.last_settled_day, 7);
        arg1.last_settled_day = arg1.last_settled_day + 1;
        let v2 = if (v1) {
            mul_div(v0.day_static_budget, arg1.pool_principal, v0.day_effective)
        } else {
            static_daily_for_pool_principal(arg0, arg1.pool_principal)
        };
        let v3 = v2;
        let v4 = 0;
        if (!v1 && arg1.newbie_days_left > 0) {
            let v5 = newbie_hashpower_bonus(arg0, arg1.pool_principal);
            v4 = v5;
            v3 = v2 + v5;
            arg1.newbie_days_left = arg1.newbie_days_left - 1;
        } else if (v1 && arg1.newbie_days_left > 0) {
            arg1.newbie_days_left = arg1.newbie_days_left - 1;
        };
        let v6 = remaining_gross_credit(arg1, arg2, arg1.pending_static + arg1.pending_dynamic);
        let v7 = if (v3 > v6) {
            v6
        } else {
            v3
        };
        let v8 = v7;
        if (v7 == 0) {
            return (0, 0)
        };
        if (v1) {
            let v9 = 0x2::table::borrow_mut<u64, ArchivedWarehouse>(&mut arg2.warehouse.archived, arg1.pool_round);
            let v10 = 0x2::balance::value<0x2::sui::SUI>(&v9.static_budget);
            if (v7 > v10) {
                v8 = v10;
            };
            let v11 = if (v8 > 0) {
                0x2::balance::split<0x2::sui::SUI>(&mut v9.static_budget, v8)
            } else {
                0x2::balance::zero<0x2::sui::SUI>()
            };
            if (v8 > 0) {
                0x2::balance::join<0x2::sui::SUI>(&mut arg2.payable, v11);
            } else {
                0x2::balance::destroy_zero<0x2::sui::SUI>(v11);
            };
        };
        if (v8 == 0) {
            return (0, 0)
        };
        arg1.pending_static = arg1.pending_static + v8;
        arg2.total_static = arg2.total_static + v8;
        let v12 = if (v1) {
            v8
        } else {
            referral_eligible_static(v3 - v4, v8)
        };
        let v13 = if (v8 > v12) {
            v8 - v12
        } else {
            0
        };
        emit_reward(arg1, v12, v13, 0, 0, 0);
        (v8, v12)
    }

    public fun current_warehouse_round(arg0: &MiningPool) : u64 {
        arg0.warehouse.current_round
    }

    fun daily_check_row(arg0: &mut DailyRoster, arg1: &MiningPool, arg2: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg3: &MinerPosition, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        check_daily_operator(arg1, arg2, arg4, arg5);
        let v0 = if (arg0.paying) {
            if (arg0.pool == 0x2::object::id<MiningPool>(arg1)) {
                if (arg1.last_release_day == arg0.day) {
                    if (arg0.seen == arg1.participants) {
                        if (!0x1::vector::is_empty<0x2::object::ID>(&arg0.eligible)) {
                            if (0x1::vector::remove<0x2::object::ID>(&mut arg0.eligible, 0) == arg3.vault_share_id) {
                                if (!is_exited(arg3)) {
                                    arg3.last_settled_day + 1 == arg0.day
                                } else {
                                    false
                                }
                            } else {
                                false
                            }
                        } else {
                            false
                        }
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 620);
    }

    public fun daily_child(arg0: &mut DailyRoster, arg1: &mut MiningPool, arg2: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg3: &mut MinerPosition, arg4: &mut MinerPosition, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        daily_check_row(arg0, arg1, arg2, arg3, arg5, arg6);
        let v0 = if (arg3.referrer != @0x0) {
            if (arg3.referrer == arg4.owner) {
                !is_exited(arg4)
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 620);
        let v1 = 0;
        let v2 = false;
        while (v1 < 0x1::vector::length<address>(&arg0.owners)) {
            if (*0x1::vector::borrow<address>(&arg0.owners, v1) == arg4.owner) {
                assert!(!v2 && *0x1::vector::borrow<0x2::object::ID>(&arg0.shares, v1) == arg4.vault_share_id, 620);
                v2 = true;
            };
            v1 = v1 + 1;
        };
        assert!(v2, 620);
        let (v3, v4) = credit_static_for_day(arg2, arg3, arg1, arg5);
        assert!(v3 > 0, 620);
        pay_referral_from_dynamic(arg2, arg3, arg4, arg1, v4);
    }

    public fun daily_finish(arg0: DailyRoster) {
        let DailyRoster {
            pool      : _,
            day       : _,
            seen      : _,
            effective : _,
            eligible  : v4,
            owners    : _,
            shares    : _,
            paying    : v7,
        } = arg0;
        let v8 = v4;
        assert!(v7 && 0x1::vector::is_empty<0x2::object::ID>(&v8), 620);
    }

    public fun daily_fund(arg0: &mut DailyRoster, arg1: &mut MiningPool, arg2: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        check_daily_operator(arg1, arg2, arg3, arg4);
        let v0 = if (!arg0.paying) {
            if (arg0.pool == 0x2::object::id<MiningPool>(arg1)) {
                if (arg0.seen == arg1.participants) {
                    if (arg0.effective > 0) {
                        arg0.day == 0x2::clock::timestamp_ms(arg3) / 86400000
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 620);
        let v1 = DailyOperatorKey{dummy_field: false};
        let v2 = 0x2::dynamic_field::borrow<DailyOperatorKey, DailyOperator>(&arg1.id, v1);
        if (arg1.last_release_day == arg0.day) {
            assert!(v2.max_release == 0, 620);
            supplement_first(arg0, arg1, arg2, arg4);
        } else {
            let (v3, _, v5, _) = preview_daily_release(arg1, arg2);
            assert!((v2.max_release == 0 || v3 <= v2.max_release) && v5 > 0, 620);
            release_current(arg1, arg2, arg3, arg4);
            record_effective(arg1, arg0.effective);
        };
        arg0.paying = true;
    }

    public fun daily_include(arg0: &mut DailyRoster, arg1: &MiningPool, arg2: &MinerPosition) {
        let v0 = arg2.vault_share_id;
        let v1 = if (!arg0.paying) {
            if (arg0.pool == 0x2::object::id<MiningPool>(arg1)) {
                if (0x2::table::contains<0x2::object::ID, u64>(&arg1.member_order, v0)) {
                    *0x2::table::borrow<0x2::object::ID, u64>(&arg1.member_order, v0) == arg0.seen + 1
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 620);
        arg0.seen = arg0.seen + 1;
        if (arg2.pool_round == arg1.warehouse.current_round && !is_exited(arg2)) {
            0x1::vector::push_back<address>(&mut arg0.owners, arg2.owner);
            0x1::vector::push_back<0x2::object::ID>(&mut arg0.shares, v0);
            if (arg2.last_settled_day < arg0.day) {
                assert!(arg2.last_settled_day + 1 == arg0.day, 620);
                0x1::vector::push_back<0x2::object::ID>(&mut arg0.eligible, v0);
                arg0.effective = arg0.effective + arg2.pool_principal;
            };
        };
    }

    public fun daily_release_bps(arg0: &MiningPool) : u64 {
        arg0.daily_release_bps
    }

    public fun daily_root(arg0: &mut DailyRoster, arg1: &mut MiningPool, arg2: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg3: &mut MinerPosition, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        daily_check_row(arg0, arg1, arg2, arg3, arg4, arg5);
        assert!(!0x1::vector::contains<address>(&arg0.owners, &arg3.referrer), 620);
        if (arg3.referrer != @0x0) {
            log_unassigned(arg1, arg3);
        };
        let (v0, _) = credit_static_for_day(arg2, arg3, arg1, arg4);
        assert!(v0 > 0, 620);
    }

    public fun daily_start(arg0: &MiningPool, arg1: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) : DailyRoster {
        check_daily_operator(arg0, arg1, arg2, arg3);
        let v0 = 0x2::clock::timestamp_ms(arg2) / 86400000;
        assert!(v0 > arg0.last_release_day && arg0.participants > 0, 620);
        DailyRoster{
            pool      : 0x2::object::id<MiningPool>(arg0),
            day       : v0,
            seen      : 0,
            effective : 0,
            eligible  : 0x1::vector::empty<0x2::object::ID>(),
            owners    : vector[],
            shares    : 0x1::vector::empty<0x2::object::ID>(),
            paying    : false,
        }
    }

    public fun day_effective(arg0: &MiningPool) : u64 {
        arg0.day_effective
    }

    public fun day_static_budget(arg0: &MiningPool) : u64 {
        arg0.day_static_budget
    }

    public fun default_daily_release_bps() : u64 {
        442
    }

    public fun direct_static_bps() : u64 {
        2000
    }

    public fun direct_static_reward(arg0: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg1: u64) : u64 {
        let (_, v1, _, _) = 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::rewards(arg0);
        mul_div(arg1, v1, 10000)
    }

    public fun dismiss_withdrawal(arg0: &mut MiningPool, arg1: WithdrawalRequest, arg2: u64, arg3: &0x2::tx_context::TxContext) {
        let v0 = rules(arg0);
        let v1 = 0x2::tx_context::sender(arg3) == arg1.owner;
        assert!((v1 || 0x2::tx_context::sender(arg3) == v0.reviewer) && arg2 == v0.revision, 802);
        let v2 = if (v1) {
            4
        } else {
            3
        };
        let v3 = WithdrawalEvent{
            pool     : 0x2::object::id<MiningPool>(arg0),
            share    : arg1.share,
            owner    : arg1.owner,
            actor    : 0x2::tx_context::sender(arg3),
            request  : 0x2::object::id<WithdrawalRequest>(&arg1),
            status   : v2,
            gross    : arg1.gross,
            net      : 0,
            price_e6 : arg1.price_e6,
            revision : arg2,
        };
        0x2::event::emit<WithdrawalEvent>(v3);
        consume_order(arg0, arg1);
    }

    public fun distribute_node_fee(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut MiningPool, arg2: &mut NodeSeat, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        check_time(live_ms(arg1), arg3);
        let v0 = take_node_fee(arg0, arg1, arg2, arg4);
        0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(v0, arg2.owner);
    }

    public fun dividend_apply(arg0: &mut DividendBatch, arg1: &mut MiningPool, arg2: &mut MinerPosition) {
        let v0 = arg0.index;
        let v1 = if (arg0.locked) {
            if (arg0.book.pool == 0x2::object::id<MiningPool>(arg1)) {
                if (arg0.day == arg1.last_release_day) {
                    if (v0 < 0x1::vector::length<0x2::object::ID>(&arg0.book.shares)) {
                        if (*0x1::vector::borrow<0x2::object::ID>(&arg0.book.shares, v0) == arg2.vault_share_id) {
                            if (!is_exited(arg2)) {
                                if (*0x1::vector::borrow<address>(&arg0.book.owners, v0) == arg2.owner) {
                                    arg2.referrer == *0x1::vector::borrow<address>(&arg0.book.refs, v0)
                                } else {
                                    false
                                }
                            } else {
                                false
                            }
                        } else {
                            false
                        }
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 712);
        arg0.index = v0 + 1;
        if (!*0x1::vector::borrow<bool>(&arg0.eligible, v0)) {
            return
        };
        let (v2, v3) = 0x1::vector::index_of<address>(&arg0.users, &arg2.owner);
        assert!(v2 && arg2.last_dynamic_release_day < arg0.day, 711);
        arg2.level = *0x1::vector::borrow<u8>(&arg0.levels, v3);
        arg2.small_area_usd = *0x1::vector::borrow<u64>(&arg0.areas, v3);
        arg2.network_usd = *0x1::vector::borrow<u64>(&arg0.teams, v3);
        let v4 = *0x1::vector::borrow<u64>(&arg0.weights, v3);
        let v5 = if (v4 == 0) {
            0
        } else {
            mul_div(*0x1::vector::borrow<u64>(&arg0.left, v3), *0x1::vector::borrow<u64>(&arg0.stakes, v0), v4)
        };
        *0x1::vector::borrow_mut<u64>(&mut arg0.weights, v3) = v4 - *0x1::vector::borrow<u64>(&arg0.stakes, v0);
        *0x1::vector::borrow_mut<u64>(&mut arg0.left, v3) = *0x1::vector::borrow<u64>(&arg0.left, v3) - v5;
        let v6 = if (v5 == 0) {
            0
        } else {
            0x1::u64::min(v5, remaining_gross_credit(arg2, arg1, arg2.pending_static + arg2.pending_dynamic))
        };
        if (v6 > 0) {
            arg0.paid = arg0.paid + v6;
            assert!(arg0.paid <= arg0.budget, 710);
            0x2::balance::join<0x2::sui::SUI>(&mut arg1.payable, 0x2::balance::split<0x2::sui::SUI>(&mut arg1.dynamic_pool, v6));
            arg2.last_dynamic_release_day = arg0.day;
            arg2.pending_dynamic = arg2.pending_dynamic + v6;
            emit_reward(arg2, 0, 0, 0, v6, 0);
        };
        let v7 = GradeCredit{
            pool     : 0x2::object::id<MiningPool>(arg1),
            day      : arg0.day,
            position : 0x2::object::id<MinerPosition>(arg2),
            owner    : arg2.owner,
            level    : arg2.level,
            area     : arg2.small_area_usd,
            gross    : v6,
        };
        0x2::event::emit<GradeCredit>(v7);
    }

    public fun dividend_finish(arg0: DividendBatch, arg1: &mut MiningPool, arg2: &mut 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::InsuranceVault, arg3: &mut 0x2::tx_context::TxContext) {
        let DividendBatch {
            book     : v0,
            day      : v1,
            end      : v2,
            skip     : _,
            budget   : v4,
            paid     : v5,
            index    : v6,
            locked   : v7,
            users    : _,
            levels   : _,
            areas    : _,
            teams    : _,
            weights  : _,
            left     : _,
            stakes   : _,
            eligible : _,
        } = arg0;
        let v16 = v0;
        let v17 = DividendKey{dummy_field: false};
        let v18 = 0x2::dynamic_field::borrow<DividendKey, DividendGrant>(&arg1.id, v17);
        let v19 = if (v7) {
            if (v6 == 0x1::vector::length<0x2::object::ID>(&v16.shares)) {
                if (v16.pool == 0x2::object::id<MiningPool>(arg1)) {
                    if (arg1.last_release_day == v1) {
                        if (arg1.last_snapshot_day == v1) {
                            if (arg1.release_members == v2) {
                                if (v18.vault == 0x2::object::id<0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::InsuranceVault>(arg2)) {
                                    if (v18.processed == v2) {
                                        0x2::balance::value<0x2::sui::SUI>(&arg1.dynamic_pool) == v4 - v5
                                    } else {
                                        false
                                    }
                                } else {
                                    false
                                }
                            } else {
                                false
                            }
                        } else {
                            false
                        }
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v19, 712);
        let v20 = 0x2::balance::value<0x2::sui::SUI>(&arg1.static_budget);
        let v21 = v4 - v5 + v20;
        if (v1 == 20821 && v2 == 6) {
            let v22 = if (v4 == 135500000) {
                if (v5 == 60975000) {
                    v21 == 74525000
                } else {
                    false
                }
            } else {
                false
            };
            assert!(v22, 710);
        };
        if (v21 > 0) {
            let v23 = 0x2::balance::split<0x2::sui::SUI>(&mut arg1.dynamic_pool, v4 - v5);
            0x2::balance::join<0x2::sui::SUI>(&mut v23, 0x2::balance::split<0x2::sui::SUI>(&mut arg1.static_budget, v20));
            0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::inject_fee(arg2, 0x2::coin::from_balance<0x2::sui::SUI>(v23, arg3));
        };
        let v24 = DividendClosed{
            pool        : 0x2::object::id<MiningPool>(arg1),
            day         : v1,
            members     : v2,
            budget      : v4,
            credited    : v5,
            static_left : v20,
            to_hashi    : v21,
            vault       : 0x2::object::id<0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::InsuranceVault>(arg2),
        };
        0x2::event::emit<DividendClosed>(v24);
    }

    public fun dividend_freeze(arg0: &mut DividendBatch, arg1: &MiningPool, arg2: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig) {
        let v0 = if (!arg0.locked) {
            if (arg0.book.seen == arg0.end) {
                if (arg0.book.pool == 0x2::object::id<MiningPool>(arg1)) {
                    if (arg1.last_release_day == arg0.day) {
                        arg1.release_members == arg0.end
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 712);
        dividend_terms(arg2);
        let v1 = vector[0, 0, 0, 0, 0, 0];
        let v2 = vector[0, 0, 0, 0, 0, 0];
        let v3 = 0;
        while (v3 < 0x1::vector::length<address>(&arg0.users)) {
            let (v4, v5, v6) = grade_for(&arg0.book, arg1, arg2, *0x1::vector::borrow<address>(&arg0.users, v3));
            let v7 = (v4 as u64);
            *0x1::vector::borrow_mut<u64>(&mut v1, v7) = *0x1::vector::borrow<u64>(&v1, v7) + 1;
            *0x1::vector::borrow_mut<u64>(&mut v2, v7) = *0x1::vector::borrow<u64>(&v2, v7) + v5;
            0x1::vector::push_back<u8>(&mut arg0.levels, v4);
            0x1::vector::push_back<u64>(&mut arg0.areas, v5);
            0x1::vector::push_back<u64>(&mut arg0.teams, v6);
            v3 = v3 + 1;
        };
        v3 = 0;
        while (v3 < 0x1::vector::length<address>(&arg0.users)) {
            let v8 = (*0x1::vector::borrow<u8>(&arg0.levels, v3) as u64);
            let v9 = if (v8 == 0) {
                0
            } else {
                mul_div(arg0.budget, level_share_bps(arg2, *0x1::vector::borrow<u8>(&arg0.levels, v3)), 10000)
            };
            let (_, _, v12) = same_level_member_share(v9, *0x1::vector::borrow<u64>(&v1, v8), *0x1::vector::borrow<u64>(&arg0.areas, v3), *0x1::vector::borrow<u64>(&v2, v8));
            0x1::vector::push_back<u64>(&mut arg0.left, v12);
            v3 = v3 + 1;
        };
        arg0.locked = true;
    }

    public fun dividend_read(arg0: &mut DividendBatch, arg1: &MiningPool, arg2: &MinerPosition) {
        let v0 = if (!arg0.locked) {
            if (arg0.book.seen < arg0.end) {
                arg1.last_release_day == arg0.day
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 712);
        let v1 = &mut arg0.book;
        member_read(v1, arg1, arg2);
        if (arg2.pool_round == arg0.book.round && !is_exited(arg2)) {
            assert!(arg2.last_settled_day == arg0.day && arg2.pool_principal == arg2.principal / 2, 712);
            let v2 = arg0.book.seen > arg0.skip;
            0x1::vector::push_back<bool>(&mut arg0.eligible, v2);
            0x1::vector::push_back<u64>(&mut arg0.stakes, arg2.pool_principal);
            if (v2) {
                assert!(arg2.last_dynamic_release_day < arg0.day, 711);
                let (v3, v4) = 0x1::vector::index_of<address>(&arg0.users, &arg2.owner);
                if (v3) {
                    *0x1::vector::borrow_mut<u64>(&mut arg0.weights, v4) = *0x1::vector::borrow<u64>(&arg0.weights, v4) + arg2.pool_principal;
                } else {
                    0x1::vector::push_back<address>(&mut arg0.users, arg2.owner);
                    0x1::vector::push_back<u64>(&mut arg0.weights, arg2.pool_principal);
                };
            };
        };
    }

    public fun dividend_start(arg0: &mut MiningPool, arg1: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg2: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::InsuranceVault, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) : DividendBatch {
        check_operator(arg0, arg1, arg3, arg4);
        assert!(0x2::clock::timestamp_ms(arg3) / 86400000 == arg0.last_release_day, 710);
        new_dividend_batch(arg0, arg1, arg2, arg3)
    }

    fun dividend_terms(arg0: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig) {
        let (v0, v1, v2, v3, v4, v5, v6, v7, v8, v9) = 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::levels(arg0);
        let v10 = 0x1::vector::empty<u64>();
        let v11 = &mut v10;
        0x1::vector::push_back<u64>(v11, v0);
        0x1::vector::push_back<u64>(v11, v1);
        0x1::vector::push_back<u64>(v11, v2);
        0x1::vector::push_back<u64>(v11, v3);
        0x1::vector::push_back<u64>(v11, v4);
        let v12 = if (v10 == vector[3, 10, 50, 300, 1000]) {
            let v13 = 0x1::vector::empty<u64>();
            let v14 = &mut v13;
            0x1::vector::push_back<u64>(v14, v5);
            0x1::vector::push_back<u64>(v14, v6);
            0x1::vector::push_back<u64>(v14, v7);
            0x1::vector::push_back<u64>(v14, v8);
            0x1::vector::push_back<u64>(v14, v9);
            v13 == vector[4500, 2500, 1500, 1000, 500]
        } else {
            false
        };
        assert!(v12, 713);
    }

    public fun dynamic_equal_bps() : u64 {
        4000
    }

    public fun dynamic_pool_balance(arg0: &MiningPool) : u64 {
        0x2::balance::value<0x2::sui::SUI>(&arg0.dynamic_pool)
    }

    public fun dynamic_weighted_bps() : u64 {
        6000
    }

    fun emit_reward(arg0: &MinerPosition, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: u64) {
        let v0 = RewardCredited{
            owner                : arg0.owner,
            position_id          : 0x2::object::id<MinerPosition>(arg0),
            static_base          : arg1,
            newbie_bonus         : arg2,
            referral_bonus       : arg3,
            dynamic_reward       : arg4,
            reverse_compensation : arg5,
        };
        0x2::event::emit<RewardCredited>(v0);
    }

    public fun enable_and_settle_first(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut MiningPool, arg2: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg3: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::InsuranceVault, arg4: address, arg5: &0x2::clock::Clock) : DividendBatch {
        let v0 = if (arg1.last_release_day == 20821) {
            if (arg1.release_members == 6) {
                if (arg1.last_snapshot_day == 0) {
                    if (arg1.participants == 6) {
                        if (arg1.day_effective == 8500000000) {
                            if (0x2::balance::value<0x2::sui::SUI>(&arg1.dynamic_pool) == 135500000) {
                                if (0x2::balance::value<0x2::sui::SUI>(&arg1.static_budget) == 0) {
                                    let v1 = FirstAdvanceKey{dummy_field: false};
                                    0x2::dynamic_field::exists<FirstAdvanceKey>(&arg1.id, v1)
                                } else {
                                    false
                                }
                            } else {
                                false
                            }
                        } else {
                            false
                        }
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 710);
        set_dividend_operator(arg0, arg1, arg2, arg3, arg4);
        new_dividend_batch(arg1, arg2, arg3, arg5)
    }

    public fun enable_withdrawals(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut MiningPool, arg2: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg3: address, arg4: u64, arg5: &0x2::tx_context::TxContext) {
        check_terms(arg2);
        let v0 = if (!enabled(arg1)) {
            if (arg3 != @0x0) {
                0x1::vector::length<u8>(&arg1.quote_key) == 32
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 800);
        arg1.quote_key = b"";
        arg1.quote_ms = 0;
        let v1 = WithdrawalPolicy{
            config    : 0x2::object::id<0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig>(arg2),
            reviewer  : arg3,
            limit_e9  : arg4,
            revision  : 1,
            quote_key : arg1.quote_key,
            quote_ms  : arg1.quote_ms,
        };
        0x2::dynamic_field::add<u8, WithdrawalPolicy>(&mut arg1.id, 94, v1);
        log_rules(arg1, arg5);
    }

    fun enabled(arg0: &MiningPool) : bool {
        0x2::dynamic_field::exists<u8>(&arg0.id, 94)
    }

    public fun enroll_node(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut MiningPool, arg2: &mut NodeSeat, arg3: &mut 0x2::tx_context::TxContext) {
        let v0 = NodeRegistryKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<NodeRegistryKey>(&arg1.id, v0)) {
            let v1 = NodeRegistry{
                seats      : 0x2::table::new<address, 0x2::object::ID>(arg3),
                unfinished : 0,
            };
            0x2::dynamic_field::add<NodeRegistryKey, NodeRegistry>(&mut arg1.id, v0, v1);
        };
        let v2 = 0x2::dynamic_field::borrow_mut<NodeRegistryKey, NodeRegistry>(&mut arg1.id, v0);
        let v3 = if (!0x2::table::contains<address, 0x2::object::ID>(&v2.seats, arg2.owner)) {
            let v4 = NodeFractionKey{dummy_field: false};
            !0x2::dynamic_field::exists<NodeFractionKey>(&arg2.id, v4)
        } else {
            false
        };
        assert!(v3, 18);
        0x2::table::add<address, 0x2::object::ID>(&mut v2.seats, arg2.owner, 0x2::object::id<NodeSeat>(arg2));
        arg2.cap_usd = 300000000000;
        let v5 = NodeFractionKey{dummy_field: false};
        0x2::dynamic_field::add<NodeFractionKey, u64>(&mut arg2.id, v5, 0);
        if (arg2.claimed_usd < 300000000000) {
            v2.unfinished = v2.unfinished + 1;
        };
    }

    public fun exit_cap(arg0: &MinerPosition) : u64 {
        0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::tokens_of(cap_usd(arg0), 1000000)
    }

    public fun exit_vault(arg0: &mut 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::InsuranceVault, arg1: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg2: &mut MinerPosition, arg3: &mut 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::VaultShare, arg4: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0x2::sui::SUI> {
        abort 20
    }

    public fun exit_vault_at(arg0: &mut 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::InsuranceVault, arg1: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg2: &mut MinerPosition, arg3: &mut 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::VaultShare, arg4: &MiningPool, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0x2::sui::SUI> {
        check_time(live_ms(arg4), arg5);
        assert!(0x2::table::contains<0x2::object::ID, u64>(&arg4.member_order, arg2.vault_share_id), 9);
        assert!(arg2.owner == 0x2::tx_context::sender(arg6), 2);
        assert!(0x2::object::id<0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::VaultShare>(arg3) == arg2.vault_share_id, 9);
        assert!(arg2.pending_static == 0 && arg2.pending_dynamic == 0, 8);
        let (_, _, _, _) = 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::claim_rules(arg1);
        arg2.insurance_exited = true;
        arg2.exited = true;
        0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::settle_personal_exit(arg0, arg3, arg2.principal_usd, arg2.claimed_usd, claimed_fraction(arg2, arg4), arg4.usd_e6_per_token, arg6)
    }

    fun first_credit(arg0: &mut MiningPool, arg1: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg2: &mut MinerPosition, arg3: u64) {
        let (v0, v1) = credit_for_period(arg1, arg2, arg0, 20821);
        assert!(v0 == arg3 && v1 == arg3, 621);
    }

    fun first_dividends_done(arg0: &MiningPool) : bool {
        let v0 = DividendKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<DividendKey>(&arg0.id, v0)) {
            return false
        };
        let v1 = DividendKey{dummy_field: false};
        let v2 = 0x2::dynamic_field::borrow<DividendKey, DividendGrant>(&arg0.id, v1);
        arg0.last_snapshot_day == 20821 && v2.processed == 6
    }

    fun first_six(arg0: &mut MiningPool, arg1: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg2: &mut MinerPosition, arg3: &mut MinerPosition, arg4: &mut MinerPosition, arg5: &mut MinerPosition, arg6: &mut MinerPosition, arg7: &mut MinerPosition, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) {
        check_operator(arg0, arg1, arg8, arg9);
        first_terms(arg0, arg1);
        let v0 = if (0x2::clock::timestamp_ms(arg8) / 86400000 + 1 == 20821) {
            if (arg0.last_release_day == 0) {
                if (arg0.last_effective_snapshot_day == 0) {
                    if (arg0.participants == 6) {
                        if (0x2::balance::value<0x2::sui::SUI>(&arg0.reserve) == 8500000000) {
                            if (0x2::balance::value<0x2::sui::SUI>(&arg0.dynamic_pool) == 0) {
                                if (0x2::balance::value<0x2::sui::SUI>(&arg0.payable) == 0) {
                                    if (arg0.total_static == 0) {
                                        arg0.total_dynamic == 0
                                    } else {
                                        false
                                    }
                                } else {
                                    false
                                }
                            } else {
                                false
                            }
                        } else {
                            false
                        }
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 621);
        verify_first_position(arg0, arg2, 1, 1500000000);
        verify_first_position(arg0, arg3, 2, 500000000);
        verify_first_position(arg0, arg4, 3, 500000000);
        verify_first_position(arg0, arg5, 4, 2000000000);
        verify_first_position(arg0, arg6, 5, 2000000000);
        verify_first_position(arg0, arg7, 6, 2000000000);
        let v1 = arg2.referrer;
        let v2 = if (arg3.referrer == @0x0) {
            if (arg4.referrer == @0x0) {
                if (arg5.referrer == arg2.owner) {
                    if (arg6.referrer == arg2.owner) {
                        if (arg7.referrer == arg2.owner) {
                            if (arg2.owner != arg3.owner) {
                                if (arg2.owner != arg4.owner) {
                                    if (v1 != @0x0) {
                                        if (v1 != arg2.owner) {
                                            if (v1 != arg3.owner) {
                                                if (v1 != arg4.owner) {
                                                    if (v1 != arg5.owner) {
                                                        if (v1 != arg6.owner) {
                                                            v1 != arg7.owner
                                                        } else {
                                                            false
                                                        }
                                                    } else {
                                                        false
                                                    }
                                                } else {
                                                    false
                                                }
                                            } else {
                                                false
                                            }
                                        } else {
                                            false
                                        }
                                    } else {
                                        false
                                    }
                                } else {
                                    false
                                }
                            } else {
                                false
                            }
                        } else {
                            false
                        }
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v2, 621);
        let v3 = FirstAdvanceKey{dummy_field: false};
        0x2::dynamic_field::add<FirstAdvanceKey, u64>(&mut arg0.id, v3, 20821);
        arg0.last_release_day = 20821;
        arg0.release_members = 6;
        fund_from_basis(arg0, arg1, 8500000000, arg9);
        record_effective(arg0, 8500000000);
        log_unassigned(arg0, arg2);
        first_credit(arg0, arg1, arg2, 24000000);
        first_credit(arg0, arg1, arg3, 8000000);
        first_credit(arg0, arg1, arg4, 8000000);
        first_credit(arg0, arg1, arg5, 32000000);
        pay_referral_from_dynamic(arg1, arg5, arg2, arg0, 32000000);
        first_credit(arg0, arg1, arg6, 32000000);
        pay_referral_from_dynamic(arg1, arg6, arg2, arg0, 32000000);
        first_credit(arg0, arg1, arg7, 32000000);
        pay_referral_from_dynamic(arg1, arg7, arg2, arg0, 32000000);
        let v4 = if (arg2.pending_dynamic == 19200000) {
            if (0x2::balance::value<0x2::sui::SUI>(&arg0.payable) == 155200000) {
                if (0x2::balance::value<0x2::sui::SUI>(&arg0.reserve) == 8124300000) {
                    if (0x2::balance::value<0x2::sui::SUI>(&arg0.static_budget) == 0) {
                        0x2::balance::value<0x2::sui::SUI>(&arg0.dynamic_pool) == 135500000
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v4, 621);
        let v5 = FirstPeriodFunded{
            pool         : 0x2::object::id<MiningPool>(arg0),
            day          : 20821,
            basis        : 8500000000,
            supplemental : false,
        };
        0x2::event::emit<FirstPeriodFunded>(v5);
    }

    public fun first_supplement_start(arg0: &MiningPool, arg1: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) : DailyRoster {
        check_daily_operator(arg0, arg1, arg2, arg3);
        let v0 = if (0x2::clock::timestamp_ms(arg2) / 86400000 == 20821) {
            if (arg0.last_release_day == 20821) {
                if (arg0.release_members == 6) {
                    if (arg0.participants > 6) {
                        let v1 = FirstAdvanceKey{dummy_field: false};
                        0x2::dynamic_field::exists<FirstAdvanceKey>(&arg0.id, v1)
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 621);
        DailyRoster{
            pool      : 0x2::object::id<MiningPool>(arg0),
            day       : 20821,
            seen      : 0,
            effective : 0,
            eligible  : 0x1::vector::empty<0x2::object::ID>(),
            owners    : vector[],
            shares    : 0x1::vector::empty<0x2::object::ID>(),
            paying    : false,
        }
    }

    fun first_terms(arg0: &MiningPool, arg1: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig) {
        let (v0, v1, v2, v3) = 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::daily_release(arg1);
        let (_, v5, _, _) = 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::rewards(arg1);
        let v8 = DailyOperatorKey{dummy_field: false};
        let v9 = 0x2::dynamic_field::borrow<DailyOperatorKey, DailyOperator>(&arg0.id, v8);
        let v10 = if (v0 == 442) {
            if (v1 == 100) {
                if (v2 == 160) {
                    if (v3 == 182) {
                        if (v5 == 2000) {
                            if (v9.max_release == 0) {
                                if (v9.until_ms == 0) {
                                    if (arg0.warehouse.current_round == 1) {
                                        if (arg0.last_snapshot_day == 0 || first_dividends_done(arg0)) {
                                            0x2::balance::value<0x2::sui::SUI>(&arg0.static_budget) == 0
                                        } else {
                                            false
                                        }
                                    } else {
                                        false
                                    }
                                } else {
                                    false
                                }
                            } else {
                                false
                            }
                        } else {
                            false
                        }
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v10, 621);
    }

    public fun fund_alloc_bps() : (u64, u64, u64) {
        (4500, 5000, 500)
    }

    fun fund_from_basis(arg0: &mut MiningPool, arg1: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) {
        let (v0, v1, v2, v3) = live_release_bps(arg0, arg1);
        let (v4, v5, v6, v7) = preview_release_of(arg2, v1, v2, v3);
        arg0.daily_release_bps = v0;
        if (v4 == 0) {
            return
        };
        assert!(0x2::balance::value<0x2::sui::SUI>(&arg0.reserve) >= v5 + v6 + v7, 3);
        if (v5 > 0) {
            let v8 = 0x2::balance::split<0x2::sui::SUI>(&mut arg0.reserve, v5);
            pay_ops_to_wallet(arg0, arg1, v8, v5, arg3);
        };
        if (v6 > 0) {
            0x2::balance::join<0x2::sui::SUI>(&mut arg0.static_budget, 0x2::balance::split<0x2::sui::SUI>(&mut arg0.reserve, v6));
        };
        if (v7 > 0) {
            0x2::balance::join<0x2::sui::SUI>(&mut arg0.dynamic_pool, 0x2::balance::split<0x2::sui::SUI>(&mut arg0.reserve, v7));
            arg0.total_dynamic = arg0.total_dynamic + v7;
        };
        let v9 = DailyReleaseEvent{
            total             : v4,
            to_ops            : v5,
            to_static         : v6,
            to_dynamic        : v7,
            daily_release_bps : v0,
        };
        0x2::event::emit<DailyReleaseEvent>(v9);
    }

    fun grade_for(arg0: &MemberBook, arg1: &MiningPool, arg2: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg3: address) : (u8, u64, u64) {
        let v0 = 0;
        let v1 = 0;
        let v2 = 0;
        let v3 = vector[];
        let v4 = vector[];
        let v5 = 0;
        while (v5 < 0x1::vector::length<address>(&arg0.owners)) {
            let v6 = *0x1::vector::borrow<address>(&arg0.owners, v5);
            let v7 = (*0x1::vector::borrow<u64>(&arg0.amounts, v5) as u128);
            assert!(*0x1::vector::borrow<address>(&arg0.refs, v5) == parent_of(arg0, arg1, v6), 620);
            if (v6 == arg3) {
                v0 = v0 + v7;
            };
            let v8 = vector[];
            while (v6 != @0x0) {
                assert!(!0x1::vector::contains<address>(&v8, &v6), 620);
                0x1::vector::push_back<address>(&mut v8, v6);
                v6 = parent_of(arg0, arg1, v6);
                if (v6 == arg3) {
                    let (v9, v10) = 0x1::vector::index_of<address>(&v3, &v6);
                    if (!v9) {
                        0x1::vector::push_back<address>(&mut v3, v6);
                        0x1::vector::push_back<u128>(&mut v4, 0);
                    };
                    let v11 = if (v9) {
                        v10
                    } else {
                        0x1::vector::length<address>(&v3) - 1
                    };
                    let v12 = *0x1::vector::borrow<u128>(&v4, v11) + v7;
                    *0x1::vector::borrow_mut<u128>(&mut v4, v11) = v12;
                    v2 = 0x1::u128::max(v2, v12);
                    v1 = v1 + v7;
                };
            };
            v5 = v5 + 1;
        };
        let v13 = (1000000000 as u128);
        let v14 = (((v1 - v2) / v13) as u64);
        (calc_level_by_area(arg2, 0x1::u64::max(v14, ((v0 / v13) as u64))), v14, ((v1 / v13) as u64))
    }

    fun grant_operator(arg0: &mut MiningPool, arg1: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg2: address, arg3: u64, arg4: u64) {
        let v0 = DailyOperatorKey{dummy_field: false};
        if (0x2::dynamic_field::exists<DailyOperatorKey>(&arg0.id, v0)) {
            0x2::dynamic_field::remove<DailyOperatorKey, DailyOperator>(&mut arg0.id, v0);
        };
        if (arg2 != @0x0) {
            let v1 = live_key(arg0);
            assert!(0x1::vector::length<u8>(&v1) == 32 && !arg0.warehouse.current_sealed, 620);
            check_terms(arg1);
            let (_, v3, v4, v5) = 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::daily_release(arg1);
            let (_, v7, _, _) = 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::rewards(arg1);
            let v10 = DailyOperator{
                account     : arg2,
                config      : 0x2::object::id<0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig>(arg1),
                round       : arg0.warehouse.current_round,
                until_ms    : arg3,
                max_release : arg4,
                ops         : 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::ops_wallet(arg1),
                key         : live_key(arg0),
                ops_bps     : v3,
                static_bps  : v4,
                dynamic_bps : v5,
                direct_bps  : v7,
            };
            0x2::dynamic_field::add<DailyOperatorKey, DailyOperator>(&mut arg0.id, v0, v10);
        } else {
            assert!(arg3 == 0 && arg4 == 0, 620);
        };
        let v11 = DailyAuthorizationChanged{
            pool        : 0x2::object::id<MiningPool>(arg0),
            account     : arg2,
            until_ms    : arg3,
            max_release : arg4,
        };
        0x2::event::emit<DailyAuthorizationChanged>(v11);
    }

    fun gross_for_net(arg0: u64) : u64 {
        if (arg0 == 0) {
            return 0
        };
        let v0 = mul_div(arg0, 10000, 10000 - 300 + 300 + 400);
        let v1 = v0;
        if (v0 < arg0) {
            v1 = arg0;
        };
        while (net_of_const(v1) < arg0) {
            v1 = v1 + 1;
        };
        while (v1 > 0 && net_of_const(v1 - 1) >= arg0) {
            v1 = v1 - 1;
        };
        v1
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = CycleReviewCap{id: 0x2::object::new(arg0)};
        0x2::transfer::transfer<CycleReviewCap>(v0, 0x2::tx_context::sender(arg0));
        let v1 = PoolLevels{
            v1_area_usd  : 3,
            v2_area_usd  : 10,
            v3_area_usd  : 50,
            v4_area_usd  : 300,
            v5_area_usd  : 1000,
            v1_share_bps : 4500,
            v2_share_bps : 2500,
            v3_share_bps : 1500,
            v4_share_bps : 1000,
            v5_share_bps : 500,
        };
        let v2 = WarehouseState{
            current_round      : 1,
            current_sealed     : false,
            sealed_static_bps  : 0,
            sealed_dynamic_bps : 0,
            sealed_ops_bps     : 0,
            sealed_ms          : 0,
            sealed_by          : @0x0,
            opened_ms          : 0,
            opened_by          : @0x0,
            archived           : 0x2::table::new<u64, ArchivedWarehouse>(arg0),
        };
        let v3 = MiningPool{
            id                          : 0x2::object::new(arg0),
            reserve                     : 0x2::balance::zero<0x2::sui::SUI>(),
            dynamic_pool                : 0x2::balance::zero<0x2::sui::SUI>(),
            static_budget               : 0x2::balance::zero<0x2::sui::SUI>(),
            ops_reserve                 : 0x2::balance::zero<0x2::sui::SUI>(),
            claim_v1_reserve            : 0x2::balance::zero<0x2::sui::SUI>(),
            claim_mcap_reserve          : 0x2::balance::zero<0x2::sui::SUI>(),
            reverse_insurance           : 0x2::balance::zero<0x2::sui::SUI>(),
            usd_e6_per_token            : 0,
            quote_ms                    : 0,
            quote_key                   : b"",
            payable                     : 0x2::balance::zero<0x2::sui::SUI>(),
            day_effective               : 0,
            day_static_budget           : 0,
            last_effective_snapshot_day : 0,
            daily_release_bps           : 442,
            levels                      : v1,
            total_static                : 0,
            total_dynamic               : 0,
            total_ops                   : 0,
            total_claim_fee             : 0,
            participants                : 0,
            member_order                : 0x2::table::new<0x2::object::ID, u64>(arg0),
            release_members             : 0,
            last_snapshot_day           : 0,
            active_cycle                : @0x0,
            last_joiner                 : @0x0,
            last_release_day            : 0,
            warehouse                   : v2,
        };
        0x2::transfer::share_object<MiningPool>(v3);
    }

    public fun is_exited(arg0: &MinerPosition) : bool {
        if (arg0.exited) {
            true
        } else if (arg0.insurance_exited) {
            true
        } else {
            arg0.claimed_usd >= cap_usd(arg0)
        }
    }

    public fun is_star_member(arg0: &MinerPosition) : bool {
        !is_exited(arg0) && qualifies_star(arg0.valid_invites, arg0.network_usd)
    }

    public fun is_valid_account(arg0: u64, arg1: u64) : bool {
        arg0 > 0 && arg1 >= 1
    }

    fun join_internal(arg0: &mut MiningPool, arg1: &mut 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::InsuranceVault, arg2: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg3: 0x2::coin::Coin<0x2::sui::SUI>, arg4: &0x2::clock::Clock, arg5: bool, arg6: &mut 0x2::tx_context::TxContext) : (MinerPosition, 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::VaultShare) {
        check_time(live_ms(arg0), arg4);
        let v0 = 0x2::coin::value<0x2::sui::SUI>(&arg3);
        assert!(v0 > 0, 4);
        assert!(!arg0.warehouse.current_sealed, 14);
        let (v1, v2, _) = 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::fund_alloc(arg2);
        let v4 = mul_div(v0, v2, 10000);
        let v5 = mul_div(v0, v1, 10000);
        let v6 = 0x2::coin::into_balance<0x2::sui::SUI>(arg3);
        let v7 = 0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut v6, v5), arg6);
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.reserve, 0x2::balance::split<0x2::sui::SUI>(&mut v6, v4));
        pay_ops_to_wallet(arg0, arg2, v6, v0 - v4 - v5, arg6);
        let v8 = 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::deposit_position(arg1, v7, arg0.usd_e6_per_token, arg6);
        arg0.participants = arg0.participants + 1;
        0x2::table::add<0x2::object::ID, u64>(&mut arg0.member_order, 0x2::object::id<0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::VaultShare>(&v8), arg0.participants);
        let v9 = 0x2::tx_context::sender(arg6);
        arg0.last_joiner = v9;
        let v10 = 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::usd_of(v0, arg0.usd_e6_per_token);
        assert!(v10 > 0, 4);
        let v11 = calc_level_by_area(arg2, v10 / 1000000000);
        let v12 = JoinedEvent{
            user           : v9,
            amount         : v0,
            pool_principal : v4,
            level          : v11,
        };
        0x2::event::emit<JoinedEvent>(v12);
        let v13 = MinerPosition{
            id                       : 0x2::object::new(arg6),
            owner                    : v9,
            vault_share_id           : 0x2::object::id<0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::VaultShare>(&v8),
            principal                : v0,
            principal_usd            : v10,
            claimed_usd              : 0,
            entry_price_e6           : arg0.usd_e6_per_token,
            fraction                 : 0,
            pool_principal           : v4,
            claimed_gross            : 0,
            claimed                  : 0,
            level                    : v11,
            exit_x100                : 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::exit_x100(arg2),
            exited                   : false,
            insurance_exited         : false,
            pending_static           : 0,
            pending_dynamic          : 0,
            valid_invites            : 0,
            holding_usd              : 0,
            network_usd              : 0,
            small_area_usd           : 0,
            referrer                 : @0x0,
            warehouse_round          : 1,
            pool_round               : arg0.warehouse.current_round,
            next_opened              : false,
            newbie_days_left         : newbie_days_from_config(arg2),
            last_settled_day         : 0x2::clock::timestamp_ms(arg4) / 86400000,
            last_dynamic_release_day : 0,
            member_number            : arg0.participants,
            source_day               : 0,
        };
        record_value(arg0, &v13, true, v0);
        (v13, v8)
    }

    public fun join_shared(arg0: &mut MiningPool, arg1: &mut 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::InsuranceVault, arg2: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg3: 0x2::coin::Coin<0x2::sui::SUI>, arg4: address, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::VaultShare {
        let (v0, v1) = join(arg0, arg1, arg2, arg3, arg5, arg6);
        let v2 = v1;
        let v3 = v0;
        if (arg4 != @0x0) {
            let v4 = &mut v3;
            set_referrer(v4, arg4, arg6);
        };
        let v5 = SharedPositionCreated{
            owner       : v3.owner,
            position_id : 0x2::object::id<MinerPosition>(&v3),
            share_id    : 0x2::object::id<0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::VaultShare>(&v2),
            round       : v3.warehouse_round,
        };
        0x2::event::emit<SharedPositionCreated>(v5);
        0x2::transfer::share_object<MinerPosition>(v3);
        v2
    }

    public fun last_effective_snapshot_day(arg0: &MiningPool) : u64 {
        arg0.last_effective_snapshot_day
    }

    public fun level_pool_amount(arg0: &MiningPool, arg1: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg2: u8) : u64 {
        mul_div(0x2::balance::value<0x2::sui::SUI>(&arg0.dynamic_pool), level_share_bps(arg1, arg2), 10000)
    }

    fun level_share_bps(arg0: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg1: u8) : u64 {
        let (_, _, _, _, _, v5, v6, v7, v8, v9) = 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::levels(arg0);
        if (arg1 == 1) {
            v5
        } else if (arg1 == 2) {
            v6
        } else if (arg1 == 3) {
            v7
        } else if (arg1 == 4) {
            v8
        } else if (arg1 == 5) {
            v9
        } else {
            0
        }
    }

    fun live_key(arg0: &MiningPool) : vector<u8> {
        if (enabled(arg0)) {
            rules(arg0).quote_key
        } else {
            arg0.quote_key
        }
    }

    fun live_ms(arg0: &MiningPool) : u64 {
        if (enabled(arg0)) {
            rules(arg0).quote_ms
        } else {
            arg0.quote_ms
        }
    }

    fun live_release_bps(arg0: &MiningPool, arg1: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig) : (u64, u64, u64, u64) {
        if (arg0.warehouse.current_sealed) {
            (arg0.warehouse.sealed_ops_bps + arg0.warehouse.sealed_static_bps + arg0.warehouse.sealed_dynamic_bps, arg0.warehouse.sealed_ops_bps, arg0.warehouse.sealed_static_bps, arg0.warehouse.sealed_dynamic_bps)
        } else {
            0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::daily_release(arg1)
        }
    }

    fun log_rules(arg0: &MiningPool, arg1: &0x2::tx_context::TxContext) {
        let v0 = rules(arg0);
        let v1 = WithdrawalRulesChanged{
            pool     : 0x2::object::id<MiningPool>(arg0),
            reviewer : v0.reviewer,
            limit_e9 : v0.limit_e9,
            revision : v0.revision,
            actor    : 0x2::tx_context::sender(arg1),
        };
        0x2::event::emit<WithdrawalRulesChanged>(v1);
    }

    fun log_unassigned(arg0: &MiningPool, arg1: &MinerPosition) {
        let v0 = NoActiveReferrer{
            position_id : 0x2::object::id<MinerPosition>(arg1),
            referrer    : arg1.referrer,
            day         : arg0.last_release_day,
        };
        0x2::event::emit<NoActiveReferrer>(v0);
    }

    public fun member_book(arg0: &MiningPool) : MemberBook {
        MemberBook{
            pool    : 0x2::object::id<MiningPool>(arg0),
            round   : arg0.warehouse.current_round,
            seen    : 0,
            owners  : vector[],
            refs    : vector[],
            amounts : vector[],
            shares  : 0x1::vector::empty<0x2::object::ID>(),
        }
    }

    public fun member_read(arg0: &mut MemberBook, arg1: &MiningPool, arg2: &MinerPosition) {
        let v0 = arg2.vault_share_id;
        let v1 = if (arg0.pool == 0x2::object::id<MiningPool>(arg1)) {
            if (arg0.round == arg1.warehouse.current_round) {
                if (0x2::table::contains<0x2::object::ID, u64>(&arg1.member_order, v0)) {
                    *0x2::table::borrow<0x2::object::ID, u64>(&arg1.member_order, v0) == arg0.seen + 1
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 620);
        arg0.seen = arg0.seen + 1;
        if (arg2.pool_round == arg0.round && !is_exited(arg2)) {
            0x1::vector::push_back<address>(&mut arg0.owners, arg2.owner);
            0x1::vector::push_back<0x2::object::ID>(&mut arg0.shares, v0);
            0x1::vector::push_back<address>(&mut arg0.refs, arg2.referrer);
            0x1::vector::push_back<u64>(&mut arg0.amounts, arg2.principal_usd);
        };
    }

    public fun migrate_owned_position(arg0: MinerPosition, arg1: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::VaultShare, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.owner == 0x2::tx_context::sender(arg2), 2);
        assert!(0x2::object::id<0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::VaultShare>(arg1) == arg0.vault_share_id, 9);
        let MinerPosition {
            id                       : v0,
            owner                    : v1,
            vault_share_id           : v2,
            principal                : v3,
            principal_usd            : v4,
            claimed_usd              : v5,
            entry_price_e6           : v6,
            fraction                 : v7,
            pool_principal           : v8,
            claimed_gross            : v9,
            claimed                  : v10,
            level                    : v11,
            exit_x100                : v12,
            exited                   : v13,
            insurance_exited         : v14,
            pending_static           : v15,
            pending_dynamic          : v16,
            valid_invites            : v17,
            holding_usd              : v18,
            network_usd              : v19,
            small_area_usd           : v20,
            referrer                 : v21,
            warehouse_round          : v22,
            pool_round               : v23,
            next_opened              : v24,
            newbie_days_left         : v25,
            last_settled_day         : v26,
            last_dynamic_release_day : v27,
            member_number            : v28,
            source_day               : v29,
        } = arg0;
        0x2::object::delete(v0);
        let v30 = MinerPosition{
            id                       : 0x2::object::new(arg2),
            owner                    : v1,
            vault_share_id           : v2,
            principal                : v3,
            principal_usd            : v4,
            claimed_usd              : v5,
            entry_price_e6           : v6,
            fraction                 : v7,
            pool_principal           : v8,
            claimed_gross            : v9,
            claimed                  : v10,
            level                    : v11,
            exit_x100                : v12,
            exited                   : v13,
            insurance_exited         : v14,
            pending_static           : v15,
            pending_dynamic          : v16,
            valid_invites            : v17,
            holding_usd              : v18,
            network_usd              : v19,
            small_area_usd           : v20,
            referrer                 : v21,
            warehouse_round          : v22,
            pool_round               : v23,
            next_opened              : v24,
            newbie_days_left         : v25,
            last_settled_day         : v26,
            last_dynamic_release_day : v27,
            member_number            : v28,
            source_day               : v29,
        };
        let v31 = PositionMigrated{
            owner           : v1,
            old_position_id : 0x2::object::id<MinerPosition>(&arg0),
            new_position_id : 0x2::object::id<MinerPosition>(&v30),
            share_id        : v2,
        };
        0x2::event::emit<PositionMigrated>(v31);
        0x2::transfer::share_object<MinerPosition>(v30);
    }

    fun mul_div(arg0: u64, arg1: u64, arg2: u64) : u64 {
        (((arg0 as u128) * (arg1 as u128) / (arg2 as u128)) as u64)
    }

    fun net_of_const(arg0: u64) : u64 {
        arg0 - mul_div(arg0, 300, 10000) + mul_div(arg0, 300, 10000) + mul_div(arg0, 400, 10000)
    }

    fun new_dividend_batch(arg0: &mut MiningPool, arg1: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg2: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::InsuranceVault, arg3: &0x2::clock::Clock) : DividendBatch {
        check_time(live_ms(arg0), arg3);
        check_terms(arg1);
        dividend_terms(arg1);
        let v0 = DividendKey{dummy_field: false};
        let v1 = 0x2::dynamic_field::borrow<DividendKey, DividendGrant>(&arg0.id, v0);
        let v2 = DailyOperatorKey{dummy_field: false};
        let v3 = 0x2::dynamic_field::borrow<DailyOperatorKey, DailyOperator>(&arg0.id, v2);
        let v4 = if (v1.vault == 0x2::object::id<0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::InsuranceVault>(arg2)) {
            if (v1.round == arg0.warehouse.current_round) {
                if (v1.account == v3.account) {
                    if (v3.config == 0x2::object::id<0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig>(arg1)) {
                        if (v3.round == v1.round) {
                            if (!arg0.warehouse.current_sealed) {
                                if (arg0.active_cycle == @0x0) {
                                    budget_snapshot_ready(arg0)
                                } else {
                                    false
                                }
                            } else {
                                false
                            }
                        } else {
                            false
                        }
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v4, 713);
        let v5 = arg0.last_release_day;
        let v6 = arg0.release_members;
        let v7 = if (v5 == 20821) {
            if (v6 > 6) {
                if (first_dividends_done(arg0)) {
                    let v8 = FirstAdvanceKey{dummy_field: false};
                    !0x2::dynamic_field::exists<FirstAdvanceKey>(&arg0.id, v8)
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        let v9 = if (v7) {
            6
        } else {
            0
        };
        let v10 = if (v5 > arg0.last_snapshot_day || v9 == 6) {
            if (v6 > v9) {
                v6 <= arg0.participants
            } else {
                false
            }
        } else {
            false
        };
        assert!(v10, 711);
        arg0.last_snapshot_day = v5;
        let v11 = DividendKey{dummy_field: false};
        0x2::dynamic_field::borrow_mut<DividendKey, DividendGrant>(&mut arg0.id, v11).processed = v6;
        DividendBatch{
            book     : member_book(arg0),
            day      : v5,
            end      : v6,
            skip     : v9,
            budget   : 0x2::balance::value<0x2::sui::SUI>(&arg0.dynamic_pool),
            paid     : 0,
            index    : 0,
            locked   : false,
            users    : vector[],
            levels   : b"",
            areas    : vector[],
            teams    : vector[],
            weights  : vector[],
            left     : vector[],
            stakes   : vector[],
            eligible : vector[],
        }
    }

    public fun newbie_days() : u64 {
        10
    }

    fun newbie_days_from_config(arg0: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig) : u64 {
        let (_, _, _, v3) = 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::rewards(arg0);
        v3
    }

    public fun newbie_hash_bps() : u64 {
        10
    }

    public fun newbie_hashpower_bonus(arg0: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg1: u64) : u64 {
        let (_, _, v2, _) = 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::rewards(arg0);
        mul_div(arg1, v2, 10000)
    }

    public fun node_cap_usd() : u64 {
        300000000000
    }

    public fun node_claimed_usd(arg0: &NodeSeat) : u64 {
        arg0.claimed_usd
    }

    public fun node_pool_balance(arg0: &MiningPool) : u64 {
        0x2::balance::value<0x2::sui::SUI>(&arg0.reverse_insurance)
    }

    fun open_impl(arg0: &mut MiningPool, arg1: &0x2::clock::Clock, arg2: &0x2::tx_context::TxContext) {
        assert!(arg0.warehouse.current_sealed, 15);
        let v0 = 0x2::tx_context::sender(arg2);
        let v1 = 0x2::clock::timestamp_ms(arg1);
        let v2 = ArchivedWarehouse{
            reserve                     : 0x2::balance::split<0x2::sui::SUI>(&mut arg0.reserve, 0x2::balance::value<0x2::sui::SUI>(&arg0.reserve)),
            static_budget               : 0x2::balance::split<0x2::sui::SUI>(&mut arg0.static_budget, 0x2::balance::value<0x2::sui::SUI>(&arg0.static_budget)),
            dynamic_pool                : 0x2::balance::split<0x2::sui::SUI>(&mut arg0.dynamic_pool, 0x2::balance::value<0x2::sui::SUI>(&arg0.dynamic_pool)),
            last_release_day            : arg0.last_release_day,
            day_effective               : arg0.day_effective,
            day_static_budget           : arg0.day_static_budget,
            last_effective_snapshot_day : arg0.last_effective_snapshot_day,
            static_bps                  : arg0.warehouse.sealed_static_bps,
            dynamic_bps                 : arg0.warehouse.sealed_dynamic_bps,
            ops_bps                     : arg0.warehouse.sealed_ops_bps,
            sealed_ms                   : arg0.warehouse.sealed_ms,
            sealed_by                   : arg0.warehouse.sealed_by,
        };
        0x2::table::add<u64, ArchivedWarehouse>(&mut arg0.warehouse.archived, arg0.warehouse.current_round, v2);
        arg0.warehouse.current_round = arg0.warehouse.current_round + 1;
        arg0.warehouse.current_sealed = false;
        arg0.warehouse.sealed_static_bps = 0;
        arg0.warehouse.sealed_dynamic_bps = 0;
        arg0.warehouse.sealed_ops_bps = 0;
        arg0.warehouse.sealed_ms = 0;
        arg0.warehouse.sealed_by = @0x0;
        arg0.warehouse.opened_ms = v1;
        arg0.warehouse.opened_by = v0;
        arg0.last_release_day = 0;
        arg0.day_effective = 0;
        arg0.day_static_budget = 0;
        arg0.last_effective_snapshot_day = 0;
        arg0.last_snapshot_day = 0;
        arg0.release_members = 0;
        let v3 = WarehouseOpened{
            round    : arg0.warehouse.current_round,
            operator : v0,
            at_ms    : v1,
        };
        0x2::event::emit<WarehouseOpened>(v3);
    }

    public fun open_next_pool_warehouse(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut MiningPool, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) {
        open_impl(arg1, arg2, arg3);
    }

    public fun open_next_shared(arg0: &mut MiningPool, arg1: &mut 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::InsuranceVault, arg2: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg3: &mut MinerPosition, arg4: &mut 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::VaultShare, arg5: 0x2::coin::Coin<0x2::sui::SUI>, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) : 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::VaultShare {
        let (v0, v1) = open_next_warehouse(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7);
        let v2 = v1;
        let v3 = v0;
        let v4 = SharedPositionCreated{
            owner       : v3.owner,
            position_id : 0x2::object::id<MinerPosition>(&v3),
            share_id    : 0x2::object::id<0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::VaultShare>(&v2),
            round       : v3.warehouse_round,
        };
        0x2::event::emit<SharedPositionCreated>(v4);
        0x2::transfer::share_object<MinerPosition>(v3);
        v2
    }

    public(friend) fun open_next_warehouse(arg0: &mut MiningPool, arg1: &mut 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::InsuranceVault, arg2: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg3: &mut MinerPosition, arg4: &mut 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::VaultShare, arg5: 0x2::coin::Coin<0x2::sui::SUI>, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) : (MinerPosition, 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::VaultShare) {
        assert!(arg3.owner == 0x2::tx_context::sender(arg7), 2);
        assert!(is_exited(arg3), 6);
        assert!(!arg3.next_opened, 10);
        assert!(0x2::object::id<0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::VaultShare>(arg4) == arg3.vault_share_id, 9);
        assert!(arg3.pending_static == 0 && arg3.pending_dynamic == 0, 8);
        let (v0, v1) = join_internal(arg0, arg1, arg2, arg5, arg6, false, arg7);
        let v2 = v0;
        v2.warehouse_round = arg3.warehouse_round + 1;
        v2.newbie_days_left = 0;
        v2.referrer = arg3.referrer;
        arg3.next_opened = true;
        (v2, v1)
    }

    public fun operator_open(arg0: &mut MiningPool, arg1: u64, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) {
        check_warehouse_operator(arg0, arg1, arg3);
        open_impl(arg0, arg2, arg3);
    }

    public fun operator_seal(arg0: &mut MiningPool, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        let v0 = check_warehouse_operator(arg0, arg1, arg6);
        let v1 = if (arg2 <= v0.max_static) {
            if (arg3 <= v0.max_dynamic) {
                arg4 <= v0.max_ops
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 503);
        seal_impl(arg0, arg2, arg3, arg4, arg5, arg6);
    }

    public fun ops_reserve_balance(arg0: &MiningPool) : u64 {
        0x2::balance::value<0x2::sui::SUI>(&arg0.ops_reserve)
    }

    public fun ops_share_bps() : u64 {
        500
    }

    fun parent_of(arg0: &MemberBook, arg1: &MiningPool, arg2: address) : address {
        let (v0, v1) = 0x1::vector::index_of<address>(&arg0.owners, &arg2);
        if (v0) {
            return *0x1::vector::borrow<address>(&arg0.refs, v1)
        };
        let v2 = ReferralGap{child: arg2};
        assert!(0x2::dynamic_field::exists<ReferralGap>(&arg1.id, v2), 620);
        *0x2::dynamic_field::borrow<ReferralGap, address>(&arg1.id, v2)
    }

    fun pay_claim(arg0: &mut MiningPool, arg1: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg2: &mut MinerPosition, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0x2::sui::SUI> {
        let v0 = 0x2::balance::value<0x2::sui::SUI>(&arg0.payable);
        assert!(v0 + 0x2::balance::value<0x2::sui::SUI>(&arg0.reserve) >= arg3, 3);
        let (v1, v2, v3, v4, v5) = split_claim_fee(arg1, arg3);
        let v6 = if (v0 >= arg3) {
            arg3
        } else {
            v0
        };
        let v7 = arg3 - v6;
        let v8 = if (v6 > 0) {
            0x2::balance::split<0x2::sui::SUI>(&mut arg0.payable, v6)
        } else {
            0x2::balance::zero<0x2::sui::SUI>()
        };
        let v9 = v8;
        if (v7 > 0) {
            0x2::balance::join<0x2::sui::SUI>(&mut v9, 0x2::balance::split<0x2::sui::SUI>(&mut arg0.reserve, v7));
        };
        if (v2 > 0) {
            0x2::balance::join<0x2::sui::SUI>(&mut arg0.claim_v1_reserve, 0x2::balance::split<0x2::sui::SUI>(&mut v9, v2));
        };
        if (v3 > 0) {
            0x2::balance::join<0x2::sui::SUI>(&mut arg0.claim_mcap_reserve, 0x2::balance::split<0x2::sui::SUI>(&mut v9, v3));
        };
        if (v4 > 0) {
            0x2::balance::join<0x2::sui::SUI>(&mut arg0.reverse_insurance, 0x2::balance::split<0x2::sui::SUI>(&mut v9, v4));
        };
        arg0.total_claim_fee = arg0.total_claim_fee + v1;
        arg2.claimed_gross = arg2.claimed_gross + arg3;
        arg2.claimed = arg2.claimed + v5;
        let v10 = (v5 as u128) * (arg0.usd_e6_per_token as u128) + (arg2.fraction as u128);
        arg2.claimed_usd = arg2.claimed_usd + ((v10 / (1000000 as u128)) as u64);
        arg2.fraction = ((v10 % (1000000 as u128)) as u64);
        let v11 = 0x1::u64::min(arg2.pending_static, arg3);
        arg2.pending_static = arg2.pending_static - v11;
        arg2.pending_dynamic = arg2.pending_dynamic - arg3 - v11;
        if (remaining_net_tokens(arg2, arg0) == 0) {
            arg2.pending_static = 0;
            arg2.pending_dynamic = 0;
            arg2.exited = true;
        };
        record_value(arg0, arg2, false, v5);
        let v12 = ClaimedEvent{
            user       : arg2.owner,
            gross      : arg3,
            fee        : v1,
            net        : v5,
            to_v1      : v2,
            to_mcap    : v3,
            to_reverse : v4,
        };
        0x2::event::emit<ClaimedEvent>(v12);
        0x2::coin::from_balance<0x2::sui::SUI>(v9, arg4)
    }

    public fun pay_from_reverse_insurance(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut MiningPool, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0x2::sui::SUI> {
        abort 18
    }

    public fun pay_node_fee(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut MiningPool, arg2: &mut NodeSeat, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0x2::sui::SUI> {
        check_time(live_ms(arg1), arg3);
        assert!(0x2::tx_context::sender(arg4) == arg2.owner, 2);
        take_node_fee(arg0, arg1, arg2, arg4)
    }

    fun pay_ops_to_wallet(arg0: &mut MiningPool, arg1: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg2: 0x2::balance::Balance<0x2::sui::SUI>, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) {
        if (arg3 > 0) {
            let v0 = 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::ops_wallet(arg1);
            assert!(v0 != @0x0, 17);
            0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(arg2, arg4), v0);
            arg0.total_ops = arg0.total_ops + arg3;
        } else {
            0x2::balance::destroy_zero<0x2::sui::SUI>(arg2);
        };
    }

    fun pay_referral_from_dynamic(arg0: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg1: &MinerPosition, arg2: &mut MinerPosition, arg3: &mut MiningPool, arg4: u64) {
        let v0 = if (arg1.referrer == @0x0) {
            true
        } else if (arg2.owner != arg1.referrer) {
            true
        } else if (is_exited(arg2)) {
            true
        } else {
            arg4 == 0
        };
        if (v0) {
            return
        };
        let v1 = direct_static_reward(arg0, arg4);
        let v2 = remaining_gross_credit(arg2, arg3, arg2.pending_static + arg2.pending_dynamic);
        let v3 = if (v1 > v2) {
            v2
        } else {
            v1
        };
        let v4 = v3;
        if (v3 == 0) {
            return
        };
        let v5 = if (arg1.pool_round == arg3.warehouse.current_round) {
            budget_snapshot_ready(arg3)
        } else if (0x2::table::contains<u64, ArchivedWarehouse>(&arg3.warehouse.archived, arg1.pool_round)) {
            let v6 = 0x2::table::borrow<u64, ArchivedWarehouse>(&arg3.warehouse.archived, arg1.pool_round);
            if (v6.day_effective > 0) {
                if (v6.last_effective_snapshot_day == v6.last_release_day) {
                    v6.last_release_day > 0
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        if (v5) {
            let v7 = if (arg1.pool_round == arg3.warehouse.current_round) {
                let v8 = 0x2::balance::value<0x2::sui::SUI>(&arg3.dynamic_pool);
                if (v3 > v8) {
                    v4 = v8;
                };
                if (v4 == 0) {
                    0x2::balance::zero<0x2::sui::SUI>()
                } else {
                    0x2::balance::split<0x2::sui::SUI>(&mut arg3.dynamic_pool, v4)
                }
            } else {
                let v9 = 0x2::table::borrow_mut<u64, ArchivedWarehouse>(&mut arg3.warehouse.archived, arg1.pool_round);
                let v10 = 0x2::balance::value<0x2::sui::SUI>(&v9.dynamic_pool);
                if (v3 > v10) {
                    v4 = v10;
                };
                if (v4 == 0) {
                    0x2::balance::zero<0x2::sui::SUI>()
                } else {
                    0x2::balance::split<0x2::sui::SUI>(&mut v9.dynamic_pool, v4)
                }
            };
            if (v4 == 0) {
                0x2::balance::destroy_zero<0x2::sui::SUI>(v7);
                return
            };
            0x2::balance::join<0x2::sui::SUI>(&mut arg3.payable, v7);
            arg2.pending_dynamic = arg2.pending_dynamic + v4;
        } else {
            arg2.pending_static = arg2.pending_static + v3;
            arg3.total_static = arg3.total_static + v3;
        };
        emit_reward(arg2, 0, 0, v4, 0, 0);
    }

    fun pay_to_owner(arg0: &mut MiningPool, arg1: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg2: &mut MinerPosition, arg3: u64, arg4: 0x2::object::ID, arg5: u8, arg6: &mut 0x2::tx_context::TxContext) {
        let v0 = pay_claim(arg0, arg1, arg2, arg3, arg6);
        let v1 = WithdrawalEvent{
            pool     : 0x2::object::id<MiningPool>(arg0),
            share    : arg2.vault_share_id,
            owner    : arg2.owner,
            actor    : 0x2::tx_context::sender(arg6),
            request  : arg4,
            status   : arg5,
            gross    : arg3,
            net      : 0x2::coin::value<0x2::sui::SUI>(&v0),
            price_e6 : arg0.usd_e6_per_token,
            revision : rules(arg0).revision,
        };
        0x2::event::emit<WithdrawalEvent>(v1);
        0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(v0, arg2.owner);
    }

    public fun payable_balance(arg0: &MiningPool) : u64 {
        0x2::balance::value<0x2::sui::SUI>(&arg0.payable)
    }

    public fun pool_reserve(arg0: &MiningPool) : u64 {
        0x2::balance::value<0x2::sui::SUI>(&arg0.reserve)
    }

    public fun pool_round(arg0: &MinerPosition) : u64 {
        arg0.pool_round
    }

    public fun pool_share_bps() : u64 {
        5000
    }

    public fun position_claimed_usd(arg0: &MinerPosition) : u64 {
        arg0.claimed_usd
    }

    public fun position_level(arg0: &MinerPosition) : u8 {
        arg0.level
    }

    public fun position_owner(arg0: &MinerPosition) : address {
        arg0.owner
    }

    public fun position_pending(arg0: &MinerPosition) : (u64, u64) {
        (arg0.pending_static, arg0.pending_dynamic)
    }

    public fun position_pool_principal(arg0: &MinerPosition) : u64 {
        arg0.pool_principal
    }

    public fun position_principal(arg0: &MinerPosition) : u64 {
        arg0.principal
    }

    public fun position_principal_usd(arg0: &MinerPosition) : u64 {
        arg0.principal_usd
    }

    public fun position_small_area(arg0: &MinerPosition) : u64 {
        arg0.small_area_usd
    }

    public fun preview_daily_release(arg0: &MiningPool, arg1: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig) : (u64, u64, u64, u64) {
        let (_, v1, v2, v3) = live_release_bps(arg0, arg1);
        preview_release_of(0x2::balance::value<0x2::sui::SUI>(&arg0.reserve), v1, v2, v3)
    }

    public fun preview_daily_release_at(arg0: &MiningPool, arg1: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg2: u64) : (u64, u64, u64, u64) {
        if (arg2 == arg0.warehouse.current_round) {
            preview_daily_release(arg0, arg1)
        } else {
            assert!(0x2::table::contains<u64, ArchivedWarehouse>(&arg0.warehouse.archived, arg2), 16);
            let v4 = 0x2::table::borrow<u64, ArchivedWarehouse>(&arg0.warehouse.archived, arg2);
            preview_release_of(0x2::balance::value<0x2::sui::SUI>(&v4.reserve), v4.ops_bps, v4.static_bps, v4.dynamic_bps)
        }
    }

    fun preview_release_of(arg0: u64, arg1: u64, arg2: u64, arg3: u64) : (u64, u64, u64, u64) {
        let v0 = mul_div(arg0, arg1, 10000);
        let v1 = mul_div(arg0, arg2, 10000);
        let v2 = mul_div(arg0, arg3, 10000);
        (v0 + v1 + v2, v0, v1, v2)
    }

    public fun preview_vault_exit(arg0: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg1: &MinerPosition, arg2: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::VaultShare) : (u64, u64, u64) {
        preview_vault_exit_at(arg0, arg1, arg2, 1000000)
    }

    public fun preview_vault_exit_at(arg0: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg1: &MinerPosition, arg2: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::VaultShare, arg3: u64) : (u64, u64, u64) {
        assert!(0x2::object::id<0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::VaultShare>(arg2) == arg1.vault_share_id, 9);
        0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::preview_personal_exit(arg2, arg1.principal_usd, arg1.claimed_usd, 0, arg3)
    }

    public fun preview_vault_exit_for_pool(arg0: &MinerPosition, arg1: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::VaultShare, arg2: &MiningPool) : (u64, u64, u64) {
        assert!(0x2::table::contains<0x2::object::ID, u64>(&arg2.member_order, arg0.vault_share_id) && 0x2::object::id<0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::VaultShare>(arg1) == arg0.vault_share_id, 9);
        0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::preview_personal_exit(arg1, arg0.principal_usd, arg0.claimed_usd, claimed_fraction(arg0, arg2), arg2.usd_e6_per_token)
    }

    public fun qualifies_star(arg0: u64, arg1: u64) : bool {
        qualifies_v1(arg0) && arg1 >= 1
    }

    public fun qualifies_v1(arg0: u64) : bool {
        arg0 >= 10
    }

    fun record_active(arg0: &mut DynamicCycle, arg1: &MinerPosition, arg2: u64) : u8 {
        let v0 = CycleOwnerKey{owner: arg1.owner};
        if (!0x2::dynamic_field::exists<CycleOwnerKey>(&arg0.id, v0)) {
            let v1 = CycleOwner{
                principal : 0,
                count     : 0,
                area      : arg2,
                level     : 0,
            };
            0x2::dynamic_field::add<CycleOwnerKey, CycleOwner>(&mut arg0.id, v0, v1);
        };
        let v2 = 0x2::dynamic_field::borrow_mut<CycleOwnerKey, CycleOwner>(&mut arg0.id, v0);
        assert!(v2.area == arg2, 12);
        v2.principal = v2.principal + (arg1.principal_usd as u128);
        let v3 = 0;
        while (v3 < 5 && 0x1::u128::max((arg2 as u128), v2.principal / (1000000000 as u128)) >= (*0x1::vector::borrow<u64>(&arg0.thresholds, (v3 as u64)) as u128)) {
            v3 = v3 + 1;
        };
        if (v3 != v2.level && v2.count != 0) {
            let v4 = (v2.level as u64);
            let v5 = (v3 as u64);
            let v6 = arg2 * v2.count;
            *0x1::vector::borrow_mut<u64>(&mut arg0.counts, v4) = *0x1::vector::borrow<u64>(&arg0.counts, v4) - v2.count;
            *0x1::vector::borrow_mut<u64>(&mut arg0.performance, v4) = *0x1::vector::borrow<u64>(&arg0.performance, v4) - v6;
            *0x1::vector::borrow_mut<u64>(&mut arg0.counts, v5) = *0x1::vector::borrow<u64>(&arg0.counts, v5) + v2.count;
            *0x1::vector::borrow_mut<u64>(&mut arg0.performance, v5) = *0x1::vector::borrow<u64>(&arg0.performance, v5) + v6;
        };
        v2.count = v2.count + 1;
        v2.level = v3;
        v3
    }

    fun record_effective(arg0: &mut MiningPool, arg1: u64) {
        assert!(arg0.last_release_day > 0, 13);
        assert!(arg0.last_effective_snapshot_day < arg0.last_release_day, 7);
        assert!(arg1 > 0, 4);
        arg0.last_effective_snapshot_day = arg0.last_release_day;
        arg0.day_effective = arg1;
        arg0.day_static_budget = 0x2::balance::value<0x2::sui::SUI>(&arg0.static_budget);
    }

    fun record_value(arg0: &MiningPool, arg1: &MinerPosition, arg2: bool, arg3: u64) {
        let v0 = UsdcValuation{
            share             : arg1.vault_share_id,
            deposit           : arg2,
            sui_mist          : arg3,
            price_e6          : arg0.usd_e6_per_token,
            observed_ms       : live_ms(arg0),
            principal_usdc_e9 : arg1.principal_usd,
            claimed_usdc_e9   : arg1.claimed_usd,
            fraction          : claimed_fraction(arg1, arg0),
        };
        0x2::event::emit<UsdcValuation>(v0);
    }

    public fun referral_eligible_static(arg0: u64, arg1: u64) : u64 {
        if (arg0 < arg1) {
            arg0
        } else {
            arg1
        }
    }

    public fun refresh_grade(arg0: &MemberBook, arg1: &MiningPool, arg2: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg3: &mut MinerPosition, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        check_operator(arg1, arg2, arg4, arg5);
        complete_book(arg0, arg1, arg3);
        let (v0, v1, v2) = grade_for(arg0, arg1, arg2, arg3.owner);
        arg3.level = v0;
        arg3.small_area_usd = v1;
        arg3.network_usd = v2;
        let v3 = GradeUpdated{
            position_id : 0x2::object::id<MinerPosition>(arg3),
            owner       : arg3.owner,
            level       : v0,
            area        : v1,
            network     : v2,
        };
        0x2::event::emit<GradeUpdated>(v3);
    }

    public fun register_node(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: address, arg2: &mut 0x2::tx_context::TxContext) : NodeSeat {
        NodeSeat{
            id          : 0x2::object::new(arg2),
            owner       : arg1,
            claimed_usd : 0,
            cap_usd     : 300000000000,
        }
    }

    public fun register_pool_node(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut MiningPool, arg2: address, arg3: &mut 0x2::tx_context::TxContext) : NodeSeat {
        let v0 = register_node(arg0, arg2, arg3);
        let v1 = &mut v0;
        enroll_node(arg0, arg1, v1, arg3);
        v0
    }

    fun release_current(arg0: &mut MiningPool, arg1: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::clock::timestamp_ms(arg2) / 86400000;
        assert!(v0 > arg0.last_release_day, 7);
        arg0.last_release_day = v0;
        arg0.release_members = arg0.participants;
        let v1 = 0x2::balance::value<0x2::sui::SUI>(&arg0.reserve);
        fund_from_basis(arg0, arg1, v1, arg3);
    }

    fun remaining_gross_credit(arg0: &MinerPosition, arg1: &MiningPool, arg2: u64) : u64 {
        if (is_exited(arg0)) {
            return 0
        };
        let v0 = gross_for_net(remaining_net_tokens(arg0, arg1));
        if (arg2 >= v0) {
            0
        } else {
            v0 - arg2
        }
    }

    fun remaining_net_tokens(arg0: &MinerPosition, arg1: &MiningPool) : u64 {
        let v0 = cap_usd(arg0);
        if (arg0.claimed_usd >= v0) {
            return 0
        };
        (0x1::u128::min((((v0 - arg0.claimed_usd) as u128) * (1000000 as u128) - (claimed_fraction(arg0, arg1) as u128)) / (arg1.usd_e6_per_token as u128), 18446744073709551615) as u64)
    }

    public fun replace_reviewer(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut MiningPool, arg2: u64, arg3: address, arg4: &0x2::tx_context::TxContext) {
        let v0 = rules_mut(arg1);
        assert!(v0.revision == arg2 && arg3 != @0x0, 800);
        v0.reviewer = arg3;
        v0.revision = v0.revision + 1;
        log_rules(arg1, arg4);
    }

    public fun request_withdrawal(arg0: &mut MiningPool, arg1: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg2: &mut MinerPosition, arg3: u64, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        assert!(arg2.owner == 0x2::tx_context::sender(arg7), 2);
        validate_withdrawal(arg0, arg1, arg2, arg6);
        let v0 = arg2.vault_share_id;
        let v1 = WithdrawalLock{share: v0};
        assert!(!0x2::dynamic_field::exists<WithdrawalLock>(&arg0.id, v1), 801);
        let v2 = capped(arg0, arg1, arg2, arg2.pending_static + arg2.pending_dynamic);
        let v3 = arg0.usd_e6_per_token;
        let v4 = rules(arg0);
        let v5 = if (v2 > 0) {
            if (v2 == arg4) {
                if (arg3 == v4.revision) {
                    v3 == arg5
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v5, 800);
        if (within_limit(v2, v3, v4.limit_e9)) {
            pay_to_owner(arg0, arg1, arg2, v2, 0x2::object::id_from_address(@0x0), 0, arg7);
        } else {
            let v6 = WithdrawalRequest{
                id           : 0x2::object::new(arg7),
                pool         : 0x2::object::id<MiningPool>(arg0),
                share        : v0,
                owner        : arg2.owner,
                gross        : v2,
                price_e6     : v3,
                requested_ms : 0x2::clock::timestamp_ms(arg6),
                revision     : arg3,
            };
            let v7 = 0x2::object::id<WithdrawalRequest>(&v6);
            0x2::dynamic_field::add<WithdrawalLock, 0x2::object::ID>(&mut arg0.id, v1, v7);
            let v8 = WithdrawalEvent{
                pool     : 0x2::object::id<MiningPool>(arg0),
                share    : v0,
                owner    : arg2.owner,
                actor    : 0x2::tx_context::sender(arg7),
                request  : v7,
                status   : 1,
                gross    : v2,
                net      : 0,
                price_e6 : v3,
                revision : arg3,
            };
            0x2::event::emit<WithdrawalEvent>(v8);
            0x2::transfer::share_object<WithdrawalRequest>(v6);
        };
    }

    public fun reverse_insurance_balance(arg0: &MiningPool) : u64 {
        0x2::balance::value<0x2::sui::SUI>(&arg0.reverse_insurance)
    }

    fun rules(arg0: &MiningPool) : &WithdrawalPolicy {
        assert!(0x1::vector::is_empty<u8>(&arg0.quote_key) && arg0.quote_ms == 0, 800);
        0x2::dynamic_field::borrow<u8, WithdrawalPolicy>(&arg0.id, 94)
    }

    fun rules_mut(arg0: &mut MiningPool) : &mut WithdrawalPolicy {
        assert!(0x1::vector::is_empty<u8>(&arg0.quote_key) && arg0.quote_ms == 0, 800);
        0x2::dynamic_field::borrow_mut<u8, WithdrawalPolicy>(&mut arg0.id, 94)
    }

    public fun run_daily_release(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut MiningPool, arg2: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        release_current(arg1, arg2, arg3, arg4);
    }

    public fun run_daily_release_at(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut MiningPool, arg2: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        if (arg3 == arg1.warehouse.current_round) {
            run_daily_release(arg0, arg1, arg2, arg4, arg5);
            return
        };
        assert!(0x2::table::contains<u64, ArchivedWarehouse>(&arg1.warehouse.archived, arg3), 16);
        let v0 = 0x2::clock::timestamp_ms(arg4) / 86400000;
        let v1 = 0x2::table::borrow_mut<u64, ArchivedWarehouse>(&mut arg1.warehouse.archived, arg3);
        assert!(v0 > v1.last_release_day, 7);
        v1.last_release_day = v0;
        let (v2, v3, v4, v5) = preview_release_of(0x2::balance::value<0x2::sui::SUI>(&v1.reserve), v1.ops_bps, v1.static_bps, v1.dynamic_bps);
        let (v6, v7, v8, v9, v10) = if (v2 == 0) {
            (0, 0, 0, 0, 0x2::balance::zero<0x2::sui::SUI>())
        } else {
            assert!(0x2::balance::value<0x2::sui::SUI>(&v1.reserve) >= v3 + v4 + v5, 3);
            let v11 = if (v3 > 0) {
                0x2::balance::split<0x2::sui::SUI>(&mut v1.reserve, v3)
            } else {
                0x2::balance::zero<0x2::sui::SUI>()
            };
            if (v4 > 0) {
                0x2::balance::join<0x2::sui::SUI>(&mut v1.static_budget, 0x2::balance::split<0x2::sui::SUI>(&mut v1.reserve, v4));
            };
            if (v5 > 0) {
                0x2::balance::join<0x2::sui::SUI>(&mut v1.dynamic_pool, 0x2::balance::split<0x2::sui::SUI>(&mut v1.reserve, v5));
            };
            (v2, v3, v4, v5, v11)
        };
        pay_ops_to_wallet(arg1, arg2, v10, v7, arg5);
        if (v9 > 0) {
            arg1.total_dynamic = arg1.total_dynamic + v9;
        };
        if (v6 > 0) {
            let v12 = DailyReleaseEvent{
                total             : v6,
                to_ops            : v7,
                to_static         : v8,
                to_dynamic        : v9,
                daily_release_bps : v1.ops_bps + v1.static_bps + v1.dynamic_bps,
            };
            0x2::event::emit<DailyReleaseEvent>(v12);
        };
    }

    public fun same_level_member_share(arg0: u64, arg1: u64, arg2: u64, arg3: u64) : (u64, u64, u64) {
        let v0 = if (arg1 == 0) {
            0
        } else {
            mul_div(arg0, 4000, 10000) / arg1
        };
        let v1 = if (arg3 == 0) {
            0
        } else {
            mul_div(mul_div(arg0, 6000, 10000), arg2, arg3)
        };
        (v0, v1, v0 + v1)
    }

    public fun seal_cycle(arg0: &CycleReviewCap, arg1: &mut DynamicCycle, arg2: &MiningPool, arg3: &0x2::tx_context::TxContext) {
        assert!(arg1.pool == 0x2::object::id<MiningPool>(arg2) && arg1.period == arg2.last_release_day, 12);
        let v0 = if (0x2::tx_context::sender(arg3) != arg1.opened_by) {
            if (!arg1.sealed) {
                arg1.expected_members == arg1.observed
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 12);
        arg1.sealed = true;
        let v1 = 0;
        let v2 = 1;
        while (v2 <= 5) {
            v1 = v1 + *0x1::vector::borrow<u64>(&arg1.counts, v2);
            v2 = v2 + 1;
        };
        arg1.qualifying_count = v1;
        let v3 = CycleSigned{
            cycle   : 0x2::object::id<DynamicCycle>(arg1),
            pool    : arg1.pool,
            period  : arg1.period,
            members : arg1.observed,
            signer  : 0x2::tx_context::sender(arg3),
        };
        0x2::event::emit<CycleSigned>(v3);
    }

    fun seal_impl(arg0: &mut MiningPool, arg1: u64, arg2: u64, arg3: u64, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        assert!(!arg0.warehouse.current_sealed, 14);
        let v0 = if (arg1 <= 10000) {
            if (arg2 <= 10000) {
                arg3 <= 10000
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 5);
        let v1 = arg1 + arg2 + arg3;
        assert!(v1 > 0 && v1 <= 10000, 5);
        arg0.warehouse.current_sealed = true;
        arg0.warehouse.sealed_static_bps = arg1;
        arg0.warehouse.sealed_dynamic_bps = arg2;
        arg0.warehouse.sealed_ops_bps = arg3;
        arg0.warehouse.sealed_ms = 0x2::clock::timestamp_ms(arg4);
        arg0.warehouse.sealed_by = 0x2::tx_context::sender(arg5);
        let v2 = WarehouseSealed{
            round       : arg0.warehouse.current_round,
            operator    : arg0.warehouse.sealed_by,
            static_bps  : arg1,
            dynamic_bps : arg2,
            ops_bps     : arg3,
            at_ms       : arg0.warehouse.sealed_ms,
        };
        0x2::event::emit<WarehouseSealed>(v2);
    }

    public fun seal_warehouse(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut MiningPool, arg2: u64, arg3: u64, arg4: u64, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        seal_impl(arg1, arg2, arg3, arg4, arg5, arg6);
    }

    public fun sealed_release_bps(arg0: &MiningPool) : (u64, u64, u64) {
        (arg0.warehouse.sealed_static_bps, arg0.warehouse.sealed_dynamic_bps, arg0.warehouse.sealed_ops_bps)
    }

    public fun set_area_thresholds(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut MiningPool, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64) {
        arg1.levels.v1_area_usd = arg2;
        arg1.levels.v2_area_usd = arg3;
        arg1.levels.v3_area_usd = arg4;
        arg1.levels.v4_area_usd = arg5;
        arg1.levels.v5_area_usd = arg6;
    }

    public fun set_daily_operator(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut MiningPool, arg2: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg3: address, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock) {
        if (arg3 != @0x0) {
            let v0 = 0x2::clock::timestamp_ms(arg6);
            let v1 = if (arg4 > v0) {
                if (arg4 - v0 <= 30 * 86400000) {
                    arg5 > 0
                } else {
                    false
                }
            } else {
                false
            };
            assert!(v1, 620);
        };
        grant_operator(arg1, arg2, arg3, arg4, arg5);
    }

    public fun set_daily_release_bps(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut MiningPool, arg2: u64) {
        assert!(arg2 > 0 && arg2 <= 10000, 5);
        arg1.daily_release_bps = arg2;
    }

    public fun set_dividend_operator(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut MiningPool, arg2: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg3: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::InsuranceVault, arg4: address) {
        let v0 = DividendKey{dummy_field: false};
        if (0x2::dynamic_field::exists<DividendKey>(&arg1.id, v0)) {
            0x2::dynamic_field::remove<DividendKey, DividendGrant>(&mut arg1.id, v0);
        };
        if (arg4 != @0x0) {
            let v1 = DailyOperatorKey{dummy_field: false};
            let v2 = 0x2::dynamic_field::borrow<DailyOperatorKey, DailyOperator>(&arg1.id, v1);
            let v3 = if (v2.account == arg4) {
                if (v2.round == arg1.warehouse.current_round) {
                    if (v2.config == 0x2::object::id<0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig>(arg2)) {
                        if (v2.until_ms == 0) {
                            if (v2.max_release == 0) {
                                if (!arg1.warehouse.current_sealed) {
                                    arg1.active_cycle == @0x0
                                } else {
                                    false
                                }
                            } else {
                                false
                            }
                        } else {
                            false
                        }
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            };
            assert!(v3, 713);
            dividend_terms(arg2);
            let v4 = if (arg1.last_snapshot_day == arg1.last_release_day) {
                arg1.release_members
            } else {
                0
            };
            let v5 = DividendGrant{
                account   : arg4,
                vault     : 0x2::object::id<0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::InsuranceVault>(arg3),
                round     : v2.round,
                processed : v4,
            };
            0x2::dynamic_field::add<DividendKey, DividendGrant>(&mut arg1.id, v0, v5);
        };
        let v6 = DividendPermission{
            pool    : 0x2::object::id<MiningPool>(arg1),
            vault   : 0x2::object::id<0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::InsuranceVault>(arg3),
            account : arg4,
            round   : arg1.warehouse.current_round,
        };
        0x2::event::emit<DividendPermission>(v6);
    }

    public fun set_level_shares(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut MiningPool, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64) {
        assert!(arg2 + arg3 + arg4 + arg5 + arg6 == 10000, 5);
        arg1.levels.v1_share_bps = arg2;
        arg1.levels.v2_share_bps = arg3;
        arg1.levels.v3_share_bps = arg4;
        arg1.levels.v4_share_bps = arg5;
        arg1.levels.v5_share_bps = arg6;
    }

    public fun set_referrer(arg0: &mut MinerPosition, arg1: address, arg2: &0x2::tx_context::TxContext) {
        assert!(arg0.owner == 0x2::tx_context::sender(arg2), 2);
        assert!(arg0.referrer == @0x0, 5);
        assert!(arg1 != arg0.owner, 5);
        arg0.referrer = arg1;
    }

    public fun set_warehouse_operator(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut MiningPool, arg2: address, arg3: u64, arg4: u64, arg5: u64) {
        let v0 = if (arg3 <= 10000) {
            if (arg4 <= 10000) {
                arg5 <= 10000
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 5);
        let v1 = arg3 + arg4 + arg5;
        assert!(v1 <= 10000 && arg2 == @0x0 == v1 == 0, 5);
        let v2 = WarehouseKey{dummy_field: false};
        if (0x2::dynamic_field::exists<WarehouseKey>(&arg1.id, v2)) {
            0x2::dynamic_field::remove<WarehouseKey, WarehouseGrant>(&mut arg1.id, v2);
        };
        if (arg2 != @0x0) {
            let v3 = WarehouseGrant{
                operator    : arg2,
                max_static  : arg3,
                max_dynamic : arg4,
                max_ops     : arg5,
            };
            0x2::dynamic_field::add<WarehouseKey, WarehouseGrant>(&mut arg1.id, v2, v3);
        };
        let v4 = WarehouseAccessChanged{
            pool        : 0x2::object::id<MiningPool>(arg1),
            operator    : arg2,
            max_static  : arg3,
            max_dynamic : arg4,
            max_ops     : arg5,
        };
        0x2::event::emit<WarehouseAccessChanged>(v4);
    }

    public fun set_withdrawal_limit(arg0: &mut MiningPool, arg1: u64, arg2: u64, arg3: &0x2::tx_context::TxContext) {
        let v0 = rules_mut(arg0);
        assert!(0x2::tx_context::sender(arg3) == v0.reviewer, 802);
        assert!(v0.revision == arg1 && v0.limit_e9 != arg2, 800);
        v0.limit_e9 = arg2;
        v0.revision = v0.revision + 1;
        log_rules(arg0, arg3);
    }

    public fun settle_without_parent(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &MemberBook, arg2: &mut MiningPool, arg3: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg4: &mut MinerPosition, arg5: &0x2::clock::Clock) {
        complete_book(arg1, arg2, arg4);
        let v0 = 0x2::clock::timestamp_ms(arg5) / 86400000;
        let v1 = if (arg4.referrer != @0x0) {
            if (!0x1::vector::contains<address>(&arg1.owners, &arg4.referrer)) {
                if (arg2.last_release_day == v0) {
                    if (budget_snapshot_ready(arg2)) {
                        if (arg4.last_settled_day + 1 == v0) {
                            arg4.member_number <= arg2.release_members
                        } else {
                            false
                        }
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 620);
        let (_, _) = credit_static_for_day(arg3, arg4, arg2, arg5);
        log_unassigned(arg2, arg4);
    }

    public fun snapshot_active_effective(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut MiningPool, arg2: u64) {
        record_effective(arg1, arg2);
    }

    public fun snapshot_active_effective_at(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut MiningPool, arg2: u64, arg3: u64) {
        if (arg2 == arg1.warehouse.current_round) {
            snapshot_active_effective(arg0, arg1, arg3);
            return
        };
        assert!(0x2::table::contains<u64, ArchivedWarehouse>(&arg1.warehouse.archived, arg2), 16);
        let v0 = 0x2::table::borrow_mut<u64, ArchivedWarehouse>(&mut arg1.warehouse.archived, arg2);
        assert!(v0.last_release_day > 0, 13);
        assert!(v0.last_effective_snapshot_day < v0.last_release_day, 7);
        assert!(arg3 > 0, 4);
        v0.last_effective_snapshot_day = v0.last_release_day;
        v0.day_effective = arg3;
        v0.day_static_budget = 0x2::balance::value<0x2::sui::SUI>(&v0.static_budget);
    }

    fun split_claim_fee(arg0: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg1: u64) : (u64, u64, u64, u64, u64) {
        let (_, v1, v2, v3) = 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::claim_rules(arg0);
        let v4 = mul_div(arg1, v1, 10000);
        let v5 = mul_div(arg1, v2, 10000);
        let v6 = mul_div(arg1, v3, 10000);
        let v7 = v4 + v5 + v6;
        (v7, v4, v5, v6, arg1 - v7)
    }

    public fun start_owner_proof(arg0: &MiningPool, arg1: &MinerPosition) : OwnerProof {
        let v0 = OwnerProof{
            owner     : arg1.owner,
            pool      : 0x2::object::id<MiningPool>(arg0),
            shares    : 0x1::vector::empty<0x2::object::ID>(),
            principal : 0,
        };
        let v1 = &mut v0;
        add_active_share(v1, arg0, arg1);
        v0
    }

    public fun static_budget_balance(arg0: &MiningPool) : u64 {
        0x2::balance::value<0x2::sui::SUI>(&arg0.static_budget)
    }

    public fun static_daily_for_invest(arg0: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg1: u64) : u64 {
        let (_, v1, _) = 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::fund_alloc(arg0);
        static_daily_for_pool_principal(arg0, mul_div(arg1, v1, 10000))
    }

    public fun static_daily_for_pool_principal(arg0: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg1: u64) : u64 {
        mul_div(arg1, configured_static_on_pool_bps(arg0), 10000)
    }

    public fun static_on_pool_bps() : u64 {
        150
    }

    fun static_share_from_budget(arg0: &MiningPool, arg1: u64) : u64 {
        mul_div(arg0.day_static_budget, arg1, arg0.day_effective)
    }

    public fun submit_member_source(arg0: &mut DynamicCycle, arg1: &MiningPool, arg2: &mut MinerPosition, arg3: u64, arg4: vector<u8>, arg5: &0x2::tx_context::TxContext) {
        let v0 = arg2.vault_share_id;
        let v1 = if (arg0.pool == 0x2::object::id<MiningPool>(arg1)) {
            if (arg0.period == arg1.last_release_day) {
                !arg0.sealed
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 12);
        assert!(0x2::tx_context::sender(arg5) == arg2.owner && 0x1::vector::length<u8>(&arg4) == 32, 12);
        let v2 = 0;
        while (v2 < 32 && *0x1::vector::borrow<u8>(&arg4, v2) == 0) {
            v2 = v2 + 1;
        };
        assert!(v2 < 32, 12);
        assert!(0x2::table::contains<0x2::object::ID, u64>(&arg1.member_order, v0) && *0x2::table::borrow<0x2::object::ID, u64>(&arg1.member_order, v0) <= arg0.expected_members, 12);
        assert!(!0x2::table::contains<0x2::object::ID, MemberPerformance>(&arg0.rows, v0), 7);
        let v3 = !is_exited(arg2);
        let v4 = if (v3) {
            record_active(arg0, arg2, arg3)
        } else {
            0
        };
        let v5 = if (v3) {
            arg3
        } else {
            0
        };
        arg2.source_day = arg0.period;
        let v6 = MemberSourceSubmitted{
            cycle           : 0x2::object::id<DynamicCycle>(arg0),
            position        : 0x2::object::id<MinerPosition>(arg2),
            owner           : arg2.owner,
            area            : v5,
            evidence_digest : arg4,
        };
        0x2::event::emit<MemberSourceSubmitted>(v6);
        let v7 = MemberPerformance{
            position_id     : 0x2::object::id<MinerPosition>(arg2),
            level           : v4,
            area_usd        : v5,
            evidence_digest : arg4,
            applied         : false,
        };
        0x2::table::add<0x2::object::ID, MemberPerformance>(&mut arg0.rows, v0, v7);
        let v8 = 0x1::vector::borrow_mut<u64>(&mut arg0.counts, (v4 as u64));
        *v8 = *v8 + 1;
        let v9 = 0x1::vector::borrow_mut<u64>(&mut arg0.performance, (v4 as u64));
        *v9 = *v9 + v5;
        arg0.observed = arg0.observed + 1;
    }

    fun supplement_first(arg0: &DailyRoster, arg1: &mut MiningPool, arg2: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg3: &mut 0x2::tx_context::TxContext) {
        first_terms(arg1, arg2);
        let v0 = if (arg0.day == 20821) {
            if (arg1.release_members == 6) {
                if (arg1.last_effective_snapshot_day == 20821) {
                    if (arg1.participants > 6) {
                        arg0.effective <= 0x2::balance::value<0x2::sui::SUI>(&arg1.reserve)
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 621);
        let v1 = FirstAdvanceKey{dummy_field: false};
        assert!(0x2::dynamic_field::remove<FirstAdvanceKey, u64>(&mut arg1.id, v1) == 20821, 621);
        fund_from_basis(arg1, arg2, arg0.effective, arg3);
        arg1.release_members = arg1.participants;
        arg1.day_static_budget = 0x2::balance::value<0x2::sui::SUI>(&arg1.static_budget);
        arg1.day_effective = arg0.effective;
        assert!(arg1.day_static_budget > 0, 621);
        let v2 = FirstPeriodFunded{
            pool         : 0x2::object::id<MiningPool>(arg1),
            day          : 20821,
            basis        : arg0.effective,
            supplemental : true,
        };
        0x2::event::emit<FirstPeriodFunded>(v2);
    }

    public fun sweep_node_pool_to_hashi(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut MiningPool, arg2: &mut 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::InsuranceVault, arg3: &mut 0x2::tx_context::TxContext) {
        let v0 = NodeRegistryKey{dummy_field: false};
        assert!(0x2::dynamic_field::exists<NodeRegistryKey>(&arg1.id, v0), 18);
        assert!(0x2::dynamic_field::borrow<NodeRegistryKey, NodeRegistry>(&arg1.id, v0).unfinished == 0, 19);
        let v1 = 0x2::balance::value<0x2::sui::SUI>(&arg1.reverse_insurance);
        if (v1 == 0) {
            return
        };
        0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::inject_fee(arg2, 0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg1.reverse_insurance, v1), arg3));
    }

    public fun sweep_unallocated_to_hashi(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut MiningPool, arg2: &mut DynamicCycle, arg3: &mut 0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::InsuranceVault, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(arg2.pool == 0x2::object::id<MiningPool>(arg1) && arg2.period == arg1.last_release_day, 12);
        assert!(arg2.sealed && !arg2.finalized, 12);
        assert!(arg2.applied_count == arg2.qualifying_count, 12);
        let v0 = 0x2::balance::value<0x2::sui::SUI>(&arg1.static_budget);
        if (v0 > 0) {
            0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::inject_fee(arg3, 0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg1.static_budget, v0), arg4));
        };
        let v1 = 0x2::balance::value<0x2::sui::SUI>(&arg1.dynamic_pool);
        if (v1 > 0) {
            0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::vault_sui::inject_fee(arg3, 0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg1.dynamic_pool, v1), arg4));
        };
        arg2.finalized = true;
    }

    public fun sync_metrics(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg2: &mut MinerPosition, arg3: &MiningPool, arg4: u64, arg5: u64, arg6: u64, arg7: u64) {
        arg2.valid_invites = arg4;
        arg2.holding_usd = arg5;
        arg2.network_usd = arg6;
        arg2.small_area_usd = arg7;
        let v0 = if (is_exited(arg2)) {
            0
        } else {
            calc_level_by_area(arg1, 0x1::u64::max(arg7, arg2.principal_usd / 1000000000))
        };
        arg2.level = v0;
    }

    public fun sync_owner_metrics(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg2: &mut MinerPosition, arg3: &MiningPool, arg4: OwnerProof, arg5: vector<address>, arg6: vector<u64>, arg7: u64, arg8: u64, arg9: u64) {
        let OwnerProof {
            owner     : v0,
            pool      : v1,
            shares    : v2,
            principal : v3,
        } = arg4;
        let v4 = v2;
        let v5 = if (v1 == 0x2::object::id<MiningPool>(arg3)) {
            if (v0 == arg2.owner) {
                if (0x1::vector::contains<0x2::object::ID>(&v4, &arg2.vault_share_id)) {
                    if (!is_exited(arg2)) {
                        arg9 <= arg8
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v5, 12);
        assert!(0x1::vector::length<address>(&arg5) == 0x1::vector::length<u64>(&arg6), 12);
        let v6 = 0;
        let v7 = 0;
        while (v7 < 0x1::vector::length<address>(&arg5)) {
            let v8 = *0x1::vector::borrow<address>(&arg5, v7);
            let v9 = if (v8 != @0x0) {
                if (v8 != v0) {
                    v7 == 0 || 0x2::address::to_u256(*0x1::vector::borrow<address>(&arg5, v7 - 1)) < 0x2::address::to_u256(v8)
                } else {
                    false
                }
            } else {
                false
            };
            assert!(v9, 12);
            if (valid_direct_nano_usd(*0x1::vector::borrow<u64>(&arg6, v7))) {
                v6 = v6 + 1;
            };
            v7 = v7 + 1;
        };
        sync_metrics(arg0, arg1, arg2, arg3, v6, arg7 / 1000000000, arg8, arg9);
        arg2.level = calc_level_by_area(arg1, 0x1::u64::max(arg9, ((v3 / (1000000000 as u128)) as u64)));
    }

    fun take_node_fee(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut MiningPool, arg2: &mut NodeSeat, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0x2::sui::SUI> {
        let v0 = NodeRegistryKey{dummy_field: false};
        let v1 = 0x2::dynamic_field::borrow_mut<NodeRegistryKey, NodeRegistry>(&mut arg1.id, v0);
        assert!(0x2::table::contains<address, 0x2::object::ID>(&v1.seats, arg2.owner) && *0x2::table::borrow<address, 0x2::object::ID>(&v1.seats, arg2.owner) == 0x2::object::id<NodeSeat>(arg2), 18);
        let v2 = 0x2::balance::value<0x2::sui::SUI>(&arg1.reverse_insurance);
        if (v2 == 0 || arg2.claimed_usd >= arg2.cap_usd) {
            return 0x2::coin::zero<0x2::sui::SUI>(arg3)
        };
        let v3 = NodeFractionKey{dummy_field: false};
        let v4 = 0x2::dynamic_field::borrow_mut<NodeFractionKey, u64>(&mut arg2.id, v3);
        let v5 = (1000000 as u128);
        let v6 = (arg1.usd_e6_per_token as u128);
        let v7 = (((arg2.cap_usd - arg2.claimed_usd) as u128) * v5 - (*v4 as u128)) / v6;
        let v8 = if ((v2 as u128) < v7) {
            v2
        } else {
            (v7 as u64)
        };
        let v9 = (v8 as u128) * v6 + (*v4 as u128);
        arg2.claimed_usd = arg2.claimed_usd + ((v9 / v5) as u64);
        *v4 = ((v9 % v5) as u64);
        if (arg2.claimed_usd == arg2.cap_usd) {
            v1.unfinished = v1.unfinished - 1;
        };
        0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg1.reverse_insurance, v8), arg3)
    }

    public fun total_ops(arg0: &MiningPool) : u64 {
        arg0.total_ops
    }

    public fun transfer_review_cap(arg0: CycleReviewCap, arg1: address) {
        0x2::transfer::transfer<CycleReviewCap>(arg0, arg1);
    }

    fun update_quote(arg0: &mut MiningPool, arg1: u64, arg2: u64, arg3: &0x2::clock::Clock) {
        check_time(arg2, arg3);
        assert!(arg1 > 0 && arg2 > live_ms(arg0), 504);
        arg0.usd_e6_per_token = arg1;
        if (enabled(arg0)) {
            let v0 = rules_mut(arg0);
            v0.quote_ms = arg2;
        } else {
            arg0.quote_ms = arg2;
        };
        let v1 = UsdcQuoteUpdated{
            pool        : 0x2::object::id<MiningPool>(arg0),
            price_e6    : arg1,
            observed_ms : arg2,
        };
        0x2::event::emit<UsdcQuoteUpdated>(v1);
    }

    public fun usd_e6_per_token(arg0: &MiningPool) : u64 {
        arg0.usd_e6_per_token
    }

    public fun v1_valid_invites() : u64 {
        10
    }

    public fun valid_direct_nano_usd(arg0: u64) : bool {
        arg0 >= 10000000
    }

    public fun valid_holding_nano_usd() : u64 {
        10000000
    }

    public fun valid_holding_usd() : u64 {
        1
    }

    public fun valid_network_usd() : u64 {
        1
    }

    fun validate_withdrawal(arg0: &MiningPool, arg1: &0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig, arg2: &MinerPosition, arg3: &0x2::clock::Clock) {
        check_time(live_ms(arg0), arg3);
        check_terms(arg1);
        assert!(rules(arg0).config == 0x2::object::id<0x4a57deb1ec6b2e355ad78efb9182dd56b8fcacc9ed7756916cfd8ad17c20c95c::config::EconomicConfig>(arg1) && 0x2::table::contains<0x2::object::ID, u64>(&arg0.member_order, arg2.vault_share_id), 800);
        assert!(!arg2.exited && !arg2.insurance_exited, 6);
    }

    public fun vault_share_bps() : u64 {
        4500
    }

    fun verify_first_position(arg0: &MiningPool, arg1: &MinerPosition, arg2: u64, arg3: u64) {
        let v0 = if (arg1.member_number == arg2) {
            if (*0x2::table::borrow<0x2::object::ID, u64>(&arg0.member_order, arg1.vault_share_id) == arg2) {
                if (arg1.pool_round == 1) {
                    if (!is_exited(arg1)) {
                        if (arg1.last_settled_day + 1 == 20821) {
                            if (arg1.pool_principal == arg3) {
                                if (arg1.pending_static == 0) {
                                    if (arg1.pending_dynamic == 0) {
                                        arg1.claimed_gross == 0
                                    } else {
                                        false
                                    }
                                } else {
                                    false
                                }
                            } else {
                                false
                            }
                        } else {
                            false
                        }
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 621);
    }

    fun verify_quote(arg0: &vector<u8>, arg1: 0x2::object::ID, arg2: u64, arg3: u64, arg4: &vector<u8>) {
        let v0 = b"SUI1:SUI/USDC:mainnet:v1";
        0x1::vector::append<u8>(&mut v0, 0x1::bcs::to_bytes<0x2::object::ID>(&arg1));
        0x1::vector::append<u8>(&mut v0, 0x1::bcs::to_bytes<u64>(&arg2));
        0x1::vector::append<u8>(&mut v0, 0x1::bcs::to_bytes<u64>(&arg3));
        let v1 = if (0x1::vector::length<u8>(arg0) == 32) {
            if (0x1::vector::length<u8>(arg4) == 64) {
                0x2::ed25519::ed25519_verify(arg4, arg0, &v0)
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 506);
    }

    public fun warehouse_last_release_day(arg0: &MiningPool, arg1: u64) : u64 {
        if (arg1 == arg0.warehouse.current_round) {
            arg0.last_release_day
        } else {
            assert!(0x2::table::contains<u64, ArchivedWarehouse>(&arg0.warehouse.archived, arg1), 16);
            0x2::table::borrow<u64, ArchivedWarehouse>(&arg0.warehouse.archived, arg1).last_release_day
        }
    }

    public fun warehouse_operator(arg0: &MiningPool) : (address, u64, address, u64) {
        (arg0.warehouse.sealed_by, arg0.warehouse.sealed_ms, arg0.warehouse.opened_by, arg0.warehouse.opened_ms)
    }

    public fun warehouse_reserve(arg0: &MiningPool, arg1: u64) : u64 {
        if (arg1 == arg0.warehouse.current_round) {
            0x2::balance::value<0x2::sui::SUI>(&arg0.reserve)
        } else {
            assert!(0x2::table::contains<u64, ArchivedWarehouse>(&arg0.warehouse.archived, arg1), 16);
            0x2::balance::value<0x2::sui::SUI>(&0x2::table::borrow<u64, ArchivedWarehouse>(&arg0.warehouse.archived, arg1).reserve)
        }
    }

    public fun warehouse_round(arg0: &MinerPosition) : u64 {
        arg0.warehouse_round
    }

    public fun warehouse_sealed(arg0: &MiningPool) : bool {
        arg0.warehouse.current_sealed
    }

    public fun withdraw_claim_mcap(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut MiningPool, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0x2::sui::SUI> {
        assert!(arg2 > 0, 4);
        assert!(0x2::balance::value<0x2::sui::SUI>(&arg1.claim_mcap_reserve) >= arg2, 3);
        0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg1.claim_mcap_reserve, arg2), arg3)
    }

    public fun withdraw_claim_v1(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut MiningPool, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0x2::sui::SUI> {
        assert!(arg2 > 0, 4);
        assert!(0x2::balance::value<0x2::sui::SUI>(&arg1.claim_v1_reserve) >= arg2, 3);
        0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg1.claim_v1_reserve, arg2), arg3)
    }

    public fun withdraw_ops(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut MiningPool, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0x2::sui::SUI> {
        assert!(arg2 > 0, 4);
        assert!(0x2::balance::value<0x2::sui::SUI>(&arg1.ops_reserve) >= arg2, 3);
        0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg1.ops_reserve, arg2), arg3)
    }

    fun within_limit(arg0: u64, arg1: u64, arg2: u64) : bool {
        (arg0 as u128) * (arg1 as u128) <= (arg2 as u128) * (1000000 as u128)
    }

    // decompiled from Move bytecode v7
}

