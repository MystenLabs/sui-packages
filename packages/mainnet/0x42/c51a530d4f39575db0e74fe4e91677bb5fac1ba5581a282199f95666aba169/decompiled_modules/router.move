module 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router {
    struct NoMid {
        dummy_field: bool,
    }

    struct Route<phantom T0, phantom T1, phantom T2> {
        route_id: address,
        quote: 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::Quote,
        next_step: u64,
        input: 0x2::balance::Balance<T0>,
        refund: 0x2::balance::Balance<T0>,
        mid: 0x2::balance::Balance<T1>,
        output: 0x2::balance::Balance<T2>,
        hops: vector<HopSummary>,
    }

    struct Step<phantom T0, phantom T1, phantom T2> {
        route: Route<T0, T1, T2>,
        index: u64,
        amount_in: u64,
    }

    struct HopSummary has copy, drop, store {
        adapter: 0x1::ascii::String,
        venue: u8,
        generation: u64,
        pool_id: 0x2::object::ID,
        forward: bool,
        type_in: 0x1::ascii::String,
        type_out: 0x1::ascii::String,
        amount_in: u64,
        refund: u64,
        amount_out: u64,
    }

    struct RouteSettled has copy, drop {
        route_id: address,
        quote_id: vector<u8>,
        quote_version: u8,
        core_version: u64,
        config_id: 0x2::object::ID,
        signer_epoch: u64,
        sequence: u64,
        snapshot_checkpoint: u64,
        snapshot_digest: vector<u8>,
        sender: address,
        recipient: address,
        refund_to: address,
        type_in: 0x1::ascii::String,
        type_mid: 0x1::ascii::String,
        type_out: 0x1::ascii::String,
        amount_in: u64,
        refund_in: u64,
        refund_mid: u64,
        gross: u64,
        quoted_net: u64,
        min_net: u64,
        fee_bps: u64,
        fee: u64,
        surplus: u64,
        net: u64,
        treasury: address,
        hops: vector<HopSummary>,
    }

    fun assert_hop(arg0: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::Quote, arg2: u64) : (u8, u64) {
        let v0 = 0x1::vector::borrow<0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::Hop>(0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::hops(arg1), arg2);
        let (v1, v2) = 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::registry::assert_hop(0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::registry(arg0), 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::hop_adapter(v0), 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::hop_pool_id(v0), 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::hop_forward(v0), 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::hop_type_in(v0), 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::hop_type_out(v0), 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::sender(arg1));
        if (v1 == 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::registry::venue_deepbook_v3()) {
            assert!(0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::hop_sqrt_price_limit(v0) == 0, 13838718995212664859);
        } else {
            assert!(0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::hop_sqrt_price_limit(v0) > 0 && 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::hop_max_refund(v0) == 0, 13838719003802599451);
        };
        (v1, v2)
    }

    fun assert_hops(arg0: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::Quote) {
        let (_, _) = assert_hop(arg0, arg1, 0);
        if (0x1::vector::length<0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::Hop>(0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::hops(arg1)) == 2) {
            let (_, _) = assert_hop(arg0, arg1, 1);
        };
    }

    fun assert_policy(arg0: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::Quote) {
        assert!(0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::chain_id(arg1) == 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::chain_id(arg0), 13835059674484834305);
        let v0 = 0x2::object::id<0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config>(arg0);
        assert!(0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::config_id(arg1) == 0x2::object::id_to_address(&v0), 13835341153756643331);
        assert!(0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::signer_epoch(arg1) == 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::signer_epoch(arg0), 13835622633028452357);
        assert!(0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::fee_bps(arg1) == 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::fee_bps(arg0), 13835904112300261383);
        assert!(0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::treasury(arg1) == 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::treasury(arg0), 13836185591572070409);
    }

    fun assert_step<T0, T1, T2, T3, T4: key>(arg0: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg1: &Route<T0, T1, T2>, arg2: u64, arg3: &T3, arg4: &T4, arg5: bool) : (u8, u64) {
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::assert_running(arg0);
        let v0 = &arg1.quote;
        assert_policy(arg0, v0);
        let v1 = 0x1::vector::borrow<0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::Hop>(0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::hops(v0), arg2);
        assert!(0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::hop_adapter(v1) == 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::registry::type_string<T3>(), 13839282035360661535);
        assert!(0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::hop_pool_id(v1) == 0x2::object::id<T4>(arg4), 13839563514632470561);
        assert!(0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::hop_forward(v1) == arg5, 13839844993904279587);
        let (v2, v3) = assert_hop(arg0, v0, arg2);
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::registry::assert_pool_type<T4>(0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::registry(arg0), 0x2::object::id<T4>(arg4));
        (v2, v3)
    }

    fun assert_time(arg0: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::Quote, arg1: &0x2::clock::Clock) {
        let v0 = 0x2::clock::timestamp_ms(arg1);
        assert!(0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::issued_ms(arg0) <= v0, 13837030042272399375);
        assert!(v0 < 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::expires_ms(arg0), 13837311521544208401);
    }

    public fun begin<T0, T1, T2>(arg0: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg1: &mut 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::sequence::Sequence, arg2: vector<u8>, arg3: vector<u8>, arg4: 0x2::coin::Coin<T0>, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : Route<T0, T1, T2> {
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::assert_running(arg0);
        let v0 = 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::signer_key(arg0);
        begin_verified<T0, T1, T2>(arg0, arg1, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::verify_and_decode(arg2, &arg3, &v0), arg4, arg5, arg6)
    }

    fun begin_verified<T0, T1, T2>(arg0: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg1: &mut 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::sequence::Sequence, arg2: 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::Quote, arg3: 0x2::coin::Coin<T0>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : Route<T0, T1, T2> {
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::assert_well_formed(&arg2);
        assert_policy(arg0, &arg2);
        assert_time(&arg2, arg4);
        assert!(0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::expires_ms(&arg2) - 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::issued_ms(&arg2) <= 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::max_quote_window_ms(arg0), 13837592081693016083);
        assert!(0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::sender(&arg2) == 0x2::tx_context::sender(arg5), 13836466186080616459);
        let v0 = 0x2::tx_context::sponsor(arg5);
        assert!(0x1::option::is_none<address>(&v0), 13836747665352425485);
        assert!(0x2::tx_context::gas_price(arg5) <= 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::gas_price(&arg2) && 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::gas_price(&arg2) <= 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::max_gas_price(arg0), 13837873569554759701);
        let v1 = 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::registry::type_string<T1>();
        let v2 = if (0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::type_in(&arg2) == 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::registry::type_string<T0>()) {
            if (0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::type_mid(&arg2) == v1) {
                0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::type_out(&arg2) == 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::registry::type_string<T2>()
            } else {
                false
            }
        } else {
            false
        };
        assert!(v2, 13838155074596372503);
        assert!(0x1::vector::length<0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::Hop>(0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::hops(&arg2)) == 1 == v1 == 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::registry::type_string<NoMid>(), 13838155087481274391);
        assert_hops(arg0, &arg2);
        assert!(0x2::coin::value<T0>(&arg3) == 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::amount_in(&arg2), 13838436571048050713);
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::sequence::consume(arg1, arg0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::sequence(&arg2), arg5);
        Route<T0, T1, T2>{
            route_id  : 0x2::tx_context::fresh_object_address(arg5),
            quote     : arg2,
            next_step : 0,
            input     : 0x2::coin::into_balance<T0>(arg3),
            refund    : 0x2::balance::zero<T0>(),
            mid       : 0x2::balance::zero<T1>(),
            output    : 0x2::balance::zero<T2>(),
            hops      : 0x1::vector::empty<HopSummary>(),
        }
    }

    public fun close_direct<T0, T1, T2, T3: key>(arg0: Step<T0, NoMid, T1>, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: &T2, arg3: &T3, arg4: bool, arg5: 0x2::balance::Balance<T0>, arg6: 0x2::balance::Balance<T1>) : Route<T0, NoMid, T1> {
        let Step {
            route     : v0,
            index     : v1,
            amount_in : v2,
        } = arg0;
        let v3 = v0;
        assert!(v1 == 0 && 0x1::vector::length<0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::Hop>(0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::hops(&v3.quote)) == 1, 13838999709980295197);
        let v4 = &mut v3;
        record_step<T0, NoMid, T1, T2, T3>(arg1, v4, v1, arg2, arg3, arg4, v2, 0x2::balance::value<T0>(&arg5), 0x2::balance::value<T1>(&arg6));
        0x2::balance::join<T0>(&mut v3.refund, arg5);
        0x2::balance::join<T1>(&mut v3.output, arg6);
        v3
    }

    public fun close_first<T0, T1, T2, T3, T4: key>(arg0: Step<T0, T1, T2>, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: &T3, arg3: &T4, arg4: bool, arg5: 0x2::balance::Balance<T0>, arg6: 0x2::balance::Balance<T1>) : Route<T0, T1, T2> {
        let Step {
            route     : v0,
            index     : v1,
            amount_in : v2,
        } = arg0;
        let v3 = v0;
        assert!(v1 == 0 && 0x1::vector::length<0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::Hop>(0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::hops(&v3.quote)) == 2, 13838999851714215965);
        let v4 = &mut v3;
        record_step<T0, T1, T2, T3, T4>(arg1, v4, v1, arg2, arg3, arg4, v2, 0x2::balance::value<T0>(&arg5), 0x2::balance::value<T1>(&arg6));
        0x2::balance::join<T0>(&mut v3.refund, arg5);
        0x2::balance::join<T1>(&mut v3.mid, arg6);
        v3
    }

    public fun close_second<T0, T1, T2, T3, T4: key>(arg0: Step<T0, T1, T2>, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: &T3, arg3: &T4, arg4: bool, arg5: 0x2::balance::Balance<T1>, arg6: 0x2::balance::Balance<T2>) : Route<T0, T1, T2> {
        let Step {
            route     : v0,
            index     : v1,
            amount_in : v2,
        } = arg0;
        let v3 = v0;
        assert!(v1 == 1, 13838999997743104029);
        assert!(0x2::balance::value<T1>(&arg5) == 0, 13840970326875963435);
        let v4 = &mut v3;
        record_step<T0, T1, T2, T3, T4>(arg1, v4, v1, arg2, arg3, arg4, v2, 0, 0x2::balance::value<T2>(&arg6));
        0x2::balance::destroy_zero<T1>(arg5);
        0x2::balance::join<T2>(&mut v3.output, arg6);
        v3
    }

    public fun finish<T0, T1, T2>(arg0: Route<T0, T1, T2>, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T2> {
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::assert_running(arg1);
        let Route {
            route_id  : v0,
            quote     : v1,
            next_step : v2,
            input     : v3,
            refund    : v4,
            mid       : v5,
            output    : v6,
            hops      : v7,
        } = arg0;
        let v8 = v6;
        let v9 = v4;
        let v10 = v1;
        assert!(v2 == 0x1::vector::length<0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::Hop>(0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::hops(&v10)), 13841251892047118381);
        assert_policy(arg1, &v10);
        assert_time(&v10, arg2);
        assert_hops(arg1, &v10);
        0x2::balance::destroy_zero<T0>(v3);
        0x2::balance::destroy_zero<T1>(v5);
        let v11 = 0x2::balance::value<T0>(&v9);
        assert!(v11 == 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::expected_refund(&v10), 13840688972158205993);
        let v12 = 0x2::balance::value<T2>(&v8);
        let (v13, v14, _) = 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::settlement::split(v12, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::fee_bps(&v10), 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::quoted_net(&v10));
        let v16 = 0x2::balance::value<T2>(&v8);
        assert!(v16 >= 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::min_net(&v10), 13841533427153502255);
        send<T2>(0x2::balance::split<T2>(&mut v8, v13 + v14), 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::treasury(&v10), arg3);
        send<T0>(v9, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::refund_to(&v10), arg3);
        let v17 = RouteSettled{
            route_id            : v0,
            quote_id            : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::quote_id(&v10),
            quote_version       : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::version(&v10),
            core_version        : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::version(arg1),
            config_id           : 0x2::object::id<0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config>(arg1),
            signer_epoch        : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::signer_epoch(&v10),
            sequence            : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::sequence(&v10),
            snapshot_checkpoint : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::snapshot_checkpoint(&v10),
            snapshot_digest     : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::snapshot_digest(&v10),
            sender              : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::sender(&v10),
            recipient           : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::recipient(&v10),
            refund_to           : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::refund_to(&v10),
            type_in             : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::type_in(&v10),
            type_mid            : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::type_mid(&v10),
            type_out            : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::type_out(&v10),
            amount_in           : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::amount_in(&v10),
            refund_in           : v11,
            refund_mid          : 0,
            gross               : v12,
            quoted_net          : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::quoted_net(&v10),
            min_net             : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::min_net(&v10),
            fee_bps             : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::fee_bps(&v10),
            fee                 : v13,
            surplus             : v14,
            net                 : v16,
            treasury            : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::treasury(&v10),
            hops                : v7,
        };
        report(v17);
        0x2::coin::from_balance<T2>(v8, arg3)
    }

    public fun open_direct<T0, T1, T2, T3: key>(arg0: Route<T0, NoMid, T1>, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: &T2, arg3: &T3, arg4: bool) : (0x2::balance::Balance<T0>, Step<T0, NoMid, T1>) {
        assert!(0x1::vector::length<0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::Hop>(0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::hops(&arg0.quote)) == 1 && arg0.next_step == 0, 13838999632670883869);
        let (_, _) = assert_step<T0, NoMid, T1, T2, T3>(arg1, &arg0, 0, arg2, arg3, arg4);
        let v2 = 0x2::balance::withdraw_all<T0>(&mut arg0.input);
        let v3 = Step<T0, NoMid, T1>{
            route     : arg0,
            index     : 0,
            amount_in : 0x2::balance::value<T0>(&v2),
        };
        (v2, v3)
    }

    public fun open_first<T0, T1, T2, T3, T4: key>(arg0: Route<T0, T1, T2>, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: &T3, arg3: &T4, arg4: bool) : (0x2::balance::Balance<T0>, Step<T0, T1, T2>) {
        assert!(0x1::vector::length<0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::Hop>(0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::hops(&arg0.quote)) == 2 && arg0.next_step == 0, 13838999774404804637);
        let (_, _) = assert_step<T0, T1, T2, T3, T4>(arg1, &arg0, 0, arg2, arg3, arg4);
        let v2 = 0x2::balance::withdraw_all<T0>(&mut arg0.input);
        let v3 = Step<T0, T1, T2>{
            route     : arg0,
            index     : 0,
            amount_in : 0x2::balance::value<T0>(&v2),
        };
        (v2, v3)
    }

    public fun open_second<T0, T1, T2, T3, T4: key>(arg0: Route<T0, T1, T2>, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: &T3, arg3: &T4, arg4: bool) : (0x2::balance::Balance<T1>, Step<T0, T1, T2>) {
        assert!(0x1::vector::length<0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::Hop>(0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::hops(&arg0.quote)) == 2 && arg0.next_step == 1, 13838999916138725405);
        let (_, _) = assert_step<T0, T1, T2, T3, T4>(arg1, &arg0, 1, arg2, arg3, arg4);
        let v2 = 0x2::balance::withdraw_all<T1>(&mut arg0.mid);
        let v3 = 0x2::balance::value<T1>(&v2);
        assert!(v3 <= 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::hop_max_in(0x1::vector::borrow<0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::Hop>(0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::hops(&arg0.quote), 1)), 13840125833225961509);
        let v4 = Step<T0, T1, T2>{
            route     : arg0,
            index     : 1,
            amount_in : v3,
        };
        (v2, v4)
    }

    fun record_step<T0, T1, T2, T3, T4: key>(arg0: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg1: &mut Route<T0, T1, T2>, arg2: u64, arg3: &T3, arg4: &T4, arg5: bool, arg6: u64, arg7: u64, arg8: u64) {
        let (v0, v1) = assert_step<T0, T1, T2, T3, T4>(arg0, arg1, arg2, arg3, arg4, arg5);
        let v2 = 0x1::vector::borrow<0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::Hop>(0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::hops(&arg1.quote), arg2);
        assert!(arg7 == 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::hop_max_refund(v2), 13840689504734150697);
        assert!(arg8 >= 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::hop_min_out(v2), 13840408034052276263);
        let v3 = HopSummary{
            adapter    : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::hop_adapter(v2),
            venue      : v0,
            generation : v1,
            pool_id    : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::hop_pool_id(v2),
            forward    : arg5,
            type_in    : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::hop_type_in(v2),
            type_out   : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::hop_type_out(v2),
            amount_in  : arg6,
            refund     : arg7,
            amount_out : arg8,
        };
        0x1::vector::push_back<HopSummary>(&mut arg1.hops, v3);
        arg1.next_step = arg2 + 1;
    }

    fun report(arg0: RouteSettled) {
        0x2::event::emit<RouteSettled>(arg0);
    }

    fun send<T0>(arg0: 0x2::balance::Balance<T0>, arg1: address, arg2: &mut 0x2::tx_context::TxContext) {
        if (0x2::balance::value<T0>(&arg0) == 0) {
            0x2::balance::destroy_zero<T0>(arg0);
        } else {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(arg0, arg2), arg1);
        };
    }

    public fun step_amount_in<T0, T1, T2>(arg0: &Step<T0, T1, T2>) : u64 {
        arg0.amount_in
    }

    public fun step_min_out<T0, T1, T2>(arg0: &Step<T0, T1, T2>) : u64 {
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::hop_min_out(0x1::vector::borrow<0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::Hop>(0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::hops(&arg0.route.quote), arg0.index))
    }

    public fun step_sqrt_price_limit<T0, T1, T2>(arg0: &Step<T0, T1, T2>) : u128 {
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::hop_sqrt_price_limit(0x1::vector::borrow<0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::Hop>(0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::quote::hops(&arg0.route.quote), arg0.index))
    }

    // decompiled from Move bytecode v7
}

