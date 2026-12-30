module 0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::compound {
    struct COMPOUND has drop {
        dummy_field: bool,
    }

    struct Building has store, key {
        id: 0x2::object::UID,
        kind: u8,
        serial: u64,
        level: u8,
        name: 0x1::string::String,
        description: 0x1::string::String,
        media_url: 0x1::string::String,
        repaired_at: u64,
    }

    struct Orders has key {
        id: 0x2::object::UID,
        charter_id: 0x2::object::ID,
        owner: address,
        plan: u8,
        priorities: vector<u8>,
        auto_plots: bool,
        plots: vector<0x2::object::ID>,
        forward: u8,
        research: u64,
        active: vector<u8>,
        allies: vector<address>,
        fleet: vector<u8>,
    }

    struct BuildingMinted has copy, drop {
        building_id: 0x2::object::ID,
        owner: address,
        kind: u8,
        serial: u64,
    }

    struct BuildingChanged has copy, drop {
        building_id: 0x2::object::ID,
        level: u8,
        repaired_at: u64,
    }

    struct OrdersChanged has copy, drop {
        orders_id: 0x2::object::ID,
        charter_id: 0x2::object::ID,
        owner: address,
    }

    public fun activate(arg0: &mut Orders, arg1: &0x371253218a55dcf007386d29b3424b3a3e60ec2ae8ba0e8faa6438e44272777a::charter::Charter, arg2: vector<u8>, arg3: &0x2::tx_context::TxContext) {
        verify(arg0, arg1, arg3);
        assert!(0x1::vector::length<u8>(&arg2) <= 3, 33);
        unique<u8>(&arg2);
        let v0 = &arg2;
        let v1 = 0;
        while (v1 < 0x1::vector::length<u8>(v0)) {
            let v2 = 0x1::vector::borrow<u8>(v0, v1);
            assert!(*v2 < 12 && arg0.research & 1 << *v2 != 0, 33);
            v1 = v1 + 1;
        };
        arg0.active = arg2;
        updated(arg0);
    }

    fun changed(arg0: &Building) {
        let v0 = BuildingChanged{
            building_id : 0x2::object::id<Building>(arg0),
            level       : arg0.level,
            repaired_at : arg0.repaired_at,
        };
        0x2::event::emit<BuildingChanged>(v0);
    }

    public fun construct(arg0: &mut 0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::industry::Foundry, arg1: u8, arg2: 0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::industry::Payment, arg3: &mut 0x2::tx_context::TxContext) {
        0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::industry::consume(arg2, arg1, 100);
        let v0 = title(arg1);
        let v1 = 0x2::object::new(arg3);
        let v2 = 0x2::object::uid_to_inner(&v1);
        let v3 = 0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::industry::register_building(arg0, v2, arg1);
        0x1::string::append(&mut v0, 0x1::string::utf8(b" #"));
        0x1::string::append(&mut v0, 0x1::u64::to_string(v3));
        let v4 = 0x1::string::utf8(b"https://boombots.fun/art/compound/");
        0x1::string::append(&mut v4, 0x1::u8::to_string(arg1));
        0x1::string::append(&mut v4, 0x1::string::utf8(b".png"));
        let v5 = Building{
            id          : v1,
            kind        : arg1,
            serial      : v3,
            level       : 1,
            name        : v0,
            description : 0x1::string::utf8(b"Permanent Wastes building. Keeps its upgrades after a sale or defeat. Ruins recover for free."),
            media_url   : v4,
            repaired_at : 0,
        };
        let v6 = BuildingMinted{
            building_id : v2,
            owner       : 0x2::tx_context::sender(arg3),
            kind        : arg1,
            serial      : v3,
        };
        0x2::event::emit<BuildingMinted>(v6);
        0x2::transfer::public_transfer<Building>(v5, 0x2::tx_context::sender(arg3));
    }

    public fun deliver(arg0: Orders) {
        0x2::transfer::transfer<Orders>(arg0, arg0.owner);
    }

    fun init(arg0: COMPOUND, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::package::claim<COMPOUND>(arg0, arg1);
        let (v1, v2) = 0x2::transfer_policy::new<Building>(&v0, arg1);
        0x2::transfer::public_share_object<0x2::transfer_policy::TransferPolicy<Building>>(v1);
        0x2::transfer::public_transfer<0x2::package::Publisher>(v0, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0x2::transfer_policy::TransferPolicyCap<Building>>(v2, 0x2::tx_context::sender(arg1));
    }

    public fun kind(arg0: &Building) : u8 {
        arg0.kind
    }

    public fun level(arg0: &Building) : u8 {
        arg0.level
    }

    public fun open(arg0: &mut 0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::industry::Foundry, arg1: &0x371253218a55dcf007386d29b3424b3a3e60ec2ae8ba0e8faa6438e44272777a::charter::Charter, arg2: &mut 0x2::tx_context::TxContext) : Orders {
        let v0 = Orders{
            id         : 0x2::object::new(arg2),
            charter_id : 0x2::object::id<0x371253218a55dcf007386d29b3424b3a3e60ec2ae8ba0e8faa6438e44272777a::charter::Charter>(arg1),
            owner      : 0x2::tx_context::sender(arg2),
            plan       : 0,
            priorities : x"0000000000",
            auto_plots : true,
            plots      : 0x1::vector::empty<0x2::object::ID>(),
            forward    : 0,
            research   : 0,
            active     : b"",
            allies     : vector[],
            fleet      : b"",
        };
        0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::industry::register_orders(arg0, v0.charter_id, 0x2::object::id<Orders>(&v0));
        updated(&v0);
        v0
    }

    public fun pact(arg0: &mut Orders, arg1: &0x371253218a55dcf007386d29b3424b3a3e60ec2ae8ba0e8faa6438e44272777a::charter::Charter, arg2: &0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::industry::Foundry, arg3: vector<address>, arg4: &0x2::tx_context::TxContext) {
        verify(arg0, arg1, arg4);
        0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::industry::require_release(arg2, 10);
        let v0 = if (0x1::vector::length<address>(&arg3) <= 2) {
            if (!0x1::vector::contains<address>(&arg3, &arg0.owner)) {
                let v1 = @0x0;
                !0x1::vector::contains<address>(&arg3, &v1)
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 36);
        unique<address>(&arg3);
        arg0.allies = arg3;
        updated(arg0);
    }

    public fun place(arg0: &mut Orders, arg1: &0x371253218a55dcf007386d29b3424b3a3e60ec2ae8ba0e8faa6438e44272777a::charter::Charter, arg2: &0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::industry::Foundry, arg3: bool, arg4: vector<0x2::object::ID>, arg5: u8, arg6: &0x2::tx_context::TxContext) {
        verify(arg0, arg1, arg6);
        0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::industry::require_release(arg2, 6);
        assert!(0x1::vector::length<0x2::object::ID>(&arg4) <= 8 && (arg5 as u64) <= 0x1::vector::length<0x2::object::ID>(&arg4), 32);
        assert!(!arg3 || 0x1::vector::is_empty<0x2::object::ID>(&arg4), 32);
        unique<0x2::object::ID>(&arg4);
        arg0.auto_plots = arg3;
        arg0.plots = arg4;
        arg0.forward = arg5;
        updated(arg0);
    }

    public fun register_display(arg0: &mut 0x2::display_registry::DisplayRegistry, arg1: &mut 0x2::package::Publisher, arg2: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::display_registry::new_with_publisher<Building>(arg0, arg1, arg2);
        let v2 = v1;
        let v3 = v0;
        0x2::display_registry::set<Building>(&mut v3, &v2, 0x1::string::utf8(b"name"), 0x1::string::utf8(b"{name}"));
        0x2::display_registry::set<Building>(&mut v3, &v2, 0x1::string::utf8(b"description"), 0x1::string::utf8(b"{description}"));
        0x2::display_registry::set<Building>(&mut v3, &v2, 0x1::string::utf8(b"image_url"), 0x1::string::utf8(b"{media_url}"));
        0x2::display_registry::set<Building>(&mut v3, &v2, 0x1::string::utf8(b"thumbnail_url"), 0x1::string::utf8(b"{media_url}"));
        0x2::display_registry::set<Building>(&mut v3, &v2, 0x1::string::utf8(b"link"), 0x1::string::utf8(b"https://boombots.fun/#wastes"));
        0x2::display_registry::set<Building>(&mut v3, &v2, 0x1::string::utf8(b"project_url"), 0x1::string::utf8(b"https://boombots.fun"));
        0x2::display_registry::set<Building>(&mut v3, &v2, 0x1::string::utf8(b"creator"), 0x1::string::utf8(b"Boom Bots AI"));
        0x2::display_registry::set<Building>(&mut v3, &v2, 0x1::string::utf8(b"collection_name"), 0x1::string::utf8(b"Wastes Buildings"));
        0x2::display_registry::share<Building>(v3);
        0x2::transfer::public_transfer<0x2::display_registry::DisplayCap<Building>>(v2, 0x2::tx_context::sender(arg2));
    }

    public fun repair(arg0: &mut Building, arg1: 0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::industry::Payment, arg2: &0x2::clock::Clock) {
        0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::industry::consume(arg1, arg0.kind, 5);
        arg0.repaired_at = 0x2::clock::timestamp_ms(arg2);
        changed(arg0);
    }

    public fun research(arg0: &mut Orders, arg1: &0x371253218a55dcf007386d29b3424b3a3e60ec2ae8ba0e8faa6438e44272777a::charter::Charter, arg2: &Building, arg3: u8, arg4: 0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::industry::Payment, arg5: &0x2::tx_context::TxContext) {
        verify(arg0, arg1, arg5);
        assert!(arg3 < 12 && arg0.research & 1 << arg3 == 0, 33);
        let v0 = arg3 % 4;
        assert!(arg2.kind == 4 && arg2.level >= v0, 35);
        assert!(v0 == 0 || arg0.research & 1 << arg3 - 1 != 0, 33);
        0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::industry::consume(arg4, 15 + v0, 100);
        arg0.research = arg0.research | 1 << arg3;
        if (0x1::vector::length<u8>(&arg0.active) < 3) {
            0x1::vector::push_back<u8>(&mut arg0.active, arg3);
        };
        updated(arg0);
    }

    public fun research_mask(arg0: &Orders) : u64 {
        arg0.research
    }

    public fun set_plan(arg0: &mut Orders, arg1: &0x371253218a55dcf007386d29b3424b3a3e60ec2ae8ba0e8faa6438e44272777a::charter::Charter, arg2: u8, arg3: vector<u8>, arg4: &0x2::tx_context::TxContext) {
        verify(arg0, arg1, arg4);
        assert!(arg2 <= 6 && 0x1::vector::length<u8>(&arg3) == 5, 32);
        let v0 = &arg3;
        let v1 = 0;
        while (v1 < 0x1::vector::length<u8>(v0)) {
            assert!(*0x1::vector::borrow<u8>(v0, v1) <= 3, 32);
            v1 = v1 + 1;
        };
        arg0.plan = arg2;
        arg0.priorities = arg3;
        updated(arg0);
    }

    public fun station(arg0: &mut Orders, arg1: &0x371253218a55dcf007386d29b3424b3a3e60ec2ae8ba0e8faa6438e44272777a::charter::Charter, arg2: &0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::industry::Foundry, arg3: vector<u8>, arg4: &0x2::tx_context::TxContext) {
        verify(arg0, arg1, arg4);
        0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::industry::require_release(arg2, 11);
        assert!(0x1::vector::length<u8>(&arg3) <= 2, 32);
        unique<u8>(&arg3);
        let v0 = false;
        let v1 = &arg3;
        let v2 = 0;
        while (v2 < 0x1::vector::length<u8>(v1)) {
            let v3 = 0x1::vector::borrow<u8>(v1, v2);
            assert!(*v3 > 0 && *v3 <= 6, 32);
            0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::industry::require_recipe(arg2, 18 + *v3);
            if (*v3 >= 5) {
                assert!(!v0, 32);
                v0 = true;
            };
            v2 = v2 + 1;
        };
        arg0.fleet = arg3;
        updated(arg0);
    }

    fun title(arg0: u8) : 0x1::string::String {
        let v0 = vector[b"Barracks", b"War Factory", b"Repair Depot", b"Research Lab", b"Refinery", b"Radar Tower", b"Artillery Installation", b"Shield Generator", b"Logistics Centre", b"Command Centre", b"Power Plant", b"Salvage Yard"];
        assert!(arg0 > 0 && arg0 <= 12, 30);
        0x1::string::utf8(*0x1::vector::borrow<vector<u8>>(&v0, (arg0 as u64) - 1))
    }

    fun unique<T0>(arg0: &vector<T0>) {
        let v0 = 0;
        while (v0 < 0x1::vector::length<T0>(arg0)) {
            let v1 = v0 + 1;
            while (v1 < 0x1::vector::length<T0>(arg0)) {
                assert!(0x1::vector::borrow<T0>(arg0, v0) != 0x1::vector::borrow<T0>(arg0, v1), 32);
                v1 = v1 + 1;
            };
            v0 = v0 + 1;
        };
    }

    fun updated(arg0: &Orders) {
        let v0 = OrdersChanged{
            orders_id  : 0x2::object::id<Orders>(arg0),
            charter_id : arg0.charter_id,
            owner      : arg0.owner,
        };
        0x2::event::emit<OrdersChanged>(v0);
    }

    public fun upgrade(arg0: &mut Building, arg1: 0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::industry::Payment) {
        assert!(arg0.level > 0 && arg0.level < 3, 31);
        0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::industry::consume(arg1, arg0.kind, 0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::industry::upgrade_percent(arg0.level));
        arg0.level = arg0.level + 1;
        changed(arg0);
    }

    fun verify(arg0: &Orders, arg1: &0x371253218a55dcf007386d29b3424b3a3e60ec2ae8ba0e8faa6438e44272777a::charter::Charter, arg2: &0x2::tx_context::TxContext) {
        assert!(arg0.charter_id == 0x2::object::id<0x371253218a55dcf007386d29b3424b3a3e60ec2ae8ba0e8faa6438e44272777a::charter::Charter>(arg1) && arg0.owner == 0x2::tx_context::sender(arg2), 34);
    }

    // decompiled from Move bytecode v7
}

