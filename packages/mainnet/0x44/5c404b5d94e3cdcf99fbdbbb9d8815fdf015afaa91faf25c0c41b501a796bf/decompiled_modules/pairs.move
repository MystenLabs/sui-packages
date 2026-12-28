module 0x445c404b5d94e3cdcf99fbdbbb9d8815fdf015afaa91faf25c0c41b501a796bf::pairs {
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
        paired: u64,
        opened: u64,
        secured: u64,
        pool: vector<0x2::object::ID>,
        pool_minters: vector<address>,
        pool_target: u64,
        seats: 0x2::table::Table<0x2::object::ID, Seat>,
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

    struct Seat has copy, drop, store {
        pair: u64,
        half: u8,
    }

    struct Particle has store, key {
        id: 0x2::object::UID,
        collection: 0x2::object::ID,
        pair: u64,
        half: u8,
        partner: 0x1::option::Option<0x2::object::ID>,
        state: u8,
        art: u16,
        name: 0x1::string::String,
        image_url: 0x1::string::String,
        attributes: 0x2::vec_map::VecMap<0x1::string::String, 0x1::string::String>,
    }

    struct Minted has copy, drop {
        piece: 0x2::object::ID,
        minter: address,
        paid: u64,
    }

    struct Entangled has copy, drop {
        pair: u64,
        a: 0x2::object::ID,
        b: 0x2::object::ID,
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
        0x2::display_registry::set<Particle>(&mut v3, &v2, 0x1::string::utf8(b"description"), 0x1::string::utf8(b"One half of an entangled pair. Two pieces, two owners, one image."));
        0x2::display_registry::set<Particle>(&mut v3, &v2, 0x1::string::utf8(b"project_url"), 0x1::string::utf8(b"https://www.qsui.space/pairs"));
        0x2::display_registry::share<Particle>(v3);
        0x2::transfer::public_transfer<0x2::display_registry::DisplayCap<Particle>>(v2, 0x2::tx_context::sender(arg3));
    }

    fun dress(arg0: &Collection, arg1: &mut Particle) {
        let v0 = 0x2::object::id<Particle>(arg1);
        let v1 = 0x2::vec_map::empty<0x1::string::String, 0x1::string::String>();
        let v2 = arg0.base_url;
        if (!0x2::table::contains<0x2::object::ID, Seat>(&arg0.seats, v0)) {
            arg1.pair = 0;
            arg1.half = 0;
            arg1.partner = 0x1::option::none<0x2::object::ID>();
            arg1.state = 0;
            arg1.art = 0;
            arg1.name = 0x1::string::utf8(b"Entangled Particle (unpaired)");
            0x1::string::append_utf8(&mut v2, b"/unpaired.png");
            0x2::vec_map::insert<0x1::string::String, 0x1::string::String>(&mut v1, 0x1::string::utf8(b"State"), 0x1::string::utf8(b"Unpaired"));
            arg1.image_url = v2;
            arg1.attributes = v1;
            return
        };
        let v3 = *0x2::table::borrow<0x2::object::ID, Seat>(&arg0.seats, v0);
        let v4 = 0x2::table::borrow<u64, Pair>(&arg0.pairs, v3.pair);
        arg1.pair = v3.pair;
        arg1.half = v3.half;
        let v5 = if (v3.half == 0) {
            v4.b
        } else {
            v4.a
        };
        arg1.partner = 0x1::option::some<0x2::object::ID>(v5);
        let v6 = if (v3.half == 0) {
            b"A"
        } else {
            b"B"
        };
        let v7 = 0x1::string::utf8(b"Entangled Pair #");
        0x1::string::append(&mut v7, 0x1::u64::to_string(v3.pair));
        0x1::string::append_utf8(&mut v7, b" ");
        0x1::string::append_utf8(&mut v7, v6);
        arg1.name = v7;
        0x2::vec_map::insert<0x1::string::String, 0x1::string::String>(&mut v1, 0x1::string::utf8(b"Pair"), 0x1::u64::to_string(v3.pair));
        0x2::vec_map::insert<0x1::string::String, 0x1::string::String>(&mut v1, 0x1::string::utf8(b"Half"), 0x1::string::utf8(v6));
        if (!v4.opened) {
            arg1.state = 1;
            arg1.art = 0;
            0x1::string::append_utf8(&mut v2, b"/sealed.png");
            0x2::vec_map::insert<0x1::string::String, 0x1::string::String>(&mut v1, 0x1::string::utf8(b"State"), 0x1::string::utf8(b"Superposition"));
        } else {
            let v8 = v3.half == 0 && v4.safe_a || v4.safe_b;
            let v9 = v4.safe_a && v4.safe_b;
            let v10 = if (v9) {
                3
            } else {
                2
            };
            arg1.state = v10;
            arg1.art = v4.art;
            0x1::string::append_utf8(&mut v2, b"/");
            0x1::string::append(&mut v2, 0x1::u64::to_string((v4.art as u64)));
            if (v9) {
                0x1::string::append_utf8(&mut v2, b"s");
            } else {
                let v11 = if (v3.half == 0) {
                    b"a"
                } else {
                    b"b"
                };
                0x1::string::append_utf8(&mut v2, v11);
                if (v8) {
                    0x1::string::append_utf8(&mut v2, b"p");
                };
            };
            0x1::string::append_utf8(&mut v2, b".png");
            let v12 = (v4.art as u64) * 4;
            let v13 = *0x1::vector::borrow<u8>(&arg0.traits, v12);
            let v14 = *0x1::vector::borrow<u8>(&arg0.traits, v12 + 3);
            let v15 = if (v9) {
                b"Quantum Safe"
            } else {
                b"Observed"
            };
            0x2::vec_map::insert<0x1::string::String, 0x1::string::String>(&mut v1, 0x1::string::utf8(b"State"), 0x1::string::utf8(v15));
            let v16 = if (v8) {
                b"Yes"
            } else {
                b"No"
            };
            0x2::vec_map::insert<0x1::string::String, 0x1::string::String>(&mut v1, 0x1::string::utf8(b"Pass"), 0x1::string::utf8(v16));
            0x2::vec_map::insert<0x1::string::String, 0x1::string::String>(&mut v1, 0x1::string::utf8(b"Structure"), 0x1::string::utf8(structure_name(v13)));
            0x2::vec_map::insert<0x1::string::String, 0x1::string::String>(&mut v1, 0x1::string::utf8(b"Core"), 0x1::string::utf8(core_name(*0x1::vector::borrow<u8>(&arg0.traits, v12 + 1))));
            0x2::vec_map::insert<0x1::string::String, 0x1::string::String>(&mut v1, 0x1::string::utf8(b"Scene"), 0x1::string::utf8(scene_name(*0x1::vector::borrow<u8>(&arg0.traits, v12 + 2))));
            0x2::vec_map::insert<0x1::string::String, 0x1::string::String>(&mut v1, 0x1::string::utf8(b"Colour"), 0x1::string::utf8(colour_name(v14, v3.half)));
            0x2::vec_map::insert<0x1::string::String, 0x1::string::String>(&mut v1, 0x1::string::utf8(b"Partner Colour"), 0x1::string::utf8(colour_name(v14, 1 - v3.half)));
            0x2::vec_map::insert<0x1::string::String, 0x1::string::String>(&mut v1, 0x1::string::utf8(b"Form"), 0x1::string::utf8(form_name(v13, v3.half)));
            let v17 = if (v13 >= 8) {
                b"Yes"
            } else {
                b"No"
            };
            0x2::vec_map::insert<0x1::string::String, 0x1::string::String>(&mut v1, 0x1::string::utf8(b"Rare"), 0x1::string::utf8(v17));
        };
        arg1.image_url = v2;
        arg1.attributes = v1;
    }

    fun entangle(arg0: &mut Collection, arg1: 0x2::object::ID, arg2: 0x2::object::ID) {
        arg0.paired = arg0.paired + 1;
        let v0 = arg0.paired;
        let v1 = Pair{
            a         : arg1,
            b         : arg2,
            opened    : false,
            art       : 0,
            opened_by : @0x0,
            safe_a    : false,
            safe_b    : false,
        };
        0x2::table::add<u64, Pair>(&mut arg0.pairs, v0, v1);
        let v2 = Seat{
            pair : v0,
            half : 0,
        };
        0x2::table::add<0x2::object::ID, Seat>(&mut arg0.seats, arg1, v2);
        let v3 = Seat{
            pair : v0,
            half : 1,
        };
        0x2::table::add<0x2::object::ID, Seat>(&mut arg0.seats, arg2, v3);
        let v4 = Entangled{
            pair : v0,
            a    : arg1,
            b    : arg2,
        };
        0x2::event::emit<Entangled>(v4);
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
            price         : 5000000000,
            max_per_tx    : 10,
            sale_open     : false,
            minted        : 0,
            paired        : 0,
            opened        : 0,
            secured       : 0,
            pool          : 0x1::vector::empty<0x2::object::ID>(),
            pool_minters  : vector[],
            pool_target   : 20,
            seats         : 0x2::table::new<0x2::object::ID, Seat>(arg1),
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

    public fun is_paired(arg0: &Collection, arg1: 0x2::object::ID) : bool {
        0x2::table::contains<0x2::object::ID, Seat>(&arg0.seats, arg1)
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
        let v0 = 0x2::object::id<Particle>(arg1);
        assert!(0x2::table::contains<0x2::object::ID, Seat>(&arg0.seats, v0), 13);
        let v1 = *0x2::table::borrow<0x2::object::ID, Seat>(&arg0.seats, v0);
        let v2 = 0x2::table::borrow_mut<u64, Pair>(&mut arg0.pairs, v1.pair);
        assert!(v2.opened, 8);
        let v3 = v2.safe_a && v2.safe_b;
        if (v1.half == 0) {
            v2.safe_a = true;
        } else {
            v2.safe_b = true;
        };
        let v4 = PassShown{
            pair   : v1.pair,
            half   : v1.half,
            holder : arg2,
        };
        0x2::event::emit<PassShown>(v4);
        let v5 = if (!v3) {
            if (v2.safe_a) {
                v2.safe_b
            } else {
                false
            }
        } else {
            false
        };
        if (v5) {
            arg0.secured = arg0.secured + 1;
            let v6 = Secured{pair: v1.pair};
            0x2::event::emit<Secured>(v6);
        };
        dress(arg0, arg1);
    }

    entry fun mint(arg0: &mut Collection, arg1: 0x2::coin::Coin<0x2::sui::SUI>, arg2: u64, arg3: &0x2::random::Random, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.sale_open, 1);
        assert!(arg0.traits_locked, 6);
        assert!(arg2 > 0 && arg2 <= arg0.max_per_tx, 2);
        assert!(arg0.minted + arg2 <= 2222, 3);
        assert!(0x2::coin::value<0x2::sui::SUI>(&arg1) == arg0.price * arg2, 4);
        let v0 = 0x2::coin::into_balance<0x2::sui::SUI>(arg1);
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.for_team, 0x2::balance::split<0x2::sui::SUI>(&mut v0, 0x2::balance::value<0x2::sui::SUI>(&v0) / 2));
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.for_qsui, v0);
        let v1 = 0x2::tx_context::sender(arg4);
        let v2 = 0x2::object::id<Collection>(arg0);
        let v3 = 0x2::random::new_generator(arg3, arg4);
        let v4 = 0;
        while (v4 < arg2) {
            arg0.minted = arg0.minted + 1;
            let v5 = 0x2::object::new(arg4);
            let v6 = 0x2::object::uid_to_inner(&v5);
            let v7 = 0x1::vector::length<0x2::object::ID>(&arg0.pool);
            if (v7 > 0 && (v7 >= arg0.pool_target || v7 > 2222 - arg0.minted)) {
                let v8 = 0x2::random::generate_u64_in_range(&mut v3, 0, v7 - 1);
                let v9 = v8;
                let v10 = 0;
                while (v10 < v7) {
                    let v11 = (v8 + v10) % v7;
                    if (*0x1::vector::borrow<address>(&arg0.pool_minters, v11) != v1) {
                        v9 = v11;
                        break
                    };
                    v10 = v10 + 1;
                };
                let v12 = 0x1::vector::swap_remove<0x2::object::ID>(&mut arg0.pool, v9);
                0x1::vector::swap_remove<address>(&mut arg0.pool_minters, v9);
                entangle(arg0, v12, v6);
            } else {
                0x1::vector::push_back<0x2::object::ID>(&mut arg0.pool, v6);
                0x1::vector::push_back<address>(&mut arg0.pool_minters, v1);
            };
            let v13 = Particle{
                id         : v5,
                collection : v2,
                pair       : 0,
                half       : 0,
                partner    : 0x1::option::none<0x2::object::ID>(),
                state      : 0,
                art        : 0,
                name       : 0x1::string::utf8(b""),
                image_url  : 0x1::string::utf8(b""),
                attributes : 0x2::vec_map::empty<0x1::string::String, 0x1::string::String>(),
            };
            let v14 = &mut v13;
            dress(arg0, v14);
            let v15 = Minted{
                piece  : v6,
                minter : v1,
                paid   : arg0.price,
            };
            0x2::event::emit<Minted>(v15);
            0x2::transfer::public_transfer<Particle>(v13, v1);
            v4 = v4 + 1;
        };
    }

    public fun minted(arg0: &Collection) : u64 {
        arg0.minted
    }

    entry fun open(arg0: &mut Collection, arg1: &mut Particle, arg2: &0x2::random::Random, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(arg1.collection == 0x2::object::id<Collection>(arg0), 11);
        let v0 = 0x2::object::id<Particle>(arg1);
        assert!(0x2::table::contains<0x2::object::ID, Seat>(&arg0.seats, v0), 13);
        let v1 = *0x2::table::borrow<0x2::object::ID, Seat>(&arg0.seats, v0);
        let v2 = 0x2::table::borrow_mut<u64, Pair>(&mut arg0.pairs, v1.pair);
        if (!v2.opened) {
            let v3 = 0x2::random::new_generator(arg2, arg3);
            let v4 = 0x1::vector::swap_remove<u16>(&mut arg0.remaining, 0x2::random::generate_u64_in_range(&mut v3, 0, 0x1::vector::length<u16>(&arg0.remaining) - 1));
            v2.opened = true;
            v2.art = v4;
            v2.opened_by = 0x2::tx_context::sender(arg3);
            arg0.opened = arg0.opened + 1;
            let v5 = Observed{
                pair : v1.pair,
                art  : v4,
                by   : 0x2::tx_context::sender(arg3),
                half : v1.half,
            };
            0x2::event::emit<Observed>(v5);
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

    public fun paired(arg0: &Collection) : u64 {
        arg0.paired
    }

    public fun partner(arg0: &Particle) : 0x1::option::Option<0x2::object::ID> {
        arg0.partner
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

    public fun seat_of(arg0: &Collection, arg1: 0x2::object::ID) : (u64, u8) {
        let v0 = *0x2::table::borrow<0x2::object::ID, Seat>(&arg0.seats, arg1);
        (v0.pair, v0.half)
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

    public fun set_pool_target(arg0: &AdminCap, arg1: &mut Collection, arg2: u64) {
        assert!(arg2 >= 1 && arg2 <= 100, 15);
        arg1.pool_target = arg2;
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

    entry fun settle(arg0: &AdminCap, arg1: &mut Collection, arg2: &0x2::random::Random, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(!arg1.sale_open, 14);
        let v0 = 0x2::random::new_generator(arg2, arg3);
        while (0x1::vector::length<0x2::object::ID>(&arg1.pool) >= 2) {
            let v1 = 0x2::random::generate_u64_in_range(&mut v0, 0, 0x1::vector::length<0x2::object::ID>(&arg1.pool) - 1);
            let v2 = 0x1::vector::swap_remove<0x2::object::ID>(&mut arg1.pool, v1);
            0x1::vector::swap_remove<address>(&mut arg1.pool_minters, v1);
            let v3 = 0x2::random::generate_u64_in_range(&mut v0, 0, 0x1::vector::length<0x2::object::ID>(&arg1.pool) - 1);
            let v4 = 0x1::vector::swap_remove<0x2::object::ID>(&mut arg1.pool, v3);
            0x1::vector::swap_remove<address>(&mut arg1.pool_minters, v3);
            entangle(arg1, v2, v4);
        };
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
            b"Partner Core"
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

    public fun waiting(arg0: &Collection) : u64 {
        0x1::vector::length<0x2::object::ID>(&arg0.pool)
    }

    // decompiled from Move bytecode v7
}

