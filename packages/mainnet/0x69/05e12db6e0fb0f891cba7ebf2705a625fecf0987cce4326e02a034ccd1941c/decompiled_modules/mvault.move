module 0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault {
    struct MVaultAuth has drop {
        dummy_field: bool,
    }

    struct MultichainVault<phantom T0, phantom T1> has key {
        id: 0x2::object::UID,
        curve_id: 0x2::object::ID,
        pool_id: 0x2::object::ID,
        token_first: bool,
        position: 0x1::option::Option<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>,
        remote_share_bps: u64,
        dst_eid: u32,
        networks: vector<Network>,
        pending_split_liquidity: u128,
        graduated_ms: u64,
        split_skipped: bool,
        delivery: 0x2::balance::Balance<0x2::sui::SUI>,
        delivery_owner: 0x1::option::Option<address>,
        proposal_deposit: 0x2::balance::Balance<0x2::sui::SUI>,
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

    struct Network has copy, drop, store {
        eid: u32,
        share_bps: u64,
        pending_liquidity: u128,
        skipped: bool,
    }

    struct LaunchDeposit<phantom T0> has key {
        id: 0x2::object::UID,
        creator: address,
        created_ms: u64,
        delivery: 0x2::balance::Balance<0x2::sui::SUI>,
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
        fee: 0x2::balance::Balance<0x2::sui::SUI>,
    }

    struct MigrationInfo has copy, drop, store {
        vault_id: 0x2::object::ID,
        migration_id: u64,
        dst_eid: u32,
        ref_sqrt_price: u128,
        ref_ms: u64,
        token_first: bool,
        refund_to: address,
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

    struct PoolCapKey has copy, drop, store {
        dummy_field: bool,
    }

    struct HeldQuoteKey has copy, drop, store {
        creator: address,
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
        dst_eids: vector<u32>,
        shares: vector<u64>,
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
        leftover_quote: u64,
    }

    struct BotStockPaid has copy, drop {
        curve_id: 0x2::object::ID,
        recipient: address,
        quote: u64,
        tokens: u64,
    }

    struct CreatorQuoteHeld has copy, drop {
        vault_id: 0x2::object::ID,
        creator: address,
        amount: u64,
        claimed: bool,
    }

    struct MultichainHarvested has copy, drop {
        vault_id: 0x2::object::ID,
        quote_to_creator: u64,
        quote_to_platform: u64,
        caller_reward: u64,
        tokens_to_creator: u64,
        tokens_to_platform: u64,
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

    struct NetworkProposed has copy, drop {
        vault_id: 0x2::object::ID,
        proposal_id: u64,
        proposer: address,
        eid: u32,
        end_ms: u64,
        base: u64,
        supply: u64,
        in_position: u64,
        bridged_out: u64,
        held_returns: u64,
    }

    struct NetworkAdded has copy, drop {
        vault_id: 0x2::object::ID,
        curve_id: 0x2::object::ID,
        proposal_id: u64,
        eid: u32,
        networks: u64,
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
        dst_eid: u32,
        liquidity: u128,
        pending_after: u128,
        fee: u64,
    }

    struct PendingSplitCancelled has copy, drop {
        vault_id: 0x2::object::ID,
        dst_eid: u32,
        liquidity: u128,
        by_admin: bool,
    }

    struct PendingSplitDustCleared has copy, drop {
        vault_id: 0x2::object::ID,
        dst_eid: u32,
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

    struct LaunchDepositMade has copy, drop {
        deposit_id: 0x2::object::ID,
        creator: address,
        amount: u64,
        required: u64,
    }

    struct LaunchDepositClosed has copy, drop {
        deposit_id: 0x2::object::ID,
        kind: u8,
        amount: u64,
    }

    struct DeliveryMoved has copy, drop {
        vault_id: 0x2::object::ID,
        kind: u8,
        amount: u64,
        to: address,
        pool_after: u64,
    }

    struct ProposalDeposit has copy, drop {
        vault_id: 0x2::object::ID,
        proposal_id: u64,
        kind: u8,
        amount: u64,
        to: address,
    }

    struct BridgedOutSet has copy, drop {
        vault_id: 0x2::object::ID,
        amount: u64,
        source: u8,
        timestamp_ms: u64,
    }

    struct Settled<phantom T0, phantom T1> {
        pool_quote: 0x2::balance::Balance<T1>,
        lp_tokens: 0x2::balance::Balance<T0>,
        cap: 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::factory::PoolCreationCap,
        dst_eids: vector<u32>,
        shares: vector<u64>,
        remote_share_bps: u64,
        platform: address,
        raised: u64,
        creator_fee: u64,
        platform_fee: u64,
        caller_reward: u64,
    }

    struct FeeInbox<phantom T0, phantom T1> has key {
        id: 0x2::object::UID,
        vault_id: 0x2::object::ID,
    }

    struct FeeInboxKey has copy, drop, store {
        dummy_field: bool,
    }

    struct FeeInboxOpened has copy, drop {
        vault_id: 0x2::object::ID,
        inbox_id: 0x2::object::ID,
    }

    struct RemoteFeesPassed has copy, drop {
        vault_id: 0x2::object::ID,
        quote: u64,
        tokens: u64,
        tokens_to_creator: u64,
    }

    struct LaunchPriceKey has copy, drop, store {
        dummy_field: bool,
    }

    struct LaunchPrice has copy, drop, store {
        sqrt_price: u128,
        ms: u64,
    }

    struct LaunchPriceCheckpoint has copy, drop {
        vault_id: 0x2::object::ID,
        sqrt_price: u128,
        timestamp_ms: u64,
    }

    public fun liquidity<T0, T1>(arg0: &MultichainVault<T0, T1>) : u128 {
        arg0.liquidity
    }

    public fun pool_id<T0, T1>(arg0: &MultichainVault<T0, T1>) : 0x2::object::ID {
        arg0.pool_id
    }

    public fun abandon_return<T0, T1, T2: drop>(arg0: &mut MultichainVault<T0, T1>, arg1: T2, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg4: u64) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg2);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_version(arg3);
        assert_return_auth<T2>(arg3);
        let (v0, v1) = take_hold<T0, T1>(arg0, arg4);
        let v2 = v1;
        let v3 = v0;
        let v4 = reserve_mut<T0, T1>(arg0);
        0x2::balance::join<T0>(&mut v4.token, v3);
        0x2::balance::join<T1>(&mut v4.quote, v2);
        let v5 = stats_mut<T0, T1>(arg0);
        v5.abandoned = v5.abandoned + 1;
        let v6 = ReturnAbandoned{
            vault_id : 0x2::object::id<MultichainVault<T0, T1>>(arg0),
            rid      : arg4,
            tokens   : 0x2::balance::value<T0>(&v3),
            quote    : 0x2::balance::value<T1>(&v2),
        };
        0x2::event::emit<ReturnAbandoned>(v6);
    }

    public fun active_proposal<T0, T1>(arg0: &MultichainVault<T0, T1>) : 0x1::option::Option<Proposal> {
        arg0.proposal
    }

    public fun add_reserve_admin_quote_first<T0, T1>(arg0: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::AdminCap, arg1: &mut MultichainVault<T0, T1>, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg5: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg6: u128, arg7: u128, arg8: &0x2::clock::Clock) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg2);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_live(arg3);
        check_no_move<T0, T1>(arg1);
        check_pool<T0, T1>(arg1, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>>(arg5), false);
        let v0 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T1, T0>(arg5);
        assert!(v0 >= arg6 && v0 <= arg7, 1539);
        let (v1, v2) = take_reserve<T0, T1>(arg1);
        let v3 = v2;
        let v4 = v1;
        let v5 = fit_in_pool<T0, T1, T1, T0>(arg1, arg5, 0x2::balance::value<T1>(&v3), 0x2::balance::value<T0>(&v4));
        assert!(v5 > 0, 1546);
        let v6 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::add_liquidity<T1, T0>(arg4, arg5, 0x1::option::borrow_mut<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg1.position), v5, arg8);
        let (v7, v8) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::add_liquidity_pay_amount<T1, T0>(&v6);
        assert!(v7 <= 0x2::balance::value<T1>(&v3) && v8 <= 0x2::balance::value<T0>(&v4), 1547);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_add_liquidity<T1, T0>(arg4, arg5, 0x2::balance::split<T1>(&mut v3, v7), 0x2::balance::split<T0>(&mut v4, v8), v6);
        finish_add_reserve<T0, T1>(arg1, v5, v8, v7, v4, v3);
    }

    public fun add_reserve_admin_token_first<T0, T1>(arg0: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::AdminCap, arg1: &mut MultichainVault<T0, T1>, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg5: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg6: u128, arg7: u128, arg8: &0x2::clock::Clock) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg2);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_live(arg3);
        check_no_move<T0, T1>(arg1);
        check_pool<T0, T1>(arg1, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg5), true);
        let v0 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg5);
        assert!(v0 >= arg6 && v0 <= arg7, 1539);
        let (v1, v2) = take_reserve<T0, T1>(arg1);
        let v3 = v2;
        let v4 = v1;
        let v5 = fit_in_pool<T0, T1, T0, T1>(arg1, arg5, 0x2::balance::value<T0>(&v4), 0x2::balance::value<T1>(&v3));
        assert!(v5 > 0, 1546);
        let v6 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::add_liquidity<T0, T1>(arg4, arg5, 0x1::option::borrow_mut<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg1.position), v5, arg8);
        let (v7, v8) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::add_liquidity_pay_amount<T0, T1>(&v6);
        assert!(v7 <= 0x2::balance::value<T0>(&v4) && v8 <= 0x2::balance::value<T1>(&v3), 1547);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_add_liquidity<T0, T1>(arg4, arg5, 0x2::balance::split<T0>(&mut v4, v7), 0x2::balance::split<T1>(&mut v3, v8), v6);
        finish_add_reserve<T0, T1>(arg1, v5, v7, v8, v4, v3);
    }

    public fun assert_checkpoint_spot<T0, T1>(arg0: &MultichainVault<T0, T1>, arg1: u128, arg2: &0x2::clock::Clock) {
        check_checkpoint_price<T0, T1>(arg0, arg1, 0x2::clock::timestamp_ms(arg2));
    }

    fun assert_return_auth<T0>(arg0: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig) {
        assert!(0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::is_migration_dispatcher<T0>(arg0), 1523);
    }

    fun begin_execute<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg2: u128, arg3: &0x2::clock::Clock) : (Proposal, u128, u128, u64) {
        check_creator<T0, T1>(arg0, arg1);
        let (v0, _, _, _) = 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::cto_state<T0, T1>(arg1);
        assert!(!v0, 1529);
        assert!(!is_network_proposal(0x1::option::borrow<Proposal>(&arg0.proposal)), 1563);
        let v4 = close_vote<T0, T1>(arg0, arg3);
        assert!(0x1::option::is_some<Proposal>(&v4), 1520);
        let v5 = 0x1::option::destroy_some<Proposal>(v4);
        let (v6, v7) = take_checked_price<T0, T1>(arg0, arg2, 0x2::clock::timestamp_ms(arg3));
        let v8 = liquidity_share(arg0.liquidity, v5.share_bps);
        assert!(v8 > 0, 1522);
        arg0.liquidity = arg0.liquidity - v8;
        (v5, v8, v6, v7)
    }

    fun begin_release<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg2: u32, arg3: u128, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock) : (u64, u128, u128, u64, 0x2::balance::Balance<0x2::sui::SUI>) {
        assert!(0x1::vector::borrow<Network>(&arg0.networks, network_index<T0, T1>(arg0, arg2)).pending_liquidity > 0, 1540);
        let (v0, v1) = take_checked_price<T0, T1>(arg0, arg3, 0x2::clock::timestamp_ms(arg6));
        let (v2, v3, v4) = take_pending<T0, T1>(arg0, arg1, arg2, arg4, arg5);
        (v2, v3, v0, v1, v4)
    }

    public fun bridged_out<T0, T1>(arg0: &MultichainVault<T0, T1>) : (u64, u64) {
        (arg0.bridged_out, arg0.bridged_out_ms)
    }

    public fun buyback_quote_first<T0, T1>(arg0: &MultichainVault<T0, T1>, arg1: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg4: &mut 0x2::coin_registry::Currency<T0>, arg5: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg6: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_live(arg3);
        check_vault<T0, T1>(arg0, arg1, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>>(arg6), false);
        let v0 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T1, T0>(arg6);
        let v1 = 0x1::u128::max(v0 - v0 * 25 / (10000 as u128), 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::tick_math::min_sqrt_price() + 1);
        let v2 = MVaultAuth{dummy_field: false};
        let v3 = 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qfee_modes::mc_chunk<T0, T1, MVaultAuth>(v2, arg1, arg2, 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::math::liquidity_a_in(arg0.liquidity, v0, v1), arg7);
        let v4 = 0x2::balance::value<T1>(&v3);
        let (v5, v6, v7) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T1, T0>(arg5, arg6, true, true, buyback_swap(v4), v1, arg7);
        let v8 = v7;
        let v9 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T1, T0>(&v8);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T1, T0>(arg5, arg6, 0x2::balance::split<T1>(&mut v3, v9), 0x2::balance::zero<T0>(), v8);
        0x2::balance::destroy_zero<T1>(v5);
        let v10 = MVaultAuth{dummy_field: false};
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qfee_modes::mc_burn<T0, T1, MVaultAuth>(v10, arg1, arg2, arg4, v6, v3, v4, v9, arg7, arg8);
    }

    fun buyback_swap(arg0: u64) : u64 {
        arg0 - 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::math::mul_div(arg0, 50, 10000)
    }

    public fun buyback_token_first<T0, T1>(arg0: &MultichainVault<T0, T1>, arg1: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg4: &mut 0x2::coin_registry::Currency<T0>, arg5: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg6: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_live(arg3);
        check_vault<T0, T1>(arg0, arg1, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg6), true);
        let v0 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg6);
        let v1 = 0x1::u128::min(v0 + v0 * 25 / (10000 as u128), 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::tick_math::max_sqrt_price() - 1);
        let v2 = MVaultAuth{dummy_field: false};
        let v3 = 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qfee_modes::mc_chunk<T0, T1, MVaultAuth>(v2, arg1, arg2, 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::math::liquidity_b_in(arg0.liquidity, v0, v1), arg7);
        let v4 = 0x2::balance::value<T1>(&v3);
        let (v5, v6, v7) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg5, arg6, false, true, buyback_swap(v4), v1, arg7);
        let v8 = v7;
        let v9 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v8);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg5, arg6, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(&mut v3, v9), v8);
        0x2::balance::destroy_zero<T1>(v6);
        let v10 = MVaultAuth{dummy_field: false};
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qfee_modes::mc_burn<T0, T1, MVaultAuth>(v10, arg1, arg2, arg4, v5, v3, v4, v9, arg7, arg8);
    }

    public fun cancel<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg2);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_version(arg3);
        assert!(arg0.curve_id == 0x2::object::id<0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>>(arg1), 1507);
        assert!(0x1::option::is_some<Proposal>(&arg0.proposal), 1515);
        let v0 = 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::creator<T0, T1>(arg1);
        assert!(0x2::tx_context::sender(arg5) == v0 || 0x1::option::borrow<Proposal>(&arg0.proposal).proposer != v0, 1501);
        end_proposal<T0, T1>(arg0, 1, arg4, arg5);
    }

    public fun cancel_pending_split<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg4: u32, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg2);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_live(arg3);
        assert!(arg0.curve_id == 0x2::object::id<0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>>(arg1), 1507);
        assert!(0x2::tx_context::sender(arg6) == 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::creator<T0, T1>(arg1), 1501);
        let (v0, _, _, _) = 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::cto_state<T0, T1>(arg1);
        assert!(!v0, 1529);
        end_pending_split<T0, T1>(arg0, arg3, arg4, false, arg5);
    }

    public fun cancel_pending_split_admin<T0, T1>(arg0: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::AdminCap, arg1: &mut MultichainVault<T0, T1>, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg4: u32, arg5: &0x2::clock::Clock) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg2);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_live(arg3);
        end_pending_split<T0, T1>(arg1, arg3, arg4, true, arg5);
    }

    public fun cetus_tick_spacing() : u32 {
        200
    }

    fun check_can_propose<T0, T1>(arg0: &MultichainVault<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg4: u64, arg5: &0x2::tx_context::TxContext) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg2);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_live(arg3);
        assert!(arg0.curve_id == 0x2::object::id<0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>>(arg1), 1507);
        assert!(0x2::tx_context::sender(arg5) == 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::creator<T0, T1>(arg1), 1501);
        let (v0, _, _, _) = 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::cto_state<T0, T1>(arg1);
        assert!(!v0, 1529);
        assert!(0x1::option::is_none<Proposal>(&arg0.proposal), 1511);
        assert!(arg0.pending_split_liquidity == 0, 1541);
        assert!(arg4 >= 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::vesting_end_ms<T0, T1>(arg1), 1558);
        assert!(arg4 >= arg0.cooldown_until_ms, 1512);
    }

    fun check_checkpoint_price<T0, T1>(arg0: &MultichainVault<T0, T1>, arg1: u128, arg2: u64) {
        assert!(arg0.checkpoint_ms > 0, 1532);
        assert!(arg2 >= arg0.checkpoint_ms + 600000, 1533);
        assert!(arg2 <= arg0.checkpoint_ms + 7200000, 1534);
        assert!(price_within(arg0.checkpoint_sqrt_price, arg1), 1535);
    }

    fun check_creator<T0, T1>(arg0: &MultichainVault<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>) {
        assert!(0x1::option::is_some<Proposal>(&arg0.proposal), 1515);
        assert!(0x1::option::borrow<Proposal>(&arg0.proposal).proposer == 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::creator<T0, T1>(arg1), 1530);
    }

    fun check_graduation<T0, T1>(arg0: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg1: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg2: u8) : (vector<u32>, vector<u64>, u64) {
        assert!(0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::is_multichain<T0, T1>(arg0), 1504);
        assert!(0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::status<T0, T1>(arg0) == 1, 1505);
        let (v0, v1) = 0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::curve_networks<T0>(arg1);
        let v2 = v1;
        let v3 = v0;
        assert!(!0x1::vector::is_empty<u32>(&v3), 1550);
        let v4 = 0;
        let v5 = &v2;
        let v6 = 0;
        while (v6 < 0x1::vector::length<u64>(v5)) {
            v4 = v4 + *0x1::vector::borrow<u64>(v5, v6);
            v6 = v6 + 1;
        };
        if (arg2 == 0) {
            assert!(v4 == 0, 1509);
        } else {
            assert!(v4 > 0, 1508);
        };
        (v3, v2, v4)
    }

    fun check_launch<T0>(arg0: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg1: u64, arg2: u32) {
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_live(arg0);
        assert!(is_valid_share(arg1), 1500);
        assert!(0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::is_multichain_quote<T0>(arg0), 1526);
        assert!(0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::is_migration_destination(arg0, arg2), 1514);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::platform_recipient_or_abort(arg0);
    }

    fun check_launch_price<T0, T1>(arg0: &MultichainVault<T0, T1>, arg1: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg2: u128, arg3: u128, arg4: u128, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        let v0 = 0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::migration_keeper(arg1);
        assert!(0x1::option::is_some<address>(&v0) && *0x1::option::borrow<address>(&v0) == 0x2::tx_context::sender(arg6), 1536);
        assert!(arg2 >= arg3 && arg2 <= arg4, 1539);
        let v1 = 0x2::clock::timestamp_ms(arg5);
        let (v2, v3) = launch_checkpoint<T0, T1>(arg0);
        assert!(v3 > 0, 1532);
        assert!(v1 >= v3 + 120000, 1533);
        assert!(v1 <= v3 + 7200000, 1534);
        assert!(launch_price_within(v2, arg2), 1535);
    }

    fun check_migration_size<T0>(arg0: u64, arg1: &0x2::coin_registry::Currency<T0>) {
        let v0 = 0x2::coin_registry::total_supply<T0>(arg1);
        assert!(0x1::option::is_some<u64>(&v0), 1525);
        assert!(is_migration_size_ok(arg0, 0x1::option::destroy_some<u64>(v0)), 1537);
    }

    fun check_networks<T0>(arg0: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg1: &vector<u32>, arg2: &vector<u64>) : u64 {
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_live(arg0);
        assert!(0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::is_multichain_quote<T0>(arg0), 1526);
        let v0 = 0x1::vector::length<u32>(arg1);
        let v1 = if (v0 > 0) {
            if (v0 <= 4) {
                0x1::vector::length<u64>(arg2) == v0
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 1551);
        let v2 = 0;
        let v3 = 0;
        while (v3 < v0) {
            let v4 = *0x1::vector::borrow<u32>(arg1, v3);
            assert!(0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::is_migration_destination(arg0, v4), 1514);
            let v5 = 0;
            while (v5 < v3) {
                assert!(*0x1::vector::borrow<u32>(arg1, v5) != v4, 1551);
                v5 = v5 + 1;
            };
            let v6 = *0x1::vector::borrow<u64>(arg2, v3);
            assert!(v6 <= 10000, 1551);
            v2 = v2 + v6;
            v3 = v3 + 1;
        };
        assert!(v2 <= 10000, 1551);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::platform_recipient_or_abort(arg0);
        launch_deposit_required(arg0, *arg1, *arg2)
    }

    fun check_no_move<T0, T1>(arg0: &MultichainVault<T0, T1>) {
        assert!(0x1::option::is_none<Proposal>(&arg0.proposal) || is_network_proposal(0x1::option::borrow<Proposal>(&arg0.proposal)), 1511);
    }

    fun check_pool<T0, T1>(arg0: &MultichainVault<T0, T1>, arg1: 0x2::object::ID, arg2: bool) {
        assert!(arg0.pool_id == arg1 && arg0.token_first == arg2, 1507);
    }

    fun check_pool_depth<T0, T1>(arg0: &MultichainVault<T0, T1>, arg1: u128) {
        assert!(is_pool_deep(arg0.liquidity_at_graduation, arg1), 1557);
    }

    fun check_vault<T0, T1>(arg0: &MultichainVault<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg2: 0x2::object::ID, arg3: bool) {
        assert!(arg0.curve_id == 0x2::object::id<0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>>(arg1), 1507);
        check_pool<T0, T1>(arg0, arg2, arg3);
    }

    public fun checkpoint<T0, T1>(arg0: &MultichainVault<T0, T1>) : (u128, u64) {
        (arg0.checkpoint_sqrt_price, arg0.checkpoint_ms)
    }

    public fun checkpoint_admin_quote_first<T0, T1>(arg0: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::AdminCap, arg1: &mut MultichainVault<T0, T1>, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg5: u128, arg6: u128, arg7: &0x2::clock::Clock) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg2);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_version(arg3);
        check_pool<T0, T1>(arg1, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>>(arg4), false);
        write_checkpoint<T0, T1>(arg1, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T1, T0>(arg4), arg5, arg6, arg7);
    }

    public fun checkpoint_admin_token_first<T0, T1>(arg0: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::AdminCap, arg1: &mut MultichainVault<T0, T1>, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg5: u128, arg6: u128, arg7: &0x2::clock::Clock) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg2);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_version(arg3);
        check_pool<T0, T1>(arg1, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg4), true);
        write_checkpoint<T0, T1>(arg1, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg4), arg5, arg6, arg7);
    }

    public fun checkpoint_launch_quote_first<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg2: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg4: u128, arg5: u128, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg1);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_live(arg2);
        check_pool<T0, T1>(arg0, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>>(arg3), false);
        check_pool_depth<T0, T1>(arg0, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::liquidity<T1, T0>(arg3));
        write_launch_checkpoint<T0, T1>(arg0, arg2, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T1, T0>(arg3), arg4, arg5, arg6, arg7);
    }

    public fun checkpoint_launch_token_first<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg2: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg4: u128, arg5: u128, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg1);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_live(arg2);
        check_pool<T0, T1>(arg0, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg3), true);
        check_pool_depth<T0, T1>(arg0, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::liquidity<T0, T1>(arg3));
        write_launch_checkpoint<T0, T1>(arg0, arg2, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg3), arg4, arg5, arg6, arg7);
    }

    public fun checkpoint_max_age_ms() : u64 {
        7200000
    }

    public fun checkpoint_min_age_ms() : u64 {
        600000
    }

    fun checkpoint_position_tokens<T0, T1>(arg0: &MultichainVault<T0, T1>, arg1: u64) : u64 {
        let v0 = if (arg0.liquidity == 0) {
            true
        } else if (0x1::option::is_none<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position)) {
            true
        } else {
            arg0.checkpoint_ms == 0
        };
        if (v0) {
            return 0
        };
        if (arg1 > arg0.checkpoint_ms + 7200000) {
            return 0
        };
        let v1 = arg0.checkpoint_sqrt_price;
        let (v2, v3) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::tick_range(0x1::option::borrow<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position));
        let (v4, v5) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::clmm_math::get_amount_by_liquidity(v2, v3, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::tick_math::get_tick_at_sqrt_price(v1), v1, arg0.liquidity, true);
        if (arg0.token_first) {
            v4
        } else {
            v5
        }
    }

    public fun checkpoint_quote_first<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg2: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg4: u128, arg5: u128, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg1);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_version(arg2);
        check_pool<T0, T1>(arg0, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>>(arg3), false);
        check_pool_depth<T0, T1>(arg0, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::liquidity<T1, T0>(arg3));
        record_checkpoint<T0, T1>(arg0, arg2, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T1, T0>(arg3), arg4, arg5, arg6, arg7);
    }

    public fun checkpoint_token_first<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg2: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg4: u128, arg5: u128, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg1);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_version(arg2);
        check_pool<T0, T1>(arg0, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg3), true);
        check_pool_depth<T0, T1>(arg0, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::liquidity<T0, T1>(arg3));
        record_checkpoint<T0, T1>(arg0, arg2, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg3), arg4, arg5, arg6, arg7);
    }

    public fun claim_held_quote<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg2: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg3: &mut 0x2::tx_context::TxContext) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg1);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_version(arg2);
        let v0 = 0x2::tx_context::sender(arg3);
        let v1 = HeldQuoteKey{creator: v0};
        assert!(0x2::dynamic_field::exists_<HeldQuoteKey>(&arg0.id, v1), 1559);
        let v2 = 0x2::dynamic_field::remove<HeldQuoteKey, 0x2::balance::Balance<T1>>(&mut arg0.id, v1);
        let v3 = CreatorQuoteHeld{
            vault_id : 0x2::object::id<MultichainVault<T0, T1>>(arg0),
            creator  : v0,
            amount   : 0x2::balance::value<T1>(&v2),
            claimed  : true,
        };
        0x2::event::emit<CreatorQuoteHeld>(v3);
        send<T1>(v2, v0, arg3);
    }

    public fun claim_launch_deposit<T0, T1>(arg0: LaunchDeposit<T0>, arg1: &mut MultichainVault<T0, T1>, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg2);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_live(arg3);
        let LaunchDeposit {
            id         : v0,
            creator    : v1,
            created_ms : _,
            delivery   : v3,
        } = arg0;
        let v4 = v3;
        let v5 = v0;
        let v6 = LaunchDepositClosed{
            deposit_id : 0x2::object::uid_to_inner(&v5),
            kind       : 0,
            amount     : 0x2::balance::value<0x2::sui::SUI>(&v4),
        };
        0x2::event::emit<LaunchDepositClosed>(v6);
        0x2::object::delete(v5);
        0x2::balance::join<0x2::sui::SUI>(&mut arg1.delivery, v4);
        arg1.delivery_owner = 0x1::option::some<address>(v1);
    }

    fun clear_dust<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: u32, arg2: u128, arg3: u64, arg4: u64, arg5: &0x2::clock::Clock) {
        let v0 = network_index<T0, T1>(arg0, arg1);
        let v1 = 0x1::vector::borrow<Network>(&arg0.networks, v0).pending_liquidity;
        assert!(v1 > 0, 1540);
        assert!(arg3 == 0 || arg4 == 0, 1543);
        let (_, _) = take_checked_price<T0, T1>(arg0, arg2, 0x2::clock::timestamp_ms(arg5));
        skip_network<T0, T1>(arg0, v0);
        let v4 = PendingSplitDustCleared{
            vault_id  : 0x2::object::id<MultichainVault<T0, T1>>(arg0),
            dst_eid   : arg1,
            liquidity : v1,
        };
        0x2::event::emit<PendingSplitDustCleared>(v4);
    }

    public fun clear_dust_split_quote_first<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg5: u32, arg6: &0x2::clock::Clock) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg2);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_live(arg3);
        check_vault<T0, T1>(arg0, arg1, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>>(arg4), false);
        let (v0, v1) = pending_amounts<T0, T1, T1, T0>(arg0, arg4, arg5, false);
        clear_dust<T0, T1>(arg0, arg5, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T1, T0>(arg4), v1, v0, arg6);
    }

    public fun clear_dust_split_token_first<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg5: u32, arg6: &0x2::clock::Clock) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg2);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_live(arg3);
        check_vault<T0, T1>(arg0, arg1, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg4), true);
        let (v0, v1) = pending_amounts<T0, T1, T0, T1>(arg0, arg4, arg5, false);
        clear_dust<T0, T1>(arg0, arg5, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg4), v0, v1, arg6);
    }

    fun close_vote<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x2::clock::Clock) : 0x1::option::Option<Proposal> {
        assert!(0x1::option::is_some<Proposal>(&arg0.proposal), 1515);
        let v0 = 0x1::option::extract<Proposal>(&mut arg0.proposal);
        let v1 = 0x2::clock::timestamp_ms(arg1);
        assert!(v1 >= v0.end_ms, 1517);
        assert!(v1 < v0.end_ms + 604800000, 1527);
        let v2 = !is_vetoed(arg0.vetoed, v0.base);
        let v3 = if (v2 && is_network_proposal(&v0)) {
            v1
        } else {
            v1 + 604800000
        };
        arg0.cooldown_until_ms = v3;
        let v4 = ProposalClosed{
            vault_id          : 0x2::object::id<MultichainVault<T0, T1>>(arg0),
            proposal_id       : v0.id,
            executed          : v2,
            vetoed            : arg0.vetoed,
            base              : v0.base,
            cooldown_until_ms : arg0.cooldown_until_ms,
        };
        0x2::event::emit<ProposalClosed>(v4);
        arg0.vetoed = 0;
        if (v2) {
            0x1::option::some<Proposal>(v0)
        } else {
            0x1::option::none<Proposal>()
        }
    }

    public fun complete_return_quote_first<T0, T1, T2: drop>(arg0: &mut MultichainVault<T0, T1>, arg1: T2, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg5: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg6: u64, arg7: u128, arg8: &0x2::clock::Clock) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg2);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_live(arg3);
        assert_return_auth<T2>(arg3);
        check_no_move<T0, T1>(arg0);
        check_pool<T0, T1>(arg0, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>>(arg5), false);
        let v0 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T1, T0>(arg5);
        assert!(price_within(arg7, v0), 1545);
        let (v1, v2) = take_hold<T0, T1>(arg0, arg6);
        let v3 = v2;
        let v4 = v1;
        let v5 = fit_in_pool<T0, T1, T1, T0>(arg0, arg5, 0x2::balance::value<T1>(&v3), 0x2::balance::value<T0>(&v4));
        let (v6, v7) = if (v5 > 0) {
            let v8 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::add_liquidity<T1, T0>(arg4, arg5, 0x1::option::borrow_mut<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg0.position), v5, arg8);
            let (v9, v10) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::add_liquidity_pay_amount<T1, T0>(&v8);
            assert!(v9 <= 0x2::balance::value<T1>(&v3) && v10 <= 0x2::balance::value<T0>(&v4), 1547);
            0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_add_liquidity<T1, T0>(arg4, arg5, 0x2::balance::split<T1>(&mut v3, v9), 0x2::balance::split<T0>(&mut v4, v10), v8);
            (v10, v9)
        } else {
            (0, 0)
        };
        finish_return<T0, T1>(arg0, arg6, arg7, v0, v5, v6, v7, v4, v3);
    }

    public fun complete_return_token_first<T0, T1, T2: drop>(arg0: &mut MultichainVault<T0, T1>, arg1: T2, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg5: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg6: u64, arg7: u128, arg8: &0x2::clock::Clock) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg2);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_live(arg3);
        assert_return_auth<T2>(arg3);
        check_no_move<T0, T1>(arg0);
        check_pool<T0, T1>(arg0, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg5), true);
        let v0 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg5);
        assert!(price_within(arg7, v0), 1545);
        let (v1, v2) = take_hold<T0, T1>(arg0, arg6);
        let v3 = v2;
        let v4 = v1;
        let v5 = fit_in_pool<T0, T1, T0, T1>(arg0, arg5, 0x2::balance::value<T0>(&v4), 0x2::balance::value<T1>(&v3));
        let (v6, v7) = if (v5 > 0) {
            let v8 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::add_liquidity<T0, T1>(arg4, arg5, 0x1::option::borrow_mut<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg0.position), v5, arg8);
            let (v9, v10) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::add_liquidity_pay_amount<T0, T1>(&v8);
            assert!(v9 <= 0x2::balance::value<T0>(&v4) && v10 <= 0x2::balance::value<T1>(&v3), 1547);
            0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_add_liquidity<T0, T1>(arg4, arg5, 0x2::balance::split<T0>(&mut v4, v9), 0x2::balance::split<T1>(&mut v3, v10), v8);
            (v9, v10)
        } else {
            (0, 0)
        };
        finish_return<T0, T1>(arg0, arg6, arg7, v0, v5, v6, v7, v4, v3);
    }

    public fun cooldown_ms() : u64 {
        604800000
    }

    public fun cooldown_until_ms<T0, T1>(arg0: &MultichainVault<T0, T1>) : u64 {
        arg0.cooldown_until_ms
    }

    entry fun create_multichain<T0, T1>(arg0: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg1: &mut 0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg2: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Treasury, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg4: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::factory::Pools, arg5: 0x2::coin::TreasuryCap<T0>, arg6: 0x2::coin_registry::MetadataCap<T0>, arg7: &0x2::coin_registry::Currency<T0>, arg8: 0x2::coin::Coin<T1>, arg9: u64, arg10: u64, arg11: u64, arg12: vector<u8>, arg13: u64, arg14: u64, arg15: u64, arg16: u64, arg17: 0x1::string::String, arg18: 0x1::string::String, arg19: 0x1::string::String, arg20: u64, arg21: u64, arg22: u32, arg23: &0x2::random::Random, arg24: &0x2::clock::Clock, arg25: &mut 0x2::tx_context::TxContext) {
        check_launch<T1>(arg1, arg21, arg22);
        let v0 = 0x1::vector::empty<u32>();
        0x1::vector::push_back<u32>(&mut v0, arg22);
        let v1 = 0x1::vector::empty<u64>();
        0x1::vector::push_back<u64>(&mut v1, arg21);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::record_networks<T0>(arg1, v0, v1, 0);
        let v2 = MVaultAuth{dummy_field: false};
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::mc_launch_v2<T0, T1, MVaultAuth>(v2, arg0, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13, arg14, arg15, arg16, arg17, arg18, arg19, arg20, 0, arg23, arg24, arg25);
    }

    entry fun create_multichain_networks<T0, T1>(arg0: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg1: &mut 0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg2: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Treasury, arg3: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg4: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::factory::Pools, arg5: 0x2::coin::TreasuryCap<T0>, arg6: 0x2::coin_registry::MetadataCap<T0>, arg7: &0x2::coin_registry::Currency<T0>, arg8: 0x2::coin::Coin<T1>, arg9: u64, arg10: u64, arg11: u64, arg12: vector<u8>, arg13: u64, arg14: u64, arg15: u64, arg16: u64, arg17: 0x1::string::String, arg18: 0x1::string::String, arg19: 0x1::string::String, arg20: u64, arg21: u8, arg22: vector<u32>, arg23: vector<u64>, arg24: 0x2::coin::Coin<0x2::sui::SUI>, arg25: &0x2::random::Random, arg26: &0x2::clock::Clock, arg27: &mut 0x2::tx_context::TxContext) {
        let v0 = 0;
        let v1 = &arg23;
        let v2 = 0;
        while (v2 < 0x1::vector::length<u64>(v1)) {
            v0 = v0 + *0x1::vector::borrow<u64>(v1, v2);
            v2 = v2 + 1;
        };
        assert!(arg21 == 0 || v0 < 10000, 1560);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::record_networks<T0>(arg1, arg22, arg23, arg21);
        let v3 = new_launch_deposit<T0>(arg24, check_networks<T1>(arg1, &arg22, &arg23), arg26, arg27);
        0x2::transfer::share_object<LaunchDeposit<T0>>(v3);
        let v4 = MVaultAuth{dummy_field: false};
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::mc_launch_v2<T0, T1, MVaultAuth>(v4, arg0, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13, arg14, arg15, arg16, arg17, arg18, arg19, arg20, arg21, arg25, arg26, arg27);
    }

    fun current_supply<T0>(arg0: &0x2::coin_registry::Currency<T0>) : u64 {
        let v0 = 0x2::coin_registry::total_supply<T0>(arg0);
        assert!(0x1::option::is_some<u64>(&v0), 1525);
        0x1::option::destroy_some<u64>(v0)
    }

    public fun curve_id<T0, T1>(arg0: &MultichainVault<T0, T1>) : 0x2::object::ID {
        arg0.curve_id
    }

    public fun deliveries_needed(arg0: u64) : u64 {
        if (arg0 == 0) {
            0
        } else if (arg0 <= 7500) {
            1
        } else {
            2
        }
    }

    public fun delivery<T0, T1>(arg0: &MultichainVault<T0, T1>) : u64 {
        0x2::balance::value<0x2::sui::SUI>(&arg0.delivery)
    }

    public fun delivery_owner<T0, T1>(arg0: &MultichainVault<T0, T1>) : 0x1::option::Option<address> {
        arg0.delivery_owner
    }

    public fun deposit_reserve<T0, T1, T2: drop>(arg0: &mut MultichainVault<T0, T1>, arg1: T2, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg4: 0x2::balance::Balance<T0>, arg5: 0x2::balance::Balance<T1>) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg2);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_live(arg3);
        assert_return_auth<T2>(arg3);
        let v0 = 0x2::balance::value<T0>(&arg4);
        let v1 = 0x2::balance::value<T1>(&arg5);
        note_arrival<T0, T1>(arg0, v0, v1);
        let v2 = reserve_mut<T0, T1>(arg0);
        0x2::balance::join<T0>(&mut v2.token, arg4);
        0x2::balance::join<T1>(&mut v2.quote, arg5);
        let v3 = ReserveDeposited{
            vault_id : 0x2::object::id<MultichainVault<T0, T1>>(arg0),
            tokens   : v0,
            quote    : v1,
        };
        0x2::event::emit<ReserveDeposited>(v3);
    }

    public fun deposit_return<T0, T1, T2: drop>(arg0: &mut MultichainVault<T0, T1>, arg1: T2, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg4: u64, arg5: 0x2::balance::Balance<T0>, arg6: 0x2::balance::Balance<T1>) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg2);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_live(arg3);
        assert_return_auth<T2>(arg3);
        let v0 = 0x2::balance::value<T0>(&arg5);
        let v1 = 0x2::balance::value<T1>(&arg6);
        let v2 = ReturnKey{rid: arg4};
        if (!0x2::dynamic_field::exists_<ReturnKey>(&arg0.id, v2)) {
            let v3 = ReturnHold<T0, T1>{
                token : 0x2::balance::zero<T0>(),
                quote : 0x2::balance::zero<T1>(),
            };
            0x2::dynamic_field::add<ReturnKey, ReturnHold<T0, T1>>(&mut arg0.id, v2, v3);
        };
        let v4 = 0x2::dynamic_field::borrow_mut<ReturnKey, ReturnHold<T0, T1>>(&mut arg0.id, v2);
        0x2::balance::join<T0>(&mut v4.token, arg5);
        0x2::balance::join<T1>(&mut v4.quote, arg6);
        note_arrival<T0, T1>(arg0, v0, v1);
        let v5 = stats_mut<T0, T1>(arg0);
        v5.pending_tokens = v5.pending_tokens + v0;
        let v6 = ReturnLegArrived{
            vault_id : 0x2::object::id<MultichainVault<T0, T1>>(arg0),
            rid      : arg4,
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

    fun end_pending_split<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg2: u32, arg3: bool, arg4: &0x2::clock::Clock) {
        let v0 = network_index<T0, T1>(arg0, arg2);
        let v1 = 0x1::vector::borrow<Network>(&arg0.networks, v0).pending_liquidity;
        assert!(v1 > 0, 1540);
        let v2 = 0x2::clock::timestamp_ms(arg4);
        let v3 = 0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::migration_destination_disabled_since(arg1, arg2);
        assert!(v2 >= arg0.graduated_ms + 2592000000 || 0x1::option::is_some<u64>(&v3) && v2 >= *0x1::option::borrow<u64>(&v3) + 604800000, 1542);
        skip_network<T0, T1>(arg0, v0);
        let v4 = PendingSplitCancelled{
            vault_id  : 0x2::object::id<MultichainVault<T0, T1>>(arg0),
            dst_eid   : arg2,
            liquidity : v1,
            by_admin  : arg3,
        };
        0x2::event::emit<PendingSplitCancelled>(v4);
    }

    fun end_proposal<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: u8, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x1::option::extract<Proposal>(&mut arg0.proposal);
        refund_proposal_deposit<T0, T1>(arg0, &v0, arg3);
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

    public fun execute_add_network<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &mut 0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg4: &0x2::coin_registry::Currency<T0>, arg5: &0x2::clock::Clock) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg2);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_live(arg3);
        assert!(arg0.curve_id == 0x2::object::id<0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>>(arg1), 1507);
        check_creator<T0, T1>(arg0, arg1);
        let (v0, _, _, _) = 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::cto_state<T0, T1>(arg1);
        assert!(!v0, 1529);
        let v4 = 0x1::option::borrow<Proposal>(&arg0.proposal).dst_eid;
        assert!(is_network_proposal(0x1::option::borrow<Proposal>(&arg0.proposal)), 1563);
        assert!(0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::is_migration_destination(arg3, v4), 1514);
        let v5 = 0x2::clock::timestamp_ms(arg5);
        if (has_liquidity_on_sui<T0, T1>(arg0)) {
            assert!(arg0.checkpoint_ms > 0, 1532);
            assert!(v5 <= arg0.checkpoint_ms + 7200000, 1534);
        };
        settle_base<T0, T1>(arg0, arg4, v5);
        let v6 = close_vote<T0, T1>(arg0, arg5);
        assert!(0x1::option::is_some<Proposal>(&v6), 1520);
        let v7 = Network{
            eid               : v4,
            share_bps         : 0,
            pending_liquidity : 0,
            skipped           : false,
        };
        0x1::vector::push_back<Network>(&mut arg0.networks, v7);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::append_network<T0>(arg3, v4);
        let v8 = 0x1::option::destroy_some<Proposal>(v6);
        let v9 = NetworkAdded{
            vault_id    : 0x2::object::id<MultichainVault<T0, T1>>(arg0),
            curve_id    : arg0.curve_id,
            proposal_id : v8.id,
            eid         : v4,
            networks    : 0x1::vector::length<Network>(&arg0.networks),
        };
        0x2::event::emit<NetworkAdded>(v9);
    }

    public fun execute_grace_ms() : u64 {
        604800000
    }

    public fun execute_quote_first<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg4: &0x2::coin_registry::Currency<T0>, arg5: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg6: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg7: &0x2::deny_list::DenyList, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) : Migration<T0, T1> {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg2);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_live(arg3);
        check_vault<T0, T1>(arg0, arg1, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>>(arg6), false);
        settle_base<T0, T1>(arg0, arg4, 0x2::clock::timestamp_ms(arg8));
        let (v0, v1, v2, v3) = begin_execute<T0, T1>(arg0, arg1, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T1, T0>(arg6), arg8);
        let v4 = v0;
        let (v5, v6) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::collect_fee<T1, T0>(arg5, arg6, 0x1::option::borrow<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position), true);
        split_fees<T0, T1>(arg0, arg1, arg3, arg7, v6, v5, arg9);
        let (v7, v8) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::remove_liquidity<T1, T0>(arg5, arg6, 0x1::option::borrow_mut<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg0.position), v1, arg8);
        let v9 = v8;
        check_migration_size<T0>(0x2::balance::value<T0>(&v9), arg4);
        let v10 = take_proposal_deposit<T0, T1>(arg0, &v4);
        new_migration<T0, T1>(arg0, 1, v4.share_bps, v4.dst_eid, v1, v2, v3, v9, v7, v10, v4.proposer)
    }

    public fun execute_token_first<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg4: &0x2::coin_registry::Currency<T0>, arg5: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg6: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg7: &0x2::deny_list::DenyList, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) : Migration<T0, T1> {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg2);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_live(arg3);
        check_vault<T0, T1>(arg0, arg1, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg6), true);
        settle_base<T0, T1>(arg0, arg4, 0x2::clock::timestamp_ms(arg8));
        let (v0, v1, v2, v3) = begin_execute<T0, T1>(arg0, arg1, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg6), arg8);
        let v4 = v0;
        let (v5, v6) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::collect_fee<T0, T1>(arg5, arg6, 0x1::option::borrow<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position), true);
        split_fees<T0, T1>(arg0, arg1, arg3, arg7, v5, v6, arg9);
        let (v7, v8) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::remove_liquidity<T0, T1>(arg5, arg6, 0x1::option::borrow_mut<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg0.position), v1, arg8);
        let v9 = v7;
        check_migration_size<T0>(0x2::balance::value<T0>(&v9), arg4);
        let v10 = take_proposal_deposit<T0, T1>(arg0, &v4);
        new_migration<T0, T1>(arg0, 1, v4.share_bps, v4.dst_eid, v1, v2, v3, v9, v8, v10, v4.proposer)
    }

    public fun expire<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg2: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg1);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_version(arg2);
        assert!(0x1::option::is_some<Proposal>(&arg0.proposal), 1515);
        assert!(0x2::clock::timestamp_ms(arg3) >= 0x1::option::borrow<Proposal>(&arg0.proposal).end_ms + 604800000, 1528);
        end_proposal<T0, T1>(arg0, 0, arg3, arg4);
    }

    public fun fee_inbox_address(arg0: 0x2::object::ID) : address {
        let v0 = FeeInboxKey{dummy_field: false};
        0x2::derived_object::derive_address<FeeInboxKey>(arg0, v0)
    }

    fun finish<T0, T1>(arg0: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg1: &mut 0x2::coin_registry::Currency<T0>, arg2: 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::factory::PoolCreationCap, arg3: 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position, arg4: bool, arg5: 0x2::coin::Coin<T0>, arg6: 0x2::coin::Coin<T1>, arg7: address, arg8: vector<u32>, arg9: vector<u64>, arg10: u64, arg11: bool, arg12: u64, arg13: u64, arg14: u64, arg15: u64, arg16: u64, arg17: u64, arg18: u128, arg19: &0x2::clock::Clock, arg20: &mut 0x2::tx_context::TxContext) : MultichainVault<T0, T1> {
        let v0 = 0x2::coin::value<T0>(&arg5);
        let v1 = 0x2::coin::value<T1>(&arg6);
        if (v0 > 0) {
            0x2::coin_registry::burn<T0>(arg1, arg5);
        } else {
            0x2::coin::destroy_zero<T0>(arg5);
        };
        if (v1 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(arg6, arg7);
        } else {
            0x2::coin::destroy_zero<T1>(arg6);
        };
        let v2 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::pool_id(&arg3);
        let v3 = 0x2::object::id<0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>>(arg0);
        let v4 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::liquidity(&arg3);
        let v5 = arg13 - v0;
        let v6 = new_vault<T0, T1>(v3, v2, arg4, 0x1::option::some<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(arg3), arg8, arg9, arg11, v4, v5, arg18, 0x2::clock::timestamp_ms(arg19), arg20);
        let v7 = PoolCapKey{dummy_field: false};
        0x2::dynamic_field::add<PoolCapKey, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::factory::PoolCreationCap>(&mut v6.id, v7, arg2);
        let v8 = if (arg11) {
            arg10
        } else {
            0
        };
        let v9 = MultichainGraduated{
            curve_id          : v3,
            pool_id           : v2,
            vault_id          : 0x2::object::id<MultichainVault<T0, T1>>(&v6),
            quote             : 0x1::type_name::into_string(0x1::type_name::get<T1>()),
            token_first       : arg4,
            remote_share_bps  : arg10,
            dst_eid           : *0x1::vector::borrow<u32>(&arg8, 0),
            dst_eids          : arg8,
            shares            : arg9,
            raised            : arg14,
            pool_quote        : arg12 - v1,
            pool_tokens       : v5,
            pending_split_bps : v8,
            creator_fee       : arg15,
            platform_fee      : arg16,
            caller_reward     : arg17,
            sqrt_price        : arg18,
            liquidity         : v4,
            burned_tokens     : v0,
            leftover_quote    : v1,
        };
        0x2::event::emit<MultichainGraduated>(v9);
        v6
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

    fun graduate_qf<T0, T1>(arg0: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg2: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg3: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Treasury, arg4: &mut 0x2::coin_registry::Currency<T0>, arg5: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg6: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::factory::Pools, arg7: u8, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) : MultichainVault<T0, T1> {
        let v0 = settle<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg7, arg9);
        let v1 = 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::math::sqrt_price_x64(0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::math::mul_div(0x2::balance::value<T1>(&v0.pool_quote), 10000 - 1, 10000), 0x2::balance::value<T0>(&v0.lp_tokens));
        let (v2, v3) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool_creator::full_range_tick_range(200);
        let Settled {
            pool_quote       : v4,
            lp_tokens        : v5,
            cap              : v6,
            dst_eids         : v7,
            shares           : v8,
            remote_share_bps : v9,
            platform         : v10,
            raised           : v11,
            creator_fee      : v12,
            platform_fee     : v13,
            caller_reward    : v14,
        } = v0;
        let v15 = v6;
        let v16 = v5;
        let v17 = v4;
        let (v18, v19, v20) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool_creator::create_pool_v3_with_creation_cap<T1, T0>(arg5, arg6, &v15, 200, v1, 0x1::string::utf8(b""), v2, v3, 0x2::coin::from_balance<T1>(v17, arg9), 0x2::coin::from_balance<T0>(v16, arg9), false, arg8, arg9);
        finish<T0, T1>(arg0, arg4, v15, v18, false, v20, v19, v10, v7, v8, v9, arg7 == 1, 0x2::balance::value<T1>(&v17), 0x2::balance::value<T0>(&v16), v11, v12, v13, v14, v1, arg8, arg9)
    }

    public fun graduate_quote_first<T0, T1>(arg0: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg2: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg3: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Treasury, arg4: &mut 0x2::coin_registry::Currency<T0>, arg5: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg6: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::factory::Pools, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg1);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_live(arg2);
        assert!(!0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qgraduation::token_first<T0, T1>(), 1506);
        0x2::transfer::share_object<MultichainVault<T0, T1>>(graduate_qf<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, 0, arg7, arg8));
    }

    public fun graduate_split_quote_first<T0, T1>(arg0: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg2: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg3: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Treasury, arg4: &mut 0x2::coin_registry::Currency<T0>, arg5: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg6: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::factory::Pools, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg1);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_live(arg2);
        assert!(!0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qgraduation::token_first<T0, T1>(), 1506);
        0x2::transfer::share_object<MultichainVault<T0, T1>>(graduate_qf<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, 1, arg7, arg8));
    }

    public fun graduate_split_token_first<T0, T1>(arg0: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg2: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg3: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Treasury, arg4: &mut 0x2::coin_registry::Currency<T0>, arg5: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg6: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::factory::Pools, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg1);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_live(arg2);
        assert!(0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qgraduation::token_first<T0, T1>(), 1506);
        0x2::transfer::share_object<MultichainVault<T0, T1>>(graduate_tf<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, 1, arg7, arg8));
    }

    fun graduate_tf<T0, T1>(arg0: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg2: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg3: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Treasury, arg4: &mut 0x2::coin_registry::Currency<T0>, arg5: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg6: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::factory::Pools, arg7: u8, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) : MultichainVault<T0, T1> {
        let v0 = settle<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg7, arg9);
        let v1 = 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::math::sqrt_price_x64(0x2::balance::value<T0>(&v0.lp_tokens), 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::math::mul_div(0x2::balance::value<T1>(&v0.pool_quote), 10000 - 1, 10000));
        let (v2, v3) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool_creator::full_range_tick_range(200);
        let Settled {
            pool_quote       : v4,
            lp_tokens        : v5,
            cap              : v6,
            dst_eids         : v7,
            shares           : v8,
            remote_share_bps : v9,
            platform         : v10,
            raised           : v11,
            creator_fee      : v12,
            platform_fee     : v13,
            caller_reward    : v14,
        } = v0;
        let v15 = v6;
        let v16 = v5;
        let v17 = v4;
        let (v18, v19, v20) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool_creator::create_pool_v3_with_creation_cap<T0, T1>(arg5, arg6, &v15, 200, v1, 0x1::string::utf8(b""), v2, v3, 0x2::coin::from_balance<T0>(v16, arg9), 0x2::coin::from_balance<T1>(v17, arg9), true, arg8, arg9);
        finish<T0, T1>(arg0, arg4, v15, v18, true, v19, v20, v10, v7, v8, v9, arg7 == 1, 0x2::balance::value<T1>(&v17), 0x2::balance::value<T0>(&v16), v11, v12, v13, v14, v1, arg8, arg9)
    }

    public fun graduate_token_first<T0, T1>(arg0: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg2: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg3: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Treasury, arg4: &mut 0x2::coin_registry::Currency<T0>, arg5: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg6: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::factory::Pools, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg1);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_live(arg2);
        assert!(0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qgraduation::token_first<T0, T1>(), 1506);
        0x2::transfer::share_object<MultichainVault<T0, T1>>(graduate_tf<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, 0, arg7, arg8));
    }

    public fun graduated_ms<T0, T1>(arg0: &MultichainVault<T0, T1>) : u64 {
        arg0.graduated_ms
    }

    public fun graduation_sqrt_price<T0, T1>(arg0: &MultichainVault<T0, T1>) : u128 {
        arg0.graduation_sqrt_price
    }

    public fun harvest_quote_first<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg5: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg6: &0x2::deny_list::DenyList, arg7: &mut 0x2::tx_context::TxContext) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg2);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_live(arg3);
        check_vault<T0, T1>(arg0, arg1, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>>(arg5), false);
        let (v0, v1) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::collect_fee<T1, T0>(arg4, arg5, 0x1::option::borrow<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position), true);
        split_fees<T0, T1>(arg0, arg1, arg3, arg6, v1, v0, arg7);
    }

    public fun harvest_token_first<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg5: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg6: &0x2::deny_list::DenyList, arg7: &mut 0x2::tx_context::TxContext) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg2);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_live(arg3);
        check_vault<T0, T1>(arg0, arg1, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg5), true);
        let (v0, v1) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::collect_fee<T0, T1>(arg4, arg5, 0x1::option::borrow<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position), true);
        split_fees<T0, T1>(arg0, arg1, arg3, arg6, v0, v1, arg7);
    }

    fun has_liquidity_on_sui<T0, T1>(arg0: &MultichainVault<T0, T1>) : bool {
        (arg0.liquidity as u256) * (10000 as u256) >= (arg0.liquidity_at_graduation as u256) * (100 as u256)
    }

    public fun has_network<T0, T1>(arg0: &MultichainVault<T0, T1>, arg1: u32) : bool {
        let v0 = &arg0.networks;
        let v1 = 0;
        let v2;
        while (v1 < 0x1::vector::length<Network>(v0)) {
            if (0x1::vector::borrow<Network>(v0, v1).eid == arg1) {
                v2 = true;
                return v2
            };
            v1 = v1 + 1;
        };
        v2 = false;
        v2
    }

    public fun has_pending_split<T0, T1>(arg0: &MultichainVault<T0, T1>) : bool {
        arg0.pending_split_liquidity > 0
    }

    public fun has_pool_creation_cap<T0, T1>(arg0: &MultichainVault<T0, T1>) : bool {
        let v0 = PoolCapKey{dummy_field: false};
        0x2::dynamic_field::exists_<PoolCapKey>(&arg0.id, v0)
    }

    public fun held_quote<T0, T1>(arg0: &MultichainVault<T0, T1>, arg1: address) : u64 {
        let v0 = HeldQuoteKey{creator: arg1};
        if (0x2::dynamic_field::exists_<HeldQuoteKey>(&arg0.id, v0)) {
            0x2::balance::value<T1>(0x2::dynamic_field::borrow<HeldQuoteKey, 0x2::balance::Balance<T1>>(&arg0.id, v0))
        } else {
            0
        }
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

    public fun info_refund_to(arg0: &MigrationInfo) : address {
        arg0.refund_to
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

    public fun is_network_proposal(arg0: &Proposal) : bool {
        arg0.share_bps == 0
    }

    public fun is_pool_deep(arg0: u128, arg1: u128) : bool {
        (arg1 as u256) * (10000 as u256) >= (arg0 as u256) * (1000 as u256)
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

    public fun launch_checkpoint<T0, T1>(arg0: &MultichainVault<T0, T1>) : (u128, u64) {
        let v0 = LaunchPriceKey{dummy_field: false};
        if (!0x2::dynamic_field::exists_<LaunchPriceKey>(&arg0.id, v0)) {
            return (0, 0)
        };
        let v1 = LaunchPriceKey{dummy_field: false};
        let v2 = 0x2::dynamic_field::borrow<LaunchPriceKey, LaunchPrice>(&arg0.id, v1);
        (v2.sqrt_price, v2.ms)
    }

    public fun launch_checkpoint_min_age_ms() : u64 {
        120000
    }

    public fun launch_deposit_info<T0>(arg0: &LaunchDeposit<T0>) : (address, u64, u64) {
        (arg0.creator, arg0.created_ms, 0x2::balance::value<0x2::sui::SUI>(&arg0.delivery))
    }

    public fun launch_deposit_required(arg0: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg1: vector<u32>, arg2: vector<u64>) : u64 {
        let v0 = 0;
        let v1 = 0;
        while (v1 < 0x1::vector::length<u32>(&arg1) && v1 < 0x1::vector::length<u64>(&arg2)) {
            v0 = v0 + deliveries_needed(*0x1::vector::borrow<u64>(&arg2, v1)) * 0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::migration_delivery(arg0, *0x1::vector::borrow<u32>(&arg1, v1));
            v1 = v1 + 1;
        };
        v0
    }

    public fun launch_deposit_sweep_ms() : u64 {
        7776000000
    }

    public fun launch_price_factor_bps() : u64 {
        12500
    }

    public fun launch_price_within(arg0: u128, arg1: u128) : bool {
        let v0 = (arg0 as u256) * (arg0 as u256);
        let v1 = (arg1 as u256) * (arg1 as u256);
        v1 * (10000 as u256) <= v0 * (12500 as u256) && v0 * (10000 as u256) <= v1 * (12500 as u256)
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

    public fun max_networks() : u64 {
        4
    }

    public fun max_release_supply_bps() : u64 {
        2000
    }

    public fun max_release_tokens(arg0: u64) : u64 {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::math::mul_div(0x1::u64::min(0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::curve::total_supply(), arg0), 2000, 10000)
    }

    public fun max_total_networks() : u64 {
        8
    }

    public fun migrated_tokens<T0, T1>(arg0: &MultichainVault<T0, T1>) : u64 {
        arg0.migrated_tokens
    }

    public fun migration_amounts<T0, T1>(arg0: &Migration<T0, T1>) : (u64, u64) {
        (0x2::balance::value<T0>(&arg0.token), 0x2::balance::value<T1>(&arg0.quote))
    }

    public fun migration_fee<T0, T1>(arg0: &Migration<T0, T1>) : u64 {
        0x2::balance::value<0x2::sui::SUI>(&arg0.fee)
    }

    public fun migration_info<T0, T1>(arg0: &Migration<T0, T1>) : MigrationInfo {
        arg0.info
    }

    public fun migrations<T0, T1>(arg0: &MultichainVault<T0, T1>) : u64 {
        arg0.migrations
    }

    public fun network_eid(arg0: &Network) : u32 {
        arg0.eid
    }

    fun network_index<T0, T1>(arg0: &MultichainVault<T0, T1>, arg1: u32) : u64 {
        let v0 = &arg0.networks;
        let v1 = 0;
        let v2;
        while (v1 < 0x1::vector::length<Network>(v0)) {
            if (0x1::vector::borrow<Network>(v0, v1).eid == arg1) {
                v2 = 0x1::option::some<u64>(v1);
                /* label 6 */
                assert!(0x1::option::is_some<u64>(&v2), 1553);
                return 0x1::option::destroy_some<u64>(v2)
            };
            v1 = v1 + 1;
        };
        v2 = 0x1::option::none<u64>();
        /* goto 6 */
    }

    public fun network_pending_liquidity(arg0: &Network) : u128 {
        arg0.pending_liquidity
    }

    public fun network_share_bps(arg0: &Network) : u64 {
        arg0.share_bps
    }

    public fun network_skipped(arg0: &Network) : bool {
        arg0.skipped
    }

    public fun networks<T0, T1>(arg0: &MultichainVault<T0, T1>) : vector<Network> {
        arg0.networks
    }

    fun new_launch_deposit<T0>(arg0: 0x2::coin::Coin<0x2::sui::SUI>, arg1: u64, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) : LaunchDeposit<T0> {
        let v0 = 0x2::coin::value<0x2::sui::SUI>(&arg0);
        assert!(v0 >= arg1, 1552);
        let v1 = LaunchDeposit<T0>{
            id         : 0x2::object::new(arg3),
            creator    : 0x2::tx_context::sender(arg3),
            created_ms : 0x2::clock::timestamp_ms(arg2),
            delivery   : 0x2::coin::into_balance<0x2::sui::SUI>(arg0),
        };
        let v2 = LaunchDepositMade{
            deposit_id : 0x2::object::id<LaunchDeposit<T0>>(&v1),
            creator    : v1.creator,
            amount     : v0,
            required   : arg1,
        };
        0x2::event::emit<LaunchDepositMade>(v2);
        v1
    }

    fun new_migration<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: u8, arg2: u64, arg3: u32, arg4: u128, arg5: u128, arg6: u64, arg7: 0x2::balance::Balance<T0>, arg8: 0x2::balance::Balance<T1>, arg9: 0x2::balance::Balance<0x2::sui::SUI>, arg10: address) : Migration<T0, T1> {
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
            refund_to      : arg10,
        };
        Migration<T0, T1>{
            info  : v2,
            token : arg7,
            quote : arg8,
            fee   : arg9,
        }
    }

    fun new_vault<T0, T1>(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: bool, arg3: 0x1::option::Option<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>, arg4: vector<u32>, arg5: vector<u64>, arg6: bool, arg7: u128, arg8: u64, arg9: u128, arg10: u64, arg11: &mut 0x2::tx_context::TxContext) : MultichainVault<T0, T1> {
        let v0 = 0x1::vector::empty<Network>();
        let v1 = 0;
        let v2 = 0;
        let v3 = 0;
        while (v3 < 0x1::vector::length<u32>(&arg4)) {
            let v4 = *0x1::vector::borrow<u64>(&arg5, v3);
            let v5 = if (arg6) {
                liquidity_share(arg7, v4)
            } else {
                0
            };
            let v6 = Network{
                eid               : *0x1::vector::borrow<u32>(&arg4, v3),
                share_bps         : v4,
                pending_liquidity : v5,
                skipped           : false,
            };
            0x1::vector::push_back<Network>(&mut v0, v6);
            v1 = v1 + v4;
            v2 = v2 + v5;
            v3 = v3 + 1;
        };
        MultichainVault<T0, T1>{
            id                      : 0x2::object::new(arg11),
            curve_id                : arg0,
            pool_id                 : arg1,
            token_first             : arg2,
            position                : arg3,
            remote_share_bps        : v1,
            dst_eid                 : *0x1::vector::borrow<u32>(&arg4, 0),
            networks                : v0,
            pending_split_liquidity : v2,
            graduated_ms            : arg10,
            split_skipped           : false,
            delivery                : 0x2::balance::zero<0x2::sui::SUI>(),
            delivery_owner          : 0x1::option::none<address>(),
            proposal_deposit        : 0x2::balance::zero<0x2::sui::SUI>(),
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

    public fun open_fee_inbox<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg2: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg1);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_live(arg2);
        let v0 = FeeInboxKey{dummy_field: false};
        assert!(!0x2::derived_object::exists<FeeInboxKey>(&arg0.id, v0), 1564);
        let v1 = 0x2::object::id<MultichainVault<T0, T1>>(arg0);
        let v2 = FeeInboxKey{dummy_field: false};
        let v3 = FeeInbox<T0, T1>{
            id       : 0x2::derived_object::claim<FeeInboxKey>(&mut arg0.id, v2),
            vault_id : v1,
        };
        let v4 = FeeInboxOpened{
            vault_id : v1,
            inbox_id : 0x2::object::id<FeeInbox<T0, T1>>(&v3),
        };
        0x2::event::emit<FeeInboxOpened>(v4);
        0x2::transfer::share_object<FeeInbox<T0, T1>>(v3);
    }

    fun open_proposal<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: u64, arg2: u32, arg3: u64, arg4: u64, arg5: u64, arg6: &0x2::tx_context::TxContext) : Proposal {
        arg0.proposals = arg0.proposals + 1;
        let v0 = Proposal{
            id        : arg0.proposals,
            proposer  : 0x2::tx_context::sender(arg6),
            share_bps : arg1,
            dst_eid   : arg2,
            start_ms  : arg5,
            end_ms    : arg5 + 259200000,
            base      : veto_base(arg3, arg4, arg0.bridged_out),
        };
        arg0.proposal = 0x1::option::some<Proposal>(v0);
        arg0.vetoed = 0;
        v0
    }

    fun pass_creator_half<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg2: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg3: &0x2::deny_list::DenyList, arg4: 0x2::balance::Balance<T0>, arg5: 0x2::balance::Balance<T1>, arg6: &mut 0x2::tx_context::TxContext) : u64 {
        let v0 = 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::creator<T0, T1>(arg1);
        let v1 = if (0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::curve_fee_mode<T0>(arg2) > 0) {
            0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::add_creator_fee<T0, T1>(arg1, arg5);
            0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::split_token_fees<T0, T1>(arg1, arg4)
        } else {
            pay_creator<T0, T1>(arg0, arg3, v0, arg5, arg6);
            arg4
        };
        let v2 = v1;
        let v3 = 0x2::balance::value<T0>(&v2);
        if (v3 > 0) {
            send<T0>(v2, v0, arg6);
        } else {
            0x2::balance::destroy_zero<T0>(v2);
        };
        v3
    }

    fun pass_remote<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &FeeInbox<T0, T1>, arg2: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg3: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg4: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg5: &0x2::deny_list::DenyList, arg6: 0x2::balance::Balance<T0>, arg7: 0x2::balance::Balance<T1>, arg8: &mut 0x2::tx_context::TxContext) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg3);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_live(arg4);
        assert!(arg1.vault_id == 0x2::object::id<MultichainVault<T0, T1>>(arg0), 1565);
        assert!(arg0.curve_id == 0x2::object::id<0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>>(arg2), 1507);
        let v0 = pass_creator_half<T0, T1>(arg0, arg2, arg4, arg5, arg6, arg7, arg8);
        let v1 = RemoteFeesPassed{
            vault_id          : 0x2::object::id<MultichainVault<T0, T1>>(arg0),
            quote             : 0x2::balance::value<T1>(&arg7),
            tokens            : 0x2::balance::value<T0>(&arg6),
            tokens_to_creator : v0,
        };
        0x2::event::emit<RemoteFeesPassed>(v1);
    }

    public fun pass_remote_quote<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &mut FeeInbox<T0, T1>, arg2: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg3: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg4: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg5: &0x2::deny_list::DenyList, arg6: 0x2::transfer::Receiving<0x2::coin::Coin<T1>>, arg7: &mut 0x2::tx_context::TxContext) {
        pass_remote<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, 0x2::balance::zero<T0>(), 0x2::coin::into_balance<T1>(0x2::transfer::public_receive<0x2::coin::Coin<T1>>(&mut arg1.id, arg6)), arg7);
    }

    public fun pass_remote_tokens<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &mut FeeInbox<T0, T1>, arg2: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg3: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg4: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg5: &0x2::deny_list::DenyList, arg6: 0x2::transfer::Receiving<0x2::coin::Coin<T0>>, arg7: &mut 0x2::tx_context::TxContext) {
        pass_remote<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, 0x2::coin::into_balance<T0>(0x2::transfer::public_receive<0x2::coin::Coin<T0>>(&mut arg1.id, arg6)), 0x2::balance::zero<T1>(), arg7);
    }

    fun pay_creator<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x2::deny_list::DenyList, arg2: address, arg3: 0x2::balance::Balance<T1>, arg4: &mut 0x2::tx_context::TxContext) {
        if (0x2::balance::value<T1>(&arg3) == 0 || !0x2::coin::deny_list_v2_contains_current_epoch<T1>(arg1, arg2, arg4)) {
            send<T1>(arg3, arg2, arg4);
            return
        };
        let v0 = CreatorQuoteHeld{
            vault_id : 0x2::object::id<MultichainVault<T0, T1>>(arg0),
            creator  : arg2,
            amount   : 0x2::balance::value<T1>(&arg3),
            claimed  : false,
        };
        0x2::event::emit<CreatorQuoteHeld>(v0);
        let v1 = HeldQuoteKey{creator: arg2};
        if (0x2::dynamic_field::exists_<HeldQuoteKey>(&arg0.id, v1)) {
            0x2::balance::join<T1>(0x2::dynamic_field::borrow_mut<HeldQuoteKey, 0x2::balance::Balance<T1>>(&mut arg0.id, v1), arg3);
        } else {
            0x2::dynamic_field::add<HeldQuoteKey, 0x2::balance::Balance<T1>>(&mut arg0.id, v1, arg3);
        };
    }

    fun pending_amounts<T0, T1, T2, T3>(arg0: &MultichainVault<T0, T1>, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, T3>, arg2: u32, arg3: bool) : (u64, u64) {
        let (v0, v1) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::tick_range(0x1::option::borrow<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position));
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::clmm_math::get_amount_by_liquidity(v0, v1, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_tick_index<T2, T3>(arg1), 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T2, T3>(arg1), 0x1::vector::borrow<Network>(&arg0.networks, network_index<T0, T1>(arg0, arg2)).pending_liquidity, arg3)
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

    public fun pending_split_liquidity_of<T0, T1>(arg0: &MultichainVault<T0, T1>, arg1: u32) : u128 {
        0x1::vector::borrow<Network>(&arg0.networks, network_index<T0, T1>(arg0, arg1)).pending_liquidity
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

    public fun proposal_deposit<T0, T1>(arg0: &MultichainVault<T0, T1>) : u64 {
        0x2::balance::value<0x2::sui::SUI>(&arg0.proposal_deposit)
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

    public fun propose_add_network<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg4: &0x2::coin_registry::Currency<T0>, arg5: u32, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        let v0 = 0x2::clock::timestamp_ms(arg6);
        check_can_propose<T0, T1>(arg0, arg1, arg2, arg3, v0, arg7);
        assert!(0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::is_migration_destination(arg3, arg5), 1514);
        assert!(!has_network<T0, T1>(arg0, arg5), 1561);
        assert!(0x1::vector::length<Network>(&arg0.networks) < 8, 1562);
        let v1 = current_supply<T0>(arg4);
        let v2 = 0x1::u64::max(tokens_in_position<T0, T1>(arg0), checkpoint_position_tokens<T0, T1>(arg0, v0));
        let v3 = held_tokens<T0, T1>(arg0);
        let v4 = open_proposal<T0, T1>(arg0, 0, arg5, v1, v2 + v3, v0, arg7);
        let v5 = NetworkProposed{
            vault_id     : 0x2::object::id<MultichainVault<T0, T1>>(arg0),
            proposal_id  : v4.id,
            proposer     : v4.proposer,
            eid          : arg5,
            end_ms       : v4.end_ms,
            base         : v4.base,
            supply       : v1,
            in_position  : v2,
            bridged_out  : arg0.bridged_out,
            held_returns : v3,
        };
        0x2::event::emit<NetworkProposed>(v5);
    }

    fun propose_inner<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg4: &0x2::coin_registry::Currency<T0>, arg5: u64, arg6: u32, arg7: 0x2::coin::Coin<0x2::sui::SUI>, arg8: u64, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        let v0 = 0x2::clock::timestamp_ms(arg9);
        check_can_propose<T0, T1>(arg0, arg1, arg2, arg3, v0, arg10);
        assert!(is_valid_migration_share(arg5), 1513);
        assert!(has_network<T0, T1>(arg0, arg6) && 0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::is_migration_destination(arg3, arg6), 1514);
        assert!(0x2::coin::value<0x2::sui::SUI>(&arg7) >= 0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::migration_delivery(arg3, arg6), 1552);
        assert!(has_liquidity_on_sui<T0, T1>(arg0) && liquidity_share(arg0.liquidity, arg5) > 0, 1522);
        let v1 = 0x2::coin_registry::total_supply<T0>(arg4);
        assert!(0x1::option::is_some<u64>(&v1), 1525);
        let v2 = 0x1::option::destroy_some<u64>(v1);
        let v3 = 0x1::u64::max(tokens_in_position<T0, T1>(arg0), checkpoint_position_tokens<T0, T1>(arg0, v0));
        assert!(is_migration_size_ok(0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::math::mul_div(0x1::u64::max(v3, arg8), arg5, 10000), v2), 1537);
        let v4 = held_tokens<T0, T1>(arg0);
        let v5 = open_proposal<T0, T1>(arg0, arg5, arg6, v2, v3 + v4, v0, arg10);
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.proposal_deposit, 0x2::coin::into_balance<0x2::sui::SUI>(arg7));
        let v6 = ProposalDeposit{
            vault_id    : 0x2::object::id<MultichainVault<T0, T1>>(arg0),
            proposal_id : v5.id,
            kind        : 0,
            amount      : 0x2::coin::value<0x2::sui::SUI>(&arg7),
            to          : v5.proposer,
        };
        0x2::event::emit<ProposalDeposit>(v6);
        let v7 = MigrationProposed{
            vault_id     : 0x2::object::id<MultichainVault<T0, T1>>(arg0),
            proposal_id  : v5.id,
            proposer     : v5.proposer,
            share_bps    : arg5,
            dst_eid      : arg6,
            end_ms       : v5.end_ms,
            base         : v5.base,
            supply       : v2,
            in_position  : v3,
            bridged_out  : arg0.bridged_out,
            held_returns : v4,
        };
        0x2::event::emit<MigrationProposed>(v7);
    }

    public fun propose_quote_first<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg4: &0x2::coin_registry::Currency<T0>, arg5: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg6: u64, arg7: u32, arg8: 0x2::coin::Coin<0x2::sui::SUI>, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        check_pool<T0, T1>(arg0, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>>(arg5), false);
        let v0 = spot_position_tokens<T0, T1, T1, T0>(arg0, arg5, false);
        propose_inner<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg6, arg7, arg8, v0, arg9, arg10);
    }

    public fun propose_token_first<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg4: &0x2::coin_registry::Currency<T0>, arg5: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg6: u64, arg7: u32, arg8: 0x2::coin::Coin<0x2::sui::SUI>, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        check_pool<T0, T1>(arg0, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg5), true);
        let v0 = spot_position_tokens<T0, T1, T0, T1>(arg0, arg5, true);
        propose_inner<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg6, arg7, arg8, v0, arg9, arg10);
    }

    public fun receive_delivery_refund<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg2: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg3: 0x2::transfer::Receiving<0x2::coin::Coin<0x2::sui::SUI>>) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg1);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_live(arg2);
        let v0 = 0x2::coin::into_balance<0x2::sui::SUI>(0x2::transfer::public_receive<0x2::coin::Coin<0x2::sui::SUI>>(&mut arg0.id, arg3));
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.delivery, v0);
        let v1 = DeliveryMoved{
            vault_id   : 0x2::object::id<MultichainVault<T0, T1>>(arg0),
            kind       : 1,
            amount     : 0x2::balance::value<0x2::sui::SUI>(&v0),
            to         : 0x2::object::id_address<MultichainVault<T0, T1>>(arg0),
            pool_after : 0x2::balance::value<0x2::sui::SUI>(&arg0.delivery),
        };
        0x2::event::emit<DeliveryMoved>(v1);
    }

    public fun receive_quote_to_reserve<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg2: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg3: 0x2::transfer::Receiving<0x2::coin::Coin<T1>>) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg1);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_live(arg2);
        let v0 = 0x2::coin::into_balance<T1>(0x2::transfer::public_receive<0x2::coin::Coin<T1>>(&mut arg0.id, arg3));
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

    public fun receive_token_to_reserve<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg2: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg3: 0x2::transfer::Receiving<0x2::coin::Coin<T0>>) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg1);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_live(arg2);
        let v0 = 0x2::coin::into_balance<T0>(0x2::transfer::public_receive<0x2::coin::Coin<T0>>(&mut arg0.id, arg3));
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

    fun record_checkpoint<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg2: u128, arg3: u128, arg4: u128, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        let v0 = 0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::migration_keeper(arg1);
        assert!(0x1::option::is_some<address>(&v0) && *0x1::option::borrow<address>(&v0) == 0x2::tx_context::sender(arg6), 1536);
        write_checkpoint<T0, T1>(arg0, arg2, arg3, arg4, arg5);
    }

    public fun refund_delivery<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg4: &mut 0x2::tx_context::TxContext) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg2);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_version(arg3);
        assert!(arg0.curve_id == 0x2::object::id<0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>>(arg1), 1507);
        assert!(arg0.pending_split_liquidity == 0, 1555);
        let v0 = 0x2::balance::value<0x2::sui::SUI>(&arg0.delivery);
        assert!(v0 > 0, 1556);
        let v1 = if (0x1::option::is_some<address>(&arg0.delivery_owner)) {
            *0x1::option::borrow<address>(&arg0.delivery_owner)
        } else {
            0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::creator<T0, T1>(arg1)
        };
        0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::withdraw_all<0x2::sui::SUI>(&mut arg0.delivery), arg4), v1);
        let v2 = DeliveryMoved{
            vault_id   : 0x2::object::id<MultichainVault<T0, T1>>(arg0),
            kind       : 2,
            amount     : v0,
            to         : v1,
            pool_after : 0,
        };
        0x2::event::emit<DeliveryMoved>(v2);
    }

    fun refund_proposal_deposit<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &Proposal, arg2: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::balance::value<0x2::sui::SUI>(&arg0.proposal_deposit);
        let v1 = ProposalDeposit{
            vault_id    : 0x2::object::id<MultichainVault<T0, T1>>(arg0),
            proposal_id : arg1.id,
            kind        : 2,
            amount      : v0,
            to          : arg1.proposer,
        };
        0x2::event::emit<ProposalDeposit>(v1);
        if (v0 == 0) {
            return
        };
        0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::withdraw_all<0x2::sui::SUI>(&mut arg0.proposal_deposit), arg2), arg1.proposer);
    }

    public fun reject<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg4: &0x2::coin_registry::Currency<T0>, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg2);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_version(arg3);
        assert!(arg0.curve_id == 0x2::object::id<0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>>(arg1), 1507);
        check_creator<T0, T1>(arg0, arg1);
        settle_base<T0, T1>(arg0, arg4, 0x2::clock::timestamp_ms(arg5));
        assert!(arg0.vetoed > 0, 1531);
        let v0 = *0x1::option::borrow<Proposal>(&arg0.proposal);
        let v1 = close_vote<T0, T1>(arg0, arg5);
        assert!(0x1::option::is_none<Proposal>(&v1), 1521);
        refund_proposal_deposit<T0, T1>(arg0, &v0, arg6);
    }

    public fun release_launch_quote_first<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg4: &0x2::coin_registry::Currency<T0>, arg5: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg6: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg7: u32, arg8: u128, arg9: u128, arg10: &0x2::deny_list::DenyList, arg11: &0x2::clock::Clock, arg12: &mut 0x2::tx_context::TxContext) : Migration<T0, T1> {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg2);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_live(arg3);
        check_vault<T0, T1>(arg0, arg1, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>>(arg6), false);
        check_pool_depth<T0, T1>(arg0, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::liquidity<T1, T0>(arg6));
        let (_, v1) = pending_amounts<T0, T1, T1, T0>(arg0, arg6, arg7, true);
        let v2 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T1, T0>(arg6);
        check_launch_price<T0, T1>(arg0, arg3, v2, arg8, arg9, arg11, arg12);
        let (v3, v4, v5) = take_pending<T0, T1>(arg0, arg3, arg7, v1, max_release_tokens(current_supply<T0>(arg4)));
        let (v6, v7) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::collect_fee<T1, T0>(arg5, arg6, 0x1::option::borrow<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position), true);
        split_fees<T0, T1>(arg0, arg1, arg3, arg10, v7, v6, arg12);
        let (v8, v9) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::remove_liquidity<T1, T0>(arg5, arg6, 0x1::option::borrow_mut<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg0.position), v4, arg11);
        let v10 = 0x2::object::id_address<MultichainVault<T0, T1>>(arg0);
        new_migration<T0, T1>(arg0, 0, v3, arg7, v4, v2, 0x2::clock::timestamp_ms(arg11), v9, v8, v5, v10)
    }

    public fun release_launch_token_first<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg4: &0x2::coin_registry::Currency<T0>, arg5: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg6: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg7: u32, arg8: u128, arg9: u128, arg10: &0x2::deny_list::DenyList, arg11: &0x2::clock::Clock, arg12: &mut 0x2::tx_context::TxContext) : Migration<T0, T1> {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg2);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_live(arg3);
        check_vault<T0, T1>(arg0, arg1, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg6), true);
        check_pool_depth<T0, T1>(arg0, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::liquidity<T0, T1>(arg6));
        let (v0, _) = pending_amounts<T0, T1, T0, T1>(arg0, arg6, arg7, true);
        let v2 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg6);
        check_launch_price<T0, T1>(arg0, arg3, v2, arg8, arg9, arg11, arg12);
        let (v3, v4, v5) = take_pending<T0, T1>(arg0, arg3, arg7, v0, max_release_tokens(current_supply<T0>(arg4)));
        let (v6, v7) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::collect_fee<T0, T1>(arg5, arg6, 0x1::option::borrow<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position), true);
        split_fees<T0, T1>(arg0, arg1, arg3, arg10, v6, v7, arg12);
        let (v8, v9) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::remove_liquidity<T0, T1>(arg5, arg6, 0x1::option::borrow_mut<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg0.position), v4, arg11);
        let v10 = 0x2::object::id_address<MultichainVault<T0, T1>>(arg0);
        new_migration<T0, T1>(arg0, 0, v3, arg7, v4, v2, 0x2::clock::timestamp_ms(arg11), v8, v9, v5, v10)
    }

    public fun release_liquidity(arg0: u128, arg1: u64, arg2: u64) : u128 {
        if ((arg1 as u128) * (10000 as u128) <= (arg2 as u128) * ((10000 + 1000) as u128)) {
            return arg0
        };
        0x1::u128::min((((arg0 as u256) * (arg2 as u256) / (arg1 as u256)) as u128), arg0 - (((arg0 as u256) * (1000 as u256) / (10000 as u256)) as u128))
    }

    public fun release_split_quote_first<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg4: &0x2::coin_registry::Currency<T0>, arg5: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg6: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg7: u32, arg8: &0x2::deny_list::DenyList, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) : Migration<T0, T1> {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg2);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_live(arg3);
        check_vault<T0, T1>(arg0, arg1, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>>(arg6), false);
        let (_, v1) = pending_amounts<T0, T1, T1, T0>(arg0, arg6, arg7, true);
        let (v2, v3, v4, v5, v6) = begin_release<T0, T1>(arg0, arg3, arg7, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T1, T0>(arg6), v1, max_release_tokens(current_supply<T0>(arg4)), arg9);
        let (v7, v8) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::collect_fee<T1, T0>(arg5, arg6, 0x1::option::borrow<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position), true);
        split_fees<T0, T1>(arg0, arg1, arg3, arg8, v8, v7, arg10);
        let (v9, v10) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::remove_liquidity<T1, T0>(arg5, arg6, 0x1::option::borrow_mut<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg0.position), v3, arg9);
        let v11 = 0x2::object::id_address<MultichainVault<T0, T1>>(arg0);
        new_migration<T0, T1>(arg0, 0, v2, arg7, v3, v4, v5, v10, v9, v6, v11)
    }

    public fun release_split_token_first<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg4: &0x2::coin_registry::Currency<T0>, arg5: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg6: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg7: u32, arg8: &0x2::deny_list::DenyList, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) : Migration<T0, T1> {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg2);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_live(arg3);
        check_vault<T0, T1>(arg0, arg1, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg6), true);
        let (v0, _) = pending_amounts<T0, T1, T0, T1>(arg0, arg6, arg7, true);
        let (v2, v3, v4, v5, v6) = begin_release<T0, T1>(arg0, arg3, arg7, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg6), v0, max_release_tokens(current_supply<T0>(arg4)), arg9);
        let (v7, v8) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::collect_fee<T0, T1>(arg5, arg6, 0x1::option::borrow<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position), true);
        split_fees<T0, T1>(arg0, arg1, arg3, arg8, v7, v8, arg10);
        let (v9, v10) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::remove_liquidity<T0, T1>(arg5, arg6, 0x1::option::borrow_mut<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg0.position), v3, arg9);
        let v11 = 0x2::object::id_address<MultichainVault<T0, T1>>(arg0);
        new_migration<T0, T1>(arg0, 0, v2, arg7, v3, v4, v5, v9, v10, v6, v11)
    }

    public fun remote_share_bps<T0, T1>(arg0: &MultichainVault<T0, T1>) : u64 {
        arg0.remote_share_bps
    }

    public fun report_bridged_out<T0, T1, T2: drop>(arg0: &mut MultichainVault<T0, T1>, arg1: T2, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg4: u64, arg5: &0x2::clock::Clock) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg2);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_version(arg3);
        assert!(0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::is_bridge_reporter<T2>(arg3), 1524);
        write_bridged_out<T0, T1>(arg0, arg4, 1, arg5);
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

    fun send<T0>(arg0: 0x2::balance::Balance<T0>, arg1: address, arg2: &mut 0x2::tx_context::TxContext) {
        if (0x2::balance::value<T0>(&arg0) > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(arg0, arg2), arg1);
        } else {
            0x2::balance::destroy_zero<T0>(arg0);
        };
    }

    public fun set_bridged_out<T0, T1>(arg0: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::AdminCap, arg1: &mut MultichainVault<T0, T1>, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg4: u64, arg5: &0x2::clock::Clock) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg2);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_version(arg3);
        write_bridged_out<T0, T1>(arg1, arg4, 0, arg5);
    }

    fun settle<T0, T1>(arg0: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg2: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg3: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Treasury, arg4: &mut 0x2::coin_registry::Currency<T0>, arg5: u8, arg6: &mut 0x2::tx_context::TxContext) : Settled<T0, T1> {
        let (v0, v1, v2) = check_graduation<T0, T1>(arg0, arg2, arg5);
        let v3 = MVaultAuth{dummy_field: false};
        let (v4, v5, v6, v7, v8, v9, v10) = 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::mc_settle<T0, T1, MVaultAuth>(v3, arg0, arg1, arg3, arg4);
        let v11 = v7;
        let v12 = v5;
        let v13 = v4;
        let v14 = 0x2::balance::value<T1>(&v11);
        if (v14 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(0x2::coin::from_balance<T1>(v11, arg6), 0x2::tx_context::sender(arg6));
        } else {
            0x2::balance::destroy_zero<T1>(v11);
        };
        let (v15, v16) = 0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::bot_terms<T0>(arg2);
        let v17 = 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::math::mul_div(v8, v16, 10000);
        let v18 = 0x2::balance::value<T0>(&v12) - 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::curve::lp_supply();
        if (v17 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(0x2::coin::from_balance<T1>(0x2::balance::split<T1>(&mut v13, v17), arg6), v15);
        };
        if (v18 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut v12, v18), arg6), v15);
        };
        let v19 = BotStockPaid{
            curve_id  : 0x2::object::id<0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>>(arg0),
            recipient : v15,
            quote     : v17,
            tokens    : v18,
        };
        0x2::event::emit<BotStockPaid>(v19);
        Settled<T0, T1>{
            pool_quote       : v13,
            lp_tokens        : v12,
            cap              : v6,
            dst_eids         : v0,
            shares           : v1,
            remote_share_bps : v2,
            platform         : 0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::platform_recipient_or_abort(arg2),
            raised           : v8,
            creator_fee      : v9,
            platform_fee     : v10,
            caller_reward    : v14,
        }
    }

    fun settle_base<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x2::coin_registry::Currency<T0>, arg2: u64) {
        assert!(0x1::option::is_some<Proposal>(&arg0.proposal), 1515);
        let v0 = 0x2::coin_registry::total_supply<T0>(arg1);
        if (0x1::option::is_none<u64>(&v0)) {
            return
        };
        let v1 = veto_base(0x1::option::destroy_some<u64>(v0), 0x1::u64::max(tokens_in_position<T0, T1>(arg0), checkpoint_position_tokens<T0, T1>(arg0, arg2)) + held_tokens<T0, T1>(arg0), arg0.bridged_out);
        let v2 = 0x1::option::borrow_mut<Proposal>(&mut arg0.proposal);
        if (v1 < v2.base) {
            v2.base = v1;
        };
    }

    fun skip_network<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: u64) {
        let v0 = 0x1::vector::borrow_mut<Network>(&mut arg0.networks, arg1);
        v0.pending_liquidity = 0;
        v0.skipped = true;
        arg0.pending_split_liquidity = arg0.pending_split_liquidity - v0.pending_liquidity;
        arg0.split_skipped = true;
    }

    fun split_fees<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &mut 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg2: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg3: &0x2::deny_list::DenyList, arg4: 0x2::balance::Balance<T0>, arg5: 0x2::balance::Balance<T1>, arg6: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::platform_recipient_or_abort(arg2);
        let v1 = 0x2::balance::value<T1>(&arg5) - 0x2::balance::value<T1>(&arg5) / 2;
        let v2 = 0x2::balance::split<T1>(&mut arg5, v1);
        let v3 = 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::math::mul_div(v1, 1000, 10000);
        let v4 = 0x2::tx_context::sender(arg6);
        send<T1>(0x2::balance::split<T1>(&mut v2, v3), v4, arg6);
        send<T1>(v2, v0, arg6);
        let v5 = 0x2::balance::value<T0>(&arg4) / 2;
        if (v5 > 0) {
            send<T0>(0x2::balance::split<T0>(&mut arg4, v5), v0, arg6);
        };
        let v6 = pass_creator_half<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6);
        let v7 = MultichainHarvested{
            vault_id           : 0x2::object::id<MultichainVault<T0, T1>>(arg0),
            quote_to_creator   : 0x2::balance::value<T1>(&arg5),
            quote_to_platform  : v1 - v3,
            caller_reward      : v3,
            tokens_to_creator  : v6,
            tokens_to_platform : v5,
        };
        0x2::event::emit<MultichainHarvested>(v7);
    }

    public fun split_skipped<T0, T1>(arg0: &MultichainVault<T0, T1>) : bool {
        arg0.split_skipped
    }

    fun spot_position_tokens<T0, T1, T2, T3>(arg0: &MultichainVault<T0, T1>, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, T3>, arg2: bool) : u64 {
        if (arg0.liquidity == 0 || 0x1::option::is_none<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position)) {
            return 0
        };
        let (v0, v1) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::tick_range(0x1::option::borrow<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position));
        let (v2, v3) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::clmm_math::get_amount_by_liquidity(v0, v1, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_tick_index<T2, T3>(arg1), 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T2, T3>(arg1), arg0.liquidity, true);
        if (arg2) {
            v2
        } else {
            v3
        }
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

    public fun sweep_launch_deposit<T0, T1>(arg0: LaunchDeposit<T0>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::QCurve<T0, T1>, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg2);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_live(arg3);
        assert!(0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::is_multichain<T0, T1>(arg1), 1504);
        assert!(0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::qcurve::status<T0, T1>(arg1) == 0 && 0x2::clock::timestamp_ms(arg4) >= arg0.created_ms + 7776000000, 1554);
        let LaunchDeposit {
            id         : v0,
            creator    : _,
            created_ms : _,
            delivery   : v3,
        } = arg0;
        let v4 = v3;
        let v5 = v0;
        let v6 = LaunchDepositClosed{
            deposit_id : 0x2::object::uid_to_inner(&v5),
            kind       : 1,
            amount     : 0x2::balance::value<0x2::sui::SUI>(&v4),
        };
        0x2::event::emit<LaunchDepositClosed>(v6);
        0x2::object::delete(v5);
        if (0x2::balance::value<0x2::sui::SUI>(&v4) > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(v4, arg5), 0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::platform_recipient_or_abort(arg3));
        } else {
            0x2::balance::destroy_zero<0x2::sui::SUI>(v4);
        };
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

    fun take_pending<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg2: u32, arg3: u64, arg4: u64) : (u64, u128, 0x2::balance::Balance<0x2::sui::SUI>) {
        let v0 = network_index<T0, T1>(arg0, arg2);
        let v1 = 0x1::vector::borrow<Network>(&arg0.networks, v0).pending_liquidity;
        assert!(v1 > 0, 1540);
        let v2 = release_liquidity(v1, arg3, arg4);
        assert!(v2 > 0, 1522);
        let v3 = 0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::migration_delivery(arg1, arg2);
        assert!(0x2::balance::value<0x2::sui::SUI>(&arg0.delivery) >= v3, 1552);
        arg0.liquidity = arg0.liquidity - v2;
        0x1::vector::borrow_mut<Network>(&mut arg0.networks, v0).pending_liquidity = v1 - v2;
        arg0.pending_split_liquidity = arg0.pending_split_liquidity - v2;
        let v4 = LaunchShareReleased{
            vault_id      : 0x2::object::id<MultichainVault<T0, T1>>(arg0),
            dst_eid       : arg2,
            liquidity     : v2,
            pending_after : v1 - v2,
            fee           : v3,
        };
        0x2::event::emit<LaunchShareReleased>(v4);
        ((((v2 as u256) * (10000 as u256) / (arg0.liquidity_at_graduation as u256)) as u64), v2, 0x2::balance::split<0x2::sui::SUI>(&mut arg0.delivery, v3))
    }

    fun take_proposal_deposit<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &Proposal) : 0x2::balance::Balance<0x2::sui::SUI> {
        let v0 = 0x2::balance::withdraw_all<0x2::sui::SUI>(&mut arg0.proposal_deposit);
        let v1 = ProposalDeposit{
            vault_id    : 0x2::object::id<MultichainVault<T0, T1>>(arg0),
            proposal_id : arg1.id,
            kind        : 1,
            amount      : 0x2::balance::value<0x2::sui::SUI>(&v0),
            to          : arg1.proposer,
        };
        0x2::event::emit<ProposalDeposit>(v1);
        v0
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

    public fun top_up_delivery<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg2: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg3: 0x2::coin::Coin<0x2::sui::SUI>, arg4: &0x2::tx_context::TxContext) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg1);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_live(arg2);
        let v0 = 0x2::coin::value<0x2::sui::SUI>(&arg3);
        assert!(v0 > 0, 1518);
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.delivery, 0x2::coin::into_balance<0x2::sui::SUI>(arg3));
        let v1 = DeliveryMoved{
            vault_id   : 0x2::object::id<MultichainVault<T0, T1>>(arg0),
            kind       : 0,
            amount     : v0,
            to         : 0x2::tx_context::sender(arg4),
            pool_after : 0x2::balance::value<0x2::sui::SUI>(&arg0.delivery),
        };
        0x2::event::emit<DeliveryMoved>(v1);
    }

    public fun unpack_migration<T0, T1, T2: drop>(arg0: Migration<T0, T1>, arg1: T2, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig) : (MigrationInfo, 0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>, 0x2::balance::Balance<0x2::sui::SUI>) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg2);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_live(arg3);
        assert!(0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::is_migration_dispatcher<T2>(arg3), 1523);
        let Migration {
            info  : v0,
            token : v1,
            quote : v2,
            fee   : v3,
        } = arg0;
        let v4 = v2;
        let v5 = v1;
        let v6 = v0;
        let v7 = MigrationUnpacked{
            vault_id     : v6.vault_id,
            migration_id : v6.migration_id,
            dst_eid      : v6.dst_eid,
            dispatcher   : 0x1::type_name::into_string(0x1::type_name::with_original_ids<T2>()),
            token_amount : 0x2::balance::value<T0>(&v5),
            quote_amount : 0x2::balance::value<T1>(&v4),
        };
        0x2::event::emit<MigrationUnpacked>(v7);
        (v6, v5, v4, v3)
    }

    public fun unveto<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg2: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg1);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_version(arg2);
        let v0 = 0x2::tx_context::sender(arg4);
        assert!(0x2::table::contains<address, VetoEntry>(&arg0.vetoes, v0), 1519);
        let v1 = 0x2::table::remove<address, VetoEntry>(&mut arg0.vetoes, v0);
        let v2 = 0x2::clock::timestamp_ms(arg3);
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
        0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg0.veto_balance, v1.amount), arg4)
    }

    public fun veto<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg2: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg3: 0x2::coin::Coin<T0>, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::assert_version(arg1);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::assert_version(arg2);
        assert!(0x1::option::is_some<Proposal>(&arg0.proposal), 1515);
        let v0 = *0x1::option::borrow<Proposal>(&arg0.proposal);
        let v1 = 0x2::clock::timestamp_ms(arg4);
        assert!(v1 < v0.end_ms, 1516);
        assert!(v1 < v0.end_ms - 43200000, 1548);
        let v2 = 0x2::coin::value<T0>(&arg3);
        0x2::balance::join<T0>(&mut arg0.veto_balance, 0x2::coin::into_balance<T0>(arg3));
        let v3 = 0x2::tx_context::sender(arg5);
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

    fun write_checkpoint<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: u128, arg2: u128, arg3: u128, arg4: &0x2::clock::Clock) {
        assert!(arg1 >= arg2 && arg1 <= arg3, 1539);
        let v0 = 0x2::clock::timestamp_ms(arg4);
        arg0.checkpoint_sqrt_price = arg1;
        arg0.checkpoint_ms = v0;
        let v1 = PriceCheckpoint{
            vault_id     : 0x2::object::id<MultichainVault<T0, T1>>(arg0),
            sqrt_price   : arg1,
            timestamp_ms : v0,
        };
        0x2::event::emit<PriceCheckpoint>(v1);
    }

    fun write_launch_checkpoint<T0, T1>(arg0: &mut MultichainVault<T0, T1>, arg1: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg2: u128, arg3: u128, arg4: u128, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        let v0 = 0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::migration_keeper(arg1);
        assert!(0x1::option::is_some<address>(&v0) && *0x1::option::borrow<address>(&v0) == 0x2::tx_context::sender(arg6), 1536);
        assert!(arg0.pending_split_liquidity > 0, 1540);
        assert!(arg2 >= arg3 && arg2 <= arg4, 1539);
        let v1 = 0x2::clock::timestamp_ms(arg5);
        let v2 = LaunchPriceKey{dummy_field: false};
        if (0x2::dynamic_field::exists_<LaunchPriceKey>(&arg0.id, v2)) {
            let v3 = LaunchPriceKey{dummy_field: false};
            0x2::dynamic_field::remove<LaunchPriceKey, LaunchPrice>(&mut arg0.id, v3);
        };
        let v4 = LaunchPriceKey{dummy_field: false};
        let v5 = LaunchPrice{
            sqrt_price : arg2,
            ms         : v1,
        };
        0x2::dynamic_field::add<LaunchPriceKey, LaunchPrice>(&mut arg0.id, v4, v5);
        let v6 = LaunchPriceCheckpoint{
            vault_id     : 0x2::object::id<MultichainVault<T0, T1>>(arg0),
            sqrt_price   : arg2,
            timestamp_ms : v1,
        };
        0x2::event::emit<LaunchPriceCheckpoint>(v6);
    }

    // decompiled from Move bytecode v7
}

