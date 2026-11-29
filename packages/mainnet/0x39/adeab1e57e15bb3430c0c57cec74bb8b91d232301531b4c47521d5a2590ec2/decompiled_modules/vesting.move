module 0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::vesting {
    struct Team {
        dummy_field: bool,
    }

    struct Community {
        dummy_field: bool,
    }

    struct Vesting<phantom T0, phantom T1> has key {
        id: 0x2::object::UID,
        balance: 0x2::balance::Balance<T0>,
        total: u64,
        cliff_months: u64,
        months: u64,
        monthly: u64,
        last: u64,
        claimed: u64,
        start_ms: 0x1::option::Option<u64>,
    }

    struct VestingCap has store, key {
        id: 0x2::object::UID,
        vesting_id: 0x2::object::ID,
    }

    struct VestingClaimed has copy, drop {
        vesting_id: 0x2::object::ID,
        claimer: address,
        amount: u64,
        total_claimed: u64,
    }

    public fun balance<T0, T1>(arg0: &Vesting<T0, T1>) : u64 {
        0x2::balance::value<T0>(&arg0.balance)
    }

    public fun claim<T0, T1>(arg0: &VestingCap, arg1: &mut Vesting<T0, T1>, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        assert!(arg0.vesting_id == 0x2::object::id<Vesting<T0, T1>>(arg1), 13906834659674947589);
        assert!(0x1::option::is_some<u64>(&arg1.start_ms), 13906834663969652737);
        let v0 = vested<T0, T1>(arg1, arg2) - arg1.claimed;
        assert!(v0 > 0, 13906834672559980551);
        arg1.claimed = arg1.claimed + v0;
        let v1 = VestingClaimed{
            vesting_id    : 0x2::object::id<Vesting<T0, T1>>(arg1),
            claimer       : 0x2::tx_context::sender(arg3),
            amount        : v0,
            total_claimed : arg1.claimed,
        };
        0x2::event::emit<VestingClaimed>(v1);
        0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg1.balance, v0), arg3)
    }

    public fun claimed<T0, T1>(arg0: &Vesting<T0, T1>) : u64 {
        arg0.claimed
    }

    public(friend) fun create_and_share<T0, T1>(arg0: 0x2::balance::Balance<T0>, arg1: u64, arg2: u64, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) : VestingCap {
        let v0 = 0x2::balance::value<T0>(&arg0);
        let v1 = if (arg2 > 0) {
            if (arg3 > 0) {
                (arg2 - 1) * arg3 <= v0
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 13906834513646321673);
        let v2 = 0x2::object::new(arg4);
        let v3 = Vesting<T0, T1>{
            id           : v2,
            balance      : arg0,
            total        : v0,
            cliff_months : arg1,
            months       : arg2,
            monthly      : arg3,
            last         : v0 - (arg2 - 1) * arg3,
            claimed      : 0,
            start_ms     : 0x1::option::none<u64>(),
        };
        0x2::transfer::share_object<Vesting<T0, T1>>(v3);
        VestingCap{
            id         : 0x2::object::new(arg4),
            vesting_id : 0x2::object::uid_to_inner(&v2),
        }
    }

    public fun last<T0, T1>(arg0: &Vesting<T0, T1>) : u64 {
        arg0.last
    }

    public(friend) fun start<T0, T1>(arg0: &mut Vesting<T0, T1>, arg1: u64) {
        assert!(0x1::option::is_none<u64>(&arg0.start_ms), 13906834599545274371);
        arg0.start_ms = 0x1::option::some<u64>(arg1);
    }

    public fun start_ms<T0, T1>(arg0: &Vesting<T0, T1>) : 0x1::option::Option<u64> {
        arg0.start_ms
    }

    public fun total<T0, T1>(arg0: &Vesting<T0, T1>) : u64 {
        arg0.total
    }

    public fun vested<T0, T1>(arg0: &Vesting<T0, T1>, arg1: &0x2::clock::Clock) : u64 {
        assert!(0x1::option::is_some<u64>(&arg0.start_ms), 13906834792818671617);
        let v0 = *0x1::option::borrow<u64>(&arg0.start_ms);
        let v1 = 0x2::clock::timestamp_ms(arg1);
        if (v1 < v0) {
            return 0
        };
        let v2 = (v1 - v0) / 0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::emission::month_ms();
        if (v2 < arg0.cliff_months) {
            return 0
        };
        let v3 = 0x1::u64::min(v2 - arg0.cliff_months + 1, arg0.months);
        if (v3 == arg0.months) {
            arg0.total
        } else {
            v3 * arg0.monthly
        }
    }

    public fun vesting_id(arg0: &VestingCap) : 0x2::object::ID {
        arg0.vesting_id
    }

    // decompiled from Move bytecode v7
}

