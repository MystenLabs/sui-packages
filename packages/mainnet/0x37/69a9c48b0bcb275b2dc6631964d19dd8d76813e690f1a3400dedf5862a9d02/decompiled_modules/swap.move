module 0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::swap {
    struct SwapPool<phantom T0> has key {
        id: 0x2::object::UID,
        token_reserve: 0x2::balance::Balance<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>,
        quote_reserve: 0x2::balance::Balance<T0>,
        reward_reserve: 0x2::balance::Balance<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>,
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

    public fun add_liquidity<T0>(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut SwapPool<T0>, arg2: 0x2::coin::Coin<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>, arg3: 0x2::coin::Coin<T0>) {
        assert!(arg1.seeded, 6);
        0x2::balance::join<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&mut arg1.token_reserve, 0x2::coin::into_balance<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(arg2));
        0x2::balance::join<T0>(&mut arg1.quote_reserve, 0x2::coin::into_balance<T0>(arg3));
    }

    fun apply_token_fees<T0>(arg0: &mut SwapPool<T0>, arg1: &mut 0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::vault::InsuranceVault, arg2: &mut 0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::SupplyLock, arg3: &mut 0x2::balance::Balance<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>, arg4: u64, arg5: u64, arg6: u64, arg7: &mut 0x2::tx_context::TxContext) {
        if (arg4 > 0) {
            0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::burn_fee(arg2, 0x2::coin::from_balance<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(0x2::balance::split<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(arg3, arg4), arg7));
            arg0.total_burned_fee = arg0.total_burned_fee + arg4;
        };
        if (arg5 > 0) {
            0x2::balance::join<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&mut arg0.reward_reserve, 0x2::balance::split<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(arg3, arg5));
            arg0.total_reward_fee = arg0.total_reward_fee + arg5;
        };
        if (arg6 > 0) {
            0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::vault::inject_fee(arg1, 0x2::coin::from_balance<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(0x2::balance::split<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(arg3, arg6), arg7));
            arg0.total_vault_fee = arg0.total_vault_fee + arg6;
        };
    }

    fun buy_fee_bps(arg0: &0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::EconomicConfig) : u64 {
        let (v0, v1, v2, _, _, _, _, _, _, _) = 0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::swap_rules(arg0);
        v0 + v1 + v2
    }

    public fun buy_token<T0>(arg0: &mut SwapPool<T0>, arg1: &0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::EconomicConfig, arg2: &0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::whitelist::Whitelist, arg3: &mut 0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::vault::InsuranceVault, arg4: &mut 0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::SupplyLock, arg5: 0x2::coin::Coin<T0>, arg6: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>, TradingPosition) {
        assert!(arg0.seeded, 6);
        let v0 = 0x2::tx_context::sender(arg6);
        0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::whitelist::assert_can_buy(arg2, v0);
        let v1 = 0x2::coin::value<T0>(&arg5);
        assert!(v1 > 0, 1);
        let v2 = get_amount_out(v1, 0x2::balance::value<T0>(&arg0.quote_reserve), 0x2::balance::value<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&arg0.token_reserve));
        assert!(v2 > 0, 2);
        0x2::balance::join<T0>(&mut arg0.quote_reserve, 0x2::coin::into_balance<T0>(arg5));
        let v3 = 0x2::balance::split<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&mut arg0.token_reserve, v2);
        let (v4, v5, v6) = split_buy_fees(arg1, v2);
        let v7 = &mut v3;
        apply_token_fees<T0>(arg0, arg3, arg4, v7, v4, v5, v6, arg6);
        let v8 = 0x2::balance::value<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&v3);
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
            id        : 0x2::object::new(arg6),
            owner     : v0,
            purchased : v8,
            sold      : 0,
        };
        (0x2::coin::from_balance<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(v3, arg6), v10)
    }

    public fun create_pool<T0>(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(arg1 > 0, 7);
        let v0 = SwapPool<T0>{
            id               : 0x2::object::new(arg2),
            token_reserve    : 0x2::balance::zero<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(),
            quote_reserve    : 0x2::balance::zero<T0>(),
            reward_reserve   : 0x2::balance::zero<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(),
            current_price    : arg1,
            peak_price       : arg1,
            seeded           : false,
            total_burned_fee : 0,
            total_reward_fee : 0,
            total_vault_fee  : 0,
        };
        0x2::transfer::share_object<SwapPool<T0>>(v0);
    }

    public fun current_drop_bps<T0>(arg0: &SwapPool<T0>) : u64 {
        price_drop_bps<T0>(arg0)
    }

    public fun current_sell_fee_bps<T0>(arg0: &SwapPool<T0>, arg1: &0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::EconomicConfig) : u64 {
        sell_fee_bps(arg1, price_drop_bps<T0>(arg0))
    }

    fun get_amount_out(arg0: u64, arg1: u64, arg2: u64) : u64 {
        assert!(arg1 > 0 && arg2 > 0, 2);
        (((arg0 as u128) * (arg2 as u128) / ((arg1 as u128) + (arg0 as u128))) as u64)
    }

    fun max_sell_bps(arg0: &0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::EconomicConfig) : u64 {
        let (_, _, _, v3, _, _, _, _, _, _) = 0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::swap_rules(arg0);
        v3
    }

    fun mul_div(arg0: u64, arg1: u64, arg2: u64) : u64 {
        (((arg0 as u128) * (arg1 as u128) / (arg2 as u128)) as u64)
    }

    public fun position_remaining_sell(arg0: &TradingPosition, arg1: &0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::EconomicConfig) : u64 {
        let v0 = mul_div(arg0.purchased, max_sell_bps(arg1), 10000);
        if (arg0.sold >= v0) {
            0
        } else {
            v0 - arg0.sold
        }
    }

    fun price_drop_bps<T0>(arg0: &SwapPool<T0>) : u64 {
        if (arg0.current_price >= arg0.peak_price) {
            0
        } else {
            ((((arg0.peak_price - arg0.current_price) as u128) * (10000 as u128) / (arg0.peak_price as u128)) as u64)
        }
    }

    public fun reserves<T0>(arg0: &SwapPool<T0>) : (u64, u64, u64) {
        (0x2::balance::value<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&arg0.token_reserve), 0x2::balance::value<T0>(&arg0.quote_reserve), 0x2::balance::value<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&arg0.reward_reserve))
    }

    public fun seed_base_pool<T0>(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut SwapPool<T0>, arg2: 0x2::coin::Coin<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>, arg3: 0x2::coin::Coin<T0>) {
        assert!(!arg1.seeded, 5);
        assert!(0x2::coin::value<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&arg2) > 0 && 0x2::coin::value<T0>(&arg3) > 0, 1);
        0x2::balance::join<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&mut arg1.token_reserve, 0x2::coin::into_balance<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(arg2));
        0x2::balance::join<T0>(&mut arg1.quote_reserve, 0x2::coin::into_balance<T0>(arg3));
        arg1.seeded = true;
    }

    fun sell_fee_bps(arg0: &0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::EconomicConfig, arg1: u64) : u64 {
        let (_, _, _, _, v4, v5, v6, v7, v8, v9) = 0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::swap_rules(arg0);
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

    public fun sell_token<T0>(arg0: &mut SwapPool<T0>, arg1: &0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::EconomicConfig, arg2: &mut 0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::vault::InsuranceVault, arg3: &mut 0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::SupplyLock, arg4: &mut TradingPosition, arg5: 0x2::coin::Coin<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>, arg6: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        assert!(arg0.seeded, 6);
        assert!(arg4.owner == 0x2::tx_context::sender(arg6), 4);
        let v0 = 0x2::coin::value<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&arg5);
        assert!(v0 > 0, 1);
        assert!(arg4.sold + v0 <= mul_div(arg4.purchased, max_sell_bps(arg1), 10000), 3);
        let v1 = price_drop_bps<T0>(arg0);
        let v2 = sell_fee_bps(arg1, v1);
        let (v3, v4, v5) = split_sell_fees(arg1, v0, v2, v1);
        let v6 = 0x2::coin::into_balance<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(arg5);
        let v7 = &mut v6;
        apply_token_fees<T0>(arg0, arg2, arg3, v7, v3, v4, v5, arg6);
        let v8 = get_amount_out(0x2::balance::value<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&v6), 0x2::balance::value<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&arg0.token_reserve), 0x2::balance::value<T0>(&arg0.quote_reserve));
        assert!(v8 > 0, 2);
        0x2::balance::join<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&mut arg0.token_reserve, v6);
        arg4.sold = arg4.sold + v0;
        let v9 = SwapEvent{
            user       : 0x2::tx_context::sender(arg6),
            amount_in  : v0,
            amount_out : v8,
            burn_fee   : v3,
            reward_fee : v4,
            vault_fee  : v5,
            fee_bps    : v2,
            drop_bps   : v1,
            is_buy     : false,
        };
        0x2::event::emit<SwapEvent>(v9);
        0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg0.quote_reserve, v8), arg6)
    }

    public fun set_market_price<T0>(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut SwapPool<T0>, arg2: u64) {
        assert!(arg2 > 0, 7);
        arg1.current_price = arg2;
        if (arg2 > arg1.peak_price) {
            arg1.peak_price = arg2;
        };
    }

    fun split_buy_fees(arg0: &0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::EconomicConfig, arg1: u64) : (u64, u64, u64) {
        let (v0, v1, v2, _, _, _, _, _, _, _) = 0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::swap_rules(arg0);
        (mul_div(arg1, v0, 10000), mul_div(arg1, v1, 10000), mul_div(arg1, v2, 10000))
    }

    fun split_sell_fees(arg0: &0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::EconomicConfig, arg1: u64, arg2: u64, arg3: u64) : (u64, u64, u64) {
        let (_, _, _, _, v4, _, _, _, _, _) = 0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::swap_rules(arg0);
        if (arg3 < v4) {
            split_buy_fees(arg0, arg1)
        } else {
            let v13 = mul_div(arg1, arg2, 10000);
            let v14 = mul_div(v13, 0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::config::sell_reward_share_bps(arg0), 10000);
            (0, v14, v13 - v14)
        }
    }

    public fun withdraw_rewards<T0>(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut SwapPool<T0>, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN> {
        assert!(arg2 > 0, 1);
        assert!(0x2::balance::value<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&arg1.reward_reserve) >= arg2, 2);
        0x2::coin::from_balance<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(0x2::balance::split<0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::TOKEN>(&mut arg1.reward_reserve, arg2), arg3)
    }

    // decompiled from Move bytecode v7
}

