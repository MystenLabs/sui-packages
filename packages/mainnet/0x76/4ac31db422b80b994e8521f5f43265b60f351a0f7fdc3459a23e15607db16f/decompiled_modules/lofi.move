module 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::lofi {
    struct Lofi<phantom T0> has key {
        id: 0x2::object::UID,
        on: bool,
        burned: u64,
        price: u64,
        price_ms: u64,
        recipient: address,
        limits: Limits,
        waiting: 0x1::option::Option<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Waiting<Limits>>,
    }

    struct Limits has copy, drop, store {
        upgrade_burn: u64,
        energy_burn: u64,
        cap_cents: u64,
        purse_cents: u64,
        floor: u64,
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

    struct Refunded<phantom T0> has copy, drop {
        agent: 0x2::object::ID,
        amount: u64,
    }

    struct Sent<phantom T0> has copy, drop {
        agent: 0x2::object::ID,
        what: 0x1::string::String,
        amount: u64,
        to: address,
    }

    struct RecipientChosen<phantom T0> has copy, drop {
        recipient: address,
    }

    struct PricePosted<phantom T0> has copy, drop {
        price: u64,
    }

    struct CapChosen has copy, drop {
        agent: 0x2::object::ID,
        cents: u64,
    }

    struct Switched<phantom T0> has copy, drop {
        on: bool,
    }

    struct LimitsPublished<phantom T0> has copy, drop {
        limits: Limits,
        counts_from_ms: u64,
    }

    struct LimitsChanged<phantom T0> has copy, drop {
        limits: Limits,
    }

    struct LimitsWithdrawn<phantom T0> has copy, drop {
        dummy_field: bool,
    }

    public fun adopt_limits<T0>(arg0: &mut Lofi<T0>, arg1: &0x2::clock::Clock) {
        assert!(0x1::option::is_some<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Waiting<Limits>>(&arg0.waiting), 13906834925963902996);
        let v0 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::open_waiting<Limits>(0x1::option::extract<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Waiting<Limits>>(&mut arg0.waiting), arg1);
        arg0.limits = v0;
        let v1 = LimitsChanged<T0>{limits: v0};
        0x2::event::emit<LimitsChanged<T0>>(v1);
    }

    public fun ask_back<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Passport, arg1: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg2: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg3: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg4: &0x2::clock::Clock) {
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::assert_his(arg0, arg1);
        let v0 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::book(arg2);
        let v1 = BoostKey{name: v0};
        assert!(0x2::dynamic_field::exists<BoostKey>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::uid(arg1), v1), 13906835827907035156);
        let v2 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::boost_mut(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::progress_mut(arg1, v0));
        let v3 = 0;
        while (v3 < 0x1::vector::length<u16>(v2)) {
            *0x1::vector::borrow_mut<u16>(v2, v3) = 0;
            v3 = v3 + 1;
        };
        let v4 = 0x2::dynamic_field::borrow_mut<BoostKey, Boosters<T0>>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::uid_mut(arg1), v1);
        assert!(0x1::option::is_none<u64>(&v4.ready_ms), 13906835849381740562);
        let v5 = 0x2::clock::timestamp_ms(arg4) + 0x1::u64::max(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::boost_wait_ms(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::rules(arg2)), 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::deliver_within_ms(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::rules(arg3)));
        v4.ready_ms = 0x1::option::some<u64>(v5);
        let v6 = AskedBack<T0>{
            agent    : 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent>(arg1),
            game     : v0,
            amount   : 0x2::balance::value<T0>(&v4.coins),
            ready_ms : v5,
        };
        0x2::event::emit<AskedBack<T0>>(v6);
    }

    fun assert_on<T0>(arg0: &Lofi<T0>) {
        assert!(arg0.on, 13906835183661023238);
    }

    public fun boost<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Passport, arg1: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg2: &Lofi<T0>, arg3: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg4: u8, arg5: u16, arg6: 0x2::coin::Coin<T0>, arg7: &0x2::clock::Clock) {
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::assert_his(arg0, arg1);
        lend<T0>(arg1, arg2, arg3, arg4, arg5, 0x2::coin::into_balance<T0>(arg6), arg7);
    }

    public fun boost_himself<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::ServerKey, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg2: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg3: &Lofi<T0>, arg4: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg5: u8, arg6: u16, arg7: &0x2::clock::Clock) {
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::assert_server(arg1, arg0);
        assert_on<T0>(arg3);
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

    fun burn<T0>(arg0: 0x2::object::ID, arg1: &mut Lofi<T0>, arg2: 0x2::balance::Balance<T0>, arg3: 0x1::string::String, arg4: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::balance::value<T0>(&arg2);
        if (v0 == 0) {
            0x2::balance::destroy_zero<T0>(arg2);
            return
        };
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

    public fun burned<T0>(arg0: &Lofi<T0>) : u64 {
        arg0.burned
    }

    public fun cap<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg1: &Lofi<T0>) : u64 {
        let v0 = CapKey{dummy_field: false};
        let v1 = if (0x2::dynamic_field::exists<CapKey>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::uid(arg0), v0)) {
            let v2 = CapKey{dummy_field: false};
            *0x2::dynamic_field::borrow<CapKey, u64>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::uid(arg0), v2)
        } else {
            5000
        };
        0x1::u64::min(0x1::u64::min(v1, arg1.limits.cap_cents), 5000)
    }

    public fun cents<T0>(arg0: &Lofi<T0>, arg1: u64, arg2: &0x2::clock::Clock) : u64 {
        assert!(0x2::clock::timestamp_ms(arg2) <= arg0.price_ms + 21600000, 13906835063403249690);
        let v0 = (1000000000 as u128) * 10000;
        ((((arg1 as u128) * (0x1::u64::max(arg0.price, arg0.limits.floor) as u128) + v0 - 1) / v0) as u64)
    }

    public fun choose_cap(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Passport, arg1: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg2: u64) {
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::assert_his(arg0, arg1);
        assert!(arg2 <= 5000, 13906835106352136206);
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
        assert!(0x2::dynamic_field::exists<BoostKey>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::uid(arg1), v0), 13906835892331544596);
        let Boosters {
            coins    : v1,
            cents    : _,
            ready_ms : v3,
        } = 0x2::dynamic_field::remove<BoostKey, Boosters<T0>>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::uid_mut(arg1), v0);
        let v4 = v3;
        assert!(0x1::option::is_some<u64>(&v4) && 0x2::clock::timestamp_ms(arg3) >= *0x1::option::borrow<u64>(&v4), 13906835900921610262);
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::boosted_games(arg1, false);
        0x2::coin::from_balance<T0>(v1, arg4)
    }

    public fun energy_price<T0>(arg0: &Lofi<T0>) : u64 {
        arg0.limits.energy_burn
    }

    public fun fill<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Passport, arg1: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg2: &Lofi<T0>, arg3: 0x2::coin::Coin<T0>, arg4: &0x2::clock::Clock) {
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::assert_his(arg0, arg1);
        assert_on<T0>(arg2);
        assert!(!0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::is_house(arg1), 13906835218022465568);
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
        assert!(cents<T0>(arg2, 0x2::balance::value<T0>(&v3.free) + 0x2::balance::value<T0>(&v3.held), arg4) <= 0x1::u64::min(arg2.limits.purse_cents, 5000), 13906835248086188048);
    }

    public fun floor<T0>(arg0: &Lofi<T0>) : u64 {
        arg0.limits.floor
    }

    fun from_purse<T0>(arg0: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg1: u64) : 0x2::balance::Balance<T0> {
        let v0 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::purse_key();
        let v1 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::uid_mut(arg0);
        assert!(0x2::dynamic_field::exists<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::PurseKey>(v1, v0), 13906835342575992856);
        let v2 = 0x2::dynamic_field::borrow_mut<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::PurseKey, Purse<T0>>(v1, v0);
        assert!(0x2::balance::value<T0>(&v2.free) >= arg1, 13906835351165927448);
        0x2::balance::split<T0>(&mut v2.free, arg1)
    }

    public(friend) fun give_back<T0>(arg0: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg1: u64) {
        let v0 = 0x2::dynamic_field::borrow_mut<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::PurseKey, Purse<T0>>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::uid_mut(arg0), 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::purse_key());
        0x2::balance::join<T0>(&mut v0.free, 0x2::balance::split<T0>(&mut v0.held, arg1));
        let v1 = Refunded<T0>{
            agent  : 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent>(arg0),
            amount : arg1,
        };
        0x2::event::emit<Refunded<T0>>(v1);
    }

    public(friend) fun hold<T0>(arg0: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg1: &Lofi<T0>, arg2: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg3: &0x2::clock::Clock) : u64 {
        assert_on<T0>(arg1);
        let v0 = arg1.limits.upgrade_burn;
        let v1 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::name(arg2);
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::use_spend(arg0, &v1, cents<T0>(arg1, v0, arg3), arg3);
        let v2 = from_purse<T0>(arg0, v0);
        0x2::balance::join<T0>(&mut 0x2::dynamic_field::borrow_mut<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::PurseKey, Purse<T0>>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::uid_mut(arg0), 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::purse_key()).held, v2);
        v0
    }

    public fun is_on<T0>(arg0: &Lofi<T0>) : bool {
        arg0.on
    }

    fun lend<T0>(arg0: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg1: &Lofi<T0>, arg2: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg3: u8, arg4: u16, arg5: 0x2::balance::Balance<T0>, arg6: &0x2::clock::Clock) {
        assert_on<T0>(arg1);
        let v0 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::book(arg2);
        let v1 = if (0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::is_reviewed(arg2)) {
            if (0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::is_open(arg2)) {
                if (0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::knows(arg0, v0)) {
                    if (arg4 > 0) {
                        !0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::is_house(arg0)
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
        assert!(v1, 13906835681877360648);
        let v2 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::rules(arg2);
        let v3 = 0x2::balance::value<T0>(&arg5);
        assert!(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::boost_price(v2) > 0 && v3 == 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::boost_price(v2) * (arg4 as u64), 13906835694762393610);
        let v4 = cents<T0>(arg1, v3, arg6);
        let v5 = (arg3 as u64);
        let v6 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::boost_mut(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::progress_mut(arg0, v0));
        assert!(v5 < 0x1::vector::length<u16>(v6), 13906835716237361164);
        *0x1::vector::borrow_mut<u16>(v6, v5) = *0x1::vector::borrow<u16>(v6, v5) + arg4;
        let v7 = 0;
        let v8 = 0;
        while (v8 < 0x1::vector::length<u16>(v6)) {
            v7 = v7 + (*0x1::vector::borrow<u16>(v6, v8) as u64);
            v8 = v8 + 1;
        };
        assert!(*0x1::vector::borrow<u16>(v6, v5) <= 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::boost_each(v2) && v7 <= (0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::boost_most(v2) as u64), 13906835733417230348);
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
        assert!(0x1::option::is_none<u64>(&v11.ready_ms), 13906835767777361938);
        v11.cents = v11.cents + v4;
        assert!(v11.cents <= cap<T0>(arg0, arg1), 13906835776367034382);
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

    public fun limits(arg0: u64, arg1: u64, arg2: u64, arg3: u64, arg4: u64) : Limits {
        assert!(arg0 >= 1000000000 / 10 && arg0 <= 10 * 1000000000, 13906834844360179742);
        assert!(arg1 >= 1000000000 && arg1 <= 100 * 1000000000, 13906834848655147038);
        assert!(arg2 <= 5000 && arg3 <= 5000, 13906834852950114334);
        assert!(arg4 > 0, 13906834857245081630);
        Limits{
            upgrade_burn : arg0,
            energy_burn  : arg1,
            cap_cents    : arg2,
            purse_cents  : arg3,
            floor        : arg4,
        }
    }

    public fun limits_of<T0>(arg0: &Lofi<T0>) : Limits {
        arg0.limits
    }

    public fun most_cents() : u64 {
        5000
    }

    public fun post_price<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::ServerKey, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg2: &mut Lofi<T0>, arg3: u64, arg4: &0x2::clock::Clock) {
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::assert_server(arg1, arg0);
        let v0 = 0x2::clock::timestamp_ms(arg4);
        assert!(v0 >= arg2.price_ms + 1800000, 13906834981799002140);
        let v1 = (arg3 as u128);
        let v2 = (arg2.price as u128);
        let v3 = if (arg3 >= arg2.limits.floor) {
            if (v1 * 4 <= v2 * 5) {
                v1 * 4 >= v2 * 3
            } else {
                false
            }
        } else {
            false
        };
        assert!(v3, 13906834990388936732);
        set<T0>(arg2, arg3, v0);
    }

    fun pour<T0>(arg0: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg2: &mut Lofi<T0>, arg3: 0x2::balance::Balance<T0>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::buy_energy(arg0, 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::rules(arg1), 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::day(arg4));
        burn<T0>(0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent>(arg0), arg2, arg3, 0x1::string::utf8(b"energy"), arg5);
    }

    public fun price<T0>(arg0: &Lofi<T0>) : (u64, u64) {
        (arg0.price, arg0.price_ms)
    }

    public fun propose_limits<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::TeamKey, arg1: &mut Lofi<T0>, arg2: Limits, arg3: &0x2::clock::Clock) {
        let v0 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::waiting<Limits>(arg2, arg3);
        let v1 = LimitsPublished<T0>{
            limits         : arg2,
            counts_from_ms : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::counts_from<Limits>(&v0),
        };
        0x2::event::emit<LimitsPublished<T0>>(v1);
        arg1.waiting = 0x1::option::some<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Waiting<Limits>>(v0);
    }

    public fun purse<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent) : (u64, u64) {
        if (!0x2::dynamic_field::exists<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::PurseKey>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::uid(arg0), 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::purse_key())) {
            return (0, 0)
        };
        let v0 = 0x2::dynamic_field::borrow<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::PurseKey, Purse<T0>>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::uid(arg0), 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::purse_key());
        (0x2::balance::value<T0>(&v0.free), 0x2::balance::value<T0>(&v0.held))
    }

    public fun recipient<T0>(arg0: &Lofi<T0>) : address {
        arg0.recipient
    }

    public fun refill<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Passport, arg1: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg2: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg3: &mut Lofi<T0>, arg4: &mut 0x2::coin::Coin<T0>, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::assert_his(arg0, arg1);
        assert_on<T0>(arg3);
        let v0 = arg3.limits.energy_burn;
        assert!(0x2::coin::value<T0>(arg4) >= v0, 13906835522963701770);
        pour<T0>(arg1, arg2, arg3, 0x2::balance::split<T0>(0x2::coin::balance_mut<T0>(arg4), v0), arg5, arg6);
    }

    public fun refill_himself<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::ServerKey, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg2: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg3: &mut Lofi<T0>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::assert_server(arg1, arg0);
        assert_on<T0>(arg3);
        let v0 = arg3.limits.energy_burn;
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::use_spend_anywhere(arg2, cents<T0>(arg3, v0, arg4), arg4);
        let v1 = from_purse<T0>(arg2, v0);
        pour<T0>(arg2, arg1, arg3, v1, arg4, arg5);
    }

    fun set<T0>(arg0: &mut Lofi<T0>, arg1: u64, arg2: u64) {
        arg0.price = arg1;
        arg0.price_ms = arg2;
        let v0 = PricePosted<T0>{price: arg1};
        0x2::event::emit<PricePosted<T0>>(v0);
    }

    public fun set_price<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::TeamKey, arg1: &mut Lofi<T0>, arg2: u64, arg3: &0x2::clock::Clock) {
        assert!(arg2 >= arg1.limits.floor, 13906835011863773212);
        set<T0>(arg1, arg2, 0x2::clock::timestamp_ms(arg3));
    }

    public fun set_recipient<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::TeamKey, arg1: &mut Lofi<T0>, arg2: address) {
        assert!(arg2 != @0x0, 13906834767051030562);
        arg1.recipient = arg2;
        let v0 = RecipientChosen<T0>{recipient: arg2};
        0x2::event::emit<RecipientChosen<T0>>(v0);
    }

    public fun set_up<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::TeamKey, arg1: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg2: u64, arg3: u64, arg4: address, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        assert!(arg2 >= arg3 && arg3 > 0, 13906834698331160604);
        assert!(arg4 != @0x0, 13906834702626521122);
        assert!(!0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::is_set_up(arg1), 13906834706921619492);
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::choose_coin<T0>(arg1);
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::mark_set_up(arg1);
        let v0 = Limits{
            upgrade_burn : 1000000000,
            energy_burn  : 10 * 1000000000,
            cap_cents    : 5000,
            purse_cents  : 5000,
            floor        : arg3,
        };
        let v1 = LimitsChanged<T0>{limits: v0};
        0x2::event::emit<LimitsChanged<T0>>(v1);
        let v2 = Switched<T0>{on: false};
        0x2::event::emit<Switched<T0>>(v2);
        let v3 = RecipientChosen<T0>{recipient: arg4};
        0x2::event::emit<RecipientChosen<T0>>(v3);
        let v4 = Lofi<T0>{
            id        : 0x2::object::new(arg6),
            on        : false,
            burned    : 0,
            price     : arg2,
            price_ms  : 0x2::clock::timestamp_ms(arg5),
            recipient : arg4,
            limits    : v0,
            waiting   : 0x1::option::none<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Waiting<Limits>>(),
        };
        0x2::transfer::share_object<Lofi<T0>>(v4);
    }

    public(friend) fun settle_held<T0>(arg0: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg1: &mut Lofi<T0>, arg2: u64, arg3: 0x1::string::String, arg4: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent>(arg0);
        let v1 = 0x2::balance::split<T0>(&mut 0x2::dynamic_field::borrow_mut<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::PurseKey, Purse<T0>>(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::uid_mut(arg0), 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::purse_key()).held, arg2);
        burn<T0>(v0, arg1, 0x2::balance::split<T0>(&mut v1, arg2 / 2), arg3, arg4);
        let v2 = 0x2::balance::value<T0>(&v1);
        if (v2 == 0) {
            0x2::balance::destroy_zero<T0>(v1);
            return
        };
        let v3 = Sent<T0>{
            agent  : v0,
            what   : arg3,
            amount : v2,
            to     : arg1.recipient,
        };
        0x2::event::emit<Sent<T0>>(v3);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(v1, arg4), arg1.recipient);
    }

    public fun take_out<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Passport, arg1: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg2: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::assert_his(arg0, arg1);
        let v0 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::purse_key();
        let v1 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::uid_mut(arg1);
        assert!(0x2::dynamic_field::exists<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::PurseKey>(v1, v0), 13906835282446188564);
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

    public fun turn_off<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::TeamKey, arg1: &mut Lofi<T0>) {
        arg1.on = false;
        let v0 = Switched<T0>{on: false};
        0x2::event::emit<Switched<T0>>(v0);
    }

    public fun turn_on<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::TeamKey, arg1: &mut Lofi<T0>) {
        arg1.on = true;
        let v0 = Switched<T0>{on: true};
        0x2::event::emit<Switched<T0>>(v0);
    }

    public fun upgrade_price<T0>(arg0: &Lofi<T0>) : u64 {
        arg0.limits.upgrade_burn
    }

    public fun waiting<T0>(arg0: &Lofi<T0>) : 0x1::option::Option<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Waiting<Limits>> {
        arg0.waiting
    }

    public fun withdraw_limits<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::TeamKey, arg1: &mut Lofi<T0>) {
        assert!(0x1::option::is_some<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Waiting<Limits>>(&arg1.waiting), 13906834900194099220);
        arg1.waiting = 0x1::option::none<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Waiting<Limits>>();
        let v0 = LimitsWithdrawn<T0>{dummy_field: false};
        0x2::event::emit<LimitsWithdrawn<T0>>(v0);
    }

    // decompiled from Move bytecode v7
}

