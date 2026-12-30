module 0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::vault {
    struct Limits has copy, drop, store {
        max_deviation_ticks: u32,
        max_swap_loss_bps: u64,
        cooldown_ms: u64,
        max_actions_per_day: u64,
        min_width_ticks: u32,
        max_width_ticks: u32,
        observe_interval_ms: u64,
        observe_max_step_ticks: u32,
        band_lower: 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::I32,
        band_upper: 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::I32,
    }

    struct FastLimits has copy, drop, store {
        enabled: bool,
        max_deviation_ticks: u32,
        max_width_ticks: u32,
    }

    struct Home has copy, drop, store {
        domain: u32,
        recipient: address,
        max_fee_bps: u64,
        min: u64,
    }

    struct Farm has store {
        guardian: 0x1::option::Option<address>,
        home: Home,
        sui_price: u64,
        swaps: 0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::bucket::Bucket,
        sui_sales: 0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::bucket::Bucket,
        gas: 0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::bucket::Bucket,
        places: 0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::bucket::Bucket,
        anchor: 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::I32,
        anchor_ms: u64,
        travel: u32,
        loss: 0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::bucket::Bucket,
        placed_a: u64,
        placed_b: u64,
        held: u64,
        lent: bool,
    }

    struct LoanA {
        vault: 0x2::object::ID,
        amount: u64,
    }

    struct LoanB {
        vault: 0x2::object::ID,
        amount: u64,
    }

    struct LoanSui {
        vault: 0x2::object::ID,
        amount: u64,
    }

    struct HubAuth has drop {
        dummy_field: bool,
    }

    struct Vault<phantom T0, phantom T1> has key {
        id: 0x2::object::UID,
        version: u64,
        owner: address,
        pending_owner: 0x1::option::Option<address>,
        operator: address,
        pool_id: 0x2::object::ID,
        paused: bool,
        position: 0x1::option::Option<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>,
        balance_a: 0x2::balance::Balance<T0>,
        balance_b: 0x2::balance::Balance<T1>,
        balance_sui: 0x2::balance::Balance<0x2::sui::SUI>,
        limits: Limits,
        reference_tick: 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::I32,
        reference_updated_ms: u64,
        seq: u64,
        last_action_ms: u64,
        recent_actions: vector<u64>,
        fast: FastLimits,
        farm: Farm,
    }

    struct VaultCreated has copy, drop {
        vault: 0x2::object::ID,
        pool: 0x2::object::ID,
        owner: address,
        operator: address,
    }

    struct Rebalanced has copy, drop {
        vault: 0x2::object::ID,
        seq: u64,
        old_position: 0x1::option::Option<0x2::object::ID>,
        new_position: 0x2::object::ID,
        tick_lower: 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::I32,
        tick_upper: 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::I32,
        liquidity: u128,
    }

    struct Compounded has copy, drop {
        vault: 0x2::object::ID,
        seq: u64,
        position: 0x2::object::ID,
        liquidity_added: u128,
    }

    struct Swapped has copy, drop {
        vault: 0x2::object::ID,
        a2b: bool,
        amount_in: u64,
        amount_out: u64,
    }

    struct Observed has copy, drop {
        vault: 0x2::object::ID,
        reference_tick: 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::I32,
        spot_tick: 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::I32,
    }

    struct RewardCollected has copy, drop {
        vault: 0x2::object::ID,
        amount: u64,
        to_owner: bool,
    }

    struct Withdrawn has copy, drop {
        vault: 0x2::object::ID,
        amount_a: u64,
        amount_b: u64,
        amount_sui: u64,
        position: 0x1::option::Option<0x2::object::ID>,
    }

    struct OperatorSet has copy, drop {
        vault: 0x2::object::ID,
        operator: address,
    }

    struct OwnerSet has copy, drop {
        vault: 0x2::object::ID,
        owner: address,
    }

    struct PausedSet has copy, drop {
        vault: 0x2::object::ID,
        paused: bool,
        by: address,
    }

    struct LimitsSet has copy, drop {
        vault: 0x2::object::ID,
        limits: Limits,
    }

    struct FastLimitsSet has copy, drop {
        vault: 0x2::object::ID,
        fast: FastLimits,
    }

    struct Placed has copy, drop {
        vault: 0x2::object::ID,
        seq: u64,
        position: 0x2::object::ID,
        tick_lower: 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::I32,
        tick_upper: 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::I32,
        liquidity: u128,
    }

    struct Parked has copy, drop {
        vault: 0x2::object::ID,
        seq: u64,
        position: 0x2::object::ID,
    }

    struct Received has copy, drop {
        vault: 0x2::object::ID,
        kind: u8,
        amount: u64,
    }

    struct Traded has copy, drop {
        vault: 0x2::object::ID,
        kind: u8,
        amount_in: u64,
        amount_out: u64,
        floor: u64,
    }

    struct SentHome has copy, drop {
        vault: 0x2::object::ID,
        amount: u64,
        domain: u32,
        recipient: address,
        max_fee: u64,
    }

    struct GasPaid has copy, drop {
        vault: 0x2::object::ID,
        operator: address,
        amount: u64,
    }

    struct HomeSet has copy, drop {
        vault: 0x2::object::ID,
        home: Home,
    }

    struct GuardianSet has copy, drop {
        vault: 0x2::object::ID,
        guardian: 0x1::option::Option<address>,
    }

    struct GuardsSet has copy, drop {
        vault: 0x2::object::ID,
        travel: u32,
        loss: u64,
    }

    struct FarmLimitsSet has copy, drop {
        vault: 0x2::object::ID,
        swaps: u64,
        sui_sales: u64,
        sui_price: u64,
        gas: u64,
        places: u64,
    }

    public fun withdraw_all<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        assert_owner<T0, T1>(arg0, arg4);
        assert_pool<T0, T1>(arg0, arg2);
        let v0 = exit_position<T0, T1>(arg0, arg1, arg2, arg3);
        let (v1, v2, v3) = send_balances<T0, T1>(arg0, arg4);
        let v4 = Withdrawn{
            vault      : 0x2::object::id<Vault<T0, T1>>(arg0),
            amount_a   : v1,
            amount_b   : v2,
            amount_sui : v3,
            position   : v0,
        };
        0x2::event::emit<Withdrawn>(v4);
    }

    public fun new<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg1: address, arg2: Limits, arg3: u32, arg4: u32, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : Vault<T0, T1> {
        let v0 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_tick_index<T0, T1>(arg0);
        assert!(0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::guard::in_band(v0, arg2.band_lower, arg2.band_upper), 14);
        assert!(0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::guard::tick_distance(v0, 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::from_u32(arg3)) <= arg4, 21);
        let v1 = 0x2::clock::timestamp_ms(arg5);
        let v2 = FastLimits{
            enabled             : false,
            max_deviation_ticks : 0,
            max_width_ticks     : 0,
        };
        let v3 = Home{
            domain      : 0,
            recipient   : @0x0,
            max_fee_bps : 0,
            min         : 0,
        };
        let v4 = Farm{
            guardian  : 0x1::option::none<address>(),
            home      : v3,
            sui_price : 0,
            swaps     : 0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::bucket::empty(0, v1),
            sui_sales : 0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::bucket::empty(0, v1),
            gas       : 0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::bucket::empty(0, v1),
            places    : 0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::bucket::empty(2000, v1),
            anchor    : v0,
            anchor_ms : v1,
            travel    : 400,
            loss      : 0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::bucket::empty(0, v1),
            placed_a  : 0,
            placed_b  : 0,
            held      : 0,
            lent      : false,
        };
        let v5 = Vault<T0, T1>{
            id                   : 0x2::object::new(arg6),
            version              : 1,
            owner                : 0x2::tx_context::sender(arg6),
            pending_owner        : 0x1::option::none<address>(),
            operator             : arg1,
            pool_id              : 0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>>(arg0),
            paused               : false,
            position             : 0x1::option::none<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(),
            balance_a            : 0x2::balance::zero<T0>(),
            balance_b            : 0x2::balance::zero<T1>(),
            balance_sui          : 0x2::balance::zero<0x2::sui::SUI>(),
            limits               : arg2,
            reference_tick       : v0,
            reference_updated_ms : 0x2::clock::timestamp_ms(arg5),
            seq                  : 0,
            last_action_ms       : 0,
            recent_actions       : vector[],
            fast                 : v2,
            farm                 : v4,
        };
        let v6 = VaultCreated{
            vault    : 0x2::object::id<Vault<T0, T1>>(&v5),
            pool     : 0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>>(arg0),
            owner    : 0x2::tx_context::sender(arg6),
            operator : arg1,
        };
        0x2::event::emit<VaultCreated>(v6);
        v5
    }

    public fun collect_reward<T0, T1, T2>(arg0: &mut Vault<T0, T1>, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        assert_operator_or_owner<T0, T1>(arg0, arg4);
        assert_pool<T0, T1>(arg0, arg2);
        assert!(0x1::option::is_some<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(&arg0.position), 9);
        let v0 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::collect_reward<T0, T1, T2>(arg3, arg1, arg2, 0x1::option::borrow_mut<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(&mut arg0.position));
        send_or_destroy<T2>(v0, arg0.owner, arg4);
        let v1 = RewardCollected{
            vault    : 0x2::object::id<Vault<T0, T1>>(arg0),
            amount   : 0x2::balance::value<T2>(&v0),
            to_owner : true,
        };
        0x2::event::emit<RewardCollected>(v1);
    }

    public fun pool_id<T0, T1>(arg0: &Vault<T0, T1>) : 0x2::object::ID {
        arg0.pool_id
    }

    public fun accept_ownership<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x2::tx_context::TxContext) {
        assert!(arg0.pending_owner == 0x1::option::some<address>(0x2::tx_context::sender(arg1)), 20);
        arg0.owner = 0x2::tx_context::sender(arg1);
        arg0.pending_owner = 0x1::option::none<address>();
        let v0 = OwnerSet{
            vault : 0x2::object::id<Vault<T0, T1>>(arg0),
            owner : arg0.owner,
        };
        0x2::event::emit<OwnerSet>(v0);
    }

    public fun actions_last_24h<T0, T1>(arg0: &Vault<T0, T1>, arg1: &0x2::clock::Clock) : u64 {
        let v0 = &arg0.recent_actions;
        let v1 = 0;
        let v2 = 0;
        while (v2 < 0x1::vector::length<u64>(v0)) {
            if (elapsed(0x2::clock::timestamp_ms(arg1), *0x1::vector::borrow<u64>(v0, v2)) < 86400000) {
                v1 = v1 + 1;
            };
            v2 = v2 + 1;
        };
        v1
    }

    fun add_all<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position, arg4: &0x2::clock::Clock) {
        let (v0, v1) = balances<T0, T1>(arg0);
        add_upto<T0, T1>(arg0, arg1, arg2, arg3, v0, v1, arg4);
    }

    fun add_upto<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock) {
        let v0 = 0x1::u64::min(0x2::balance::value<T0>(&arg0.balance_a), arg4);
        let v1 = 0x1::u64::min(0x2::balance::value<T1>(&arg0.balance_b), arg5);
        let v2 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::lower_tick(arg3);
        let v3 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::upper_tick(arg3);
        let v4 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_tick_index<T0, T1>(arg2);
        let v5 = if (0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::lt(v4, v2)) {
            true
        } else if (0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::gte(v4, v3)) {
            false
        } else {
            assert!(v0 > 0 && v1 > 0, 19);
            let (_, _, v8) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_liquidity_by_amount(v2, v3, v4, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_sqrt_price<T0, T1>(arg2), v0, true);
            v8 <= v1
        };
        let v9 = if (v5) {
            v0
        } else {
            v1
        };
        assert!(v9 > 0, 19);
        let (v10, v11, v12, v13) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::add_liquidity_with_fixed_amount<T0, T1>(arg6, arg1, arg2, arg3, 0x2::balance::split<T0>(&mut arg0.balance_a, v0), 0x2::balance::split<T1>(&mut arg0.balance_b, v1), v9, v5);
        assert!(v10 <= v0 && v11 <= v1, 19);
        0x2::balance::join<T0>(&mut arg0.balance_a, v12);
        0x2::balance::join<T1>(&mut arg0.balance_b, v13);
        arg0.farm.placed_a = arg0.farm.placed_a + v10;
        arg0.farm.placed_b = arg0.farm.placed_b + v11;
    }

    fun assert_live_operator<T0, T1>(arg0: &Vault<T0, T1>, arg1: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg1) == arg0.operator, 2);
        assert!(!arg0.paused, 4);
        assert!(arg0.version == 1, 5);
    }

    fun assert_operator<T0, T1>(arg0: &Vault<T0, T1>, arg1: &0x2::tx_context::TxContext) {
        assert!(!arg0.farm.lent, 26);
        assert_live_operator<T0, T1>(arg0, arg1);
    }

    fun assert_operator_or_owner<T0, T1>(arg0: &Vault<T0, T1>, arg1: &0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg1);
        if (v0 == arg0.owner) {
            return
        };
        assert!(v0 == arg0.operator, 3);
        assert!(!arg0.farm.lent, 26);
        assert!(!arg0.paused, 4);
        assert!(arg0.version == 1, 5);
    }

    fun assert_owner<T0, T1>(arg0: &Vault<T0, T1>, arg1: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg1) == arg0.owner, 1);
    }

    fun assert_pool<T0, T1>(arg0: &Vault<T0, T1>, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>) {
        assert!(0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>>(arg1) == arg0.pool_id, 6);
    }

    fun at_anchor<T0, T1>(arg0: &Vault<T0, T1>, arg1: u64, arg2: u64) : u64 {
        0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::guard::worth(arg0.farm.anchor, arg1, arg2)
    }

    public fun balance_sui<T0, T1>(arg0: &Vault<T0, T1>) : u64 {
        0x2::balance::value<0x2::sui::SUI>(&arg0.balance_sui)
    }

    public fun balances<T0, T1>(arg0: &Vault<T0, T1>) : (u64, u64) {
        (0x2::balance::value<T0>(&arg0.balance_a), 0x2::balance::value<T1>(&arg0.balance_b))
    }

    fun book_exit<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: u64, arg2: u64, arg3: &0x2::clock::Clock) {
        let v0 = 0x2::clock::timestamp_ms(arg3);
        let v1 = at_anchor<T0, T1>(arg0, arg0.farm.placed_a, arg0.farm.placed_b);
        let v2 = at_anchor<T0, T1>(arg0, arg1, arg2);
        0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::bucket::give(&mut arg0.farm.loss, arg0.farm.held, v0);
        if (v2 >= v1) {
            0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::bucket::give(&mut arg0.farm.loss, v2 - v1, v0);
        } else {
            0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::bucket::take_upto(&mut arg0.farm.loss, v1 - v2, v0);
        };
        forget_position<T0, T1>(arg0);
    }

    fun book_trade<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: u64, arg2: u64, arg3: bool, arg4: &0x2::clock::Clock) {
        let (v0, v1) = if (arg3) {
            (at_anchor<T0, T1>(arg0, arg1, 0), arg2)
        } else {
            (arg1, at_anchor<T0, T1>(arg0, arg2, 0))
        };
        let v2 = 0x2::clock::timestamp_ms(arg4);
        if (v1 >= v0) {
            0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::bucket::give(&mut arg0.farm.loss, v1 - v0, v2);
        } else {
            assert!(v0 - v1 <= 0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::bucket::available(&arg0.farm.loss, v2), 27);
            0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::bucket::take(&mut arg0.farm.loss, v0 - v1, v2);
        };
    }

    fun check_price<T0, T1>(arg0: &Vault<T0, T1>, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>) {
        let v0 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_tick_index<T0, T1>(arg1);
        assert!(0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::guard::in_band(v0, arg0.limits.band_lower, arg0.limits.band_upper), 14);
        assert!(0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::guard::tick_distance(v0, arg0.reference_tick) <= arg0.limits.max_deviation_ticks, 13);
    }

    public fun collect_reward_a<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        assert_operator_or_owner<T0, T1>(arg0, arg4);
        assert_pool<T0, T1>(arg0, arg2);
        assert!(0x1::option::is_some<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(&arg0.position), 9);
        let v0 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::collect_reward<T0, T1, T0>(arg3, arg1, arg2, 0x1::option::borrow_mut<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(&mut arg0.position));
        0x2::balance::join<T0>(&mut arg0.balance_a, v0);
        let v1 = RewardCollected{
            vault    : 0x2::object::id<Vault<T0, T1>>(arg0),
            amount   : 0x2::balance::value<T0>(&v0),
            to_owner : false,
        };
        0x2::event::emit<RewardCollected>(v1);
    }

    public fun collect_reward_b<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        assert_operator_or_owner<T0, T1>(arg0, arg4);
        assert_pool<T0, T1>(arg0, arg2);
        assert!(0x1::option::is_some<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(&arg0.position), 9);
        let v0 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::collect_reward<T0, T1, T1>(arg3, arg1, arg2, 0x1::option::borrow_mut<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(&mut arg0.position));
        0x2::balance::join<T1>(&mut arg0.balance_b, v0);
        let v1 = RewardCollected{
            vault    : 0x2::object::id<Vault<T0, T1>>(arg0),
            amount   : 0x2::balance::value<T1>(&v0),
            to_owner : false,
        };
        0x2::event::emit<RewardCollected>(v1);
    }

    public fun collect_reward_sui<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        assert_operator_or_owner<T0, T1>(arg0, arg4);
        assert_pool<T0, T1>(arg0, arg2);
        assert!(0x1::option::is_some<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(&arg0.position), 9);
        let v0 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::collect_reward<T0, T1, 0x2::sui::SUI>(arg3, arg1, arg2, 0x1::option::borrow_mut<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(&mut arg0.position));
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.balance_sui, v0);
        let v1 = RewardCollected{
            vault    : 0x2::object::id<Vault<T0, T1>>(arg0),
            amount   : 0x2::balance::value<0x2::sui::SUI>(&v0),
            to_owner : false,
        };
        0x2::event::emit<RewardCollected>(v1);
    }

    public fun compound<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: u64, arg4: bool, arg5: u64, arg6: u64, arg7: &0x2::clock::Clock, arg8: &0x2::tx_context::TxContext) {
        assert_operator<T0, T1>(arg0, arg8);
        assert_pool<T0, T1>(arg0, arg2);
        assert!(arg3 == arg0.seq, 10);
        assert!(0x1::option::is_some<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(&arg0.position), 9);
        use_action<T0, T1>(arg0, arg7);
        check_price<T0, T1>(arg0, arg2);
        let v0 = 0x1::option::extract<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(&mut arg0.position);
        let (_, _, v3, v4) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::collect_fee<T0, T1>(arg7, arg1, arg2, &mut v0);
        let v5 = v4;
        let v6 = v3;
        gained<T0, T1>(arg0, 0x2::balance::value<T0>(&v6), 0x2::balance::value<T1>(&v5), arg7);
        0x2::balance::join<T0>(&mut arg0.balance_a, v6);
        0x2::balance::join<T1>(&mut arg0.balance_b, v5);
        if (arg5 > 0) {
            swap_checked<T0, T1>(arg0, arg1, arg2, arg4, arg5, arg6, arg7);
        };
        check_price<T0, T1>(arg0, arg2);
        let v7 = &mut v0;
        add_all<T0, T1>(arg0, arg1, arg2, v7, arg7);
        let v8 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::liquidity(&v0) - 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::liquidity(&v0);
        assert!(v8 > 0, 19);
        hold_worst<T0, T1>(arg0, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_tick_index<T0, T1>(arg2), arg7);
        0x1::option::fill<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(&mut arg0.position, v0);
        arg0.seq = arg0.seq + 1;
        let v9 = Compounded{
            vault           : 0x2::object::id<Vault<T0, T1>>(arg0),
            seq             : arg0.seq,
            position        : 0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(&v0),
            liquidity_added : v8,
        };
        0x2::event::emit<Compounded>(v9);
    }

    public fun create<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg1: address, arg2: Limits, arg3: u32, arg4: u32, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        share<T0, T1>(new<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6));
    }

    public fun deposit_a<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: 0x2::coin::Coin<T0>) {
        0x2::balance::join<T0>(&mut arg0.balance_a, 0x2::coin::into_balance<T0>(arg1));
    }

    public fun deposit_b<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: 0x2::coin::Coin<T1>) {
        0x2::balance::join<T1>(&mut arg0.balance_b, 0x2::coin::into_balance<T1>(arg1));
    }

    public fun deposit_position<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position, arg2: &0x2::tx_context::TxContext) {
        assert_owner<T0, T1>(arg0, arg2);
        assert!(0x1::option::is_none<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(&arg0.position), 8);
        assert!(0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::pool_id(&arg1) == arg0.pool_id, 6);
        0x1::option::fill<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(&mut arg0.position, arg1);
    }

    public fun deposit_sui<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: 0x2::coin::Coin<0x2::sui::SUI>) {
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.balance_sui, 0x2::coin::into_balance<0x2::sui::SUI>(arg1));
    }

    fun elapsed(arg0: u64, arg1: u64) : u64 {
        if (arg0 > arg1) {
            arg0 - arg1
        } else {
            0
        }
    }

    fun end_loan<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: 0x2::object::ID, arg2: u64, arg3: u64, arg4: &0x2::tx_context::TxContext) : u64 {
        assert_live_operator<T0, T1>(arg0, arg4);
        assert!(arg1 == 0x2::object::id<Vault<T0, T1>>(arg0), 25);
        assert!(arg3 < arg2, 16);
        arg0.farm.lent = false;
        arg2 - arg3
    }

    fun exit_position<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: &0x2::clock::Clock) : 0x1::option::Option<0x2::object::ID> {
        if (0x1::option::is_none<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(&arg0.position)) {
            return 0x1::option::none<0x2::object::ID>()
        };
        let v0 = 0x1::option::extract<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(&mut arg0.position);
        let v1 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::liquidity(&v0);
        let (v2, v3) = balances<T0, T1>(arg0);
        if (v1 > 0) {
            let (_, _, v6, v7) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::remove_liquidity<T0, T1>(arg1, arg2, &mut v0, v1, arg3);
            0x2::balance::join<T0>(&mut arg0.balance_a, v6);
            0x2::balance::join<T1>(&mut arg0.balance_b, v7);
        };
        let (_, _, v10, v11) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::collect_fee<T0, T1>(arg3, arg1, arg2, &mut v0);
        0x2::balance::join<T0>(&mut arg0.balance_a, v10);
        0x2::balance::join<T1>(&mut arg0.balance_b, v11);
        let (v12, v13) = balances<T0, T1>(arg0);
        book_exit<T0, T1>(arg0, v12 - v2, v13 - v3, arg3);
        if (0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::is_empty(&v0)) {
            0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::close_position_v2<T0, T1>(arg3, arg1, arg2, v0);
        } else {
            0x2::transfer::public_transfer<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(v0, arg0.owner);
        };
        0x1::option::some<0x2::object::ID>(0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(&v0))
    }

    public fun fast_limits<T0, T1>(arg0: &Vault<T0, T1>) : (bool, u32, u32) {
        (arg0.fast.enabled, arg0.fast.max_deviation_ticks, arg0.fast.max_width_ticks)
    }

    fun forget_position<T0, T1>(arg0: &mut Vault<T0, T1>) {
        arg0.farm.placed_a = 0;
        arg0.farm.placed_b = 0;
        arg0.farm.held = 0;
    }

    fun gained<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: u64, arg2: u64, arg3: &0x2::clock::Clock) {
        0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::bucket::give(&mut arg0.farm.loss, at_anchor<T0, T1>(arg0, arg1, arg2), 0x2::clock::timestamp_ms(arg3));
    }

    public fun guardian<T0, T1>(arg0: &Vault<T0, T1>) : 0x1::option::Option<address> {
        arg0.farm.guardian
    }

    public fun guards<T0, T1>(arg0: &Vault<T0, T1>, arg1: &0x2::clock::Clock) : (0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::I32, u32, u64, u64) {
        let v0 = &arg0.farm;
        (v0.anchor, v0.travel, 0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::bucket::cap(&v0.loss), 0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::bucket::available(&v0.loss, 0x2::clock::timestamp_ms(arg1)))
    }

    public fun has_position<T0, T1>(arg0: &Vault<T0, T1>) : bool {
        0x1::option::is_some<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(&arg0.position)
    }

    fun hold_worst<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::I32, arg2: &0x2::clock::Clock) {
        let v0 = 0x2::clock::timestamp_ms(arg2);
        let v1 = arg0.farm.placed_a;
        let v2 = arg0.farm.placed_b;
        let v3 = at_anchor<T0, T1>(arg0, v1, 0);
        let v4 = 0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::guard::worth(arg1, v1, 0);
        let v5 = at_anchor<T0, T1>(arg0, 0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::guard::fair_out(arg1, v2, false), 0);
        let v6 = if (v3 > v4) {
            v3 - v4
        } else {
            0
        };
        let v7 = if (v2 > v5) {
            v2 - v5
        } else {
            0
        };
        let v8 = 0x1::u64::max(v6, v7);
        let v9 = if (v8 <= 2) {
            0
        } else {
            v8
        };
        0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::bucket::give(&mut arg0.farm.loss, arg0.farm.held, v0);
        assert!(v9 <= 0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::bucket::available(&arg0.farm.loss, v0), 27);
        0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::bucket::take(&mut arg0.farm.loss, v9, v0);
        arg0.farm.held = v9;
    }

    public fun home<T0, T1>(arg0: &Vault<T0, T1>) : (u32, address, u64, u64) {
        let v0 = &arg0.farm.home;
        (v0.domain, v0.recipient, v0.max_fee_bps, v0.min)
    }

    public fun is_paused<T0, T1>(arg0: &Vault<T0, T1>) : bool {
        arg0.paused
    }

    public fun left_today<T0, T1>(arg0: &Vault<T0, T1>, arg1: &0x2::clock::Clock) : (u64, u64, u64, u64) {
        let v0 = &arg0.farm;
        let v1 = 0x2::clock::timestamp_ms(arg1);
        (0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::bucket::available(&v0.swaps, v1), 0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::bucket::available(&v0.sui_sales, v1), 0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::bucket::available(&v0.gas, v1), 0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::bucket::available(&v0.places, v1))
    }

    public fun lend_a<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: u64, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, LoanA) {
        assert_operator<T0, T1>(arg0, arg3);
        assert!(arg1 == arg0.seq, 10);
        assert!(arg2 > 0 && arg2 <= 0x2::balance::value<T0>(&arg0.balance_a), 16);
        arg0.farm.lent = true;
        let v0 = LoanA{
            vault  : 0x2::object::id<Vault<T0, T1>>(arg0),
            amount : arg2,
        };
        (0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg0.balance_a, arg2), arg3), v0)
    }

    public fun lend_b<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: u64, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T1>, LoanB) {
        assert_operator<T0, T1>(arg0, arg3);
        assert!(arg1 == arg0.seq, 10);
        assert!(arg2 > 0 && arg2 <= 0x2::balance::value<T1>(&arg0.balance_b), 16);
        arg0.farm.lent = true;
        let v0 = LoanB{
            vault  : 0x2::object::id<Vault<T0, T1>>(arg0),
            amount : arg2,
        };
        (0x2::coin::from_balance<T1>(0x2::balance::split<T1>(&mut arg0.balance_b, arg2), arg3), v0)
    }

    public fun lend_sui<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<0x2::sui::SUI>, LoanSui) {
        assert_operator<T0, T1>(arg0, arg2);
        let v0 = if (arg0.farm.sui_price > 0) {
            if (arg1 > 0) {
                arg1 <= 0x2::balance::value<0x2::sui::SUI>(&arg0.balance_sui)
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 16);
        arg0.farm.lent = true;
        let v1 = LoanSui{
            vault  : 0x2::object::id<Vault<T0, T1>>(arg0),
            amount : arg1,
        };
        (0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg0.balance_sui, arg1), arg2), v1)
    }

    public fun limits<T0, T1>(arg0: &Vault<T0, T1>) : Limits {
        arg0.limits
    }

    public fun migrate<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x2::tx_context::TxContext) {
        assert_owner<T0, T1>(arg0, arg1);
        assert!(arg0.version < 1, 5);
        arg0.version = 1;
    }

    fun move_anchor<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: u64) {
        let v0 = &mut arg0.farm;
        let v1 = 0x1::u64::min(elapsed(arg1, v0.anchor_ms), 86400000);
        let v2 = (((v0.travel as u64) * v1 / 86400000) as u32);
        if (0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::guard::tick_distance(v0.anchor, arg0.reference_tick) <= v2) {
            v0.anchor = arg0.reference_tick;
            v0.anchor_ms = arg1;
        } else if (v2 > 0) {
            v0.anchor = 0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::guard::step_toward(v0.anchor, arg0.reference_tick, v2);
            v0.anchor_ms = arg1 - v1 - (v2 as u64) * 86400000 / (v0.travel as u64);
        };
    }

    public fun new_limits(arg0: u32, arg1: u64, arg2: u64, arg3: u64, arg4: u32, arg5: u32, arg6: u64, arg7: u32, arg8: u32, arg9: u32) : Limits {
        let v0 = 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::from_u32(arg8);
        let v1 = 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::from_u32(arg9);
        let v2 = if (arg0 >= 1) {
            if (arg0 <= 1000) {
                if (arg1 >= 1) {
                    if (arg1 <= 500) {
                        if (arg2 >= 60000) {
                            if (arg2 <= 30 * 86400000) {
                                if (arg3 <= 48) {
                                    if (arg4 >= 2 * arg0) {
                                        if (arg5 >= arg4) {
                                            if (arg5 <= 2 * 0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::tick_math::max_tick()) {
                                                if (arg6 >= 10000) {
                                                    if (arg6 <= 86400000) {
                                                        if (arg7 >= 1) {
                                                            if (arg7 <= arg0) {
                                                                if (0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::lt(v0, v1)) {
                                                                    if (0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::gte(v0, 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::neg_from(0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::tick_math::max_tick()))) {
                                                                        0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::lte(v1, 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::from(0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::tick_math::max_tick()))
                                                                    } else {
                                                                        false
                                                                    }
                                                                } else {
                                                                    false
                                                                }
                                                            } else {
                                                                false
                                                            }
                                                        } else {
                                                            false
                                                        }
                                                    } else {
                                                        false
                                                    }
                                                } else {
                                                    false
                                                }
                                            } else {
                                                false
                                            }
                                        } else {
                                            false
                                        }
                                    } else {
                                        false
                                    }
                                } else {
                                    false
                                }
                            } else {
                                false
                            }
                        } else {
                            false
                        }
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v2, 7);
        Limits{
            max_deviation_ticks    : arg0,
            max_swap_loss_bps      : arg1,
            cooldown_ms            : arg2,
            max_actions_per_day    : arg3,
            min_width_ticks        : arg4,
            max_width_ticks        : arg5,
            observe_interval_ms    : arg6,
            observe_max_step_ticks : arg7,
            band_lower             : v0,
            band_upper             : v1,
        }
    }

    public fun observe<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) : bool {
        assert_operator_or_owner<T0, T1>(arg0, arg3);
        assert_pool<T0, T1>(arg0, arg1);
        let v0 = 0x2::clock::timestamp_ms(arg2);
        if (elapsed(v0, arg0.reference_updated_ms) < arg0.limits.observe_interval_ms) {
            return false
        };
        let v1 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_tick_index<T0, T1>(arg1);
        move_anchor<T0, T1>(arg0, v0);
        let v2 = 0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::guard::step_toward(arg0.reference_tick, v1, arg0.limits.observe_max_step_ticks);
        set_reference<T0, T1>(arg0, v2);
        arg0.reference_updated_ms = v0;
        let v3 = Observed{
            vault          : 0x2::object::id<Vault<T0, T1>>(arg0),
            reference_tick : arg0.reference_tick,
            spot_tick      : v1,
        };
        0x2::event::emit<Observed>(v3);
        true
    }

    public fun operator<T0, T1>(arg0: &Vault<T0, T1>) : address {
        arg0.operator
    }

    public fun owner<T0, T1>(arg0: &Vault<T0, T1>) : address {
        arg0.owner
    }

    public fun park<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: u64, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        assert_operator<T0, T1>(arg0, arg5);
        assert_pool<T0, T1>(arg0, arg2);
        assert!(arg0.fast.enabled, 22);
        assert!(arg3 == arg0.seq, 10);
        assert!(0x1::option::is_some<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(&arg0.position), 9);
        let v0 = exit_position<T0, T1>(arg0, arg1, arg2, arg4);
        arg0.seq = arg0.seq + 1;
        let v1 = Parked{
            vault    : 0x2::object::id<Vault<T0, T1>>(arg0),
            seq      : arg0.seq,
            position : 0x1::option::destroy_some<0x2::object::ID>(v0),
        };
        0x2::event::emit<Parked>(v1);
    }

    public fun pause<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg1);
        let v1 = if (v0 == arg0.owner) {
            true
        } else if (v0 == arg0.operator) {
            true
        } else {
            arg0.farm.guardian == 0x1::option::some<address>(v0)
        };
        assert!(v1, 3);
        arg0.paused = true;
        let v2 = PausedSet{
            vault  : 0x2::object::id<Vault<T0, T1>>(arg0),
            paused : true,
            by     : v0,
        };
        0x2::event::emit<PausedSet>(v2);
    }

    public fun pay_gas<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: u64, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        assert_operator<T0, T1>(arg0, arg3);
        assert!(arg1 > 0 && arg1 <= 0x2::balance::value<0x2::sui::SUI>(&arg0.balance_sui), 16);
        0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::bucket::take(&mut arg0.farm.gas, arg1, 0x2::clock::timestamp_ms(arg2));
        let v0 = arg0.operator;
        0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg0.balance_sui, arg1), arg3), v0);
        let v1 = GasPaid{
            vault    : 0x2::object::id<Vault<T0, T1>>(arg0),
            operator : v0,
            amount   : arg1,
        };
        0x2::event::emit<GasPaid>(v1);
    }

    public fun place<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: u64, arg4: u32, arg5: u32, arg6: u32, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = balances<T0, T1>(arg0);
        place_upto<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, v0, v1, arg7, arg8);
    }

    public fun place_upto<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: u64, arg4: u32, arg5: u32, arg6: u32, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) {
        assert_operator<T0, T1>(arg0, arg10);
        assert_pool<T0, T1>(arg0, arg2);
        assert!(arg0.fast.enabled, 22);
        assert!(arg3 == arg0.seq, 10);
        assert!(0x1::option::is_none<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(&arg0.position), 8);
        0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::bucket::take(&mut arg0.farm.places, 1, 0x2::clock::timestamp_ms(arg9));
        let v0 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_tick_index<T0, T1>(arg2);
        assert!(0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::eq(v0, 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::from_u32(arg4)), 21);
        assert!(0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::guard::in_band(v0, arg0.limits.band_lower, arg0.limits.band_upper), 14);
        assert!(0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::guard::tick_distance(v0, arg0.reference_tick) <= arg0.fast.max_deviation_ticks, 13);
        let v1 = 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::from_u32(arg5);
        let v2 = 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::from_u32(arg6);
        assert!(0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::lte(v1, v0) && 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::lt(v0, v2), 17);
        assert!(0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::guard::tick_distance(v2, v1) <= arg0.fast.max_width_ticks, 18);
        let v3 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::open_position<T0, T1>(arg1, arg2, arg5, arg6, arg10);
        let v4 = &mut v3;
        add_upto<T0, T1>(arg0, arg1, arg2, v4, arg7, arg8, arg9);
        let v5 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::liquidity(&v3);
        assert!(v5 > 0, 19);
        hold_worst<T0, T1>(arg0, v0, arg9);
        0x1::option::fill<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(&mut arg0.position, v3);
        arg0.seq = arg0.seq + 1;
        let v6 = Placed{
            vault      : 0x2::object::id<Vault<T0, T1>>(arg0),
            seq        : arg0.seq,
            position   : 0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(&v3),
            tick_lower : v1,
            tick_upper : v2,
            liquidity  : v5,
        };
        0x2::event::emit<Placed>(v6);
    }

    public fun position_id<T0, T1>(arg0: &Vault<T0, T1>) : 0x1::option::Option<0x2::object::ID> {
        if (0x1::option::is_some<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(&arg0.position)) {
            0x1::option::some<0x2::object::ID>(0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(0x1::option::borrow<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(&arg0.position)))
        } else {
            0x1::option::none<0x2::object::ID>()
        }
    }

    public fun position_info<T0, T1>(arg0: &Vault<T0, T1>) : (0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::I32, 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::I32, u128) {
        let v0 = 0x1::option::borrow<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(&arg0.position);
        (0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::lower_tick(v0), 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::upper_tick(v0), 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::liquidity(v0))
    }

    public fun rebalance<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: u64, arg4: u32, arg5: u32, arg6: bool, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) {
        assert_operator<T0, T1>(arg0, arg10);
        assert_pool<T0, T1>(arg0, arg2);
        assert!(arg3 == arg0.seq, 10);
        use_action<T0, T1>(arg0, arg9);
        check_price<T0, T1>(arg0, arg2);
        let v0 = exit_position<T0, T1>(arg0, arg1, arg2, arg9);
        if (arg7 > 0) {
            swap_checked<T0, T1>(arg0, arg1, arg2, arg6, arg7, arg8, arg9);
        };
        check_price<T0, T1>(arg0, arg2);
        let v1 = 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::from_u32(arg4);
        let v2 = 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::from_u32(arg5);
        let v3 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_tick_index<T0, T1>(arg2);
        assert!(0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::lte(v1, v3) && 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::lt(v3, v2), 17);
        let v4 = 0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::guard::tick_distance(v2, v1);
        assert!(v4 >= arg0.limits.min_width_ticks && v4 <= arg0.limits.max_width_ticks, 18);
        let v5 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::open_position<T0, T1>(arg1, arg2, arg4, arg5, arg10);
        let v6 = &mut v5;
        add_all<T0, T1>(arg0, arg1, arg2, v6, arg9);
        let v7 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::liquidity(&v5);
        assert!(v7 > 0, 19);
        hold_worst<T0, T1>(arg0, v3, arg9);
        0x1::option::fill<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(&mut arg0.position, v5);
        arg0.seq = arg0.seq + 1;
        let v8 = Rebalanced{
            vault        : 0x2::object::id<Vault<T0, T1>>(arg0),
            seq          : arg0.seq,
            old_position : v0,
            new_position : 0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(&v5),
            tick_lower   : v1,
            tick_upper   : v2,
            liquidity    : v7,
        };
        0x2::event::emit<Rebalanced>(v8);
    }

    public fun receive_a<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: 0x2::transfer::Receiving<0x2::coin::Coin<T0>>) {
        let v0 = 0x2::transfer::public_receive<0x2::coin::Coin<T0>>(&mut arg0.id, arg1);
        let v1 = Received{
            vault  : 0x2::object::id<Vault<T0, T1>>(arg0),
            kind   : 0,
            amount : 0x2::coin::value<T0>(&v0),
        };
        0x2::event::emit<Received>(v1);
        deposit_a<T0, T1>(arg0, v0);
    }

    public fun receive_b<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: 0x2::transfer::Receiving<0x2::coin::Coin<T1>>) {
        let v0 = 0x2::transfer::public_receive<0x2::coin::Coin<T1>>(&mut arg0.id, arg1);
        let v1 = Received{
            vault  : 0x2::object::id<Vault<T0, T1>>(arg0),
            kind   : 1,
            amount : 0x2::coin::value<T1>(&v0),
        };
        0x2::event::emit<Received>(v1);
        deposit_b<T0, T1>(arg0, v0);
    }

    public fun receive_funds_b<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: u64) {
        let v0 = Received{
            vault  : 0x2::object::id<Vault<T0, T1>>(arg0),
            kind   : 1,
            amount : arg1,
        };
        0x2::event::emit<Received>(v0);
        0x2::balance::join<T1>(&mut arg0.balance_b, 0x2::balance::redeem_funds<T1>(0x2::balance::withdraw_funds_from_object<T1>(&mut arg0.id, arg1)));
    }

    public fun receive_sui<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: 0x2::transfer::Receiving<0x2::coin::Coin<0x2::sui::SUI>>) {
        let v0 = 0x2::transfer::public_receive<0x2::coin::Coin<0x2::sui::SUI>>(&mut arg0.id, arg1);
        let v1 = Received{
            vault  : 0x2::object::id<Vault<T0, T1>>(arg0),
            kind   : 2,
            amount : 0x2::coin::value<0x2::sui::SUI>(&v0),
        };
        0x2::event::emit<Received>(v1);
        deposit_sui<T0, T1>(arg0, v0);
    }

    public fun reference_tick<T0, T1>(arg0: &Vault<T0, T1>) : 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::I32 {
        arg0.reference_tick
    }

    public fun rescue<T0, T1, T2: store + key>(arg0: &mut Vault<T0, T1>, arg1: 0x2::transfer::Receiving<T2>, arg2: &0x2::tx_context::TxContext) {
        assert_owner<T0, T1>(arg0, arg2);
        0x2::transfer::public_transfer<T2>(0x2::transfer::public_receive<T2>(&mut arg0.id, arg1), arg0.owner);
    }

    public fun rescue_funds<T0, T1, T2>(arg0: &mut Vault<T0, T1>, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) {
        assert_owner<T0, T1>(arg0, arg2);
        send_or_destroy<T2>(0x2::balance::redeem_funds<T2>(0x2::balance::withdraw_funds_from_object<T2>(&mut arg0.id, arg1)), arg0.owner, arg2);
    }

    fun send_balances<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &mut 0x2::tx_context::TxContext) : (u64, u64, u64) {
        let v0 = 0x2::balance::withdraw_all<T0>(&mut arg0.balance_a);
        let v1 = 0x2::balance::withdraw_all<T1>(&mut arg0.balance_b);
        let v2 = 0x2::balance::withdraw_all<0x2::sui::SUI>(&mut arg0.balance_sui);
        send_or_destroy<T0>(v0, arg0.owner, arg1);
        send_or_destroy<T1>(v1, arg0.owner, arg1);
        send_or_destroy<0x2::sui::SUI>(v2, arg0.owner, arg1);
        (0x2::balance::value<T0>(&v0), 0x2::balance::value<T1>(&v1), 0x2::balance::value<0x2::sui::SUI>(&v2))
    }

    public fun send_home<T0, T1: drop>(arg0: &mut Vault<T0, T1>, arg1: u64, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : 0xeb14978abfe93a37c5d5bf86a0623b923553a5f0e794daac7724f1e2fdbfb830::deposit_for_burn::DepositForBurnWithPackageAuthTicket<T1, HubAuth> {
        assert_operator_or_owner<T0, T1>(arg0, arg3);
        let v0 = arg0.farm.home;
        assert!(v0.recipient != @0x0, 23);
        assert!(arg1 > 0 && arg1 <= 0x2::balance::value<T1>(&arg0.balance_b), 24);
        assert!(arg1 >= v0.min || 0x2::tx_context::sender(arg3) == arg0.owner, 24);
        assert!((arg2 as u128) * 10000 <= (arg1 as u128) * (v0.max_fee_bps as u128), 24);
        let v1 = SentHome{
            vault     : 0x2::object::id<Vault<T0, T1>>(arg0),
            amount    : arg1,
            domain    : v0.domain,
            recipient : v0.recipient,
            max_fee   : arg2,
        };
        0x2::event::emit<SentHome>(v1);
        let v2 = HubAuth{dummy_field: false};
        0xeb14978abfe93a37c5d5bf86a0623b923553a5f0e794daac7724f1e2fdbfb830::deposit_for_burn::create_deposit_for_burn_with_package_auth_ticket<T1, HubAuth>(0x2::coin::from_balance<T1>(0x2::balance::split<T1>(&mut arg0.balance_b, arg1), arg3), v0.domain, v0.recipient, @0x0, (arg2 as u256), 2000, b"", v2)
    }

    fun send_or_destroy<T0>(arg0: 0x2::balance::Balance<T0>, arg1: address, arg2: &mut 0x2::tx_context::TxContext) {
        if (0x2::balance::value<T0>(&arg0) == 0) {
            0x2::balance::destroy_zero<T0>(arg0);
        } else {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(arg0, arg2), arg1);
        };
    }

    public fun seq<T0, T1>(arg0: &Vault<T0, T1>) : u64 {
        arg0.seq
    }

    public fun set_farm_limits<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        assert_owner<T0, T1>(arg0, arg7);
        let v0 = 0x2::clock::timestamp_ms(arg6);
        0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::bucket::set_cap(&mut arg0.farm.swaps, arg1, v0);
        0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::bucket::set_cap(&mut arg0.farm.sui_sales, arg2, v0);
        0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::bucket::set_cap(&mut arg0.farm.gas, arg4, v0);
        0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::bucket::set_cap(&mut arg0.farm.places, arg5, v0);
        arg0.farm.sui_price = arg3;
        let v1 = FarmLimitsSet{
            vault     : 0x2::object::id<Vault<T0, T1>>(arg0),
            swaps     : arg1,
            sui_sales : arg2,
            sui_price : arg3,
            gas       : arg4,
            places    : arg5,
        };
        0x2::event::emit<FarmLimitsSet>(v1);
    }

    public fun set_fast_limits<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: bool, arg2: u32, arg3: u32, arg4: &0x2::tx_context::TxContext) {
        assert_owner<T0, T1>(arg0, arg4);
        let v0 = if (!arg1) {
            true
        } else if (arg2 <= 50) {
            if (arg3 >= 1) {
                arg3 <= 200
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 7);
        let v1 = FastLimits{
            enabled             : arg1,
            max_deviation_ticks : arg2,
            max_width_ticks     : arg3,
        };
        arg0.fast = v1;
        let v2 = FastLimitsSet{
            vault : 0x2::object::id<Vault<T0, T1>>(arg0),
            fast  : arg0.fast,
        };
        0x2::event::emit<FastLimitsSet>(v2);
    }

    public fun set_guardian<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: 0x1::option::Option<address>, arg2: &0x2::tx_context::TxContext) {
        assert_owner<T0, T1>(arg0, arg2);
        arg0.farm.guardian = arg1;
        let v0 = GuardianSet{
            vault    : 0x2::object::id<Vault<T0, T1>>(arg0),
            guardian : arg1,
        };
        0x2::event::emit<GuardianSet>(v0);
    }

    public fun set_guards<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: u32, arg2: u64, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        assert_owner<T0, T1>(arg0, arg4);
        assert!(arg1 >= arg0.limits.max_deviation_ticks && arg1 <= 2000, 7);
        let v0 = 0x2::clock::timestamp_ms(arg3);
        move_anchor<T0, T1>(arg0, v0);
        arg0.farm.travel = arg1;
        0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::bucket::set_cap(&mut arg0.farm.loss, arg2, v0);
        let v1 = arg0.reference_tick;
        set_reference<T0, T1>(arg0, v1);
        let v2 = GuardsSet{
            vault  : 0x2::object::id<Vault<T0, T1>>(arg0),
            travel : arg1,
            loss   : arg2,
        };
        0x2::event::emit<GuardsSet>(v2);
    }

    public fun set_home<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: u32, arg2: address, arg3: u64, arg4: u64, arg5: &0x2::tx_context::TxContext) {
        assert_owner<T0, T1>(arg0, arg5);
        assert!(arg3 <= 10, 7);
        let v0 = Home{
            domain      : arg1,
            recipient   : arg2,
            max_fee_bps : arg3,
            min         : arg4,
        };
        arg0.farm.home = v0;
        let v1 = HomeSet{
            vault : 0x2::object::id<Vault<T0, T1>>(arg0),
            home  : arg0.farm.home,
        };
        0x2::event::emit<HomeSet>(v1);
    }

    public fun set_limits<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: Limits, arg2: &0x2::tx_context::TxContext) {
        assert_owner<T0, T1>(arg0, arg2);
        arg0.limits = arg1;
        arg0.farm.anchor = 0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::guard::clamp(arg0.farm.anchor, arg1.band_lower, arg1.band_upper);
        let v0 = arg0.reference_tick;
        set_reference<T0, T1>(arg0, v0);
        let v1 = LimitsSet{
            vault  : 0x2::object::id<Vault<T0, T1>>(arg0),
            limits : arg1,
        };
        0x2::event::emit<LimitsSet>(v1);
    }

    public fun set_operator<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: address, arg2: &0x2::tx_context::TxContext) {
        assert_owner<T0, T1>(arg0, arg2);
        arg0.operator = arg1;
        let v0 = OperatorSet{
            vault    : 0x2::object::id<Vault<T0, T1>>(arg0),
            operator : arg1,
        };
        0x2::event::emit<OperatorSet>(v0);
    }

    fun set_reference<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::I32) {
        arg0.reference_tick = 0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::guard::clamp(0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::guard::step_toward(arg0.farm.anchor, arg1, arg0.farm.travel), arg0.limits.band_lower, arg0.limits.band_upper);
    }

    public fun set_reference_to_spot<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: u32, arg3: u32, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        assert_owner<T0, T1>(arg0, arg5);
        assert_pool<T0, T1>(arg0, arg1);
        let v0 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_tick_index<T0, T1>(arg1);
        assert!(0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::guard::in_band(v0, arg0.limits.band_lower, arg0.limits.band_upper), 14);
        assert!(0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::guard::tick_distance(v0, 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::from_u32(arg2)) <= arg3, 21);
        arg0.reference_tick = v0;
        arg0.reference_updated_ms = 0x2::clock::timestamp_ms(arg4);
        arg0.farm.anchor = v0;
        arg0.farm.anchor_ms = 0x2::clock::timestamp_ms(arg4);
        let v1 = Observed{
            vault          : 0x2::object::id<Vault<T0, T1>>(arg0),
            reference_tick : v0,
            spot_tick      : v0,
        };
        0x2::event::emit<Observed>(v1);
    }

    public fun settle_a<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: LoanA, arg3: 0x2::coin::Coin<T0>, arg4: 0x2::coin::Coin<T1>, arg5: u64, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        let LoanA {
            vault  : v0,
            amount : v1,
        } = arg2;
        let v2 = end_loan<T0, T1>(arg0, v0, v1, 0x2::coin::value<T0>(&arg3), arg7);
        assert_pool<T0, T1>(arg0, arg1);
        check_price<T0, T1>(arg0, arg1);
        let v3 = 0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::guard::loan_floor(arg0.reference_tick, v2, true, arg0.limits.max_swap_loss_bps);
        0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::bucket::take(&mut arg0.farm.swaps, 0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::guard::fair_out(arg0.reference_tick, v2, true), 0x2::clock::timestamp_ms(arg6));
        let v4 = 0x2::coin::value<T1>(&arg4);
        assert!(v4 >= v3 && v4 >= arg5, 15);
        book_trade<T0, T1>(arg0, v2, v4, true, arg6);
        0x2::balance::join<T0>(&mut arg0.balance_a, 0x2::coin::into_balance<T0>(arg3));
        0x2::balance::join<T1>(&mut arg0.balance_b, 0x2::coin::into_balance<T1>(arg4));
        arg0.seq = arg0.seq + 1;
        let v5 = Traded{
            vault      : v0,
            kind       : 0,
            amount_in  : v2,
            amount_out : v4,
            floor      : v3,
        };
        0x2::event::emit<Traded>(v5);
    }

    public fun settle_b<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: LoanB, arg3: 0x2::coin::Coin<T1>, arg4: 0x2::coin::Coin<T0>, arg5: u64, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        let LoanB {
            vault  : v0,
            amount : v1,
        } = arg2;
        let v2 = end_loan<T0, T1>(arg0, v0, v1, 0x2::coin::value<T1>(&arg3), arg7);
        assert_pool<T0, T1>(arg0, arg1);
        check_price<T0, T1>(arg0, arg1);
        let v3 = 0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::guard::loan_floor(arg0.reference_tick, v2, false, arg0.limits.max_swap_loss_bps);
        0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::bucket::take(&mut arg0.farm.swaps, v2, 0x2::clock::timestamp_ms(arg6));
        let v4 = 0x2::coin::value<T0>(&arg4);
        assert!(v4 >= v3 && v4 >= arg5, 15);
        book_trade<T0, T1>(arg0, v2, v4, false, arg6);
        0x2::balance::join<T1>(&mut arg0.balance_b, 0x2::coin::into_balance<T1>(arg3));
        0x2::balance::join<T0>(&mut arg0.balance_a, 0x2::coin::into_balance<T0>(arg4));
        arg0.seq = arg0.seq + 1;
        let v5 = Traded{
            vault      : v0,
            kind       : 1,
            amount_in  : v2,
            amount_out : v4,
            floor      : v3,
        };
        0x2::event::emit<Traded>(v5);
    }

    public fun settle_sui<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: LoanSui, arg2: 0x2::coin::Coin<0x2::sui::SUI>, arg3: 0x2::coin::Coin<T1>, arg4: u64, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        let LoanSui {
            vault  : v0,
            amount : v1,
        } = arg1;
        let v2 = end_loan<T0, T1>(arg0, v0, v1, 0x2::coin::value<0x2::sui::SUI>(&arg2), arg6);
        0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::bucket::take(&mut arg0.farm.sui_sales, v2, 0x2::clock::timestamp_ms(arg5));
        let v3 = ((((v2 as u128) * (arg0.farm.sui_price as u128) + 1000000000 - 1) / 1000000000) as u64);
        let v4 = 0x2::coin::value<T1>(&arg3);
        assert!(v4 >= v3 && v4 >= arg4, 15);
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.balance_sui, 0x2::coin::into_balance<0x2::sui::SUI>(arg2));
        0x2::balance::join<T1>(&mut arg0.balance_b, 0x2::coin::into_balance<T1>(arg3));
        let v5 = Traded{
            vault      : v0,
            kind       : 2,
            amount_in  : v2,
            amount_out : v4,
            floor      : v3,
        };
        0x2::event::emit<Traded>(v5);
    }

    public fun share<T0, T1>(arg0: Vault<T0, T1>) {
        0x2::transfer::share_object<Vault<T0, T1>>(arg0);
    }

    public fun sui_price<T0, T1>(arg0: &Vault<T0, T1>) : u64 {
        arg0.farm.sui_price
    }

    fun swap_checked<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: bool, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock) {
        let v0 = if (arg3) {
            0x2::balance::value<T0>(&arg0.balance_a)
        } else {
            0x2::balance::value<T1>(&arg0.balance_b)
        };
        assert!(arg4 <= v0, 16);
        let v1 = if (arg3) {
            0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::tick_math::min_sqrt_price()
        } else {
            0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::tick_math::max_sqrt_price()
        };
        let (v2, v3, v4) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::flash_swap<T0, T1>(arg6, arg1, arg2, arg3, true, arg4, v1);
        let v5 = v4;
        let v6 = v3;
        let v7 = v2;
        let v8 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap_pay_amount<T0, T1>(&v5);
        assert!(v8 <= arg4, 16);
        let v9 = if (arg3) {
            0x2::balance::value<T1>(&v6)
        } else {
            0x2::balance::value<T0>(&v7)
        };
        if (arg3) {
            0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::repay_flash_swap<T0, T1>(arg1, arg2, 0x2::balance::split<T0>(&mut arg0.balance_a, v8), 0x2::balance::zero<T1>(), v5);
        } else {
            0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::repay_flash_swap<T0, T1>(arg1, arg2, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(&mut arg0.balance_b, v8), v5);
        };
        0x2::balance::join<T0>(&mut arg0.balance_a, v7);
        0x2::balance::join<T1>(&mut arg0.balance_b, v6);
        assert!(v9 >= 0xabd01bd94e6558cb28e3afe0441926403eea4ec774b98bfeb330d93c13a39d31::guard::min_out(arg0.reference_tick, v8, arg3, arg0.limits.max_swap_loss_bps) && v9 >= arg5, 15);
        book_trade<T0, T1>(arg0, v8, v9, arg3, arg6);
        let v10 = Swapped{
            vault      : 0x2::object::id<Vault<T0, T1>>(arg0),
            a2b        : arg3,
            amount_in  : v8,
            amount_out : v9,
        };
        0x2::event::emit<Swapped>(v10);
    }

    public fun swap_idle<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: u64, arg4: bool, arg5: u64, arg6: u64, arg7: &0x2::clock::Clock, arg8: &0x2::tx_context::TxContext) {
        assert_operator<T0, T1>(arg0, arg8);
        assert_pool<T0, T1>(arg0, arg2);
        assert!(arg3 == arg0.seq, 10);
        assert!(arg5 > 0, 16);
        use_action<T0, T1>(arg0, arg7);
        check_price<T0, T1>(arg0, arg2);
        swap_checked<T0, T1>(arg0, arg1, arg2, arg4, arg5, arg6, arg7);
        check_price<T0, T1>(arg0, arg2);
        arg0.seq = arg0.seq + 1;
    }

    public fun transfer_ownership<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: address, arg2: &0x2::tx_context::TxContext) {
        assert_owner<T0, T1>(arg0, arg2);
        arg0.pending_owner = 0x1::option::some<address>(arg1);
    }

    public fun unpause<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x2::tx_context::TxContext) {
        assert_owner<T0, T1>(arg0, arg1);
        arg0.paused = false;
        let v0 = PausedSet{
            vault  : 0x2::object::id<Vault<T0, T1>>(arg0),
            paused : false,
            by     : 0x2::tx_context::sender(arg1),
        };
        0x2::event::emit<PausedSet>(v0);
    }

    fun use_action<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x2::clock::Clock) {
        let v0 = 0x2::clock::timestamp_ms(arg1);
        assert!(arg0.last_action_ms == 0 || elapsed(v0, arg0.last_action_ms) >= arg0.limits.cooldown_ms, 11);
        let v1 = vector[];
        let v2 = arg0.recent_actions;
        0x1::vector::reverse<u64>(&mut v2);
        let v3 = 0;
        while (v3 < 0x1::vector::length<u64>(&v2)) {
            let v4 = 0x1::vector::pop_back<u64>(&mut v2);
            if (elapsed(v0, v4) < 86400000) {
                0x1::vector::push_back<u64>(&mut v1, v4);
            };
            v3 = v3 + 1;
        };
        0x1::vector::destroy_empty<u64>(v2);
        arg0.recent_actions = v1;
        assert!(0x1::vector::length<u64>(&arg0.recent_actions) < arg0.limits.max_actions_per_day, 12);
        0x1::vector::push_back<u64>(&mut arg0.recent_actions, v0);
        arg0.last_action_ms = v0;
    }

    public fun withdraw_balances<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &mut 0x2::tx_context::TxContext) {
        assert_owner<T0, T1>(arg0, arg1);
        let (v0, v1, v2) = send_balances<T0, T1>(arg0, arg1);
        let v3 = Withdrawn{
            vault      : 0x2::object::id<Vault<T0, T1>>(arg0),
            amount_a   : v0,
            amount_b   : v1,
            amount_sui : v2,
            position   : 0x1::option::none<0x2::object::ID>(),
        };
        0x2::event::emit<Withdrawn>(v3);
    }

    public fun withdraw_position<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x2::tx_context::TxContext) {
        assert_owner<T0, T1>(arg0, arg1);
        assert!(0x1::option::is_some<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(&arg0.position), 9);
        let v0 = 0x1::option::extract<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(&mut arg0.position);
        forget_position<T0, T1>(arg0);
        0x2::transfer::public_transfer<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(v0, arg0.owner);
        let v1 = Withdrawn{
            vault      : 0x2::object::id<Vault<T0, T1>>(arg0),
            amount_a   : 0,
            amount_b   : 0,
            amount_sui : 0,
            position   : 0x1::option::some<0x2::object::ID>(0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::position::Position>(&v0)),
        };
        0x2::event::emit<Withdrawn>(v1);
    }

    // decompiled from Move bytecode v7
}

