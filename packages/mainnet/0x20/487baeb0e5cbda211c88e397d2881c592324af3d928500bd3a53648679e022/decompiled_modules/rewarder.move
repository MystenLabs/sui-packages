module 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::rewarder {
    struct RewarderManager has store {
        rewarders: vector<Rewarder>,
        vault: 0x2::bag::Bag,
        last_update_ms: u64,
    }

    struct Rewarder has copy, drop, store {
        reward_coin: 0x1::type_name::TypeName,
        emissions_per_ms_x64: u128,
        growth_global: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth,
        emitted_unclaimed_x64: u256,
        pending_x64: u256,
        pending_liquidity: u128,
        vault_amount: u64,
        shortfall: u64,
    }

    public(friend) fun new(arg0: u64, arg1: &mut 0x2::tx_context::TxContext) : RewarderManager {
        RewarderManager{
            rewarders      : 0x1::vector::empty<Rewarder>(),
            vault          : 0x2::bag::new(arg1),
            last_update_ms : arg0,
        }
    }

    public(friend) fun add_rewarder<T0>(arg0: &mut RewarderManager, arg1: u128, arg2: 0x2::balance::Balance<T0>) : u64 {
        assert!(0x1::vector::length<Rewarder>(&arg0.rewarders) < 5, 13835058493368893442);
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        let v1 = index_of(arg0, v0);
        assert!(0x1::option::is_none<u64>(&v1), 13835339976935669764);
        let v2 = Rewarder{
            reward_coin           : v0,
            emissions_per_ms_x64  : arg1,
            growth_global         : 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::zero(),
            emitted_unclaimed_x64 : 0,
            pending_x64           : 0,
            pending_liquidity     : 0,
            vault_amount          : 0x2::balance::value<T0>(&arg2),
            shortfall             : 0,
        };
        0x1::vector::push_back<Rewarder>(&mut arg0.rewarders, v2);
        0x2::bag::add<0x1::type_name::TypeName, 0x2::balance::Balance<T0>>(&mut arg0.vault, v0, arg2);
        0x1::vector::length<Rewarder>(&arg0.rewarders) - 1
    }

    fun backing_available(arg0: &RewarderManager, arg1: u64) : u64 {
        let v0 = 0x1::vector::borrow<Rewarder>(&arg0.rewarders, arg1);
        let v1 = reserved_units(v0);
        if (v0.vault_amount <= v1) {
            0
        } else {
            v0.vault_amount - v1
        }
    }

    public(friend) fun claim<T0>(arg0: &mut RewarderManager, arg1: u64) : 0x2::balance::Balance<T0> {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        let v1 = index_of(arg0, v0);
        assert!(0x1::option::is_some<u64>(&v1), 13835622336675774470);
        let v2 = 0x1::vector::borrow_mut<Rewarder>(&mut arg0.rewarders, *0x1::option::borrow<u64>(&v1));
        assert!(v2.shortfall == 0, 13836185303809327114);
        v2.emitted_unclaimed_x64 = v2.emitted_unclaimed_x64 - ((arg1 as u256) << 64);
        v2.vault_amount = v2.vault_amount - arg1;
        0x2::balance::split<T0>(0x2::bag::borrow_mut<0x1::type_name::TypeName, 0x2::balance::Balance<T0>>(&mut arg0.vault, v0), arg1)
    }

    public fun count(arg0: &RewarderManager) : u64 {
        0x1::vector::length<Rewarder>(&arg0.rewarders)
    }

    public(friend) fun emergency_withdraw<T0>(arg0: &mut RewarderManager, arg1: u64) : (0x2::balance::Balance<T0>, u64, u64, u64, bool) {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        let v1 = index_of(arg0, v0);
        assert!(0x1::option::is_some<u64>(&v1), 13835621851344470022);
        let v2 = *0x1::option::borrow<u64>(&v1);
        let v3 = backing_available(arg0, v2);
        let v4 = 0x1::vector::borrow_mut<Rewarder>(&mut arg0.rewarders, v2);
        let v5 = v4.vault_amount;
        assert!(arg1 <= v5, 13836466297749831692);
        let v6 = if (arg1 < v3) {
            arg1
        } else {
            v3
        };
        v4.vault_amount = v5 - arg1;
        refresh_shortfall(v4);
        let v7 = ends_program(v6);
        if (v7) {
            v4.emissions_per_ms_x64 = 0;
        };
        (0x2::balance::split<T0>(0x2::bag::borrow_mut<0x1::type_name::TypeName, 0x2::balance::Balance<T0>>(&mut arg0.vault, v0), arg1), arg1 - v6, v5, v4.shortfall, v7)
    }

    public fun emissions_per_ms(arg0: &RewarderManager, arg1: u64) : u128 {
        0x1::vector::borrow<Rewarder>(&arg0.rewarders, arg1).emissions_per_ms_x64
    }

    public fun emitted_unclaimed(arg0: &RewarderManager, arg1: u64) : u64 {
        reserved_units(0x1::vector::borrow<Rewarder>(&arg0.rewarders, arg1))
    }

    fun ends_program(arg0: u64) : bool {
        arg0 > 0
    }

    public(friend) fun fund<T0>(arg0: &mut RewarderManager, arg1: 0x2::balance::Balance<T0>) : (u64, u64) {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        let v1 = index_of(arg0, v0);
        assert!(0x1::option::is_some<u64>(&v1), 13835621576466563078);
        let v2 = *0x1::option::borrow<u64>(&v1);
        0x1::vector::borrow_mut<Rewarder>(&mut arg0.rewarders, v2).vault_amount = 0x1::vector::borrow<Rewarder>(&arg0.rewarders, v2).vault_amount + 0x2::balance::value<T0>(&arg1);
        let v3 = 0x1::vector::borrow_mut<Rewarder>(&mut arg0.rewarders, v2);
        refresh_shortfall(v3);
        0x2::balance::join<T0>(0x2::bag::borrow_mut<0x1::type_name::TypeName, 0x2::balance::Balance<T0>>(&mut arg0.vault, v0), arg1);
        (0x1::vector::borrow<Rewarder>(&arg0.rewarders, v2).shortfall, 0x1::vector::borrow<Rewarder>(&arg0.rewarders, v2).shortfall)
    }

    public fun growth_globals(arg0: &RewarderManager) : vector<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth> {
        let v0 = 0x1::vector::empty<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth>();
        let v1 = 0;
        while (v1 < 0x1::vector::length<Rewarder>(&arg0.rewarders)) {
            0x1::vector::push_back<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth>(&mut v0, 0x1::vector::borrow<Rewarder>(&arg0.rewarders, v1).growth_global);
            v1 = v1 + 1;
        };
        v0
    }

    fun index_of(arg0: &RewarderManager, arg1: 0x1::type_name::TypeName) : 0x1::option::Option<u64> {
        let v0 = 0;
        while (v0 < 0x1::vector::length<Rewarder>(&arg0.rewarders)) {
            if (0x1::vector::borrow<Rewarder>(&arg0.rewarders, v0).reward_coin == arg1) {
                return 0x1::option::some<u64>(v0)
            };
            v0 = v0 + 1;
        };
        0x1::option::none<u64>()
    }

    public fun index_of_coin<T0>(arg0: &RewarderManager) : 0x1::option::Option<u64> {
        index_of(arg0, 0x1::type_name::with_defining_ids<T0>())
    }

    public fun last_update_ms(arg0: &RewarderManager) : u64 {
        arg0.last_update_ms
    }

    public fun max_rewarders() : u64 {
        5
    }

    public(friend) fun reclaim_unemitted<T0>(arg0: &mut RewarderManager, arg1: u64) : 0x2::balance::Balance<T0> {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        let v1 = index_of(arg0, v0);
        assert!(0x1::option::is_some<u64>(&v1), 13835621739675320326);
        let v2 = 0x1::vector::borrow_mut<Rewarder>(&mut arg0.rewarders, *0x1::option::borrow<u64>(&v1));
        assert!(v2.vault_amount >= reserved_units(v2) + arg1, 13835903231832031240);
        v2.vault_amount = v2.vault_amount - arg1;
        0x2::balance::split<T0>(0x2::bag::borrow_mut<0x1::type_name::TypeName, 0x2::balance::Balance<T0>>(&mut arg0.vault, v0), arg1)
    }

    fun refresh_shortfall(arg0: &mut Rewarder) {
        let v0 = reserved_units(arg0);
        let v1 = if (v0 > arg0.vault_amount) {
            v0 - arg0.vault_amount
        } else {
            0
        };
        arg0.shortfall = v1;
    }

    public(friend) fun release_residual(arg0: &mut RewarderManager, arg1: u64, arg2: u128) : (u64, u64) {
        if (arg1 >= 0x1::vector::length<Rewarder>(&arg0.rewarders)) {
            return (0, 0)
        };
        let v0 = 0x1::vector::borrow_mut<Rewarder>(&mut arg0.rewarders, arg1);
        let v1 = v0.shortfall;
        if (arg2 == 0) {
            return (v1, v1)
        };
        let v2 = (arg2 as u256);
        if (v0.emitted_unclaimed_x64 >= v2) {
            v0.emitted_unclaimed_x64 = v0.emitted_unclaimed_x64 - v2;
        };
        refresh_shortfall(v0);
        (v1, v0.shortfall)
    }

    fun reserved_units(arg0: &Rewarder) : u64 {
        ((arg0.emitted_unclaimed_x64 >> 64) as u64)
    }

    public fun reward_coin(arg0: &RewarderManager, arg1: u64) : 0x1::type_name::TypeName {
        0x1::vector::borrow<Rewarder>(&arg0.rewarders, arg1).reward_coin
    }

    public(friend) fun set_emissions<T0>(arg0: &mut RewarderManager, arg1: u128) {
        let v0 = index_of(arg0, 0x1::type_name::with_defining_ids<T0>());
        assert!(0x1::option::is_some<u64>(&v0), 13835621675250810886);
        0x1::vector::borrow_mut<Rewarder>(&mut arg0.rewarders, *0x1::option::borrow<u64>(&v0)).emissions_per_ms_x64 = arg1;
    }

    public(friend) fun settle(arg0: &mut RewarderManager, arg1: u128, arg2: u64) {
        if (arg2 <= arg0.last_update_ms) {
            return
        };
        arg0.last_update_ms = arg2;
        if (arg1 == 0) {
            return
        };
        let v0 = 0;
        while (v0 < 0x1::vector::length<Rewarder>(&arg0.rewarders)) {
            let v1 = 0x1::vector::borrow<Rewarder>(&arg0.rewarders, v0);
            if (v1.emissions_per_ms_x64 > 0) {
                let v2 = if (v1.pending_liquidity == arg1) {
                    v1.pending_x64
                } else {
                    0
                };
                let v3 = (v1.emissions_per_ms_x64 as u256) * ((arg2 - arg0.last_update_ms) as u256) + v2;
                let v4 = (backing_available(arg0, v0) as u256) << 64;
                let v5 = if (v3 > v4) {
                    v4
                } else {
                    v3
                };
                let v6 = (v5 as u128);
                let v7 = v6 / arg1;
                let v8 = v7 * arg1;
                let v9 = 0x1::vector::borrow_mut<Rewarder>(&mut arg0.rewarders, v0);
                if (v7 > 0) {
                    v9.growth_global = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::add(v9.growth_global, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::from_raw(v7));
                    v9.emitted_unclaimed_x64 = v9.emitted_unclaimed_x64 + (v8 as u256);
                };
                v9.pending_x64 = ((v6 - v8) as u256);
                v9.pending_liquidity = arg1;
            };
            v0 = v0 + 1;
        };
    }

    public fun shortfall(arg0: &RewarderManager, arg1: u64) : u64 {
        0x1::vector::borrow<Rewarder>(&arg0.rewarders, arg1).shortfall
    }

    public fun tracked_vault_amount(arg0: &RewarderManager, arg1: u64) : u64 {
        0x1::vector::borrow<Rewarder>(&arg0.rewarders, arg1).vault_amount
    }

    public fun vault_balance<T0>(arg0: &RewarderManager) : u64 {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        if (!0x2::bag::contains<0x1::type_name::TypeName>(&arg0.vault, v0)) {
            return 0
        };
        0x2::balance::value<T0>(0x2::bag::borrow<0x1::type_name::TypeName, 0x2::balance::Balance<T0>>(&arg0.vault, v0))
    }

    // decompiled from Move bytecode v7
}

