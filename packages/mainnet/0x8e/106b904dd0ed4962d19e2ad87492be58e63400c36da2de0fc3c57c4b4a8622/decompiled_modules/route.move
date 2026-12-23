module 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::route {
    public fun route_tap_edge<T0>(arg0: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg2: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg3: &0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::ext::FinishedReserveCheck, arg4: vector<address>, arg5: &0x2::clock::Clock) : (u64, u64, u64) {
        let v0 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::ledger::bind<T0>(arg0, arg2, arg1);
        let v1 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::ledger::pay_gas<T0>(&v0, arg2, arg1, arg3, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::min(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::gas_due<T0>(arg0), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::free_cash<T0>(arg0, arg1)));
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::take_gas_due<T0>(arg0, v1);
        let v2 = 0;
        let v3 = false;
        0x1::vector::reverse<address>(&mut arg4);
        let v4 = 0;
        while (v4 < 0x1::vector::length<address>(&arg4)) {
            let v5 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::ledger::publish_referral<T0>(&v0, arg2, arg1, arg3, 0x1::vector::pop_back<address>(&mut arg4), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::free_cash<T0>(arg0, arg1));
            if (0x1::option::is_some<u64>(&v5)) {
                v2 = v2 + 0x1::option::destroy_some<u64>(v5);
            } else {
                v3 = true;
            };
            v4 = v4 + 1;
        };
        0x1::vector::destroy_empty<address>(arg4);
        let v6 = if (v3) {
            0
        } else {
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::min(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::route_due<T0>(arg0), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::free_cash<T0>(arg0, arg1))
        };
        let (v7, v8) = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::ledger::route_fee<T0>(&v0, arg2, arg1, arg3, v6, arg5);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::take_due<T0>(arg0, v7 + v8);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_route_tap_edge_event(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::id<T0>(arg0), v7 + v8, v1, v2, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::hwm<T0>(arg0));
        (v1, v2, v7 + v8)
    }

    // decompiled from Move bytecode v7
}

