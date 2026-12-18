module 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault {
    struct Vault has key {
        id: 0x2::object::UID,
        owner: address,
        funds: 0x2::balance::Balance<0x2::sui::SUI>,
        strategies: 0x2::vec_map::VecMap<StrategyKey, Strategy>,
        filled: 0x2::table::Table<FillKey, bool>,
        busy: bool,
    }

    struct StrategyKey has copy, drop, store {
        venue: 0x1::type_name::TypeName,
        quote: 0x1::type_name::TypeName,
    }

    struct FillKey has copy, drop, store {
        strategy: StrategyKey,
        launch: 0x2::object::ID,
    }

    struct Strategy has copy, drop, store {
        revision: u64,
        spent: u64,
        policy: 0x1::option::Option<Policy>,
    }

    struct Policy has copy, drop, store {
        relayer: address,
        beneficiary: address,
        trade_cap: u64,
        budget: u64,
        expires_at_ms: u64,
        min_out: u64,
        max_fee_bps: u64,
        fee_cap: u64,
        max_venue_fee_bps: u64,
        pool: 0x2::object::ID,
        min_quote_rate: u64,
        min_refund_rate: u64,
        filter_digest: vector<u8>,
    }

    struct Order<phantom T0, phantom T1, phantom T2> {
        terms: Terms,
        payment: 0x2::balance::Balance<T2>,
        tokens: 0x2::balance::Balance<T0>,
    }

    struct Terms has drop {
        vault: 0x2::object::ID,
        key: FillKey,
        revision: u64,
        input: u64,
        route: 0x1::option::Option<0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::Route>,
        policy: Policy,
        recipient: address,
        bps: u64,
        market_input: u64,
    }

    struct Conversion<phantom T0, phantom T1, phantom T2, phantom T3> {
        terms: Terms,
        tokens: 0x2::balance::Balance<T0>,
        amount: u64,
        min_rate: u64,
    }

    struct Deposited has copy, drop {
        vault: 0x2::object::ID,
        amount: u64,
    }

    struct Withdrawn has copy, drop {
        vault: 0x2::object::ID,
        amount: u64,
    }

    struct StrategyChanged has copy, drop {
        vault: 0x2::object::ID,
        key: StrategyKey,
        strategy: Strategy,
    }

    struct Filled<phantom T0> has copy, drop {
        vault: 0x2::object::ID,
        revision: u64,
        launch: 0x2::object::ID,
        beneficiary: address,
        spent: u64,
        tokens: u64,
        fee: u64,
        refund: u64,
        strategy: StrategyKey,
        fee_recipient: address,
        fee_bps: u64,
    }

    struct ExitPolicy has copy, drop, store {
        bonded_only: bool,
        revision: u64,
        target_bps: u64,
        slippage_bps: u64,
    }

    struct ExitStep has copy, drop, store {
        through_bps: u64,
        target_bps: u64,
    }

    struct ExitPlan has copy, drop, store {
        revision: u64,
        bonded_only: bool,
        slippage_bps: u64,
        steps: vector<ExitStep>,
    }

    struct ExitLadderEnabled has copy, drop {
        vault: 0x2::object::ID,
        key: StrategyKey,
        plan: ExitPlan,
    }

    struct ProgressKey has copy, drop, store {
        fill: FillKey,
    }

    struct ExitProgress has copy, drop, store {
        original_tokens: u64,
        original_cost: u64,
        step: u64,
    }

    struct PositionReduced<phantom T0> has copy, drop {
        vault: 0x2::object::ID,
        key: FillKey,
        received_sui: u64,
        remaining_tokens: u64,
        next_minimum_sui: u64,
    }

    struct Position<phantom T0> has store {
        bonded_only: bool,
        tokens: 0x2::balance::Balance<T0>,
        revision: u64,
        minimum_sui: u64,
        slippage_bps: u64,
    }

    struct SellOrder<phantom T0> {
        bonded_only: bool,
        sale: Sale<T0>,
        tokens: 0x2::balance::Balance<T0>,
    }

    struct Sale<phantom T0> {
        vault: 0x2::object::ID,
        key: FillKey,
        minimum_sui: u64,
    }

    struct Proceeds<phantom T0, phantom T1> {
        sale: Sale<T0>,
        payment: 0x2::balance::Balance<T1>,
    }

    struct AutoSellEnabled has copy, drop {
        vault: 0x2::object::ID,
        key: StrategyKey,
        policy: ExitPolicy,
    }

    struct PositionOpened<phantom T0> has copy, drop {
        vault: 0x2::object::ID,
        key: FillKey,
        minimum_sui: u64,
    }

    struct StopKey has copy, drop, store {
        strategy: StrategyKey,
    }

    struct StopsEnabled has copy, drop, store {
        vault: 0x2::object::ID,
        key: StrategyKey,
        revision: u64,
        loss_bps: u64,
        trail_bps: u64,
        floor_bps: u64,
    }

    struct PositionReturned<phantom T0> has copy, drop {
        vault: 0x2::object::ID,
        key: FillKey,
        amount: u64,
    }

    struct PositionWithdrawn<phantom T0> has copy, drop {
        vault: 0x2::object::ID,
        key: FillKey,
        amount: u64,
    }

    struct PositionSold<phantom T0> has copy, drop {
        vault: 0x2::object::ID,
        key: FillKey,
        received_sui: u64,
    }

    struct CoinWithdrawn<phantom T0> has copy, drop {
        vault: 0x2::object::ID,
        coin: 0x2::object::ID,
        amount: u64,
    }

    struct PairTicket<phantom T0, phantom T1> {
        vault: 0x2::object::ID,
        binding: 0x2::object::ID,
    }

    fun assert_owner(arg0: &Vault, arg1: &0x2::tx_context::TxContext) {
        assert!(arg0.owner == 0x2::tx_context::sender(arg1), 0);
        assert!(!arg0.busy, 4);
    }

    fun authorize_exits<T0: drop, T1>(arg0: &mut Vault, arg1: bool, arg2: vector<u64>, arg3: vector<u64>, arg4: u64, arg5: &0x2::tx_context::TxContext) {
        assert_owner(arg0, arg5);
        let v0 = strategy_key<T0, T1>();
        assert!(0x2::vec_map::contains<StrategyKey, Strategy>(&arg0.strategies, &v0), 1);
        let v1 = 0x2::vec_map::get<StrategyKey, Strategy>(&arg0.strategies, &v0);
        assert!(0x1::option::is_some<Policy>(&v1.policy), 1);
        let v2 = 0x1::option::borrow<Policy>(&v1.policy);
        assert!(v2.beneficiary == arg0.owner && v2.relayer != arg0.owner, 1);
        let v3 = v1.revision;
        if (0x2::dynamic_field::exists<StrategyKey>(&arg0.id, v0)) {
            assert!(0x2::dynamic_field::borrow<StrategyKey, ExitPlan>(&arg0.id, v0).revision != v3, 1);
        };
        let v4 = 0x1::vector::length<u64>(&arg2);
        let v5 = if (v4 <= 8) {
            if (v4 == 0x1::vector::length<u64>(&arg3)) {
                arg4 < 10000
            } else {
                false
            }
        } else {
            false
        };
        assert!(v5, 5);
        let v6 = 0;
        let v7 = v6;
        let v8 = 0x1::vector::empty<ExitStep>();
        let v9 = 0;
        while (v9 < v4) {
            let v10 = *0x1::vector::borrow<u64>(&arg2, v9);
            let v11 = *0x1::vector::borrow<u64>(&arg3, v9);
            let v12 = if (v10 > v6) {
                if (v10 <= 10000) {
                    v11 >= 10000
                } else {
                    false
                }
            } else {
                false
            };
            assert!(v12, 5);
            assert!(0x1::u64::mul_div(v2.min_out, v10 - v6, 10000) > 0, 5);
            assert!(minimum_return(v2.trade_cap, 1, 1, v11, arg1) <= 18446744073709551615, 5);
            let v13 = ExitStep{
                through_bps : v10,
                target_bps  : v11,
            };
            0x1::vector::push_back<ExitStep>(&mut v8, v13);
            v7 = v10;
            v9 = v9 + 1;
        };
        assert!(v7 == 10000, 5);
        let v14 = ExitPlan{
            revision     : v3,
            bonded_only  : arg1,
            slippage_bps : arg4,
            steps        : v8,
        };
        0x2::dynamic_field::replace<StrategyKey, ExitPlan, ExitPlan>(&mut arg0.id, v0, v14);
        if (v4 == 1) {
            let v15 = ExitPolicy{
                bonded_only  : arg1,
                revision     : v3,
                target_bps   : *0x1::vector::borrow<u64>(&arg3, 0),
                slippage_bps : arg4,
            };
            let v16 = AutoSellEnabled{
                vault  : 0x2::object::uid_to_inner(&arg0.id),
                key    : v0,
                policy : v15,
            };
            0x2::event::emit<AutoSellEnabled>(v16);
        } else {
            let v17 = ExitLadderEnabled{
                vault : 0x2::object::uid_to_inner(&arg0.id),
                key   : v0,
                plan  : v14,
            };
            0x2::event::emit<ExitLadderEnabled>(v17);
        };
    }

    public fun convert_proceeds<T0, T1, T2: drop>(arg0: Proceeds<T0, T1>, arg1: &T2, arg2: &0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::Protocol, arg3: 0x2::object::ID) : (0x2::balance::Balance<T1>, Sale<T0>) {
        0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::automatic_route<T2>(arg2, arg3);
        assert!(0x1::type_name::with_original_ids<T1>() != 0x1::type_name::with_original_ids<0x2::sui::SUI>(), 4);
        let Proceeds {
            sale    : v0,
            payment : v1,
        } = arg0;
        (v1, v0)
    }

    public fun create(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = Vault{
            id         : 0x2::object::new(arg0),
            owner      : 0x2::tx_context::sender(arg0),
            funds      : 0x2::balance::zero<0x2::sui::SUI>(),
            strategies : 0x2::vec_map::empty<StrategyKey, Strategy>(),
            filled     : 0x2::table::new<FillKey, bool>(arg0),
            busy       : false,
        };
        0x2::transfer::share_object<Vault>(v0);
    }

    fun deliver_purchase<T0>(arg0: &mut Vault, arg1: FillKey, arg2: u64, arg3: address, arg4: 0x2::balance::Balance<T0>, arg5: u64, arg6: &mut 0x2::tx_context::TxContext) {
        if (0x2::dynamic_field::exists<StrategyKey>(&arg0.id, arg1.strategy)) {
            let v0 = *0x2::dynamic_field::borrow<StrategyKey, ExitPlan>(&arg0.id, arg1.strategy);
            if (v0.revision == arg2) {
                let v1 = ExitProgress{
                    original_tokens : 0x2::balance::value<T0>(&arg4),
                    original_cost   : arg5,
                    step            : 0,
                };
                let v2 = step_minimum(&v0, &v1);
                if (0x1::vector::length<ExitStep>(&v0.steps) > 1) {
                    let v3 = ProgressKey{fill: arg1};
                    0x2::dynamic_field::add<ProgressKey, ExitProgress>(&mut arg0.id, v3, v1);
                };
                let v4 = Position<T0>{
                    bonded_only  : v0.bonded_only,
                    tokens       : arg4,
                    revision     : arg2,
                    minimum_sui  : v2,
                    slippage_bps : v0.slippage_bps,
                };
                0x2::dynamic_field::add<FillKey, Position<T0>>(&mut arg0.id, arg1, v4);
                let v5 = PositionOpened<T0>{
                    vault       : 0x2::object::uid_to_inner(&arg0.id),
                    key         : arg1,
                    minimum_sui : v2,
                };
                0x2::event::emit<PositionOpened<T0>>(v5);
                return
            };
        };
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(arg4, arg6), arg3);
    }

    public fun deposit(arg0: &mut Vault, arg1: 0x2::coin::Coin<0x2::sui::SUI>, arg2: &mut 0x2::tx_context::TxContext) {
        assert_owner(arg0, arg2);
        let v0 = 0x2::coin::value<0x2::sui::SUI>(&arg1);
        assert!(v0 > 0, 5);
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.funds, 0x2::coin::into_balance<0x2::sui::SUI>(arg1));
        let v1 = Deposited{
            vault  : 0x2::object::uid_to_inner(&arg0.id),
            amount : v0,
        };
        0x2::event::emit<Deposited>(v1);
    }

    public fun deposit_position<T0, T1, T2>(arg0: &mut Vault, arg1: 0x2::object::ID, arg2: 0x2::coin::Coin<T0>, arg3: &0x2::tx_context::TxContext) {
        assert_owner(arg0, arg3);
        let v0 = FillKey{
            strategy : strategy_key<T1, T2>(),
            launch   : arg1,
        };
        assert!(0x2::table::contains<FillKey, bool>(&arg0.filled, v0) && !0x2::dynamic_field::exists<FillKey>(&arg0.id, v0), 11);
        let v1 = 0x2::coin::value<T0>(&arg2);
        assert!(v1 > 0, 5);
        let v2 = Position<T0>{
            bonded_only  : false,
            tokens       : 0x2::coin::into_balance<T0>(arg2),
            revision     : 0,
            minimum_sui  : 1,
            slippage_bps : 0,
        };
        0x2::dynamic_field::add<FillKey, Position<T0>>(&mut arg0.id, v0, v2);
        let v3 = PositionReturned<T0>{
            vault  : 0x2::object::uid_to_inner(&arg0.id),
            key    : v0,
            amount : v1,
        };
        0x2::event::emit<PositionReturned<T0>>(v3);
    }

    public fun enable_auto_sell<T0: drop, T1>(arg0: &mut Vault, arg1: u64, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) {
        set_exit_policy<T0, T1>(arg0, false, arg1, arg2, arg3);
    }

    public fun finish_buy<T0, T1>(arg0: &mut Vault, arg1: Order<T0, T1, 0x2::sui::SUI>, arg2: &mut 0x2::tx_context::TxContext) {
        let Order {
            terms   : v0,
            payment : v1,
            tokens  : v2,
        } = arg1;
        let v3 = v2;
        let v4 = v1;
        let v5 = v0;
        assert!(arg0.busy && 0x2::object::uid_to_inner(&arg0.id) == v5.vault, 4);
        let v6 = 0x2::vec_map::get_mut<StrategyKey, Strategy>(&mut arg0.strategies, &v5.key.strategy);
        assert!(v6.revision == v5.revision && v5.market_input > 0, 4);
        let v7 = 0x2::balance::value<T0>(&v3);
        let v8 = 0x2::balance::value<0x2::sui::SUI>(&v4);
        assert!(v7 >= v5.policy.min_out && v8 < v5.input, 3);
        let v9 = v5.input - v8;
        let v10 = 0x1::u64::mul_div(v9, v5.bps, 10000);
        let v11 = v5.policy.beneficiary;
        v6.spent = v6.spent + v9 + v10;
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.funds, v4);
        0x2::table::add<FillKey, bool>(&mut arg0.filled, v5.key, true);
        arg0.busy = false;
        if (v10 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg0.funds, v10), arg2), v5.recipient);
        };
        deliver_purchase<T0>(arg0, v5.key, v5.revision, v11, v3, v9 + v10, arg2);
        let v12 = Filled<T0>{
            vault         : v5.vault,
            revision      : v5.revision,
            launch        : v5.key.launch,
            beneficiary   : v11,
            spent         : v9,
            tokens        : v7,
            fee           : v10,
            refund        : v8,
            strategy      : v5.key.strategy,
            fee_recipient : v5.recipient,
            fee_bps       : v5.bps,
        };
        0x2::event::emit<Filled<T0>>(v12);
    }

    public fun finish_conversion<T0, T1, T2, T3: drop>(arg0: Conversion<T0, T1, T2, T3>, arg1: &T3, arg2: 0x2::balance::Balance<T2>) : Order<T0, T1, T2> {
        let Conversion {
            terms    : v0,
            tokens   : v1,
            amount   : v2,
            min_rate : v3,
        } = arg0;
        assert!((0x2::balance::value<T2>(&arg2) as u128) * 1000000000 >= (v2 as u128) * (v3 as u128), 6);
        Order<T0, T1, T2>{
            terms   : v0,
            payment : arg2,
            tokens  : v1,
        }
    }

    public fun finish_pair_buy<T0, T1>(arg0: &mut Vault, arg1: Order<T0, T1, 0x2::sui::SUI>, arg2: PairTicket<T0, T1>, arg3: &mut 0x2::tx_context::TxContext) {
        let PairTicket {
            vault   : v0,
            binding : v1,
        } = arg2;
        assert!(v1 == arg1.terms.vault && v0 == 0x2::object::uid_to_inner(&arg0.id), 4);
        arg1.terms.vault = v0;
        arg1.terms.key.strategy.quote = 0x1::type_name::with_original_ids<0x2::sui::SUI>();
        finish_buy<T0, T1>(arg0, arg1, arg3);
    }

    public fun finish_sell<T0>(arg0: &mut Vault, arg1: Proceeds<T0, 0x2::sui::SUI>, arg2: &mut 0x2::tx_context::TxContext) {
        let Proceeds {
            sale    : v0,
            payment : v1,
        } = arg1;
        let v2 = v1;
        let Sale {
            vault       : v3,
            key         : v4,
            minimum_sui : v5,
        } = v0;
        assert!(arg0.busy && v3 == 0x2::object::uid_to_inner(&arg0.id), 4);
        let v6 = 0x2::balance::value<0x2::sui::SUI>(&v2);
        assert!(v6 >= v5, 3);
        arg0.busy = false;
        0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(v2, arg2), arg0.owner);
        if (0x2::dynamic_field::exists<FillKey>(&arg0.id, v4)) {
            let v7 = 0x2::dynamic_field::borrow<FillKey, Position<T0>>(&arg0.id, v4);
            let v8 = PositionReduced<T0>{
                vault            : v3,
                key              : v4,
                received_sui     : v6,
                remaining_tokens : 0x2::balance::value<T0>(&v7.tokens),
                next_minimum_sui : v7.minimum_sui,
            };
            0x2::event::emit<PositionReduced<T0>>(v8);
        } else {
            let v9 = PositionSold<T0>{
                vault        : v3,
                key          : v4,
                received_sui : v6,
            };
            0x2::event::emit<PositionSold<T0>>(v9);
        };
    }

    public fun max_venue_fee_bps<T0, T1, T2>(arg0: &Order<T0, T1, T2>) : u64 {
        arg0.terms.policy.max_venue_fee_bps
    }

    public fun min_out<T0, T1, T2>(arg0: &Order<T0, T1, T2>) : u64 {
        arg0.terms.policy.min_out
    }

    fun minimum_return(arg0: u64, arg1: u64, arg2: u64, arg3: u64, arg4: bool) : u256 {
        let v0 = (arg0 as u256) * (arg1 as u256);
        let v1 = (arg2 as u256);
        if (arg4) {
            0x1::u256::max(0x1::u256::div_ceil(v0 * (arg3 as u256), v1 * 10000), v0 / v1 + 1)
        } else {
            0x1::u256::div_ceil(v0 * (arg3 as u256), v1 * 10000)
        }
    }

    fun portion(arg0: &ExitPlan, arg1: &ExitProgress) : u64 {
        let v0 = arg1.step;
        let v1 = arg1.original_tokens;
        let v2 = if (v0 == 0) {
            0
        } else {
            0x1::vector::borrow<ExitStep>(&arg0.steps, v0 - 1).through_bps
        };
        0x1::u64::mul_div(v1, 0x1::vector::borrow<ExitStep>(&arg0.steps, v0).through_bps, 10000) - 0x1::u64::mul_div(v1, v2, 10000)
    }

    fun prepare_sale<T0, T1, T2>(arg0: &mut Vault, arg1: &0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::Protocol, arg2: 0x2::object::ID, arg3: 0x1::option::Option<u64>, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) : SellOrder<T0> {
        let (_, _) = 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::fees(arg1, 0x1::type_name::with_original_ids<T1>());
        assert!(!arg0.busy, 4);
        let v2 = strategy_key<T1, T2>();
        let v3 = FillKey{
            strategy : v2,
            launch   : arg2,
        };
        assert!(0x2::dynamic_field::exists_with_type<FillKey, Position<T0>>(&arg0.id, v3), 11);
        let v4 = 0x2::dynamic_field::borrow<FillKey, Position<T0>>(&arg0.id, v3);
        let v5 = 0x2::vec_map::get<StrategyKey, Strategy>(&arg0.strategies, &v2);
        assert!(0x1::option::is_some<Policy>(&v5.policy) && v5.revision == v4.revision, 2);
        let v6 = 0x1::option::borrow<Policy>(&v5.policy);
        let v7 = 0x2::clock::timestamp_ms(arg6);
        let v8 = if (0x2::tx_context::sender(arg7) == v6.relayer) {
            if (v7 <= arg5) {
                v7 < v6.expires_at_ms
            } else {
                false
            }
        } else {
            false
        };
        assert!(v8, 2);
        let v9 = ProgressKey{fill: v3};
        let v10 = 0x2::dynamic_field::exists<ProgressKey>(&arg0.id, v9);
        assert!(v10 == 0x1::option::is_some<u64>(&arg3), 2);
        if (v10) {
            assert!(0x2::dynamic_field::borrow<ProgressKey, ExitProgress>(&arg0.id, v9).step == *0x1::option::borrow<u64>(&arg3), 2);
        };
        assert!(arg4 >= v4.minimum_sui, 3);
        let v11 = if (v10) {
            take_step<T0>(arg0, v3, v9)
        } else {
            take_position<T0>(arg0, v3)
        };
        arg0.busy = true;
        let v12 = Sale<T0>{
            vault       : 0x2::object::uid_to_inner(&arg0.id),
            key         : v3,
            minimum_sui : 0x1::u64::max(v4.minimum_sui, 0x1::u64::mul_div_ceil(arg4, 10000 - v4.slippage_bps, 10000)),
        };
        SellOrder<T0>{
            bonded_only : v4.bonded_only,
            sale        : v12,
            tokens      : v11,
        }
    }

    public fun raise_minimum_output<T0, T1, T2>(arg0: &mut Order<T0, T1, T2>, arg1: u64) {
        assert!(arg1 >= arg0.terms.policy.min_out, 3);
        arg0.terms.policy.min_out = arg1;
    }

    public fun record_purchase<T0, T1: drop, T2>(arg0: &mut Order<T0, T1, T2>, arg1: &T1, arg2: 0x2::balance::Balance<T2>, arg3: 0x2::balance::Balance<T0>) {
        assert!(0x2::balance::value<T2>(&arg2) < arg0.terms.market_input && 0x2::balance::value<T0>(&arg3) >= min_out<T0, T1, T2>(arg0), 3);
        assert!(0x2::balance::value<T0>(&arg0.tokens) == 0 && 0x2::balance::value<T2>(&arg0.payment) == 0, 4);
        0x2::balance::join<T2>(&mut arg0.payment, arg2);
        0x2::balance::join<T0>(&mut arg0.tokens, arg3);
    }

    public fun record_sale<T0, T1>(arg0: Sale<T0>, arg1: 0x2::balance::Balance<T1>) : Proceeds<T0, T1> {
        assert!(0x2::balance::value<T1>(&arg1) > 0, 3);
        Proceeds<T0, T1>{
            sale    : arg0,
            payment : arg1,
        }
    }

    fun release_for_sale<T0, T1: drop>(arg0: SellOrder<T0>, arg1: &0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::Protocol, arg2: 0x2::object::ID) : (0x2::balance::Balance<T0>, Sale<T0>) {
        let (_, _) = 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::fees(arg1, 0x1::type_name::with_original_ids<T1>());
        assert!(arg0.sale.key.launch == arg2, 4);
        let SellOrder {
            bonded_only : _,
            sale        : v3,
            tokens      : v4,
        } = arg0;
        (v4, v3)
    }

    public fun revoke_strategy<T0: drop, T1>(arg0: &mut Vault, arg1: &mut 0x2::tx_context::TxContext) {
        assert_owner(arg0, arg1);
        let v0 = strategy_key<T0, T1>();
        assert!(0x2::vec_map::contains<StrategyKey, Strategy>(&arg0.strategies, &v0), 1);
        let v1 = 0x2::vec_map::get_mut<StrategyKey, Strategy>(&mut arg0.strategies, &v0);
        assert!(0x1::option::is_some<Policy>(&v1.policy), 1);
        v1.revision = v1.revision + 1;
        v1.policy = 0x1::option::none<Policy>();
        let v2 = StrategyChanged{
            vault    : 0x2::object::uid_to_inner(&arg0.id),
            key      : v0,
            strategy : *v1,
        };
        0x2::event::emit<StrategyChanged>(v2);
    }

    public fun route_buy<T0, T1, T2, T3: drop>(arg0: Order<T0, T1, 0x2::sui::SUI>, arg1: &0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::Protocol, arg2: 0x2::object::ID, arg3: u64, arg4: u64, arg5: vector<u8>, arg6: &mut 0x2::tx_context::TxContext) : (Order<T0, T1, 0x2::sui::SUI>, PairTicket<T0, T1>) {
        let v0 = &mut arg0.terms;
        let v1 = 0x1::type_name::with_original_ids<0x2::sui::SUI>();
        let v2 = 0x1::type_name::with_original_ids<T2>();
        let v3 = if (v0.market_input == 0) {
            if (0x1::option::is_none<0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::Route>(&v0.route)) {
                v0.key.strategy.quote == v1
            } else {
                false
            }
        } else {
            false
        };
        assert!(v3, 4);
        let v4 = if (v2 != v1) {
            if (v2 != 0x1::type_name::with_original_ids<T0>()) {
                !0x1::type_name::is_primitive(&v2)
            } else {
                false
            }
        } else {
            false
        };
        assert!(v4, 1);
        let v5 = if (arg3 > 0) {
            if (arg4 > 0) {
                0x1::vector::length<u8>(&arg5) <= 512
            } else {
                false
            }
        } else {
            false
        };
        assert!(v5, 1);
        let v6 = b"sniper/all-pairs/v1:";
        0x1::vector::append<u8>(&mut v6, arg5);
        assert!(0x1::hash::sha2_256(v6) == v0.policy.filter_digest, 1);
        let v7 = 0x2::object::id_from_address(0x2::tx_context::fresh_object_address(arg6));
        v0.vault = v7;
        v0.key.strategy.quote = v2;
        v0.route = 0x1::option::some<0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::Route>(0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::automatic_route<T3>(arg1, arg2));
        v0.policy.pool = arg2;
        v0.policy.min_quote_rate = arg3;
        v0.policy.min_refund_rate = arg4;
        let v8 = PairTicket<T0, T1>{
            vault   : v0.vault,
            binding : v7,
        };
        (arg0, v8)
    }

    public fun sell_now<T0, T1, T2>(arg0: &mut Vault, arg1: 0x2::object::ID, arg2: u64, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : SellOrder<T0> {
        assert_owner(arg0, arg5);
        assert!(arg2 > 0, 3);
        assert!(0x2::clock::timestamp_ms(arg4) <= arg3, 2);
        let v0 = FillKey{
            strategy : strategy_key<T1, T2>(),
            launch   : arg1,
        };
        assert!(0x2::dynamic_field::exists_with_type<FillKey, Position<T0>>(&arg0.id, v0), 11);
        let v1 = ProgressKey{fill: v0};
        0x2::dynamic_field::remove_opt<ProgressKey, ExitProgress>(&mut arg0.id, v1);
        let v2 = take_position<T0>(arg0, v0);
        arg0.busy = true;
        let v3 = Sale<T0>{
            vault       : 0x2::object::uid_to_inner(&arg0.id),
            key         : v0,
            minimum_sui : arg2,
        };
        SellOrder<T0>{
            bonded_only : false,
            sale        : v3,
            tokens      : v2,
        }
    }

    public fun sell_when_bonded<T0: drop, T1>(arg0: &mut Vault, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) {
        set_exit_policy<T0, T1>(arg0, true, 10000, arg1, arg2);
    }

    public fun set_exit_ladder<T0: drop, T1>(arg0: &mut Vault, arg1: bool, arg2: vector<u64>, arg3: vector<u64>, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(0x1::vector::length<u64>(&arg2) >= 2, 5);
        authorize_exits<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5);
    }

    public fun set_exit_policy<T0: drop, T1>(arg0: &mut Vault, arg1: bool, arg2: u64, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x1::vector::empty<u64>();
        0x1::vector::push_back<u64>(&mut v0, arg2);
        authorize_exits<T0, T1>(arg0, arg1, vector[10000], v0, arg3, arg4);
    }

    public fun set_stops<T0: drop, T1>(arg0: &mut Vault, arg1: u64, arg2: u64, arg3: u64, arg4: &0x2::tx_context::TxContext) {
        assert_owner(arg0, arg4);
        let v0 = strategy_key<T0, T1>();
        assert!(0x2::vec_map::contains<StrategyKey, Strategy>(&arg0.strategies, &v0), 1);
        let v1 = 0x2::vec_map::get<StrategyKey, Strategy>(&arg0.strategies, &v0);
        let v2 = v1.revision;
        assert!(0x1::option::is_some<Policy>(&v1.policy) && 0x2::dynamic_field::exists<StrategyKey>(&arg0.id, v0), 1);
        let v3 = 0x2::dynamic_field::borrow<StrategyKey, ExitPlan>(&arg0.id, v0);
        assert!(v3.revision == v2 && !v3.bonded_only, 1);
        let v4 = if (0x1::u64::max(arg1, arg2) > 0) {
            if (0x1::u64::max(arg1, arg2) < 10000) {
                if (arg3 > 0) {
                    arg3 <= 10000 - 0x1::u64::max(arg1, arg2)
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v4, 5);
        let v5 = StopKey{strategy: v0};
        if (0x2::dynamic_field::exists<StopKey>(&arg0.id, v5)) {
            assert!(0x2::dynamic_field::borrow<StopKey, StopsEnabled>(&arg0.id, v5).revision != v2, 1);
        };
        let v6 = StopsEnabled{
            vault     : 0x2::object::uid_to_inner(&arg0.id),
            key       : v0,
            revision  : v2,
            loss_bps  : arg1,
            trail_bps : arg2,
            floor_bps : arg3,
        };
        0x2::dynamic_field::replace<StopKey, StopsEnabled, StopsEnabled>(&mut arg0.id, v5, v6);
        0x2::event::emit<StopsEnabled>(v6);
    }

    public fun set_strategy<T0: drop, T1>(arg0: &mut Vault, arg1: &0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::Protocol, arg2: address, arg3: address, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: u64, arg10: u64, arg11: 0x2::object::ID, arg12: u64, arg13: u64, arg14: vector<u8>, arg15: &0x2::clock::Clock, arg16: &mut 0x2::tx_context::TxContext) {
        let v0 = strategy_key<T0, T1>();
        let (_, v2) = 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::fees(arg1, v0.venue);
        assert_owner(arg0, arg16);
        assert!(arg2 != @0x0 && arg3 != @0x0, 1);
        let v3 = if (arg4 > 0) {
            if (arg7 > 0) {
                arg6 > 0x2::clock::timestamp_ms(arg15)
            } else {
                false
            }
        } else {
            false
        };
        assert!(v3, 1);
        let v4 = if (arg8 <= 10000) {
            if (arg8 >= v2) {
                arg10 <= 10000
            } else {
                false
            }
        } else {
            false
        };
        assert!(v4, 1);
        assert!(0x1::vector::length<u8>(&arg14) == 32, 1);
        let v5 = 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::route(arg1, v0.quote, arg11);
        if (0x1::option::is_some<0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::Route>(&v5)) {
            assert!(arg12 > 0 && arg13 > 0, 1);
        } else {
            assert!(arg12 == 0 && arg13 == 0, 1);
        };
        let v6 = Policy{
            relayer           : arg2,
            beneficiary       : arg3,
            trade_cap         : arg4,
            budget            : arg5,
            expires_at_ms     : arg6,
            min_out           : arg7,
            max_fee_bps       : arg8,
            fee_cap           : arg9,
            max_venue_fee_bps : arg10,
            pool              : arg11,
            min_quote_rate    : arg12,
            min_refund_rate   : arg13,
            filter_digest     : arg14,
        };
        let v7 = 0x2::vec_map::contains<StrategyKey, Strategy>(&arg0.strategies, &v0);
        let v8 = if (v7) {
            *0x2::vec_map::get<StrategyKey, Strategy>(&arg0.strategies, &v0)
        } else {
            Strategy{revision: 0, spent: 0, policy: 0x1::option::none<Policy>()}
        };
        let v9 = v8;
        assert!(arg5 > v9.spent && v9.policy != 0x1::option::some<Policy>(v6), 1);
        assert!(v7 || 0x2::vec_map::length<StrategyKey, Strategy>(&arg0.strategies) < 32, 5);
        let v10 = Strategy{
            revision : v9.revision + 1,
            spent    : v9.spent,
            policy   : 0x1::option::some<Policy>(v6),
        };
        if (v7) {
            *0x2::vec_map::get_mut<StrategyKey, Strategy>(&mut arg0.strategies, &v0) = v10;
        } else {
            0x2::vec_map::insert<StrategyKey, Strategy>(&mut arg0.strategies, v0, v10);
        };
        let v11 = StrategyChanged{
            vault    : 0x2::object::uid_to_inner(&arg0.id),
            key      : v0,
            strategy : v10,
        };
        0x2::event::emit<StrategyChanged>(v11);
    }

    public fun start_buy<T0, T1: drop, T2>(arg0: &mut Vault, arg1: &0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::Protocol, arg2: 0x2::object::ID, arg3: u64, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) : Order<T0, T1, 0x2::sui::SUI> {
        let v0 = strategy_key<T1, T2>();
        let (v1, v2) = 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::fees(arg1, v0.venue);
        let v3 = FillKey{
            strategy : v0,
            launch   : arg2,
        };
        assert!(!arg0.busy && 0x2::vec_map::contains<StrategyKey, Strategy>(&arg0.strategies, &v0), 1);
        assert!(arg4 > 0 && 0x2::clock::timestamp_ms(arg6) <= arg5, 2);
        assert!(!0x2::table::contains<FillKey, bool>(&arg0.filled, v3) && 0x2::table::length<FillKey, bool>(&arg0.filled) < 1000000, 2);
        let v4 = 0x1::type_name::with_original_ids<T0>();
        assert!(v4 != v0.quote && v4 != 0x1::type_name::with_original_ids<0x2::sui::SUI>(), 1);
        let v5 = 0x2::vec_map::get<StrategyKey, Strategy>(&arg0.strategies, &v0);
        assert!(0x1::option::is_some<Policy>(&v5.policy) && v5.revision == arg3, 2);
        let v6 = *0x1::option::borrow<Policy>(&v5.policy);
        assert!(0x2::tx_context::sender(arg7) == v6.relayer && 0x2::clock::timestamp_ms(arg6) < v6.expires_at_ms, 2);
        let v7 = 0x1::u64::min(v2, v6.max_fee_bps);
        let v8 = 0x1::u64::mul_div(arg4, v7, 10000);
        let v9 = (arg4 as u128) + (v8 as u128);
        assert!(v8 <= v6.fee_cap && v9 <= (v6.trade_cap as u128), 5);
        assert!(v9 <= ((v6.budget - v5.spent) as u128), 5);
        assert!(v9 <= (0x2::balance::value<0x2::sui::SUI>(&arg0.funds) as u128), 5);
        let v10 = Terms{
            vault        : 0x2::object::uid_to_inner(&arg0.id),
            key          : v3,
            revision     : arg3,
            input        : arg4,
            route        : 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::route(arg1, v0.quote, v6.pool),
            policy       : v6,
            recipient    : v1,
            bps          : v7,
            market_input : 0,
        };
        arg0.busy = true;
        Order<T0, T1, 0x2::sui::SUI>{
            terms   : v10,
            payment : 0x2::balance::split<0x2::sui::SUI>(&mut arg0.funds, arg4),
            tokens  : 0x2::balance::zero<T0>(),
        }
    }

    public fun start_conversion<T0, T1, T2, T3, T4: drop>(arg0: Order<T0, T1, T2>, arg1: &T4, arg2: 0x2::object::ID) : (0x2::balance::Balance<T2>, Conversion<T0, T1, T3, T4>) {
        let Order {
            terms   : v0,
            payment : v1,
            tokens  : v2,
        } = arg0;
        let v3 = v2;
        let v4 = v1;
        let v5 = v0;
        assert!(0x1::option::is_some<0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::Route>(&v5.route), 4);
        0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::assert_router<T4>(0x1::option::borrow<0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::Route>(&v5.route), arg2);
        let v6 = if (v5.market_input == 0) {
            assert!(0x1::type_name::with_original_ids<T2>() == 0x1::type_name::with_original_ids<0x2::sui::SUI>() && 0x1::type_name::with_original_ids<T3>() == v5.key.strategy.quote, 4);
            v5.policy.min_quote_rate
        } else {
            let v7 = if (0x1::type_name::with_original_ids<T2>() == v5.key.strategy.quote) {
                if (0x1::type_name::with_original_ids<T3>() == 0x1::type_name::with_original_ids<0x2::sui::SUI>()) {
                    0x2::balance::value<T0>(&v3) > 0
                } else {
                    false
                }
            } else {
                false
            };
            assert!(v7, 4);
            v5.policy.min_refund_rate
        };
        let v8 = Conversion<T0, T1, T3, T4>{
            terms    : v5,
            tokens   : v3,
            amount   : 0x2::balance::value<T2>(&v4),
            min_rate : v6,
        };
        (v4, v8)
    }

    public fun start_sell<T0, T1, T2>(arg0: &mut Vault, arg1: &0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::Protocol, arg2: 0x2::object::ID, arg3: u64, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : SellOrder<T0> {
        prepare_sale<T0, T1, T2>(arg0, arg1, arg2, 0x1::option::none<u64>(), arg3, arg4, arg5, arg6)
    }

    public fun start_sell_step<T0, T1, T2>(arg0: &mut Vault, arg1: &0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::Protocol, arg2: 0x2::object::ID, arg3: u64, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) : SellOrder<T0> {
        prepare_sale<T0, T1, T2>(arg0, arg1, arg2, 0x1::option::some<u64>(arg3), arg4, arg5, arg6, arg7)
    }

    public fun start_stop<T0, T1, T2>(arg0: &mut Vault, arg1: &0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::Protocol, arg2: 0x2::object::ID, arg3: u64, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) : SellOrder<T0> {
        let v0 = strategy_key<T1, T2>();
        let (_, _) = 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::fees(arg1, v0.venue);
        assert!(!arg0.busy, 4);
        let v3 = FillKey{
            strategy : v0,
            launch   : arg2,
        };
        let v4 = StopKey{strategy: v0};
        assert!(0x2::dynamic_field::exists_with_type<FillKey, Position<T0>>(&arg0.id, v3) && 0x2::dynamic_field::exists<StopKey>(&arg0.id, v4), 11);
        let v5 = 0x2::dynamic_field::borrow<StopKey, StopsEnabled>(&arg0.id, v4);
        let v6 = 0x2::dynamic_field::borrow<FillKey, Position<T0>>(&arg0.id, v3);
        let v7 = 0x2::vec_map::get<StrategyKey, Strategy>(&arg0.strategies, &v0);
        let v8 = if (0x1::option::is_some<Policy>(&v7.policy)) {
            if (v7.revision == v6.revision) {
                if (v5.revision == v6.revision) {
                    arg3 == 0x2::balance::value<T0>(&v6.tokens)
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v8, 2);
        let v9 = 0x1::option::borrow<Policy>(&v7.policy);
        let v10 = 0x2::clock::timestamp_ms(arg6);
        let v11 = if (0x2::tx_context::sender(arg7) == v9.relayer) {
            if (v10 <= arg5) {
                v10 < v9.expires_at_ms
            } else {
                false
            }
        } else {
            false
        };
        assert!(v11, 2);
        let v12 = 0x2::dynamic_field::borrow<StrategyKey, ExitPlan>(&arg0.id, v0);
        let v13 = ProgressKey{fill: v3};
        let v14 = if (0x1::vector::length<ExitStep>(&v12.steps) > 1) {
            let v15 = 0x2::dynamic_field::borrow<ProgressKey, ExitProgress>(&arg0.id, v13);
            (minimum_return(v15.original_cost, arg3, v15.original_tokens, v5.floor_bps, false) as u64)
        } else {
            0x1::u64::mul_div_ceil(0x1::u64::mul_div(v6.minimum_sui, 10000, 0x1::vector::borrow<ExitStep>(&v12.steps, 0).target_bps), v5.floor_bps, 10000)
        };
        assert!(v14 > 0 && arg4 >= v14, 3);
        0x2::dynamic_field::remove_opt<ProgressKey, ExitProgress>(&mut arg0.id, v13);
        let v16 = take_position<T0>(arg0, v3);
        arg0.busy = true;
        let v17 = Sale<T0>{
            vault       : 0x2::object::uid_to_inner(&arg0.id),
            key         : v3,
            minimum_sui : 0x1::u64::max(v14, 0x1::u64::mul_div_ceil(arg4, 10000 - v6.slippage_bps, 10000)),
        };
        SellOrder<T0>{
            bonded_only : false,
            sale        : v17,
            tokens      : v16,
        }
    }

    fun step_minimum(arg0: &ExitPlan, arg1: &ExitProgress) : u64 {
        (minimum_return(arg1.original_cost, portion(arg0, arg1), arg1.original_tokens, 0x1::vector::borrow<ExitStep>(&arg0.steps, arg1.step).target_bps, arg0.bonded_only) as u64)
    }

    fun strategy_key<T0, T1>() : StrategyKey {
        StrategyKey{
            venue : 0x1::type_name::with_original_ids<T0>(),
            quote : 0x1::type_name::with_original_ids<T1>(),
        }
    }

    public fun take_bonded_position<T0, T1: drop>(arg0: SellOrder<T0>, arg1: &T1, arg2: &0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::Protocol, arg3: 0x2::object::ID) : (0x2::balance::Balance<T0>, Sale<T0>) {
        release_for_sale<T0, T1>(arg0, arg2, arg3)
    }

    public fun take_for_sale<T0, T1: drop>(arg0: SellOrder<T0>, arg1: &T1, arg2: &0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::Protocol, arg3: 0x2::object::ID) : (0x2::balance::Balance<T0>, Sale<T0>) {
        assert!(!arg0.bonded_only, 2);
        release_for_sale<T0, T1>(arg0, arg2, arg3)
    }

    public fun take_payment<T0, T1: drop, T2>(arg0: &mut Order<T0, T1, T2>, arg1: &T1, arg2: 0x2::object::ID) : 0x2::balance::Balance<T2> {
        assert!(arg0.terms.key.launch == arg2 && arg0.terms.market_input == 0, 4);
        assert!(arg0.terms.key.strategy.quote == 0x1::type_name::with_original_ids<T2>(), 4);
        assert!(0x2::balance::value<T2>(&arg0.payment) > 0, 4);
        arg0.terms.market_input = 0x2::balance::value<T2>(&arg0.payment);
        0x2::balance::withdraw_all<T2>(&mut arg0.payment)
    }

    fun take_position<T0>(arg0: &mut Vault, arg1: FillKey) : 0x2::balance::Balance<T0> {
        let Position {
            bonded_only  : _,
            tokens       : v1,
            revision     : _,
            minimum_sui  : _,
            slippage_bps : _,
        } = 0x2::dynamic_field::remove<FillKey, Position<T0>>(&mut arg0.id, arg1);
        v1
    }

    fun take_step<T0>(arg0: &mut Vault, arg1: FillKey, arg2: ProgressKey) : 0x2::balance::Balance<T0> {
        let v0 = *0x2::dynamic_field::borrow<StrategyKey, ExitPlan>(&arg0.id, arg1.strategy);
        let v1 = 0x2::dynamic_field::borrow_mut<ProgressKey, ExitProgress>(&mut arg0.id, arg2);
        let v2 = v1.step + 1;
        if (v2 == 0x1::vector::length<ExitStep>(&v0.steps)) {
            0x2::dynamic_field::remove<ProgressKey, ExitProgress>(&mut arg0.id, arg2);
            return take_position<T0>(arg0, arg1)
        };
        let v3 = portion(&v0, v1);
        v1.step = v2;
        let v4 = step_minimum(&v0, v1);
        let v5 = 0x2::dynamic_field::borrow_mut<FillKey, Position<T0>>(&mut arg0.id, arg1);
        v5.minimum_sui = v4;
        0x2::balance::split<T0>(&mut v5.tokens, v3)
    }

    public fun withdraw(arg0: &mut Vault, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) {
        assert_owner(arg0, arg2);
        assert!(arg1 > 0 && arg1 <= 0x2::balance::value<0x2::sui::SUI>(&arg0.funds), 5);
        0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg0.funds, arg1), arg2), arg0.owner);
        let v0 = Withdrawn{
            vault  : 0x2::object::uid_to_inner(&arg0.id),
            amount : arg1,
        };
        0x2::event::emit<Withdrawn>(v0);
    }

    public fun withdraw_position<T0, T1, T2>(arg0: &mut Vault, arg1: 0x2::object::ID, arg2: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        assert_owner(arg0, arg2);
        let v0 = FillKey{
            strategy : strategy_key<T1, T2>(),
            launch   : arg1,
        };
        assert!(0x2::dynamic_field::exists_with_type<FillKey, Position<T0>>(&arg0.id, v0), 11);
        let v1 = ProgressKey{fill: v0};
        0x2::dynamic_field::remove_opt<ProgressKey, ExitProgress>(&mut arg0.id, v1);
        let v2 = take_position<T0>(arg0, v0);
        let v3 = PositionWithdrawn<T0>{
            vault  : 0x2::object::uid_to_inner(&arg0.id),
            key    : v0,
            amount : 0x2::balance::value<T0>(&v2),
        };
        0x2::event::emit<PositionWithdrawn<T0>>(v3);
        0x2::coin::from_balance<T0>(v2, arg2)
    }

    public fun withdraw_received<T0>(arg0: &mut Vault, arg1: 0x2::transfer::Receiving<0x2::coin::Coin<T0>>, arg2: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        assert_owner(arg0, arg2);
        let v0 = 0x2::transfer::public_receive<0x2::coin::Coin<T0>>(&mut arg0.id, arg1);
        let v1 = CoinWithdrawn<T0>{
            vault  : 0x2::object::uid_to_inner(&arg0.id),
            coin   : 0x2::object::id<0x2::coin::Coin<T0>>(&v0),
            amount : 0x2::coin::value<T0>(&v0),
        };
        0x2::event::emit<CoinWithdrawn<T0>>(v1);
        v0
    }

    // decompiled from Move bytecode v7
}

