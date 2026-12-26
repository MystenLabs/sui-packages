module 0x561c6a0a33748f88a9477b3c932a11af2eb894d7a9f629b6e1406f1941bd4157::guard {
    struct Ticket<phantom T0> {
        min_out: u64,
        max_fee_ppm: u64,
        fee_checks_left: u64,
        deadline_ms: u64,
    }

    struct GuardPassed has copy, drop {
        sender: address,
        out_type: 0x1::type_name::TypeName,
        amount_out: u64,
        min_out: u64,
    }

    public fun check_fee<T0>(arg0: &mut Ticket<T0>, arg1: u64) {
        assert!(arg1 <= arg0.max_fee_ppm, 1);
        arg0.fee_checks_left = arg0.fee_checks_left - 1;
    }

    public fun close<T0>(arg0: Ticket<T0>, arg1: 0x2::coin::Coin<T0>, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        let Ticket {
            min_out         : v0,
            max_fee_ppm     : _,
            fee_checks_left : v2,
            deadline_ms     : v3,
        } = arg0;
        assert!(v2 == 0, 2);
        let v4 = 0x2::coin::value<T0>(&arg1);
        assert!(v4 >= v0, 3);
        assert!(0x2::clock::timestamp_ms(arg2) <= v3, 4);
        let v5 = GuardPassed{
            sender     : 0x2::tx_context::sender(arg3),
            out_type   : 0x1::type_name::with_defining_ids<T0>(),
            amount_out : v4,
            min_out    : v0,
        };
        0x2::event::emit<GuardPassed>(v5);
        arg1
    }

    public fun open<T0>(arg0: u64, arg1: u64, arg2: u64, arg3: u64) : Ticket<T0> {
        assert!(arg0 > 0, 0);
        Ticket<T0>{
            min_out         : arg0,
            max_fee_ppm     : arg1,
            fee_checks_left : arg2,
            deadline_ms     : arg3,
        }
    }

    // decompiled from Move bytecode v7
}

