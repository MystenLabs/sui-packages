module 0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::ext {
    struct FinishedReserveCheck has drop {
        exchange_id: 0x2::object::ID,
        epoch: u64,
        seen: vector<0x2::object::ID>,
    }

    struct LedgerKey has copy, drop, store {
        name: 0x1::type_name::TypeName,
    }

    struct LedgerV1 has store {
        open_stake: u64,
        open_net: u64,
        open_tracked: u64,
        up: u128,
        down: u128,
        out: u128,
        mint_room: u64,
        xp_room: u64,
        ref_room: u64,
        staged: u64,
    }

    struct StagedKey has copy, drop, store {
        name: 0x1::type_name::TypeName,
        who: address,
    }

    struct SplitKey has copy, drop, store {
        name: 0x1::type_name::TypeName,
    }

    struct FeeSplitV1 has drop, store {
        inherit: bool,
        staker_bps: u64,
        pool_bps: u64,
    }

    struct RetainKey has copy, drop, store {
        name: 0x1::type_name::TypeName,
    }

    struct RetainV1 has drop, store {
        retain_bps: u64,
        until_ms: u64,
    }

    struct UnfundedKey has copy, drop, store {
        name: 0x1::type_name::TypeName,
    }

    struct UnfundedRatioKey has copy, drop, store {
        name: 0x1::type_name::TypeName,
    }

    struct UnfundedV1 has copy, drop, store {
        owner: 0x2::object::ID,
        open: u64,
        open_stake: u64,
        cap: u64,
        next_decl: u64,
        queued: u128,
        paid_now: u128,
        last_win_ms: u64,
    }

    struct DeclKey has copy, drop, store {
        name: 0x1::type_name::TypeName,
        decl_id: u64,
    }

    struct UnfundedTotalKey has copy, drop, store {
        dummy_field: bool,
    }

    struct UnfundedTotalV1 has copy, drop, store {
        open: u64,
    }

    struct UnfundedBetV1 has copy, drop, store {
        account_id: 0x2::object::ID,
        stake: u64,
        unfunded: u64,
    }

    public fun fee_split<T0, T1>(arg0: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>) : (bool, u64, u64) {
        split_of<T1>(arg0, 0x1::type_name::with_defining_ids<T0>())
    }

    public fun recapitalize<T0>(arg0: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T0>, arg1: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::Config, arg2: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::authority::AuthorityCap<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::authority::PACKAGE, 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::authority::ADMIN>, arg3: 0x2::coin::Coin<T0>) {
        0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::hub::assert_live<T0>(arg0);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::assert_version(arg1);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::assert_version<T0>(arg0);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::authority::assert_admin(0x2::object::id<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::Config>(arg1), arg2);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::assert_unpaused(arg1, 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::pause_lp());
        let v0 = 0x2::coin::value<T0>(&arg3);
        assert!(v0 > 0, 13838719484838805529);
        let v1 = owed_total_exact<T0>(arg0);
        assert!(0x1::option::is_some<u128>(&v1), 13839000968405581851);
        let v2 = 0x1::option::destroy_some<u128>(v1);
        let v3 = (0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::lp_cash<T0>(arg0) as u128);
        let v4 = if (v2 > v3) {
            v2 - v3
        } else {
            0
        };
        let v5 = if (v4 >= (v0 as u128)) {
            v0
        } else {
            (v4 as u64)
        };
        let v6 = v0 - v5;
        let v7 = 0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::hub::auth<T0>(arg0);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::credit_fee_treasury<T0>(&v7, arg0, arg3);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::debit_fee_lp<T0>(&v7, arg0, v0);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::credit_lp_exact<T0>(&v7, arg0, v0, v6);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::assert_identity<T0>(arg0);
        0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::events::recapitalize(0x2::object::id<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T0>>(arg0), v0, v6, v5);
    }

    public fun retain<T0, T1>(arg0: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>, arg1: u64) : u64 {
        retain_bps_of<T1>(arg0, 0x1::type_name::with_defining_ids<T0>(), arg1)
    }

    public fun unfunded<T0, T1>(arg0: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>) : (bool, u64, u64, u64, u128, u128) {
        let v0 = 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::uid<T1>(arg0);
        let v1 = UnfundedKey{name: 0x1::type_name::with_defining_ids<T0>()};
        if (!0x2::dynamic_field::exists<UnfundedKey>(v0, v1)) {
            return (false, 0, 0, 0, 0, 0)
        };
        let v2 = 0x2::dynamic_field::borrow<UnfundedKey, UnfundedV1>(v0, v1);
        (true, v2.open, v2.open_stake, v2.cap, v2.queued, v2.paid_now)
    }

    fun add_staged<T0>(arg0: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T0>, arg1: 0x1::type_name::TypeName, arg2: address, arg3: u64) {
        if (arg3 == 0) {
            return
        };
        let v0 = 0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::hub::uid_mut<T0>(arg0);
        let v1 = StagedKey{
            name : arg1,
            who  : arg2,
        };
        if (0x2::dynamic_field::exists<StagedKey>(v0, v1)) {
            let v2 = 0x2::dynamic_field::borrow_mut<StagedKey, u64>(v0, v1);
            *v2 = *v2 + arg3;
        } else {
            0x2::dynamic_field::add<StagedKey, u64>(v0, v1, arg3);
        };
        let v3 = ledger_mut<T0>(arg0, arg1);
        v3.staged = v3.staged + arg3;
    }

    public(friend) fun admin_enter<T0, T1>(arg0: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>, arg1: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::Config, arg2: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::authority::AuthorityCap<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::authority::PACKAGE, 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::authority::ADMIN>) : 0x1::type_name::TypeName {
        0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::hub::assert_live<T1>(arg0);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::assert_version(arg1);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::authority::assert_admin(0x2::object::id<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::Config>(arg1), arg2);
        0x1::type_name::with_defining_ids<T0>()
    }

    public fun assert_check<T0>(arg0: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T0>, arg1: &FinishedReserveCheck) {
        assert!(arg1.exchange_id == 0x2::object::id<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T0>>(arg0), 13835058909980655617);
        assert!(arg1.epoch == 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::reserve_epoch<T0>(arg0), 13835340389252464643);
        let v0 = 0;
        let v1 = 0;
        while (v1 < 0x1::vector::length<0x2::object::ID>(&arg1.seen)) {
            if (0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::in_oi_set<T0>(arg0, *0x1::vector::borrow<0x2::object::ID>(&arg1.seen, v1))) {
                v0 = v0 + 1;
            };
            v1 = v1 + 1;
        };
        assert!(v0 == 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::oi_markets<T0>(arg0), 13835621894294077445);
    }

    public fun can_open_unfunded<T0, T1>(arg0: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>, arg1: 0x2::object::ID, arg2: u64, arg3: u64) : bool {
        let v0 = 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::uid<T1>(arg0);
        let v1 = UnfundedKey{name: 0x1::type_name::with_defining_ids<T0>()};
        let v2 = if (!0x2::dynamic_field::exists<UnfundedKey>(v0, v1)) {
            true
        } else if (arg2 == 0) {
            true
        } else {
            arg3 == 0
        };
        if (v2) {
            return false
        };
        if ((arg3 as u128) > (arg2 as u128) * (ratio_of<T1>(arg0, v1.name) as u128)) {
            return false
        };
        let v3 = 0x2::dynamic_field::borrow<UnfundedKey, UnfundedV1>(v0, v1);
        v3.owner == arg1 && (v3.open as u128) + (arg3 as u128) <= (v3.cap as u128)
    }

    fun close_open<T0>(arg0: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T0>, arg1: 0x1::type_name::TypeName, arg2: u64, arg3: u64, arg4: u64) {
        let v0 = ledger_mut<T0>(arg0, arg1);
        let v1 = if (arg2 <= v0.open_stake) {
            if (arg3 <= v0.open_net) {
                if (arg4 <= v0.open_tracked) {
                    arg4 <= arg3
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 13836187885084606473);
        v0.open_stake = v0.open_stake - arg2;
        v0.open_net = v0.open_net - arg3;
        v0.open_tracked = v0.open_tracked - arg4;
        assert!(v0.open_stake >= declared_stake_of<T0>(arg0, arg1), 13836187910854410249);
    }

    fun credit_referral<T0>(arg0: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::access::Auth, arg1: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T0>, arg2: address, arg3: u64) : 0x1::option::Option<0x2::object::ID> {
        let v0 = if (0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::account::account_exists(0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::uid<T0>(arg1), arg2)) {
            let v1 = 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::account::held_account(0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::uid<T0>(arg1), arg2);
            let v2 = 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::referral_book::take_pending(arg0, 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::uid_mut<T0>(arg0, arg1), arg2);
            if (v2 > 0) {
                0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::release_referral_owed<T0>(arg0, arg1, v2);
                0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::credit_account_free<T0>(arg0, arg1, v1, v2);
                0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::events::emit_referral_settled_event(arg0, arg2, v1, v2);
            };
            0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::credit_account_free<T0>(arg0, arg1, v1, arg3);
            0x1::option::some<0x2::object::ID>(v1)
        } else {
            0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::referral_book::add_pending(arg0, 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::uid_mut<T0>(arg0, arg1), arg2, arg3);
            0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::accrue_referral_owed<T0>(arg0, arg1, arg3);
            0x1::option::none<0x2::object::ID>()
        };
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::events::emit_referral_payout_event(arg0, arg2, arg3, v0);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::referral_book::add_earned(arg0, 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::uid_mut<T0>(arg0, arg1), arg2, arg3);
        v0
    }

    public fun cut_retain<T0: drop, T1>(arg0: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>, arg1: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::Config, arg2: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::authority::AuthorityCap<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::authority::PACKAGE, 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::authority::ADMIN>, arg3: u64, arg4: u64) {
        let v0 = admin_enter<T0, T1>(arg0, arg1, arg2);
        let v1 = retain_mut<T1>(arg0, v0);
        assert!(arg3 <= v1.retain_bps && arg4 <= v1.until_ms, 13836750044764307469);
        v1.retain_bps = arg3;
        v1.until_ms = arg4;
        0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::events::retain(0x2::object::id<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>>(arg0), v0, 2, arg3, arg4, 0);
    }

    public(friend) fun day_ms() : u64 {
        86400000
    }

    public fun decl_account_id(arg0: &UnfundedBetV1) : 0x2::object::ID {
        arg0.account_id
    }

    public fun decl_stake(arg0: &UnfundedBetV1) : u64 {
        arg0.stake
    }

    public fun decl_unfunded(arg0: &UnfundedBetV1) : u64 {
        arg0.unfunded
    }

    public fun declaration<T0, T1>(arg0: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>, arg1: u64) : 0x1::option::Option<UnfundedBetV1> {
        let v0 = 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::uid<T1>(arg0);
        let v1 = DeclKey{
            name    : 0x1::type_name::with_defining_ids<T0>(),
            decl_id : arg1,
        };
        if (!0x2::dynamic_field::exists<DeclKey>(v0, v1)) {
            return 0x1::option::none<UnfundedBetV1>()
        };
        0x1::option::some<UnfundedBetV1>(*0x2::dynamic_field::borrow<DeclKey, UnfundedBetV1>(v0, v1))
    }

    fun declared_stake_of<T0>(arg0: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T0>, arg1: 0x1::type_name::TypeName) : u64 {
        let v0 = 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::uid<T0>(arg0);
        let v1 = UnfundedKey{name: arg1};
        if (!0x2::dynamic_field::exists<UnfundedKey>(v0, v1)) {
            return 0
        };
        0x2::dynamic_field::borrow<UnfundedKey, UnfundedV1>(v0, v1).open_stake
    }

    public(friend) fun enter<T0: drop, T1>(arg0: T0, arg1: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::Config, arg2: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>) : 0x1::type_name::TypeName {
        0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::hub::assert_live<T1>(arg2);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::assert_version(arg1);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::assert_version<T1>(arg2);
        0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::hub::ext_name<T0, T1>(arg0, arg1, arg2)
    }

    public fun finish_check<T0>(arg0: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T0>, arg1: 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::ReserveCheck) : FinishedReserveCheck {
        FinishedReserveCheck{
            exchange_id : 0x2::object::id<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T0>>(arg0),
            epoch       : 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::reserve_epoch<T0>(arg0),
            seen        : 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::finish_reserve_check<T0>(arg0, arg1),
        }
    }

    public fun free_cash<T0>(arg0: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T0>) : u64 {
        let v0 = (0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::lp_cash<T0>(arg0) as u128);
        let v1 = 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::reserve<T0>(arg0) + (unfunded_total<T0>(arg0) as u128);
        if (v0 > v1) {
            ((v0 - v1) as u64)
        } else {
            0
        }
    }

    fun headroom<T0>(arg0: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T0>, arg1: 0x1::type_name::TypeName) : u64 {
        let v0 = 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::uid<T0>(arg0);
        let v1 = LedgerKey{name: arg1};
        if (!0x2::dynamic_field::exists<LedgerKey>(v0, v1)) {
            return 0
        };
        let v2 = 0x2::dynamic_field::borrow<LedgerKey, LedgerV1>(v0, v1);
        let v3 = v2.down + v2.out;
        if (v2.up <= v3) {
            return 0
        };
        let v4 = v2.up - v3;
        if (v4 > 18446744073709551615) {
            18446744073709551615
        } else {
            (v4 as u64)
        }
    }

    public fun headroom_of<T0, T1>(arg0: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>) : u64 {
        headroom<T1>(arg0, 0x1::type_name::with_defining_ids<T0>())
    }

    public fun launch_retain_bps() : u64 {
        4667
    }

    public fun launch_retain_ms() : u64 {
        4838400000
    }

    public fun ledger<T0, T1>(arg0: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>) : (u64, u64, u64, u128, u128, u128) {
        let v0 = 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::uid<T1>(arg0);
        let v1 = LedgerKey{name: 0x1::type_name::with_defining_ids<T0>()};
        if (!0x2::dynamic_field::exists<LedgerKey>(v0, v1)) {
            return (0, 0, 0, 0, 0, 0)
        };
        let v2 = 0x2::dynamic_field::borrow<LedgerKey, LedgerV1>(v0, v1);
        (v2.open_stake, v2.open_net, v2.open_tracked, v2.up, v2.down, v2.out)
    }

    fun ledger_mut<T0>(arg0: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T0>, arg1: 0x1::type_name::TypeName) : &mut LedgerV1 {
        let v0 = 0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::hub::uid_mut<T0>(arg0);
        let v1 = LedgerKey{name: arg1};
        if (!0x2::dynamic_field::exists<LedgerKey>(v0, v1)) {
            let v2 = LedgerV1{
                open_stake   : 0,
                open_net     : 0,
                open_tracked : 0,
                up           : 0,
                down         : 0,
                out          : 0,
                mint_room    : 0,
                xp_room      : 0,
                ref_room     : 0,
                staged       : 0,
            };
            0x2::dynamic_field::add<LedgerKey, LedgerV1>(v0, v1, v2);
        };
        0x2::dynamic_field::borrow_mut<LedgerKey, LedgerV1>(v0, v1)
    }

    public fun lock_stake<T0: drop, T1>(arg0: T0, arg1: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::Config, arg2: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>, arg3: 0x2::object::ID, arg4: 0x2::balance::Balance<T1>) {
        let v0 = enter<T0, T1>(arg0, arg1, arg2);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::assert_unpaused(arg1, 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::pause_opens());
        let v1 = 0x2::balance::value<T1>(&arg4);
        let v2 = 0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::hub::auth<T1>(arg2);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::refund_escrow<T1>(&v2, arg2, arg3, arg4);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::debit_account_free<T1>(&v2, arg2, arg3, v1);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::lock_open<T1>(&v2, arg2, v1, 0);
        let v3 = ledger_mut<T1>(arg2, v0);
        v3.open_stake = v3.open_stake + v1;
        0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::events::stake_locked(0x2::object::id<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>>(arg2), v0, arg3, v1);
    }

    public fun lock_stake_unfunded<T0: drop, T1>(arg0: T0, arg1: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::Config, arg2: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>, arg3: 0x2::object::ID, arg4: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::account::Account<T1>, arg5: 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::account::PendingPermit, arg6: 0x2::balance::Balance<T1>, arg7: u64) : u64 {
        let v0 = enter<T0, T1>(arg0, arg1, arg2);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::account::assert_exchange<T1>(arg4, 0x2::object::id<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>>(arg2));
        let v1 = 0x2::object::id<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::account::Account<T1>>(arg4);
        let v2 = 0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::hub::auth<T1>(arg2);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::account::dec_pending_orders<T1>(&v2, arg4, arg5);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::assert_unpaused(arg1, 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::pause_opens());
        let v3 = 0x2::balance::value<T1>(&arg6);
        assert!(v3 > 0 && arg7 > 0, 13837874389893382163);
        assert!((arg7 as u128) <= (v3 as u128) * (ratio_of<T1>(arg2, v0) as u128), 13837874394188349459);
        let v4 = unfunded_mut<T1>(arg2, v0);
        assert!(v4.owner == arg3, 13838155882050093077);
        assert!((v4.open as u128) + (arg7 as u128) <= (v4.cap as u128), 13837874411368218643);
        let v5 = 0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::hub::auth<T1>(arg2);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::refund_escrow<T1>(&v5, arg2, v1, arg6);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::debit_account_free<T1>(&v5, arg2, v1, v3);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::lock_open<T1>(&v5, arg2, v3, 0);
        let v6 = ledger_mut<T1>(arg2, v0);
        v6.open_stake = v6.open_stake + v3;
        0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::events::stake_locked(0x2::object::id<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>>(arg2), v0, v1, v3);
        let v7 = unfunded_mut<T1>(arg2, v0);
        v7.open = v7.open + arg7;
        v7.open_stake = v7.open_stake + v3;
        let v8 = v7.next_decl;
        v7.next_decl = v8 + 1;
        let v9 = DeclKey{
            name    : v0,
            decl_id : v8,
        };
        let v10 = UnfundedBetV1{
            account_id : v1,
            stake      : v3,
            unfunded   : arg7,
        };
        0x2::dynamic_field::add<DeclKey, UnfundedBetV1>(0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::hub::uid_mut<T1>(arg2), v9, v10);
        move_total<T1>(arg2, arg7, true);
        0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::events::unfunded(0x2::object::id<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>>(arg2), v0, 0, v8, 0x1::option::some<0x2::object::ID>(v1), arg7, v7.open);
        v8
    }

    public fun max_retain_bps() : u64 {
        10000
    }

    public fun max_retain_span_ms() : u64 {
        18446744073709551615
    }

    public fun max_unfunded_cap() : u64 {
        18446744073709551615
    }

    public fun max_unfunded_mult() : u64 {
        249
    }

    fun move_total<T0>(arg0: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T0>, arg1: u64, arg2: bool) {
        let v0 = 0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::hub::uid_mut<T0>(arg0);
        let v1 = UnfundedTotalKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<UnfundedTotalKey>(v0, v1)) {
            let v2 = UnfundedTotalKey{dummy_field: false};
            let v3 = UnfundedTotalV1{open: 0};
            0x2::dynamic_field::add<UnfundedTotalKey, UnfundedTotalV1>(v0, v2, v3);
        };
        let v4 = UnfundedTotalKey{dummy_field: false};
        let v5 = 0x2::dynamic_field::borrow_mut<UnfundedTotalKey, UnfundedTotalV1>(v0, v4);
        let v6 = if (arg2) {
            v5.open + arg1
        } else {
            v5.open - arg1
        };
        v5.open = v6;
    }

    public(friend) fun new_finished_check(arg0: 0x2::object::ID, arg1: u64, arg2: vector<0x2::object::ID>) : FinishedReserveCheck {
        FinishedReserveCheck{
            exchange_id : arg0,
            epoch       : arg1,
            seen        : arg2,
        }
    }

    fun outflow<T0>(arg0: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::access::Auth, arg1: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T0>, arg2: u64) {
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::debit_lp<T0>(arg0, arg1, arg2);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::debit_tracked<T0>(arg0, arg1, 0x1::u64::min(arg2, 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::tracked_lp<T0>(arg1)));
    }

    public fun owed_total<T0>(arg0: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T0>) : u128 {
        let v0 = owed_total_exact<T0>(arg0);
        if (0x1::option::is_some<u128>(&v0)) {
            0x1::option::destroy_some<u128>(v0)
        } else {
            0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::reserve<T0>(arg0)
        }
    }

    public fun owed_total_exact<T0>(arg0: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T0>) : 0x1::option::Option<u128> {
        let v0 = 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::reserve_upnl<T0>(arg0);
        let v1 = 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::reserve_stress<T0>(arg0);
        if (v0 == 18446744073709551615 || v1 == 18446744073709551615) {
            return 0x1::option::none<u128>()
        };
        let v2 = 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::reserve<T0>(arg0);
        let v3 = (v0 as u128) + (v1 as u128);
        let v4 = if (v2 > v3) {
            v2 - v3
        } else {
            0
        };
        0x1::option::some<u128>(v4)
    }

    public fun pay_gas<T0: drop, T1>(arg0: T0, arg1: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::Config, arg2: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>, arg3: &FinishedReserveCheck, arg4: u64) : u64 {
        let v0 = enter<T0, T1>(arg0, arg1, arg2);
        assert_check<T1>(arg2, arg3);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::assert_unpaused(arg1, 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::pause_lp());
        let v1 = 0x1::u64::min(0x1::u64::min(arg4, free_cash<T1>(arg2)), headroom<T1>(arg2, v0));
        if (v1 == 0) {
            return 0
        };
        let v2 = ledger_mut<T1>(arg2, v0);
        v2.out = v2.out + (v1 as u128);
        let v3 = 0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::hub::auth<T1>(arg2);
        outflow<T1>(&v3, arg2, v1);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::add_fee<T1>(&v3, arg2, v1);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::assert_identity<T1>(arg2);
        0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::events::gas_paid(0x2::object::id<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>>(arg2), v0, v1);
        v1
    }

    public fun publish_referral<T0: drop, T1>(arg0: T0, arg1: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::Config, arg2: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>, arg3: &FinishedReserveCheck, arg4: address) : u64 {
        let v0 = enter<T0, T1>(arg0, arg1, arg2);
        assert_check<T1>(arg2, arg3);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::assert_unpaused(arg1, 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::pause_lp());
        let v1 = 0x1::u64::min(0x1::u64::min(staged_referral_of<T1>(arg2, v0, arg4), free_cash<T1>(arg2)), headroom<T1>(arg2, v0));
        if (v1 == 0) {
            return 0
        };
        let v2 = 0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::hub::uid_mut<T1>(arg2);
        let v3 = StagedKey{
            name : v0,
            who  : arg4,
        };
        let v4 = 0x2::dynamic_field::borrow_mut<StagedKey, u64>(v2, v3);
        *v4 = *v4 - v1;
        if (*v4 == 0) {
            let v5 = StagedKey{
                name : v0,
                who  : arg4,
            };
            0x2::dynamic_field::remove<StagedKey, u64>(v2, v5);
        };
        let v6 = ledger_mut<T1>(arg2, v0);
        v6.staged = v6.staged - v1;
        v6.out = v6.out + (v1 as u128);
        let v7 = 0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::hub::auth<T1>(arg2);
        outflow<T1>(&v7, arg2, v1);
        let v8 = credit_referral<T1>(&v7, arg2, arg4, v1);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::assert_identity<T1>(arg2);
        0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::events::referral_published(0x2::object::id<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>>(arg2), v0, arg4, v1, v8);
        v1
    }

    fun ratio_of<T0>(arg0: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T0>, arg1: 0x1::type_name::TypeName) : u64 {
        let v0 = 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::uid<T0>(arg0);
        let v1 = UnfundedRatioKey{name: arg1};
        if (0x2::dynamic_field::exists<UnfundedRatioKey>(v0, v1)) {
            *0x2::dynamic_field::borrow<UnfundedRatioKey, u64>(v0, v1)
        } else {
            249
        }
    }

    public fun release_unfunded<T0: drop, T1>(arg0: T0, arg1: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::Config, arg2: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>, arg3: u64) {
        let v0 = enter<T0, T1>(arg0, arg1, arg2);
        let v1 = take_decl<T1>(arg2, v0, arg3);
        0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::events::unfunded(0x2::object::id<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>>(arg2), v0, 1, arg3, 0x1::option::some<0x2::object::ID>(v1.account_id), v1.unfunded, unfunded_open_of<T1>(arg2, v0));
    }

    public fun reserve_checked<T0: drop, T1>(arg0: T0, arg1: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::Config, arg2: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>, arg3: &FinishedReserveCheck, arg4: u64) : u64 {
        let v0 = enter<T0, T1>(arg0, arg1, arg2);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::assert_unpaused(arg1, 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::pause_opens());
        assert_check<T1>(arg2, arg3);
        assert!(arg4 <= free_cash<T1>(arg2), 13835903601199153159);
        let v1 = 0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::hub::auth<T1>(arg2);
        let v2 = 0;
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::debit_lp<T1>(&v1, arg2, arg4);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::lock_open<T1>(&v1, arg2, arg4, 0);
        let v3 = ledger_mut<T1>(arg2, v0);
        v3.open_net = v3.open_net + arg4;
        v3.open_tracked = v3.open_tracked + v2;
        0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::events::reserved(0x2::object::id<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>>(arg2), v0, arg4, v2);
        v2
    }

    fun retain_bps_of<T0>(arg0: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T0>, arg1: 0x1::type_name::TypeName, arg2: u64) : u64 {
        let v0 = 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::uid<T0>(arg0);
        let v1 = RetainKey{name: arg1};
        if (!0x2::dynamic_field::exists<RetainKey>(v0, v1)) {
            return 0
        };
        let v2 = 0x2::dynamic_field::borrow<RetainKey, RetainV1>(v0, v1);
        if (arg2 < v2.until_ms) {
            v2.retain_bps
        } else {
            0
        }
    }

    fun retain_mut<T0>(arg0: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T0>, arg1: 0x1::type_name::TypeName) : &mut RetainV1 {
        let v0 = 0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::hub::uid_mut<T0>(arg0);
        let v1 = RetainKey{name: arg1};
        if (!0x2::dynamic_field::exists<RetainKey>(v0, v1)) {
            let v2 = RetainV1{
                retain_bps : 0,
                until_ms   : 0,
            };
            0x2::dynamic_field::add<RetainKey, RetainV1>(v0, v1, v2);
        };
        0x2::dynamic_field::borrow_mut<RetainKey, RetainV1>(v0, v1)
    }

    public fun retain_state<T0, T1>(arg0: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>) : (u64, u64) {
        let v0 = 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::uid<T1>(arg0);
        let v1 = RetainKey{name: 0x1::type_name::with_defining_ids<T0>()};
        if (!0x2::dynamic_field::exists<RetainKey>(v0, v1)) {
            return (0, 0)
        };
        let v2 = 0x2::dynamic_field::borrow<RetainKey, RetainV1>(v0, v1);
        (v2.retain_bps, v2.until_ms)
    }

    public fun rooms<T0, T1>(arg0: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>) : (u64, u64, u64) {
        let v0 = 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::uid<T1>(arg0);
        let v1 = LedgerKey{name: 0x1::type_name::with_defining_ids<T0>()};
        if (!0x2::dynamic_field::exists<LedgerKey>(v0, v1)) {
            return (0, 0, 0)
        };
        let v2 = 0x2::dynamic_field::borrow<LedgerKey, LedgerV1>(v0, v1);
        (v2.mint_room, v2.xp_room, v2.ref_room)
    }

    public fun route_fee<T0: drop, T1>(arg0: T0, arg1: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::Config, arg2: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>, arg3: &FinishedReserveCheck, arg4: u64, arg5: &0x2::clock::Clock) : (u64, u64) {
        let v0 = enter<T0, T1>(arg0, arg1, arg2);
        assert_check<T1>(arg2, arg3);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::assert_unpaused(arg1, 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::pause_lp());
        let v1 = retain_bps_of<T1>(arg2, v0, 0x2::clock::timestamp_ms(arg5));
        let v2 = tranche(arg4, v1, 0x1::u64::min(free_cash<T1>(arg2), headroom<T1>(arg2, v0)));
        let v3 = 0xa12d32dd4380fba21a9892cfef1288dc30717ced46f3558df00549906f8c8a26::safety::bps_of(v2, v1);
        let v4 = v2 - v3;
        let v5 = 0;
        let v6 = 0;
        if (v4 > 0) {
            let v7 = ledger_mut<T1>(arg2, v0);
            v7.out = v7.out + (v4 as u128);
            let (v8, v9, v10) = split_of<T1>(arg2, v0);
            let v11 = 0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::hub::auth<T1>(arg2);
            outflow<T1>(&v11, arg2, v4);
            0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::add_fee<T1>(&v11, arg2, v4);
            if (v8) {
                0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::route_retained<T1>(&v11, arg2, arg1, v4);
                v6 = 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::staker_fees<T1>(arg2) - 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::staker_fees<T1>(arg2);
                v5 = 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::lp_cash<T1>(arg2) - 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::lp_cash<T1>(arg2);
            } else {
                let v12 = 0x1::u64::min(0xa12d32dd4380fba21a9892cfef1288dc30717ced46f3558df00549906f8c8a26::safety::bps_of(v4, v10), v4);
                v5 = v12;
                let v13 = 0x1::u64::min(0xa12d32dd4380fba21a9892cfef1288dc30717ced46f3558df00549906f8c8a26::safety::bps_of(v4, v9), v4 - v12);
                v6 = v13;
                0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::move_fee_to_stakers<T1>(&v11, arg2, v13);
                0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::debit_fee_lp<T1>(&v11, arg2, v12);
                0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::realize_loss<T1>(&v11, arg2, v12, 0);
            };
            0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::assert_identity<T1>(arg2);
        };
        0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::events::fee_routed(0x2::object::id<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>>(arg2), v0, arg4, v3, v6, v4 - v6 - v5, v5);
        (v3, v4)
    }

    fun sat_add(arg0: u64, arg1: u64) : u64 {
        let v0 = 18446744073709551615;
        if (arg0 > v0 - arg1) {
            v0
        } else {
            arg0 + arg1
        }
    }

    public fun set_fee_split<T0: drop, T1>(arg0: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>, arg1: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::Config, arg2: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::authority::AuthorityCap<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::authority::PACKAGE, 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::authority::ADMIN>, arg3: bool, arg4: u64, arg5: u64) {
        let v0 = admin_enter<T0, T1>(arg0, arg1, arg2);
        assert!(arg4 + arg5 <= 10000, 13836468428053544971);
        let v1 = 0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::hub::uid_mut<T1>(arg0);
        let v2 = SplitKey{name: v0};
        if (0x2::dynamic_field::exists<SplitKey>(v1, v2)) {
            let v3 = SplitKey{name: v0};
            0x2::dynamic_field::remove<SplitKey, FeeSplitV1>(v1, v3);
        };
        let v4 = SplitKey{name: v0};
        let v5 = FeeSplitV1{
            inherit    : arg3,
            staker_bps : arg4,
            pool_bps   : arg5,
        };
        0x2::dynamic_field::add<SplitKey, FeeSplitV1>(v1, v4, v5);
        0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::events::fee_split(0x2::object::id<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>>(arg0), v0, arg3, arg4, arg5);
    }

    public fun set_retain<T0: drop, T1>(arg0: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>, arg1: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::Config, arg2: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::authority::AuthorityCap<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::authority::PACKAGE, 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::authority::ADMIN>, arg3: u64, arg4: u64, arg5: &0x2::clock::Clock) {
        let v0 = admin_enter<T0, T1>(arg0, arg1, arg2);
        assert!(arg3 <= 10000, 13836749984634765325);
        let v1 = retain_mut<T1>(arg0, v0);
        v1.retain_bps = arg3;
        v1.until_ms = arg4;
        0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::events::retain(0x2::object::id<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>>(arg0), v0, 0, arg3, arg4, 0);
    }

    public fun set_unfunded_cap<T0, T1>(arg0: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>, arg1: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::Config, arg2: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::authority::AuthorityCap<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::authority::PACKAGE, 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::authority::ADMIN>, arg3: 0x2::object::ID, arg4: u64, arg5: &0x2::clock::Clock) {
        let v0 = admin_enter<T0, T1>(arg0, arg1, arg2);
        let v1 = 0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::hub::uid_mut<T1>(arg0);
        let v2 = UnfundedKey{name: v0};
        if (!0x2::dynamic_field::exists<UnfundedKey>(v1, v2)) {
            let v3 = UnfundedKey{name: v0};
            let v4 = UnfundedV1{
                owner       : arg3,
                open        : 0,
                open_stake  : 0,
                cap         : 0,
                next_decl   : 1,
                queued      : 0,
                paid_now    : 0,
                last_win_ms : 0,
            };
            0x2::dynamic_field::add<UnfundedKey, UnfundedV1>(v1, v3, v4);
        };
        let v5 = UnfundedKey{name: v0};
        let v6 = 0x2::dynamic_field::borrow_mut<UnfundedKey, UnfundedV1>(v1, v5);
        let v7 = v6.last_win_ms == 0 || 0x2::clock::timestamp_ms(arg5) >= v6.last_win_ms + 86400000;
        assert!(v6.owner == arg3 || v6.open == 0 && v7, 13839282245813927965);
        v6.owner = arg3;
        v6.cap = arg4;
        0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::events::unfunded(0x2::object::id<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>>(arg0), v0, 2, 0, 0x1::option::none<0x2::object::ID>(), arg4, v6.open);
    }

    public fun set_unfunded_ratio<T0, T1>(arg0: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>, arg1: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::Config, arg2: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::authority::AuthorityCap<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::authority::PACKAGE, 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::authority::ADMIN>, arg3: u64) {
        let v0 = admin_enter<T0, T1>(arg0, arg1, arg2);
        assert!(arg3 > 0, 13839563810985082911);
        let v1 = 0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::hub::uid_mut<T1>(arg0);
        let v2 = UnfundedRatioKey{name: v0};
        if (0x2::dynamic_field::exists<UnfundedRatioKey>(v1, v2)) {
            *0x2::dynamic_field::borrow_mut<UnfundedRatioKey, u64>(v1, v2) = arg3;
        } else {
            0x2::dynamic_field::add<UnfundedRatioKey, u64>(v1, v2, arg3);
        };
        0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::events::unfunded(0x2::object::id<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>>(arg0), v0, 5, 0, 0x1::option::none<0x2::object::ID>(), arg3, 0);
    }

    public fun settle_loss<T0: drop, T1>(arg0: T0, arg1: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::Config, arg2: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: &0x2::clock::Clock) : u64 {
        let v0 = enter<T0, T1>(arg0, arg1, arg2);
        assert!(arg6 <= 10000, 13837592644333600785);
        close_open<T1>(arg2, v0, arg3, arg4, arg5);
        let v1 = 0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::hub::auth<T1>(arg2);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::unlock_all<T1>(&v1, arg2, arg3 + arg4);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::credit_lp_exact<T1>(&v1, arg2, arg4, arg5);
        let v2 = 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::realize_loss<T1>(&v1, arg2, arg3, arg6);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::assert_identity<T1>(arg2);
        0xe5c797e7be1d7e69ed8f280dda2579611e929c82d62321d04630847f6cb7b134::mint_cap::note_pnl<T1>(&v1, arg2, 0x2::clock::timestamp_ms(arg7), arg3 - v2, 0);
        let v3 = ledger_mut<T1>(arg2, v0);
        v3.up = v3.up + ((arg3 - v2) as u128);
        v3.mint_room = sat_add(v3.mint_room, arg3);
        v3.xp_room = sat_add(v3.xp_room, arg3);
        v3.ref_room = sat_add(v3.ref_room, arg3);
        0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::events::settled(0x2::object::id<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>>(arg2), v0, 0x1::option::none<0x2::object::ID>(), 1, arg3, arg4, arg5, v2);
        v2
    }

    public fun settle_refund<T0: drop, T1>(arg0: T0, arg1: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::Config, arg2: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>, arg3: 0x2::object::ID, arg4: u64, arg5: u64, arg6: u64) {
        let v0 = enter<T0, T1>(arg0, arg1, arg2);
        close_open<T1>(arg2, v0, arg4, arg5, arg6);
        let v1 = 0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::hub::auth<T1>(arg2);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::unlock_all<T1>(&v1, arg2, arg4 + arg5);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::credit_lp_exact<T1>(&v1, arg2, arg5, arg6);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::credit_account_free<T1>(&v1, arg2, arg3, arg4);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::assert_identity<T1>(arg2);
        0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::events::settled(0x2::object::id<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>>(arg2), v0, 0x1::option::some<0x2::object::ID>(arg3), 2, arg4, arg5, arg6, 0);
    }

    public fun settle_win<T0: drop, T1>(arg0: T0, arg1: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::Config, arg2: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>, arg3: 0x2::object::ID, arg4: u64, arg5: u64, arg6: u64, arg7: &0x2::clock::Clock) {
        let v0 = enter<T0, T1>(arg0, arg1, arg2);
        close_open<T1>(arg2, v0, arg4, arg5, arg6);
        let v1 = 0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::hub::auth<T1>(arg2);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::unlock_all<T1>(&v1, arg2, arg4 + arg5);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::credit_account_free<T1>(&v1, arg2, arg3, arg4 + arg5);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::debit_tracked<T1>(&v1, arg2, arg5);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::assert_identity<T1>(arg2);
        0xe5c797e7be1d7e69ed8f280dda2579611e929c82d62321d04630847f6cb7b134::mint_cap::note_pnl<T1>(&v1, arg2, 0x2::clock::timestamp_ms(arg7), 0, arg5);
        let v2 = ledger_mut<T1>(arg2, v0);
        v2.down = v2.down + (arg5 as u128);
        v2.xp_room = sat_add(v2.xp_room, arg4);
        v2.ref_room = sat_add(v2.ref_room, arg4);
        0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::events::settled(0x2::object::id<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>>(arg2), v0, 0x1::option::some<0x2::object::ID>(arg3), 0, arg4, arg5, arg6, 0);
    }

    public fun settle_win_queued<T0: drop, T1>(arg0: T0, arg1: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::Config, arg2: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>, arg3: 0x2::object::ID, arg4: address, arg5: u64, arg6: u64, arg7: u64, arg8: &0x2::clock::Clock) : (u64, u64) {
        let v0 = enter<T0, T1>(arg0, arg1, arg2);
        let v1 = if (arg7 == 0) {
            0
        } else {
            let v2 = take_decl<T1>(arg2, v0, arg7);
            assert!(v2.account_id == arg3 && v2.stake == arg5, 13838437563185365015);
            v2.unfunded
        };
        close_open<T1>(arg2, v0, arg5, arg6, 0);
        let v3 = 0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::hub::auth<T1>(arg2);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::unlock_all<T1>(&v3, arg2, arg5 + arg6);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::credit_account_free<T1>(&v3, arg2, arg3, arg5 + arg6);
        let v4 = arg6 + v1;
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::debit_tracked<T1>(&v3, arg2, v4);
        let v5 = 0;
        let v6 = 0;
        if (v1 > 0) {
            let v7 = 4503599627370496 | arg7;
            if (!0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::queue_nonempty<T1>(arg2) && 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::lp_cash<T1>(arg2) >= v1) {
                0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::debit_lp<T1>(&v3, arg2, v1);
                0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::credit_account_free<T1>(&v3, arg2, arg3, v1);
                v6 = v1;
            } else {
                0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::enqueue_with_builder<T1>(&v3, arg2, arg4, arg3, v1, 0, v7, 0x1::option::none<u32>(), 0, 0);
                v5 = v1;
            };
            let v8 = unfunded_mut<T1>(arg2, v0);
            v8.paid_now = v8.paid_now + (v6 as u128);
            v8.queued = v8.queued + (v5 as u128);
            v8.last_win_ms = 0x2::clock::timestamp_ms(arg8);
            0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::events::unfunded(0x2::object::id<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>>(arg2), v0, 4, arg7, 0x1::option::some<0x2::object::ID>(arg3), v1, v8.open);
            0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::events::queue_win(0x2::object::id<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>>(arg2), v0, arg7, arg3, v7, v6, v5);
        };
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::assert_identity<T1>(arg2);
        0xe5c797e7be1d7e69ed8f280dda2579611e929c82d62321d04630847f6cb7b134::mint_cap::note_pnl<T1>(&v3, arg2, 0x2::clock::timestamp_ms(arg8), 0, v4);
        let v9 = ledger_mut<T1>(arg2, v0);
        v9.down = v9.down + (v4 as u128);
        v9.xp_room = sat_add(v9.xp_room, arg5);
        v9.ref_room = sat_add(v9.ref_room, arg5);
        0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::events::settled(0x2::object::id<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>>(arg2), v0, 0x1::option::some<0x2::object::ID>(arg3), 0, arg5, v4, 0, 0);
        (v6, v5)
    }

    fun split_of<T0>(arg0: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T0>, arg1: 0x1::type_name::TypeName) : (bool, u64, u64) {
        let v0 = 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::uid<T0>(arg0);
        let v1 = SplitKey{name: arg1};
        if (!0x2::dynamic_field::exists<SplitKey>(v0, v1)) {
            return (true, 0, 0)
        };
        let v2 = 0x2::dynamic_field::borrow<SplitKey, FeeSplitV1>(v0, v1);
        (v2.inherit, v2.staker_bps, v2.pool_bps)
    }

    public fun stage_referral<T0: drop, T1>(arg0: T0, arg1: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::Config, arg2: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>, arg3: address, arg4: u64) : (address, u64, address, u64) {
        let v0 = enter<T0, T1>(arg0, arg1, arg2);
        take_room<T1>(arg2, v0, 2, arg4);
        let (v1, v2, v3, v4) = 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::referral_book::payout_targets(0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::uid<T1>(arg2), arg3);
        let v5 = if (arg4 == 0) {
            true
        } else if (!v1) {
            true
        } else {
            !0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::referral_accrual_live(arg1)
        };
        if (v5) {
            return (@0x0, 0, @0x0, 0)
        };
        let v6 = 0x1::u64::min(0xa12d32dd4380fba21a9892cfef1288dc30717ced46f3558df00549906f8c8a26::safety::bps_of(arg4, 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::referral_fee_bps(arg1)), arg4);
        let (v7, v8) = if (v3) {
            (v4, 0x1::u64::min(0xa12d32dd4380fba21a9892cfef1288dc30717ced46f3558df00549906f8c8a26::safety::bps_of(arg4, 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::second_level_fee_bps(arg1)), arg4 - v6))
        } else {
            (@0x0, 0)
        };
        add_staged<T1>(arg2, v0, v2, v6);
        add_staged<T1>(arg2, v0, v7, v8);
        0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::events::referral_staged(0x2::object::id<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>>(arg2), v0, arg3, arg4, v2, v6, v7, v8);
        (v2, v6, v7, v8)
    }

    public fun staged_referral<T0, T1>(arg0: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>, arg1: address) : u64 {
        staged_referral_of<T1>(arg0, 0x1::type_name::with_defining_ids<T0>(), arg1)
    }

    fun staged_referral_of<T0>(arg0: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T0>, arg1: 0x1::type_name::TypeName, arg2: address) : u64 {
        let v0 = 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::uid<T0>(arg0);
        let v1 = StagedKey{
            name : arg1,
            who  : arg2,
        };
        if (0x2::dynamic_field::exists<StagedKey>(v0, v1)) {
            *0x2::dynamic_field::borrow<StagedKey, u64>(v0, v1)
        } else {
            0
        }
    }

    public fun staged_referral_total<T0, T1>(arg0: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>) : u64 {
        let v0 = 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::uid<T1>(arg0);
        let v1 = LedgerKey{name: 0x1::type_name::with_defining_ids<T0>()};
        if (!0x2::dynamic_field::exists<LedgerKey>(v0, v1)) {
            return 0
        };
        0x2::dynamic_field::borrow<LedgerKey, LedgerV1>(v0, v1).staged
    }

    fun take_decl<T0>(arg0: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T0>, arg1: 0x1::type_name::TypeName, arg2: u64) : UnfundedBetV1 {
        let v0 = DeclKey{
            name    : arg1,
            decl_id : arg2,
        };
        assert!(0x2::dynamic_field::exists<DeclKey>(0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::uid<T0>(arg0), v0), 13838439830928097303);
        let v1 = 0x2::dynamic_field::remove<DeclKey, UnfundedBetV1>(0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::hub::uid_mut<T0>(arg0), v0);
        let v2 = unfunded_mut<T0>(arg0, arg1);
        v2.open = v2.open - v1.unfunded;
        v2.open_stake = v2.open_stake - v1.stake;
        move_total<T0>(arg0, v1.unfunded, false);
        v1
    }

    public(friend) fun take_room<T0>(arg0: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T0>, arg1: 0x1::type_name::TypeName, arg2: u8, arg3: u64) {
        let v0 = if (arg2 == 0) {
            &mut ledger_mut<T0>(arg0, arg1).mint_room
        } else if (arg2 == 1) {
            &mut ledger_mut<T0>(arg0, arg1).xp_room
        } else {
            &mut ledger_mut<T0>(arg0, arg1).ref_room
        };
        assert!(arg3 <= *v0, 13837313694797529103);
        *v0 = *v0 - arg3;
    }

    public fun tap_claim_tag() : u64 {
        4503599627370496
    }

    public(friend) fun tranche(arg0: u64, arg1: u64, arg2: u64) : u64 {
        if (arg1 >= 10000) {
            return arg0
        };
        let v0 = (arg2 as u128) * 10000 / ((10000 - arg1) as u128) + 1;
        let v1 = if (v0 < (arg0 as u128)) {
            (v0 as u64)
        } else {
            arg0
        };
        let v2 = v1;
        while (v2 > 0 && v2 - 0xa12d32dd4380fba21a9892cfef1288dc30717ced46f3558df00549906f8c8a26::safety::bps_of(v2, arg1) > arg2) {
            v2 = v2 - 1;
        };
        v2
    }

    fun unfunded_mut<T0>(arg0: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T0>, arg1: 0x1::type_name::TypeName) : &mut UnfundedV1 {
        let v0 = 0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::hub::uid_mut<T0>(arg0);
        let v1 = UnfundedKey{name: arg1};
        assert!(0x2::dynamic_field::exists<UnfundedKey>(v0, v1), 13838158291526746133);
        let v2 = UnfundedKey{name: arg1};
        0x2::dynamic_field::borrow_mut<UnfundedKey, UnfundedV1>(v0, v2)
    }

    fun unfunded_open_of<T0>(arg0: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T0>, arg1: 0x1::type_name::TypeName) : u64 {
        let v0 = 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::uid<T0>(arg0);
        let v1 = UnfundedKey{name: arg1};
        if (!0x2::dynamic_field::exists<UnfundedKey>(v0, v1)) {
            return 0
        };
        0x2::dynamic_field::borrow<UnfundedKey, UnfundedV1>(v0, v1).open
    }

    public fun unfunded_owner<T0, T1>(arg0: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>) : 0x1::option::Option<0x2::object::ID> {
        let v0 = 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::uid<T1>(arg0);
        let v1 = UnfundedKey{name: 0x1::type_name::with_defining_ids<T0>()};
        if (!0x2::dynamic_field::exists<UnfundedKey>(v0, v1)) {
            return 0x1::option::none<0x2::object::ID>()
        };
        0x1::option::some<0x2::object::ID>(0x2::dynamic_field::borrow<UnfundedKey, UnfundedV1>(v0, v1).owner)
    }

    public fun unfunded_ratio<T0, T1>(arg0: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>) : u64 {
        ratio_of<T1>(arg0, 0x1::type_name::with_defining_ids<T0>())
    }

    public fun unfunded_total<T0>(arg0: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T0>) : u64 {
        let v0 = 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::uid<T0>(arg0);
        let v1 = UnfundedTotalKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<UnfundedTotalKey>(v0, v1)) {
            return 0
        };
        let v2 = UnfundedTotalKey{dummy_field: false};
        0x2::dynamic_field::borrow<UnfundedTotalKey, UnfundedTotalV1>(v0, v2).open
    }

    public fun unfunded_uncovered<T0>(arg0: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T0>) : u64 {
        let v0 = (0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::lp_cash<T0>(arg0) as u128);
        let v1 = 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::reserve<T0>(arg0);
        let v2 = if (v0 > v1) {
            v0 - v1
        } else {
            0
        };
        let v3 = (unfunded_total<T0>(arg0) as u128);
        if (v3 > v2) {
            ((v3 - v2) as u64)
        } else {
            0
        }
    }

    // decompiled from Move bytecode v7
}

