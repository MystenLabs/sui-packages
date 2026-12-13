module 0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::avf {
    struct Avf has copy, drop {
        challenge: vector<u8>,
        is_vm_secure: bool,
        components: vector<Component>,
    }

    struct Component has copy, drop {
        name: vector<u8>,
        security_version: u64,
        code_hash: vector<u8>,
        authority_hash: vector<u8>,
    }

    public fun authority_hash(arg0: &Component) : &vector<u8> {
        &arg0.authority_hash
    }

    public fun challenge(arg0: &Avf) : &vector<u8> {
        &arg0.challenge
    }

    public fun code_hash(arg0: &Component) : &vector<u8> {
        &arg0.code_hash
    }

    public fun components(arg0: &Avf) : &vector<Component> {
        &arg0.components
    }

    public fun is_vm_secure(arg0: &Avf) : bool {
        arg0.is_vm_secure
    }

    public fun name(arg0: &Component) : &vector<u8> {
        &arg0.name
    }

    public fun parse(arg0: &vector<u8>) : Avf {
        let v0 = 0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::one(arg0);
        0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::expect(&v0, 0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::tag_sequence());
        let v1 = 0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::children(arg0, &v0);
        assert!(0x1::vector::length<0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::Tlv>(&v1) >= 3, 1);
        0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::expect(0x1::vector::borrow<0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::Tlv>(&v1, 0), 0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::tag_octet_string());
        0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::expect(0x1::vector::borrow<0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::Tlv>(&v1, 2), 0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::tag_sequence());
        let v2 = 0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::children(arg0, 0x1::vector::borrow<0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::Tlv>(&v1, 2));
        let v3 = 0x1::vector::empty<Component>();
        let v4 = 0;
        while (v4 < 0x1::vector::length<0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::Tlv>(&v2)) {
            0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::expect(0x1::vector::borrow<0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::Tlv>(&v2, v4), 0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::tag_sequence());
            let v5 = 0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::children(arg0, 0x1::vector::borrow<0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::Tlv>(&v2, v4));
            assert!(0x1::vector::length<0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::Tlv>(&v5) >= 4, 1);
            0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::expect(0x1::vector::borrow<0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::Tlv>(&v5, 0), 0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::tag_utf8_string());
            0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::expect(0x1::vector::borrow<0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::Tlv>(&v5, 2), 0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::tag_octet_string());
            0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::expect(0x1::vector::borrow<0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::Tlv>(&v5, 3), 0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::tag_octet_string());
            let v6 = Component{
                name             : 0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::contents(arg0, 0x1::vector::borrow<0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::Tlv>(&v5, 0)),
                security_version : 0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::small_integer(arg0, 0x1::vector::borrow<0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::Tlv>(&v5, 1)),
                code_hash        : 0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::contents(arg0, 0x1::vector::borrow<0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::Tlv>(&v5, 2)),
                authority_hash   : 0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::contents(arg0, 0x1::vector::borrow<0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::Tlv>(&v5, 3)),
            };
            0x1::vector::push_back<Component>(&mut v3, v6);
            v4 = v4 + 1;
        };
        Avf{
            challenge    : 0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::contents(arg0, 0x1::vector::borrow<0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::Tlv>(&v1, 0)),
            is_vm_secure : 0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::boolean(arg0, 0x1::vector::borrow<0xd077b368d3c7570119640dc787b98256bd302233bb637ffda36b2ce1a82edab6::der::Tlv>(&v1, 1)),
            components   : v3,
        }
    }

    public fun security_version(arg0: &Component) : u64 {
        arg0.security_version
    }

    // decompiled from Move bytecode v7
}

