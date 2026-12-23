module 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked {
    struct LockedShareCap<phantom T0> has key {
        id: 0x2::object::UID,
        vault_id: 0x2::object::ID,
    }

    struct Terms has copy, drop, store {
        sub_open_ms: u64,
        sub_close_ms: u64,
        maturity_ms: u64,
        unwind_deadline_ms: u64,
        min_raise: u64,
        perf_fee_bps: u64,
        mgmt_fee_bps: u64,
    }

    struct Position has store {
        number: u64,
        holder: address,
        pending_holder: 0x1::option::Option<address>,
        allocation: u64,
        shares: u64,
    }

    struct PaidKey has copy, drop, store {
        position: u64,
        asset: 0x1::type_name::TypeName,
    }

    struct Payout<phantom T0> has store {
        distributed: u64,
        balance: 0x2::balance::Balance<T0>,
    }

    struct LockedMode has store {
        terms: Terms,
        phase: u8,
        raised: u64,
        mgmt_fee_due: u64,
        cash_out: u64,
        positions: 0x2::table::Table<0x2::object::ID, Position>,
        payouts: 0x2::bag::Bag,
        paid: 0x2::table::Table<PaidKey, u64>,
    }

    public(friend) fun new(arg0: Terms, arg1: &mut 0x2::tx_context::TxContext) : LockedMode {
        LockedMode{
            terms        : arg0,
            phase        : 0,
            raised       : 0,
            mgmt_fee_due : 0,
            cash_out     : 0,
            positions    : 0x2::table::new<0x2::object::ID, Position>(arg1),
            payouts      : 0x2::bag::new(arg1),
            paid         : 0x2::table::new<PaidKey, u64>(arg1),
        }
    }

    public(friend) fun accept_holder<T0>(arg0: &mut LockedMode, arg1: 0x2::object::ID, arg2: 0x2::object::ID, arg3: &mut 0x2::tx_context::TxContext) : (0x2::object::ID, address) {
        assert!(0x2::table::contains<0x2::object::ID, Position>(&arg0.positions, arg2), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::locked_position());
        let v0 = 0x2::table::remove<0x2::object::ID, Position>(&mut arg0.positions, arg2);
        let v1 = 0x2::tx_context::sender(arg3);
        assert!(v0.pending_holder == 0x1::option::some<address>(v1), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::locked_not_proposed());
        v0.holder = v1;
        v0.pending_holder = 0x1::option::none<address>();
        (mint_position<T0>(arg0, arg1, v0, arg3), v0.holder)
    }

    public fun admin_may_distribute(arg0: &LockedMode) : bool {
        if (arg0.phase == 2) {
            true
        } else if (arg0.phase == 3) {
            true
        } else {
            arg0.phase == 4
        }
    }

    public(friend) fun advance(arg0: &mut LockedMode, arg1: u64) : (u8, u8) {
        if (arg0.phase == 0 && arg1 >= arg0.terms.sub_close_ms) {
            if (arg0.raised >= arg0.terms.min_raise) {
                arg0.phase = 1;
                arg0.mgmt_fee_due = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::bps(arg0.raised, arg0.terms.mgmt_fee_bps);
            } else {
                arg0.phase = 4;
            };
        };
        if (arg0.phase == 1 && arg1 >= arg0.terms.maturity_ms) {
            arg0.phase = 2;
        };
        if (arg0.phase == 2 && arg1 >= arg0.terms.unwind_deadline_ms) {
            arg0.phase = 3;
        };
        (arg0.phase, arg0.phase)
    }

    public(friend) fun assert_phase(arg0: &LockedMode, arg1: u8) {
        assert!(arg0.phase == arg1, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::locked_phase());
    }

    public(friend) fun cancel(arg0: &mut LockedMode) {
        assert_phase(arg0, 0);
        arg0.phase = 4;
    }

    public fun cap_vault_id<T0>(arg0: &LockedShareCap<T0>) : 0x2::object::ID {
        arg0.vault_id
    }

    public fun cash_out(arg0: &LockedMode) : u64 {
        arg0.cash_out
    }

    public(friend) fun charge_fees(arg0: &mut LockedMode, arg1: u64) : (u64, u64) {
        if (arg0.phase == 4) {
            return (0, 0)
        };
        let v0 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::min(arg0.mgmt_fee_due, arg1);
        arg0.mgmt_fee_due = arg0.mgmt_fee_due - v0;
        let v1 = arg1 - v0;
        arg0.cash_out = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::add(arg0.cash_out, v1);
        (v0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::fees::realized_gain_fee(arg0.raised, arg0.cash_out, v1, arg0.terms.perf_fee_bps))
    }

    public(friend) fun distribute<T0>(arg0: &mut LockedMode, arg1: 0x2::balance::Balance<T0>) : u64 {
        assert!(arg0.raised > 0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::no_shares_outstanding());
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        if (!0x2::bag::contains<0x1::type_name::TypeName>(&arg0.payouts, v0)) {
            let v1 = Payout<T0>{
                distributed : 0,
                balance     : 0x2::balance::zero<T0>(),
            };
            0x2::bag::add<0x1::type_name::TypeName, Payout<T0>>(&mut arg0.payouts, v0, v1);
        };
        let v2 = 0x2::bag::borrow_mut<0x1::type_name::TypeName, Payout<T0>>(&mut arg0.payouts, v0);
        v2.distributed = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::add(v2.distributed, 0x2::balance::value<T0>(&arg1));
        0x2::balance::join<T0>(&mut v2.balance, arg1);
        v2.distributed
    }

    public fun has_position(arg0: &LockedMode, arg1: 0x2::object::ID) : bool {
        0x2::table::contains<0x2::object::ID, Position>(&arg0.positions, arg1)
    }

    public fun holders_may_distribute(arg0: &LockedMode, arg1: bool, arg2: u64) : bool {
        arg0.phase == 4 || arg0.phase == 3 && (arg1 || arg2 >= arg0.terms.unwind_deadline_ms + 604800000)
    }

    public(friend) fun invite<T0>(arg0: &mut LockedMode, arg1: 0x2::object::ID, arg2: address, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        assert_phase(arg0, 0);
        assert!(arg2 != @0x0 && arg3 > 0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::locked_allocation());
        let v0 = Position{
            number         : 0x2::table::length<0x2::object::ID, Position>(&arg0.positions),
            holder         : arg2,
            pending_holder : 0x1::option::none<address>(),
            allocation     : arg3,
            shares         : 0,
        };
        mint_position<T0>(arg0, arg1, v0, arg4)
    }

    public fun maturity_ms(arg0: &Terms) : u64 {
        arg0.maturity_ms
    }

    public fun max_lock_ms() : u64 {
        63072000000
    }

    public fun max_mgmt_fee_bps() : u64 {
        1000
    }

    public fun max_perf_fee_bps() : u64 {
        5000
    }

    public fun max_subscription_ms() : u64 {
        7776000000
    }

    public fun max_unwind_ms() : u64 {
        7776000000
    }

    public fun mgmt_fee_bps(arg0: &Terms) : u64 {
        arg0.mgmt_fee_bps
    }

    public fun mgmt_fee_due(arg0: &LockedMode) : u64 {
        arg0.mgmt_fee_due
    }

    public fun min_raise(arg0: &Terms) : u64 {
        arg0.min_raise
    }

    public fun min_unwind_ms() : u64 {
        3600000
    }

    fun mint_position<T0>(arg0: &mut LockedMode, arg1: 0x2::object::ID, arg2: Position, arg3: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        let v0 = LockedShareCap<T0>{
            id       : 0x2::object::new(arg3),
            vault_id : arg1,
        };
        let v1 = 0x2::object::id<LockedShareCap<T0>>(&v0);
        0x2::table::add<0x2::object::ID, Position>(&mut arg0.positions, v1, arg2);
        0x2::transfer::transfer<LockedShareCap<T0>>(v0, arg2.holder);
        v1
    }

    public(friend) fun new_terms(arg0: u64, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64) : Terms {
        let v0 = if (arg0 < arg1) {
            if (arg7 < arg1) {
                if (arg1 < arg2) {
                    arg2 < arg3
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::locked_terms());
        assert!(arg1 - arg7 <= 7776000000, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::locked_terms());
        assert!(arg2 - arg1 <= 63072000000, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::locked_terms());
        let v1 = arg3 - arg2;
        assert!(v1 >= 3600000 && v1 <= 7776000000, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::locked_terms());
        assert!(arg4 > 0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::locked_terms());
        assert!(arg5 <= 5000 && arg6 <= 1000, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::locked_terms());
        Terms{
            sub_open_ms        : arg0,
            sub_close_ms       : arg1,
            maturity_ms        : arg2,
            unwind_deadline_ms : arg3,
            min_raise          : arg4,
            perf_fee_bps       : arg5,
            mgmt_fee_bps       : arg6,
        }
    }

    public fun owed<T0>(arg0: &LockedMode, arg1: 0x2::object::ID) : u64 {
        let v0 = position(arg0, arg1);
        let v1 = 0x1::type_name::with_defining_ids<T0>();
        if (v0.shares == 0 || !0x2::bag::contains<0x1::type_name::TypeName>(&arg0.payouts, v1)) {
            return 0
        };
        let v2 = PaidKey{
            position : v0.number,
            asset    : v1,
        };
        let v3 = if (0x2::table::contains<PaidKey, u64>(&arg0.paid, v2)) {
            *0x2::table::borrow<PaidKey, u64>(&arg0.paid, v2)
        } else {
            0
        };
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::mul_div(v0.shares, 0x2::bag::borrow<0x1::type_name::TypeName, Payout<T0>>(&arg0.payouts, v1).distributed, arg0.raised) - v3
    }

    public fun payout_state<T0>(arg0: &LockedMode) : (u64, u64) {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        if (!0x2::bag::contains<0x1::type_name::TypeName>(&arg0.payouts, v0)) {
            return (0, 0)
        };
        let v1 = 0x2::bag::borrow<0x1::type_name::TypeName, Payout<T0>>(&arg0.payouts, v0);
        (v1.distributed, 0x2::balance::value<T0>(&v1.balance))
    }

    public fun perf_fee_bps(arg0: &Terms) : u64 {
        arg0.perf_fee_bps
    }

    public fun phase(arg0: &LockedMode) : u8 {
        arg0.phase
    }

    public fun phase_cancelled() : u8 {
        4
    }

    public fun phase_closed() : u8 {
        3
    }

    public fun phase_locked() : u8 {
        1
    }

    public fun phase_subscription() : u8 {
        0
    }

    public fun phase_unwinding() : u8 {
        2
    }

    fun position(arg0: &LockedMode, arg1: 0x2::object::ID) : &Position {
        assert!(0x2::table::contains<0x2::object::ID, Position>(&arg0.positions, arg1), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::locked_position());
        0x2::table::borrow<0x2::object::ID, Position>(&arg0.positions, arg1)
    }

    public fun position_allocation(arg0: &LockedMode, arg1: 0x2::object::ID) : u64 {
        position(arg0, arg1).allocation
    }

    public fun position_count(arg0: &LockedMode) : u64 {
        0x2::table::length<0x2::object::ID, Position>(&arg0.positions)
    }

    public fun position_holder(arg0: &LockedMode, arg1: 0x2::object::ID) : address {
        position(arg0, arg1).holder
    }

    fun position_mut(arg0: &mut LockedMode, arg1: 0x2::object::ID) : &mut Position {
        assert!(0x2::table::contains<0x2::object::ID, Position>(&arg0.positions, arg1), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::locked_position());
        0x2::table::borrow_mut<0x2::object::ID, Position>(&mut arg0.positions, arg1)
    }

    public fun position_pending_holder(arg0: &LockedMode, arg1: 0x2::object::ID) : 0x1::option::Option<address> {
        position(arg0, arg1).pending_holder
    }

    public fun position_shares(arg0: &LockedMode, arg1: 0x2::object::ID) : u64 {
        position(arg0, arg1).shares
    }

    public(friend) fun propose_holder<T0>(arg0: &mut LockedMode, arg1: &LockedShareCap<T0>, arg2: address) : (address, 0x1::option::Option<address>) {
        let v0 = position_mut(arg0, 0x2::object::id<LockedShareCap<T0>>(arg1));
        let v1 = if (arg2 == v0.holder) {
            0x1::option::none<address>()
        } else {
            0x1::option::some<address>(arg2)
        };
        v0.pending_holder = v1;
        (v0.holder, v0.pending_holder)
    }

    public fun raised(arg0: &LockedMode) : u64 {
        arg0.raised
    }

    public fun recovery_ms() : u64 {
        604800000
    }

    public fun repaying_open(arg0: &LockedMode) : bool {
        trading_open(arg0) || arg0.phase == 3
    }

    public(friend) fun set_allocation(arg0: &mut LockedMode, arg1: 0x2::object::ID, arg2: u64) : u64 {
        assert_phase(arg0, 0);
        let v0 = position_mut(arg0, arg1);
        assert!(arg2 >= v0.shares, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::locked_allocation());
        v0.allocation = arg2;
        v0.allocation
    }

    public(friend) fun settle<T0>(arg0: &mut LockedMode, arg1: 0x2::object::ID) : (0x2::balance::Balance<T0>, address) {
        let v0 = owed<T0>(arg0, arg1);
        let v1 = 0x2::table::borrow<0x2::object::ID, Position>(&arg0.positions, arg1);
        if (v0 == 0) {
            return (0x2::balance::zero<T0>(), v1.holder)
        };
        let v2 = 0x1::type_name::with_defining_ids<T0>();
        let v3 = PaidKey{
            position : v1.number,
            asset    : v2,
        };
        if (0x2::table::contains<PaidKey, u64>(&arg0.paid, v3)) {
            let v4 = 0x2::table::borrow_mut<PaidKey, u64>(&mut arg0.paid, v3);
            *v4 = *v4 + v0;
        } else {
            0x2::table::add<PaidKey, u64>(&mut arg0.paid, v3, v0);
        };
        (0x2::balance::split<T0>(&mut 0x2::bag::borrow_mut<0x1::type_name::TypeName, Payout<T0>>(&mut arg0.payouts, v2).balance, v0), v1.holder)
    }

    public fun sub_close_ms(arg0: &Terms) : u64 {
        arg0.sub_close_ms
    }

    public fun sub_open_ms(arg0: &Terms) : u64 {
        arg0.sub_open_ms
    }

    public(friend) fun subscribe<T0>(arg0: &mut LockedMode, arg1: &LockedShareCap<T0>, arg2: u64, arg3: u64) : u64 {
        assert_phase(arg0, 0);
        assert!(arg3 >= arg0.terms.sub_open_ms, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::locked_phase());
        assert!(arg2 > 0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::zero_value());
        let v0 = position_mut(arg0, 0x2::object::id<LockedShareCap<T0>>(arg1));
        let v1 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::add(v0.shares, arg2);
        assert!(v1 <= v0.allocation, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::locked_allocation());
        v0.shares = v1;
        arg0.raised = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::add(arg0.raised, arg2);
        v1
    }

    public fun terms(arg0: &LockedMode) : Terms {
        arg0.terms
    }

    public fun trading_open(arg0: &LockedMode) : bool {
        arg0.phase == 1 || arg0.phase == 2
    }

    public(friend) fun unlock_early(arg0: &mut LockedMode, arg1: u64, arg2: u64) : (u64, u64) {
        assert_phase(arg0, 1);
        let v0 = 0x1::u64::max(arg1, arg2);
        assert!(v0 < arg0.terms.maturity_ms, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::locked_terms());
        arg0.terms.maturity_ms = v0;
        arg0.terms.unwind_deadline_ms = v0 + arg0.terms.unwind_deadline_ms - arg0.terms.maturity_ms;
        (v0, arg0.terms.unwind_deadline_ms)
    }

    public fun unwind_deadline_ms(arg0: &Terms) : u64 {
        arg0.unwind_deadline_ms
    }

    // decompiled from Move bytecode v7
}

