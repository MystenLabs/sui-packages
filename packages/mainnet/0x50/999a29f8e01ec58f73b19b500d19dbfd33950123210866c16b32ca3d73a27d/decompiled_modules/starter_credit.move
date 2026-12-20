module 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::starter_credit {
    struct StarterKey has copy, drop, store {
        dummy_field: bool,
    }

    struct StarterSecretKey has copy, drop, store {
        name: vector<u8>,
    }

    struct StarterSecretVersionKey has copy, drop, store {
        name: vector<u8>,
    }

    struct StarterSecret has copy, drop, store {
        version: u64,
        sealed: vector<u8>,
    }

    struct Today has copy, drop, store {
        day: u64,
        granted: u64,
    }

    struct Hold has copy, drop, store {
        mist: u64,
        grants: u64,
        day: u64,
        expires_ms: u64,
    }

    struct Starter has store {
        funds: 0x2::balance::Balance<0x2::sui::SUI>,
        held: u64,
        credit_mist: u64,
        per_tx_mist: u64,
        daily_grants: u64,
        hold_mist: u64,
        hold_grants: u64,
        hold_ttl_ms: u64,
        today: Today,
        spent: 0x2::table::Table<address, u64>,
        holds: 0x2::table::Table<u64, Hold>,
        periods: 0x2::table::Table<u64, u64>,
        starter_slots: 0x2::vec_set::VecSet<u64>,
        invites: 0x2::table::Table<vector<u8>, 0x1::option::Option<address>>,
        bound_accounts: 0x2::table::Table<address, vector<u8>>,
        used_devices: 0x2::table::Table<vector<u8>, address>,
    }

    struct StarterSet has copy, drop {
        credit_mist: u64,
        per_tx_mist: u64,
        daily_grants: u64,
        hold_mist: u64,
        hold_grants: u64,
        hold_ttl_ms: u64,
    }

    struct StarterDeposited has copy, drop {
        from: address,
        amount: u64,
    }

    struct StarterWithdrawn has copy, drop {
        amount: u64,
        to: address,
    }

    struct StarterSlotSet has copy, drop {
        slot: u64,
        allowed: bool,
    }

    struct StarterInvitesAdded has copy, drop {
        hashes: vector<vector<u8>>,
    }

    struct StarterInviteBound has copy, drop {
        slot: u64,
        account: address,
        invite_hash: vector<u8>,
        device_hash: 0x1::option::Option<vector<u8>>,
        timestamp: u64,
    }

    struct StarterAcquired has copy, drop {
        slot: u64,
        mist: u64,
        grants: u64,
        day: u64,
        expires_ms: u64,
    }

    struct StarterReleased has copy, drop {
        slot: u64,
        mist: u64,
        grants: u64,
    }

    struct StarterSettled has copy, drop {
        slot: u64,
        period: u64,
        accounts: vector<address>,
        gas: vector<u64>,
        paid: vector<u64>,
        total_paid: u64,
        unpaid: u64,
        digests_hash: vector<u8>,
    }

    struct StarterSecretSet has copy, drop {
        pool_id: 0x2::object::ID,
        name: vector<u8>,
        version: u64,
    }

    struct StarterSecretRemoved has copy, drop {
        pool_id: 0x2::object::ID,
        name: vector<u8>,
    }

    public fun account_invite(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: address) : 0x1::option::Option<vector<u8>> {
        if (has_starter(arg0) && 0x2::table::contains<address, vector<u8>>(&starter(arg0).bound_accounts, arg1)) {
            0x1::option::some<vector<u8>>(*0x2::table::borrow<address, vector<u8>>(&starter(arg0).bound_accounts, arg1))
        } else {
            0x1::option::none<vector<u8>>()
        }
    }

    fun acquire(arg0: &mut Starter, arg1: u64, arg2: u64, arg3: u64, arg4: u64) : u64 {
        let v0 = arg4 / 86400000;
        roll(arg0, v0);
        end_hold(arg0, arg1, v0);
        let v1 = if (arg0.credit_mist == 0) {
            0
        } else {
            min(arg2, min(arg0.hold_mist, 0x2::balance::value<0x2::sui::SUI>(&arg0.funds) - arg0.held))
        };
        if (v1 == 0) {
            let v2 = StarterAcquired{
                slot       : arg1,
                mist       : 0,
                grants     : 0,
                day        : 0,
                expires_ms : 0,
            };
            0x2::event::emit_authenticated<StarterAcquired>(v2);
            return 0
        };
        let v3 = min(min(arg3, arg0.hold_grants), min(v1, left(arg0.daily_grants, arg0.today.granted)));
        arg0.today.granted = arg0.today.granted + v3;
        arg0.held = arg0.held + v1;
        let v4 = arg4 + arg0.hold_ttl_ms;
        let v5 = Hold{
            mist       : v1,
            grants     : v3,
            day        : v0,
            expires_ms : v4,
        };
        0x2::table::add<u64, Hold>(&mut arg0.holds, arg1, v5);
        let v6 = StarterAcquired{
            slot       : arg1,
            mist       : v1,
            grants     : v3,
            day        : v0,
            expires_ms : v4,
        };
        0x2::event::emit_authenticated<StarterAcquired>(v6);
        v1
    }

    public(friend) entry fun acquire_starter(arg0: &mut 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::station::Stations, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg3: u64, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : u64 {
        let v0 = 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_charge::live_sender(arg0, arg1, arg2, arg5, arg6);
        assert_starter_station(arg0, v0);
        let v1 = starter_mut(arg0, arg6);
        acquire(v1, v0, arg3, arg4, 0x2::clock::timestamp_ms(arg5))
    }

    public(friend) entry fun add_starter_invites(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg1: &mut 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg2: vector<vector<u8>>, arg3: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x1::vector::length<vector<u8>>(&arg2);
        assert!(v0 > 0 && v0 <= 256, 5);
        let v1 = starter_mut(arg1, arg3);
        let v2 = vector[];
        let v3 = 0;
        while (v3 < v0) {
            let v4 = *0x1::vector::borrow<vector<u8>>(&arg2, v3);
            assert!(0x1::vector::length<u8>(&v4) == 32, 13);
            if (!0x2::table::contains<vector<u8>, 0x1::option::Option<address>>(&v1.invites, v4)) {
                0x2::table::add<vector<u8>, 0x1::option::Option<address>>(&mut v1.invites, v4, 0x1::option::none<address>());
                0x1::vector::push_back<vector<u8>>(&mut v2, v4);
            };
            v3 = v3 + 1;
        };
        let v5 = StarterInvitesAdded{hashes: v2};
        0x2::event::emit_authenticated<StarterInvitesAdded>(v5);
    }

    public(friend) entry fun add_starter_slot(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg1: &mut 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg2: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::station::Stations, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::station::assert_current(arg2);
        assert!(arg3 < 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::directory::slot_count(0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::station::dir(arg2)), 19);
        let v0 = starter_mut(arg1, arg4);
        if (!0x2::vec_set::contains<u64>(&v0.starter_slots, &arg3)) {
            0x2::vec_set::insert<u64>(&mut v0.starter_slots, arg3);
        };
        let v1 = StarterSlotSet{
            slot    : arg3,
            allowed : true,
        };
        0x2::event::emit_authenticated<StarterSlotSet>(v1);
    }

    fun assert_current_secret_identity(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: &vector<u8>) {
        let v0 = 0x1::vector::length<u8>(arg1);
        assert!(v0 > 41 && v0 <= 41 + 17, 23);
        let v1 = b"";
        let v2 = 41;
        while (v2 < v0) {
            0x1::vector::push_back<u8>(&mut v1, *0x1::vector::borrow<u8>(arg1, v2));
            v2 = v2 + 1;
        };
        assert!(is_allowed_secret_name(&v1), 23);
        let v3 = 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::uid(arg0);
        let v4 = StarterSecretKey{name: v1};
        assert!(0x2::dynamic_field::exists<StarterSecretKey>(v3, v4), 23);
        let v5 = starter_secret_identity(0x2::object::id<0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool>(arg0), 0x2::dynamic_field::borrow<StarterSecretKey, StarterSecret>(v3, v4).version, v1);
        assert!(&v5 == arg1, 23);
    }

    fun assert_sealed(arg0: &vector<u8>, arg1: &vector<u8>) {
        assert!(0x1::vector::length<u8>(arg0) <= 8192, 21);
        assert!(0x1::vector::length<u8>(arg1) < 128, 21);
        assert!(0x1::vector::length<u8>(arg0) > 34 + 0x1::vector::length<u8>(arg1), 21);
        assert!(*0x1::vector::borrow<u8>(arg0, 0) == 0, 21);
        let v0 = 0x2::address::to_bytes(0x1::type_name::original_id<StarterSecret>());
        let v1 = 0;
        while (v1 < 32) {
            assert!(*0x1::vector::borrow<u8>(arg0, 1 + v1) == *0x1::vector::borrow<u8>(&v0, v1), 21);
            v1 = v1 + 1;
        };
        assert!((*0x1::vector::borrow<u8>(arg0, 33) as u64) == 0x1::vector::length<u8>(arg1), 21);
        let v2 = 0;
        while (v2 < 0x1::vector::length<u8>(arg1)) {
            assert!(*0x1::vector::borrow<u8>(arg0, 34 + v2) == *0x1::vector::borrow<u8>(arg1, v2), 21);
            v2 = v2 + 1;
        };
        assert_sealed_body(*arg0);
    }

    fun assert_sealed_body(arg0: vector<u8>) {
        let v0 = 0x2::bcs::new(arg0);
        0x2::bcs::peel_u8(&mut v0);
        0x2::bcs::peel_address(&mut v0);
        0x2::bcs::peel_vec_u8(&mut v0);
        let v1 = 0x2::bcs::peel_vec_length(&mut v0);
        assert!(v1 >= 1 && v1 < 255, 21);
        let v2 = 0;
        while (v2 < v1) {
            0x2::bcs::peel_address(&mut v0);
            0x2::bcs::peel_u8(&mut v0);
            v2 = v2 + 1;
        };
        let v3 = (0x2::bcs::peel_u8(&mut v0) as u64);
        assert!(v3 >= 1 && v3 <= v1, 21);
        assert!(0x2::bcs::peel_u8(&mut v0) == 0, 21);
        0x2::bcs::peel_address(&mut v0);
        0x2::bcs::peel_address(&mut v0);
        0x2::bcs::peel_address(&mut v0);
        assert!(0x2::bcs::peel_vec_length(&mut v0) == v1, 21);
        v2 = 0;
        while (v2 < v1) {
            0x2::bcs::peel_address(&mut v0);
            v2 = v2 + 1;
        };
        0x2::bcs::peel_address(&mut v0);
        let v4 = 0x2::bcs::peel_u8(&mut v0);
        assert!(v4 == 0 || v4 == 1, 21);
        let v5 = 0x2::bcs::peel_vec_u8(&mut v0);
        let v6 = if (v4 == 0) {
            17
        } else {
            1
        };
        assert!(0x1::vector::length<u8>(&v5) >= v6, 21);
        if (0x2::bcs::peel_bool(&mut v0)) {
            let v7 = 0x2::bcs::peel_vec_u8(&mut v0);
            assert!(0x1::vector::is_empty<u8>(&v7), 21);
        };
        if (v4 == 1) {
            0x2::bcs::peel_address(&mut v0);
        };
        let v8 = 0x2::bcs::into_remainder_bytes(v0);
        assert!(0x1::vector::is_empty<u8>(&v8), 21);
    }

    fun assert_starter_station(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: u64) {
        assert!(0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::is_listed(arg0, arg1), 11);
        assert!(is_starter_slot(arg0, arg1), 12);
    }

    public(friend) entry fun bind_starter_invite(arg0: &mut 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::station::Stations, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg3: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg4: vector<u8>, arg5: address, arg6: 0x1::option::Option<vector<u8>>, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        let v0 = 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_charge::live_sender(arg0, arg1, arg2, arg7, arg8);
        assert_starter_station(arg0, v0);
        assert!(arg5 != @0x0 && 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::is_platform_passkey_account(arg3, arg5), 18);
        assert!(0x1::vector::length<u8>(&arg4) == 32, 13);
        let v1 = starter_mut(arg0, arg8);
        assert!(0x2::table::contains<vector<u8>, 0x1::option::Option<address>>(&v1.invites, arg4), 14);
        assert!(0x1::option::is_none<address>(0x2::table::borrow<vector<u8>, 0x1::option::Option<address>>(&v1.invites, arg4)), 15);
        assert!(!0x2::table::contains<address, vector<u8>>(&v1.bound_accounts, arg5), 16);
        if (0x1::option::is_some<vector<u8>>(&arg6)) {
            let v2 = *0x1::option::borrow<vector<u8>>(&arg6);
            assert!(0x1::vector::length<u8>(&v2) == 32, 13);
            assert!(!0x2::table::contains<vector<u8>, address>(&v1.used_devices, v2), 17);
            0x2::table::add<vector<u8>, address>(&mut v1.used_devices, v2, arg5);
        };
        *0x2::table::borrow_mut<vector<u8>, 0x1::option::Option<address>>(&mut v1.invites, arg4) = 0x1::option::some<address>(arg5);
        0x2::table::add<address, vector<u8>>(&mut v1.bound_accounts, arg5, arg4);
        let v3 = StarterInviteBound{
            slot        : v0,
            account     : arg5,
            invite_hash : arg4,
            device_hash : arg6,
            timestamp   : 0x2::clock::timestamp_ms(arg7),
        };
        0x2::event::emit_authenticated<StarterInviteBound>(v3);
    }

    public(friend) entry fun deposit_starter(arg0: &mut 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: 0x2::coin::Coin<0x2::sui::SUI>, arg2: &mut 0x2::tx_context::TxContext) {
        let v0 = starter_mut(arg0, arg2);
        0x2::balance::join<0x2::sui::SUI>(&mut v0.funds, 0x2::coin::into_balance<0x2::sui::SUI>(arg1));
        let v1 = StarterDeposited{
            from   : 0x2::tx_context::sender(arg2),
            amount : 0x2::coin::value<0x2::sui::SUI>(&arg1),
        };
        0x2::event::emit<StarterDeposited>(v1);
    }

    fun end_hold(arg0: &mut Starter, arg1: u64, arg2: u64) : u64 {
        if (!0x2::table::contains<u64, Hold>(&arg0.holds, arg1)) {
            return 0
        };
        let Hold {
            mist       : v0,
            grants     : v1,
            day        : v2,
            expires_ms : _,
        } = 0x2::table::remove<u64, Hold>(&mut arg0.holds, arg1);
        arg0.held = arg0.held - v0;
        let v4 = if (v2 == arg2 && arg0.today.day == arg2) {
            min(v1, arg0.today.granted)
        } else {
            0
        };
        arg0.today.granted = arg0.today.granted - v4;
        let v5 = StarterReleased{
            slot   : arg1,
            mist   : v0,
            grants : v4,
        };
        0x2::event::emit_authenticated<StarterReleased>(v5);
        v0
    }

    public fun has_invite(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: vector<u8>) : bool {
        has_starter(arg0) && 0x2::table::contains<vector<u8>, 0x1::option::Option<address>>(&starter(arg0).invites, arg1)
    }

    fun has_starter(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool) : bool {
        let v0 = StarterKey{dummy_field: false};
        0x2::dynamic_field::exists<StarterKey>(0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::uid(arg0), v0)
    }

    public fun has_starter_secret(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: vector<u8>) : bool {
        let v0 = StarterSecretKey{name: arg1};
        0x2::dynamic_field::exists<StarterSecretKey>(0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::uid(arg0), v0)
    }

    public fun invite_account(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: vector<u8>) : 0x1::option::Option<address> {
        if (has_starter(arg0) && 0x2::table::contains<vector<u8>, 0x1::option::Option<address>>(&starter(arg0).invites, arg1)) {
            *0x2::table::borrow<vector<u8>, 0x1::option::Option<address>>(&starter(arg0).invites, arg1)
        } else {
            0x1::option::none<address>()
        }
    }

    public fun is_account_bound(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: address) : bool {
        has_starter(arg0) && 0x2::table::contains<address, vector<u8>>(&starter(arg0).bound_accounts, arg1)
    }

    fun is_allowed_secret_name(arg0: &vector<u8>) : bool {
        if (*arg0 == b"turnstile") {
            true
        } else if (*arg0 == b"play_decryption") {
            true
        } else if (*arg0 == b"play_verification") {
            true
        } else {
            *arg0 == b"human_pass"
        }
    }

    public fun is_claimable(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg2: address) : bool {
        is_eligible(arg1, arg2) && is_account_bound(arg0, arg2)
    }

    public fun is_device_used(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: vector<u8>) : bool {
        has_starter(arg0) && 0x2::table::contains<vector<u8>, address>(&starter(arg0).used_devices, arg1)
    }

    public fun is_eligible(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg1: address) : bool {
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::is_platform_passkey_account(arg0, arg1)
    }

    public fun is_invite_unused(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: vector<u8>) : bool {
        if (has_starter(arg0)) {
            if (0x2::table::contains<vector<u8>, 0x1::option::Option<address>>(&starter(arg0).invites, arg1)) {
                0x1::option::is_none<address>(0x2::table::borrow<vector<u8>, 0x1::option::Option<address>>(&starter(arg0).invites, arg1))
            } else {
                false
            }
        } else {
            false
        }
    }

    public fun is_starter_slot(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: u64) : bool {
        has_starter(arg0) && 0x2::vec_set::contains<u64>(&starter(arg0).starter_slots, &arg1)
    }

    fun last_secret_version(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: &vector<u8>) : u64 {
        let v0 = 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::uid(arg0);
        let v1 = StarterSecretVersionKey{name: *arg1};
        if (0x2::dynamic_field::exists<StarterSecretVersionKey>(v0, v1)) {
            *0x2::dynamic_field::borrow<StarterSecretVersionKey, u64>(v0, v1)
        } else {
            0
        }
    }

    fun left(arg0: u64, arg1: u64) : u64 {
        if (arg1 >= arg0) {
            0
        } else {
            arg0 - arg1
        }
    }

    fun min(arg0: u64, arg1: u64) : u64 {
        if (arg0 < arg1) {
            arg0
        } else {
            arg1
        }
    }

    public fun next_starter_secret_identity(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: vector<u8>) : vector<u8> {
        assert!(is_allowed_secret_name(&arg1), 20);
        starter_secret_identity(0x2::object::id<0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool>(arg0), last_secret_version(arg0, &arg1) + 1, arg1)
    }

    public fun next_starter_secret_version(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: vector<u8>) : u64 {
        last_secret_version(arg0, &arg1) + 1
    }

    fun pay(arg0: 0x2::balance::Balance<0x2::sui::SUI>, arg1: address, arg2: &mut 0x2::tx_context::TxContext) {
        if (0x2::balance::value<0x2::sui::SUI>(&arg0) > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(arg0, arg2), arg1);
        } else {
            0x2::balance::destroy_zero<0x2::sui::SUI>(arg0);
        };
    }

    public(friend) entry fun release_starter(arg0: &mut 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::station::Stations, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg3: u64, arg4: &0x2::clock::Clock) : u64 {
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::assert_current(arg2);
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::station::assert_current(arg1);
        let v0 = 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::uid_mut(arg0);
        let v1 = StarterKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<StarterKey>(v0, v1)) {
            return 0
        };
        let v2 = StarterKey{dummy_field: false};
        let v3 = 0x2::dynamic_field::borrow_mut<StarterKey, Starter>(v0, v2);
        if (!0x2::table::contains<u64, Hold>(&v3.holds, arg3)) {
            return 0
        };
        let v4 = 0x2::clock::timestamp_ms(arg4);
        let v5 = if (v4 >= 0x2::table::borrow<u64, Hold>(&v3.holds, arg3).expires_ms) {
            true
        } else if (!0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::is_listed(arg0, arg3)) {
            true
        } else if (!is_starter_slot(arg0, arg3)) {
            true
        } else if (v3.credit_mist == 0) {
            true
        } else {
            0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_charge::is_dead(arg1, arg2, arg3)
        };
        assert!(v5, 9);
        let v6 = v4 / 86400000;
        roll(v3, v6);
        end_hold(v3, arg3, v6)
    }

    public(friend) entry fun remove_starter_secret(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg1: &mut 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg2: vector<u8>, arg3: &0x2::tx_context::TxContext) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::assert_current(arg1);
        assert!(is_allowed_secret_name(&arg2), 20);
        let v0 = 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::uid_mut(arg1);
        let v1 = StarterSecretKey{name: arg2};
        assert!(0x2::dynamic_field::exists<StarterSecretKey>(v0, v1), 22);
        0x2::dynamic_field::remove<StarterSecretKey, StarterSecret>(v0, v1);
        let v2 = StarterSecretRemoved{
            pool_id : 0x2::object::id<0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool>(arg1),
            name    : arg2,
        };
        0x2::event::emit_authenticated<StarterSecretRemoved>(v2);
    }

    public(friend) entry fun remove_starter_slot(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg1: &mut 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) {
        let v0 = starter_mut(arg1, arg3);
        if (0x2::vec_set::contains<u64>(&v0.starter_slots, &arg2)) {
            0x2::vec_set::remove<u64>(&mut v0.starter_slots, &arg2);
        };
        let v1 = StarterSlotSet{
            slot    : arg2,
            allowed : false,
        };
        0x2::event::emit_authenticated<StarterSlotSet>(v1);
    }

    fun roll(arg0: &mut Starter, arg1: u64) {
        if (arg0.today.day != arg1) {
            let v0 = Today{
                day     : arg1,
                granted : 0,
            };
            arg0.today = v0;
        };
    }

    entry fun seal_approve_starter_secret(arg0: vector<u8>, arg1: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg2: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::station::Stations, arg3: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::providers::Providers, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::assert_current(arg1);
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::station::assert_current(arg2);
        assert_current_secret_identity(arg1, &arg0);
        let v0 = 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_charge::live_sender(arg1, arg2, arg3, arg5, arg6);
        assert!(0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::is_listed(arg1, v0), 11);
        assert!(is_starter_slot(arg1, v0), 12);
        let v1 = 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::directory::slot(0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::station::dir(arg2), v0);
        assert!(0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::providers::is_platform_operator(arg4, 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::directory::slot_operator(&v1)), 24);
    }

    public(friend) entry fun set_starter(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg1: &mut 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: &mut 0x2::tx_context::TxContext) {
        let v0 = if (arg2 <= 500000000) {
            if (arg3 <= 50000000) {
                if (arg4 <= 2000) {
                    if (arg4 * arg2 <= 50000000000) {
                        if (arg5 <= 10000000000) {
                            if (arg6 <= 2000) {
                                arg7 <= 86400000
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
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 1);
        assert!(arg3 <= arg2 && (arg2 == 0 || arg3 > 0 && arg7 > 0), 2);
        let v1 = starter_mut(arg1, arg8);
        v1.credit_mist = arg2;
        v1.per_tx_mist = arg3;
        v1.daily_grants = arg4;
        v1.hold_mist = arg5;
        v1.hold_grants = arg6;
        v1.hold_ttl_ms = arg7;
        let v2 = StarterSet{
            credit_mist  : arg2,
            per_tx_mist  : arg3,
            daily_grants : arg4,
            hold_mist    : arg5,
            hold_grants  : arg6,
            hold_ttl_ms  : arg7,
        };
        0x2::event::emit_authenticated<StarterSet>(v2);
    }

    public(friend) entry fun set_starter_secret(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg1: &mut 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg2: vector<u8>, arg3: vector<u8>, arg4: &0x2::tx_context::TxContext) {
        0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::assert_current(arg1);
        assert!(is_allowed_secret_name(&arg2), 20);
        let v0 = 0x2::object::id<0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool>(arg1);
        let v1 = last_secret_version(arg1, &arg2) + 1;
        let v2 = starter_secret_identity(v0, v1, arg2);
        assert_sealed(&arg3, &v2);
        let v3 = 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::uid_mut(arg1);
        let v4 = StarterSecretVersionKey{name: arg2};
        if (0x2::dynamic_field::exists<StarterSecretVersionKey>(v3, v4)) {
            *0x2::dynamic_field::borrow_mut<StarterSecretVersionKey, u64>(v3, v4) = v1;
        } else {
            0x2::dynamic_field::add<StarterSecretVersionKey, u64>(v3, v4, v1);
        };
        let v5 = StarterSecretKey{name: arg2};
        let v6 = StarterSecret{
            version : v1,
            sealed  : arg3,
        };
        if (0x2::dynamic_field::exists<StarterSecretKey>(v3, v5)) {
            *0x2::dynamic_field::borrow_mut<StarterSecretKey, StarterSecret>(v3, v5) = v6;
        } else {
            0x2::dynamic_field::add<StarterSecretKey, StarterSecret>(v3, v5, v6);
        };
        let v7 = StarterSecretSet{
            pool_id : v0,
            name    : arg2,
            version : v1,
        };
        0x2::event::emit_authenticated<StarterSecretSet>(v7);
    }

    fun settle(arg0: &mut Starter, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg2: u64, arg3: u64, arg4: vector<address>, arg5: vector<u64>, arg6: vector<u8>, arg7: u64) : 0x2::balance::Balance<0x2::sui::SUI> {
        let v0 = arg0.credit_mist;
        assert!(v0 > 0, 10);
        let v1 = 0x1::vector::length<address>(&arg4);
        let v2 = if (v1 > 0) {
            if (v1 <= 64) {
                if (v1 == 0x1::vector::length<u64>(&arg5)) {
                    0x1::vector::length<u8>(&arg6) == 32
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v2, 5);
        let v3 = if (0x2::table::contains<u64, u64>(&arg0.periods, arg2)) {
            *0x2::table::borrow<u64, u64>(&arg0.periods, arg2)
        } else {
            0
        };
        assert!(v3 < 18446744073709551615 && arg3 == v3 + 1, 7);
        if (0x2::table::contains<u64, u64>(&arg0.periods, arg2)) {
            *0x2::table::borrow_mut<u64, u64>(&mut arg0.periods, arg2) = arg3;
        } else {
            0x2::table::add<u64, u64>(&mut arg0.periods, arg2, arg3);
        };
        assert!(0x2::table::contains<u64, Hold>(&arg0.holds, arg2) && arg7 < 0x2::table::borrow<u64, Hold>(&arg0.holds, arg2).expires_ms, 8);
        let v4 = *0x2::table::borrow<u64, Hold>(&arg0.holds, arg2);
        let v5 = vector[];
        let v6 = 0;
        let v7 = 0;
        let v8 = 0;
        while (v8 < v1) {
            let v9 = *0x1::vector::borrow<address>(&arg4, v8);
            let v10 = *0x1::vector::borrow<u64>(&arg5, v8);
            assert!(v10 > 0 && v10 <= 50000000, 6);
            v6 = v6 + v10;
            let v11 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::is_platform_passkey_account(arg1, v9) && 0x2::table::contains<address, vector<u8>>(&arg0.bound_accounts, v9);
            let v12 = if (v11) {
                if (!0x2::table::contains<address, u64>(&arg0.spent, v9)) {
                    if (v4.day == arg7 / 86400000) {
                        if (v4.grants > 0) {
                            v4.mist > 0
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
            if (v12) {
                v4.grants = v4.grants - 1;
                0x2::table::add<address, u64>(&mut arg0.spent, v9, 0);
            };
            let v13 = if (v11 && 0x2::table::contains<address, u64>(&arg0.spent, v9)) {
                let v14 = 0x2::table::borrow_mut<address, u64>(&mut arg0.spent, v9);
                let v15 = min(min(v10, arg0.per_tx_mist), min(left(v0, *v14), v4.mist));
                *v14 = *v14 + v15;
                v15
            } else {
                0
            };
            v4.mist = v4.mist - v13;
            v7 = v7 + v13;
            0x1::vector::push_back<u64>(&mut v5, v13);
            v8 = v8 + 1;
        };
        *0x2::table::borrow_mut<u64, Hold>(&mut arg0.holds, arg2) = v4;
        arg0.held = arg0.held - v7;
        let v16 = StarterSettled{
            slot         : arg2,
            period       : arg3,
            accounts     : arg4,
            gas          : arg5,
            paid         : v5,
            total_paid   : v7,
            unpaid       : v6 - v7,
            digests_hash : arg6,
        };
        0x2::event::emit_authenticated<StarterSettled>(v16);
        0x2::balance::split<0x2::sui::SUI>(&mut arg0.funds, v7)
    }

    public(friend) entry fun settle_starter(arg0: &mut 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::station::Stations, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg3: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg4: u64, arg5: vector<address>, arg6: vector<u64>, arg7: vector<u8>, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) {
        let v0 = 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_charge::live_sender(arg0, arg1, arg2, arg8, arg9);
        assert_starter_station(arg0, v0);
        let v1 = starter_mut(arg0, arg9);
        let v2 = settle(v1, arg3, v0, arg4, arg5, arg6, arg7, 0x2::clock::timestamp_ms(arg8));
        let v3 = 0x2::tx_context::sender(arg9);
        pay(v2, v3, arg9);
    }

    fun starter(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool) : &Starter {
        let v0 = StarterKey{dummy_field: false};
        0x2::dynamic_field::borrow<StarterKey, Starter>(0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::uid(arg0), v0)
    }

    public fun starter_free(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool) : u64 {
        starter_funds(arg0) - starter_held(arg0)
    }

    public fun starter_funds(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool) : u64 {
        if (has_starter(arg0)) {
            0x2::balance::value<0x2::sui::SUI>(&starter(arg0).funds)
        } else {
            0
        }
    }

    public fun starter_grants_left_today(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: &0x2::clock::Clock) : u64 {
        if (!has_starter(arg0)) {
            return 0
        };
        let v0 = starter(arg0);
        if (v0.credit_mist == 0) {
            return 0
        };
        let v1 = if (v0.today.day == 0x2::clock::timestamp_ms(arg1) / 86400000) {
            v0.today.granted
        } else {
            0
        };
        left(v0.daily_grants, v1)
    }

    public fun starter_held(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool) : u64 {
        if (has_starter(arg0)) {
            starter(arg0).held
        } else {
            0
        }
    }

    public fun starter_hold(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: u64) : (u64, u64, u64, u64) {
        if (!has_starter(arg0) || !0x2::table::contains<u64, Hold>(&starter(arg0).holds, arg1)) {
            return (0, 0, 0, 0)
        };
        let v0 = *0x2::table::borrow<u64, Hold>(&starter(arg0).holds, arg1);
        (v0.mist, v0.grants, v0.day, v0.expires_ms)
    }

    public fun starter_last_period(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: u64) : u64 {
        if (has_starter(arg0) && 0x2::table::contains<u64, u64>(&starter(arg0).periods, arg1)) {
            *0x2::table::borrow<u64, u64>(&starter(arg0).periods, arg1)
        } else {
            0
        }
    }

    fun starter_mut(arg0: &mut 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: &mut 0x2::tx_context::TxContext) : &mut Starter {
        let v0 = 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::uid_mut(arg0);
        let v1 = StarterKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<StarterKey>(v0, v1)) {
            let v2 = StarterKey{dummy_field: false};
            let v3 = Today{
                day     : 0,
                granted : 0,
            };
            let v4 = Starter{
                funds          : 0x2::balance::zero<0x2::sui::SUI>(),
                held           : 0,
                credit_mist    : 0,
                per_tx_mist    : 0,
                daily_grants   : 0,
                hold_mist      : 0,
                hold_grants    : 0,
                hold_ttl_ms    : 0,
                today          : v3,
                spent          : 0x2::table::new<address, u64>(arg1),
                holds          : 0x2::table::new<u64, Hold>(arg1),
                periods        : 0x2::table::new<u64, u64>(arg1),
                starter_slots  : 0x2::vec_set::empty<u64>(),
                invites        : 0x2::table::new<vector<u8>, 0x1::option::Option<address>>(arg1),
                bound_accounts : 0x2::table::new<address, vector<u8>>(arg1),
                used_devices   : 0x2::table::new<vector<u8>, address>(arg1),
            };
            0x2::dynamic_field::add<StarterKey, Starter>(v0, v2, v4);
        };
        let v5 = StarterKey{dummy_field: false};
        0x2::dynamic_field::borrow_mut<StarterKey, Starter>(v0, v5)
    }

    public fun starter_room(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: address) : u64 {
        if (!has_starter(arg0)) {
            return 0
        };
        let v0 = starter(arg0);
        let v1 = if (0x2::table::contains<address, u64>(&v0.spent, arg1)) {
            *0x2::table::borrow<address, u64>(&v0.spent, arg1)
        } else {
            0
        };
        left(v0.credit_mist, v1)
    }

    public fun starter_secret_identity(arg0: 0x2::object::ID, arg1: u64, arg2: vector<u8>) : vector<u8> {
        let v0 = 0x1::vector::empty<u8>();
        0x1::vector::push_back<u8>(&mut v0, 1);
        0x1::vector::append<u8>(&mut v0, 0x2::object::id_to_bytes(&arg0));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<u64>(&arg1));
        0x1::vector::append<u8>(&mut v0, arg2);
        v0
    }

    public fun starter_secret_last_version(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: vector<u8>) : u64 {
        last_secret_version(arg0, &arg1)
    }

    public fun starter_secret_scope() : u8 {
        1
    }

    public fun starter_secret_sealed(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: vector<u8>) : 0x1::option::Option<vector<u8>> {
        let v0 = 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::uid(arg0);
        let v1 = StarterSecretKey{name: arg1};
        if (0x2::dynamic_field::exists<StarterSecretKey>(v0, v1)) {
            0x1::option::some<vector<u8>>(0x2::dynamic_field::borrow<StarterSecretKey, StarterSecret>(v0, v1).sealed)
        } else {
            0x1::option::none<vector<u8>>()
        }
    }

    public fun starter_secret_version(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: vector<u8>) : u64 {
        let v0 = 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::uid(arg0);
        let v1 = StarterSecretKey{name: arg1};
        if (0x2::dynamic_field::exists<StarterSecretKey>(v0, v1)) {
            0x2::dynamic_field::borrow<StarterSecretKey, StarterSecret>(v0, v1).version
        } else {
            0
        }
    }

    public fun starter_settings(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool) : (u64, u64, u64, u64, u64, u64) {
        if (!has_starter(arg0)) {
            return (0, 0, 0, 0, 0, 0)
        };
        let v0 = starter(arg0);
        (v0.credit_mist, v0.per_tx_mist, v0.daily_grants, v0.hold_mist, v0.hold_grants, v0.hold_ttl_ms)
    }

    public fun starter_slots(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool) : vector<u64> {
        if (has_starter(arg0)) {
            *0x2::vec_set::keys<u64>(&starter(arg0).starter_slots)
        } else {
            vector[]
        }
    }

    public fun starter_spent(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: address) : 0x1::option::Option<u64> {
        if (has_starter(arg0) && 0x2::table::contains<address, u64>(&starter(arg0).spent, arg1)) {
            0x1::option::some<u64>(*0x2::table::borrow<address, u64>(&starter(arg0).spent, arg1))
        } else {
            0x1::option::none<u64>()
        }
    }

    public(friend) entry fun withdraw_starter(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg1: &mut 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg2: u64, arg3: address, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(arg3 != @0x0, 3);
        let v0 = starter_mut(arg1, arg4);
        assert!(arg2 <= 0x2::balance::value<0x2::sui::SUI>(&v0.funds) - v0.held, 4);
        let v1 = StarterWithdrawn{
            amount : arg2,
            to     : arg3,
        };
        0x2::event::emit_authenticated<StarterWithdrawn>(v1);
        0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut v0.funds, arg2), arg4), arg3);
    }

    // decompiled from Move bytecode v7
}

