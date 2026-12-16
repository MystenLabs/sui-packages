module 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder {
    struct RewarderManager has store {
        rewarders: vector<Rewarder>,
        last_updated_time: u64,
    }

    struct Rewarder has copy, drop, store {
        reward_coin: 0x1::type_name::TypeName,
        emissions_per_second: u128,
        growth_global: u128,
        reward_budget: u128,
        emission_carry: u128,
    }

    struct RewarderGlobalVault has store, key {
        id: 0x2::object::UID,
        balances: 0x2::bag::Bag,
        available_balance: 0x2::table::Table<0x1::type_name::TypeName, u128>,
    }

    struct RewarderInitEvent has copy, drop {
        global_vault_id: 0x2::object::ID,
    }

    struct DepositEvent has copy, drop, store {
        reward_type: 0x1::type_name::TypeName,
        deposit_amount: u64,
        after_amount: u64,
    }

    struct EmergentWithdrawEvent has copy, drop, store {
        reward_type: 0x1::type_name::TypeName,
        withdraw_amount: u64,
        after_amount: u64,
    }

    struct RewardBalanceDepletedEvent has copy, drop, store {
        pool: 0x2::object::ID,
        reward_type: 0x1::type_name::TypeName,
        emission_rate: u128,
    }

    public(friend) fun new() : RewarderManager {
        RewarderManager{
            rewarders         : 0x1::vector::empty<Rewarder>(),
            last_updated_time : 0,
        }
    }

    public(friend) fun add_rewarder<T0>(arg0: &mut RewarderManager) {
        let v0 = rewarder_index<T0>(arg0);
        assert!(0x1::option::is_none<u64>(&v0), 934862304673206987);
        assert!(0x1::vector::length<Rewarder>(&arg0.rewarders) < 5, 934062834076983206);
        let v1 = Rewarder{
            reward_coin          : 0x1::type_name::with_defining_ids<T0>(),
            emissions_per_second : 0,
            growth_global        : 0,
            reward_budget        : 0,
            emission_carry       : 0,
        };
        0x1::vector::push_back<Rewarder>(&mut arg0.rewarders, v1);
    }

    public(friend) fun allocate_reward<T0>(arg0: &mut RewarderGlobalVault, arg1: &mut RewarderManager, arg2: u64) {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        assert!(0x2::table::contains<0x1::type_name::TypeName, u128>(&arg0.available_balance, v0), 923867923457032960);
        let v1 = (arg2 as u128) << 64;
        let v2 = 0x2::table::remove<0x1::type_name::TypeName, u128>(&mut arg0.available_balance, v0);
        assert!(v2 >= v1, 928307230473046907);
        0x2::table::add<0x1::type_name::TypeName, u128>(&mut arg0.available_balance, v0, v2 - v1);
        let v3 = borrow_mut_rewarder<T0>(arg1);
        assert!(0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::math_u128::add_check(v3.reward_budget, v1), 92394823577283472);
        v3.reward_budget = v3.reward_budget + v1;
    }

    public fun balance_of<T0>(arg0: &RewarderGlobalVault) : u64 {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        if (!0x2::bag::contains<0x1::type_name::TypeName>(&arg0.balances, v0)) {
            return 0
        };
        0x2::balance::value<T0>(0x2::bag::borrow<0x1::type_name::TypeName, 0x2::balance::Balance<T0>>(&arg0.balances, v0))
    }

    public fun balances(arg0: &RewarderGlobalVault) : &0x2::bag::Bag {
        &arg0.balances
    }

    fun borrow_mut_rewarder<T0>(arg0: &mut RewarderManager) : &mut Rewarder {
        let v0 = 0;
        while (v0 < 0x1::vector::length<Rewarder>(&arg0.rewarders)) {
            if (0x1::vector::borrow<Rewarder>(&arg0.rewarders, v0).reward_coin == 0x1::type_name::with_defining_ids<T0>()) {
                return 0x1::vector::borrow_mut<Rewarder>(&mut arg0.rewarders, v0)
            };
            v0 = v0 + 1;
        };
        abort 923867923457032960
    }

    public fun borrow_rewarder<T0>(arg0: &RewarderManager) : &Rewarder {
        let v0 = 0;
        while (v0 < 0x1::vector::length<Rewarder>(&arg0.rewarders)) {
            if (0x1::vector::borrow<Rewarder>(&arg0.rewarders, v0).reward_coin == 0x1::type_name::with_defining_ids<T0>()) {
                return 0x1::vector::borrow<Rewarder>(&arg0.rewarders, v0)
            };
            v0 = v0 + 1;
        };
        abort 923867923457032960
    }

    public(friend) fun deallocate_reward<T0>(arg0: &mut RewarderGlobalVault, arg1: &mut RewarderManager, arg2: u64) {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        let v1 = (arg2 as u128) << 64;
        let v2 = borrow_mut_rewarder<T0>(arg1);
        assert!(v2.reward_budget >= v2.emission_carry && v2.reward_budget - v2.emission_carry >= v1, 94368340613806334);
        v2.reward_budget = v2.reward_budget - v1;
        let v3 = 0x2::table::remove<0x1::type_name::TypeName, u128>(&mut arg0.available_balance, v0);
        assert!(0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::math_u128::add_check(v3, v1), 92394823577283472);
        0x2::table::add<0x1::type_name::TypeName, u128>(&mut arg0.available_balance, v0, v3 + v1);
    }

    public fun deposit_reward<T0>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut RewarderGlobalVault, arg2: 0x2::balance::Balance<T0>) : u64 {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::checked_package_version(arg0);
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        if (!0x2::bag::contains<0x1::type_name::TypeName>(&arg1.balances, v0)) {
            0x2::bag::add<0x1::type_name::TypeName, 0x2::balance::Balance<T0>>(&mut arg1.balances, v0, 0x2::balance::zero<T0>());
        };
        let v1 = 0x2::balance::value<T0>(&arg2);
        if (!0x2::table::contains<0x1::type_name::TypeName, u128>(&arg1.available_balance, v0)) {
            0x2::table::add<0x1::type_name::TypeName, u128>(&mut arg1.available_balance, v0, (v1 as u128) << 64);
        } else {
            let (v2, v3) = 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::math_u128::overflowing_add(0x2::table::remove<0x1::type_name::TypeName, u128>(&mut arg1.available_balance, v0), (v1 as u128) << 64);
            if (v3) {
                abort 92394823577283472
            };
            0x2::table::add<0x1::type_name::TypeName, u128>(&mut arg1.available_balance, v0, v2);
        };
        let v4 = 0x2::balance::join<T0>(0x2::bag::borrow_mut<0x1::type_name::TypeName, 0x2::balance::Balance<T0>>(&mut arg1.balances, v0), arg2);
        let v5 = DepositEvent{
            reward_type    : v0,
            deposit_amount : v1,
            after_amount   : v4,
        };
        0x2::event::emit<DepositEvent>(v5);
        v4
    }

    public fun emergent_withdraw<T0>(arg0: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::AdminCap, arg1: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg2: &mut RewarderGlobalVault, arg3: u64) : 0x2::balance::Balance<T0> {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::assert_package_version(arg1);
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        assert!((arg3 as u128) << 64 <= get_available_balance<T0>(arg2), 94368340613806333);
        if (!0x2::table::contains<0x1::type_name::TypeName, u128>(&arg2.available_balance, v0)) {
            return 0x2::balance::zero<T0>()
        };
        0x2::table::add<0x1::type_name::TypeName, u128>(&mut arg2.available_balance, v0, 0x2::table::remove<0x1::type_name::TypeName, u128>(&mut arg2.available_balance, v0) - ((arg3 as u128) << 64));
        let v1 = withdraw_reward<T0>(arg2, arg3);
        let v2 = EmergentWithdrawEvent{
            reward_type     : v0,
            withdraw_amount : arg3,
            after_amount    : balance_of<T0>(arg2),
        };
        0x2::event::emit<EmergentWithdrawEvent>(v2);
        v1
    }

    public fun emission_carry(arg0: &Rewarder) : u128 {
        arg0.emission_carry
    }

    public fun emissions_per_second(arg0: &Rewarder) : u128 {
        arg0.emissions_per_second
    }

    public fun get_available_balance<T0>(arg0: &RewarderGlobalVault) : u128 {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        if (!0x2::table::contains<0x1::type_name::TypeName, u128>(&arg0.available_balance, v0)) {
            return 0
        };
        *0x2::table::borrow<0x1::type_name::TypeName, u128>(&arg0.available_balance, v0)
    }

    public fun growth_global(arg0: &Rewarder) : u128 {
        arg0.growth_global
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = RewarderGlobalVault{
            id                : 0x2::object::new(arg0),
            balances          : 0x2::bag::new(arg0),
            available_balance : 0x2::table::new<0x1::type_name::TypeName, u128>(arg0),
        };
        0x2::transfer::share_object<RewarderGlobalVault>(v0);
        let v1 = RewarderInitEvent{global_vault_id: 0x2::object::id<RewarderGlobalVault>(&v0)};
        0x2::event::emit<RewarderInitEvent>(v1);
    }

    public fun last_update_time(arg0: &RewarderManager) : u64 {
        arg0.last_updated_time
    }

    public(friend) fun remove_last_rewarder<T0>(arg0: &mut RewarderManager) {
        let v0 = 0x1::vector::length<Rewarder>(&arg0.rewarders);
        assert!(v0 > 0, 923867923457032960);
        let v1 = 0x1::vector::borrow<Rewarder>(&arg0.rewarders, v0 - 1);
        assert!(v1.reward_coin == 0x1::type_name::with_defining_ids<T0>(), 923867923457032960);
        let v2 = if (v1.growth_global == 0) {
            if (v1.reward_budget == 0) {
                if (v1.emissions_per_second == 0) {
                    v1.emission_carry == 0
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v2, 94368340613806335);
        0x1::vector::pop_back<Rewarder>(&mut arg0.rewarders);
    }

    public fun reward_budget(arg0: &Rewarder) : u128 {
        arg0.reward_budget
    }

    public fun reward_coin(arg0: &Rewarder) : 0x1::type_name::TypeName {
        arg0.reward_coin
    }

    public fun rewarder_index<T0>(arg0: &RewarderManager) : 0x1::option::Option<u64> {
        let v0 = 0;
        while (v0 < 0x1::vector::length<Rewarder>(&arg0.rewarders)) {
            if (0x1::vector::borrow<Rewarder>(&arg0.rewarders, v0).reward_coin == 0x1::type_name::with_defining_ids<T0>()) {
                return 0x1::option::some<u64>(v0)
            };
            v0 = v0 + 1;
        };
        0x1::option::none<u64>()
    }

    public fun rewarders(arg0: &RewarderManager) : vector<Rewarder> {
        arg0.rewarders
    }

    public fun rewards_growth_global(arg0: &RewarderManager) : vector<u128> {
        let v0 = 0;
        let v1 = vector[];
        while (v0 < 0x1::vector::length<Rewarder>(&arg0.rewarders)) {
            0x1::vector::push_back<u128>(&mut v1, 0x1::vector::borrow<Rewarder>(&arg0.rewarders, v0).growth_global);
            v0 = v0 + 1;
        };
        v1
    }

    public(friend) fun settle(arg0: &mut RewarderManager, arg1: 0x2::object::ID, arg2: u128, arg3: u64) {
        let v0 = arg0.last_updated_time;
        arg0.last_updated_time = arg3;
        assert!(v0 <= arg3, 923872347632063063);
        if (arg2 == 0 || v0 == arg3) {
            return
        };
        let v1 = 0;
        while (v1 < 0x1::vector::length<Rewarder>(&arg0.rewarders)) {
            let v2 = 0x1::vector::borrow_mut<Rewarder>(&mut arg0.rewarders, v1);
            if (v2.emissions_per_second == 0) {
                v1 = v1 + 1;
                continue
            };
            let v3 = ((arg3 - v0) as u256) * (v2.emissions_per_second as u256) + (v2.emission_carry as u256);
            let v4 = (v2.reward_budget as u256);
            let v5 = v3 >= v4;
            let v6 = if (v5) {
                let v7 = RewardBalanceDepletedEvent{
                    pool          : arg1,
                    reward_type   : v2.reward_coin,
                    emission_rate : v2.emissions_per_second,
                };
                0x2::event::emit<RewardBalanceDepletedEvent>(v7);
                v2.emissions_per_second = 0;
                v4
            } else {
                v3
            };
            let v8 = v6 / (arg2 as u256);
            let v9 = v8 * (arg2 as u256);
            v2.reward_budget = ((v4 - v9) as u128);
            let v10 = if (v5) {
                0
            } else {
                ((v6 - v9) as u128)
            };
            v2.emission_carry = v10;
            v2.growth_global = 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::math_u128::wrapping_add(v2.growth_global, (v8 as u128));
            v1 = v1 + 1;
        };
    }

    public(friend) fun update_emission<T0>(arg0: &mut RewarderManager, arg1: 0x2::object::ID, arg2: u128, arg3: u128, arg4: u64) {
        settle(arg0, arg1, arg2, arg4);
        let v0 = borrow_mut_rewarder<T0>(arg0);
        if (arg3 > 0) {
            assert!((v0.reward_budget as u256) >= (86400 as u256) * (arg3 as u256), 94368340613806334);
        };
        v0.emissions_per_second = arg3;
        if (arg3 == 0) {
            v0.emission_carry = 0;
        };
    }

    public(friend) fun withdraw_reward<T0>(arg0: &mut RewarderGlobalVault, arg1: u64) : 0x2::balance::Balance<T0> {
        if (arg1 == 0) {
            return 0x2::balance::zero<T0>()
        };
        0x2::balance::split<T0>(0x2::bag::borrow_mut<0x1::type_name::TypeName, 0x2::balance::Balance<T0>>(&mut arg0.balances, 0x1::type_name::with_defining_ids<T0>()), arg1)
    }

    // decompiled from Move bytecode v7
}

