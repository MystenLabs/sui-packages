module 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::mvault {
    struct MultichainVault<phantom T0, phantom T1> has key {
        id: 0x2::object::UID,
        curve_id: 0x2::object::ID,
        pool_id: 0x2::object::ID,
        token_first: bool,
        position: 0x1::option::Option<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>,
        remote_share_bps: u64,
        dst_eid: u32,
        pending_split_liquidity: u128,
        graduated_ms: u64,
        split_skipped: bool,
        liquidity_at_graduation: u128,
        liquidity: u128,
        tokens_at_graduation: u64,
        migrated_tokens: u64,
        graduation_sqrt_price: u128,
        checkpoint_sqrt_price: u128,
        checkpoint_ms: u64,
        proposal: 0x1::option::Option<Proposal>,
        vetoed: u64,
        veto_balance: 0x2::balance::Balance<T0>,
        vetoes: 0x2::table::Table<address, VetoEntry>,
        bridged_out: u64,
        bridged_out_ms: u64,
        proposals: u64,
        migrations: u64,
        cooldown_until_ms: u64,
    }

    struct Proposal has copy, drop, store {
        id: u64,
        proposer: address,
        share_bps: u64,
        dst_eid: u32,
        start_ms: u64,
        end_ms: u64,
        base: u64,
    }

    struct VetoEntry has copy, drop, store {
        proposal_id: u64,
        amount: u64,
    }

    struct Migration<phantom T0, phantom T1> {
        info: MigrationInfo,
        token: 0x2::balance::Balance<T0>,
        quote: 0x2::balance::Balance<T1>,
    }

    struct MigrationInfo has copy, drop, store {
        vault_id: 0x2::object::ID,
        migration_id: u64,
        dst_eid: u32,
        ref_sqrt_price: u128,
        ref_ms: u64,
        token_first: bool,
    }

    struct ReturnKey has copy, drop, store {
        rid: u64,
    }

    struct ReturnHold<phantom T0, phantom T1> has store {
        token: 0x2::balance::Balance<T0>,
        quote: 0x2::balance::Balance<T1>,
    }

    struct ReserveKey has copy, drop, store {
        dummy_field: bool,
    }

    struct Reserve<phantom T0, phantom T1> has store {
        token: 0x2::balance::Balance<T0>,
        quote: 0x2::balance::Balance<T1>,
    }

    struct ReturnStatsKey has copy, drop, store {
        dummy_field: bool,
    }

    struct ReturnStats has copy, drop, store {
        returned_tokens: u64,
        returned_quote: u64,
        readded_tokens: u64,
        readded_quote: u64,
        readded_liquidity: u128,
        pending_tokens: u64,
        completed: u64,
        abandoned: u64,
    }

    struct MultichainGraduated has copy, drop {
        curve_id: 0x2::object::ID,
        pool_id: 0x2::object::ID,
        vault_id: 0x2::object::ID,
        quote: 0x1::ascii::String,
        token_first: bool,
        remote_share_bps: u64,
        dst_eid: u32,
        raised: u64,
        pool_quote: u64,
        pool_tokens: u64,
        pending_split_bps: u64,
        creator_fee: u64,
        platform_fee: u64,
        caller_reward: u64,
        sqrt_price: u128,
        liquidity: u128,
        burned_tokens: u64,
        season_dust: u64,
    }

    struct MultichainHarvested has copy, drop {
        vault_id: 0x2::object::ID,
        quote_to_creator: u64,
        quote_to_platform: u64,
        caller_reward: u64,
        tokens_to_creator: u64,
    }

    struct MigrationCreated has copy, drop {
        vault_id: 0x2::object::ID,
        curve_id: 0x2::object::ID,
        migration_id: u64,
        kind: u8,
        share_bps: u64,
        dst_eid: u32,
        liquidity: u128,
        sqrt_price: u128,
        token_amount: u64,
        quote_amount: u64,
        migrated_tokens: u64,
    }

    struct MigrationUnpacked has copy, drop {
        vault_id: 0x2::object::ID,
        migration_id: u64,
        dst_eid: u32,
        dispatcher: 0x1::ascii::String,
        token_amount: u64,
        quote_amount: u64,
    }

    struct MigrationProposed has copy, drop {
        vault_id: 0x2::object::ID,
        proposal_id: u64,
        proposer: address,
        share_bps: u64,
        dst_eid: u32,
        end_ms: u64,
        base: u64,
        supply: u64,
        in_position: u64,
        bridged_out: u64,
        held_returns: u64,
    }

    struct MigrationVetoed has copy, drop {
        vault_id: 0x2::object::ID,
        proposal_id: u64,
        voter: address,
        amount: u64,
        vetoed: u64,
    }

    struct MigrationUnvetoed has copy, drop {
        vault_id: 0x2::object::ID,
        proposal_id: u64,
        voter: address,
        amount: u64,
        counted: bool,
        vetoed: u64,
    }

    struct ProposalClosed has copy, drop {
        vault_id: 0x2::object::ID,
        proposal_id: u64,
        executed: bool,
        vetoed: u64,
        base: u64,
        cooldown_until_ms: u64,
    }

    struct LaunchShareReleased has copy, drop {
        vault_id: 0x2::object::ID,
        liquidity: u128,
        pending_after: u128,
    }

    struct PendingSplitCancelled has copy, drop {
        vault_id: 0x2::object::ID,
        liquidity: u128,
        by_admin: bool,
    }

    struct PendingSplitDustCleared has copy, drop {
        vault_id: 0x2::object::ID,
        liquidity: u128,
    }

    struct ProposalEnded has copy, drop {
        vault_id: 0x2::object::ID,
        proposal_id: u64,
        reason: u8,
        vetoed: u64,
        cooldown_until_ms: u64,
    }

    struct ReturnLegArrived has copy, drop {
        vault_id: 0x2::object::ID,
        rid: u64,
        tokens: u64,
        quote: u64,
    }

    struct ReturnCompleted has copy, drop {
        vault_id: 0x2::object::ID,
        rid: u64,
        ref_sqrt_price: u128,
        spot_sqrt_price: u128,
        liquidity: u128,
        tokens_added: u64,
        quote_added: u64,
        tokens_to_reserve: u64,
        quote_to_reserve: u64,
    }

    struct ReturnAbandoned has copy, drop {
        vault_id: 0x2::object::ID,
        rid: u64,
        tokens: u64,
        quote: u64,
    }

    struct ReserveDeposited has copy, drop {
        vault_id: 0x2::object::ID,
        tokens: u64,
        quote: u64,
    }

    struct ReserveReceived has copy, drop {
        vault_id: 0x2::object::ID,
        tokens: u64,
        quote: u64,
    }

    struct ReserveAdded has copy, drop {
        vault_id: 0x2::object::ID,
        liquidity: u128,
        tokens: u64,
        quote: u64,
        reserve_tokens_after: u64,
        reserve_quote_after: u64,
    }

    struct PriceCheckpoint has copy, drop {
        vault_id: 0x2::object::ID,
        sqrt_price: u128,
        timestamp_ms: u64,
    }

    struct BridgedOutSet has copy, drop {
        vault_id: 0x2::object::ID,
        amount: u64,
        source: u8,
        timestamp_ms: u64,
    }

    public fun liquidity<T0, T1>(arg0: &MultichainVault<T0, T1>) : u128 {
        arg0.liquidity
    }

    public fun pool_id<T0, T1>(arg0: &MultichainVault<T0, T1>) : 0x2::object::ID {
        arg0.pool_id
    }

    public fun abandon_return<T0, T1, T2: drop>(arg0: &mut MultichainVault<T0, T1>, arg1: T2, arg2: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Config, arg3: u64) {
        0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::assert_version(arg2);
        assert_return_auth<T2>(arg2);
        let (v0, v1) = take_hold<T0, T1>(arg0, arg3);
        let v2 = v1;
        let v3 = v0;
        let v4 = reserve_mut<T0, T1>(arg0);
        0x2::balance::join<T0>(&mut v4.token, v3);
        0x2::balance::join<T1>(&mut v4.quote, v2);
        let v5 = stats_mut<T0, T1>(arg0);
        v5.abandoned = v5.abandoned + 1;
        let v6 = ReturnAbandoned{
            vault_id : 0x2::object::id<MultichainVault<T0, T1>>(arg0),
            rid      : arg3,
            tokens   : 0x2::balance::value<T0>(&v3),
            quote    : 0x2::balance::value<T1>(&v2),
        };
        0x2::event::emit<ReturnAbandoned>(v6);
    }

    public fun active_proposal<T0, T1>(arg0: &MultichainVault<T0, T1>) : 0x1::option::Option<Proposal> {
        arg0.proposal
    }

    public fun add_reserve_quote_first<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Config, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg4: &0x2::clock::Clock) {
        0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::assert_version(arg1);
        assert!(0x1::option::is_none<Proposal>(&arg0.proposal), 1511);
        check_pool<T0, T1>(arg0, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>>(arg3), false);
        check_checkpoint_price<T0, T1>(arg0, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T1, T0>(arg3), 0x2::clock::timestamp_ms(arg4));
        let (v0, v1) = take_reserve<T0, T1>(arg0);
        let v2 = v1;
        let v3 = v0;
        let v4 = fit_in_pool<T0, T1, T1, T0>(arg0, arg3, 0x2::balance::value<T1>(&v2), 0x2::balance::value<T0>(&v3));
        assert!(v4 > 0, 1546);
        let v5 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::add_liquidity<T1, T0>(arg2, arg3, 0x1::option::borrow_mut<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg0.position), v4, arg4);
        let (v6, v7) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::add_liquidity_pay_amount<T1, T0>(&v5);
        assert!(v6 <= 0x2::balance::value<T1>(&v2) && v7 <= 0x2::balance::value<T0>(&v3), 1547);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_add_liquidity<T1, T0>(arg2, arg3, 0x2::balance::split<T1>(&mut v2, v6), 0x2::balance::split<T0>(&mut v3, v7), v5);
        finish_add_reserve<T0, T1>(arg0, v4, v7, v6, v3, v2);
    }

    public fun add_reserve_token_first<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Config, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg4: &0x2::clock::Clock) {
        0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::assert_version(arg1);
        assert!(0x1::option::is_none<Proposal>(&arg0.proposal), 1511);
        check_pool<T0, T1>(arg0, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg3), true);
        check_checkpoint_price<T0, T1>(arg0, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg3), 0x2::clock::timestamp_ms(arg4));
        let (v0, v1) = take_reserve<T0, T1>(arg0);
        let v2 = v1;
        let v3 = v0;
        let v4 = fit_in_pool<T0, T1, T0, T1>(arg0, arg3, 0x2::balance::value<T0>(&v3), 0x2::balance::value<T1>(&v2));
        assert!(v4 > 0, 1546);
        let v5 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::add_liquidity<T0, T1>(arg2, arg3, 0x1::option::borrow_mut<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg0.position), v4, arg4);
        let (v6, v7) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::add_liquidity_pay_amount<T0, T1>(&v5);
        assert!(v6 <= 0x2::balance::value<T0>(&v3) && v7 <= 0x2::balance::value<T1>(&v2), 1547);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_add_liquidity<T0, T1>(arg2, arg3, 0x2::balance::split<T0>(&mut v3, v6), 0x2::balance::split<T1>(&mut v2, v7), v5);
        finish_add_reserve<T0, T1>(arg0, v4, v6, v7, v3, v2);
    }

    public fun assert_checkpoint_spot<T0, T1>(arg0: &MultichainVault<T0, T1>, arg1: u128, arg2: &0x2::clock::Clock) {
        check_checkpoint_price<T0, T1>(arg0, arg1, 0x2::clock::timestamp_ms(arg2));
    }

    fun assert_return_auth<T0>(arg0: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Config) {
        let v0 = 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::migration_dispatcher(arg0);
        assert!(0x1::option::is_some<0x1::type_name::TypeName>(&v0) && *0x1::option::borrow<0x1::type_name::TypeName>(&v0) == 0x1::type_name::get_with_original_ids<T0>(), 1523);
    }

    fun begin_execute<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::QCurve<T0, T1>, arg2: u128, arg3: &0x2::clock::Clock) : (Proposal, u128, u128, u64) {
        check_creator<T0, T1>(arg0, arg1);
        let (v0, _, _, _) = 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::cto_state<T0, T1>(arg1);
        assert!(!v0, 1529);
        let v4 = close_vote<T0, T1>(arg0, arg3);
        assert!(0x1::option::is_some<Proposal>(&v4), 1520);
        let v5 = 0x1::option::destroy_some<Proposal>(v4);
        let (v6, v7) = take_checked_price<T0, T1>(arg0, arg2, 0x2::clock::timestamp_ms(arg3));
        let v8 = liquidity_share(arg0.liquidity, v5.share_bps);
        assert!(v8 > 0, 1522);
        arg0.liquidity = arg0.liquidity - v8;
        (v5, v8, v6, v7)
    }

    fun begin_release<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: u128, arg2: u64, arg3: u64, arg4: &0x2::clock::Clock) : (u64, u128, u128, u64) {
        let v0 = arg0.pending_split_liquidity;
        assert!(v0 > 0, 1540);
        let (v1, v2) = take_checked_price<T0, T1>(arg0, arg1, 0x2::clock::timestamp_ms(arg4));
        let v3 = release_liquidity(v0, arg2, arg3);
        assert!(v3 > 0, 1522);
        arg0.liquidity = arg0.liquidity - v3;
        arg0.pending_split_liquidity = v0 - v3;
        let v4 = LaunchShareReleased{
            vault_id      : 0x2::object::id<MultichainVault<T0, T1>>(arg0),
            liquidity     : v3,
            pending_after : arg0.pending_split_liquidity,
        };
        0x2::event::emit<LaunchShareReleased>(v4);
        ((((v3 as u256) * (10000 as u256) / (arg0.liquidity_at_graduation as u256)) as u64), v3, v1, v2)
    }

    public fun bridged_out<T0, T1>(arg0: &MultichainVault<T0, T1>) : (u64, u64) {
        (arg0.bridged_out, arg0.bridged_out_ms)
    }

    public fun cancel<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::QCurve<T0, T1>, arg2: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Config, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::assert_version(arg2);
        assert!(arg0.curve_id == 0x2::object::id<0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::QCurve<T0, T1>>(arg1), 1507);
        assert!(0x1::option::is_some<Proposal>(&arg0.proposal), 1515);
        let v0 = 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::creator<T0, T1>(arg1);
        assert!(0x2::tx_context::sender(arg4) == v0 || 0x1::option::borrow<Proposal>(&arg0.proposal).proposer != v0, 1501);
        end_proposal<T0, T1>(arg0, 1, arg3);
    }

    public fun cancel_pending_split<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::QCurve<T0, T1>, arg2: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Config, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::assert_version(arg2);
        assert!(arg0.curve_id == 0x2::object::id<0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::QCurve<T0, T1>>(arg1), 1507);
        assert!(0x2::tx_context::sender(arg4) == 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::creator<T0, T1>(arg1), 1501);
        let (v0, _, _, _) = 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::cto_state<T0, T1>(arg1);
        assert!(!v0, 1529);
        end_pending_split<T0, T1>(arg0, arg2, false, arg3);
    }

    public fun cancel_pending_split_admin<T0, T1>(arg0: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::AdminCap, arg1: &mut MultichainVault<T0, T1>, arg2: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Config, arg3: &0x2::clock::Clock) {
        0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::assert_version(arg2);
        end_pending_split<T0, T1>(arg1, arg2, true, arg3);
    }

    fun check_checkpoint_price<T0, T1>(arg0: &MultichainVault<T0, T1>, arg1: u128, arg2: u64) {
        assert!(arg0.checkpoint_ms > 0, 1532);
        assert!(arg2 >= arg0.checkpoint_ms + 600000, 1533);
        assert!(arg2 <= arg0.checkpoint_ms + 7200000, 1534);
        assert!(price_within(arg0.checkpoint_sqrt_price, arg1), 1535);
    }

    fun check_creator<T0, T1>(arg0: &MultichainVault<T0, T1>, arg1: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::QCurve<T0, T1>) {
        assert!(0x1::option::is_some<Proposal>(&arg0.proposal), 1515);
        assert!(0x1::option::borrow<Proposal>(&arg0.proposal).proposer == 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::creator<T0, T1>(arg1), 1530);
    }

    fun check_launch<T0>(arg0: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Config, arg1: u64, arg2: u32) {
        0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::assert_multichain_version(arg0);
        assert!(is_valid_share(arg1), 1500);
        assert!(0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::is_multichain_quote<T0>(arg0), 1526);
        assert!(0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::is_migration_destination(arg0, arg2), 1514);
    }

    fun check_migration_size<T0>(arg0: u64, arg1: &0x2::coin_registry::Currency<T0>) {
        let v0 = 0x2::coin_registry::total_supply<T0>(arg1);
        assert!(0x1::option::is_some<u64>(&v0), 1525);
        assert!(is_migration_size_ok(arg0, 0x1::option::destroy_some<u64>(v0)), 1537);
    }

    fun check_pool<T0, T1>(arg0: &MultichainVault<T0, T1>, arg1: 0x2::object::ID, arg2: bool) {
        assert!(arg0.pool_id == arg1 && arg0.token_first == arg2, 1507);
    }

    fun check_vault<T0, T1>(arg0: &MultichainVault<T0, T1>, arg1: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::QCurve<T0, T1>, arg2: 0x2::object::ID, arg3: bool) {
        assert!(arg0.curve_id == 0x2::object::id<0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::QCurve<T0, T1>>(arg1), 1507);
        check_pool<T0, T1>(arg0, arg2, arg3);
    }

    public fun checkpoint<T0, T1>(arg0: &MultichainVault<T0, T1>) : (u128, u64) {
        (arg0.checkpoint_sqrt_price, arg0.checkpoint_ms)
    }

    public fun checkpoint_max_age_ms() : u64 {
        7200000
    }

    public fun checkpoint_min_age_ms() : u64 {
        600000
    }

    public fun checkpoint_quote_first<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Config, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg3: u128, arg4: u128, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::assert_version(arg1);
        check_pool<T0, T1>(arg0, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>>(arg2), false);
        record_checkpoint<T0, T1>(arg0, arg1, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T1, T0>(arg2), arg3, arg4, arg5, arg6);
    }

    public fun checkpoint_token_first<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Config, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: u128, arg4: u128, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::assert_version(arg1);
        check_pool<T0, T1>(arg0, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg2), true);
        record_checkpoint<T0, T1>(arg0, arg1, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg2), arg3, arg4, arg5, arg6);
    }

    fun clear_dust<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: u128, arg2: u64, arg3: u64, arg4: &0x2::clock::Clock) {
        let v0 = arg0.pending_split_liquidity;
        assert!(v0 > 0, 1540);
        assert!(arg2 == 0 || arg3 == 0, 1543);
        let (_, _) = take_checked_price<T0, T1>(arg0, arg1, 0x2::clock::timestamp_ms(arg4));
        arg0.pending_split_liquidity = 0;
        arg0.split_skipped = true;
        let v3 = PendingSplitDustCleared{
            vault_id  : 0x2::object::id<MultichainVault<T0, T1>>(arg0),
            liquidity : v0,
        };
        0x2::event::emit<PendingSplitDustCleared>(v3);
    }

    public fun clear_dust_split_quote_first<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::QCurve<T0, T1>, arg2: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Config, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg4: &0x2::clock::Clock) {
        0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::assert_version(arg2);
        check_vault<T0, T1>(arg0, arg1, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>>(arg3), false);
        let (v0, v1) = pending_amounts<T0, T1, T1, T0>(arg0, arg3, false);
        clear_dust<T0, T1>(arg0, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T1, T0>(arg3), v1, v0, arg4);
    }

    public fun clear_dust_split_token_first<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::QCurve<T0, T1>, arg2: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Config, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg4: &0x2::clock::Clock) {
        0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::assert_version(arg2);
        check_vault<T0, T1>(arg0, arg1, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg3), true);
        let (v0, v1) = pending_amounts<T0, T1, T0, T1>(arg0, arg3, false);
        clear_dust<T0, T1>(arg0, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg3), v0, v1, arg4);
    }

    fun close_vote<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x2::clock::Clock) : 0x1::option::Option<Proposal> {
        assert!(0x1::option::is_some<Proposal>(&arg0.proposal), 1515);
        let v0 = 0x1::option::extract<Proposal>(&mut arg0.proposal);
        let v1 = 0x2::clock::timestamp_ms(arg1);
        assert!(v1 >= v0.end_ms, 1517);
        assert!(v1 < v0.end_ms + 604800000, 1527);
        let v2 = !is_vetoed(arg0.vetoed, v0.base);
        arg0.cooldown_until_ms = v1 + 604800000;
        let v3 = ProposalClosed{
            vault_id          : 0x2::object::id<MultichainVault<T0, T1>>(arg0),
            proposal_id       : v0.id,
            executed          : v2,
            vetoed            : arg0.vetoed,
            base              : v0.base,
            cooldown_until_ms : arg0.cooldown_until_ms,
        };
        0x2::event::emit<ProposalClosed>(v3);
        arg0.vetoed = 0;
        if (v2) {
            0x1::option::some<Proposal>(v0)
        } else {
            0x1::option::none<Proposal>()
        }
    }

    public fun complete_return_quote_first<T0, T1, T2: drop>(arg0: &mut MultichainVault<T0, T1>, arg1: T2, arg2: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Config, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg4: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg5: u64, arg6: u128, arg7: &0x2::clock::Clock) {
        0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::assert_version(arg2);
        assert_return_auth<T2>(arg2);
        assert!(0x1::option::is_none<Proposal>(&arg0.proposal), 1511);
        check_pool<T0, T1>(arg0, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>>(arg4), false);
        let v0 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T1, T0>(arg4);
        assert!(price_within(arg6, v0), 1545);
        let (v1, v2) = take_hold<T0, T1>(arg0, arg5);
        let v3 = v2;
        let v4 = v1;
        let v5 = fit_in_pool<T0, T1, T1, T0>(arg0, arg4, 0x2::balance::value<T1>(&v3), 0x2::balance::value<T0>(&v4));
        let (v6, v7) = if (v5 > 0) {
            let v8 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::add_liquidity<T1, T0>(arg3, arg4, 0x1::option::borrow_mut<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg0.position), v5, arg7);
            let (v9, v10) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::add_liquidity_pay_amount<T1, T0>(&v8);
            assert!(v9 <= 0x2::balance::value<T1>(&v3) && v10 <= 0x2::balance::value<T0>(&v4), 1547);
            0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_add_liquidity<T1, T0>(arg3, arg4, 0x2::balance::split<T1>(&mut v3, v9), 0x2::balance::split<T0>(&mut v4, v10), v8);
            (v10, v9)
        } else {
            (0, 0)
        };
        finish_return<T0, T1>(arg0, arg5, arg6, v0, v5, v6, v7, v4, v3);
    }

    public fun complete_return_token_first<T0, T1, T2: drop>(arg0: &mut MultichainVault<T0, T1>, arg1: T2, arg2: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Config, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg4: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg5: u64, arg6: u128, arg7: &0x2::clock::Clock) {
        0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::assert_version(arg2);
        assert_return_auth<T2>(arg2);
        assert!(0x1::option::is_none<Proposal>(&arg0.proposal), 1511);
        check_pool<T0, T1>(arg0, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg4), true);
        let v0 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg4);
        assert!(price_within(arg6, v0), 1545);
        let (v1, v2) = take_hold<T0, T1>(arg0, arg5);
        let v3 = v2;
        let v4 = v1;
        let v5 = fit_in_pool<T0, T1, T0, T1>(arg0, arg4, 0x2::balance::value<T0>(&v4), 0x2::balance::value<T1>(&v3));
        let (v6, v7) = if (v5 > 0) {
            let v8 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::add_liquidity<T0, T1>(arg3, arg4, 0x1::option::borrow_mut<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg0.position), v5, arg7);
            let (v9, v10) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::add_liquidity_pay_amount<T0, T1>(&v8);
            assert!(v9 <= 0x2::balance::value<T0>(&v4) && v10 <= 0x2::balance::value<T1>(&v3), 1547);
            0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_add_liquidity<T0, T1>(arg3, arg4, 0x2::balance::split<T0>(&mut v4, v9), 0x2::balance::split<T1>(&mut v3, v10), v8);
            (v9, v10)
        } else {
            (0, 0)
        };
        finish_return<T0, T1>(arg0, arg5, arg6, v0, v5, v6, v7, v4, v3);
    }

    public fun cooldown_ms() : u64 {
        604800000
    }

    public fun cooldown_until_ms<T0, T1>(arg0: &MultichainVault<T0, T1>) : u64 {
        arg0.cooldown_until_ms
    }

    entry fun create_multichain<T0, T1>(arg0: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Config, arg1: &mut 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Treasury, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::factory::Pools, arg4: 0x2::coin::TreasuryCap<T0>, arg5: 0x2::coin_registry::MetadataCap<T0>, arg6: &0x2::coin_registry::Currency<T0>, arg7: 0x2::coin::Coin<T1>, arg8: u64, arg9: u64, arg10: u64, arg11: vector<u8>, arg12: u64, arg13: u64, arg14: u64, arg15: u64, arg16: 0x1::string::String, arg17: 0x1::string::String, arg18: 0x1::string::String, arg19: u64, arg20: u64, arg21: u32, arg22: &0x2::random::Random, arg23: &0x2::clock::Clock, arg24: &mut 0x2::tx_context::TxContext) {
        check_launch<T1>(arg0, arg20, arg21);
        0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::launch_multichain<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13, arg14, arg15, arg16, arg17, arg18, arg19, arg20, arg21, arg22, arg23, arg24);
    }

    fun current_supply<T0>(arg0: &0x2::coin_registry::Currency<T0>) : u64 {
        let v0 = 0x2::coin_registry::total_supply<T0>(arg0);
        assert!(0x1::option::is_some<u64>(&v0), 1525);
        0x1::option::destroy_some<u64>(v0)
    }

    public fun curve_id<T0, T1>(arg0: &MultichainVault<T0, T1>) : 0x2::object::ID {
        arg0.curve_id
    }

    public fun deposit_reserve<T0, T1, T2: drop>(arg0: &mut MultichainVault<T0, T1>, arg1: T2, arg2: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Config, arg3: 0x2::balance::Balance<T0>, arg4: 0x2::balance::Balance<T1>) {
        0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::assert_version(arg2);
        assert_return_auth<T2>(arg2);
        let v0 = 0x2::balance::value<T0>(&arg3);
        let v1 = 0x2::balance::value<T1>(&arg4);
        note_arrival<T0, T1>(arg0, v0, v1);
        let v2 = reserve_mut<T0, T1>(arg0);
        0x2::balance::join<T0>(&mut v2.token, arg3);
        0x2::balance::join<T1>(&mut v2.quote, arg4);
        let v3 = ReserveDeposited{
            vault_id : 0x2::object::id<MultichainVault<T0, T1>>(arg0),
            tokens   : v0,
            quote    : v1,
        };
        0x2::event::emit<ReserveDeposited>(v3);
    }

    public fun deposit_return<T0, T1, T2: drop>(arg0: &mut MultichainVault<T0, T1>, arg1: T2, arg2: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Config, arg3: u64, arg4: 0x2::balance::Balance<T0>, arg5: 0x2::balance::Balance<T1>) {
        0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::assert_version(arg2);
        assert_return_auth<T2>(arg2);
        let v0 = 0x2::balance::value<T0>(&arg4);
        let v1 = 0x2::balance::value<T1>(&arg5);
        let v2 = ReturnKey{rid: arg3};
        if (!0x2::dynamic_field::exists_<ReturnKey>(&arg0.id, v2)) {
            let v3 = ReturnHold<T0, T1>{
                token : 0x2::balance::zero<T0>(),
                quote : 0x2::balance::zero<T1>(),
            };
            0x2::dynamic_field::add<ReturnKey, ReturnHold<T0, T1>>(&mut arg0.id, v2, v3);
        };
        let v4 = 0x2::dynamic_field::borrow_mut<ReturnKey, ReturnHold<T0, T1>>(&mut arg0.id, v2);
        0x2::balance::join<T0>(&mut v4.token, arg4);
        0x2::balance::join<T1>(&mut v4.quote, arg5);
        note_arrival<T0, T1>(arg0, v0, v1);
        let v5 = stats_mut<T0, T1>(arg0);
        v5.pending_tokens = v5.pending_tokens + v0;
        let v6 = ReturnLegArrived{
            vault_id : 0x2::object::id<MultichainVault<T0, T1>>(arg0),
            rid      : arg3,
            tokens   : v0,
            quote    : v1,
        };
        0x2::event::emit<ReturnLegArrived>(v6);
    }

    public fun destination_off_cancel_ms() : u64 {
        604800000
    }

    public fun dst_eid<T0, T1>(arg0: &MultichainVault<T0, T1>) : u32 {
        arg0.dst_eid
    }

    fun end_pending_split<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Config, arg2: bool, arg3: &0x2::clock::Clock) {
        let v0 = arg0.pending_split_liquidity;
        assert!(v0 > 0, 1540);
        let v1 = 0x2::clock::timestamp_ms(arg3);
        let v2 = 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::migration_destination_disabled_since(arg1, arg0.dst_eid);
        assert!(v1 >= arg0.graduated_ms + 2592000000 || 0x1::option::is_some<u64>(&v2) && v1 >= *0x1::option::borrow<u64>(&v2) + 604800000, 1542);
        arg0.pending_split_liquidity = 0;
        arg0.split_skipped = true;
        let v3 = PendingSplitCancelled{
            vault_id  : 0x2::object::id<MultichainVault<T0, T1>>(arg0),
            liquidity : v0,
            by_admin  : arg2,
        };
        0x2::event::emit<PendingSplitCancelled>(v3);
    }

    fun end_proposal<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: u8, arg2: &0x2::clock::Clock) {
        let v0 = 0x1::option::extract<Proposal>(&mut arg0.proposal);
        arg0.cooldown_until_ms = 0x2::clock::timestamp_ms(arg2) + 604800000;
        let v1 = ProposalEnded{
            vault_id          : 0x2::object::id<MultichainVault<T0, T1>>(arg0),
            proposal_id       : v0.id,
            reason            : arg1,
            vetoed            : arg0.vetoed,
            cooldown_until_ms : arg0.cooldown_until_ms,
        };
        0x2::event::emit<ProposalEnded>(v1);
        arg0.vetoed = 0;
    }

    public fun execute_grace_ms() : u64 {
        604800000
    }

    public fun execute_quote_first<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &mut 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::QCurve<T0, T1>, arg2: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Config, arg3: &mut 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Treasury, arg4: &0x2::coin_registry::Currency<T0>, arg5: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg6: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : Migration<T0, T1> {
        0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::assert_version(arg2);
        check_vault<T0, T1>(arg0, arg1, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>>(arg6), false);
        let (v0, v1, v2, v3) = begin_execute<T0, T1>(arg0, arg1, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T1, T0>(arg6), arg7);
        let v4 = v0;
        let (v5, v6) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::collect_fee<T1, T0>(arg5, arg6, 0x1::option::borrow<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position), true);
        split_fees<T0, T1>(arg0, arg1, arg3, v6, v5, arg8);
        let (v7, v8) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::remove_liquidity<T1, T0>(arg5, arg6, 0x1::option::borrow_mut<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg0.position), v1, arg7);
        let v9 = v8;
        check_migration_size<T0>(0x2::balance::value<T0>(&v9), arg4);
        new_migration<T0, T1>(arg0, 1, v4.share_bps, v4.dst_eid, v1, v2, v3, v9, v7)
    }

    public fun execute_token_first<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &mut 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::QCurve<T0, T1>, arg2: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Config, arg3: &mut 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Treasury, arg4: &0x2::coin_registry::Currency<T0>, arg5: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg6: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : Migration<T0, T1> {
        0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::assert_version(arg2);
        check_vault<T0, T1>(arg0, arg1, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg6), true);
        let (v0, v1, v2, v3) = begin_execute<T0, T1>(arg0, arg1, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg6), arg7);
        let v4 = v0;
        let (v5, v6) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::collect_fee<T0, T1>(arg5, arg6, 0x1::option::borrow<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position), true);
        split_fees<T0, T1>(arg0, arg1, arg3, v5, v6, arg8);
        let (v7, v8) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::remove_liquidity<T0, T1>(arg5, arg6, 0x1::option::borrow_mut<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg0.position), v1, arg7);
        let v9 = v7;
        check_migration_size<T0>(0x2::balance::value<T0>(&v9), arg4);
        new_migration<T0, T1>(arg0, 1, v4.share_bps, v4.dst_eid, v1, v2, v3, v9, v8)
    }

    public fun expire<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Config, arg2: &0x2::clock::Clock) {
        0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::assert_version(arg1);
        assert!(0x1::option::is_some<Proposal>(&arg0.proposal), 1515);
        assert!(0x2::clock::timestamp_ms(arg2) >= 0x1::option::borrow<Proposal>(&arg0.proposal).end_ms + 604800000, 1528);
        end_proposal<T0, T1>(arg0, 0, arg2);
    }

    fun finish<T0, T1>(arg0: &mut 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::QCurve<T0, T1>, arg1: &mut 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Treasury, arg2: &mut 0x2::coin_registry::Currency<T0>, arg3: 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position, arg4: bool, arg5: 0x2::coin::Coin<T0>, arg6: 0x2::coin::Coin<T1>, arg7: u64, arg8: u64, arg9: u64, arg10: u64, arg11: u64, arg12: u64, arg13: u64, arg14: u128, arg15: &0x2::clock::Clock, arg16: &mut 0x2::tx_context::TxContext) : MultichainVault<T0, T1> {
        let v0 = 0x2::coin::value<T0>(&arg5);
        0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::burn_balance<T0, T1>(arg0, 0x2::coin::into_balance<T0>(arg5));
        let v1 = 0x2::coin::value<T1>(&arg6);
        0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::deposit_quote_season<T1>(arg1, 0x2::coin::into_balance<T1>(arg6));
        0x2::coin_registry::make_supply_burn_only<T0>(arg2, 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::take_treasury_cap<T0, T1>(arg0));
        let v2 = 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::take_metadata_cap<T0, T1>(arg0);
        if (0x1::option::is_some<0x2::coin_registry::MetadataCap<T0>>(&v2)) {
            0x2::coin_registry::delete_metadata_cap<T0>(arg2, 0x1::option::destroy_some<0x2::coin_registry::MetadataCap<T0>>(v2));
        } else {
            0x1::option::destroy_none<0x2::coin_registry::MetadataCap<T0>>(v2);
        };
        let v3 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::pool_id(&arg3);
        let v4 = 0x2::object::id<0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::QCurve<T0, T1>>(arg0);
        let v5 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::liquidity(&arg3);
        let v6 = arg9 - v0;
        let v7 = 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::multichain_share_bps<T0, T1>(arg0);
        let v8 = *0x1::option::borrow<u64>(&v7);
        let v9 = 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::multichain_dst_eid<T0, T1>(arg0);
        assert!(0x1::option::is_some<u32>(&v9), 1550);
        let v10 = 0x1::option::destroy_some<u32>(v9);
        let v11 = new_vault<T0, T1>(v4, v3, arg4, 0x1::option::some<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(arg3), v8, v10, arg7, v5, v6, arg14, 0x2::clock::timestamp_ms(arg15), arg16);
        0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::mark_graduated<T0, T1>(arg0);
        let v12 = MultichainGraduated{
            curve_id          : v4,
            pool_id           : v3,
            vault_id          : 0x2::object::id<MultichainVault<T0, T1>>(&v11),
            quote             : 0x1::type_name::into_string(0x1::type_name::get<T1>()),
            token_first       : arg4,
            remote_share_bps  : v8,
            dst_eid           : v10,
            raised            : arg10,
            pool_quote        : arg8 - v1,
            pool_tokens       : v6,
            pending_split_bps : arg7,
            creator_fee       : arg11,
            platform_fee      : arg12,
            caller_reward     : arg13,
            sqrt_price        : arg14,
            liquidity         : v5,
            burned_tokens     : v0,
            season_dust       : v1,
        };
        0x2::event::emit<MultichainGraduated>(v12);
        v11
    }

    fun finish_add_reserve<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: u128, arg2: u64, arg3: u64, arg4: 0x2::balance::Balance<T0>, arg5: 0x2::balance::Balance<T1>) {
        arg0.liquidity = arg0.liquidity + arg1;
        let v0 = reserve_mut<T0, T1>(arg0);
        0x2::balance::join<T0>(&mut v0.token, arg4);
        0x2::balance::join<T1>(&mut v0.quote, arg5);
        note_readded<T0, T1>(arg0, arg1, arg2, arg3);
        let v1 = ReserveAdded{
            vault_id             : 0x2::object::id<MultichainVault<T0, T1>>(arg0),
            liquidity            : arg1,
            tokens               : arg2,
            quote                : arg3,
            reserve_tokens_after : 0x2::balance::value<T0>(&v0.token),
            reserve_quote_after  : 0x2::balance::value<T1>(&v0.quote),
        };
        0x2::event::emit<ReserveAdded>(v1);
    }

    fun finish_return<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: u64, arg2: u128, arg3: u128, arg4: u128, arg5: u64, arg6: u64, arg7: 0x2::balance::Balance<T0>, arg8: 0x2::balance::Balance<T1>) {
        arg0.liquidity = arg0.liquidity + arg4;
        let v0 = reserve_mut<T0, T1>(arg0);
        0x2::balance::join<T0>(&mut v0.token, arg7);
        0x2::balance::join<T1>(&mut v0.quote, arg8);
        note_readded<T0, T1>(arg0, arg4, arg5, arg6);
        let v1 = stats_mut<T0, T1>(arg0);
        v1.completed = v1.completed + 1;
        let v2 = ReturnCompleted{
            vault_id          : 0x2::object::id<MultichainVault<T0, T1>>(arg0),
            rid               : arg1,
            ref_sqrt_price    : arg2,
            spot_sqrt_price   : arg3,
            liquidity         : arg4,
            tokens_added      : arg5,
            quote_added       : arg6,
            tokens_to_reserve : 0x2::balance::value<T0>(&arg7),
            quote_to_reserve  : 0x2::balance::value<T1>(&arg8),
        };
        0x2::event::emit<ReturnCompleted>(v2);
    }

    fun fit_in_pool<T0, T1, T2, T3>(arg0: &MultichainVault<T0, T1>, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, T3>, arg2: u64, arg3: u64) : u128 {
        let (v0, v1) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::tick_range(0x1::option::borrow<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position));
        let v2 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_tick_index<T2, T3>(arg1);
        let v3 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T2, T3>(arg1);
        let v4 = if (arg2 == 0 || arg3 == 0) {
            0
        } else {
            let (v5, _, v7) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::clmm_math::get_liquidity_by_amount(v0, v1, v2, v3, arg2, true);
            if (v7 <= arg3) {
                v5
            } else {
                let (v8, _, _) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::clmm_math::get_liquidity_by_amount(v0, v1, v2, v3, arg3, false);
                v8
            }
        };
        let v11 = v4;
        let v12 = 0;
        let v13 = false;
        while (v11 > 0 && v12 <= 8) {
            let (v14, v15) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::clmm_math::get_amount_by_liquidity(v0, v1, v2, v3, v11, true);
            if (v14 <= arg2 && v15 <= arg3) {
                v13 = true;
                break
            };
            let v16 = 0x1::u128::min(v11 / (10000 as u128) + 1, v11);
            v11 = v11 - v16;
            v12 = v12 + 1;
        };
        if (v13) {
            v11
        } else {
            0
        }
    }

    fun graduate_qf<T0, T1>(arg0: &mut 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::QCurve<T0, T1>, arg1: &mut 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Treasury, arg2: &mut 0x2::coin_registry::Currency<T0>, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg4: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::factory::Pools, arg5: u8, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) : MultichainVault<T0, T1> {
        let (v0, v1, v2, v3, v4, v5) = settle<T0, T1>(arg0, arg1, arg5, arg7);
        let v6 = v1;
        let v7 = v0;
        let v8 = 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::math::sqrt_price_x64(0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::math::mul_div(0x2::balance::value<T1>(&v7), 10000 - 1, 10000), 0x2::balance::value<T0>(&v6));
        let v9 = if (arg5 == 1) {
            let v10 = 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::multichain_share_bps<T0, T1>(arg0);
            *0x1::option::borrow<u64>(&v10)
        } else {
            0
        };
        let v11 = 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::curve::cetus_tick_spacing();
        let (v12, v13) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool_creator::full_range_tick_range(v11);
        let (v14, v15, v16) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool_creator::create_pool_v3_with_creation_cap<T1, T0>(arg3, arg4, 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::pool_creation_cap<T0, T1>(arg0), v11, v8, 0x1::string::utf8(b""), v12, v13, 0x2::coin::from_balance<T1>(v7, arg7), 0x2::coin::from_balance<T0>(v6, arg7), false, arg6, arg7);
        finish<T0, T1>(arg0, arg1, arg2, v14, false, v16, v15, v9, 0x2::balance::value<T1>(&v7), 0x2::balance::value<T0>(&v6), v2, v3, v4, v5, v8, arg6, arg7)
    }

    public fun graduate_quote_first<T0, T1>(arg0: &mut 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::QCurve<T0, T1>, arg1: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Config, arg2: &mut 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Treasury, arg3: &mut 0x2::coin_registry::Currency<T0>, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg5: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::factory::Pools, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::assert_version(arg1);
        assert!(!0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qgraduation::token_first<T0, T1>(), 1506);
        0x2::transfer::share_object<MultichainVault<T0, T1>>(graduate_qf<T0, T1>(arg0, arg2, arg3, arg4, arg5, 0, arg6, arg7));
    }

    public fun graduate_split_quote_first<T0, T1>(arg0: &mut 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::QCurve<T0, T1>, arg1: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Config, arg2: &mut 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Treasury, arg3: &mut 0x2::coin_registry::Currency<T0>, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg5: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::factory::Pools, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::assert_version(arg1);
        assert!(!0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qgraduation::token_first<T0, T1>(), 1506);
        0x2::transfer::share_object<MultichainVault<T0, T1>>(graduate_qf<T0, T1>(arg0, arg2, arg3, arg4, arg5, 1, arg6, arg7));
    }

    public fun graduate_split_token_first<T0, T1>(arg0: &mut 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::QCurve<T0, T1>, arg1: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Config, arg2: &mut 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Treasury, arg3: &mut 0x2::coin_registry::Currency<T0>, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg5: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::factory::Pools, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::assert_version(arg1);
        assert!(0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qgraduation::token_first<T0, T1>(), 1506);
        0x2::transfer::share_object<MultichainVault<T0, T1>>(graduate_tf<T0, T1>(arg0, arg2, arg3, arg4, arg5, 1, arg6, arg7));
    }

    fun graduate_tf<T0, T1>(arg0: &mut 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::QCurve<T0, T1>, arg1: &mut 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Treasury, arg2: &mut 0x2::coin_registry::Currency<T0>, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg4: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::factory::Pools, arg5: u8, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) : MultichainVault<T0, T1> {
        let (v0, v1, v2, v3, v4, v5) = settle<T0, T1>(arg0, arg1, arg5, arg7);
        let v6 = v1;
        let v7 = v0;
        let v8 = 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::math::sqrt_price_x64(0x2::balance::value<T0>(&v6), 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::math::mul_div(0x2::balance::value<T1>(&v7), 10000 - 1, 10000));
        let v9 = if (arg5 == 1) {
            let v10 = 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::multichain_share_bps<T0, T1>(arg0);
            *0x1::option::borrow<u64>(&v10)
        } else {
            0
        };
        let v11 = 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::curve::cetus_tick_spacing();
        let (v12, v13) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool_creator::full_range_tick_range(v11);
        let (v14, v15, v16) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool_creator::create_pool_v3_with_creation_cap<T0, T1>(arg3, arg4, 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::pool_creation_cap<T0, T1>(arg0), v11, v8, 0x1::string::utf8(b""), v12, v13, 0x2::coin::from_balance<T0>(v6, arg7), 0x2::coin::from_balance<T1>(v7, arg7), true, arg6, arg7);
        finish<T0, T1>(arg0, arg1, arg2, v14, true, v15, v16, v9, 0x2::balance::value<T1>(&v7), 0x2::balance::value<T0>(&v6), v2, v3, v4, v5, v8, arg6, arg7)
    }

    public fun graduate_token_first<T0, T1>(arg0: &mut 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::QCurve<T0, T1>, arg1: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Config, arg2: &mut 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Treasury, arg3: &mut 0x2::coin_registry::Currency<T0>, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg5: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::factory::Pools, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::assert_version(arg1);
        assert!(0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qgraduation::token_first<T0, T1>(), 1506);
        0x2::transfer::share_object<MultichainVault<T0, T1>>(graduate_tf<T0, T1>(arg0, arg2, arg3, arg4, arg5, 0, arg6, arg7));
    }

    public fun graduated_ms<T0, T1>(arg0: &MultichainVault<T0, T1>) : u64 {
        arg0.graduated_ms
    }

    public fun graduation_sqrt_price<T0, T1>(arg0: &MultichainVault<T0, T1>) : u128 {
        arg0.graduation_sqrt_price
    }

    public fun harvest_quote_first<T0, T1>(arg0: &MultichainVault<T0, T1>, arg1: &mut 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::QCurve<T0, T1>, arg2: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Config, arg3: &mut 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Treasury, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg5: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg6: &mut 0x2::tx_context::TxContext) {
        0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::assert_version(arg2);
        check_vault<T0, T1>(arg0, arg1, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>>(arg5), false);
        let (v0, v1) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::collect_fee<T1, T0>(arg4, arg5, 0x1::option::borrow<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position), true);
        split_fees<T0, T1>(arg0, arg1, arg3, v1, v0, arg6);
    }

    public fun harvest_token_first<T0, T1>(arg0: &MultichainVault<T0, T1>, arg1: &mut 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::QCurve<T0, T1>, arg2: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Config, arg3: &mut 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Treasury, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg5: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg6: &mut 0x2::tx_context::TxContext) {
        0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::assert_version(arg2);
        check_vault<T0, T1>(arg0, arg1, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg5), true);
        let (v0, v1) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::collect_fee<T0, T1>(arg4, arg5, 0x1::option::borrow<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position), true);
        split_fees<T0, T1>(arg0, arg1, arg3, v0, v1, arg6);
    }

    public fun has_pending_split<T0, T1>(arg0: &MultichainVault<T0, T1>) : bool {
        arg0.pending_split_liquidity > 0
    }

    public fun held_tokens<T0, T1>(arg0: &MultichainVault<T0, T1>) : u64 {
        let (v0, _) = reserve<T0, T1>(arg0);
        let v2 = ReturnStatsKey{dummy_field: false};
        let v3 = if (0x2::dynamic_field::exists_<ReturnStatsKey>(&arg0.id, v2)) {
            let v4 = ReturnStatsKey{dummy_field: false};
            0x2::dynamic_field::borrow<ReturnStatsKey, ReturnStats>(&arg0.id, v4).pending_tokens
        } else {
            0
        };
        v0 + v3
    }

    public fun info_dst_eid(arg0: &MigrationInfo) : u32 {
        arg0.dst_eid
    }

    public fun info_migration_id(arg0: &MigrationInfo) : u64 {
        arg0.migration_id
    }

    public fun info_ref_ms(arg0: &MigrationInfo) : u64 {
        arg0.ref_ms
    }

    public fun info_ref_sqrt_price(arg0: &MigrationInfo) : u128 {
        arg0.ref_sqrt_price
    }

    public fun info_token_first(arg0: &MigrationInfo) : bool {
        arg0.token_first
    }

    public fun info_vault_id(arg0: &MigrationInfo) : 0x2::object::ID {
        arg0.vault_id
    }

    public fun is_migration_size_ok(arg0: u64, arg1: u64) : bool {
        (arg0 as u128) * (10000 as u128) <= (arg1 as u128) * (2000 as u128)
    }

    public fun is_token_first<T0, T1>(arg0: &MultichainVault<T0, T1>) : bool {
        arg0.token_first
    }

    public fun is_valid_migration_share(arg0: u64) : bool {
        if (arg0 >= 1000) {
            if (arg0 <= 10000) {
                arg0 % 500 == 0
            } else {
                false
            }
        } else {
            false
        }
    }

    public fun is_valid_share(arg0: u64) : bool {
        if (arg0 == 0) {
            true
        } else if (arg0 == 5000) {
            true
        } else {
            arg0 == 7500
        }
    }

    public fun is_vetoed(arg0: u64, arg1: u64) : bool {
        (arg0 as u128) * (10000 as u128) >= (arg1 as u128) * (2500 as u128)
    }

    public fun liquidity_at_graduation<T0, T1>(arg0: &MultichainVault<T0, T1>) : u128 {
        arg0.liquidity_at_graduation
    }

    public fun liquidity_share(arg0: u128, arg1: u64) : u128 {
        (((arg0 as u256) * (arg1 as u256) / (10000 as u256)) as u128)
    }

    public fun max_migration_supply_bps() : u64 {
        2000
    }

    public fun max_release_supply_bps() : u64 {
        2000
    }

    public fun max_release_tokens(arg0: u64) : u64 {
        0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::math::mul_div(0x1::u64::min(0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::curve::total_supply(), arg0), 2000, 10000)
    }

    public fun migrated_tokens<T0, T1>(arg0: &MultichainVault<T0, T1>) : u64 {
        arg0.migrated_tokens
    }

    public fun migration_amounts<T0, T1>(arg0: &Migration<T0, T1>) : (u64, u64) {
        (0x2::balance::value<T0>(&arg0.token), 0x2::balance::value<T1>(&arg0.quote))
    }

    public fun migration_info<T0, T1>(arg0: &Migration<T0, T1>) : MigrationInfo {
        arg0.info
    }

    public fun migrations<T0, T1>(arg0: &MultichainVault<T0, T1>) : u64 {
        arg0.migrations
    }

    fun new_migration<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: u8, arg2: u64, arg3: u32, arg4: u128, arg5: u128, arg6: u64, arg7: 0x2::balance::Balance<T0>, arg8: 0x2::balance::Balance<T1>) : Migration<T0, T1> {
        arg0.migrations = arg0.migrations + 1;
        arg0.migrated_tokens = arg0.migrated_tokens + 0x2::balance::value<T0>(&arg7);
        let v0 = 0x2::object::id<MultichainVault<T0, T1>>(arg0);
        let v1 = MigrationCreated{
            vault_id        : v0,
            curve_id        : arg0.curve_id,
            migration_id    : arg0.migrations,
            kind            : arg1,
            share_bps       : arg2,
            dst_eid         : arg3,
            liquidity       : arg4,
            sqrt_price      : arg5,
            token_amount    : 0x2::balance::value<T0>(&arg7),
            quote_amount    : 0x2::balance::value<T1>(&arg8),
            migrated_tokens : arg0.migrated_tokens,
        };
        0x2::event::emit<MigrationCreated>(v1);
        let v2 = MigrationInfo{
            vault_id       : v0,
            migration_id   : arg0.migrations,
            dst_eid        : arg3,
            ref_sqrt_price : arg5,
            ref_ms         : arg6,
            token_first    : arg0.token_first,
        };
        Migration<T0, T1>{
            info  : v2,
            token : arg7,
            quote : arg8,
        }
    }

    fun new_vault<T0, T1>(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: bool, arg3: 0x1::option::Option<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>, arg4: u64, arg5: u32, arg6: u64, arg7: u128, arg8: u64, arg9: u128, arg10: u64, arg11: &mut 0x2::tx_context::TxContext) : MultichainVault<T0, T1> {
        MultichainVault<T0, T1>{
            id                      : 0x2::object::new(arg11),
            curve_id                : arg0,
            pool_id                 : arg1,
            token_first             : arg2,
            position                : arg3,
            remote_share_bps        : arg4,
            dst_eid                 : arg5,
            pending_split_liquidity : liquidity_share(arg7, arg6),
            graduated_ms            : arg10,
            split_skipped           : false,
            liquidity_at_graduation : arg7,
            liquidity               : arg7,
            tokens_at_graduation    : arg8,
            migrated_tokens         : 0,
            graduation_sqrt_price   : arg9,
            checkpoint_sqrt_price   : 0,
            checkpoint_ms           : 0,
            proposal                : 0x1::option::none<Proposal>(),
            vetoed                  : 0,
            veto_balance            : 0x2::balance::zero<T0>(),
            vetoes                  : 0x2::table::new<address, VetoEntry>(arg11),
            bridged_out             : 0,
            bridged_out_ms          : 0,
            proposals               : 0,
            migrations              : 0,
            cooldown_until_ms       : 0,
        }
    }

    fun note_arrival<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: u64, arg2: u64) {
        arg0.migrated_tokens = arg0.migrated_tokens - 0x1::u64::min(arg1, arg0.migrated_tokens);
        let v0 = stats_mut<T0, T1>(arg0);
        v0.returned_tokens = v0.returned_tokens + arg1;
        v0.returned_quote = v0.returned_quote + arg2;
    }

    fun note_readded<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: u128, arg2: u64, arg3: u64) {
        let v0 = stats_mut<T0, T1>(arg0);
        v0.readded_liquidity = v0.readded_liquidity + arg1;
        v0.readded_tokens = v0.readded_tokens + arg2;
        v0.readded_quote = v0.readded_quote + arg3;
    }

    fun pending_amounts<T0, T1, T2, T3>(arg0: &MultichainVault<T0, T1>, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, T3>, arg2: bool) : (u64, u64) {
        let (v0, v1) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::tick_range(0x1::option::borrow<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position));
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::clmm_math::get_amount_by_liquidity(v0, v1, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_tick_index<T2, T3>(arg1), 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T2, T3>(arg1), arg0.pending_split_liquidity, arg2)
    }

    public fun pending_return<T0, T1>(arg0: &MultichainVault<T0, T1>, arg1: u64) : 0x1::option::Option<vector<u64>> {
        let v0 = ReturnKey{rid: arg1};
        if (!0x2::dynamic_field::exists_<ReturnKey>(&arg0.id, v0)) {
            return 0x1::option::none<vector<u64>>()
        };
        let v1 = ReturnKey{rid: arg1};
        let v2 = 0x2::dynamic_field::borrow<ReturnKey, ReturnHold<T0, T1>>(&arg0.id, v1);
        let v3 = 0x1::vector::empty<u64>();
        let v4 = &mut v3;
        0x1::vector::push_back<u64>(v4, 0x2::balance::value<T0>(&v2.token));
        0x1::vector::push_back<u64>(v4, 0x2::balance::value<T1>(&v2.quote));
        0x1::option::some<vector<u64>>(v3)
    }

    public fun pending_split_cancel_ms() : u64 {
        2592000000
    }

    public fun pending_split_liquidity<T0, T1>(arg0: &MultichainVault<T0, T1>) : u128 {
        arg0.pending_split_liquidity
    }

    public fun position_id<T0, T1>(arg0: &MultichainVault<T0, T1>) : 0x1::option::Option<0x2::object::ID> {
        if (0x1::option::is_some<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position)) {
            0x1::option::some<0x2::object::ID>(0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(0x1::option::borrow<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position)))
        } else {
            0x1::option::none<0x2::object::ID>()
        }
    }

    public fun price_tolerance_bps() : u64 {
        300
    }

    public fun price_within(arg0: u128, arg1: u128) : bool {
        let v0 = (arg0 as u256) * (arg0 as u256);
        let v1 = (arg1 as u256) * (arg1 as u256);
        v1 * (10000 as u256) <= v0 * ((10000 + 300) as u256) && v1 * (10000 as u256) >= v0 * ((10000 - 300) as u256)
    }

    public fun proposal_base(arg0: &Proposal) : u64 {
        arg0.base
    }

    public fun proposal_dst_eid(arg0: &Proposal) : u32 {
        arg0.dst_eid
    }

    public fun proposal_end_ms(arg0: &Proposal) : u64 {
        arg0.end_ms
    }

    public fun proposal_id(arg0: &Proposal) : u64 {
        arg0.id
    }

    public fun proposal_proposer(arg0: &Proposal) : address {
        arg0.proposer
    }

    public fun proposal_share_bps(arg0: &Proposal) : u64 {
        arg0.share_bps
    }

    public fun proposals<T0, T1>(arg0: &MultichainVault<T0, T1>) : u64 {
        arg0.proposals
    }

    public fun propose<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::QCurve<T0, T1>, arg2: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Config, arg3: &0x2::coin_registry::Currency<T0>, arg4: u64, arg5: u32, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::assert_version(arg2);
        assert!(arg0.curve_id == 0x2::object::id<0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::QCurve<T0, T1>>(arg1), 1507);
        assert!(0x2::tx_context::sender(arg7) == 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::creator<T0, T1>(arg1), 1501);
        let (v0, _, _, _) = 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::cto_state<T0, T1>(arg1);
        assert!(!v0, 1529);
        assert!(0x1::option::is_none<Proposal>(&arg0.proposal), 1511);
        assert!(arg0.pending_split_liquidity == 0, 1541);
        let v4 = 0x2::clock::timestamp_ms(arg6);
        assert!(v4 >= arg0.cooldown_until_ms, 1512);
        assert!(is_valid_migration_share(arg4), 1513);
        assert!(arg5 == arg0.dst_eid && 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::is_migration_destination(arg2, arg5), 1514);
        assert!(arg0.liquidity > 0, 1522);
        let v5 = 0x2::coin_registry::total_supply<T0>(arg3);
        assert!(0x1::option::is_some<u64>(&v5), 1525);
        let v6 = 0x1::option::destroy_some<u64>(v5);
        let v7 = tokens_in_position<T0, T1>(arg0);
        assert!(is_migration_size_ok(0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::math::mul_div(v7, arg4, 10000), v6), 1537);
        let v8 = held_tokens<T0, T1>(arg0);
        let v9 = veto_base(v6, v7 + v8, arg0.bridged_out);
        arg0.proposals = arg0.proposals + 1;
        let v10 = Proposal{
            id        : arg0.proposals,
            proposer  : 0x2::tx_context::sender(arg7),
            share_bps : arg4,
            dst_eid   : arg5,
            start_ms  : v4,
            end_ms    : v4 + 259200000,
            base      : v9,
        };
        arg0.proposal = 0x1::option::some<Proposal>(v10);
        arg0.vetoed = 0;
        let v11 = MigrationProposed{
            vault_id     : 0x2::object::id<MultichainVault<T0, T1>>(arg0),
            proposal_id  : v10.id,
            proposer     : v10.proposer,
            share_bps    : arg4,
            dst_eid      : arg5,
            end_ms       : v10.end_ms,
            base         : v9,
            supply       : v6,
            in_position  : v7,
            bridged_out  : arg0.bridged_out,
            held_returns : v8,
        };
        0x2::event::emit<MigrationProposed>(v11);
    }

    public fun receive_quote_to_reserve<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Config, arg2: 0x2::transfer::Receiving<0x2::coin::Coin<T1>>) {
        0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::assert_version(arg1);
        let v0 = 0x2::coin::into_balance<T1>(0x2::transfer::public_receive<0x2::coin::Coin<T1>>(&mut arg0.id, arg2));
        let v1 = 0x2::balance::value<T1>(&v0);
        note_arrival<T0, T1>(arg0, 0, v1);
        let v2 = reserve_mut<T0, T1>(arg0);
        0x2::balance::join<T1>(&mut v2.quote, v0);
        let v3 = ReserveReceived{
            vault_id : 0x2::object::id<MultichainVault<T0, T1>>(arg0),
            tokens   : 0,
            quote    : v1,
        };
        0x2::event::emit<ReserveReceived>(v3);
    }

    public fun receive_token_to_reserve<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Config, arg2: 0x2::transfer::Receiving<0x2::coin::Coin<T0>>) {
        0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::assert_version(arg1);
        let v0 = 0x2::coin::into_balance<T0>(0x2::transfer::public_receive<0x2::coin::Coin<T0>>(&mut arg0.id, arg2));
        let v1 = 0x2::balance::value<T0>(&v0);
        note_arrival<T0, T1>(arg0, v1, 0);
        let v2 = reserve_mut<T0, T1>(arg0);
        0x2::balance::join<T0>(&mut v2.token, v0);
        let v3 = ReserveReceived{
            vault_id : 0x2::object::id<MultichainVault<T0, T1>>(arg0),
            tokens   : v1,
            quote    : 0,
        };
        0x2::event::emit<ReserveReceived>(v3);
    }

    fun record_checkpoint<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Config, arg2: u128, arg3: u128, arg4: u128, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        let v0 = 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::migration_keeper(arg1);
        assert!(0x1::option::is_some<address>(&v0) && *0x1::option::borrow<address>(&v0) == 0x2::tx_context::sender(arg6), 1536);
        assert!(arg2 >= arg3 && arg2 <= arg4, 1539);
        let v1 = 0x2::clock::timestamp_ms(arg5);
        arg0.checkpoint_sqrt_price = arg2;
        arg0.checkpoint_ms = v1;
        let v2 = PriceCheckpoint{
            vault_id     : 0x2::object::id<MultichainVault<T0, T1>>(arg0),
            sqrt_price   : arg2,
            timestamp_ms : v1,
        };
        0x2::event::emit<PriceCheckpoint>(v2);
    }

    public fun reject<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::QCurve<T0, T1>, arg2: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Config, arg3: &0x2::clock::Clock) {
        0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::assert_version(arg2);
        assert!(arg0.curve_id == 0x2::object::id<0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::QCurve<T0, T1>>(arg1), 1507);
        check_creator<T0, T1>(arg0, arg1);
        assert!(arg0.vetoed > 0, 1531);
        let v0 = close_vote<T0, T1>(arg0, arg3);
        assert!(0x1::option::is_none<Proposal>(&v0), 1521);
    }

    public fun release_liquidity(arg0: u128, arg1: u64, arg2: u64) : u128 {
        if (arg1 <= arg2) {
            return arg0
        };
        0x1::u128::min((((arg0 as u256) * (arg2 as u256) / (arg1 as u256)) as u128), arg0 - (((arg0 as u256) * (1000 as u256) / (10000 as u256)) as u128))
    }

    public fun release_split_quote_first<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &mut 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::QCurve<T0, T1>, arg2: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Config, arg3: &0x2::coin_registry::Currency<T0>, arg4: &mut 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Treasury, arg5: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg6: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : Migration<T0, T1> {
        0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::assert_version(arg2);
        check_vault<T0, T1>(arg0, arg1, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>>(arg6), false);
        let (_, v1) = pending_amounts<T0, T1, T1, T0>(arg0, arg6, true);
        let (v2, v3, v4, v5) = begin_release<T0, T1>(arg0, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T1, T0>(arg6), v1, max_release_tokens(current_supply<T0>(arg3)), arg7);
        let (v6, v7) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::collect_fee<T1, T0>(arg5, arg6, 0x1::option::borrow<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position), true);
        split_fees<T0, T1>(arg0, arg1, arg4, v7, v6, arg8);
        let (v8, v9) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::remove_liquidity<T1, T0>(arg5, arg6, 0x1::option::borrow_mut<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg0.position), v3, arg7);
        let v10 = arg0.dst_eid;
        new_migration<T0, T1>(arg0, 0, v2, v10, v3, v4, v5, v9, v8)
    }

    public fun release_split_token_first<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &mut 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::QCurve<T0, T1>, arg2: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Config, arg3: &0x2::coin_registry::Currency<T0>, arg4: &mut 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Treasury, arg5: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg6: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : Migration<T0, T1> {
        0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::assert_version(arg2);
        check_vault<T0, T1>(arg0, arg1, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg6), true);
        let (v0, _) = pending_amounts<T0, T1, T0, T1>(arg0, arg6, true);
        let (v2, v3, v4, v5) = begin_release<T0, T1>(arg0, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg6), v0, max_release_tokens(current_supply<T0>(arg3)), arg7);
        let (v6, v7) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::collect_fee<T0, T1>(arg5, arg6, 0x1::option::borrow<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position), true);
        split_fees<T0, T1>(arg0, arg1, arg4, v6, v7, arg8);
        let (v8, v9) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::remove_liquidity<T0, T1>(arg5, arg6, 0x1::option::borrow_mut<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg0.position), v3, arg7);
        let v10 = arg0.dst_eid;
        new_migration<T0, T1>(arg0, 0, v2, v10, v3, v4, v5, v8, v9)
    }

    public fun remote_share_bps<T0, T1>(arg0: &MultichainVault<T0, T1>) : u64 {
        arg0.remote_share_bps
    }

    public fun report_bridged_out<T0, T1, T2: drop>(arg0: &mut MultichainVault<T0, T1>, arg1: T2, arg2: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Config, arg3: u64, arg4: &0x2::clock::Clock) {
        0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::assert_version(arg2);
        let v0 = 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::bridge_reporter(arg2);
        assert!(0x1::option::is_some<0x1::type_name::TypeName>(&v0) && *0x1::option::borrow<0x1::type_name::TypeName>(&v0) == 0x1::type_name::get_with_original_ids<T2>(), 1524);
        write_bridged_out<T0, T1>(arg0, arg3, 1, arg4);
    }

    public fun reserve<T0, T1>(arg0: &MultichainVault<T0, T1>) : (u64, u64) {
        let v0 = ReserveKey{dummy_field: false};
        if (!0x2::dynamic_field::exists_<ReserveKey>(&arg0.id, v0)) {
            return (0, 0)
        };
        let v1 = ReserveKey{dummy_field: false};
        let v2 = 0x2::dynamic_field::borrow<ReserveKey, Reserve<T0, T1>>(&arg0.id, v1);
        (0x2::balance::value<T0>(&v2.token), 0x2::balance::value<T1>(&v2.quote))
    }

    fun reserve_mut<T0, T1>(arg0: &mut MultichainVault<T0, T1>) : &mut Reserve<T0, T1> {
        let v0 = ReserveKey{dummy_field: false};
        if (!0x2::dynamic_field::exists_<ReserveKey>(&arg0.id, v0)) {
            let v1 = ReserveKey{dummy_field: false};
            let v2 = Reserve<T0, T1>{
                token : 0x2::balance::zero<T0>(),
                quote : 0x2::balance::zero<T1>(),
            };
            0x2::dynamic_field::add<ReserveKey, Reserve<T0, T1>>(&mut arg0.id, v1, v2);
        };
        let v3 = ReserveKey{dummy_field: false};
        0x2::dynamic_field::borrow_mut<ReserveKey, Reserve<T0, T1>>(&mut arg0.id, v3)
    }

    public fun return_stats<T0, T1>(arg0: &MultichainVault<T0, T1>) : ReturnStats {
        let v0 = ReturnStatsKey{dummy_field: false};
        if (!0x2::dynamic_field::exists_<ReturnStatsKey>(&arg0.id, v0)) {
            return ReturnStats{
                returned_tokens   : 0,
                returned_quote    : 0,
                readded_tokens    : 0,
                readded_quote     : 0,
                readded_liquidity : 0,
                pending_tokens    : 0,
                completed         : 0,
                abandoned         : 0,
            }
        };
        let v1 = ReturnStatsKey{dummy_field: false};
        *0x2::dynamic_field::borrow<ReturnStatsKey, ReturnStats>(&arg0.id, v1)
    }

    public fun set_bridged_out<T0, T1>(arg0: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::AdminCap, arg1: &mut MultichainVault<T0, T1>, arg2: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Config, arg3: u64, arg4: &0x2::clock::Clock) {
        0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::assert_version(arg2);
        write_bridged_out<T0, T1>(arg1, arg3, 0, arg4);
    }

    fun settle<T0, T1>(arg0: &mut 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::QCurve<T0, T1>, arg1: &mut 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Treasury, arg2: u8, arg3: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T0>, u64, u64, u64, u64) {
        assert!(0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::is_ready_to_graduate<T0, T1>(arg0), 1505);
        assert!(0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::is_multichain<T0, T1>(arg0), 1504);
        let v0 = 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::multichain_share_bps<T0, T1>(arg0);
        if (arg2 == 0) {
            assert!(*0x1::option::borrow<u64>(&v0) == 0, 1509);
        } else {
            assert!(*0x1::option::borrow<u64>(&v0) > 0, 1508);
        };
        let (v1, v2, v3, v4, v5, v6) = 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::settle_graduation<T0, T1>(arg0, arg1, 50);
        let v7 = v3;
        let v8 = 0x2::balance::value<T1>(&v7);
        if (v8 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(0x2::coin::from_balance<T1>(v7, arg3), 0x2::tx_context::sender(arg3));
        } else {
            0x2::balance::destroy_zero<T1>(v7);
        };
        (v1, v2, v4, v5, v6, v8)
    }

    fun split_fees<T0, T1>(arg0: &MultichainVault<T0, T1>, arg1: &mut 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::QCurve<T0, T1>, arg2: &mut 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Treasury, arg3: 0x2::balance::Balance<T0>, arg4: 0x2::balance::Balance<T1>, arg5: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::balance::value<T1>(&arg4) - 0x2::balance::value<T1>(&arg4) / 2;
        let v1 = 0x2::balance::split<T1>(&mut arg4, v0);
        let v2 = 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::math::mul_div(v0, 1000, 10000);
        if (v2 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(0x2::coin::from_balance<T1>(0x2::balance::split<T1>(&mut v1, v2), arg5), 0x2::tx_context::sender(arg5));
        };
        0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::deposit_quote_platform<T1>(arg2, v1);
        0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::add_creator_fee<T0, T1>(arg1, arg4);
        let v3 = 0x2::balance::value<T0>(&arg3);
        if (v3 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(arg3, arg5), 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::qcurve::creator<T0, T1>(arg1));
        } else {
            0x2::balance::destroy_zero<T0>(arg3);
        };
        let v4 = MultichainHarvested{
            vault_id          : 0x2::object::id<MultichainVault<T0, T1>>(arg0),
            quote_to_creator  : 0x2::balance::value<T1>(&arg4),
            quote_to_platform : v0 - v2,
            caller_reward     : v2,
            tokens_to_creator : v3,
        };
        0x2::event::emit<MultichainHarvested>(v4);
    }

    public fun split_skipped<T0, T1>(arg0: &MultichainVault<T0, T1>) : bool {
        arg0.split_skipped
    }

    public fun stats_closed(arg0: &ReturnStats) : (u64, u64) {
        (arg0.completed, arg0.abandoned)
    }

    fun stats_mut<T0, T1>(arg0: &mut MultichainVault<T0, T1>) : &mut ReturnStats {
        let v0 = ReturnStatsKey{dummy_field: false};
        if (!0x2::dynamic_field::exists_<ReturnStatsKey>(&arg0.id, v0)) {
            let v1 = ReturnStatsKey{dummy_field: false};
            let v2 = ReturnStats{
                returned_tokens   : 0,
                returned_quote    : 0,
                readded_tokens    : 0,
                readded_quote     : 0,
                readded_liquidity : 0,
                pending_tokens    : 0,
                completed         : 0,
                abandoned         : 0,
            };
            0x2::dynamic_field::add<ReturnStatsKey, ReturnStats>(&mut arg0.id, v1, v2);
        };
        let v3 = ReturnStatsKey{dummy_field: false};
        0x2::dynamic_field::borrow_mut<ReturnStatsKey, ReturnStats>(&mut arg0.id, v3)
    }

    public fun stats_pending_tokens(arg0: &ReturnStats) : u64 {
        arg0.pending_tokens
    }

    public fun stats_readded(arg0: &ReturnStats) : (u64, u64, u128) {
        (arg0.readded_tokens, arg0.readded_quote, arg0.readded_liquidity)
    }

    public fun stats_returned(arg0: &ReturnStats) : (u64, u64) {
        (arg0.returned_tokens, arg0.returned_quote)
    }

    fun take_checked_price<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: u128, arg2: u64) : (u128, u64) {
        check_checkpoint_price<T0, T1>(arg0, arg1, arg2);
        arg0.checkpoint_ms = 0;
        arg0.checkpoint_sqrt_price = 0;
        (arg0.checkpoint_sqrt_price, arg0.checkpoint_ms)
    }

    fun take_hold<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: u64) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        let v0 = ReturnKey{rid: arg1};
        assert!(0x2::dynamic_field::exists_<ReturnKey>(&arg0.id, v0), 1544);
        let ReturnHold {
            token : v1,
            quote : v2,
        } = 0x2::dynamic_field::remove<ReturnKey, ReturnHold<T0, T1>>(&mut arg0.id, v0);
        let v3 = v1;
        let v4 = stats_mut<T0, T1>(arg0);
        v4.pending_tokens = v4.pending_tokens - 0x2::balance::value<T0>(&v3);
        (v3, v2)
    }

    fun take_reserve<T0, T1>(arg0: &mut MultichainVault<T0, T1>) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        let v0 = reserve_mut<T0, T1>(arg0);
        (0x2::balance::withdraw_all<T0>(&mut v0.token), 0x2::balance::withdraw_all<T1>(&mut v0.quote))
    }

    public fun tokens_at_graduation<T0, T1>(arg0: &MultichainVault<T0, T1>) : u64 {
        arg0.tokens_at_graduation
    }

    public fun tokens_in_position<T0, T1>(arg0: &MultichainVault<T0, T1>) : u64 {
        if (arg0.liquidity_at_graduation == 0) {
            return 0
        };
        (((arg0.tokens_at_graduation as u256) * (arg0.liquidity as u256) / (arg0.liquidity_at_graduation as u256)) as u64)
    }

    public fun unpack_migration<T0, T1, T2: drop>(arg0: Migration<T0, T1>, arg1: T2, arg2: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Config) : (MigrationInfo, 0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::assert_version(arg2);
        let v0 = 0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::migration_dispatcher(arg2);
        let v1 = 0x1::type_name::get_with_original_ids<T2>();
        assert!(0x1::option::is_some<0x1::type_name::TypeName>(&v0) && *0x1::option::borrow<0x1::type_name::TypeName>(&v0) == v1, 1523);
        let Migration {
            info  : v2,
            token : v3,
            quote : v4,
        } = arg0;
        let v5 = v4;
        let v6 = v3;
        let v7 = v2;
        let v8 = MigrationUnpacked{
            vault_id     : v7.vault_id,
            migration_id : v7.migration_id,
            dst_eid      : v7.dst_eid,
            dispatcher   : 0x1::type_name::into_string(v1),
            token_amount : 0x2::balance::value<T0>(&v6),
            quote_amount : 0x2::balance::value<T1>(&v5),
        };
        0x2::event::emit<MigrationUnpacked>(v8);
        (v7, v6, v5)
    }

    public fun unveto<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Config, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::assert_version(arg1);
        let v0 = 0x2::tx_context::sender(arg3);
        assert!(0x2::table::contains<address, VetoEntry>(&arg0.vetoes, v0), 1519);
        let v1 = 0x2::table::remove<address, VetoEntry>(&mut arg0.vetoes, v0);
        let v2 = 0x2::clock::timestamp_ms(arg2);
        let v3 = if (0x1::option::is_some<Proposal>(&arg0.proposal)) {
            if (0x1::option::borrow<Proposal>(&arg0.proposal).id == v1.proposal_id) {
                v2 < 0x1::option::borrow<Proposal>(&arg0.proposal).end_ms
            } else {
                false
            }
        } else {
            false
        };
        assert!(!v3 || v2 < 0x1::option::borrow<Proposal>(&arg0.proposal).end_ms - 86400000, 1549);
        if (v3) {
            arg0.vetoed = arg0.vetoed - v1.amount;
        };
        let v4 = MigrationUnvetoed{
            vault_id    : 0x2::object::id<MultichainVault<T0, T1>>(arg0),
            proposal_id : v1.proposal_id,
            voter       : v0,
            amount      : v1.amount,
            counted     : v3,
            vetoed      : arg0.vetoed,
        };
        0x2::event::emit<MigrationUnvetoed>(v4);
        0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg0.veto_balance, v1.amount), arg3)
    }

    public fun veto<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::Config, arg2: 0x2::coin::Coin<T0>, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        0x71a6e15e507a83d5cffe108bf6379a28181c989effebaea11b88ab6b5fe96ca6::config::assert_version(arg1);
        assert!(0x1::option::is_some<Proposal>(&arg0.proposal), 1515);
        let v0 = *0x1::option::borrow<Proposal>(&arg0.proposal);
        let v1 = 0x2::clock::timestamp_ms(arg3);
        assert!(v1 < v0.end_ms, 1516);
        assert!(v1 < v0.end_ms - 43200000, 1548);
        let v2 = 0x2::coin::value<T0>(&arg2);
        0x2::balance::join<T0>(&mut arg0.veto_balance, 0x2::coin::into_balance<T0>(arg2));
        let v3 = 0x2::tx_context::sender(arg4);
        let v4 = v2;
        if (0x2::table::contains<address, VetoEntry>(&arg0.vetoes, v3)) {
            let v5 = 0x2::table::borrow_mut<address, VetoEntry>(&mut arg0.vetoes, v3);
            if (v5.proposal_id != v0.id) {
                v4 = v2 + v5.amount;
                v5.proposal_id = v0.id;
            };
            v5.amount = v5.amount + v2;
        } else {
            let v6 = VetoEntry{
                proposal_id : v0.id,
                amount      : v2,
            };
            0x2::table::add<address, VetoEntry>(&mut arg0.vetoes, v3, v6);
        };
        assert!(v4 > 0, 1518);
        arg0.vetoed = arg0.vetoed + v4;
        let v7 = MigrationVetoed{
            vault_id    : 0x2::object::id<MultichainVault<T0, T1>>(arg0),
            proposal_id : v0.id,
            voter       : v3,
            amount      : v4,
            vetoed      : arg0.vetoed,
        };
        0x2::event::emit<MigrationVetoed>(v7);
    }

    public fun veto_base(arg0: u64, arg1: u64, arg2: u64) : u64 {
        let v0 = (arg1 as u128) + (arg2 as u128);
        if (v0 >= (arg0 as u128)) {
            0
        } else {
            arg0 - (v0 as u64)
        }
    }

    public fun veto_entry_amount(arg0: &VetoEntry) : u64 {
        arg0.amount
    }

    public fun veto_entry_proposal_id(arg0: &VetoEntry) : u64 {
        arg0.proposal_id
    }

    public fun veto_escrow<T0, T1>(arg0: &MultichainVault<T0, T1>) : u64 {
        0x2::balance::value<T0>(&arg0.veto_balance)
    }

    public fun veto_lock_cutoff_ms() : u64 {
        43200000
    }

    public fun veto_of<T0, T1>(arg0: &MultichainVault<T0, T1>, arg1: address) : 0x1::option::Option<VetoEntry> {
        if (0x2::table::contains<address, VetoEntry>(&arg0.vetoes, arg1)) {
            0x1::option::some<VetoEntry>(*0x2::table::borrow<address, VetoEntry>(&arg0.vetoes, arg1))
        } else {
            0x1::option::none<VetoEntry>()
        }
    }

    public fun veto_threshold_bps() : u64 {
        2500
    }

    public fun veto_window_ms() : u64 {
        259200000
    }

    public fun veto_withdraw_freeze_ms() : u64 {
        86400000
    }

    public fun vetoed<T0, T1>(arg0: &MultichainVault<T0, T1>) : u64 {
        arg0.vetoed
    }

    fun write_bridged_out<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: u64, arg2: u8, arg3: &0x2::clock::Clock) {
        arg0.bridged_out = arg1;
        arg0.bridged_out_ms = 0x2::clock::timestamp_ms(arg3);
        let v0 = BridgedOutSet{
            vault_id     : 0x2::object::id<MultichainVault<T0, T1>>(arg0),
            amount       : arg1,
            source       : arg2,
            timestamp_ms : arg0.bridged_out_ms,
        };
        0x2::event::emit<BridgedOutSet>(v0);
    }

    // decompiled from Move bytecode v7
}

