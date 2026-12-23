module 0x9a81d87fc613a5f6469776cfddcf1d66d55227abb60404e30ec07cbc27449430::cinder {
    struct CINDER has drop {
        dummy_field: bool,
    }

    struct AdminCap has store, key {
        id: 0x2::object::UID,
    }

    struct World has key {
        id: 0x2::object::UID,
        reserve: 0x2::balance::Balance<CINDER>,
        signer: vector<u8>,
        day: u64,
        issued_today: u64,
        issued: u64,
        drones: u64,
        accounts: 0x2::table::Table<address, Ledger>,
        halls: vector<Hall>,
    }

    struct Ledger has store {
        paid: u64,
        day: u64,
        paid_today: u64,
        week: u64,
        pledges: vector<u64>,
    }

    struct Hall has copy, drop, store {
        funded: u64,
        week: u64,
        foreman: address,
        leading_pledge: u64,
        focus: u8,
    }

    struct Drone has store, key {
        id: 0x2::object::UID,
        serial: u64,
        model: u8,
        tier: u8,
        name: 0x1::string::String,
        image_url: 0x1::string::String,
        built_by: address,
    }

    struct Receipt has drop {
        domain: vector<u8>,
        world: 0x2::object::ID,
        worker: address,
        earned: u64,
        expires_ms: u64,
    }

    struct ShiftPaid has copy, drop {
        worker: address,
        amount: u64,
        cumulative: u64,
    }

    struct Refit has copy, drop {
        drone: 0x2::object::ID,
        tier: u8,
        model: u8,
        owner: address,
    }

    struct Pledged has copy, drop {
        bunker: u8,
        worker: address,
        amount: u64,
        foreman: address,
    }

    struct Priority has copy, drop {
        bunker: u8,
        foreman: address,
        focus: u8,
    }

    struct SignerChanged has copy, drop {
        signer: vector<u8>,
    }

    public fun claim(arg0: &mut World, arg1: u64, arg2: u64, arg3: vector<u8>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::clock::timestamp_ms(arg4);
        assert!(0x1::vector::length<u8>(&arg0.signer) == 32, 0);
        assert!(v0 < arg2 && arg2 - v0 <= 900000, 1);
        let v1 = Receipt{
            domain     : b"cinderline:shift:v1",
            world      : 0x2::object::id<World>(arg0),
            worker     : 0x2::tx_context::sender(arg5),
            earned     : arg1,
            expires_ms : arg2,
        };
        let v2 = 0x1::bcs::to_bytes<Receipt>(&v1);
        assert!(0x2::ed25519::ed25519_verify(&arg3, &arg0.signer, &v2), 2);
        let v3 = 0x2::tx_context::sender(arg5);
        settle(arg0, v3, arg1, v0 / 86400000, arg5);
    }

    public fun fabricate(arg0: &mut World, arg1: u8, arg2: 0x2::coin::Coin<CINDER>, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(arg1 < 4, 6);
        assert!(0x2::coin::value<CINDER>(&arg2) == 500, 8);
        0x2::coin::put<CINDER>(&mut arg0.reserve, arg2);
        arg0.drones = arg0.drones + 1;
        let v0 = if (arg1 == 0) {
            b"Volta"
        } else if (arg1 == 1) {
            b"Brine"
        } else if (arg1 == 2) {
            b"Sprig"
        } else {
            b"Rivet"
        };
        let v1 = Drone{
            id        : 0x2::object::new(arg3),
            serial    : arg0.drones,
            model     : arg1,
            tier      : 1,
            name      : 0x1::string::utf8(v0),
            image_url : image(arg1, 1),
            built_by  : 0x2::tx_context::sender(arg3),
        };
        let v2 = Refit{
            drone : 0x2::object::id<Drone>(&v1),
            tier  : 1,
            model : arg1,
            owner : 0x2::tx_context::sender(arg3),
        };
        0x2::event::emit<Refit>(v2);
        0x2::transfer::public_transfer<Drone>(v1, 0x2::tx_context::sender(arg3));
    }

    fun image(arg0: u8, arg1: u8) : 0x1::string::String {
        let v0 = 0x1::string::utf8(b"https://bunker.boombots.fun/art/drone-");
        0x1::string::append(&mut v0, 0x1::u64::to_string((arg0 as u64)));
        0x1::string::append_utf8(&mut v0, b"-");
        0x1::string::append(&mut v0, 0x1::u64::to_string((arg1 as u64)));
        0x1::string::append_utf8(&mut v0, b".png");
        v0
    }

    public fun image_url(arg0: &Drone) : 0x1::string::String {
        arg0.image_url
    }

    fun init(arg0: CINDER, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin_registry::new_currency_with_otw<CINDER>(arg0, 2, 0x1::string::utf8(b"CINDER"), 0x1::string::utf8(b"Cinderline"), 0x1::string::utf8(b"Work scrip of the Cinderline bunkers. Earn from shifts, build drones and support your crew."), 0x1::string::utf8(b"https://bunker.boombots.fun/art/cinder.png"), arg1);
        let v2 = v1;
        let v3 = v0;
        0x2::coin_registry::make_supply_fixed_init<CINDER>(&mut v3, v2);
        0x2::transfer::public_transfer<0x2::coin_registry::MetadataCap<CINDER>>(0x2::coin_registry::finalize<CINDER>(v3, arg1), 0x2::tx_context::sender(arg1));
        let v4 = AdminCap{id: 0x2::object::new(arg1)};
        0x2::transfer::public_transfer<AdminCap>(v4, 0x2::tx_context::sender(arg1));
        0x2::transfer::share_object<World>(new_world(0x2::coin::mint_balance<CINDER>(&mut v2, 2100000000), arg1));
    }

    fun ledger(arg0: &mut World, arg1: address) : &mut Ledger {
        if (!0x2::table::contains<address, Ledger>(&arg0.accounts, arg1)) {
            let v0 = Ledger{
                paid       : 0,
                day        : 0,
                paid_today : 0,
                week       : 0,
                pledges    : vector[0, 0, 0],
            };
            0x2::table::add<address, Ledger>(&mut arg0.accounts, arg1, v0);
        };
        0x2::table::borrow_mut<address, Ledger>(&mut arg0.accounts, arg1)
    }

    public fun model(arg0: &Drone) : u8 {
        arg0.model
    }

    fun new_world(arg0: 0x2::balance::Balance<CINDER>, arg1: &mut 0x2::tx_context::TxContext) : World {
        let v0 = Hall{
            funded         : 0,
            week           : 0,
            foreman        : @0x0,
            leading_pledge : 0,
            focus          : 0,
        };
        let v1 = 0x1::vector::empty<Hall>();
        let v2 = &mut v1;
        0x1::vector::push_back<Hall>(v2, v0);
        0x1::vector::push_back<Hall>(v2, v0);
        0x1::vector::push_back<Hall>(v2, v0);
        World{
            id           : 0x2::object::new(arg1),
            reserve      : arg0,
            signer       : b"",
            day          : 0,
            issued_today : 0,
            issued       : 0,
            drones       : 0,
            accounts     : 0x2::table::new<address, Ledger>(arg1),
            halls        : v1,
        }
    }

    public fun paid(arg0: &World, arg1: address) : u64 {
        if (0x2::table::contains<address, Ledger>(&arg0.accounts, arg1)) {
            0x2::table::borrow<address, Ledger>(&arg0.accounts, arg1).paid
        } else {
            0
        }
    }

    public fun pledge(arg0: &mut World, arg1: u8, arg2: u8, arg3: 0x2::coin::Coin<CINDER>, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        assert!(arg1 < 3, 5);
        assert!(arg2 < 4, 6);
        let v0 = 0x2::coin::value<CINDER>(&arg3);
        assert!(v0 >= 100, 10);
        let v1 = 0x2::tx_context::sender(arg5);
        let v2 = week(arg4);
        let v3 = (arg1 as u64);
        let v4 = ledger(arg0, v1);
        if (v4.week != v2) {
            v4.week = v2;
            v4.pledges = vector[0, 0, 0];
        };
        let v5 = *0x1::vector::borrow<u64>(&v4.pledges, v3) + v0;
        *0x1::vector::borrow_mut<u64>(&mut v4.pledges, v3) = v5;
        let v6 = 0x1::vector::borrow_mut<Hall>(&mut arg0.halls, v3);
        v6.funded = v6.funded + v0;
        if (v6.week != v2 || v5 > v6.leading_pledge) {
            v6.week = v2;
            v6.foreman = v1;
            v6.leading_pledge = v5;
            v6.focus = arg2;
        };
        let v7 = Pledged{
            bunker  : arg1,
            worker  : v1,
            amount  : v0,
            foreman : v6.foreman,
        };
        0x2::event::emit<Pledged>(v7);
        0x2::coin::put<CINDER>(&mut arg0.reserve, arg3);
    }

    entry fun register_display(arg0: &AdminCap, arg1: &mut 0x2::display_registry::DisplayRegistry, arg2: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::display_registry::new<Drone>(arg1, 0x1::internal::permit<Drone>(), arg2);
        let v2 = v1;
        let v3 = v0;
        0x2::display_registry::set<Drone>(&mut v3, &v2, 0x1::string::utf8(b"name"), 0x1::string::utf8(b"{name} #{serial} / Mk {tier}"));
        0x2::display_registry::set<Drone>(&mut v3, &v2, 0x1::string::utf8(b"image_url"), 0x1::string::utf8(b"{image_url}"));
        0x2::display_registry::set<Drone>(&mut v3, &v2, 0x1::string::utf8(b"description"), 0x1::string::utf8(b"Cinderline companion drone. Built by {built_by}. Upgrade it at the bunker workshop."));
        0x2::display_registry::set<Drone>(&mut v3, &v2, 0x1::string::utf8(b"project_url"), 0x1::string::utf8(b"https://bunker.boombots.fun/"));
        0x2::display_registry::set<Drone>(&mut v3, &v2, 0x1::string::utf8(b"creator"), 0x1::string::utf8(b"Cinderline"));
        0x2::display_registry::share<Drone>(v3);
        0x2::transfer::public_transfer<0x2::display_registry::DisplayCap<Drone>>(v2, 0x2::tx_context::sender(arg2));
    }

    public fun reserve(arg0: &World) : u64 {
        0x2::balance::value<CINDER>(&arg0.reserve)
    }

    public fun serial(arg0: &Drone) : u64 {
        arg0.serial
    }

    public fun set_focus(arg0: &mut World, arg1: u8, arg2: u8, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        assert!(arg1 < 3, 5);
        assert!(arg2 < 4, 6);
        let v0 = 0x1::vector::borrow_mut<Hall>(&mut arg0.halls, (arg1 as u64));
        let v1 = if (v0.week == week(arg3)) {
            if (v0.foreman == 0x2::tx_context::sender(arg4)) {
                v0.leading_pledge > 0
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 7);
        v0.focus = arg2;
        let v2 = Priority{
            bunker  : arg1,
            foreman : 0x2::tx_context::sender(arg4),
            focus   : arg2,
        };
        0x2::event::emit<Priority>(v2);
    }

    public fun set_signer(arg0: &AdminCap, arg1: &mut World, arg2: vector<u8>) {
        assert!(0x1::vector::length<u8>(&arg2) == 32 || 0x1::vector::is_empty<u8>(&arg2), 0);
        arg1.signer = arg2;
        let v0 = SignerChanged{signer: arg2};
        0x2::event::emit<SignerChanged>(v0);
    }

    fun settle(arg0: &mut World, arg1: address, arg2: u64, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) {
        if (arg0.day != arg3) {
            arg0.day = arg3;
            arg0.issued_today = 0;
        };
        let v0 = 0x1::u64::min(1000000 - arg0.issued_today, 0x2::balance::value<CINDER>(&arg0.reserve));
        let v1 = ledger(arg0, arg1);
        assert!(arg2 > v1.paid, 3);
        if (v1.day != arg3) {
            v1.day = arg3;
            v1.paid_today = 0;
        };
        let v2 = 0x1::u64::min(0x1::u64::min(arg2 - v1.paid, 5000 - v1.paid_today), v0);
        assert!(v2 > 0, 4);
        v1.paid = v1.paid + v2;
        v1.paid_today = v1.paid_today + v2;
        let v3 = ShiftPaid{
            worker     : arg1,
            amount     : v2,
            cumulative : v1.paid,
        };
        0x2::event::emit<ShiftPaid>(v3);
        arg0.issued_today = arg0.issued_today + v2;
        arg0.issued = arg0.issued + v2;
        0x2::transfer::public_transfer<0x2::coin::Coin<CINDER>>(0x2::coin::take<CINDER>(&mut arg0.reserve, v2, arg4), arg1);
    }

    public fun tier(arg0: &Drone) : u8 {
        arg0.tier
    }

    public fun upgrade(arg0: &mut World, arg1: &mut Drone, arg2: 0x2::coin::Coin<CINDER>, arg3: &0x2::tx_context::TxContext) {
        assert!(arg1.tier < 3, 9);
        let v0 = if (arg1.tier == 1) {
            1500
        } else {
            4500
        };
        assert!(0x2::coin::value<CINDER>(&arg2) == v0, 8);
        0x2::coin::put<CINDER>(&mut arg0.reserve, arg2);
        arg1.tier = arg1.tier + 1;
        arg1.image_url = image(arg1.model, arg1.tier);
        let v1 = Refit{
            drone : 0x2::object::id<Drone>(arg1),
            tier  : arg1.tier,
            model : arg1.model,
            owner : 0x2::tx_context::sender(arg3),
        };
        0x2::event::emit<Refit>(v1);
    }

    fun week(arg0: &0x2::clock::Clock) : u64 {
        (0x2::clock::timestamp_ms(arg0) / 86400000 + 3) / 7
    }

    // decompiled from Move bytecode v7
}

