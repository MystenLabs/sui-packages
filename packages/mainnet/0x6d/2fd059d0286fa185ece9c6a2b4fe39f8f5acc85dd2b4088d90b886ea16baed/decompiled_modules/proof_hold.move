module 0x6d2fd059d0286fa185ece9c6a2b4fe39f8f5acc85dd2b4088d90b886ea16baed::proof_hold {
    struct ProofHold<phantom T0> has key {
        id: 0x2::object::UID,
        hold: 0x1::string::String,
        buyer: address,
        seller: address,
        refund_to: address,
        judge_pk: vector<u8>,
        third: address,
        terms_hash: vector<u8>,
        amount: u64,
        opened_at_ms: u64,
        deadline_ms: u64,
        window_ms: u64,
        verdict: u8,
        record_hash: vector<u8>,
        verdict_at_ms: u64,
        disputed_at_ms: u64,
        state: u8,
        vote_buyer: u8,
        vote_seller: u8,
        vote_third: u8,
        held: 0x2::balance::Balance<T0>,
    }

    struct HoldOpened<phantom T0> has copy, drop {
        hold_id: 0x2::object::ID,
        hold: 0x1::string::String,
        buyer: address,
        seller: address,
        refund_to: address,
        judge_pk: vector<u8>,
        third: address,
        terms_hash: vector<u8>,
        amount: u64,
        deadline_ms: u64,
        window_ms: u64,
    }

    struct VerdictRecorded<phantom T0> has copy, drop {
        hold_id: 0x2::object::ID,
        verdict: u8,
        record_hash: vector<u8>,
        at_ms: u64,
    }

    struct HoldPaid<phantom T0> has copy, drop {
        hold_id: 0x2::object::ID,
        seller: address,
        amount: u64,
        by: address,
        exit: u8,
    }

    struct HoldRefunded<phantom T0> has copy, drop {
        hold_id: 0x2::object::ID,
        refund_to: address,
        amount: u64,
        by: address,
        exit: u8,
    }

    struct HoldDisputed<phantom T0> has copy, drop {
        hold_id: 0x2::object::ID,
        by: address,
        at_ms: u64,
    }

    struct DisputeVoted<phantom T0> has copy, drop {
        hold_id: 0x2::object::ID,
        by: address,
        outcome: u8,
    }

    struct CheckRequested<phantom T0> has copy, drop {
        hold_id: 0x2::object::ID,
        by: address,
    }

    public fun accept_digest<T0>(arg0: &0x1::string::String, arg1: address, arg2: address, arg3: address, arg4: &vector<u8>, arg5: address, arg6: &vector<u8>, arg7: u64, arg8: u64, arg9: u64) : vector<u8> {
        let v0 = accept_message<T0>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9);
        let v1 = x"030000";
        0x1::vector::append<u8>(&mut v1, 0x2::bcs::to_bytes<vector<u8>>(&v0));
        0x2::hash::blake2b256(&v1)
    }

    public fun accept_message<T0>(arg0: &0x1::string::String, arg1: address, arg2: address, arg3: address, arg4: &vector<u8>, arg5: address, arg6: &vector<u8>, arg7: u64, arg8: u64, arg9: u64) : vector<u8> {
        let v0 = b"one_proof_hold_accept_v1";
        let v1 = 0x1::type_name::into_string(0x1::type_name::with_defining_ids<T0>());
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<0x1::ascii::String>(&v1));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<0x1::string::String>(arg0));
        0x1::vector::append<u8>(&mut v0, 0x2::address::to_bytes(arg1));
        0x1::vector::append<u8>(&mut v0, 0x2::address::to_bytes(arg2));
        0x1::vector::append<u8>(&mut v0, 0x2::address::to_bytes(arg3));
        0x1::vector::append<u8>(&mut v0, *arg4);
        0x1::vector::append<u8>(&mut v0, 0x2::address::to_bytes(arg5));
        0x1::vector::append<u8>(&mut v0, *arg6);
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<u64>(&arg7));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<u64>(&arg8));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<u64>(&arg9));
        v0
    }

    public fun accept_tag() : vector<u8> {
        b"one_proof_hold_accept_v1"
    }

    public fun amount<T0>(arg0: &ProofHold<T0>) : u64 {
        arg0.amount
    }

    public fun attest<T0>(arg0: &mut ProofHold<T0>, arg1: u8, arg2: vector<u8>, arg3: vector<u8>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.state != 3 && arg0.state != 4, 22);
        assert!(arg0.verdict == 0, 17);
        assert!(arg1 == 1 || arg1 == 2, 18);
        assert!(0x1::vector::length<u8>(&arg2) == 32, 19);
        let v0 = verdict_message(0x2::object::id<ProofHold<T0>>(arg0), &arg0.terms_hash, arg1, &arg2);
        assert!(0x2::ed25519::ed25519_verify(&arg3, &arg0.judge_pk, &v0), 15);
        let v1 = 0x2::clock::timestamp_ms(arg4);
        assert!(v1 < arg0.deadline_ms, 23);
        arg0.verdict = arg1;
        arg0.record_hash = arg2;
        arg0.verdict_at_ms = v1;
        let v2 = VerdictRecorded<T0>{
            hold_id     : 0x2::object::id<ProofHold<T0>>(arg0),
            verdict     : arg1,
            record_hash : arg0.record_hash,
            at_ms       : v1,
        };
        0x2::event::emit<VerdictRecorded<T0>>(v2);
        if (arg0.state == 0) {
            if (arg1 == 1) {
                arg0.state = 1;
            } else {
                pay_refund_to<T0>(arg0, 2, arg5);
            };
        };
    }

    public fun buyer<T0>(arg0: &ProofHold<T0>) : address {
        arg0.buyer
    }

    public fun claim<T0>(arg0: &mut ProofHold<T0>, arg1: &0x2::clock::Clock, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.state == 1, 24);
        assert!(0x2::clock::timestamp_ms(arg1) >= arg0.verdict_at_ms + arg0.window_ms, 3);
        pay_seller<T0>(arg0, 1, arg2);
    }

    fun count(arg0: u8, arg1: u8) : u64 {
        if (arg0 == arg1) {
            1
        } else {
            0
        }
    }

    public fun deadline_ms<T0>(arg0: &ProofHold<T0>) : u64 {
        arg0.deadline_ms
    }

    public fun dispute<T0>(arg0: &mut ProofHold<T0>, arg1: &0x2::clock::Clock, arg2: &0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg2);
        assert!(v0 == arg0.buyer || v0 == arg0.seller, 10);
        let v1 = 0x2::clock::timestamp_ms(arg1);
        if (arg0.state == 1) {
            assert!(v1 < arg0.verdict_at_ms + arg0.window_ms, 14);
        } else {
            assert!(arg0.state == 0, 2);
            assert!(v1 < arg0.deadline_ms, 14);
        };
        arg0.state = 2;
        arg0.disputed_at_ms = v1;
        let v2 = HoldDisputed<T0>{
            hold_id : 0x2::object::id<ProofHold<T0>>(arg0),
            by      : v0,
            at_ms   : v1,
        };
        0x2::event::emit<HoldDisputed<T0>>(v2);
    }

    public fun dispute_period_ms() : u64 {
        604800000
    }

    public fun disputed_at_ms<T0>(arg0: &ProofHold<T0>) : u64 {
        arg0.disputed_at_ms
    }

    public fun ed25519_address(arg0: &vector<u8>) : address {
        let v0 = 0x1::vector::empty<u8>();
        0x1::vector::push_back<u8>(&mut v0, 0);
        0x1::vector::append<u8>(&mut v0, *arg0);
        0x2::address::from_bytes(0x2::hash::blake2b256(&v0))
    }

    public fun hand_back<T0>(arg0: &mut ProofHold<T0>, arg1: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg1) == arg0.seller, 9);
        assert!(arg0.state != 3 && arg0.state != 4, 22);
        pay_refund_to<T0>(arg0, 6, arg1);
    }

    public fun held<T0>(arg0: &ProofHold<T0>) : u64 {
        0x2::balance::value<T0>(&arg0.held)
    }

    public fun hold<T0>(arg0: &ProofHold<T0>) : 0x1::string::String {
        arg0.hold
    }

    public fun is_settled<T0>(arg0: &ProofHold<T0>) : bool {
        arg0.state == 3 || arg0.state == 4
    }

    public fun judge_pk<T0>(arg0: &ProofHold<T0>) : vector<u8> {
        arg0.judge_pk
    }

    public fun max_deadline_ms() : u64 {
        7776000000
    }

    public fun max_window_ms() : u64 {
        259200000
    }

    public fun one_pinned() : address {
        @0x15d295d6186699e64fb29b8ba3c0e4c15c4dec38e039d17aa08651fa02fef7a9
    }

    public fun open<T0>(arg0: 0x2::coin::Coin<T0>, arg1: u64, arg2: 0x1::string::String, arg3: address, arg4: address, arg5: vector<u8>, arg6: address, arg7: vector<u8>, arg8: u64, arg9: u64, arg10: vector<u8>, arg11: vector<u8>, arg12: &0x2::clock::Clock, arg13: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        let v0 = 0x2::tx_context::sender(arg13);
        let v1 = 0x2::clock::timestamp_ms(arg12);
        assert!(arg1 > 0, 4);
        assert!(0x2::coin::value<T0>(&arg0) == arg1, 5);
        let v2 = 0x1::string::length(&arg2);
        assert!(v2 >= 1 && v2 <= 64, 20);
        let v3 = if (0x1::vector::length<u8>(&arg5) == 32) {
            if (0x1::vector::length<u8>(&arg10) == 32) {
                0x1::vector::length<u8>(&arg7) == 32
            } else {
                false
            }
        } else {
            false
        };
        assert!(v3, 19);
        assert!(arg9 <= 259200000, 21);
        assert!(v1 < arg8 && arg8 <= v1 + 7776000000, 6);
        let v4 = ed25519_address(&arg5);
        let v5 = if (v0 != arg3) {
            if (v0 != arg6) {
                if (v0 != v4) {
                    if (arg3 != arg6) {
                        if (arg3 != v4) {
                            if (arg6 != v4) {
                                if (arg6 != @0x15d295d6186699e64fb29b8ba3c0e4c15c4dec38e039d17aa08651fa02fef7a9) {
                                    if (arg4 != arg3) {
                                        if (arg4 != arg6) {
                                            arg4 != v4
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
                            }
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
            }
        } else {
            false
        };
        assert!(v5, 7);
        assert!(ed25519_address(&arg10) == arg3, 16);
        let v6 = accept_digest<T0>(&arg2, v0, arg3, arg4, &arg5, arg6, &arg7, arg1, arg8, arg9);
        assert!(0x2::ed25519::ed25519_verify(&arg11, &arg10, &v6), 16);
        let v7 = ProofHold<T0>{
            id             : 0x2::object::new(arg13),
            hold           : arg2,
            buyer          : v0,
            seller         : arg3,
            refund_to      : arg4,
            judge_pk       : arg5,
            third          : arg6,
            terms_hash     : arg7,
            amount         : arg1,
            opened_at_ms   : v1,
            deadline_ms    : arg8,
            window_ms      : arg9,
            verdict        : 0,
            record_hash    : b"",
            verdict_at_ms  : 0,
            disputed_at_ms : 0,
            state          : 0,
            vote_buyer     : 0,
            vote_seller    : 0,
            vote_third     : 0,
            held           : 0x2::coin::into_balance<T0>(arg0),
        };
        let v8 = 0x2::object::id<ProofHold<T0>>(&v7);
        let v9 = HoldOpened<T0>{
            hold_id     : v8,
            hold        : v7.hold,
            buyer       : v0,
            seller      : arg3,
            refund_to   : arg4,
            judge_pk    : v7.judge_pk,
            third       : arg6,
            terms_hash  : v7.terms_hash,
            amount      : arg1,
            deadline_ms : arg8,
            window_ms   : arg9,
        };
        0x2::event::emit<HoldOpened<T0>>(v9);
        0x2::transfer::share_object<ProofHold<T0>>(v7);
        v8
    }

    public fun opened_at_ms<T0>(arg0: &ProofHold<T0>) : u64 {
        arg0.opened_at_ms
    }

    fun pay_refund_to<T0>(arg0: &mut ProofHold<T0>, arg1: u8, arg2: &mut 0x2::tx_context::TxContext) {
        arg0.state = 4;
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(0x2::balance::withdraw_all<T0>(&mut arg0.held), arg2), arg0.refund_to);
        let v0 = HoldRefunded<T0>{
            hold_id   : 0x2::object::id<ProofHold<T0>>(arg0),
            refund_to : arg0.refund_to,
            amount    : 0x2::balance::value<T0>(&arg0.held),
            by        : 0x2::tx_context::sender(arg2),
            exit      : arg1,
        };
        0x2::event::emit<HoldRefunded<T0>>(v0);
    }

    fun pay_seller<T0>(arg0: &mut ProofHold<T0>, arg1: u8, arg2: &mut 0x2::tx_context::TxContext) {
        arg0.state = 3;
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(0x2::balance::withdraw_all<T0>(&mut arg0.held), arg2), arg0.seller);
        let v0 = HoldPaid<T0>{
            hold_id : 0x2::object::id<ProofHold<T0>>(arg0),
            seller  : arg0.seller,
            amount  : 0x2::balance::value<T0>(&arg0.held),
            by      : 0x2::tx_context::sender(arg2),
            exit    : arg1,
        };
        0x2::event::emit<HoldPaid<T0>>(v0);
    }

    public fun record_hash<T0>(arg0: &ProofHold<T0>) : vector<u8> {
        arg0.record_hash
    }

    public fun refund_expired<T0>(arg0: &mut ProofHold<T0>, arg1: &0x2::clock::Clock, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.state == 0 && arg0.verdict == 0, 2);
        assert!(0x2::clock::timestamp_ms(arg1) >= arg0.deadline_ms, 3);
        pay_refund_to<T0>(arg0, 3, arg2);
    }

    public fun refund_to<T0>(arg0: &ProofHold<T0>) : address {
        arg0.refund_to
    }

    public fun release<T0>(arg0: &mut ProofHold<T0>, arg1: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg1) == arg0.buyer, 1);
        assert!(arg0.state == 0 || arg0.state == 1, 2);
        pay_seller<T0>(arg0, 5, arg1);
    }

    public fun request_check<T0>(arg0: &ProofHold<T0>, arg1: &0x2::tx_context::TxContext) {
        assert!(arg0.state != 3 && arg0.state != 4, 22);
        let v0 = 0x2::tx_context::sender(arg1);
        assert!(v0 == arg0.buyer || v0 == arg0.seller, 10);
        let v1 = CheckRequested<T0>{
            hold_id : 0x2::object::id<ProofHold<T0>>(arg0),
            by      : v0,
        };
        0x2::event::emit<CheckRequested<T0>>(v1);
    }

    public fun seller<T0>(arg0: &ProofHold<T0>) : address {
        arg0.seller
    }

    public fun settle_stalled<T0>(arg0: &mut ProofHold<T0>, arg1: &0x2::clock::Clock, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.state == 2, 13);
        let v0 = 0x2::clock::timestamp_ms(arg1);
        assert!(v0 >= arg0.disputed_at_ms + 604800000, 3);
        if (arg0.verdict == 1) {
            pay_seller<T0>(arg0, 7, arg2);
        } else if (arg0.verdict == 2) {
            pay_refund_to<T0>(arg0, 7, arg2);
        } else {
            assert!(v0 >= arg0.deadline_ms, 3);
            pay_refund_to<T0>(arg0, 7, arg2);
        };
    }

    public fun state<T0>(arg0: &ProofHold<T0>) : u8 {
        arg0.state
    }

    public fun terms_hash<T0>(arg0: &ProofHold<T0>) : vector<u8> {
        arg0.terms_hash
    }

    public fun third<T0>(arg0: &ProofHold<T0>) : address {
        arg0.third
    }

    public fun verdict<T0>(arg0: &ProofHold<T0>) : u8 {
        arg0.verdict
    }

    public fun verdict_at_ms<T0>(arg0: &ProofHold<T0>) : u64 {
        arg0.verdict_at_ms
    }

    public fun verdict_message(arg0: 0x2::object::ID, arg1: &vector<u8>, arg2: u8, arg3: &vector<u8>) : vector<u8> {
        let v0 = b"one_proof_hold_verdict_v1";
        0x1::vector::append<u8>(&mut v0, 0x2::object::id_to_bytes(&arg0));
        0x1::vector::append<u8>(&mut v0, *arg1);
        0x1::vector::push_back<u8>(&mut v0, arg2);
        0x1::vector::append<u8>(&mut v0, *arg3);
        v0
    }

    public fun verdict_tag() : vector<u8> {
        b"one_proof_hold_verdict_v1"
    }

    public fun vote<T0>(arg0: &mut ProofHold<T0>, arg1: u8, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.state == 2, 13);
        assert!(arg1 == 1 || arg1 == 2, 12);
        let v0 = 0x2::tx_context::sender(arg2);
        if (v0 == arg0.buyer) {
            assert!(arg0.vote_buyer == 0, 11);
            arg0.vote_buyer = arg1;
        } else if (v0 == arg0.seller) {
            assert!(arg0.vote_seller == 0, 11);
            arg0.vote_seller = arg1;
        } else {
            assert!(v0 == arg0.third, 10);
            assert!(arg0.vote_third == 0, 11);
            arg0.vote_third = arg1;
        };
        let v1 = DisputeVoted<T0>{
            hold_id : 0x2::object::id<ProofHold<T0>>(arg0),
            by      : v0,
            outcome : arg1,
        };
        0x2::event::emit<DisputeVoted<T0>>(v1);
        if (count(arg0.vote_buyer, arg1) + count(arg0.vote_seller, arg1) + count(arg0.vote_third, arg1) >= 2) {
            if (arg1 == 1) {
                pay_seller<T0>(arg0, 4, arg2);
            } else {
                pay_refund_to<T0>(arg0, 4, arg2);
            };
        };
    }

    public fun vote_buyer<T0>(arg0: &ProofHold<T0>) : u8 {
        arg0.vote_buyer
    }

    public fun vote_seller<T0>(arg0: &ProofHold<T0>) : u8 {
        arg0.vote_seller
    }

    public fun vote_third<T0>(arg0: &ProofHold<T0>) : u8 {
        arg0.vote_third
    }

    public fun window_ms<T0>(arg0: &ProofHold<T0>) : u64 {
        arg0.window_ms
    }

    // decompiled from Move bytecode v7
}

