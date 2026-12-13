module 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::nitro {
    struct Image has copy, drop, store {
        version: 0x1::string::String,
        pcr0: vector<u8>,
        pcr1: vector<u8>,
        pcr2: vector<u8>,
        source: 0x1::string::String,
        added_ms: u64,
        revoked_ms: u64,
    }

    struct Images has store {
        list: 0x2::table::Table<u64, Image>,
        count: u64,
        live: vector<u64>,
    }

    public(friend) fun add(arg0: &mut Images, arg1: 0x1::string::String, arg2: vector<u8>, arg3: vector<u8>, arg4: vector<u8>, arg5: 0x1::string::String, arg6: &0x2::clock::Clock) : u64 {
        let v0 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::pcr_len();
        let v1 = if (0x1::vector::length<u8>(&arg2) == v0) {
            if (0x1::vector::length<u8>(&arg3) == v0) {
                0x1::vector::length<u8>(&arg4) == v0
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 1);
        let v2 = if (nonzero(&arg2)) {
            if (nonzero(&arg3)) {
                nonzero(&arg4)
            } else {
                false
            }
        } else {
            false
        };
        assert!(v2, 1);
        assert!(0x1::string::length(&arg1) <= 256 && 0x1::string::length(&arg5) <= 256, 2);
        assert!(0x1::vector::length<u64>(&arg0.live) < 32, 9);
        let v3 = arg0.count;
        let v4 = Image{
            version    : arg1,
            pcr0       : arg2,
            pcr1       : arg3,
            pcr2       : arg4,
            source     : arg5,
            added_ms   : 0x2::clock::timestamp_ms(arg6),
            revoked_ms : 0,
        };
        0x2::table::add<u64, Image>(&mut arg0.list, v3, v4);
        arg0.count = v3 + 1;
        0x1::vector::push_back<u64>(&mut arg0.live, v3);
        v3
    }

    public(friend) fun new(arg0: &mut 0x2::tx_context::TxContext) : Images {
        Images{
            list  : 0x2::table::new<u64, Image>(arg0),
            count : 0,
            live  : vector[],
        }
    }

    public(friend) fun check(arg0: &Images, arg1: &0x2::nitro_attestation::NitroAttestationDocument, arg2: &vector<u8>, arg3: bool, arg4: &0x2::clock::Clock) : (u64, vector<u8>) {
        let v0 = matching(arg0, arg1);
        assert!(0x1::option::is_some<u64>(&v0), 5);
        let v1 = 0x2::clock::timestamp_ms(arg4);
        let v2 = *0x2::nitro_attestation::timestamp(arg1);
        assert!(v2 <= v1 + 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::max_clock_skew_ms() && v1 <= v2 + 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::max_document_age_ms(), 6);
        if (arg3) {
            assert!(0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::binding_matches(0x2::nitro_attestation::user_data(arg1), arg2), 7);
        };
        assert!(0x1::option::is_some<vector<u8>>(0x2::nitro_attestation::public_key(arg1)), 8);
        let v3 = *0x1::option::borrow<vector<u8>>(0x2::nitro_attestation::public_key(arg1));
        assert!(0x1::vector::length<u8>(&v3) == 32, 8);
        (0x1::option::destroy_some<u64>(v0), v3)
    }

    public fun count(arg0: &Images) : u64 {
        arg0.count
    }

    public fun image(arg0: &Images, arg1: u64) : Image {
        *0x2::table::borrow<u64, Image>(&arg0.list, arg1)
    }

    public fun is_live(arg0: &Images, arg1: u64) : bool {
        0x1::vector::contains<u64>(&arg0.live, &arg1)
    }

    public fun live_count(arg0: &Images) : u64 {
        0x1::vector::length<u64>(&arg0.live)
    }

    public fun matching(arg0: &Images, arg1: &0x2::nitro_attestation::NitroAttestationDocument) : 0x1::option::Option<u64> {
        let v0 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::document_measurement(arg1, 0);
        let v1 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::document_measurement(arg1, 1);
        let v2 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::document_measurement(arg1, 2);
        let v3 = if (0x1::option::is_none<vector<u8>>(&v0)) {
            true
        } else if (0x1::option::is_none<vector<u8>>(&v1)) {
            true
        } else {
            0x1::option::is_none<vector<u8>>(&v2)
        };
        if (v3) {
            return 0x1::option::none<u64>()
        };
        let v4 = 0;
        while (v4 < 0x1::vector::length<u64>(&arg0.live)) {
            let v5 = *0x1::vector::borrow<u64>(&arg0.live, v4);
            let v6 = 0x2::table::borrow<u64, Image>(&arg0.list, v5);
            let v7 = if (&v6.pcr0 == 0x1::option::borrow<vector<u8>>(&v0)) {
                if (&v6.pcr1 == 0x1::option::borrow<vector<u8>>(&v1)) {
                    &v6.pcr2 == 0x1::option::borrow<vector<u8>>(&v2)
                } else {
                    false
                }
            } else {
                false
            };
            if (v7) {
                return 0x1::option::some<u64>(v5)
            };
            v4 = v4 + 1;
        };
        0x1::option::none<u64>()
    }

    fun nonzero(arg0: &vector<u8>) : bool {
        let v0 = 0;
        while (v0 < 0x1::vector::length<u8>(arg0)) {
            if (*0x1::vector::borrow<u8>(arg0, v0) != 0) {
                return true
            };
            v0 = v0 + 1;
        };
        false
    }

    public fun pcr0(arg0: &Image) : vector<u8> {
        arg0.pcr0
    }

    public(friend) fun revoke(arg0: &mut Images, arg1: u64, arg2: &0x2::clock::Clock) {
        assert!(arg1 < arg0.count, 3);
        let v0 = 0x2::table::borrow_mut<u64, Image>(&mut arg0.list, arg1);
        assert!(v0.revoked_ms == 0, 4);
        v0.revoked_ms = 0x2::clock::timestamp_ms(arg2);
        let (_, v2) = 0x1::vector::index_of<u64>(&arg0.live, &arg1);
        0x1::vector::remove<u64>(&mut arg0.live, v2);
    }

    public fun revoked_ms(arg0: &Image) : u64 {
        arg0.revoked_ms
    }

    public fun source(arg0: &Image) : 0x1::string::String {
        arg0.source
    }

    public fun version(arg0: &Image) : 0x1::string::String {
        arg0.version
    }

    // decompiled from Move bytecode v7
}

