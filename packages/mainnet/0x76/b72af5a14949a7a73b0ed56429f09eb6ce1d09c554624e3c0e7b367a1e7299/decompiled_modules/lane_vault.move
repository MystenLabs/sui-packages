module 0xb110f8a3126e35014970fabffea775078d5da369d2a23cddc52eb93885c3689e::lane_vault {
    struct Lane has key {
        id: 0x2::object::UID,
        name: 0x1::string::String,
        attestor: address,
        seal_count: u64,
        used_digests: 0x2::table::Table<vector<u8>, bool>,
        chain_id: vector<u8>,
        allowed_types: vector<0x1::ascii::String>,
        allowed_stables: vector<0x1::ascii::String>,
    }

    struct LaneCap has key {
        id: 0x2::object::UID,
    }

    struct Seal has key {
        id: 0x2::object::UID,
        lane: 0x2::object::ID,
        depositor: address,
        polaris_key: vector<u8>,
        asset_id: vector<u8>,
        release_key_digest: vector<u8>,
        generation: u64,
        released: bool,
    }

    struct ORIGINAL has copy, drop, store {
        dummy_field: bool,
    }

    struct Tvl<phantom T0> has key {
        id: 0x2::object::UID,
        lane: 0x2::object::ID,
        lane_name: 0x1::string::String,
        locked: 0x2::balance::Balance<T0>,
    }

    struct Sealed has copy, drop {
        seal: 0x2::object::ID,
        depositor: address,
        polaris_key: vector<u8>,
        asset_id: vector<u8>,
        release_key_digest: vector<u8>,
    }

    struct Released has copy, drop {
        seal: 0x2::object::ID,
        to: address,
        polaris_key: vector<u8>,
    }

    struct Rebound has copy, drop {
        seal: 0x2::object::ID,
        new_polaris_key: vector<u8>,
        new_release_key_digest: vector<u8>,
        generation: u64,
    }

    struct Attested has copy, drop {
        seal: 0x2::object::ID,
        polaris_record: vector<u8>,
        kind: 0x1::string::String,
    }

    struct FeeLocked has copy, drop {
        tvl: 0x2::object::ID,
        lane: 0x2::object::ID,
        coin_type: 0x1::ascii::String,
        from: address,
        amount: u64,
        asset: 0x1::ascii::String,
        trade_value: u64,
    }

    struct Tme has copy, drop {
        statement: 0x1::string::String,
    }

    struct AssetRegistered has copy, drop {
        token: address,
        asset_id: vector<u8>,
        canonical_polaris: vector<u8>,
        polaris_record: vector<u8>,
    }

    struct View has key {
        id: 0x2::object::UID,
        lane: 0x2::object::ID,
        asset_id: vector<u8>,
        home_lane: 0x1::string::String,
        home_ref_digest: vector<u8>,
        lock_ref: vector<u8>,
        polaris_record: vector<u8>,
        polaris_key: vector<u8>,
        holder: address,
        opened_at_ms: u64,
    }

    struct ViewKey has copy, drop, store {
        asset_id: vector<u8>,
    }

    struct ViewOpened has copy, drop {
        view: 0x2::object::ID,
        asset_id: vector<u8>,
        home_lane: 0x1::string::String,
        home_ref_digest: vector<u8>,
        lock_ref: vector<u8>,
        polaris_record: vector<u8>,
        polaris_key: vector<u8>,
        holder: address,
    }

    struct BreakerKey has copy, drop, store {
        dummy_field: bool,
    }

    struct BreakerState has store {
        until_ms: u64,
        starts: vector<u64>,
        ends: vector<u64>,
        has_pending: bool,
        pending_attestor: address,
        pending_at_ms: u64,
    }

    struct Breaker has copy, drop {
        lane: 0x2::object::ID,
        tripped: bool,
        until_ms: u64,
    }

    struct AttestorProposed has copy, drop {
        lane: 0x2::object::ID,
        attestor: address,
        effective_at_ms: u64,
    }

    struct AttestorApplied has copy, drop {
        lane: 0x2::object::ID,
        attestor: address,
    }

    struct PolarisBody has store, key {
        id: 0x2::object::UID,
        name: 0x1::string::String,
        description: 0x1::string::String,
        image_url: 0x1::string::String,
        url: 0x1::string::String,
        lane: 0x2::object::ID,
        asset_id: vector<u8>,
        polaris_record: vector<u8>,
        polaris_key: vector<u8>,
        home_lane: 0x1::string::String,
        home_collection: 0x1::string::String,
        home_token_id: 0x1::string::String,
        lock_ref: vector<u8>,
        collection_name: 0x1::string::String,
        collection_symbol: 0x1::string::String,
        asset: 0x1::string::String,
        record: 0x1::string::String,
        owner_key_hash: 0x1::string::String,
        home_lock: 0x1::string::String,
    }

    struct BodyBookKey has copy, drop, store {
        dummy_field: bool,
    }

    struct BodyBook has store {
        issued: u64,
        burned: u64,
        project_url: 0x1::string::String,
        display: 0x2::object::ID,
    }

    struct BodyDisplayCapKey has copy, drop, store {
        dummy_field: bool,
    }

    struct BodyKey has copy, drop, store {
        asset_id: vector<u8>,
    }

    struct BodyRecord has drop, store {
        body: 0x2::object::ID,
        polaris_record: vector<u8>,
        polaris_key: vector<u8>,
        holder: address,
    }

    struct OriginKey has copy, drop, store {
        home_lane: 0x1::string::String,
        home_collection: 0x1::string::String,
    }

    struct OriginGroup has store {
        name: 0x1::string::String,
        symbol: 0x1::string::String,
        count: u64,
    }

    struct BodiesOpened has copy, drop {
        lane: 0x2::object::ID,
        display: 0x2::object::ID,
        project_url: 0x1::string::String,
    }

    struct BodyGroupOpened has copy, drop {
        home_lane: 0x1::string::String,
        home_collection: 0x1::string::String,
        name: 0x1::string::String,
        symbol: 0x1::string::String,
    }

    struct BodyIssued has copy, drop {
        asset_id: vector<u8>,
        body: 0x2::object::ID,
        to: address,
        polaris_record: vector<u8>,
        polaris_key: vector<u8>,
    }

    struct BodyOrigin has copy, drop {
        asset_id: vector<u8>,
        body: 0x2::object::ID,
        lock_ref: vector<u8>,
        home_lane: 0x1::string::String,
        home_collection: 0x1::string::String,
        home_token_id: 0x1::string::String,
    }

    struct BodyBurned has copy, drop {
        asset_id: vector<u8>,
        body: 0x2::object::ID,
        holder: address,
        polaris_record: vector<u8>,
    }

    struct SealOriginalKey has copy, drop, store {
        seal: 0x2::object::ID,
    }

    struct AttachmentKey has copy, drop, store {
        original: 0x2::object::ID,
    }

    struct Attachment has copy, drop, store {
        state: u8,
        at_ms: u64,
        body_ref: vector<u8>,
        holder: vector<u8>,
        lane: 0x1::string::String,
    }

    struct ValueKey has copy, drop, store {
        original: 0x2::object::ID,
    }

    struct ValueRecord has copy, drop, store {
        sales: u64,
        at_ms: u64,
        last_amount: u128,
        root: vector<u8>,
        last_lane: 0x1::string::String,
        last_unit: 0x1::string::String,
    }

    struct SaleKey has copy, drop, store {
        original: 0x2::object::ID,
        lane: 0x1::string::String,
        sale_tx: vector<u8>,
    }

    struct BodyAttached has copy, drop {
        lock_ref: vector<u8>,
        original: 0x2::object::ID,
        polaris_record: vector<u8>,
        state: u8,
        lane: 0x1::string::String,
        body_ref: vector<u8>,
        holder: vector<u8>,
    }

    struct ValueCarried has copy, drop {
        lock_ref: vector<u8>,
        original: 0x2::object::ID,
        polaris_record: vector<u8>,
        sales: u64,
        lane: 0x1::string::String,
        unit: 0x1::string::String,
        amount: u128,
        sale_tx: vector<u8>,
        root: vector<u8>,
    }

    struct IssuersKey has copy, drop, store {
        dummy_field: bool,
    }

    struct IssuerSet has store {
        initialized: bool,
        keys: vector<vector<u8>>,
        threshold: u8,
        pending_keys: vector<vector<u8>>,
        pending_threshold: u8,
        pending_at_ms: u64,
    }

    struct IssueNonceKey has copy, drop, store {
        asset_id: vector<u8>,
    }

    struct AttestNonceKey has copy, drop, store {
        seal: 0x2::object::ID,
    }

    struct ReleaseRequestKey has copy, drop, store {
        dummy_field: bool,
    }

    struct ReleaseRequest has copy, drop, store {
        to: address,
        at_ms: u64,
    }

    struct IssuersProposed has copy, drop {
        lane: 0x2::object::ID,
        keys: vector<vector<u8>>,
        threshold: u8,
        effective_at_ms: u64,
    }

    struct IssuersChanged has copy, drop {
        lane: 0x2::object::ID,
        keys: vector<vector<u8>>,
        threshold: u8,
    }

    struct ReleaseRequested has copy, drop {
        seal: 0x2::object::ID,
        to: address,
        claimable_at_ms: u64,
    }

    struct VersionKey has copy, drop, store {
        dummy_field: bool,
    }

    struct StationKey has copy, drop, store {
        dummy_field: bool,
    }

    struct BreakerV2Key has copy, drop, store {
        dummy_field: bool,
    }

    struct BodyBookV2Key has copy, drop, store {
        dummy_field: bool,
    }

    struct SealLaneKey has copy, drop, store {
        dummy_field: bool,
    }

    struct Closed has copy, drop, store {
        version: u64,
    }

    struct LaneMigrated has copy, drop {
        lane: 0x2::object::ID,
        from: u64,
        version: u64,
    }

    struct SealAdopted has copy, drop {
        seal: 0x2::object::ID,
    }

    struct AmountLockKey has copy, drop, store {
        lock_ref: vector<u8>,
    }

    struct AmountNonceKey has copy, drop, store {
        dummy_field: bool,
    }

    struct AmountBagKey<phantom T0> has copy, drop, store {
        dummy_field: bool,
    }

    struct AmountLock has copy, drop, store {
        depositor: address,
        asset: vector<u8>,
        coin_type: 0x1::ascii::String,
        amount: u64,
        polaris_key: vector<u8>,
        release_key_digest: vector<u8>,
        generation: u64,
        sealed_at_ms: u64,
        spent: bool,
    }

    struct AmountSealed has copy, drop {
        lock_ref: vector<u8>,
        depositor: address,
        asset: vector<u8>,
        coin_type: 0x1::ascii::String,
        amount: u64,
        polaris_key: vector<u8>,
        release_key_digest: vector<u8>,
        from_lock: vector<u8>,
    }

    struct AmountReleased has copy, drop {
        lock_ref: vector<u8>,
        to: address,
        asset: vector<u8>,
        amount_out: u64,
        remainder_lock: vector<u8>,
        polaris_key: vector<u8>,
    }

    struct AmountKept has copy, drop {
        lock_ref: vector<u8>,
        release_key_digest: vector<u8>,
        generation: u64,
        amount: u64,
        refused_digest: vector<u8>,
    }

    struct AmountRebound has copy, drop {
        lock_ref: vector<u8>,
        new_polaris_key: vector<u8>,
        new_release_key_digest: vector<u8>,
        generation: u64,
        amount: u64,
        receiver_lock: vector<u8>,
        remainder_lock: vector<u8>,
    }

    struct AmountAttested has copy, drop {
        lock_ref: vector<u8>,
        polaris_record: vector<u8>,
        kind: 0x1::string::String,
    }

    public fun adopt_seal(arg0: &Lane, arg1: &mut Seal) {
        live(arg0);
        let v0 = if (arg1.lane == 0x2::object::id<Lane>(arg0)) {
            let v1 = SealLaneKey{dummy_field: false};
            !0x2::dynamic_field::exists<SealLaneKey>(&arg1.id, v1)
        } else {
            false
        };
        assert!(v0, 9);
        arg1.lane = no_lane();
        let v2 = SealLaneKey{dummy_field: false};
        0x2::dynamic_field::add<SealLaneKey, 0x2::object::ID>(&mut arg1.id, v2, 0x2::object::id<Lane>(arg0));
        let v3 = SealAdopted{seal: 0x2::object::id<Seal>(arg1)};
        0x2::event::emit<SealAdopted>(v3);
    }

    public fun amount_asset_id<T0>() : vector<u8> {
        if (is_sui<T0>()) {
            zero32()
        } else {
            0x1::hash::sha2_256(0x1::ascii::into_bytes(0x1::type_name::into_string(0x1::type_name::with_original_ids<T0>())))
        }
    }

    public fun amount_coin_type(arg0: &Lane, arg1: vector<u8>) : 0x1::ascii::String {
        let v0 = amount_lock_of(arg0, arg1);
        v0.coin_type
    }

    fun amount_lock_mut(arg0: &mut Lane, arg1: vector<u8>) : &mut AmountLock {
        let v0 = AmountLockKey{lock_ref: arg1};
        0x2::dynamic_field::borrow_mut<AmountLockKey, AmountLock>(&mut arg0.id, v0)
    }

    fun amount_lock_of(arg0: &Lane, arg1: vector<u8>) : AmountLock {
        let v0 = AmountLockKey{lock_ref: arg1};
        assert!(0x2::dynamic_field::exists_<AmountLockKey>(&arg0.id, v0), 32);
        let v1 = AmountLockKey{lock_ref: arg1};
        *0x2::dynamic_field::borrow<AmountLockKey, AmountLock>(&arg0.id, v1)
    }

    fun amount_lock_ref(arg0: &Lane, arg1: u64) : vector<u8> {
        let v0 = b"POLARIS_AMOUNT_LOCK_V1|";
        let v1 = 0x2::object::id<Lane>(arg0);
        0x1::vector::append<u8>(&mut v0, 0x2::object::id_to_bytes(&v1));
        0x1::vector::append<u8>(&mut v0, u64_be(arg1));
        0x1::hash::sha2_256(v0)
    }

    fun amount_rebind_message(arg0: &vector<u8>, arg1: vector<u8>, arg2: vector<u8>, arg3: u64, arg4: vector<u8>, arg5: u64, arg6: u64, arg7: vector<u8>, arg8: vector<u8>, arg9: vector<u8>) : vector<u8> {
        let v0 = b"POLARIS_LANE_AMOUNT_REBIND_V1|";
        0x1::vector::append<u8>(&mut v0, *arg0);
        0x1::vector::append<u8>(&mut v0, arg1);
        0x1::vector::append<u8>(&mut v0, arg2);
        0x1::vector::append<u8>(&mut v0, u64_be(arg3));
        0x1::vector::append<u8>(&mut v0, arg4);
        0x1::vector::append<u8>(&mut v0, u256_be(arg5));
        0x1::vector::append<u8>(&mut v0, u256_be(arg6));
        0x1::vector::append<u8>(&mut v0, arg7);
        0x1::vector::append<u8>(&mut v0, arg8);
        0x1::vector::append<u8>(&mut v0, arg9);
        0x1::hash::sha2_256(v0)
    }

    public fun amount_rebind_message_of(arg0: &Lane, arg1: vector<u8>, arg2: u64, arg3: vector<u8>, arg4: vector<u8>, arg5: vector<u8>) : vector<u8> {
        let v0 = amount_lock_of(arg0, arg1);
        amount_rebind_message(&arg0.chain_id, door_id_bytes(), arg1, v0.generation, v0.asset, v0.amount, arg2, arg3, arg4, arg5)
    }

    fun amount_rebind_until_message(arg0: &vector<u8>, arg1: vector<u8>, arg2: vector<u8>, arg3: u64, arg4: vector<u8>, arg5: u64, arg6: u64, arg7: vector<u8>, arg8: vector<u8>, arg9: vector<u8>, arg10: vector<u8>, arg11: u64) : vector<u8> {
        let v0 = b"POLARIS_LANE_AMOUNT_REBIND_UNTIL_V1|";
        0x1::vector::append<u8>(&mut v0, *arg0);
        0x1::vector::append<u8>(&mut v0, arg1);
        0x1::vector::append<u8>(&mut v0, arg2);
        0x1::vector::append<u8>(&mut v0, u64_be(arg3));
        0x1::vector::append<u8>(&mut v0, arg4);
        0x1::vector::append<u8>(&mut v0, u256_be(arg5));
        0x1::vector::append<u8>(&mut v0, u256_be(arg6));
        0x1::vector::append<u8>(&mut v0, arg7);
        0x1::vector::append<u8>(&mut v0, arg8);
        0x1::vector::append<u8>(&mut v0, arg9);
        0x1::vector::append<u8>(&mut v0, arg10);
        0x1::vector::append<u8>(&mut v0, u64_be(arg11));
        0x1::hash::sha2_256(v0)
    }

    public fun amount_rebind_until_message_of(arg0: &Lane, arg1: vector<u8>, arg2: u64, arg3: vector<u8>, arg4: vector<u8>, arg5: vector<u8>, arg6: vector<u8>, arg7: u64) : vector<u8> {
        let v0 = amount_lock_of(arg0, arg1);
        amount_rebind_until_message(&arg0.chain_id, door_id_bytes(), arg1, v0.generation, v0.asset, v0.amount, arg2, arg3, arg4, arg5, arg6, arg7)
    }

    fun amount_release_message(arg0: &vector<u8>, arg1: vector<u8>, arg2: vector<u8>, arg3: u64, arg4: vector<u8>, arg5: u64, arg6: address, arg7: u64, arg8: vector<u8>) : vector<u8> {
        let v0 = b"POLARIS_LANE_AMOUNT_RELEASE_V1|";
        0x1::vector::append<u8>(&mut v0, *arg0);
        0x1::vector::append<u8>(&mut v0, arg1);
        0x1::vector::append<u8>(&mut v0, arg2);
        0x1::vector::append<u8>(&mut v0, u64_be(arg3));
        0x1::vector::append<u8>(&mut v0, arg4);
        0x1::vector::append<u8>(&mut v0, u256_be(arg5));
        0x1::vector::append<u8>(&mut v0, 0x2::address::to_bytes(arg6));
        0x1::vector::append<u8>(&mut v0, u256_be(arg7));
        0x1::vector::append<u8>(&mut v0, arg8);
        0x1::hash::sha2_256(v0)
    }

    public fun amount_release_message_of(arg0: &Lane, arg1: vector<u8>, arg2: address, arg3: u64, arg4: vector<u8>) : vector<u8> {
        let v0 = amount_lock_of(arg0, arg1);
        amount_release_message(&arg0.chain_id, door_id_bytes(), arg1, v0.generation, v0.asset, v0.amount, arg2, arg3, arg4)
    }

    public fun amount_seal_of(arg0: &Lane, arg1: vector<u8>) : (address, vector<u8>, u64, vector<u8>, vector<u8>, u64, u64, bool) {
        let v0 = amount_lock_of(arg0, arg1);
        (v0.depositor, v0.asset, v0.amount, v0.polaris_key, v0.release_key_digest, v0.sealed_at_ms, v0.generation, v0.spent)
    }

    public fun amount_sealed_total<T0>(arg0: &Lane) : u64 {
        let v0 = AmountBagKey<T0>{dummy_field: false};
        if (0x2::dynamic_field::exists_<AmountBagKey<T0>>(&arg0.id, v0)) {
            let v2 = AmountBagKey<T0>{dummy_field: false};
            0x2::balance::value<T0>(0x2::dynamic_field::borrow<AmountBagKey<T0>, 0x2::balance::Balance<T0>>(&arg0.id, v2))
        } else {
            0
        }
    }

    public fun apply_attestor(arg0: &mut Lane, arg1: &0x2::clock::Clock) {
        live(arg0);
        let v0 = 0x2::object::id<Lane>(arg0);
        let v1 = BreakerV2Key{dummy_field: false};
        assert!(0x2::dynamic_field::exists<BreakerV2Key>(&arg0.id, v1), 16);
        let v2 = breaker_mut(arg0);
        assert!(v2.has_pending, 16);
        assert!(0x2::clock::timestamp_ms(arg1) >= v2.pending_at_ms, 15);
        let v3 = v2.pending_attestor;
        v2.has_pending = false;
        v2.pending_attestor = @0x0;
        v2.pending_at_ms = 0;
        let v4 = StationKey{dummy_field: false};
        *0x2::dynamic_field::borrow_mut<StationKey, address>(&mut arg0.id, v4) = v3;
        let v5 = AttestorApplied{
            lane     : v0,
            attestor : v3,
        };
        0x2::event::emit<AttestorApplied>(v5);
    }

    public fun apply_issuers(arg0: &mut Lane, arg1: &0x2::clock::Clock) {
        live(arg0);
        let v0 = 0x2::object::id<Lane>(arg0);
        let v1 = station(arg0);
        let v2 = IssuersKey{dummy_field: false};
        assert!(0x2::dynamic_field::exists<IssuersKey>(&arg0.id, v2), 16);
        let v3 = issuers_mut(arg0);
        assert!(v3.pending_at_ms != 0, 16);
        assert!(0x2::clock::timestamp_ms(arg1) >= v3.pending_at_ms, 15);
        assert!(issuers_ok(v1, &v3.pending_keys, v3.pending_threshold), 28);
        v3.keys = v3.pending_keys;
        v3.threshold = v3.pending_threshold;
        v3.initialized = true;
        v3.pending_keys = vector[];
        v3.pending_threshold = 0;
        v3.pending_at_ms = 0;
        let v4 = IssuersChanged{
            lane      : v0,
            keys      : v3.keys,
            threshold : v3.threshold,
        };
        0x2::event::emit<IssuersChanged>(v4);
    }

    public fun attachment_of(arg0: &Lane, arg1: 0x2::object::ID) : (u8, u64, vector<u8>, vector<u8>, 0x1::string::String) {
        let v0 = AttachmentKey{original: arg1};
        if (!0x2::dynamic_field::exists<AttachmentKey>(&arg0.id, v0)) {
            return (0, 0, zero32(), zero32(), txt(b""))
        };
        let v1 = 0x2::dynamic_field::borrow<AttachmentKey, Attachment>(&arg0.id, v0);
        (v1.state, v1.at_ms, v1.body_ref, v1.holder, v1.lane)
    }

    public fun attest(arg0: &Lane, arg1: &Seal, arg2: vector<u8>, arg3: 0x1::string::String, arg4: &0x2::tx_context::TxContext) {
        live(arg0);
        assert!(0x2::tx_context::sender(arg4) == station(arg0), 4);
        let v0 = Attested{
            seal           : 0x2::object::id<Seal>(arg1),
            polaris_record : arg2,
            kind           : arg3,
        };
        0x2::event::emit<Attested>(v0);
        let v1 = Tme{statement: tme(b"attest", 1, &arg0.name)};
        0x2::event::emit<Tme>(v1);
    }

    public fun attest_amount(arg0: &Lane, arg1: vector<u8>, arg2: vector<u8>, arg3: 0x1::string::String, arg4: &0x2::tx_context::TxContext) {
        live(arg0);
        assert!(0x2::tx_context::sender(arg4) == station(arg0), 4);
        let v0 = AmountLockKey{lock_ref: arg1};
        assert!(0x2::dynamic_field::exists_<AmountLockKey>(&arg0.id, v0), 32);
        let v1 = AmountAttested{
            lock_ref       : arg1,
            polaris_record : arg2,
            kind           : arg3,
        };
        0x2::event::emit<AmountAttested>(v1);
        let v2 = Tme{statement: tme(b"attest", 1, &arg0.name)};
        0x2::event::emit<Tme>(v2);
    }

    public fun attest_body(arg0: &mut Lane, arg1: &Seal, arg2: vector<u8>, arg3: u8, arg4: 0x1::string::String, arg5: vector<u8>, arg6: vector<u8>, arg7: &0x2::clock::Clock, arg8: &0x2::tx_context::TxContext) {
        abort 26
    }

    public fun attest_body_v2(arg0: &mut Lane, arg1: &Seal, arg2: vector<u8>, arg3: u8, arg4: 0x1::string::String, arg5: vector<u8>, arg6: vector<u8>, arg7: u64, arg8: vector<u8>, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        live(arg0);
        assert!(0x2::tx_context::sender(arg10) == station(arg0), 4);
        let v0 = origin_of_seal(arg0, arg1);
        let v1 = if (nz32(&arg2)) {
            if (arg3 >= 1) {
                if (arg3 <= 3) {
                    if (0x1::vector::length<u8>(&arg5) == 32) {
                        0x1::vector::length<u8>(&arg6) == 32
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
        assert!(v1, 5);
        assert!(lane_name_ok(&arg4), 12);
        let v2 = attest_digest(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7);
        check_quorum(arg0, &v2, arg7, &arg8, arg9);
        let v3 = AttestNonceKey{seal: 0x2::object::id<Seal>(arg1)};
        bump_nonce<AttestNonceKey>(arg0, v3);
        let v4 = Attachment{
            state    : arg3,
            at_ms    : 0x2::clock::timestamp_ms(arg9),
            body_ref : arg5,
            holder   : arg6,
            lane     : arg4,
        };
        let v5 = AttachmentKey{original: v0};
        if (0x2::dynamic_field::exists<AttachmentKey>(&arg0.id, v5)) {
            *0x2::dynamic_field::borrow_mut<AttachmentKey, Attachment>(&mut arg0.id, v5) = v4;
        } else {
            0x2::dynamic_field::add<AttachmentKey, Attachment>(&mut arg0.id, v5, v4);
        };
        let v6 = 0x2::object::id<Seal>(arg1);
        let v7 = BodyAttached{
            lock_ref       : 0x2::object::id_to_bytes(&v6),
            original       : v0,
            polaris_record : arg2,
            state          : arg3,
            lane           : arg4,
            body_ref       : arg5,
            holder         : arg6,
        };
        0x2::event::emit<BodyAttached>(v7);
        let v8 = Tme{statement: tme(b"body", 1, &arg0.name)};
        0x2::event::emit<Tme>(v8);
    }

    public fun attest_digest(arg0: &Lane, arg1: &Seal, arg2: vector<u8>, arg3: u8, arg4: 0x1::string::String, arg5: vector<u8>, arg6: vector<u8>, arg7: u64) : vector<u8> {
        0x1::vector::push_back<u8>(&mut arg2, arg3);
        let v0 = &mut arg2;
        put_len(v0, 0x1::string::as_bytes(&arg4));
        0x1::vector::append<u8>(&mut arg2, arg5);
        0x1::vector::append<u8>(&mut arg2, arg6);
        let v1 = 0x2::object::id<Seal>(arg1);
        let v2 = AttestNonceKey{seal: v1};
        quorum_digest(b"POLARIS_DOOR_ATTEST_BODY_V1|", &arg0.chain_id, 0x2::object::id_to_bytes(&v1), nonce_of<AttestNonceKey>(arg0, v2), arg7, arg2)
    }

    public fun attest_nonce(arg0: &Lane, arg1: 0x2::object::ID) : u64 {
        let v0 = AttestNonceKey{seal: arg1};
        nonce_of<AttestNonceKey>(arg0, v0)
    }

    public fun attestor(arg0: &Lane) : address {
        station(arg0)
    }

    public fun bodies_open(arg0: &Lane) : bool {
        let v0 = BodyBookV2Key{dummy_field: false};
        0x2::dynamic_field::exists<BodyBookV2Key>(&arg0.id, v0)
    }

    public fun body_alive(arg0: &Lane, arg1: &Seal) : bool {
        let v0 = BodyKey{asset_id: arg1.asset_id};
        if (0x2::dynamic_field::exists<BodyKey>(&arg0.id, v0)) {
            return true
        };
        let v1 = ORIGINAL{dummy_field: false};
        let v2 = 0x2::dynamic_object_field::id<ORIGINAL>(&arg1.id, v1);
        if (0x1::option::is_none<0x2::object::ID>(&v2)) {
            return false
        };
        let v3 = AttachmentKey{original: 0x1::option::destroy_some<0x2::object::ID>(v2)};
        if (!0x2::dynamic_field::exists<AttachmentKey>(&arg0.id, v3)) {
            return false
        };
        let v4 = 0x2::dynamic_field::borrow<AttachmentKey, Attachment>(&arg0.id, v3).state;
        v4 == 1 || v4 == 2
    }

    public fun body_asset_id(arg0: &PolarisBody) : vector<u8> {
        arg0.asset_id
    }

    public fun body_book(arg0: &Lane) : (bool, 0x2::object::ID, u64, u64) {
        let v0 = BodyBookV2Key{dummy_field: false};
        if (!0x2::dynamic_field::exists<BodyBookV2Key>(&arg0.id, v0)) {
            return (false, 0x2::object::id<Lane>(arg0), 0, 0)
        };
        let v1 = BodyBookV2Key{dummy_field: false};
        let v2 = 0x2::dynamic_field::borrow<BodyBookV2Key, BodyBook>(&arg0.id, v1);
        (true, v2.display, v2.issued, v2.burned)
    }

    public fun body_card(arg0: &PolarisBody) : (0x1::string::String, 0x1::string::String, vector<u8>, vector<u8>) {
        (arg0.name, arg0.image_url, arg0.polaris_record, arg0.polaris_key)
    }

    public fun body_of(arg0: &Lane, arg1: vector<u8>) : (bool, 0x2::object::ID, vector<u8>, vector<u8>, address) {
        let v0 = BodyKey{asset_id: arg1};
        if (!0x2::dynamic_field::exists<BodyKey>(&arg0.id, v0)) {
            return (false, 0x2::object::id<Lane>(arg0), b"", b"", @0x0)
        };
        let v1 = BodyKey{asset_id: arg1};
        let v2 = 0x2::dynamic_field::borrow<BodyKey, BodyRecord>(&arg0.id, v1);
        (true, v2.body, v2.polaris_record, v2.polaris_key, v2.holder)
    }

    public fun body_origin(arg0: &PolarisBody) : (0x1::string::String, 0x1::string::String, 0x1::string::String, vector<u8>) {
        (arg0.home_lane, arg0.home_collection, arg0.home_token_id, arg0.lock_ref)
    }

    public fun breaker_clear(arg0: &mut Lane, arg1: &0x2::clock::Clock, arg2: &0x2::tx_context::TxContext) {
        live(arg0);
        assert!(0x2::tx_context::sender(arg2) == station(arg0), 4);
        let v0 = 0x2::clock::timestamp_ms(arg1);
        let v1 = 0x2::object::id<Lane>(arg0);
        let v2 = breaker_mut(arg0);
        if (v2.until_ms > v0) {
            v2.until_ms = v0;
            close_ring(v2, v0);
        };
        let v3 = Breaker{
            lane     : v1,
            tripped  : false,
            until_ms : v2.until_ms,
        };
        0x2::event::emit<Breaker>(v3);
    }

    fun breaker_mut(arg0: &mut Lane) : &mut BreakerState {
        let v0 = BreakerV2Key{dummy_field: false};
        if (!0x2::dynamic_field::exists<BreakerV2Key>(&arg0.id, v0)) {
            let v1 = BreakerV2Key{dummy_field: false};
            let v2 = BreakerState{
                until_ms         : 0,
                starts           : vector[],
                ends             : vector[],
                has_pending      : false,
                pending_attestor : @0x0,
                pending_at_ms    : 0,
            };
            0x2::dynamic_field::add<BreakerV2Key, BreakerState>(&mut arg0.id, v1, v2);
        };
        let v3 = BreakerV2Key{dummy_field: false};
        0x2::dynamic_field::borrow_mut<BreakerV2Key, BreakerState>(&mut arg0.id, v3)
    }

    public fun breaker_trip(arg0: &mut Lane, arg1: u64, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) {
        live(arg0);
        assert!(0x2::tx_context::sender(arg3) == station(arg0), 4);
        assert!(arg1 > 0 && arg1 <= 259200000, 14);
        let v0 = 0x2::clock::timestamp_ms(arg2);
        let v1 = 0x2::object::id<Lane>(arg0);
        let v2 = arg0.name;
        let v3 = breaker_mut(arg0);
        close_ring(v3, v0);
        let v4 = if (v0 > 604800000) {
            v0 - 604800000
        } else {
            0
        };
        let v5 = 0;
        let v6 = 0;
        let v7 = 0x1::vector::length<u64>(&v3.starts);
        while (v6 < v7) {
            let v8 = *0x1::vector::borrow<u64>(&v3.starts, v6);
            let v9 = if (v8 > v4) {
                v8
            } else {
                v4
            };
            v5 = v5 + *0x1::vector::borrow<u64>(&v3.ends, v6) - v9;
            v6 = v6 + 1;
        };
        assert!(v5 + arg1 <= 259200000 && v7 < 8, 14);
        0x1::vector::push_back<u64>(&mut v3.starts, v0);
        0x1::vector::push_back<u64>(&mut v3.ends, v0 + arg1);
        v3.until_ms = v0 + arg1;
        let v10 = Breaker{
            lane     : v1,
            tripped  : true,
            until_ms : v0 + arg1,
        };
        0x2::event::emit<Breaker>(v10);
        let v11 = Tme{statement: tme(b"breaker", 1, &v2)};
        0x2::event::emit<Tme>(v11);
    }

    public fun breaker_tripped(arg0: &Lane, arg1: &0x2::clock::Clock) : bool {
        breaker_tripped_at(arg0, 0x2::clock::timestamp_ms(arg1))
    }

    fun breaker_tripped_at(arg0: &Lane, arg1: u64) : bool {
        let v0 = BreakerV2Key{dummy_field: false};
        if (0x2::dynamic_field::exists<BreakerV2Key>(&arg0.id, v0)) {
            let v2 = BreakerV2Key{dummy_field: false};
            0x2::dynamic_field::borrow<BreakerV2Key, BreakerState>(&arg0.id, v2).until_ms > arg1
        } else {
            false
        }
    }

    public fun breaker_until_ms(arg0: &Lane) : u64 {
        let v0 = BreakerV2Key{dummy_field: false};
        if (!0x2::dynamic_field::exists<BreakerV2Key>(&arg0.id, v0)) {
            return 0
        };
        let v1 = BreakerV2Key{dummy_field: false};
        0x2::dynamic_field::borrow<BreakerV2Key, BreakerState>(&arg0.id, v1).until_ms
    }

    fun bump_nonce<T0: copy + drop + store>(arg0: &mut Lane, arg1: T0) {
        if (0x2::dynamic_field::exists<T0>(&arg0.id, arg1)) {
            let v0 = 0x2::dynamic_field::borrow_mut<T0, u64>(&mut arg0.id, arg1);
            *v0 = *v0 + 1;
        } else {
            0x2::dynamic_field::add<T0, u64>(&mut arg0.id, arg1, 1);
        };
    }

    public fun burn_body(arg0: &mut Lane, arg1: PolarisBody, arg2: &0x2::tx_context::TxContext) {
        live(arg0);
        assert!(arg1.lane == 0x2::object::id<Lane>(arg0), 9);
        let PolarisBody {
            id                : v0,
            name              : _,
            description       : _,
            image_url         : _,
            url               : _,
            lane              : _,
            asset_id          : v6,
            polaris_record    : v7,
            polaris_key       : _,
            home_lane         : v9,
            home_collection   : v10,
            home_token_id     : _,
            lock_ref          : _,
            collection_name   : _,
            collection_symbol : _,
            asset             : _,
            record            : _,
            owner_key_hash    : _,
            home_lock         : _,
        } = arg1;
        let v19 = v0;
        0x2::object::delete(v19);
        let v20 = BodyKey{asset_id: v6};
        0x2::dynamic_field::remove<BodyKey, BodyRecord>(&mut arg0.id, v20);
        let v21 = OriginKey{
            home_lane       : v9,
            home_collection : v10,
        };
        let v22 = 0x2::dynamic_field::borrow_mut<OriginKey, OriginGroup>(&mut arg0.id, v21);
        v22.count = v22.count - 1;
        let v23 = BodyBookV2Key{dummy_field: false};
        let v24 = 0x2::dynamic_field::borrow_mut<BodyBookV2Key, BodyBook>(&mut arg0.id, v23);
        v24.burned = v24.burned + 1;
        let v25 = BodyBurned{
            asset_id       : v6,
            body           : 0x2::object::uid_to_inner(&v19),
            holder         : 0x2::tx_context::sender(arg2),
            polaris_record : v7,
        };
        0x2::event::emit<BodyBurned>(v25);
        let v26 = Tme{statement: tme(b"burn", 1, &arg0.name)};
        0x2::event::emit<Tme>(v26);
    }

    fun bytes_lt(arg0: &vector<u8>, arg1: &vector<u8>) : bool {
        let v0 = 0;
        while (v0 < 0x1::vector::length<u8>(arg0)) {
            let v1 = *0x1::vector::borrow<u8>(arg0, v0);
            let v2 = *0x1::vector::borrow<u8>(arg1, v0);
            if (v1 < v2) {
                return true
            };
            if (v1 > v2) {
                return false
            };
            v0 = v0 + 1;
        };
        false
    }

    public fun carry_value(arg0: &mut Lane, arg1: &Seal, arg2: vector<u8>, arg3: 0x1::string::String, arg4: 0x1::string::String, arg5: u128, arg6: vector<u8>, arg7: &0x2::clock::Clock, arg8: &0x2::tx_context::TxContext) {
        live(arg0);
        assert!(0x2::tx_context::sender(arg8) == station(arg0), 4);
        let v0 = origin_of_seal(arg0, arg1);
        let v1 = if (nz32(&arg2)) {
            if (arg5 > 0) {
                if (nz32(&arg6)) {
                    if (0x1::string::length(&arg4) > 0) {
                        0x1::string::length(&arg4) <= 64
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
        assert!(v1, 5);
        assert!(lane_name_ok(&arg3), 12);
        let v2 = SaleKey{
            original : v0,
            lane     : arg3,
            sale_tx  : arg6,
        };
        assert!(!0x2::dynamic_field::exists<SaleKey>(&arg0.id, v2), 8);
        0x2::dynamic_field::add<SaleKey, bool>(&mut arg0.id, v2, true);
        let v3 = ValueKey{original: v0};
        if (!0x2::dynamic_field::exists<ValueKey>(&arg0.id, v3)) {
            let v4 = ValueRecord{
                sales       : 0,
                at_ms       : 0,
                last_amount : 0,
                root        : zero32(),
                last_lane   : txt(b""),
                last_unit   : txt(b""),
            };
            0x2::dynamic_field::add<ValueKey, ValueRecord>(&mut arg0.id, v3, v4);
        };
        let v5 = 0x2::dynamic_field::borrow_mut<ValueKey, ValueRecord>(&mut arg0.id, v3);
        v5.sales = v5.sales + 1;
        v5.at_ms = 0x2::clock::timestamp_ms(arg7);
        v5.last_amount = arg5;
        v5.last_lane = arg3;
        v5.last_unit = arg4;
        v5.root = value_root(&v5.root, &arg3, &arg4, arg5, &arg6);
        let v6 = 0x2::object::id<Seal>(arg1);
        let v7 = ValueCarried{
            lock_ref       : 0x2::object::id_to_bytes(&v6),
            original       : v0,
            polaris_record : arg2,
            sales          : v5.sales,
            lane           : arg3,
            unit           : arg4,
            amount         : arg5,
            sale_tx        : arg6,
            root           : v5.root,
        };
        0x2::event::emit<ValueCarried>(v7);
        let v8 = Tme{statement: tme(b"value", 1, &arg0.name)};
        0x2::event::emit<Tme>(v8);
    }

    fun check_quorum(arg0: &Lane, arg1: &vector<u8>, arg2: u64, arg3: &vector<u8>, arg4: &0x2::clock::Clock) {
        assert!(0x2::clock::timestamp_ms(arg4) / 1000 <= arg2, 22);
        let v0 = IssuersKey{dummy_field: false};
        assert!(0x2::dynamic_field::exists<IssuersKey>(&arg0.id, v0), 21);
        let v1 = IssuersKey{dummy_field: false};
        let v2 = 0x2::dynamic_field::borrow<IssuersKey, IssuerSet>(&arg0.id, v1);
        let v3 = 0x1::vector::length<u8>(arg3);
        let v4 = v3 / 65;
        let v5 = if (v2.threshold > 0) {
            if (v3 % 65 == 0) {
                v4 >= (v2.threshold as u64)
            } else {
                false
            }
        } else {
            false
        };
        assert!(v5, 21);
        let v6 = 0;
        while (v6 < v4) {
            let v7 = (*0x1::vector::borrow<u8>(arg3, v6 * 65) as u64);
            assert!((v6 == 0 || v7 > 0) && v7 < 0x1::vector::length<vector<u8>>(&v2.keys), 21);
            let v8 = slice(arg3, v6 * 65 + 1, v6 * 65 + 65);
            assert!(0x2::ed25519::ed25519_verify(&v8, 0x1::vector::borrow<vector<u8>>(&v2.keys, v7), arg1), 21);
            v6 = v6 + 1;
        };
    }

    fun close_ring(arg0: &mut BreakerState, arg1: u64) {
        let v0 = if (arg1 > 604800000) {
            arg1 - 604800000
        } else {
            0
        };
        let v1 = vector[];
        let v2 = vector[];
        let v3 = 0;
        while (v3 < 0x1::vector::length<u64>(&arg0.starts)) {
            let v4 = *0x1::vector::borrow<u64>(&arg0.starts, v3);
            let v5 = *0x1::vector::borrow<u64>(&arg0.ends, v3);
            let v6 = v5;
            if (v5 > arg1) {
                v6 = arg1;
            };
            if (v6 > v4 && v6 > v0) {
                0x1::vector::push_back<u64>(&mut v1, v4);
                0x1::vector::push_back<u64>(&mut v2, v6);
            };
            v3 = v3 + 1;
        };
        arg0.starts = v1;
        arg0.ends = v2;
    }

    public fun code_version() : u64 {
        3
    }

    public fun complete_release<T0: store + key>(arg0: &Lane, arg1: &mut Seal, arg2: &0x2::clock::Clock) {
        live(arg0);
        assert!(seal_of_lane(arg0, arg1), 9);
        assert!(!arg1.released, 2);
        let v0 = ReleaseRequestKey{dummy_field: false};
        assert!(0x2::dynamic_field::exists<ReleaseRequestKey>(&arg1.id, v0), 25);
        let v1 = ReleaseRequestKey{dummy_field: false};
        let v2 = *0x2::dynamic_field::borrow<ReleaseRequestKey, ReleaseRequest>(&arg1.id, v1);
        assert!(!body_alive(arg0, arg1) || 0x2::clock::timestamp_ms(arg2) >= v2.at_ms + 86400000, 15);
        send<T0>(arg0, arg1, v2.to);
    }

    public fun create_lane(arg0: LaneCap, arg1: 0x1::string::String, arg2: address, arg3: vector<u8>, arg4: vector<0x1::ascii::String>, arg5: vector<0x1::ascii::String>, arg6: &mut 0x2::tx_context::TxContext) {
        assert!(0x1::vector::length<u8>(&arg3) == 32 && arg3 != x"0000000000000000000000000000000000000000000000000000000000000000", 11);
        assert!(lane_name_ok(&arg1), 12);
        let LaneCap { id: v0 } = arg0;
        0x2::object::delete(v0);
        0x2::transfer::share_object<Lane>(new_lane(arg1, arg2, arg3, arg4, arg5, arg6));
    }

    public fun create_tvl<T0>(arg0: &Lane, arg1: &mut 0x2::tx_context::TxContext) {
        live(arg0);
        assert!(0x2::tx_context::sender(arg1) == station(arg0), 4);
        let v0 = 0x1::type_name::into_string(0x1::type_name::with_original_ids<T0>());
        assert!(0x1::vector::contains<0x1::ascii::String>(&arg0.allowed_stables, &v0), 10);
        let v1 = Tvl<T0>{
            id        : 0x2::object::new(arg1),
            lane      : 0x2::object::id<Lane>(arg0),
            lane_name : arg0.name,
            locked    : 0x2::balance::zero<T0>(),
        };
        0x2::transfer::share_object<Tvl<T0>>(v1);
    }

    fun dec(arg0: u64) : vector<u8> {
        if (arg0 == 0) {
            return b"0"
        };
        let v0 = 0x1::vector::empty<u8>();
        while (arg0 > 0) {
            0x1::vector::push_back<u8>(&mut v0, ((48 + arg0 % 10) as u8));
            arg0 = arg0 / 10;
        };
        0x1::vector::reverse<u8>(&mut v0);
        v0
    }

    fun door_id_bytes() : vector<u8> {
        let v0 = 0x1::type_name::with_original_ids<Lane>();
        let v1 = 0x1::type_name::address_string(&v0);
        0x2::address::to_bytes(0x2::address::from_ascii_bytes(0x1::ascii::as_bytes(&v1)))
    }

    fun ed25519_address(arg0: &vector<u8>) : address {
        let v0 = x"00";
        0x1::vector::append<u8>(&mut v0, *arg0);
        0x2::address::from_bytes(0x2::hash::blake2b256(&v0))
    }

    fun framework_address(arg0: u8) : 0x1::ascii::String {
        let v0 = 0x1::vector::empty<u8>();
        let v1 = 0;
        while (v1 < 63) {
            0x1::vector::push_back<u8>(&mut v0, 48);
            v1 = v1 + 1;
        };
        0x1::vector::push_back<u8>(&mut v0, 48 + arg0);
        0x1::ascii::string(v0)
    }

    fun hand_over(arg0: &mut Lane, arg1: vector<u8>, arg2: AmountLock, arg3: u64, arg4: vector<u8>, arg5: vector<u8>, arg6: vector<u8>, arg7: vector<u8>, arg8: bool, arg9: &0x2::clock::Clock) {
        let v0 = if (arg8) {
            true
        } else if (arg5 == arg6) {
            true
        } else {
            arg5 == arg2.release_key_digest
        };
        if (v0) {
            mark_amount_digest(arg0, &arg7);
            let v1 = amount_lock_mut(arg0, arg1);
            v1.release_key_digest = arg7;
            v1.generation = v1.generation + 1;
            let v2 = AmountKept{
                lock_ref           : arg1,
                release_key_digest : arg7,
                generation         : arg2.generation + 1,
                amount             : arg2.amount,
                refused_digest     : arg5,
            };
            0x2::event::emit<AmountKept>(v2);
            let v3 = Tme{statement: tme(b"keep_units", arg2.amount, &arg0.name)};
            0x2::event::emit<Tme>(v3);
            return
        };
        mark_amount_digest(arg0, &arg5);
        if (arg3 == arg2.amount) {
            let v4 = amount_lock_mut(arg0, arg1);
            v4.polaris_key = arg4;
            v4.release_key_digest = arg5;
            v4.generation = v4.generation + 1;
            let v5 = AmountRebound{
                lock_ref               : arg1,
                new_polaris_key        : arg4,
                new_release_key_digest : arg5,
                generation             : arg2.generation + 1,
                amount                 : arg3,
                receiver_lock          : arg1,
                remainder_lock         : b"",
            };
            0x2::event::emit<AmountRebound>(v5);
        } else {
            let v6 = amount_lock_mut(arg0, arg1);
            v6.spent = true;
            mark_amount_digest(arg0, &arg6);
            let v7 = new_amount_lock(arg0, arg2.depositor, arg2.asset, arg2.coin_type, arg3, arg4, arg5, arg1, 0x2::clock::timestamp_ms(arg9));
            let v8 = new_amount_lock(arg0, arg2.depositor, arg2.asset, arg2.coin_type, arg2.amount - arg3, arg2.polaris_key, arg6, arg1, 0x2::clock::timestamp_ms(arg9));
            let v9 = AmountRebound{
                lock_ref               : arg1,
                new_polaris_key        : arg4,
                new_release_key_digest : arg5,
                generation             : 0,
                amount                 : arg3,
                receiver_lock          : v7,
                remainder_lock         : v8,
            };
            0x2::event::emit<AmountRebound>(v9);
        };
        let v10 = Tme{statement: tme(b"rebind_units", arg3, &arg0.name)};
        0x2::event::emit<Tme>(v10);
    }

    public fun has_body(arg0: &Lane, arg1: vector<u8>) : bool {
        let v0 = BodyKey{asset_id: arg1};
        0x2::dynamic_field::exists<BodyKey>(&arg0.id, v0)
    }

    public fun has_view(arg0: &Lane, arg1: vector<u8>) : bool {
        let v0 = ViewKey{asset_id: arg1};
        0x2::dynamic_field::exists_<ViewKey>(&arg0.id, v0)
    }

    fun hex(arg0: &vector<u8>) : 0x1::string::String {
        let v0 = b"0123456789abcdef";
        let v1 = 0x1::vector::empty<u8>();
        let v2 = 0;
        while (v2 < 0x1::vector::length<u8>(arg0)) {
            let v3 = *0x1::vector::borrow<u8>(arg0, v2);
            0x1::vector::push_back<u8>(&mut v1, *0x1::vector::borrow<u8>(&v0, ((v3 >> 4) as u64)));
            0x1::vector::push_back<u8>(&mut v1, *0x1::vector::borrow<u8>(&v0, ((v3 & 15) as u64)));
            v2 = v2 + 1;
        };
        0x1::string::utf8(v1)
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = LaneCap{id: 0x2::object::new(arg0)};
        0x2::transfer::transfer<LaneCap>(v0, 0x2::tx_context::sender(arg0));
    }

    public(friend) fun init_issuers(arg0: &mut Lane, arg1: vector<vector<u8>>, arg2: u8) {
        live(arg0);
        let v0 = 0x2::object::id<Lane>(arg0);
        let v1 = station(arg0);
        let v2 = issuers_mut(arg0);
        assert!(!v2.initialized, 27);
        assert!(issuers_ok(v1, &arg1, arg2), 28);
        v2.initialized = true;
        v2.keys = arg1;
        v2.threshold = arg2;
        let v3 = IssuersChanged{
            lane      : v0,
            keys      : arg1,
            threshold : arg2,
        };
        0x2::event::emit<IssuersChanged>(v3);
    }

    public fun is_amount_sealed(arg0: &Lane, arg1: vector<u8>) : bool {
        let v0 = AmountLockKey{lock_ref: arg1};
        if (0x2::dynamic_field::exists_<AmountLockKey>(&arg0.id, v0)) {
            let v2 = AmountLockKey{lock_ref: arg1};
            !0x2::dynamic_field::borrow<AmountLockKey, AmountLock>(&arg0.id, v2).spent
        } else {
            false
        }
    }

    public fun is_sealed(arg0: &Seal) : bool {
        !arg0.released
    }

    fun is_sui<T0>() : bool {
        0x1::type_name::with_original_ids<T0>() == 0x1::type_name::with_original_ids<0x2::sui::SUI>()
    }

    public fun issue_body_of(arg0: &mut Lane, arg1: vector<u8>, arg2: address, arg3: vector<u8>, arg4: vector<u8>, arg5: 0x1::string::String, arg6: 0x1::string::String, arg7: 0x1::string::String, arg8: 0x1::string::String, arg9: 0x1::string::String, arg10: vector<u8>, arg11: 0x1::string::String, arg12: 0x1::string::String, arg13: &mut 0x2::tx_context::TxContext) {
        abort 26
    }

    public fun issue_body_v2(arg0: &mut Lane, arg1: vector<u8>, arg2: address, arg3: vector<u8>, arg4: vector<u8>, arg5: 0x1::string::String, arg6: 0x1::string::String, arg7: 0x1::string::String, arg8: 0x1::string::String, arg9: 0x1::string::String, arg10: vector<u8>, arg11: 0x1::string::String, arg12: 0x1::string::String, arg13: u64, arg14: vector<u8>, arg15: &0x2::clock::Clock, arg16: &mut 0x2::tx_context::TxContext) {
        live(arg0);
        assert!(0x2::tx_context::sender(arg16) == station(arg0), 4);
        let v0 = BodyBookV2Key{dummy_field: false};
        assert!(0x2::dynamic_field::exists<BodyBookV2Key>(&arg0.id, v0), 19);
        assert!(lane_name_ok(&arg7), 12);
        let v1 = if (0x1::string::length(&arg8) <= 128) {
            if (0x1::string::length(&arg9) <= 128) {
                0x1::vector::length<u8>(&arg10) == 32
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 5);
        let v2 = if (nz32(&arg1)) {
            if (arg2 != @0x0) {
                if (nz32(&arg3)) {
                    nz32(&arg4)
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
        let v3 = issue_digest(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13);
        check_quorum(arg0, &v3, arg13, &arg14, arg15);
        let v4 = IssueNonceKey{asset_id: arg1};
        bump_nonce<IssueNonceKey>(arg0, v4);
        let v5 = BodyKey{asset_id: arg1};
        assert!(!0x2::dynamic_field::exists<BodyKey>(&arg0.id, v5), 18);
        let v6 = OriginKey{
            home_lane       : arg7,
            home_collection : arg8,
        };
        if (!0x2::dynamic_field::exists<OriginKey>(&arg0.id, v6)) {
            let v7 = if (0x1::string::length(&arg11) == 0) {
                txt(b"Polaris Asset")
            } else {
                arg11
            };
            let v8 = if (0x1::string::length(&arg12) == 0) {
                txt(b"PLSA")
            } else {
                arg12
            };
            let v9 = OriginGroup{
                name   : v7,
                symbol : v8,
                count  : 0,
            };
            0x2::dynamic_field::add<OriginKey, OriginGroup>(&mut arg0.id, v6, v9);
            let v10 = BodyGroupOpened{
                home_lane       : arg7,
                home_collection : arg8,
                name            : v7,
                symbol          : v8,
            };
            0x2::event::emit<BodyGroupOpened>(v10);
        };
        let v11 = 0x2::dynamic_field::borrow_mut<OriginKey, OriginGroup>(&mut arg0.id, v6);
        v11.count = v11.count + 1;
        let v12 = v11.symbol;
        let v13 = BodyBookV2Key{dummy_field: false};
        let v14 = 0x2::dynamic_field::borrow_mut<BodyBookV2Key, BodyBook>(&mut arg0.id, v13);
        v14.issued = v14.issued + 1;
        let v15 = b"Polaris asset body on ";
        0x1::vector::append<u8>(&mut v15, *0x1::string::as_bytes(&arg0.name));
        let v16 = PolarisBody{
            id                : 0x2::object::new(arg16),
            name              : arg5,
            description       : 0x1::string::utf8(v15),
            image_url         : arg6,
            url               : v14.project_url,
            lane              : 0x2::object::id<Lane>(arg0),
            asset_id          : arg1,
            polaris_record    : arg3,
            polaris_key       : arg4,
            home_lane         : arg7,
            home_collection   : arg8,
            home_token_id     : arg9,
            lock_ref          : arg10,
            collection_name   : v11.name,
            collection_symbol : v12,
            asset             : hex(&arg1),
            record            : hex(&arg3),
            owner_key_hash    : hex(&arg4),
            home_lock         : hex(&arg10),
        };
        let v17 = 0x2::object::id<PolarisBody>(&v16);
        let v18 = BodyKey{asset_id: arg1};
        let v19 = BodyRecord{
            body           : v17,
            polaris_record : arg3,
            polaris_key    : arg4,
            holder         : arg2,
        };
        0x2::dynamic_field::add<BodyKey, BodyRecord>(&mut arg0.id, v18, v19);
        let v20 = BodyIssued{
            asset_id       : arg1,
            body           : v17,
            to             : arg2,
            polaris_record : arg3,
            polaris_key    : arg4,
        };
        0x2::event::emit<BodyIssued>(v20);
        let v21 = BodyOrigin{
            asset_id        : arg1,
            body            : v17,
            lock_ref        : arg10,
            home_lane       : arg7,
            home_collection : arg8,
            home_token_id   : arg9,
        };
        0x2::event::emit<BodyOrigin>(v21);
        let v22 = Tme{statement: tme(b"issue", 1, &arg0.name)};
        0x2::event::emit<Tme>(v22);
        0x2::transfer::public_transfer<PolarisBody>(v16, arg2);
    }

    public fun issue_digest(arg0: &Lane, arg1: vector<u8>, arg2: address, arg3: vector<u8>, arg4: vector<u8>, arg5: 0x1::string::String, arg6: 0x1::string::String, arg7: 0x1::string::String, arg8: 0x1::string::String, arg9: 0x1::string::String, arg10: vector<u8>, arg11: 0x1::string::String, arg12: 0x1::string::String, arg13: u64) : vector<u8> {
        let v0 = 0x2::address::to_bytes(arg2);
        0x1::vector::append<u8>(&mut v0, arg3);
        0x1::vector::append<u8>(&mut v0, arg4);
        let v1 = &mut v0;
        put_len(v1, 0x1::string::as_bytes(&arg5));
        let v2 = &mut v0;
        put_len(v2, 0x1::string::as_bytes(&arg6));
        let v3 = &mut v0;
        put_len(v3, 0x1::string::as_bytes(&arg7));
        let v4 = &mut v0;
        put_len(v4, 0x1::string::as_bytes(&arg8));
        let v5 = &mut v0;
        put_len(v5, 0x1::string::as_bytes(&arg9));
        0x1::vector::append<u8>(&mut v0, arg10);
        let v6 = &mut v0;
        put_len(v6, 0x1::string::as_bytes(&arg11));
        let v7 = &mut v0;
        put_len(v7, 0x1::string::as_bytes(&arg12));
        let v8 = IssueNonceKey{asset_id: arg1};
        quorum_digest(b"POLARIS_DOOR_ISSUE_BODY_V1|", &arg0.chain_id, arg1, nonce_of<IssueNonceKey>(arg0, v8), arg13, v0)
    }

    public fun issue_nonce(arg0: &Lane, arg1: vector<u8>) : u64 {
        let v0 = IssueNonceKey{asset_id: arg1};
        nonce_of<IssueNonceKey>(arg0, v0)
    }

    public fun issuers(arg0: &Lane) : (vector<vector<u8>>, u8) {
        let v0 = IssuersKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<IssuersKey>(&arg0.id, v0)) {
            return (vector[], 0)
        };
        let v1 = IssuersKey{dummy_field: false};
        let v2 = 0x2::dynamic_field::borrow<IssuersKey, IssuerSet>(&arg0.id, v1);
        (v2.keys, v2.threshold)
    }

    fun issuers_mut(arg0: &mut Lane) : &mut IssuerSet {
        let v0 = IssuersKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<IssuersKey>(&arg0.id, v0)) {
            let v1 = IssuersKey{dummy_field: false};
            let v2 = IssuerSet{
                initialized       : false,
                keys              : vector[],
                threshold         : 0,
                pending_keys      : vector[],
                pending_threshold : 0,
                pending_at_ms     : 0,
            };
            0x2::dynamic_field::add<IssuersKey, IssuerSet>(&mut arg0.id, v1, v2);
        };
        let v3 = IssuersKey{dummy_field: false};
        0x2::dynamic_field::borrow_mut<IssuersKey, IssuerSet>(&mut arg0.id, v3)
    }

    fun issuers_ok(arg0: address, arg1: &vector<vector<u8>>, arg2: u8) : bool {
        let v0 = 0x1::vector::length<vector<u8>>(arg1);
        let v1 = if (v0 == 0) {
            true
        } else if (v0 > 16) {
            true
        } else if (arg2 == 0) {
            true
        } else {
            (arg2 as u64) > v0
        };
        if (v1) {
            return false
        };
        let v2 = 0;
        while (v2 < v0) {
            let v3 = 0x1::vector::borrow<vector<u8>>(arg1, v2);
            if (0x1::vector::length<u8>(v3) != 32) {
                return false
            };
            if (v2 > 0 && !bytes_lt(0x1::vector::borrow<vector<u8>>(arg1, v2 - 1), v3)) {
                return false
            };
            if (ed25519_address(v3) == arg0) {
                return false
            };
            v2 = v2 + 1;
        };
        true
    }

    fun lane_name_ok(arg0: &0x1::string::String) : bool {
        let v0 = 0x1::string::as_bytes(arg0);
        let v1 = 0x1::vector::length<u8>(v0);
        if (v1 == 0 || v1 > 32) {
            return false
        };
        let v2 = 0;
        while (v2 < v1) {
            let v3 = *0x1::vector::borrow<u8>(v0, v2);
            let v4 = if (v3 >= 97 && v3 <= 122) {
                true
            } else if (v3 >= 48 && v3 <= 57) {
                true
            } else {
                v3 == 95
            };
            if (!v4) {
                return false
            };
            v2 = v2 + 1;
        };
        true
    }

    fun live(arg0: &Lane) {
        assert!(version(arg0) == 3, 30);
    }

    fun mark_amount_digest(arg0: &mut Lane, arg1: &vector<u8>) {
        assert!(nz32(arg1), 5);
        if (!0x2::table::contains<vector<u8>, bool>(&arg0.used_digests, *arg1)) {
            0x2::table::add<vector<u8>, bool>(&mut arg0.used_digests, *arg1, true);
        };
    }

    public(friend) fun migrate(arg0: &mut Lane) {
        let v0 = version(arg0);
        assert!(v0 < 3, 30);
        if (v0 == 1) {
            arg0.attestor = @0x0;
            let v1 = StationKey{dummy_field: false};
            0x2::dynamic_field::add<StationKey, address>(&mut arg0.id, v1, arg0.attestor);
            let v2 = BreakerKey{dummy_field: false};
            if (0x2::dynamic_field::exists<BreakerKey>(&arg0.id, v2)) {
                let v3 = BreakerKey{dummy_field: false};
                let v4 = BreakerV2Key{dummy_field: false};
                0x2::dynamic_field::add<BreakerV2Key, BreakerState>(&mut arg0.id, v4, 0x2::dynamic_field::remove<BreakerKey, BreakerState>(&mut arg0.id, v3));
            };
            let v5 = BreakerKey{dummy_field: false};
            let v6 = Closed{version: 3};
            0x2::dynamic_field::add<BreakerKey, Closed>(&mut arg0.id, v5, v6);
            let v7 = BodyBookKey{dummy_field: false};
            if (0x2::dynamic_field::exists<BodyBookKey>(&arg0.id, v7)) {
                let v8 = BodyBookKey{dummy_field: false};
                let v9 = BodyBookV2Key{dummy_field: false};
                0x2::dynamic_field::add<BodyBookV2Key, BodyBook>(&mut arg0.id, v9, 0x2::dynamic_field::remove<BodyBookKey, BodyBook>(&mut arg0.id, v8));
            };
            let v10 = BodyBookKey{dummy_field: false};
            let v11 = Closed{version: 3};
            0x2::dynamic_field::add<BodyBookKey, Closed>(&mut arg0.id, v10, v11);
            let v12 = VersionKey{dummy_field: false};
            0x2::dynamic_field::add<VersionKey, u64>(&mut arg0.id, v12, 3);
        } else {
            let v13 = VersionKey{dummy_field: false};
            *0x2::dynamic_field::borrow_mut<VersionKey, u64>(&mut arg0.id, v13) = 3;
        };
        let v14 = LaneMigrated{
            lane    : 0x2::object::id<Lane>(arg0),
            from    : v0,
            version : 3,
        };
        0x2::event::emit<LaneMigrated>(v14);
    }

    fun new_amount_lock(arg0: &mut Lane, arg1: address, arg2: vector<u8>, arg3: 0x1::ascii::String, arg4: u64, arg5: vector<u8>, arg6: vector<u8>, arg7: vector<u8>, arg8: u64) : vector<u8> {
        let v0 = AmountNonceKey{dummy_field: false};
        let v1 = if (0x2::dynamic_field::exists_<AmountNonceKey>(&arg0.id, v0)) {
            let v2 = AmountNonceKey{dummy_field: false};
            let v3 = 0x2::dynamic_field::borrow_mut<AmountNonceKey, u64>(&mut arg0.id, v2);
            *v3 = *v3 + 1;
            *v3
        } else {
            let v4 = AmountNonceKey{dummy_field: false};
            0x2::dynamic_field::add<AmountNonceKey, u64>(&mut arg0.id, v4, 1);
            1
        };
        let v5 = amount_lock_ref(arg0, v1);
        let v6 = AmountLockKey{lock_ref: v5};
        let v7 = AmountLock{
            depositor          : arg1,
            asset              : arg2,
            coin_type          : arg3,
            amount             : arg4,
            polaris_key        : arg5,
            release_key_digest : arg6,
            generation         : 0,
            sealed_at_ms       : arg8,
            spent              : false,
        };
        0x2::dynamic_field::add<AmountLockKey, AmountLock>(&mut arg0.id, v6, v7);
        let v8 = AmountSealed{
            lock_ref           : v5,
            depositor          : arg1,
            asset              : arg2,
            coin_type          : arg3,
            amount             : arg4,
            polaris_key        : arg5,
            release_key_digest : arg6,
            from_lock          : arg7,
        };
        0x2::event::emit<AmountSealed>(v8);
        v5
    }

    fun new_lane(arg0: 0x1::string::String, arg1: address, arg2: vector<u8>, arg3: vector<0x1::ascii::String>, arg4: vector<0x1::ascii::String>, arg5: &mut 0x2::tx_context::TxContext) : Lane {
        let v0 = Lane{
            id              : 0x2::object::new(arg5),
            name            : arg0,
            attestor        : @0x0,
            seal_count      : 0,
            used_digests    : 0x2::table::new<vector<u8>, bool>(arg5),
            chain_id        : arg2,
            allowed_types   : arg3,
            allowed_stables : arg4,
        };
        let v1 = StationKey{dummy_field: false};
        0x2::dynamic_field::add<StationKey, address>(&mut v0.id, v1, arg1);
        let v2 = VersionKey{dummy_field: false};
        0x2::dynamic_field::add<VersionKey, u64>(&mut v0.id, v2, 3);
        v0
    }

    fun no_lane() : 0x2::object::ID {
        0x2::object::id_from_address(@0x0)
    }

    fun nonce_of<T0: copy + drop + store>(arg0: &Lane, arg1: T0) : u64 {
        if (0x2::dynamic_field::exists<T0>(&arg0.id, arg1)) {
            *0x2::dynamic_field::borrow<T0, u64>(&arg0.id, arg1)
        } else {
            0
        }
    }

    fun nz32(arg0: &vector<u8>) : bool {
        0x1::vector::length<u8>(arg0) == 32 && *arg0 != zero32()
    }

    fun open_amount_lock(arg0: &Lane, arg1: vector<u8>) : AmountLock {
        let v0 = AmountLockKey{lock_ref: arg1};
        assert!(0x2::dynamic_field::exists_<AmountLockKey>(&arg0.id, v0), 32);
        let v1 = AmountLockKey{lock_ref: arg1};
        let v2 = *0x2::dynamic_field::borrow<AmountLockKey, AmountLock>(&arg0.id, v1);
        assert!(!v2.spent, 2);
        v2
    }

    public fun open_bodies(arg0: &mut Lane, arg1: &mut 0x2::display_registry::DisplayRegistry, arg2: 0x1::string::String, arg3: &mut 0x2::tx_context::TxContext) {
        live(arg0);
        assert!(0x2::tx_context::sender(arg3) == station(arg0), 4);
        let v0 = BodyBookV2Key{dummy_field: false};
        assert!(!0x2::dynamic_field::exists<BodyBookV2Key>(&arg0.id, v0), 20);
        assert!(0x1::string::length(&arg2) <= 256, 5);
        let (v1, v2) = 0x2::display_registry::new<PolarisBody>(arg1, 0x1::internal::permit<PolarisBody>(), arg3);
        let v3 = v2;
        let v4 = v1;
        0x2::display_registry::set<PolarisBody>(&mut v4, &v3, txt(b"name"), txt(b"{name}"));
        0x2::display_registry::set<PolarisBody>(&mut v4, &v3, txt(b"description"), txt(b"{description}"));
        0x2::display_registry::set<PolarisBody>(&mut v4, &v3, txt(b"image_url"), txt(b"{image_url}"));
        0x2::display_registry::set<PolarisBody>(&mut v4, &v3, txt(b"link"), txt(b"{url}"));
        0x2::display_registry::set<PolarisBody>(&mut v4, &v3, txt(b"project_url"), arg2);
        0x2::display_registry::set<PolarisBody>(&mut v4, &v3, txt(b"creator"), txt(b"Polaris"));
        0x2::display_registry::set<PolarisBody>(&mut v4, &v3, txt(b"collection"), txt(b"{collection_name}"));
        0x2::display_registry::set<PolarisBody>(&mut v4, &v3, txt(b"symbol"), txt(b"{collection_symbol}"));
        0x2::display_registry::set<PolarisBody>(&mut v4, &v3, txt(b"home_chain"), txt(b"{home_lane}"));
        0x2::display_registry::set<PolarisBody>(&mut v4, &v3, txt(b"home_collection"), txt(b"{home_collection}"));
        0x2::display_registry::set<PolarisBody>(&mut v4, &v3, txt(b"home_token_id"), txt(b"{home_token_id}"));
        0x2::display_registry::set<PolarisBody>(&mut v4, &v3, txt(b"home_lock"), txt(b"{home_lock}"));
        0x2::display_registry::set<PolarisBody>(&mut v4, &v3, txt(b"polaris_record"), txt(b"{record}"));
        0x2::display_registry::set<PolarisBody>(&mut v4, &v3, txt(b"owner_key_hash"), txt(b"{owner_key_hash}"));
        0x2::display_registry::set<PolarisBody>(&mut v4, &v3, txt(b"asset_id"), txt(b"{asset}"));
        0x2::display_registry::set<PolarisBody>(&mut v4, &v3, txt(b"statement"), tme(b"body", 1, &arg0.name));
        let v5 = 0x2::object::id<0x2::display_registry::Display<PolarisBody>>(&v4);
        0x2::display_registry::share<PolarisBody>(v4);
        let v6 = BodyDisplayCapKey{dummy_field: false};
        0x2::dynamic_object_field::add<BodyDisplayCapKey, 0x2::display_registry::DisplayCap<PolarisBody>>(&mut arg0.id, v6, v3);
        let v7 = BodyBookV2Key{dummy_field: false};
        let v8 = BodyBook{
            issued      : 0,
            burned      : 0,
            project_url : arg2,
            display     : v5,
        };
        0x2::dynamic_field::add<BodyBookV2Key, BodyBook>(&mut arg0.id, v7, v8);
        let v9 = BodiesOpened{
            lane        : 0x2::object::id<Lane>(arg0),
            display     : v5,
            project_url : arg2,
        };
        0x2::event::emit<BodiesOpened>(v9);
    }

    public fun open_view(arg0: &mut Lane, arg1: vector<u8>, arg2: 0x1::string::String, arg3: vector<u8>, arg4: vector<u8>, arg5: vector<u8>, arg6: vector<u8>, arg7: address, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) {
        live(arg0);
        assert!(0x2::tx_context::sender(arg9) == station(arg0), 4);
        let v0 = if (0x1::vector::length<u8>(&arg1) == 32) {
            if (0x1::vector::length<u8>(&arg5) == 32) {
                if (0x1::vector::length<u8>(&arg6) == 32) {
                    0x1::vector::length<u8>(&arg3) == 32
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 5);
        assert!(lane_name_ok(&arg2), 12);
        let v1 = ViewKey{asset_id: arg1};
        assert!(!0x2::dynamic_field::exists_<ViewKey>(&arg0.id, v1), 17);
        let v2 = View{
            id              : 0x2::object::new(arg9),
            lane            : 0x2::object::id<Lane>(arg0),
            asset_id        : arg1,
            home_lane       : arg2,
            home_ref_digest : arg3,
            lock_ref        : arg4,
            polaris_record  : arg5,
            polaris_key     : arg6,
            holder          : arg7,
            opened_at_ms    : 0x2::clock::timestamp_ms(arg8),
        };
        let v3 = ViewKey{asset_id: arg1};
        0x2::dynamic_field::add<ViewKey, 0x2::object::ID>(&mut arg0.id, v3, 0x2::object::id<View>(&v2));
        let v4 = ViewOpened{
            view            : 0x2::object::id<View>(&v2),
            asset_id        : arg1,
            home_lane       : arg2,
            home_ref_digest : arg3,
            lock_ref        : arg4,
            polaris_record  : arg5,
            polaris_key     : arg6,
            holder          : arg7,
        };
        0x2::event::emit<ViewOpened>(v4);
        let v5 = Tme{statement: tme(b"view", 1, &arg0.name)};
        0x2::event::emit<Tme>(v5);
        0x2::transfer::share_object<View>(v2);
    }

    public fun origin_group(arg0: &Lane, arg1: 0x1::string::String, arg2: 0x1::string::String) : (bool, 0x1::string::String, 0x1::string::String, u64) {
        let v0 = OriginKey{
            home_lane       : arg1,
            home_collection : arg2,
        };
        if (!0x2::dynamic_field::exists<OriginKey>(&arg0.id, v0)) {
            return (false, txt(b""), txt(b""), 0)
        };
        let v1 = 0x2::dynamic_field::borrow<OriginKey, OriginGroup>(&arg0.id, v0);
        (true, v1.name, v1.symbol, v1.count)
    }

    fun origin_of_seal(arg0: &mut Lane, arg1: &Seal) : 0x2::object::ID {
        assert!(seal_of_lane(arg0, arg1), 9);
        let v0 = SealOriginalKey{seal: 0x2::object::id<Seal>(arg1)};
        if (0x2::dynamic_field::exists<SealOriginalKey>(&arg0.id, v0)) {
            return *0x2::dynamic_field::borrow<SealOriginalKey, 0x2::object::ID>(&arg0.id, v0)
        };
        let v1 = ORIGINAL{dummy_field: false};
        let v2 = 0x2::dynamic_object_field::id<ORIGINAL>(&arg1.id, v1);
        assert!(0x1::option::is_some<0x2::object::ID>(&v2), 2);
        let v3 = 0x1::option::destroy_some<0x2::object::ID>(v2);
        0x2::dynamic_field::add<SealOriginalKey, 0x2::object::ID>(&mut arg0.id, v0, v3);
        v3
    }

    public fun original_of(arg0: &Lane, arg1: &Seal) : 0x1::option::Option<0x2::object::ID> {
        let v0 = SealOriginalKey{seal: 0x2::object::id<Seal>(arg1)};
        if (0x2::dynamic_field::exists<SealOriginalKey>(&arg0.id, v0)) {
            return 0x1::option::some<0x2::object::ID>(*0x2::dynamic_field::borrow<SealOriginalKey, 0x2::object::ID>(&arg0.id, v0))
        };
        let v1 = ORIGINAL{dummy_field: false};
        0x2::dynamic_object_field::id<ORIGINAL>(&arg1.id, v1)
    }

    public fun pay_fee<T0>(arg0: &mut Tvl<T0>, arg1: 0x2::coin::Coin<T0>, arg2: u64, arg3: 0x1::ascii::String, arg4: &mut 0x2::tx_context::TxContext) {
        let v0 = (((arg2 as u128) * (5 as u128) / 1000) as u64);
        assert!(v0 > 0 && 0x2::coin::value<T0>(&arg1) == v0, 6);
        0x2::balance::join<T0>(&mut arg0.locked, 0x2::coin::into_balance<T0>(arg1));
        let v1 = FeeLocked{
            tvl         : 0x2::object::id<Tvl<T0>>(arg0),
            lane        : arg0.lane,
            coin_type   : 0x1::type_name::into_string(0x1::type_name::with_original_ids<T0>()),
            from        : 0x2::tx_context::sender(arg4),
            amount      : v0,
            asset       : arg3,
            trade_value : arg2,
        };
        0x2::event::emit<FeeLocked>(v1);
        let v2 = Tme{statement: tme(b"fee_units", v0, &arg0.lane_name)};
        0x2::event::emit<Tme>(v2);
    }

    public fun pending_issuers(arg0: &Lane) : (vector<vector<u8>>, u8, u64) {
        let v0 = IssuersKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<IssuersKey>(&arg0.id, v0)) {
            return (vector[], 0, 0)
        };
        let v1 = IssuersKey{dummy_field: false};
        let v2 = 0x2::dynamic_field::borrow<IssuersKey, IssuerSet>(&arg0.id, v1);
        (v2.pending_keys, v2.pending_threshold, v2.pending_at_ms)
    }

    fun put_len(arg0: &mut vector<u8>, arg1: &vector<u8>) {
        let v0 = 0x1::vector::length<u8>(arg1);
        0x1::vector::push_back<u8>(arg0, ((v0 >> 24 & 255) as u8));
        0x1::vector::push_back<u8>(arg0, ((v0 >> 16 & 255) as u8));
        0x1::vector::push_back<u8>(arg0, ((v0 >> 8 & 255) as u8));
        0x1::vector::push_back<u8>(arg0, ((v0 & 255) as u8));
        0x1::vector::append<u8>(arg0, *arg1);
    }

    fun quorum_digest(arg0: vector<u8>, arg1: &vector<u8>, arg2: vector<u8>, arg3: u64, arg4: u64, arg5: vector<u8>) : vector<u8> {
        0x1::vector::append<u8>(&mut arg0, *arg1);
        0x1::vector::append<u8>(&mut arg0, door_id_bytes());
        0x1::vector::append<u8>(&mut arg0, arg2);
        0x1::vector::append<u8>(&mut arg0, u64_be(arg3));
        0x1::vector::append<u8>(&mut arg0, u64_be(arg4));
        0x1::vector::append<u8>(&mut arg0, 0x1::hash::sha2_256(arg5));
        0x1::hash::sha2_256(arg0)
    }

    public fun rebind(arg0: &mut Lane, arg1: &mut Seal, arg2: vector<u8>, arg3: vector<u8>, arg4: vector<u8>, arg5: vector<u8>) {
        live(arg0);
        assert!(!arg1.released, 2);
        assert!(seal_of_lane(arg0, arg1), 9);
        let v0 = ReleaseRequestKey{dummy_field: false};
        assert!(!0x2::dynamic_field::exists<ReleaseRequestKey>(&arg1.id, v0), 29);
        assert!(0x1::vector::length<u8>(&arg2) == 32 && 0x1::vector::length<u8>(&arg3) == 32, 5);
        assert!(!0x2::table::contains<vector<u8>, bool>(&arg0.used_digests, arg3), 8);
        let v1 = 0x2::object::id<Seal>(arg1);
        let v2 = rebind_message(&arg0.chain_id, 0x2::object::id_to_bytes(&v1), arg1.generation, arg3, arg2);
        assert!(verify_lamport(&arg1.release_key_digest, &v2, &arg4, &arg5), 7);
        0x2::table::add<vector<u8>, bool>(&mut arg0.used_digests, arg3, true);
        arg1.polaris_key = arg2;
        arg1.release_key_digest = arg3;
        arg1.generation = arg1.generation + 1;
        let v3 = Rebound{
            seal                   : 0x2::object::id<Seal>(arg1),
            new_polaris_key        : arg2,
            new_release_key_digest : arg3,
            generation             : arg1.generation,
        };
        0x2::event::emit<Rebound>(v3);
        let v4 = Tme{statement: tme(b"rebind", 1, &arg0.name)};
        0x2::event::emit<Tme>(v4);
    }

    public fun rebind_amount(arg0: &mut Lane, arg1: vector<u8>, arg2: u64, arg3: vector<u8>, arg4: vector<u8>, arg5: vector<u8>, arg6: vector<u8>, arg7: vector<u8>, arg8: &0x2::clock::Clock) {
        live(arg0);
        let v0 = open_amount_lock(arg0, arg1);
        assert!(arg2 > 0 && arg2 <= v0.amount, 31);
        let v1 = if (nz32(&arg3)) {
            if (nz32(&arg4)) {
                if (nz32(&arg5)) {
                    arg5 != v0.release_key_digest
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 5);
        let v2 = amount_rebind_message(&arg0.chain_id, door_id_bytes(), arg1, v0.generation, v0.asset, v0.amount, arg2, arg3, arg4, arg5);
        assert!(verify_lamport(&v0.release_key_digest, &v2, &arg6, &arg7), 7);
        hand_over(arg0, arg1, v0, arg2, arg3, arg4, arg5, arg5, false, arg8);
    }

    public fun rebind_amount_until(arg0: &mut Lane, arg1: vector<u8>, arg2: u64, arg3: vector<u8>, arg4: vector<u8>, arg5: vector<u8>, arg6: vector<u8>, arg7: u64, arg8: vector<u8>, arg9: vector<u8>, arg10: &0x2::clock::Clock) {
        live(arg0);
        let v0 = open_amount_lock(arg0, arg1);
        assert!(arg2 > 0 && arg2 <= v0.amount, 31);
        let v1 = if (nz32(&arg3)) {
            if (nz32(&arg4)) {
                if (nz32(&arg5)) {
                    arg5 != v0.release_key_digest
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 5);
        let v2 = if (nz32(&arg6)) {
            if (arg6 != arg5) {
                if (arg6 != arg4) {
                    if (arg6 != v0.release_key_digest) {
                        arg7 != 0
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
        assert!(v2, 5);
        let v3 = amount_rebind_until_message(&arg0.chain_id, door_id_bytes(), arg1, v0.generation, v0.asset, v0.amount, arg2, arg3, arg4, arg5, arg6, arg7);
        assert!(verify_lamport(&v0.release_key_digest, &v3, &arg8, &arg9), 7);
        hand_over(arg0, arg1, v0, arg2, arg3, arg4, arg5, arg6, 0x2::clock::timestamp_ms(arg10) / 1000 > arg7, arg10);
    }

    fun rebind_message(arg0: &vector<u8>, arg1: vector<u8>, arg2: u64, arg3: vector<u8>, arg4: vector<u8>) : vector<u8> {
        let v0 = b"POLARIS_LANE_REBIND_V2|";
        0x1::vector::append<u8>(&mut v0, *arg0);
        0x1::vector::append<u8>(&mut v0, 0x2::address::to_bytes(@0x0));
        0x1::vector::append<u8>(&mut v0, arg1);
        0x1::vector::append<u8>(&mut v0, u64_be(arg2));
        0x1::vector::append<u8>(&mut v0, arg3);
        0x1::vector::append<u8>(&mut v0, arg4);
        0x1::hash::sha2_256(v0)
    }

    public fun register_asset(arg0: &Lane, arg1: address, arg2: vector<u8>, arg3: vector<u8>, arg4: vector<u8>, arg5: &0x2::tx_context::TxContext) {
        live(arg0);
        assert!(0x2::tx_context::sender(arg5) == station(arg0), 4);
        let v0 = AssetRegistered{
            token             : arg1,
            asset_id          : arg2,
            canonical_polaris : arg3,
            polaris_record    : arg4,
        };
        0x2::event::emit<AssetRegistered>(v0);
    }

    public fun release<T0: store + key>(arg0: &Lane, arg1: &mut Seal, arg2: address, arg3: vector<u8>, arg4: vector<u8>, arg5: &mut 0x2::tx_context::TxContext) {
        live(arg0);
        assert!(!arg1.released, 2);
        assert!(seal_of_lane(arg0, arg1), 9);
        assert!(!body_alive(arg0, arg1), 23);
        let v0 = ReleaseRequestKey{dummy_field: false};
        let v1 = if (!0x2::dynamic_field::exists<ReleaseRequestKey>(&arg1.id, v0)) {
            true
        } else {
            let v2 = ReleaseRequestKey{dummy_field: false};
            0x2::dynamic_field::borrow<ReleaseRequestKey, ReleaseRequest>(&arg1.id, v2).to == arg2
        };
        assert!(v1, 29);
        let v3 = 0x2::object::id<Seal>(arg1);
        let v4 = release_message(&arg0.chain_id, 0x2::object::id_to_bytes(&v3), arg1.generation, arg2);
        assert!(verify_lamport(&arg1.release_key_digest, &v4, &arg3, &arg4), 7);
        send<T0>(arg0, arg1, arg2);
    }

    public fun release_amount<T0>(arg0: &mut Lane, arg1: vector<u8>, arg2: address, arg3: u64, arg4: vector<u8>, arg5: vector<u8>, arg6: vector<u8>, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        live(arg0);
        let v0 = open_amount_lock(arg0, arg1);
        assert!(v0.asset == amount_asset_id<T0>(), 10);
        let v1 = if (0x1::vector::length<u8>(&arg4) == 32) {
            if (arg2 != @0x0) {
                arg4 != v0.release_key_digest
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 5);
        let v2 = if (arg3 > 0) {
            if (arg3 <= v0.amount) {
                arg3 == v0.amount == arg4 == zero32()
            } else {
                false
            }
        } else {
            false
        };
        assert!(v2, 31);
        let v3 = amount_release_message(&arg0.chain_id, door_id_bytes(), arg1, v0.generation, v0.asset, v0.amount, arg2, arg3, arg4);
        assert!(verify_lamport(&v0.release_key_digest, &v3, &arg5, &arg6), 7);
        let v4 = amount_lock_mut(arg0, arg1);
        v4.spent = true;
        let v5 = b"";
        if (arg3 != v0.amount) {
            mark_amount_digest(arg0, &arg4);
            v5 = new_amount_lock(arg0, v0.depositor, v0.asset, v0.coin_type, v0.amount - arg3, v0.polaris_key, arg4, arg1, 0x2::clock::timestamp_ms(arg7));
        };
        let v6 = AmountBagKey<T0>{dummy_field: false};
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(0x2::balance::split<T0>(0x2::dynamic_field::borrow_mut<AmountBagKey<T0>, 0x2::balance::Balance<T0>>(&mut arg0.id, v6), arg3), arg8), arg2);
        let v7 = AmountReleased{
            lock_ref       : arg1,
            to             : arg2,
            asset          : v0.asset,
            amount_out     : arg3,
            remainder_lock : v5,
            polaris_key    : v0.polaris_key,
        };
        0x2::event::emit<AmountReleased>(v7);
        let v8 = Tme{statement: tme(b"release_units", arg3, &arg0.name)};
        0x2::event::emit<Tme>(v8);
    }

    fun release_message(arg0: &vector<u8>, arg1: vector<u8>, arg2: u64, arg3: address) : vector<u8> {
        let v0 = b"POLARIS_LANE_RELEASE_V2|";
        0x1::vector::append<u8>(&mut v0, *arg0);
        0x1::vector::append<u8>(&mut v0, 0x2::address::to_bytes(@0x0));
        0x1::vector::append<u8>(&mut v0, arg1);
        0x1::vector::append<u8>(&mut v0, u64_be(arg2));
        0x1::vector::append<u8>(&mut v0, 0x2::address::to_bytes(arg3));
        0x1::hash::sha2_256(v0)
    }

    public fun release_request(arg0: &Seal) : (bool, address, u64) {
        let v0 = ReleaseRequestKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<ReleaseRequestKey>(&arg0.id, v0)) {
            return (false, @0x0, 0)
        };
        let v1 = ReleaseRequestKey{dummy_field: false};
        let v2 = 0x2::dynamic_field::borrow<ReleaseRequestKey, ReleaseRequest>(&arg0.id, v1);
        (true, v2.to, v2.at_ms)
    }

    public fun request_release(arg0: &Lane, arg1: &mut Seal, arg2: address, arg3: vector<u8>, arg4: vector<u8>, arg5: &0x2::clock::Clock) {
        live(arg0);
        assert!(!arg1.released, 2);
        assert!(seal_of_lane(arg0, arg1), 9);
        let v0 = ReleaseRequestKey{dummy_field: false};
        assert!(!0x2::dynamic_field::exists<ReleaseRequestKey>(&arg1.id, v0), 24);
        assert!(arg2 != @0x0, 5);
        let v1 = 0x2::object::id<Seal>(arg1);
        let v2 = release_message(&arg0.chain_id, 0x2::object::id_to_bytes(&v1), arg1.generation, arg2);
        assert!(verify_lamport(&arg1.release_key_digest, &v2, &arg3, &arg4), 7);
        let v3 = 0x2::clock::timestamp_ms(arg5);
        let v4 = ReleaseRequestKey{dummy_field: false};
        let v5 = ReleaseRequest{
            to    : arg2,
            at_ms : v3,
        };
        0x2::dynamic_field::add<ReleaseRequestKey, ReleaseRequest>(&mut arg1.id, v4, v5);
        let v6 = ReleaseRequested{
            seal            : 0x2::object::id<Seal>(arg1),
            to              : arg2,
            claimable_at_ms : v3 + 86400000,
        };
        0x2::event::emit<ReleaseRequested>(v6);
        let v7 = Tme{statement: tme(b"request", 1, &arg0.name)};
        0x2::event::emit<Tme>(v7);
    }

    public fun sale_carried(arg0: &Lane, arg1: 0x2::object::ID, arg2: 0x1::string::String, arg3: vector<u8>) : bool {
        let v0 = SaleKey{
            original : arg1,
            lane     : arg2,
            sale_tx  : arg3,
        };
        0x2::dynamic_field::exists<SaleKey>(&arg0.id, v0)
    }

    public fun seal<T0: store + key>(arg0: &mut Lane, arg1: T0, arg2: vector<u8>, arg3: vector<u8>, arg4: vector<u8>, arg5: &mut 0x2::tx_context::TxContext) {
        live(arg0);
        assert!(!breaker_tripped_at(arg0, 0x2::tx_context::epoch_timestamp_ms(arg5)), 13);
        seal_inner<T0>(arg0, arg1, arg2, arg3, arg4, arg5);
    }

    public fun seal_adopted(arg0: &Lane, arg1: &Seal) : bool {
        seal_of_lane(arg0, arg1)
    }

    public fun seal_amount<T0>(arg0: &mut Lane, arg1: 0x2::coin::Coin<T0>, arg2: vector<u8>, arg3: vector<u8>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        live(arg0);
        assert!(!breaker_tripped_at(arg0, 0x2::clock::timestamp_ms(arg4)), 13);
        assert!(nz32(&arg2) && nz32(&arg3), 5);
        let v0 = 0x1::type_name::into_string(0x1::type_name::with_original_ids<T0>());
        assert!(is_sui<T0>() || 0x1::vector::contains<0x1::ascii::String>(&arg0.allowed_stables, &v0), 10);
        let v1 = 0x2::coin::value<T0>(&arg1);
        assert!(v1 > 0, 31);
        spend_amount_digest(arg0, &arg3);
        let v2 = AmountBagKey<T0>{dummy_field: false};
        if (!0x2::dynamic_field::exists_<AmountBagKey<T0>>(&arg0.id, v2)) {
            let v3 = AmountBagKey<T0>{dummy_field: false};
            0x2::dynamic_field::add<AmountBagKey<T0>, 0x2::balance::Balance<T0>>(&mut arg0.id, v3, 0x2::balance::zero<T0>());
        };
        let v4 = AmountBagKey<T0>{dummy_field: false};
        0x2::balance::join<T0>(0x2::dynamic_field::borrow_mut<AmountBagKey<T0>, 0x2::balance::Balance<T0>>(&mut arg0.id, v4), 0x2::coin::into_balance<T0>(arg1));
        new_amount_lock(arg0, 0x2::tx_context::sender(arg5), amount_asset_id<T0>(), v0, v1, arg2, arg3, b"", 0x2::clock::timestamp_ms(arg4));
        let v5 = Tme{statement: tme(b"lock_units", v1, &arg0.name)};
        0x2::event::emit<Tme>(v5);
    }

    fun seal_inner<T0: store + key>(arg0: &mut Lane, arg1: T0, arg2: vector<u8>, arg3: vector<u8>, arg4: vector<u8>, arg5: &mut 0x2::tx_context::TxContext) {
        let v0 = if (0x1::vector::length<u8>(&arg2) == 32) {
            if (0x1::vector::length<u8>(&arg3) == 32) {
                0x1::vector::length<u8>(&arg4) == 32
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 5);
        assert!(sealable_type<T0>(), 10);
        assert!(!0x2::table::contains<vector<u8>, bool>(&arg0.used_digests, arg4), 8);
        0x2::table::add<vector<u8>, bool>(&mut arg0.used_digests, arg4, true);
        let v1 = Seal{
            id                 : 0x2::object::new(arg5),
            lane               : no_lane(),
            depositor          : 0x2::tx_context::sender(arg5),
            polaris_key        : arg2,
            asset_id           : arg3,
            release_key_digest : arg4,
            generation         : 0,
            released           : false,
        };
        let v2 = SealLaneKey{dummy_field: false};
        0x2::dynamic_field::add<SealLaneKey, 0x2::object::ID>(&mut v1.id, v2, 0x2::object::id<Lane>(arg0));
        let v3 = ORIGINAL{dummy_field: false};
        0x2::dynamic_object_field::add<ORIGINAL, T0>(&mut v1.id, v3, arg1);
        arg0.seal_count = arg0.seal_count + 1;
        let v4 = Sealed{
            seal               : 0x2::object::id<Seal>(&v1),
            depositor          : v1.depositor,
            polaris_key        : v1.polaris_key,
            asset_id           : v1.asset_id,
            release_key_digest : v1.release_key_digest,
        };
        0x2::event::emit<Sealed>(v4);
        let v5 = Tme{statement: tme(b"lock", 1, &arg0.name)};
        0x2::event::emit<Tme>(v5);
        0x2::transfer::share_object<Seal>(v1);
    }

    fun seal_of_lane(arg0: &Lane, arg1: &Seal) : bool {
        let v0 = SealLaneKey{dummy_field: false};
        if (0x2::dynamic_field::exists<SealLaneKey>(&arg1.id, v0)) {
            let v2 = SealLaneKey{dummy_field: false};
            *0x2::dynamic_field::borrow<SealLaneKey, 0x2::object::ID>(&arg1.id, v2) == 0x2::object::id<Lane>(arg0)
        } else {
            false
        }
    }

    public fun seal_v2<T0: store + key>(arg0: &mut Lane, arg1: T0, arg2: vector<u8>, arg3: vector<u8>, arg4: vector<u8>, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        live(arg0);
        assert!(!breaker_tripped_at(arg0, 0x2::clock::timestamp_ms(arg5)), 13);
        seal_inner<T0>(arg0, arg1, arg2, arg3, arg4, arg6);
    }

    fun sealable_type<T0>() : bool {
        let v0 = 0x1::type_name::with_original_ids<T0>();
        if (0x1::type_name::is_primitive(&v0)) {
            return false
        };
        if (v0 == 0x1::type_name::with_original_ids<PolarisBody>()) {
            return false
        };
        let v1 = 0x1::type_name::address_string(&v0);
        if (v1 != framework_address(1)) {
            if (v1 != framework_address(2)) {
                v1 != framework_address(3)
            } else {
                false
            }
        } else {
            false
        }
    }

    fun send<T0: store + key>(arg0: &Lane, arg1: &mut Seal, arg2: address) {
        arg1.released = true;
        let v0 = ReleaseRequestKey{dummy_field: false};
        if (0x2::dynamic_field::exists<ReleaseRequestKey>(&arg1.id, v0)) {
            let v1 = ReleaseRequestKey{dummy_field: false};
            0x2::dynamic_field::remove<ReleaseRequestKey, ReleaseRequest>(&mut arg1.id, v1);
        };
        let v2 = ORIGINAL{dummy_field: false};
        0x2::transfer::public_transfer<T0>(0x2::dynamic_object_field::remove<ORIGINAL, T0>(&mut arg1.id, v2), arg2);
        let v3 = Released{
            seal        : 0x2::object::id<Seal>(arg1),
            to          : arg2,
            polaris_key : arg1.polaris_key,
        };
        0x2::event::emit<Released>(v3);
        let v4 = Tme{statement: tme(b"release", 1, &arg0.name)};
        0x2::event::emit<Tme>(v4);
    }

    public fun set_body_display(arg0: &Lane, arg1: &mut 0x2::display_registry::Display<PolarisBody>, arg2: 0x1::string::String, arg3: 0x1::string::String, arg4: &0x2::tx_context::TxContext) {
        live(arg0);
        assert!(0x2::tx_context::sender(arg4) == station(arg0), 4);
        let v0 = BodyBookV2Key{dummy_field: false};
        assert!(0x2::dynamic_field::exists<BodyBookV2Key>(&arg0.id, v0), 19);
        let v1 = BodyDisplayCapKey{dummy_field: false};
        0x2::display_registry::set<PolarisBody>(arg1, 0x2::dynamic_object_field::borrow<BodyDisplayCapKey, 0x2::display_registry::DisplayCap<PolarisBody>>(&arg0.id, v1), arg2, arg3);
    }

    public(friend) fun set_pending_attestor(arg0: &mut Lane, arg1: address, arg2: u64) {
        live(arg0);
        let v0 = 0x2::object::id<Lane>(arg0);
        let v1 = breaker_mut(arg0);
        v1.has_pending = true;
        v1.pending_attestor = arg1;
        v1.pending_at_ms = arg2 + 604800000;
        let v2 = AttestorProposed{
            lane            : v0,
            attestor        : arg1,
            effective_at_ms : v1.pending_at_ms,
        };
        0x2::event::emit<AttestorProposed>(v2);
    }

    public(friend) fun set_pending_issuers(arg0: &mut Lane, arg1: vector<vector<u8>>, arg2: u8, arg3: u64) {
        live(arg0);
        let v0 = 0x2::object::id<Lane>(arg0);
        let v1 = station(arg0);
        let v2 = issuers_mut(arg0);
        if (0x1::vector::is_empty<vector<u8>>(&arg1)) {
            v2.pending_keys = vector[];
            v2.pending_threshold = 0;
            v2.pending_at_ms = 0;
        } else {
            assert!(issuers_ok(v1, &arg1, arg2), 28);
            v2.pending_keys = arg1;
            v2.pending_threshold = arg2;
            v2.pending_at_ms = arg3 + 604800000;
        };
        let v3 = IssuersProposed{
            lane            : v0,
            keys            : arg1,
            threshold       : arg2,
            effective_at_ms : v2.pending_at_ms,
        };
        0x2::event::emit<IssuersProposed>(v3);
    }

    fun slice(arg0: &vector<u8>, arg1: u64, arg2: u64) : vector<u8> {
        let v0 = 0x1::vector::empty<u8>();
        while (arg1 < arg2) {
            0x1::vector::push_back<u8>(&mut v0, *0x1::vector::borrow<u8>(arg0, arg1));
            arg1 = arg1 + 1;
        };
        v0
    }

    fun spend_amount_digest(arg0: &mut Lane, arg1: &vector<u8>) {
        assert!(nz32(arg1), 5);
        assert!(!0x2::table::contains<vector<u8>, bool>(&arg0.used_digests, *arg1), 8);
        0x2::table::add<vector<u8>, bool>(&mut arg0.used_digests, *arg1, true);
    }

    fun station(arg0: &Lane) : address {
        live(arg0);
        let v0 = StationKey{dummy_field: false};
        *0x2::dynamic_field::borrow<StationKey, address>(&arg0.id, v0)
    }

    public fun tme(arg0: vector<u8>, arg1: u64, arg2: &0x1::string::String) : 0x1::string::String {
        let v0 = b"TME = + channel:";
        0x1::vector::append<u8>(&mut v0, arg0);
        0x1::vector::append<u8>(&mut v0, b" delta:");
        0x1::vector::append<u8>(&mut v0, dec(arg1));
        0x1::vector::append<u8>(&mut v0, b" scope:");
        0x1::vector::append<u8>(&mut v0, *0x1::string::as_bytes(arg2));
        0x1::vector::append<u8>(&mut v0, b" anchor:");
        0x1::vector::append<u8>(&mut v0, b"px000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000");
        0x1::string::utf8(v0)
    }

    public fun tvl_amount<T0>(arg0: &Tvl<T0>) : u64 {
        0x2::balance::value<T0>(&arg0.locked)
    }

    fun txt(arg0: vector<u8>) : 0x1::string::String {
        0x1::string::utf8(arg0)
    }

    fun u256_be(arg0: u64) : vector<u8> {
        let v0 = 0x1::vector::empty<u8>();
        let v1 = 0;
        while (v1 < 24) {
            0x1::vector::push_back<u8>(&mut v0, 0);
            v1 = v1 + 1;
        };
        0x1::vector::append<u8>(&mut v0, u64_be(arg0));
        v0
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

    public fun value_of(arg0: &Lane, arg1: 0x2::object::ID) : (u64, u64, u128, vector<u8>, 0x1::string::String, 0x1::string::String) {
        let v0 = ValueKey{original: arg1};
        if (!0x2::dynamic_field::exists<ValueKey>(&arg0.id, v0)) {
            return (0, 0, 0, zero32(), txt(b""), txt(b""))
        };
        let v1 = 0x2::dynamic_field::borrow<ValueKey, ValueRecord>(&arg0.id, v0);
        (v1.sales, v1.at_ms, v1.last_amount, v1.root, v1.last_lane, v1.last_unit)
    }

    public fun value_root(arg0: &vector<u8>, arg1: &0x1::string::String, arg2: &0x1::string::String, arg3: u128, arg4: &vector<u8>) : vector<u8> {
        let v0 = *arg0;
        0x1::vector::append<u8>(&mut v0, *0x1::string::as_bytes(arg1));
        0x1::vector::append<u8>(&mut v0, b"|");
        0x1::vector::append<u8>(&mut v0, *0x1::string::as_bytes(arg2));
        0x1::vector::append<u8>(&mut v0, b"|");
        0x1::vector::append<u8>(&mut v0, 0x1::bcs::to_bytes<u128>(&arg3));
        0x1::vector::append<u8>(&mut v0, *arg4);
        0x1::hash::sha2_256(v0)
    }

    public fun verify_lamport(arg0: &vector<u8>, arg1: &vector<u8>, arg2: &vector<u8>, arg3: &vector<u8>) : bool {
        let v0 = if (0x1::vector::length<u8>(arg2) != 16384) {
            true
        } else if (0x1::vector::length<u8>(arg3) != 8192) {
            true
        } else {
            0x1::vector::length<u8>(arg1) != 32
        };
        if (v0) {
            return false
        };
        let v1 = 0x1::hash::sha2_256(*arg2);
        if (&v1 != arg0) {
            return false
        };
        let v2 = 0;
        while (v2 < 256) {
            let v3 = ((*0x1::vector::borrow<u8>(arg1, v2 / 8) >> ((7 - v2 % 8) as u8) & 1) as u64);
            if (0x1::hash::sha2_256(slice(arg3, v2 * 32, v2 * 32 + 32)) != slice(arg2, (2 * v2 + v3) * 32, (2 * v2 + v3 + 1) * 32)) {
                return false
            };
            v2 = v2 + 1;
        };
        true
    }

    public fun version(arg0: &Lane) : u64 {
        let v0 = VersionKey{dummy_field: false};
        if (0x2::dynamic_field::exists<VersionKey>(&arg0.id, v0)) {
            let v2 = VersionKey{dummy_field: false};
            *0x2::dynamic_field::borrow<VersionKey, u64>(&arg0.id, v2)
        } else {
            1
        }
    }

    fun zero32() : vector<u8> {
        let v0 = 0x1::vector::empty<u8>();
        let v1 = 0;
        while (v1 < 32) {
            0x1::vector::push_back<u8>(&mut v0, 0);
            v1 = v1 + 1;
        };
        v0
    }

    // decompiled from Move bytecode v7
}

