module 0x7f25fcf3e7bcb1fb3fcf535f52bb96f978e8caea5e9a741079c673c755b2c27e::session {
    struct Registry has key {
        id: 0x2::object::UID,
        by_owner: 0x2::table::Table<address, vector<0x2::object::ID>>,
    }

    struct Session<phantom T0> has key {
        id: 0x2::object::UID,
        owner: address,
        agent: address,
        coin: 0x1::type_name::TypeName,
        max_spend: u64,
        expires_ms: u64,
        paused: bool,
        allowance_name: 0x1::string::String,
        spends: u64,
        total_spent: u64,
    }

    struct NameKey has copy, drop, store {
        owner: address,
        name: 0x1::string::String,
    }

    struct FloorKey has copy, drop, store {
        dummy_field: bool,
    }

    struct Opened has copy, drop {
        session: 0x2::object::ID,
        owner: address,
        agent: address,
        app: 0x1::type_name::TypeName,
        coin: 0x1::type_name::TypeName,
        max_spend: u64,
        expires_ms: u64,
    }

    struct Spent has copy, drop {
        session: 0x2::object::ID,
        owner: address,
        agent: address,
        app: 0x1::type_name::TypeName,
        amount: u64,
    }

    struct Changed has copy, drop {
        session: 0x2::object::ID,
        paused: bool,
        max_spend: u64,
    }

    public fun agent<T0>(arg0: &Session<T0>) : address {
        arg0.agent
    }

    public fun allowance_name<T0>(arg0: &Session<T0>) : &0x1::string::String {
        &arg0.allowance_name
    }

    public fun coin<T0>(arg0: &Session<T0>) : 0x1::type_name::TypeName {
        arg0.coin
    }

    public fun expires_ms<T0>(arg0: &Session<T0>) : u64 {
        arg0.expires_ms
    }

    public fun floor<T0>(arg0: &Session<T0>) : u64 {
        floor_of(&arg0.id)
    }

    fun floor_of(arg0: &0x2::object::UID) : u64 {
        let v0 = FloorKey{dummy_field: false};
        if (0x2::dynamic_field::exists<FloorKey>(arg0, v0)) {
            let v2 = FloorKey{dummy_field: false};
            *0x2::dynamic_field::borrow<FloorKey, u64>(arg0, v2)
        } else {
            1
        }
    }

    fun gate(arg0: &mut 0x2::object::UID) {
        raise(arg0, 1);
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = Registry{
            id       : 0x2::object::new(arg0),
            by_owner : 0x2::table::new<address, vector<0x2::object::ID>>(arg0),
        };
        0x2::transfer::share_object<Registry>(v0);
    }

    public fun max_spend<T0>(arg0: &Session<T0>) : u64 {
        arg0.max_spend
    }

    public fun migrate<T0>(arg0: &mut Session<T0>) {
        let v0 = &mut arg0.id;
        gate(v0);
    }

    public fun migrate_registry(arg0: &mut Registry) {
        let v0 = &mut arg0.id;
        gate(v0);
    }

    public fun open<T0, T1>(arg0: &mut Registry, arg1: 0x2::allowance::AllowanceProposal<0x2::balance::Balance<T0>>, arg2: u64, arg3: 0x1::internal::Permit<T1>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : Session<T1> {
        let v0 = &mut arg0.id;
        gate(v0);
        let v1 = 0x2::tx_context::sender(arg5);
        let v2 = 0x2::allowance::allowance_proposal_settings<0x2::balance::Balance<T0>>(&arg1);
        assert!(0x2::allowance::funder(v2) == v1, 1);
        let v3 = 0x2::allowance::spender(v2);
        let v4 = if (0x1::option::is_some<address>(&v3)) {
            if (*0x1::option::borrow<address>(&v3) != v1) {
                *0x1::option::borrow<address>(&v3) != @0x0
            } else {
                false
            }
        } else {
            false
        };
        assert!(v4, 8);
        let v5 = 0x2::allowance::expiration_timestamp_ms(v2);
        assert!(0x1::option::is_some<u64>(&v5) && *0x1::option::borrow<u64>(&v5) > 0x2::clock::timestamp_ms(arg4), 6);
        let v6 = 0x2::allowance::rate_limit(v2);
        assert!(0x1::option::is_some<0x2::allowance::RateLimit>(&v6), 7);
        let v7 = *0x1::option::borrow<address>(&v3);
        let v8 = *0x1::option::borrow<u64>(&v5);
        let v9 = *0x2::allowance::name(v2);
        assert!(arg2 > 0, 9);
        let v10 = NameKey{
            owner : v1,
            name  : v9,
        };
        assert!(!0x2::dynamic_field::exists<NameKey>(&arg0.id, v10), 10);
        0x2::dynamic_field::add<NameKey, bool>(&mut arg0.id, v10, true);
        0x2::allowance::issue<0x2::balance::Balance<T0>, T1>(arg1, 0x2::allowance::settings_permit<T1>(arg3), arg5);
        let v11 = Session<T1>{
            id             : 0x2::object::new(arg5),
            owner          : v1,
            agent          : v7,
            coin           : 0x1::type_name::with_defining_ids<T0>(),
            max_spend      : arg2,
            expires_ms     : v8,
            paused         : false,
            allowance_name : v9,
            spends         : 0,
            total_spent    : 0,
        };
        let v12 = &mut v11.id;
        gate(v12);
        let v13 = 0x2::object::id<Session<T1>>(&v11);
        if (0x2::table::contains<address, vector<0x2::object::ID>>(&arg0.by_owner, v1)) {
            0x1::vector::push_back<0x2::object::ID>(0x2::table::borrow_mut<address, vector<0x2::object::ID>>(&mut arg0.by_owner, v1), v13);
        } else {
            let v14 = 0x1::vector::empty<0x2::object::ID>();
            0x1::vector::push_back<0x2::object::ID>(&mut v14, v13);
            0x2::table::add<address, vector<0x2::object::ID>>(&mut arg0.by_owner, v1, v14);
        };
        let v15 = Opened{
            session    : v13,
            owner      : v1,
            agent      : v7,
            app        : 0x1::type_name::with_defining_ids<T1>(),
            coin       : v11.coin,
            max_spend  : arg2,
            expires_ms : v8,
        };
        0x2::event::emit<Opened>(v15);
        v11
    }

    public fun owner<T0>(arg0: &Session<T0>) : address {
        arg0.owner
    }

    public fun pause<T0>(arg0: &mut Session<T0>, arg1: &0x2::tx_context::TxContext) {
        let v0 = &mut arg0.id;
        gate(v0);
        assert!(0x2::tx_context::sender(arg1) == arg0.owner, 1);
        arg0.paused = true;
        let v1 = Changed{
            session   : 0x2::object::id<Session<T0>>(arg0),
            paused    : true,
            max_spend : arg0.max_spend,
        };
        0x2::event::emit<Changed>(v1);
    }

    public fun paused<T0>(arg0: &Session<T0>) : bool {
        arg0.paused
    }

    fun raise(arg0: &mut 0x2::object::UID, arg1: u64) {
        assert!(2 >= floor_of(arg0), 12);
        if (floor_of(arg0) < arg1) {
            let v0 = FloorKey{dummy_field: false};
            if (0x2::dynamic_field::exists<FloorKey>(arg0, v0)) {
                let v1 = FloorKey{dummy_field: false};
                *0x2::dynamic_field::borrow_mut<FloorKey, u64>(arg0, v1) = arg1;
            } else {
                let v2 = FloorKey{dummy_field: false};
                0x2::dynamic_field::add<FloorKey, u64>(arg0, v2, arg1);
            };
        };
    }

    public fun registry_floor(arg0: &Registry) : u64 {
        floor_of(&arg0.id)
    }

    public fun resume<T0>(arg0: &mut Session<T0>, arg1: &0x2::tx_context::TxContext) {
        let v0 = &mut arg0.id;
        gate(v0);
        assert!(0x2::tx_context::sender(arg1) == arg0.owner, 1);
        arg0.paused = false;
        let v1 = Changed{
            session   : 0x2::object::id<Session<T0>>(arg0),
            paused    : false,
            max_spend : arg0.max_spend,
        };
        0x2::event::emit<Changed>(v1);
    }

    public fun sessions_of(arg0: &Registry, arg1: address) : vector<0x2::object::ID> {
        if (0x2::table::contains<address, vector<0x2::object::ID>>(&arg0.by_owner, arg1)) {
            *0x2::table::borrow<address, vector<0x2::object::ID>>(&arg0.by_owner, arg1)
        } else {
            0x1::vector::empty<0x2::object::ID>()
        }
    }

    public fun set_max_spend<T0>(arg0: &mut Session<T0>, arg1: u64, arg2: &0x2::tx_context::TxContext) {
        let v0 = &mut arg0.id;
        gate(v0);
        assert!(0x2::tx_context::sender(arg2) == arg0.owner, 1);
        assert!(arg1 > 0, 9);
        arg0.max_spend = arg1;
        let v1 = Changed{
            session   : 0x2::object::id<Session<T0>>(arg0),
            paused    : arg0.paused,
            max_spend : arg1,
        };
        0x2::event::emit<Changed>(v1);
    }

    public fun share<T0>(arg0: Session<T0>) {
        0x2::transfer::share_object<Session<T0>>(arg0);
    }

    public fun spend<T0, T1>(arg0: &mut Session<T1>, arg1: &mut 0x2::allowance::Allowance<0x2::balance::Balance<T0>>, arg2: 0x2::allowance::AllowanceWithdrawal<0x2::balance::Balance<T0>>, arg3: 0x1::internal::Permit<T1>, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        let v0 = &mut arg0.id;
        gate(v0);
        assert!(0x2::tx_context::sender(arg5) == arg0.agent, 2);
        assert!(!arg0.paused, 3);
        assert!(0x1::type_name::with_defining_ids<T0>() == arg0.coin, 11);
        let v1 = 0x2::allowance::allowance_settings<0x2::balance::Balance<T0>>(arg1);
        assert!(0x2::allowance::funder(v1) == arg0.owner, 5);
        let v2 = 0x2::allowance::spender(v1);
        assert!(0x1::option::contains<address>(&v2, &arg0.agent), 5);
        assert!(0x2::allowance::name(v1) == &arg0.allowance_name, 5);
        let v3 = 0x2::allowance::app_balance_spend<T0, T1>(arg1, 0x2::allowance::spend_permit<T1>(arg3), arg2, arg4, arg5);
        let v4 = 0x2::balance::value<T0>(&v3);
        assert!(v4 > 0, 9);
        assert!(v4 <= arg0.max_spend, 4);
        arg0.spends = arg0.spends + 1;
        arg0.total_spent = arg0.total_spent + v4;
        let v5 = Spent{
            session : 0x2::object::id<Session<T1>>(arg0),
            owner   : arg0.owner,
            agent   : arg0.agent,
            app     : 0x1::type_name::with_defining_ids<T1>(),
            amount  : v4,
        };
        0x2::event::emit<Spent>(v5);
        v3
    }

    public fun spends<T0>(arg0: &Session<T0>) : u64 {
        arg0.spends
    }

    public fun total_spent<T0>(arg0: &Session<T0>) : u64 {
        arg0.total_spent
    }

    public fun uid<T0>(arg0: &Session<T0>) : &0x2::object::UID {
        &arg0.id
    }

    public fun uid_mut<T0>(arg0: &mut Session<T0>, arg1: 0x1::internal::Permit<T0>) : &mut 0x2::object::UID {
        let v0 = &mut arg0.id;
        gate(v0);
        &mut arg0.id
    }

    public fun version() : u64 {
        2
    }

    // decompiled from Move bytecode v7
}

