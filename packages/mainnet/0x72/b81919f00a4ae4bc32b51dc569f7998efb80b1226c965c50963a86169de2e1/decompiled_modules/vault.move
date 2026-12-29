module 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::vault {
    struct Vault<phantom T0> has key {
        id: 0x2::object::UID,
        burned: u64,
        price: u64,
        price_ms: u64,
    }

    struct Purse<phantom T0> has store {
        free: 0x2::balance::Balance<T0>,
        held: 0x2::balance::Balance<T0>,
    }

    struct Boosters<phantom T0> has store {
        coins: 0x2::balance::Balance<T0>,
        cents: u64,
        ready_ms: 0x1::option::Option<u64>,
    }

    struct BoostKey has copy, drop, store {
        name: 0x1::string::String,
    }

    struct CapKey has copy, drop, store {
        dummy_field: bool,
    }

    struct Burned<phantom T0> has copy, drop {
        agent: 0x2::object::ID,
        what: 0x1::string::String,
        amount: u64,
        total: u64,
    }

    struct Boosted<phantom T0> has copy, drop {
        agent: 0x2::object::ID,
        game: 0x1::string::String,
        skill: u8,
        marks: u16,
        amount: u64,
        cents: u64,
    }

    struct AskedBack<phantom T0> has copy, drop {
        agent: 0x2::object::ID,
        game: 0x1::string::String,
        amount: u64,
        ready_ms: u64,
    }

    struct PricePosted<phantom T0> has copy, drop {
        price: u64,
    }

    struct CapChosen has copy, drop {
        agent: 0x2::object::ID,
        cents: u64,
    }

    public fun ask_back<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Passport, arg1: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg2: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg3: &0x2::clock::Clock) {
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::assert_his(arg0, arg1);
        let v0 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::book(arg2);
        let v1 = BoostKey{name: v0};
        assert!(0x2::dynamic_field::exists<BoostKey>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::uid(arg1), v1), 13906835303920959507);
        let v2 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::boost_mut(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::progress_mut(arg1, v0));
        let v3 = 0;
        while (v3 < 0x1::vector::length<u16>(v2)) {
            *0x1::vector::borrow_mut<u16>(v2, v3) = 0;
            v3 = v3 + 1;
        };
        let v4 = 0x2::dynamic_field::borrow_mut<BoostKey, Boosters<T0>>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::uid_mut(arg1), v1);
        assert!(0x1::option::is_none<u64>(&v4.ready_ms), 13906835325395664913);
        let v5 = 0x2::clock::timestamp_ms(arg3) + 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::boost_wait_ms(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::rules(arg2));
        v4.ready_ms = 0x1::option::some<u64>(v5);
        let v6 = AskedBack<T0>{
            agent    : 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent>(arg1),
            game     : v0,
            amount   : 0x2::balance::value<T0>(&v4.coins),
            ready_ms : v5,
        };
        0x2::event::emit<AskedBack<T0>>(v6);
    }

    public fun boost<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Passport, arg1: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg2: &Vault<T0>, arg3: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg4: u8, arg5: u16, arg6: 0x2::coin::Coin<T0>, arg7: &0x2::clock::Clock) {
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::assert_his(arg0, arg1);
        lend<T0>(arg1, arg2, arg3, arg4, arg5, 0x2::coin::into_balance<T0>(arg6), arg7);
    }

    public fun boost_himself<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::ServerKey, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg2: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg3: &Vault<T0>, arg4: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg5: u8, arg6: u16, arg7: &0x2::clock::Clock) {
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::assert_server(arg1, arg0);
        let v0 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::boost_price(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::rules(arg4)) * (arg6 as u64);
        let v1 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::name(arg4);
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::use_spend(arg2, &v1, cents<T0>(arg3, v0, arg7), arg7);
        let v2 = from_purse<T0>(arg2, v0);
        lend<T0>(arg2, arg3, arg4, arg5, arg6, v2, arg7);
    }

    public fun boosters_cents<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg1: 0x1::string::String) : u64 {
        let v0 = BoostKey{name: arg1};
        if (!0x2::dynamic_field::exists<BoostKey>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::uid(arg0), v0)) {
            return 0
        };
        0x2::dynamic_field::borrow<BoostKey, Boosters<T0>>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::uid(arg0), v0).cents
    }

    fun burn<T0>(arg0: 0x2::object::ID, arg1: &mut Vault<T0>, arg2: 0x2::balance::Balance<T0>, arg3: 0x1::string::String, arg4: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::balance::value<T0>(&arg2);
        arg1.burned = arg1.burned + v0;
        let v1 = Burned<T0>{
            agent  : arg0,
            what   : arg3,
            amount : v0,
            total  : arg1.burned,
        };
        0x2::event::emit<Burned<T0>>(v1);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(arg2, arg4), @0x0);
    }

    public(friend) fun burn_held<T0>(arg0: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg1: &mut Vault<T0>, arg2: u64, arg3: 0x1::string::String, arg4: &mut 0x2::tx_context::TxContext) {
        burn<T0>(0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent>(arg0), arg1, 0x2::balance::split<T0>(&mut 0x2::dynamic_field::borrow_mut<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::PurseKey, Purse<T0>>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::uid_mut(arg0), 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::purse_key()).held, arg2), arg3, arg4);
    }

    public fun burned<T0>(arg0: &Vault<T0>) : u64 {
        arg0.burned
    }

    public fun cap(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent) : u64 {
        let v0 = CapKey{dummy_field: false};
        if (0x2::dynamic_field::exists<CapKey>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::uid(arg0), v0)) {
            let v2 = CapKey{dummy_field: false};
            *0x2::dynamic_field::borrow<CapKey, u64>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::uid(arg0), v2)
        } else {
            5000
        }
    }

    public fun cents<T0>(arg0: &Vault<T0>, arg1: u64, arg2: &0x2::clock::Clock) : u64 {
        assert!(0x2::clock::timestamp_ms(arg2) <= arg0.price_ms + 21600000, 13906834659676258329);
        let v0 = 1000000000 * 10000;
        ((((arg1 as u128) * (arg0.price as u128) + v0 - 1) / v0) as u64)
    }

    public fun choose_cap(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Passport, arg1: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg2: u64) {
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::assert_his(arg0, arg1);
        assert!(arg2 <= 5000, 13906834702625144845);
        let v0 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::uid_mut(arg1);
        let v1 = CapKey{dummy_field: false};
        if (0x2::dynamic_field::exists<CapKey>(v0, v1)) {
            let v2 = CapKey{dummy_field: false};
            *0x2::dynamic_field::borrow_mut<CapKey, u64>(v0, v2) = arg2;
        } else {
            let v3 = CapKey{dummy_field: false};
            0x2::dynamic_field::add<CapKey, u64>(v0, v3, arg2);
        };
        let v4 = CapChosen{
            agent : 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent>(arg1),
            cents : arg2,
        };
        0x2::event::emit<CapChosen>(v4);
    }

    public fun collect<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Passport, arg1: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg2: 0x1::string::String, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::assert_his(arg0, arg1);
        let v0 = BoostKey{name: arg2};
        assert!(0x2::dynamic_field::exists<BoostKey>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::uid(arg1), v0), 13906835368345468947);
        let Boosters {
            coins    : v1,
            cents    : _,
            ready_ms : v3,
        } = 0x2::dynamic_field::remove<BoostKey, Boosters<T0>>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::uid_mut(arg1), v0);
        let v4 = v3;
        assert!(0x1::option::is_some<u64>(&v4) && 0x2::clock::timestamp_ms(arg3) >= *0x1::option::borrow<u64>(&v4), 13906835376935534613);
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::boosted_games(arg1, false);
        0x2::coin::from_balance<T0>(v1, arg4)
    }

    public fun energy_price() : u64 {
        10000000000
    }

    public fun fill<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Passport, arg1: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg2: &Vault<T0>, arg3: 0x2::coin::Coin<T0>, arg4: &0x2::clock::Clock) {
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::assert_his(arg0, arg1);
        if (0x2::coin::value<T0>(&arg3) == 0) {
            0x2::coin::destroy_zero<T0>(arg3);
            return
        };
        let v0 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::purse_key();
        let v1 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::uid_mut(arg1);
        if (!0x2::dynamic_field::exists<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::PurseKey>(v1, v0)) {
            let v2 = Purse<T0>{
                free : 0x2::balance::zero<T0>(),
                held : 0x2::balance::zero<T0>(),
            };
            0x2::dynamic_field::add<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::PurseKey, Purse<T0>>(v1, v0, v2);
        };
        let v3 = 0x2::dynamic_field::borrow_mut<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::PurseKey, Purse<T0>>(v1, v0);
        0x2::balance::join<T0>(&mut v3.free, 0x2::coin::into_balance<T0>(arg3));
        assert!(cents<T0>(arg2, 0x2::balance::value<T0>(&v3.free) + 0x2::balance::value<T0>(&v3.held), arg4) <= 5000, 13906834809999458319);
    }

    fun from_purse<T0>(arg0: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg1: u64) : 0x2::balance::Balance<T0> {
        let v0 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::purse_key();
        let v1 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::uid_mut(arg0);
        assert!(0x2::dynamic_field::exists<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::PurseKey>(v1, v0), 13906834904489263127);
        let v2 = 0x2::dynamic_field::borrow_mut<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::PurseKey, Purse<T0>>(v1, v0);
        assert!(0x2::balance::value<T0>(&v2.free) >= arg1, 13906834913079197719);
        0x2::balance::split<T0>(&mut v2.free, arg1)
    }

    public(friend) fun give_back<T0>(arg0: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg1: u64) {
        let v0 = 0x2::dynamic_field::borrow_mut<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::PurseKey, Purse<T0>>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::uid_mut(arg0), 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::purse_key());
        0x2::balance::join<T0>(&mut v0.free, 0x2::balance::split<T0>(&mut v0.held, arg1));
    }

    public(friend) fun hold<T0>(arg0: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg1: &Vault<T0>, arg2: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg3: u64, arg4: &0x2::clock::Clock) {
        let v0 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::name(arg2);
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::use_spend(arg0, &v0, cents<T0>(arg1, arg3, arg4), arg4);
        let v1 = from_purse<T0>(arg0, arg3);
        0x2::balance::join<T0>(&mut 0x2::dynamic_field::borrow_mut<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::PurseKey, Purse<T0>>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::uid_mut(arg0), 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::purse_key()).held, v1);
    }

    fun lend<T0>(arg0: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg1: &Vault<T0>, arg2: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg3: u8, arg4: u16, arg5: 0x2::balance::Balance<T0>, arg6: &0x2::clock::Clock) {
        let v0 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::book(arg2);
        let v1 = if (0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::is_reviewed(arg2)) {
            if (0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::knows(arg0, v0)) {
                arg4 > 0
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 13906835166481219591);
        let v2 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::rules(arg2);
        let v3 = 0x2::balance::value<T0>(&arg5);
        assert!(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::boost_price(v2) > 0 && v3 == 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::boost_price(v2) * (arg4 as u64), 13906835179366252553);
        let v4 = cents<T0>(arg1, v3, arg6);
        let v5 = (arg3 as u64);
        let v6 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::boost_mut(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::progress_mut(arg0, v0));
        assert!(v5 < 0x1::vector::length<u16>(v6), 13906835200841220107);
        *0x1::vector::borrow_mut<u16>(v6, v5) = *0x1::vector::borrow<u16>(v6, v5) + arg4;
        let v7 = 0;
        let v8 = 0;
        while (v8 < 0x1::vector::length<u16>(v6)) {
            v7 = v7 + (*0x1::vector::borrow<u16>(v6, v8) as u64);
            v8 = v8 + 1;
        };
        assert!(*0x1::vector::borrow<u16>(v6, v5) <= 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::boost_each(v2) && v7 <= (0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::boost_most(v2) as u64), 13906835218021089291);
        let v9 = BoostKey{name: v0};
        if (!0x2::dynamic_field::exists<BoostKey>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::uid(arg0), v9)) {
            let v10 = Boosters<T0>{
                coins    : 0x2::balance::zero<T0>(),
                cents    : 0,
                ready_ms : 0x1::option::none<u64>(),
            };
            0x2::dynamic_field::add<BoostKey, Boosters<T0>>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::uid_mut(arg0), v9, v10);
            0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::boosted_games(arg0, true);
        };
        let v11 = 0x2::dynamic_field::borrow_mut<BoostKey, Boosters<T0>>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::uid_mut(arg0), v9);
        assert!(0x1::option::is_none<u64>(&v11.ready_ms), 13906835252381220881);
        v11.cents = v11.cents + v4;
        assert!(v11.cents <= cap(arg0), 13906835260970893325);
        0x2::balance::join<T0>(&mut v11.coins, arg5);
        let v12 = Boosted<T0>{
            agent  : 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent>(arg0),
            game   : v0,
            skill  : arg3,
            marks  : arg4,
            amount : v3,
            cents  : v4,
        };
        0x2::event::emit<Boosted<T0>>(v12);
    }

    public fun most_cents() : u64 {
        5000
    }

    public fun open<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::TeamKey, arg1: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg2: u64, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(arg2 > 0, 13906834535122337819);
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::choose_coin<T0>(arg1);
        let v0 = Vault<T0>{
            id       : 0x2::object::new(arg4),
            burned   : 0,
            price    : arg2,
            price_ms : 0x2::clock::timestamp_ms(arg3),
        };
        0x2::transfer::share_object<Vault<T0>>(v0);
    }

    public fun post_price<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::ServerKey, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg2: &mut Vault<T0>, arg3: u64, arg4: &0x2::clock::Clock) {
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::assert_server(arg1, arg0);
        let v0 = 0x2::clock::timestamp_ms(arg4);
        assert!(v0 >= arg2.price_ms + 1800000, 13906834582366978075);
        let v1 = (arg3 as u128);
        let v2 = (arg2.price as u128);
        let v3 = if (arg3 > 0) {
            if (v1 * 4 <= v2 * 5) {
                v1 * 4 >= v2 * 3
            } else {
                false
            }
        } else {
            false
        };
        assert!(v3, 13906834590956912667);
        set<T0>(arg2, arg3, v0);
    }

    fun pour<T0>(arg0: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg2: &mut Vault<T0>, arg3: 0x2::balance::Balance<T0>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::buy_energy(arg0, 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::rules(arg1), 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::day(arg4));
        burn<T0>(0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent>(arg0), arg2, arg3, 0x1::string::utf8(b"energy"), arg5);
    }

    public fun price<T0>(arg0: &Vault<T0>) : (u64, u64) {
        (arg0.price, arg0.price_ms)
    }

    public fun purse<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent) : (u64, u64) {
        if (!0x2::dynamic_field::exists<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::PurseKey>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::uid(arg0), 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::purse_key())) {
            return (0, 0)
        };
        let v0 = 0x2::dynamic_field::borrow<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::PurseKey, Purse<T0>>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::uid(arg0), 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::purse_key());
        (0x2::balance::value<T0>(&v0.free), 0x2::balance::value<T0>(&v0.held))
    }

    public fun refill<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Passport, arg1: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg2: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg3: &mut Vault<T0>, arg4: &mut 0x2::coin::Coin<T0>, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::assert_his(arg0, arg1);
        assert!(0x2::coin::value<T0>(arg4) >= 10000000000, 13906835024747429897);
        pour<T0>(arg1, arg2, arg3, 0x2::balance::split<T0>(0x2::coin::balance_mut<T0>(arg4), 10000000000), arg5, arg6);
    }

    public fun refill_himself<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::ServerKey, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg2: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg3: &mut Vault<T0>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::assert_server(arg1, arg0);
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::use_spend_anywhere(arg2, cents<T0>(arg3, 10000000000, arg4), arg4);
        let v0 = from_purse<T0>(arg2, 10000000000);
        pour<T0>(arg2, arg1, arg3, v0, arg4, arg5);
    }

    fun set<T0>(arg0: &mut Vault<T0>, arg1: u64, arg2: u64) {
        arg0.price = arg1;
        arg0.price_ms = arg2;
        let v0 = PricePosted<T0>{price: arg1};
        0x2::event::emit<PricePosted<T0>>(v0);
    }

    public fun set_price<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::TeamKey, arg1: &mut Vault<T0>, arg2: u64, arg3: &0x2::clock::Clock) {
        assert!(arg2 > 0, 13906834612431749147);
        set<T0>(arg1, arg2, 0x2::clock::timestamp_ms(arg3));
    }

    public fun take_out<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Passport, arg1: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg2: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::assert_his(arg0, arg1);
        let v0 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::purse_key();
        let v1 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::uid_mut(arg1);
        assert!(0x2::dynamic_field::exists<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::PurseKey>(v1, v0), 13906834844359458835);
        let v2 = 0x2::dynamic_field::borrow_mut<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::PurseKey, Purse<T0>>(v1, v0);
        if (0x2::balance::value<T0>(&v2.held) == 0) {
            let Purse {
                free : v3,
                held : v4,
            } = 0x2::dynamic_field::remove<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::PurseKey, Purse<T0>>(v1, v0);
            0x2::balance::destroy_zero<T0>(v3);
            0x2::balance::destroy_zero<T0>(v4);
        };
        0x2::coin::from_balance<T0>(0x2::balance::withdraw_all<T0>(&mut v2.free), arg2)
    }

    // decompiled from Move bytecode v7
}

