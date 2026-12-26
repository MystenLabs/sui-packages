module 0xdcd6acef2321647a939d645eb1ce01500982b1bbb040924949f26cfccb67f409::pairs {
    struct PAIRS has drop {
        dummy_field: bool,
    }

    struct AdminCap has store, key {
        id: 0x2::object::UID,
    }

    struct Collection has key {
        id: 0x2::object::UID,
        price: u64,
        max_per_tx: u64,
        sale_open: bool,
        minted: u64,
        opened: u64,
        secured: u64,
        traits: vector<u8>,
        traits_locked: bool,
        remaining: vector<u16>,
        pairs: 0x2::table::Table<u64, Pair>,
        checker: vector<u8>,
        base_url: 0x1::string::String,
        for_qsui: 0x2::balance::Balance<0x2::sui::SUI>,
        for_team: 0x2::balance::Balance<0x2::sui::SUI>,
        qsui_wallet: address,
        team_wallet: address,
    }

    struct Pair has store {
        a: 0x2::object::ID,
        b: 0x2::object::ID,
        opened: bool,
        art: u16,
        opened_by: address,
        safe_a: bool,
        safe_b: bool,
    }

    struct Particle has store, key {
        id: 0x2::object::UID,
        collection: 0x2::object::ID,
        pair: u64,
        half: u8,
        twin: 0x2::object::ID,
        state: u8,
        art: u16,
        name: 0x1::string::String,
        image_url: 0x1::string::String,
        attributes: 0x2::vec_map::VecMap<0x1::string::String, 0x1::string::String>,
    }

    struct Minted has copy, drop {
        pair: u64,
        a: 0x2::object::ID,
        b: 0x2::object::ID,
        minter: address,
        paid: u64,
    }

    struct Observed has copy, drop {
        pair: u64,
        art: u16,
        by: address,
        half: u8,
    }

    struct PassShown has copy, drop {
        pair: u64,
        half: u8,
        holder: address,
    }

    struct Secured has copy, drop {
        pair: u64,
    }

    struct PaidOut has copy, drop {
        qsui: u64,
        team: u64,
    }

    public fun add_traits(arg0: &AdminCap, arg1: &mut Collection, arg2: vector<u8>) {
        assert!(!arg1.traits_locked, 5);
        0x1::vector::append<u8>(&mut arg1.traits, arg2);
        assert!(0x1::vector::length<u8>(&arg1.traits) <= 1111 * 4, 7);
    }

    public fun art(arg0: &Particle) : u16 {
        arg0.art
    }

    public fun attributes(arg0: &Particle) : &0x2::vec_map::VecMap<0x1::string::String, 0x1::string::String> {
        &arg0.attributes
    }

    fun colour(arg0: u8) : vector<u8> {
        if (arg0 == 0) {
            b"Cyan"
        } else if (arg0 == 1) {
            b"Magenta"
        } else if (arg0 == 2) {
            b"Green"
        } else if (arg0 == 3) {
            b"Orange"
        } else if (arg0 == 4) {
            b"Violet"
        } else if (arg0 == 5) {
            b"Lime"
        } else if (arg0 == 6) {
            b"Ice"
        } else {
            b"Red"
        }
    }

    fun colour_name(arg0: u8, arg1: u8) : vector<u8> {
        let v0 = x"000204060001040705020307";
        let v1 = x"010305070302060001040605";
        let v2 = if (arg1 == 0) {
            *0x1::vector::borrow<u8>(&v0, (arg0 as u64))
        } else {
            *0x1::vector::borrow<u8>(&v1, (arg0 as u64))
        };
        colour(v2)
    }

    fun core_name(arg0: u8) : vector<u8> {
        if (arg0 == 0) {
            b"Sphere"
        } else if (arg0 == 1) {
            b"Diamond"
        } else if (arg0 == 2) {
            b"Cube"
        } else if (arg0 == 3) {
            b"Ring"
        } else {
            b"None"
        }
    }

    public fun create_display(arg0: &AdminCap, arg1: &mut 0x2::display_registry::DisplayRegistry, arg2: &mut 0x2::package::Publisher, arg3: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::display_registry::new_with_publisher<Particle>(arg1, arg2, arg3);
        let v2 = v1;
        let v3 = v0;
        0x2::display_registry::set<Particle>(&mut v3, &v2, 0x1::string::utf8(b"name"), 0x1::string::utf8(b"{name}"));
        0x2::display_registry::set<Particle>(&mut v3, &v2, 0x1::string::utf8(b"image_url"), 0x1::string::utf8(b"{image_url}"));
        0x2::display_registry::set<Particle>(&mut v3, &v2, 0x1::string::utf8(b"description"), 0x1::string::utf8(b"One half of an entangled pair. Open it and both halves are decided at once."));
        0x2::display_registry::set<Particle>(&mut v3, &v2, 0x1::string::utf8(b"project_url"), 0x1::string::utf8(b"https://www.qsui.space/pairs"));
        0x2::display_registry::share<Particle>(v3);
        0x2::transfer::public_transfer<0x2::display_registry::DisplayCap<Particle>>(v2, 0x2::tx_context::sender(arg3));
    }

    fun dress(arg0: &Collection, arg1: &mut Particle) {
        let v0 = 0x2::table::borrow<u64, Pair>(&arg0.pairs, arg1.pair);
        let v1 = if (arg1.half == 0) {
            b"A"
        } else {
            b"B"
        };
        let v2 = 0x1::string::utf8(b"Entangled Pair #");
        0x1::string::append(&mut v2, 0x1::u64::to_string(arg1.pair));
        0x1::string::append_utf8(&mut v2, b" ");
        0x1::string::append_utf8(&mut v2, v1);
        arg1.name = v2;
        let v3 = 0x2::vec_map::empty<0x1::string::String, 0x1::string::String>();
        0x2::vec_map::insert<0x1::string::String, 0x1::string::String>(&mut v3, 0x1::string::utf8(b"Pair"), 0x1::u64::to_string(arg1.pair));
        0x2::vec_map::insert<0x1::string::String, 0x1::string::String>(&mut v3, 0x1::string::utf8(b"Half"), 0x1::string::utf8(v1));
        let v4 = arg0.base_url;
        if (!v0.opened) {
            arg1.state = 0;
            arg1.art = 0;
            0x1::string::append_utf8(&mut v4, b"/sealed.png");
            0x2::vec_map::insert<0x1::string::String, 0x1::string::String>(&mut v3, 0x1::string::utf8(b"State"), 0x1::string::utf8(b"Sealed"));
        } else {
            let v5 = v0.safe_a && v0.safe_b;
            let v6 = if (v5) {
                2
            } else {
                1
            };
            arg1.state = v6;
            arg1.art = v0.art;
            0x1::string::append_utf8(&mut v4, b"/");
            0x1::string::append(&mut v4, 0x1::u64::to_string((v0.art as u64)));
            let v7 = if (arg1.half == 0) {
                b"a"
            } else {
                b"b"
            };
            0x1::string::append_utf8(&mut v4, v7);
            if (v5) {
                0x1::string::append_utf8(&mut v4, b"s");
            };
            0x1::string::append_utf8(&mut v4, b".png");
            let v8 = (v0.art as u64) * 4;
            let v9 = *0x1::vector::borrow<u8>(&arg0.traits, v8);
            let v10 = *0x1::vector::borrow<u8>(&arg0.traits, v8 + 3);
            let v11 = if (v5) {
                b"Quantum Safe"
            } else {
                b"Observed"
            };
            0x2::vec_map::insert<0x1::string::String, 0x1::string::String>(&mut v3, 0x1::string::utf8(b"State"), 0x1::string::utf8(v11));
            0x2::vec_map::insert<0x1::string::String, 0x1::string::String>(&mut v3, 0x1::string::utf8(b"Structure"), 0x1::string::utf8(structure_name(v9)));
            0x2::vec_map::insert<0x1::string::String, 0x1::string::String>(&mut v3, 0x1::string::utf8(b"Core"), 0x1::string::utf8(core_name(*0x1::vector::borrow<u8>(&arg0.traits, v8 + 1))));
            0x2::vec_map::insert<0x1::string::String, 0x1::string::String>(&mut v3, 0x1::string::utf8(b"Scene"), 0x1::string::utf8(scene_name(*0x1::vector::borrow<u8>(&arg0.traits, v8 + 2))));
            0x2::vec_map::insert<0x1::string::String, 0x1::string::String>(&mut v3, 0x1::string::utf8(b"Colour"), 0x1::string::utf8(colour_name(v10, arg1.half)));
            0x2::vec_map::insert<0x1::string::String, 0x1::string::String>(&mut v3, 0x1::string::utf8(b"Twin Colour"), 0x1::string::utf8(colour_name(v10, 1 - arg1.half)));
            0x2::vec_map::insert<0x1::string::String, 0x1::string::String>(&mut v3, 0x1::string::utf8(b"Form"), 0x1::string::utf8(form_name(v9, arg1.half)));
            let v12 = if (v9 >= 8) {
                b"Yes"
            } else {
                b"No"
            };
            0x2::vec_map::insert<0x1::string::String, 0x1::string::String>(&mut v3, 0x1::string::utf8(b"Rare"), 0x1::string::utf8(v12));
        };
        arg1.image_url = v4;
        arg1.attributes = v3;
    }

    fun form_name(arg0: u8, arg1: u8) : vector<u8> {
        if (arg0 == 8) {
            if (arg1 == 0) {
                b"Black Hole"
            } else {
                b"White Hole"
            }
        } else if (arg0 == 9) {
            if (arg1 == 0) {
                b"Alive"
            } else {
                b"Not Alive"
            }
        } else if (arg1 == 0) {
            b"Spin Up"
        } else {
            b"Spin Down"
        }
    }

    public fun half(arg0: &Particle) : u8 {
        arg0.half
    }

    public fun held(arg0: &Collection) : (u64, u64) {
        (0x2::balance::value<0x2::sui::SUI>(&arg0.for_qsui), 0x2::balance::value<0x2::sui::SUI>(&arg0.for_team))
    }

    public fun image_url(arg0: &Particle) : 0x1::string::String {
        arg0.image_url
    }

    fun init(arg0: PAIRS, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::package::claim<PAIRS>(arg0, arg1);
        let (v1, v2) = 0x2::transfer_policy::new<Particle>(&v0, arg1);
        let v3 = vector[];
        let v4 = 0;
        while ((v4 as u64) < 1111) {
            0x1::vector::push_back<u16>(&mut v3, v4);
            v4 = v4 + 1;
        };
        let v5 = 0x2::tx_context::sender(arg1);
        let v6 = Collection{
            id            : 0x2::object::new(arg1),
            price         : 10000000000,
            max_per_tx    : 10,
            sale_open     : false,
            minted        : 0,
            opened        : 0,
            secured       : 0,
            traits        : b"",
            traits_locked : false,
            remaining     : v3,
            pairs         : 0x2::table::new<u64, Pair>(arg1),
            checker       : b"",
            base_url      : 0x1::string::utf8(b""),
            for_qsui      : 0x2::balance::zero<0x2::sui::SUI>(),
            for_team      : 0x2::balance::zero<0x2::sui::SUI>(),
            qsui_wallet   : v5,
            team_wallet   : v5,
        };
        0x2::transfer::share_object<Collection>(v6);
        0x2::transfer::public_share_object<0x2::transfer_policy::TransferPolicy<Particle>>(v1);
        0x2::transfer::public_transfer<0x2::transfer_policy::TransferPolicyCap<Particle>>(v2, v5);
        0x2::transfer::public_transfer<0x2::package::Publisher>(v0, v5);
        let v7 = AdminCap{id: 0x2::object::new(arg1)};
        0x2::transfer::public_transfer<AdminCap>(v7, v5);
    }

    public fun lock_traits(arg0: &AdminCap, arg1: &mut Collection) {
        assert!(!arg1.traits_locked, 5);
        assert!(0x1::vector::length<u8>(&arg1.traits) == 1111 * 4, 7);
        let v0 = 0;
        while (v0 < 1111) {
            let v1 = if ((*0x1::vector::borrow<u8>(&arg1.traits, v0 * 4) as u64) < 10) {
                if ((*0x1::vector::borrow<u8>(&arg1.traits, v0 * 4 + 1) as u64) < 5) {
                    if ((*0x1::vector::borrow<u8>(&arg1.traits, v0 * 4 + 2) as u64) < 6) {
                        (*0x1::vector::borrow<u8>(&arg1.traits, v0 * 4 + 3) as u64) < 12
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            };
            assert!(v1, 7);
            v0 = v0 + 1;
        };
        arg1.traits_locked = true;
    }

    fun mark_safe(arg0: &mut Collection, arg1: &mut Particle, arg2: address) {
        let v0 = 0x2::table::borrow_mut<u64, Pair>(&mut arg0.pairs, arg1.pair);
        assert!(v0.opened, 8);
        let v1 = v0.safe_a && v0.safe_b;
        if (arg1.half == 0) {
            v0.safe_a = true;
        } else {
            v0.safe_b = true;
        };
        let v2 = PassShown{
            pair   : arg1.pair,
            half   : arg1.half,
            holder : arg2,
        };
        0x2::event::emit<PassShown>(v2);
        let v3 = if (!v1) {
            if (v0.safe_a) {
                v0.safe_b
            } else {
                false
            }
        } else {
            false
        };
        if (v3) {
            arg0.secured = arg0.secured + 1;
            let v4 = Secured{pair: arg1.pair};
            0x2::event::emit<Secured>(v4);
        };
        dress(arg0, arg1);
    }

    public fun mint(arg0: &mut Collection, arg1: 0x2::coin::Coin<0x2::sui::SUI>, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.sale_open, 1);
        assert!(arg0.traits_locked, 6);
        assert!(arg2 > 0 && arg2 <= arg0.max_per_tx, 2);
        assert!(arg0.minted + arg2 <= 1111, 3);
        assert!(0x2::coin::value<0x2::sui::SUI>(&arg1) == arg0.price * arg2, 4);
        let v0 = 0x2::coin::into_balance<0x2::sui::SUI>(arg1);
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.for_team, 0x2::balance::split<0x2::sui::SUI>(&mut v0, 0x2::balance::value<0x2::sui::SUI>(&v0) / 2));
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.for_qsui, v0);
        let v1 = 0x2::tx_context::sender(arg3);
        let v2 = 0x2::object::id<Collection>(arg0);
        let v3 = 0;
        while (v3 < arg2) {
            arg0.minted = arg0.minted + 1;
            let v4 = arg0.minted;
            let v5 = 0x2::object::new(arg3);
            let v6 = 0x2::object::new(arg3);
            let v7 = 0x2::object::uid_to_inner(&v5);
            let v8 = 0x2::object::uid_to_inner(&v6);
            let v9 = Pair{
                a         : v7,
                b         : v8,
                opened    : false,
                art       : 0,
                opened_by : @0x0,
                safe_a    : false,
                safe_b    : false,
            };
            0x2::table::add<u64, Pair>(&mut arg0.pairs, v4, v9);
            let v10 = Particle{
                id         : v5,
                collection : v2,
                pair       : v4,
                half       : 0,
                twin       : v8,
                state      : 0,
                art        : 0,
                name       : 0x1::string::utf8(b""),
                image_url  : 0x1::string::utf8(b""),
                attributes : 0x2::vec_map::empty<0x1::string::String, 0x1::string::String>(),
            };
            let v11 = Particle{
                id         : v6,
                collection : v2,
                pair       : v4,
                half       : 1,
                twin       : v7,
                state      : 0,
                art        : 0,
                name       : 0x1::string::utf8(b""),
                image_url  : 0x1::string::utf8(b""),
                attributes : 0x2::vec_map::empty<0x1::string::String, 0x1::string::String>(),
            };
            let v12 = &mut v10;
            dress(arg0, v12);
            let v13 = &mut v11;
            dress(arg0, v13);
            let v14 = Minted{
                pair   : v4,
                a      : v7,
                b      : v8,
                minter : v1,
                paid   : arg0.price,
            };
            0x2::event::emit<Minted>(v14);
            0x2::transfer::public_transfer<Particle>(v10, v1);
            0x2::transfer::public_transfer<Particle>(v11, v1);
            v3 = v3 + 1;
        };
    }

    public fun minted(arg0: &Collection) : u64 {
        arg0.minted
    }

    entry fun open(arg0: &mut Collection, arg1: &mut Particle, arg2: &0x2::random::Random, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(arg1.collection == 0x2::object::id<Collection>(arg0), 11);
        let v0 = 0x2::table::borrow_mut<u64, Pair>(&mut arg0.pairs, arg1.pair);
        if (!v0.opened) {
            let v1 = 0x2::random::new_generator(arg2, arg3);
            let v2 = 0x1::vector::swap_remove<u16>(&mut arg0.remaining, 0x2::random::generate_u64_in_range(&mut v1, 0, 0x1::vector::length<u16>(&arg0.remaining) - 1));
            v0.opened = true;
            v0.art = v2;
            v0.opened_by = 0x2::tx_context::sender(arg3);
            arg0.opened = arg0.opened + 1;
            let v3 = Observed{
                pair : arg1.pair,
                art  : v2,
                by   : 0x2::tx_context::sender(arg3),
                half : arg1.half,
            };
            0x2::event::emit<Observed>(v3);
        };
        dress(arg0, arg1);
    }

    public fun opened(arg0: &Collection) : u64 {
        arg0.opened
    }

    public fun pair_art(arg0: &Collection, arg1: u64) : u16 {
        0x2::table::borrow<u64, Pair>(&arg0.pairs, arg1).art
    }

    public fun pair_of(arg0: &Particle) : u64 {
        arg0.pair
    }

    public fun pair_opened(arg0: &Collection, arg1: u64) : bool {
        0x2::table::borrow<u64, Pair>(&arg0.pairs, arg1).opened
    }

    public fun pair_secured(arg0: &Collection, arg1: u64) : bool {
        0x2::table::borrow<u64, Pair>(&arg0.pairs, arg1).safe_a && 0x2::table::borrow<u64, Pair>(&arg0.pairs, arg1).safe_b
    }

    public fun pass_message(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: address) : vector<u8> {
        let v0 = b"ENTANGLED_PAIRS_SAFE_V1";
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<0x2::object::ID>(&arg0));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<0x2::object::ID>(&arg1));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<address>(&arg2));
        v0
    }

    public fun payout(arg0: &mut Collection, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::balance::value<0x2::sui::SUI>(&arg0.for_qsui);
        let v1 = 0x2::balance::value<0x2::sui::SUI>(&arg0.for_team);
        if (v0 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::withdraw_all<0x2::sui::SUI>(&mut arg0.for_qsui), arg1), arg0.qsui_wallet);
        };
        if (v1 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::withdraw_all<0x2::sui::SUI>(&mut arg0.for_team), arg1), arg0.team_wallet);
        };
        let v2 = PaidOut{
            qsui : v0,
            team : v1,
        };
        0x2::event::emit<PaidOut>(v2);
    }

    public fun price(arg0: &Collection) : u64 {
        arg0.price
    }

    fun scene_name(arg0: u8) : vector<u8> {
        if (arg0 == 0) {
            b"Grid"
        } else if (arg0 == 1) {
            b"Skyline"
        } else if (arg0 == 2) {
            b"Range"
        } else if (arg0 == 3) {
            b"Sea"
        } else if (arg0 == 4) {
            b"Deep Space"
        } else {
            b"Void"
        }
    }

    public fun secured(arg0: &Collection) : u64 {
        arg0.secured
    }

    public fun set_base_url(arg0: &AdminCap, arg1: &mut Collection, arg2: 0x1::string::String) {
        arg1.base_url = arg2;
    }

    public fun set_checker(arg0: &AdminCap, arg1: &mut Collection, arg2: vector<u8>) {
        assert!(0x1::vector::length<u8>(&arg2) == 32, 12);
        arg1.checker = arg2;
    }

    public fun set_max_per_tx(arg0: &AdminCap, arg1: &mut Collection, arg2: u64) {
        arg1.max_per_tx = arg2;
    }

    public fun set_price(arg0: &AdminCap, arg1: &mut Collection, arg2: u64) {
        arg1.price = arg2;
    }

    public fun set_sale(arg0: &AdminCap, arg1: &mut Collection, arg2: bool) {
        arg1.sale_open = arg2;
    }

    public fun set_wallets(arg0: &AdminCap, arg1: &mut Collection, arg2: address, arg3: address) {
        arg1.qsui_wallet = arg2;
        arg1.team_wallet = arg3;
    }

    public fun show_pass(arg0: &mut Collection, arg1: &mut Particle, arg2: vector<u8>, arg3: &0x2::tx_context::TxContext) {
        assert!(arg1.collection == 0x2::object::id<Collection>(arg0), 11);
        assert!(0x1::vector::length<u8>(&arg0.checker) == 32, 10);
        let v0 = pass_message(0x2::object::id<Collection>(arg0), 0x2::object::id<Particle>(arg1), 0x2::tx_context::sender(arg3));
        assert!(0x2::ed25519::ed25519_verify(&arg2, &arg0.checker, &v0), 9);
        mark_safe(arg0, arg1, 0x2::tx_context::sender(arg3));
    }

    public fun state(arg0: &Particle) : u8 {
        arg0.state
    }

    fun structure_name(arg0: u8) : vector<u8> {
        if (arg0 == 0) {
            b"Atom"
        } else if (arg0 == 1) {
            b"Cage"
        } else if (arg0 == 2) {
            b"Crowned Rings"
        } else if (arg0 == 3) {
            b"Tesseract"
        } else if (arg0 == 4) {
            b"Helix"
        } else if (arg0 == 5) {
            b"Pulsar"
        } else if (arg0 == 6) {
            b"Broken Orbit"
        } else if (arg0 == 7) {
            b"Twin Core"
        } else if (arg0 == 8) {
            b"The Hole"
        } else {
            b"The Box"
        }
    }

    public fun sync(arg0: &Collection, arg1: &mut Particle) {
        assert!(arg1.collection == 0x2::object::id<Collection>(arg0), 11);
        dress(arg0, arg1);
    }

    public fun twin(arg0: &Particle) : 0x2::object::ID {
        arg0.twin
    }

    // decompiled from Move bytecode v7
}

