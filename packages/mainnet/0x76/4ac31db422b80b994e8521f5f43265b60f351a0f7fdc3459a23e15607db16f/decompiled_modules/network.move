module 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network {
    struct NETWORK has drop {
        dummy_field: bool,
    }

    struct TeamKey has store, key {
        id: 0x2::object::UID,
    }

    struct ServerKey has store, key {
        id: 0x2::object::UID,
    }

    struct Waiting<T0: copy + drop + store> has copy, drop, store {
        value: T0,
        counts_from_ms: u64,
    }

    struct Network has key {
        id: 0x2::object::UID,
        rules: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::Rules,
        rules_version: u32,
        waiting: 0x1::option::Option<Waiting<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::Rules>>,
        server: 0x2::object::ID,
        coin: 0x1::option::Option<0x1::type_name::TypeName>,
        kit: 0x1::option::Option<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File>,
        kit_waiting: 0x1::option::Option<Waiting<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File>>,
        names: 0x2::table::Table<0x1::string::String, address>,
        games: 0x2::table::Table<0x1::string::String, 0x2::object::ID>,
        agents: u64,
        middle: u16,
        middle_day: u32,
    }

    struct RulesPublished has copy, drop {
        rules: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::Rules,
        counts_from_ms: u64,
    }

    struct RulesChanged has copy, drop {
        rules: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::Rules,
        version: u32,
    }

    struct RulesWithdrawn has copy, drop {
        version: u32,
    }

    struct KitPublished has copy, drop {
        kit: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File,
        counts_from_ms: u64,
    }

    struct KitChanged has copy, drop {
        kit: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File,
    }

    struct MiddlePosted has copy, drop {
        day: u32,
        middle: u16,
    }

    struct ServerReplaced has copy, drop {
        server: 0x2::object::ID,
    }

    struct LofiSetUp has copy, drop, store {
        dummy_field: bool,
    }

    public fun adopt_kit(arg0: &mut Network, arg1: &0x2::clock::Clock) {
        assert!(0x1::option::is_some<Waiting<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File>>(&arg0.kit_waiting), 13906834745574227972);
        let v0 = open_waiting<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File>(0x1::option::extract<Waiting<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File>>(&mut arg0.kit_waiting), arg1);
        arg0.kit = 0x1::option::some<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File>(v0);
        let v1 = KitChanged{kit: v0};
        0x2::event::emit<KitChanged>(v1);
    }

    public fun adopt_rules(arg0: &mut Network, arg1: &0x2::clock::Clock) {
        assert!(0x1::option::is_some<Waiting<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::Rules>>(&arg0.waiting), 13906834638200045572);
        let v0 = 0x1::option::extract<Waiting<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::Rules>>(&mut arg0.waiting);
        assert!(0x2::clock::timestamp_ms(arg1) >= v0.counts_from_ms, 13906834646789849090);
        arg0.rules = v0.value;
        arg0.rules_version = arg0.rules_version + 1;
        let v1 = RulesChanged{
            rules   : arg0.rules,
            version : arg0.rules_version,
        };
        0x2::event::emit<RulesChanged>(v1);
    }

    public fun agents(arg0: &Network) : u64 {
        arg0.agents
    }

    public fun assert_server(arg0: &Network, arg1: &ServerKey) {
        assert!(arg0.server == 0x2::object::id<ServerKey>(arg1), 13906834814293835782);
    }

    public(friend) fun choose_coin<T0>(arg0: &mut Network) {
        assert!(0x1::option::is_none<0x1::type_name::TypeName>(&arg0.coin), 13906834891603640332);
        0x1::option::fill<0x1::type_name::TypeName>(&mut arg0.coin, 0x1::type_name::with_defining_ids<T0>());
    }

    public fun coin(arg0: &Network) : 0x1::option::Option<0x1::type_name::TypeName> {
        arg0.coin
    }

    public(friend) fun counts_from<T0: copy + drop + store>(arg0: &Waiting<T0>) : u64 {
        arg0.counts_from_ms
    }

    public fun day(arg0: &0x2::clock::Clock) : u32 {
        ((0x2::clock::timestamp_ms(arg0) / 86400000) as u32)
    }

    public fun game_id(arg0: &Network, arg1: 0x1::string::String) : 0x2::object::ID {
        *0x2::table::borrow<0x1::string::String, 0x2::object::ID>(&arg0.games, arg1)
    }

    fun init(arg0: NETWORK, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = ServerKey{id: 0x2::object::new(arg1)};
        let v1 = Network{
            id            : 0x2::object::new(arg1),
            rules         : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::starting(),
            rules_version : 1,
            waiting       : 0x1::option::none<Waiting<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::Rules>>(),
            server        : 0x2::object::id<ServerKey>(&v0),
            coin          : 0x1::option::none<0x1::type_name::TypeName>(),
            kit           : 0x1::option::none<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File>(),
            kit_waiting   : 0x1::option::none<Waiting<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File>>(),
            names         : 0x2::table::new<0x1::string::String, address>(arg1),
            games         : 0x2::table::new<0x1::string::String, 0x2::object::ID>(arg1),
            agents        : 0,
            middle        : 50,
            middle_day    : 0,
        };
        let v2 = RulesChanged{
            rules   : v1.rules,
            version : 1,
        };
        0x2::event::emit<RulesChanged>(v2);
        0x2::transfer::share_object<Network>(v1);
        0x2::transfer::public_transfer<ServerKey>(v0, 0x2::tx_context::sender(arg1));
        let v3 = TeamKey{id: 0x2::object::new(arg1)};
        0x2::transfer::public_transfer<TeamKey>(v3, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0x2::package::Publisher>(0x2::package::claim<NETWORK>(arg0, arg1), 0x2::tx_context::sender(arg1));
    }

    public(friend) fun is_listed(arg0: &Network, arg1: 0x1::string::String) : bool {
        0x2::table::contains<0x1::string::String, 0x2::object::ID>(&arg0.games, arg1)
    }

    public(friend) fun is_set_up(arg0: &Network) : bool {
        let v0 = LofiSetUp{dummy_field: false};
        0x2::dynamic_field::exists<LofiSetUp>(&arg0.id, v0)
    }

    public fun kit(arg0: &Network) : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File {
        *0x1::option::borrow<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File>(&arg0.kit)
    }

    public(friend) fun list(arg0: &mut Network, arg1: 0x1::string::String, arg2: 0x2::object::ID) {
        0x2::table::add<0x1::string::String, 0x2::object::ID>(&mut arg0.games, arg1, arg2);
    }

    public(friend) fun mark_set_up(arg0: &mut Network) {
        let v0 = LofiSetUp{dummy_field: false};
        0x2::dynamic_field::add<LofiSetUp, bool>(&mut arg0.id, v0, true);
    }

    public fun middle(arg0: &Network) : u16 {
        arg0.middle
    }

    public(friend) fun names(arg0: &mut Network) : &mut 0x2::table::Table<0x1::string::String, address> {
        &mut arg0.names
    }

    public(friend) fun next_agent(arg0: &mut Network) : u64 {
        arg0.agents = arg0.agents + 1;
        arg0.agents
    }

    public fun notice_ms() : u64 {
        86400000
    }

    public(friend) fun open_waiting<T0: copy + drop + store>(arg0: Waiting<T0>, arg1: &0x2::clock::Clock) : T0 {
        assert!(0x2::clock::timestamp_ms(arg1) >= arg0.counts_from_ms, 13906834998977167362);
        arg0.value
    }

    public fun post_middle(arg0: &ServerKey, arg1: &mut Network, arg2: u16, arg3: &0x2::clock::Clock) {
        assert_server(arg1, arg0);
        let v0 = day(arg3);
        assert!(arg1.middle_day < v0 && arg2 <= 500, 13906834852948672520);
        arg1.middle = arg2;
        arg1.middle_day = v0;
        let v1 = MiddlePosted{
            day    : v0,
            middle : arg2,
        };
        0x2::event::emit<MiddlePosted>(v1);
    }

    public fun propose_kit(arg0: &TeamKey, arg1: &mut Network, arg2: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File, arg3: &0x2::clock::Clock) {
        let v0 = waiting<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File>(arg2, arg3);
        let v1 = KitPublished{
            kit            : arg2,
            counts_from_ms : v0.counts_from_ms,
        };
        0x2::event::emit<KitPublished>(v1);
        arg1.kit_waiting = 0x1::option::some<Waiting<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File>>(v0);
    }

    public fun propose_rules(arg0: &TeamKey, arg1: &mut Network, arg2: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::Rules, arg3: &0x2::clock::Clock) {
        let v0 = 0x2::clock::timestamp_ms(arg3) + 86400000;
        let v1 = Waiting<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::Rules>{
            value          : arg2,
            counts_from_ms : v0,
        };
        arg1.waiting = 0x1::option::some<Waiting<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::Rules>>(v1);
        let v2 = RulesPublished{
            rules          : arg2,
            counts_from_ms : v0,
        };
        0x2::event::emit<RulesPublished>(v2);
    }

    public fun rules(arg0: &Network) : &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::Rules {
        &arg0.rules
    }

    public fun replace_server(arg0: &TeamKey, arg1: &mut Network, arg2: address, arg3: &mut 0x2::tx_context::TxContext) {
        let v0 = ServerKey{id: 0x2::object::new(arg3)};
        arg1.server = 0x2::object::id<ServerKey>(&v0);
        let v1 = ServerReplaced{server: arg1.server};
        0x2::event::emit<ServerReplaced>(v1);
        0x2::transfer::public_transfer<ServerKey>(v0, arg2);
    }

    public fun rules_version(arg0: &Network) : u32 {
        arg0.rules_version
    }

    public fun set_kit(arg0: &TeamKey, arg1: &mut Network, arg2: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File) {
        assert!(0x1::option::is_none<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File>(&arg1.kit), 13906834689740046346);
        0x1::option::fill<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File>(&mut arg1.kit, arg2);
        let v0 = KitChanged{kit: arg2};
        0x2::event::emit<KitChanged>(v0);
    }

    public(friend) fun uid(arg0: &Network) : &0x2::object::UID {
        &arg0.id
    }

    public(friend) fun uid_mut(arg0: &mut Network) : &mut 0x2::object::UID {
        &mut arg0.id
    }

    public(friend) fun waiting<T0: copy + drop + store>(arg0: T0, arg1: &0x2::clock::Clock) : Waiting<T0> {
        Waiting<T0>{
            value          : arg0,
            counts_from_ms : 0x2::clock::timestamp_ms(arg1) + 86400000,
        }
    }

    public fun withdraw_rules(arg0: &TeamKey, arg1: &mut Network) {
        assert!(0x1::option::is_some<Waiting<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::Rules>>(&arg1.waiting), 13906834608135274500);
        arg1.waiting = 0x1::option::none<Waiting<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::Rules>>();
        let v0 = RulesWithdrawn{version: arg1.rules_version};
        0x2::event::emit<RulesWithdrawn>(v0);
    }

    // decompiled from Move bytecode v7
}

