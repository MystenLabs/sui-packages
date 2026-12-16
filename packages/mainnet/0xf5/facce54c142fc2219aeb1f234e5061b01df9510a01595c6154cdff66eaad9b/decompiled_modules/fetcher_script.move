module 0xf5facce54c142fc2219aeb1f234e5061b01df9510a01595c6154cdff66eaad9b::fetcher_script {
    struct FetchTicksResultEvent has copy, drop {
        ticks: vector<0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick::Tick>,
    }

    struct CalculatedSwapResultEvent has copy, drop {
        amount_in: u64,
        amount_out: u64,
        fee_amount: u64,
        fee_rate: u64,
        ref_fee_amount: u64,
        protocol_fee_amount: u64,
        after_sqrt_price: u128,
        is_exceed: bool,
        step_count: u64,
    }

    struct FetchPositionsEvent has copy, drop {
        positions: vector<0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::PositionInfo>,
    }

    struct FetchPoolsEvent has copy, drop {
        pools: vector<0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::factory::PoolSimpleInfo>,
    }

    struct FetchPositionRewardsEvent has copy, drop {
        data: vector<u64>,
        position_id: 0x2::object::ID,
    }

    struct FetchPositionFeesEvent has copy, drop {
        position_id: 0x2::object::ID,
        fee_owned_a: u64,
        fee_owned_b: u64,
    }

    public fun fetch_pools(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::factory::Pools, arg1: 0x1::option::Option<0x2::object::ID>, arg2: u64) {
        let v0 = FetchPoolsEvent{pools: 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::factory::fetch_pools(arg0, arg1, arg2)};
        0x2::event::emit<FetchPoolsEvent>(v0);
    }

    public fun calculate_swap_result<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg2: bool, arg3: bool, arg4: u64) {
        let v0 = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::calculate_swap_result<T0, T1>(arg0, arg1, arg2, arg3, arg4);
        let (v1, v2, v3) = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::calculated_swap_result_fees_amount(&v0);
        let v4 = CalculatedSwapResultEvent{
            amount_in           : 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::calculated_swap_result_amount_in(&v0),
            amount_out          : 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::calculated_swap_result_amount_out(&v0),
            fee_amount          : v1,
            fee_rate            : 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::fee_rate<T0, T1>(arg1),
            ref_fee_amount      : v2,
            protocol_fee_amount : v3,
            after_sqrt_price    : 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::calculated_swap_result_after_sqrt_price(&v0),
            is_exceed           : 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::calculated_swap_result_is_exceed(&v0),
            step_count          : 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::calculated_swap_result_steps_length(&v0),
        };
        0x2::event::emit<CalculatedSwapResultEvent>(v4);
    }

    public fun fetch_positions<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg1: 0x1::option::Option<0x2::object::ID>, arg2: u64) {
        let v0 = FetchPositionsEvent{positions: 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::fetch_positions<T0, T1>(arg0, arg1, arg2)};
        0x2::event::emit<FetchPositionsEvent>(v0);
    }

    public fun fetch_ticks<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg1: 0x1::option::Option<u32>, arg2: u64) {
        let v0 = FetchTicksResultEvent{ticks: 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::fetch_ticks<T0, T1>(arg0, arg1, arg2)};
        0x2::event::emit<FetchTicksResultEvent>(v0);
    }

    public fun fetch_position_fees<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg2: 0x2::object::ID) {
        let (v0, v1) = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::calculate_and_update_fee<T0, T1>(arg0, arg1, arg2);
        let v2 = FetchPositionFeesEvent{
            position_id : arg2,
            fee_owned_a : v0,
            fee_owned_b : v1,
        };
        0x2::event::emit<FetchPositionFeesEvent>(v2);
    }

    public fun fetch_position_rewards<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg2: 0x2::object::ID, arg3: &0x2::clock::Clock) {
        let v0 = FetchPositionRewardsEvent{
            data        : 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::calculate_and_update_rewards<T0, T1>(arg0, arg1, arg2, arg3),
            position_id : arg2,
        };
        0x2::event::emit<FetchPositionRewardsEvent>(v0);
    }

    // decompiled from Move bytecode v7
}

