module 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::station {
    struct Stations has key {
        id: 0x2::object::UID,
        dir: 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::directory::Directory,
        version: 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gate::Min,
    }

    public(friend) fun assert_current(arg0: &Stations) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gate::check(&arg0.version);
    }

    public fun add_image(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg1: &mut Stations, arg2: 0x1::string::String, arg3: vector<u8>, arg4: vector<u8>, arg5: vector<u8>, arg6: 0x1::string::String, arg7: &0x2::clock::Clock) : u64 {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gate::check(&arg1.version);
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::directory::add_image(&mut arg1.dir, arg2, arg3, arg4, arg5, arg6, arg7)
    }

    public fun attest(arg0: &mut Stations, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg2: u64, arg3: 0x2::nitro_attestation::NitroAttestationDocument, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::assert_current(arg1);
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gate::check(&arg0.version);
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::directory::attest(&mut arg0.dir, arg1, 0x2::object::id<Stations>(arg0), arg2, arg3, true, arg4, arg5, arg6);
    }

    public fun binding(arg0: &Stations, arg1: u64) : vector<u8> {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::directory::binding(b"reef-gas-station:v1", 0x2::object::id<Stations>(arg0), arg1)
    }

    public fun clean_up(arg0: &mut Stations, arg1: u64, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gate::check(&arg0.version);
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::directory::clean_up(&mut arg0.dir, arg1, arg2, arg3);
    }

    public fun evict(arg0: &mut Stations, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: u64, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gate::check(&arg0.version);
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::directory::evict(&mut arg0.dir, arg1, arg2, arg3, arg4);
    }

    public fun heartbeat(arg0: &mut Stations, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) {
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::assert_current(arg1);
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gate::check(&arg0.version);
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::directory::heartbeat(&mut arg0.dir, arg1, arg2, arg3);
    }

    public fun listings(arg0: &Stations, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg2: &0x2::clock::Clock) : vector<0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::directory::Listing> {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::directory::listings(&arg0.dir, arg1, arg2)
    }

    public fun live_slot(arg0: &Stations, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg2: address, arg3: &0x2::clock::Clock) : 0x1::option::Option<u64> {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::directory::live_slot(&arg0.dir, arg1, arg2, arg3)
    }

    public fun payout(arg0: &Stations, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg2: u64) : address {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::directory::payout(&arg0.dir, arg1, arg2)
    }

    public fun register(arg0: &mut Stations, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg2: 0x1::string::String, arg3: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) : u64 {
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::assert_current(arg1);
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gate::check(&arg0.version);
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::directory::register(&mut arg0.dir, arg1, arg2, arg3, arg4, arg5)
    }

    public fun retire(arg0: &mut Stations, arg1: u64, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gate::check(&arg0.version);
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::directory::retire(&mut arg0.dir, arg1, arg2, arg3, arg4);
    }

    public fun revoke_image(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg1: &mut Stations, arg2: u64, arg3: &0x2::clock::Clock) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gate::check(&arg1.version);
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::directory::revoke_image(&mut arg1.dir, arg2, arg3);
    }

    public fun set_ban(arg0: &mut Stations, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: u64, arg3: bool, arg4: &0x2::tx_context::TxContext) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gate::check(&arg0.version);
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::directory::set_ban(&mut arg0.dir, arg1, arg2, arg3, arg4);
    }

    public fun update_url(arg0: &mut Stations, arg1: u64, arg2: 0x1::string::String, arg3: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gate::check(&arg0.version);
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::directory::update_url(&mut arg0.dir, arg1, arg2, arg3, arg4, arg5);
    }

    public fun dir(arg0: &Stations) : &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::directory::Directory {
        &arg0.dir
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = Stations{
            id      : 0x2::object::new(arg0),
            dir     : 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::directory::new(b"reef-gas-station:v1", arg0),
            version : 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gate::new(),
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
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gate::value(&arg0.version)
    }

    public fun set_min_version(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg1: &mut Stations, arg2: u64) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gate::raise(0x2::object::id<Stations>(arg1), &mut arg1.version, arg2);
    }

    public fun tag() : vector<u8> {
        b"reef-gas-station:v1"
    }

    // decompiled from Move bytecode v7
}

