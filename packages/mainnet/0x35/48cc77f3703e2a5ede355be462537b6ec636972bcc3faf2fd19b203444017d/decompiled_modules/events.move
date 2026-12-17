module 0x3548cc77f3703e2a5ede355be462537b6ec636972bcc3faf2fd19b203444017d::events {
    struct FeeChanged has copy, drop {
        previous_bps: u64,
        fee_bps: u64,
    }

    struct OrderCreated<phantom T0, phantom T1> has copy, drop {
        order_id: 0x2::object::ID,
        recipient: address,
        trigger: 0x3548cc77f3703e2a5ede355be462537b6ec636972bcc3faf2fd19b203444017d::trigger::Trigger,
        input_amount: u64,
        floor: 0x3548cc77f3703e2a5ede355be462537b6ec636972bcc3faf2fd19b203444017d::price::Price,
        expires_at_ms: u64,
        fee_bps: u64,
    }

    struct OrderFilled<phantom T0, phantom T1> has copy, drop {
        order_id: 0x2::object::ID,
        input: u64,
        output: u64,
        input_fee: u64,
        output_fee: u64,
        fills_left: u64,
    }

    struct OrderClosed<phantom T0, phantom T1> has copy, drop {
        order_id: 0x2::object::ID,
        refund: u64,
        cancelled: bool,
    }

    public(friend) fun fee_changed(arg0: u64, arg1: u64) {
        let v0 = FeeChanged{
            previous_bps : arg0,
            fee_bps      : arg1,
        };
        0x2::event::emit<FeeChanged>(v0);
    }

    public(friend) fun order_closed<T0, T1>(arg0: 0x2::object::ID, arg1: u64, arg2: bool) {
        let v0 = OrderClosed<T0, T1>{
            order_id  : arg0,
            refund    : arg1,
            cancelled : arg2,
        };
        0x2::event::emit<OrderClosed<T0, T1>>(v0);
    }

    public(friend) fun order_created<T0, T1>(arg0: 0x2::object::ID, arg1: address, arg2: 0x3548cc77f3703e2a5ede355be462537b6ec636972bcc3faf2fd19b203444017d::trigger::Trigger, arg3: u64, arg4: 0x3548cc77f3703e2a5ede355be462537b6ec636972bcc3faf2fd19b203444017d::price::Price, arg5: u64, arg6: u64) {
        let v0 = OrderCreated<T0, T1>{
            order_id      : arg0,
            recipient     : arg1,
            trigger       : arg2,
            input_amount  : arg3,
            floor         : arg4,
            expires_at_ms : arg5,
            fee_bps       : arg6,
        };
        0x2::event::emit<OrderCreated<T0, T1>>(v0);
    }

    public(friend) fun order_filled<T0, T1>(arg0: 0x2::object::ID, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: u64) {
        let v0 = OrderFilled<T0, T1>{
            order_id   : arg0,
            input      : arg1,
            output     : arg2,
            input_fee  : arg3,
            output_fee : arg4,
            fills_left : arg5,
        };
        0x2::event::emit<OrderFilled<T0, T1>>(v0);
    }

    // decompiled from Move bytecode v7
}

