module 0x599652f3ad6588bebb68c54672b59a1385cb934fd2fc48dbf9f7dcf3e4414d59::config {
    struct Config has key {
        id: 0x2::object::UID,
        create_fee: u64,
        pool_fee: u64,
        edit_fee: u64,
        treasury: address,
        paused: bool,
        creators: 0x2::table::Table<0x2::object::ID, address>,
    }

    struct FeePaid has copy, drop {
        kind: u8,
        amount: u64,
        payer: address,
    }

    public fun assert_not_paused(arg0: &Config) {
        assert!(!arg0.paused, 1);
    }

    public(friend) fun charge(arg0: &Config, arg1: &mut 0x2::coin::Coin<0x2::sui::SUI>, arg2: u8, arg3: &mut 0x2::tx_context::TxContext) {
        let v0 = if (arg2 == 0) {
            arg0.create_fee
        } else if (arg2 == 1) {
            arg0.pool_fee
        } else {
            arg0.edit_fee
        };
        assert!(0x2::coin::value<0x2::sui::SUI>(arg1) >= v0, 3);
        if (v0 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::split<0x2::sui::SUI>(arg1, v0, arg3), arg0.treasury);
        };
        let v1 = FeePaid{
            kind   : arg2,
            amount : v0,
            payer  : 0x2::tx_context::sender(arg3),
        };
        0x2::event::emit<FeePaid>(v1);
    }

    public fun create_fee(arg0: &Config) : u64 {
        arg0.create_fee
    }

    public fun creator_of(arg0: &Config, arg1: 0x2::object::ID) : address {
        *0x2::table::borrow<0x2::object::ID, address>(&arg0.creators, arg1)
    }

    public fun edit_fee(arg0: &Config) : u64 {
        arg0.edit_fee
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = Config{
            id         : 0x2::object::new(arg0),
            create_fee : 2000000000,
            pool_fee   : 5000000000,
            edit_fee   : 2000000000,
            treasury   : 0x2::tx_context::sender(arg0),
            paused     : false,
            creators   : 0x2::table::new<0x2::object::ID, address>(arg0),
        };
        0x2::transfer::share_object<Config>(v0);
    }

    public fun paused(arg0: &Config) : bool {
        arg0.paused
    }

    public fun pool_fee(arg0: &Config) : u64 {
        arg0.pool_fee
    }

    public(friend) fun receive_supply<T0>(arg0: &mut Config, arg1: 0x2::transfer::Receiving<0x2::coin::Coin<T0>>) : 0x2::coin::Coin<T0> {
        0x2::transfer::public_receive<0x2::coin::Coin<T0>>(&mut arg0.id, arg1)
    }

    public(friend) fun record_creator(arg0: &mut Config, arg1: 0x2::object::ID, arg2: address) {
        0x2::table::add<0x2::object::ID, address>(&mut arg0.creators, arg1, arg2);
    }

    public fun set_fees(arg0: &0x599652f3ad6588bebb68c54672b59a1385cb934fd2fc48dbf9f7dcf3e4414d59::loopump::AdminCap, arg1: &mut Config, arg2: u64, arg3: u64, arg4: u64) {
        let v0 = if (arg2 <= 100000000000) {
            if (arg3 <= 100000000000) {
                arg4 <= 100000000000
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 2);
        arg1.create_fee = arg2;
        arg1.pool_fee = arg3;
        arg1.edit_fee = arg4;
    }

    public fun set_paused(arg0: &0x599652f3ad6588bebb68c54672b59a1385cb934fd2fc48dbf9f7dcf3e4414d59::loopump::AdminCap, arg1: &mut Config, arg2: bool) {
        arg1.paused = arg2;
    }

    public fun set_treasury(arg0: &0x599652f3ad6588bebb68c54672b59a1385cb934fd2fc48dbf9f7dcf3e4414d59::loopump::AdminCap, arg1: &mut Config, arg2: address) {
        arg1.treasury = arg2;
    }

    public fun treasury(arg0: &Config) : address {
        arg0.treasury
    }

    // decompiled from Move bytecode v7
}

