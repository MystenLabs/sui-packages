module 0xbb044c27b5d473c38e36ffc983d012c645e9b7de20b1fa48814d8b89ed426d83::titles {
    struct Genesis has key {
        id: 0x2::object::UID,
    }

    struct Directory<phantom T0> has key {
        id: 0x2::object::UID,
        city: 0x2::object::ID,
        issued: u64,
        active: u64,
        sold: u64,
        volume: u128,
        donated: u128,
    }

    struct Sale<phantom T0> has key {
        id: 0x2::object::UID,
        directory: 0x2::object::ID,
        number: u64,
        seller: address,
        plot: 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Plot,
        reserve: u64,
        started: u64,
        scheduled: u64,
        until: u64,
        grants: bool,
        leader: address,
        high: 0x2::balance::Balance<T0>,
        bids: u64,
    }

    struct Activated has copy, drop {
        directory: 0x2::object::ID,
        city: 0x2::object::ID,
    }

    struct Listed has copy, drop {
        sale: 0x2::object::ID,
        number: u64,
        seller: address,
        plot: 0x2::object::ID,
        ward: u8,
        parcel: u64,
        kind: u8,
        level: u8,
        reserve: u64,
        started: u64,
        scheduled: u64,
        grants: bool,
    }

    struct Raised has copy, drop {
        sale: 0x2::object::ID,
        number: u64,
        seller: address,
        plot: 0x2::object::ID,
        bidder: address,
        amount: u64,
        previous: address,
        refund: u64,
        bids: u64,
        until: u64,
        at: u64,
    }

    struct Resolved has copy, drop {
        sale: 0x2::object::ID,
        number: u64,
        seller: address,
        plot: 0x2::object::ID,
        ward: u8,
        parcel: u64,
        kind: u8,
        level: u8,
        buyer: address,
        price: u64,
        bids: u64,
        grants: bool,
        withdrawn: bool,
        until: u64,
        at: u64,
        caller: address,
    }

    public fun activate<T0>(arg0: Genesis, arg1: &0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::City<T0>, arg2: &mut 0x2::tx_context::TxContext) {
        let Genesis { id: v0 } = arg0;
        0x2::object::delete(v0);
        let v1 = Directory<T0>{
            id      : 0x2::object::new(arg2),
            city    : 0x2::object::id<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::City<T0>>(arg1),
            issued  : 0,
            active  : 0,
            sold    : 0,
            volume  : 0,
            donated : 0,
        };
        let v2 = Activated{
            directory : 0x2::object::id<Directory<T0>>(&v1),
            city      : v1.city,
        };
        0x2::event::emit<Activated>(v2);
        0x2::transfer::share_object<Directory<T0>>(v1);
    }

    public fun bid<T0>(arg0: &mut Sale<T0>, arg1: u64, arg2: 0x2::coin::Coin<T0>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::clock::timestamp_ms(arg3);
        assert!(v0 < arg0.until, 5);
        let v1 = 0x2::tx_context::sender(arg4);
        let v2 = arg0.leader;
        let v3 = 0x2::balance::value<T0>(&arg0.high);
        assert!(v1 != arg0.seller, 6);
        assert!(v3 == 0 || v1 != v2, 7);
        assert!(v3 == arg1, 8);
        let v4 = minimum<T0>(arg0);
        assert!(v4 != 0, 10);
        let v5 = 0x2::coin::value<T0>(&arg2);
        assert!(v5 >= v4, 9);
        if (v3 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(0x2::balance::withdraw_all<T0>(&mut arg0.high), arg4), v2);
        };
        0x2::balance::join<T0>(&mut arg0.high, 0x2::coin::into_balance<T0>(arg2));
        arg0.leader = v1;
        arg0.bids = arg0.bids + 1;
        let v6 = arg0.scheduled + 3600000;
        let v7 = if (v6 - v0 < 300000) {
            v6
        } else {
            v0 + 300000
        };
        if (v7 > arg0.until) {
            arg0.until = v7;
        };
        let v8 = Raised{
            sale     : 0x2::object::id<Sale<T0>>(arg0),
            number   : arg0.number,
            seller   : arg0.seller,
            plot     : 0x2::object::id<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Plot>(&arg0.plot),
            bidder   : v1,
            amount   : v5,
            previous : v2,
            refund   : v3,
            bids     : arg0.bids,
            until    : arg0.until,
            at       : v0,
        };
        0x2::event::emit<Raised>(v8);
    }

    fun detach<T0>(arg0: &mut Directory<T0>, arg1: &Sale<T0>) {
        assert!(arg1.directory == 0x2::object::id<Directory<T0>>(arg0), 14);
        assert!(0x2::dynamic_field::remove<u64, 0x2::object::ID>(&mut arg0.id, arg1.number) == 0x2::object::id<Sale<T0>>(arg1), 14);
        arg0.active = arg0.active - 1;
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = Genesis{id: 0x2::object::new(arg0)};
        0x2::transfer::transfer<Genesis>(v0, 0x2::tx_context::sender(arg0));
    }

    public fun list<T0>(arg0: &mut Directory<T0>, arg1: 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Plot, arg2: u64, arg3: u64, arg4: bool, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        assert!(0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::plot_city(&arg1) == arg0.city, 1);
        assert!(arg2 > 0, 2);
        assert!(arg3 > 0 && arg3 <= 4320, 3);
        let v0 = 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::now(arg5);
        assert!(0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::cursor(&arg1) <= v0, 4);
        if (0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::level(&arg1) > 0 && 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::cursor(&arg1) < v0) {
            0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::harvest(&mut arg1, arg5, arg6);
        };
        let (v1, v2) = 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::location(&arg1);
        let v3 = 0x2::clock::timestamp_ms(arg5);
        let v4 = v3 + arg3 * 600000;
        arg0.issued = arg0.issued + 1;
        arg0.active = arg0.active + 1;
        let v5 = arg0.issued;
        let v6 = 0x2::tx_context::sender(arg6);
        let v7 = Sale<T0>{
            id        : 0x2::object::new(arg6),
            directory : 0x2::object::id<Directory<T0>>(arg0),
            number    : v5,
            seller    : v6,
            plot      : arg1,
            reserve   : arg2,
            started   : v3,
            scheduled : v4,
            until     : v4,
            grants    : arg4,
            leader    : @0x0,
            high      : 0x2::balance::zero<T0>(),
            bids      : 0,
        };
        let v8 = 0x2::object::id<Sale<T0>>(&v7);
        0x2::dynamic_field::add<u64, 0x2::object::ID>(&mut arg0.id, v5, v8);
        let v9 = Listed{
            sale      : v8,
            number    : v5,
            seller    : v6,
            plot      : 0x2::object::id<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Plot>(&v7.plot),
            ward      : v1,
            parcel    : v2,
            kind      : 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::kind(&v7.plot),
            level     : 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::level(&v7.plot),
            reserve   : arg2,
            started   : v3,
            scheduled : v4,
            grants    : arg4,
        };
        0x2::event::emit<Listed>(v9);
        0x2::transfer::share_object<Sale<T0>>(v7);
    }

    fun log<T0>(arg0: &Sale<T0>, arg1: bool, arg2: u64, arg3: address) {
        let (v0, v1) = 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::location(&arg0.plot);
        let v2 = Resolved{
            sale      : 0x2::object::id<Sale<T0>>(arg0),
            number    : arg0.number,
            seller    : arg0.seller,
            plot      : 0x2::object::id<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Plot>(&arg0.plot),
            ward      : v0,
            parcel    : v1,
            kind      : 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::kind(&arg0.plot),
            level     : 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::level(&arg0.plot),
            buyer     : arg0.leader,
            price     : 0x2::balance::value<T0>(&arg0.high),
            bids      : arg0.bids,
            grants    : arg0.grants,
            withdrawn : arg1,
            until     : arg0.until,
            at        : arg2,
            caller    : arg3,
        };
        0x2::event::emit<Resolved>(v2);
    }

    public fun minimum<T0>(arg0: &Sale<T0>) : u64 {
        let v0 = (0x2::balance::value<T0>(&arg0.high) as u128);
        if (v0 == 0) {
            return arg0.reserve
        };
        if (v0 == 18446744073709551615) {
            return 0
        };
        let v1 = v0 + (v0 + 99) / 100;
        if (v1 > 18446744073709551615) {
            (18446744073709551615 as u64)
        } else {
            (v1 as u64)
        }
    }

    public fun settle<T0>(arg0: &mut Directory<T0>, arg1: &mut 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::City<T0>, arg2: Sale<T0>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::clock::timestamp_ms(arg3);
        assert!(0x2::object::id<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::City<T0>>(arg1) == arg0.city, 1);
        assert!(v0 >= arg2.until, 13);
        detach<T0>(arg0, &arg2);
        log<T0>(&arg2, false, v0, 0x2::tx_context::sender(arg4));
        let Sale {
            id        : v1,
            directory : _,
            number    : _,
            seller    : v4,
            plot      : v5,
            reserve   : _,
            started   : _,
            scheduled : _,
            until     : _,
            grants    : v10,
            leader    : v11,
            high      : v12,
            bids      : _,
        } = arg2;
        let v14 = v12;
        0x2::object::delete(v1);
        let v15 = 0x2::balance::value<T0>(&v14);
        if (v15 == 0) {
            0x2::balance::destroy_zero<T0>(v14);
            0x2::transfer::public_transfer<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Plot>(v5, v4);
        } else {
            arg0.sold = arg0.sold + 1;
            arg0.volume = arg0.volume + (v15 as u128);
            if (v10) {
                arg0.donated = arg0.donated + (v15 as u128);
                0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::sponsor<T0, T0>(arg1, v0 / 86400000, 0x2::coin::from_balance<T0>(v14, arg4), arg3, arg4);
            } else {
                0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(v14, arg4), v4);
            };
            0x2::transfer::public_transfer<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Plot>(v5, v11);
        };
    }

    public fun totals<T0>(arg0: &Directory<T0>) : (u64, u64, u64, u128, u128) {
        (arg0.issued, arg0.active, arg0.sold, arg0.volume, arg0.donated)
    }

    public fun withdraw<T0>(arg0: &mut Directory<T0>, arg1: Sale<T0>, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) {
        let v0 = 0x2::clock::timestamp_ms(arg2);
        assert!(arg1.seller == 0x2::tx_context::sender(arg3), 11);
        assert!(0x2::balance::value<T0>(&arg1.high) == 0, 12);
        assert!(v0 < arg1.until, 5);
        detach<T0>(arg0, &arg1);
        log<T0>(&arg1, true, v0, 0x2::tx_context::sender(arg3));
        let Sale {
            id        : v1,
            directory : _,
            number    : _,
            seller    : v4,
            plot      : v5,
            reserve   : _,
            started   : _,
            scheduled : _,
            until     : _,
            grants    : _,
            leader    : _,
            high      : v12,
            bids      : _,
        } = arg1;
        0x2::balance::destroy_zero<T0>(v12);
        0x2::object::delete(v1);
        0x2::transfer::public_transfer<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::Plot>(v5, v4);
    }

    // decompiled from Move bytecode v7
}

