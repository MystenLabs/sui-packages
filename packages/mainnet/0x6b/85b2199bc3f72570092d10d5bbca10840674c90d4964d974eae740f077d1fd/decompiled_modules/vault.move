module 0x6b85b2199bc3f72570092d10d5bbca10840674c90d4964d974eae740f077d1fd::vault {
    struct VaultCreatedEvent has copy, drop {
        vault_id: address,
        owner: address,
        name: 0x1::string::String,
    }

    struct AgentExecutionEvent has copy, drop {
        vault_id: address,
        nonce: vector<u8>,
        amount: u64,
        recipient: address,
        coin_type: 0x1::string::String,
        amount_spent: u64,
        budget_cap: u64,
        spent_today: u64,
        daily_limit: u64,
        trusted_bypass: bool,
    }

    struct PolicyUpdatedEvent has copy, drop {
        vault_id: address,
        budget_cap: u64,
        daily_limit: u64,
        expiration_ms: u64,
        paused: bool,
    }

    struct PolicyPausedEvent has copy, drop {
        vault_id: address,
        paused: bool,
        owner: address,
    }

    struct CoinPolicyUpdatedEvent has copy, drop {
        vault_id: address,
        coin_type: 0x1::string::String,
        budget_cap: u64,
        daily_limit: u64,
        expiration_ms: u64,
    }

    struct TrustedRecipientUpdatedEvent has copy, drop {
        vault_id: address,
        recipient: address,
        trusted: bool,
        expiration_ms: u64,
    }

    struct VaultTxLinkedEvent has copy, drop {
        vault_id: address,
        protocol: 0x1::string::String,
        action: 0x1::string::String,
        reference: 0x1::string::String,
        executor: address,
    }

    struct VaultDepositEvent has copy, drop {
        vault_id: address,
        coin_type: 0x1::string::String,
        amount: u64,
    }

    struct OwnerWithdrawEvent has copy, drop {
        vault_id: address,
        coin_type: 0x1::string::String,
        amount: u64,
        owner: address,
    }

    struct IdentityHashRotatedEvent has copy, drop {
        vault_id: address,
        owner: address,
        old_identity_hash: vector<u8>,
        new_identity_hash: vector<u8>,
    }

    struct VaultObjectDepositedEvent has copy, drop {
        vault_id: address,
        object_id: 0x2::object::ID,
        object_type: 0x1::string::String,
    }

    struct VaultObjectWithdrawnEvent has copy, drop {
        vault_id: address,
        object_id: 0x2::object::ID,
        object_type: 0x1::string::String,
        recipient: address,
        nonce: vector<u8>,
    }

    struct CoinPolicyKey has copy, drop, store {
        coin_type: 0x1::string::String,
    }

    struct CoinPolicyCap has drop, store {
        budget_cap: u64,
        amount_spent: u64,
        daily_limit: u64,
        spent_today: u64,
        last_reset_timestamp: u64,
        expiration_ms: u64,
    }

    struct TrustedRecipientKey has copy, drop, store {
        recipient: address,
    }

    struct TrustedRecipientEntry has drop, store {
        expiration_ms: u64,
    }

    struct AgentPolicy has drop, store {
        budget_cap: u64,
        amount_spent: u64,
        daily_limit: u64,
        spent_today: u64,
        last_reset_timestamp: u64,
        allow_recipients: vector<address>,
        expiration_ms: u64,
        paused: bool,
    }

    struct Vault has store, key {
        id: 0x2::object::UID,
        name: 0x1::string::String,
        owner: address,
        identity_hash: vector<u8>,
        pvk: 0x2::groth16::PreparedVerifyingKey,
        used_nonces: 0x2::table::Table<vector<u8>, bool>,
        staged_balances: 0x2::bag::Bag,
        active_policy: 0x1::option::Option<AgentPolicy>,
    }

    public fun add_trusted_recipient(arg0: &mut Vault, arg1: address, arg2: u64, arg3: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg3) == arg0.owner, 8);
        upsert_trusted_recipient_internal(arg0, arg1, arg2);
    }

    public fun canonical_coin_key<T0>() : 0x1::string::String {
        0x1::string::from_ascii(0x1::type_name::into_string(0x1::type_name::with_defining_ids<T0>()))
    }

    public fun coin_policy<T0>(arg0: &Vault) : (bool, u64, u64, u64, u64, u64, u64) {
        let v0 = CoinPolicyKey{coin_type: canonical_coin_key<T0>()};
        if (!0x2::dynamic_field::exists<CoinPolicyKey>(&arg0.id, v0)) {
            return (false, 0, 0, 0, 0, 0, 0)
        };
        let v1 = 0x2::dynamic_field::borrow<CoinPolicyKey, CoinPolicyCap>(&arg0.id, v0);
        (true, v1.budget_cap, v1.amount_spent, v1.daily_limit, v1.spent_today, v1.last_reset_timestamp, v1.expiration_ms)
    }

    fun compute_intent_hash_bytes(arg0: &vector<u8>) : vector<u8> {
        let v0 = 0x2::hash::keccak256(arg0);
        let v1 = 0x1::vector::borrow_mut<u8>(&mut v0, 0);
        *v1 = *v1 & 31;
        0x1::vector::reverse<u8>(&mut v0);
        v0
    }

    public fun create_vault(arg0: 0x1::string::String, arg1: address, arg2: vector<u8>, arg3: vector<u8>, arg4: u64, arg5: u64, arg6: vector<address>, arg7: vector<address>, arg8: u64, arg9: &mut 0x2::tx_context::TxContext) : address {
        assert!(arg1 != @0x0 && arg1 != 0x2::tx_context::sender(arg9), 8);
        assert!(0x1::vector::length<u8>(&arg2) == 32, 12);
        let v0 = 0x2::groth16::bn254();
        let v1 = 0x2::object::new(arg9);
        let v2 = 0x2::object::uid_to_address(&v1);
        let v3 = AgentPolicy{
            budget_cap           : arg4,
            amount_spent         : 0,
            daily_limit          : arg5,
            spent_today          : 0,
            last_reset_timestamp : 0,
            allow_recipients     : arg6,
            expiration_ms        : arg8,
            paused               : false,
        };
        let v4 = Vault{
            id              : v1,
            name            : arg0,
            owner           : arg1,
            identity_hash   : arg2,
            pvk             : 0x2::groth16::prepare_verifying_key(&v0, &arg3),
            used_nonces     : 0x2::table::new<vector<u8>, bool>(arg9),
            staged_balances : 0x2::bag::new(arg9),
            active_policy   : 0x1::option::some<AgentPolicy>(v3),
        };
        let v5 = 0;
        while (v5 < 0x1::vector::length<address>(&arg7)) {
            let v6 = *0x1::vector::borrow<address>(&arg7, v5);
            if (v6 != @0x0) {
                let v7 = &mut v4;
                upsert_trusted_recipient_internal(v7, v6, 0);
            };
            v5 = v5 + 1;
        };
        let v8 = VaultCreatedEvent{
            vault_id : v2,
            owner    : arg1,
            name     : v4.name,
        };
        0x2::event::emit<VaultCreatedEvent>(v8);
        let v9 = PolicyUpdatedEvent{
            vault_id      : v2,
            budget_cap    : arg4,
            daily_limit   : arg5,
            expiration_ms : arg8,
            paused        : false,
        };
        0x2::event::emit<PolicyUpdatedEvent>(v9);
        0x2::transfer::share_object<Vault>(v4);
        v2
    }

    public fun deposit_coin<T0>(arg0: &mut Vault, arg1: 0x2::coin::Coin<T0>) {
        stage_balance_internal<T0>(arg0, 0x2::coin::into_balance<T0>(arg1));
    }

    fun enforce_rolling_daily_limit(arg0: u64, arg1: &mut u64, arg2: &mut u64, arg3: u64, arg4: u64) {
        if (arg0 > 0) {
            if (*arg2 == 0 || arg4 >= *arg2 + 86400000) {
                *arg1 = 0;
                *arg2 = arg4;
            };
            assert!(*arg1 <= arg0 && arg3 <= arg0 - *arg1, 10);
            *arg1 = *arg1 + arg3;
        };
    }

    public fun identity_hash(arg0: &Vault) : vector<u8> {
        arg0.identity_hash
    }

    public fun is_trusted_recipient(arg0: &Vault, arg1: address, arg2: &0x2::clock::Clock) : bool {
        is_trusted_recipient_internal(arg0, arg1, 0x2::clock::timestamp_ms(arg2))
    }

    fun is_trusted_recipient_internal(arg0: &Vault, arg1: address, arg2: u64) : bool {
        let v0 = TrustedRecipientKey{recipient: arg1};
        if (!0x2::dynamic_field::exists<TrustedRecipientKey>(&arg0.id, v0)) {
            return false
        };
        let v1 = 0x2::dynamic_field::borrow<TrustedRecipientKey, TrustedRecipientEntry>(&arg0.id, v0);
        v1.expiration_ms == 0 || arg2 <= v1.expiration_ms
    }

    public fun link_transaction(arg0: &mut Vault, arg1: 0x1::string::String, arg2: 0x1::string::String, arg3: 0x1::string::String, arg4: &0x2::tx_context::TxContext) {
        let v0 = VaultTxLinkedEvent{
            vault_id  : 0x2::object::uid_to_address(&arg0.id),
            protocol  : arg1,
            action    : arg2,
            reference : arg3,
            executor  : 0x2::tx_context::sender(arg4),
        };
        0x2::event::emit<VaultTxLinkedEvent>(v0);
    }

    public fun object_id_tag(arg0: 0x2::object::ID) : u64 {
        let v0 = 0x2::object::id_to_bytes(&arg0);
        let v1 = 0;
        let v2 = 0;
        while (v2 < 8) {
            v1 = v1 | (*0x1::vector::borrow<u8>(&v0, v2) as u64) << ((v2 * 8) as u8);
            v2 = v2 + 1;
        };
        v1
    }

    public fun owner(arg0: &Vault) : address {
        arg0.owner
    }

    public fun owner_receive_object<T0: store + key>(arg0: &mut Vault, arg1: 0x2::transfer::Receiving<T0>, arg2: &0x2::tx_context::TxContext) : T0 {
        assert!(0x2::tx_context::sender(arg2) == arg0.owner, 8);
        let v0 = 0x2::transfer::public_receive<T0>(&mut arg0.id, arg1);
        let v1 = VaultObjectWithdrawnEvent{
            vault_id    : 0x2::object::uid_to_address(&arg0.id),
            object_id   : 0x2::object::id<T0>(&v0),
            object_type : canonical_coin_key<T0>(),
            recipient   : 0x2::tx_context::sender(arg2),
            nonce       : b"",
        };
        0x2::event::emit<VaultObjectWithdrawnEvent>(v1);
        v0
    }

    public fun owner_withdraw<T0>(arg0: &mut Vault, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        assert!(0x2::tx_context::sender(arg2) == arg0.owner, 8);
        assert!(arg1 > 0, 11);
        let v0 = canonical_coin_key<T0>();
        assert!(0x2::bag::contains<0x1::string::String>(&arg0.staged_balances, v0), 3);
        let v1 = OwnerWithdrawEvent{
            vault_id  : 0x2::object::uid_to_address(&arg0.id),
            coin_type : v0,
            amount    : arg1,
            owner     : arg0.owner,
        };
        0x2::event::emit<OwnerWithdrawEvent>(v1);
        0x2::coin::from_balance<T0>(0x2::balance::split<T0>(0x2::bag::borrow_mut<0x1::string::String, 0x2::balance::Balance<T0>>(&mut arg0.staged_balances, v0), arg1), arg2)
    }

    public fun pause_policy(arg0: &mut Vault, arg1: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg1) == arg0.owner, 8);
        assert!(0x1::option::is_some<AgentPolicy>(&arg0.active_policy), 5);
        0x1::option::borrow_mut<AgentPolicy>(&mut arg0.active_policy).paused = true;
        let v0 = PolicyPausedEvent{
            vault_id : 0x2::object::uid_to_address(&arg0.id),
            paused   : true,
            owner    : arg0.owner,
        };
        0x2::event::emit<PolicyPausedEvent>(v0);
    }

    public fun policy_status(arg0: &Vault) : (bool, bool, u64, u64, u64, u64, u64, u64) {
        if (!0x1::option::is_some<AgentPolicy>(&arg0.active_policy)) {
            return (false, true, 0, 0, 0, 0, 0, 0)
        };
        let v0 = 0x1::option::borrow<AgentPolicy>(&arg0.active_policy);
        (true, v0.paused, v0.budget_cap, v0.amount_spent, v0.daily_limit, v0.spent_today, v0.last_reset_timestamp, v0.expiration_ms)
    }

    public fun receive_coin<T0>(arg0: &mut Vault, arg1: 0x2::transfer::Receiving<0x2::coin::Coin<T0>>) {
        let v0 = 0x2::coin::into_balance<T0>(0x2::transfer::public_receive<0x2::coin::Coin<T0>>(&mut arg0.id, arg1));
        stage_balance_internal<T0>(arg0, v0);
    }

    public fun receive_funds<T0>(arg0: &mut Vault, arg1: u64) {
        assert!(arg1 > 0, 11);
        let v0 = 0x2::balance::redeem_funds<T0>(0x2::balance::withdraw_funds_from_object<T0>(&mut arg0.id, arg1));
        stage_balance_internal<T0>(arg0, v0);
    }

    public fun remove_allow_recipient(arg0: &mut Vault, arg1: address, arg2: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg2) == arg0.owner, 8);
        assert!(0x1::option::is_some<AgentPolicy>(&arg0.active_policy), 5);
        let v0 = 0x1::option::borrow_mut<AgentPolicy>(&mut arg0.active_policy);
        let (v1, v2) = 0x1::vector::index_of<address>(&v0.allow_recipients, &arg1);
        if (v1) {
            0x1::vector::swap_remove<address>(&mut v0.allow_recipients, v2);
        };
    }

    public fun remove_trusted_recipient(arg0: &mut Vault, arg1: address, arg2: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg2) == arg0.owner, 8);
        let v0 = TrustedRecipientKey{recipient: arg1};
        if (0x2::dynamic_field::exists<TrustedRecipientKey>(&arg0.id, v0)) {
            0x2::dynamic_field::remove<TrustedRecipientKey, TrustedRecipientEntry>(&mut arg0.id, v0);
        };
        let v1 = TrustedRecipientUpdatedEvent{
            vault_id      : 0x2::object::uid_to_address(&arg0.id),
            recipient     : arg1,
            trusted       : false,
            expiration_ms : 0,
        };
        0x2::event::emit<TrustedRecipientUpdatedEvent>(v1);
    }

    public fun resume_policy(arg0: &mut Vault, arg1: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg1) == arg0.owner, 8);
        assert!(0x1::option::is_some<AgentPolicy>(&arg0.active_policy), 5);
        0x1::option::borrow_mut<AgentPolicy>(&mut arg0.active_policy).paused = false;
        let v0 = PolicyPausedEvent{
            vault_id : 0x2::object::uid_to_address(&arg0.id),
            paused   : false,
            owner    : arg0.owner,
        };
        0x2::event::emit<PolicyPausedEvent>(v0);
    }

    public fun return_coin_to_vault<T0>(arg0: &mut Vault, arg1: 0x2::coin::Coin<T0>) {
        let v0 = 0x2::coin::value<T0>(&arg1);
        if (v0 == 0) {
            0x2::coin::destroy_zero<T0>(arg1);
        } else {
            let v1 = 0x2::object::uid_to_address(&arg0.id);
            let v2 = VaultDepositEvent{
                vault_id  : v1,
                coin_type : canonical_coin_key<T0>(),
                amount    : v0,
            };
            0x2::event::emit<VaultDepositEvent>(v2);
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(arg1, v1);
        };
    }

    public fun return_object_to_vault<T0: store + key>(arg0: &mut Vault, arg1: T0) {
        let v0 = 0x2::object::uid_to_address(&arg0.id);
        let v1 = VaultObjectDepositedEvent{
            vault_id    : v0,
            object_id   : 0x2::object::id<T0>(&arg1),
            object_type : canonical_coin_key<T0>(),
        };
        0x2::event::emit<VaultObjectDepositedEvent>(v1);
        0x2::transfer::public_transfer<T0>(arg1, v0);
    }

    public fun revoke_policy(arg0: &mut Vault, arg1: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg1) == arg0.owner, 8);
        if (0x1::option::is_some<AgentPolicy>(&arg0.active_policy)) {
            0x1::option::extract<AgentPolicy>(&mut arg0.active_policy);
        };
        let v0 = PolicyUpdatedEvent{
            vault_id      : 0x2::object::uid_to_address(&arg0.id),
            budget_cap    : 0,
            daily_limit   : 0,
            expiration_ms : 0,
            paused        : true,
        };
        0x2::event::emit<PolicyUpdatedEvent>(v0);
    }

    public fun rotate_identity_hash(arg0: &mut Vault, arg1: vector<u8>, arg2: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg2) == arg0.owner, 8);
        assert!(0x1::vector::length<u8>(&arg1) == 32, 12);
        assert!(arg1 != arg0.identity_hash, 12);
        arg0.identity_hash = arg1;
        let v0 = IdentityHashRotatedEvent{
            vault_id          : 0x2::object::uid_to_address(&arg0.id),
            owner             : arg0.owner,
            old_identity_hash : arg0.identity_hash,
            new_identity_hash : arg1,
        };
        0x2::event::emit<IdentityHashRotatedEvent>(v0);
    }

    public fun set_coin_policy<T0>(arg0: &mut Vault, arg1: u64, arg2: u64, arg3: u64, arg4: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg4) == arg0.owner, 8);
        let v0 = canonical_coin_key<T0>();
        let v1 = CoinPolicyKey{coin_type: v0};
        let v2 = CoinPolicyCap{
            budget_cap           : arg1,
            amount_spent         : 0,
            daily_limit          : arg2,
            spent_today          : 0,
            last_reset_timestamp : 0,
            expiration_ms        : arg3,
        };
        if (0x2::dynamic_field::exists<CoinPolicyKey>(&arg0.id, v1)) {
            *0x2::dynamic_field::borrow_mut<CoinPolicyKey, CoinPolicyCap>(&mut arg0.id, v1) = v2;
        } else {
            0x2::dynamic_field::add<CoinPolicyKey, CoinPolicyCap>(&mut arg0.id, v1, v2);
        };
        let v3 = CoinPolicyUpdatedEvent{
            vault_id      : 0x2::object::uid_to_address(&arg0.id),
            coin_type     : v0,
            budget_cap    : arg1,
            daily_limit   : arg2,
            expiration_ms : arg3,
        };
        0x2::event::emit<CoinPolicyUpdatedEvent>(v3);
    }

    public fun set_policy(arg0: &mut Vault, arg1: u64, arg2: u64, arg3: vector<address>, arg4: u64, arg5: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg5) == arg0.owner, 8);
        let v0 = AgentPolicy{
            budget_cap           : arg1,
            amount_spent         : 0,
            daily_limit          : arg2,
            spent_today          : 0,
            last_reset_timestamp : 0,
            allow_recipients     : arg3,
            expiration_ms        : arg4,
            paused               : false,
        };
        if (0x1::option::is_some<AgentPolicy>(&arg0.active_policy)) {
            0x1::option::extract<AgentPolicy>(&mut arg0.active_policy);
        };
        0x1::option::fill<AgentPolicy>(&mut arg0.active_policy, v0);
        let v1 = PolicyUpdatedEvent{
            vault_id      : 0x2::object::uid_to_address(&arg0.id),
            budget_cap    : arg1,
            daily_limit   : arg2,
            expiration_ms : arg4,
            paused        : false,
        };
        0x2::event::emit<PolicyUpdatedEvent>(v1);
    }

    public fun set_trusted_recipients(arg0: &mut Vault, arg1: vector<address>, arg2: u64, arg3: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg3) == arg0.owner, 8);
        let v0 = 0;
        while (v0 < 0x1::vector::length<address>(&arg1)) {
            let v1 = *0x1::vector::borrow<address>(&arg1, v0);
            if (v1 != @0x0) {
                upsert_trusted_recipient_internal(arg0, v1, arg2);
            };
            v0 = v0 + 1;
        };
    }

    fun stage_balance_internal<T0>(arg0: &mut Vault, arg1: 0x2::balance::Balance<T0>) {
        let v0 = 0x2::balance::value<T0>(&arg1);
        assert!(v0 > 0, 11);
        let v1 = canonical_coin_key<T0>();
        if (0x2::bag::contains<0x1::string::String>(&arg0.staged_balances, v1)) {
            0x2::balance::join<T0>(0x2::bag::borrow_mut<0x1::string::String, 0x2::balance::Balance<T0>>(&mut arg0.staged_balances, v1), arg1);
        } else {
            0x2::bag::add<0x1::string::String, 0x2::balance::Balance<T0>>(&mut arg0.staged_balances, v1, arg1);
        };
        let v2 = VaultDepositEvent{
            vault_id  : 0x2::object::uid_to_address(&arg0.id),
            coin_type : v1,
            amount    : v0,
        };
        0x2::event::emit<VaultDepositEvent>(v2);
    }

    public fun staged_balance<T0>(arg0: &Vault) : u64 {
        let v0 = canonical_coin_key<T0>();
        if (!0x2::bag::contains<0x1::string::String>(&arg0.staged_balances, v0)) {
            return 0
        };
        0x2::balance::value<T0>(0x2::bag::borrow<0x1::string::String, 0x2::balance::Balance<T0>>(&arg0.staged_balances, v0))
    }

    public fun transfer_object_with_proof<T0: store + key>(arg0: &mut Vault, arg1: vector<u8>, arg2: vector<u8>, arg3: vector<u8>, arg4: 0x2::transfer::Receiving<T0>, arg5: address, arg6: &0x2::clock::Clock) {
        0x2::transfer::public_transfer<T0>(withdraw_object_with_proof<T0>(arg0, arg1, arg2, arg3, arg4, arg5, arg6), arg5);
    }

    public fun unstage_to_vault_address<T0>(arg0: &mut Vault, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = canonical_coin_key<T0>();
        if (!0x2::bag::contains<0x1::string::String>(&arg0.staged_balances, v0)) {
            return
        };
        let v1 = 0x2::bag::remove<0x1::string::String, 0x2::balance::Balance<T0>>(&mut arg0.staged_balances, v0);
        if (0x2::balance::value<T0>(&v1) == 0) {
            0x2::balance::destroy_zero<T0>(v1);
            return
        };
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(v1, arg1), 0x2::object::uid_to_address(&arg0.id));
    }

    public fun update_policy(arg0: 0x1::option::Option<address>, arg1: 0x1::option::Option<u64>, arg2: 0x1::option::Option<u64>, arg3: 0x1::option::Option<u64>, arg4: &mut Vault, arg5: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg5) == arg4.owner, 8);
        assert!(0x1::option::is_some<AgentPolicy>(&arg4.active_policy), 5);
        let v0 = 0x1::option::borrow_mut<AgentPolicy>(&mut arg4.active_policy);
        if (0x1::option::is_some<address>(&arg0)) {
            let v1 = 0x1::option::extract<address>(&mut arg0);
            if (v1 != @0x0 && !0x1::vector::contains<address>(&v0.allow_recipients, &v1)) {
                0x1::vector::push_back<address>(&mut v0.allow_recipients, v1);
            };
        };
        if (0x1::option::is_some<u64>(&arg1)) {
            v0.expiration_ms = 0x1::option::extract<u64>(&mut arg1);
        };
        if (0x1::option::is_some<u64>(&arg2)) {
            v0.budget_cap = 0x1::option::extract<u64>(&mut arg2);
        };
        if (0x1::option::is_some<u64>(&arg3)) {
            v0.daily_limit = 0x1::option::extract<u64>(&mut arg3);
        };
        let v2 = PolicyUpdatedEvent{
            vault_id      : 0x2::object::uid_to_address(&arg4.id),
            budget_cap    : v0.budget_cap,
            daily_limit   : v0.daily_limit,
            expiration_ms : v0.expiration_ms,
            paused        : v0.paused,
        };
        0x2::event::emit<PolicyUpdatedEvent>(v2);
    }

    fun upsert_trusted_recipient_internal(arg0: &mut Vault, arg1: address, arg2: u64) {
        assert!(arg1 != @0x0, 7);
        let v0 = TrustedRecipientKey{recipient: arg1};
        let v1 = TrustedRecipientEntry{expiration_ms: arg2};
        if (0x2::dynamic_field::exists<TrustedRecipientKey>(&arg0.id, v0)) {
            *0x2::dynamic_field::borrow_mut<TrustedRecipientKey, TrustedRecipientEntry>(&mut arg0.id, v0) = v1;
        } else {
            0x2::dynamic_field::add<TrustedRecipientKey, TrustedRecipientEntry>(&mut arg0.id, v0, v1);
        };
        let v2 = TrustedRecipientUpdatedEvent{
            vault_id      : 0x2::object::uid_to_address(&arg0.id),
            recipient     : arg1,
            trusted       : true,
            expiration_ms : arg2,
        };
        0x2::event::emit<TrustedRecipientUpdatedEvent>(v2);
    }

    fun verify_groth16_intent(arg0: &Vault, arg1: vector<u8>, arg2: vector<u8>, arg3: vector<u8>) {
        let v0 = b"";
        0x1::vector::append<u8>(&mut v0, arg0.identity_hash);
        0x1::vector::append<u8>(&mut v0, arg3);
        assert!(arg2 == v0, 4);
        let v1 = 0x2::groth16::proof_points_from_bytes(arg1);
        let v2 = 0x2::groth16::public_proof_inputs_from_bytes(arg2);
        let v3 = 0x2::groth16::bn254();
        assert!(0x2::groth16::verify_groth16_proof(&v3, &arg0.pvk, &v2, &v1), 0);
    }

    public fun withdraw_object_with_proof<T0: store + key>(arg0: &mut Vault, arg1: vector<u8>, arg2: vector<u8>, arg3: vector<u8>, arg4: 0x2::transfer::Receiving<T0>, arg5: address, arg6: &0x2::clock::Clock) : T0 {
        assert!(0x1::option::is_some<AgentPolicy>(&arg0.active_policy), 5);
        let v0 = 0x2::clock::timestamp_ms(arg6);
        let v1 = 0x2::object::uid_to_address(&arg0.id);
        let v2 = 0x1::option::borrow<AgentPolicy>(&arg0.active_policy);
        assert!(!v2.paused, 9);
        assert!(v0 <= v2.expiration_ms, 5);
        let v3 = if (arg5 == v1) {
            true
        } else if (is_trusted_recipient_internal(arg0, arg5, v0)) {
            true
        } else if (0x1::vector::is_empty<address>(&v2.allow_recipients)) {
            true
        } else {
            0x1::vector::contains<address>(&v2.allow_recipients, &arg5)
        };
        assert!(v3, 7);
        assert!(!0x2::table::contains<vector<u8>, bool>(&arg0.used_nonces, arg3), 2);
        let v4 = 0x2::transfer::receiving_object_id<T0>(&arg4);
        let v5 = object_id_tag(v4);
        let v6 = b"";
        0x1::vector::append<u8>(&mut v6, arg3);
        0x1::vector::append<u8>(&mut v6, 0x2::bcs::to_bytes<u64>(&v5));
        0x1::vector::append<u8>(&mut v6, 0x2::bcs::to_bytes<address>(&arg5));
        verify_groth16_intent(arg0, arg1, arg2, compute_intent_hash_bytes(&v6));
        0x2::table::add<vector<u8>, bool>(&mut arg0.used_nonces, arg3, true);
        let v7 = VaultObjectWithdrawnEvent{
            vault_id    : v1,
            object_id   : v4,
            object_type : canonical_coin_key<T0>(),
            recipient   : arg5,
            nonce       : arg3,
        };
        0x2::event::emit<VaultObjectWithdrawnEvent>(v7);
        0x2::transfer::public_receive<T0>(&mut arg0.id, arg4)
    }

    public fun withdraw_with_proof<T0>(arg0: &mut Vault, arg1: vector<u8>, arg2: vector<u8>, arg3: vector<u8>, arg4: u64, arg5: 0x1::option::Option<0x2::transfer::Receiving<0x2::coin::Coin<T0>>>, arg6: address, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        assert!(arg4 > 0, 11);
        assert!(0x1::option::is_some<AgentPolicy>(&arg0.active_policy), 5);
        let v0 = 0x2::clock::timestamp_ms(arg7);
        let v1 = canonical_coin_key<T0>();
        let v2 = is_trusted_recipient_internal(arg0, arg6, v0);
        let v3 = 0x1::option::borrow<AgentPolicy>(&arg0.active_policy);
        assert!(!v3.paused, 9);
        let v4 = if (v2) {
            assert!(v0 <= v3.expiration_ms, 5);
            false
        } else {
            assert!(0x1::vector::is_empty<address>(&v3.allow_recipients) || 0x1::vector::contains<address>(&v3.allow_recipients, &arg6), 7);
            let v5 = CoinPolicyKey{coin_type: v1};
            0x2::dynamic_field::exists<CoinPolicyKey>(&arg0.id, v5)
        };
        let (v6, v7, v8, v9) = if (!v2) {
            let (v10, v11, v12, v13) = if (v4) {
                let v14 = CoinPolicyKey{coin_type: v1};
                let v15 = 0x2::dynamic_field::borrow_mut<CoinPolicyKey, CoinPolicyCap>(&mut arg0.id, v14);
                assert!(v0 <= v15.expiration_ms, 5);
                assert!(v15.amount_spent <= v15.budget_cap && arg4 <= v15.budget_cap - v15.amount_spent, 6);
                let v16 = &mut v15.spent_today;
                let v17 = &mut v15.last_reset_timestamp;
                enforce_rolling_daily_limit(v15.daily_limit, v16, v17, arg4, v0);
                v15.amount_spent = v15.amount_spent + arg4;
                (v15.amount_spent, v15.budget_cap, v15.spent_today, v15.daily_limit)
            } else {
                let v18 = 0x1::option::borrow_mut<AgentPolicy>(&mut arg0.active_policy);
                assert!(v0 <= v18.expiration_ms, 5);
                assert!(v18.amount_spent <= v18.budget_cap && arg4 <= v18.budget_cap - v18.amount_spent, 6);
                let v19 = &mut v18.spent_today;
                let v20 = &mut v18.last_reset_timestamp;
                enforce_rolling_daily_limit(v18.daily_limit, v19, v20, arg4, v0);
                v18.amount_spent = v18.amount_spent + arg4;
                (v18.amount_spent, v18.budget_cap, v18.spent_today, v18.daily_limit)
            };
            (v11, v12, v13, v10)
        } else {
            let v21 = 0x1::option::borrow<AgentPolicy>(&arg0.active_policy);
            (v21.budget_cap, v21.spent_today, v21.daily_limit, v21.amount_spent)
        };
        assert!(!0x2::table::contains<vector<u8>, bool>(&arg0.used_nonces, arg3), 2);
        let v22 = b"";
        0x1::vector::append<u8>(&mut v22, arg3);
        0x1::vector::append<u8>(&mut v22, 0x2::bcs::to_bytes<u64>(&arg4));
        0x1::vector::append<u8>(&mut v22, 0x2::bcs::to_bytes<address>(&arg6));
        0x1::vector::append<u8>(&mut v22, *0x1::string::as_bytes(&v1));
        verify_groth16_intent(arg0, arg1, arg2, compute_intent_hash_bytes(&v22));
        0x2::table::add<vector<u8>, bool>(&mut arg0.used_nonces, arg3, true);
        if (0x1::option::is_some<0x2::transfer::Receiving<0x2::coin::Coin<T0>>>(&arg5)) {
            receive_coin<T0>(arg0, 0x1::option::destroy_some<0x2::transfer::Receiving<0x2::coin::Coin<T0>>>(arg5));
        } else {
            0x1::option::destroy_none<0x2::transfer::Receiving<0x2::coin::Coin<T0>>>(arg5);
        };
        assert!(0x2::bag::contains<0x1::string::String>(&arg0.staged_balances, v1), 3);
        let v23 = AgentExecutionEvent{
            vault_id       : 0x2::object::uid_to_address(&arg0.id),
            nonce          : arg3,
            amount         : arg4,
            recipient      : arg6,
            coin_type      : v1,
            amount_spent   : v9,
            budget_cap     : v6,
            spent_today    : v7,
            daily_limit    : v8,
            trusted_bypass : v2,
        };
        0x2::event::emit<AgentExecutionEvent>(v23);
        0x2::coin::from_balance<T0>(0x2::balance::split<T0>(0x2::bag::borrow_mut<0x1::string::String, 0x2::balance::Balance<T0>>(&mut arg0.staged_balances, v1), arg4), arg8)
    }

    // decompiled from Move bytecode v7
}

