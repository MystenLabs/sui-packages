module 0x5c42a41e07065334257593856ece8779649f0ab41abf1cf282b66873f2b6fcfa::computer_nft {
    struct COMPUTER_NFT has drop {
        dummy_field: bool,
    }

    struct ComputerTreasury has key {
        id: 0x2::object::UID,
        walrus_endowment_balance: 0x2::balance::Balance<0x2::sui::SUI>,
        gas_reserve_balance: 0x2::balance::Balance<0x2::sui::SUI>,
        protocol_balance: 0x2::balance::Balance<0x2::sui::SUI>,
        total_minted: u64,
        admin: address,
    }

    struct WalrusComputer has store, key {
        id: 0x2::object::UID,
        serial_number: u64,
        name: 0x1::string::String,
        art_seed: vector<u8>,
        manifest_blob_id: vector<u8>,
        key_epoch: u64,
        key_commitment: vector<u8>,
        storage_quota_bytes: u64,
        storage_used_bytes: u64,
        endowment_mist: u64,
        gas_reserve_mist: u64,
        bound_agent_signer: 0x1::option::Option<0x2::object::ID>,
        created_ms: u64,
        updated_ms: u64,
    }

    struct ComputerMinted has copy, drop {
        computer_id: 0x2::object::ID,
        serial_number: u64,
        minter: address,
        name: 0x1::string::String,
        manifest_blob_id: vector<u8>,
        key_epoch: u64,
        key_commitment: vector<u8>,
        storage_quota_bytes: u64,
        created_ms: u64,
    }

    struct StorageUpgraded has copy, drop {
        computer_id: 0x2::object::ID,
        tier: u8,
        added_bytes: u64,
        new_quota_bytes: u64,
        paid_mist: u64,
        updated_ms: u64,
    }

    struct ManifestUpdated has copy, drop {
        computer_id: 0x2::object::ID,
        manifest_blob_id: vector<u8>,
        storage_used_bytes: u64,
        key_epoch: u64,
        updated_ms: u64,
    }

    struct ComputerReencrypted has copy, drop {
        computer_id: 0x2::object::ID,
        old_key_epoch: u64,
        new_key_epoch: u64,
        manifest_blob_id: vector<u8>,
        key_commitment: vector<u8>,
        updated_ms: u64,
    }

    struct AgentSignerBound has copy, drop {
        computer_id: 0x2::object::ID,
        signer_id: 0x2::object::ID,
        updated_ms: u64,
    }

    struct TreasuryWithdrawn has copy, drop {
        bucket: u8,
        amount_mist: u64,
        admin: address,
    }

    public fun id(arg0: &WalrusComputer) : 0x2::object::ID {
        0x2::object::id<WalrusComputer>(arg0)
    }

    public fun admin(arg0: &ComputerTreasury) : address {
        arg0.admin
    }

    public fun art_seed(arg0: &WalrusComputer) : &vector<u8> {
        &arg0.art_seed
    }

    public fun bind_agent_signer(arg0: &mut WalrusComputer, arg1: 0x2::object::ID, arg2: &0x2::clock::Clock) {
        let v0 = 0x2::clock::timestamp_ms(arg2);
        arg0.bound_agent_signer = 0x1::option::some<0x2::object::ID>(arg1);
        arg0.updated_ms = v0;
        let v1 = AgentSignerBound{
            computer_id : 0x2::object::id<WalrusComputer>(arg0),
            signer_id   : arg1,
            updated_ms  : v0,
        };
        0x2::event::emit<AgentSignerBound>(v1);
    }

    public fun bound_agent_signer(arg0: &WalrusComputer) : 0x1::option::Option<0x2::object::ID> {
        arg0.bound_agent_signer
    }

    public fun buy_storage(arg0: &mut WalrusComputer, arg1: &mut ComputerTreasury, arg2: 0x2::coin::Coin<0x2::sui::SUI>, arg3: u8, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = tier_spec(arg3);
        assert!(0x2::coin::value<0x2::sui::SUI>(&arg2) >= v1, 1);
        0x2::balance::join<0x2::sui::SUI>(&mut arg1.walrus_endowment_balance, 0x2::coin::into_balance<0x2::sui::SUI>(0x2::coin::split<0x2::sui::SUI>(&mut arg2, v1, arg5)));
        if (0x2::coin::value<0x2::sui::SUI>(&arg2) > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(arg2, 0x2::tx_context::sender(arg5));
        } else {
            0x2::coin::destroy_zero<0x2::sui::SUI>(arg2);
        };
        let v2 = 0x2::clock::timestamp_ms(arg4);
        arg0.storage_quota_bytes = arg0.storage_quota_bytes + v0;
        arg0.endowment_mist = arg0.endowment_mist + v1;
        arg0.updated_ms = v2;
        let v3 = StorageUpgraded{
            computer_id     : 0x2::object::id<WalrusComputer>(arg0),
            tier            : arg3,
            added_bytes     : v0,
            new_quota_bytes : arg0.storage_quota_bytes,
            paid_mist       : v1,
            updated_ms      : v2,
        };
        0x2::event::emit<StorageUpgraded>(v3);
    }

    public fun created_ms(arg0: &WalrusComputer) : u64 {
        arg0.created_ms
    }

    public fun default_storage_quota_bytes() : u64 {
        104857600
    }

    public fun endowment_mist(arg0: &WalrusComputer) : u64 {
        arg0.endowment_mist
    }

    public fun gas_reserve_balance(arg0: &ComputerTreasury) : u64 {
        0x2::balance::value<0x2::sui::SUI>(&arg0.gas_reserve_balance)
    }

    public fun gas_reserve_mist(arg0: &WalrusComputer) : u64 {
        arg0.gas_reserve_mist
    }

    public fun gas_reserve_mist_default() : u64 {
        1500000000
    }

    fun init(arg0: COMPUTER_NFT, arg1: &mut 0x2::tx_context::TxContext) {
        0x2::transfer::public_transfer<0x2::package::Publisher>(0x2::package::claim<COMPUTER_NFT>(arg0, arg1), 0x2::tx_context::sender(arg1));
        let v0 = ComputerTreasury{
            id                       : 0x2::object::new(arg1),
            walrus_endowment_balance : 0x2::balance::zero<0x2::sui::SUI>(),
            gas_reserve_balance      : 0x2::balance::zero<0x2::sui::SUI>(),
            protocol_balance         : 0x2::balance::zero<0x2::sui::SUI>(),
            total_minted             : 0,
            admin                    : 0x2::tx_context::sender(arg1),
        };
        0x2::transfer::share_object<ComputerTreasury>(v0);
    }

    public fun key_commitment(arg0: &WalrusComputer) : &vector<u8> {
        &arg0.key_commitment
    }

    public fun key_epoch(arg0: &WalrusComputer) : u64 {
        arg0.key_epoch
    }

    public fun manifest_blob_id(arg0: &WalrusComputer) : &vector<u8> {
        &arg0.manifest_blob_id
    }

    public fun mint_computer(arg0: &mut ComputerTreasury, arg1: 0x2::coin::Coin<0x2::sui::SUI>, arg2: 0x1::string::String, arg3: vector<u8>, arg4: vector<u8>, arg5: vector<u8>, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) : WalrusComputer {
        assert!(!0x1::string::is_empty(&arg2), 4);
        assert!(0x1::vector::length<u8>(&arg3) == 32, 5);
        assert!(!0x1::vector::is_empty<u8>(&arg4), 6);
        assert!(0x1::vector::length<u8>(&arg5) == 32, 7);
        assert!(0x2::coin::value<0x2::sui::SUI>(&arg1) >= 5000000000, 1);
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.walrus_endowment_balance, 0x2::coin::into_balance<0x2::sui::SUI>(0x2::coin::split<0x2::sui::SUI>(&mut arg1, 3000000000, arg7)));
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.gas_reserve_balance, 0x2::coin::into_balance<0x2::sui::SUI>(0x2::coin::split<0x2::sui::SUI>(&mut arg1, 1500000000, arg7)));
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.protocol_balance, 0x2::coin::into_balance<0x2::sui::SUI>(0x2::coin::split<0x2::sui::SUI>(&mut arg1, 500000000, arg7)));
        if (0x2::coin::value<0x2::sui::SUI>(&arg1) > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(arg1, 0x2::tx_context::sender(arg7));
        } else {
            0x2::coin::destroy_zero<0x2::sui::SUI>(arg1);
        };
        arg0.total_minted = arg0.total_minted + 1;
        let v0 = arg0.total_minted;
        let v1 = 0x2::clock::timestamp_ms(arg6);
        let v2 = 0x2::object::new(arg7);
        let v3 = ComputerMinted{
            computer_id         : 0x2::object::uid_to_inner(&v2),
            serial_number       : v0,
            minter              : 0x2::tx_context::sender(arg7),
            name                : arg2,
            manifest_blob_id    : arg4,
            key_epoch           : 1,
            key_commitment      : arg5,
            storage_quota_bytes : 104857600,
            created_ms          : v1,
        };
        0x2::event::emit<ComputerMinted>(v3);
        WalrusComputer{
            id                  : v2,
            serial_number       : v0,
            name                : arg2,
            art_seed            : arg3,
            manifest_blob_id    : arg4,
            key_epoch           : 1,
            key_commitment      : arg5,
            storage_quota_bytes : 104857600,
            storage_used_bytes  : 0,
            endowment_mist      : 3000000000,
            gas_reserve_mist    : 1500000000,
            bound_agent_signer  : 0x1::option::none<0x2::object::ID>(),
            created_ms          : v1,
            updated_ms          : v1,
        }
    }

    public fun mint_price_mist() : u64 {
        5000000000
    }

    public fun name(arg0: &WalrusComputer) : &0x1::string::String {
        &arg0.name
    }

    public fun protocol_balance(arg0: &ComputerTreasury) : u64 {
        0x2::balance::value<0x2::sui::SUI>(&arg0.protocol_balance)
    }

    public fun protocol_fee_mist() : u64 {
        500000000
    }

    public fun reencrypt_computer(arg0: &mut WalrusComputer, arg1: vector<u8>, arg2: vector<u8>, arg3: &0x2::clock::Clock) {
        assert!(!0x1::vector::is_empty<u8>(&arg1), 6);
        assert!(0x1::vector::length<u8>(&arg2) == 32, 7);
        let v0 = arg0.key_epoch;
        let v1 = v0 + 1;
        let v2 = 0x2::clock::timestamp_ms(arg3);
        arg0.key_epoch = v1;
        arg0.manifest_blob_id = arg1;
        arg0.key_commitment = arg2;
        arg0.updated_ms = v2;
        let v3 = ComputerReencrypted{
            computer_id      : 0x2::object::id<WalrusComputer>(arg0),
            old_key_epoch    : v0,
            new_key_epoch    : v1,
            manifest_blob_id : arg0.manifest_blob_id,
            key_commitment   : arg0.key_commitment,
            updated_ms       : v2,
        };
        0x2::event::emit<ComputerReencrypted>(v3);
    }

    public fun rename_computer(arg0: &mut WalrusComputer, arg1: 0x1::string::String, arg2: &0x2::clock::Clock) {
        assert!(!0x1::string::is_empty(&arg1), 4);
        arg0.name = arg1;
        arg0.updated_ms = 0x2::clock::timestamp_ms(arg2);
    }

    entry fun seal_approve(arg0: vector<u8>, arg1: &WalrusComputer, arg2: &0x2::tx_context::TxContext) {
        let v0 = seal_namespace_prefix(arg1);
        let v1 = 0x1::vector::length<u8>(&v0);
        assert!(0x1::vector::length<u8>(&arg0) >= v1, 8);
        let v2 = 0;
        while (v2 < v1) {
            assert!(*0x1::vector::borrow<u8>(&arg0, v2) == *0x1::vector::borrow<u8>(&v0, v2), 8);
            v2 = v2 + 1;
        };
    }

    public fun seal_namespace_prefix(arg0: &WalrusComputer) : vector<u8> {
        let v0 = 0x2::object::id_bytes<WalrusComputer>(arg0);
        let v1 = arg0.key_epoch;
        0x1::vector::push_back<u8>(&mut v0, ((v1 >> 56 & 255) as u8));
        0x1::vector::push_back<u8>(&mut v0, ((v1 >> 48 & 255) as u8));
        0x1::vector::push_back<u8>(&mut v0, ((v1 >> 40 & 255) as u8));
        0x1::vector::push_back<u8>(&mut v0, ((v1 >> 32 & 255) as u8));
        0x1::vector::push_back<u8>(&mut v0, ((v1 >> 24 & 255) as u8));
        0x1::vector::push_back<u8>(&mut v0, ((v1 >> 16 & 255) as u8));
        0x1::vector::push_back<u8>(&mut v0, ((v1 >> 8 & 255) as u8));
        0x1::vector::push_back<u8>(&mut v0, ((v1 & 255) as u8));
        v0
    }

    public fun serial_number(arg0: &WalrusComputer) : u64 {
        arg0.serial_number
    }

    public fun set_admin(arg0: &mut ComputerTreasury, arg1: address, arg2: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg2) == arg0.admin, 9);
        arg0.admin = arg1;
    }

    public fun storage_quota_bytes(arg0: &WalrusComputer) : u64 {
        arg0.storage_quota_bytes
    }

    public fun storage_used_bytes(arg0: &WalrusComputer) : u64 {
        arg0.storage_used_bytes
    }

    fun tier_spec(arg0: u8) : (u64, u64) {
        if (arg0 == 1) {
            (262144000, 1000000000)
        } else if (arg0 == 2) {
            (1073741824, 3000000000)
        } else {
            assert!(arg0 == 3, 2);
            (5368709120, 10000000000)
        }
    }

    public fun total_minted(arg0: &ComputerTreasury) : u64 {
        arg0.total_minted
    }

    public fun update_manifest(arg0: &mut WalrusComputer, arg1: vector<u8>, arg2: u64, arg3: &0x2::clock::Clock) {
        assert!(!0x1::vector::is_empty<u8>(&arg1), 6);
        assert!(arg2 <= arg0.storage_quota_bytes, 3);
        let v0 = 0x2::clock::timestamp_ms(arg3);
        arg0.manifest_blob_id = arg1;
        arg0.storage_used_bytes = arg2;
        arg0.updated_ms = v0;
        let v1 = ManifestUpdated{
            computer_id        : 0x2::object::id<WalrusComputer>(arg0),
            manifest_blob_id   : arg0.manifest_blob_id,
            storage_used_bytes : arg2,
            key_epoch          : arg0.key_epoch,
            updated_ms         : v0,
        };
        0x2::event::emit<ManifestUpdated>(v1);
    }

    public fun updated_ms(arg0: &WalrusComputer) : u64 {
        arg0.updated_ms
    }

    public fun walrus_endowment_balance(arg0: &ComputerTreasury) : u64 {
        0x2::balance::value<0x2::sui::SUI>(&arg0.walrus_endowment_balance)
    }

    public fun walrus_endowment_mist() : u64 {
        3000000000
    }

    public fun withdraw_gas_reserve(arg0: &mut ComputerTreasury, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0x2::sui::SUI> {
        assert!(0x2::tx_context::sender(arg2) == arg0.admin, 9);
        assert!(0x2::balance::value<0x2::sui::SUI>(&arg0.gas_reserve_balance) >= arg1, 10);
        let v0 = TreasuryWithdrawn{
            bucket      : 2,
            amount_mist : arg1,
            admin       : 0x2::tx_context::sender(arg2),
        };
        0x2::event::emit<TreasuryWithdrawn>(v0);
        0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg0.gas_reserve_balance, arg1), arg2)
    }

    public fun withdraw_protocol_fees(arg0: &mut ComputerTreasury, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0x2::sui::SUI> {
        assert!(0x2::tx_context::sender(arg2) == arg0.admin, 9);
        assert!(0x2::balance::value<0x2::sui::SUI>(&arg0.protocol_balance) >= arg1, 10);
        let v0 = TreasuryWithdrawn{
            bucket      : 3,
            amount_mist : arg1,
            admin       : 0x2::tx_context::sender(arg2),
        };
        0x2::event::emit<TreasuryWithdrawn>(v0);
        0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg0.protocol_balance, arg1), arg2)
    }

    public fun withdraw_walrus_endowment(arg0: &mut ComputerTreasury, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0x2::sui::SUI> {
        assert!(0x2::tx_context::sender(arg2) == arg0.admin, 9);
        assert!(0x2::balance::value<0x2::sui::SUI>(&arg0.walrus_endowment_balance) >= arg1, 10);
        let v0 = TreasuryWithdrawn{
            bucket      : 1,
            amount_mist : arg1,
            admin       : 0x2::tx_context::sender(arg2),
        };
        0x2::event::emit<TreasuryWithdrawn>(v0);
        0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg0.walrus_endowment_balance, arg1), arg2)
    }

    // decompiled from Move bytecode v7
}

