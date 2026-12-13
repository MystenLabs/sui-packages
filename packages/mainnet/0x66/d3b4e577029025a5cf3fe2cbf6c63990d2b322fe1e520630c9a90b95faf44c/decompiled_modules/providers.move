module 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::providers {
    struct ProvidersCreated has copy, drop, store {
        dummy_field: bool,
    }

    struct Providers has key {
        id: 0x2::object::UID,
        list: vector<Provider>,
        platform_operators: 0x2::vec_set::VecSet<address>,
        version: 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::gate::Min,
    }

    struct Provider has copy, drop, store {
        name: 0x1::string::String,
        protocol: u8,
        base_url: 0x1::string::String,
        hosts: vector<0x1::string::String>,
        placement: u8,
        placement_name: 0x1::string::String,
        headers: 0x2::vec_map::VecMap<0x1::string::String, 0x1::string::String>,
        models: 0x2::vec_map::VecMap<0x1::string::String, Model>,
        retired: bool,
    }

    struct Model has copy, drop, store {
        caps: u64,
        context: u64,
        max_output: u64,
        in_micro: u64,
        out_micro: u64,
        cache_read_micro: u64,
        cache_write_micro: u64,
        reasoning_in_output: bool,
        retired: bool,
    }

    struct ProviderSet has copy, drop {
        provider: u64,
        name: 0x1::string::String,
        protocol: u8,
        retired: bool,
    }

    struct ModelSet has copy, drop {
        provider: u64,
        model: 0x1::string::String,
        in_micro: u64,
        out_micro: u64,
        cache_read_micro: u64,
        cache_write_micro: u64,
        retired: bool,
    }

    struct PlatformOperatorsSet has copy, drop {
        operators: vector<address>,
    }

    public(friend) entry fun add(arg0: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::AdminCap, arg1: &mut Providers, arg2: 0x1::string::String, arg3: u8, arg4: 0x1::string::String, arg5: vector<0x1::string::String>, arg6: u8, arg7: 0x1::string::String, arg8: vector<0x1::string::String>, arg9: vector<0x1::string::String>) {
        assert_current(arg1);
        assert!(0x1::vector::length<Provider>(&arg1.list) < 64, 3);
        let v0 = &arg1.list;
        let v1 = 0;
        let v2;
        while (v1 < 0x1::vector::length<Provider>(v0)) {
            if (0x1::vector::borrow<Provider>(v0, v1).name == arg2) {
                v2 = true;
                /* label 8 */
                assert!(!v2, 7);
                let v3 = describe(arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, 0x2::vec_map::empty<0x1::string::String, Model>(), false);
                let v4 = ProviderSet{
                    provider : 0x1::vector::length<Provider>(&arg1.list),
                    name     : v3.name,
                    protocol : arg3,
                    retired  : false,
                };
                0x2::event::emit<ProviderSet>(v4);
                0x1::vector::push_back<Provider>(&mut arg1.list, v3);
                return
            };
            v1 = v1 + 1;
        };
        v2 = false;
        /* goto 8 */
    }

    public(friend) fun assert_current(arg0: &Providers) {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::gate::check(&arg0.version);
    }

    public fun count(arg0: &Providers) : u64 {
        0x1::vector::length<Provider>(&arg0.list)
    }

    public(friend) entry fun create(arg0: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::AdminCap, arg1: &mut 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::ReefRegistry, arg2: &mut 0x2::tx_context::TxContext) {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::assert_current(arg1);
        let v0 = ProvidersCreated{dummy_field: false};
        assert!(0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::mark<ProvidersCreated>(arg1, v0), 1);
        let v1 = Providers{
            id                 : 0x2::object::new(arg2),
            list               : 0x1::vector::empty<Provider>(),
            platform_operators : 0x2::vec_set::empty<address>(),
            version            : 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::gate::new(),
        };
        0x2::transfer::share_object<Providers>(v1);
    }

    fun describe(arg0: 0x1::string::String, arg1: u8, arg2: 0x1::string::String, arg3: vector<0x1::string::String>, arg4: u8, arg5: 0x1::string::String, arg6: vector<0x1::string::String>, arg7: vector<0x1::string::String>, arg8: 0x2::vec_map::VecMap<0x1::string::String, Model>, arg9: bool) : Provider {
        assert!(0x1::string::length(&arg0) > 0 && 0x1::string::length(&arg0) <= 32, 2);
        assert!(arg1 >= 1 && arg1 <= 4, 2);
        let v0 = 0x1::string::as_bytes(&arg2);
        let v1 = b"https://";
        assert!(0x1::vector::length<u8>(v0) > 0x1::vector::length<u8>(&v1) && 0x1::vector::length<u8>(v0) <= 256, 2);
        let v2 = 0;
        while (v2 < 0x1::vector::length<u8>(&v1)) {
            assert!(*0x1::vector::borrow<u8>(v0, v2) == *0x1::vector::borrow<u8>(&v1, v2), 2);
            v2 = v2 + 1;
        };
        assert!(0x1::vector::length<0x1::string::String>(&arg3) > 0 && 0x1::vector::length<0x1::string::String>(&arg3) <= 16, 2);
        let v3 = &arg3;
        let v4 = 0;
        let v5;
        while (v4 < 0x1::vector::length<0x1::string::String>(v3)) {
            let v6 = 0x1::vector::borrow<0x1::string::String>(v3, v4);
            let v7 = 0x1::string::length(v6) > 0 && 0x1::string::length(v6) <= 253;
            if (!v7) {
                v5 = false;
                /* label 35 */
                assert!(v5, 2);
                let v8 = if (arg4 == 1 && 0x1::string::is_empty(&arg5)) {
                    true
                } else if (arg4 == 2) {
                    if (0x1::string::length(&arg5) > 0) {
                        0x1::string::length(&arg5) <= 64
                    } else {
                        false
                    }
                } else {
                    false
                };
                assert!(v8, 2);
                assert!(0x1::vector::length<0x1::string::String>(&arg6) == 0x1::vector::length<0x1::string::String>(&arg7) && 0x1::vector::length<0x1::string::String>(&arg6) <= 8, 2);
                let v9 = 0x2::vec_map::empty<0x1::string::String, 0x1::string::String>();
                v2 = 0;
                while (v2 < 0x1::vector::length<0x1::string::String>(&arg6)) {
                    let v10 = if (0x1::string::length(0x1::vector::borrow<0x1::string::String>(&arg6, v2)) > 0) {
                        if (0x1::string::length(0x1::vector::borrow<0x1::string::String>(&arg6, v2)) <= 64) {
                            0x1::string::length(0x1::vector::borrow<0x1::string::String>(&arg7, v2)) <= 256
                        } else {
                            false
                        }
                    } else {
                        false
                    };
                    assert!(v10, 2);
                    0x2::vec_map::insert<0x1::string::String, 0x1::string::String>(&mut v9, *0x1::vector::borrow<0x1::string::String>(&arg6, v2), *0x1::vector::borrow<0x1::string::String>(&arg7, v2));
                    v2 = v2 + 1;
                };
                return Provider{
                    name           : arg0,
                    protocol       : arg1,
                    base_url       : arg2,
                    hosts          : arg3,
                    placement      : arg4,
                    placement_name : arg5,
                    headers        : v9,
                    models         : arg8,
                    retired        : arg9,
                }
            };
            v4 = v4 + 1;
        };
        v5 = true;
        /* goto 35 */
    }

    public fun has_model(arg0: &Providers, arg1: u64, arg2: &0x1::string::String) : bool {
        arg1 < 0x1::vector::length<Provider>(&arg0.list) && 0x2::vec_map::contains<0x1::string::String, Model>(&0x1::vector::borrow<Provider>(&arg0.list, arg1).models, arg2)
    }

    public fun is_platform_operator(arg0: &Providers, arg1: address) : bool {
        0x2::vec_set::contains<address>(&arg0.platform_operators, &arg1)
    }

    public fun max_price() : u64 {
        1000000000
    }

    public fun min_version(arg0: &Providers) : u64 {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::gate::value(&arg0.version)
    }

    public fun model_cache_read_micro(arg0: &Model) : u64 {
        arg0.cache_read_micro
    }

    public fun model_cache_write_micro(arg0: &Model) : u64 {
        arg0.cache_write_micro
    }

    public fun model_caps(arg0: &Model) : u64 {
        arg0.caps
    }

    public fun model_context(arg0: &Model) : u64 {
        arg0.context
    }

    public fun model_in_micro(arg0: &Model) : u64 {
        arg0.in_micro
    }

    public fun model_max_output(arg0: &Model) : u64 {
        arg0.max_output
    }

    public fun model_out_micro(arg0: &Model) : u64 {
        arg0.out_micro
    }

    public fun model_reasoning_in_output(arg0: &Model) : bool {
        arg0.reasoning_in_output
    }

    public fun model_retired(arg0: &Model) : bool {
        arg0.retired
    }

    public fun offered(arg0: &Providers, arg1: u64, arg2: &0x1::string::String) : bool {
        if (has_model(arg0, arg1, arg2)) {
            if (!0x1::vector::borrow<Provider>(&arg0.list, arg1).retired) {
                !0x2::vec_map::get<0x1::string::String, Model>(&0x1::vector::borrow<Provider>(&arg0.list, arg1).models, arg2).retired
            } else {
                false
            }
        } else {
            false
        }
    }

    public fun place_bearer() : u8 {
        1
    }

    public fun place_header() : u8 {
        2
    }

    public fun platform_operators(arg0: &Providers) : vector<address> {
        0x2::vec_set::into_keys<address>(arg0.platform_operators)
    }

    public fun price(arg0: &Providers, arg1: u64, arg2: &0x1::string::String, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64) : u64 {
        assert!(arg1 < 0x1::vector::length<Provider>(&arg0.list), 4);
        let v0 = &0x1::vector::borrow<Provider>(&arg0.list, arg1).models;
        assert!(0x2::vec_map::contains<0x1::string::String, Model>(v0, arg2), 6);
        let v1 = 0x2::vec_map::get<0x1::string::String, Model>(v0, arg2);
        let v2 = if (v1.reasoning_in_output) {
            0
        } else {
            arg7
        };
        let v3 = ((arg3 as u128) * (v1.in_micro as u128) + ((arg4 as u128) + (v2 as u128)) * (v1.out_micro as u128) + (arg5 as u128) * (v1.cache_read_micro as u128) + (arg6 as u128) * (v1.cache_write_micro as u128) + 1000000 - 1) / 1000000;
        assert!(v3 <= 18446744073709551615, 5);
        (v3 as u64)
    }

    public fun protocol_anthropic_messages() : u8 {
        1
    }

    public fun protocol_gemini_generate() : u8 {
        4
    }

    public fun protocol_openai_chat() : u8 {
        2
    }

    public fun protocol_openai_responses() : u8 {
        3
    }

    public fun provider(arg0: &Providers, arg1: u64) : Provider {
        assert!(arg1 < 0x1::vector::length<Provider>(&arg0.list), 4);
        *0x1::vector::borrow<Provider>(&arg0.list, arg1)
    }

    public fun provider_base_url(arg0: &Provider) : &0x1::string::String {
        &arg0.base_url
    }

    public fun provider_headers(arg0: &Provider) : &0x2::vec_map::VecMap<0x1::string::String, 0x1::string::String> {
        &arg0.headers
    }

    public fun provider_hosts(arg0: &Provider) : &vector<0x1::string::String> {
        &arg0.hosts
    }

    public fun provider_models(arg0: &Provider) : &0x2::vec_map::VecMap<0x1::string::String, Model> {
        &arg0.models
    }

    public fun provider_name(arg0: &Provider) : &0x1::string::String {
        &arg0.name
    }

    public fun provider_placement(arg0: &Provider) : u8 {
        arg0.placement
    }

    public fun provider_placement_name(arg0: &Provider) : &0x1::string::String {
        &arg0.placement_name
    }

    public fun provider_protocol(arg0: &Provider) : u8 {
        arg0.protocol
    }

    public fun provider_retired(arg0: &Provider) : bool {
        arg0.retired
    }

    public fun set_min_version(arg0: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::AdminCap, arg1: &mut Providers, arg2: u64) {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::gate::raise(0x2::object::id<Providers>(arg1), &mut arg1.version, arg2);
    }

    public(friend) entry fun set_model(arg0: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::AdminCap, arg1: &mut Providers, arg2: u64, arg3: 0x1::string::String, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: u64, arg10: u64, arg11: bool, arg12: bool) {
        assert_current(arg1);
        assert!(arg2 < 0x1::vector::length<Provider>(&arg1.list), 4);
        assert!(0x1::string::length(&arg3) > 0 && 0x1::string::length(&arg3) <= 128, 5);
        let v0 = if (arg7 <= 1000000000) {
            if (arg8 <= 1000000000) {
                if (arg9 <= 1000000000) {
                    arg10 <= 1000000000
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
        let v1 = Model{
            caps                : arg4,
            context             : arg5,
            max_output          : arg6,
            in_micro            : arg7,
            out_micro           : arg8,
            cache_read_micro    : arg9,
            cache_write_micro   : arg10,
            reasoning_in_output : arg11,
            retired             : arg12,
        };
        let v2 = &mut 0x1::vector::borrow_mut<Provider>(&mut arg1.list, arg2).models;
        if (0x2::vec_map::contains<0x1::string::String, Model>(v2, &arg3)) {
            *0x2::vec_map::get_mut<0x1::string::String, Model>(v2, &arg3) = v1;
        } else {
            assert!(0x2::vec_map::length<0x1::string::String, Model>(v2) < 64, 3);
            0x2::vec_map::insert<0x1::string::String, Model>(v2, arg3, v1);
        };
        let v3 = ModelSet{
            provider          : arg2,
            model             : arg3,
            in_micro          : arg7,
            out_micro         : arg8,
            cache_read_micro  : arg9,
            cache_write_micro : arg10,
            retired           : arg12,
        };
        0x2::event::emit<ModelSet>(v3);
    }

    public(friend) entry fun set_platform_operators(arg0: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::AdminCap, arg1: &mut Providers, arg2: vector<address>) {
        assert_current(arg1);
        assert!(0x1::vector::length<address>(&arg2) <= 64, 3);
        let v0 = 0x2::vec_set::empty<address>();
        let v1 = &arg2;
        let v2 = 0;
        while (v2 < 0x1::vector::length<address>(v1)) {
            0x2::vec_set::insert<address>(&mut v0, *0x1::vector::borrow<address>(v1, v2));
            v2 = v2 + 1;
        };
        arg1.platform_operators = v0;
        let v3 = PlatformOperatorsSet{operators: arg2};
        0x2::event::emit_authenticated<PlatformOperatorsSet>(v3);
    }

    public fun uid(arg0: &Providers) : &0x2::object::UID {
        &arg0.id
    }

    public(friend) entry fun update(arg0: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::AdminCap, arg1: &mut Providers, arg2: u64, arg3: 0x1::string::String, arg4: u8, arg5: 0x1::string::String, arg6: vector<0x1::string::String>, arg7: u8, arg8: 0x1::string::String, arg9: vector<0x1::string::String>, arg10: vector<0x1::string::String>, arg11: bool) {
        assert_current(arg1);
        assert!(arg2 < 0x1::vector::length<Provider>(&arg1.list), 4);
        let v0 = 0;
        while (v0 < 0x1::vector::length<Provider>(&arg1.list)) {
            assert!(v0 == arg2 || 0x1::vector::borrow<Provider>(&arg1.list, v0).name != arg3, 7);
            v0 = v0 + 1;
        };
        *0x1::vector::borrow_mut<Provider>(&mut arg1.list, arg2) = describe(arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, 0x1::vector::borrow<Provider>(&arg1.list, arg2).models, arg11);
        let v1 = ProviderSet{
            provider : arg2,
            name     : 0x1::vector::borrow<Provider>(&arg1.list, arg2).name,
            protocol : arg4,
            retired  : arg11,
        };
        0x2::event::emit<ProviderSet>(v1);
    }

    // decompiled from Move bytecode v7
}

