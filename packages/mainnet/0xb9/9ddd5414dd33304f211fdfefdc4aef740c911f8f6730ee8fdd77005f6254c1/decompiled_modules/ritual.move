module 0xb99ddd5414dd33304f211fdfefdc4aef740c911f8f6730ee8fdd77005f6254c1::ritual {
    struct RITUAL has drop {
        dummy_field: bool,
    }

    struct AdminCap has store, key {
        id: 0x2::object::UID,
        book: 0x2::object::ID,
    }

    struct Book has key {
        id: 0x2::object::UID,
        active: bool,
        accounts: 0x2::table::Table<address, Record>,
    }

    struct Record has copy, drop, store {
        external: u64,
        local: u64,
        issued: u8,
        checkpoint: u64,
    }

    struct Milestone has key {
        id: 0x2::object::UID,
        holder: address,
        tier: u8,
        threshold: u64,
        name: 0x1::string::String,
        image_url: 0x1::string::String,
    }

    struct Burned has copy, drop {
        holder: address,
        amount: u64,
        total: u64,
    }

    struct Imported has copy, drop {
        holder: address,
        external: u64,
        checkpoint: u64,
    }

    struct Issued has copy, drop {
        holder: address,
        tier: u8,
        nft: 0x2::object::ID,
    }

    public fun claim(arg0: &mut Book, arg1: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.active, 8);
        let v0 = account(arg0, 0x2::tx_context::sender(arg1));
        assert!(tier(v0.external + v0.local) > v0.issued, 4);
        mint_due(v0, arg1);
    }

    fun account(arg0: &mut Book, arg1: address) : &mut Record {
        if (!0x2::table::contains<address, Record>(&arg0.accounts, arg1)) {
            let v0 = Record{
                external   : 0,
                local      : 0,
                issued     : 0,
                checkpoint : 0,
            };
            0x2::table::add<address, Record>(&mut arg0.accounts, arg1, v0);
        };
        0x2::table::borrow_mut<address, Record>(&mut arg0.accounts, arg1)
    }

    public fun activate(arg0: &mut 0x2::display_registry::DisplayRegistry, arg1: &mut 0x2::package::Publisher, arg2: &AdminCap, arg3: &mut Book, arg4: vector<address>, arg5: vector<u64>, arg6: u64, arg7: &mut 0x2::tx_context::TxContext) {
        assert!(!arg3.active && 0x2::tx_context::sender(arg7) == @0x81222870056579cd4f0d6e87feb87246db7035ba57ca56400b9080015c26ece, 7);
        import_batch(arg2, arg3, arg4, arg5, arg6);
        arg3.active = true;
        let (v0, v1) = 0x2::display_registry::new_with_publisher<Milestone>(arg0, arg1, arg7);
        let v2 = v1;
        let v3 = v0;
        0x2::display_registry::set<Milestone>(&mut v3, &v2, 0x1::string::utf8(b"name"), 0x1::string::utf8(b"Ritual Burns | {name}"));
        0x2::display_registry::set<Milestone>(&mut v3, &v2, 0x1::string::utf8(b"description"), 0x1::string::utf8(b"MANIFEST Ritual Burns. This milestone stays with the wallet that earned it."));
        0x2::display_registry::set<Milestone>(&mut v3, &v2, 0x1::string::utf8(b"image_url"), 0x1::string::utf8(b"{image_url}"));
        0x2::display_registry::set<Milestone>(&mut v3, &v2, 0x1::string::utf8(b"project_url"), 0x1::string::utf8(b"https://manifestlinks.xyz/ritual-burns/"));
        0x2::display_registry::share<Milestone>(v3);
        0x2::transfer::public_transfer<0x2::display_registry::DisplayCap<Milestone>>(v2, @0x81222870056579cd4f0d6e87feb87246db7035ba57ca56400b9080015c26ece);
    }

    public fun burn<T0>(arg0: &mut Book, arg1: 0x2::coin::Coin<T0>, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.active, 8);
        let v0 = 0x1::type_name::into_string(0x1::type_name::with_defining_ids<T0>());
        let v1 = b"c466c28d87b3d5cd34f3d5c088751532d71a38d93a8aae4551dd56272cfb4355::manifest::MANIFEST";
        assert!(0x1::ascii::as_bytes(&v0) == &v1, 1);
        let v2 = 0x2::coin::value<T0>(&arg1);
        assert!(v2 > 0, 2);
        let v3 = 0x2::tx_context::sender(arg2);
        let v4 = account(arg0, v3);
        v4.local = v4.local + v2;
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(arg1, @0x0);
        let v5 = Burned{
            holder : v3,
            amount : v2,
            total  : v4.local + v4.external,
        };
        0x2::event::emit<Burned>(v5);
        mint_due(v4, arg2);
    }

    fun details(arg0: u8) : (0x1::string::String, 0x1::string::String) {
        let (v0, v1) = if (arg0 == 1) {
            (b"kindler", b"Kindler")
        } else {
            let (v2, v3) = if (arg0 == 2) {
                (b"Stoker", b"stoker")
            } else if (arg0 == 3) {
                (b"Firewalker", b"firewalker")
            } else if (arg0 == 4) {
                (b"Firebreather", b"firebreather")
            } else {
                assert!(arg0 == 5, 6);
                (b"Firemaster", b"firemaster")
            };
            (v3, v2)
        };
        let v4 = 0x1::string::utf8(b"https://manifestlinks.xyz/ritual-burns/art/");
        0x1::string::append_utf8(&mut v4, v0);
        0x1::string::append_utf8(&mut v4, b".png");
        (0x1::string::utf8(v1), v4)
    }

    public fun import_batch(arg0: &AdminCap, arg1: &mut Book, arg2: vector<address>, arg3: vector<u64>, arg4: u64) {
        let v0 = 0x1::vector::length<address>(&arg2);
        let v1 = if (v0 > 0) {
            if (v0 == 0x1::vector::length<u64>(&arg3)) {
                v0 <= 128
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 9);
        let v2 = 0;
        while (v2 < v0) {
            sync(arg0, arg1, *0x1::vector::borrow<address>(&arg2, v2), *0x1::vector::borrow<u64>(&arg3, v2), arg4);
            v2 = v2 + 1;
        };
    }

    fun init(arg0: RITUAL, arg1: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg1) == @0x5b0230da2a53584ca0d604c33e6c1a7330fb3347ce35de20b275ce29b5a23efe, 7);
        let v0 = Book{
            id       : 0x2::object::new(arg1),
            active   : false,
            accounts : 0x2::table::new<address, Record>(arg1),
        };
        let v1 = AdminCap{
            id   : 0x2::object::new(arg1),
            book : 0x2::object::id<Book>(&v0),
        };
        0x2::transfer::public_transfer<AdminCap>(v1, @0x81222870056579cd4f0d6e87feb87246db7035ba57ca56400b9080015c26ece);
        0x2::transfer::public_transfer<0x2::package::Publisher>(0x2::package::claim<RITUAL>(arg0, arg1), @0x81222870056579cd4f0d6e87feb87246db7035ba57ca56400b9080015c26ece);
        0x2::transfer::share_object<Book>(v0);
    }

    fun mint_due(arg0: &mut Record, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg1);
        while (arg0.issued < tier(arg0.external + arg0.local)) {
            let v1 = arg0.issued + 1;
            let (v2, v3) = details(v1);
            let v4 = Milestone{
                id        : 0x2::object::new(arg1),
                holder    : v0,
                tier      : v1,
                threshold : 69000000000000 * (v1 as u64),
                name      : v2,
                image_url : v3,
            };
            arg0.issued = v1;
            let v5 = Issued{
                holder : v0,
                tier   : v1,
                nft    : 0x2::object::id<Milestone>(&v4),
            };
            0x2::event::emit<Issued>(v5);
            0x2::transfer::transfer<Milestone>(v4, v0);
        };
    }

    public fun sync(arg0: &AdminCap, arg1: &mut Book, arg2: address, arg3: u64, arg4: u64) {
        assert!(arg0.book == 0x2::object::id<Book>(arg1), 5);
        assert!(arg2 != @0x0 && arg3 > 0, 2);
        let v0 = account(arg1, arg2);
        assert!(arg4 > v0.checkpoint && arg3 >= v0.external, 3);
        v0.external = arg3;
        v0.checkpoint = arg4;
        let v1 = Imported{
            holder     : arg2,
            external   : arg3,
            checkpoint : arg4,
        };
        0x2::event::emit<Imported>(v1);
    }

    fun tier(arg0: u64) : u8 {
        if (arg0 / 69000000000000 >= 5) {
            5
        } else {
            ((arg0 / 69000000000000) as u8)
        }
    }

    // decompiled from Move bytecode v7
}

