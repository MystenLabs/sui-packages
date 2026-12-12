module 0x1bf67608799fde65491147db8ec07fc93f3503c6266fb72c637f6fe9fd7f56bd::swap {
    struct SwapPool<phantom T0> has key {
        id: 0x2::object::UID,
        token_reserve: 0x2::balance::Balance<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>,
        quote_reserve: 0x2::balance::Balance<T0>,
        reward_reserve: 0x2::balance::Balance<T0>,
        total_profit_tax: u64,
        current_price: u64,
        peak_price: u64,
        seeded: bool,
        total_burned_fee: u64,
        total_reward_fee: u64,
        total_vault_fee: u64,
    }

    struct TradingPosition has store, key {
        id: 0x2::object::UID,
        owner: address,
        pool_id: 0x2::object::ID,
        purchase_cost: u64,
        tax_remainder: u64,
        purchased: u64,
        sold: u64,
    }

    struct SwapEvent has copy, drop {
        user: address,
        amount_in: u64,
        amount_out: u64,
        burn_fee: u64,
        reward_fee: u64,
        vault_fee: u64,
        fee_bps: u64,
        drop_bps: u64,
        is_buy: bool,
    }

    struct SaleTaxEvent has copy, drop {
        pool_id: 0x2::object::ID,
        position_id: 0x2::object::ID,
        proceeds_before_tax: u64,
        cost: u64,
        profit_tax: u64,
    }

    struct StarRewardPaid has copy, drop {
        member: address,
        amount: u64,
        remaining_reserve: u64,
    }

    struct ReservePeakKey has copy, drop, store {
        dummy_field: bool,
    }

    struct ReservePeak has store {
        base: u64,
        quote: u64,
    }

    public fun add_liquidity<T0>(arg0: &0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::AdminCap, arg1: &mut SwapPool<T0>, arg2: 0x2::coin::Coin<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>, arg3: 0x2::coin::Coin<T0>) {
        assert!(arg1.seeded, 6);
        observe_existing_pool<T0>(arg1);
        0x2::balance::join<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>(&mut arg1.token_reserve, 0x2::coin::into_balance<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>(arg2));
        0x2::balance::join<T0>(&mut arg1.quote_reserve, 0x2::coin::into_balance<T0>(arg3));
        record_pool_price<T0>(arg1);
    }

    public fun apply_reference_price<T0>(arg0: &mut SwapPool<T0>, arg1: &0x1bf67608799fde65491147db8ec07fc93f3503c6266fb72c637f6fe9fd7f56bd::oracle::PriceFeed, arg2: &0x2::clock::Clock) {
        0x1bf67608799fde65491147db8ec07fc93f3503c6266fb72c637f6fe9fd7f56bd::oracle::assert_fresh(arg1, arg2);
        record_pool_price<T0>(arg0);
    }

    fun apply_token_fees<T0>(arg0: &mut SwapPool<T0>, arg1: &mut 0x1bf67608799fde65491147db8ec07fc93f3503c6266fb72c637f6fe9fd7f56bd::vault::InsuranceVault, arg2: &mut 0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::SupplyLock, arg3: &mut 0x2::balance::Balance<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>, arg4: u64, arg5: u64, arg6: u64, arg7: &mut 0x2::tx_context::TxContext) {
        if (arg4 > 0) {
            0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::burn_fee(arg2, 0x2::coin::from_balance<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>(0x2::balance::split<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>(arg3, arg4), arg7));
            arg0.total_burned_fee = arg0.total_burned_fee + arg4;
        };
        let v0 = arg5 + arg6;
        if (v0 == 0) {
            return
        };
        let v1 = get_amount_out(v0, 0x2::balance::value<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>(&arg0.token_reserve), 0x2::balance::value<T0>(&arg0.quote_reserve));
        0x2::balance::join<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>(&mut arg0.token_reserve, 0x2::balance::split<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>(arg3, v0));
        let v2 = mul_div(v1, arg5, v0);
        0x2::balance::join<T0>(&mut arg0.reward_reserve, 0x2::balance::split<T0>(&mut arg0.quote_reserve, v2));
        0x1bf67608799fde65491147db8ec07fc93f3503c6266fb72c637f6fe9fd7f56bd::vault::deposit_swap_income<T0>(arg1, 0x2::balance::split<T0>(&mut arg0.quote_reserve, v1 - v2));
        arg0.total_reward_fee = arg0.total_reward_fee + v2;
        arg0.total_vault_fee = arg0.total_vault_fee + v1 - v2;
    }

    fun buy_fee_bps(arg0: &0x1bf67608799fde65491147db8ec07fc93f3503c6266fb72c637f6fe9fd7f56bd::config::EconomicConfig) : u64 {
        let (v0, v1, v2, _, _, _, _, _, _, _) = 0x1bf67608799fde65491147db8ec07fc93f3503c6266fb72c637f6fe9fd7f56bd::config::swap_rules(arg0);
        v0 + v1 + v2
    }

    public fun buy_token<T0>(arg0: &mut SwapPool<T0>, arg1: &0x1bf67608799fde65491147db8ec07fc93f3503c6266fb72c637f6fe9fd7f56bd::config::EconomicConfig, arg2: &0x1bf67608799fde65491147db8ec07fc93f3503c6266fb72c637f6fe9fd7f56bd::whitelist::Whitelist, arg3: &mut 0x1bf67608799fde65491147db8ec07fc93f3503c6266fb72c637f6fe9fd7f56bd::vault::InsuranceVault, arg4: &mut 0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::SupplyLock, arg5: 0x2::coin::Coin<T0>, arg6: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>, TradingPosition) {
        assert!(arg0.seeded, 6);
        observe_existing_pool<T0>(arg0);
        let v0 = 0x2::tx_context::sender(arg6);
        0x1bf67608799fde65491147db8ec07fc93f3503c6266fb72c637f6fe9fd7f56bd::whitelist::assert_can_buy(arg2, v0);
        let v1 = 0x2::coin::value<T0>(&arg5);
        assert!(v1 > 0, 1);
        let v2 = get_amount_out(v1, 0x2::balance::value<T0>(&arg0.quote_reserve), 0x2::balance::value<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>(&arg0.token_reserve));
        assert!(v2 > 0, 2);
        0x2::balance::join<T0>(&mut arg0.quote_reserve, 0x2::coin::into_balance<T0>(arg5));
        let v3 = 0x2::balance::split<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>(&mut arg0.token_reserve, v2);
        let (v4, v5, v6) = split_buy_fees(arg1, v2);
        let v7 = &mut v3;
        apply_token_fees<T0>(arg0, arg3, arg4, v7, v4, v5, v6, arg6);
        record_pool_price<T0>(arg0);
        let v8 = 0x2::balance::value<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>(&v3);
        let v9 = SwapEvent{
            user       : v0,
            amount_in  : v1,
            amount_out : v8,
            burn_fee   : v4,
            reward_fee : v5,
            vault_fee  : v6,
            fee_bps    : buy_fee_bps(arg1),
            drop_bps   : 0,
            is_buy     : true,
        };
        0x2::event::emit<SwapEvent>(v9);
        let v10 = TradingPosition{
            id            : 0x2::object::new(arg6),
            owner         : v0,
            pool_id       : 0x2::object::id<SwapPool<T0>>(arg0),
            purchase_cost : v1,
            tax_remainder : 0,
            purchased     : v8,
            sold          : 0,
        };
        (0x2::coin::from_balance<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>(v3, arg6), v10)
    }

    public fun check_quote<T0>(arg0: &0x2::coin::Coin<T0>, arg1: u64, arg2: u64, arg3: &0x2::clock::Clock) {
        assert!(arg1 > 0 && 0x2::coin::value<T0>(arg0) >= arg1, 11);
        assert!(0x2::clock::timestamp_ms(arg3) < arg2, 12);
    }

    public fun create_pool<T0>(arg0: &0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::AdminCap, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(arg1 > 0, 7);
        0x2::transfer::share_object<SwapPool<T0>>(empty_pool<T0>(arg1, arg2));
    }

    public fun current_drop_bps<T0>(arg0: &SwapPool<T0>) : u64 {
        price_drop_bps<T0>(arg0)
    }

    public fun current_sell_fee_bps<T0>(arg0: &SwapPool<T0>, arg1: &0x1bf67608799fde65491147db8ec07fc93f3503c6266fb72c637f6fe9fd7f56bd::config::EconomicConfig) : u64 {
        sell_fee_bps(arg1, price_drop_bps<T0>(arg0))
    }

    fun display_price(arg0: u64, arg1: u64) : u64 {
        (0x1::u128::min((arg1 as u128) * 1000000000000 / (arg0 as u128), 18446744073709551615) as u64)
    }

    fun empty_pool<T0>(arg0: u64, arg1: &mut 0x2::tx_context::TxContext) : SwapPool<T0> {
        SwapPool<T0>{
            id               : 0x2::object::new(arg1),
            token_reserve    : 0x2::balance::zero<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>(),
            quote_reserve    : 0x2::balance::zero<T0>(),
            reward_reserve   : 0x2::balance::zero<T0>(),
            total_profit_tax : 0,
            current_price    : arg0,
            peak_price       : arg0,
            seeded           : false,
            total_burned_fee : 0,
            total_reward_fee : 0,
            total_vault_fee  : 0,
        }
    }

    fun get_amount_out(arg0: u64, arg1: u64, arg2: u64) : u64 {
        assert!(arg1 > 0 && arg2 > 0, 2);
        (((arg0 as u128) * (arg2 as u128) / ((arg1 as u128) + (arg0 as u128))) as u64)
    }

    public fun launch_sui_pool(arg0: &0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::AdminCap, arg1: 0x2::coin::Coin<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>, arg2: 0x2::coin::Coin<0x2::sui::SUI>, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::coin::value<0x2::sui::SUI>(&arg2) == opening_sui_mist(0x2::coin::value<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>(&arg1), arg3), 7);
        let v0 = empty_pool<0x2::sui::SUI>(10, arg4);
        let v1 = &mut v0;
        seed_base_pool<0x2::sui::SUI>(arg0, v1, arg1, arg2);
        0x2::transfer::share_object<SwapPool<0x2::sui::SUI>>(v0);
    }

    public fun market_prices<T0>(arg0: &SwapPool<T0>) : (u64, u64) {
        (arg0.current_price, arg0.peak_price)
    }

    fun max_sell_bps(arg0: &0x1bf67608799fde65491147db8ec07fc93f3503c6266fb72c637f6fe9fd7f56bd::config::EconomicConfig) : u64 {
        let (_, _, _, v3, _, _, _, _, _, _) = 0x1bf67608799fde65491147db8ec07fc93f3503c6266fb72c637f6fe9fd7f56bd::config::swap_rules(arg0);
        v3
    }

    fun mul_div(arg0: u64, arg1: u64, arg2: u64) : u64 {
        (((arg0 as u128) * (arg1 as u128) / (arg2 as u128)) as u64)
    }

    fun observe_existing_pool<T0>(arg0: &mut SwapPool<T0>) {
        let v0 = ReservePeakKey{dummy_field: false};
        if (!0x2::dynamic_field::exists_<ReservePeakKey>(&arg0.id, v0)) {
            record_pool_price<T0>(arg0);
        };
    }

    public fun opening_sui_mist(arg0: u64, arg1: u64) : u64 {
        assert!(arg0 > 0, 1);
        assert!(arg1 > 0, 7);
        let v0 = (arg1 as u128);
        let v1 = ((arg0 as u128) * (10 as u128) + v0 - 1) / v0;
        assert!(v1 <= 18446744073709551615, 7);
        (v1 as u64)
    }

    public fun pay_star_reward<T0>(arg0: &0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::AdminCap, arg1: &mut SwapPool<T0>, arg2: &0x1bf67608799fde65491147db8ec07fc93f3503c6266fb72c637f6fe9fd7f56bd::mining::MinerPosition, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(arg3 > 0, 1);
        assert!(0x1bf67608799fde65491147db8ec07fc93f3503c6266fb72c637f6fe9fd7f56bd::mining::is_star_member(arg2), 9);
        assert!(0x2::balance::value<T0>(&arg1.reward_reserve) >= arg3, 10);
        let v0 = 0x1bf67608799fde65491147db8ec07fc93f3503c6266fb72c637f6fe9fd7f56bd::mining::position_owner(arg2);
        let v1 = StarRewardPaid{
            member            : v0,
            amount            : arg3,
            remaining_reserve : 0x2::balance::value<T0>(&arg1.reward_reserve),
        };
        0x2::event::emit<StarRewardPaid>(v1);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg1.reward_reserve, arg3), arg4), v0);
    }

    public fun position_remaining_sell(arg0: &TradingPosition, arg1: &0x1bf67608799fde65491147db8ec07fc93f3503c6266fb72c637f6fe9fd7f56bd::config::EconomicConfig, arg2: u64) : u64 {
        let v0 = mul_div(arg2, max_sell_bps(arg1), 10000);
        let v1 = arg0.purchased - arg0.sold;
        if (v0 < v1) {
            v0
        } else {
            v1
        }
    }

    fun price_drop_bps<T0>(arg0: &SwapPool<T0>) : u64 {
        let v0 = ReservePeakKey{dummy_field: false};
        if (!0x2::dynamic_field::exists_<ReservePeakKey>(&arg0.id, v0)) {
            return 0
        };
        let v1 = ReservePeakKey{dummy_field: false};
        let v2 = 0x2::dynamic_field::borrow<ReservePeakKey, ReservePeak>(&arg0.id, v1);
        let v3 = (0x2::balance::value<T0>(&arg0.quote_reserve) as u256) * (v2.base as u256);
        let v4 = (0x2::balance::value<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>(&arg0.token_reserve) as u256) * (v2.quote as u256);
        if (v3 >= v4) {
            0
        } else {
            (((v4 - v3) * (10000 as u256) / v4) as u64)
        }
    }

    fun record_pool_price<T0>(arg0: &mut SwapPool<T0>) {
        let v0 = 0x2::balance::value<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>(&arg0.token_reserve);
        let v1 = 0x2::balance::value<T0>(&arg0.quote_reserve);
        assert!(v0 > 0 && v1 > 0, 2);
        let v2 = ReservePeakKey{dummy_field: false};
        if (!0x2::dynamic_field::exists_<ReservePeakKey>(&arg0.id, v2)) {
            let v3 = ReservePeak{
                base  : v0,
                quote : v1,
            };
            0x2::dynamic_field::add<ReservePeakKey, ReservePeak>(&mut arg0.id, v2, v3);
        };
        let v4 = 0x2::dynamic_field::borrow_mut<ReservePeakKey, ReservePeak>(&mut arg0.id, v2);
        if ((v1 as u128) * (v4.base as u128) > (v4.quote as u128) * (v0 as u128)) {
            v4.base = v0;
            v4.quote = v1;
        };
        arg0.current_price = display_price(v0, v1);
        arg0.peak_price = display_price(v4.base, v4.quote);
    }

    public fun reserves<T0>(arg0: &SwapPool<T0>) : (u64, u64, u64) {
        (0x2::balance::value<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>(&arg0.token_reserve), 0x2::balance::value<T0>(&arg0.quote_reserve), 0x2::balance::value<T0>(&arg0.reward_reserve))
    }

    public fun seed_base_pool<T0>(arg0: &0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::AdminCap, arg1: &mut SwapPool<T0>, arg2: 0x2::coin::Coin<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>, arg3: 0x2::coin::Coin<T0>) {
        assert!(!arg1.seeded, 5);
        assert!(0x2::coin::value<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>(&arg2) > 0 && 0x2::coin::value<T0>(&arg3) > 0, 1);
        0x2::balance::join<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>(&mut arg1.token_reserve, 0x2::coin::into_balance<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>(arg2));
        0x2::balance::join<T0>(&mut arg1.quote_reserve, 0x2::coin::into_balance<T0>(arg3));
        arg1.seeded = true;
        record_pool_price<T0>(arg1);
    }

    fun sell_fee_bps(arg0: &0x1bf67608799fde65491147db8ec07fc93f3503c6266fb72c637f6fe9fd7f56bd::config::EconomicConfig, arg1: u64) : u64 {
        let (_, _, _, _, v4, v5, v6, v7, v8, v9) = 0x1bf67608799fde65491147db8ec07fc93f3503c6266fb72c637f6fe9fd7f56bd::config::swap_rules(arg0);
        if (arg1 >= v8) {
            v9
        } else if (arg1 >= v6) {
            v7
        } else if (arg1 >= v4) {
            v5
        } else {
            buy_fee_bps(arg0)
        }
    }

    public fun sell_token<T0>(arg0: &mut SwapPool<T0>, arg1: &0x1bf67608799fde65491147db8ec07fc93f3503c6266fb72c637f6fe9fd7f56bd::config::EconomicConfig, arg2: &mut 0x1bf67608799fde65491147db8ec07fc93f3503c6266fb72c637f6fe9fd7f56bd::vault::InsuranceVault, arg3: &mut 0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::SupplyLock, arg4: &0x1bf67608799fde65491147db8ec07fc93f3503c6266fb72c637f6fe9fd7f56bd::oracle::PriceFeed, arg5: &0x2::clock::Clock, arg6: &mut TradingPosition, arg7: &mut 0x2::coin::Coin<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>, arg8: u64, arg9: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        assert!(arg0.seeded, 6);
        assert!(arg6.owner == 0x2::tx_context::sender(arg9), 4);
        assert!(arg6.pool_id == 0x2::object::id<SwapPool<T0>>(arg0), 8);
        assert!(arg8 > 0, 1);
        apply_reference_price<T0>(arg0, arg4, arg5);
        assert!(arg8 <= position_remaining_sell(arg6, arg1, 0x2::coin::value<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>(arg7)), 3);
        let v0 = price_drop_bps<T0>(arg0);
        let v1 = sell_fee_bps(arg1, v0);
        let (v2, v3, v4) = split_sell_fees(arg1, arg8, v1, v0);
        let v5 = 0x2::coin::into_balance<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>(0x2::coin::split<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>(arg7, arg8, arg9));
        let v6 = &mut v5;
        apply_token_fees<T0>(arg0, arg2, arg3, v6, v2, v3, v4, arg9);
        let v7 = get_amount_out(0x2::balance::value<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>(&v5), 0x2::balance::value<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>(&arg0.token_reserve), 0x2::balance::value<T0>(&arg0.quote_reserve));
        assert!(v7 > 0, 2);
        0x2::balance::join<0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token::TOKEN>(&mut arg0.token_reserve, v5);
        let v8 = arg6.sold + arg8;
        let v9 = mul_div(arg6.purchase_cost, v8, arg6.purchased) - mul_div(arg6.purchase_cost, arg6.sold, arg6.purchased);
        let v10 = if (v7 > v9) {
            v7 - v9
        } else {
            0
        };
        let v11 = (v10 as u128) + (arg6.tax_remainder as u128);
        let v12 = ((v11 / 10) as u64);
        arg6.tax_remainder = ((v11 % 10) as u64);
        arg6.sold = v8;
        let v13 = 0x2::balance::split<T0>(&mut arg0.quote_reserve, v7);
        record_pool_price<T0>(arg0);
        let v14 = arg0.total_profit_tax + v12;
        let v15 = v14 / 2 - arg0.total_profit_tax / 2;
        arg0.total_profit_tax = v14;
        0x2::balance::join<T0>(&mut arg0.reward_reserve, 0x2::balance::split<T0>(&mut v13, v15));
        0x1bf67608799fde65491147db8ec07fc93f3503c6266fb72c637f6fe9fd7f56bd::vault::deposit_swap_income<T0>(arg2, 0x2::balance::split<T0>(&mut v13, v12 - v15));
        let v16 = SaleTaxEvent{
            pool_id             : 0x2::object::id<SwapPool<T0>>(arg0),
            position_id         : 0x2::object::id<TradingPosition>(arg6),
            proceeds_before_tax : v7,
            cost                : v9,
            profit_tax          : v12,
        };
        0x2::event::emit<SaleTaxEvent>(v16);
        let v17 = SwapEvent{
            user       : 0x2::tx_context::sender(arg9),
            amount_in  : arg8,
            amount_out : v7 - v12,
            burn_fee   : v2,
            reward_fee : v3,
            vault_fee  : v4,
            fee_bps    : v1,
            drop_bps   : v0,
            is_buy     : false,
        };
        0x2::event::emit<SwapEvent>(v17);
        0x2::coin::from_balance<T0>(v13, arg9)
    }

    fun split_buy_fees(arg0: &0x1bf67608799fde65491147db8ec07fc93f3503c6266fb72c637f6fe9fd7f56bd::config::EconomicConfig, arg1: u64) : (u64, u64, u64) {
        let (v0, v1, v2, _, _, _, _, _, _, _) = 0x1bf67608799fde65491147db8ec07fc93f3503c6266fb72c637f6fe9fd7f56bd::config::swap_rules(arg0);
        (mul_div(arg1, v0, 10000), mul_div(arg1, v1, 10000), mul_div(arg1, v2, 10000))
    }

    fun split_sell_fees(arg0: &0x1bf67608799fde65491147db8ec07fc93f3503c6266fb72c637f6fe9fd7f56bd::config::EconomicConfig, arg1: u64, arg2: u64, arg3: u64) : (u64, u64, u64) {
        let (_, _, _, _, v4, _, _, _, _, _) = 0x1bf67608799fde65491147db8ec07fc93f3503c6266fb72c637f6fe9fd7f56bd::config::swap_rules(arg0);
        if (arg3 < v4) {
            split_buy_fees(arg0, arg1)
        } else {
            let (v13, v14, _) = split_buy_fees(arg0, arg1);
            (v13, v14, mul_div(arg1, arg2, 10000) - v13 - v14)
        }
    }

    public fun total_profit_tax<T0>(arg0: &SwapPool<T0>) : u64 {
        arg0.total_profit_tax
    }

    // decompiled from Move bytecode v7
}

