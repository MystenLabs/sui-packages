module 0xfabf78a0edef0924f6b391277ccb56ec20761a2c88452e10c39242e384ff9c99::house {
    struct AdminCap has store, key {
        id: 0x2::object::UID,
    }

    struct House<phantom T0> has key {
        id: 0x2::object::UID,
        balance: 0x2::balance::Balance<T0>,
        fees: 0x2::balance::Balance<T0>,
        fee_bps: u64,
        min_bet: u64,
        max_bet: u64,
        max_bet_ratio_bps: u64,
        paused: bool,
        version: u64,
    }

    struct Played<phantom T0> has copy, drop {
        house_id: 0x2::object::ID,
        player: address,
        amount: u64,
        guess_heads: bool,
        outcome_heads: bool,
        won: bool,
        fee: u64,
        payout: u64,
    }

    struct ConfigUpdated<phantom T0> has copy, drop {
        house_id: 0x2::object::ID,
        fee_bps: u64,
        min_bet: u64,
        max_bet: u64,
        max_bet_ratio_bps: u64,
        paused: bool,
    }

    struct Funded<phantom T0> has copy, drop {
        house_id: 0x2::object::ID,
        funder: address,
        amount: u64,
    }

    struct Withdrawn<phantom T0> has copy, drop {
        house_id: 0x2::object::ID,
        amount: u64,
    }

    struct FeesClaimed<phantom T0> has copy, drop {
        house_id: 0x2::object::ID,
        amount: u64,
    }

    fun assert_valid_config(arg0: u64, arg1: u64, arg2: u64, arg3: u64) {
        assert!(arg0 <= 500, 0);
        assert!(arg3 > 0 && arg3 <= 0xfabf78a0edef0924f6b391277ccb56ec20761a2c88452e10c39242e384ff9c99::math::bps(), 1);
        assert!(arg1 > 0 && arg1 <= arg2, 2);
        assert!(arg0 == 0 || 0xfabf78a0edef0924f6b391277ccb56ec20761a2c88452e10c39242e384ff9c99::math::fee_amount(arg1, arg0) > 0, 3);
    }

    fun assert_version<T0>(arg0: &House<T0>) {
        assert!(arg0.version == 1, 4);
    }

    public fun balance_value<T0>(arg0: &House<T0>) : u64 {
        0x2::balance::value<T0>(&arg0.balance)
    }

    public fun claim_fees<T0>(arg0: &AdminCap, arg1: &mut House<T0>, arg2: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        assert_version<T0>(arg1);
        let v0 = 0x2::balance::value<T0>(&arg1.fees);
        let v1 = FeesClaimed<T0>{
            house_id : 0x2::object::id<House<T0>>(arg1),
            amount   : v0,
        };
        0x2::event::emit<FeesClaimed<T0>>(v1);
        0x2::coin::take<T0>(&mut arg1.fees, v0, arg2)
    }

    public fun create_house<T0>(arg0: &AdminCap, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        assert_valid_config(arg1, arg2, arg3, arg4);
        let v0 = House<T0>{
            id                : 0x2::object::new(arg5),
            balance           : 0x2::balance::zero<T0>(),
            fees              : 0x2::balance::zero<T0>(),
            fee_bps           : arg1,
            min_bet           : arg2,
            max_bet           : arg3,
            max_bet_ratio_bps : arg4,
            paused            : true,
            version           : 1,
        };
        emit_config<T0>(&v0);
        0x2::transfer::share_object<House<T0>>(v0);
        0x2::object::id<House<T0>>(&v0)
    }

    public fun current_max_bet<T0>(arg0: &House<T0>) : u64 {
        0xfabf78a0edef0924f6b391277ccb56ec20761a2c88452e10c39242e384ff9c99::math::max_bet(0x2::balance::value<T0>(&arg0.balance), arg0.max_bet_ratio_bps, arg0.max_bet)
    }

    public fun deposit<T0>(arg0: &mut House<T0>, arg1: 0x2::coin::Coin<T0>, arg2: &0x2::tx_context::TxContext) {
        assert_version<T0>(arg0);
        0x2::balance::join<T0>(&mut arg0.balance, 0x2::coin::into_balance<T0>(arg1));
        let v0 = Funded<T0>{
            house_id : 0x2::object::id<House<T0>>(arg0),
            funder   : 0x2::tx_context::sender(arg2),
            amount   : 0x2::coin::value<T0>(&arg1),
        };
        0x2::event::emit<Funded<T0>>(v0);
    }

    fun emit_config<T0>(arg0: &House<T0>) {
        let v0 = ConfigUpdated<T0>{
            house_id          : 0x2::object::id<House<T0>>(arg0),
            fee_bps           : arg0.fee_bps,
            min_bet           : arg0.min_bet,
            max_bet           : arg0.max_bet,
            max_bet_ratio_bps : arg0.max_bet_ratio_bps,
            paused            : arg0.paused,
        };
        0x2::event::emit<ConfigUpdated<T0>>(v0);
    }

    public fun fee_bps<T0>(arg0: &House<T0>) : u64 {
        arg0.fee_bps
    }

    public fun fees_value<T0>(arg0: &House<T0>) : u64 {
        0x2::balance::value<T0>(&arg0.fees)
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = AdminCap{id: 0x2::object::new(arg0)};
        0x2::transfer::public_transfer<AdminCap>(v0, 0x2::tx_context::sender(arg0));
    }

    public fun is_paused<T0>(arg0: &House<T0>) : bool {
        arg0.paused
    }

    public fun max_bet<T0>(arg0: &House<T0>) : u64 {
        arg0.max_bet
    }

    public fun max_bet_ratio_bps<T0>(arg0: &House<T0>) : u64 {
        arg0.max_bet_ratio_bps
    }

    public fun max_fee_bps() : u64 {
        500
    }

    public fun migrate<T0>(arg0: &AdminCap, arg1: &mut House<T0>) {
        assert!(arg1.version < 1, 5);
        arg1.version = 1;
        emit_config<T0>(arg1);
    }

    public fun min_bet<T0>(arg0: &House<T0>) : u64 {
        arg0.min_bet
    }

    public fun package_version() : u64 {
        1
    }

    public fun set_bet_limits<T0>(arg0: &AdminCap, arg1: &mut House<T0>, arg2: u64, arg3: u64, arg4: u64) {
        assert_version<T0>(arg1);
        assert_valid_config(arg1.fee_bps, arg2, arg3, arg4);
        arg1.min_bet = arg2;
        arg1.max_bet = arg3;
        arg1.max_bet_ratio_bps = arg4;
        emit_config<T0>(arg1);
    }

    public fun set_fee_bps<T0>(arg0: &AdminCap, arg1: &mut House<T0>, arg2: u64) {
        assert_version<T0>(arg1);
        assert_valid_config(arg2, arg1.min_bet, arg1.max_bet, arg1.max_bet_ratio_bps);
        arg1.fee_bps = arg2;
        emit_config<T0>(arg1);
    }

    public fun set_paused<T0>(arg0: &AdminCap, arg1: &mut House<T0>, arg2: bool) {
        assert_version<T0>(arg1);
        arg1.paused = arg2;
        emit_config<T0>(arg1);
    }

    public(friend) fun settle<T0>(arg0: &mut House<T0>, arg1: &mut 0x2::coin::Coin<T0>, arg2: u64, arg3: u64, arg4: bool, arg5: bool, arg6: &0x2::tx_context::TxContext) : (bool, u64, u64) {
        assert_version<T0>(arg0);
        assert!(!arg0.paused, 7);
        assert!(arg0.fee_bps <= arg3, 11);
        assert!(arg2 >= arg0.min_bet, 8);
        assert!(arg2 <= 0xfabf78a0edef0924f6b391277ccb56ec20761a2c88452e10c39242e384ff9c99::math::max_bet(0x2::balance::value<T0>(&arg0.balance), arg0.max_bet_ratio_bps, arg0.max_bet), 9);
        assert!(0x2::coin::value<T0>(arg1) >= arg2, 10);
        let v0 = arg4 == arg5;
        let v1 = if (v0) {
            0xfabf78a0edef0924f6b391277ccb56ec20761a2c88452e10c39242e384ff9c99::math::fee_amount(arg2, arg0.fee_bps)
        } else {
            0
        };
        let v2 = 0x2::balance::split<T0>(0x2::coin::balance_mut<T0>(arg1), arg2);
        0x2::balance::join<T0>(&mut v2, 0x2::balance::split<T0>(&mut arg0.balance, arg2));
        0x2::balance::join<T0>(&mut arg0.fees, 0x2::balance::split<T0>(&mut v2, v1));
        let v3 = if (v0) {
            0x2::balance::value<T0>(&v2)
        } else {
            0
        };
        0x2::balance::join<T0>(0x2::coin::balance_mut<T0>(arg1), 0x2::balance::split<T0>(&mut v2, v3));
        0x2::balance::join<T0>(&mut arg0.balance, v2);
        let v4 = Played<T0>{
            house_id      : 0x2::object::id<House<T0>>(arg0),
            player        : 0x2::tx_context::sender(arg6),
            amount        : arg2,
            guess_heads   : arg4,
            outcome_heads : arg5,
            won           : v0,
            fee           : v1,
            payout        : v3,
        };
        0x2::event::emit<Played<T0>>(v4);
        (v0, v1, v3)
    }

    public fun version<T0>(arg0: &House<T0>) : u64 {
        arg0.version
    }

    public fun withdraw<T0>(arg0: &AdminCap, arg1: &mut House<T0>, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        assert_version<T0>(arg1);
        assert!(arg2 <= 0x2::balance::value<T0>(&arg1.balance), 6);
        let v0 = Withdrawn<T0>{
            house_id : 0x2::object::id<House<T0>>(arg1),
            amount   : arg2,
        };
        0x2::event::emit<Withdrawn<T0>>(v0);
        0x2::coin::take<T0>(&mut arg1.balance, arg2, arg3)
    }

    // decompiled from Move bytecode v6
}

