module 0x738b7d0de1fec440745065e332dd9837869939363e6c3e82b0fdf9352e62d33e::strategy {
    struct AdminCap has store, key {
        id: 0x2::object::UID,
    }

    struct KeeperCap has store, key {
        id: 0x2::object::UID,
        vault: 0x2::object::ID,
        epoch: u64,
    }

    struct GuardianCap has store, key {
        id: 0x2::object::UID,
        vault: 0x2::object::ID,
    }

    struct Params has copy, drop, store {
        tvl_cap: u64,
        entry_fee_bps: u64,
        exit_fee_bps: u64,
        perf_fee_bps: u64,
        target_ltv_bps: u64,
        max_ltv_bps: u64,
        borrow_fee_bps: u64,
        swap_slippage_bps: u64,
        max_net_bps: u64,
        debt_cap: u64,
        min_dest_rate_bps: u64,
        op_dust: u64,
        max_daily_loss_bps: u64,
        max_cum_loss_bps: u64,
    }

    struct Strategy<phantom T0, phantom T1, phantom T2> has key {
        id: 0x2::object::UID,
        version: u64,
        venue: u8,
        shares: 0x2::coin::TreasuryCap<T2>,
        dead_shares: 0x2::balance::Balance<T2>,
        obligation_key: 0x1::option::Option<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::ObligationKey>,
        navi_cap: 0x1::option::Option<0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::account::AccountCap>,
        fluid: 0x2::balance::Balance<0xc63078660d7e3ed001e565b8bd7e2e6eb7313ef809051165cda901621e1db842::lending_state::FToken<T1>>,
        ids: Ids,
        ve_key: 0x1::option::Option<0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::VeScaKey>,
        decimals_a: u8,
        decimals_d: u8,
        pending: 0x2::balance::Balance<T0>,
        buffer: 0x2::balance::Balance<T0>,
        idle_d: 0x2::balance::Balance<T1>,
        claim_pool: 0x2::balance::Balance<T0>,
        escrow: 0x2::balance::Balance<T2>,
        queue: Queue,
        hwm_price: u128,
        fee_recipient: address,
        params: Params,
        flags: Flags,
        loss: LossWindow,
    }

    struct Ids has copy, drop, store {
        obligation_key_id: 0x2::object::ID,
        obligation_id: 0x2::object::ID,
        scallop_market: 0x2::object::ID,
        navi_cap_id: 0x2::object::ID,
        navi_owner: address,
        navi_storage: 0x2::object::ID,
        navi_asset: u8,
        fluid_state: 0x2::object::ID,
    }

    struct Flags has copy, drop, store {
        derisk: bool,
        paused: bool,
        op_open: bool,
        keeper_epoch: u64,
    }

    struct LossWindow has copy, drop, store {
        start_ms: u64,
        base: u64,
        spent: u64,
        cum_base: u64,
        cum_spent: u64,
    }

    struct Queue has store {
        head: u64,
        tail: u64,
        reserved: u64,
        entries: 0x2::table::Table<u64, Entry>,
    }

    struct Entry has copy, drop, store {
        shares: u64,
        cap: u64,
        paid: u64,
    }

    struct Pos has copy, drop {
        collateral: u64,
        debt: u64,
        dest: u64,
    }

    struct OpReceipt {
        vault: 0x2::object::ID,
        admin: bool,
        nav_before: u64,
        debt_before: u64,
        ltv_before: u64,
        net_before: u128,
        idx_begin: u64,
        fluid_price: u64,
        harvested: u64,
        harvested_d: u64,
        ve_out: bool,
        ve_key_id: 0x2::object::ID,
        ve_locked: u64,
        ve_unlock_at: u64,
    }

    struct WithdrawTicket has store, key {
        id: 0x2::object::UID,
        vault: 0x2::object::ID,
        seq: u64,
        shares: u64,
        cap: u64,
    }

    struct StrategyCreated has copy, drop {
        vault: 0x2::object::ID,
        venue: u8,
        obligation: 0x2::object::ID,
        dest: 0x2::object::ID,
        seed: u64,
    }

    struct Deposited has copy, drop {
        vault: 0x2::object::ID,
        user: address,
        amount: u64,
        shares: u64,
        nav: u64,
    }

    struct Withdrawn has copy, drop {
        vault: 0x2::object::ID,
        user: address,
        shares: u64,
        amount: u64,
        nav: u64,
    }

    struct WithdrawQueued has copy, drop {
        vault: 0x2::object::ID,
        user: address,
        seq: u64,
        shares: u64,
        cap: u64,
    }

    struct TicketFunded has copy, drop {
        vault: 0x2::object::ID,
        seq: u64,
        shares: u64,
        paid: u64,
    }

    struct TicketClaimed has copy, drop {
        vault: 0x2::object::ID,
        seq: u64,
        amount: u64,
    }

    struct OpCompleted has copy, drop {
        vault: 0x2::object::ID,
        nav_before: u64,
        nav_after: u64,
        collateral: u64,
        debt: u64,
        dest: u64,
        idle_d: u64,
        ltv_bps: u64,
        harvested: u64,
        harvested_d: u64,
        loss: u64,
        emergency: bool,
    }

    struct Harvested has copy, drop {
        vault: 0x2::object::ID,
        amount: u64,
        in_d: bool,
    }

    struct PerfFeeMinted has copy, drop {
        vault: 0x2::object::ID,
        shares: u64,
        price: u128,
    }

    struct ParamsChanged has copy, drop {
        vault: 0x2::object::ID,
    }

    struct Derisked has copy, drop {
        vault: 0x2::object::ID,
        by: u8,
    }

    struct GuardianPaused has copy, drop {
        vault: 0x2::object::ID,
    }

    struct Resumed has copy, drop {
        vault: 0x2::object::ID,
    }

    struct KeepersRevoked has copy, drop {
        vault: 0x2::object::ID,
        epoch: u64,
    }

    struct LossesAcknowledged has copy, drop {
        vault: 0x2::object::ID,
        cum_spent: u64,
        cum_base: u64,
    }

    struct VeKeyAttached has copy, drop {
        vault: 0x2::object::ID,
        key: 0x2::object::ID,
    }

    struct VeKeyDetached has copy, drop {
        vault: 0x2::object::ID,
        key: 0x2::object::ID,
    }

    fun abs_from_signed<T0, T1, T2>(arg0: &Strategy<T0, T1, T2>, arg1: u128) : u64 {
        let v0 = if (arg1 >= 18446744073709551616) {
            arg1 - 18446744073709551616
        } else {
            18446744073709551616 - arg1
        };
        d_to_a<T0, T1, T2>(arg0, (v0 as u64), true)
    }

    public fun ack_losses<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: &AdminCap) {
        let v0 = LossesAcknowledged{
            vault     : 0x2::object::id<Strategy<T0, T1, T2>>(arg0),
            cum_spent : arg0.loss.cum_spent,
            cum_base  : arg0.loss.cum_base,
        };
        0x2::event::emit<LossesAcknowledged>(v0);
        arg0.loss.cum_spent = 0;
        arg0.loss.cum_base = 0;
    }

    fun assert_keeper<T0, T1, T2>(arg0: &Strategy<T0, T1, T2>, arg1: &KeeperCap) {
        assert!(arg1.vault == 0x2::object::id<Strategy<T0, T1, T2>>(arg0), 6);
        assert!(arg1.epoch == arg0.flags.keeper_epoch, 30);
    }

    fun assert_live<T0, T1, T2>(arg0: &Strategy<T0, T1, T2>) {
        assert!(!arg0.flags.paused, 1);
        assert!(arg0.version == 1, 14);
        assert!(!arg0.flags.op_open, 15);
    }

    public fun attach_ve_sca_key<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: &AdminCap, arg2: 0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::VeScaKey) {
        assert!(!arg0.flags.op_open, 15);
        assert!(0x1::option::is_none<0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::VeScaKey>(&arg0.ve_key), 28);
        let v0 = VeKeyAttached{
            vault : 0x2::object::id<Strategy<T0, T1, T2>>(arg0),
            key   : 0x2::object::id<0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::VeScaKey>(&arg2),
        };
        0x2::event::emit<VeKeyAttached>(v0);
        0x1::option::fill<0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::VeScaKey>(&mut arg0.ve_key, arg2);
    }

    fun begin_fluid<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg2: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg3: &0xc63078660d7e3ed001e565b8bd7e2e6eb7313ef809051165cda901621e1db842::lending_state::LendingState<T1>, arg4: bool) : (0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::ObligationKey, OpReceipt) {
        let (v0, _) = 0xc63078660d7e3ed001e565b8bd7e2e6eb7313ef809051165cda901621e1db842::lending_state::exchange_prices<T1>(arg3);
        let v2 = position_fluid_at<T0, T1, T2>(arg0, arg1, arg2, arg3, v0);
        let v3 = open<T0, T1, T2>(arg0, &v2, arg2, v0, arg4);
        (0x1::option::extract<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::ObligationKey>(&mut arg0.obligation_key), v3)
    }

    fun begin_navi<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg2: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg4: &0x2::clock::Clock, arg5: bool) : (0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::ObligationKey, 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::account::AccountCap, OpReceipt) {
        let v0 = position_navi<T0, T1, T2>(arg0, arg1, arg2, arg3, arg4);
        let v1 = open<T0, T1, T2>(arg0, &v0, arg2, 0, arg5);
        (0x1::option::extract<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::ObligationKey>(&mut arg0.obligation_key), 0x1::option::extract<0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::account::AccountCap>(&mut arg0.navi_cap), v1)
    }

    public fun begin_op_fluid<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: &KeeperCap, arg2: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg3: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg4: &0xc63078660d7e3ed001e565b8bd7e2e6eb7313ef809051165cda901621e1db842::lending_state::LendingState<T1>) : (0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::ObligationKey, OpReceipt) {
        assert_keeper<T0, T1, T2>(arg0, arg1);
        assert!(!arg0.flags.paused, 1);
        begin_fluid<T0, T1, T2>(arg0, arg2, arg3, arg4, false)
    }

    public fun begin_op_fluid_admin<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: &AdminCap, arg2: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg3: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg4: &0xc63078660d7e3ed001e565b8bd7e2e6eb7313ef809051165cda901621e1db842::lending_state::LendingState<T1>) : (0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::ObligationKey, OpReceipt) {
        begin_fluid<T0, T1, T2>(arg0, arg2, arg3, arg4, true)
    }

    public fun begin_op_navi<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: &KeeperCap, arg2: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg3: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg5: &0x2::clock::Clock) : (0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::ObligationKey, 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::account::AccountCap, OpReceipt) {
        assert_keeper<T0, T1, T2>(arg0, arg1);
        assert!(!arg0.flags.paused, 1);
        begin_navi<T0, T1, T2>(arg0, arg2, arg3, arg4, arg5, false)
    }

    public fun begin_op_navi_admin<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: &AdminCap, arg2: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg3: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg5: &0x2::clock::Clock) : (0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::ObligationKey, 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::account::AccountCap, OpReceipt) {
        begin_navi<T0, T1, T2>(arg0, arg2, arg3, arg4, arg5, true)
    }

    public fun borrow_ve_sca_key<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: &mut OpReceipt, arg2: &0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::VeScaTable) : 0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::VeScaKey {
        assert!(arg1.vault == 0x2::object::id<Strategy<T0, T1, T2>>(arg0), 6);
        assert!(!arg1.ve_out && 0x1::option::is_some<0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::VeScaKey>(&arg0.ve_key), 28);
        let v0 = 0x1::option::extract<0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::VeScaKey>(&mut arg0.ve_key);
        let v1 = 0x2::object::id<0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::VeScaKey>(&v0);
        arg1.ve_out = true;
        arg1.ve_key_id = v1;
        arg1.ve_locked = 0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::locked_sca_amount(v1, arg2);
        arg1.ve_unlock_at = 0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::unlock_at(v1, arg2);
        v0
    }

    public fun buffer_value<T0, T1, T2>(arg0: &Strategy<T0, T1, T2>) : u64 {
        0x2::balance::value<T0>(&arg0.buffer)
    }

    fun check_params(arg0: &Params) {
        assert!(arg0.entry_fee_bps <= 100, 9);
        assert!(arg0.exit_fee_bps <= 100, 9);
        assert!(arg0.perf_fee_bps <= 2000, 9);
        assert!(arg0.max_ltv_bps <= 7000, 9);
        assert!(arg0.target_ltv_bps <= arg0.max_ltv_bps, 9);
        assert!(arg0.borrow_fee_bps <= 100, 9);
        assert!(arg0.swap_slippage_bps <= 200, 9);
        assert!(arg0.max_net_bps > 0 && arg0.max_net_bps <= 1000, 9);
        assert!(arg0.min_dest_rate_bps <= 5000, 9);
        assert!(arg0.op_dust <= 1000000, 9);
        assert!(arg0.max_daily_loss_bps <= 200, 9);
        assert!(arg0.max_cum_loss_bps <= 500, 9);
    }

    public fun claim<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: WithdrawTicket, arg2: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        let WithdrawTicket {
            id     : v0,
            vault  : v1,
            seq    : v2,
            shares : _,
            cap    : _,
        } = arg1;
        assert!(v1 == 0x2::object::id<Strategy<T0, T1, T2>>(arg0), 6);
        assert!(v2 < arg0.queue.head, 7);
        0x2::object::delete(v0);
        let v5 = 0x2::table::remove<u64, Entry>(&mut arg0.queue.entries, v2);
        let v6 = TicketClaimed{
            vault  : v1,
            seq    : v2,
            amount : v5.paid,
        };
        0x2::event::emit<TicketClaimed>(v6);
        0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg0.claim_pool, v5.paid), arg2)
    }

    public fun claim_pool_value<T0, T1, T2>(arg0: &Strategy<T0, T1, T2>) : u64 {
        0x2::balance::value<T0>(&arg0.claim_pool)
    }

    fun close_fluid<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::ObligationKey, arg2: &OpReceipt, arg3: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg4: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg5: &0xc63078660d7e3ed001e565b8bd7e2e6eb7313ef809051165cda901621e1db842::lending_state::LendingState<T1>) : (Pos, Pos) {
        assert!(arg2.vault == 0x2::object::id<Strategy<T0, T1, T2>>(arg0), 6);
        return_key<T0, T1, T2>(arg0, arg1);
        let (v0, _) = 0xc63078660d7e3ed001e565b8bd7e2e6eb7313ef809051165cda901621e1db842::lending_state::exchange_prices<T1>(arg5);
        let v2 = if (v0 < arg2.fluid_price) {
            v0
        } else {
            arg2.fluid_price
        };
        (position_fluid_at<T0, T1, T2>(arg0, arg3, arg4, arg5, v0), position_fluid_at<T0, T1, T2>(arg0, arg3, arg4, arg5, v2))
    }

    fun close_navi<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::ObligationKey, arg2: 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::account::AccountCap, arg3: &OpReceipt, arg4: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg5: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg7: &0x2::clock::Clock) : (Pos, bool) {
        assert!(arg3.vault == 0x2::object::id<Strategy<T0, T1, T2>>(arg0), 6);
        assert!(0x2::object::id<0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::account::AccountCap>(&arg2) == arg0.ids.navi_cap_id, 16);
        0x1::option::fill<0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::account::AccountCap>(&mut arg0.navi_cap, arg2);
        return_key<T0, T1, T2>(arg0, arg1);
        let v0 = position_navi<T0, T1, T2>(arg0, arg5, arg4, arg6, arg7);
        let (_, v2) = 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::get_user_assets(arg6, arg0.ids.navi_owner);
        let v3 = v2;
        assert!(0x1::vector::is_empty<u8>(&v3), 17);
        let v4 = if (arg0.params.min_dest_rate_bps == 0) {
            true
        } else {
            let (v5, _) = 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::get_current_rate(arg6, arg0.ids.navi_asset);
            v5 >= (arg0.params.min_dest_rate_bps as u256) * 1000000000000000000000000000 / (10000 as u256)
        };
        (v0, v4)
    }

    public fun create_fluid<T0, T1, T2>(arg0: &AdminCap, arg1: 0x2::coin::TreasuryCap<T2>, arg2: 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::ObligationKey, arg3: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg4: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg5: &0xc63078660d7e3ed001e565b8bd7e2e6eb7313ef809051165cda901621e1db842::lending_state::LendingState<T1>, arg6: &0x2::coin_registry::Currency<T0>, arg7: &0x2::coin_registry::Currency<T1>, arg8: Params, arg9: address, arg10: 0x2::coin::Coin<T0>, arg11: &mut 0x2::tx_context::TxContext) : KeeperCap {
        let v0 = 0x2::object::id_from_address(@0x0);
        new_strategy<T0, T1, T2>(2, arg1, arg2, arg3, arg4, 0x1::option::none<0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::account::AccountCap>(), v0, @0x0, v0, 0, 0x2::object::id<0xc63078660d7e3ed001e565b8bd7e2e6eb7313ef809051165cda901621e1db842::lending_state::LendingState<T1>>(arg5), 0x2::coin_registry::decimals<T0>(arg6), 0x2::coin_registry::decimals<T1>(arg7), arg8, arg9, arg10, arg11)
    }

    public fun create_navi<T0, T1, T2>(arg0: &AdminCap, arg1: 0x2::coin::TreasuryCap<T2>, arg2: 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::ObligationKey, arg3: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg4: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg5: 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::account::AccountCap, arg6: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg7: u8, arg8: &0x2::coin_registry::Currency<T0>, arg9: &0x2::coin_registry::Currency<T1>, arg10: Params, arg11: address, arg12: 0x2::coin::Coin<T0>, arg13: &mut 0x2::tx_context::TxContext) : KeeperCap {
        let v0 = 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::account::account_owner(&arg5);
        let (v1, v2) = 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::get_user_assets(arg6, v0);
        let v3 = v2;
        let v4 = v1;
        assert!(0x1::vector::is_empty<u8>(&v4) && 0x1::vector::is_empty<u8>(&v3), 19);
        assert!(0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::get_coin_type(arg6, arg7) == 0x1::type_name::into_string(0x1::type_name::with_defining_ids<T1>()), 33);
        new_strategy<T0, T1, T2>(1, arg1, arg2, arg3, arg4, 0x1::option::some<0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::account::AccountCap>(arg5), 0x2::object::id<0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::account::AccountCap>(&arg5), v0, 0x2::object::id<0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage>(arg6), arg7, 0x2::object::id_from_address(@0x0), 0x2::coin_registry::decimals<T0>(arg8), 0x2::coin_registry::decimals<T1>(arg9), arg10, arg11, arg12, arg13)
    }

    fun crystallize_fee<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: &Pos, arg2: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::coin::total_supply<T2>(&arg0.shares);
        if (v0 == 0 || arg0.params.perf_fee_bps == 0) {
            return
        };
        let v1 = nav_with<T0, T1, T2>(arg0, arg1);
        let v2 = (v1 as u128) * 1000000000 / (v0 as u128);
        if (v2 <= arg0.hwm_price) {
            return
        };
        let v3 = (v2 - arg0.hwm_price) * (v0 as u128) / 1000000000 * (arg0.params.perf_fee_bps as u128) / (10000 as u128);
        if (v3 == 0 || v3 >= (v1 as u128)) {
            return
        };
        let v4 = ((v3 * (v0 as u128) / ((v1 as u128) - v3)) as u64);
        if (v4 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T2>>(0x2::coin::mint<T2>(&mut arg0.shares, v4, arg2), arg0.fee_recipient);
        };
        arg0.hwm_price = (v1 as u128) * 1000000000 / (0x2::coin::total_supply<T2>(&arg0.shares) as u128);
        let v5 = PerfFeeMinted{
            vault  : 0x2::object::id<Strategy<T0, T1, T2>>(arg0),
            shares : v4,
            price  : arg0.hwm_price,
        };
        0x2::event::emit<PerfFeeMinted>(v5);
    }

    fun d_to_a<T0, T1, T2>(arg0: &Strategy<T0, T1, T2>, arg1: u64, arg2: bool) : u64 {
        if (arg1 == 0) {
            return 0
        };
        let v0 = if (arg2) {
            div_up((arg1 as u256) * pow10(arg0.decimals_a), pow10(arg0.decimals_d))
        } else {
            (arg1 as u256) * pow10(arg0.decimals_a) / pow10(arg0.decimals_d)
        };
        (v0 as u64)
    }

    public fun deposit_fluid<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg2: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg3: &0xc63078660d7e3ed001e565b8bd7e2e6eb7313ef809051165cda901621e1db842::lending_state::LendingState<T1>, arg4: 0x2::coin::Coin<T0>, arg5: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T2> {
        let v0 = position_fluid<T0, T1, T2>(arg0, arg1, arg2, arg3);
        deposit_inner<T0, T1, T2>(arg0, &v0, arg4, arg5)
    }

    fun deposit_inner<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: &Pos, arg2: 0x2::coin::Coin<T0>, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T2> {
        assert_live<T0, T1, T2>(arg0);
        let v0 = 0x2::coin::value<T0>(&arg2);
        assert!(v0 > 0, 2);
        crystallize_fee<T0, T1, T2>(arg0, arg1, arg3);
        let v1 = nav_with<T0, T1, T2>(arg0, arg1);
        assert!((v1 as u128) + (v0 as u128) <= (arg0.params.tvl_cap as u128), 3);
        assert!(v1 > 0, 13);
        let v2 = mul_div(mul_div(v0, 10000 - arg0.params.entry_fee_bps, 10000), 0x2::coin::total_supply<T2>(&arg0.shares), v1);
        assert!(v2 > 0, 2);
        0x2::balance::join<T0>(&mut arg0.pending, 0x2::coin::into_balance<T0>(arg2));
        let v3 = 0x2::coin::mint<T2>(&mut arg0.shares, v2, arg3);
        lift_hwm<T0, T1, T2>(arg0, arg1);
        let v4 = Deposited{
            vault  : 0x2::object::id<Strategy<T0, T1, T2>>(arg0),
            user   : 0x2::tx_context::sender(arg3),
            amount : v0,
            shares : v2,
            nav    : v1 + v0,
        };
        0x2::event::emit<Deposited>(v4);
        v3
    }

    public fun deposit_navi<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg2: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg4: &0x2::clock::Clock, arg5: 0x2::coin::Coin<T0>, arg6: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T2> {
        let v0 = position_navi<T0, T1, T2>(arg0, arg1, arg2, arg3, arg4);
        deposit_inner<T0, T1, T2>(arg0, &v0, arg5, arg6)
    }

    public fun detach_ve_sca_key<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: &AdminCap) : 0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::VeScaKey {
        assert!(!arg0.flags.op_open, 15);
        assert!(0x1::option::is_some<0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::VeScaKey>(&arg0.ve_key), 28);
        let v0 = 0x1::option::extract<0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::VeScaKey>(&mut arg0.ve_key);
        let v1 = VeKeyDetached{
            vault : 0x2::object::id<Strategy<T0, T1, T2>>(arg0),
            key   : 0x2::object::id<0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::VeScaKey>(&v0),
        };
        0x2::event::emit<VeKeyDetached>(v1);
        v0
    }

    fun div_up(arg0: u256, arg1: u256) : u256 {
        if (arg0 == 0) {
            0
        } else {
            (arg0 - 1) / arg1 + 1
        }
    }

    public fun end_op_fluid<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::ObligationKey, arg2: OpReceipt, arg3: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg4: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg5: &0xc63078660d7e3ed001e565b8bd7e2e6eb7313ef809051165cda901621e1db842::lending_state::LendingState<T1>, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = close_fluid<T0, T1, T2>(arg0, arg1, &arg2, arg3, arg4, arg5);
        let v2 = v1;
        let v3 = v0;
        finish<T0, T1, T2>(arg0, arg2, &v3, &v2, arg3, arg4, true, 0x1::option::none<u64>(), arg6, arg7);
    }

    public fun end_op_fluid_emergency<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: &AdminCap, arg2: 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::ObligationKey, arg3: OpReceipt, arg4: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg5: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg6: &0xc63078660d7e3ed001e565b8bd7e2e6eb7313ef809051165cda901621e1db842::lending_state::LendingState<T1>, arg7: &0x2::clock::Clock, arg8: u64, arg9: &mut 0x2::tx_context::TxContext) {
        assert!(arg3.admin, 32);
        let (v0, v1) = close_fluid<T0, T1, T2>(arg0, arg2, &arg3, arg4, arg5, arg6);
        let v2 = v1;
        let v3 = v0;
        finish<T0, T1, T2>(arg0, arg3, &v3, &v2, arg4, arg5, true, 0x1::option::some<u64>(arg8), arg7, arg9);
    }

    public fun end_op_navi<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::ObligationKey, arg2: 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::account::AccountCap, arg3: OpReceipt, arg4: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg5: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = close_navi<T0, T1, T2>(arg0, arg1, arg2, &arg3, arg5, arg4, arg6, arg7);
        let v2 = v0;
        finish<T0, T1, T2>(arg0, arg3, &v2, &v2, arg4, arg5, v1, 0x1::option::none<u64>(), arg7, arg8);
    }

    public fun end_op_navi_emergency<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: &AdminCap, arg2: 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::ObligationKey, arg3: 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::account::AccountCap, arg4: OpReceipt, arg5: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg6: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg8: &0x2::clock::Clock, arg9: u64, arg10: &mut 0x2::tx_context::TxContext) {
        assert!(arg4.admin, 32);
        let (v0, v1) = close_navi<T0, T1, T2>(arg0, arg2, arg3, &arg4, arg6, arg5, arg7, arg8);
        let v2 = v0;
        finish<T0, T1, T2>(arg0, arg4, &v2, &v2, arg5, arg6, v1, 0x1::option::some<u64>(arg9), arg8, arg10);
    }

    public fun escrow_value<T0, T1, T2>(arg0: &Strategy<T0, T1, T2>) : u64 {
        0x2::balance::value<T2>(&arg0.escrow)
    }

    public fun fee_recipient<T0, T1, T2>(arg0: &Strategy<T0, T1, T2>) : address {
        arg0.fee_recipient
    }

    fun finish<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: OpReceipt, arg2: &Pos, arg3: &Pos, arg4: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg5: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg6: bool, arg7: 0x1::option::Option<u64>, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) {
        let OpReceipt {
            vault        : v0,
            admin        : _,
            nav_before   : v2,
            debt_before  : v3,
            ltv_before   : v4,
            net_before   : v5,
            idx_begin    : v6,
            fluid_price  : _,
            harvested    : v8,
            harvested_d  : v9,
            ve_out       : v10,
            ve_key_id    : _,
            ve_locked    : _,
            ve_unlock_at : _,
        } = arg1;
        assert!(!v10, 29);
        arg0.flags.op_open = false;
        let v14 = 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::debt_types(arg4);
        let v15 = &v14;
        let v16 = 0;
        while (v16 < 0x1::vector::length<0x1::type_name::TypeName>(v15)) {
            assert!(*0x1::vector::borrow<0x1::type_name::TypeName>(v15, v16) == 0x1::type_name::with_defining_ids<T1>(), 17);
            v16 = v16 + 1;
        };
        let v17 = scallop_index<T1>(arg5);
        let v18 = if (v17 > v6 && v3 > 0) {
            (div_up((v3 as u256) * (v17 as u256), (v6 as u256)) as u64) - v3
        } else {
            0
        };
        let v19 = v3 + v18;
        let v20 = arg2.debt > v19;
        let v21 = if (v20) {
            d_to_a<T0, T1, T2>(arg0, arg2.debt - v19, true)
        } else {
            0
        };
        let v22 = nav_with<T0, T1, T2>(arg0, arg2);
        let v23 = (v8 as u128) + (d_to_a<T0, T1, T2>(arg0, v9, false) as u128);
        let v24 = (nav_with<T0, T1, T2>(arg0, arg3) as u128);
        let v25 = if (v24 > v23) {
            v24 - v23
        } else {
            0
        };
        let v26 = (d_to_a<T0, T1, T2>(arg0, v18, true) as u128);
        let v27 = if ((v2 as u128) > v25) {
            (v2 as u128) - v25
        } else {
            0
        };
        let v28 = if (v27 > v26) {
            ((v27 - v26) as u64)
        } else {
            0
        };
        if (0x1::option::is_some<u64>(&arg7)) {
            assert!((v27 as u64) <= 0x1::option::destroy_some<u64>(arg7), 18);
        } else {
            let v29 = net_signed<T0, T1, T2>(arg0, arg2, v9, v18);
            let v30 = if (v29 > v5) {
                v29 - v5
            } else {
                v5 - v29
            };
            assert!(v27 <= (mul_div_up(v21, arg0.params.borrow_fee_bps, 10000) as u128) + (mul_div_up(d_to_a<T0, T1, T2>(arg0, (v30 as u64), true), arg0.params.swap_slippage_bps, 10000) as u128) + (arg0.params.op_dust as u128) + v26, 18);
            if (v28 > 0) {
                spend_loss_budget<T0, T1, T2>(arg0, v2, v28, 0x2::clock::timestamp_ms(arg8));
            };
            let v31 = net_abs<T0, T1, T2>(arg0, arg2);
            assert!(v31 <= mul_div(v22, arg0.params.max_net_bps, 10000) + arg0.params.op_dust || v31 <= abs_from_signed<T0, T1, T2>(arg0, v5), 26);
        };
        if (v20) {
            assert!(!arg0.flags.paused && !arg0.flags.derisk, 11);
            assert!(arg2.debt <= arg0.params.debt_cap, 23);
            assert!(arg6, 22);
        };
        let v32 = ltv_with<T0, T1, T2>(arg0, arg2);
        assert!(v32 <= arg0.params.max_ltv_bps || v32 <= v4, 8);
        crystallize_fee<T0, T1, T2>(arg0, arg2, arg9);
        let v33 = OpCompleted{
            vault       : v0,
            nav_before  : v2,
            nav_after   : v22,
            collateral  : arg2.collateral,
            debt        : arg2.debt,
            dest        : arg2.dest,
            idle_d      : 0x2::balance::value<T1>(&arg0.idle_d),
            ltv_bps     : v32,
            harvested   : v8,
            harvested_d : v9,
            loss        : (v27 as u64),
            emergency   : 0x1::option::is_some<u64>(&arg7),
        };
        0x2::event::emit<OpCompleted>(v33);
    }

    public fun fluid_state_id<T0, T1, T2>(arg0: &Strategy<T0, T1, T2>) : 0x2::object::ID {
        arg0.ids.fluid_state
    }

    fun free_idle<T0, T1, T2>(arg0: &Strategy<T0, T1, T2>) : u64 {
        let v0 = 0x2::balance::value<T0>(&arg0.pending) + 0x2::balance::value<T0>(&arg0.buffer);
        if (v0 > arg0.queue.reserved) {
            v0 - arg0.queue.reserved
        } else {
            0
        }
    }

    fun from_navi(arg0: u256, arg1: u8) : u64 {
        let v0 = if (arg1 == 9) {
            arg0
        } else if (arg1 < 9) {
            arg0 / pow10(9 - arg1)
        } else {
            arg0 * pow10(arg1 - 9)
        };
        (v0 as u64)
    }

    public fun ftoken_value<T0, T1, T2>(arg0: &Strategy<T0, T1, T2>) : u64 {
        0x2::balance::value<0xc63078660d7e3ed001e565b8bd7e2e6eb7313ef809051165cda901621e1db842::lending_state::FToken<T1>>(&arg0.fluid)
    }

    public fun fund_queue_fluid<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg2: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg3: &0xc63078660d7e3ed001e565b8bd7e2e6eb7313ef809051165cda901621e1db842::lending_state::LendingState<T1>, arg4: u64) {
        let v0 = position_fluid<T0, T1, T2>(arg0, arg1, arg2, arg3);
        fund_queue_inner<T0, T1, T2>(arg0, &v0, arg4);
    }

    fun fund_queue_inner<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: &Pos, arg2: u64) {
        assert!(!arg0.flags.op_open, 15);
        assert!(!arg0.flags.paused, 1);
        let v0 = 0;
        while (v0 < arg2 && arg0.queue.head < arg0.queue.tail) {
            let v1 = arg0.queue.head;
            let v2 = *0x2::table::borrow<u64, Entry>(&arg0.queue.entries, v1);
            let v3 = min(v2.cap, mul_div(mul_div(v2.shares, nav_with<T0, T1, T2>(arg0, arg1), 0x2::coin::total_supply<T2>(&arg0.shares)), 10000 - arg0.params.exit_fee_bps, 10000));
            if (v3 > 0x2::balance::value<T0>(&arg0.pending) + 0x2::balance::value<T0>(&arg0.buffer)) {
                break
            };
            let v4 = take_idle_inner<T0, T1, T2>(arg0, v3);
            0x2::balance::join<T0>(&mut arg0.claim_pool, v4);
            0x2::balance::decrease_supply<T2>(0x2::coin::supply_mut<T2>(&mut arg0.shares), 0x2::balance::split<T2>(&mut arg0.escrow, v2.shares));
            arg0.queue.reserved = arg0.queue.reserved - v2.cap;
            0x2::table::borrow_mut<u64, Entry>(&mut arg0.queue.entries, v1).paid = v3;
            arg0.queue.head = v1 + 1;
            let v5 = TicketFunded{
                vault  : 0x2::object::id<Strategy<T0, T1, T2>>(arg0),
                seq    : v1,
                shares : v2.shares,
                paid   : v3,
            };
            0x2::event::emit<TicketFunded>(v5);
            v0 = v0 + 1;
        };
    }

    public fun fund_queue_navi<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg2: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg4: &0x2::clock::Clock, arg5: u64) {
        let v0 = position_navi<T0, T1, T2>(arg0, arg1, arg2, arg3, arg4);
        fund_queue_inner<T0, T1, T2>(arg0, &v0, arg5);
    }

    public fun guardian_pause<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: &GuardianCap) {
        assert!(arg1.vault == 0x2::object::id<Strategy<T0, T1, T2>>(arg0), 6);
        arg0.flags.paused = true;
        arg0.flags.derisk = true;
        let v0 = GuardianPaused{vault: 0x2::object::id<Strategy<T0, T1, T2>>(arg0)};
        0x2::event::emit<GuardianPaused>(v0);
    }

    public fun has_ve_sca_key<T0, T1, T2>(arg0: &Strategy<T0, T1, T2>) : bool {
        0x1::option::is_some<0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::VeScaKey>(&arg0.ve_key)
    }

    public fun hwm_price<T0, T1, T2>(arg0: &Strategy<T0, T1, T2>) : u128 {
        arg0.hwm_price
    }

    public fun idle_d_value<T0, T1, T2>(arg0: &Strategy<T0, T1, T2>) : u64 {
        0x2::balance::value<T1>(&arg0.idle_d)
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = AdminCap{id: 0x2::object::new(arg0)};
        0x2::transfer::transfer<AdminCap>(v0, 0x2::tx_context::sender(arg0));
    }

    public fun is_derisk<T0, T1, T2>(arg0: &Strategy<T0, T1, T2>) : bool {
        arg0.flags.derisk
    }

    public fun is_op_open<T0, T1, T2>(arg0: &Strategy<T0, T1, T2>) : bool {
        arg0.flags.op_open
    }

    public fun is_paused<T0, T1, T2>(arg0: &Strategy<T0, T1, T2>) : bool {
        arg0.flags.paused
    }

    public fun keeper_cap_epoch(arg0: &KeeperCap) : u64 {
        arg0.epoch
    }

    public fun keeper_derisk<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: &KeeperCap) {
        assert_keeper<T0, T1, T2>(arg0, arg1);
        arg0.flags.derisk = true;
        let v0 = Derisked{
            vault : 0x2::object::id<Strategy<T0, T1, T2>>(arg0),
            by    : 1,
        };
        0x2::event::emit<Derisked>(v0);
    }

    public fun keeper_epoch<T0, T1, T2>(arg0: &Strategy<T0, T1, T2>) : u64 {
        arg0.flags.keeper_epoch
    }

    fun lift_hwm<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: &Pos) {
        let v0 = 0x2::coin::total_supply<T2>(&arg0.shares);
        if (v0 == 0) {
            return
        };
        let v1 = (nav_with<T0, T1, T2>(arg0, arg1) as u128) * 1000000000 / (v0 as u128);
        if (v1 > arg0.hwm_price) {
            arg0.hwm_price = v1;
        };
    }

    public fun loss_state<T0, T1, T2>(arg0: &Strategy<T0, T1, T2>) : (u64, u64, u64, u64, u64) {
        (arg0.loss.start_ms, arg0.loss.base, arg0.loss.spent, arg0.loss.cum_base, arg0.loss.cum_spent)
    }

    fun ltv_with<T0, T1, T2>(arg0: &Strategy<T0, T1, T2>, arg1: &Pos) : u64 {
        if (arg1.debt == 0) {
            return 0
        };
        if (arg1.collateral == 0) {
            return 10000 * 100
        };
        mul_div_up(d_to_a<T0, T1, T2>(arg0, arg1.debt, true), 10000, arg1.collateral)
    }

    public fun migrate<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: &AdminCap) {
        assert!(arg0.version < 1, 14);
        arg0.version = 1;
    }

    fun min(arg0: u64, arg1: u64) : u64 {
        if (arg0 < arg1) {
            arg0
        } else {
            arg1
        }
    }

    fun mul_div(arg0: u64, arg1: u64, arg2: u64) : u64 {
        (((arg0 as u128) * (arg1 as u128) / (arg2 as u128)) as u64)
    }

    fun mul_div_up(arg0: u64, arg1: u64, arg2: u64) : u64 {
        let v0 = (arg0 as u128) * (arg1 as u128);
        if (v0 == 0) {
            0
        } else {
            (((v0 - 1) / (arg2 as u128) + 1) as u64)
        }
    }

    public fun nav_fluid<T0, T1, T2>(arg0: &Strategy<T0, T1, T2>, arg1: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg2: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg3: &0xc63078660d7e3ed001e565b8bd7e2e6eb7313ef809051165cda901621e1db842::lending_state::LendingState<T1>) : u64 {
        let v0 = position_fluid<T0, T1, T2>(arg0, arg1, arg2, arg3);
        nav_with<T0, T1, T2>(arg0, &v0)
    }

    public fun nav_navi<T0, T1, T2>(arg0: &Strategy<T0, T1, T2>, arg1: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg2: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg4: &0x2::clock::Clock) : u64 {
        let v0 = position_navi<T0, T1, T2>(arg0, arg1, arg2, arg3, arg4);
        nav_with<T0, T1, T2>(arg0, &v0)
    }

    fun nav_with<T0, T1, T2>(arg0: &Strategy<T0, T1, T2>, arg1: &Pos) : u64 {
        let v0 = (arg1.collateral as u128) + (0x2::balance::value<T0>(&arg0.pending) as u128) + (0x2::balance::value<T0>(&arg0.buffer) as u128) + (d_to_a<T0, T1, T2>(arg0, arg1.dest, false) as u128) + (d_to_a<T0, T1, T2>(arg0, 0x2::balance::value<T1>(&arg0.idle_d), false) as u128);
        let v1 = (d_to_a<T0, T1, T2>(arg0, arg1.debt, true) as u128);
        if (v0 > v1) {
            ((v0 - v1) as u64)
        } else {
            0
        }
    }

    public fun navi_ids<T0, T1, T2>(arg0: &Strategy<T0, T1, T2>) : (0x2::object::ID, address, 0x2::object::ID, u8) {
        (arg0.ids.navi_cap_id, arg0.ids.navi_owner, arg0.ids.navi_storage, arg0.ids.navi_asset)
    }

    fun net_abs<T0, T1, T2>(arg0: &Strategy<T0, T1, T2>, arg1: &Pos) : u64 {
        abs_from_signed<T0, T1, T2>(arg0, net_signed<T0, T1, T2>(arg0, arg1, 0, 0))
    }

    fun net_signed<T0, T1, T2>(arg0: &Strategy<T0, T1, T2>, arg1: &Pos, arg2: u64, arg3: u64) : u128 {
        let v0 = (arg1.dest as u128) + (0x2::balance::value<T1>(&arg0.idle_d) as u128) + (arg3 as u128) + 18446744073709551616;
        let v1 = if (v0 > (arg2 as u128)) {
            v0 - (arg2 as u128)
        } else {
            0
        };
        if (v1 > (arg1.debt as u128)) {
            v1 - (arg1.debt as u128)
        } else {
            0
        }
    }

    public fun new_guardian<T0, T1, T2>(arg0: &Strategy<T0, T1, T2>, arg1: &AdminCap, arg2: &mut 0x2::tx_context::TxContext) : GuardianCap {
        GuardianCap{
            id    : 0x2::object::new(arg2),
            vault : 0x2::object::id<Strategy<T0, T1, T2>>(arg0),
        }
    }

    public fun new_keeper<T0, T1, T2>(arg0: &Strategy<T0, T1, T2>, arg1: &AdminCap, arg2: &mut 0x2::tx_context::TxContext) : KeeperCap {
        KeeperCap{
            id    : 0x2::object::new(arg2),
            vault : 0x2::object::id<Strategy<T0, T1, T2>>(arg0),
            epoch : arg0.flags.keeper_epoch,
        }
    }

    public fun new_params(arg0: u64, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: u64, arg10: u64, arg11: u64, arg12: u64, arg13: u64) : Params {
        let v0 = Params{
            tvl_cap            : arg0,
            entry_fee_bps      : arg1,
            exit_fee_bps       : arg2,
            perf_fee_bps       : arg3,
            target_ltv_bps     : arg4,
            max_ltv_bps        : arg5,
            borrow_fee_bps     : arg6,
            swap_slippage_bps  : arg7,
            max_net_bps        : arg8,
            debt_cap           : arg9,
            min_dest_rate_bps  : arg10,
            op_dust            : arg11,
            max_daily_loss_bps : arg12,
            max_cum_loss_bps   : arg13,
        };
        check_params(&v0);
        v0
    }

    fun new_strategy<T0, T1, T2>(arg0: u8, arg1: 0x2::coin::TreasuryCap<T2>, arg2: 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::ObligationKey, arg3: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg4: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg5: 0x1::option::Option<0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::account::AccountCap>, arg6: 0x2::object::ID, arg7: address, arg8: 0x2::object::ID, arg9: u8, arg10: 0x2::object::ID, arg11: u8, arg12: u8, arg13: Params, arg14: address, arg15: 0x2::coin::Coin<T0>, arg16: &mut 0x2::tx_context::TxContext) : KeeperCap {
        assert!(0x2::coin::total_supply<T2>(&arg1) == 0, 10);
        assert!(0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::is_key_match(arg3, &arg2), 27);
        let v0 = 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::collateral_types(arg3);
        let v1 = if (0x1::vector::is_empty<0x1::type_name::TypeName>(&v0)) {
            let v2 = 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::debt_types(arg3);
            0x1::vector::is_empty<0x1::type_name::TypeName>(&v2)
        } else {
            false
        };
        assert!(v1, 19);
        assert!(arg11 == arg12 && arg11 <= 18, 20);
        check_params(&arg13);
        let v3 = 0x2::coin::value<T0>(&arg15);
        assert!(v3 >= 1000000, 12);
        let v4 = Ids{
            obligation_key_id : 0x2::object::id<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::ObligationKey>(&arg2),
            obligation_id     : 0x2::object::id<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation>(arg3),
            scallop_market    : 0x2::object::id<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market>(arg4),
            navi_cap_id       : arg6,
            navi_owner        : arg7,
            navi_storage      : arg8,
            navi_asset        : arg9,
            fluid_state       : arg10,
        };
        let v5 = Queue{
            head     : 0,
            tail     : 0,
            reserved : 0,
            entries  : 0x2::table::new<u64, Entry>(arg16),
        };
        let v6 = Flags{
            derisk       : false,
            paused       : false,
            op_open      : false,
            keeper_epoch : 0,
        };
        let v7 = LossWindow{
            start_ms  : 0,
            base      : 0,
            spent     : 0,
            cum_base  : 0,
            cum_spent : 0,
        };
        let v8 = Strategy<T0, T1, T2>{
            id             : 0x2::object::new(arg16),
            version        : 1,
            venue          : arg0,
            shares         : arg1,
            dead_shares    : 0x2::balance::zero<T2>(),
            obligation_key : 0x1::option::some<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::ObligationKey>(arg2),
            navi_cap       : arg5,
            fluid          : 0x2::balance::zero<0xc63078660d7e3ed001e565b8bd7e2e6eb7313ef809051165cda901621e1db842::lending_state::FToken<T1>>(),
            ids            : v4,
            ve_key         : 0x1::option::none<0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::VeScaKey>(),
            decimals_a     : arg11,
            decimals_d     : arg12,
            pending        : 0x2::coin::into_balance<T0>(arg15),
            buffer         : 0x2::balance::zero<T0>(),
            idle_d         : 0x2::balance::zero<T1>(),
            claim_pool     : 0x2::balance::zero<T0>(),
            escrow         : 0x2::balance::zero<T2>(),
            queue          : v5,
            hwm_price      : 1000000000,
            fee_recipient  : arg14,
            params         : arg13,
            flags          : v6,
            loss           : v7,
        };
        0x2::balance::join<T2>(&mut v8.dead_shares, 0x2::coin::mint_balance<T2>(&mut v8.shares, 1000));
        0x2::transfer::public_transfer<0x2::coin::Coin<T2>>(0x2::coin::mint<T2>(&mut v8.shares, v3 - 1000, arg16), arg14);
        let v9 = 0x2::object::id<Strategy<T0, T1, T2>>(&v8);
        let v10 = if (arg0 == 1) {
            arg8
        } else {
            arg10
        };
        let v11 = StrategyCreated{
            vault      : v9,
            venue      : arg0,
            obligation : v8.ids.obligation_id,
            dest       : v10,
            seed       : v3,
        };
        0x2::event::emit<StrategyCreated>(v11);
        0x2::transfer::share_object<Strategy<T0, T1, T2>>(v8);
        KeeperCap{
            id    : 0x2::object::new(arg16),
            vault : v9,
            epoch : 0,
        }
    }

    public fun obligation_id<T0, T1, T2>(arg0: &Strategy<T0, T1, T2>) : 0x2::object::ID {
        arg0.ids.obligation_id
    }

    public fun obligation_key_id<T0, T1, T2>(arg0: &Strategy<T0, T1, T2>) : 0x2::object::ID {
        arg0.ids.obligation_key_id
    }

    fun open<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: &Pos, arg2: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg3: u64, arg4: bool) : OpReceipt {
        assert!(arg0.version == 1, 14);
        assert!(!arg0.flags.op_open, 15);
        arg0.flags.op_open = true;
        OpReceipt{
            vault        : 0x2::object::id<Strategy<T0, T1, T2>>(arg0),
            admin        : arg4,
            nav_before   : nav_with<T0, T1, T2>(arg0, arg1),
            debt_before  : arg1.debt,
            ltv_before   : ltv_with<T0, T1, T2>(arg0, arg1),
            net_before   : net_signed<T0, T1, T2>(arg0, arg1, 0, 0),
            idx_begin    : scallop_index<T1>(arg2),
            fluid_price  : arg3,
            harvested    : 0,
            harvested_d  : 0,
            ve_out       : false,
            ve_key_id    : 0x2::object::id_from_address(@0x0),
            ve_locked    : 0,
            ve_unlock_at : 0,
        }
    }

    public fun params<T0, T1, T2>(arg0: &Strategy<T0, T1, T2>) : Params {
        arg0.params
    }

    public fun pending_value<T0, T1, T2>(arg0: &Strategy<T0, T1, T2>) : u64 {
        0x2::balance::value<T0>(&arg0.pending)
    }

    public fun pos_values(arg0: &Pos) : (u64, u64, u64) {
        (arg0.collateral, arg0.debt, arg0.dest)
    }

    public fun position_fluid<T0, T1, T2>(arg0: &Strategy<T0, T1, T2>, arg1: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg2: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg3: &0xc63078660d7e3ed001e565b8bd7e2e6eb7313ef809051165cda901621e1db842::lending_state::LendingState<T1>) : Pos {
        let (v0, _) = 0xc63078660d7e3ed001e565b8bd7e2e6eb7313ef809051165cda901621e1db842::lending_state::exchange_prices<T1>(arg3);
        position_fluid_at<T0, T1, T2>(arg0, arg1, arg2, arg3, v0)
    }

    fun position_fluid_at<T0, T1, T2>(arg0: &Strategy<T0, T1, T2>, arg1: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg2: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg3: &0xc63078660d7e3ed001e565b8bd7e2e6eb7313ef809051165cda901621e1db842::lending_state::LendingState<T1>, arg4: u64) : Pos {
        assert!(arg0.venue == 2, 24);
        assert!(0x2::object::id<0xc63078660d7e3ed001e565b8bd7e2e6eb7313ef809051165cda901621e1db842::lending_state::LendingState<T1>>(arg3) == arg0.ids.fluid_state, 25);
        let (v0, v1) = scallop_position<T0, T1, T2>(arg0, arg1, arg2);
        Pos{
            collateral : v0,
            debt       : v1,
            dest       : (((0x2::balance::value<0xc63078660d7e3ed001e565b8bd7e2e6eb7313ef809051165cda901621e1db842::lending_state::FToken<T1>>(&arg0.fluid) as u128) * (arg4 as u128) / 1000000000000) as u64),
        }
    }

    public fun position_navi<T0, T1, T2>(arg0: &Strategy<T0, T1, T2>, arg1: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg2: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg4: &0x2::clock::Clock) : Pos {
        assert!(arg0.venue == 1, 24);
        assert!(0x2::object::id<0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage>(arg3) == arg0.ids.navi_storage, 25);
        let (v0, v1) = scallop_position<T0, T1, T2>(arg0, arg1, arg2);
        let (v2, _) = 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::get_user_balance(arg3, arg0.ids.navi_asset, arg0.ids.navi_owner);
        let (v4, _) = 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::dynamic_calculator::calculate_current_index(arg4, arg3, arg0.ids.navi_asset);
        Pos{
            collateral : v0,
            debt       : v1,
            dest       : from_navi(v2 * v4 / 1000000000000000000000000000, arg0.decimals_d),
        }
    }

    fun pow10(arg0: u8) : u256 {
        let v0 = 1;
        let v1 = 0;
        while (v1 < arg0) {
            v0 = v0 * 10;
            v1 = v1 + 1;
        };
        v0
    }

    public fun put_ftoken<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: &OpReceipt, arg2: 0x2::balance::Balance<0xc63078660d7e3ed001e565b8bd7e2e6eb7313ef809051165cda901621e1db842::lending_state::FToken<T1>>) {
        assert!(arg1.vault == 0x2::object::id<Strategy<T0, T1, T2>>(arg0), 6);
        assert!(arg0.venue == 2, 24);
        0x2::balance::join<0xc63078660d7e3ed001e565b8bd7e2e6eb7313ef809051165cda901621e1db842::lending_state::FToken<T1>>(&mut arg0.fluid, arg2);
    }

    public fun put_harvest<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: &mut OpReceipt, arg2: 0x2::balance::Balance<T0>) {
        assert!(arg1.vault == 0x2::object::id<Strategy<T0, T1, T2>>(arg0), 6);
        let v0 = 0x2::balance::value<T0>(&arg2);
        arg1.harvested = arg1.harvested + v0;
        0x2::balance::join<T0>(&mut arg0.pending, arg2);
        let v1 = Harvested{
            vault  : 0x2::object::id<Strategy<T0, T1, T2>>(arg0),
            amount : v0,
            in_d   : false,
        };
        0x2::event::emit<Harvested>(v1);
    }

    public fun put_harvest_d<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: &mut OpReceipt, arg2: 0x2::balance::Balance<T1>) {
        assert!(arg1.vault == 0x2::object::id<Strategy<T0, T1, T2>>(arg0), 6);
        let v0 = 0x2::balance::value<T1>(&arg2);
        arg1.harvested_d = arg1.harvested_d + v0;
        0x2::balance::join<T1>(&mut arg0.idle_d, arg2);
        let v1 = Harvested{
            vault  : 0x2::object::id<Strategy<T0, T1, T2>>(arg0),
            amount : v0,
            in_d   : true,
        };
        0x2::event::emit<Harvested>(v1);
    }

    public fun put_idle<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: &OpReceipt, arg2: 0x2::balance::Balance<T0>) {
        assert!(arg1.vault == 0x2::object::id<Strategy<T0, T1, T2>>(arg0), 6);
        0x2::balance::join<T0>(&mut arg0.buffer, arg2);
    }

    public fun put_idle_d<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: &OpReceipt, arg2: 0x2::balance::Balance<T1>) {
        assert!(arg1.vault == 0x2::object::id<Strategy<T0, T1, T2>>(arg0), 6);
        0x2::balance::join<T1>(&mut arg0.idle_d, arg2);
    }

    public fun queue_entry<T0, T1, T2>(arg0: &Strategy<T0, T1, T2>, arg1: u64) : (u64, u64, u64) {
        let v0 = 0x2::table::borrow<u64, Entry>(&arg0.queue.entries, arg1);
        (v0.shares, v0.cap, v0.paid)
    }

    public fun queue_state<T0, T1, T2>(arg0: &Strategy<T0, T1, T2>) : (u64, u64, u64) {
        (arg0.queue.head, arg0.queue.tail, arg0.queue.reserved)
    }

    public fun receipt_nav_before(arg0: &OpReceipt) : u64 {
        arg0.nav_before
    }

    public fun request_withdraw_fluid<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg2: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg3: &0xc63078660d7e3ed001e565b8bd7e2e6eb7313ef809051165cda901621e1db842::lending_state::LendingState<T1>, arg4: 0x2::coin::Coin<T2>, arg5: &mut 0x2::tx_context::TxContext) : WithdrawTicket {
        let v0 = position_fluid<T0, T1, T2>(arg0, arg1, arg2, arg3);
        request_withdraw_inner<T0, T1, T2>(arg0, &v0, arg4, arg5)
    }

    fun request_withdraw_inner<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: &Pos, arg2: 0x2::coin::Coin<T2>, arg3: &mut 0x2::tx_context::TxContext) : WithdrawTicket {
        assert!(arg0.version == 1, 14);
        assert!(!arg0.flags.op_open, 15);
        if (!arg0.flags.paused) {
            crystallize_fee<T0, T1, T2>(arg0, arg1, arg3);
        };
        let v0 = 0x2::coin::value<T2>(&arg2);
        assert!(v0 > 0, 2);
        let v1 = mul_div(mul_div(v0, nav_with<T0, T1, T2>(arg0, arg1), 0x2::coin::total_supply<T2>(&arg0.shares)), 10000 - arg0.params.exit_fee_bps, 10000);
        assert!(v1 > 0, 2);
        0x2::balance::join<T2>(&mut arg0.escrow, 0x2::coin::into_balance<T2>(arg2));
        let v2 = arg0.queue.tail;
        let v3 = Entry{
            shares : v0,
            cap    : v1,
            paid   : 0,
        };
        0x2::table::add<u64, Entry>(&mut arg0.queue.entries, v2, v3);
        arg0.queue.tail = v2 + 1;
        arg0.queue.reserved = arg0.queue.reserved + v1;
        let v4 = WithdrawQueued{
            vault  : 0x2::object::id<Strategy<T0, T1, T2>>(arg0),
            user   : 0x2::tx_context::sender(arg3),
            seq    : v2,
            shares : v0,
            cap    : v1,
        };
        0x2::event::emit<WithdrawQueued>(v4);
        WithdrawTicket{
            id     : 0x2::object::new(arg3),
            vault  : 0x2::object::id<Strategy<T0, T1, T2>>(arg0),
            seq    : v2,
            shares : v0,
            cap    : v1,
        }
    }

    public fun request_withdraw_navi<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg2: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg4: &0x2::clock::Clock, arg5: 0x2::coin::Coin<T2>, arg6: &mut 0x2::tx_context::TxContext) : WithdrawTicket {
        let v0 = position_navi<T0, T1, T2>(arg0, arg1, arg2, arg3, arg4);
        request_withdraw_inner<T0, T1, T2>(arg0, &v0, arg5, arg6)
    }

    public fun resume<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: &AdminCap) {
        arg0.flags.derisk = false;
        arg0.flags.paused = false;
        let v0 = Resumed{vault: 0x2::object::id<Strategy<T0, T1, T2>>(arg0)};
        0x2::event::emit<Resumed>(v0);
    }

    fun return_key<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::ObligationKey) {
        assert!(0x2::object::id<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::ObligationKey>(&arg1) == arg0.ids.obligation_key_id, 16);
        0x1::option::fill<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::ObligationKey>(&mut arg0.obligation_key, arg1);
    }

    public fun return_ve_sca_key<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: &mut OpReceipt, arg2: 0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::VeScaKey, arg3: &0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::VeScaTable) {
        assert!(arg1.vault == 0x2::object::id<Strategy<T0, T1, T2>>(arg0), 6);
        assert!(arg1.ve_out, 28);
        let v0 = 0x2::object::id<0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::VeScaKey>(&arg2);
        assert!(v0 == arg1.ve_key_id, 28);
        assert!(0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::locked_sca_amount(v0, arg3) >= arg1.ve_locked, 28);
        if (arg1.admin) {
            assert!(0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::unlock_at(v0, arg3) >= arg1.ve_unlock_at, 28);
        } else {
            assert!(0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::unlock_at(v0, arg3) == arg1.ve_unlock_at, 28);
        };
        arg1.ve_out = false;
        0x1::option::fill<0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::VeScaKey>(&mut arg0.ve_key, arg2);
    }

    public fun revoke_keepers<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: &AdminCap) {
        arg0.flags.keeper_epoch = arg0.flags.keeper_epoch + 1;
        let v0 = KeepersRevoked{
            vault : 0x2::object::id<Strategy<T0, T1, T2>>(arg0),
            epoch : arg0.flags.keeper_epoch,
        };
        0x2::event::emit<KeepersRevoked>(v0);
    }

    fun scallop_index<T0>(arg0: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market) : u64 {
        0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::borrow_dynamics::borrow_index_by_type(0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::borrow_dynamics(arg0), 0x1::type_name::with_defining_ids<T0>())
    }

    public fun scallop_market_id<T0, T1, T2>(arg0: &Strategy<T0, T1, T2>) : 0x2::object::ID {
        arg0.ids.scallop_market
    }

    fun scallop_position<T0, T1, T2>(arg0: &Strategy<T0, T1, T2>, arg1: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg2: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market) : (u64, u64) {
        assert!(0x2::object::id<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation>(arg1) == arg0.ids.obligation_id && 0x2::object::id<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market>(arg2) == arg0.ids.scallop_market, 25);
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        let v1 = 0x1::type_name::with_defining_ids<T1>();
        let v2 = if (0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::has_coin_x_as_collateral(arg1, v0)) {
            0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::collateral(arg1, v0)
        } else {
            0
        };
        let v3 = if (0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::has_coin_x_as_debt(arg1, v1)) {
            let (v4, v5) = 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::debt(arg1, v1);
            let v6 = scallop_index<T1>(arg2);
            let v7 = if (v6 > v5) {
                v6
            } else {
                v5
            };
            (div_up((v4 as u256) * (v7 as u256), (v5 as u256)) as u64)
        } else {
            0
        };
        (v2, v3)
    }

    public fun set_fee_recipient<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: &AdminCap, arg2: address) {
        arg0.fee_recipient = arg2;
    }

    public fun set_params<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: &AdminCap, arg2: Params) {
        check_params(&arg2);
        arg0.params = arg2;
        let v0 = ParamsChanged{vault: 0x2::object::id<Strategy<T0, T1, T2>>(arg0)};
        0x2::event::emit<ParamsChanged>(v0);
    }

    public fun set_paused<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: &AdminCap, arg2: bool) {
        arg0.flags.paused = arg2;
    }

    public fun set_tvl_cap<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: &AdminCap, arg2: u64) {
        arg0.params.tvl_cap = arg2;
        let v0 = ParamsChanged{vault: 0x2::object::id<Strategy<T0, T1, T2>>(arg0)};
        0x2::event::emit<ParamsChanged>(v0);
    }

    fun spend_loss_budget<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: u64, arg2: u64, arg3: u64) {
        let v0 = &mut arg0.loss;
        if (v0.base == 0 || arg3 >= v0.start_ms + 86400000) {
            v0.start_ms = arg3;
            v0.base = arg1;
            v0.spent = 0;
        } else if (arg1 > v0.base) {
            v0.base = arg1;
        };
        v0.spent = v0.spent + arg2;
        assert!(v0.spent <= mul_div(v0.base, arg0.params.max_daily_loss_bps, 10000) + arg0.params.op_dust, 21);
        if (arg1 > v0.cum_base) {
            v0.cum_base = arg1;
        };
        v0.cum_spent = v0.cum_spent + arg2;
        assert!(v0.cum_spent <= mul_div(v0.cum_base, arg0.params.max_cum_loss_bps, 10000) + arg0.params.op_dust, 31);
    }

    public fun stats_fluid<T0, T1, T2>(arg0: &Strategy<T0, T1, T2>, arg1: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg2: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg3: &0xc63078660d7e3ed001e565b8bd7e2e6eb7313ef809051165cda901621e1db842::lending_state::LendingState<T1>) : (u64, u64, u64, u64, u64, u64, u64, u64, u64, u64, u128) {
        let v0 = position_fluid<T0, T1, T2>(arg0, arg1, arg2, arg3);
        stats_with<T0, T1, T2>(arg0, &v0)
    }

    public fun stats_navi<T0, T1, T2>(arg0: &Strategy<T0, T1, T2>, arg1: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg2: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg4: &0x2::clock::Clock) : (u64, u64, u64, u64, u64, u64, u64, u64, u64, u64, u128) {
        let v0 = position_navi<T0, T1, T2>(arg0, arg1, arg2, arg3, arg4);
        stats_with<T0, T1, T2>(arg0, &v0)
    }

    fun stats_with<T0, T1, T2>(arg0: &Strategy<T0, T1, T2>, arg1: &Pos) : (u64, u64, u64, u64, u64, u64, u64, u64, u64, u64, u128) {
        (nav_with<T0, T1, T2>(arg0, arg1), 0x2::coin::total_supply<T2>(&arg0.shares), arg1.collateral, arg1.debt, arg1.dest, 0x2::balance::value<T1>(&arg0.idle_d), ltv_with<T0, T1, T2>(arg0, arg1), 0x2::balance::value<T0>(&arg0.pending), 0x2::balance::value<T0>(&arg0.buffer), arg0.queue.reserved, arg0.hwm_price)
    }

    public fun take_ftoken<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: &OpReceipt, arg2: u64) : 0x2::balance::Balance<0xc63078660d7e3ed001e565b8bd7e2e6eb7313ef809051165cda901621e1db842::lending_state::FToken<T1>> {
        assert!(arg1.vault == 0x2::object::id<Strategy<T0, T1, T2>>(arg0), 6);
        assert!(arg0.venue == 2, 24);
        0x2::balance::split<0xc63078660d7e3ed001e565b8bd7e2e6eb7313ef809051165cda901621e1db842::lending_state::FToken<T1>>(&mut arg0.fluid, arg2)
    }

    public fun take_idle<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: &OpReceipt, arg2: u64) : 0x2::balance::Balance<T0> {
        assert!(arg1.vault == 0x2::object::id<Strategy<T0, T1, T2>>(arg0), 6);
        assert!(arg2 <= free_idle<T0, T1, T2>(arg0), 5);
        take_idle_inner<T0, T1, T2>(arg0, arg2)
    }

    public fun take_idle_d<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: &OpReceipt, arg2: u64) : 0x2::balance::Balance<T1> {
        assert!(arg1.vault == 0x2::object::id<Strategy<T0, T1, T2>>(arg0), 6);
        0x2::balance::split<T1>(&mut arg0.idle_d, arg2)
    }

    fun take_idle_inner<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: u64) : 0x2::balance::Balance<T0> {
        let v0 = min(arg1, 0x2::balance::value<T0>(&arg0.pending));
        let v1 = 0x2::balance::split<T0>(&mut arg0.pending, v0);
        0x2::balance::join<T0>(&mut v1, 0x2::balance::split<T0>(&mut arg0.buffer, arg1 - v0));
        v1
    }

    public fun ticket_cap(arg0: &WithdrawTicket) : u64 {
        arg0.cap
    }

    public fun ticket_seq(arg0: &WithdrawTicket) : u64 {
        arg0.seq
    }

    public fun ticket_shares(arg0: &WithdrawTicket) : u64 {
        arg0.shares
    }

    public fun total_shares<T0, T1, T2>(arg0: &Strategy<T0, T1, T2>) : u64 {
        0x2::coin::total_supply<T2>(&arg0.shares)
    }

    public fun venue<T0, T1, T2>(arg0: &Strategy<T0, T1, T2>) : u8 {
        arg0.venue
    }

    public fun withdraw_fluid<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg2: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg3: &0xc63078660d7e3ed001e565b8bd7e2e6eb7313ef809051165cda901621e1db842::lending_state::LendingState<T1>, arg4: 0x2::coin::Coin<T2>, arg5: u64, arg6: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        let v0 = position_fluid<T0, T1, T2>(arg0, arg1, arg2, arg3);
        withdraw_inner<T0, T1, T2>(arg0, &v0, arg4, arg5, arg6)
    }

    fun withdraw_inner<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: &Pos, arg2: 0x2::coin::Coin<T2>, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        assert_live<T0, T1, T2>(arg0);
        crystallize_fee<T0, T1, T2>(arg0, arg1, arg4);
        let v0 = 0x2::coin::value<T2>(&arg2);
        assert!(v0 > 0, 2);
        0x2::coin::burn<T2>(&mut arg0.shares, arg2);
        let v1 = mul_div(mul_div(v0, nav_with<T0, T1, T2>(arg0, arg1), 0x2::coin::total_supply<T2>(&arg0.shares)), 10000 - arg0.params.exit_fee_bps, 10000);
        assert!(v1 > 0, 2);
        assert!(v1 >= arg3, 4);
        assert!(v1 <= free_idle<T0, T1, T2>(arg0), 5);
        let v2 = take_idle_inner<T0, T1, T2>(arg0, v1);
        lift_hwm<T0, T1, T2>(arg0, arg1);
        let v3 = Withdrawn{
            vault  : 0x2::object::id<Strategy<T0, T1, T2>>(arg0),
            user   : 0x2::tx_context::sender(arg4),
            shares : v0,
            amount : v1,
            nav    : nav_with<T0, T1, T2>(arg0, arg1),
        };
        0x2::event::emit<Withdrawn>(v3);
        0x2::coin::from_balance<T0>(v2, arg4)
    }

    public fun withdraw_navi<T0, T1, T2>(arg0: &mut Strategy<T0, T1, T2>, arg1: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg2: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg4: &0x2::clock::Clock, arg5: 0x2::coin::Coin<T2>, arg6: u64, arg7: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        let v0 = position_navi<T0, T1, T2>(arg0, arg1, arg2, arg3, arg4);
        withdraw_inner<T0, T1, T2>(arg0, &v0, arg5, arg6, arg7)
    }

    // decompiled from Move bytecode v7
}

