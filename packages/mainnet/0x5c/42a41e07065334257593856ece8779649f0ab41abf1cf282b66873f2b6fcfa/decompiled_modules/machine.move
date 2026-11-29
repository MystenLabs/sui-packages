module 0x5c42a41e07065334257593856ece8779649f0ab41abf1cf282b66873f2b6fcfa::machine {
    struct TuskMachine has store, key {
        id: 0x2::object::UID,
        sigil_name: 0x1::string::String,
        sigil_seed: vector<u8>,
        owner: address,
        rootfs_blob_id: u256,
        state_blob_id: u256,
        snapshot_seq: u64,
        lean_proof_hash: vector<u8>,
        permanent: bool,
        created_epoch: u64,
    }

    struct MachineMinted has copy, drop {
        machine_id: 0x2::object::ID,
        owner: address,
        sigil_name: 0x1::string::String,
        rootfs_blob_id: u256,
        state_blob_id: u256,
        permanent: bool,
        created_epoch: u64,
    }

    struct SnapshotCommitted has copy, drop {
        machine_id: 0x2::object::ID,
        owner: address,
        previous_state_blob_id: u256,
        state_blob_id: u256,
        snapshot_seq: u64,
        lean_proof_hash: vector<u8>,
        epoch: u64,
    }

    struct RootfsUpgraded has copy, drop {
        machine_id: 0x2::object::ID,
        owner: address,
        previous_rootfs_blob_id: u256,
        rootfs_blob_id: u256,
        lean_proof_hash: vector<u8>,
        epoch: u64,
    }

    public fun id(arg0: &TuskMachine) : 0x2::object::ID {
        0x2::object::id<TuskMachine>(arg0)
    }

    public fun commit_snapshot(arg0: &mut TuskMachine, arg1: u256, arg2: vector<u8>, arg3: &0x2::tx_context::TxContext) {
        assert!(arg0.owner == 0x2::tx_context::sender(arg3), 5);
        assert!(arg1 != 0, 4);
        assert!(0x1::vector::length<u8>(&arg2) == 32, 3);
        let v0 = arg0.snapshot_seq + 1;
        arg0.state_blob_id = arg1;
        arg0.snapshot_seq = v0;
        arg0.lean_proof_hash = arg2;
        let v1 = SnapshotCommitted{
            machine_id             : 0x2::object::id<TuskMachine>(arg0),
            owner                  : arg0.owner,
            previous_state_blob_id : arg0.state_blob_id,
            state_blob_id          : arg1,
            snapshot_seq           : v0,
            lean_proof_hash        : arg0.lean_proof_hash,
            epoch                  : 0x2::tx_context::epoch(arg3),
        };
        0x2::event::emit<SnapshotCommitted>(v1);
    }

    entry fun create_machine(arg0: 0x1::string::String, arg1: vector<u8>, arg2: u256, arg3: u256, arg4: vector<u8>, arg5: bool, arg6: &mut 0x2::tx_context::TxContext) {
        let v0 = mint_machine(arg0, arg1, arg2, arg3, arg4, arg5, arg6);
        0x2::transfer::public_transfer<TuskMachine>(v0, 0x2::tx_context::sender(arg6));
    }

    public fun created_epoch(arg0: &TuskMachine) : u64 {
        arg0.created_epoch
    }

    public fun lean_proof_hash(arg0: &TuskMachine) : &vector<u8> {
        &arg0.lean_proof_hash
    }

    public fun mint_machine(arg0: 0x1::string::String, arg1: vector<u8>, arg2: u256, arg3: u256, arg4: vector<u8>, arg5: bool, arg6: &mut 0x2::tx_context::TxContext) : TuskMachine {
        assert!(!0x1::string::is_empty(&arg0), 1);
        assert!(0x1::vector::length<u8>(&arg1) == 32, 2);
        assert!(arg2 != 0 && arg3 != 0, 4);
        assert!(0x1::vector::length<u8>(&arg4) == 32, 3);
        let v0 = 0x2::tx_context::sender(arg6);
        let v1 = 0x2::tx_context::epoch(arg6);
        let v2 = 0x2::object::new(arg6);
        let v3 = MachineMinted{
            machine_id     : 0x2::object::uid_to_inner(&v2),
            owner          : v0,
            sigil_name     : arg0,
            rootfs_blob_id : arg2,
            state_blob_id  : arg3,
            permanent      : arg5,
            created_epoch  : v1,
        };
        0x2::event::emit<MachineMinted>(v3);
        TuskMachine{
            id              : v2,
            sigil_name      : arg0,
            sigil_seed      : arg1,
            owner           : v0,
            rootfs_blob_id  : arg2,
            state_blob_id   : arg3,
            snapshot_seq    : 0,
            lean_proof_hash : arg4,
            permanent       : arg5,
            created_epoch   : v1,
        }
    }

    public fun owner(arg0: &TuskMachine) : address {
        arg0.owner
    }

    public fun permanent(arg0: &TuskMachine) : bool {
        arg0.permanent
    }

    public fun rootfs_blob_id(arg0: &TuskMachine) : u256 {
        arg0.rootfs_blob_id
    }

    public fun sigil_name(arg0: &TuskMachine) : &0x1::string::String {
        &arg0.sigil_name
    }

    public fun sigil_seed(arg0: &TuskMachine) : &vector<u8> {
        &arg0.sigil_seed
    }

    public fun snapshot_seq(arg0: &TuskMachine) : u64 {
        arg0.snapshot_seq
    }

    public fun state_blob_id(arg0: &TuskMachine) : u256 {
        arg0.state_blob_id
    }

    public fun transfer_machine(arg0: TuskMachine, arg1: address, arg2: &0x2::tx_context::TxContext) {
        assert!(arg0.owner == 0x2::tx_context::sender(arg2), 5);
        assert!(arg1 != @0x0, 7);
        arg0.owner = arg1;
        0x2::transfer::public_transfer<TuskMachine>(arg0, arg1);
    }

    public fun upgrade_rootfs(arg0: &mut TuskMachine, arg1: u256, arg2: vector<u8>, arg3: &0x2::tx_context::TxContext) {
        assert!(arg0.owner == 0x2::tx_context::sender(arg3), 5);
        assert!(arg1 != 0, 4);
        assert!(arg1 != arg0.rootfs_blob_id, 6);
        assert!(0x1::vector::length<u8>(&arg2) == 32, 3);
        arg0.rootfs_blob_id = arg1;
        arg0.lean_proof_hash = arg2;
        let v0 = RootfsUpgraded{
            machine_id              : 0x2::object::id<TuskMachine>(arg0),
            owner                   : arg0.owner,
            previous_rootfs_blob_id : arg0.rootfs_blob_id,
            rootfs_blob_id          : arg1,
            lean_proof_hash         : arg0.lean_proof_hash,
            epoch                   : 0x2::tx_context::epoch(arg3),
        };
        0x2::event::emit<RootfsUpgraded>(v0);
    }

    // decompiled from Move bytecode v7
}

