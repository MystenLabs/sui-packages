module 0xbde4ba4c2e274a60ce15c1cfff9e5c42e41654ac8b6d906a57efa4bd3c29f47d::util {
    public fun calculate_rewards(arg0: &mut 0x3::sui_system::SuiSystemState, arg1: 0x2::object::ID, arg2: u64, arg3: u64, arg4: u64) : u64 {
        if (arg3 >= arg4) {
            return 0
        };
        let v0 = 0x3::sui_system::pool_exchange_rates(arg0, &arg1);
        let v1 = pool_token_exchange_rate_at_epoch(v0, arg4);
        rewards_from_rates(v0, &v1, arg2, arg3)
    }

    public fun get_sui_amount(arg0: &0x3::staking_pool::PoolTokenExchangeRate, arg1: u64) : u64 {
        let v0 = 0x3::staking_pool::sui_amount(arg0);
        let v1 = 0x3::staking_pool::pool_token_amount(arg0);
        if (v0 == 0 || v1 == 0) {
            return arg1
        };
        mul_div(v0, arg1, v1)
    }

    public fun get_token_amount(arg0: &0x3::staking_pool::PoolTokenExchangeRate, arg1: u64) : u64 {
        let v0 = 0x3::staking_pool::sui_amount(arg0);
        let v1 = 0x3::staking_pool::pool_token_amount(arg0);
        if (v0 == 0 || v1 == 0) {
            return arg1
        };
        mul_div(v1, arg1, v0)
    }

    public fun mul_div(arg0: u64, arg1: u64, arg2: u64) : u64 {
        (((arg0 as u128) * (arg1 as u128) / (arg2 as u128)) as u64)
    }

    public fun pool_token_exchange_rate_at_epoch(arg0: &0x2::table::Table<u64, 0x3::staking_pool::PoolTokenExchangeRate>, arg1: u64) : 0x3::staking_pool::PoolTokenExchangeRate {
        while (arg1 > 0) {
            if (0x2::table::contains<u64, 0x3::staking_pool::PoolTokenExchangeRate>(arg0, arg1)) {
                return *0x2::table::borrow<u64, 0x3::staking_pool::PoolTokenExchangeRate>(arg0, arg1)
            };
            arg1 = arg1 - 1;
        };
        *0x2::table::borrow<u64, 0x3::staking_pool::PoolTokenExchangeRate>(arg0, arg1)
    }

    public fun pool_token_exchange_rate_at_epoch2(arg0: &0x2::table::Table<u64, 0x3::staking_pool::PoolTokenExchangeRate>, arg1: u64, arg2: u64) : 0x3::staking_pool::PoolTokenExchangeRate {
        while (arg1 >= arg2) {
            if (0x2::table::contains<u64, 0x3::staking_pool::PoolTokenExchangeRate>(arg0, arg1)) {
                return *0x2::table::borrow<u64, 0x3::staking_pool::PoolTokenExchangeRate>(arg0, arg1)
            };
            arg1 = arg1 - 1;
        };
        pool_token_exchange_rate_at_epoch(arg0, arg1)
    }

    public(friend) fun reward_at_rates(arg0: u64, arg1: &0x3::staking_pool::PoolTokenExchangeRate, arg2: &0x3::staking_pool::PoolTokenExchangeRate) : u64 {
        let v0 = get_sui_amount(arg2, get_token_amount(arg1, arg0));
        if (v0 > arg0) {
            v0 - arg0
        } else {
            0
        }
    }

    public(friend) fun rewards_from_rates(arg0: &0x2::table::Table<u64, 0x3::staking_pool::PoolTokenExchangeRate>, arg1: &0x3::staking_pool::PoolTokenExchangeRate, arg2: u64, arg3: u64) : u64 {
        let v0 = pool_token_exchange_rate_at_epoch(arg0, arg3);
        reward_at_rates(arg2, &v0, arg1)
    }

    // decompiled from Move bytecode v7
}

