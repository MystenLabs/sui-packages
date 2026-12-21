module 0x32dbc1d663ebe44154a11109c10a906ffd4c27e07137ff70d515a7280a635db3::dual {
    struct Plan has copy, drop, store {
        generation: u64,
        serial: u64,
        revision: u64,
        price: u64,
        fixed: bool,
        evidence: address,
        expiry: u64,
        approved: bool,
    }

    struct Member has copy, drop, store {
        root: address,
        recipient: 0x1::option::Option<address>,
        until: u64,
    }

    struct Nomination has copy, drop, store {
        member: Member,
        generation: u64,
        serial: u64,
    }

    struct Market has key {
        id: 0x2::object::UID,
        accepted: vector<u8>,
        paused: bool,
        generation: u64,
        serial: u64,
        consents: u8,
        resume_until: u64,
        plans: 0x2::table::Table<0x2::object::ID, Plan>,
        admitted: 0x2::table::Table<0x2::object::ID, bool>,
        pending: 0x2::table::Table<address, Nomination>,
        members: 0x2::table::Table<address, Member>,
    }

    struct Listing<T0: store + key> has key {
        id: 0x2::object::UID,
        market: 0x2::object::ID,
        item: T0,
        price: u64,
        fixed: bool,
        revision: u64,
        evidence: address,
    }

    struct Sale has copy, drop {
        market: 0x2::object::ID,
        listing: 0x2::object::ID,
        original: 0x2::object::ID,
        revision: u64,
        buyer: address,
        price: u64,
        recipient: 0x1::option::Option<address>,
        commission: u64,
        treasury: u64,
        fund: u64,
        each_developer: u64,
    }

    struct Decision has copy, drop {
        market: 0x2::object::ID,
        original: 0x2::object::ID,
        serial: u64,
        approved: bool,
        revision: u64,
        price: u64,
    }

    struct Status has copy, drop {
        market: 0x2::object::ID,
        paused: bool,
        generation: u64,
    }

    struct Payout has copy, drop {
        listing: 0x2::object::ID,
        recipient: address,
        amount: u64,
        leg: u8,
    }

    public fun approve(arg0: &mut Market, arg1: 0x2::object::ID, arg2: u64, arg3: u64, arg4: u64, arg5: bool, arg6: address, arg7: u64, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) {
        owner(arg9);
        window(arg8, arg7);
        assert!(0x2::table::contains<0x2::object::ID, Plan>(&arg0.plans, arg1), 5);
        let v0 = 0x2::table::remove<0x2::object::ID, Plan>(&mut arg0.plans, arg1);
        assert!(!v0.approved, 10);
        let v1 = Plan{
            generation : arg0.generation,
            serial     : arg2,
            revision   : arg3,
            price      : arg4,
            fixed      : arg5,
            evidence   : arg6,
            expiry     : arg7,
            approved   : false,
        };
        assert!(v0 == v1, 3);
        v0.approved = true;
        0x2::table::add<0x2::object::ID, Plan>(&mut arg0.plans, arg1, v0);
        record(arg0, arg1, v0);
    }

    public fun buy<T0: store + key>(arg0: &mut Market, arg1: Listing<T0>, arg2: u64, arg3: u64, arg4: 0x2::coin::Coin<0x2::sui::SUI>, arg5: 0x1::option::Option<address>, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        assert!(!arg0.paused, 2);
        assert!(arg1.market == 0x2::object::id<Market>(arg0), 6);
        assert!(arg0.generation == arg2 && arg1.revision == arg3, 12);
        let v0 = 0x2::tx_context::sender(arg7);
        assert!(0x2::table::contains<address, Member>(&arg0.members, v0), 8);
        let v1 = *0x2::table::borrow<address, Member>(&arg0.members, v0);
        let v2 = *0x2::table::borrow<address, Member>(&arg0.members, v1.root);
        assert!(v2.root == v1.root, 8);
        if (0x1::option::is_none<address>(&v1.recipient)) {
            assert!(v1.root == v0 && v1.until > 0x2::clock::timestamp_ms(arg6), 8);
            if (0x2::table::contains<address, Nomination>(&arg0.pending, v0)) {
                assert!(0x1::option::is_none<address>(&0x2::table::borrow<address, Nomination>(&arg0.pending, v0).member.recipient), 9);
            };
        };
        let v3 = v2.recipient;
        assert!(v1.recipient == v3 && arg5 == v3, 9);
        let v4 = 0x2::object::id<Listing<T0>>(&arg1);
        let Listing {
            id       : v5,
            market   : _,
            item     : v7,
            price    : v8,
            fixed    : _,
            revision : _,
            evidence : _,
        } = arg1;
        let v12 = v7;
        assert!(0x2::coin::value<0x2::sui::SUI>(&arg4) == v8, 7);
        let v13 = v8 / 200;
        let v14 = 160 * v13;
        let v15 = 10 * v13;
        let v16 = if (0x1::option::is_some<address>(&v3)) {
            8 * v13
        } else {
            0
        };
        let v17 = if (0x1::option::is_some<address>(&v3)) {
            11 * v13
        } else {
            15 * v13
        };
        if (0x1::option::is_some<address>(&v3)) {
            let v18 = *0x1::option::borrow<address>(&v3);
            assert!(v18 != v0 && v18 != v1.root, 9);
            if (0x2::table::contains<address, Member>(&arg0.members, v18)) {
                assert!(0x2::table::borrow<address, Member>(&arg0.members, v18).root != v1.root, 9);
            };
            let v19 = &mut arg4;
            pay(v19, v16, v18, v4, 2, arg7);
        };
        let v20 = &mut arg4;
        pay(v20, v14, @0x6f1020c2fd6c91129f7cb5e0d651295e87f7245f96b7d090715c89b38197e77f, v4, 0, arg7);
        let v21 = &mut arg4;
        pay(v21, v15, @0x956624f2fbbdf16bb5e334b550efd975ff7677e34bbd4e18cb6f485756af6c08, v4, 1, arg7);
        let v22 = &mut arg4;
        pay(v22, v17, @0x18d72fc2a3df6d92d0806da3b04d92be056e2d6d35882a56c16ddb25f48d35d6, v4, 3, arg7);
        let v23 = &mut arg4;
        pay(v23, v17, @0xde00c55730739622b2f7acc92ca571d3c344b219e7c0d63a3660d58774c83f1, v4, 4, arg7);
        0x2::coin::destroy_zero<0x2::sui::SUI>(arg4);
        let v24 = 0x2::object::id<T0>(&v12);
        if (0x2::table::contains<0x2::object::ID, Plan>(&arg0.plans, v24)) {
            0x2::table::remove<0x2::object::ID, Plan>(&mut arg0.plans, v24);
        };
        let v25 = Sale{
            market         : 0x2::object::id<Market>(arg0),
            listing        : v4,
            original       : v24,
            revision       : arg3,
            buyer          : v0,
            price          : v8,
            recipient      : v3,
            commission     : v16,
            treasury       : v14,
            fund           : v15,
            each_developer : v17,
        };
        0x2::event::emit<Sale>(v25);
        0x2::object::delete(v5);
        0x2::transfer::public_transfer<T0>(v12, v0);
    }

    public fun cancel<T0: store + key>(arg0: &mut Market, arg1: Listing<T0>, arg2: &0x2::tx_context::TxContext) {
        owner(arg2);
        let Listing {
            id       : v0,
            market   : v1,
            item     : v2,
            price    : _,
            fixed    : _,
            revision : _,
            evidence : _,
        } = arg1;
        let v7 = v2;
        assert!(v1 == 0x2::object::id<Market>(arg0), 6);
        let v8 = 0x2::object::id<T0>(&v7);
        if (0x2::table::contains<0x2::object::ID, Plan>(&arg0.plans, v8)) {
            0x2::table::remove<0x2::object::ID, Plan>(&mut arg0.plans, v8);
        };
        0x2::object::delete(v0);
        0x2::transfer::public_transfer<T0>(v7, @0x485953e2eadf4aa02af950cf8e914fbd2b67523385e73c36118341459d8d45c4);
    }

    public fun confirm_member(arg0: &mut Market, arg1: address, arg2: address, arg3: 0x1::option::Option<address>, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        owner(arg7);
        assert!(0x2::table::contains<address, Nomination>(&arg0.pending, arg1), 5);
        let v0 = 0x2::table::remove<address, Nomination>(&mut arg0.pending, arg1);
        window(arg6, arg4);
        let v1 = if (v0.generation == arg0.generation) {
            if (v0.serial == arg5) {
                let v2 = Member{
                    root      : arg2,
                    recipient : arg3,
                    until     : arg4,
                };
                v0.member == v2
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 3);
        if (0x2::table::contains<address, Member>(&arg0.members, arg1)) {
            0x2::table::remove<address, Member>(&mut arg0.members, arg1);
        };
        0x2::table::add<address, Member>(&mut arg0.members, arg1, v0.member);
    }

    public fun confirm_payout(arg0: &mut Market, arg1: &0x2::tx_context::TxContext) {
        assert!(arg0.paused, 2);
        let v0 = 0x2::tx_context::sender(arg1);
        let v1 = if (v0 == @0x6f1020c2fd6c91129f7cb5e0d651295e87f7245f96b7d090715c89b38197e77f) {
            1
        } else if (v0 == @0x956624f2fbbdf16bb5e334b550efd975ff7677e34bbd4e18cb6f485756af6c08) {
            2
        } else if (v0 == @0x18d72fc2a3df6d92d0806da3b04d92be056e2d6d35882a56c16ddb25f48d35d6) {
            4
        } else {
            assert!(v0 == @0xde00c55730739622b2f7acc92ca571d3c344b219e7c0d63a3660d58774c83f1, 1);
            8
        };
        assert!(arg0.consents & v1 == 0, 10);
        arg0.consents = arg0.consents | v1;
    }

    fun consume(arg0: &mut Market, arg1: 0x2::object::ID, arg2: u64, arg3: u64, arg4: &0x2::clock::Clock) : Plan {
        assert!(0x2::table::contains<0x2::object::ID, Plan>(&arg0.plans, arg1), 5);
        let v0 = 0x2::table::remove<0x2::object::ID, Plan>(&mut arg0.plans, arg1);
        let v1 = if (v0.approved) {
            if (v0.serial == arg2) {
                v0.generation == arg0.generation
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 5);
        assert!(v0.revision == arg3, 12);
        window(arg4, v0.expiry);
        v0
    }

    fun create(arg0: vector<u8>, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = Market{
            id           : 0x2::object::new(arg1),
            accepted     : arg0,
            paused       : true,
            generation   : 1,
            serial       : 0,
            consents     : 0,
            resume_until : 0,
            plans        : 0x2::table::new<0x2::object::ID, Plan>(arg1),
            admitted     : 0x2::table::new<0x2::object::ID, bool>(arg1),
            pending      : 0x2::table::new<address, Nomination>(arg1),
            members      : 0x2::table::new<address, Member>(arg1),
        };
        0x2::transfer::share_object<Market>(v0);
    }

    public fun deposit<T0: store + key>(arg0: &mut Market, arg1: T0, arg2: u64, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        owner(arg4);
        let v0 = 0x2::object::id<T0>(&arg1);
        let v1 = 0x1::type_name::into_string(0x1::type_name::with_original_ids<T0>());
        assert!(0x1::ascii::as_bytes(&v1) == &arg0.accepted && !0x2::table::contains<0x2::object::ID, bool>(&arg0.admitted, v0), 6);
        let v2 = consume(arg0, v0, arg2, 0, arg3);
        0x2::table::add<0x2::object::ID, bool>(&mut arg0.admitted, v0, true);
        let v3 = Listing<T0>{
            id       : 0x2::object::new(arg4),
            market   : 0x2::object::id<Market>(arg0),
            item     : arg1,
            price    : v2.price,
            fixed    : v2.fixed,
            revision : 1,
            evidence : v2.evidence,
        };
        0x2::transfer::share_object<Listing<T0>>(v3);
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        owner(arg0);
        create(b"f6c6d439ea0da2f3e9ba79e4992a7a4c113215fbf54c442ac9020c315f953705::collection::NFT", arg0);
    }

    fun next(arg0: &mut Market) : u64 {
        arg0.serial = arg0.serial + 1;
        arg0.serial
    }

    public fun nominate(arg0: &mut Market, arg1: address, arg2: address, arg3: 0x1::option::Option<address>, arg4: u64, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) : u64 {
        owner(arg6);
        window(arg5, arg4);
        assert!(arg1 != @0x0 && arg2 != @0x0, 8);
        if (0x1::option::is_some<address>(&arg3)) {
            let v0 = *0x1::option::borrow<address>(&arg3);
            let v1 = if (v0 != @0x0) {
                if (v0 != arg1) {
                    v0 != arg2
                } else {
                    false
                }
            } else {
                false
            };
            assert!(v1, 9);
            if (0x2::table::contains<address, Member>(&arg0.members, v0)) {
                assert!(0x2::table::borrow<address, Member>(&arg0.members, v0).root != arg2, 9);
            };
        };
        if (arg1 != arg2) {
            assert!(0x2::table::contains<address, Member>(&arg0.members, arg2), 8);
            let v2 = 0x2::table::borrow<address, Member>(&arg0.members, arg2);
            let v3 = if (0x1::option::is_some<address>(&arg3)) {
                if (v2.root == arg2) {
                    v2.recipient == arg3
                } else {
                    false
                }
            } else {
                false
            };
            assert!(v3, 9);
        };
        if (0x2::table::contains<address, Member>(&arg0.members, arg1)) {
            let v4 = 0x2::table::borrow<address, Member>(&arg0.members, arg1);
            assert!(0x1::option::is_none<address>(&v4.recipient) && (0x1::option::is_some<address>(&arg3) || v4.until < arg4), 9);
        };
        if (0x2::table::contains<address, Nomination>(&arg0.pending, arg1)) {
            let v5 = 0x2::table::borrow<address, Nomination>(&arg0.pending, arg1);
            if (0x1::option::is_some<address>(&v5.member.recipient)) {
                assert!(v5.member.root == arg2 && v5.member.recipient == arg3, 9);
            };
        };
        let v6 = next(arg0);
        if (0x2::table::contains<address, Nomination>(&arg0.pending, arg1)) {
            0x2::table::remove<address, Nomination>(&mut arg0.pending, arg1);
        };
        let v7 = Member{
            root      : arg2,
            recipient : arg3,
            until     : arg4,
        };
        let v8 = Nomination{
            member     : v7,
            generation : arg0.generation,
            serial     : v6,
        };
        0x2::table::add<address, Nomination>(&mut arg0.pending, arg1, v8);
        v6
    }

    public fun open(arg0: &mut Market, arg1: u64, arg2: u64, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        owner(arg4);
        let v0 = if (arg0.paused) {
            if (arg1 == arg0.generation) {
                arg0.resume_until == arg2
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 3);
        window(arg3, arg2);
        assert!(arg0.consents == 15, 11);
        arg0.paused = false;
        arg0.resume_until = 0;
        let v1 = Status{
            market     : 0x2::object::id<Market>(arg0),
            paused     : false,
            generation : arg1,
        };
        0x2::event::emit<Status>(v1);
    }

    fun owner(arg0: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg0) == @0x485953e2eadf4aa02af950cf8e914fbd2b67523385e73c36118341459d8d45c4, 1);
    }

    public fun pause(arg0: &mut Market, arg1: &0x2::tx_context::TxContext) {
        owner(arg1);
        arg0.paused = true;
        arg0.generation = arg0.generation + 1;
        arg0.resume_until = 0;
        let v0 = Status{
            market     : 0x2::object::id<Market>(arg0),
            paused     : true,
            generation : arg0.generation,
        };
        0x2::event::emit<Status>(v0);
    }

    fun pay(arg0: &mut 0x2::coin::Coin<0x2::sui::SUI>, arg1: u64, arg2: address, arg3: 0x2::object::ID, arg4: u8, arg5: &mut 0x2::tx_context::TxContext) {
        0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::split<0x2::sui::SUI>(arg0, arg1, arg5), arg2);
        let v0 = Payout{
            listing   : arg3,
            recipient : arg2,
            amount    : arg1,
            leg       : arg4,
        };
        0x2::event::emit<Payout>(v0);
    }

    public fun propose(arg0: &mut Market, arg1: 0x2::object::ID, arg2: u64, arg3: u64, arg4: bool, arg5: address, arg6: u64, arg7: &0x2::clock::Clock, arg8: &0x2::tx_context::TxContext) : u64 {
        owner(arg8);
        window(arg7, arg6);
        let v0 = if (0x2::object::id_to_address(&arg1) != @0x0) {
            if (0x2::object::id_to_address(&arg1) != @0xd004b6085b247f51223ccccfa9a293496f1b0fe86ddfd3258632e7cc4df24ce0) {
                if (arg5 != @0x0) {
                    arg2 > 0 == 0x2::table::contains<0x2::object::ID, bool>(&arg0.admitted, arg1)
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 6);
        let v1 = if (arg3 > 0) {
            if (arg3 % 200 == 0) {
                !arg4 || arg3 == 25000000000
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 7);
        let v2 = next(arg0);
        let v3 = Plan{
            generation : arg0.generation,
            serial     : v2,
            revision   : arg2,
            price      : arg3,
            fixed      : arg4,
            evidence   : arg5,
            expiry     : arg6,
            approved   : false,
        };
        if (0x2::table::contains<0x2::object::ID, Plan>(&arg0.plans, arg1)) {
            0x2::table::remove<0x2::object::ID, Plan>(&mut arg0.plans, arg1);
        };
        0x2::table::add<0x2::object::ID, Plan>(&mut arg0.plans, arg1, v3);
        record(arg0, arg1, v3);
        v2
    }

    fun record(arg0: &Market, arg1: 0x2::object::ID, arg2: Plan) {
        let v0 = Decision{
            market   : 0x2::object::id<Market>(arg0),
            original : arg1,
            serial   : arg2.serial,
            approved : arg2.approved,
            revision : arg2.revision,
            price    : arg2.price,
        };
        0x2::event::emit<Decision>(v0);
    }

    public fun reprice<T0: store + key>(arg0: &mut Market, arg1: &mut Listing<T0>, arg2: u64, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        owner(arg4);
        assert!(arg1.market == 0x2::object::id<Market>(arg0), 6);
        let v0 = consume(arg0, 0x2::object::id<T0>(&arg1.item), arg2, arg1.revision, arg3);
        assert!(v0.fixed == arg1.fixed && v0.evidence == arg1.evidence, 3);
        arg1.price = v0.price;
        arg1.revision = arg1.revision + 1;
    }

    public fun request_open(arg0: &mut Market, arg1: u64, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) {
        owner(arg3);
        assert!(arg0.paused, 2);
        window(arg2, arg1);
        arg0.resume_until = arg1;
    }

    public fun revoke(arg0: &mut Market, arg1: 0x2::object::ID, arg2: u64, arg3: &0x2::tx_context::TxContext) {
        owner(arg3);
        assert!(0x2::table::contains<0x2::object::ID, Plan>(&arg0.plans, arg1) && 0x2::table::borrow<0x2::object::ID, Plan>(&arg0.plans, arg1).serial == arg2, 5);
        0x2::table::remove<0x2::object::ID, Plan>(&mut arg0.plans, arg1);
    }

    fun window(arg0: &0x2::clock::Clock, arg1: u64) {
        let v0 = 0x2::clock::timestamp_ms(arg0);
        assert!(v0 < arg1 && arg1 - v0 <= 86400000, 4);
    }

    // decompiled from Move bytecode v7
}

