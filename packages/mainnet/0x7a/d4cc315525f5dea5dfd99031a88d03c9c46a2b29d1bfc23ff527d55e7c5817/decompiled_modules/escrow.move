module 0x7ad4cc315525f5dea5dfd99031a88d03c9c46a2b29d1bfc23ff527d55e7c5817::escrow {
    struct OperatorCap has key {
        id: 0x2::object::UID,
    }

    struct Registry has key {
        id: 0x2::object::UID,
        operator: 0x2::object::ID,
        orders: 0x2::table::Table<vector<u8>, 0x2::object::ID>,
    }

    struct Escrow<phantom T0> has key {
        id: 0x2::object::UID,
        operator: 0x2::object::ID,
        terms_hash: vector<u8>,
        treasury: address,
        beneficiary: address,
        max_publisher_units: u64,
        release_after_ms: u64,
        deposit_units: u64,
        publisher_units: u64,
        state: u8,
        funds: 0x2::balance::Balance<T0>,
    }

    struct StateChanged<phantom T0> has copy, drop {
        escrow_id: 0x2::object::ID,
        terms_hash: vector<u8>,
        state: u8,
        treasury: address,
        beneficiary: address,
        deposit_units: u64,
        publisher_units: u64,
    }

    public fun dispute<T0>(arg0: &OperatorCap, arg1: &mut Escrow<T0>) {
        assert!(0x2::object::id<OperatorCap>(arg0) == arg1.operator, 2);
        assert!(arg1.state == 0, 3);
        arg1.state = 1;
        emit_state<T0>(arg1);
    }

    fun emit_state<T0>(arg0: &Escrow<T0>) {
        let v0 = StateChanged<T0>{
            escrow_id       : 0x2::object::id<Escrow<T0>>(arg0),
            terms_hash      : arg0.terms_hash,
            state           : arg0.state,
            treasury        : arg0.treasury,
            beneficiary     : arg0.beneficiary,
            deposit_units   : arg0.deposit_units,
            publisher_units : arg0.publisher_units,
        };
        0x2::event::emit<StateChanged<T0>>(v0);
    }

    public fun fund<T0>(arg0: &OperatorCap, arg1: &mut Registry, arg2: vector<u8>, arg3: address, arg4: u64, arg5: u64, arg6: 0x2::coin::Coin<T0>, arg7: &mut 0x2::tx_context::TxContext) {
        assert!(arg1.operator == 0x2::object::id<OperatorCap>(arg0), 2);
        let v0 = 0x2::coin::value<T0>(&arg6);
        let v1 = if (0x1::vector::length<u8>(&arg2) == 32) {
            if (arg3 != @0x0) {
                arg3 != 0x2::tx_context::sender(arg7)
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 0);
        assert!(arg4 > 0 && arg4 <= v0, 0);
        assert!(!0x2::table::contains<vector<u8>, 0x2::object::ID>(&arg1.orders, arg2), 1);
        let v2 = Escrow<T0>{
            id                  : 0x2::object::new(arg7),
            operator            : 0x2::object::id<OperatorCap>(arg0),
            terms_hash          : arg2,
            treasury            : 0x2::tx_context::sender(arg7),
            beneficiary         : arg3,
            max_publisher_units : arg4,
            release_after_ms    : arg5,
            deposit_units       : v0,
            publisher_units     : 0,
            state               : 0,
            funds               : 0x2::coin::into_balance<T0>(arg6),
        };
        0x2::table::add<vector<u8>, 0x2::object::ID>(&mut arg1.orders, arg2, 0x2::object::id<Escrow<T0>>(&v2));
        emit_state<T0>(&v2);
        0x2::transfer::share_object<Escrow<T0>>(v2);
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = OperatorCap{id: 0x2::object::new(arg0)};
        let v1 = Registry{
            id       : 0x2::object::new(arg0),
            operator : 0x2::object::id<OperatorCap>(&v0),
            orders   : 0x2::table::new<vector<u8>, 0x2::object::ID>(arg0),
        };
        0x2::transfer::share_object<Registry>(v1);
        0x2::transfer::transfer<OperatorCap>(v0, 0x2::tx_context::sender(arg0));
    }

    public fun recorded(arg0: &Registry, arg1: vector<u8>) : 0x2::object::ID {
        *0x2::table::borrow<vector<u8>, 0x2::object::ID>(&arg0.orders, arg1)
    }

    public fun refund<T0>(arg0: &OperatorCap, arg1: &mut Escrow<T0>, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::object::id<OperatorCap>(arg0) == arg1.operator, 2);
        assert!(arg1.state == 0 || arg1.state == 1, 3);
        arg1.state = 3;
        return_remainder<T0>(arg1, arg2);
        emit_state<T0>(arg1);
    }

    public fun release<T0>(arg0: &OperatorCap, arg1: &mut Escrow<T0>, arg2: u64, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::object::id<OperatorCap>(arg0) == arg1.operator, 2);
        assert!(arg1.state == 0, 3);
        assert!(0x2::clock::timestamp_ms(arg3) >= arg1.release_after_ms, 4);
        assert!(arg2 <= arg1.max_publisher_units, 0);
        arg1.state = 2;
        arg1.publisher_units = arg2;
        if (arg2 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::take<T0>(&mut arg1.funds, arg2, arg4), arg1.beneficiary);
        };
        return_remainder<T0>(arg1, arg4);
        emit_state<T0>(arg1);
    }

    public fun remaining<T0>(arg0: &Escrow<T0>) : u64 {
        0x2::balance::value<T0>(&arg0.funds)
    }

    public fun resolve_dispute<T0>(arg0: &OperatorCap, arg1: &mut Escrow<T0>) {
        assert!(0x2::object::id<OperatorCap>(arg0) == arg1.operator, 2);
        assert!(arg1.state == 1, 3);
        arg1.state = 0;
        emit_state<T0>(arg1);
    }

    fun return_remainder<T0>(arg0: &mut Escrow<T0>, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::balance::value<T0>(&arg0.funds);
        if (v0 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::take<T0>(&mut arg0.funds, v0, arg1), arg0.treasury);
        };
    }

    public fun state<T0>(arg0: &Escrow<T0>) : u8 {
        arg0.state
    }

    public fun transfer_operator(arg0: OperatorCap, arg1: address) {
        assert!(arg1 != @0x0, 2);
        0x2::transfer::transfer<OperatorCap>(arg0, arg1);
    }

    // decompiled from Move bytecode v7
}

