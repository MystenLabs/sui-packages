module 0x2d28129a3fd0758c8479132a0817b14d0e3f008004629eeb3c70e0dc28e5e38d::prize {
    struct PrizeAdmin has store, key {
        id: 0x2::object::UID,
        pool: 0x2::object::ID,
    }

    struct Pool<phantom T0> has key {
        id: 0x2::object::UID,
        sponsor: 0x2::balance::Balance<T0>,
        run_fee: u64,
        weeks: 0x2::table::Table<u64, Week<T0>>,
        paid: 0x2::table::Table<u64, bool>,
        total_deposited: u64,
        total_paid: u64,
    }

    struct Week<phantom T0> has store {
        fees: 0x2::balance::Balance<T0>,
        players: 0x2::table::Table<address, u64>,
        runs: u64,
    }

    struct PoolCreated has copy, drop {
        pool: 0x2::object::ID,
        admin: 0x2::object::ID,
    }

    struct Deposited has copy, drop {
        pool: 0x2::object::ID,
        from: address,
        amount: u64,
    }

    struct RunFeeSet has copy, drop {
        pool: 0x2::object::ID,
        fee: u64,
    }

    struct RunBought has copy, drop {
        pool: 0x2::object::ID,
        week: u64,
        player: address,
        fee: u64,
        run: u64,
    }

    struct Prize has copy, drop {
        winner: address,
        place: u64,
        amount: u64,
    }

    struct WeekPaid has copy, drop {
        pool: 0x2::object::ID,
        week: u64,
        sponsor_part: u64,
        fees_part: u64,
        prizes: vector<Prize>,
    }

    struct Withdrawn has copy, drop {
        pool: 0x2::object::ID,
        amount: u64,
    }

    public fun split() : vector<u64> {
        vector[3000, 2000, 1200, 800, 600, 600, 500, 500, 400, 400]
    }

    public fun admin_pool(arg0: &PrizeAdmin) : 0x2::object::ID {
        arg0.pool
    }

    public fun buy_run<T0>(arg0: &mut Pool<T0>, arg1: 0x2::coin::Coin<T0>, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.run_fee > 0, 2);
        assert!(0x2::coin::value<T0>(&arg1) == arg0.run_fee, 3);
        let v0 = current_week(arg2);
        if (!0x2::table::contains<u64, Week<T0>>(&arg0.weeks, v0)) {
            let v1 = Week<T0>{
                fees    : 0x2::balance::zero<T0>(),
                players : 0x2::table::new<address, u64>(arg3),
                runs    : 0,
            };
            0x2::table::add<u64, Week<T0>>(&mut arg0.weeks, v0, v1);
        };
        let v2 = 0x2::table::borrow_mut<u64, Week<T0>>(&mut arg0.weeks, v0);
        let v3 = 0x2::tx_context::sender(arg3);
        let v4 = if (0x2::table::contains<address, u64>(&v2.players, v3)) {
            let v5 = 0x2::table::borrow_mut<address, u64>(&mut v2.players, v3);
            *v5 = *v5 + 1;
            *v5
        } else {
            0x2::table::add<address, u64>(&mut v2.players, v3, 1);
            1
        };
        v2.runs = v2.runs + 1;
        0x2::balance::join<T0>(&mut v2.fees, 0x2::coin::into_balance<T0>(arg1));
        let v6 = RunBought{
            pool   : 0x2::object::id<Pool<T0>>(arg0),
            week   : v0,
            player : v3,
            fee    : arg0.run_fee,
            run    : v4,
        };
        0x2::event::emit<RunBought>(v6);
    }

    public fun create<T0>(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = Pool<T0>{
            id              : 0x2::object::new(arg0),
            sponsor         : 0x2::balance::zero<T0>(),
            run_fee         : 0,
            weeks           : 0x2::table::new<u64, Week<T0>>(arg0),
            paid            : 0x2::table::new<u64, bool>(arg0),
            total_deposited : 0,
            total_paid      : 0,
        };
        let v1 = PrizeAdmin{
            id   : 0x2::object::new(arg0),
            pool : 0x2::object::id<Pool<T0>>(&v0),
        };
        let v2 = PoolCreated{
            pool  : 0x2::object::id<Pool<T0>>(&v0),
            admin : 0x2::object::id<PrizeAdmin>(&v1),
        };
        0x2::event::emit<PoolCreated>(v2);
        0x2::transfer::share_object<Pool<T0>>(v0);
        0x2::transfer::transfer<PrizeAdmin>(v1, 0x2::tx_context::sender(arg0));
    }

    public fun current_week(arg0: &0x2::clock::Clock) : u64 {
        week_at(0x2::clock::timestamp_ms(arg0))
    }

    public fun deposit<T0>(arg0: &mut Pool<T0>, arg1: 0x2::coin::Coin<T0>, arg2: &0x2::tx_context::TxContext) {
        let v0 = 0x2::coin::value<T0>(&arg1);
        arg0.total_deposited = arg0.total_deposited + v0;
        0x2::balance::join<T0>(&mut arg0.sponsor, 0x2::coin::into_balance<T0>(arg1));
        let v1 = Deposited{
            pool   : 0x2::object::id<Pool<T0>>(arg0),
            from   : 0x2::tx_context::sender(arg2),
            amount : v0,
        };
        0x2::event::emit<Deposited>(v1);
    }

    public fun is_paid<T0>(arg0: &Pool<T0>, arg1: u64) : bool {
        0x2::table::contains<u64, bool>(&arg0.paid, arg1)
    }

    fun no_duplicates(arg0: &vector<address>) {
        let v0 = 0x1::vector::length<address>(arg0);
        let v1 = 0;
        while (v1 < v0) {
            let v2 = v1 + 1;
            while (v2 < v0) {
                assert!(*0x1::vector::borrow<address>(arg0, v1) != *0x1::vector::borrow<address>(arg0, v2), 10);
                v2 = v2 + 1;
            };
            v1 = v1 + 1;
        };
    }

    fun pay_out<T0>(arg0: 0x2::balance::Balance<T0>, arg1: &vector<address>, arg2: &mut 0x2::tx_context::TxContext) : vector<Prize> {
        let v0 = 0x1::vector::length<address>(arg1);
        let v1 = 0x1::vector::empty<Prize>();
        if (v0 == 0) {
            0x2::balance::destroy_zero<T0>(arg0);
            return v1
        };
        let v2 = 0x2::balance::value<T0>(&arg0);
        let v3 = split();
        let v4 = 0;
        let v5 = 0;
        while (v5 < v0) {
            v4 = v4 + *0x1::vector::borrow<u64>(&v3, v5);
            v5 = v5 + 1;
        };
        let v6 = vector[];
        let v7 = 0;
        v5 = 0;
        while (v5 < v0) {
            let v8 = (((v2 as u128) * (*0x1::vector::borrow<u64>(&v3, v5) as u128) / (v4 as u128)) as u64);
            0x1::vector::push_back<u64>(&mut v6, v8);
            v7 = v7 + v8;
            v5 = v5 + 1;
        };
        *0x1::vector::borrow_mut<u64>(&mut v6, 0) = *0x1::vector::borrow<u64>(&v6, 0) + v2 - v7;
        v5 = 0;
        while (v5 < v0) {
            let v9 = *0x1::vector::borrow<u64>(&v6, v5);
            let v10 = *0x1::vector::borrow<address>(arg1, v5);
            if (v9 > 0) {
                0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg0, v9), arg2), v10);
            };
            let v11 = Prize{
                winner : v10,
                place  : v5 + 1,
                amount : v9,
            };
            0x1::vector::push_back<Prize>(&mut v1, v11);
            v5 = v5 + 1;
        };
        0x2::balance::destroy_zero<T0>(arg0);
        v1
    }

    public fun pay_week<T0>(arg0: &PrizeAdmin, arg1: &mut Pool<T0>, arg2: u64, arg3: vector<address>, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.pool == 0x2::object::id<Pool<T0>>(arg1), 1);
        assert!(arg2 < current_week(arg5), 5);
        assert!(!0x2::table::contains<u64, bool>(&arg1.paid, arg2), 6);
        assert!(0x1::vector::length<address>(&arg3) <= 10, 7);
        assert!(arg4 <= 0x2::balance::value<T0>(&arg1.sponsor), 8);
        no_duplicates(&arg3);
        let v0 = 0x2::balance::split<T0>(&mut arg1.sponsor, arg4);
        if (0x2::table::contains<u64, Week<T0>>(&arg1.weeks, arg2)) {
            let v1 = 0x2::table::borrow_mut<u64, Week<T0>>(&mut arg1.weeks, arg2);
            let v2 = &arg3;
            let v3 = 0;
            while (v3 < 0x1::vector::length<address>(v2)) {
                assert!(0x2::table::contains<address, u64>(&v1.players, *0x1::vector::borrow<address>(v2, v3)), 9);
                v3 = v3 + 1;
            };
            0x2::balance::join<T0>(&mut v0, 0x2::balance::withdraw_all<T0>(&mut v1.fees));
        } else {
            assert!(0x1::vector::is_empty<address>(&arg3), 9);
        };
        let v4 = 0x2::balance::value<T0>(&v0);
        assert!(v4 == 0 || 0x1::vector::length<address>(&arg3) > 0, 12);
        0x2::table::add<u64, bool>(&mut arg1.paid, arg2, true);
        arg1.total_paid = arg1.total_paid + v4;
        let v5 = WeekPaid{
            pool         : 0x2::object::id<Pool<T0>>(arg1),
            week         : arg2,
            sponsor_part : arg4,
            fees_part    : v4 - arg4,
            prizes       : pay_out<T0>(v0, &arg3, arg6),
        };
        0x2::event::emit<WeekPaid>(v5);
    }

    public fun run_fee<T0>(arg0: &Pool<T0>) : u64 {
        arg0.run_fee
    }

    public fun runs_of<T0>(arg0: &Pool<T0>, arg1: u64, arg2: address) : u64 {
        if (!0x2::table::contains<u64, Week<T0>>(&arg0.weeks, arg1)) {
            return 0
        };
        let v0 = 0x2::table::borrow<u64, Week<T0>>(&arg0.weeks, arg1);
        if (0x2::table::contains<address, u64>(&v0.players, arg2)) {
            *0x2::table::borrow<address, u64>(&v0.players, arg2)
        } else {
            0
        }
    }

    public fun set_run_fee<T0>(arg0: &PrizeAdmin, arg1: &mut Pool<T0>, arg2: u64) {
        assert!(arg0.pool == 0x2::object::id<Pool<T0>>(arg1), 1);
        arg1.run_fee = arg2;
        let v0 = RunFeeSet{
            pool : 0x2::object::id<Pool<T0>>(arg1),
            fee  : arg2,
        };
        0x2::event::emit<RunFeeSet>(v0);
    }

    public fun sponsor_balance<T0>(arg0: &Pool<T0>) : u64 {
        0x2::balance::value<T0>(&arg0.sponsor)
    }

    public fun total_paid<T0>(arg0: &Pool<T0>) : u64 {
        arg0.total_paid
    }

    public fun week_at(arg0: u64) : u64 {
        (arg0 / 86400000 + 3) / 7
    }

    public fun week_fees<T0>(arg0: &Pool<T0>, arg1: u64) : u64 {
        if (0x2::table::contains<u64, Week<T0>>(&arg0.weeks, arg1)) {
            0x2::balance::value<T0>(&0x2::table::borrow<u64, Week<T0>>(&arg0.weeks, arg1).fees)
        } else {
            0
        }
    }

    public fun week_players<T0>(arg0: &Pool<T0>, arg1: u64) : u64 {
        if (0x2::table::contains<u64, Week<T0>>(&arg0.weeks, arg1)) {
            0x2::table::length<address, u64>(&0x2::table::borrow<u64, Week<T0>>(&arg0.weeks, arg1).players)
        } else {
            0
        }
    }

    public fun week_runs<T0>(arg0: &Pool<T0>, arg1: u64) : u64 {
        if (0x2::table::contains<u64, Week<T0>>(&arg0.weeks, arg1)) {
            0x2::table::borrow<u64, Week<T0>>(&arg0.weeks, arg1).runs
        } else {
            0
        }
    }

    public fun withdraw<T0>(arg0: &PrizeAdmin, arg1: &mut Pool<T0>, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        assert!(arg0.pool == 0x2::object::id<Pool<T0>>(arg1), 1);
        assert!(arg2 <= 0x2::balance::value<T0>(&arg1.sponsor), 8);
        let v0 = Withdrawn{
            pool   : 0x2::object::id<Pool<T0>>(arg1),
            amount : arg2,
        };
        0x2::event::emit<Withdrawn>(v0);
        0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg1.sponsor, arg2), arg3)
    }

    // decompiled from Move bytecode v7
}

