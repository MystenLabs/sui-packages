module 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol {
    struct AdminCap has store, key {
        id: 0x2::object::UID,
    }

    struct Protocol has key {
        id: 0x2::object::UID,
        generation: u64,
        paused: bool,
        fee_recipient: address,
        fee_bps: u64,
        venues: 0x2::vec_set::VecSet<0x1::type_name::TypeName>,
        routes: 0x2::vec_map::VecMap<0x1::type_name::TypeName, Route>,
    }

    struct Route has copy, drop, store {
        router: 0x1::type_name::TypeName,
        pool: 0x2::object::ID,
    }

    struct FeesChanged has copy, drop {
        recipient: address,
        bps: u64,
    }

    struct PauseChanged has copy, drop {
        paused: bool,
    }

    struct VenueChanged has copy, drop {
        venue: 0x1::type_name::TypeName,
        approved: bool,
    }

    struct RouteChanged has copy, drop {
        quote: 0x1::type_name::TypeName,
        route: 0x1::option::Option<Route>,
    }

    public fun approve_route<T0, T1: drop>(arg0: &mut Protocol, arg1: &AdminCap, arg2: 0x2::object::ID) {
        assert_current(arg0);
        let v0 = 0x1::type_name::with_original_ids<T0>();
        let v1 = 0x1::type_name::with_original_ids<T1>();
        assert!(v0 != 0x1::type_name::with_original_ids<0x2::sui::SUI>() && !0x1::type_name::is_primitive(&v0), 9);
        assert!(!0x1::type_name::is_primitive(&v1) && 0x2::object::id_to_address(&arg2) != @0x0, 9);
        assert!(!0x2::vec_map::contains<0x1::type_name::TypeName, Route>(&arg0.routes, &v0) && 0x2::vec_map::length<0x1::type_name::TypeName, Route>(&arg0.routes) < 32, 9);
        let v2 = Route{
            router : v1,
            pool   : arg2,
        };
        0x2::vec_map::insert<0x1::type_name::TypeName, Route>(&mut arg0.routes, v0, v2);
        let v3 = RouteChanged{
            quote : v0,
            route : 0x1::option::some<Route>(v2),
        };
        0x2::event::emit<RouteChanged>(v3);
    }

    public(friend) fun assert_current(arg0: &Protocol) {
        assert!(arg0.generation == 1, 10);
    }

    public(friend) fun assert_router<T0: drop>(arg0: &Route, arg1: 0x2::object::ID) {
        assert!(arg0.router == 0x1::type_name::with_original_ids<T0>() && arg0.pool == arg1, 9);
    }

    public(friend) fun automatic_route<T0: drop>(arg0: &Protocol, arg1: 0x2::object::ID) : Route {
        assert_current(arg0);
        let v0 = 0x1::type_name::with_original_ids<T0>();
        assert!(0x2::vec_map::contains<0x1::type_name::TypeName, Route>(&arg0.routes, &v0), 9);
        let v1 = *0x2::vec_map::get<0x1::type_name::TypeName, Route>(&arg0.routes, &v0);
        let v2 = if (v1.router == v0) {
            if (v1.pool == 0x2::object::uid_to_inner(&arg0.id)) {
                0x2::object::id_to_address(&arg1) != @0x0
            } else {
                false
            }
        } else {
            false
        };
        assert!(v2, 9);
        Route{
            router : v0,
            pool   : arg1,
        }
    }

    public(friend) fun fees(arg0: &Protocol, arg1: 0x1::type_name::TypeName) : (address, u64) {
        assert_current(arg0);
        assert!(!arg0.paused && 0x2::vec_set::contains<0x1::type_name::TypeName>(&arg0.venues, &arg1), 8);
        (arg0.fee_recipient, arg0.fee_bps)
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = Protocol{
            id            : 0x2::object::new(arg0),
            generation    : 1,
            paused        : true,
            fee_recipient : @0x717c19ba16f55a00b13f0aa5d789533da9adf001392fd9004a5fcbe0e6ca812c,
            fee_bps       : 100,
            venues        : 0x2::vec_set::empty<0x1::type_name::TypeName>(),
            routes        : 0x2::vec_map::empty<0x1::type_name::TypeName, Route>(),
        };
        0x2::transfer::share_object<Protocol>(v0);
        let v1 = AdminCap{id: 0x2::object::new(arg0)};
        0x2::transfer::public_transfer<AdminCap>(v1, 0x2::tx_context::sender(arg0));
    }

    public fun remove_route<T0>(arg0: &mut Protocol, arg1: &AdminCap) {
        assert_current(arg0);
        let v0 = 0x1::type_name::with_original_ids<T0>();
        assert!(0x2::vec_map::contains<0x1::type_name::TypeName, Route>(&arg0.routes, &v0), 9);
        let (_, _) = 0x2::vec_map::remove<0x1::type_name::TypeName, Route>(&mut arg0.routes, &v0);
        let v3 = RouteChanged{
            quote : v0,
            route : 0x1::option::none<Route>(),
        };
        0x2::event::emit<RouteChanged>(v3);
    }

    public(friend) fun route(arg0: &Protocol, arg1: 0x1::type_name::TypeName, arg2: 0x2::object::ID) : 0x1::option::Option<Route> {
        if (arg1 == 0x1::type_name::with_original_ids<0x2::sui::SUI>()) {
            assert!(0x2::object::id_to_address(&arg2) == @0x0, 9);
            return 0x1::option::none<Route>()
        };
        assert!(0x2::vec_map::contains<0x1::type_name::TypeName, Route>(&arg0.routes, &arg1) && 0x2::vec_map::get<0x1::type_name::TypeName, Route>(&arg0.routes, &arg1).pool == arg2, 9);
        0x1::option::some<Route>(*0x2::vec_map::get<0x1::type_name::TypeName, Route>(&arg0.routes, &arg1))
    }

    public fun set_fees(arg0: &mut Protocol, arg1: &AdminCap, arg2: address, arg3: u64) {
        assert_current(arg0);
        assert!(arg2 != @0x0 && arg3 <= 10000, 7);
        assert!(arg2 != arg0.fee_recipient || arg3 != arg0.fee_bps, 7);
        arg0.fee_recipient = arg2;
        arg0.fee_bps = arg3;
        let v0 = FeesChanged{
            recipient : arg2,
            bps       : arg3,
        };
        0x2::event::emit<FeesChanged>(v0);
    }

    public fun set_paused(arg0: &mut Protocol, arg1: &AdminCap, arg2: bool) {
        assert_current(arg0);
        assert!(arg0.paused != arg2, 7);
        arg0.paused = arg2;
        let v0 = PauseChanged{paused: arg2};
        0x2::event::emit<PauseChanged>(v0);
    }

    public fun set_venue<T0: drop>(arg0: &mut Protocol, arg1: &AdminCap, arg2: bool) {
        assert_current(arg0);
        let v0 = 0x1::type_name::with_original_ids<T0>();
        assert!(!0x1::type_name::is_primitive(&v0) && 0x2::vec_set::contains<0x1::type_name::TypeName>(&arg0.venues, &v0) != arg2, 7);
        if (arg2) {
            assert!(0x2::vec_set::length<0x1::type_name::TypeName>(&arg0.venues) < 32, 7);
            0x2::vec_set::insert<0x1::type_name::TypeName>(&mut arg0.venues, v0);
        } else {
            0x2::vec_set::remove<0x1::type_name::TypeName>(&mut arg0.venues, &v0);
        };
        let v1 = VenueChanged{
            venue    : v0,
            approved : arg2,
        };
        0x2::event::emit<VenueChanged>(v1);
    }

    // decompiled from Move bytecode v7
}

