module 0x757e6eda6deb191c3153a743444db902438eff2bafd9a2a68b9317fe12050b0c::tidelings {
    struct TIDELINGS has drop {
        dummy_field: bool,
    }

    struct Config has key {
        id: 0x2::object::UID,
        version: u64,
        paused: bool,
        treasury: address,
        attestation_pubkey: vector<u8>,
        min_base_mist: u64,
        min_premium_mist: u64,
        min_evolution_mist: u64,
        evolution_interval_ms: u64,
        minter_generation: u64,
    }

    struct Registry has key {
        id: 0x2::object::UID,
        payments: 0x2::table::Table<vector<u8>, Payment>,
        last_mint_ms: 0x2::table::Table<address, u64>,
        seq: 0x2::table::Table<address, u64>,
        next_number: u64,
        genesis_count: u64,
    }

    struct Carry has copy, drop, store {
        number: u64,
        seq: u64,
        genesis_no: 0x1::option::Option<u64>,
    }

    struct Payment has store {
        payer: address,
        kind: u8,
        premium: bool,
        habitat: u8,
        amount_mist: u64,
        trait_hash: vector<u8>,
        facts_hash: vector<u8>,
        engine_version: u32,
        calendar_version: u32,
        previous: 0x1::option::Option<0x2::object::ID>,
        genesis_eligible: bool,
        gift_recipient: 0x1::option::Option<address>,
        paid_ms: u64,
        status: u8,
        carry: 0x1::option::Option<Carry>,
    }

    struct Creature has key {
        id: 0x2::object::UID,
        name: 0x1::string::String,
        image_url: 0x1::string::String,
        number: u64,
        seq: u64,
        family: u8,
        stage: u8,
        traits: vector<u16>,
        drawn: vector<u16>,
        engine_version: u32,
        calendar_version: u32,
        analysis_ms: u64,
        premium: bool,
        habitat: u8,
        genesis_no: 0x1::option::Option<u64>,
        gifted_by: 0x1::option::Option<address>,
        image_blob: 0x1::string::String,
        metadata_blob: 0x1::string::String,
        image_sha256: vector<u8>,
        account_hash: vector<u8>,
        minted_ms: u64,
    }

    struct AdminCap has store, key {
        id: 0x2::object::UID,
    }

    struct MinterCap has key {
        id: 0x2::object::UID,
        generation: u64,
    }

    struct PayAttestation has copy, drop {
        domain: vector<u8>,
        config_id: 0x2::object::ID,
        payer: address,
        kind: u8,
        premium: bool,
        habitat: u8,
        price_mist: u64,
        trait_hash: vector<u8>,
        facts_hash: vector<u8>,
        engine_version: u32,
        calendar_version: u32,
        previous: 0x1::option::Option<0x2::object::ID>,
        storm_waiver: bool,
        genesis_eligible: bool,
        nonce: vector<u8>,
        expires_ms: u64,
    }

    struct TraitSet has copy, drop {
        family: u8,
        stage: u8,
        traits: vector<u16>,
        drawn: vector<u16>,
    }

    struct PaymentMade has copy, drop {
        nonce: vector<u8>,
        payer: address,
        kind: u8,
        amount: u64,
    }

    struct CreatureMinted has copy, drop {
        id: 0x2::object::ID,
        owner: address,
        number: u64,
        nonce: vector<u8>,
    }

    struct CreatureBurned has copy, drop {
        id: 0x2::object::ID,
        owner: address,
        number: u64,
    }

    struct ReissueRequested has copy, drop {
        nonce: vector<u8>,
        burned: 0x2::object::ID,
    }

    struct PaymentRefunded has copy, drop {
        nonce: vector<u8>,
    }

    public fun account_hash(arg0: &Creature) : vector<u8> {
        arg0.account_hash
    }

    public fun attestation_bytes(arg0: &PayAttestation) : vector<u8> {
        0x2::bcs::to_bytes<PayAttestation>(arg0)
    }

    public fun burn(arg0: Creature, arg1: &0x2::tx_context::TxContext) {
        let v0 = CreatureBurned{
            id     : 0x2::object::id<Creature>(&arg0),
            owner  : 0x2::tx_context::sender(arg1),
            number : arg0.number,
        };
        0x2::event::emit<CreatureBurned>(v0);
        destroy(arg0);
    }

    fun creature_trait_hash(arg0: &Creature) : vector<u8> {
        trait_hash(arg0.family, arg0.stage, arg0.traits, arg0.drawn)
    }

    fun destroy(arg0: Creature) {
        let Creature {
            id               : v0,
            name             : _,
            image_url        : _,
            number           : _,
            seq              : _,
            family           : _,
            stage            : _,
            traits           : _,
            drawn            : _,
            engine_version   : _,
            calendar_version : _,
            analysis_ms      : _,
            premium          : _,
            habitat          : _,
            genesis_no       : _,
            gifted_by        : _,
            image_blob       : _,
            metadata_blob    : _,
            image_sha256     : _,
            account_hash     : _,
            minted_ms        : _,
        } = arg0;
        0x2::object::delete(v0);
    }

    public fun drawn(arg0: &Creature) : vector<u16> {
        arg0.drawn
    }

    public fun family(arg0: &Creature) : u8 {
        arg0.family
    }

    public fun genesis_count(arg0: &Registry) : u64 {
        arg0.genesis_count
    }

    public fun genesis_no(arg0: &Creature) : 0x1::option::Option<u64> {
        arg0.genesis_no
    }

    public fun habitat(arg0: &Creature) : u8 {
        arg0.habitat
    }

    fun init(arg0: TIDELINGS, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg1);
        0x2::transfer::public_transfer<0x2::package::Publisher>(0x2::package::claim<TIDELINGS>(arg0, arg1), v0);
        let v1 = Config{
            id                    : 0x2::object::new(arg1),
            version               : 1,
            paused                : true,
            treasury              : v0,
            attestation_pubkey    : b"",
            min_base_mist         : 1000000000 / 2,
            min_premium_mist      : 1000000000 / 2,
            min_evolution_mist    : 1000000000 / 5,
            evolution_interval_ms : 2592000000,
            minter_generation     : 0,
        };
        0x2::transfer::share_object<Config>(v1);
        let v2 = Registry{
            id            : 0x2::object::new(arg1),
            payments      : 0x2::table::new<vector<u8>, Payment>(arg1),
            last_mint_ms  : 0x2::table::new<address, u64>(arg1),
            seq           : 0x2::table::new<address, u64>(arg1),
            next_number   : 1,
            genesis_count : 0,
        };
        0x2::transfer::share_object<Registry>(v2);
        let v3 = AdminCap{id: 0x2::object::new(arg1)};
        0x2::transfer::public_transfer<AdminCap>(v3, v0);
        let v4 = MinterCap{
            id         : 0x2::object::new(arg1),
            generation : 0,
        };
        0x2::transfer::transfer<MinterCap>(v4, v0);
    }

    public fun is_paused(arg0: &Config) : bool {
        arg0.paused
    }

    fun is_sorted(arg0: &vector<u16>) : bool {
        let v0 = 1;
        while (v0 < 0x1::vector::length<u16>(arg0)) {
            if (*0x1::vector::borrow<u16>(arg0, v0 - 1) >= *0x1::vector::borrow<u16>(arg0, v0)) {
                return false
            };
            v0 = v0 + 1;
        };
        true
    }

    public fun issue_minter_cap(arg0: &AdminCap, arg1: &mut Config, arg2: address, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(arg1.version == 1, 1);
        arg1.minter_generation = arg1.minter_generation + 1;
        let v0 = MinterCap{
            id         : 0x2::object::new(arg3),
            generation : arg1.minter_generation,
        };
        0x2::transfer::transfer<MinterCap>(v0, arg2);
    }

    public fun mark_refunded(arg0: &AdminCap, arg1: &Config, arg2: &mut Registry, arg3: vector<u8>) {
        assert!(arg1.version == 1, 1);
        assert!(0x2::table::contains<vector<u8>, Payment>(&arg2.payments, arg3), 8);
        let v0 = 0x2::table::borrow_mut<vector<u8>, Payment>(&mut arg2.payments, arg3);
        assert!(v0.status == 0, 9);
        v0.status = 2;
        let v1 = PaymentRefunded{nonce: arg3};
        0x2::event::emit<PaymentRefunded>(v1);
    }

    public fun migrate(arg0: &AdminCap, arg1: &mut Config) {
        assert!(arg1.version < 1, 1);
        arg1.version = 1;
    }

    fun min_price_of(arg0: &Config, arg1: u8, arg2: bool) : u64 {
        let v0 = if (arg1 == 1) {
            arg0.min_evolution_mist
        } else {
            arg0.min_base_mist
        };
        if (arg2) {
            v0 + arg0.min_premium_mist
        } else {
            v0
        }
    }

    public fun mint(arg0: &MinterCap, arg1: &Config, arg2: &mut Registry, arg3: vector<u8>, arg4: u8, arg5: u8, arg6: vector<u16>, arg7: vector<u16>, arg8: 0x1::string::String, arg9: 0x1::string::String, arg10: 0x1::string::String, arg11: 0x1::string::String, arg12: vector<u8>, arg13: vector<u8>, arg14: u64, arg15: &0x2::clock::Clock, arg16: &mut 0x2::tx_context::TxContext) {
        assert!(arg1.version == 1, 1);
        assert!(arg0.generation == arg1.minter_generation, 13);
        assert!(0x2::table::contains<vector<u8>, Payment>(&arg2.payments, arg3), 8);
        assert!(is_sorted(&arg6), 10);
        let v0 = 0x2::table::borrow_mut<vector<u8>, Payment>(&mut arg2.payments, arg3);
        assert!(v0.status == 0, 9);
        assert!(v0.trait_hash == trait_hash(arg4, arg5, arg6, arg7), 10);
        v0.status = 1;
        let v1 = if (0x1::option::is_some<address>(&v0.gift_recipient)) {
            *0x1::option::borrow<address>(&v0.gift_recipient)
        } else {
            v0.payer
        };
        let v2 = if (0x1::option::is_some<address>(&v0.gift_recipient)) {
            0x1::option::some<address>(v0.payer)
        } else {
            0x1::option::none<address>()
        };
        let v3 = v0.genesis_eligible;
        let v4 = v0.carry;
        let v5 = 0x2::clock::timestamp_ms(arg15);
        let (v6, v7, v8) = if (0x1::option::is_some<Carry>(&v4)) {
            let v9 = 0x1::option::destroy_some<Carry>(v4);
            (v9.number, v9.seq, v9.genesis_no)
        } else {
            let v10 = arg2.next_number;
            arg2.next_number = v10 + 1;
            let v11 = if (0x2::table::contains<address, u64>(&arg2.seq, v1)) {
                *0x2::table::borrow<address, u64>(&arg2.seq, v1) + 1
            } else {
                1
            };
            if (0x2::table::contains<address, u64>(&arg2.seq, v1)) {
                *0x2::table::borrow_mut<address, u64>(&mut arg2.seq, v1) = v11;
            } else {
                0x2::table::add<address, u64>(&mut arg2.seq, v1, v11);
            };
            let v12 = if (v3 && arg2.genesis_count < 1000) {
                arg2.genesis_count = arg2.genesis_count + 1;
                0x1::option::some<u64>(arg2.genesis_count)
            } else {
                0x1::option::none<u64>()
            };
            if (0x2::table::contains<address, u64>(&arg2.last_mint_ms, v1)) {
                *0x2::table::borrow_mut<address, u64>(&mut arg2.last_mint_ms, v1) = v5;
            } else {
                0x2::table::add<address, u64>(&mut arg2.last_mint_ms, v1, v5);
            };
            (v10, v11, v12)
        };
        let v13 = Creature{
            id               : 0x2::object::new(arg16),
            name             : arg8,
            image_url        : arg9,
            number           : v6,
            seq              : v7,
            family           : arg4,
            stage            : arg5,
            traits           : arg6,
            drawn            : arg7,
            engine_version   : v0.engine_version,
            calendar_version : v0.calendar_version,
            analysis_ms      : arg14,
            premium          : v0.premium,
            habitat          : v0.habitat,
            genesis_no       : v8,
            gifted_by        : v2,
            image_blob       : arg10,
            metadata_blob    : arg11,
            image_sha256     : arg12,
            account_hash     : arg13,
            minted_ms        : v5,
        };
        let v14 = CreatureMinted{
            id     : 0x2::object::id<Creature>(&v13),
            owner  : v1,
            number : v6,
            nonce  : arg3,
        };
        0x2::event::emit<CreatureMinted>(v14);
        0x2::transfer::transfer<Creature>(v13, v1);
    }

    public fun number(arg0: &Creature) : u64 {
        arg0.number
    }

    public fun pay(arg0: &Config, arg1: &mut Registry, arg2: address, arg3: u8, arg4: bool, arg5: u8, arg6: u64, arg7: vector<u8>, arg8: vector<u8>, arg9: u32, arg10: u32, arg11: 0x1::option::Option<0x2::object::ID>, arg12: bool, arg13: bool, arg14: vector<u8>, arg15: u64, arg16: vector<u8>, arg17: 0x2::coin::Coin<0x2::sui::SUI>, arg18: &0x2::clock::Clock, arg19: &mut 0x2::tx_context::TxContext) {
        assert!(!arg0.paused, 0);
        assert!(arg0.version == 1, 1);
        assert!(0x2::tx_context::sender(arg19) == arg2, 2);
        let v0 = 0x2::clock::timestamp_ms(arg18);
        assert!(v0 < arg15, 3);
        let v1 = PayAttestation{
            domain           : b"tidelings:pay:v1",
            config_id        : 0x2::object::id<Config>(arg0),
            payer            : arg2,
            kind             : arg3,
            premium          : arg4,
            habitat          : arg5,
            price_mist       : arg6,
            trait_hash       : arg7,
            facts_hash       : arg8,
            engine_version   : arg9,
            calendar_version : arg10,
            previous         : arg11,
            storm_waiver     : arg12,
            genesis_eligible : arg13,
            nonce            : arg14,
            expires_ms       : arg15,
        };
        assert!(verify(arg0, &v1, &arg16), 4);
        assert!(arg3 == 0 || arg3 == 1, 12);
        assert!(arg3 != 1 || 0x1::option::is_some<0x2::object::ID>(&arg11), 12);
        assert!(arg6 >= min_price_of(arg0, arg3, arg4), 15);
        assert!(0x2::coin::value<0x2::sui::SUI>(&arg17) == arg6, 5);
        assert!(!0x2::table::contains<vector<u8>, Payment>(&arg1.payments, arg14), 6);
        let v2 = if (arg3 == 1) {
            if (!arg12) {
                0x2::table::contains<address, u64>(&arg1.last_mint_ms, arg2)
            } else {
                false
            }
        } else {
            false
        };
        if (v2) {
            assert!(v0 - *0x2::table::borrow<address, u64>(&arg1.last_mint_ms, arg2) >= arg0.evolution_interval_ms, 7);
        };
        0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(arg17, arg0.treasury);
        let v3 = Payment{
            payer            : arg2,
            kind             : arg3,
            premium          : arg4,
            habitat          : arg5,
            amount_mist      : arg6,
            trait_hash       : arg7,
            facts_hash       : arg8,
            engine_version   : arg9,
            calendar_version : arg10,
            previous         : arg11,
            genesis_eligible : arg13,
            gift_recipient   : 0x1::option::none<address>(),
            paid_ms          : v0,
            status           : 0,
            carry            : 0x1::option::none<Carry>(),
        };
        0x2::table::add<vector<u8>, Payment>(&mut arg1.payments, arg14, v3);
        let v4 = PaymentMade{
            nonce  : arg14,
            payer  : arg2,
            kind   : arg3,
            amount : arg6,
        };
        0x2::event::emit<PaymentMade>(v4);
    }

    public fun payment_status(arg0: &Registry, arg1: vector<u8>) : u8 {
        assert!(0x2::table::contains<vector<u8>, Payment>(&arg0.payments, arg1), 8);
        0x2::table::borrow<vector<u8>, Payment>(&arg0.payments, arg1).status
    }

    public fun premium(arg0: &Creature) : bool {
        arg0.premium
    }

    public fun reissue(arg0: Creature, arg1: &Config, arg2: &mut Registry, arg3: address, arg4: vector<u8>, arg5: vector<u8>, arg6: u32, arg7: u32, arg8: vector<u8>, arg9: u64, arg10: vector<u8>, arg11: &0x2::clock::Clock, arg12: &mut 0x2::tx_context::TxContext) {
        assert!(!arg1.paused, 0);
        assert!(arg1.version == 1, 1);
        assert!(0x2::tx_context::sender(arg12) == arg3, 2);
        let v0 = 0x2::clock::timestamp_ms(arg11);
        assert!(v0 < arg9, 3);
        let v1 = 0x2::object::id<Creature>(&arg0);
        let v2 = PayAttestation{
            domain           : b"tidelings:pay:v1",
            config_id        : 0x2::object::id<Config>(arg1),
            payer            : arg3,
            kind             : 3,
            premium          : arg0.premium,
            habitat          : arg0.habitat,
            price_mist       : 0,
            trait_hash       : arg4,
            facts_hash       : arg5,
            engine_version   : arg6,
            calendar_version : arg7,
            previous         : 0x1::option::some<0x2::object::ID>(v1),
            storm_waiver     : false,
            genesis_eligible : false,
            nonce            : arg8,
            expires_ms       : arg9,
        };
        assert!(verify(arg1, &v2, &arg10), 4);
        assert!(arg4 == creature_trait_hash(&arg0), 10);
        assert!(!0x2::table::contains<vector<u8>, Payment>(&arg2.payments, arg8), 6);
        let v3 = Carry{
            number     : arg0.number,
            seq        : arg0.seq,
            genesis_no : arg0.genesis_no,
        };
        let v4 = Payment{
            payer            : arg3,
            kind             : 3,
            premium          : arg0.premium,
            habitat          : arg0.habitat,
            amount_mist      : 0,
            trait_hash       : arg4,
            facts_hash       : arg5,
            engine_version   : arg6,
            calendar_version : arg7,
            previous         : 0x1::option::some<0x2::object::ID>(v1),
            genesis_eligible : false,
            gift_recipient   : 0x1::option::none<address>(),
            paid_ms          : v0,
            status           : 0,
            carry            : 0x1::option::some<Carry>(v3),
        };
        0x2::table::add<vector<u8>, Payment>(&mut arg2.payments, arg8, v4);
        let v5 = CreatureBurned{
            id     : v1,
            owner  : arg3,
            number : arg0.number,
        };
        0x2::event::emit<CreatureBurned>(v5);
        let v6 = ReissueRequested{
            nonce  : arg8,
            burned : v1,
        };
        0x2::event::emit<ReissueRequested>(v6);
        destroy(arg0);
    }

    public fun rotate_attestation_key(arg0: &AdminCap, arg1: &mut Config, arg2: vector<u8>) {
        assert!(arg1.version == 1, 1);
        assert!(0x1::vector::length<u8>(&arg2) == 33 && (*0x1::vector::borrow<u8>(&arg2, 0) == 2 || *0x1::vector::borrow<u8>(&arg2, 0) == 3), 14);
        arg1.attestation_pubkey = arg2;
    }

    public fun seq(arg0: &Creature) : u64 {
        arg0.seq
    }

    public fun set_evolution_interval(arg0: &AdminCap, arg1: &mut Config, arg2: u64) {
        assert!(arg1.version == 1, 1);
        arg1.evolution_interval_ms = arg2;
    }

    public fun set_min_prices(arg0: &AdminCap, arg1: &mut Config, arg2: u64, arg3: u64, arg4: u64) {
        assert!(arg1.version == 1, 1);
        arg1.min_base_mist = arg2;
        arg1.min_premium_mist = arg3;
        arg1.min_evolution_mist = arg4;
    }

    public fun set_paused(arg0: &AdminCap, arg1: &mut Config, arg2: bool) {
        assert!(arg1.version == 1, 1);
        arg1.paused = arg2;
    }

    public fun set_treasury(arg0: &AdminCap, arg1: &mut Config, arg2: address) {
        assert!(arg1.version == 1, 1);
        arg1.treasury = arg2;
    }

    public fun stage(arg0: &Creature) : u8 {
        arg0.stage
    }

    public fun trait_hash(arg0: u8, arg1: u8, arg2: vector<u16>, arg3: vector<u16>) : vector<u8> {
        let v0 = TraitSet{
            family : arg0,
            stage  : arg1,
            traits : arg2,
            drawn  : arg3,
        };
        0x1::hash::sha2_256(0x2::bcs::to_bytes<TraitSet>(&v0))
    }

    public fun traits(arg0: &Creature) : vector<u16> {
        arg0.traits
    }

    fun verify(arg0: &Config, arg1: &PayAttestation, arg2: &vector<u8>) : bool {
        if (0x1::vector::length<u8>(&arg0.attestation_pubkey) != 33 || 0x1::vector::length<u8>(arg2) != 64) {
            return false
        };
        let v0 = 0x2::bcs::to_bytes<PayAttestation>(arg1);
        0x2::ecdsa_r1::secp256r1_verify(arg2, &arg0.attestation_pubkey, &v0, 1)
    }

    // decompiled from Move bytecode v7
}

