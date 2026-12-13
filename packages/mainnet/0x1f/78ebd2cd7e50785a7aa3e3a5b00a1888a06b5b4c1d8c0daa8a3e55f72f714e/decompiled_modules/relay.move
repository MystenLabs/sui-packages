module 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::relay {
    struct Route has copy, drop, store {
        relays: vector<u64>,
        updated_ms: u64,
        seq: u64,
    }

    struct Relays has key {
        id: 0x2::object::UID,
        dir: 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::Directory,
        routes: 0x2::table::Table<u64, Route>,
        version: 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gate::Min,
    }

    struct DaySpend has copy, drop, store {
        day: u64,
        spent: u64,
    }

    struct RelayBook has copy, drop, store {
        period: u64,
        today: DaySpend,
        paid: u128,
    }

    struct RelayPool has key {
        id: 0x2::object::UID,
        funds: 0x2::balance::Balance<0x2::sui::SUI>,
        listed: 0x2::table::Table<u64, bool>,
        price_per_reply_mist: u64,
        relay_daily_mist: u64,
        phone_daily_mist: u64,
        total_daily_mist: u64,
        today: DaySpend,
        books: 0x2::table::Table<u64, RelayBook>,
        phones: 0x2::table::Table<u64, DaySpend>,
        deposited: u128,
        paid: u128,
        version: 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gate::Min,
    }

    struct PhoneRelaysSet has copy, drop {
        phone: u64,
        relays: vector<u64>,
        seq: u64,
        by: address,
    }

    struct Deposited has copy, drop {
        from: address,
        amount: u64,
    }

    struct Withdrawn has copy, drop {
        amount: u64,
        to: address,
    }

    struct EarnedWithdrawn has copy, drop {
        slot: u64,
        operator: address,
        coin: 0x1::type_name::TypeName,
        amount: u64,
        to: address,
    }

    struct TreasuryCollected has copy, drop {
        coin: 0x1::type_name::TypeName,
        amount: u64,
    }

    struct ParamsSet has copy, drop {
        price_per_reply_mist: u64,
        relay_daily_mist: u64,
        phone_daily_mist: u64,
        total_daily_mist: u64,
    }

    struct ListedSet has copy, drop {
        slot: u64,
        listed: bool,
    }

    struct RelaySettled has copy, drop {
        slot: u64,
        period: u64,
        phones: vector<u64>,
        replies: vector<u64>,
        paid: u64,
        treasury_fee: u64,
        own: u64,
        untrusted: u64,
        digests: vector<u8>,
    }

    fun min(arg0: u64, arg1: u64) : u64 {
        if (arg0 < arg1) {
            arg0
        } else {
            arg1
        }
    }

    public fun add_image(arg0: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::AdminCap, arg1: &mut Relays, arg2: 0x1::string::String, arg3: vector<u8>, arg4: vector<u8>, arg5: vector<u8>, arg6: 0x1::string::String, arg7: &0x2::clock::Clock) : u64 {
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gate::check(&arg1.version);
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::add_image(&mut arg1.dir, arg2, arg3, arg4, arg5, arg6, arg7)
    }

    public fun attest(arg0: &mut Relays, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg2: u64, arg3: 0x2::nitro_attestation::NitroAttestationDocument, arg4: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::assert_current(arg1);
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gate::check(&arg0.version);
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::attest(&mut arg0.dir, arg1, 0x2::object::id<Relays>(arg0), arg2, arg3, true, arg4, arg5, arg6);
    }

    public fun binding(arg0: &Relays, arg1: u64) : vector<u8> {
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::binding(b"reef-relay:v1", 0x2::object::id<Relays>(arg0), arg1)
    }

    public fun clean_up(arg0: &mut Relays, arg1: u64, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) {
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gate::check(&arg0.version);
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::clean_up(&mut arg0.dir, arg1, arg2, arg3);
    }

    public fun evict(arg0: &mut Relays, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::ReefRegistry, arg2: u64, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gate::check(&arg0.version);
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::evict(&mut arg0.dir, arg1, arg2, arg3, arg4);
    }

    public fun heartbeat(arg0: &mut Relays, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::assert_current(arg1);
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gate::check(&arg0.version);
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::heartbeat(&mut arg0.dir, arg1, arg2, arg3);
    }

    public fun listings(arg0: &Relays, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg2: &0x2::clock::Clock) : vector<0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::Listing> {
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::listings(&arg0.dir, arg1, arg2)
    }

    public fun live_slot(arg0: &Relays, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg2: address, arg3: &0x2::clock::Clock) : 0x1::option::Option<u64> {
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::live_slot(&arg0.dir, arg1, arg2, arg3)
    }

    public fun payout(arg0: &Relays, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg2: u64) : address {
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::payout(&arg0.dir, arg1, arg2)
    }

    public fun register(arg0: &mut Relays, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg2: 0x1::string::String, arg3: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) : u64 {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::assert_current(arg1);
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gate::check(&arg0.version);
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::register(&mut arg0.dir, arg1, arg2, arg3, arg4, arg5)
    }

    public fun retire(arg0: &mut Relays, arg1: u64, arg2: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gate::check(&arg0.version);
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::retire(&mut arg0.dir, arg1, arg2, arg3, arg4);
    }

    public fun revoke_image(arg0: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::AdminCap, arg1: &mut Relays, arg2: u64, arg3: &0x2::clock::Clock) {
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gate::check(&arg1.version);
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::revoke_image(&mut arg1.dir, arg2, arg3);
    }

    public fun set_ban(arg0: &mut Relays, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::ReefRegistry, arg2: u64, arg3: bool, arg4: &0x2::tx_context::TxContext) {
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gate::check(&arg0.version);
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::set_ban(&mut arg0.dir, arg1, arg2, arg3, arg4);
    }

    public fun update_url(arg0: &mut Relays, arg1: u64, arg2: 0x1::string::String, arg3: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gate::check(&arg0.version);
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::update_url(&mut arg0.dir, arg1, arg2, arg3, arg4, arg5);
    }

    public fun earned<T0>(arg0: &RelayPool, arg1: u64) : u64 {
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::earned::of<T0>(&arg0.id, arg1)
    }

    public(friend) entry fun collect_treasury<T0>(arg0: &mut RelayPool, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::ReefRegistry, arg2: &mut 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::earnings_purse::TreasuryVault) : u64 {
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gate::check(&arg0.version);
        let v0 = 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::earned::take_treasury<T0>(&mut arg0.id);
        let v1 = 0x2::balance::value<T0>(&v0);
        if (v1 == 0) {
            0x2::balance::destroy_zero<T0>(v0);
            return 0
        };
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::earnings_purse::deposit_treasury_for<0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::witness::InfraWitness, T0>(0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::witness::w(), arg1, arg2, v0);
        let v2 = TreasuryCollected{
            coin   : 0x1::type_name::with_defining_ids<T0>(),
            amount : v1,
        };
        0x2::event::emit<TreasuryCollected>(v2);
        v1
    }

    public(friend) entry fun deposit(arg0: &mut RelayPool, arg1: 0x2::coin::Coin<0x2::sui::SUI>, arg2: &0x2::tx_context::TxContext) {
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gate::check(&arg0.version);
        let v0 = 0x2::coin::value<0x2::sui::SUI>(&arg1);
        arg0.deposited = arg0.deposited + (v0 as u128);
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.funds, 0x2::coin::into_balance<0x2::sui::SUI>(arg1));
        let v1 = Deposited{
            from   : 0x2::tx_context::sender(arg2),
            amount : v0,
        };
        0x2::event::emit<Deposited>(v1);
    }

    public fun dir(arg0: &Relays) : &0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::Directory {
        &arg0.dir
    }

    public fun funds(arg0: &RelayPool) : u64 {
        0x2::balance::value<0x2::sui::SUI>(&arg0.funds)
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = Relays{
            id      : 0x2::object::new(arg0),
            dir     : 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::new(b"reef-relay:v1", arg0),
            routes  : 0x2::table::new<u64, Route>(arg0),
            version : 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gate::new(),
        };
        0x2::transfer::share_object<Relays>(v0);
        let v1 = DaySpend{
            day   : 0,
            spent : 0,
        };
        let v2 = RelayPool{
            id                   : 0x2::object::new(arg0),
            funds                : 0x2::balance::zero<0x2::sui::SUI>(),
            listed               : 0x2::table::new<u64, bool>(arg0),
            price_per_reply_mist : 0,
            relay_daily_mist     : 0,
            phone_daily_mist     : 0,
            total_daily_mist     : 0,
            today                : v1,
            books                : 0x2::table::new<u64, RelayBook>(arg0),
            phones               : 0x2::table::new<u64, DaySpend>(arg0),
            deposited            : 0,
            paid                 : 0,
            version              : 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gate::new(),
        };
        0x2::transfer::share_object<RelayPool>(v2);
    }

    public fun is_listed(arg0: &RelayPool, arg1: u64) : bool {
        0x2::table::contains<u64, bool>(&arg0.listed, arg1)
    }

    public fun is_live(arg0: &Relays, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg2: u64, arg3: &0x2::clock::Clock) : bool {
        if (arg2 >= 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::slot_count(&arg0.dir)) {
            return false
        };
        let v0 = 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::slot(&arg0.dir, arg2);
        let v1 = 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::slot_key(&v0);
        0x1::option::is_some<address>(&v1) && 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::live_slot(&arg0.dir, arg1, 0x1::option::destroy_some<address>(v1), arg3) == 0x1::option::some<u64>(arg2)
    }

    fun left(arg0: u64, arg1: u64) : u64 {
        if (arg1 >= arg0) {
            0
        } else {
            arg0 - arg1
        }
    }

    public fun min_version(arg0: &Relays) : u64 {
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gate::value(&arg0.version)
    }

    public fun phone_relays(arg0: &Relays, arg1: u64) : vector<u64> {
        if (0x2::table::contains<u64, Route>(&arg0.routes, arg1)) {
            0x2::table::borrow<u64, Route>(&arg0.routes, arg1).relays
        } else {
            vector[]
        }
    }

    public fun phone_spent_today(arg0: &RelayPool, arg1: u64) : u64 {
        if (0x2::table::contains<u64, DaySpend>(&arg0.phones, arg1)) {
            0x2::table::borrow<u64, DaySpend>(&arg0.phones, arg1).spent
        } else {
            0
        }
    }

    public fun pool_min_version(arg0: &RelayPool) : u64 {
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gate::value(&arg0.version)
    }

    public fun relay_paid(arg0: &RelayPool, arg1: u64) : u128 {
        if (0x2::table::contains<u64, RelayBook>(&arg0.books, arg1)) {
            0x2::table::borrow<u64, RelayBook>(&arg0.books, arg1).paid
        } else {
            0
        }
    }

    public fun relay_period(arg0: &RelayPool, arg1: u64) : u64 {
        if (0x2::table::contains<u64, RelayBook>(&arg0.books, arg1)) {
            0x2::table::borrow<u64, RelayBook>(&arg0.books, arg1).period
        } else {
            0
        }
    }

    fun roll(arg0: &mut DaySpend, arg1: u64) {
        if (arg0.day != arg1) {
            arg0.day = arg1;
            arg0.spent = 0;
        };
    }

    public fun route(arg0: &Relays, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg2: u64, arg3: &0x2::clock::Clock) : vector<0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::Listing> {
        let v0 = 0x1::vector::empty<0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::Listing>();
        if (!0x2::table::contains<u64, Route>(&arg0.routes, arg2)) {
            return v0
        };
        let v1 = &0x2::table::borrow<u64, Route>(&arg0.routes, arg2).relays;
        let v2 = 0;
        while (v2 < 0x1::vector::length<u64>(v1)) {
            let v3 = 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::listing(&arg0.dir, arg1, *0x1::vector::borrow<u64>(v1, v2), arg3);
            if (0x1::option::is_some<0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::Listing>(&v3)) {
                0x1::vector::push_back<0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::Listing>(&mut v0, 0x1::option::destroy_some<0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::Listing>(v3));
            };
            v2 = v2 + 1;
        };
        v0
    }

    public fun route_seq(arg0: &Relays, arg1: u64) : u64 {
        if (0x2::table::contains<u64, Route>(&arg0.routes, arg1)) {
            0x2::table::borrow<u64, Route>(&arg0.routes, arg1).seq
        } else {
            0
        }
    }

    public fun set_listed(arg0: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::AdminCap, arg1: &mut RelayPool, arg2: &Relays, arg3: u64, arg4: bool) {
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gate::check(&arg1.version);
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gate::check(&arg2.version);
        if (arg4) {
            assert!(arg3 < 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::slot_count(&arg2.dir), 12);
            if (!0x2::table::contains<u64, bool>(&arg1.listed, arg3)) {
                0x2::table::add<u64, bool>(&mut arg1.listed, arg3, true);
            };
        } else if (0x2::table::contains<u64, bool>(&arg1.listed, arg3)) {
            0x2::table::remove<u64, bool>(&mut arg1.listed, arg3);
        };
        let v0 = ListedSet{
            slot   : arg3,
            listed : arg4,
        };
        0x2::event::emit<ListedSet>(v0);
    }

    public fun set_min_version(arg0: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::AdminCap, arg1: &mut Relays, arg2: u64) {
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gate::raise(0x2::object::id<Relays>(arg1), &mut arg1.version, arg2);
    }

    public(friend) entry fun set_params(arg0: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::AdminCap, arg1: &mut RelayPool, arg2: u64, arg3: u64, arg4: u64, arg5: u64) {
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gate::check(&arg1.version);
        arg1.price_per_reply_mist = arg2;
        arg1.relay_daily_mist = arg3;
        arg1.phone_daily_mist = arg4;
        arg1.total_daily_mist = arg5;
        let v0 = ParamsSet{
            price_per_reply_mist : arg2,
            relay_daily_mist     : arg3,
            phone_daily_mist     : arg4,
            total_daily_mist     : arg5,
        };
        0x2::event::emit<ParamsSet>(v0);
    }

    public fun set_phone_relays(arg0: &mut Relays, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg2: u64, arg3: vector<u64>, arg4: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::assert_current(arg1);
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gate::check(&arg0.version);
        assert!(arg2 < 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::node_count(arg1), 1);
        let v0 = 0x2::tx_context::sender(arg6);
        let v1 = if (0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::is_trusted(arg1, v0, arg5)) {
            let v2 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::key(arg1, v0);
            0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::key_node(&v2) == arg2
        } else {
            false
        };
        let v3 = if (!v1) {
            let v4 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::node(arg1, arg2);
            0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::actor(arg4, arg5, arg6) == 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::node_operator(&v4)
        } else {
            false
        };
        assert!(v1 || v3, 2);
        assert!(0x1::vector::length<u64>(&arg3) <= 3, 3);
        let v5 = 0;
        while (v5 < 0x1::vector::length<u64>(&arg3)) {
            let v6 = v5 + 1;
            while (v6 < 0x1::vector::length<u64>(&arg3)) {
                assert!(*0x1::vector::borrow<u64>(&arg3, v5) != *0x1::vector::borrow<u64>(&arg3, v6), 3);
                v6 = v6 + 1;
            };
            assert!(is_live(arg0, arg1, *0x1::vector::borrow<u64>(&arg3, v5), arg5), 4);
            v5 = v5 + 1;
        };
        let v7 = 0x2::clock::timestamp_ms(arg5);
        let v8 = if (0x2::table::contains<u64, Route>(&arg0.routes, arg2)) {
            let v9 = 0x2::table::borrow_mut<u64, Route>(&mut arg0.routes, arg2);
            assert!(!v1 || v7 >= v9.updated_ms + 30000, 5);
            v9.relays = arg3;
            v9.updated_ms = v7;
            v9.seq = v9.seq + 1;
            v9.seq
        } else {
            let v10 = Route{
                relays     : arg3,
                updated_ms : v7,
                seq        : 1,
            };
            0x2::table::add<u64, Route>(&mut arg0.routes, arg2, v10);
            1
        };
        let v11 = PhoneRelaysSet{
            phone  : arg2,
            relays : arg3,
            seq    : v8,
            by     : v0,
        };
        0x2::event::emit<PhoneRelaysSet>(v11);
    }

    public fun set_pool_min_version(arg0: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::AdminCap, arg1: &mut RelayPool, arg2: u64) {
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gate::raise(0x2::object::id<RelayPool>(arg1), &mut arg1.version, arg2);
    }

    public(friend) entry fun settle(arg0: &mut RelayPool, arg1: &Relays, arg2: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg3: &0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::gate::BillingConfig, arg4: u64, arg5: vector<u64>, arg6: vector<u64>, arg7: vector<u8>, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::assert_current(arg2);
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gate::check(&arg0.version);
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gate::check(&arg1.version);
        let v0 = 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::live_slot(&arg1.dir, arg2, 0x2::tx_context::sender(arg9), arg8);
        assert!(0x1::option::is_some<u64>(&v0), 6);
        let v1 = 0x1::option::destroy_some<u64>(v0);
        assert!(0x2::table::contains<u64, bool>(&arg0.listed, v1), 7);
        let v2 = 0x1::vector::length<u64>(&arg5);
        let v3 = if (v2 == 0x1::vector::length<u64>(&arg6)) {
            if (v2 <= 200) {
                0x1::vector::length<u8>(&arg7) == 32
            } else {
                false
            }
        } else {
            false
        };
        assert!(v3, 10);
        if (!0x2::table::contains<u64, RelayBook>(&arg0.books, v1)) {
            let v4 = DaySpend{
                day   : 0,
                spent : 0,
            };
            let v5 = RelayBook{
                period : 0,
                today  : v4,
                paid   : 0,
            };
            0x2::table::add<u64, RelayBook>(&mut arg0.books, v1, v5);
        };
        let v6 = 0x2::clock::timestamp_ms(arg8) / 86400000;
        let v7 = &mut arg0.today;
        roll(v7, v6);
        let v8 = 0x2::table::borrow_mut<u64, RelayBook>(&mut arg0.books, v1);
        assert!(arg4 > v8.period, 8);
        assert!(arg4 - v8.period <= 1000000, 9);
        v8.period = arg4;
        let v9 = &mut v8.today;
        roll(v9, v6);
        let v10 = 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::slot(&arg1.dir, v1);
        let v11 = 0;
        let v12 = 0;
        let v13 = 0;
        let v14 = 0;
        while (v14 < v2) {
            let v15 = *0x1::vector::borrow<u64>(&arg5, v14);
            let v16 = *0x1::vector::borrow<u64>(&arg6, v14);
            assert!(v16 <= 10000000 && (v14 == 0 || v15 > *0x1::vector::borrow<u64>(&arg5, v14 - 1)), 10);
            assert!(v15 < 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::node_count(arg2), 1);
            let v17 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::node(arg2, v15);
            let v18 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::node_key(&v17);
            if (0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::node_operator(&v17) == 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::slot_operator(&v10)) {
                v12 = v12 + v16;
            } else if (0x1::option::is_none<address>(&v18) || !0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::is_trusted(arg2, 0x1::option::destroy_some<address>(v18), arg8)) {
                v13 = v13 + v16;
            } else {
                if (!0x2::table::contains<u64, DaySpend>(&arg0.phones, v15)) {
                    let v19 = DaySpend{
                        day   : v6,
                        spent : 0,
                    };
                    0x2::table::add<u64, DaySpend>(&mut arg0.phones, v15, v19);
                };
                let v20 = 0x2::table::borrow_mut<u64, DaySpend>(&mut arg0.phones, v15);
                roll(v20, v6);
                let v21 = min((0x1::u128::min((v16 as u128) * (arg0.price_per_reply_mist as u128), 18446744073709551615) as u64), min(0x2::balance::value<0x2::sui::SUI>(&arg0.funds) - v11, min(left(arg0.relay_daily_mist, 0x2::table::borrow<u64, RelayBook>(&arg0.books, v1).today.spent + v11), min(left(arg0.phone_daily_mist, v20.spent), left(arg0.total_daily_mist, arg0.today.spent + v11)))));
                v20.spent = v20.spent + v21;
                v11 = v11 + v21;
            };
            v14 = v14 + 1;
        };
        let v22 = 0x2::table::borrow_mut<u64, RelayBook>(&mut arg0.books, v1);
        v22.today.spent = v22.today.spent + v11;
        v22.paid = v22.paid + (v11 as u128);
        arg0.today.spent = arg0.today.spent + v11;
        arg0.paid = arg0.paid + (v11 as u128);
        let v23 = 0;
        if (v11 > 0) {
            let v24 = 0x2::balance::split<0x2::sui::SUI>(&mut arg0.funds, v11);
            let v25 = 0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::settlement::platform_fee_bps(arg3);
            if (v25 > 0) {
                let v26 = (((v11 as u128) * (v25 as u128) / (10000 as u128)) as u64);
                v23 = v26;
                0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::earned::credit_treasury<0x2::sui::SUI>(&mut arg0.id, 0x2::balance::split<0x2::sui::SUI>(&mut v24, v26));
            };
            0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::earned::credit<0x2::sui::SUI>(&mut arg0.id, v1, v24);
        };
        let v27 = RelaySettled{
            slot         : v1,
            period       : arg4,
            phones       : arg5,
            replies      : arg6,
            paid         : v11 - v23,
            treasury_fee : v23,
            own          : v12,
            untrusted    : v13,
            digests      : arg7,
        };
        0x2::event::emit<RelaySettled>(v27);
    }

    public fun spent_today(arg0: &RelayPool) : u64 {
        arg0.today.spent
    }

    public fun tag() : vector<u8> {
        b"reef-relay:v1"
    }

    public fun treasury_share<T0>(arg0: &RelayPool) : u64 {
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::earned::treasury_of<T0>(&arg0.id)
    }

    public(friend) entry fun withdraw(arg0: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::AdminCap, arg1: &mut RelayPool, arg2: u64, arg3: address, arg4: &mut 0x2::tx_context::TxContext) {
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gate::check(&arg1.version);
        assert!(arg2 <= 0x2::balance::value<0x2::sui::SUI>(&arg1.funds), 11);
        assert!(arg3 != @0x0, 16);
        let v0 = Withdrawn{
            amount : arg2,
            to     : arg3,
        };
        0x2::event::emit_authenticated<Withdrawn>(v0);
        0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg1.funds, arg2), arg4), arg3);
    }

    public(friend) entry fun withdraw_earned<T0>(arg0: &mut RelayPool, arg1: &Relays, arg2: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg3: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::assert_current(arg2);
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gate::check(&arg0.version);
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gate::check(&arg1.version);
        let v0 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::actor(arg3, arg6, arg7);
        assert!(arg4 < 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::slot_count(&arg1.dir), 12);
        let v1 = 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::slot(&arg1.dir, arg4);
        assert!(0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::slot_operator(&v1) == v0, 13);
        let v2 = 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::payout(&arg1.dir, arg2, arg4);
        assert!(v2 != @0x0, 14);
        assert!(!0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::is_passkey_account(arg3, v2) && !0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::has_passkey_binding(arg3, v2), 15);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::earned::take<T0>(&mut arg0.id, arg4, arg5), arg7), v2);
        let v3 = EarnedWithdrawn{
            slot     : arg4,
            operator : v0,
            coin     : 0x1::type_name::with_defining_ids<T0>(),
            amount   : arg5,
            to       : v2,
        };
        0x2::event::emit_authenticated<EarnedWithdrawn>(v3);
    }

    // decompiled from Move bytecode v7
}

