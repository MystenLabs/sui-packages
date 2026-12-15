module 0x98e91e1a921aade9f04bca060ac9f085e76331f32c6f441b6a9324c8d1830a2a::go_yetis {
    struct AdminCap has key {
        id: 0x2::object::UID,
    }

    struct GameRegistry has key {
        id: 0x2::object::UID,
        prepared_vk: 0x2::groth16::PreparedVerifyingKey,
        used_nullifiers: 0x2::table::Table<vector<u8>, bool>,
        catch_count: u64,
    }

    struct YetiPhoto has store, key {
        id: 0x2::object::UID,
        name: 0x1::string::String,
        rarity: 0x1::string::String,
        character: 0x1::string::String,
        walrus_blob_id: 0x1::string::String,
        mystic_number: u64,
        mystic_object: address,
        jpeg_digest: vector<u8>,
    }

    struct PhotoMintedEvent has copy, drop {
        player: address,
        photo_id: 0x2::object::ID,
        name: 0x1::string::String,
        rarity: 0x1::string::String,
        character: 0x1::string::String,
        walrus_blob_id: 0x1::string::String,
        mystic_number: u64,
        mystic_object: address,
        jpeg_digest: vector<u8>,
    }

    struct ProofClaim has drop {
        nullifier: vector<u8>,
        spawn_lat: u64,
        spawn_lon: u64,
        hour: u64,
        index: u64,
        jpeg_lo: vector<u8>,
        jpeg_hi: vector<u8>,
    }

    fun abs_micro(arg0: u64, arg1: u64) : u64 {
        let v0 = if (arg0 >= arg1) {
            arg0 - arg1
        } else {
            arg1 - arg0
        };
        v0 % 1000000
    }

    fun assert_claim_matches(arg0: &ProofClaim, arg1: u64, arg2: &vector<u8>, arg3: u64) {
        assert!(arg0.spawn_lat <= 180999999, 14);
        assert!(arg0.spawn_lon <= 360000000, 14);
        assert!(arg0.index <= 255, 14);
        let v0 = arg3 / 3600000;
        assert!(arg0.hour == v0 || arg0.hour + 1 == v0, 13);
        assert!(arg1 == mystic_for_spawn(arg0.spawn_lat, arg0.spawn_lon, arg0.hour, arg0.index), 10);
        let v1 = arg0.jpeg_lo;
        0x1::vector::append<u8>(&mut v1, arg0.jpeg_hi);
        assert!(v1 == *arg2, 11);
    }

    public fun assert_clean_committed(arg0: vector<u8>, arg1: &vector<u8>) {
        assert!(0x1::vector::length<u8>(arg1) == 32, 11);
        assert!(jpeg_digest(&arg0) == *arg1, 11);
        assert!(!jpeg_has_app1(&arg0), 12);
    }

    public fun assert_no_app1(arg0: vector<u8>) {
        assert!(!jpeg_has_app1(&arg0), 12);
    }

    fun bytes_eq(arg0: &vector<u8>, arg1: &vector<u8>) : bool {
        if (0x1::vector::length<u8>(arg0) != 0x1::vector::length<u8>(arg1)) {
            return false
        };
        let v0 = 0;
        while (v0 < 0x1::vector::length<u8>(arg0)) {
            if (*0x1::vector::borrow<u8>(arg0, v0) != *0x1::vector::borrow<u8>(arg1, v0)) {
                return false
            };
            v0 = v0 + 1;
        };
        true
    }

    public fun catch_count(arg0: &GameRegistry) : u64 {
        arg0.catch_count
    }

    public(friend) fun claim_jpeg_lo(arg0: &ProofClaim) : vector<u8> {
        arg0.jpeg_lo
    }

    public(friend) fun claim_nullifier(arg0: &ProofClaim) : vector<u8> {
        arg0.nullifier
    }

    public(friend) fun claim_spawn_lat(arg0: &ProofClaim) : u64 {
        arg0.spawn_lat
    }

    fun copy_bytes(arg0: &vector<u8>, arg1: u64, arg2: u64) : vector<u8> {
        let v0 = b"";
        let v1 = 0;
        while (v1 < arg2) {
            0x1::vector::push_back<u8>(&mut v0, *0x1::vector::borrow<u8>(arg0, arg1 + v1));
            v1 = v1 + 1;
        };
        v0
    }

    fun cosine_bands() : vector<u64> {
        vector[1, 17, 34, 52, 69, 87, 104, 121, 139, 156, 173, 190, 207, 224, 241, 258, 275, 292, 309, 325, 342, 358, 374, 390, 406, 422, 438, 453, 469, 484, 500, 515, 529, 544, 559, 573, 587, 601, 615, 629, 642, 656, 669, 681, 694, 707, 719, 731, 743, 754, 766, 777, 788, 798, 809, 819, 829, 838, 848, 857, 866, 874, 882, 891, 898, 906, 913, 920, 927, 933, 939, 945, 951, 956, 961, 965, 970, 974, 978, 981, 984, 987, 990, 992, 994, 996, 997, 998, 999, 999, 1000, 999, 999, 998, 997, 996, 994, 992, 990, 987, 984, 981, 978, 974, 970, 965, 961, 956, 951, 945, 939, 933, 927, 920, 913, 906, 898, 891, 882, 874, 866, 857, 848, 838, 829, 819, 809, 798, 788, 777, 766, 754, 743, 731, 719, 707, 694, 681, 669, 656, 642, 629, 615, 601, 587, 573, 559, 544, 529, 515, 500, 484, 469, 453, 438, 422, 406, 390, 374, 358, 342, 325, 309, 292, 275, 258, 241, 224, 207, 190, 173, 156, 139, 121, 104, 87, 69, 52, 34, 17, 1]
    }

    public fun create_display(arg0: &mut 0x2::display_registry::DisplayRegistry, arg1: 0x1::string::String, arg2: 0x1::string::String, arg3: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::display_registry::new<YetiPhoto>(arg0, 0x1::internal::permit<YetiPhoto>(), arg3);
        let v2 = v1;
        let v3 = v0;
        0x2::display_registry::set<YetiPhoto>(&mut v3, &v2, 0x1::string::utf8(b"name"), 0x1::string::utf8(b"Photo with {name}"));
        0x2::display_registry::set<YetiPhoto>(&mut v3, &v2, 0x1::string::utf8(b"description"), 0x1::string::utf8(b"Photograph of Mystic Yeti #{mystic_number}."));
        0x2::display_registry::set<YetiPhoto>(&mut v3, &v2, 0x1::string::utf8(b"image_url"), arg1);
        0x2::display_registry::set<YetiPhoto>(&mut v3, &v2, 0x1::string::utf8(b"thumbnail_url"), arg1);
        0x2::display_registry::set<YetiPhoto>(&mut v3, &v2, 0x1::string::utf8(b"project_url"), arg2);
        0x2::transfer::public_transfer<0x2::display_registry::DisplayCap<YetiPhoto>>(v2, 0x2::tx_context::sender(arg3));
        0x2::display_registry::share<YetiPhoto>(v3);
    }

    fun field_limb(arg0: &vector<u8>, arg1: u64) : vector<u8> {
        let v0 = 16;
        while (v0 < 32) {
            assert!(*0x1::vector::borrow<u8>(arg0, arg1 + v0) == 0, 11);
            v0 = v0 + 1;
        };
        copy_bytes(arg0, arg1, 16)
    }

    fun field_u64(arg0: &vector<u8>, arg1: u64) : u64 {
        let v0 = 8;
        while (v0 < 32) {
            assert!(*0x1::vector::borrow<u8>(arg0, arg1 + v0) == 0, 14);
            v0 = v0 + 1;
        };
        let v1 = 0;
        let v2 = 0;
        while (v2 < 8) {
            v1 = v1 + ((*0x1::vector::borrow<u8>(arg0, arg1 + v2) as u64) << ((v2 * 8) as u8));
            v2 = v2 + 1;
        };
        v1
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = AdminCap{id: 0x2::object::new(arg0)};
        0x2::transfer::transfer<AdminCap>(v0, 0x2::tx_context::sender(arg0));
    }

    public fun init_registry(arg0: AdminCap, arg1: vector<u8>, arg2: &mut 0x2::tx_context::TxContext) {
        let AdminCap { id: v0 } = arg0;
        0x2::object::delete(v0);
        let v1 = 0x2::groth16::bn254();
        let v2 = GameRegistry{
            id              : 0x2::object::new(arg2),
            prepared_vk     : 0x2::groth16::prepare_verifying_key(&v1, &arg1),
            used_nullifiers : 0x2::table::new<vector<u8>, bool>(arg2),
            catch_count     : 0,
        };
        0x2::transfer::share_object<GameRegistry>(v2);
    }

    public fun jpeg_digest(arg0: &vector<u8>) : vector<u8> {
        0x2::hash::blake2b256(arg0)
    }

    public fun jpeg_has_app1(arg0: &vector<u8>) : bool {
        let v0 = 0x1::vector::length<u8>(arg0);
        let v1 = if (v0 < 4) {
            true
        } else if (*0x1::vector::borrow<u8>(arg0, 0) != 255) {
            true
        } else {
            *0x1::vector::borrow<u8>(arg0, 1) != 216
        };
        if (v1) {
            return false
        };
        let v2 = 2;
        while (v2 + 3 < v0) {
            if (*0x1::vector::borrow<u8>(arg0, v2) != 255) {
                return false
            };
            let v3 = *0x1::vector::borrow<u8>(arg0, v2 + 1);
            if (v3 == 217 || v3 == 218) {
                return false
            };
            if (v3 == 225) {
                return true
            };
            let v4 = ((*0x1::vector::borrow<u8>(arg0, v2 + 2) as u64) << 8) + (*0x1::vector::borrow<u8>(arg0, v2 + 3) as u64);
            if (v4 < 2 || v2 + 2 + v4 > v0) {
                return false
            };
            let v5 = v2 + 2;
            v2 = v5 + v4;
        };
        false
    }

    public entry fun mint_photo(arg0: &mut GameRegistry, arg1: vector<u8>, arg2: vector<u8>, arg3: 0x1::string::String, arg4: 0x1::string::String, arg5: 0x1::string::String, arg6: 0x1::string::String, arg7: u64, arg8: address, arg9: vector<u8>, arg10: vector<u8>, arg11: &mut 0x2::tx_context::TxContext) {
        validate_metadata(&arg3, &arg4, &arg5, &arg6);
        assert!(arg7 >= 1 && arg7 <= 5555, 10);
        assert!(arg8 != @0x0, 10);
        assert_clean_committed(arg9, &arg10);
        let v0 = parse_public_inputs(&arg2);
        assert_claim_matches(&v0, arg7, &arg10, 0x2::tx_context::epoch_timestamp_ms(arg11));
        assert!(!0x2::table::contains<vector<u8>, bool>(&arg0.used_nullifiers, v0.nullifier), 1);
        let v1 = 0x2::groth16::proof_points_from_bytes(arg1);
        let v2 = 0x2::groth16::public_proof_inputs_from_bytes(arg2);
        let v3 = 0x2::groth16::bn254();
        assert!(0x2::groth16::verify_groth16_proof(&v3, &arg0.prepared_vk, &v2, &v1), 0);
        0x2::table::add<vector<u8>, bool>(&mut arg0.used_nullifiers, v0.nullifier, true);
        arg0.catch_count = arg0.catch_count + 1;
        let v4 = YetiPhoto{
            id             : 0x2::object::new(arg11),
            name           : arg3,
            rarity         : arg4,
            character      : arg5,
            walrus_blob_id : arg6,
            mystic_number  : arg7,
            mystic_object  : arg8,
            jpeg_digest    : arg10,
        };
        let v5 = PhotoMintedEvent{
            player         : 0x2::tx_context::sender(arg11),
            photo_id       : 0x2::object::id<YetiPhoto>(&v4),
            name           : v4.name,
            rarity         : v4.rarity,
            character      : v4.character,
            walrus_blob_id : v4.walrus_blob_id,
            mystic_number  : v4.mystic_number,
            mystic_object  : v4.mystic_object,
            jpeg_digest    : v4.jpeg_digest,
        };
        0x2::event::emit<PhotoMintedEvent>(v5);
        0x2::transfer::public_transfer<YetiPhoto>(v4, 0x2::tx_context::sender(arg11));
    }

    public(friend) fun mystic_for_spawn(arg0: u64, arg1: u64, arg2: u64, arg3: u64) : u64 {
        (abs_micro(arg0, 90000000) * 131 + abs_micro(arg1, 180000000) * 17 + arg2 % 1000000 * 1009 + arg3 * 97) % 5555 + 1
    }

    public(friend) fun parse_public_inputs(arg0: &vector<u8>) : ProofClaim {
        assert!(0x1::vector::length<u8>(arg0) == 224, 2);
        ProofClaim{
            nullifier : copy_bytes(arg0, 0, 32),
            spawn_lat : field_u64(arg0, 32),
            spawn_lon : field_u64(arg0, 64),
            hour      : field_u64(arg0, 96),
            index     : field_u64(arg0, 128),
            jpeg_lo   : field_limb(arg0, 160),
            jpeg_hi   : field_limb(arg0, 192),
        }
    }

    public(friend) fun validate_metadata(arg0: &0x1::string::String, arg1: &0x1::string::String, arg2: &0x1::string::String, arg3: &0x1::string::String) {
        let v0 = 0x1::string::length(arg0);
        assert!(v0 > 0 && v0 <= 48, 7);
        let v1 = 0x1::string::bytes(arg1);
        let v2 = b"OG";
        let v3 = b"Sage";
        let v4 = b"Legend";
        let v5 = b"Mystic";
        let v6 = if (bytes_eq(v1, &v2)) {
            true
        } else if (bytes_eq(v1, &v3)) {
            true
        } else if (bytes_eq(v1, &v4)) {
            true
        } else {
            bytes_eq(v1, &v5)
        };
        assert!(v6, 6);
        assert!(0x1::string::length(arg2) <= 64, 7);
        let v7 = 0x1::string::length(arg3);
        assert!(v7 > 0 && v7 <= 128, 8);
    }

    // decompiled from Move bytecode v7
}

