module 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::violations {
    struct ReefViolations has key {
        id: 0x2::object::UID,
        version: 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::Min,
    }

    struct BanKey has copy, drop, store {
        app_id: 0x2::object::ID,
        bundle_sha256: vector<u8>,
    }

    struct StopKey has copy, drop, store {
        group_id: 0x2::object::ID,
        bundle_sha256: vector<u8>,
    }

    struct Record has copy, drop, store {
        status: u8,
        app_slug: 0x1::string::String,
        kind: u8,
        evidence_hash: vector<u8>,
        first_by: address,
        first_node: u64,
        first_ms: u64,
        reports: u64,
        last_ms: u64,
        decided_by: 0x1::option::Option<address>,
        reason: 0x1::string::String,
    }

    struct ViolationReported has copy, drop {
        app_id: 0x2::object::ID,
        group_id: 0x2::object::ID,
        scope: u8,
        app_slug: 0x1::string::String,
        bundle_sha256: vector<u8>,
        kind: u8,
        evidence_hash: vector<u8>,
        enclave: address,
        node: u64,
        attested: bool,
        banned: bool,
        stopped: bool,
        timestamp: u64,
    }

    struct BanDecided has copy, drop {
        app_id: 0x2::object::ID,
        bundle_sha256: vector<u8>,
        banned: bool,
        reason: 0x1::string::String,
        by: address,
        timestamp: u64,
    }

    struct StopDecided has copy, drop {
        group_id: 0x2::object::ID,
        bundle_sha256: vector<u8>,
        stopped: bool,
        reason: 0x1::string::String,
        by: address,
        timestamp: u64,
    }

    public fun raise_min(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg1: &mut ReefViolations, arg2: u64) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::raise_min(0x2::object::id<ReefViolations>(arg1), &mut arg1.version, arg2);
    }

    public fun app_slug(arg0: &Record) : &0x1::string::String {
        &arg0.app_slug
    }

    public(friend) entry fun decide(arg0: &mut ReefViolations, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: 0x2::object::ID, arg3: 0x1::string::String, arg4: vector<u8>, arg5: bool, arg6: 0x1::string::String, arg7: &0x2::clock::Clock, arg8: &0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg8);
        let v1 = 0x2::clock::timestamp_ms(arg7);
        let v2 = BanKey{
            app_id        : arg2,
            bundle_sha256 : arg4,
        };
        rule<BanKey>(arg0, arg1, v2, &arg4, arg3, arg5, arg6, v0, v1);
        let v3 = BanDecided{
            app_id        : arg2,
            bundle_sha256 : arg4,
            banned        : arg5,
            reason        : arg6,
            by            : v0,
            timestamp     : v1,
        };
        0x2::event::emit_authenticated<BanDecided>(v3);
    }

    public(friend) entry fun decide_stop(arg0: &mut ReefViolations, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: 0x2::object::ID, arg3: 0x1::string::String, arg4: vector<u8>, arg5: bool, arg6: 0x1::string::String, arg7: &0x2::clock::Clock, arg8: &0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg8);
        let v1 = 0x2::clock::timestamp_ms(arg7);
        let v2 = StopKey{
            group_id      : arg2,
            bundle_sha256 : arg4,
        };
        rule<StopKey>(arg0, arg1, v2, &arg4, arg3, arg5, arg6, v0, v1);
        let v3 = StopDecided{
            group_id      : arg2,
            bundle_sha256 : arg4,
            stopped       : arg5,
            reason        : arg6,
            by            : v0,
            timestamp     : v1,
        };
        0x2::event::emit_authenticated<StopDecided>(v3);
    }

    public fun decided_by(arg0: &Record) : 0x1::option::Option<address> {
        arg0.decided_by
    }

    public fun evidence_hash(arg0: &Record) : &vector<u8> {
        &arg0.evidence_hash
    }

    public fun first_by(arg0: &Record) : address {
        arg0.first_by
    }

    public fun first_ms(arg0: &Record) : u64 {
        arg0.first_ms
    }

    public fun first_node(arg0: &Record) : u64 {
        arg0.first_node
    }

    public fun has_record(arg0: &ReefViolations, arg1: 0x2::object::ID, arg2: vector<u8>) : bool {
        let v0 = BanKey{
            app_id        : arg1,
            bundle_sha256 : arg2,
        };
        0x2::dynamic_field::exists<BanKey>(&arg0.id, v0)
    }

    public fun has_stop(arg0: &ReefViolations, arg1: 0x2::object::ID, arg2: vector<u8>) : bool {
        let v0 = StopKey{
            group_id      : arg1,
            bundle_sha256 : arg2,
        };
        0x2::dynamic_field::exists<StopKey>(&arg0.id, v0)
    }

    fun in_force<T0: copy + drop + store>(arg0: &0x2::object::UID, arg1: T0) : bool {
        if (!0x2::dynamic_field::exists<T0>(arg0, arg1)) {
            return false
        };
        let v0 = 0x2::dynamic_field::borrow<T0, Record>(arg0, arg1).status;
        v0 == 1 || v0 == 2
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = ReefViolations{
            id      : 0x2::object::new(arg0),
            version : 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::new_min(),
        };
        0x2::transfer::share_object<ReefViolations>(v0);
    }

    public fun is_banned(arg0: &ReefViolations, arg1: 0x2::object::ID, arg2: vector<u8>) : bool {
        let v0 = BanKey{
            app_id        : arg1,
            bundle_sha256 : arg2,
        };
        in_force<BanKey>(&arg0.id, v0)
    }

    public fun is_stopped(arg0: &ReefViolations, arg1: 0x2::object::ID, arg2: vector<u8>) : bool {
        let v0 = StopKey{
            group_id      : arg1,
            bundle_sha256 : arg2,
        };
        in_force<StopKey>(&arg0.id, v0)
    }

    public fun kind(arg0: &Record) : u8 {
        arg0.kind
    }

    public fun kind_error() : u8 {
        4
    }

    public fun kind_fetch() : u8 {
        1
    }

    public fun kind_moderator() : u8 {
        100
    }

    public fun kind_result() : u8 {
        2
    }

    public fun kind_write() : u8 {
        3
    }

    public fun last_ms(arg0: &Record) : u64 {
        arg0.last_ms
    }

    public fun min_version(arg0: &ReefViolations) : u64 {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::min_value(&arg0.version)
    }

    fun note<T0: copy + drop + store>(arg0: &mut 0x2::object::UID, arg1: T0, arg2: 0x1::string::String, arg3: u8, arg4: vector<u8>, arg5: address, arg6: u64, arg7: u64) : bool {
        if (0x2::dynamic_field::exists<T0>(arg0, arg1)) {
            let v0 = 0x2::dynamic_field::borrow_mut<T0, Record>(arg0, arg1);
            v0.reports = v0.reports + 1;
            v0.last_ms = arg7;
            return false
        };
        let v1 = Record{
            status        : 1,
            app_slug      : arg2,
            kind          : arg3,
            evidence_hash : arg4,
            first_by      : arg5,
            first_node    : arg6,
            first_ms      : arg7,
            reports       : 1,
            last_ms       : arg7,
            decided_by    : 0x1::option::none<address>(),
            reason        : 0x1::string::utf8(b""),
        };
        0x2::dynamic_field::add<T0, Record>(arg0, arg1, v1);
        true
    }

    public fun reason(arg0: &Record) : &0x1::string::String {
        &arg0.reason
    }

    public fun record(arg0: &ReefViolations, arg1: 0x2::object::ID, arg2: vector<u8>) : Record {
        let v0 = BanKey{
            app_id        : arg1,
            bundle_sha256 : arg2,
        };
        *0x2::dynamic_field::borrow<BanKey, Record>(&arg0.id, v0)
    }

    public(friend) entry fun report(arg0: &mut ReefViolations, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg2: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp, arg3: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg4: 0x1::string::String, arg5: vector<u8>, arg6: u8, arg7: u8, arg8: vector<u8>, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check_min(&arg0.version);
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::assert_current(arg1);
        let v0 = 0x2::tx_context::sender(arg10);
        assert!(0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::is_trusted(arg1, v0, arg9), 1);
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::app_id(arg3) == 0x1::option::some<0x2::object::ID>(0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp>(arg2)), 8);
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::admits(arg3, arg1, v0, arg9), 9);
        assert!(arg6 == 1 || arg6 == 2, 10);
        assert!(arg7 >= 1 && arg7 <= 4, 5);
        assert!(0x1::vector::length<u8>(&arg5) == 32, 3);
        assert!(0x1::vector::is_empty<u8>(&arg8) || 0x1::vector::length<u8>(&arg8) == 32, 3);
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::has_bundle(arg2, arg4), 4);
        let v1 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::is_attested(arg1, v0);
        if (!v1) {
            let v2 = 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::bundle(arg2, arg4);
            assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::bundle_sha256(&v2) == &arg5, 7);
        };
        let v3 = 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp>(arg2);
        let v4 = 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg3);
        let v5 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::key(arg1, v0);
        let v6 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::key_node(&v5);
        let v7 = 0x2::clock::timestamp_ms(arg9);
        let v8 = false;
        let v9 = false;
        if (v1 && arg6 == 2) {
            let v10 = BanKey{
                app_id        : v3,
                bundle_sha256 : arg5,
            };
            let v11 = &mut arg0.id;
            note<BanKey>(v11, v10, arg4, arg7, arg8, v0, v6, v7);
            v8 = in_force<BanKey>(&arg0.id, v10);
        } else if (v1) {
            let v12 = StopKey{
                group_id      : v4,
                bundle_sha256 : arg5,
            };
            let v13 = &mut arg0.id;
            note<StopKey>(v13, v12, arg4, arg7, arg8, v0, v6, v7);
            v9 = in_force<StopKey>(&arg0.id, v12);
        };
        let v14 = ViolationReported{
            app_id        : v3,
            group_id      : v4,
            scope         : arg6,
            app_slug      : arg4,
            bundle_sha256 : arg5,
            kind          : arg7,
            evidence_hash : arg8,
            enclave       : v0,
            node          : v6,
            attested      : v1,
            banned        : v8,
            stopped       : v9,
            timestamp     : v7,
        };
        0x2::event::emit_authenticated<ViolationReported>(v14);
    }

    public fun reports(arg0: &Record) : u64 {
        arg0.reports
    }

    fun rule<T0: copy + drop + store>(arg0: &mut ReefViolations, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: T0, arg3: &vector<u8>, arg4: 0x1::string::String, arg5: bool, arg6: 0x1::string::String, arg7: address, arg8: u64) : bool {
        assert!(0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::is_moderator(arg1, arg7), 2);
        assert!(0x1::vector::length<u8>(arg3) == 32, 3);
        assert!(0x1::string::length(&arg4) <= 32 && 0x1::string::length(&arg6) <= 500, 6);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check_min(&arg0.version);
        let v0 = if (arg5) {
            2
        } else {
            3
        };
        let v1 = &mut arg0.id;
        if (0x2::dynamic_field::exists<T0>(v1, arg2)) {
            let v2 = 0x2::dynamic_field::borrow_mut<T0, Record>(v1, arg2);
            v2.status = v0;
            v2.decided_by = 0x1::option::some<address>(arg7);
            v2.reason = arg6;
            v2.last_ms = arg8;
            return false
        };
        let v3 = Record{
            status        : v0,
            app_slug      : arg4,
            kind          : 100,
            evidence_hash : b"",
            first_by      : arg7,
            first_node    : 0,
            first_ms      : arg8,
            reports       : 0,
            last_ms       : arg8,
            decided_by    : 0x1::option::some<address>(arg7),
            reason        : arg6,
        };
        0x2::dynamic_field::add<T0, Record>(v1, arg2, v3);
        true
    }

    public fun scope_app() : u8 {
        2
    }

    public fun scope_group() : u8 {
        1
    }

    public fun status(arg0: &Record) : u8 {
        arg0.status
    }

    public fun status_banned() : u8 {
        1
    }

    public fun status_cleared() : u8 {
        3
    }

    public fun status_confirmed() : u8 {
        2
    }

    public fun stop(arg0: &ReefViolations, arg1: 0x2::object::ID, arg2: vector<u8>) : Record {
        let v0 = StopKey{
            group_id      : arg1,
            bundle_sha256 : arg2,
        };
        *0x2::dynamic_field::borrow<StopKey, Record>(&arg0.id, v0)
    }

    // decompiled from Move bytecode v7
}

