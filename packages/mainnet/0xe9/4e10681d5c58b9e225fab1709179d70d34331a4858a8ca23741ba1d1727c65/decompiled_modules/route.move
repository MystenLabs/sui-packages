module 0xe94e10681d5c58b9e225fab1709179d70d34331a4858a8ca23741ba1d1727c65::route {
    public fun route_tap_edge<T0>(arg0: &mut 0xe94e10681d5c58b9e225fab1709179d70d34331a4858a8ca23741ba1d1727c65::registry::TapRegistry<T0>, arg1: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T0>, arg2: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::Config, arg3: &0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::ext::FinishedReserveCheck, arg4: vector<address>, arg5: &0x2::clock::Clock) : (u64, u64, u64) {
        let v0 = 0xe94e10681d5c58b9e225fab1709179d70d34331a4858a8ca23741ba1d1727c65::ledger::bind<T0>(arg0, arg2, arg1);
        let v1 = 0xe94e10681d5c58b9e225fab1709179d70d34331a4858a8ca23741ba1d1727c65::ledger::pay_gas<T0>(&v0, arg2, arg1, arg3, 0xe94e10681d5c58b9e225fab1709179d70d34331a4858a8ca23741ba1d1727c65::math::min(0xe94e10681d5c58b9e225fab1709179d70d34331a4858a8ca23741ba1d1727c65::registry::gas_due<T0>(arg0), 0xe94e10681d5c58b9e225fab1709179d70d34331a4858a8ca23741ba1d1727c65::registry::free_cash<T0>(arg0, arg1)));
        0xe94e10681d5c58b9e225fab1709179d70d34331a4858a8ca23741ba1d1727c65::registry::take_gas_due<T0>(arg0, v1);
        let v2 = 0;
        let v3 = false;
        0x1::vector::reverse<address>(&mut arg4);
        let v4 = 0;
        while (v4 < 0x1::vector::length<address>(&arg4)) {
            let v5 = 0xe94e10681d5c58b9e225fab1709179d70d34331a4858a8ca23741ba1d1727c65::ledger::publish_referral<T0>(&v0, arg2, arg1, arg3, 0x1::vector::pop_back<address>(&mut arg4), 0xe94e10681d5c58b9e225fab1709179d70d34331a4858a8ca23741ba1d1727c65::registry::free_cash<T0>(arg0, arg1));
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
            0xe94e10681d5c58b9e225fab1709179d70d34331a4858a8ca23741ba1d1727c65::math::min(0xe94e10681d5c58b9e225fab1709179d70d34331a4858a8ca23741ba1d1727c65::registry::route_due<T0>(arg0), 0xe94e10681d5c58b9e225fab1709179d70d34331a4858a8ca23741ba1d1727c65::registry::free_cash<T0>(arg0, arg1))
        };
        let (v7, v8) = 0xe94e10681d5c58b9e225fab1709179d70d34331a4858a8ca23741ba1d1727c65::ledger::route_fee<T0>(&v0, arg2, arg1, arg3, v6, arg5);
        0xe94e10681d5c58b9e225fab1709179d70d34331a4858a8ca23741ba1d1727c65::registry::take_due<T0>(arg0, v7 + v8);
        0xe94e10681d5c58b9e225fab1709179d70d34331a4858a8ca23741ba1d1727c65::events::emit_route_tap_edge_event(0xe94e10681d5c58b9e225fab1709179d70d34331a4858a8ca23741ba1d1727c65::registry::id<T0>(arg0), v7 + v8, v1, v2, 0xe94e10681d5c58b9e225fab1709179d70d34331a4858a8ca23741ba1d1727c65::registry::hwm<T0>(arg0));
        (v1, v2, v7 + v8)
    }

    // decompiled from Move bytecode v7
}

