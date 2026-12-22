module 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry {
    struct TraitRegistry has key {
        id: 0x2::object::UID,
        frozen: bool,
        layers: 0x2::table::Table<0x1::string::String, 0x1::string::String>,
        pending: 0x2::table::Table<0x1::string::String, 0x1::string::String>,
    }

    entry fun append_layer(arg0: &mut TraitRegistry, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::admin::AdminCap, arg2: 0x1::string::String, arg3: 0x1::string::String) {
        assert!(!arg0.frozen, 1);
        assert!(0x1::vector::length<u8>(0x1::string::as_bytes(&arg3)) <= 12288, 3);
        assert!(0x2::table::contains<0x1::string::String, 0x1::string::String>(&arg0.pending, arg2), 2);
        0x1::string::append(0x2::table::borrow_mut<0x1::string::String, 0x1::string::String>(&mut arg0.pending, arg2), arg3);
    }

    public(friend) fun append_repair(arg0: &mut TraitRegistry, arg1: 0x1::string::String, arg2: 0x1::string::String) {
        assert!(arg0.frozen, 4);
        assert!(0x1::vector::length<u8>(0x1::string::as_bytes(&arg2)) <= 12288, 3);
        assert!(0x2::table::contains<0x1::string::String, 0x1::string::String>(&arg0.pending, arg1), 2);
        0x1::string::append(0x2::table::borrow_mut<0x1::string::String, 0x1::string::String>(&mut arg0.pending, arg1), arg2);
    }

    fun assert_all_required(arg0: &TraitRegistry) {
        assert_required_layer(arg0, b"shell:open");
        assert_required_layer(arg0, b"shell:close");
        assert_required_layer(arg0, b"shell:defs");
        assert_required_layer(arg0, b"shell:style");
        assert_required_layer(arg0, b"shell:mythic_style");
        assert_required_layer(arg0, b"creator:0000");
        assert_required_layer(arg0, b"module:chrome");
        assert_required_layer(arg0, b"module:neon");
        assert_required_layer(arg0, b"module:mood_chip");
        assert_required_layer(arg0, b"module:mood_chip_bull");
        assert_required_layer(arg0, b"module:mood_chip_bear");
        assert_required_layer(arg0, b"module:cracker");
        assert_required_range(arg0, b"bg:", 10);
        assert_required_range(arg0, b"body:", 11);
        assert_required_range(arg0, b"rig:", 10);
        assert_required_range(arg0, b"head:", 10);
        assert_required_range(arg0, b"headm:", 10);
        assert_required_range(arg0, b"eyes:", 10);
        assert_required_range(arg0, b"crt:", 20);
        assert_required_range(arg0, b"ticker:", 31);
        assert_required_range(arg0, b"eco:", 21);
        assert_required_range(arg0, b"mythic:bg:", 10);
        assert_required_range(arg0, b"mythic:body:", 11);
        assert_required_range(arg0, b"mythic:eyes:", 10);
        assert_required_layer(arg0, b"mythic:eq");
        assert_required_layer(arg0, b"mythic:speakers");
        assert_required_layer(arg0, b"crt:live");
        assert_required_layer(arg0, b"moodchip:bull");
        assert_required_layer(arg0, b"moodchip:bear");
        assert_required_layer(arg0, b"moodchip:flat");
        assert_required_layer(arg0, b"cassette:chrome");
        assert_required_layer(arg0, b"cassette:neon");
        assert_required_layer(arg0, b"cassette:gold");
        assert_required_range(arg0, b"signal:chrome:", 7);
        assert_required_range(arg0, b"signal:neon:", 7);
        assert_required_range(arg0, b"signal:gold:", 7);
    }

    public fun assert_frozen(arg0: &TraitRegistry) {
        assert!(arg0.frozen, 4);
    }

    fun assert_required_key(arg0: &TraitRegistry, arg1: 0x1::string::String) {
        assert!(0x2::table::contains<0x1::string::String, 0x1::string::String>(&arg0.layers, arg1), 7);
        assert!(0x1::vector::length<u8>(0x1::string::as_bytes(0x2::table::borrow<0x1::string::String, 0x1::string::String>(&arg0.layers, arg1))) > 0, 7);
    }

    fun assert_required_layer(arg0: &TraitRegistry, arg1: vector<u8>) {
        assert_required_key(arg0, 0x1::string::utf8(arg1));
    }

    fun assert_required_range(arg0: &TraitRegistry, arg1: vector<u8>, arg2: u64) {
        let v0 = 0;
        while (v0 < arg2) {
            assert_required_key(arg0, key_of(arg1, v0));
            v0 = v0 + 1;
        };
    }

    public(friend) fun assert_v3_layers(arg0: &TraitRegistry) {
        let v0 = v3_keys();
        0x1::vector::reverse<0x1::string::String>(&mut v0);
        let v1 = 0;
        while (v1 < 0x1::vector::length<0x1::string::String>(&v0)) {
            assert_required_key(arg0, 0x1::vector::pop_back<0x1::string::String>(&mut v0));
            v1 = v1 + 1;
        };
        0x1::vector::destroy_empty<0x1::string::String>(v0);
    }

    entry fun begin_layer(arg0: &mut TraitRegistry, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::admin::AdminCap, arg2: 0x1::string::String, arg3: 0x1::string::String) {
        assert!(!arg0.frozen, 1);
        assert!(0x1::vector::length<u8>(0x1::string::as_bytes(&arg2)) > 0, 5);
        assert!(0x1::vector::length<u8>(0x1::string::as_bytes(&arg3)) <= 12288, 3);
        if (0x2::table::contains<0x1::string::String, 0x1::string::String>(&arg0.pending, arg2)) {
            *0x2::table::borrow_mut<0x1::string::String, 0x1::string::String>(&mut arg0.pending, arg2) = arg3;
        } else {
            0x2::table::add<0x1::string::String, 0x1::string::String>(&mut arg0.pending, arg2, arg3);
        };
    }

    public(friend) fun begin_repair(arg0: &mut TraitRegistry, arg1: 0x1::string::String, arg2: 0x1::string::String) {
        assert!(arg0.frozen, 4);
        let v0 = if (0x2::table::contains<0x1::string::String, 0x1::string::String>(&arg0.layers, arg1)) {
            true
        } else {
            let v1 = v3_keys();
            0x1::vector::contains<0x1::string::String>(&v1, &arg1)
        };
        assert!(v0, 2);
        assert!(0x1::vector::length<u8>(0x1::string::as_bytes(&arg2)) <= 12288, 3);
        if (0x2::table::contains<0x1::string::String, 0x1::string::String>(&arg0.pending, arg1)) {
            *0x2::table::borrow_mut<0x1::string::String, 0x1::string::String>(&mut arg0.pending, arg1) = arg2;
        } else {
            0x2::table::add<0x1::string::String, 0x1::string::String>(&mut arg0.pending, arg1, arg2);
        };
    }

    entry fun commit_layer(arg0: &mut TraitRegistry, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::admin::AdminCap, arg2: 0x1::string::String) {
        assert!(!arg0.frozen, 1);
        assert!(0x2::table::contains<0x1::string::String, 0x1::string::String>(&arg0.pending, arg2), 2);
        if (0x2::table::contains<0x1::string::String, 0x1::string::String>(&arg0.layers, arg2)) {
            *0x2::table::borrow_mut<0x1::string::String, 0x1::string::String>(&mut arg0.layers, arg2) = 0x2::table::remove<0x1::string::String, 0x1::string::String>(&mut arg0.pending, arg2);
        } else {
            0x2::table::add<0x1::string::String, 0x1::string::String>(&mut arg0.layers, arg2, 0x2::table::remove<0x1::string::String, 0x1::string::String>(&mut arg0.pending, arg2));
        };
    }

    public(friend) fun commit_repair(arg0: &mut TraitRegistry, arg1: 0x1::string::String) {
        assert!(arg0.frozen, 4);
        assert!(0x2::table::contains<0x1::string::String, 0x1::string::String>(&arg0.pending, arg1), 2);
        let v0 = if (0x2::table::contains<0x1::string::String, 0x1::string::String>(&arg0.layers, arg1)) {
            true
        } else {
            let v1 = v3_keys();
            0x1::vector::contains<0x1::string::String>(&v1, &arg1)
        };
        assert!(v0, 2);
        let v2 = 0x2::table::remove<0x1::string::String, 0x1::string::String>(&mut arg0.pending, arg1);
        assert!(0x1::vector::length<u8>(0x1::string::as_bytes(&v2)) > 0, 7);
        if (0x2::table::contains<0x1::string::String, 0x1::string::String>(&arg0.layers, arg1)) {
            *0x2::table::borrow_mut<0x1::string::String, 0x1::string::String>(&mut arg0.layers, arg1) = v2;
        } else {
            0x2::table::add<0x1::string::String, 0x1::string::String>(&mut arg0.layers, arg1, v2);
        };
    }

    public(friend) fun create(arg0: &mut 0x2::tx_context::TxContext) : TraitRegistry {
        TraitRegistry{
            id      : 0x2::object::new(arg0),
            frozen  : false,
            layers  : 0x2::table::new<0x1::string::String, 0x1::string::String>(arg0),
            pending : 0x2::table::new<0x1::string::String, 0x1::string::String>(arg0),
        }
    }

    public(friend) fun egg_slots() : vector<u64> {
        vector[404, 1337, 2048, 2222]
    }

    entry fun freeze_registry(arg0: &mut TraitRegistry, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::admin::AdminCap) {
        assert!(0x2::table::is_empty<0x1::string::String, 0x1::string::String>(&arg0.pending), 6);
        assert_all_required(arg0);
        arg0.frozen = true;
    }

    public fun has_layer(arg0: &TraitRegistry, arg1: 0x1::string::String) : bool {
        0x2::table::contains<0x1::string::String, 0x1::string::String>(&arg0.layers, arg1)
    }

    public fun is_frozen(arg0: &TraitRegistry) : bool {
        arg0.frozen
    }

    public fun key_of(arg0: vector<u8>, arg1: u64) : 0x1::string::String {
        let v0 = 0x1::string::utf8(arg0);
        0x1::string::append(&mut v0, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::u64_to_string(arg1));
        v0
    }

    public fun layer(arg0: &TraitRegistry, arg1: 0x1::string::String) : 0x1::string::String {
        assert!(0x2::table::contains<0x1::string::String, 0x1::string::String>(&arg0.layers, arg1), 2);
        *0x2::table::borrow<0x1::string::String, 0x1::string::String>(&arg0.layers, arg1)
    }

    public fun layer_or_empty(arg0: &TraitRegistry, arg1: 0x1::string::String) : 0x1::string::String {
        if (0x2::table::contains<0x1::string::String, 0x1::string::String>(&arg0.layers, arg1)) {
            *0x2::table::borrow<0x1::string::String, 0x1::string::String>(&arg0.layers, arg1)
        } else {
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::empty_layer()
        }
    }

    public(friend) fun share(arg0: TraitRegistry) {
        0x2::transfer::share_object<TraitRegistry>(arg0);
    }

    fun v3_keys() : vector<0x1::string::String> {
        let v0 = 0x1::vector::empty<0x1::string::String>();
        let v1 = 0;
        while (v1 < 21) {
            0x1::vector::push_back<0x1::string::String>(&mut v0, key_of(b"quote:", v1));
            v1 = v1 + 1;
        };
        let v2 = vector[404, 1337, 2048, 2222];
        0x1::vector::reverse<u64>(&mut v2);
        let v3 = 0;
        while (v3 < 0x1::vector::length<u64>(&v2)) {
            0x1::vector::push_back<0x1::string::String>(&mut v0, key_of(b"egg:", 0x1::vector::pop_back<u64>(&mut v2)));
            v3 = v3 + 1;
        };
        0x1::vector::destroy_empty<u64>(v2);
        0x1::vector::push_back<0x1::string::String>(&mut v0, 0x1::string::utf8(b"egg:morse"));
        0x1::vector::push_back<0x1::string::String>(&mut v0, 0x1::string::utf8(b"egg:matrix"));
        v0
    }

    // decompiled from Move bytecode v7
}

