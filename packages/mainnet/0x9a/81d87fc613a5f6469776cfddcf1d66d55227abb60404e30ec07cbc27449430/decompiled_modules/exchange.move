module 0x9a81d87fc613a5f6469776cfddcf1d66d55227abb60404e30ec07cbc27449430::exchange {
    struct Exchange has key {
        id: 0x2::object::UID,
        next: u64,
        lots: 0x2::table::Table<u64, Lot>,
    }

    struct Lot has store {
        number: u64,
        seller: address,
        price: u64,
        parcel: 0x1::option::Option<0x2::coin::Coin<0x9a81d87fc613a5f6469776cfddcf1d66d55227abb60404e30ec07cbc27449430::cinder::CINDER>>,
        drone: 0x1::option::Option<0x9a81d87fc613a5f6469776cfddcf1d66d55227abb60404e30ec07cbc27449430::cinder::Drone>,
    }

    struct Listed has copy, drop {
        number: u64,
        seller: address,
        price: u64,
        amount: u64,
        drone: 0x1::option::Option<0x2::object::ID>,
    }

    struct Sold has copy, drop {
        number: u64,
        seller: address,
        buyer: address,
        price: u64,
    }

    struct Cancelled has copy, drop {
        number: u64,
        seller: address,
    }

    public fun buy(arg0: &mut Exchange, arg1: u64, arg2: 0x2::coin::Coin<0x2::sui::SUI>, arg3: &0x2::tx_context::TxContext) {
        assert!(0x2::table::contains<u64, Lot>(&arg0.lots, arg1), 4);
        let v0 = 0x2::table::remove<u64, Lot>(&mut arg0.lots, arg1);
        let v1 = 0x2::tx_context::sender(arg3);
        assert!(v1 != v0.seller, 3);
        assert!(0x2::coin::value<0x2::sui::SUI>(&arg2) == v0.price, 0);
        let v2 = Sold{
            number : arg1,
            seller : v0.seller,
            buyer  : v1,
            price  : v0.price,
        };
        0x2::event::emit<Sold>(v2);
        0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(arg2, v0.seller);
        release(v0, v1);
    }

    public fun cancel(arg0: &mut Exchange, arg1: u64, arg2: &0x2::tx_context::TxContext) {
        assert!(0x2::table::contains<u64, Lot>(&arg0.lots, arg1), 4);
        let v0 = 0x2::table::remove<u64, Lot>(&mut arg0.lots, arg1);
        assert!(0x2::tx_context::sender(arg2) == v0.seller, 2);
        let v1 = Cancelled{
            number : arg1,
            seller : v0.seller,
        };
        0x2::event::emit<Cancelled>(v1);
        release(v0, 0x2::tx_context::sender(arg2));
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = Exchange{
            id   : 0x2::object::new(arg0),
            next : 1,
            lots : 0x2::table::new<u64, Lot>(arg0),
        };
        0x2::transfer::share_object<Exchange>(v0);
    }

    fun list(arg0: &mut Exchange, arg1: 0x1::option::Option<0x2::coin::Coin<0x9a81d87fc613a5f6469776cfddcf1d66d55227abb60404e30ec07cbc27449430::cinder::CINDER>>, arg2: 0x1::option::Option<0x9a81d87fc613a5f6469776cfddcf1d66d55227abb60404e30ec07cbc27449430::cinder::Drone>, arg3: u64, arg4: address) {
        assert!(arg3 > 0, 0);
        let v0 = arg0.next;
        arg0.next = v0 + 1;
        let v1 = if (0x1::option::is_some<0x2::coin::Coin<0x9a81d87fc613a5f6469776cfddcf1d66d55227abb60404e30ec07cbc27449430::cinder::CINDER>>(&arg1)) {
            0x2::coin::value<0x9a81d87fc613a5f6469776cfddcf1d66d55227abb60404e30ec07cbc27449430::cinder::CINDER>(0x1::option::borrow<0x2::coin::Coin<0x9a81d87fc613a5f6469776cfddcf1d66d55227abb60404e30ec07cbc27449430::cinder::CINDER>>(&arg1))
        } else {
            0
        };
        let v2 = if (0x1::option::is_some<0x9a81d87fc613a5f6469776cfddcf1d66d55227abb60404e30ec07cbc27449430::cinder::Drone>(&arg2)) {
            0x1::option::some<0x2::object::ID>(0x2::object::id<0x9a81d87fc613a5f6469776cfddcf1d66d55227abb60404e30ec07cbc27449430::cinder::Drone>(0x1::option::borrow<0x9a81d87fc613a5f6469776cfddcf1d66d55227abb60404e30ec07cbc27449430::cinder::Drone>(&arg2)))
        } else {
            0x1::option::none<0x2::object::ID>()
        };
        let v3 = Listed{
            number : v0,
            seller : arg4,
            price  : arg3,
            amount : v1,
            drone  : v2,
        };
        0x2::event::emit<Listed>(v3);
        let v4 = Lot{
            number : v0,
            seller : arg4,
            price  : arg3,
            parcel : arg1,
            drone  : arg2,
        };
        0x2::table::add<u64, Lot>(&mut arg0.lots, v0, v4);
    }

    public fun list_cinder(arg0: &mut Exchange, arg1: 0x2::coin::Coin<0x9a81d87fc613a5f6469776cfddcf1d66d55227abb60404e30ec07cbc27449430::cinder::CINDER>, arg2: u64, arg3: &0x2::tx_context::TxContext) {
        assert!(0x2::coin::value<0x9a81d87fc613a5f6469776cfddcf1d66d55227abb60404e30ec07cbc27449430::cinder::CINDER>(&arg1) > 0, 1);
        list(arg0, 0x1::option::some<0x2::coin::Coin<0x9a81d87fc613a5f6469776cfddcf1d66d55227abb60404e30ec07cbc27449430::cinder::CINDER>>(arg1), 0x1::option::none<0x9a81d87fc613a5f6469776cfddcf1d66d55227abb60404e30ec07cbc27449430::cinder::Drone>(), arg2, 0x2::tx_context::sender(arg3));
    }

    public fun list_drone(arg0: &mut Exchange, arg1: 0x9a81d87fc613a5f6469776cfddcf1d66d55227abb60404e30ec07cbc27449430::cinder::Drone, arg2: u64, arg3: &0x2::tx_context::TxContext) {
        list(arg0, 0x1::option::none<0x2::coin::Coin<0x9a81d87fc613a5f6469776cfddcf1d66d55227abb60404e30ec07cbc27449430::cinder::CINDER>>(), 0x1::option::some<0x9a81d87fc613a5f6469776cfddcf1d66d55227abb60404e30ec07cbc27449430::cinder::Drone>(arg1), arg2, 0x2::tx_context::sender(arg3));
    }

    public fun open_lots(arg0: &Exchange) : u64 {
        0x2::table::length<u64, Lot>(&arg0.lots)
    }

    fun release(arg0: Lot, arg1: address) {
        let Lot {
            number : _,
            seller : _,
            price  : _,
            parcel : v3,
            drone  : v4,
        } = arg0;
        let v5 = v3;
        if (0x1::option::is_some<0x2::coin::Coin<0x9a81d87fc613a5f6469776cfddcf1d66d55227abb60404e30ec07cbc27449430::cinder::CINDER>>(&v5)) {
            0x2::transfer::public_transfer<0x2::coin::Coin<0x9a81d87fc613a5f6469776cfddcf1d66d55227abb60404e30ec07cbc27449430::cinder::CINDER>>(0x1::option::destroy_some<0x2::coin::Coin<0x9a81d87fc613a5f6469776cfddcf1d66d55227abb60404e30ec07cbc27449430::cinder::CINDER>>(v5), arg1);
            0x1::option::destroy_none<0x9a81d87fc613a5f6469776cfddcf1d66d55227abb60404e30ec07cbc27449430::cinder::Drone>(v4);
        } else {
            0x1::option::destroy_none<0x2::coin::Coin<0x9a81d87fc613a5f6469776cfddcf1d66d55227abb60404e30ec07cbc27449430::cinder::CINDER>>(v5);
            0x2::transfer::public_transfer<0x9a81d87fc613a5f6469776cfddcf1d66d55227abb60404e30ec07cbc27449430::cinder::Drone>(0x1::option::destroy_some<0x9a81d87fc613a5f6469776cfddcf1d66d55227abb60404e30ec07cbc27449430::cinder::Drone>(v4), arg1);
        };
    }

    // decompiled from Move bytecode v7
}

