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
        abort 13906834419156647939
    }

    public fun boost<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Passport, arg1: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg2: &Vault<T0>, arg3: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg4: u8, arg5: u16, arg6: 0x2::coin::Coin<T0>, arg7: &0x2::clock::Clock) {
        abort 13906834401976778755
    }

    public fun boost_himself<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::ServerKey, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg2: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg3: &Vault<T0>, arg4: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg5: u8, arg6: u16, arg7: &0x2::clock::Clock) {
        abort 13906834414861680643
    }

    public fun boosters_cents<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg1: 0x1::string::String) : u64 {
        0
    }

    public(friend) fun burn_held<T0>(arg0: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg1: &mut Vault<T0>, arg2: u64, arg3: 0x1::string::String, arg4: &mut 0x2::tx_context::TxContext) {
        abort 13906834376206974979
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
        abort 13906834350437171203
    }

    public fun choose_cap(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Passport, arg1: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg2: u64) {
        abort 13906834354732138499
    }

    public fun collect<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Passport, arg1: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg2: 0x1::string::String, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        abort 13906834423451615235
    }

    public fun energy_price() : u64 {
        10000000000
    }

    public fun fill<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Passport, arg1: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg2: &Vault<T0>, arg3: 0x2::coin::Coin<T0>, arg4: &0x2::clock::Clock) {
        abort 13906834363322073091
    }

    public(friend) fun give_back<T0>(arg0: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg1: u64) {
        abort 13906834380501942275
    }

    public(friend) fun hold<T0>(arg0: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg1: &Vault<T0>, arg2: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg3: u64, arg4: &0x2::clock::Clock) {
        abort 13906834371912007683
    }

    public fun most_cents() : u64 {
        5000
    }

    public fun open<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::TeamKey, arg1: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg2: u64, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        abort 13906834337552269315
    }

    public fun post_price<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::ServerKey, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg2: &mut Vault<T0>, arg3: u64, arg4: &0x2::clock::Clock) {
        abort 13906834341847236611
    }

    public fun price<T0>(arg0: &Vault<T0>) : (u64, u64) {
        (arg0.price, arg0.price_ms)
    }

    public fun purse<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent) : (u64, u64) {
        (0, 0)
    }

    public fun refill<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Passport, arg1: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg2: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg3: &mut Vault<T0>, arg4: &mut 0x2::coin::Coin<T0>, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        abort 13906834393386844163
    }

    public fun refill_himself<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::ServerKey, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg2: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg3: &mut Vault<T0>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        abort 13906834397681811459
    }

    public fun set_price<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::TeamKey, arg1: &mut Vault<T0>, arg2: u64, arg3: &0x2::clock::Clock) {
        abort 13906834346142203907
    }

    public fun take_out<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Passport, arg1: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg2: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        abort 13906834367617040387
    }

    // decompiled from Move bytecode v7
}

