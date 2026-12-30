module 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::yeti {
    struct TypeKey has copy, drop, store {
        dummy_field: bool,
    }

    struct BookKey has copy, drop, store {
        nft: 0x2::object::ID,
    }

    struct Line has copy, drop, store {
        agent: 0x2::object::ID,
        owner: address,
        until_ms: u64,
    }

    struct HeldKey has copy, drop, store {
        dummy_field: bool,
    }

    struct Held has copy, drop, store {
        nft: 0x2::object::ID,
        owner: address,
        until_ms: u64,
    }

    struct YetiNamed has copy, drop {
        name: 0x1::ascii::String,
    }

    struct YetiStopped has copy, drop {
        dummy_field: bool,
    }

    struct YetiBound has copy, drop {
        agent: 0x2::object::ID,
        nft: 0x2::object::ID,
        owner: address,
        until_ms: u64,
    }

    struct YetiUnbound has copy, drop {
        agent: 0x2::object::ID,
        nft: 0x2::object::ID,
    }

    struct YetiBoosted has copy, drop {
        agent: 0x2::object::ID,
        nft: 0x2::object::ID,
        before: vector<u16>,
        after: vector<u16>,
    }

    public fun allow<T0: store + key>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::TeamKey, arg1: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network) {
        let v0 = 0x1::type_name::into_string(0x1::type_name::get<T0>());
        let v1 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::uid_mut(arg1);
        let v2 = TypeKey{dummy_field: false};
        if (0x2::dynamic_field::exists<TypeKey>(v1, v2)) {
            let v3 = TypeKey{dummy_field: false};
            0x2::dynamic_field::remove<TypeKey, 0x1::ascii::String>(v1, v3);
        };
        let v4 = TypeKey{dummy_field: false};
        0x2::dynamic_field::add<TypeKey, 0x1::ascii::String>(v1, v4, v0);
        let v5 = YetiNamed{name: v0};
        0x2::event::emit<YetiNamed>(v5);
    }

    fun assert_type<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network) {
        let v0 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::uid(arg0);
        let v1 = TypeKey{dummy_field: false};
        assert!(0x2::dynamic_field::exists<TypeKey>(v0, v1), 13906834663969914885);
        let v2 = TypeKey{dummy_field: false};
        assert!(*0x2::dynamic_field::borrow<TypeKey, 0x1::ascii::String>(v0, v2) == 0x1::type_name::into_string(0x1::type_name::get<T0>()), 13906834668265013255);
    }

    public fun bind<T0: store + key>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Passport, arg1: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg2: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg3: &T0, arg4: &0x2::clock::Clock) {
        assert_type<T0>(arg2);
        hold(arg0, arg1, arg2, 0x2::object::id<T0>(arg3), arg4);
    }

    public fun bind_from_kiosk<T0: store + key>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Passport, arg1: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg2: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg3: &0x2::kiosk::Kiosk, arg4: &0x2::kiosk::KioskOwnerCap, arg5: 0x2::object::ID, arg6: &0x2::clock::Clock) {
        assert_type<T0>(arg2);
        assert!(!0x2::kiosk::is_listed(arg3, arg5), 13906834590955864075);
        hold(arg0, arg1, arg2, 0x2::object::id<T0>(0x2::kiosk::borrow<T0>(arg3, arg4, arg5)), arg6);
    }

    public fun bound_to(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg1: 0x2::object::ID) : 0x1::option::Option<0x2::object::ID> {
        let v0 = BookKey{nft: arg1};
        if (0x2::dynamic_field::exists<BookKey>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::uid(arg0), v0)) {
            0x1::option::some<0x2::object::ID>(0x2::dynamic_field::borrow<BookKey, Line>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::uid(arg0), v0).agent)
        } else {
            0x1::option::none<0x2::object::ID>()
        }
    }

    public fun held(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent) : 0x1::option::Option<Held> {
        let v0 = HeldKey{dummy_field: false};
        if (0x2::dynamic_field::exists<HeldKey>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::uid(arg0), v0)) {
            let v2 = HeldKey{dummy_field: false};
            0x1::option::some<Held>(*0x2::dynamic_field::borrow<HeldKey, Held>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::uid(arg0), v2))
        } else {
            0x1::option::none<Held>()
        }
    }

    fun hold(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Passport, arg1: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg2: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg3: 0x2::object::ID, arg4: &0x2::clock::Clock) {
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::assert_his(arg0, arg1);
        assert!(!0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::is_house(arg1), 13906834689740242957);
        let v0 = 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent>(arg1);
        let v1 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::owner(arg1);
        let v2 = 0x2::clock::timestamp_ms(arg4);
        let v3 = BookKey{nft: arg3};
        let v4 = v2 + 21600000;
        if (0x2::dynamic_field::exists<BookKey>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::uid(arg2), v3)) {
            let v5 = *0x2::dynamic_field::borrow<BookKey, Line>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::uid(arg2), v3);
            let v6 = if (v5.agent == v0) {
                true
            } else if (v5.owner != v1) {
                true
            } else {
                v2 > v5.until_ms
            };
            assert!(v6, 13906834724099719177);
            0x2::dynamic_field::remove<BookKey, Line>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::uid_mut(arg2), v3);
        };
        let v7 = HeldKey{dummy_field: false};
        if (0x2::dynamic_field::exists<HeldKey>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::uid(arg1), v7)) {
            let v8 = HeldKey{dummy_field: false};
            let v9 = 0x2::dynamic_field::remove<HeldKey, Held>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::uid_mut(arg1), v8);
            let v10 = BookKey{nft: v9.nft};
            let v11 = if (v9.nft != arg3) {
                if (0x2::dynamic_field::exists<BookKey>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::uid(arg2), v10)) {
                    0x2::dynamic_field::borrow<BookKey, Line>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::uid(arg2), v10).agent == v0
                } else {
                    false
                }
            } else {
                false
            };
            if (v11) {
                0x2::dynamic_field::remove<BookKey, Line>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::uid_mut(arg2), v10);
            };
        };
        let v12 = Line{
            agent    : v0,
            owner    : v1,
            until_ms : v4,
        };
        0x2::dynamic_field::add<BookKey, Line>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::uid_mut(arg2), v3, v12);
        let v13 = HeldKey{dummy_field: false};
        let v14 = Held{
            nft      : arg3,
            owner    : v1,
            until_ms : v4,
        };
        0x2::dynamic_field::add<HeldKey, Held>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::uid_mut(arg1), v13, v14);
        let v15 = YetiBound{
            agent    : v0,
            nft      : arg3,
            owner    : v1,
            until_ms : v4,
        };
        0x2::event::emit<YetiBound>(v15);
    }

    public fun is_on(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network) : bool {
        let v0 = TypeKey{dummy_field: false};
        0x2::dynamic_field::exists<TypeKey>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::uid(arg0), v0)
    }

    public(friend) fun lift(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg2: &vector<u16>, arg3: vector<u16>, arg4: &0x2::clock::Clock) : vector<u16> {
        let v0 = if (0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::is_house(arg0)) {
            true
        } else {
            let v1 = HeldKey{dummy_field: false};
            if (!0x2::dynamic_field::exists<HeldKey>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::uid(arg0), v1)) {
                true
            } else {
                let v2 = TypeKey{dummy_field: false};
                !0x2::dynamic_field::exists<TypeKey>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::uid(arg1), v2)
            }
        };
        if (v0) {
            return arg3
        };
        let v3 = HeldKey{dummy_field: false};
        let v4 = *0x2::dynamic_field::borrow<HeldKey, Held>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::uid(arg0), v3);
        if (0x2::clock::timestamp_ms(arg4) > v4.until_ms || v4.owner != 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::owner(arg0)) {
            return arg3
        };
        let v5 = BookKey{nft: v4.nft};
        if (!0x2::dynamic_field::exists<BookKey>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::uid(arg1), v5)) {
            return arg3
        };
        let v6 = *0x2::dynamic_field::borrow<BookKey, Line>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::uid(arg1), v5);
        let v7 = if (v6.agent != 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent>(arg0)) {
            true
        } else if (v6.owner != v4.owner) {
            true
        } else {
            0x2::clock::timestamp_ms(arg4) > v6.until_ms
        };
        if (v7) {
            return arg3
        };
        let v8 = lifted(arg2, &arg3);
        let v9 = YetiBoosted{
            agent  : 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent>(arg0),
            nft    : v4.nft,
            before : arg3,
            after  : v8,
        };
        0x2::event::emit<YetiBoosted>(v9);
        v8
    }

    public fun lifted(arg0: &vector<u16>, arg1: &vector<u16>) : vector<u16> {
        let v0 = vector[];
        let v1 = 0;
        while (v1 < 0x1::vector::length<u16>(arg1)) {
            let v2 = if (v1 < 0x1::vector::length<u16>(arg0)) {
                (*0x1::vector::borrow<u16>(arg0, v1) as u64)
            } else {
                0
            };
            let v3 = (*0x1::vector::borrow<u16>(arg1, v1) as u64);
            let v4 = 0x1::u64::min((v2 + v3) * 12 / 10, 100);
            let v5 = if (v4 > v2 + v3) {
                v4 - v2
            } else {
                v3
            };
            0x1::vector::push_back<u16>(&mut v0, (0x1::u64::max(v5, v3) as u16));
            v1 = v1 + 1;
        };
        v0
    }

    public fun stop(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::TeamKey, arg1: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network) {
        let v0 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::uid_mut(arg1);
        let v1 = TypeKey{dummy_field: false};
        if (0x2::dynamic_field::exists<TypeKey>(v0, v1)) {
            let v2 = TypeKey{dummy_field: false};
            0x2::dynamic_field::remove<TypeKey, 0x1::ascii::String>(v0, v2);
        };
        let v3 = YetiStopped{dummy_field: false};
        0x2::event::emit<YetiStopped>(v3);
    }

    public fun unbind(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Passport, arg1: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg2: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network) {
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::assert_his(arg0, arg1);
        let v0 = HeldKey{dummy_field: false};
        assert!(0x2::dynamic_field::exists<HeldKey>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::uid(arg1), v0), 13906834621020897295);
        let v1 = HeldKey{dummy_field: false};
        let v2 = 0x2::dynamic_field::remove<HeldKey, Held>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::uid_mut(arg1), v1);
        let v3 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::uid_mut(arg2);
        let v4 = BookKey{nft: v2.nft};
        if (0x2::dynamic_field::exists<BookKey>(v3, v4) && 0x2::dynamic_field::borrow<BookKey, Line>(v3, v4).agent == 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent>(arg1)) {
            0x2::dynamic_field::remove<BookKey, Line>(v3, v4);
        };
        let v5 = YetiUnbound{
            agent : 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent>(arg1),
            nft   : v2.nft,
        };
        0x2::event::emit<YetiUnbound>(v5);
    }

    public fun window_ms() : u64 {
        21600000
    }

    // decompiled from Move bytecode v7
}

