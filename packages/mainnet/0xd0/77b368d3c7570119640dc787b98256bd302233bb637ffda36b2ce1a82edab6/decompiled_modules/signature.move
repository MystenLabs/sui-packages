module 0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::signature {
    public fun compressed(arg0: &vector<u8>) : vector<u8> {
        assert!(0x1::vector::length<u8>(arg0) == 65 && *0x1::vector::borrow<u8>(arg0, 0) == 4, 2);
        let v0 = 0x1::vector::empty<u8>();
        0x1::vector::push_back<u8>(&mut v0, 2 + (*0x1::vector::borrow<u8>(arg0, 64) & 1));
        let v1 = 1;
        while (v1 < 33) {
            0x1::vector::push_back<u8>(&mut v0, *0x1::vector::borrow<u8>(arg0, v1));
            v1 = v1 + 1;
        };
        v0
    }

    public fun normalized(arg0: &vector<u8>) : vector<u8> {
        let (v0, v1) = values(arg0);
        let v2 = if (v1 > 57896044605178124381348723474703786764998477612067880171211129530534256022184) {
            115792089210356248762697446949407573529996955224135760342422259061068512044369 - v1
        } else {
            v1
        };
        let v3 = to_bytes(v0);
        0x1::vector::append<u8>(&mut v3, to_bytes(v2));
        v3
    }

    fun to_bytes(arg0: u256) : vector<u8> {
        let v0 = b"";
        let v1 = 0;
        while (v1 < 32) {
            0x1::vector::push_back<u8>(&mut v0, ((arg0 >> ((8 * (31 - v1)) as u8) & 255) as u8));
            v1 = v1 + 1;
        };
        v0
    }

    fun value(arg0: &vector<u8>, arg1: &0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::Tlv) : u256 {
        let v0 = 0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::unsigned(arg0, arg1);
        assert!(0x1::vector::length<u8>(&v0) <= 32, 1);
        let v1 = 0;
        let v2 = 0;
        while (v2 < 0x1::vector::length<u8>(&v0)) {
            let v3 = v1 << 8;
            v1 = v3 | (*0x1::vector::borrow<u8>(&v0, v2) as u256);
            v2 = v2 + 1;
        };
        assert!(v1 > 0 && v1 < 115792089210356248762697446949407573529996955224135760342422259061068512044369, 1);
        v1
    }

    fun values(arg0: &vector<u8>) : (u256, u256) {
        let v0 = 0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::one(arg0);
        0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::expect(&v0, 0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::tag_sequence());
        let v1 = 0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::children(arg0, &v0);
        assert!(0x1::vector::length<0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::Tlv>(&v1) == 2, 1);
        (value(arg0, 0x1::vector::borrow<0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::Tlv>(&v1, 0)), value(arg0, 0x1::vector::borrow<0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::Tlv>(&v1, 1)))
    }

    public fun verify(arg0: &vector<u8>, arg1: &vector<u8>, arg2: &vector<u8>) : bool {
        let v0 = normalized(arg0);
        let v1 = compressed(arg1);
        0x2::ecdsa_r1::secp256r1_verify(&v0, &v1, arg2, 1)
    }

    public fun verify_compressed(arg0: &vector<u8>, arg1: &vector<u8>, arg2: &vector<u8>) : bool {
        let v0 = normalized(arg0);
        0x2::ecdsa_r1::secp256r1_verify(&v0, arg1, arg2, 1)
    }

    // decompiled from Move bytecode v7
}

