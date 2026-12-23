module 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::ledger {
    struct Bound has drop {
        exchange_id: 0x2::object::ID,
    }

    public(friend) fun can_open_unfunded<T0>(arg0: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg1: 0x2::object::ID, arg2: u64, arg3: u64) : bool {
        0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::ext::can_open_unfunded<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::tap_auth::TapAuth, T0>(arg0, arg1, arg2, arg3)
    }

    public(friend) fun owed_total<T0>(arg0: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>) : u128 {
        0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::ext::owed_total<T0>(arg0)
    }

    public(friend) fun pay_gas<T0>(arg0: &Bound, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg3: &0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::ext::FinishedReserveCheck, arg4: u64) : u64 {
        check<T0>(arg0, arg2);
        if (arg4 == 0) {
            return 0
        };
        0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::ext::pay_gas<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::tap_auth::TapAuth, T0>(w(), arg1, arg2, arg3, arg4)
    }

    public(friend) fun publish_referral<T0>(arg0: &Bound, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg3: &0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::ext::FinishedReserveCheck, arg4: address, arg5: u64) : 0x1::option::Option<u64> {
        check<T0>(arg0, arg2);
        if (0x1::u64::min(0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::ext::staged_referral<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::tap_auth::TapAuth, T0>(arg2, arg4), 0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::ext::headroom_of<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::tap_auth::TapAuth, T0>(arg2)) > arg5) {
            return 0x1::option::none<u64>()
        };
        0x1::option::some<u64>(0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::ext::publish_referral<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::tap_auth::TapAuth, T0>(w(), arg1, arg2, arg3, arg4))
    }

    public(friend) fun release_unfunded<T0>(arg0: &Bound, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg3: u64) {
        check<T0>(arg0, arg2);
        0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::ext::release_unfunded<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::tap_auth::TapAuth, T0>(w(), arg1, arg2, arg3);
    }

    public(friend) fun route_fee<T0>(arg0: &Bound, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg3: &0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::ext::FinishedReserveCheck, arg4: u64, arg5: &0x2::clock::Clock) : (u64, u64) {
        check<T0>(arg0, arg2);
        if (arg4 == 0) {
            return (0, 0)
        };
        0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::ext::route_fee<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::tap_auth::TapAuth, T0>(w(), arg1, arg2, arg3, arg4, arg5)
    }

    public(friend) fun settle_loss<T0>(arg0: &Bound, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg3: u64, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock) {
        check<T0>(arg0, arg2);
        0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::ext::settle_loss<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::tap_auth::TapAuth, T0>(w(), arg1, arg2, arg3, arg4, arg5, 0, arg6);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::assert_identity<T0>(arg2);
    }

    public(friend) fun settle_refund<T0>(arg0: &Bound, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg3: 0x2::object::ID, arg4: u64, arg5: u64, arg6: u64) {
        check<T0>(arg0, arg2);
        0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::ext::settle_refund<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::tap_auth::TapAuth, T0>(w(), arg1, arg2, arg3, arg4, arg5, arg6);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::assert_identity<T0>(arg2);
    }

    public(friend) fun settle_win_queued<T0>(arg0: &Bound, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg3: 0x2::object::ID, arg4: address, arg5: u64, arg6: u64, arg7: u64, arg8: &0x2::clock::Clock) : (u64, u64) {
        check<T0>(arg0, arg2);
        let (v0, v1) = 0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::ext::settle_win_queued<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::tap_auth::TapAuth, T0>(w(), arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::assert_identity<T0>(arg2);
        (v0, v1)
    }

    public(friend) fun stage_referral<T0>(arg0: &Bound, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg3: address, arg4: u64) : u64 {
        check<T0>(arg0, arg2);
        if (arg4 == 0) {
            return 0
        };
        let (_, v1, _, v3) = 0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::ext::stage_referral<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::tap_auth::TapAuth, T0>(w(), arg1, arg2, arg3, arg4);
        v1 + v3
    }

    public(friend) fun accrue_mint<T0>(arg0: &Bound, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg3: address, arg4: u64) {
        check<T0>(arg0, arg2);
        if (arg4 > 0) {
            0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::grants::accrue_mint<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::tap_auth::TapAuth, T0>(w(), arg1, arg2, arg3, arg4);
        };
    }

    public(friend) fun accrue_xp<T0>(arg0: &Bound, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg3: address, arg4: u64) {
        check<T0>(arg0, arg2);
        if (arg4 > 0) {
            0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::grants::accrue_xp<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::tap_auth::TapAuth, T0>(w(), arg1, arg2, arg3, arg4);
        };
    }

    public(friend) fun bind<T0>(arg0: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>) : Bound {
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_bound<T0>(arg0, arg1, arg2);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::assert_version(arg1);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::assert_version<T0>(arg2);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::tap_auth::assert_live(arg1);
        Bound{exchange_id: 0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>>(arg2)}
    }

    fun check<T0>(arg0: &Bound, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>) {
        assert!(arg0.exchange_id == 0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>>(arg1), 13835058227080855553);
    }

    public(friend) fun escrow_stake<T0>(arg0: &Bound, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg3: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::account::Account<T0>, arg4: u64) : (0x2::balance::Balance<T0>, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::account::PendingPermit) {
        check<T0>(arg0, arg2);
        let v0 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::tap_auth::issue_bound<T0>(arg1, arg2);
        let v1 = 0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::account::Account<T0>>(arg3);
        assert!(0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::free_balance<T0>(arg2, v1) >= arg4, 13835339766482206721);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::debit_account_free<T0>(&v0, arg2, v1, arg4);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::assert_identity<T0>(arg2);
        (0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::split_balance<T0>(&v0, arg2, arg4), 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::account::inc_pending_orders<T0>(&v0, arg3))
    }

    public fun hub_free_cash<T0>(arg0: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>) : u64 {
        0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::ext::free_cash<T0>(arg0)
    }

    public(friend) fun hub_unfunded<T0>(arg0: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>) : (bool, u64, u64) {
        let (v0, v1, _, v3, _, _) = 0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::ext::unfunded<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::tap_auth::TapAuth, T0>(arg0);
        (v0, v1, v3)
    }

    public(friend) fun lock_and_reserve<T0>(arg0: &Bound, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg3: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::account::Account<T0>, arg4: 0x2::balance::Balance<T0>, arg5: 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::account::PendingPermit, arg6: &0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::ext::FinishedReserveCheck, arg7: u64, arg8: u64, arg9: 0x2::object::ID) : (u64, u64) {
        check<T0>(arg0, arg2);
        let v0 = if (arg7 > 0) {
            0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::ext::reserve_checked<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::tap_auth::TapAuth, T0>(w(), arg1, arg2, arg6, arg7)
        } else {
            0
        };
        let v1 = if (arg8 > 0) {
            0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::ext::lock_stake_unfunded<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::tap_auth::TapAuth, T0>(w(), arg1, arg2, arg9, arg3, arg5, arg4, arg8)
        } else {
            0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::ext::lock_stake<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::tap_auth::TapAuth, T0>(w(), arg1, arg2, 0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::account::Account<T0>>(arg3), arg4);
            let v2 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::tap_auth::issue_bound<T0>(arg1, arg2);
            0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::account::dec_pending_orders<T0>(&v2, arg3, arg5);
            0
        };
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::assert_identity<T0>(arg2);
        (v0, v1)
    }

    public fun outflow_params<T0>(arg0: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: u64) : (u64, u64) {
        let (v0, _, v2) = 0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::ext::fee_split<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::tap_auth::TapAuth, T0>(arg0);
        let v3 = if (v0) {
            0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::lp_fee_share_bps(arg1)
        } else {
            v2
        };
        (0x1::u64::min(retain_bps<T0>(arg0, arg2), 10000), 0x1::u64::min(v3, 10000))
    }

    public(friend) fun refund_request<T0>(arg0: &Bound, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg3: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::account::Account<T0>, arg4: 0x2::balance::Balance<T0>, arg5: 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::account::PendingPermit) {
        check<T0>(arg0, arg2);
        let v0 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::tap_auth::issue_refund<T0>(arg1, arg2);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::refund_escrow<T0>(&v0, arg2, 0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::account::Account<T0>>(arg3), arg4);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::account::dec_pending_orders<T0>(&v0, arg3, arg5);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::assert_identity<T0>(arg2);
    }

    public fun retain_bps<T0>(arg0: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg1: u64) : u64 {
        0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::ext::retain<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::tap_auth::TapAuth, T0>(arg0, arg1)
    }

    public(friend) fun return_excess<T0>(arg0: &Bound, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg3: 0x2::object::ID, arg4: 0x2::balance::Balance<T0>) {
        check<T0>(arg0, arg2);
        let v0 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::tap_auth::issue_refund<T0>(arg1, arg2);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::refund_escrow<T0>(&v0, arg2, arg3, arg4);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::assert_identity<T0>(arg2);
    }

    fun w() : 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::tap_auth::TapAuth {
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::tap_auth::witness()
    }

    // decompiled from Move bytecode v7
}

