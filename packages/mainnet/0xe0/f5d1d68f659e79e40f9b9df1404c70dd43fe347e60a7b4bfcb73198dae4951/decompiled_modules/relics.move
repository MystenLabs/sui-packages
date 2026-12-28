module 0xe0f5d1d68f659e79e40f9b9df1404c70dd43fe347e60a7b4bfcb73198dae4951::relics {
    struct GLEAM has key {
        id: 0x2::object::UID,
    }

    struct Forge has key {
        id: 0x2::object::UID,
        cap: 0x2::coin::TreasuryCap<GLEAM>,
        crafted: u64,
        offered: u64,
        swapped: u64,
    }

    struct Relic has store, key {
        id: 0x2::object::UID,
        number: u64,
        origin: 0x2::object::ID,
        path: u8,
        title: 0x1::string::String,
        trades: u64,
    }

    struct Offer has store, key {
        id: 0x2::object::UID,
        maker: address,
        wanted: u8,
        relic: Relic,
    }

    struct Exchanged has copy, drop {
        first: 0x2::object::ID,
        second: 0x2::object::ID,
    }

    public fun swap(arg0: &mut Forge, arg1: 0x2::object::ID, arg2: Relic, arg3: &0x2::tx_context::TxContext) : Relic {
        let Offer {
            id     : v0,
            maker  : v1,
            wanted : v2,
            relic  : v3,
        } = 0x2::dynamic_object_field::remove<0x2::object::ID, Offer>(&mut arg0.id, arg1);
        let v4 = v3;
        assert!(v1 != 0x2::tx_context::sender(arg3), 3);
        assert!(arg2.path == v2, 4);
        0x2::object::delete(v0);
        arg0.offered = arg0.offered - 1;
        arg0.swapped = arg0.swapped + 1;
        arg2.trades = arg2.trades + 1;
        v4.trades = v4.trades + 1;
        let v5 = Exchanged{
            first  : 0x2::object::id<Relic>(&arg2),
            second : 0x2::object::id<Relic>(&v4),
        };
        0x2::event::emit<Exchanged>(v5);
        0x2::transfer::public_transfer<Relic>(arg2, v1);
        v4
    }

    public(friend) fun craft(arg0: &mut Forge, arg1: 0x2::object::ID, arg2: u8, arg3: 0x1::string::String, arg4: 0x2::coin::Coin<GLEAM>, arg5: &mut 0x2::tx_context::TxContext) : Relic {
        assert!(0x2::coin::value<GLEAM>(&arg4) == 2, 1);
        0x2::coin::burn<GLEAM>(&mut arg0.cap, arg4);
        arg0.crafted = arg0.crafted + 1;
        Relic{
            id     : 0x2::object::new(arg5),
            number : arg0.crafted,
            origin : arg1,
            path   : arg2,
            title  : arg3,
            trades : 0,
        }
    }

    fun create(arg0: 0x2::coin::TreasuryCap<GLEAM>, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = Forge{
            id      : 0x2::object::new(arg1),
            cap     : arg0,
            crafted : 0,
            offered : 0,
            swapped : 0,
        };
        0x2::transfer::share_object<Forge>(v0);
    }

    public fun exchanged(arg0: &Relic) : bool {
        arg0.trades > 0
    }

    public fun offer(arg0: &mut Forge, arg1: Relic, arg2: u8, arg3: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        let v0 = if (arg2 != arg1.path) {
            if (arg2 >= 1) {
                arg2 <= 12
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 2);
        let v1 = Offer{
            id     : 0x2::object::new(arg3),
            maker  : 0x2::tx_context::sender(arg3),
            wanted : arg2,
            relic  : arg1,
        };
        let v2 = 0x2::object::id<Offer>(&v1);
        0x2::dynamic_object_field::add<0x2::object::ID, Offer>(&mut arg0.id, v2, v1);
        arg0.offered = arg0.offered + 1;
        v2
    }

    public fun path(arg0: &Relic) : u8 {
        arg0.path
    }

    public fun register(arg0: &mut 0x2::coin_registry::CoinRegistry, arg1: &mut 0x2::display_registry::DisplayRegistry, arg2: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin_registry::new_currency<GLEAM>(arg0, 0, 0x1::string::utf8(b"GLEAM"), 0x1::string::utf8(b"Hollow Gleam"), 0x1::string::utf8(b"Earned by solving rooms in Hollow. Burn two to forge one relic. No SUI redemption."), 0x1::string::utf8(b""), arg2);
        0x2::coin_registry::finalize_and_delete_metadata_cap<GLEAM>(v0, arg2);
        create(v1, arg2);
        let (v2, v3) = 0x2::display_registry::new<Relic>(arg1, 0x1::internal::permit<Relic>(), arg2);
        let v4 = v3;
        let v5 = v2;
        0x2::display_registry::set<Relic>(&mut v5, &v4, 0x1::string::utf8(b"name"), 0x1::string::utf8(b"{title} Relic #{number}"));
        0x2::display_registry::set<Relic>(&mut v5, &v4, 0x1::string::utf8(b"description"), 0x1::string::utf8(b"Forged in Hollow. Path {path}. Exchanged {trades} times. Origin {origin}."));
        0x2::display_registry::set<Relic>(&mut v5, &v4, 0x1::string::utf8(b"image_url"), 0xe0f5d1d68f659e79e40f9b9df1404c70dd43fe347e60a7b4bfcb73198dae4951::portrait::relic());
        0x2::display_registry::share<Relic>(v5);
        0x2::transfer::public_freeze_object<0x2::display_registry::DisplayCap<Relic>>(v4);
    }

    public(friend) fun reward(arg0: &mut Forge, arg1: &mut 0x2::tx_context::TxContext) {
        0x2::coin::mint_and_transfer<GLEAM>(&mut arg0.cap, 1, 0x2::tx_context::sender(arg1), arg1);
    }

    public fun withdraw(arg0: &mut Forge, arg1: 0x2::object::ID, arg2: &0x2::tx_context::TxContext) : Relic {
        let Offer {
            id     : v0,
            maker  : v1,
            wanted : _,
            relic  : v3,
        } = 0x2::dynamic_object_field::remove<0x2::object::ID, Offer>(&mut arg0.id, arg1);
        assert!(v1 == 0x2::tx_context::sender(arg2), 5);
        0x2::object::delete(v0);
        arg0.offered = arg0.offered - 1;
        v3
    }

    // decompiled from Move bytecode v7
}

