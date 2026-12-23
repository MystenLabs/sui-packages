module 0xb110f8a3126e35014970fabffea775078d5da369d2a23cddc52eb93885c3689e::upgrade_gate {
    struct Gate has key {
        id: 0x2::object::UID,
        cap: 0x1::option::Option<0x2::package::UpgradeCap>,
        deployer: address,
        digest: vector<u8>,
        generation: u64,
        chain_id: vector<u8>,
    }

    struct GateUsed has copy, drop {
        action: vector<u8>,
        generation: u64,
        next_key_digest: vector<u8>,
    }

    struct PendingKey has copy, drop, store {
        dummy_field: bool,
    }

    struct Pending has drop, store {
        action: vector<u8>,
        ready_at_ms: u64,
    }

    struct GateProposed has copy, drop {
        action: vector<u8>,
        ready_at_ms: u64,
    }

    struct GateExecuted has copy, drop {
        action: vector<u8>,
    }

    struct GateCancelled has copy, drop {
        action: vector<u8>,
    }

    public fun attestor_action(arg0: address) : vector<u8> {
        let v0 = b"attestor|";
        0x1::vector::append<u8>(&mut v0, 0x2::address::to_bytes(arg0));
        v0
    }

    public fun authorize(arg0: &mut Gate, arg1: u8, arg2: vector<u8>, arg3: vector<u8>, arg4: vector<u8>, arg5: vector<u8>, arg6: vector<u8>, arg7: &0x2::tx_context::TxContext) : 0x2::package::UpgradeTicket {
        abort 5
    }

    public fun authorize_after_delay(arg0: &mut Gate, arg1: u8, arg2: vector<u8>, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) : 0x2::package::UpgradeTicket {
        take_ready(arg0, upgrade_action(arg1, arg2), arg3, arg4);
        0x2::package::authorize_upgrade(0x1::option::borrow_mut<0x2::package::UpgradeCap>(&mut arg0.cap), arg1, arg2)
    }

    public fun cancel(arg0: &mut Gate, arg1: vector<u8>, arg2: vector<u8>, arg3: vector<u8>, arg4: vector<u8>, arg5: &0x2::tx_context::TxContext) {
        let v0 = PendingKey{dummy_field: false};
        assert!(0x2::dynamic_field::exists<PendingKey>(&arg0.id, v0), 7);
        let v1 = PendingKey{dummy_field: false};
        let v2 = 0x2::dynamic_field::borrow<PendingKey, Pending>(&arg0.id, v1).action;
        let v3 = b"cancel|";
        0x1::vector::append<u8>(&mut v3, v2);
        check(arg0, v3, arg1, arg2, arg3, arg4, arg5);
        let v4 = PendingKey{dummy_field: false};
        0x2::dynamic_field::remove<PendingKey, Pending>(&mut arg0.id, v4);
        let v5 = GateCancelled{action: v2};
        0x2::event::emit<GateCancelled>(v5);
    }

    fun check(arg0: &mut Gate, arg1: vector<u8>, arg2: vector<u8>, arg3: vector<u8>, arg4: vector<u8>, arg5: vector<u8>, arg6: &0x2::tx_context::TxContext) {
        assert!(0x1::option::is_some<0x2::package::UpgradeCap>(&arg0.cap), 4);
        assert!(0x2::tx_context::sender(arg6) == arg0.deployer, 1);
        assert!(0x1::vector::length<u8>(&arg2) == 32, 3);
        let v0 = message(arg0, arg1, arg2);
        0x1::vector::append<u8>(&mut arg3, arg4);
        assert!(0xb110f8a3126e35014970fabffea775078d5da369d2a23cddc52eb93885c3689e::lane_vault::verify_lamport(&arg0.digest, &v0, &arg3, &arg5), 2);
        let v1 = GateUsed{
            action          : arg1,
            generation      : arg0.generation,
            next_key_digest : arg2,
        };
        0x2::event::emit<GateUsed>(v1);
        arg0.digest = arg2;
        arg0.generation = arg0.generation + 1;
    }

    public fun commit(arg0: &mut Gate, arg1: 0x2::package::UpgradeReceipt) {
        0x2::package::commit_upgrade(0x1::option::borrow_mut<0x2::package::UpgradeCap>(&mut arg0.cap), arg1);
    }

    public fun create(arg0: 0x2::package::UpgradeCap, arg1: address, arg2: vector<u8>, arg3: vector<u8>, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(0x1::vector::length<u8>(&arg2) == 32 && 0x1::vector::length<u8>(&arg3) == 32, 3);
        let v0 = Gate{
            id         : 0x2::object::new(arg4),
            cap        : 0x1::option::some<0x2::package::UpgradeCap>(arg0),
            deployer   : arg1,
            digest     : arg2,
            generation : 0,
            chain_id   : arg3,
        };
        0x2::transfer::share_object<Gate>(v0);
    }

    public fun deployer_action(arg0: address) : vector<u8> {
        let v0 = b"deployer|";
        0x1::vector::append<u8>(&mut v0, 0x2::address::to_bytes(arg0));
        v0
    }

    public fun lock_forever(arg0: &mut Gate, arg1: vector<u8>, arg2: vector<u8>, arg3: vector<u8>, arg4: vector<u8>, arg5: &0x2::tx_context::TxContext) {
        abort 5
    }

    public fun lock_forever_after_delay(arg0: &mut Gate, arg1: &0x2::clock::Clock, arg2: &0x2::tx_context::TxContext) {
        take_ready(arg0, b"lock_forever", arg1, arg2);
        0x2::package::make_immutable(0x1::option::extract<0x2::package::UpgradeCap>(&mut arg0.cap));
    }

    public fun message(arg0: &Gate, arg1: vector<u8>, arg2: vector<u8>) : vector<u8> {
        let v0 = 0x2::package::upgrade_package(0x1::option::borrow<0x2::package::UpgradeCap>(&arg0.cap));
        let v1 = b"POLARIS_UPGRADE_GATE_V1|";
        0x1::vector::append<u8>(&mut v1, arg0.chain_id);
        let v2 = 0x2::object::id<Gate>(arg0);
        0x1::vector::append<u8>(&mut v1, 0x1::hash::sha2_256(0x2::object::id_to_bytes(&v2)));
        0x1::vector::append<u8>(&mut v1, 0x1::hash::sha2_256(0x2::object::id_to_bytes(&v0)));
        0x1::vector::append<u8>(&mut v1, 0x1::hash::sha2_256(arg1));
        0x1::vector::append<u8>(&mut v1, arg2);
        0x1::vector::append<u8>(&mut v1, u64_be(arg0.generation));
        0x1::hash::sha2_256(v1)
    }

    public fun pending(arg0: &Gate) : (bool, vector<u8>, u64) {
        let v0 = PendingKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<PendingKey>(&arg0.id, v0)) {
            return (false, b"", 0)
        };
        let v1 = PendingKey{dummy_field: false};
        let v2 = 0x2::dynamic_field::borrow<PendingKey, Pending>(&arg0.id, v1);
        (true, v2.action, v2.ready_at_ms)
    }

    public fun propose(arg0: &mut Gate, arg1: vector<u8>, arg2: vector<u8>, arg3: vector<u8>, arg4: vector<u8>, arg5: vector<u8>, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        let v0 = PendingKey{dummy_field: false};
        assert!(!0x2::dynamic_field::exists<PendingKey>(&arg0.id, v0), 6);
        check(arg0, arg1, arg2, arg3, arg4, arg5, arg7);
        let v1 = 0x2::clock::timestamp_ms(arg6) + 86400000;
        let v2 = PendingKey{dummy_field: false};
        let v3 = Pending{
            action      : arg1,
            ready_at_ms : v1,
        };
        0x2::dynamic_field::add<PendingKey, Pending>(&mut arg0.id, v2, v3);
        let v4 = GateProposed{
            action      : arg1,
            ready_at_ms : v1,
        };
        0x2::event::emit<GateProposed>(v4);
    }

    public fun propose_attestor(arg0: &mut Gate, arg1: &mut 0xb110f8a3126e35014970fabffea775078d5da369d2a23cddc52eb93885c3689e::lane_vault::Lane, arg2: address, arg3: vector<u8>, arg4: vector<u8>, arg5: vector<u8>, arg6: vector<u8>, arg7: &0x2::clock::Clock, arg8: &0x2::tx_context::TxContext) {
        check(arg0, attestor_action(arg2), arg3, arg4, arg5, arg6, arg8);
        0xb110f8a3126e35014970fabffea775078d5da369d2a23cddc52eb93885c3689e::lane_vault::set_pending_attestor(arg1, arg2, 0x2::clock::timestamp_ms(arg7));
    }

    public fun set_deployer(arg0: &mut Gate, arg1: address, arg2: vector<u8>, arg3: vector<u8>, arg4: vector<u8>, arg5: vector<u8>, arg6: &0x2::tx_context::TxContext) {
        check(arg0, deployer_action(arg1), arg2, arg3, arg4, arg5, arg6);
        arg0.deployer = arg1;
    }

    public fun state(arg0: &Gate) : (address, vector<u8>, u64, bool) {
        (arg0.deployer, arg0.digest, arg0.generation, 0x1::option::is_some<0x2::package::UpgradeCap>(&arg0.cap))
    }

    fun take_ready(arg0: &mut Gate, arg1: vector<u8>, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) {
        assert!(0x1::option::is_some<0x2::package::UpgradeCap>(&arg0.cap), 4);
        assert!(0x2::tx_context::sender(arg3) == arg0.deployer, 1);
        let v0 = PendingKey{dummy_field: false};
        assert!(0x2::dynamic_field::exists<PendingKey>(&arg0.id, v0), 7);
        let v1 = PendingKey{dummy_field: false};
        let v2 = 0x2::dynamic_field::borrow<PendingKey, Pending>(&arg0.id, v1);
        assert!(v2.action == arg1, 7);
        assert!(0x2::clock::timestamp_ms(arg2) >= v2.ready_at_ms, 8);
        let v3 = PendingKey{dummy_field: false};
        0x2::dynamic_field::remove<PendingKey, Pending>(&mut arg0.id, v3);
        let v4 = GateExecuted{action: arg1};
        0x2::event::emit<GateExecuted>(v4);
    }

    fun u64_be(arg0: u64) : vector<u8> {
        let v0 = 0x1::vector::empty<u8>();
        let v1 = 0;
        while (v1 < 8) {
            0x1::vector::push_back<u8>(&mut v0, ((arg0 >> ((56 - 8 * v1) as u8) & 255) as u8));
            v1 = v1 + 1;
        };
        v0
    }

    public fun upgrade_action(arg0: u8, arg1: vector<u8>) : vector<u8> {
        let v0 = b"upgrade|";
        0x1::vector::push_back<u8>(&mut v0, arg0);
        0x1::vector::append<u8>(&mut v0, arg1);
        v0
    }

    // decompiled from Move bytecode v7
}

