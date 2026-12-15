module 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool {
    struct MaxGasBudgetKey has copy, drop, store {
        dummy_field: bool,
    }

    struct DaySpend has copy, drop, store {
        day: u64,
        spent: u64,
    }

    struct Book has copy, drop, store {
        period: u64,
        carry: u64,
        owed: u64,
        today: DaySpend,
        repaid: u128,
        rewarded: u128,
    }

    struct GasPool has key {
        id: 0x2::object::UID,
        funds: 0x2::balance::Balance<0x2::sui::SUI>,
        listed: 0x2::table::Table<u64, bool>,
        reward_per_tx_mist: u64,
        station_daily_mist: u64,
        total_daily_mist: u64,
        maintenance_bps: u64,
        today: DaySpend,
        books: 0x2::table::Table<u64, Book>,
        deposited: u128,
        paid: u128,
        version: 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gate::Min,
    }

    struct Deposited has copy, drop {
        from: address,
        amount: u64,
    }

    struct Withdrawn has copy, drop {
        amount: u64,
        to: address,
    }

    struct EarnedWithdrawn has copy, drop {
        slot: u64,
        operator: address,
        coin: 0x1::type_name::TypeName,
        amount: u64,
        to: address,
    }

    struct TreasuryCollected has copy, drop {
        coin: 0x1::type_name::TypeName,
        amount: u64,
    }

    struct ParamsSet has copy, drop {
        reward_per_tx_mist: u64,
        station_daily_mist: u64,
        total_daily_mist: u64,
        maintenance_bps: u64,
    }

    struct MaxGasBudgetSet has copy, drop {
        max_gas_budget_mist: u64,
    }

    struct ListedSet has copy, drop {
        slot: u64,
        listed: bool,
    }

    struct Settled has copy, drop {
        slot: u64,
        period: u64,
        sponsored: u64,
        gas_spent: u64,
        gas_refunded: u64,
        maintenance_gas: u64,
        repaid: u64,
        reward: u64,
        treasury_fee: u64,
        owed: u64,
        dropped: u64,
        carry: u64,
        digests: vector<u8>,
    }

    fun min(arg0: u64, arg1: u64) : u64 {
        if (arg0 < arg1) {
            arg0
        } else {
            arg1
        }
    }

    public(friend) fun assert_current(arg0: &GasPool) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gate::check(&arg0.version);
    }

    public fun earned<T0>(arg0: &GasPool, arg1: u64) : u64 {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::earned::of<T0>(&arg0.id, arg1)
    }

    public(friend) fun add_funds(arg0: &mut GasPool, arg1: 0x2::balance::Balance<0x2::sui::SUI>) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gate::check(&arg0.version);
        arg0.deposited = arg0.deposited + (0x2::balance::value<0x2::sui::SUI>(&arg1) as u128);
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.funds, arg1);
    }

    public fun book(arg0: &GasPool, arg1: u64) : Book {
        *0x2::table::borrow<u64, Book>(&arg0.books, arg1)
    }

    public fun book_carry(arg0: &Book) : u64 {
        arg0.carry
    }

    public fun book_owed(arg0: &Book) : u64 {
        arg0.owed
    }

    public fun book_period(arg0: &Book) : u64 {
        arg0.period
    }

    public fun book_spent_today(arg0: &Book) : u64 {
        arg0.today.spent
    }

    public(friend) entry fun collect_treasury<T0>(arg0: &mut GasPool, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::earnings_purse::TreasuryVault) : u64 {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gate::check(&arg0.version);
        let v0 = 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::earned::take_treasury<T0>(&mut arg0.id);
        let v1 = 0x2::balance::value<T0>(&v0);
        if (v1 == 0) {
            0x2::balance::destroy_zero<T0>(v0);
            return 0
        };
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::earnings_purse::deposit_treasury_for<0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::witness::InfraWitness, T0>(0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::witness::w(), arg1, arg2, v0);
        let v2 = TreasuryCollected{
            coin   : 0x1::type_name::with_defining_ids<T0>(),
            amount : v1,
        };
        0x2::event::emit<TreasuryCollected>(v2);
        v1
    }

    public(friend) entry fun deposit(arg0: &mut GasPool, arg1: 0x2::coin::Coin<0x2::sui::SUI>, arg2: &0x2::tx_context::TxContext) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gate::check(&arg0.version);
        let v0 = 0x2::coin::value<0x2::sui::SUI>(&arg1);
        arg0.deposited = arg0.deposited + (v0 as u128);
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.funds, 0x2::coin::into_balance<0x2::sui::SUI>(arg1));
        let v1 = Deposited{
            from   : 0x2::tx_context::sender(arg2),
            amount : v0,
        };
        0x2::event::emit<Deposited>(v1);
    }

    public fun deposited(arg0: &GasPool) : u128 {
        arg0.deposited
    }

    public fun funds(arg0: &GasPool) : u64 {
        0x2::balance::value<0x2::sui::SUI>(&arg0.funds)
    }

    public fun has_book(arg0: &GasPool, arg1: u64) : bool {
        0x2::table::contains<u64, Book>(&arg0.books, arg1)
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = DaySpend{
            day   : 0,
            spent : 0,
        };
        let v1 = GasPool{
            id                 : 0x2::object::new(arg0),
            funds              : 0x2::balance::zero<0x2::sui::SUI>(),
            listed             : 0x2::table::new<u64, bool>(arg0),
            reward_per_tx_mist : 0,
            station_daily_mist : 0,
            total_daily_mist   : 0,
            maintenance_bps    : 500,
            today              : v0,
            books              : 0x2::table::new<u64, Book>(arg0),
            deposited          : 0,
            paid               : 0,
            version            : 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gate::new(),
        };
        0x2::transfer::share_object<GasPool>(v1);
    }

    public fun is_listed(arg0: &GasPool, arg1: u64) : bool {
        0x2::table::contains<u64, bool>(&arg0.listed, arg1)
    }

    fun left(arg0: u64, arg1: u64) : u64 {
        if (arg1 >= arg0) {
            0
        } else {
            arg0 - arg1
        }
    }

    public fun maintenance_bps(arg0: &GasPool) : u64 {
        arg0.maintenance_bps
    }

    public fun max_gas_budget_bounds() : (u64, u64) {
        (1000000, 1000000000)
    }

    public fun max_gas_budget_mist(arg0: &GasPool) : 0x1::option::Option<u64> {
        let v0 = MaxGasBudgetKey{dummy_field: false};
        if (0x2::dynamic_field::exists<MaxGasBudgetKey>(&arg0.id, v0)) {
            let v2 = MaxGasBudgetKey{dummy_field: false};
            0x1::option::some<u64>(*0x2::dynamic_field::borrow<MaxGasBudgetKey, u64>(&arg0.id, v2))
        } else {
            0x1::option::none<u64>()
        }
    }

    public fun min_version(arg0: &GasPool) : u64 {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gate::value(&arg0.version)
    }

    public fun paid(arg0: &GasPool) : u128 {
        arg0.paid
    }

    public fun reward_per_tx_mist(arg0: &GasPool) : u64 {
        arg0.reward_per_tx_mist
    }

    fun roll(arg0: &mut DaySpend, arg1: u64) {
        if (arg0.day != arg1) {
            arg0.day = arg1;
            arg0.spent = 0;
        };
    }

    public fun set_listed(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg1: &mut GasPool, arg2: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::station::Stations, arg3: u64, arg4: bool) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gate::check(&arg1.version);
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::station::assert_current(arg2);
        if (arg4) {
            assert!(arg3 < 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::directory::slot_count(0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::station::dir(arg2)), 8);
            if (!0x2::table::contains<u64, bool>(&arg1.listed, arg3)) {
                0x2::table::add<u64, bool>(&mut arg1.listed, arg3, true);
            };
        } else if (0x2::table::contains<u64, bool>(&arg1.listed, arg3)) {
            0x2::table::remove<u64, bool>(&mut arg1.listed, arg3);
        };
        let v0 = ListedSet{
            slot   : arg3,
            listed : arg4,
        };
        0x2::event::emit<ListedSet>(v0);
    }

    public(friend) entry fun set_max_gas_budget(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg1: &mut GasPool, arg2: u64) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gate::check(&arg1.version);
        assert!(arg2 >= 1000000 && arg2 <= 1000000000, 6);
        let v0 = MaxGasBudgetKey{dummy_field: false};
        if (0x2::dynamic_field::exists<MaxGasBudgetKey>(&arg1.id, v0)) {
            let v1 = MaxGasBudgetKey{dummy_field: false};
            *0x2::dynamic_field::borrow_mut<MaxGasBudgetKey, u64>(&mut arg1.id, v1) = arg2;
        } else {
            let v2 = MaxGasBudgetKey{dummy_field: false};
            0x2::dynamic_field::add<MaxGasBudgetKey, u64>(&mut arg1.id, v2, arg2);
        };
        let v3 = MaxGasBudgetSet{max_gas_budget_mist: arg2};
        0x2::event::emit_authenticated<MaxGasBudgetSet>(v3);
    }

    public fun set_min_version(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg1: &mut GasPool, arg2: u64) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gate::raise(0x2::object::id<GasPool>(arg1), &mut arg1.version, arg2);
    }

    public(friend) entry fun set_params(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg1: &mut GasPool, arg2: u64, arg3: u64, arg4: u64, arg5: u64) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gate::check(&arg1.version);
        assert!(arg5 <= 500, 6);
        arg1.reward_per_tx_mist = arg2;
        arg1.station_daily_mist = arg3;
        arg1.total_daily_mist = arg4;
        arg1.maintenance_bps = arg5;
        let v0 = ParamsSet{
            reward_per_tx_mist : arg2,
            station_daily_mist : arg3,
            total_daily_mist   : arg4,
            maintenance_bps    : arg5,
        };
        0x2::event::emit<ParamsSet>(v0);
    }

    public(friend) entry fun settle(arg0: &mut GasPool, arg1: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::station::Stations, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg3: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: vector<u8>, arg10: &0x2::clock::Clock, arg11: &mut 0x2::tx_context::TxContext) {
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::assert_current(arg2);
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gate::check(&arg0.version);
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::station::assert_current(arg1);
        let v0 = 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::station::live_slot(arg1, arg2, 0x2::tx_context::sender(arg11), arg10);
        assert!(0x1::option::is_some<u64>(&v0), 1);
        let v1 = 0x1::option::destroy_some<u64>(v0);
        assert!(0x2::table::contains<u64, bool>(&arg0.listed, v1), 2);
        let v2 = if (arg5 <= 1000000) {
            if (arg6 <= 1000000000000000) {
                if (arg7 <= 1000000000000000) {
                    if (arg8 <= 1000000000000000) {
                        0x1::vector::length<u8>(&arg9) == 32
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
        assert!(v2, 5);
        if (!0x2::table::contains<u64, Book>(&arg0.books, v1)) {
            let v3 = DaySpend{
                day   : 0,
                spent : 0,
            };
            let v4 = Book{
                period   : 0,
                carry    : 0,
                owed     : 0,
                today    : v3,
                repaid   : 0,
                rewarded : 0,
            };
            0x2::table::add<u64, Book>(&mut arg0.books, v1, v4);
        };
        let v5 = 0x2::clock::timestamp_ms(arg10) / 86400000;
        let v6 = &mut arg0.today;
        roll(v6, v5);
        let v7 = 0x2::table::borrow_mut<u64, Book>(&mut arg0.books, v1);
        assert!(arg4 > v7.period, 3);
        assert!(arg4 - v7.period <= 1000000, 4);
        v7.period = arg4;
        let v8 = &mut v7.today;
        roll(v8, v5);
        let v9 = arg7 + v7.carry;
        let v10 = if (arg6 >= v9) {
            v7.carry = 0;
            arg6 - v9
        } else {
            v7.carry = v9 - arg6;
            0
        };
        let v11 = v10 + min(arg8, (((arg6 as u128) * (arg0.maintenance_bps as u128) / (10000 as u128)) as u64)) + v7.owed;
        let v12 = min(0x2::balance::value<0x2::sui::SUI>(&arg0.funds), min(left(arg0.station_daily_mist, v7.today.spent), left(arg0.total_daily_mist, arg0.today.spent)));
        let v13 = min(v11, v12);
        let v14 = min((0x1::u128::min((arg5 as u128) * (arg0.reward_per_tx_mist as u128), (1000000000000000 as u128)) as u64), v12 - v13);
        let v15 = v11 - v13;
        v7.owed = min(v15, arg0.station_daily_mist);
        v7.today.spent = v7.today.spent + v13 + v14;
        v7.repaid = v7.repaid + (v13 as u128);
        v7.rewarded = v7.rewarded + (v14 as u128);
        arg0.today.spent = arg0.today.spent + v13 + v14;
        arg0.paid = arg0.paid + ((v13 + v14) as u128);
        if (v13 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg0.funds, v13), arg11), 0x2::tx_context::sender(arg11));
        };
        let v16 = 0;
        if (v14 > 0) {
            let v17 = 0x2::balance::split<0x2::sui::SUI>(&mut arg0.funds, v14);
            let v18 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::settlement::platform_fee_bps(arg3);
            if (v18 > 0) {
                let v19 = (((v14 as u128) * (v18 as u128) / (10000 as u128)) as u64);
                v16 = v19;
                0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::earned::credit_treasury<0x2::sui::SUI>(&mut arg0.id, 0x2::balance::split<0x2::sui::SUI>(&mut v17, v19));
            };
            0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::earned::credit<0x2::sui::SUI>(&mut arg0.id, v1, v17);
        };
        let v20 = Settled{
            slot            : v1,
            period          : arg4,
            sponsored       : arg5,
            gas_spent       : arg6,
            gas_refunded    : arg7,
            maintenance_gas : arg8,
            repaid          : v13,
            reward          : v14 - v16,
            treasury_fee    : v16,
            owed            : v7.owed,
            dropped         : v15 - v7.owed,
            carry           : v7.carry,
            digests         : arg9,
        };
        0x2::event::emit<Settled>(v20);
    }

    public fun spent_today(arg0: &GasPool) : u64 {
        arg0.today.spent
    }

    public fun station_daily_mist(arg0: &GasPool) : u64 {
        arg0.station_daily_mist
    }

    public(friend) fun take_funds(arg0: &mut GasPool, arg1: u64) : 0x2::balance::Balance<0x2::sui::SUI> {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gate::check(&arg0.version);
        assert!(arg1 <= 0x2::balance::value<0x2::sui::SUI>(&arg0.funds), 7);
        arg0.paid = arg0.paid + (arg1 as u128);
        0x2::balance::split<0x2::sui::SUI>(&mut arg0.funds, arg1)
    }

    public fun total_daily_mist(arg0: &GasPool) : u64 {
        arg0.total_daily_mist
    }

    public fun treasury_share<T0>(arg0: &GasPool) : u64 {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::earned::treasury_of<T0>(&arg0.id)
    }

    public(friend) fun uid(arg0: &GasPool) : &0x2::object::UID {
        &arg0.id
    }

    public(friend) fun uid_mut(arg0: &mut GasPool) : &mut 0x2::object::UID {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gate::check(&arg0.version);
        &mut arg0.id
    }

    public(friend) entry fun withdraw(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg1: &mut GasPool, arg2: u64, arg3: address, arg4: &mut 0x2::tx_context::TxContext) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gate::check(&arg1.version);
        assert!(arg2 <= 0x2::balance::value<0x2::sui::SUI>(&arg1.funds), 7);
        assert!(arg3 != @0x0, 12);
        let v0 = Withdrawn{
            amount : arg2,
            to     : arg3,
        };
        0x2::event::emit_authenticated<Withdrawn>(v0);
        0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg1.funds, arg2), arg4), arg3);
    }

    public(friend) entry fun withdraw_earned<T0>(arg0: &mut GasPool, arg1: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::station::Stations, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg3: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::assert_current(arg2);
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gate::check(&arg0.version);
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::station::assert_current(arg1);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg3, arg6, arg7);
        let v1 = 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::station::dir(arg1);
        assert!(arg4 < 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::directory::slot_count(v1), 8);
        let v2 = 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::directory::slot(v1, arg4);
        assert!(0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::directory::slot_operator(&v2) == v0, 9);
        let v3 = 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::station::payout(arg1, arg2, arg4);
        assert!(v3 != @0x0, 10);
        assert!(!0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::is_passkey_account(arg3, v3) && !0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::has_passkey_binding(arg3, v3), 11);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::earned::take<T0>(&mut arg0.id, arg4, arg5), arg7), v3);
        let v4 = EarnedWithdrawn{
            slot     : arg4,
            operator : v0,
            coin     : 0x1::type_name::with_defining_ids<T0>(),
            amount   : arg5,
            to       : v3,
        };
        0x2::event::emit_authenticated<EarnedWithdrawn>(v4);
    }

    // decompiled from Move bytecode v7
}

