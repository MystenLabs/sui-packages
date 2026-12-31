module 0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::grants {
    struct AllowanceKey has copy, drop, store {
        name: 0x1::type_name::TypeName,
        kind: u8,
    }

    struct AllowanceV1 has drop, store {
        per_epoch: u64,
        epoch: u64,
        used: u64,
    }

    struct PendingKey has copy, drop, store {
        name: 0x1::type_name::TypeName,
        kind: u8,
        owner: address,
    }

    public fun allowance<T0, T1>(arg0: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>, arg1: u8, arg2: u64) : (u64, u64) {
        let v0 = 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::uid<T1>(arg0);
        let v1 = AllowanceKey{
            name : 0x1::type_name::with_defining_ids<T0>(),
            kind : arg1,
        };
        if (!0x2::dynamic_field::exists<AllowanceKey>(v0, v1)) {
            return (0, 0)
        };
        let v2 = 0x2::dynamic_field::borrow<AllowanceKey, AllowanceV1>(v0, v1);
        let v3 = if (v2.epoch == arg2 / 0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::ext::day_ms()) {
            v2.used
        } else {
            0
        };
        (v2.per_epoch, v3)
    }

    fun accrue<T0: drop, T1>(arg0: T0, arg1: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::Config, arg2: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>, arg3: address, arg4: u64, arg5: u8) {
        let v0 = 0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::ext::enter<T0, T1>(arg0, arg1, arg2);
        if (arg4 == 0) {
            return
        };
        0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::ext::take_room<T1>(arg2, v0, arg5, arg4);
        let v1 = 0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::hub::uid_mut<T1>(arg2);
        let v2 = PendingKey{
            name  : v0,
            kind  : arg5,
            owner : arg3,
        };
        if (0x2::dynamic_field::exists<PendingKey>(v1, v2)) {
            let v3 = 0x2::dynamic_field::borrow_mut<PendingKey, u64>(v1, v2);
            *v3 = *v3 + arg4;
        } else {
            0x2::dynamic_field::add<PendingKey, u64>(v1, v2, arg4);
        };
        0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::events::grant(0x2::object::id<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>>(arg2), v0, arg5, arg3, arg4, 0, 0, false);
    }

    public fun accrue_mint<T0: drop, T1>(arg0: T0, arg1: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::Config, arg2: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>, arg3: address, arg4: u64) {
        accrue<T0, T1>(arg0, arg1, arg2, arg3, arg4, 0);
    }

    public fun accrue_xp<T0: drop, T1>(arg0: T0, arg1: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::Config, arg2: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>, arg3: address, arg4: u64) {
        accrue<T0, T1>(arg0, arg1, arg2, arg3, arg4, 1);
    }

    fun allowance_mut<T0>(arg0: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T0>, arg1: 0x1::type_name::TypeName, arg2: u8) : &mut AllowanceV1 {
        assert!(arg2 == 0 || arg2 == 1, 13835059343772352513);
        let v0 = 0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::hub::uid_mut<T0>(arg0);
        let v1 = AllowanceKey{
            name : arg1,
            kind : arg2,
        };
        if (!0x2::dynamic_field::exists<AllowanceKey>(v0, v1)) {
            let v2 = AllowanceV1{
                per_epoch : 0,
                epoch     : 0,
                used      : 0,
            };
            0x2::dynamic_field::add<AllowanceKey, AllowanceV1>(v0, v1, v2);
        };
        0x2::dynamic_field::borrow_mut<AllowanceKey, AllowanceV1>(v0, v1)
    }

    public fun claim_mint<T0, T1, T2>(arg0: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>, arg1: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::Config, arg2: address, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : (u64, u64) {
        0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::hub::assert_live<T1>(arg0);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::assert_version(arg1);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::assert_version<T1>(arg0);
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::reward_supply<T1, T2>(arg0);
        let v1 = pending_of<T1>(arg0, v0, 0, arg2);
        if (v1 == 0 || 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::category_paused(arg1, 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::pause_fee_mint())) {
            return (0, 0)
        };
        let v2 = 0x2::clock::timestamp_ms(arg3);
        let v3 = v2 / 0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::ext::day_ms();
        let v4 = remaining<T1>(arg0, v0, 0, v3);
        if (v4 == 0) {
            return (0, 0)
        };
        let v5 = 0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::hub::auth<T1>(arg0);
        let v6 = 0x1::vector::empty<u64>();
        0x1::vector::push_back<u64>(&mut v6, v3);
        if (!0xe5c797e7be1d7e69ed8f280dda2579611e929c82d62321d04630847f6cb7b134::locked_mint::prepare<T1, T2>(&v5, arg0, arg2, v2, &v6)) {
            return (0, 0)
        };
        let v7 = fitting_basis<T1>(arg0, v1, 0x1::u64::min(v4, 18446744073709551615 - 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::reward_supply<T1, T2>(arg0)));
        if (v7 == 0) {
            return (0, 0)
        };
        let v8 = mint_for<T1>(arg0, v7);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::note_minted_loss<T1>(&v5, arg0, v7);
        use_allowance<T1>(arg0, v0, 0, v3, v8);
        take_pending<T1>(arg0, v0, 0, arg2, v7);
        if (v8 > 0) {
            0xe5c797e7be1d7e69ed8f280dda2579611e929c82d62321d04630847f6cb7b134::locked_mint::lock_loss<T1, T2>(&v5, arg0, arg2, 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::mint_reward<T1, T2>(&v5, arg0, v8, arg4), v7, v2, arg4);
        };
        0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::events::grant(0x2::object::id<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>>(arg0), v0, 0, arg2, v7, v8, v3, true);
        (v7, v8)
    }

    public fun claim_xp<T0, T1>(arg0: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>, arg1: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::Config, arg2: address, arg3: &0x2::clock::Clock) : u64 {
        0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::hub::assert_live<T1>(arg0);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::assert_version(arg1);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::assert_version<T1>(arg0);
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        let v1 = pending_of<T1>(arg0, v0, 1, arg2);
        let v2 = if (v1 == 0) {
            true
        } else if (0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::game_paused(arg1)) {
            true
        } else {
            !0xde3c36d56dab5b3f030dd39e4210d5db14a4858858825a5cded1707cf8aaea3::game_book::enabled(0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::uid(arg1))
        };
        if (v2) {
            return 0
        };
        let v3 = 0x2::clock::timestamp_ms(arg3);
        let v4 = v3 / 0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::ext::day_ms();
        let v5 = remaining<T1>(arg0, v0, 1, v4);
        let v6 = 0x1::u64::min(v1, v5);
        if (v6 == 0) {
            return 0
        };
        use_allowance<T1>(arg0, v0, 1, v4, v6);
        take_pending<T1>(arg0, v0, 1, arg2, v6);
        let v7 = 0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::hub::auth<T1>(arg0);
        let v8 = 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::uid_mut<T1>(&v7, arg0);
        0xde3c36d56dab5b3f030dd39e4210d5db14a4858858825a5cded1707cf8aaea3::game_book::note_fee_credit(&v7, v8, arg2, v6);
        0xde3c36d56dab5b3f030dd39e4210d5db14a4858858825a5cded1707cf8aaea3::game_book::settle_fee_achievement(&v7, v8, 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::uid(arg1), arg2, v3);
        0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::events::grant(0x2::object::id<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>>(arg0), v0, 1, arg2, v6, 0, v4, true);
        v6
    }

    public fun fitting_basis<T0>(arg0: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T0>, arg1: u64, arg2: u64) : u64 {
        if (mint_for<T0>(arg0, arg1) <= arg2) {
            return arg1
        };
        let v0 = 0;
        while (arg1 - v0 > 1) {
            let v1 = v0 + (arg1 - v0) / 2;
            if (mint_for<T0>(arg0, v1) <= arg2) {
                v0 = v1;
                continue
            };
            arg1 = v1;
        };
        v0
    }

    public fun kind_mint() : u8 {
        0
    }

    public fun kind_xp() : u8 {
        1
    }

    public fun launch_mint_per_epoch() : u64 {
        10000000000000000
    }

    public fun launch_xp_basis_per_epoch() : u64 {
        250000000000
    }

    public fun lower_allowance<T0: drop, T1>(arg0: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>, arg1: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::Config, arg2: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::authority::AuthorityCap<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::authority::PACKAGE, 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::authority::ADMIN>, arg3: u8, arg4: u64) {
        let v0 = 0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::ext::admin_enter<T0, T1>(arg0, arg1, arg2);
        let v1 = allowance_mut<T1>(arg0, v0, arg3);
        assert!(arg4 <= v1.per_epoch, 13835902952658960389);
        v1.per_epoch = arg4;
        0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::events::allowance(0x2::object::id<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>>(arg0), v0, arg3, 2, arg4, 0, 0);
    }

    public fun max_mint_per_epoch() : u64 {
        200000000000000000
    }

    fun max_per_epoch(arg0: u8) : u64 {
        assert!(arg0 == 0 || arg0 == 1, 13835059318002548737);
        if (arg0 == 0) {
            200000000000000000
        } else {
            10000000000000
        }
    }

    public fun max_xp_basis_per_epoch() : u64 {
        10000000000000
    }

    public fun mint_for<T0>(arg0: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T0>, arg1: u64) : u64 {
        minted_out(0x1::u64::max(0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::house_tail(0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::house_minted<T0>(arg0) + (arg1 as u128)), 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::tail_progress<T0>(arg0)), arg1)
    }

    public fun minted_out(arg0: u64, arg1: u64) : u64 {
        if (arg1 == 0) {
            return 0
        };
        let v0 = if (arg0 == 0) {
            (arg1 as u256) * (100000 as u256)
        } else {
            let v1 = (120000000000000 as u256);
            let v2 = v1 + (arg0 as u256);
            (arg1 as u256) * (100000 as u256) * v1 * v1 / v2 * v2
        };
        if (v0 > 18446744073709551615) {
            18446744073709551615
        } else {
            (v0 as u64)
        }
    }

    public fun pending_mint<T0, T1>(arg0: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>, arg1: address) : u64 {
        pending_of<T1>(arg0, 0x1::type_name::with_defining_ids<T0>(), 0, arg1)
    }

    fun pending_of<T0>(arg0: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T0>, arg1: 0x1::type_name::TypeName, arg2: u8, arg3: address) : u64 {
        let v0 = 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::uid<T0>(arg0);
        let v1 = PendingKey{
            name  : arg1,
            kind  : arg2,
            owner : arg3,
        };
        if (0x2::dynamic_field::exists<PendingKey>(v0, v1)) {
            *0x2::dynamic_field::borrow<PendingKey, u64>(v0, v1)
        } else {
            0
        }
    }

    public fun pending_xp<T0, T1>(arg0: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>, arg1: address) : u64 {
        pending_of<T1>(arg0, 0x1::type_name::with_defining_ids<T0>(), 1, arg1)
    }

    fun remaining<T0>(arg0: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T0>, arg1: 0x1::type_name::TypeName, arg2: u8, arg3: u64) : u64 {
        let v0 = allowance_mut<T0>(arg0, arg1, arg2);
        if (v0.epoch != arg3) {
            v0.epoch = arg3;
            v0.used = 0;
        };
        if (v0.per_epoch > v0.used) {
            v0.per_epoch - v0.used
        } else {
            0
        }
    }

    public fun set_allowance<T0: drop, T1>(arg0: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>, arg1: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::Config, arg2: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::authority::AuthorityCap<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::authority::PACKAGE, 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::authority::ADMIN>, arg3: u8, arg4: u64) {
        let v0 = 0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::ext::admin_enter<T0, T1>(arg0, arg1, arg2);
        assert!(arg4 <= max_per_epoch(arg3), 13835339891036258307);
        let v1 = allowance_mut<T1>(arg0, v0, arg3);
        v1.per_epoch = arg4;
        0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::events::allowance(0x2::object::id<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>>(arg0), v0, arg3, 0, arg4, 0, 0);
    }

    public fun set_launch_values<T0: drop, T1>(arg0: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>, arg1: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::Config, arg2: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::authority::AuthorityCap<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::authority::PACKAGE, 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::authority::ADMIN>, arg3: &0x2::clock::Clock) {
        set_allowance<T0, T1>(arg0, arg1, arg2, 0, 10000000000000000);
        set_allowance<T0, T1>(arg0, arg1, arg2, 1, 250000000000);
        0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::ext::set_retain<T0, T1>(arg0, arg1, arg2, 0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::ext::launch_retain_bps(), 0x2::clock::timestamp_ms(arg3) + 0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::ext::launch_retain_ms(), arg3);
    }

    fun take_pending<T0>(arg0: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T0>, arg1: 0x1::type_name::TypeName, arg2: u8, arg3: address, arg4: u64) {
        let v0 = 0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::hub::uid_mut<T0>(arg0);
        let v1 = PendingKey{
            name  : arg1,
            kind  : arg2,
            owner : arg3,
        };
        let v2 = 0x2::dynamic_field::borrow_mut<PendingKey, u64>(v0, v1);
        *v2 = *v2 - arg4;
        if (*v2 == 0) {
            0x2::dynamic_field::remove<PendingKey, u64>(v0, v1);
        };
    }

    fun use_allowance<T0>(arg0: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T0>, arg1: 0x1::type_name::TypeName, arg2: u8, arg3: u64, arg4: u64) {
        let v0 = allowance_mut<T0>(arg0, arg1, arg2);
        if (v0.epoch != arg3) {
            v0.epoch = arg3;
            v0.used = 0;
        };
        v0.used = v0.used + arg4;
    }

    public fun zero_allowance<T0: drop, T1>(arg0: &mut 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>, arg1: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::Config, arg2: &0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::authority::AuthorityCap<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::authority::PACKAGE, 0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::authority::PAUSE_GUARDIAN>, arg3: u8) {
        0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::hub::assert_live<T1>(arg0);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::assert_version(arg1);
        0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::authority::assert_role<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::authority::PAUSE_GUARDIAN>(0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::uid(arg1), 0x2::object::id<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::config::Config>(arg1), arg2);
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        let v1 = allowance_mut<T1>(arg0, v0, arg3);
        v1.per_epoch = 0;
        0x4f97c37b5dc82f145eab2e231aa572191db8349eb28659f3a9567e2c98b00773::events::allowance(0x2::object::id<0xb4d5d077a8997f8dcbfefe36dd61ec8f26dfa0f789ba83e81e55252fd30eb3a2::exchange::Exchange<T1>>(arg0), v0, arg3, 3, 0, 0, 0);
    }

    // decompiled from Move bytecode v7
}

