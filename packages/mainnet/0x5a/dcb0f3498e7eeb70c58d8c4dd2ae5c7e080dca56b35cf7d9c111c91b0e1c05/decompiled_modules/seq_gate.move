module 0x5adcb0f3498e7eeb70c58d8c4dd2ae5c7e080dca56b35cf7d9c111c91b0e1c05::seq_gate {
    struct AdminCap has store, key {
        id: 0x2::object::UID,
    }

    struct SeqGate has key {
        id: 0x2::object::UID,
        account_id: u64,
        market_id: 0x2::object::ID,
        last_seq: u64,
        paused: bool,
        authorized: 0x2::vec_set::VecSet<address>,
    }

    struct GateCreatedEvent has copy, drop {
        gate_id: 0x2::object::ID,
        account_id: u64,
        market_id: 0x2::object::ID,
    }

    struct GatePausedEvent has copy, drop {
        gate_id: 0x2::object::ID,
        paused: bool,
    }

    public fun account_id(arg0: &SeqGate) : u64 {
        arg0.account_id
    }

    public fun add_signer(arg0: &AdminCap, arg1: &mut SeqGate, arg2: address) {
        if (!0x2::vec_set::contains<address>(&arg1.authorized, &arg2)) {
            0x2::vec_set::insert<address>(&mut arg1.authorized, arg2);
        };
    }

    public fun check_and_advance_for_cancel(arg0: &mut SeqGate, arg1: &0x2::clock::Clock, arg2: u64, arg3: 0x2::object::ID, arg4: u64, arg5: u64, arg6: &0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg6);
        assert!(0x2::vec_set::contains<address>(&arg0.authorized, &v0), 100);
        assert!(arg0.account_id == arg2, 105);
        assert!(arg0.market_id == arg3, 104);
        assert!(arg4 > arg0.last_seq, 102);
        assert!(0x2::clock::timestamp_ms(arg1) <= arg5, 103);
        arg0.last_seq = arg4;
    }

    public fun check_and_advance_strict(arg0: &mut SeqGate, arg1: &0x2::clock::Clock, arg2: u64, arg3: 0x2::object::ID, arg4: u64, arg5: u64, arg6: &0x2::tx_context::TxContext) {
        assert!(!arg0.paused, 101);
        let v0 = 0x2::tx_context::sender(arg6);
        assert!(0x2::vec_set::contains<address>(&arg0.authorized, &v0), 100);
        assert!(arg0.account_id == arg2, 105);
        assert!(arg0.market_id == arg3, 104);
        assert!(arg4 > arg0.last_seq, 102);
        assert!(0x2::clock::timestamp_ms(arg1) <= arg5, 103);
        arg0.last_seq = arg4;
    }

    public fun create_gate(arg0: &AdminCap, arg1: u64, arg2: 0x2::object::ID, arg3: vector<address>, arg4: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::vec_set::empty<address>();
        let v1 = 0;
        while (v1 < 0x1::vector::length<address>(&arg3)) {
            let v2 = *0x1::vector::borrow<address>(&arg3, v1);
            if (!0x2::vec_set::contains<address>(&v0, &v2)) {
                0x2::vec_set::insert<address>(&mut v0, v2);
            };
            v1 = v1 + 1;
        };
        let v3 = SeqGate{
            id         : 0x2::object::new(arg4),
            account_id : arg1,
            market_id  : arg2,
            last_seq   : 0,
            paused     : false,
            authorized : v0,
        };
        let v4 = GateCreatedEvent{
            gate_id    : 0x2::object::id<SeqGate>(&v3),
            account_id : arg1,
            market_id  : arg2,
        };
        0x2::event::emit<GateCreatedEvent>(v4);
        0x2::transfer::share_object<SeqGate>(v3);
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = AdminCap{id: 0x2::object::new(arg0)};
        0x2::transfer::public_transfer<AdminCap>(v0, 0x2::tx_context::sender(arg0));
    }

    public fun is_authorized(arg0: &SeqGate, arg1: address) : bool {
        0x2::vec_set::contains<address>(&arg0.authorized, &arg1)
    }

    public fun is_paused(arg0: &SeqGate) : bool {
        arg0.paused
    }

    public fun last_seq(arg0: &SeqGate) : u64 {
        arg0.last_seq
    }

    public fun market_id(arg0: &SeqGate) : 0x2::object::ID {
        arg0.market_id
    }

    public fun remove_signer(arg0: &AdminCap, arg1: &mut SeqGate, arg2: address) {
        if (0x2::vec_set::contains<address>(&arg1.authorized, &arg2)) {
            0x2::vec_set::remove<address>(&mut arg1.authorized, &arg2);
        };
    }

    public fun reset_seq(arg0: &AdminCap, arg1: &mut SeqGate, arg2: u64) {
        arg1.last_seq = arg2;
    }

    public fun set_paused(arg0: &AdminCap, arg1: &mut SeqGate, arg2: bool) {
        arg1.paused = arg2;
        let v0 = GatePausedEvent{
            gate_id : 0x2::object::id<SeqGate>(arg1),
            paused  : arg2,
        };
        0x2::event::emit<GatePausedEvent>(v0);
    }

    // decompiled from Move bytecode v7
}

