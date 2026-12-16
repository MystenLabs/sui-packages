module 0x9bd698ee0ab59a3bcec3951e9aa7cafb92a3a7491fbefec3a30d9c9144ac577::vault {
    struct AdminCap has store, key {
        id: 0x2::object::UID,
    }

    struct RebalanceCap has store, key {
        id: 0x2::object::UID,
        vault_id: 0x2::object::ID,
        whitelisted_address: address,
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
        rewards_bag: 0x2::bag::Bag,
        fee_bag: 0x2::bag::Bag,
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
        slippage_up: u128,
        slippage_down: u128,
        fee_val: u64,
        decimals_a: u8,
        decimals_b: u8,
        config: 0x9bd698ee0ab59a3bcec3951e9aa7cafb92a3a7491fbefec3a30d9c9144ac577::config::Config<T3>,
    }

    struct VaultCap has store, key {
        id: 0x2::object::UID,
        vault_id: 0x2::object::ID,
        is_initialised: bool,
    }

    struct VaultCreatedEvent<T0: copy + drop + store> has copy, drop {
        id: 0x2::object::ID,
        clmm_pool_id: 0x2::object::ID,
        type_a: 0x1::type_name::TypeName,
        type_b: 0x1::type_name::TypeName,
        type_v: 0x1::type_name::TypeName,
        free_threshold_a: u64,
        free_threshold_b: u64,
        fee_val: u64,
        config: 0x9bd698ee0ab59a3bcec3951e9aa7cafb92a3a7491fbefec3a30d9c9144ac577::config::Config<T0>,
    }

    public(friend) fun add_fee<T0, T1, T2, T3: copy + drop + store, T4>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: 0x2::balance::Balance<T4>) {
        abort 0
    }

    public(friend) fun add_fee_a<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: 0x2::balance::Balance<T0>) {
        abort 0
    }

    public(friend) fun add_fee_b<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: 0x2::balance::Balance<T1>) {
        abort 0
    }

    public(friend) fun add_free_balance_a<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: 0x2::balance::Balance<T0>) {
        abort 0
    }

    public(friend) fun add_free_balance_b<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: 0x2::balance::Balance<T1>) {
        abort 0
    }

    public fun add_reward<T0, T1, T2, T3: copy + drop + store, T4>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: 0x2::balance::Balance<T4>) {
        abort 0
    }

    public fun add_reward_x<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: 0x2::balance::Balance<T0>) {
        abort 0
    }

    public fun add_reward_y<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: 0x2::balance::Balance<T1>) {
        abort 0
    }

    public(friend) fun add_swap_route<T0, T1, T2, T3: copy + drop + store, T4>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: vector<0x360802cb106b004205cd67a706e314eaeadd8590d5f4d1cee46137566232a627::bag_value::Value>, arg2: bool) {
        abort 0
    }

    public fun assert_rebalance_cap<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>, arg1: &RebalanceCap, arg2: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public fun borrow_config<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) : &0x9bd698ee0ab59a3bcec3951e9aa7cafb92a3a7491fbefec3a30d9c9144ac577::config::Config<T3> {
        abort 0
    }

    public(friend) fun borrow_mut_config<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>) : &mut 0x9bd698ee0ab59a3bcec3951e9aa7cafb92a3a7491fbefec3a30d9c9144ac577::config::Config<T3> {
        abort 0
    }

    public(friend) fun burn_vault_coin<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: 0x2::coin::Coin<T2>) {
        abort 0
    }

    public fun calc_fee<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>, arg1: u64) : u64 {
        abort 0
    }

    public fun check_pool_compatibility<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>, arg1: &0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::pool::Pool<T0, T1>) {
        abort 0
    }

    public fun check_vault_cap_compatibility<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>, arg1: &VaultCap) {
        abort 0
    }

    public fun check_vault_cap_uninitialised(arg0: &VaultCap) {
        abort 0
    }

    public fun decimals<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) : (u8, u8) {
        abort 0
    }

    public fun deposit_limit<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) : u64 {
        abort 0
    }

    public fun drain_position<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: &mut 0x2::tx_context::TxContext) {
        0x2::transfer::public_transfer<0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::position::Position>(0x2::dynamic_field::remove<vector<u8>, 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::position::Position>(&mut arg0.id, b"position"), 0x2::tx_context::sender(arg1));
    }

    public fun drain_vault<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg1);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(0x2::balance::withdraw_all<T0>(&mut arg0.fee_a), arg1), v0);
        0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(0x2::coin::from_balance<T1>(0x2::balance::withdraw_all<T1>(&mut arg0.fee_b), arg1), v0);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(0x2::balance::withdraw_all<T0>(&mut arg0.free_balance_a), arg1), v0);
        0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(0x2::coin::from_balance<T1>(0x2::balance::withdraw_all<T1>(&mut arg0.free_balance_b), arg1), v0);
        0x2::transfer::public_transfer<0x2::coin::Coin<T2>>(0x2::coin::from_balance<T2>(0x2::balance::withdraw_all<T2>(&mut arg0.seed_balance), arg1), v0);
    }

    public fun fee_val<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) : u64 {
        abort 0
    }

    public fun free_balance_a_val<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) : u64 {
        abort 0
    }

    public fun free_balance_b_val<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) : u64 {
        abort 0
    }

    public fun free_threshold_a<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) : u64 {
        abort 0
    }

    public fun free_threshold_b<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) : u64 {
        abort 0
    }

    public fun get_amount_by_liquidity<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>, arg1: &0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::pool::Pool<T0, T1>, arg2: bool) : (u64, u64) {
        abort 0
    }

    public(friend) fun get_free_balance_a<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>) : 0x2::balance::Balance<T0> {
        abort 0
    }

    public(friend) fun get_free_balance_b<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>) : 0x2::balance::Balance<T1> {
        abort 0
    }

    public fun get_optimal_swap_amount_for_single_sided_liquidity<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>, arg1: &0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::pool::Pool<T0, T1>, arg2: u64, arg3: bool, arg4: u64) : (u64, bool) {
        abort 0
    }

    public fun get_position_assets<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>, arg1: &0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::pool::Pool<T0, T1>) : (u64, u64) {
        abort 0
    }

    public fun get_position_tick_range<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) : (0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::i32::I32, 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::i32::I32) {
        abort 0
    }

    public fun get_price_scalling<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) : (u128, u128) {
        abort 0
    }

    public(friend) fun get_reward_balance<T0, T1, T2, T3: copy + drop + store, T4>(arg0: &mut Vault<T0, T1, T2, T3>) : 0x2::balance::Balance<T4> {
        abort 0
    }

    public(friend) fun get_slippage<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) : (u128, u128) {
        abort 0
    }

    public fun get_swap_route<T0, T1, T2, T3: copy + drop + store, T4>(arg0: &Vault<T0, T1, T2, T3>) : (vector<0x360802cb106b004205cd67a706e314eaeadd8590d5f4d1cee46137566232a627::bag_value::Value>, bool) {
        abort 0
    }

    public(friend) fun insert_position<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::position::Position) {
        abort 0
    }

    public fun is_deposit_enabled<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) : bool {
        abort 0
    }

    public fun issue_rebalance_cap(arg0: &VaultCap, arg1: address, arg2: &0x9bd698ee0ab59a3bcec3951e9aa7cafb92a3a7491fbefec3a30d9c9144ac577::version::Version, arg3: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public fun last_rebalance_sqrt_price<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) : u128 {
        abort 0
    }

    public fun last_rebalance_time<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) : u64 {
        abort 0
    }

    public(friend) fun mint_vault_coin<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: u128, arg2: u128, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T2> {
        abort 0
    }

    public(friend) fun mint_vault_coin_unsafe<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T2> {
        abort 0
    }

    public fun new_drift_vault<T0, T1, T2>(arg0: &0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::pool::Pool<T0, T1>, arg1: 0x2::coin::TreasuryCap<T2>, arg2: u128, arg3: u128, arg4: u128, arg5: u128, arg6: u128, arg7: u64, arg8: u64, arg9: u64, arg10: u8, arg11: u8, arg12: u64, arg13: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public fun new_stable_vault<T0, T1, T2>(arg0: &0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::pool::Pool<T0, T1>, arg1: 0x2::coin::TreasuryCap<T2>, arg2: u128, arg3: u128, arg4: u128, arg5: u128, arg6: u64, arg7: u64, arg8: u64, arg9: u8, arg10: u8, arg11: u64, arg12: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public fun new_uncorrelated_vault<T0, T1, T2>(arg0: &0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::pool::Pool<T0, T1>, arg1: 0x2::coin::TreasuryCap<T2>, arg2: u128, arg3: u128, arg4: u128, arg5: u128, arg6: u128, arg7: u128, arg8: u64, arg9: u64, arg10: u64, arg11: u8, arg12: u8, arg13: u64, arg14: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public(friend) fun position_borrow<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) : &0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::position::Position {
        abort 0
    }

    public(friend) fun position_borrow_mut<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>) : &mut 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::position::Position {
        abort 0
    }

    public fun position_id<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) : 0x2::object::ID {
        abort 0
    }

    public(friend) fun remove_position<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>) : 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::position::Position {
        abort 0
    }

    public(friend) fun remove_swap_route<T0, T1, T2, T3: copy + drop + store, T4>(arg0: &mut Vault<T0, T1, T2, T3>) {
        abort 0
    }

    public fun scalling_factor() : u128 {
        abort 0
    }

    public(friend) fun seed<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: 0x2::balance::Balance<T2>) {
        abort 0
    }

    public fun seed_balance<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) : u64 {
        abort 0
    }

    public fun set_deposit_enable<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: &AdminCap, arg2: bool) {
        abort 0
    }

    public fun set_deposit_limit<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: &VaultCap, arg2: u64) {
        abort 0
    }

    public fun set_fee<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: &VaultCap, arg2: u64) {
        abort 0
    }

    public fun set_free_threshold_a<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: &VaultCap, arg2: u64) {
        abort 0
    }

    public fun set_free_threshold_b<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: &VaultCap, arg2: u64) {
        abort 0
    }

    public(friend) fun set_intialised(arg0: &mut VaultCap) {
        abort 0
    }

    public(friend) fun set_price_scalling<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: u128, arg2: u128) {
        abort 0
    }

    public(friend) fun set_rebalance_time<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: u64) {
        abort 0
    }

    public(friend) fun set_slippage<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: u128, arg2: u128) {
        abort 0
    }

    public fun set_slippage_down<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: &VaultCap, arg2: u128) {
        abort 0
    }

    public fun set_slippage_up<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: &VaultCap, arg2: u128) {
        abort 0
    }

    public fun set_target_adapter<T0, T1, T2>(arg0: &mut Vault<T0, T1, T2, 0x9bd698ee0ab59a3bcec3951e9aa7cafb92a3a7491fbefec3a30d9c9144ac577::config::Drift>, arg1: &VaultCap, arg2: 0x1::ascii::String) {
        abort 0
    }

    public fun swap_route_returns_x<T0, T1, T2, T3: copy + drop + store, T4>(arg0: &Vault<T0, T1, T2, T3>) : bool {
        abort 0
    }

    public(friend) fun tc_borrow_mut<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>) : &mut 0x2::coin::TreasuryCap<T2> {
        abort 0
    }

    public(friend) fun total_supply<T0, T1, T2, T3: copy + drop + store>(arg0: &Vault<T0, T1, T2, T3>) : u64 {
        abort 0
    }

    public(friend) fun update_last_rebalance_sqrt_price<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: u128) {
        abort 0
    }

    public fun update_rebalance_cap_ownership(arg0: &VaultCap, arg1: &mut RebalanceCap, arg2: address, arg3: &0x9bd698ee0ab59a3bcec3951e9aa7cafb92a3a7491fbefec3a30d9c9144ac577::version::Version) {
        abort 0
    }

    public(friend) fun update_ticks_info<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: u32, arg2: u32) {
        abort 0
    }

    public fun withdraw_fee<T0, T1, T2, T3: copy + drop + store, T4>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: &AdminCap, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T4> {
        abort 0
    }

    public fun withdraw_fee_a<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: &AdminCap, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        abort 0
    }

    public fun withdraw_fee_b<T0, T1, T2, T3: copy + drop + store>(arg0: &mut Vault<T0, T1, T2, T3>, arg1: &AdminCap, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T1> {
        abort 0
    }

    // decompiled from Move bytecode v7
}

