module 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams {
    struct TeamsWitness has drop {
        dummy_field: bool,
    }

    struct TeamRegistry has key {
        id: 0x2::object::UID,
        version: u64,
        handles: 0x2::table::Table<0x1::string::String, 0x2::object::ID>,
        team_ids: 0x2::table::Table<0x1::string::String, 0x2::object::ID>,
    }

    struct TeamsMigrated has copy, drop {
        registry_id: 0x2::object::ID,
        old_version: u64,
        new_version: u64,
    }

    public(friend) fun assert_actor_consented(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::AccountAuth) {
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::verify_auth(arg1, arg2);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::assert_not_blacklisted(arg0, 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::owner_address(arg1));
    }

    public fun assert_version(arg0: &TeamRegistry) {
        let v0 = arg0.version;
        assert!(v0 == 1 || v0 == 1 - 1, 33);
    }

    public(friend) fun distribute_earnings(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg1: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko_credits::CreditsStore, arg2: &vector<address>, arg3: &vector<u64>, arg4: vector<u8>, arg5: &mut 0x2::tx_context::TxContext) {
        let v0 = 0;
        while (v0 < 0x1::vector::length<address>(arg2)) {
            let v1 = TeamsWitness{dummy_field: false};
            0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko_credits::mint_and_send_earnings_external<TeamsWitness>(arg0, v1, arg1, *0x1::vector::borrow<u64>(arg3, v0), *0x1::vector::borrow<address>(arg2, v0), 0x1::string::utf8(arg4), arg5);
            v0 = v0 + 1;
        };
    }

    fun handle_key(arg0: &0x1::string::String) : 0x1::string::String {
        let v0 = 0x1::string::as_bytes(arg0);
        let v1 = 0x1::vector::length<u8>(v0);
        assert!(v1 > 0 && v1 <= 32, 35);
        let v2 = b"";
        let v3 = 0;
        while (v3 < v1) {
            let v4 = *0x1::vector::borrow<u8>(v0, v3);
            let v5 = if (v4 >= 65 && v4 <= 90) {
                v4 + 32
            } else {
                v4
            };
            let v6 = if (v5 >= 97 && v5 <= 122) {
                true
            } else if (v5 >= 48 && v5 <= 57) {
                true
            } else if (v5 == 45) {
                true
            } else {
                v5 == 95
            };
            assert!(v6, 35);
            0x1::vector::push_back<u8>(&mut v2, v5);
            v3 = v3 + 1;
        };
        0x1::string::utf8(v2)
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = TeamRegistry{
            id       : 0x2::object::new(arg0),
            version  : 1,
            handles  : 0x2::table::new<0x1::string::String, 0x2::object::ID>(arg0),
            team_ids : 0x2::table::new<0x1::string::String, 0x2::object::ID>(arg0),
        };
        0x2::transfer::share_object<TeamRegistry>(v0);
    }

    public fun migrate(arg0: &mut TeamRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg3: &0x2::tx_context::TxContext) {
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::assert_super_admin(arg2, arg3);
        let v0 = arg0.version;
        assert!(v0 < 1, 34);
        arg0.version = 1;
        let v1 = TeamsWitness{dummy_field: false};
        let v2 = TeamsMigrated{
            registry_id : 0x2::object::id<TeamRegistry>(arg0),
            old_version : v0,
            new_version : 1,
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<TeamsWitness, TeamsMigrated>(arg1, v1, v2);
    }

    public(friend) fun register_team(arg0: &mut TeamRegistry, arg1: &0x1::string::String, arg2: &0x1::string::String, arg3: 0x2::object::ID) {
        let v0 = handle_key(arg1);
        assert!(!0x2::table::contains<0x1::string::String, 0x2::object::ID>(&arg0.handles, v0), 26);
        let v1 = 0x1::string::length(arg2);
        assert!(v1 > 0 && v1 <= 64, 36);
        assert!(!0x2::table::contains<0x1::string::String, 0x2::object::ID>(&arg0.team_ids, *arg2), 0);
        0x2::table::add<0x1::string::String, 0x2::object::ID>(&mut arg0.handles, v0, arg3);
        0x2::table::add<0x1::string::String, 0x2::object::ID>(&mut arg0.team_ids, *arg2, arg3);
    }

    public(friend) fun witness() : TeamsWitness {
        TeamsWitness{dummy_field: false}
    }

    // decompiled from Move bytecode v7
}

