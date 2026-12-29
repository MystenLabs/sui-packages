module 0x769f3d90aa848ce18ad5bed415d79e8e35bea52f49324fa045495706063a4a14::tokens {
    struct PotKey has copy, drop, store {
        dummy_field: bool,
    }

    struct HolderKey has copy, drop, store {
        who: address,
    }

    struct StartedKey has copy, drop, store {
        dummy_field: bool,
    }

    struct Pot<phantom T0> has store {
        balance: 0x2::balance::Balance<T0>,
        queued: u64,
        streaming: u64,
        last_ms: u64,
        end_ms: u64,
        acc: u256,
    }

    struct TokensPaid has copy, drop {
        source: 0x2::object::ID,
        who: address,
        to: address,
        amount: u64,
    }

    public fun first_release(arg0: &mut 0x2::object::UID) : bool {
        let v0 = StartedKey{dummy_field: false};
        if (0x2::dynamic_field::exists_<StartedKey>(arg0, v0)) {
            return false
        };
        let v1 = StartedKey{dummy_field: false};
        0x2::dynamic_field::add<StartedKey, bool>(arg0, v1, true);
        true
    }

    public fun forget(arg0: &mut 0x2::object::UID, arg1: address) {
        let v0 = HolderKey{who: arg1};
        0x2::dynamic_field::remove<HolderKey, u256>(arg0, v0);
    }

    fun mul_div(arg0: u64, arg1: u64, arg2: u64) : u64 {
        (((arg0 as u128) * (arg1 as u128) / (arg2 as u128)) as u64)
    }

    public fun pay<T0>(arg0: &mut 0x2::object::UID, arg1: address, arg2: u64, arg3: address, arg4: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = start<T0>(arg0, arg1);
        let v2 = pot<T0>(arg0);
        let v3 = 0x1::u64::min((((arg2 as u256) * (v0 - v1) / 1000000000000000000) as u64), 0x2::balance::value<T0>(&v2.balance) - v2.queued - v2.streaming);
        if (v3 == 0) {
            return
        };
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut v2.balance, v3), arg4), arg3);
        let v4 = TokensPaid{
            source : 0x2::object::uid_to_inner(arg0),
            who    : arg1,
            to     : arg3,
            amount : v3,
        };
        0x2::event::emit<TokensPaid>(v4);
    }

    public fun pending<T0>(arg0: &0x2::object::UID, arg1: address, arg2: u64) : u64 {
        let (v0, v1, v2, _, v4) = stats<T0>(arg0);
        let v5 = HolderKey{who: arg1};
        let v6 = if (0x2::dynamic_field::exists_<HolderKey>(arg0, v5)) {
            *0x2::dynamic_field::borrow<HolderKey, u256>(arg0, v5)
        } else {
            0
        };
        0x1::u64::min((((arg2 as u256) * (v4 - v6) / 1000000000000000000) as u64), v0 - v1 - v2)
    }

    fun pot<T0>(arg0: &mut 0x2::object::UID) : &mut Pot<T0> {
        let v0 = PotKey{dummy_field: false};
        if (!0x2::dynamic_field::exists_<PotKey>(arg0, v0)) {
            let v1 = PotKey{dummy_field: false};
            let v2 = Pot<T0>{
                balance   : 0x2::balance::zero<T0>(),
                queued    : 0,
                streaming : 0,
                last_ms   : 0,
                end_ms    : 0,
                acc       : 0,
            };
            0x2::dynamic_field::add<PotKey, Pot<T0>>(arg0, v1, v2);
        };
        let v3 = PotKey{dummy_field: false};
        0x2::dynamic_field::borrow_mut<PotKey, Pot<T0>>(arg0, v3)
    }

    public fun queue_part<T0>(arg0: &mut 0x2::object::UID, arg1: 0x2::balance::Balance<T0>, arg2: u64, arg3: u64) : 0x2::balance::Balance<T0> {
        if (arg2 == 0) {
            return arg1
        };
        let v0 = mul_div(0x2::balance::value<T0>(&arg1), arg2, arg2 + arg3);
        let v1 = pot<T0>(arg0);
        v1.queued = v1.queued + v0;
        0x2::balance::join<T0>(&mut v1.balance, 0x2::balance::split<T0>(&mut arg1, v0));
        arg1
    }

    public fun release<T0>(arg0: &mut 0x2::object::UID, arg1: 0x2::balance::Balance<T0>, arg2: u64, arg3: u64, arg4: u64) : 0x2::balance::Balance<T0> {
        let v0 = pot<T0>(arg0);
        v0.queued = v0.queued + 0x2::balance::value<T0>(&arg1);
        0x2::balance::join<T0>(&mut v0.balance, arg1);
        let v1 = if (v0.streaming == 0 || arg3 <= v0.last_ms) {
            0
        } else if (arg3 >= v0.end_ms) {
            v0.streaming
        } else {
            mul_div(v0.streaming, arg3 - v0.last_ms, v0.end_ms - v0.last_ms)
        };
        let v2 = v1;
        v0.streaming = v0.streaming - v1;
        if (arg3 > v0.last_ms) {
            v0.last_ms = arg3;
        };
        if (arg2 == 0) {
            v2 = v1 + v0.queued;
            v0.queued = 0;
        };
        if (v0.queued > 0) {
            v0.streaming = v0.streaming + v0.queued;
            v0.queued = 0;
            v0.end_ms = arg3 + arg4;
        };
        if (arg2 == 0) {
            return 0x2::balance::split<T0>(&mut v0.balance, v2)
        };
        v0.acc = v0.acc + (v2 as u256) * 1000000000000000000 / (arg2 as u256);
        0x2::balance::zero<T0>()
    }

    public fun start<T0>(arg0: &mut 0x2::object::UID, arg1: address) : (u256, u256) {
        let v0 = pot<T0>(arg0);
        let v1 = v0.acc;
        let v2 = HolderKey{who: arg1};
        let v3 = if (0x2::dynamic_field::exists_<HolderKey>(arg0, v2)) {
            0x2::dynamic_field::remove<HolderKey, u256>(arg0, v2)
        } else {
            0
        };
        0x2::dynamic_field::add<HolderKey, u256>(arg0, v2, v1);
        (v1, v3)
    }

    public fun stats<T0>(arg0: &0x2::object::UID) : (u64, u64, u64, u64, u256) {
        let v0 = PotKey{dummy_field: false};
        if (!0x2::dynamic_field::exists_<PotKey>(arg0, v0)) {
            return (0, 0, 0, 0, 0)
        };
        let v1 = PotKey{dummy_field: false};
        let v2 = 0x2::dynamic_field::borrow<PotKey, Pot<T0>>(arg0, v1);
        (0x2::balance::value<T0>(&v2.balance), v2.queued, v2.streaming, v2.end_ms, v2.acc)
    }

    // decompiled from Move bytecode v7
}

