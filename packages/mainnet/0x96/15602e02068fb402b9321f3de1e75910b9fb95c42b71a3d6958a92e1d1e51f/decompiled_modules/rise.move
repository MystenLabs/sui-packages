module 0x9615602e02068fb402b9321f3de1e75910b9fb95c42b71a3d6958a92e1d1e51f::rise {
    struct RISE has drop {
        dummy_field: bool,
    }

    struct FlightControl has store, key {
        id: 0x2::object::UID,
    }

    struct Universe has key {
        id: 0x2::object::UID,
        reserve: 0x2::balance::Balance<RISE>,
        attestor: vector<u8>,
        day: u64,
        distributed_today: u64,
        ships: u64,
        beacons: u64,
        pilots: u64,
    }

    struct FlightLog has store {
        xp: u64,
        surveys: u64,
        kills: u64,
        contracts: u64,
        paid: u64,
        day: u64,
        paid_today: u64,
    }

    struct Starship has store, key {
        id: 0x2::object::UID,
        serial: u64,
        hull: u8,
        name: 0x1::string::String,
        mark: u64,
        paint: u8,
        builder: address,
        shipyard_xp: u64,
        surveyed: u64,
        victories: u64,
    }

    struct Beacon has store, key {
        id: 0x2::object::UID,
        location: u64,
        founder: address,
        lit_at: u64,
        tier: u64,
    }

    struct Report has drop {
        domain: vector<u8>,
        universe: 0x2::object::ID,
        pilot: address,
        xp: u64,
        surveys: u64,
        kills: u64,
        contracts: u64,
        expires: u64,
    }

    struct Survey has drop {
        domain: vector<u8>,
        universe: 0x2::object::ID,
        pilot: address,
        location: u64,
        expires: u64,
    }

    struct Logged has copy, drop {
        pilot: address,
        xp: u64,
        surveys: u64,
        kills: u64,
        contracts: u64,
        reward: u64,
    }

    struct Refit has copy, drop {
        ship: 0x2::object::ID,
        mark: u64,
        pilot: address,
    }

    struct Light has copy, drop {
        location: u64,
        tier: u64,
        pilot: address,
    }

    struct AttestorChanged has copy, drop {
        attestor: vector<u8>,
    }

    public fun amplify(arg0: &mut Universe, arg1: u64, arg2: 0x2::coin::Coin<RISE>, arg3: &0x2::tx_context::TxContext) {
        let v0 = 0x2::dynamic_object_field::borrow_mut<u64, Beacon>(&mut arg0.id, arg1);
        assert!(v0.tier < 5, 10);
        v0.tier = v0.tier + 1;
        let v1 = Light{
            location : arg1,
            tier     : v0.tier,
            pilot    : 0x2::tx_context::sender(arg3),
        };
        0x2::event::emit<Light>(v1);
        pay(arg0, arg2, v0.tier * 5 * 1000000);
    }

    public fun build(arg0: &mut Universe, arg1: u8, arg2: 0x2::coin::Coin<RISE>, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(arg1 < 3, 7);
        pay(arg0, arg2, 5 * 1000000);
        let v0 = if (arg1 == 0) {
            b"Kestrel"
        } else if (arg1 == 1) {
            b"Bulwark"
        } else {
            b"Valkyrie"
        };
        arg0.ships = arg0.ships + 1;
        let v1 = Starship{
            id          : 0x2::object::new(arg3),
            serial      : arg0.ships,
            hull        : arg1,
            name        : 0x1::string::utf8(v0),
            mark        : 1,
            paint       : 0,
            builder     : 0x2::tx_context::sender(arg3),
            shipyard_xp : 0,
            surveyed    : 0,
            victories   : 0,
        };
        let v2 = Refit{
            ship  : 0x2::object::id<Starship>(&v1),
            mark  : 1,
            pilot : 0x2::tx_context::sender(arg3),
        };
        0x2::event::emit<Refit>(v2);
        0x2::transfer::public_transfer<Starship>(v1, 0x2::tx_context::sender(arg3));
    }

    public fun create_display(arg0: &FlightControl, arg1: &mut 0x2::display_registry::DisplayRegistry, arg2: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::display_registry::new<Starship>(arg1, 0x1::internal::permit<Starship>(), arg2);
        let v2 = v1;
        let v3 = v0;
        0x2::display_registry::set<Starship>(&mut v3, &v2, 0x1::string::utf8(b"name"), 0x1::string::utf8(b"{name} #{serial} / Mk {mark}"));
        0x2::display_registry::set<Starship>(&mut v3, &v2, 0x1::string::utf8(b"description"), 0x1::string::utf8(b"Humanity Rise starship. Flight record at refit: {shipyard_xp} XP, {surveyed} surveys, {victories} victories."));
        0x2::display_registry::set<Starship>(&mut v3, &v2, 0x1::string::utf8(b"image_url"), 0x1::string::utf8(b"https://rise.boombots.fun/ships/{hull}-{paint}.png"));
        0x2::display_registry::set<Starship>(&mut v3, &v2, 0x1::string::utf8(b"project_url"), 0x1::string::utf8(b"https://rise.boombots.fun"));
        0x2::display_registry::set<Starship>(&mut v3, &v2, 0x1::string::utf8(b"creator"), 0x1::string::utf8(b"Humanity Rise"));
        0x2::display_registry::share<Starship>(v3);
        0x2::transfer::public_transfer<0x2::display_registry::DisplayCap<Starship>>(v2, 0x2::tx_context::sender(arg2));
    }

    public fun hull(arg0: &Starship) : u8 {
        arg0.hull
    }

    public fun ignite(arg0: &mut Universe, arg1: u64, arg2: u64, arg3: vector<u8>, arg4: 0x2::coin::Coin<RISE>, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::clock::timestamp_ms(arg5);
        let v1 = Survey{
            domain   : b"humanity-rise/mainnet/beacon/v1",
            universe : 0x2::object::id<Universe>(arg0),
            pilot    : 0x2::tx_context::sender(arg6),
            location : arg1,
            expires  : arg2,
        };
        verify(arg0, v0, arg2, 0x1::bcs::to_bytes<Survey>(&v1), arg3);
        assert!(!0x2::dynamic_object_field::exists<u64>(&arg0.id, arg1), 9);
        pay(arg0, arg4, 10 * 1000000);
        let v2 = Beacon{
            id       : 0x2::object::new(arg6),
            location : arg1,
            founder  : 0x2::tx_context::sender(arg6),
            lit_at   : v0,
            tier     : 1,
        };
        0x2::dynamic_object_field::add<u64, Beacon>(&mut arg0.id, arg1, v2);
        arg0.beacons = arg0.beacons + 1;
        let v3 = Light{
            location : arg1,
            tier     : 1,
            pilot    : 0x2::tx_context::sender(arg6),
        };
        0x2::event::emit<Light>(v3);
    }

    fun init(arg0: RISE, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin_registry::new_currency_with_otw<RISE>(arg0, 6, 0x1::string::utf8(b"RISE"), 0x1::string::utf8(b"Humanity Rise"), 0x1::string::utf8(b"Earned through flight contracts. Builds starships and powers the beacon network in Humanity Rise."), 0x1::string::utf8(b"https://rise.boombots.fun/rise.png"), arg1);
        let v2 = v1;
        let v3 = v0;
        0x2::coin_registry::make_supply_fixed_init<RISE>(&mut v3, v2);
        0x2::transfer::public_transfer<0x2::coin_registry::MetadataCap<RISE>>(0x2::coin_registry::finalize<RISE>(v3, arg1), 0x2::tx_context::sender(arg1));
        setup(0x2::coin::mint_balance<RISE>(&mut v2, 100000000000000), arg1);
    }

    public fun mark(arg0: &Starship) : u64 {
        arg0.mark
    }

    public fun paid(arg0: &Universe, arg1: address) : u64 {
        0x2::dynamic_field::borrow<address, FlightLog>(&arg0.id, arg1).paid
    }

    fun pay(arg0: &mut Universe, arg1: 0x2::coin::Coin<RISE>, arg2: u64) {
        assert!(0x2::coin::value<RISE>(&arg1) == arg2, 6);
        0x2::coin::put<RISE>(&mut arg0.reserve, arg1);
    }

    public fun record(arg0: &mut Universe, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: vector<u8>, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        let v0 = Report{
            domain    : b"humanity-rise/mainnet/flight/v1",
            universe  : 0x2::object::id<Universe>(arg0),
            pilot     : 0x2::tx_context::sender(arg8),
            xp        : arg1,
            surveys   : arg2,
            kills     : arg3,
            contracts : arg4,
            expires   : arg5,
        };
        let v1 = 0x2::clock::timestamp_ms(arg7);
        verify(arg0, v1, arg5, 0x1::bcs::to_bytes<Report>(&v0), arg6);
        settle(arg0, v1 / 86400000, arg1, arg2, arg3, arg4, arg8);
    }

    public fun refit(arg0: &mut Universe, arg1: &mut Starship, arg2: 0x2::coin::Coin<RISE>, arg3: &0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg3);
        pay(arg0, arg2, 5 * 1000000 * arg1.mark);
        assert!(0x2::dynamic_field::exists<address>(&arg0.id, v0), 8);
        let v1 = 0x2::dynamic_field::borrow<address, FlightLog>(&arg0.id, v0);
        assert!(v1.xp >= arg1.mark * arg1.mark * 150, 8);
        arg1.mark = arg1.mark + 1;
        let v2 = if (arg1.mark >= 5) {
            2
        } else if (arg1.mark >= 2) {
            1
        } else {
            0
        };
        arg1.paint = v2;
        arg1.shipyard_xp = v1.xp;
        arg1.surveyed = v1.surveys;
        arg1.victories = v1.kills;
        let v3 = Refit{
            ship  : 0x2::object::id<Starship>(arg1),
            mark  : arg1.mark,
            pilot : v0,
        };
        0x2::event::emit<Refit>(v3);
    }

    public fun reserve(arg0: &Universe) : u64 {
        0x2::balance::value<RISE>(&arg0.reserve)
    }

    public fun set_attestor(arg0: &FlightControl, arg1: &mut Universe, arg2: vector<u8>) {
        assert!(0x1::vector::is_empty<u8>(&arg2) || 0x1::vector::length<u8>(&arg2) == 32, 1);
        arg1.attestor = arg2;
        let v0 = AttestorChanged{attestor: arg2};
        0x2::event::emit<AttestorChanged>(v0);
    }

    fun settle(arg0: &mut Universe, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg6);
        if (!0x2::dynamic_field::exists<address>(&arg0.id, v0)) {
            let v1 = FlightLog{
                xp         : 0,
                surveys    : 0,
                kills      : 0,
                contracts  : 0,
                paid       : 0,
                day        : arg1,
                paid_today : 0,
            };
            0x2::dynamic_field::add<address, FlightLog>(&mut arg0.id, v0, v1);
            arg0.pilots = arg0.pilots + 1;
        };
        let v2 = 0x2::dynamic_field::borrow_mut<address, FlightLog>(&mut arg0.id, v0);
        let v3 = if (arg2 >= v2.xp) {
            if (arg3 >= v2.surveys) {
                if (arg4 >= v2.kills) {
                    arg5 >= v2.contracts
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v3, 4);
        assert!(arg5 <= 100000000000 && arg2 <= 1000000000000000, 10);
        if (arg0.day != arg1) {
            arg0.day = arg1;
            arg0.distributed_today = 0;
        };
        if (v2.day != arg1) {
            v2.day = arg1;
            v2.paid_today = 0;
        };
        let v4 = 0x1::u64::min(0x1::u64::min(0x1::u64::min(arg5 * 5000000 - v2.paid, 100000000 - v2.paid_today), 20000000000 - arg0.distributed_today), 0x2::balance::value<RISE>(&arg0.reserve));
        let v5 = if (v4 > 0) {
            true
        } else if (arg2 > v2.xp) {
            true
        } else if (arg3 > v2.surveys) {
            true
        } else if (arg4 > v2.kills) {
            true
        } else {
            arg5 > v2.contracts
        };
        assert!(v5, 5);
        v2.xp = arg2;
        v2.surveys = arg3;
        v2.kills = arg4;
        v2.contracts = arg5;
        v2.paid = v2.paid + v4;
        v2.paid_today = v2.paid_today + v4;
        arg0.distributed_today = arg0.distributed_today + v4;
        if (v4 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<RISE>>(0x2::coin::take<RISE>(&mut arg0.reserve, v4, arg6), v0);
        };
        let v6 = Logged{
            pilot     : v0,
            xp        : arg2,
            surveys   : arg3,
            kills     : arg4,
            contracts : arg5,
            reward    : v4,
        };
        0x2::event::emit<Logged>(v6);
    }

    fun setup(arg0: 0x2::balance::Balance<RISE>, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = FlightControl{id: 0x2::object::new(arg1)};
        0x2::transfer::public_transfer<FlightControl>(v0, 0x2::tx_context::sender(arg1));
        let v1 = Universe{
            id                : 0x2::object::new(arg1),
            reserve           : arg0,
            attestor          : b"",
            day               : 0,
            distributed_today : 0,
            ships             : 0,
            beacons           : 0,
            pilots            : 0,
        };
        0x2::transfer::share_object<Universe>(v1);
    }

    fun verify(arg0: &Universe, arg1: u64, arg2: u64, arg3: vector<u8>, arg4: vector<u8>) {
        assert!(0x1::vector::length<u8>(&arg0.attestor) == 32, 1);
        assert!(arg1 <= arg2 && arg2 - arg1 <= 900000, 2);
        assert!(0x2::ed25519::ed25519_verify(&arg4, &arg0.attestor, &arg3), 3);
    }

    // decompiled from Move bytecode v7
}

