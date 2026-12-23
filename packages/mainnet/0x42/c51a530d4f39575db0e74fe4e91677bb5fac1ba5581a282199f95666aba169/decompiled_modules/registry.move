module 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::registry {
    struct AdapterEntry has copy, drop, store {
        venue: u8,
        generation: u64,
        revoked: bool,
    }

    struct PoolEntry has copy, drop, store {
        adapter: 0x1::ascii::String,
        pool_type: 0x1::ascii::String,
        coin_a: 0x1::ascii::String,
        coin_b: 0x1::ascii::String,
        public_access: bool,
    }

    struct Registry has store {
        adapters: 0x2::table::Table<0x1::ascii::String, AdapterEntry>,
        generations: 0x2::table::Table<u8, u64>,
        pools: 0x2::table::Table<0x2::object::ID, PoolEntry>,
        paused_venues: 0x2::table::Table<u8, bool>,
        paused_pools: 0x2::table::Table<0x2::object::ID, bool>,
        allowlist: 0x2::table::Table<address, bool>,
    }

    public(friend) fun new(arg0: &mut 0x2::tx_context::TxContext) : Registry {
        Registry{
            adapters      : 0x2::table::new<0x1::ascii::String, AdapterEntry>(arg0),
            generations   : 0x2::table::new<u8, u64>(arg0),
            pools         : 0x2::table::new<0x2::object::ID, PoolEntry>(arg0),
            paused_venues : 0x2::table::new<u8, bool>(arg0),
            paused_pools  : 0x2::table::new<0x2::object::ID, bool>(arg0),
            allowlist     : 0x2::table::new<address, bool>(arg0),
        }
    }

    public(friend) fun allow_sender(arg0: &mut Registry, arg1: address) {
        assert!(!0x2::table::contains<address, bool>(&arg0.allowlist, arg1), 13838999430807748642);
        0x2::table::add<address, bool>(&mut arg0.allowlist, arg1, true);
    }

    public(friend) fun assert_adapter(arg0: &Registry, arg1: 0x1::ascii::String) : AdapterEntry {
        assert!(0x2::table::contains<0x1::ascii::String, AdapterEntry>(&arg0.adapters, arg1), 13835621563581923338);
        let v0 = *0x2::table::borrow<0x1::ascii::String, AdapterEntry>(&arg0.adapters, arg1);
        assert!(!v0.revoked && *0x2::table::borrow<u8, u64>(&arg0.generations, v0.venue) == v0.generation, 13835903047148699660);
        assert!(!0x2::table::contains<u8, bool>(&arg0.paused_venues, v0.venue), 13836184526420508686);
        v0
    }

    public(friend) fun assert_hop(arg0: &Registry, arg1: 0x1::ascii::String, arg2: 0x2::object::ID, arg3: bool, arg4: 0x1::ascii::String, arg5: 0x1::ascii::String, arg6: address) : (u8, u64) {
        let v0 = assert_adapter(arg0, arg1);
        assert!(0x2::table::contains<0x2::object::ID, PoolEntry>(&arg0.pools, arg2), 13836747828561510418);
        let v1 = 0x2::table::borrow<0x2::object::ID, PoolEntry>(&arg0.pools, arg2);
        assert!(v1.adapter == arg1, 13837029312128286740);
        assert!(!0x2::table::contains<0x2::object::ID, bool>(&arg0.paused_pools, arg2), 13837310791400095766);
        assert!(v1.public_access || 0x2::table::contains<address, bool>(&arg0.allowlist, arg6), 13837592270671904792);
        if (arg3) {
            assert!(v1.coin_a == arg4 && v1.coin_b == arg5, 13837873754238681114);
        } else {
            assert!(v1.coin_b == arg4 && v1.coin_a == arg5, 13837873762828615706);
        };
        (v0.venue, v0.generation)
    }

    public(friend) fun assert_pool_type<T0: key>(arg0: &Registry, arg1: 0x2::object::ID) {
        assert!(0x2::table::borrow<0x2::object::ID, PoolEntry>(&arg0.pools, arg1).pool_type == type_string<T0>(), 13838155267870228508);
    }

    fun assert_venue(arg0: u8) {
        assert!(arg0 >= 1 && arg0 <= 32, 13835059060304838662);
    }

    public(friend) fun disallow_sender(arg0: &mut Registry, arg1: address) {
        assert!(0x2::table::contains<address, bool>(&arg0.allowlist, arg1), 13839280927259426852);
        0x2::table::remove<address, bool>(&mut arg0.allowlist, arg1);
    }

    public(friend) fun is_allowed(arg0: &Registry, arg1: address) : bool {
        0x2::table::contains<address, bool>(&arg0.allowlist, arg1)
    }

    public(friend) fun is_pool_paused(arg0: &Registry, arg1: 0x2::object::ID) : bool {
        0x2::table::contains<0x2::object::ID, bool>(&arg0.paused_pools, arg1)
    }

    public(friend) fun is_venue_paused(arg0: &Registry, arg1: u8) : bool {
        0x2::table::contains<u8, bool>(&arg0.paused_venues, arg1)
    }

    public(friend) fun pause_pool(arg0: &mut Registry, arg1: 0x2::object::ID) {
        assert!(!0x2::table::contains<0x2::object::ID, bool>(&arg0.paused_pools, arg1), 13838436583933280286);
        0x2::table::add<0x2::object::ID, bool>(&mut arg0.paused_pools, arg1, true);
    }

    public(friend) fun pause_venue(arg0: &mut Registry, arg1: u8) {
        assert_venue(arg1);
        assert!(!0x2::table::contains<u8, bool>(&arg0.paused_venues, arg1), 13838436536688640030);
        0x2::table::add<u8, bool>(&mut arg0.paused_venues, arg1, true);
    }

    public(friend) fun register_adapter<T0>(arg0: &mut Registry, arg1: u8) : u64 {
        assert_venue(arg1);
        let v0 = type_string<T0>();
        assert!(!0x2::table::contains<0x1::ascii::String, AdapterEntry>(&arg0.adapters, v0), 13835339989820833800);
        let v1 = if (0x2::table::contains<u8, u64>(&arg0.generations, arg1)) {
            let v2 = 0x2::table::borrow_mut<u8, u64>(&mut arg0.generations, arg1);
            *v2 = *v2 + 1;
            *v2
        } else {
            0x2::table::add<u8, u64>(&mut arg0.generations, arg1, 1);
            1
        };
        let v3 = AdapterEntry{
            venue      : arg1,
            generation : v1,
            revoked    : false,
        };
        0x2::table::add<0x1::ascii::String, AdapterEntry>(&mut arg0.adapters, v0, v3);
        v1
    }

    public(friend) fun register_pool<T0, T1: key, T2, T3>(arg0: &mut Registry, arg1: &T1, arg2: bool) : 0x2::object::ID {
        let v0 = type_string<T0>();
        assert_adapter(arg0, v0);
        let v1 = 0x2::object::id<T1>(arg1);
        assert!(!0x2::table::contains<0x2::object::ID, PoolEntry>(&arg0.pools, v1), 13836466052936957968);
        let v2 = type_string<T2>();
        let v3 = type_string<T3>();
        assert!(v2 != v3, 13839562290567118886);
        let v4 = PoolEntry{
            adapter       : v0,
            pool_type     : type_string<T1>(),
            coin_a        : v2,
            coin_b        : v3,
            public_access : arg2,
        };
        0x2::table::add<0x2::object::ID, PoolEntry>(&mut arg0.pools, v1, v4);
        v1
    }

    public(friend) fun resume_pool(arg0: &mut Registry, arg1: 0x2::object::ID) {
        assert!(0x2::table::contains<0x2::object::ID, bool>(&arg0.paused_pools, arg1), 13838718080384958496);
        0x2::table::remove<0x2::object::ID, bool>(&mut arg0.paused_pools, arg1);
    }

    public(friend) fun resume_venue(arg0: &mut Registry, arg1: u8) {
        assert!(0x2::table::contains<u8, bool>(&arg0.paused_venues, arg1), 13838718033140318240);
        0x2::table::remove<u8, bool>(&mut arg0.paused_venues, arg1);
    }

    public(friend) fun revoke_adapter<T0>(arg0: &mut Registry) {
        let v0 = type_string<T0>();
        assert!(0x2::table::contains<0x1::ascii::String, AdapterEntry>(&arg0.adapters, v0), 13835621529222184970);
        let v1 = 0x2::table::borrow_mut<0x1::ascii::String, AdapterEntry>(&mut arg0.adapters, v0);
        assert!(!v1.revoked, 13835903012788961292);
        v1.revoked = true;
    }

    public(friend) fun set_pool_public(arg0: &mut Registry, arg1: 0x2::object::ID, arg2: bool) : bool {
        assert!(0x2::table::contains<0x2::object::ID, PoolEntry>(&arg0.pools, arg1), 13836747588043341842);
        let v0 = 0x2::table::borrow_mut<0x2::object::ID, PoolEntry>(&mut arg0.pools, arg1);
        v0.public_access = arg2;
        v0.public_access
    }

    public fun type_string<T0>() : 0x1::ascii::String {
        0x1::type_name::into_string(0x1::type_name::with_defining_ids<T0>())
    }

    public(friend) fun unregister_pool(arg0: &mut Registry, arg1: 0x2::object::ID) {
        assert!(0x2::table::contains<0x2::object::ID, PoolEntry>(&arg0.pools, arg1), 13836747566568505362);
        0x2::table::remove<0x2::object::ID, PoolEntry>(&mut arg0.pools, arg1);
    }

    public fun venue_cetus_clmm() : u8 {
        2
    }

    public fun venue_deepbook_v3() : u8 {
        3
    }

    public fun venue_scallop_amm() : u8 {
        1
    }

    public fun venue_turbos_clmm() : u8 {
        4
    }

    // decompiled from Move bytecode v7
}

