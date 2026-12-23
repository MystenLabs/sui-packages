module 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote {
    struct Hop has copy, drop {
        step: u8,
        adapter: 0x1::ascii::String,
        pool_id: address,
        forward: bool,
        type_in: 0x1::ascii::String,
        type_out: 0x1::ascii::String,
        max_in: u64,
        min_out: u64,
        sqrt_price_limit: u128,
        max_refund: u64,
    }

    struct Quote has copy, drop {
        version: u8,
        chain_id: vector<u8>,
        config_id: address,
        signer_epoch: u64,
        quote_id: vector<u8>,
        sender: address,
        recipient: address,
        refund_to: address,
        sequence: u64,
        issued_ms: u64,
        expires_ms: u64,
        snapshot_checkpoint: u64,
        snapshot_digest: vector<u8>,
        type_in: 0x1::ascii::String,
        type_mid: 0x1::ascii::String,
        type_out: 0x1::ascii::String,
        amount_in: u64,
        expected_refund: u64,
        expected_gross: u64,
        quoted_net: u64,
        min_net: u64,
        slippage_bps: u64,
        fee_bps: u64,
        treasury: address,
        deep_mode: u8,
        gas_budget: u64,
        gas_price: u64,
        hops: vector<Hop>,
    }

    public fun amount_in(arg0: &Quote) : u64 {
        arg0.amount_in
    }

    public(friend) fun assert_well_formed(arg0: &Quote) {
        assert!(arg0.version == 1, 13835058832671506437);
        let v0 = if (0x1::vector::length<u8>(&arg0.chain_id) == 32) {
            if (0x1::vector::length<u8>(&arg0.quote_id) == 32) {
                0x1::vector::length<u8>(&arg0.snapshot_digest) == 32
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 13835903279076868107);
        assert!(arg0.recipient == arg0.sender && arg0.refund_to == arg0.sender, 13836184762643644429);
        assert!(arg0.issued_ms < arg0.expires_ms, 13836466241915453455);
        assert!(arg0.deep_mode == 0, 13837873621094629401);
        assert!(arg0.amount_in > 0 && arg0.min_net > 0, 13836747729777197073);
        assert!(arg0.min_net <= arg0.quoted_net, 13837029209049006099);
        assert!(arg0.min_net >= 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::settlement::min_net_floor(arg0.quoted_net, arg0.slippage_bps), 13837310688320815125);
        assert!(arg0.quoted_net == arg0.expected_gross - 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::settlement::fee_amount(arg0.expected_gross, arg0.fee_bps), 13837592171887591447);
        let v1 = 0x1::vector::length<Hop>(&arg0.hops);
        assert!(v1 == 1 || v1 == 2, 13838155134726176795);
        let v2 = if (arg0.type_in != arg0.type_out) {
            if (arg0.type_in != arg0.type_mid) {
                arg0.type_out != arg0.type_mid
            } else {
                false
            }
        } else {
            false
        };
        assert!(v2, 13838999572541603873);
        let v3 = 0x1::vector::borrow<Hop>(&arg0.hops, 0);
        assert!(v3.step == 0, 13838436635472822301);
        assert!(v3.min_out > 0, 13836747789906739217);
        assert!(v3.max_in == arg0.amount_in, 13839562543970123813);
        assert!(v3.type_in == arg0.type_in, 13838718123334565919);
        assert!(v3.max_refund == arg0.expected_refund && 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::settlement::refund_within_limit(arg0.amount_in, arg0.expected_refund), 13839844040421802023);
        if (v1 == 1) {
            assert!(v3.type_out == arg0.type_out, 13838718153399336991);
        } else {
            let v4 = 0x1::vector::borrow<Hop>(&arg0.hops, 1);
            assert!(v4.step == 1, 13838436691307397149);
            assert!(v4.max_in > 0 && v4.min_out > 0, 13836747845741314065);
            let v5 = if (v3.type_out == arg0.type_mid) {
                if (v4.type_in == arg0.type_mid) {
                    v4.type_out == arg0.type_out
                } else {
                    false
                }
            } else {
                false
            };
            assert!(v5, 13838718192054042655);
            assert!(v4.pool_id != v3.pool_id, 13839281150597660707);
            assert!(v4.max_refund == 0, 13839844104846311463);
        };
    }

    public fun chain_id(arg0: &Quote) : vector<u8> {
        arg0.chain_id
    }

    public fun config_id(arg0: &Quote) : address {
        arg0.config_id
    }

    fun decode(arg0: vector<u8>) : Quote {
        let v0 = 0x2::bcs::new(arg0);
        let v1 = 0x2::bcs::peel_u8(&mut v0);
        assert!(v1 == 1, 13835058557793599493);
        let v2 = &mut v0;
        let v3 = &mut v0;
        let v4 = &mut v0;
        let v5 = &mut v0;
        let v6 = Quote{
            version             : v1,
            chain_id            : 0x2::bcs::peel_vec_u8(&mut v0),
            config_id           : 0x2::bcs::peel_address(&mut v0),
            signer_epoch        : 0x2::bcs::peel_u64(&mut v0),
            quote_id            : 0x2::bcs::peel_vec_u8(&mut v0),
            sender              : 0x2::bcs::peel_address(&mut v0),
            recipient           : 0x2::bcs::peel_address(&mut v0),
            refund_to           : 0x2::bcs::peel_address(&mut v0),
            sequence            : 0x2::bcs::peel_u64(&mut v0),
            issued_ms           : 0x2::bcs::peel_u64(&mut v0),
            expires_ms          : 0x2::bcs::peel_u64(&mut v0),
            snapshot_checkpoint : 0x2::bcs::peel_u64(&mut v0),
            snapshot_digest     : 0x2::bcs::peel_vec_u8(&mut v0),
            type_in             : peel_string(v2),
            type_mid            : peel_string(v3),
            type_out            : peel_string(v4),
            amount_in           : 0x2::bcs::peel_u64(&mut v0),
            expected_refund     : 0x2::bcs::peel_u64(&mut v0),
            expected_gross      : 0x2::bcs::peel_u64(&mut v0),
            quoted_net          : 0x2::bcs::peel_u64(&mut v0),
            min_net             : 0x2::bcs::peel_u64(&mut v0),
            slippage_bps        : 0x2::bcs::peel_u64(&mut v0),
            fee_bps             : 0x2::bcs::peel_u64(&mut v0),
            treasury            : 0x2::bcs::peel_address(&mut v0),
            deep_mode           : 0x2::bcs::peel_u8(&mut v0),
            gas_budget          : 0x2::bcs::peel_u64(&mut v0),
            gas_price           : 0x2::bcs::peel_u64(&mut v0),
            hops                : peel_hops(v5),
        };
        assert!(0x2::bcs::to_bytes<Quote>(&v6) == arg0, 13835340170209394695);
        v6
    }

    public fun deep_mode(arg0: &Quote) : u8 {
        arg0.deep_mode
    }

    public fun expected_gross(arg0: &Quote) : u64 {
        arg0.expected_gross
    }

    public fun expected_refund(arg0: &Quote) : u64 {
        arg0.expected_refund
    }

    public fun expires_ms(arg0: &Quote) : u64 {
        arg0.expires_ms
    }

    public fun fee_bps(arg0: &Quote) : u64 {
        arg0.fee_bps
    }

    public fun gas_budget(arg0: &Quote) : u64 {
        arg0.gas_budget
    }

    public fun gas_price(arg0: &Quote) : u64 {
        arg0.gas_price
    }

    public fun hop_adapter(arg0: &Hop) : 0x1::ascii::String {
        arg0.adapter
    }

    public fun hop_forward(arg0: &Hop) : bool {
        arg0.forward
    }

    public fun hop_max_in(arg0: &Hop) : u64 {
        arg0.max_in
    }

    public fun hop_max_refund(arg0: &Hop) : u64 {
        arg0.max_refund
    }

    public fun hop_min_out(arg0: &Hop) : u64 {
        arg0.min_out
    }

    public fun hop_pool_id(arg0: &Hop) : 0x2::object::ID {
        0x2::object::id_from_address(arg0.pool_id)
    }

    public fun hop_sqrt_price_limit(arg0: &Hop) : u128 {
        arg0.sqrt_price_limit
    }

    public fun hop_step(arg0: &Hop) : u8 {
        arg0.step
    }

    public fun hop_type_in(arg0: &Hop) : 0x1::ascii::String {
        arg0.type_in
    }

    public fun hop_type_out(arg0: &Hop) : 0x1::ascii::String {
        arg0.type_out
    }

    public fun hops(arg0: &Quote) : &vector<Hop> {
        &arg0.hops
    }

    public fun issued_ms(arg0: &Quote) : u64 {
        arg0.issued_ms
    }

    public fun min_net(arg0: &Quote) : u64 {
        arg0.min_net
    }

    fun peel_hop(arg0: &mut 0x2::bcs::BCS) : Hop {
        let v0 = 0x2::bcs::peel_u8(arg0);
        let v1 = peel_string(arg0);
        let v2 = 0x2::bcs::peel_address(arg0);
        let v3 = 0x2::bcs::peel_bool(arg0);
        let v4 = peel_string(arg0);
        let v5 = peel_string(arg0);
        Hop{
            step             : v0,
            adapter          : v1,
            pool_id          : v2,
            forward          : v3,
            type_in          : v4,
            type_out         : v5,
            max_in           : 0x2::bcs::peel_u64(arg0),
            min_out          : 0x2::bcs::peel_u64(arg0),
            sqrt_price_limit : 0x2::bcs::peel_u128(arg0),
            max_refund       : 0x2::bcs::peel_u64(arg0),
        }
    }

    fun peel_hops(arg0: &mut 0x2::bcs::BCS) : vector<Hop> {
        let v0 = 0x2::bcs::peel_vec_length(arg0);
        assert!(v0 == 1 || v0 == 2, 13838154954337550363);
        let v1 = peel_hop(arg0);
        let v2 = 0x1::vector::empty<Hop>();
        0x1::vector::push_back<Hop>(&mut v2, v1);
        if (v0 == 2) {
            0x1::vector::push_back<Hop>(&mut v2, peel_hop(arg0));
        };
        v2
    }

    fun peel_string(arg0: &mut 0x2::bcs::BCS) : 0x1::ascii::String {
        0x1::ascii::string(0x2::bcs::peel_vec_u8(arg0))
    }

    public fun quote_id(arg0: &Quote) : vector<u8> {
        arg0.quote_id
    }

    public fun quoted_net(arg0: &Quote) : u64 {
        arg0.quoted_net
    }

    public fun recipient(arg0: &Quote) : address {
        arg0.recipient
    }

    public fun refund_to(arg0: &Quote) : address {
        arg0.refund_to
    }

    public fun sender(arg0: &Quote) : address {
        arg0.sender
    }

    public fun sequence(arg0: &Quote) : u64 {
        arg0.sequence
    }

    public fun signer_epoch(arg0: &Quote) : u64 {
        arg0.signer_epoch
    }

    public fun signing_message(arg0: &vector<u8>) : vector<u8> {
        let v0 = b"SCALLOP_AGG_QUOTE_V1";
        0x1::vector::append<u8>(&mut v0, *arg0);
        v0
    }

    public fun slippage_bps(arg0: &Quote) : u64 {
        arg0.slippage_bps
    }

    public fun snapshot_checkpoint(arg0: &Quote) : u64 {
        arg0.snapshot_checkpoint
    }

    public fun snapshot_digest(arg0: &Quote) : vector<u8> {
        arg0.snapshot_digest
    }

    public fun treasury(arg0: &Quote) : address {
        arg0.treasury
    }

    public fun type_in(arg0: &Quote) : 0x1::ascii::String {
        arg0.type_in
    }

    public fun type_mid(arg0: &Quote) : 0x1::ascii::String {
        arg0.type_mid
    }

    public fun type_out(arg0: &Quote) : 0x1::ascii::String {
        arg0.type_out
    }

    public fun verify_and_decode(arg0: vector<u8>, arg1: &vector<u8>, arg2: &vector<u8>) : Quote {
        let v0 = signing_message(&arg0);
        assert!(0x2::ed25519::ed25519_verify(arg1, arg2, &v0), 13835621477682511881);
        decode(arg0)
    }

    public fun version(arg0: &Quote) : u8 {
        arg0.version
    }

    // decompiled from Move bytecode v7
}

