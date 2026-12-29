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

    struct Deed has key {
        id: 0x2::object::UID,
        wall: 0x2::object::ID,
        ring: u64,
        slot: u64,
        number: u64,
    }

    struct Info has store {
        deed: 0x1::option::Option<0x2::object::ID>,
        owners: u64,
        burned: u64,
        ask: u64,
        rent_per_day: u64,
        backfilled: bool,
    }

    struct Rental<phantom T0> has store {
        renter: address,
        start_ms: u64,
        end_ms: u64,
        total: u64,
        settled: u64,
        escrow: 0x2::balance::Balance<T0>,
        owner_image: vector<u8>,
        owner_link: vector<u8>,
    }

    struct Bundle {
        wall: 0x2::object::ID,
        left: u64,
        off_bps: u64,
    }

    struct Bulk has drop, store {
        mins: vector<u64>,
        bps: vector<u64>,
    }

    struct Stats has store {
        sales: u64,
        sale_burned: u64,
        rentals: u64,
        rent_burned: u64,
    }

    struct InfoKey has copy, drop, store {
        pos0: u64,
    }

    struct RentKey has copy, drop, store {
        pos0: u64,
    }

    struct StatsKey has copy, drop, store {
        dummy_field: bool,
    }

    struct SaleBurnKey has copy, drop, store {
        dummy_field: bool,
    }

    struct BulkKey has copy, drop, store {
        dummy_field: bool,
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

    struct SquareListed has copy, drop {
        ring: u64,
        slot: u64,
        owner: address,
        price: u64,
    }

    struct SquareSold has copy, drop {
        ring: u64,
        slot: u64,
        from: address,
        to: address,
        price: u64,
        burned: u64,
    }

    struct SaleBurnChanged has copy, drop {
        old_bps: u64,
        new_bps: u64,
    }

    struct TakeoverPriceLowered has copy, drop {
        ring: u64,
        slot: u64,
        old_price: u64,
        new_price: u64,
    }

    struct RentPriceSet has copy, drop {
        ring: u64,
        slot: u64,
        owner: address,
        per_day: u64,
    }

    struct SquareRented has copy, drop {
        ring: u64,
        slot: u64,
        owner: address,
        renter: address,
        days: u64,
        paid: u64,
        until_ms: u64,
    }

    struct RentPaid has copy, drop {
        ring: u64,
        slot: u64,
        renter: address,
        to_owner: u64,
        burned: u64,
        refunded: u64,
        ended: bool,
    }

    struct BulkChanged has copy, drop {
        mins: vector<u64>,
        bps: vector<u64>,
    }

    struct DeedMinted has copy, drop {
        ring: u64,
        slot: u64,
        owner: address,
        deed: 0x2::object::ID,
        number: u64,
    }

    public fun ask<T0>(arg0: &Wall<T0>, arg1: u64, arg2: u64) : u64 {
        let v0 = InfoKey{pos0: key(arg1, arg2)};
        if (0x2::dynamic_field::exists<InfoKey>(&arg0.id, v0)) {
            0x2::dynamic_field::borrow<InfoKey, Info>(&arg0.id, v0).ask
        } else {
            0
        }
    }

    public fun backfill<T0>(arg0: &AdminCap, arg1: &mut Wall<T0>, arg2: vector<u64>, arg3: vector<u64>, arg4: vector<u64>) {
        assert!(arg1.version == 2, 6);
        let v0 = 0x1::vector::length<u64>(&arg2);
        assert!(0x1::vector::length<u64>(&arg3) == v0 && 0x1::vector::length<u64>(&arg4) == v0, 22);
        let v1 = 0;
        while (v1 < v0) {
            let v2 = *0x1::vector::borrow<u64>(&arg2, v1);
            assert!(0x2::table::contains<u64, Square>(&arg1.squares, v2), 9);
            let v3 = &mut arg1.id;
            let v4 = info_mut(v3, v2);
            assert!(!v4.backfilled, 23);
            v4.backfilled = true;
            v4.burned = v4.burned + *0x1::vector::borrow<u64>(&arg3, v1);
            v4.owners = v4.owners + *0x1::vector::borrow<u64>(&arg4, v1);
            v1 = v1 + 1;
        };
    }

    public fun bulk_off_bps<T0>(arg0: &Wall<T0>, arg1: u64) : u64 {
        let (v0, v1) = bulk_steps<T0>(arg0);
        let v2 = v1;
        let v3 = v0;
        let v4 = 0;
        let v5 = 0;
        while (v5 < 0x1::vector::length<u64>(&v3)) {
            if (arg1 >= *0x1::vector::borrow<u64>(&v3, v5)) {
                v4 = *0x1::vector::borrow<u64>(&v2, v5);
            };
            v5 = v5 + 1;
        };
        v4
    }

    public fun bulk_steps<T0>(arg0: &Wall<T0>) : (vector<u64>, vector<u64>) {
        let v0 = BulkKey{dummy_field: false};
        if (0x2::dynamic_field::exists<BulkKey>(&arg0.id, v0)) {
            let v3 = BulkKey{dummy_field: false};
            let v4 = 0x2::dynamic_field::borrow<BulkKey, Bulk>(&arg0.id, v3);
            (v4.mins, v4.bps)
        } else {
            (vector[5, 10, 20], vector[500, 1000, 1500])
        }
    }

    public fun bundle_left(arg0: &Bundle) : u64 {
        arg0.left
    }

    public fun bundle_off_bps(arg0: &Bundle) : u64 {
        arg0.off_bps
    }

    public fun burn_deed(arg0: Deed) {
        let Deed {
            id     : v0,
            wall   : _,
            ring   : _,
            slot   : _,
            number : _,
        } = arg0;
        0x2::object::delete(v0);
    }

    public fun burned<T0>(arg0: &Wall<T0>) : u64 {
        arg0.burned
    }

    public fun buy<T0>(arg0: &mut Wall<T0>, arg1: &mut 0x2::coin_registry::Currency<T0>, arg2: u64, arg3: u64, arg4: 0x2::coin::Coin<T0>, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        check_open<T0>(arg0, arg1);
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
        let v2 = &mut arg0.id;
        let v3 = info_mut(v2, v0).ask;
        assert!(v3 > 0, 15);
        assert!(0x2::coin::value<T0>(&arg4) == v3, 3);
        let v4 = 0x2::table::borrow_mut<u64, Square>(&mut arg0.squares, v0);
        let v5 = v4.owner;
        let v6 = RentKey{pos0: v0};
        let v7 = if (0x2::dynamic_field::exists<RentKey>(&arg0.id, v6)) {
            let v8 = &mut arg0.id;
            let (_, v10) = settle<T0>(v8, arg1, arg2, arg3, v5, 0x2::clock::timestamp_ms(arg5), false, arg6);
            v10
        } else {
            0
        };
        let v11 = (((v3 as u128) * (sale_burn_bps<T0>(arg0) as u128) / (10000 as u128)) as u64);
        0x2::coin_registry::burn<T0>(arg1, 0x2::coin::split<T0>(&mut arg4, v11, arg6));
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(arg4, v5);
        v4.owner = 0x2::tx_context::sender(arg6);
        if (v3 < v4.paid) {
            let v12 = TakeoverPriceLowered{
                ring      : arg2,
                slot      : arg3,
                old_price : v4.paid * 2,
                new_price : v3 * 2,
            };
            0x2::event::emit<TakeoverPriceLowered>(v12);
            v4.paid = v3;
        };
        let v13 = &mut arg0.id;
        let v14 = info_mut(v13, v0);
        v14.burned = v14.burned + v11 + v7;
        v14.ask = 0;
        v14.rent_per_day = 0;
        new_deed(v14, 0x2::object::uid_to_inner(&arg0.id), arg2, arg3, arg6);
        let v15 = &mut arg0.id;
        let v16 = stats_mut(v15);
        v16.sales = v16.sales + 1;
        v16.sale_burned = v16.sale_burned + v11;
        arg0.burned = arg0.burned + v11 + v7;
        let v17 = SquareSold{
            ring   : arg2,
            slot   : arg3,
            from   : v5,
            to     : 0x2::tx_context::sender(arg6),
            price  : v3,
            burned : v11,
        };
        0x2::event::emit<SquareSold>(v17);
    }

    fun check_art(arg0: &vector<u8>, arg1: &vector<u8>) {
        assert!(0x1::vector::length<u8>(arg0) <= 16000, 4);
        assert!(0x1::vector::length<u8>(arg1) <= 200, 7);
    }

    fun check_open<T0>(arg0: &Wall<T0>, arg1: &0x2::coin_registry::Currency<T0>) {
        assert!(arg0.version == 2, 6);
        assert!(!arg0.paused, 5);
        assert!(0x2::object::id<0x2::coin_registry::Currency<T0>>(arg1) == arg0.currency, 12);
    }

    public fun claim<T0>(arg0: &mut Wall<T0>, arg1: &mut 0x2::coin_registry::Currency<T0>, arg2: u64, arg3: u64, arg4: vector<u8>, arg5: vector<u8>, arg6: 0x2::coin::Coin<T0>, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        claim_at<T0>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, 0, arg8);
    }

    fun claim_at<T0>(arg0: &mut Wall<T0>, arg1: &mut 0x2::coin_registry::Currency<T0>, arg2: u64, arg3: u64, arg4: vector<u8>, arg5: vector<u8>, arg6: 0x2::coin::Coin<T0>, arg7: &0x2::clock::Clock, arg8: u64, arg9: &mut 0x2::tx_context::TxContext) {
        check_open<T0>(arg0, arg1);
        check_art(&arg4, &arg5);
        assert!(arg2 <= arg0.ring && arg3 < slots_in(arg2), 2);
        let v0 = key(arg2, arg3);
        assert!(!0x2::table::contains<u64, Square>(&arg0.squares, v0), 1);
        let v1 = 0x2::coin::value<T0>(&arg6);
        assert!(v1 == arg0.price - arg0.price * arg8 / 10000, 3);
        0x2::coin_registry::burn<T0>(arg1, arg6);
        let v2 = Square{
            owner    : 0x2::tx_context::sender(arg9),
            paid     : v1,
            since_ms : 0x2::clock::timestamp_ms(arg7),
            image    : arg4,
            link     : arg5,
        };
        0x2::table::add<u64, Square>(&mut arg0.squares, v0, v2);
        let v3 = &mut arg0.id;
        let v4 = info_mut(v3, v0);
        v4.burned = v4.burned + v1;
        new_deed(v4, 0x2::object::uid_to_inner(&arg0.id), arg2, arg3, arg9);
        arg0.taken = arg0.taken + 1;
        arg0.ring_taken = arg0.ring_taken + 1;
        arg0.burned = arg0.burned + v1;
        let v5 = SquareClaimed{
            ring   : arg2,
            slot   : arg3,
            owner  : 0x2::tx_context::sender(arg9),
            burned : v1,
            taken  : arg0.taken,
        };
        0x2::event::emit<SquareClaimed>(v5);
        if (arg0.ring_taken == slots_in(arg0.ring) && arg0.ring < 3) {
            arg0.ring = arg0.ring + 1;
            arg0.ring_taken = 0;
            let v6 = arg0.price * arg0.step_bps / 10000;
            let v7 = if (v6 == 0) {
                1
            } else {
                v6
            };
            arg0.price = v7;
            let v8 = RingOpened{
                ring    : arg0.ring,
                squares : slots_in(arg0.ring),
                price   : arg0.price,
            };
            0x2::event::emit<RingOpened>(v8);
        };
    }

    public fun claim_in<T0>(arg0: &mut Bundle, arg1: &mut Wall<T0>, arg2: &mut 0x2::coin_registry::Currency<T0>, arg3: u64, arg4: u64, arg5: vector<u8>, arg6: vector<u8>, arg7: 0x2::coin::Coin<T0>, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) {
        use_one<T0>(arg0, arg1);
        claim_at<T0>(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg0.off_bps, arg9);
    }

    fun close_rental<T0>(arg0: &mut 0x2::object::UID, arg1: &mut 0x2::coin_registry::Currency<T0>, arg2: u64, arg3: u64, arg4: address, arg5: u64, arg6: &mut 0x2::tx_context::TxContext) : (vector<u8>, vector<u8>, u64) {
        let (_, v1) = settle<T0>(arg0, arg1, arg2, arg3, arg4, arg5, true, arg6);
        let v2 = RentKey{pos0: key(arg2, arg3)};
        let Rental {
            renter      : _,
            start_ms    : _,
            end_ms      : _,
            total       : _,
            settled     : _,
            escrow      : v8,
            owner_image : v9,
            owner_link  : v10,
        } = 0x2::dynamic_field::remove<RentKey, Rental<T0>>(arg0, v2);
        0x2::balance::destroy_zero<T0>(v8);
        let v11 = stats_mut(arg0);
        v11.rent_burned = v11.rent_burned + v1;
        (v9, v10, v1)
    }

    public fun collect_rent<T0>(arg0: &mut Wall<T0>, arg1: &mut 0x2::coin_registry::Currency<T0>, arg2: u64, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.version == 2, 6);
        assert!(0x2::object::id<0x2::coin_registry::Currency<T0>>(arg1) == arg0.currency, 12);
        let v0 = key(arg2, arg3);
        let v1 = RentKey{pos0: v0};
        assert!(0x2::dynamic_field::exists<RentKey>(&arg0.id, v1), 18);
        let v2 = &mut arg0.id;
        let (_, v4) = settle<T0>(v2, arg1, arg2, arg3, 0x2::table::borrow<u64, Square>(&arg0.squares, v0).owner, 0x2::clock::timestamp_ms(arg4), false, arg5);
        note_rent_burn<T0>(arg0, v0, v4);
    }

    public fun create_wall<T0>(arg0: &AdminCap, arg1: &0x2::coin_registry::Currency<T0>, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(arg2 > 0, 13);
        let v0 = Wall<T0>{
            id         : 0x2::object::new(arg3),
            version    : 2,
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

    public fun deed_number(arg0: &Deed) : u64 {
        arg0.number
    }

    public fun deed_square(arg0: &Deed) : (u64, u64) {
        (arg0.ring, arg0.slot)
    }

    public fun end_rent<T0>(arg0: &mut Wall<T0>, arg1: &mut 0x2::coin_registry::Currency<T0>, arg2: u64, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.version == 2, 6);
        assert!(0x2::object::id<0x2::coin_registry::Currency<T0>>(arg1) == arg0.currency, 12);
        let v0 = key(arg2, arg3);
        let v1 = RentKey{pos0: v0};
        assert!(0x2::dynamic_field::exists<RentKey>(&arg0.id, v1), 18);
        let v2 = 0x2::clock::timestamp_ms(arg4);
        let v3 = RentKey{pos0: v0};
        assert!(v2 >= 0x2::dynamic_field::borrow<RentKey, Rental<T0>>(&arg0.id, v3).end_ms, 20);
        let v4 = &mut arg0.id;
        let (v5, v6, v7) = close_rental<T0>(v4, arg1, arg2, arg3, 0x2::table::borrow<u64, Square>(&arg0.squares, v0).owner, v2, arg5);
        let v8 = 0x2::table::borrow_mut<u64, Square>(&mut arg0.squares, v0);
        v8.image = v5;
        v8.link = v6;
        note_rent_burn<T0>(arg0, v0, v7);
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

    public fun finish_bundle(arg0: Bundle) {
        let Bundle {
            wall    : _,
            left    : v1,
            off_bps : _,
        } = arg0;
        assert!(v1 == 0, 27);
    }

    public fun hold_ms() : u64 {
        86400000
    }

    public fun image<T0>(arg0: &Wall<T0>, arg1: u64, arg2: u64) : &vector<u8> {
        &0x2::table::borrow<u64, Square>(&arg0.squares, key(arg1, arg2)).image
    }

    fun info_mut(arg0: &mut 0x2::object::UID, arg1: u64) : &mut Info {
        let v0 = InfoKey{pos0: arg1};
        if (!0x2::dynamic_field::exists<InfoKey>(arg0, v0)) {
            let v1 = InfoKey{pos0: arg1};
            let v2 = Info{
                deed         : 0x1::option::none<0x2::object::ID>(),
                owners       : 0,
                burned       : 0,
                ask          : 0,
                rent_per_day : 0,
                backfilled   : false,
            };
            0x2::dynamic_field::add<InfoKey, Info>(arg0, v1, v2);
        };
        let v3 = InfoKey{pos0: arg1};
        0x2::dynamic_field::borrow_mut<InfoKey, Info>(arg0, v3)
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = AdminCap{id: 0x2::object::new(arg0)};
        0x2::transfer::public_transfer<AdminCap>(v0, 0x2::tx_context::sender(arg0));
    }

    public fun is_current<T0>(arg0: &Wall<T0>, arg1: &Deed) : bool {
        let v0 = InfoKey{pos0: key(arg1.ring, arg1.slot)};
        if (arg1.wall == 0x2::object::uid_to_inner(&arg0.id)) {
            if (0x2::dynamic_field::exists<InfoKey>(&arg0.id, v0)) {
                0x2::dynamic_field::borrow<InfoKey, Info>(&arg0.id, v0).deed == 0x1::option::some<0x2::object::ID>(0x2::object::uid_to_inner(&arg1.id))
            } else {
                false
            }
        } else {
            false
        }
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

    public fun is_rented<T0>(arg0: &Wall<T0>, arg1: u64, arg2: u64) : bool {
        let v0 = RentKey{pos0: key(arg1, arg2)};
        0x2::dynamic_field::exists<RentKey>(&arg0.id, v0)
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

    public fun list<T0>(arg0: &mut Wall<T0>, arg1: u64, arg2: u64, arg3: u64, arg4: &0x2::tx_context::TxContext) {
        assert!(arg0.version == 2, 6);
        let v0 = &mut arg0.id;
        info_mut(v0, owned_key<T0>(arg0, arg1, arg2, arg4)).ask = arg3;
        let v1 = SquareListed{
            ring  : arg1,
            slot  : arg2,
            owner : 0x2::tx_context::sender(arg4),
            price : arg3,
        };
        0x2::event::emit<SquareListed>(v1);
    }

    public fun max_ring() : u64 {
        3
    }

    public fun migrate<T0>(arg0: &AdminCap, arg1: &mut Wall<T0>) {
        assert!(arg1.version < 2, 23);
        arg1.version = 2;
        let v0 = StatsKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<StatsKey>(&arg1.id, v0)) {
            let v1 = StatsKey{dummy_field: false};
            let v2 = Stats{
                sales       : 0,
                sale_burned : 0,
                rentals     : 0,
                rent_burned : 0,
            };
            0x2::dynamic_field::add<StatsKey, Stats>(&mut arg1.id, v1, v2);
        };
    }

    public fun mint_deed<T0>(arg0: &mut Wall<T0>, arg1: u64, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.version == 2, 6);
        let v0 = &mut arg0.id;
        let v1 = info_mut(v0, owned_key<T0>(arg0, arg1, arg2, arg3));
        assert!(0x1::option::is_none<0x2::object::ID>(&v1.deed), 21);
        if (v1.owners > 0) {
            v1.owners = v1.owners - 1;
        };
        new_deed(v1, 0x2::object::uid_to_inner(&arg0.id), arg1, arg2, arg3);
    }

    fun new_deed(arg0: &mut Info, arg1: 0x2::object::ID, arg2: u64, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) {
        arg0.owners = arg0.owners + 1;
        let v0 = Deed{
            id     : 0x2::object::new(arg4),
            wall   : arg1,
            ring   : arg2,
            slot   : arg3,
            number : arg0.owners,
        };
        let v1 = 0x2::object::uid_to_inner(&v0.id);
        arg0.deed = 0x1::option::some<0x2::object::ID>(v1);
        let v2 = DeedMinted{
            ring   : arg2,
            slot   : arg3,
            owner  : 0x2::tx_context::sender(arg4),
            deed   : v1,
            number : arg0.owners,
        };
        0x2::event::emit<DeedMinted>(v2);
        0x2::transfer::transfer<Deed>(v0, 0x2::tx_context::sender(arg4));
    }

    fun note_rent_burn<T0>(arg0: &mut Wall<T0>, arg1: u64, arg2: u64) {
        if (arg2 == 0) {
            return
        };
        let v0 = &mut arg0.id;
        let v1 = info_mut(v0, arg1);
        v1.burned = v1.burned + arg2;
        arg0.burned = arg0.burned + arg2;
    }

    fun owned_key<T0>(arg0: &Wall<T0>, arg1: u64, arg2: u64, arg3: &0x2::tx_context::TxContext) : u64 {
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
        assert!(0x2::table::borrow<u64, Square>(&arg0.squares, v0).owner == 0x2::tx_context::sender(arg3), 11);
        v0
    }

    public fun owner<T0>(arg0: &Wall<T0>, arg1: u64, arg2: u64) : address {
        0x2::table::borrow<u64, Square>(&arg0.squares, key(arg1, arg2)).owner
    }

    public fun owners<T0>(arg0: &Wall<T0>, arg1: u64, arg2: u64) : u64 {
        let v0 = InfoKey{pos0: key(arg1, arg2)};
        if (0x2::dynamic_field::exists<InfoKey>(&arg0.id, v0)) {
            0x2::dynamic_field::borrow<InfoKey, Info>(&arg0.id, v0).owners
        } else {
            0
        }
    }

    public fun paid<T0>(arg0: &Wall<T0>, arg1: u64, arg2: u64) : u64 {
        0x2::table::borrow<u64, Square>(&arg0.squares, key(arg1, arg2)).paid
    }

    public fun price<T0>(arg0: &Wall<T0>) : u64 {
        arg0.price
    }

    public fun redraw<T0>(arg0: &mut Wall<T0>, arg1: u64, arg2: u64, arg3: vector<u8>, arg4: vector<u8>, arg5: &0x2::tx_context::TxContext) {
        assert!(arg0.version == 2, 6);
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
        let v3 = RentKey{pos0: v0};
        if (0x2::dynamic_field::exists<RentKey>(&arg0.id, v3)) {
            let v4 = RentKey{pos0: v0};
            assert!(0x2::dynamic_field::borrow<RentKey, Rental<T0>>(&arg0.id, v4).renter == 0x2::tx_context::sender(arg5), 17);
        } else {
            assert!(v2.owner == 0x2::tx_context::sender(arg5), 11);
        };
        v2.image = arg3;
        v2.link = arg4;
        let v5 = SquareRedrawn{
            ring  : arg1,
            slot  : arg2,
            owner : 0x2::tx_context::sender(arg5),
        };
        0x2::event::emit<SquareRedrawn>(v5);
    }

    public fun rent<T0>(arg0: &mut Wall<T0>, arg1: &mut 0x2::coin_registry::Currency<T0>, arg2: u64, arg3: u64, arg4: u64, arg5: vector<u8>, arg6: vector<u8>, arg7: 0x2::coin::Coin<T0>, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) {
        check_open<T0>(arg0, arg1);
        check_art(&arg5, &arg6);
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
        assert!(arg4 >= 1 && arg4 <= 30, 19);
        let v2 = 0x2::clock::timestamp_ms(arg8);
        let v3 = 0x2::table::borrow<u64, Square>(&arg0.squares, v0).owner;
        let v4 = 0;
        let v5 = RentKey{pos0: v0};
        if (0x2::dynamic_field::exists<RentKey>(&arg0.id, v5)) {
            let v6 = RentKey{pos0: v0};
            assert!(v2 >= 0x2::dynamic_field::borrow<RentKey, Rental<T0>>(&arg0.id, v6).end_ms, 17);
            let v7 = &mut arg0.id;
            let (v8, v9, v10) = close_rental<T0>(v7, arg1, arg2, arg3, v3, v2, arg9);
            let v11 = 0x2::table::borrow_mut<u64, Square>(&mut arg0.squares, v0);
            v11.image = v8;
            v11.link = v9;
            v4 = v10;
        };
        let v12 = &mut arg0.id;
        let v13 = info_mut(v12, v0).rent_per_day;
        assert!(v13 > 0, 16);
        let v14 = v13 * arg4;
        assert!(0x2::coin::value<T0>(&arg7) == v14, 3);
        let v15 = 0x2::table::borrow_mut<u64, Square>(&mut arg0.squares, v0);
        let v16 = v2 + arg4 * 86400000;
        let v17 = RentKey{pos0: v0};
        let v18 = Rental<T0>{
            renter      : 0x2::tx_context::sender(arg9),
            start_ms    : v2,
            end_ms      : v16,
            total       : v14,
            settled     : 0,
            escrow      : 0x2::coin::into_balance<T0>(arg7),
            owner_image : v15.image,
            owner_link  : v15.link,
        };
        0x2::dynamic_field::add<RentKey, Rental<T0>>(&mut arg0.id, v17, v18);
        v15.image = arg5;
        v15.link = arg6;
        if (v4 > 0) {
            let v19 = &mut arg0.id;
            let v20 = info_mut(v19, v0);
            v20.burned = v20.burned + v4;
            arg0.burned = arg0.burned + v4;
        };
        let v21 = &mut arg0.id;
        let v22 = stats_mut(v21);
        v22.rentals = v22.rentals + 1;
        let v23 = SquareRented{
            ring     : arg2,
            slot     : arg3,
            owner    : v3,
            renter   : 0x2::tx_context::sender(arg9),
            days     : arg4,
            paid     : v14,
            until_ms : v16,
        };
        0x2::event::emit<SquareRented>(v23);
    }

    public fun rent_per_day<T0>(arg0: &Wall<T0>, arg1: u64, arg2: u64) : u64 {
        let v0 = InfoKey{pos0: key(arg1, arg2)};
        if (0x2::dynamic_field::exists<InfoKey>(&arg0.id, v0)) {
            0x2::dynamic_field::borrow<InfoKey, Info>(&arg0.id, v0).rent_per_day
        } else {
            0
        }
    }

    public fun rent_waiting<T0>(arg0: &Wall<T0>, arg1: u64, arg2: u64) : u64 {
        let v0 = RentKey{pos0: key(arg1, arg2)};
        0x2::balance::value<T0>(&0x2::dynamic_field::borrow<RentKey, Rental<T0>>(&arg0.id, v0).escrow)
    }

    public fun rented_until<T0>(arg0: &Wall<T0>, arg1: u64, arg2: u64) : u64 {
        let v0 = RentKey{pos0: key(arg1, arg2)};
        0x2::dynamic_field::borrow<RentKey, Rental<T0>>(&arg0.id, v0).end_ms
    }

    public fun renter<T0>(arg0: &Wall<T0>, arg1: u64, arg2: u64) : address {
        let v0 = RentKey{pos0: key(arg1, arg2)};
        0x2::dynamic_field::borrow<RentKey, Rental<T0>>(&arg0.id, v0).renter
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

    public fun sale_burn_bps<T0>(arg0: &Wall<T0>) : u64 {
        let v0 = SaleBurnKey{dummy_field: false};
        if (0x2::dynamic_field::exists<SaleBurnKey>(&arg0.id, v0)) {
            let v2 = SaleBurnKey{dummy_field: false};
            *0x2::dynamic_field::borrow<SaleBurnKey, u64>(&arg0.id, v2)
        } else {
            500
        }
    }

    public fun sales<T0>(arg0: &Wall<T0>) : u64 {
        let v0 = StatsKey{dummy_field: false};
        if (0x2::dynamic_field::exists<StatsKey>(&arg0.id, v0)) {
            let v2 = StatsKey{dummy_field: false};
            0x2::dynamic_field::borrow<StatsKey, Stats>(&arg0.id, v2).sales
        } else {
            0
        }
    }

    public fun set_bulk<T0>(arg0: &AdminCap, arg1: &mut Wall<T0>, arg2: vector<u64>, arg3: vector<u64>) {
        assert!(arg1.version == 2, 6);
        let v0 = 0x1::vector::length<u64>(&arg2);
        assert!(v0 == 0x1::vector::length<u64>(&arg3) && v0 <= 8, 22);
        let v1 = 0;
        while (v1 < v0) {
            let v2 = if (*0x1::vector::borrow<u64>(&arg2, v1) >= 2) {
                if (*0x1::vector::borrow<u64>(&arg3, v1) > 0) {
                    *0x1::vector::borrow<u64>(&arg3, v1) <= 2000
                } else {
                    false
                }
            } else {
                false
            };
            assert!(v2, 24);
            if (v1 > 0) {
                assert!(*0x1::vector::borrow<u64>(&arg2, v1) > *0x1::vector::borrow<u64>(&arg2, v1 - 1) && *0x1::vector::borrow<u64>(&arg3, v1) >= *0x1::vector::borrow<u64>(&arg3, v1 - 1), 22);
            };
            v1 = v1 + 1;
        };
        let v3 = BulkKey{dummy_field: false};
        if (0x2::dynamic_field::exists<BulkKey>(&arg1.id, v3)) {
            let v4 = BulkKey{dummy_field: false};
            0x2::dynamic_field::remove<BulkKey, Bulk>(&mut arg1.id, v4);
        };
        let v5 = BulkKey{dummy_field: false};
        let v6 = Bulk{
            mins : arg2,
            bps  : arg3,
        };
        0x2::dynamic_field::add<BulkKey, Bulk>(&mut arg1.id, v5, v6);
        let v7 = BulkChanged{
            mins : arg2,
            bps  : arg3,
        };
        0x2::event::emit<BulkChanged>(v7);
    }

    public fun set_paused<T0>(arg0: &AdminCap, arg1: &mut Wall<T0>, arg2: bool) {
        assert!(arg1.version == 2, 6);
        arg1.paused = arg2;
    }

    public fun set_price<T0>(arg0: &AdminCap, arg1: &mut Wall<T0>, arg2: u64) {
        assert!(arg1.version == 2, 6);
        assert!(arg2 > 0, 13);
        assert!(arg2 != arg1.price, 8);
        let v0 = PriceChanged{
            old_price : arg1.price,
            new_price : arg2,
        };
        0x2::event::emit<PriceChanged>(v0);
        arg1.price = arg2;
    }

    public fun set_rent<T0>(arg0: &mut Wall<T0>, arg1: u64, arg2: u64, arg3: u64, arg4: &0x2::tx_context::TxContext) {
        assert!(arg0.version == 2, 6);
        let v0 = &mut arg0.id;
        info_mut(v0, owned_key<T0>(arg0, arg1, arg2, arg4)).rent_per_day = arg3;
        let v1 = RentPriceSet{
            ring    : arg1,
            slot    : arg2,
            owner   : 0x2::tx_context::sender(arg4),
            per_day : arg3,
        };
        0x2::event::emit<RentPriceSet>(v1);
    }

    public fun set_sale_burn<T0>(arg0: &AdminCap, arg1: &mut Wall<T0>, arg2: u64) {
        assert!(arg1.version == 2, 6);
        assert!(arg2 <= 1000, 24);
        let v0 = sale_burn_bps<T0>(arg1);
        assert!(arg2 != v0, 8);
        let v1 = SaleBurnKey{dummy_field: false};
        if (0x2::dynamic_field::exists<SaleBurnKey>(&arg1.id, v1)) {
            let v2 = SaleBurnKey{dummy_field: false};
            *0x2::dynamic_field::borrow_mut<SaleBurnKey, u64>(&mut arg1.id, v2) = arg2;
        } else {
            let v3 = SaleBurnKey{dummy_field: false};
            0x2::dynamic_field::add<SaleBurnKey, u64>(&mut arg1.id, v3, arg2);
        };
        let v4 = SaleBurnChanged{
            old_bps : v0,
            new_bps : arg2,
        };
        0x2::event::emit<SaleBurnChanged>(v4);
    }

    public fun set_step<T0>(arg0: &AdminCap, arg1: &mut Wall<T0>, arg2: u64) {
        assert!(arg1.version == 2, 6);
        assert!(arg2 > 0 && arg2 <= 10000, 14);
        arg1.step_bps = arg2;
    }

    fun settle<T0>(arg0: &mut 0x2::object::UID, arg1: &mut 0x2::coin_registry::Currency<T0>, arg2: u64, arg3: u64, arg4: address, arg5: u64, arg6: bool, arg7: &mut 0x2::tx_context::TxContext) : (u64, u64) {
        let v0 = RentKey{pos0: key(arg2, arg3)};
        let v1 = 0x2::dynamic_field::borrow_mut<RentKey, Rental<T0>>(arg0, v0);
        let v2 = v1.end_ms - v1.start_ms;
        let v3 = if (arg5 >= v1.end_ms) {
            v2
        } else {
            arg5 - v1.start_ms
        };
        let v4 = (((v1.total as u128) * (v3 as u128) / (v2 as u128)) as u64);
        let v5 = v4 - v1.settled;
        v1.settled = v4;
        let v6 = (((v5 as u128) * (500 as u128) / (10000 as u128)) as u64);
        let v7 = v5 - v6;
        if (v6 > 0) {
            0x2::coin_registry::burn<T0>(arg1, 0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut v1.escrow, v6), arg7));
        };
        if (v7 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut v1.escrow, v7), arg7), arg4);
        };
        let v8 = if (arg6) {
            0x2::balance::value<T0>(&v1.escrow)
        } else {
            0
        };
        if (v8 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(0x2::balance::withdraw_all<T0>(&mut v1.escrow), arg7), v1.renter);
        };
        if (v5 > 0 || arg6) {
            let v9 = RentPaid{
                ring     : arg2,
                slot     : arg3,
                renter   : v1.renter,
                to_owner : v7,
                burned   : v6,
                refunded : v8,
                ended    : arg6,
            };
            0x2::event::emit<RentPaid>(v9);
        };
        (v7, v6)
    }

    public fun setup_display(arg0: &AdminCap, arg1: &mut 0x2::display_registry::DisplayRegistry, arg2: vector<u8>, arg3: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::display_registry::new<Deed>(arg1, 0x1::internal::permit<Deed>(), arg3);
        let v2 = v1;
        let v3 = v0;
        let v4 = 0x1::string::utf8(arg2);
        0x1::string::append(&mut v4, 0x1::string::utf8(b"{id}.png"));
        0x2::display_registry::set<Deed>(&mut v3, &v2, 0x1::string::utf8(b"name"), 0x1::string::utf8(b"The Wall: ring {ring}, square {slot}"));
        0x2::display_registry::set<Deed>(&mut v3, &v2, 0x1::string::utf8(b"description"), 0x1::string::utf8(b"Deed number {number} for a square on The Wall. The wall says who owns a square now; check it at the link."));
        0x2::display_registry::set<Deed>(&mut v3, &v2, 0x1::string::utf8(b"image_url"), v4);
        0x2::display_registry::set<Deed>(&mut v3, &v2, 0x1::string::utf8(b"link"), 0x1::string::utf8(b"https://justonesui.com/wall"));
        0x2::display_registry::set<Deed>(&mut v3, &v2, 0x1::string::utf8(b"project_url"), 0x1::string::utf8(b"https://justonesui.com"));
        0x2::display_registry::share<Deed>(v3);
        0x2::transfer::public_transfer<0x2::display_registry::DisplayCap<Deed>>(v2, 0x2::tx_context::sender(arg3));
    }

    fun slots_in(arg0: u64) : u64 {
        if (arg0 == 0) {
            3 * 3
        } else {
            (extent(arg0) - 1) * 4
        }
    }

    public fun square_burned<T0>(arg0: &Wall<T0>, arg1: u64, arg2: u64) : u64 {
        let v0 = InfoKey{pos0: key(arg1, arg2)};
        if (0x2::dynamic_field::exists<InfoKey>(&arg0.id, v0)) {
            0x2::dynamic_field::borrow<InfoKey, Info>(&arg0.id, v0).burned
        } else {
            0
        }
    }

    public fun squares_in(arg0: u64) : u64 {
        slots_in(arg0)
    }

    public fun start_bundle<T0>(arg0: &Wall<T0>, arg1: u64) : Bundle {
        assert!(arg0.version == 2, 6);
        Bundle{
            wall    : 0x2::object::uid_to_inner(&arg0.id),
            left    : arg1,
            off_bps : bulk_off_bps<T0>(arg0, arg1),
        }
    }

    fun stats_mut(arg0: &mut 0x2::object::UID) : &mut Stats {
        let v0 = StatsKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<StatsKey>(arg0, v0)) {
            let v1 = StatsKey{dummy_field: false};
            let v2 = Stats{
                sales       : 0,
                sale_burned : 0,
                rentals     : 0,
                rent_burned : 0,
            };
            0x2::dynamic_field::add<StatsKey, Stats>(arg0, v1, v2);
        };
        let v3 = StatsKey{dummy_field: false};
        0x2::dynamic_field::borrow_mut<StatsKey, Stats>(arg0, v3)
    }

    public fun step_bps<T0>(arg0: &Wall<T0>) : u64 {
        arg0.step_bps
    }

    public fun take_over<T0>(arg0: &mut Wall<T0>, arg1: &mut 0x2::coin_registry::Currency<T0>, arg2: u64, arg3: u64, arg4: vector<u8>, arg5: vector<u8>, arg6: 0x2::coin::Coin<T0>, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        take_over_at<T0>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, 0, arg8);
    }

    fun take_over_at<T0>(arg0: &mut Wall<T0>, arg1: &mut 0x2::coin_registry::Currency<T0>, arg2: u64, arg3: u64, arg4: vector<u8>, arg5: vector<u8>, arg6: 0x2::coin::Coin<T0>, arg7: &0x2::clock::Clock, arg8: u64, arg9: &mut 0x2::tx_context::TxContext) {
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
        let v5 = v4 * 2 * arg8 / 10000;
        let v6 = v4 * 2 - v5;
        let v7 = v4 - v5;
        assert!(0x2::coin::value<T0>(&arg6) == v6, 3);
        let v8 = v3.owner;
        let v9 = RentKey{pos0: v0};
        let v10 = if (0x2::dynamic_field::exists<RentKey>(&arg0.id, v9)) {
            let v11 = &mut arg0.id;
            let (_, _, v14) = close_rental<T0>(v11, arg1, arg2, arg3, v8, v2, arg9);
            v14
        } else {
            0
        };
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::split<T0>(&mut arg6, v4, arg9), v8);
        0x2::coin_registry::burn<T0>(arg1, arg6);
        v3.owner = 0x2::tx_context::sender(arg9);
        v3.paid = v6;
        v3.since_ms = v2;
        v3.image = arg4;
        v3.link = arg5;
        let v15 = &mut arg0.id;
        let v16 = info_mut(v15, v0);
        v16.burned = v16.burned + v7 + v10;
        v16.ask = 0;
        v16.rent_per_day = 0;
        new_deed(v16, 0x2::object::uid_to_inner(&arg0.id), arg2, arg3, arg9);
        arg0.takeovers = arg0.takeovers + 1;
        arg0.burned = arg0.burned + v7 + v10;
        let v17 = SquareTakenOver{
            ring     : arg2,
            slot     : arg3,
            from     : v8,
            to       : 0x2::tx_context::sender(arg9),
            paid     : v6,
            refunded : v4,
            burned   : v7,
        };
        0x2::event::emit<SquareTakenOver>(v17);
    }

    public fun take_over_in<T0>(arg0: &mut Bundle, arg1: &mut Wall<T0>, arg2: &mut 0x2::coin_registry::Currency<T0>, arg3: u64, arg4: u64, arg5: vector<u8>, arg6: vector<u8>, arg7: 0x2::coin::Coin<T0>, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) {
        use_one<T0>(arg0, arg1);
        take_over_at<T0>(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg0.off_bps, arg9);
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

    fun use_one<T0>(arg0: &mut Bundle, arg1: &Wall<T0>) {
        assert!(arg0.wall == 0x2::object::uid_to_inner(&arg1.id), 25);
        assert!(arg0.left > 0, 26);
        arg0.left = arg0.left - 1;
    }

    public fun version<T0>(arg0: &Wall<T0>) : u64 {
        arg0.version
    }

    public fun wipe<T0>(arg0: &AdminCap, arg1: &mut Wall<T0>, arg2: u64, arg3: u64) {
        assert!(arg1.version == 2, 6);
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

