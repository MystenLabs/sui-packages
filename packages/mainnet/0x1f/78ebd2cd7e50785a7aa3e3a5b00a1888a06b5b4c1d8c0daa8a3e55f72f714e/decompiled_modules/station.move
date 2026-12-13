module 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::station {
    struct Stations has key {
        id: 0x2::object::UID,
        dir: 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::Directory,
        version: 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gate::Min,
    }

    public fun add_image(arg0: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::AdminCap, arg1: &mut Stations, arg2: 0x1::string::String, arg3: vector<u8>, arg4: vector<u8>, arg5: vector<u8>, arg6: 0x1::string::String, arg7: &0x2::clock::Clock) : u64 {
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gate::check(&arg1.version);
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::add_image(&mut arg1.dir, arg2, arg3, arg4, arg5, arg6, arg7)
    }

    public fun attest(arg0: &mut Stations, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg2: u64, arg3: 0x2::nitro_attestation::NitroAttestationDocument, arg4: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::assert_current(arg1);
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gate::check(&arg0.version);
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::attest(&mut arg0.dir, arg1, 0x2::object::id<Stations>(arg0), arg2, arg3, true, arg4, arg5, arg6);
    }

    public fun binding(arg0: &Stations, arg1: u64) : vector<u8> {
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::binding(b"reef-gas-station:v1", 0x2::object::id<Stations>(arg0), arg1)
    }

    public fun clean_up(arg0: &mut Stations, arg1: u64, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) {
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gate::check(&arg0.version);
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::clean_up(&mut arg0.dir, arg1, arg2, arg3);
    }

    public fun evict(arg0: &mut Stations, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::ReefRegistry, arg2: u64, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gate::check(&arg0.version);
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::evict(&mut arg0.dir, arg1, arg2, arg3, arg4);
    }

    public fun heartbeat(arg0: &mut Stations, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::assert_current(arg1);
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gate::check(&arg0.version);
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::heartbeat(&mut arg0.dir, arg1, arg2, arg3);
    }

    public fun listings(arg0: &Stations, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg2: &0x2::clock::Clock) : vector<0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::Listing> {
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::listings(&arg0.dir, arg1, arg2)
    }

    public fun live_slot(arg0: &Stations, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg2: address, arg3: &0x2::clock::Clock) : 0x1::option::Option<u64> {
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::live_slot(&arg0.dir, arg1, arg2, arg3)
    }

    public fun payout(arg0: &Stations, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg2: u64) : address {
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::payout(&arg0.dir, arg1, arg2)
    }

    public fun register(arg0: &mut Stations, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg2: 0x1::string::String, arg3: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) : u64 {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::assert_current(arg1);
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gate::check(&arg0.version);
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::register(&mut arg0.dir, arg1, arg2, arg3, arg4, arg5)
    }

    public fun retire(arg0: &mut Stations, arg1: u64, arg2: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gate::check(&arg0.version);
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::retire(&mut arg0.dir, arg1, arg2, arg3, arg4);
    }

    public fun revoke_image(arg0: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::AdminCap, arg1: &mut Stations, arg2: u64, arg3: &0x2::clock::Clock) {
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gate::check(&arg1.version);
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::revoke_image(&mut arg1.dir, arg2, arg3);
    }

    public fun set_ban(arg0: &mut Stations, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::ReefRegistry, arg2: u64, arg3: bool, arg4: &0x2::tx_context::TxContext) {
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gate::check(&arg0.version);
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::set_ban(&mut arg0.dir, arg1, arg2, arg3, arg4);
    }

    public fun update_url(arg0: &mut Stations, arg1: u64, arg2: 0x1::string::String, arg3: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gate::check(&arg0.version);
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::update_url(&mut arg0.dir, arg1, arg2, arg3, arg4, arg5);
    }

    public(friend) fun assert_current(arg0: &Stations) {
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gate::check(&arg0.version);
    }

    public fun dir(arg0: &Stations) : &0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::Directory {
        &arg0.dir
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = Stations{
            id      : 0x2::object::new(arg0),
            dir     : 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::directory::new(b"reef-gas-station:v1", arg0),
            version : 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gate::new(),
        };
        0x2::transfer::share_object<Stations>(v0);
    }

    public(friend) fun mark<T0: copy + drop + store>(arg0: &mut Stations, arg1: T0) : bool {
        if (0x2::dynamic_field::exists<T0>(&arg0.id, arg1)) {
            return false
        };
        0x2::dynamic_field::add<T0, bool>(&mut arg0.id, arg1, true);
        true
    }

    public fun min_version(arg0: &Stations) : u64 {
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gate::value(&arg0.version)
    }

    public fun set_min_version(arg0: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::AdminCap, arg1: &mut Stations, arg2: u64) {
        0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gate::raise(0x2::object::id<Stations>(arg1), &mut arg1.version, arg2);
    }

    public fun tag() : vector<u8> {
        b"reef-gas-station:v1"
    }

    // decompiled from Move bytecode v7
}

