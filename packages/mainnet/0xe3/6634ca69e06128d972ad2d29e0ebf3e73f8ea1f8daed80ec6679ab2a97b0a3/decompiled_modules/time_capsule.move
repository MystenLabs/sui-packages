module 0xe36634ca69e06128d972ad2d29e0ebf3e73f8ea1f8daed80ec6679ab2a97b0a3::time_capsule {
    struct TIME_CAPSULE has drop {
        dummy_field: bool,
    }

    struct TimeCapsule has drop {
        dummy_field: bool,
    }

    struct CapsuleLock has key {
        id: 0x2::object::UID,
        seal_id: vector<u8>,
        unlock_ms: u64,
        ciphertext_sha256: vector<u8>,
        room_index: u8,
        created_ms: u64,
    }

    struct CapsuleLocked has copy, drop {
        capsule_id: 0x2::object::ID,
        seal_id: vector<u8>,
        unlock_ms: u64,
        ciphertext_sha256: vector<u8>,
        room_index: u8,
        created_ms: u64,
    }

    public fun build_seal_id(arg0: u64, arg1: vector<u8>) : vector<u8> {
        assert!(arg0 > 0, 2);
        assert!(0x1::vector::length<u8>(&arg1) == 16 && has_nonzero_byte(&arg1, 0, 16), 1);
        let v0 = x"74633100";
        let v1 = 56;
        loop {
            0x1::vector::push_back<u8>(&mut v0, ((arg0 >> v1 & 255) as u8));
            if (v1 == 0) {
                break
            };
            v1 = v1 - 8;
        };
        0x1::vector::append<u8>(&mut v0, arg1);
        v0
    }

    public fun capsule_ciphertext_sha256(arg0: &CapsuleLock) : &vector<u8> {
        &arg0.ciphertext_sha256
    }

    public fun capsule_created_ms(arg0: &CapsuleLock) : u64 {
        arg0.created_ms
    }

    public fun capsule_room_index(arg0: &CapsuleLock) : u8 {
        arg0.room_index
    }

    public fun capsule_seal_id(arg0: &CapsuleLock) : &vector<u8> {
        &arg0.seal_id
    }

    public fun capsule_unlock_ms(arg0: &CapsuleLock) : u64 {
        arg0.unlock_ms
    }

    fun has_nonzero_byte(arg0: &vector<u8>, arg1: u64, arg2: u64) : bool {
        while (arg1 < arg2) {
            if (*0x1::vector::borrow<u8>(arg0, arg1) != 0) {
                return true
            };
            arg1 = arg1 + 1;
        };
        false
    }

    fun init(arg0: TIME_CAPSULE, arg1: &mut 0x2::tx_context::TxContext) {
        0x2::package::claim_and_keep<TIME_CAPSULE>(arg0, arg1);
    }

    fun parse_time_locked_id(arg0: &vector<u8>) : u64 {
        assert!(0x1::vector::length<u8>(arg0) == 28, 1);
        let v0 = if (*0x1::vector::borrow<u8>(arg0, 0) == 116) {
            if (*0x1::vector::borrow<u8>(arg0, 1) == 99) {
                if (*0x1::vector::borrow<u8>(arg0, 2) == 49) {
                    *0x1::vector::borrow<u8>(arg0, 3) == 0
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
        let v1 = 0;
        let v2 = 4;
        while (v2 < 12) {
            let v3 = v1 << 8;
            v1 = v3 | (*0x1::vector::borrow<u8>(arg0, v2) as u64);
            v2 = v2 + 1;
        };
        assert!(v1 > 0, 2);
        assert!(has_nonzero_byte(arg0, 12, 28), 1);
        v1
    }

    public fun parse_unlock_ms(arg0: &vector<u8>) : u64 {
        parse_time_locked_id(arg0)
    }

    entry fun seal_approve_capsule(arg0: vector<u8>, arg1: &0x2::clock::Clock, arg2: &CapsuleLock) {
        assert!(arg0 == arg2.seal_id, 4);
        assert!(parse_time_locked_id(&arg0) == arg2.unlock_ms, 4);
        assert!(0x2::clock::timestamp_ms(arg1) >= arg2.unlock_ms, 3);
    }

    entry fun seal_approve_time_locked(arg0: vector<u8>, arg1: &0x2::clock::Clock) {
        assert!(0x2::clock::timestamp_ms(arg1) >= parse_time_locked_id(&arg0), 3);
    }

    entry fun seal_capsule(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg2: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg5: vector<vector<u8>>, arg6: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg7: &0x2::clock::Clock, arg8: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::assert_writer(arg1, arg2, arg3, arg4, arg6, arg7, arg8);
        let v0 = 0x1::vector::length<vector<u8>>(&arg5);
        assert!(v0 > 0 && v0 <= 8, 5);
        let v1 = TimeCapsule{dummy_field: false};
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::insert_all<TimeCapsule>(arg0, v1, arg2, b"capsules", arg5, arg7, arg8);
    }

    entry fun seal_capsule_locked(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg2: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg5: vector<vector<u8>>, arg6: vector<u8>, arg7: vector<u8>, arg8: u8, arg9: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg10: &0x2::clock::Clock, arg11: &mut 0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::assert_writer(arg1, arg2, arg3, arg4, arg9, arg10, arg11);
        assert!(0x1::vector::length<vector<u8>>(&arg5) == 1, 5);
        let v0 = parse_time_locked_id(&arg6);
        let v1 = 0x2::clock::timestamp_ms(arg10);
        assert!(v0 > v1, 6);
        assert!(v0 - v1 <= 315360000000, 7);
        assert!(0x1::vector::length<u8>(&arg7) == 32, 8);
        assert!(arg8 < 32, 9);
        let v2 = TimeCapsule{dummy_field: false};
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::insert_all<TimeCapsule>(arg0, v2, arg2, b"capsules", arg5, arg10, arg11);
        let v3 = 0x2::object::new(arg11);
        let v4 = CapsuleLock{
            id                : v3,
            seal_id           : arg6,
            unlock_ms         : v0,
            ciphertext_sha256 : arg7,
            room_index        : arg8,
            created_ms        : v1,
        };
        let v5 = CapsuleLocked{
            capsule_id        : 0x2::object::uid_to_inner(&v3),
            seal_id           : v4.seal_id,
            unlock_ms         : v0,
            ciphertext_sha256 : v4.ciphertext_sha256,
            room_index        : arg8,
            created_ms        : v1,
        };
        0x2::event::emit<CapsuleLocked>(v5);
        0x2::transfer::share_object<CapsuleLock>(v4);
    }

    // decompiled from Move bytecode v7
}

