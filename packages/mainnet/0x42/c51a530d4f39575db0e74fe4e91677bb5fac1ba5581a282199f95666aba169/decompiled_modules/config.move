module 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config {
    struct Config has key {
        id: 0x2::object::UID,
        version: u64,
        chain_id: vector<u8>,
        signer_epoch: u64,
        signer_key: vector<u8>,
        fee_bps: u64,
        treasury: address,
        max_quote_window_ms: u64,
        max_gas_price: u64,
        paused: bool,
        registry: 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::registry::Registry,
    }

    struct AdminAction has copy, drop {
        config_id: 0x2::object::ID,
        actor: address,
        action: 0x1::ascii::String,
        subject: 0x1::ascii::String,
        old_value: u64,
        new_value: u64,
    }

    fun new(arg0: &mut 0x2::tx_context::TxContext) : Config {
        Config{
            id                  : 0x2::object::new(arg0),
            version             : 1,
            chain_id            : b"",
            signer_epoch        : 0,
            signer_key          : b"",
            fee_bps             : 0,
            treasury            : @0x0,
            max_quote_window_ms : 0,
            max_gas_price       : 0,
            paused              : true,
            registry            : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::registry::new(arg0),
        }
    }

    fun advance_signer_epoch(arg0: &mut Config, arg1: vector<u8>, arg2: &0x2::tx_context::TxContext) {
        let v0 = arg0.signer_epoch;
        arg0.signer_epoch = v0 + 1;
        log(arg0, arg1, 0x1::ascii::string(b""), v0, v0 + 1, arg2);
    }

    public fun allow_sender(arg0: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::caps::RegistryCap, arg1: &mut Config, arg2: address, arg3: &0x2::tx_context::TxContext) {
        assert_version(arg1);
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::caps::assert_registry(arg0, 0x2::object::id<Config>(arg1));
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::registry::allow_sender(&mut arg1.registry, arg2);
        log(arg1, b"allow_sender", 0x2::address::to_ascii_string(arg2), 0, 1, arg3);
    }

    public(friend) fun assert_running(arg0: &Config) {
        assert_version(arg0);
        let v0 = if (!0x1::vector::is_empty<u8>(&arg0.chain_id)) {
            if (!0x1::vector::is_empty<u8>(&arg0.signer_key)) {
                if (arg0.treasury != @0x0) {
                    if (arg0.max_quote_window_ms > 0) {
                        arg0.max_gas_price > 0
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 13837874166555410456);
        assert!(!arg0.paused, 13837311225191661588);
    }

    public(friend) fun assert_version(arg0: &Config) {
        assert!(arg0.version == 1, 13835059365247385604);
    }

    public fun chain_id(arg0: &Config) : vector<u8> {
        arg0.chain_id
    }

    public fun disallow_sender(arg0: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::caps::RegistryCap, arg1: &mut Config, arg2: address, arg3: &0x2::tx_context::TxContext) {
        assert_version(arg1);
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::caps::assert_registry(arg0, 0x2::object::id<Config>(arg1));
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::registry::disallow_sender(&mut arg1.registry, arg2);
        log(arg1, b"disallow_sender", 0x2::address::to_ascii_string(arg2), 1, 0, arg3);
    }

    public fun fee_bps(arg0: &Config) : u64 {
        arg0.fee_bps
    }

    fun flag(arg0: bool) : u64 {
        if (arg0) {
            1
        } else {
            0
        }
    }

    fun id_string(arg0: 0x2::object::ID) : 0x1::ascii::String {
        0x2::address::to_ascii_string(0x2::object::id_to_address(&arg0))
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = new(arg0);
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::caps::mint_all(0x2::object::id<Config>(&v0), 0x2::tx_context::sender(arg0), arg0);
        0x2::transfer::share_object<Config>(v0);
    }

    public fun is_allowed(arg0: &Config, arg1: address) : bool {
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::registry::is_allowed(&arg0.registry, arg1)
    }

    public fun is_paused(arg0: &Config) : bool {
        arg0.paused
    }

    public fun is_pool_paused(arg0: &Config, arg1: 0x2::object::ID) : bool {
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::registry::is_pool_paused(&arg0.registry, arg1)
    }

    fun is_small_order(arg0: &vector<u8>) : bool {
        let v0 = x"01000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000";
        let v1 = b"";
        0x2::ed25519::ed25519_verify(&v0, arg0, &v1)
    }

    public fun is_venue_paused(arg0: &Config, arg1: u8) : bool {
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::registry::is_venue_paused(&arg0.registry, arg1)
    }

    fun log(arg0: &Config, arg1: vector<u8>, arg2: 0x1::ascii::String, arg3: u64, arg4: u64, arg5: &0x2::tx_context::TxContext) {
        let v0 = AdminAction{
            config_id : 0x2::object::id<Config>(arg0),
            actor     : 0x2::tx_context::sender(arg5),
            action    : 0x1::ascii::string(arg1),
            subject   : arg2,
            old_value : arg3,
            new_value : arg4,
        };
        0x2::event::emit<AdminAction>(v0);
    }

    public fun max_gas_price(arg0: &Config) : u64 {
        arg0.max_gas_price
    }

    public fun max_quote_window_ms(arg0: &Config) : u64 {
        arg0.max_quote_window_ms
    }

    public fun migrate(arg0: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::caps::AdminCap, arg1: &mut Config, arg2: &0x2::tx_context::TxContext) {
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::caps::assert_admin(arg0, 0x2::object::id<Config>(arg1));
        assert!(arg1.version < 1, 13835340105784819718);
        arg1.version = 1;
        arg1.signer_epoch = arg1.signer_epoch + 1;
        log(arg1, b"migrate", 0x1::ascii::string(b""), arg1.version, 1, arg2);
    }

    public fun package_version() : u64 {
        1
    }

    public fun pause_global(arg0: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::caps::PauseCap, arg1: &mut Config, arg2: &0x2::tx_context::TxContext) {
        assert_version(arg1);
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::caps::assert_pause(arg0, 0x2::object::id<Config>(arg1));
        assert!(!arg1.paused, 13837310482162319380);
        arg1.paused = true;
        log(arg1, b"pause_global", 0x1::ascii::string(b""), 0, 1, arg2);
    }

    public fun pause_pool(arg0: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::caps::PauseCap, arg1: &mut Config, arg2: 0x2::object::ID, arg3: &0x2::tx_context::TxContext) {
        assert_version(arg1);
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::caps::assert_pause(arg0, 0x2::object::id<Config>(arg1));
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::registry::pause_pool(&mut arg1.registry, arg2);
        log(arg1, b"pause_pool", id_string(arg2), 0, 1, arg3);
    }

    public fun pause_venue(arg0: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::caps::PauseCap, arg1: &mut Config, arg2: u8, arg3: &0x2::tx_context::TxContext) {
        assert_version(arg1);
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::caps::assert_pause(arg0, 0x2::object::id<Config>(arg1));
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::registry::pause_venue(&mut arg1.registry, arg2);
        log(arg1, b"pause_venue", 0x1::ascii::string(b""), (arg2 as u64), (arg2 as u64), arg3);
    }

    public fun register_adapter<T0>(arg0: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::caps::RegistryCap, arg1: &mut Config, arg2: u8, arg3: &0x2::tx_context::TxContext) {
        assert_version(arg1);
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::caps::assert_registry(arg0, 0x2::object::id<Config>(arg1));
        log(arg1, b"register_adapter", 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::registry::type_string<T0>(), (arg2 as u64), 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::registry::register_adapter<T0>(&mut arg1.registry, arg2), arg3);
    }

    public fun register_pool<T0, T1: key, T2, T3>(arg0: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::caps::RegistryCap, arg1: &mut Config, arg2: &T1, arg3: bool, arg4: &0x2::tx_context::TxContext) {
        assert_version(arg1);
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::caps::assert_registry(arg0, 0x2::object::id<Config>(arg1));
        log(arg1, b"register_pool", id_string(0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::registry::register_pool<T0, T1, T2, T3>(&mut arg1.registry, arg2, arg3)), 0, flag(arg3), arg4);
    }

    public(friend) fun registry(arg0: &Config) : &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::registry::Registry {
        &arg0.registry
    }

    public fun resume_global(arg0: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::caps::ResumeCap, arg1: &mut Config, arg2: &0x2::tx_context::TxContext) {
        assert_version(arg1);
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::caps::assert_resume(arg0, 0x2::object::id<Config>(arg1));
        assert!(arg1.paused, 13837592051628441622);
        arg1.paused = false;
        log(arg1, b"resume_global", 0x1::ascii::string(b""), 1, 0, arg2);
    }

    public fun resume_pool(arg0: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::caps::ResumeCap, arg1: &mut Config, arg2: 0x2::object::ID, arg3: &0x2::tx_context::TxContext) {
        assert_version(arg1);
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::caps::assert_resume(arg0, 0x2::object::id<Config>(arg1));
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::registry::resume_pool(&mut arg1.registry, arg2);
        log(arg1, b"resume_pool", id_string(arg2), 1, 0, arg3);
    }

    public fun resume_venue(arg0: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::caps::ResumeCap, arg1: &mut Config, arg2: u8, arg3: &0x2::tx_context::TxContext) {
        assert_version(arg1);
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::caps::assert_resume(arg0, 0x2::object::id<Config>(arg1));
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::registry::resume_venue(&mut arg1.registry, arg2);
        log(arg1, b"resume_venue", 0x1::ascii::string(b""), (arg2 as u64), (arg2 as u64), arg3);
    }

    public fun revoke_adapter<T0>(arg0: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::caps::RegistryCap, arg1: &mut Config, arg2: &0x2::tx_context::TxContext) {
        assert_version(arg1);
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::caps::assert_registry(arg0, 0x2::object::id<Config>(arg1));
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::registry::revoke_adapter<T0>(&mut arg1.registry);
        log(arg1, b"revoke_adapter", 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::registry::type_string<T0>(), 0, 1, arg2);
    }

    public fun revoke_signer(arg0: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::caps::SignerCap, arg1: &mut Config, arg2: &0x2::tx_context::TxContext) {
        assert_version(arg1);
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::caps::assert_signer(arg0, 0x2::object::id<Config>(arg1));
        arg1.signer_key = b"";
        advance_signer_epoch(arg1, b"revoke_signer", arg2);
    }

    public fun rotate_signer(arg0: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::caps::SignerCap, arg1: &mut Config, arg2: vector<u8>, arg3: &0x2::tx_context::TxContext) {
        assert_version(arg1);
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::caps::assert_signer(arg0, 0x2::object::id<Config>(arg1));
        assert!(0x1::vector::length<u8>(&arg2) == 32, 13836185140600700940);
        assert!(!is_small_order(&arg2), 13838155469733560346);
        arg1.signer_key = arg2;
        advance_signer_epoch(arg1, b"rotate_signer", arg3);
    }

    public fun set_chain_id(arg0: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::caps::AdminCap, arg1: &mut Config, arg2: vector<u8>, arg3: &0x2::tx_context::TxContext) {
        assert_version(arg1);
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::caps::assert_admin(arg0, 0x2::object::id<Config>(arg1));
        assert!(0x1::vector::is_empty<u8>(&arg1.chain_id), 13835621456207609864);
        assert!(0x1::vector::length<u8>(&arg2) == 32, 13835902935479418890);
        arg1.chain_id = arg2;
        log(arg1, b"set_chain_id", 0x1::ascii::string(b""), 0, 0, arg3);
    }

    public fun set_fee_bps(arg0: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::caps::FeeCap, arg1: &mut Config, arg2: u64, arg3: &0x2::tx_context::TxContext) {
        assert_version(arg1);
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::caps::assert_fee(arg0, 0x2::object::id<Config>(arg1));
        assert!(arg2 <= 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::settlement::max_fee_bps(), 13836748013244973072);
        arg1.fee_bps = arg2;
        log(arg1, b"set_fee_bps", 0x1::ascii::string(b""), arg1.fee_bps, arg2, arg3);
    }

    public fun set_pool_public(arg0: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::caps::RegistryCap, arg1: &mut Config, arg2: 0x2::object::ID, arg3: bool, arg4: &0x2::tx_context::TxContext) {
        assert_version(arg1);
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::caps::assert_registry(arg0, 0x2::object::id<Config>(arg1));
        log(arg1, b"set_pool_public", id_string(arg2), flag(0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::registry::set_pool_public(&mut arg1.registry, arg2, arg3)), flag(arg3), arg4);
    }

    public fun set_quote_policy(arg0: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::caps::AdminCap, arg1: &mut Config, arg2: u64, arg3: u64, arg4: &0x2::tx_context::TxContext) {
        assert_version(arg1);
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::caps::assert_admin(arg0, 0x2::object::id<Config>(arg1));
        assert!(arg2 > 0 && arg3 > 0, 13837028899811295250);
        arg1.max_quote_window_ms = arg2;
        arg1.max_gas_price = arg3;
        log(arg1, b"set_max_quote_window_ms", 0x1::ascii::string(b""), arg1.max_quote_window_ms, arg2, arg4);
        log(arg1, b"set_max_gas_price", 0x1::ascii::string(b""), arg1.max_gas_price, arg3, arg4);
    }

    public fun set_treasury(arg0: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::caps::TreasuryAdminCap, arg1: &mut Config, arg2: address, arg3: &0x2::tx_context::TxContext) {
        assert_version(arg1);
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::caps::assert_treasury(arg0, 0x2::object::id<Config>(arg1));
        assert!(arg2 != @0x0, 13836466576922837006);
        arg1.treasury = arg2;
        log(arg1, b"set_treasury", 0x2::address::to_ascii_string(arg2), 0, 0, arg3);
    }

    public fun signer_epoch(arg0: &Config) : u64 {
        arg0.signer_epoch
    }

    public fun signer_key(arg0: &Config) : vector<u8> {
        arg0.signer_key
    }

    public fun treasury(arg0: &Config) : address {
        arg0.treasury
    }

    public(friend) fun uid_mut(arg0: &mut Config) : &mut 0x2::object::UID {
        &mut arg0.id
    }

    public fun unregister_pool(arg0: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::caps::RegistryCap, arg1: &mut Config, arg2: 0x2::object::ID, arg3: &0x2::tx_context::TxContext) {
        assert_version(arg1);
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::caps::assert_registry(arg0, 0x2::object::id<Config>(arg1));
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::registry::unregister_pool(&mut arg1.registry, arg2);
        log(arg1, b"unregister_pool", id_string(arg2), 1, 0, arg3);
    }

    public fun version(arg0: &Config) : u64 {
        arg0.version
    }

    // decompiled from Move bytecode v7
}

