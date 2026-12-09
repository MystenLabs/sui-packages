module 0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::ext {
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

    public fun fee_split<T0, T1>(arg0: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T1>) : (bool, u64, u64) {
        split_of<T1>(arg0, 0x1::type_name::with_defining_ids<T0>())
    }

    public fun retain<T0, T1>(arg0: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T1>, arg1: u64) : u64 {
        retain_bps_of<T1>(arg0, 0x1::type_name::with_defining_ids<T0>(), arg1)
    }

    fun add_staged<T0>(arg0: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg1: 0x1::type_name::TypeName, arg2: address, arg3: u64) {
        if (arg3 == 0) {
            return
        };
        let v0 = 0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::hub::uid_mut<T0>(arg0);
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

    public(friend) fun admin_enter<T0, T1>(arg0: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T1>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>) : 0x1::type_name::TypeName {
        0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::hub::assert_live<T1>(arg0);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::assert_version(arg1);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::assert_admin(0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config>(arg1), arg2);
        0x1::type_name::with_defining_ids<T0>()
    }

    public fun assert_check<T0>(arg0: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg1: &FinishedReserveCheck) {
        assert!(arg1.exchange_id == 0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>>(arg0), 13835058592153075713);
        assert!(arg1.epoch == 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::reserve_epoch<T0>(arg0), 13835340071424884739);
        let v0 = 0;
        let v1 = 0;
        while (v1 < 0x1::vector::length<0x2::object::ID>(&arg1.seen)) {
            if (0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::in_oi_set<T0>(arg0, *0x1::vector::borrow<0x2::object::ID>(&arg1.seen, v1))) {
                v0 = v0 + 1;
            };
            v1 = v1 + 1;
        };
        assert!(v0 == 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::oi_markets<T0>(arg0), 13835621576466497541);
    }

    fun close_open<T0>(arg0: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg1: 0x1::type_name::TypeName, arg2: u64, arg3: u64, arg4: u64) {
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
        assert!(v1, 13836186308831608841);
        v0.open_stake = v0.open_stake - arg2;
        v0.open_net = v0.open_net - arg3;
        v0.open_tracked = v0.open_tracked - arg4;
    }

    fun credit_referral<T0>(arg0: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::access::Auth, arg1: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg2: address, arg3: u64) : 0x1::option::Option<0x2::object::ID> {
        let v0 = if (0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::account::account_exists(0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::uid<T0>(arg1), arg2)) {
            let v1 = 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::account::held_account(0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::uid<T0>(arg1), arg2);
            let v2 = 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::referral_book::take_pending(arg0, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::uid_mut<T0>(arg0, arg1), arg2);
            if (v2 > 0) {
                0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::release_referral_owed<T0>(arg0, arg1, v2);
                0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::credit_account_free<T0>(arg0, arg1, v1, v2);
                0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::events::emit_referral_settled_event(arg0, arg2, v1, v2);
            };
            0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::credit_account_free<T0>(arg0, arg1, v1, arg3);
            0x1::option::some<0x2::object::ID>(v1)
        } else {
            0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::referral_book::add_pending(arg0, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::uid_mut<T0>(arg0, arg1), arg2, arg3);
            0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::accrue_referral_owed<T0>(arg0, arg1, arg3);
            0x1::option::none<0x2::object::ID>()
        };
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::events::emit_referral_payout_event(arg0, arg2, arg3, v0);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::referral_book::add_earned(arg0, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::uid_mut<T0>(arg0, arg1), arg2, arg3);
        v0
    }

    public fun cut_retain<T0: drop, T1>(arg0: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T1>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg3: u64, arg4: u64) {
        let v0 = admin_enter<T0, T1>(arg0, arg1, arg2);
        let v1 = retain_mut<T1>(arg0, v0);
        assert!(arg3 <= v1.retain_bps && arg4 <= v1.until_ms, 13836748794928824333);
        v1.retain_bps = arg3;
        v1.until_ms = arg4;
        0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::events::retain(0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T1>>(arg0), v0, 2, arg3, arg4, 0);
    }

    public(friend) fun day_ms() : u64 {
        86400000
    }

    public(friend) fun enter<T0: drop, T1>(arg0: T0, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T1>) : 0x1::type_name::TypeName {
        0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::hub::assert_live<T1>(arg2);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::assert_version(arg1);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::assert_version<T1>(arg2);
        0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::hub::ext_name<T0, T1>(arg0, arg1, arg2)
    }

    public fun finish_check<T0>(arg0: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg1: 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::ReserveCheck) : FinishedReserveCheck {
        FinishedReserveCheck{
            exchange_id : 0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>>(arg0),
            epoch       : 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::reserve_epoch<T0>(arg0),
            seen        : 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::finish_reserve_check<T0>(arg0, arg1),
        }
    }

    public fun free_cash<T0>(arg0: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>) : u64 {
        let v0 = (0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::lp_cash<T0>(arg0) as u128);
        let v1 = 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::reserve<T0>(arg0);
        if (v0 > v1) {
            ((v0 - v1) as u64)
        } else {
            0
        }
    }

    fun headroom<T0>(arg0: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg1: 0x1::type_name::TypeName) : u64 {
        let v0 = 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::uid<T0>(arg0);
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

    public fun headroom_of<T0, T1>(arg0: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T1>) : u64 {
        headroom<T1>(arg0, 0x1::type_name::with_defining_ids<T0>())
    }

    public fun launch_retain_bps() : u64 {
        4667
    }

    public fun launch_retain_ms() : u64 {
        4838400000
    }

    public fun ledger<T0, T1>(arg0: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T1>) : (u64, u64, u64, u128, u128, u128) {
        let v0 = 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::uid<T1>(arg0);
        let v1 = LedgerKey{name: 0x1::type_name::with_defining_ids<T0>()};
        if (!0x2::dynamic_field::exists<LedgerKey>(v0, v1)) {
            return (0, 0, 0, 0, 0, 0)
        };
        let v2 = 0x2::dynamic_field::borrow<LedgerKey, LedgerV1>(v0, v1);
        (v2.open_stake, v2.open_net, v2.open_tracked, v2.up, v2.down, v2.out)
    }

    fun ledger_mut<T0>(arg0: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg1: 0x1::type_name::TypeName) : &mut LedgerV1 {
        let v0 = 0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::hub::uid_mut<T0>(arg0);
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

    public fun lock_stake<T0: drop, T1>(arg0: T0, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T1>, arg3: 0x2::object::ID, arg4: 0x2::balance::Balance<T1>) {
        let v0 = enter<T0, T1>(arg0, arg1, arg2);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::assert_unpaused(arg1, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::pause_opens());
        let v1 = 0x2::balance::value<T1>(&arg4);
        let v2 = 0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::hub::auth<T1>(arg2);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::refund_escrow<T1>(&v2, arg2, arg3, arg4);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::debit_account_free<T1>(&v2, arg2, arg3, v1);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::lock_open<T1>(&v2, arg2, v1, 0);
        let v3 = ledger_mut<T1>(arg2, v0);
        v3.open_stake = v3.open_stake + v1;
        0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::events::stake_locked(0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T1>>(arg2), v0, arg3, v1);
    }

    public fun max_retain_bps() : u64 {
        8000
    }

    public fun max_retain_span_ms() : u64 {
        31536000000
    }

    fun outflow<T0>(arg0: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::access::Auth, arg1: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg2: u64) {
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::debit_lp<T0>(arg0, arg1, arg2);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::debit_tracked<T0>(arg0, arg1, 0x1::u64::min(arg2, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::tracked_lp<T0>(arg1)));
    }

    public fun pay_gas<T0: drop, T1>(arg0: T0, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T1>, arg3: &FinishedReserveCheck, arg4: u64) : u64 {
        let v0 = enter<T0, T1>(arg0, arg1, arg2);
        assert_check<T1>(arg2, arg3);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::assert_unpaused(arg1, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::pause_lp());
        let v1 = 0x1::u64::min(0x1::u64::min(arg4, free_cash<T1>(arg2)), headroom<T1>(arg2, v0));
        if (v1 == 0) {
            return 0
        };
        let v2 = ledger_mut<T1>(arg2, v0);
        v2.out = v2.out + (v1 as u128);
        let v3 = 0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::hub::auth<T1>(arg2);
        outflow<T1>(&v3, arg2, v1);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::add_fee<T1>(&v3, arg2, v1);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::assert_identity<T1>(arg2);
        0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::events::gas_paid(0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T1>>(arg2), v0, v1);
        v1
    }

    public fun publish_referral<T0: drop, T1>(arg0: T0, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T1>, arg3: &FinishedReserveCheck, arg4: address) : u64 {
        let v0 = enter<T0, T1>(arg0, arg1, arg2);
        assert_check<T1>(arg2, arg3);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::assert_unpaused(arg1, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::pause_lp());
        let v1 = 0x1::u64::min(0x1::u64::min(staged_referral_of<T1>(arg2, v0, arg4), free_cash<T1>(arg2)), headroom<T1>(arg2, v0));
        if (v1 == 0) {
            return 0
        };
        let v2 = 0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::hub::uid_mut<T1>(arg2);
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
        let v7 = 0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::hub::auth<T1>(arg2);
        outflow<T1>(&v7, arg2, v1);
        let v8 = credit_referral<T1>(&v7, arg2, arg4, v1);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::assert_identity<T1>(arg2);
        0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::events::referral_published(0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T1>>(arg2), v0, arg4, v1, v8);
        v1
    }

    public fun reserve_checked<T0: drop, T1>(arg0: T0, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T1>, arg3: &FinishedReserveCheck, arg4: u64) : u64 {
        let v0 = enter<T0, T1>(arg0, arg1, arg2);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::assert_unpaused(arg1, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::pause_opens());
        assert_check<T1>(arg2, arg3);
        assert!(arg4 <= free_cash<T1>(arg2), 13835903227536998407);
        let v1 = 0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::hub::auth<T1>(arg2);
        let v2 = 0;
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::debit_lp<T1>(&v1, arg2, arg4);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::lock_open<T1>(&v1, arg2, arg4, 0);
        let v3 = ledger_mut<T1>(arg2, v0);
        v3.open_net = v3.open_net + arg4;
        v3.open_tracked = v3.open_tracked + v2;
        0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::events::reserved(0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T1>>(arg2), v0, arg4, v2);
        v2
    }

    fun retain_bps_of<T0>(arg0: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg1: 0x1::type_name::TypeName, arg2: u64) : u64 {
        let v0 = 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::uid<T0>(arg0);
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

    fun retain_mut<T0>(arg0: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg1: 0x1::type_name::TypeName) : &mut RetainV1 {
        let v0 = 0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::hub::uid_mut<T0>(arg0);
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

    public fun retain_state<T0, T1>(arg0: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T1>) : (u64, u64) {
        let v0 = 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::uid<T1>(arg0);
        let v1 = RetainKey{name: 0x1::type_name::with_defining_ids<T0>()};
        if (!0x2::dynamic_field::exists<RetainKey>(v0, v1)) {
            return (0, 0)
        };
        let v2 = 0x2::dynamic_field::borrow<RetainKey, RetainV1>(v0, v1);
        (v2.retain_bps, v2.until_ms)
    }

    public fun rooms<T0, T1>(arg0: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T1>) : (u64, u64, u64) {
        let v0 = 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::uid<T1>(arg0);
        let v1 = LedgerKey{name: 0x1::type_name::with_defining_ids<T0>()};
        if (!0x2::dynamic_field::exists<LedgerKey>(v0, v1)) {
            return (0, 0, 0)
        };
        let v2 = 0x2::dynamic_field::borrow<LedgerKey, LedgerV1>(v0, v1);
        (v2.mint_room, v2.xp_room, v2.ref_room)
    }

    public fun route_fee<T0: drop, T1>(arg0: T0, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T1>, arg3: &FinishedReserveCheck, arg4: u64, arg5: &0x2::clock::Clock) : (u64, u64) {
        let v0 = enter<T0, T1>(arg0, arg1, arg2);
        assert_check<T1>(arg2, arg3);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::assert_unpaused(arg1, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::pause_lp());
        let v1 = retain_bps_of<T1>(arg2, v0, 0x2::clock::timestamp_ms(arg5));
        let v2 = tranche(arg4, v1, 0x1::u64::min(free_cash<T1>(arg2), headroom<T1>(arg2, v0)));
        let v3 = 0xfbca715d01aa8698251ea1fd8452cb5a8a4d919f1733dc705acd57b53331193c::safety::bps_of(v2, v1);
        let v4 = v2 - v3;
        let v5 = 0;
        let v6 = 0;
        if (v4 > 0) {
            let v7 = ledger_mut<T1>(arg2, v0);
            v7.out = v7.out + (v4 as u128);
            let (v8, v9, v10) = split_of<T1>(arg2, v0);
            let v11 = 0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::hub::auth<T1>(arg2);
            outflow<T1>(&v11, arg2, v4);
            0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::add_fee<T1>(&v11, arg2, v4);
            if (v8) {
                0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::route_retained<T1>(&v11, arg2, arg1, v4);
                v6 = 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::staker_fees<T1>(arg2) - 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::staker_fees<T1>(arg2);
                v5 = 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::lp_cash<T1>(arg2) - 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::lp_cash<T1>(arg2);
            } else {
                let v12 = 0x1::u64::min(0xfbca715d01aa8698251ea1fd8452cb5a8a4d919f1733dc705acd57b53331193c::safety::bps_of(v4, v10), v4);
                v5 = v12;
                let v13 = 0x1::u64::min(0xfbca715d01aa8698251ea1fd8452cb5a8a4d919f1733dc705acd57b53331193c::safety::bps_of(v4, v9), v4 - v12);
                v6 = v13;
                0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::move_fee_to_stakers<T1>(&v11, arg2, v13);
                0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::debit_fee_lp<T1>(&v11, arg2, v12);
                0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::realize_loss<T1>(&v11, arg2, v12, 0);
            };
            0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::assert_identity<T1>(arg2);
        };
        0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::events::fee_routed(0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T1>>(arg2), v0, arg4, v3, v6, v4 - v6 - v5, v5);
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

    public fun set_fee_split<T0: drop, T1>(arg0: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T1>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg3: bool, arg4: u64, arg5: u64) {
        let v0 = admin_enter<T0, T1>(arg0, arg1, arg2);
        assert!(arg4 + arg5 <= 10000, 13836467186807996427);
        let v1 = 0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::hub::uid_mut<T1>(arg0);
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
        0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::events::fee_split(0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T1>>(arg0), v0, arg3, arg4, arg5);
    }

    public fun set_retain<T0: drop, T1>(arg0: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T1>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg3: u64, arg4: u64, arg5: &0x2::clock::Clock) {
        let v0 = admin_enter<T0, T1>(arg0, arg1, arg2);
        assert!(arg3 <= 8000 && arg4 <= 0x2::clock::timestamp_ms(arg5) + 31536000000, 13836748734799282189);
        let v1 = retain_mut<T1>(arg0, v0);
        v1.retain_bps = arg3;
        v1.until_ms = arg4;
        0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::events::retain(0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T1>>(arg0), v0, 0, arg3, arg4, 0);
    }

    public fun settle_loss<T0: drop, T1>(arg0: T0, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T1>, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: &0x2::clock::Clock) : u64 {
        let v0 = enter<T0, T1>(arg0, arg1, arg2);
        assert!(arg6 <= 10000, 13837592270671446033);
        close_open<T1>(arg2, v0, arg3, arg4, arg5);
        let v1 = 0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::hub::auth<T1>(arg2);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::unlock_all<T1>(&v1, arg2, arg3 + arg4);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::credit_lp_exact<T1>(&v1, arg2, arg4, arg5);
        let v2 = 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::realize_loss<T1>(&v1, arg2, arg3, arg6);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::assert_identity<T1>(arg2);
        0xfcf7dda4bdef66e8054865ef0cfe1b6e390ab0a14fc3e2b8f801754d49ddc04e::mint_cap::note_pnl<T1>(&v1, arg2, 0x2::clock::timestamp_ms(arg7), arg3 - v2, 0);
        let v3 = ledger_mut<T1>(arg2, v0);
        v3.up = v3.up + ((arg3 - v2) as u128);
        v3.mint_room = sat_add(v3.mint_room, arg3);
        v3.xp_room = sat_add(v3.xp_room, arg3);
        v3.ref_room = sat_add(v3.ref_room, arg3);
        0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::events::settled(0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T1>>(arg2), v0, 0x1::option::none<0x2::object::ID>(), 1, arg3, arg4, arg5, v2);
        v2
    }

    public fun settle_refund<T0: drop, T1>(arg0: T0, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T1>, arg3: 0x2::object::ID, arg4: u64, arg5: u64, arg6: u64) {
        let v0 = enter<T0, T1>(arg0, arg1, arg2);
        close_open<T1>(arg2, v0, arg4, arg5, arg6);
        let v1 = 0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::hub::auth<T1>(arg2);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::unlock_all<T1>(&v1, arg2, arg4 + arg5);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::credit_lp_exact<T1>(&v1, arg2, arg5, arg6);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::credit_account_free<T1>(&v1, arg2, arg3, arg4);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::assert_identity<T1>(arg2);
        0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::events::settled(0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T1>>(arg2), v0, 0x1::option::some<0x2::object::ID>(arg3), 2, arg4, arg5, arg6, 0);
    }

    public fun settle_win<T0: drop, T1>(arg0: T0, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T1>, arg3: 0x2::object::ID, arg4: u64, arg5: u64, arg6: u64, arg7: &0x2::clock::Clock) {
        let v0 = enter<T0, T1>(arg0, arg1, arg2);
        close_open<T1>(arg2, v0, arg4, arg5, arg6);
        let v1 = 0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::hub::auth<T1>(arg2);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::unlock_all<T1>(&v1, arg2, arg4 + arg5);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::credit_account_free<T1>(&v1, arg2, arg3, arg4 + arg5);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::debit_tracked<T1>(&v1, arg2, arg5);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::assert_identity<T1>(arg2);
        0xfcf7dda4bdef66e8054865ef0cfe1b6e390ab0a14fc3e2b8f801754d49ddc04e::mint_cap::note_pnl<T1>(&v1, arg2, 0x2::clock::timestamp_ms(arg7), 0, arg5);
        let v2 = ledger_mut<T1>(arg2, v0);
        v2.down = v2.down + (arg5 as u128);
        v2.xp_room = sat_add(v2.xp_room, arg4);
        v2.ref_room = sat_add(v2.ref_room, arg4);
        0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::events::settled(0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T1>>(arg2), v0, 0x1::option::some<0x2::object::ID>(arg3), 0, arg4, arg5, arg6, 0);
    }

    fun split_of<T0>(arg0: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg1: 0x1::type_name::TypeName) : (bool, u64, u64) {
        let v0 = 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::uid<T0>(arg0);
        let v1 = SplitKey{name: arg1};
        if (!0x2::dynamic_field::exists<SplitKey>(v0, v1)) {
            return (true, 0, 0)
        };
        let v2 = 0x2::dynamic_field::borrow<SplitKey, FeeSplitV1>(v0, v1);
        (v2.inherit, v2.staker_bps, v2.pool_bps)
    }

    public fun stage_referral<T0: drop, T1>(arg0: T0, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T1>, arg3: address, arg4: u64) : (address, u64, address, u64) {
        let v0 = enter<T0, T1>(arg0, arg1, arg2);
        take_room<T1>(arg2, v0, 2, arg4);
        let (v1, v2, v3, v4) = 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::referral_book::payout_targets(0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::uid<T1>(arg2), arg3);
        let v5 = if (arg4 == 0) {
            true
        } else if (!v1) {
            true
        } else {
            !0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::referral_accrual_live(arg1)
        };
        if (v5) {
            return (@0x0, 0, @0x0, 0)
        };
        let v6 = 0x1::u64::min(0xfbca715d01aa8698251ea1fd8452cb5a8a4d919f1733dc705acd57b53331193c::safety::bps_of(arg4, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::referral_fee_bps(arg1)), arg4);
        let (v7, v8) = if (v3) {
            (v4, 0x1::u64::min(0xfbca715d01aa8698251ea1fd8452cb5a8a4d919f1733dc705acd57b53331193c::safety::bps_of(arg4, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::second_level_fee_bps(arg1)), arg4 - v6))
        } else {
            (@0x0, 0)
        };
        add_staged<T1>(arg2, v0, v2, v6);
        add_staged<T1>(arg2, v0, v7, v8);
        0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::events::referral_staged(0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T1>>(arg2), v0, arg3, arg4, v2, v6, v7, v8);
        (v2, v6, v7, v8)
    }

    public fun staged_referral<T0, T1>(arg0: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T1>, arg1: address) : u64 {
        staged_referral_of<T1>(arg0, 0x1::type_name::with_defining_ids<T0>(), arg1)
    }

    fun staged_referral_of<T0>(arg0: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg1: 0x1::type_name::TypeName, arg2: address) : u64 {
        let v0 = 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::uid<T0>(arg0);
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

    public fun staged_referral_total<T0, T1>(arg0: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T1>) : u64 {
        let v0 = 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::uid<T1>(arg0);
        let v1 = LedgerKey{name: 0x1::type_name::with_defining_ids<T0>()};
        if (!0x2::dynamic_field::exists<LedgerKey>(v0, v1)) {
            return 0
        };
        0x2::dynamic_field::borrow<LedgerKey, LedgerV1>(v0, v1).staged
    }

    public(friend) fun take_room<T0>(arg0: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg1: 0x1::type_name::TypeName, arg2: u8, arg3: u64) {
        let v0 = if (arg2 == 0) {
            &mut ledger_mut<T0>(arg0, arg1).mint_room
        } else if (arg2 == 1) {
            &mut ledger_mut<T0>(arg0, arg1).xp_room
        } else {
            &mut ledger_mut<T0>(arg0, arg1).ref_room
        };
        assert!(arg3 <= *v0, 13837312118544531471);
        *v0 = *v0 - arg3;
    }

    public(friend) fun tranche(arg0: u64, arg1: u64, arg2: u64) : u64 {
        let v0 = (arg2 as u128) * 10000 / ((10000 - arg1) as u128) + 1;
        let v1 = if (v0 < (arg0 as u128)) {
            (v0 as u64)
        } else {
            arg0
        };
        let v2 = v1;
        while (v2 > 0 && v2 - 0xfbca715d01aa8698251ea1fd8452cb5a8a4d919f1733dc705acd57b53331193c::safety::bps_of(v2, arg1) > arg2) {
            v2 = v2 - 1;
        };
        v2
    }

    // decompiled from Move bytecode v7
}

