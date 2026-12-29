module 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets {
    struct Location has copy, drop, store {
        ward: u8,
        number: u64,
    }

    struct ExportKey has copy, drop, store {
        nonce: address,
    }

    struct Plot has store, key {
        id: 0x2::object::UID,
        city: 0x2::object::ID,
        ward: u8,
        number: u64,
        district: 0x1::string::String,
        kind: u8,
        label: 0x1::string::String,
        level: u8,
        created: u64,
        cursor: u64,
        production: u64,
    }

    struct Lot has store, key {
        id: 0x2::object::UID,
        city: 0x2::object::ID,
        kind: u8,
        units: u64,
        label: 0x1::string::String,
    }

    struct Lease has store, key {
        id: 0x2::object::UID,
        city: 0x2::object::ID,
        plot: 0x2::object::ID,
        ward: u8,
        number: u64,
        kind: u8,
        label: 0x1::string::String,
        rate: u64,
        start: u64,
        cursor: u64,
        end: u64,
    }

    struct Receipt has key {
        id: 0x2::object::UID,
        city: 0x2::object::ID,
        holder: address,
        kind: u8,
        units: u64,
        lot: 0x2::object::ID,
    }

    struct Warrant has drop {
        domain: vector<u8>,
        city: 0x2::object::ID,
        holder: address,
        nonce: address,
        kind: u8,
        units: u64,
    }

    struct Purchased has copy, drop {
        plot: 0x2::object::ID,
        ward: u8,
        number: u64,
        price: u64,
        buyer: address,
    }

    struct Developed has copy, drop {
        plot: 0x2::object::ID,
        kind: u8,
        level: u8,
        price: u64,
        owner: address,
    }

    struct Leased has copy, drop {
        plot: 0x2::object::ID,
        lease: 0x2::object::ID,
        start: u64,
        end: u64,
        owner: address,
        tenant: address,
    }

    struct Produced has copy, drop {
        lot: 0x2::object::ID,
        origin: 0x2::object::ID,
        kind: u8,
        units: u64,
        owner: address,
    }

    struct Exported has copy, drop {
        lot: 0x2::object::ID,
        nonce: address,
        kind: u8,
        units: u64,
        owner: address,
    }

    struct Consumed has copy, drop {
        receipt: 0x2::object::ID,
        lot: 0x2::object::ID,
        kind: u8,
        units: u64,
        holder: address,
    }

    fun bundle(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: u8, arg3: u64, arg4: address, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(arg3 > 0, 27);
        let v0 = Lot{
            id    : 0x2::object::new(arg5),
            city  : arg0,
            kind  : arg2,
            units : arg3,
            label : product(arg2),
        };
        let v1 = Produced{
            lot    : 0x2::object::id<Lot>(&v0),
            origin : arg1,
            kind   : arg2,
            units  : arg3,
            owner  : arg4,
        };
        0x2::event::emit<Produced>(v1);
        0x2::transfer::public_transfer<Lot>(v0, arg4);
    }

    public fun buy_land<T0>(arg0: &mut 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::City<T0>, arg1: u8, arg2: u64, arg3: 0x2::coin::Coin<T0>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        let v0 = Location{
            ward   : arg1,
            number : arg2,
        };
        let v1 = price(arg2);
        assert!(!0x2::dynamic_field::exists<Location>(0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::uid_mut<T0>(arg0), v0), 21);
        0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::pay<T0>(arg0, v1, arg3, arg4, arg5);
        let v2 = now(arg4);
        let v3 = Plot{
            id         : 0x2::object::new(arg5),
            city       : 0x2::object::id<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::City<T0>>(arg0),
            ward       : arg1,
            number     : arg2,
            district   : district(arg1),
            kind       : 0,
            label      : label(0),
            level      : 0,
            created    : v2,
            cursor     : v2,
            production : 0,
        };
        let v4 = 0x2::object::id<Plot>(&v3);
        0x2::dynamic_field::add<Location, 0x2::object::ID>(0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::uid_mut<T0>(arg0), v0, v4);
        0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::property<T0>(arg0);
        let v5 = Purchased{
            plot   : v4,
            ward   : arg1,
            number : arg2,
            price  : v1,
            buyer  : 0x2::tx_context::sender(arg5),
        };
        0x2::event::emit<Purchased>(v5);
        0x2::transfer::public_transfer<Plot>(v3, 0x2::tx_context::sender(arg5));
    }

    public(friend) fun can_rent(arg0: &Plot, arg1: u64, arg2: &0x2::clock::Clock) {
        assert!(arg0.level > 0, 23);
        assert!(arg1 > 0 && arg1 <= 4320, 26);
        assert!(arg0.cursor <= now(arg2), 24);
    }

    public fun close(arg0: Lease, arg1: &0x2::clock::Clock, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(now(arg1) >= arg0.end, 26);
        if (arg0.cursor < arg0.end) {
            let v0 = &mut arg0;
            collect(v0, arg1, arg2);
        };
        let Lease {
            id     : v1,
            city   : _,
            plot   : _,
            ward   : _,
            number : _,
            kind   : _,
            label  : _,
            rate   : _,
            start  : _,
            cursor : _,
            end    : _,
        } = arg0;
        0x2::object::delete(v1);
    }

    public fun collect(arg0: &mut Lease, arg1: &0x2::clock::Clock, arg2: &mut 0x2::tx_context::TxContext) {
        let v0 = now(arg1);
        let v1 = if (v0 < arg0.end) {
            v0
        } else {
            arg0.end
        };
        assert!(arg0.cursor < v1, 25);
        arg0.cursor = v1;
        let v2 = 0x2::tx_context::sender(arg2);
        bundle(arg0.city, arg0.plot, arg0.kind, (v1 - arg0.cursor) * arg0.rate, v2, arg2);
    }

    fun collect_plot(arg0: &mut Plot, arg1: u64, arg2: address, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.cursor <= arg1, 24);
        let v0 = arg1 - arg0.cursor;
        if (v0 > 0 && arg0.level > 0) {
            let v1 = if (v0 > 144) {
                144
            } else {
                v0
            };
            let v2 = v1 * output(arg0);
            arg0.production = arg0.production + v2;
            bundle(arg0.city, 0x2::object::id<Plot>(arg0), arg0.kind, v2, arg2, arg3);
        };
        arg0.cursor = arg1;
    }

    public fun consume(arg0: Lot, arg1: &mut 0x2::tx_context::TxContext) {
        let Lot {
            id    : v0,
            city  : v1,
            kind  : v2,
            units : v3,
            label : _,
        } = arg0;
        let v5 = v0;
        let v6 = 0x2::tx_context::sender(arg1);
        let v7 = 0x2::object::uid_to_inner(&v5);
        0x2::object::delete(v5);
        let v8 = Receipt{
            id     : 0x2::object::new(arg1),
            city   : v1,
            holder : v6,
            kind   : v2,
            units  : v3,
            lot    : v7,
        };
        let v9 = Consumed{
            receipt : 0x2::object::id<Receipt>(&v8),
            lot     : v7,
            kind    : v2,
            units   : v3,
            holder  : v6,
        };
        0x2::event::emit<Consumed>(v9);
        0x2::transfer::freeze_object<Receipt>(v8);
    }

    public fun cost(arg0: u8, arg1: u8) : u64 {
        assert!(arg0 > 0 && arg0 <= 4, 22);
        assert!(arg1 > 0 && arg1 <= 5, 23);
        let v0 = if (arg0 == 3) {
            3750
        } else if (arg0 == 4) {
            3125
        } else {
            2500
        };
        v0 * 1000000 << arg1 - 1
    }

    public fun cursor(arg0: &Plot) : u64 {
        arg0.cursor
    }

    public fun develop<T0>(arg0: &mut 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::City<T0>, arg1: &mut Plot, arg2: u8, arg3: 0x2::coin::Coin<T0>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(arg1.city == 0x2::object::id<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::City<T0>>(arg0), 28);
        assert!(arg1.kind == 0 || arg1.kind == arg2, 22);
        let v0 = arg1.level + 1;
        let v1 = cost(arg2, v0);
        let v2 = 0x2::tx_context::sender(arg5);
        collect_plot(arg1, now(arg4), v2, arg5);
        0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::pay<T0>(arg0, v1, arg3, arg4, arg5);
        arg1.level = v0;
        arg1.kind = arg2;
        arg1.label = label(arg2);
        0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::develop<T0>(arg0);
        let v3 = Developed{
            plot  : 0x2::object::id<Plot>(arg1),
            kind  : arg2,
            level : v0,
            price : v1,
            owner : 0x2::tx_context::sender(arg5),
        };
        0x2::event::emit<Developed>(v3);
    }

    public(friend) fun displays(arg0: &mut 0x2::display_registry::DisplayRegistry, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::display_registry::new<Plot>(arg0, 0x1::internal::permit<Plot>(), arg1);
        let v2 = v1;
        let v3 = v0;
        0x2::display_registry::set<Plot>(&mut v3, &v2, 0x1::string::utf8(b"name"), 0x1::string::utf8(b"{district} #{number} / {label} / L{level}"));
        0x2::display_registry::set<Plot>(&mut v3, &v2, 0x1::string::utf8(b"description"), 0x1::string::utf8(b"TAKEOFF land title. The production cursor is turn {cursor}. Rented output travels with the lease."));
        0x2::display_registry::set<Plot>(&mut v3, &v2, 0x1::string::utf8(b"image_url"), 0x1::string::utf8(b"https://takeoff.boombots.fun/nft/{ward}-{kind}-{level}.png"));
        0x2::display_registry::set<Plot>(&mut v3, &v2, 0x1::string::utf8(b"project_url"), 0x1::string::utf8(b"https://takeoff.boombots.fun"));
        0x2::display_registry::share<Plot>(v3);
        0x2::transfer::public_transfer<0x2::display_registry::DisplayCap<Plot>>(v2, 0x2::tx_context::sender(arg1));
        let (v4, v5) = 0x2::display_registry::new<Lot>(arg0, 0x1::internal::permit<Lot>(), arg1);
        let v6 = v5;
        let v7 = v4;
        0x2::display_registry::set<Lot>(&mut v7, &v6, 0x1::string::utf8(b"name"), 0x1::string::utf8(b"TAKEOFF / {units} {label}"));
        0x2::display_registry::set<Lot>(&mut v7, &v6, 0x1::string::utf8(b"description"), 0x1::string::utf8(b"Transferable production. Consuming a lot credits its holder in TAKEOFF."));
        0x2::display_registry::set<Lot>(&mut v7, &v6, 0x1::string::utf8(b"image_url"), 0x1::string::utf8(b"https://takeoff.boombots.fun/nft/lot-{kind}.png"));
        0x2::display_registry::set<Lot>(&mut v7, &v6, 0x1::string::utf8(b"project_url"), 0x1::string::utf8(b"https://takeoff.boombots.fun"));
        0x2::display_registry::share<Lot>(v7);
        0x2::transfer::public_transfer<0x2::display_registry::DisplayCap<Lot>>(v6, 0x2::tx_context::sender(arg1));
        let (v8, v9) = 0x2::display_registry::new<Lease>(arg0, 0x1::internal::permit<Lease>(), arg1);
        let v10 = v9;
        let v11 = v8;
        0x2::display_registry::set<Lease>(&mut v11, &v10, 0x1::string::utf8(b"name"), 0x1::string::utf8(b"TAKEOFF lease / {rate} {label} per turn"));
        0x2::display_registry::set<Lease>(&mut v11, &v10, 0x1::string::utf8(b"description"), 0x1::string::utf8(b"Production reserved from turn {start} through {end}. Last collection cursor {cursor}."));
        0x2::display_registry::set<Lease>(&mut v11, &v10, 0x1::string::utf8(b"image_url"), 0x1::string::utf8(b"https://takeoff.boombots.fun/nft/lease-{kind}.png"));
        0x2::display_registry::set<Lease>(&mut v11, &v10, 0x1::string::utf8(b"project_url"), 0x1::string::utf8(b"https://takeoff.boombots.fun"));
        0x2::display_registry::share<Lease>(v11);
        0x2::transfer::public_transfer<0x2::display_registry::DisplayCap<Lease>>(v10, 0x2::tx_context::sender(arg1));
    }

    fun district(arg0: u8) : 0x1::string::String {
        assert!(arg0 < 6, 20);
        let v0 = vector[b"Switchyard", b"Murmur", b"The Stack", b"Lantern", b"Breakwater", b"Commons"];
        0x1::string::utf8(*0x1::vector::borrow<vector<u8>>(&v0, (arg0 as u64)))
    }

    public fun harvest(arg0: &mut Plot, arg1: &0x2::clock::Clock, arg2: &mut 0x2::tx_context::TxContext) {
        let v0 = now(arg1);
        assert!(arg0.level > 0 && v0 > arg0.cursor, 25);
        let v1 = 0x2::tx_context::sender(arg2);
        collect_plot(arg0, v0, v1, arg2);
    }

    public fun issue<T0>(arg0: &mut 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::City<T0>, arg1: address, arg2: u8, arg3: u64, arg4: vector<u8>, arg5: &mut 0x2::tx_context::TxContext) {
        let v0 = Warrant{
            domain : b"takeoff/mainnet/lot/v1",
            city   : 0x2::object::id<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::City<T0>>(arg0),
            holder : 0x2::tx_context::sender(arg5),
            nonce  : arg1,
            kind   : arg2,
            units  : arg3,
        };
        0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::verify<T0>(arg0, 0x1::bcs::to_bytes<Warrant>(&v0), arg4);
        mint<T0>(arg0, arg1, arg2, arg3, arg5);
    }

    public fun kind(arg0: &Plot) : u8 {
        arg0.kind
    }

    fun label(arg0: u8) : 0x1::string::String {
        assert!(arg0 <= 4, 22);
        let v0 = vector[b"Land", b"Power plant", b"Data trust", b"Data centre", b"Institute"];
        0x1::string::utf8(*0x1::vector::borrow<vector<u8>>(&v0, (arg0 as u64)))
    }

    public fun lease_cursor(arg0: &Lease) : u64 {
        arg0.cursor
    }

    public fun lease_end(arg0: &Lease) : u64 {
        arg0.end
    }

    public fun level(arg0: &Plot) : u8 {
        arg0.level
    }

    public fun location(arg0: &Plot) : (u8, u64) {
        (arg0.ward, arg0.number)
    }

    public fun lot_city(arg0: &Lot) : 0x2::object::ID {
        arg0.city
    }

    public fun merge(arg0: &mut Lot, arg1: Lot) {
        let Lot {
            id    : v0,
            city  : v1,
            kind  : v2,
            units : v3,
            label : _,
        } = arg1;
        assert!(arg0.city == v1 && arg0.kind == v2, 22);
        arg0.units = arg0.units + v3;
        0x2::object::delete(v0);
    }

    fun mint<T0>(arg0: &mut 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::City<T0>, arg1: address, arg2: u8, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(arg3 > 0 && arg3 <= 10000, 27);
        let v0 = ExportKey{nonce: arg1};
        assert!(!0x2::dynamic_field::exists<ExportKey>(0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::uid_mut<T0>(arg0), v0), 29);
        let v1 = 0x2::object::new(arg4);
        0x2::dynamic_field::add<ExportKey, 0x2::object::ID>(0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::uid_mut<T0>(arg0), v0, 0x2::object::uid_to_inner(&v1));
        0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::issued<T0>(arg0);
        let v2 = Lot{
            id    : v1,
            city  : 0x2::object::id<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::City<T0>>(arg0),
            kind  : arg2,
            units : arg3,
            label : product(arg2),
        };
        let v3 = Exported{
            lot   : 0x2::object::id<Lot>(&v2),
            nonce : arg1,
            kind  : arg2,
            units : arg3,
            owner : 0x2::tx_context::sender(arg4),
        };
        0x2::event::emit<Exported>(v3);
        0x2::transfer::public_transfer<Lot>(v2, 0x2::tx_context::sender(arg4));
    }

    public fun now(arg0: &0x2::clock::Clock) : u64 {
        0x2::clock::timestamp_ms(arg0) / 600000
    }

    public fun output(arg0: &Plot) : u64 {
        if (arg0.kind == 0) {
            return 0
        };
        let v0 = if (arg0.kind == 1) {
            4
        } else if (arg0.kind == 4) {
            1
        } else {
            2
        };
        let v1 = if (arg0.ward + 1 == arg0.kind) {
            1
        } else {
            0
        };
        let v2 = if (arg0.number <= 64) {
            2
        } else if (arg0.number <= 1024) {
            1
        } else {
            0
        };
        v0 * (arg0.level as u64) + v1 + v2
    }

    public fun plot_city(arg0: &Plot) : 0x2::object::ID {
        arg0.city
    }

    public fun price(arg0: u64) : u64 {
        assert!(arg0 > 0, 20);
        let v0 = if (arg0 <= 64) {
            50000
        } else if (arg0 <= 1024) {
            12500
        } else {
            2500
        };
        v0 * 1000000
    }

    fun product(arg0: u8) : 0x1::string::String {
        assert!(arg0 > 0 && arg0 <= 4, 22);
        let v0 = vector[b"", b"MWh", b"corpora", b"GPU hours", b"research shifts"];
        0x1::string::utf8(*0x1::vector::borrow<vector<u8>>(&v0, (arg0 as u64)))
    }

    public(friend) fun rent(arg0: Plot, arg1: u64, arg2: address, arg3: address, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        can_rent(&arg0, arg1, arg4);
        let v0 = now(arg4);
        let v1 = &mut arg0;
        collect_plot(v1, v0, arg2, arg5);
        let v2 = v0 + arg1;
        let v3 = output(&arg0);
        let v4 = Lease{
            id     : 0x2::object::new(arg5),
            city   : arg0.city,
            plot   : 0x2::object::id<Plot>(&arg0),
            ward   : arg0.ward,
            number : arg0.number,
            kind   : arg0.kind,
            label  : product(arg0.kind),
            rate   : v3,
            start  : v0,
            cursor : v0,
            end    : v2,
        };
        arg0.cursor = v2;
        arg0.production = arg0.production + v3 * arg1;
        let v5 = Leased{
            plot   : 0x2::object::id<Plot>(&arg0),
            lease  : 0x2::object::id<Lease>(&v4),
            start  : v0,
            end    : v2,
            owner  : arg2,
            tenant : arg3,
        };
        0x2::event::emit<Leased>(v5);
        0x2::transfer::public_transfer<Lease>(v4, arg3);
        0x2::transfer::public_transfer<Plot>(arg0, arg2);
    }

    public fun resource(arg0: &Lot) : u8 {
        arg0.kind
    }

    public fun split(arg0: &mut Lot, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) : Lot {
        assert!(arg1 > 0 && arg1 < arg0.units, 27);
        arg0.units = arg0.units - arg1;
        Lot{
            id    : 0x2::object::new(arg2),
            city  : arg0.city,
            kind  : arg0.kind,
            units : arg1,
            label : arg0.label,
        }
    }

    public fun units(arg0: &Lot) : u64 {
        arg0.units
    }

    // decompiled from Move bytecode v7
}

