module 0x5407e6ddc24ae79bc14cb8e6b8087132d13897b73cb5acca66d72c1e28ae3508::task_receipt {
    struct TaskReceipt has key {
        id: 0x2::object::UID,
        listing: vector<u8>,
        listing_version: u64,
        task_hash: vector<u8>,
        scope_hash: vector<u8>,
        outcome_hash: vector<u8>,
        payment_digest: 0x1::option::Option<vector<u8>>,
        proof_blob: 0x1::option::Option<vector<u8>>,
        issuer: address,
        delivered_at_ms: u64,
    }

    struct IssuerCap has store, key {
        id: 0x2::object::UID,
    }

    struct Registry has key {
        id: 0x2::object::UID,
        issued: 0x2::table::Table<vector<u8>, Record>,
        per_listing: 0x2::table::Table<vector<u8>, u64>,
        total: u64,
    }

    struct Record has copy, drop, store {
        receipt: 0x2::object::ID,
        listing: vector<u8>,
        revoked: bool,
    }

    struct ReceiptIssued has copy, drop {
        receipt: 0x2::object::ID,
        listing: vector<u8>,
        listing_version: u64,
        task_hash: vector<u8>,
        recipient: address,
    }

    struct ReceiptRevoked has copy, drop {
        task_hash: vector<u8>,
        listing: vector<u8>,
    }

    struct ReceiptBurned has copy, drop {
        receipt: 0x2::object::ID,
        task_hash: vector<u8>,
    }

    public fun burn(arg0: TaskReceipt) {
        let TaskReceipt {
            id              : v0,
            listing         : _,
            listing_version : _,
            task_hash       : v3,
            scope_hash      : _,
            outcome_hash    : _,
            payment_digest  : _,
            proof_blob      : _,
            issuer          : _,
            delivered_at_ms : _,
        } = arg0;
        let v10 = v0;
        let v11 = ReceiptBurned{
            receipt   : 0x2::object::uid_to_inner(&v10),
            task_hash : v3,
        };
        0x2::event::emit<ReceiptBurned>(v11);
        0x2::object::delete(v10);
    }

    public fun delivered_at_ms(arg0: &TaskReceipt) : u64 {
        arg0.delivered_at_ms
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = IssuerCap{id: 0x2::object::new(arg0)};
        0x2::transfer::public_transfer<IssuerCap>(v0, 0x2::tx_context::sender(arg0));
        let v1 = Registry{
            id          : 0x2::object::new(arg0),
            issued      : 0x2::table::new<vector<u8>, Record>(arg0),
            per_listing : 0x2::table::new<vector<u8>, u64>(arg0),
            total       : 0,
        };
        0x2::transfer::share_object<Registry>(v1);
    }

    public fun is_issued(arg0: &Registry, arg1: vector<u8>) : bool {
        0x2::table::contains<vector<u8>, Record>(&arg0.issued, arg1)
    }

    public fun is_revoked(arg0: &Registry, arg1: vector<u8>) : bool {
        if (!0x2::table::contains<vector<u8>, Record>(&arg0.issued, arg1)) {
            return false
        };
        0x2::table::borrow<vector<u8>, Record>(&arg0.issued, arg1).revoked
    }

    public fun issue(arg0: &IssuerCap, arg1: &mut Registry, arg2: vector<u8>, arg3: u64, arg4: vector<u8>, arg5: vector<u8>, arg6: vector<u8>, arg7: 0x1::option::Option<vector<u8>>, arg8: 0x1::option::Option<vector<u8>>, arg9: address, arg10: &0x2::clock::Clock, arg11: &mut 0x2::tx_context::TxContext) {
        assert!(0x1::vector::length<u8>(&arg2) >= 1 && 0x1::vector::length<u8>(&arg2) <= 64, 13835058686642356225);
        assert!(0x1::vector::length<u8>(&arg4) == 32, 13835340165914165251);
        assert!(0x1::vector::length<u8>(&arg5) == 32, 13835340170209132547);
        assert!(0x1::vector::length<u8>(&arg6) == 32, 13835340174504099843);
        assert!(valid_ref(&arg7), 13835621653775908869);
        assert!(valid_ref(&arg8), 13835903133047717895);
        assert!(!0x2::table::contains<vector<u8>, Record>(&arg1.issued, arg4), 13836184612319526921);
        let v0 = 0x2::object::new(arg11);
        let v1 = 0x2::object::uid_to_inner(&v0);
        let v2 = Record{
            receipt : v1,
            listing : arg2,
            revoked : false,
        };
        0x2::table::add<vector<u8>, Record>(&mut arg1.issued, arg4, v2);
        if (0x2::table::contains<vector<u8>, u64>(&arg1.per_listing, arg2)) {
            let v3 = 0x2::table::borrow_mut<vector<u8>, u64>(&mut arg1.per_listing, arg2);
            *v3 = *v3 + 1;
        } else {
            0x2::table::add<vector<u8>, u64>(&mut arg1.per_listing, arg2, 1);
        };
        arg1.total = arg1.total + 1;
        let v4 = ReceiptIssued{
            receipt         : v1,
            listing         : arg2,
            listing_version : arg3,
            task_hash       : arg4,
            recipient       : arg9,
        };
        0x2::event::emit<ReceiptIssued>(v4);
        let v5 = TaskReceipt{
            id              : v0,
            listing         : arg2,
            listing_version : arg3,
            task_hash       : arg4,
            scope_hash      : arg5,
            outcome_hash    : arg6,
            payment_digest  : arg7,
            proof_blob      : arg8,
            issuer          : 0x2::tx_context::sender(arg11),
            delivered_at_ms : 0x2::clock::timestamp_ms(arg10),
        };
        0x2::transfer::transfer<TaskReceipt>(v5, arg9);
    }

    public fun issuer(arg0: &TaskReceipt) : address {
        arg0.issuer
    }

    public fun listing(arg0: &TaskReceipt) : &vector<u8> {
        &arg0.listing
    }

    public fun listing_count(arg0: &Registry, arg1: vector<u8>) : u64 {
        if (0x2::table::contains<vector<u8>, u64>(&arg0.per_listing, arg1)) {
            *0x2::table::borrow<vector<u8>, u64>(&arg0.per_listing, arg1)
        } else {
            0
        }
    }

    public fun listing_version(arg0: &TaskReceipt) : u64 {
        arg0.listing_version
    }

    public fun outcome_hash(arg0: &TaskReceipt) : &vector<u8> {
        &arg0.outcome_hash
    }

    public fun payment_digest(arg0: &TaskReceipt) : &0x1::option::Option<vector<u8>> {
        &arg0.payment_digest
    }

    public fun proof_blob(arg0: &TaskReceipt) : &0x1::option::Option<vector<u8>> {
        &arg0.proof_blob
    }

    public fun receipt_id(arg0: &TaskReceipt) : 0x2::object::ID {
        0x2::object::uid_to_inner(&arg0.id)
    }

    public fun revoke(arg0: &IssuerCap, arg1: &mut Registry, arg2: vector<u8>) {
        assert!(0x2::table::contains<vector<u8>, Record>(&arg1.issued, arg2), 13836466293454798859);
        let v0 = 0x2::table::borrow_mut<vector<u8>, Record>(&mut arg1.issued, arg2);
        assert!(!v0.revoked, 13836747777021575181);
        v0.revoked = true;
        let v1 = v0.listing;
        let v2 = 0x2::table::borrow_mut<vector<u8>, u64>(&mut arg1.per_listing, v1);
        *v2 = *v2 - 1;
        let v3 = ReceiptRevoked{
            task_hash : arg2,
            listing   : v1,
        };
        0x2::event::emit<ReceiptRevoked>(v3);
    }

    public fun scope_hash(arg0: &TaskReceipt) : &vector<u8> {
        &arg0.scope_hash
    }

    public fun task_hash(arg0: &TaskReceipt) : &vector<u8> {
        &arg0.task_hash
    }

    public fun total(arg0: &Registry) : u64 {
        arg0.total
    }

    fun valid_ref(arg0: &0x1::option::Option<vector<u8>>) : bool {
        if (0x1::option::is_none<vector<u8>>(arg0)) {
            true
        } else {
            let v1 = 0x1::vector::length<u8>(0x1::option::borrow<vector<u8>>(arg0));
            v1 >= 1 && v1 <= 64
        }
    }

    // decompiled from Move bytecode v7
}

