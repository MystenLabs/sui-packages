module 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::vault {
    struct AdminCap has store, key {
        id: 0x2::object::UID,
    }

    struct VaultCap has store, key {
        id: 0x2::object::UID,
        vault_id: 0x2::object::ID,
        is_initialised: bool,
    }

    struct RebalanceCap has store, key {
        id: 0x2::object::UID,
        vault_id: 0x2::object::ID,
        whitelisted_address: address,
    }

    struct WindDownRewardKey<phantom T0> has copy, drop, store {
        dummy_field: bool,
    }

    struct SwapRoute has store {
        route: vector<0x360802cb106b004205cd67a706e314eaeadd8590d5f4d1cee46137566232a627::bag_value::Value>,
        returns_x: bool,
    }

    struct Vault<phantom T0, phantom T1, phantom T2, T3: copy + drop + store> has key {
        id: 0x2::object::UID,
        treasury_cap: 0x2::coin::TreasuryCap<T2>,
        free_balance_a: 0x2::balance::Balance<T0>,
        free_balance_b: 0x2::balance::Balance<T1>,
        fee_a: 0x2::balance::Balance<T0>,
        fee_b: 0x2::balance::Balance<T1>,
        seed_balance: 0x2::balance::Balance<T2>,
        swap_routes: 0x2::bag::Bag,
        clmm_pool_id: 0x2::object::ID,
        upper_price_scalling: u128,
        lower_price_scalling: u128,
        lower_tick: u32,
        upper_tick: u32,
        last_rebalance_sqrt_price: u128,
        last_rebalance_time: u64,
        deposit_limit: u64,
        free_threshold_a: u64,
        free_threshold_b: u64,
        lock_threshold_a: u64,
        lock_threshold_b: u64,
        slippage_up: u128,
        slippage_down: u128,
        fee_val: u64,
        withdraw_fee_val: u64,
        decimals_a: u8,
        decimals_b: u8,
        config: 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::config::Config<T3>,
    }

    struct VaultCreatedEvent<T0: copy + drop + store> has copy, drop {
        id: 0x2::object::ID,
        clmm_pool_id: 0x2::object::ID,
        type_a: 0x1::type_name::TypeName,
        type_b: 0x1::type_name::TypeName,
        type_v: 0x1::type_name::TypeName,
        upper_price_scalling: u128,
        lower_price_scalling: u128,
        slippage_up: u128,
        slippage_down: u128,
        free_threshold_a: u64,
        free_threshold_b: u64,
        lock_threshold_a: u64,
        lock_threshold_b: u64,
        fee_val: u64,
        withdraw_fee: u64,
        config: 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::config::Config<T0>,
    }

    public(friend) fun total_supply<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) : u64 {
        0x2::coin::total_supply<T2>(&arg0.treasury_cap)
    }

    public fun set_target_adapter<T0, T1, T2>(arg0: &mut Vault<T0, T1, T2, 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::config::Drift>, arg1: &VaultCap, arg2: 0x1::ascii::String) {
        assert_active<T0, T1, T2, 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::config::Drift>(arg0);
        check_vault_cap_compatibility<T0, T1, T2, 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::config::Drift>(arg0, arg1);
        0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::config::set_target_adapter(borrow_mut_config<T0, T1, T2, 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::config::Drift>(arg0), arg2);
    }

    public fun set_uc_is_target_reverse<T0, T1, T2>(arg0: &mut Vault<T0, T1, T2, 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::config::Uncorrelated>, arg1: &VaultCap, arg2: bool) {
        assert_active<T0, T1, T2, 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::config::Uncorrelated>(arg0);
        check_vault_cap_compatibility<T0, T1, T2, 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::config::Uncorrelated>(arg0, arg1);
        0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::config::set_uc_is_target_reverse(borrow_mut_config<T0, T1, T2, 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::config::Uncorrelated>(arg0), arg2);
    }

    public fun set_uc_target_adapter<T0, T1, T2>(arg0: &mut Vault<T0, T1, T2, 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::config::Uncorrelated>, arg1: &VaultCap, arg2: 0x1::ascii::String) {
        assert_active<T0, T1, T2, 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::config::Uncorrelated>(arg0);
        check_vault_cap_compatibility<T0, T1, T2, 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::config::Uncorrelated>(arg0, arg1);
        0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::config::set_uc_target_adapter(borrow_mut_config<T0, T1, T2, 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::config::Uncorrelated>(arg0), arg2);
    }

    public(friend) fun add_fee_a<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: 0x2::balance::Balance<T0>) {
        0x2::balance::join<T0>(&mut arg0.fee_a, arg1);
    }

    public(friend) fun add_fee_b<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: 0x2::balance::Balance<T1>) {
        0x2::balance::join<T1>(&mut arg0.fee_b, arg1);
    }

    public(friend) fun add_finalized_reward_a<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: 0x2::balance::Balance<T0>) {
        assert_finalized<T0, T1, T2, T3>(arg0);
        0x2::balance::join<T0>(&mut arg0.free_balance_a, arg1);
    }

    public(friend) fun add_finalized_reward_b<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: 0x2::balance::Balance<T1>) {
        assert_finalized<T0, T1, T2, T3>(arg0);
        0x2::balance::join<T1>(&mut arg0.free_balance_b, arg1);
    }

    public(friend) fun add_force_rebalance_df<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>) {
        0x2::dynamic_field::add<vector<u8>, bool>(&mut arg0.id, b"f_rb", true);
    }

    public(friend) fun add_free_balance_a<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: 0x2::balance::Balance<T0>) {
        0x2::balance::join<T0>(&mut arg0.free_balance_a, arg1);
    }

    public(friend) fun add_free_balance_b<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: 0x2::balance::Balance<T1>) {
        0x2::balance::join<T1>(&mut arg0.free_balance_b, arg1);
    }

    public fun add_reward_x<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: 0x2::balance::Balance<T0>) {
        assert_active<T0, T1, T2, T3>(arg0);
        0x2::balance::join<T0>(&mut arg0.free_balance_a, arg1);
    }

    public fun add_reward_y<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: 0x2::balance::Balance<T1>) {
        assert_active<T0, T1, T2, T3>(arg0);
        0x2::balance::join<T1>(&mut arg0.free_balance_b, arg1);
    }

    public(friend) fun add_swap_route<T0, T1, T2, T3: copy + drop + store, T4>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: vector<0x360802cb106b004205cd67a706e314eaeadd8590d5f4d1cee46137566232a627::bag_value::Value>, arg2: bool) {
        let v0 = 0x1::type_name::into_string(0x1::type_name::get<T4>());
        assert!(v0 != 0x1::type_name::into_string(0x1::type_name::get<T0>()), 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::error::invalid_route_key());
        assert!(v0 != 0x1::type_name::into_string(0x1::type_name::get<T1>()), 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::error::invalid_route_key());
        assert!(!0x2::bag::contains<0x1::ascii::String>(&arg0.swap_routes, v0), 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::error::invalid_route_key());
        let v1 = SwapRoute{
            route     : arg1,
            returns_x : arg2,
        };
        0x2::bag::add<0x1::ascii::String, SwapRoute>(&mut arg0.swap_routes, v0, v1);
    }

    public fun assert_active<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) {
        assert!(is_active<T0, T1, T2, T3>(arg0), 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::error::vault_not_active());
    }

    public fun assert_finalized<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) {
        assert!(is_finalized<T0, T1, T2, T3>(arg0), 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::error::vault_not_finalized());
    }

    public fun assert_rebalance_cap<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>, arg1: &RebalanceCap, arg2: &mut 0x2::tx_context::TxContext) {
        assert_active<T0, T1, T2, T3>(arg0);
        assert_rebalance_cap_identity<T0, T1, T2, T3>(arg0, arg1, arg2);
    }

    public fun assert_rebalance_cap_identity<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>, arg1: &RebalanceCap, arg2: &0x2::tx_context::TxContext) {
        assert!(0x2::object::id<Vault<T0, T1, T2, T3>>(arg0) == arg1.vault_id, 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::error::invalid_rebalance_cap());
        assert!(arg1.whitelisted_address == 0x2::tx_context::sender(arg2), 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::error::invalid_rebalance_owner());
    }

    public fun assert_unwinding<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) {
        assert!(is_unwinding<T0, T1, T2, T3>(arg0), 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::error::vault_not_unwinding());
    }

    public(friend) fun begin_wind_down<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>) {
        assert_active<T0, T1, T2, T3>(arg0);
        *0x2::dynamic_field::borrow_mut<vector<u8>, bool>(&mut arg0.id, 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::constants::deposit_enabled_df_key()) = false;
        0x2::dynamic_field::add<vector<u8>, u8>(&mut arg0.id, b"wind_down_state", 1);
    }

    public fun borrow_config<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) : &0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::config::Config<T3> {
        &arg0.config
    }

    public(friend) fun borrow_mut_config<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>) : &mut 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::config::Config<T3> {
        &mut arg0.config
    }

    public(friend) fun burn_vault_coin<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: 0x2::coin::Coin<T2>) {
        0x2::coin::burn<T2>(&mut arg0.treasury_cap, arg1);
    }

    public fun calc_fee<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>, arg1: u64) : u64 {
        (((arg1 as u128) * (arg0.fee_val as u128) / (1000000 as u128)) as u64)
    }

    public fun calc_withdraw_fee<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>, arg1: u64) : u64 {
        (((arg1 as u128) * (arg0.withdraw_fee_val as u128) / (1000000 as u128)) as u64)
    }

    public fun check_pool_compatibility<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>, arg1: &0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::pool::Pool<T0, T1>) {
        assert!(arg0.clmm_pool_id == 0x2::object::id<0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::pool::Pool<T0, T1>>(arg1), 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::error::invalid_pool());
    }

    public fun check_vault_cap_compatibility<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>, arg1: &VaultCap) {
        assert!(arg1.vault_id == 0x2::object::id<Vault<T0, T1, T2, T3>>(arg0), 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::error::invalid_vault_cap());
        if (0x2::dynamic_field::exists_<vector<u8>>(&arg0.id, b"vault_cap")) {
            let v0 = 0x2::object::id<VaultCap>(arg1);
            assert!(0x2::dynamic_field::borrow<vector<u8>, 0x2::object::ID>(&arg0.id, b"vault_cap") == &v0, 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::error::invalid_vault_cap());
        };
    }

    public fun check_vault_cap_uninitialised(arg0: &VaultCap) {
        assert!(arg0.is_initialised == false, 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::error::invalid_vault_cap());
    }

    public fun decimals<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) : (u8, u8) {
        (arg0.decimals_a, arg0.decimals_b)
    }

    public fun deposit_limit<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) : u64 {
        arg0.deposit_limit
    }

    fun emit_event<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>, arg1: 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::config::Config<T3>) {
        let v0 = VaultCreatedEvent<T3>{
            id                   : 0x2::object::id<Vault<T0, T1, T2, T3>>(arg0),
            clmm_pool_id         : arg0.clmm_pool_id,
            type_a               : 0x1::type_name::get<T0>(),
            type_b               : 0x1::type_name::get<T1>(),
            type_v               : 0x1::type_name::get<T2>(),
            upper_price_scalling : arg0.upper_price_scalling,
            lower_price_scalling : arg0.lower_price_scalling,
            slippage_up          : arg0.slippage_up,
            slippage_down        : arg0.slippage_down,
            free_threshold_a     : arg0.free_threshold_a,
            free_threshold_b     : arg0.free_threshold_b,
            lock_threshold_a     : arg0.lock_threshold_a,
            lock_threshold_b     : arg0.lock_threshold_b,
            fee_val              : arg0.fee_val,
            withdraw_fee         : arg0.withdraw_fee_val,
            config               : arg1,
        };
        0x2::event::emit<VaultCreatedEvent<T3>>(v0);
    }

    public fun fee_val<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) : u64 {
        arg0.fee_val
    }

    public(friend) fun finalize_wind_down<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>) {
        assert_unwinding<T0, T1, T2, T3>(arg0);
        assert!(!has_position<T0, T1, T2, T3>(arg0), 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::error::position_still_open());
        0x2::balance::join<T0>(&mut arg0.free_balance_a, 0x2::balance::withdraw_all<T0>(&mut arg0.fee_a));
        0x2::balance::join<T1>(&mut arg0.free_balance_b, 0x2::balance::withdraw_all<T1>(&mut arg0.fee_b));
        *0x2::dynamic_field::borrow_mut<vector<u8>, u8>(&mut arg0.id, b"wind_down_state") = 2;
    }

    public fun free_balance_a_val<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) : u64 {
        0x2::balance::value<T0>(&arg0.free_balance_a)
    }

    public fun free_balance_b_val<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) : u64 {
        0x2::balance::value<T1>(&arg0.free_balance_b)
    }

    public fun free_threshold_a<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) : u64 {
        arg0.free_threshold_a
    }

    public fun free_threshold_b<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) : u64 {
        arg0.free_threshold_b
    }

    public(friend) fun get_free_balance_a<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>) : 0x2::balance::Balance<T0> {
        0x2::balance::split<T0>(&mut arg0.free_balance_a, free_balance_a_val<T0, T1, T2, T3>(arg0))
    }

    public(friend) fun get_free_balance_b<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>) : 0x2::balance::Balance<T1> {
        0x2::balance::split<T1>(&mut arg0.free_balance_b, free_balance_b_val<T0, T1, T2, T3>(arg0))
    }

    public fun get_optimal_swap_amount_for_single_sided_liquidity<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>, arg1: &0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::pool::Pool<T0, T1>, arg2: u64, arg3: bool, arg4: u64) : (u64, bool) {
        let v0 = if (arg3) {
            4295048017
        } else {
            79226673515401279992447579054
        };
        0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::trade::get_optimal_swap_amount_for_single_sided_liquidity<T0, T1>(arg1, arg2, position_borrow<T0, T1, T2, T3>(arg0), v0, arg3, arg4)
    }

    public fun get_position_assets<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>, arg1: &0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::pool::Pool<T0, T1>) : (u64, u64) {
        let v0 = position_borrow<T0, T1, T2, T3>(arg0);
        0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::liquidity_math::get_amounts_for_liquidity(0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::pool::sqrt_price<T0, T1>(arg1), 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::tick_math::get_sqrt_price_at_tick(0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::position::tick_lower_index(v0)), 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::tick_math::get_sqrt_price_at_tick(0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::position::tick_upper_index(v0)), 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::position::liquidity(v0), true)
    }

    public fun get_position_tick_range<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) : (0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::i32::I32, 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::i32::I32) {
        let v0 = position_borrow<T0, T1, T2, T3>(arg0);
        (0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::position::tick_lower_index(v0), 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::position::tick_upper_index(v0))
    }

    public fun get_price_scalling<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) : (u128, u128) {
        (arg0.lower_price_scalling, arg0.upper_price_scalling)
    }

    public(friend) fun get_rebalance_price_source<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) : u8 {
        if (0x2::dynamic_field::exists_<vector<u8>>(&arg0.id, b"price_source")) {
            *0x2::dynamic_field::borrow<vector<u8>, u8>(&arg0.id, b"price_source")
        } else {
            0
        }
    }

    public(friend) fun get_slippage<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) : (u128, u128) {
        (arg0.slippage_up, arg0.slippage_down)
    }

    public fun get_swap_route<T0, T1, T2, T3: copy + drop + store, T4>(arg0: &Vault<T0, T1, T2, T3>) : (vector<0x360802cb106b004205cd67a706e314eaeadd8590d5f4d1cee46137566232a627::bag_value::Value>, bool) {
        let v0 = 0x1::type_name::into_string(0x1::type_name::get<T4>());
        assert!(0x2::bag::contains<0x1::ascii::String>(&arg0.swap_routes, v0), 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::error::invalid_route_key());
        let v1 = 0x2::bag::borrow<0x1::ascii::String, SwapRoute>(&arg0.swap_routes, v0);
        (v1.route, v1.returns_x)
    }

    public fun has_position<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) : bool {
        0x2::dynamic_field::exists_with_type<vector<u8>, 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::position::Position>(&arg0.id, b"position")
    }

    public fun has_swap_route<T0, T1, T2, T3: copy + drop + store, T4>(arg0: &Vault<T0, T1, T2, T3>) : bool {
        0x2::bag::contains_with_type<0x1::ascii::String, SwapRoute>(&arg0.swap_routes, 0x1::type_name::into_string(0x1::type_name::get<T4>()))
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = AdminCap{id: 0x2::object::new(arg0)};
        0x2::transfer::transfer<AdminCap>(v0, 0x2::tx_context::sender(arg0));
    }

    public(friend) fun insert_position<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::position::Position) {
        0x2::dynamic_field::add<vector<u8>, 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::position::Position>(&mut arg0.id, b"position", arg1);
    }

    public fun is_active<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) : bool {
        lifecycle_state<T0, T1, T2, T3>(arg0) == 0
    }

    public fun is_deposit_enabled<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) : bool {
        *0x2::dynamic_field::borrow<vector<u8>, bool>(&arg0.id, 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::constants::deposit_enabled_df_key())
    }

    public fun is_finalized<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) : bool {
        lifecycle_state<T0, T1, T2, T3>(arg0) == 2
    }

    public fun is_locked<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) : bool {
        arg0.lock_threshold_a == 0 && arg0.lock_threshold_b == 0 && false || 0x2::balance::value<T0>(&arg0.free_balance_a) >= arg0.lock_threshold_a || 0x2::balance::value<T1>(&arg0.free_balance_b) >= arg0.lock_threshold_b
    }

    public fun is_unwinding<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) : bool {
        lifecycle_state<T0, T1, T2, T3>(arg0) == 1
    }

    public fun issue_rebalance_cap(arg0: &VaultCap, arg1: address, arg2: &0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::version::Version, arg3: &mut 0x2::tx_context::TxContext) {
        0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::version::assert_supported_version(arg2);
        abort 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::error::package_wind_down()
    }

    public fun issue_vault_cap<T0, T1, T2, T3: copy + drop + store>(arg0: &AdminCap, arg1: &Vault<T0, T1, T2, T3>, arg2: &mut 0x2::tx_context::TxContext) {
        abort 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::error::package_wind_down()
    }

    public(friend) fun issue_wind_down_reward_cap<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>, arg1: address, arg2: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        assert_unwinding<T0, T1, T2, T3>(arg0);
        let v0 = RebalanceCap{
            id                  : 0x2::object::new(arg2),
            vault_id            : 0x2::object::id<Vault<T0, T1, T2, T3>>(arg0),
            whitelisted_address : arg1,
        };
        0x2::transfer::share_object<RebalanceCap>(v0);
        0x2::object::id<RebalanceCap>(&v0)
    }

    public fun last_rebalance_sqrt_price<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) : u128 {
        arg0.last_rebalance_sqrt_price
    }

    public fun last_rebalance_time<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) : u64 {
        arg0.last_rebalance_time
    }

    public fun lifecycle_state<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) : u8 {
        if (0x2::dynamic_field::exists_with_type<vector<u8>, u8>(&arg0.id, b"wind_down_state")) {
            *0x2::dynamic_field::borrow<vector<u8>, u8>(&arg0.id, b"wind_down_state")
        } else {
            0
        }
    }

    public(friend) fun mint_vault_coin<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: u128, arg2: u128, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T2> {
        let v0 = ((arg1 * (total_supply<T0, T1, T2, T3>(arg0) as u128) / arg2) as u64);
        assert!(v0 > 0, 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::error::seed_mint_zero());
        0x2::coin::mint<T2>(&mut arg0.treasury_cap, v0, arg3)
    }

    public(friend) fun mint_vault_coin_unsafe<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T2> {
        0x2::coin::mint<T2>(&mut arg0.treasury_cap, arg1, arg2)
    }

    public fun new_drift_vault<T0, T1, T2>(arg0: &0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::pool::Pool<T0, T1>, arg1: 0x2::coin::TreasuryCap<T2>, arg2: u128, arg3: u128, arg4: u128, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: u64, arg10: u64, arg11: u64, arg12: u64, arg13: u8, arg14: u8, arg15: u64, arg16: 0x1::ascii::String, arg17: &mut 0x2::tx_context::TxContext) {
        abort 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::error::package_wind_down()
    }

    public fun new_stable_vault<T0, T1, T2>(arg0: &0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::pool::Pool<T0, T1>, arg1: 0x2::coin::TreasuryCap<T2>, arg2: u128, arg3: u128, arg4: u128, arg5: u128, arg6: u64, arg7: u64, arg8: u64, arg9: u64, arg10: u8, arg11: u8, arg12: u64, arg13: &mut 0x2::tx_context::TxContext) {
        abort 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::error::package_wind_down()
    }

    public fun new_uncorrelated_vault<T0, T1, T2>(arg0: &0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::pool::Pool<T0, T1>, arg1: 0x2::coin::TreasuryCap<T2>, arg2: u128, arg3: u128, arg4: u128, arg5: u128, arg6: u128, arg7: u128, arg8: u64, arg9: u64, arg10: u64, arg11: u64, arg12: u64, arg13: u64, arg14: u8, arg15: u8, arg16: u64, arg17: 0x1::ascii::String, arg18: bool, arg19: &mut 0x2::tx_context::TxContext) {
        abort 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::error::package_wind_down()
    }

    public(friend) fun pop_force_rebalance_df_if_exists<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>) : bool {
        0x2::dynamic_field::exists_<vector<u8>>(&arg0.id, b"f_rb") && 0x2::dynamic_field::remove<vector<u8>, bool>(&mut arg0.id, b"f_rb")
    }

    public(friend) fun position_borrow<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) : &0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::position::Position {
        0x2::dynamic_field::borrow<vector<u8>, 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::position::Position>(&arg0.id, b"position")
    }

    public(friend) fun position_borrow_mut<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>) : &mut 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::position::Position {
        0x2::dynamic_field::borrow_mut<vector<u8>, 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::position::Position>(&mut arg0.id, b"position")
    }

    public fun position_id<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) : 0x2::object::ID {
        0x2::object::id<0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::position::Position>(0x2::dynamic_field::borrow<vector<u8>, 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::position::Position>(&arg0.id, b"position"))
    }

    public(friend) fun preview_finalized_share<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>, arg1: u64) : (u64, u64) {
        assert_finalized<T0, T1, T2, T3>(arg0);
        let v0 = total_supply<T0, T1, T2, T3>(arg0);
        assert!(arg1 > 0 && arg1 <= v0, 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::error::invalid_withdrawal_amount());
        (proportional_share(free_balance_a_val<T0, T1, T2, T3>(arg0), arg1, v0), proportional_share(free_balance_b_val<T0, T1, T2, T3>(arg0), arg1, v0))
    }

    fun proportional_share(arg0: u64, arg1: u64, arg2: u64) : u64 {
        if (arg1 == arg2) {
            arg0
        } else {
            (((arg0 as u128) * (arg1 as u128) / (arg2 as u128)) as u64)
        }
    }

    public(friend) fun remove_position<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>) : 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::position::Position {
        0x2::dynamic_field::remove<vector<u8>, 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::position::Position>(&mut arg0.id, b"position")
    }

    public(friend) fun remove_swap_route<T0, T1, T2, T3: copy + drop + store, T4>(arg0: &mut Vault<T0, T1, T2, T3>) {
        let v0 = 0x1::type_name::into_string(0x1::type_name::get<T4>());
        assert!(v0 != 0x1::type_name::into_string(0x1::type_name::get<T0>()), 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::error::invalid_route_key());
        assert!(v0 != 0x1::type_name::into_string(0x1::type_name::get<T1>()), 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::error::invalid_route_key());
        assert!(0x2::bag::contains<0x1::ascii::String>(&arg0.swap_routes, v0), 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::error::invalid_route_key());
        let SwapRoute {
            route     : v1,
            returns_x : _,
        } = 0x2::bag::remove<0x1::ascii::String, SwapRoute>(&mut arg0.swap_routes, v0);
        let v3 = v1;
        while (!0x1::vector::is_empty<0x360802cb106b004205cd67a706e314eaeadd8590d5f4d1cee46137566232a627::bag_value::Value>(&v3)) {
            let (_, _) = 0x360802cb106b004205cd67a706e314eaeadd8590d5f4d1cee46137566232a627::bag_value::unwrap(0x1::vector::pop_back<0x360802cb106b004205cd67a706e314eaeadd8590d5f4d1cee46137566232a627::bag_value::Value>(&mut v3));
        };
        0x1::vector::destroy_empty<0x360802cb106b004205cd67a706e314eaeadd8590d5f4d1cee46137566232a627::bag_value::Value>(v3);
    }

    public fun scalling_factor() : u128 {
        (18446744073709551616 as u128)
    }

    public(friend) fun seed<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: 0x2::balance::Balance<T2>) {
        assert!(0x2::balance::value<T2>(&arg0.seed_balance) == 0, 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::error::seed_balance_zero());
        0x2::balance::join<T2>(&mut arg0.seed_balance, arg1);
    }

    public fun seed_balance<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) : u64 {
        0x2::balance::value<T2>(&arg0.seed_balance)
    }

    public fun set_active_vault_cap<T0, T1, T2, T3: copy + drop + store>(arg0: &AdminCap, arg1: &mut Vault<T0, T1, T2, T3>, arg2: 0x2::object::ID, arg3: &mut 0x2::tx_context::TxContext) {
        assert_active<T0, T1, T2, T3>(arg1);
        if (0x2::dynamic_field::exists_<vector<u8>>(&arg1.id, b"vault_cap")) {
            0x2::dynamic_field::remove<vector<u8>, 0x2::object::ID>(&mut arg1.id, b"vault_cap");
        };
        0x2::dynamic_field::add<vector<u8>, 0x2::object::ID>(&mut arg1.id, b"vault_cap", arg2);
    }

    public fun set_deposit_enable<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: &AdminCap, arg2: bool) {
        assert_active<T0, T1, T2, T3>(arg0);
        assert!(!arg2, 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::error::package_wind_down());
        *0x2::dynamic_field::borrow_mut<vector<u8>, bool>(&mut arg0.id, 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::constants::deposit_enabled_df_key()) = arg2;
    }

    public fun set_deposit_limit<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: &VaultCap, arg2: u64) {
        assert_active<T0, T1, T2, T3>(arg0);
        check_vault_cap_compatibility<T0, T1, T2, T3>(arg0, arg1);
        arg0.deposit_limit = arg2;
    }

    public fun set_fee<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: &VaultCap, arg2: u64) {
        assert_active<T0, T1, T2, T3>(arg0);
        check_vault_cap_compatibility<T0, T1, T2, T3>(arg0, arg1);
        assert!(arg2 <= 1000000, 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::error::invalid_fee_val());
        arg0.fee_val = arg2;
    }

    public fun set_free_threshold_a<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: &VaultCap, arg2: u64) {
        assert_active<T0, T1, T2, T3>(arg0);
        check_vault_cap_compatibility<T0, T1, T2, T3>(arg0, arg1);
        arg0.free_threshold_a = arg2;
    }

    public fun set_free_threshold_b<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: &VaultCap, arg2: u64) {
        assert_active<T0, T1, T2, T3>(arg0);
        check_vault_cap_compatibility<T0, T1, T2, T3>(arg0, arg1);
        arg0.free_threshold_b = arg2;
    }

    public(friend) fun set_intialised(arg0: &mut VaultCap) {
        arg0.is_initialised = true;
    }

    public fun set_lock_threshold_a<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: &VaultCap, arg2: u64) {
        assert_active<T0, T1, T2, T3>(arg0);
        check_vault_cap_compatibility<T0, T1, T2, T3>(arg0, arg1);
        arg0.lock_threshold_a = arg2;
    }

    public fun set_lock_threshold_b<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: &VaultCap, arg2: u64) {
        assert_active<T0, T1, T2, T3>(arg0);
        check_vault_cap_compatibility<T0, T1, T2, T3>(arg0, arg1);
        arg0.lock_threshold_b = arg2;
    }

    public(friend) fun set_price_scalling<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: u128, arg2: u128) {
        arg0.lower_price_scalling = arg1;
        arg0.upper_price_scalling = arg2;
    }

    public(friend) fun set_rebalance_price_source<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: u8) {
        if (0x2::dynamic_field::exists_<vector<u8>>(&arg0.id, b"price_source")) {
            0x2::dynamic_field::remove<vector<u8>, u8>(&mut arg0.id, b"price_source");
        };
        0x2::dynamic_field::add<vector<u8>, u8>(&mut arg0.id, b"price_source", arg1);
    }

    public(friend) fun set_rebalance_time<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: u64) {
        arg0.last_rebalance_time = arg1;
    }

    public(friend) fun set_slippage<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: u128, arg2: u128) {
        arg0.slippage_up = arg1;
        arg0.slippage_down = arg2;
    }

    public fun set_slippage_down<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: &VaultCap, arg2: u128) {
        assert_active<T0, T1, T2, T3>(arg0);
        check_vault_cap_compatibility<T0, T1, T2, T3>(arg0, arg1);
        arg0.slippage_down = arg2;
    }

    public fun set_slippage_up<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: &VaultCap, arg2: u128) {
        assert_active<T0, T1, T2, T3>(arg0);
        check_vault_cap_compatibility<T0, T1, T2, T3>(arg0, arg1);
        arg0.slippage_up = arg2;
    }

    public fun set_withdraw_fee<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: &VaultCap, arg2: u64) {
        assert_active<T0, T1, T2, T3>(arg0);
        check_vault_cap_compatibility<T0, T1, T2, T3>(arg0, arg1);
        assert!(arg2 <= 1000000, 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::error::invalid_fee_val());
        arg0.withdraw_fee_val = arg2;
    }

    public(friend) fun split_free_balance_a<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: u64) : 0x2::balance::Balance<T0> {
        0x2::balance::split<T0>(&mut arg0.free_balance_a, arg1)
    }

    public(friend) fun split_free_balance_b<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: u64) : 0x2::balance::Balance<T1> {
        0x2::balance::split<T1>(&mut arg0.free_balance_b, arg1)
    }

    public(friend) fun store_wind_down_reward<T0, T1, T2, T3: copy + drop + store, T4>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: 0x2::balance::Balance<T4>) {
        assert!(is_unwinding<T0, T1, T2, T3>(arg0) || is_finalized<T0, T1, T2, T3>(arg0), 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::error::vault_not_unwinding());
        assert!(0x2::balance::value<T4>(&arg1) > 0, 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::error::reward_balance_zero());
        let v0 = WindDownRewardKey<T4>{dummy_field: false};
        if (0x2::dynamic_field::exists_with_type<WindDownRewardKey<T4>, 0x2::balance::Balance<T4>>(&arg0.id, v0)) {
            0x2::balance::join<T4>(0x2::dynamic_field::borrow_mut<WindDownRewardKey<T4>, 0x2::balance::Balance<T4>>(&mut arg0.id, v0), arg1);
        } else {
            0x2::dynamic_field::add<WindDownRewardKey<T4>, 0x2::balance::Balance<T4>>(&mut arg0.id, v0, arg1);
        };
    }

    public fun stored_wind_down_reward<T0, T1, T2, T3: copy + drop + store, T4>(arg0: &Vault<T0, T1, T2, T3>) : u64 {
        let v0 = WindDownRewardKey<T4>{dummy_field: false};
        if (0x2::dynamic_field::exists_with_type<WindDownRewardKey<T4>, 0x2::balance::Balance<T4>>(&arg0.id, v0)) {
            0x2::balance::value<T4>(0x2::dynamic_field::borrow<WindDownRewardKey<T4>, 0x2::balance::Balance<T4>>(&arg0.id, v0))
        } else {
            0
        }
    }

    public fun swap_route_returns_x<T0, T1, T2, T3: copy + drop + store, T4>(arg0: &Vault<T0, T1, T2, T3>) : bool {
        let v0 = 0x1::type_name::into_string(0x1::type_name::get<T4>());
        assert!(0x2::bag::contains<0x1::ascii::String>(&arg0.swap_routes, v0), 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::error::invalid_route_key());
        0x2::bag::borrow<0x1::ascii::String, SwapRoute>(&arg0.swap_routes, v0).returns_x
    }

    public(friend) fun take_finalized_share<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: 0x2::coin::Coin<T2>) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>, u64) {
        assert_finalized<T0, T1, T2, T3>(arg0);
        let v0 = 0x2::coin::value<T2>(&arg1);
        let v1 = total_supply<T0, T1, T2, T3>(arg0);
        assert!(v0 > 0 && v0 <= v1, 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::error::invalid_withdrawal_amount());
        let v2 = proportional_share(free_balance_a_val<T0, T1, T2, T3>(arg0), v0, v1);
        let v3 = proportional_share(free_balance_b_val<T0, T1, T2, T3>(arg0), v0, v1);
        burn_vault_coin<T0, T1, T2, T3>(arg0, arg1);
        (0x2::balance::split<T0>(&mut arg0.free_balance_a, v2), 0x2::balance::split<T1>(&mut arg0.free_balance_b, v3), v0)
    }

    public(friend) fun take_wind_down_reward<T0, T1, T2, T3: copy + drop + store, T4>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: &RebalanceCap, arg2: &0x2::tx_context::TxContext) : 0x2::balance::Balance<T4> {
        assert_finalized<T0, T1, T2, T3>(arg0);
        assert_rebalance_cap_identity<T0, T1, T2, T3>(arg0, arg1, arg2);
        let v0 = WindDownRewardKey<T4>{dummy_field: false};
        assert!(0x2::dynamic_field::exists_with_type<WindDownRewardKey<T4>, 0x2::balance::Balance<T4>>(&arg0.id, v0), 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::error::reward_not_stored());
        0x2::dynamic_field::remove<WindDownRewardKey<T4>, 0x2::balance::Balance<T4>>(&mut arg0.id, v0)
    }

    public(friend) fun tc_borrow_mut<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>) : &mut 0x2::coin::TreasuryCap<T2> {
        &mut arg0.treasury_cap
    }

    public fun total_vault_coin_supply<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) : u64 {
        total_supply<T0, T1, T2, T3>(arg0)
    }

    public(friend) fun update_last_rebalance_sqrt_price<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: u128) {
        arg0.last_rebalance_sqrt_price = arg1;
    }

    public fun update_rebalance_cap_ownership(arg0: &VaultCap, arg1: &mut RebalanceCap, arg2: address, arg3: &0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::version::Version) {
        0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::version::assert_supported_version(arg3);
        abort 0x1c2af95e845df26d65c22522392f52d933a713e8553709fd0a465cf27189c3b3::error::package_wind_down()
    }

    public(friend) fun update_ticks_info<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: u32, arg2: u32) {
        arg0.lower_tick = arg1;
        arg0.upper_tick = arg2;
    }

    public fun withdraw_fee_a<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: &AdminCap, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        assert_active<T0, T1, T2, T3>(arg0);
        0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg0.fee_a, arg2), arg3)
    }

    public fun withdraw_fee_b<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: &AdminCap, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T1> {
        assert_active<T0, T1, T2, T3>(arg0);
        0x2::coin::from_balance<T1>(0x2::balance::split<T1>(&mut arg0.fee_b, arg2), arg3)
    }

    public fun withdraw_fee_val<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) : u64 {
        arg0.withdraw_fee_val
    }

    // decompiled from Move bytecode v7
}

