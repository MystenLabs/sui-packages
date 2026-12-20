module 0xa498daee3bffceab7024c8d9da05586419d72e1716743a626fcf7534c34ace6f::one_wall {
    struct Wall<phantom T0> has key {
        id: 0x2::object::UID,
        version: u64,
        currency: 0x2::object::ID,
        ring: u64,
        ring_taken: u64,
        squares: 0x2::table::Table<u64, Square>,
        price: u64,
        step_bps: u64,
        taken: u64,
        takeovers: u64,
        burned: u64,
        paused: bool,
    }

    struct Square has store {
        owner: address,
        paid: u64,
        since_ms: u64,
        image: vector<u8>,
        link: vector<u8>,
    }

    struct AdminCap has store, key {
        id: 0x2::object::UID,
    }

    struct SquareClaimed has copy, drop {
        ring: u64,
        slot: u64,
        owner: address,
        burned: u64,
        taken: u64,
    }

    struct SquareTakenOver has copy, drop {
        ring: u64,
        slot: u64,
        from: address,
        to: address,
        paid: u64,
        refunded: u64,
        burned: u64,
    }

    struct SquareRedrawn has copy, drop {
        ring: u64,
        slot: u64,
        owner: address,
    }

    struct SquareWiped has copy, drop {
        ring: u64,
        slot: u64,
        owner: address,
    }

    struct RingOpened has copy, drop {
        ring: u64,
        squares: u64,
        price: u64,
    }

    struct PriceChanged has copy, drop {
        old_price: u64,
        new_price: u64,
    }

    public fun burned<T0>(arg0: &Wall<T0>) : u64 {
        arg0.burned
    }

    fun check_art(arg0: &vector<u8>, arg1: &vector<u8>) {
        assert!(0x1::vector::length<u8>(arg0) <= 16000, 4);
        assert!(0x1::vector::length<u8>(arg1) <= 200, 7);
    }

    fun check_open<T0>(arg0: &Wall<T0>, arg1: &0x2::coin_registry::Currency<T0>) {
        assert!(arg0.version == 1, 6);
        assert!(!arg0.paused, 5);
        assert!(0x2::object::id<0x2::coin_registry::Currency<T0>>(arg1) == arg0.currency, 12);
    }

    public fun claim<T0>(arg0: &mut Wall<T0>, arg1: &mut 0x2::coin_registry::Currency<T0>, arg2: u64, arg3: u64, arg4: vector<u8>, arg5: vector<u8>, arg6: 0x2::coin::Coin<T0>, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        check_open<T0>(arg0, arg1);
        check_art(&arg4, &arg5);
        assert!(arg2 <= arg0.ring && arg3 < slots_in(arg2), 2);
        let v0 = key(arg2, arg3);
        assert!(!0x2::table::contains<u64, Square>(&arg0.squares, v0), 1);
        let v1 = 0x2::coin::value<T0>(&arg6);
        assert!(v1 == arg0.price, 3);
        0x2::coin_registry::burn<T0>(arg1, arg6);
        let v2 = Square{
            owner    : 0x2::tx_context::sender(arg8),
            paid     : v1,
            since_ms : 0x2::clock::timestamp_ms(arg7),
            image    : arg4,
            link     : arg5,
        };
        0x2::table::add<u64, Square>(&mut arg0.squares, v0, v2);
        arg0.taken = arg0.taken + 1;
        arg0.ring_taken = arg0.ring_taken + 1;
        arg0.burned = arg0.burned + v1;
        let v3 = SquareClaimed{
            ring   : arg2,
            slot   : arg3,
            owner  : 0x2::tx_context::sender(arg8),
            burned : v1,
            taken  : arg0.taken,
        };
        0x2::event::emit<SquareClaimed>(v3);
        if (arg0.ring_taken == slots_in(arg0.ring) && arg0.ring < 3) {
            arg0.ring = arg0.ring + 1;
            arg0.ring_taken = 0;
            let v4 = arg0.price * arg0.step_bps / 10000;
            let v5 = if (v4 == 0) {
                1
            } else {
                v4
            };
            arg0.price = v5;
            let v6 = RingOpened{
                ring    : arg0.ring,
                squares : slots_in(arg0.ring),
                price   : arg0.price,
            };
            0x2::event::emit<RingOpened>(v6);
        };
    }

    public fun create_wall<T0>(arg0: &AdminCap, arg1: &0x2::coin_registry::Currency<T0>, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(arg2 > 0, 13);
        let v0 = Wall<T0>{
            id         : 0x2::object::new(arg3),
            version    : 1,
            currency   : 0x2::object::id<0x2::coin_registry::Currency<T0>>(arg1),
            ring       : 0,
            ring_taken : 0,
            squares    : 0x2::table::new<u64, Square>(arg3),
            price      : arg2,
            step_bps   : 4000,
            taken      : 0,
            takeovers  : 0,
            burned     : 0,
            paused     : false,
        };
        0x2::transfer::share_object<Wall<T0>>(v0);
    }

    fun extent(arg0: u64) : u64 {
        let v0 = 3;
        let v1 = 0;
        while (v1 < arg0) {
            let v2 = v0 * 2;
            v0 = v2 + 2;
            v1 = v1 + 1;
        };
        v0
    }

    public fun hold_ms() : u64 {
        86400000
    }

    public fun image<T0>(arg0: &Wall<T0>, arg1: u64, arg2: u64) : &vector<u8> {
        &0x2::table::borrow<u64, Square>(&arg0.squares, key(arg1, arg2)).image
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = AdminCap{id: 0x2::object::new(arg0)};
        0x2::transfer::public_transfer<AdminCap>(v0, 0x2::tx_context::sender(arg0));
    }

    public fun is_open<T0>(arg0: &Wall<T0>, arg1: u64, arg2: u64) : bool {
        if (arg1 <= arg0.ring) {
            if (arg2 < slots_in(arg1)) {
                !is_taken<T0>(arg0, arg1, arg2)
            } else {
                false
            }
        } else {
            false
        }
    }

    public fun is_paused<T0>(arg0: &Wall<T0>) : bool {
        arg0.paused
    }

    public fun is_taken<T0>(arg0: &Wall<T0>, arg1: u64, arg2: u64) : bool {
        if (arg1 <= 3) {
            if (arg2 < 1000) {
                0x2::table::contains<u64, Square>(&arg0.squares, key(arg1, arg2))
            } else {
                false
            }
        } else {
            false
        }
    }

    fun key(arg0: u64, arg1: u64) : u64 {
        arg0 * 1000 + arg1
    }

    public fun link<T0>(arg0: &Wall<T0>, arg1: u64, arg2: u64) : &vector<u8> {
        &0x2::table::borrow<u64, Square>(&arg0.squares, key(arg1, arg2)).link
    }

    public fun max_ring() : u64 {
        3
    }

    public fun owner<T0>(arg0: &Wall<T0>, arg1: u64, arg2: u64) : address {
        0x2::table::borrow<u64, Square>(&arg0.squares, key(arg1, arg2)).owner
    }

    public fun paid<T0>(arg0: &Wall<T0>, arg1: u64, arg2: u64) : u64 {
        0x2::table::borrow<u64, Square>(&arg0.squares, key(arg1, arg2)).paid
    }

    public fun price<T0>(arg0: &Wall<T0>) : u64 {
        arg0.price
    }

    public fun redraw<T0>(arg0: &mut Wall<T0>, arg1: u64, arg2: u64, arg3: vector<u8>, arg4: vector<u8>, arg5: &0x2::tx_context::TxContext) {
        assert!(arg0.version == 1, 6);
        check_art(&arg3, &arg4);
        let v0 = key(arg1, arg2);
        let v1 = if (arg1 <= 3) {
            if (arg2 < 1000) {
                0x2::table::contains<u64, Square>(&arg0.squares, v0)
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 9);
        let v2 = 0x2::table::borrow_mut<u64, Square>(&mut arg0.squares, v0);
        assert!(v2.owner == 0x2::tx_context::sender(arg5), 11);
        v2.image = arg3;
        v2.link = arg4;
        let v3 = SquareRedrawn{
            ring  : arg1,
            slot  : arg2,
            owner : 0x2::tx_context::sender(arg5),
        };
        0x2::event::emit<SquareRedrawn>(v3);
    }

    public fun ring<T0>(arg0: &Wall<T0>) : u64 {
        arg0.ring
    }

    public fun ring_taken<T0>(arg0: &Wall<T0>) : u64 {
        arg0.ring_taken
    }

    public fun safe_until<T0>(arg0: &Wall<T0>, arg1: u64, arg2: u64) : u64 {
        0x2::table::borrow<u64, Square>(&arg0.squares, key(arg1, arg2)).since_ms + 86400000
    }

    public fun set_paused<T0>(arg0: &AdminCap, arg1: &mut Wall<T0>, arg2: bool) {
        assert!(arg1.version == 1, 6);
        arg1.paused = arg2;
    }

    public fun set_price<T0>(arg0: &AdminCap, arg1: &mut Wall<T0>, arg2: u64) {
        assert!(arg1.version == 1, 6);
        assert!(arg2 > 0, 13);
        assert!(arg2 != arg1.price, 8);
        let v0 = PriceChanged{
            old_price : arg1.price,
            new_price : arg2,
        };
        0x2::event::emit<PriceChanged>(v0);
        arg1.price = arg2;
    }

    public fun set_step<T0>(arg0: &AdminCap, arg1: &mut Wall<T0>, arg2: u64) {
        assert!(arg1.version == 1, 6);
        assert!(arg2 > 0 && arg2 <= 10000, 14);
        arg1.step_bps = arg2;
    }

    fun slots_in(arg0: u64) : u64 {
        if (arg0 == 0) {
            3 * 3
        } else {
            (extent(arg0) - 1) * 4
        }
    }

    public fun squares_in(arg0: u64) : u64 {
        slots_in(arg0)
    }

    public fun step_bps<T0>(arg0: &Wall<T0>) : u64 {
        arg0.step_bps
    }

    public fun take_over<T0>(arg0: &mut Wall<T0>, arg1: &mut 0x2::coin_registry::Currency<T0>, arg2: u64, arg3: u64, arg4: vector<u8>, arg5: vector<u8>, arg6: 0x2::coin::Coin<T0>, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        check_open<T0>(arg0, arg1);
        check_art(&arg4, &arg5);
        let v0 = key(arg2, arg3);
        let v1 = if (arg2 <= 3) {
            if (arg3 < 1000) {
                0x2::table::contains<u64, Square>(&arg0.squares, v0)
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 9);
        let v2 = 0x2::clock::timestamp_ms(arg7);
        let v3 = 0x2::table::borrow_mut<u64, Square>(&mut arg0.squares, v0);
        assert!(v2 >= v3.since_ms + 86400000, 10);
        let v4 = v3.paid;
        let v5 = v4 * 2;
        assert!(0x2::coin::value<T0>(&arg6) == v5, 3);
        let v6 = v3.owner;
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::split<T0>(&mut arg6, v4, arg8), v6);
        0x2::coin_registry::burn<T0>(arg1, arg6);
        v3.owner = 0x2::tx_context::sender(arg8);
        v3.paid = v5;
        v3.since_ms = v2;
        v3.image = arg4;
        v3.link = arg5;
        arg0.takeovers = arg0.takeovers + 1;
        arg0.burned = arg0.burned + v4;
        let v7 = SquareTakenOver{
            ring     : arg2,
            slot     : arg3,
            from     : v6,
            to       : 0x2::tx_context::sender(arg8),
            paid     : v5,
            refunded : v4,
            burned   : v4,
        };
        0x2::event::emit<SquareTakenOver>(v7);
    }

    public fun taken<T0>(arg0: &Wall<T0>) : u64 {
        arg0.taken
    }

    public fun takeover_price<T0>(arg0: &Wall<T0>, arg1: u64, arg2: u64) : u64 {
        0x2::table::borrow<u64, Square>(&arg0.squares, key(arg1, arg2)).paid * 2
    }

    public fun takeovers<T0>(arg0: &Wall<T0>) : u64 {
        arg0.takeovers
    }

    public fun wipe<T0>(arg0: &AdminCap, arg1: &mut Wall<T0>, arg2: u64, arg3: u64) {
        assert!(arg1.version == 1, 6);
        let v0 = key(arg2, arg3);
        let v1 = if (arg2 <= 3) {
            if (arg3 < 1000) {
                0x2::table::contains<u64, Square>(&arg1.squares, v0)
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 9);
        let v2 = 0x2::table::borrow_mut<u64, Square>(&mut arg1.squares, v0);
        v2.image = b"";
        v2.link = b"";
        let v3 = SquareWiped{
            ring  : arg2,
            slot  : arg3,
            owner : v2.owner,
        };
        0x2::event::emit<SquareWiped>(v3);
    }

    // decompiled from Move bytecode v7
}

