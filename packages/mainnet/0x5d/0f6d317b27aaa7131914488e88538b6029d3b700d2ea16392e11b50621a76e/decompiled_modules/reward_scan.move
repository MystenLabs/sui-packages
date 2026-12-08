module 0xbde4ba4c2e274a60ce15c1cfff9e5c42e41654ac8b6d906a57efa4bd3c29f47d::reward_scan {
    struct Scan has drop, store {
        queue: 0x2::object::ID,
        epoch: u64,
        end: u64,
        next: u64,
        sum: u64,
        complete: bool,
        rate_pool: 0x2::object::ID,
        rate: 0x1::option::Option<0x3::staking_pool::PoolTokenExchangeRate>,
        epoch_probe: u64,
        activation_probe: 0x1::option::Option<u64>,
    }

    fun accrue_position(arg0: &mut Scan, arg1: &0x2::table::Table<u64, 0x3::staking_pool::PoolTokenExchangeRate>, arg2: u64, arg3: u64, arg4: &mut u64) {
        if (0x1::option::is_none<u64>(&arg0.activation_probe)) {
            arg0.activation_probe = 0x1::option::some<u64>(arg3);
        };
        let v0 = 0x1::option::borrow_mut<u64>(&mut arg0.activation_probe);
        let v1 = find_rate(arg1, v0, arg4);
        if (0x1::option::is_some<0x3::staking_pool::PoolTokenExchangeRate>(&v1)) {
            arg0.sum = arg0.sum + 0xbde4ba4c2e274a60ce15c1cfff9e5c42e41654ac8b6d906a57efa4bd3c29f47d::util::reward_at_rates(arg2, 0x1::option::borrow<0x3::staking_pool::PoolTokenExchangeRate>(&v1), 0x1::option::borrow<0x3::staking_pool::PoolTokenExchangeRate>(&arg0.rate));
            arg0.activation_probe = 0x1::option::none<u64>();
            arg0.next = arg0.next - 1;
        };
    }

    public(friend) fun advance(arg0: &mut Scan, arg1: &0xbde4ba4c2e274a60ce15c1cfff9e5c42e41654ac8b6d906a57efa4bd3c29f47d::table_queue::TableQueue<0x3::staking_pool::StakedSui>, arg2: &mut 0x3::sui_system::SuiSystemState, arg3: u64) {
        let v0 = 0xbde4ba4c2e274a60ce15c1cfff9e5c42e41654ac8b6d906a57efa4bd3c29f47d::table_queue::head<0x3::staking_pool::StakedSui>(arg1);
        if (v0 >= arg0.end) {
            arg0.sum = 0;
            arg0.complete = true;
            return
        };
        if (v0 >= arg0.next) {
            *arg0 = new(arg0.queue, arg0.end, arg0.epoch);
        };
        let v1 = arg3;
        while (v1 > 0 && arg0.next > v0) {
            let v2 = 0xbde4ba4c2e274a60ce15c1cfff9e5c42e41654ac8b6d906a57efa4bd3c29f47d::table_queue::borrow<0x3::staking_pool::StakedSui>(arg1, arg0.next - 1);
            if (0x3::staking_pool::stake_activation_epoch(v2) >= arg0.epoch) {
                arg0.next = arg0.next - 1;
                let v3 = v1;
                v1 = v3 - 1;
                continue
            };
            let v4 = 0x3::staking_pool::pool_id(v2);
            if (arg0.rate_pool != v4) {
                arg0.rate_pool = v4;
                arg0.rate = 0x1::option::none<0x3::staking_pool::PoolTokenExchangeRate>();
                arg0.epoch_probe = arg0.epoch;
            };
            let v5 = 0x3::sui_system::pool_exchange_rates(arg2, &v4);
            if (0x1::option::is_none<0x3::staking_pool::PoolTokenExchangeRate>(&arg0.rate)) {
                let v6 = &mut arg0.epoch_probe;
                let v7 = &mut v1;
                arg0.rate = find_rate(v5, v6, v7);
            };
            while (v1 > 0 && arg0.next > v0) {
                let v8 = 0xbde4ba4c2e274a60ce15c1cfff9e5c42e41654ac8b6d906a57efa4bd3c29f47d::table_queue::borrow<0x3::staking_pool::StakedSui>(arg1, arg0.next - 1);
                let v9 = 0x3::staking_pool::stake_activation_epoch(v8);
                if (v9 >= arg0.epoch || 0x3::staking_pool::pool_id(v8) != v4) {
                    break
                };
                let v10 = &mut v1;
                accrue_position(arg0, v5, 0x3::staking_pool::staked_sui_amount(v8), v9, v10);
            };
        };
        arg0.complete = arg0.next == v0;
    }

    public(friend) fun complete(arg0: &Scan) : bool {
        arg0.complete
    }

    public(friend) fun epoch(arg0: &Scan) : u64 {
        arg0.epoch
    }

    fun find_rate(arg0: &0x2::table::Table<u64, 0x3::staking_pool::PoolTokenExchangeRate>, arg1: &mut u64, arg2: &mut u64) : 0x1::option::Option<0x3::staking_pool::PoolTokenExchangeRate> {
        while (*arg2 > 0) {
            *arg2 = *arg2 - 1;
            if (0x2::table::contains<u64, 0x3::staking_pool::PoolTokenExchangeRate>(arg0, *arg1)) {
                return 0x1::option::some<0x3::staking_pool::PoolTokenExchangeRate>(*0x2::table::borrow<u64, 0x3::staking_pool::PoolTokenExchangeRate>(arg0, *arg1))
            };
            assert!(*arg1 > 0, 0);
            *arg1 = *arg1 - 1;
        };
        0x1::option::none<0x3::staking_pool::PoolTokenExchangeRate>()
    }

    public(friend) fun needs_new(arg0: &Scan, arg1: 0x2::object::ID, arg2: u64) : bool {
        arg0.queue != arg1 || arg0.complete && arg0.epoch < arg2
    }

    public(friend) fun new(arg0: 0x2::object::ID, arg1: u64, arg2: u64) : Scan {
        Scan{
            queue            : arg0,
            epoch            : arg2,
            end              : arg1,
            next             : arg1,
            sum              : 0,
            complete         : false,
            rate_pool        : arg0,
            rate             : 0x1::option::none<0x3::staking_pool::PoolTokenExchangeRate>(),
            epoch_probe      : arg2,
            activation_probe : 0x1::option::none<u64>(),
        }
    }

    public(friend) fun sum(arg0: &Scan) : u64 {
        arg0.sum
    }

    public(friend) fun validate_limit(arg0: u64) {
        assert!(arg0 > 0 && arg0 <= 32, 1);
    }

    // decompiled from Move bytecode v7
}

