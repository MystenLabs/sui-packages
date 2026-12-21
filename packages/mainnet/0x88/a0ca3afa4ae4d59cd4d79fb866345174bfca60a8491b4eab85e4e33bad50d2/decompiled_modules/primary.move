module 0x88a0ca3afa4ae4d59cd4d79fb866345174bfca60a8491b4eab85e4e33bad50d2::primary {
    struct AdminCap has key {
        id: 0x2::object::UID,
    }

    struct Approval has drop, store {
        original: address,
        fixed: bool,
        evidence: address,
        valid_until: u64,
        generation: u64,
        sequence: u64,
    }

    struct InventoryIntent has drop {
        domain: vector<u8>,
        market: 0x2::object::ID,
        generation: u64,
        original: address,
        fixed: bool,
        evidence: address,
        sequence: u64,
        issued: u64,
        valid_until: u64,
    }

    struct InventoryDecision has copy, drop {
        market: 0x2::object::ID,
        generation: u64,
        original: address,
        fixed: bool,
        evidence: address,
        sequence: u64,
        valid_until: u64,
        revoked: bool,
    }

    struct Market has key {
        id: 0x2::object::UID,
        accepted: vector<u8>,
        paused: bool,
        admitted: 0x2::table::Table<0x2::object::ID, bool>,
        eligible: 0x2::table::Table<0x2::object::ID, Approval>,
        sequences: 0x2::table::Table<0x2::object::ID, u64>,
        used: 0x2::table::Table<address, bool>,
        authority: vector<u8>,
        verifier: vector<u8>,
        generation: u64,
        confirmed: u8,
    }

    struct Listing<T0: store + key> has key {
        id: 0x2::object::UID,
        item: T0,
        evidence: address,
        price: u64,
        fixed: bool,
        revision: u64,
    }

    struct AuthoritySet has copy, drop {
        market: 0x2::object::ID,
        generation: u64,
        key: vector<u8>,
        verifier: vector<u8>,
    }

    struct MarketState has copy, drop {
        market: 0x2::object::ID,
        generation: u64,
        paused: bool,
    }

    struct Consent has copy, drop {
        market: 0x2::object::ID,
        generation: u64,
        wallet: address,
    }

    struct KeyProof has drop {
        domain: vector<u8>,
        market: 0x2::object::ID,
        generation: u64,
        key: vector<u8>,
        verifier: vector<u8>,
    }

    struct Order has drop {
        domain: vector<u8>,
        market: 0x2::object::ID,
        listing: 0x2::object::ID,
        item: 0x2::object::ID,
        buyer: address,
        price: u64,
        fixed: bool,
        revision: u64,
        generation: u64,
        issued: u64,
        referrer: 0x1::option::Option<address>,
        expires: u64,
        nonce: address,
    }

    struct InventoryChange has copy, drop {
        listing: 0x2::object::ID,
        item: 0x2::object::ID,
        price: u64,
        fixed: bool,
        revision: u64,
        cancelled: bool,
    }

    struct Sale has copy, drop {
        nonce: address,
        settled_ms: u64,
        market: 0x2::object::ID,
        generation: u64,
        revision: u64,
        listing: 0x2::object::ID,
        item: 0x2::object::ID,
        buyer: address,
        price: u64,
        fixed: bool,
        referrer: 0x1::option::Option<address>,
        commission: u64,
        buyback: u64,
        fund: u64,
        each_developer: u64,
    }

    struct Payout has copy, drop {
        listing: 0x2::object::ID,
        recipient: address,
        amount: u64,
        leg: u8,
    }

    public fun approve_inventory(arg0: &AdminCap, arg1: &mut Market, arg2: address, arg3: bool, arg4: address, arg5: u64, arg6: u64, arg7: u64, arg8: vector<u8>, arg9: vector<u8>, arg10: &0x2::clock::Clock, arg11: &0x2::tx_context::TxContext) {
        check_admin(arg11);
        assert!(!arg1.paused, 4);
        let v0 = 0x2::object::id_from_address(arg2);
        let v1 = if (arg2 != @0x0) {
            if (arg2 != @0xd004b6085b247f51223ccccfa9a293496f1b0fe86ddfd3258632e7cc4df24ce0) {
                if (arg4 != @0x0) {
                    if (!0x2::table::contains<0x2::object::ID, bool>(&arg1.admitted, v0)) {
                        !0x2::table::contains<0x2::object::ID, Approval>(&arg1.eligible, v0)
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 5);
        let v2 = 0x2::clock::timestamp_ms(arg10);
        let v3 = if (arg6 <= v2) {
            if (v2 < arg7) {
                if (arg7 - arg6 <= 86400000) {
                    arg5 == next_sequence(arg1, arg2)
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v3, 7);
        let v4 = arg1.generation;
        let v5 = InventoryIntent{
            domain      : b"nftree.net/sui:mainnet/inventory/v1",
            market      : 0x2::object::id<Market>(arg1),
            generation  : v4,
            original    : arg2,
            fixed       : arg3,
            evidence    : arg4,
            sequence    : arg5,
            issued      : arg6,
            valid_until : arg7,
        };
        let v6 = 0x1::bcs::to_bytes<InventoryIntent>(&v5);
        let v7 = if (0x1::vector::length<u8>(&arg8) == 64) {
            if (0x1::vector::length<u8>(&arg9) == 64) {
                if (0x2::ed25519::ed25519_verify(&arg8, &arg1.authority, &v6)) {
                    0x2::ed25519::ed25519_verify(&arg9, &arg1.verifier, &v6)
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v7, 6);
        if (0x2::table::contains<0x2::object::ID, u64>(&arg1.sequences, v0)) {
            *0x2::table::borrow_mut<0x2::object::ID, u64>(&mut arg1.sequences, v0) = arg5;
        } else {
            0x2::table::add<0x2::object::ID, u64>(&mut arg1.sequences, v0, arg5);
        };
        let v8 = Approval{
            original    : arg2,
            fixed       : arg3,
            evidence    : arg4,
            valid_until : arg7,
            generation  : v4,
            sequence    : arg5,
        };
        decision(arg1, &v8, false);
        0x2::table::add<0x2::object::ID, Approval>(&mut arg1.eligible, v0, v8);
    }

    public fun buy<T0: store + key>(arg0: &mut Market, arg1: Listing<T0>, arg2: u64, arg3: 0x2::coin::Coin<0x2::sui::SUI>, arg4: 0x1::option::Option<address>, arg5: u64, arg6: u64, arg7: address, arg8: vector<u8>, arg9: vector<u8>, arg10: &0x2::clock::Clock, arg11: &mut 0x2::tx_context::TxContext) {
        assert!(!arg0.paused, 4);
        let v0 = 0x2::clock::timestamp_ms(arg10);
        let v1 = if (arg5 <= v0) {
            if (v0 < arg6) {
                arg6 - arg5 <= 120000
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 7);
        assert!(arg1.revision == arg2 && !0x2::table::contains<address, bool>(&arg0.used, arg7), 7);
        let v2 = Order{
            domain     : b"nftree.net/sui:mainnet/primary/v2",
            market     : 0x2::object::id<Market>(arg0),
            listing    : 0x2::object::id<Listing<T0>>(&arg1),
            item       : 0x2::object::id<T0>(&arg1.item),
            buyer      : 0x2::tx_context::sender(arg11),
            price      : arg1.price,
            fixed      : arg1.fixed,
            revision   : arg2,
            generation : arg0.generation,
            issued     : arg5,
            referrer   : arg4,
            expires    : arg6,
            nonce      : arg7,
        };
        let v3 = 0x1::bcs::to_bytes<Order>(&v2);
        assert!(0x1::vector::length<u8>(&arg8) == 64 && 0x1::vector::length<u8>(&arg9) == 64, 3);
        assert!(0x2::ed25519::ed25519_verify(&arg8, &arg0.authority, &v3) && 0x2::ed25519::ed25519_verify(&arg9, &arg0.verifier, &v3), 3);
        0x2::table::add<address, bool>(&mut arg0.used, arg7, true);
        let v4 = 0x2::tx_context::sender(arg11);
        let v5 = 0x2::object::id<Listing<T0>>(&arg1);
        let Listing {
            id       : v6,
            item     : v7,
            evidence : _,
            price    : v9,
            fixed    : v10,
            revision : _,
        } = arg1;
        let v12 = v7;
        assert!(0x2::coin::value<0x2::sui::SUI>(&arg3) == v9, 2);
        let v13 = v9 / 200;
        let v14 = v13 * 160;
        let v15 = v13 * 10;
        let v16 = 0x1::option::is_some<address>(&arg4);
        let v17 = if (v16) {
            v13 * 8
        } else {
            0
        };
        let v18 = if (v16) {
            v13 * 11
        } else {
            v13 * 15
        };
        if (v16) {
            let v19 = *0x1::option::borrow<address>(&arg4);
            assert!(v19 != v4, 3);
            let v20 = &mut arg3;
            pay(v20, v17, v19, v5, 2, arg11);
        };
        let v21 = &mut arg3;
        pay(v21, v14, @0x6f1020c2fd6c91129f7cb5e0d651295e87f7245f96b7d090715c89b38197e77f, v5, 0, arg11);
        let v22 = &mut arg3;
        pay(v22, v15, @0x956624f2fbbdf16bb5e334b550efd975ff7677e34bbd4e18cb6f485756af6c08, v5, 1, arg11);
        let v23 = &mut arg3;
        pay(v23, v18, @0x18d72fc2a3df6d92d0806da3b04d92be056e2d6d35882a56c16ddb25f48d35d6, v5, 3, arg11);
        let v24 = &mut arg3;
        pay(v24, v18, @0xde00c55730739622b2f7acc92ca571d3c344b219e7c0d63a3660d58774c83f1, v5, 4, arg11);
        0x2::coin::destroy_zero<0x2::sui::SUI>(arg3);
        let v25 = Sale{
            nonce          : arg7,
            settled_ms     : v0,
            market         : 0x2::object::id<Market>(arg0),
            generation     : arg0.generation,
            revision       : arg2,
            listing        : v5,
            item           : 0x2::object::id<T0>(&v12),
            buyer          : v4,
            price          : v9,
            fixed          : v10,
            referrer       : arg4,
            commission     : v17,
            buyback        : v14,
            fund           : v15,
            each_developer : v18,
        };
        0x2::event::emit<Sale>(v25);
        0x2::object::delete(v6);
        0x2::transfer::public_transfer<T0>(v12, v4);
    }

    public fun cancel<T0: store + key>(arg0: &AdminCap, arg1: &mut Market, arg2: Listing<T0>, arg3: &0x2::tx_context::TxContext) {
        check_admin(arg3);
        record<T0>(&arg2, true);
        let Listing {
            id       : v0,
            item     : v1,
            evidence : _,
            price    : _,
            fixed    : _,
            revision : _,
        } = arg2;
        let v6 = v1;
        assert!(0x2::table::remove<0x2::object::ID, bool>(&mut arg1.admitted, 0x2::object::id<T0>(&v6)), 5);
        0x2::object::delete(v0);
        0x2::transfer::public_transfer<T0>(v6, @0x485953e2eadf4aa02af950cf8e914fbd2b67523385e73c36118341459d8d45c4);
    }

    fun check_admin(arg0: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg0) == @0x485953e2eadf4aa02af950cf8e914fbd2b67523385e73c36118341459d8d45c4, 6);
    }

    public fun confirm_keys(arg0: &mut Market, arg1: u64, arg2: vector<u8>, arg3: vector<u8>, arg4: &0x2::tx_context::TxContext) {
        let v0 = if (arg0.paused) {
            if (0x1::vector::length<u8>(&arg2) == 32) {
                if (arg0.generation == arg1) {
                    if (arg0.authority == arg2) {
                        arg0.verifier == arg3
                    } else {
                        false
                    }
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
        let v1 = 0x2::tx_context::sender(arg4);
        let v2 = if (v1 == @0x6f1020c2fd6c91129f7cb5e0d651295e87f7245f96b7d090715c89b38197e77f) {
            1
        } else if (v1 == @0x956624f2fbbdf16bb5e334b550efd975ff7677e34bbd4e18cb6f485756af6c08) {
            2
        } else if (v1 == @0x18d72fc2a3df6d92d0806da3b04d92be056e2d6d35882a56c16ddb25f48d35d6) {
            4
        } else {
            assert!(v1 == @0xde00c55730739622b2f7acc92ca571d3c344b219e7c0d63a3660d58774c83f1, 6);
            8
        };
        assert!(arg0.confirmed & v2 == 0, 6);
        arg0.confirmed = arg0.confirmed | v2;
        let v3 = Consent{
            market     : 0x2::object::id<Market>(arg0),
            generation : arg1,
            wallet     : v1,
        };
        0x2::event::emit<Consent>(v3);
    }

    fun decision(arg0: &Market, arg1: &Approval, arg2: bool) {
        let v0 = InventoryDecision{
            market      : 0x2::object::id<Market>(arg0),
            generation  : arg1.generation,
            original    : arg1.original,
            fixed       : arg1.fixed,
            evidence    : arg1.evidence,
            sequence    : arg1.sequence,
            valid_until : arg1.valid_until,
            revoked     : arg2,
        };
        0x2::event::emit<InventoryDecision>(v0);
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        setup(b"f6c6d439ea0da2f3e9ba79e4992a7a4c113215fbf54c442ac9020c315f953705::collection::NFT", arg0);
    }

    public fun list<T0: store + key>(arg0: &AdminCap, arg1: &mut Market, arg2: T0, arg3: u64, arg4: bool, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        check_admin(arg6);
        assert!(!arg1.paused, 4);
        let v0 = 0x1::type_name::into_string(0x1::type_name::with_original_ids<T0>());
        assert!(0x1::ascii::as_bytes(&v0) == &arg1.accepted, 1);
        validate_price(arg3, arg4);
        let v1 = 0x2::object::id<T0>(&arg2);
        assert!(!0x2::table::contains<0x2::object::ID, bool>(&arg1.admitted, v1), 5);
        assert!(0x2::object::id_to_address(&v1) != @0xd004b6085b247f51223ccccfa9a293496f1b0fe86ddfd3258632e7cc4df24ce0 && 0x2::table::contains<0x2::object::ID, Approval>(&arg1.eligible, v1), 5);
        let v2 = 0x2::table::remove<0x2::object::ID, Approval>(&mut arg1.eligible, v1);
        assert!(v2.fixed == arg4 && v2.original == 0x2::object::id_to_address(&v1), 5);
        assert!(arg1.generation == v2.generation && 0x2::clock::timestamp_ms(arg5) < v2.valid_until, 7);
        0x2::table::add<0x2::object::ID, bool>(&mut arg1.admitted, v1, true);
        let v3 = Listing<T0>{
            id       : 0x2::object::new(arg6),
            item     : arg2,
            evidence : v2.evidence,
            price    : arg3,
            fixed    : arg4,
            revision : 0,
        };
        record<T0>(&v3, false);
        0x2::transfer::share_object<Listing<T0>>(v3);
    }

    public fun next_sequence(arg0: &Market, arg1: address) : u64 {
        let v0 = 0x2::object::id_from_address(arg1);
        if (0x2::table::contains<0x2::object::ID, u64>(&arg0.sequences, v0)) {
            *0x2::table::borrow<0x2::object::ID, u64>(&arg0.sequences, v0) + 1
        } else {
            1
        }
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

    fun record<T0: store + key>(arg0: &Listing<T0>, arg1: bool) {
        let v0 = InventoryChange{
            listing   : 0x2::object::id<Listing<T0>>(arg0),
            item      : 0x2::object::id<T0>(&arg0.item),
            price     : arg0.price,
            fixed     : arg0.fixed,
            revision  : arg0.revision,
            cancelled : arg1,
        };
        0x2::event::emit<InventoryChange>(v0);
    }

    public fun reprice<T0: store + key>(arg0: &AdminCap, arg1: &mut Listing<T0>, arg2: u64, arg3: &0x2::tx_context::TxContext) {
        check_admin(arg3);
        validate_price(arg2, arg1.fixed);
        arg1.price = arg2;
        arg1.revision = arg1.revision + 1;
        record<T0>(arg1, false);
    }

    public fun revoke_inventory(arg0: &AdminCap, arg1: &mut Market, arg2: address, arg3: u64, arg4: &0x2::tx_context::TxContext) {
        check_admin(arg4);
        let v0 = 0x2::object::id_from_address(arg2);
        assert!(0x2::table::contains<0x2::object::ID, Approval>(&arg1.eligible, v0), 5);
        let v1 = 0x2::table::remove<0x2::object::ID, Approval>(&mut arg1.eligible, v0);
        assert!(v1.sequence == arg3, 7);
        decision(arg1, &v1, true);
    }

    public fun set_authority(arg0: &AdminCap, arg1: &mut Market, arg2: vector<u8>, arg3: vector<u8>, arg4: vector<u8>, arg5: vector<u8>, arg6: &0x2::tx_context::TxContext) {
        check_admin(arg6);
        let v0 = if (arg1.paused) {
            if (0x1::vector::length<u8>(&arg2) == 32) {
                if (0x1::vector::length<u8>(&arg3) == 32) {
                    arg2 != arg3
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
        let v1 = arg1.generation + 1;
        let v2 = KeyProof{
            domain     : b"nftree.net/sui:mainnet/keys/v2",
            market     : 0x2::object::id<Market>(arg1),
            generation : v1,
            key        : arg2,
            verifier   : arg3,
        };
        let v3 = 0x1::bcs::to_bytes<KeyProof>(&v2);
        assert!(0x2::ed25519::ed25519_verify(&arg4, &arg2, &v3) && 0x2::ed25519::ed25519_verify(&arg5, &arg3, &v3), 6);
        arg1.authority = arg2;
        arg1.verifier = arg3;
        arg1.generation = v1;
        arg1.confirmed = 0;
        let v4 = AuthoritySet{
            market     : 0x2::object::id<Market>(arg1),
            generation : v1,
            key        : arg2,
            verifier   : arg3,
        };
        0x2::event::emit<AuthoritySet>(v4);
    }

    public fun set_paused(arg0: &AdminCap, arg1: &mut Market, arg2: bool, arg3: &0x2::tx_context::TxContext) {
        check_admin(arg3);
        if (arg2) {
            arg1.generation = arg1.generation + 1;
        } else {
            let v0 = if (0x1::vector::length<u8>(&arg1.authority) == 32) {
                if (0x1::vector::length<u8>(&arg1.verifier) == 32) {
                    arg1.confirmed == 15
                } else {
                    false
                }
            } else {
                false
            };
            assert!(v0, 6);
        };
        arg1.paused = arg2;
        let v1 = MarketState{
            market     : 0x2::object::id<Market>(arg1),
            generation : arg1.generation,
            paused     : arg2,
        };
        0x2::event::emit<MarketState>(v1);
    }

    fun setup(arg0: vector<u8>, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = AdminCap{id: 0x2::object::new(arg1)};
        0x2::transfer::transfer<AdminCap>(v0, @0x485953e2eadf4aa02af950cf8e914fbd2b67523385e73c36118341459d8d45c4);
        let v1 = Market{
            id         : 0x2::object::new(arg1),
            accepted   : arg0,
            paused     : true,
            admitted   : 0x2::table::new<0x2::object::ID, bool>(arg1),
            eligible   : 0x2::table::new<0x2::object::ID, Approval>(arg1),
            sequences  : 0x2::table::new<0x2::object::ID, u64>(arg1),
            used       : 0x2::table::new<address, bool>(arg1),
            authority  : b"",
            verifier   : b"",
            generation : 0,
            confirmed  : 0,
        };
        0x2::transfer::share_object<Market>(v1);
    }

    fun validate_price(arg0: u64, arg1: bool) {
        let v0 = if (arg0 > 0) {
            if (arg0 % 200 == 0) {
                !arg1 || arg0 == 25000000000
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 2);
    }

    // decompiled from Move bytecode v7
}

