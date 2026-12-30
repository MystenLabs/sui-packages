module 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::return_receiver {
    struct BridgeSeenKey has copy, drop, store {
        coin_type: 0x1::type_name::TypeName,
    }

    struct BridgeSeen has drop, store {
        paused: bool,
        resumed_ms: u64,
    }

    struct ReturnCctpAuth has drop {
        dummy_field: bool,
    }

    struct ReturnReceiver has key {
        id: 0x2::object::UID,
        version: u64,
        entries: 0x2::table::Table<ReturnKey, ReturnEntry>,
        paused: bool,
        resumed_at_ms: u64,
    }

    struct ReturnKey has copy, drop, store {
        token_id: address,
        rid: u64,
    }

    struct ReturnEntry has copy, drop, store {
        vault: address,
        eid: u32,
        opened_ms: u64,
        status: u8,
        has_token: bool,
        token_amount: u64,
        usdc_expected: u64,
        ref_sqrt_price: u128,
        ref_ms: u64,
        has_usdc: bool,
        usdc_amount: u64,
        usdc_type: 0x1::option::Option<0x1::type_name::TypeName>,
        usdc_deposited: bool,
        binding: 0x1::option::Option<LegBinding>,
    }

    struct LegBinding has copy, drop, store {
        token_amount: u64,
        usdc_expected: u64,
        ref_sqrt_price: u128,
        ref_ms: u64,
    }

    struct PoolKey<phantom T0> has copy, drop, store {
        dummy_field: bool,
    }

    struct OwedKey<phantom T0> has copy, drop, store {
        dummy_field: bool,
    }

    struct CctpTxKey has copy, drop, store {
        dummy_field: bool,
    }

    struct CctpReceive {
        nonce: u256,
    }

    struct CctpChecked {
        token_id: address,
        rid: u64,
        vault: address,
        src_eid: u32,
        gross: u64,
        fee: u64,
        nonce: u256,
        hook_ok: bool,
        row_enabled: bool,
        binding: 0x1::option::Option<LegBinding>,
    }

    struct StuckKey<phantom T0> has copy, drop, store {
        dummy_field: bool,
    }

    struct StuckTokenKey<phantom T0> has copy, drop, store {
        token_id: address,
        vault: address,
    }

    struct StuckVaultKey<phantom T0> has copy, drop, store {
        vault: address,
    }

    struct StuckTotalKey<phantom T0> has copy, drop, store {
        dummy_field: bool,
    }

    struct ReturnTokenLegReceived has copy, drop {
        token_id: address,
        rid: u64,
        vault: address,
        amount: u64,
        usdc_expected: u64,
        ref_sqrt_price: u128,
        ref_ms: u64,
        held: bool,
    }

    struct ReturnUsdcLegRecorded has copy, drop {
        token_id: address,
        rid: u64,
        vault: address,
        amount: u64,
        fee: u64,
        nonce: u256,
    }

    struct ReturnUsdcDeposited has copy, drop {
        token_id: address,
        rid: u64,
        amount: u64,
        held: bool,
    }

    struct UsdcClaimed has copy, drop {
        quote: 0x1::ascii::String,
        amount: u64,
    }

    struct ReturnCompletedEvent has copy, drop {
        token_id: address,
        rid: u64,
        vault: address,
        ref_sqrt_price: u128,
        by_admin: bool,
    }

    struct ReturnExpired has copy, drop {
        token_id: address,
        rid: u64,
        vault: address,
        had_token: bool,
        had_usdc: bool,
    }

    struct UsdcLegStuck has copy, drop {
        token_id: address,
        rid: u64,
        vault: address,
        amount: u64,
        fee: u64,
        nonce: u256,
        hook_ok: bool,
    }

    struct StuckReassigned has copy, drop {
        token_id: address,
        from_vault: address,
        to_vault: address,
        amount: u64,
    }

    struct BridgeStateNoted has copy, drop {
        coin_type: 0x1::type_name::TypeName,
        paused: bool,
        resumed_ms: u64,
    }

    struct ReturnPaused has copy, drop {
        paused: bool,
        by_brake: bool,
    }

    struct StraySwept has copy, drop {
        vault: address,
        tokens: u64,
        quote: u64,
    }

    fun new(arg0: &mut 0x2::tx_context::TxContext) : ReturnReceiver {
        ReturnReceiver{
            id            : 0x2::object::new(arg0),
            version       : 1,
            entries       : 0x2::table::new<ReturnKey, ReturnEntry>(arg0),
            paused        : false,
            resumed_at_ms : 0,
        }
    }

    public fun is_paused(arg0: &ReturnReceiver) : bool {
        arg0.paused
    }

    public fun register_composer(arg0: &0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::DispatcherAdminCap, arg1: &0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::DispatcherConfig, arg2: &mut 0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::endpoint_v2::EndpointV2, arg3: vector<u8>, arg4: &mut 0x2::tx_context::TxContext) : address {
        0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::endpoint_v2::register_composer(arg2, 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::call_cap(arg1), arg3, arg4)
    }

    public fun set_composer_info(arg0: &0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::DispatcherAdminCap, arg1: &0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::DispatcherConfig, arg2: &mut 0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::endpoint_v2::EndpointV2, arg3: vector<u8>) {
        0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::endpoint_v2::set_composer_info(arg2, 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::call_cap(arg1), arg3);
    }

    public fun lz_compose<T0, T1>(arg0: &mut ReturnReceiver, arg1: &0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::DispatcherConfig, arg2: 0x28de9e8e087a6347001907fb698fdf8ab0467b342229b74b19264067aebc4ae9::call::Call<0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::lz_compose::LzComposeParam, 0x28de9e8e087a6347001907fb698fdf8ab0467b342229b74b19264067aebc4ae9::call::Void>, arg3: 0x2::transfer::Receiving<0xdcedfbd5aa43274ada0a8416766cc18718b5ee8be151ad5ed43ff941343395d9::compose_transfer::ComposeTransfer<T0>>, arg4: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg5: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg6: &mut 0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::MultichainVault<T0, T1>, arg7: &0x2::coin_registry::Currency<T0>, arg8: &0x17a7c3e26065d9ed8a3d0cd9d0ea64d6b575ab5fb36e58b98bd3ec8988f9fc29::registry::BridgeRegistry, arg9: &0x17a7c3e26065d9ed8a3d0cd9d0ea64d6b575ab5fb36e58b98bd3ec8988f9fc29::oft::OFT<T0>, arg10: &0x2::clock::Clock, arg11: &mut 0x2::tx_context::TxContext) {
        assert_live(arg0);
        0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::assert_version(arg1);
        let (v0, v1, v2, _, _, v5) = 0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::lz_compose::destroy(0x28de9e8e087a6347001907fb698fdf8ab0467b342229b74b19264067aebc4ae9::call::complete_and_destroy<0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::lz_compose::LzComposeParam>(arg2, 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::call_cap(arg1)));
        let v6 = v5;
        let v7 = v2;
        if (0x1::option::is_some<0x2::coin::Coin<0x2::sui::SUI>>(&v6)) {
            0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x1::option::destroy_some<0x2::coin::Coin<0x2::sui::SUI>>(v6), 0x2::tx_context::sender(arg11));
        } else {
            0x1::option::destroy_none<0x2::coin::Coin<0x2::sui::SUI>>(v6);
        };
        0x17a7c3e26065d9ed8a3d0cd9d0ea64d6b575ab5fb36e58b98bd3ec8988f9fc29::registry::assert_canonical<T0>(arg8, arg9);
        assert!(v0 == 0x17a7c3e26065d9ed8a3d0cd9d0ea64d6b575ab5fb36e58b98bd3ec8988f9fc29::oft::oft_cap_id<T0>(arg9), 4);
        let (v8, v9, v10) = 0xdcedfbd5aa43274ada0a8416766cc18718b5ee8be151ad5ed43ff941343395d9::compose_transfer::destroy<T0>(0x2::transfer::public_receive<0xdcedfbd5aa43274ada0a8416766cc18718b5ee8be151ad5ed43ff941343395d9::compose_transfer::ComposeTransfer<T0>>(&mut arg0.id, arg3));
        let v11 = v10;
        assert!(v8 == v0 && v9 == v1, 4);
        let v12 = 0xdcedfbd5aa43274ada0a8416766cc18718b5ee8be151ad5ed43ff941343395d9::oft_compose_msg_codec::decode(&v7);
        assert!(0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::has_network<T0, T1>(arg6, 0xdcedfbd5aa43274ada0a8416766cc18718b5ee8be151ad5ed43ff941343395d9::oft_compose_msg_codec::src_eid(&v12)), 5);
        assert!(0xdcedfbd5aa43274ada0a8416766cc18718b5ee8be151ad5ed43ff941343395d9::oft_compose_msg_codec::compose_from(&v12) == 0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::bytes32::from_address(0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::networks::compose_sender_of(0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::networks(arg1), 0xdcedfbd5aa43274ada0a8416766cc18718b5ee8be151ad5ed43ff941343395d9::oft_compose_msg_codec::src_eid(&v12))), 6);
        let v13 = 0x2::coin::value<T0>(&v11);
        assert!(0xdcedfbd5aa43274ada0a8416766cc18718b5ee8be151ad5ed43ff941343395d9::oft_compose_msg_codec::amount_ld(&v12) == v13 && v13 > 0, 8);
        let (v14, v15, v16, v17, v18) = 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::payload::decode_compose_payload(0xdcedfbd5aa43274ada0a8416766cc18718b5ee8be151ad5ed43ff941343395d9::oft_compose_msg_codec::compose_msg(&v12));
        assert!(v14 < 4294967296, 35);
        let v19 = scoped_rid(0xdcedfbd5aa43274ada0a8416766cc18718b5ee8be151ad5ed43ff941343395d9::oft_compose_msg_codec::src_eid(&v12), v14);
        assert!(v15 == 0x2::object::id_address<0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::MultichainVault<T0, T1>>(arg6), 7);
        let v20 = 0x2::clock::timestamp_ms(arg10);
        assert!(v18 <= v20 + 600000, 29);
        let v21 = 0x2::object::id_address<0x2::coin_registry::Currency<T0>>(arg7);
        let v22 = ReturnKey{
            token_id : v21,
            rid      : v19,
        };
        let v23 = 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::networks::binds_token_leg(0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::networks(arg1), 0xdcedfbd5aa43274ada0a8416766cc18718b5ee8be151ad5ed43ff941343395d9::oft_compose_msg_codec::src_eid(&v12));
        let v24 = !0x2::table::contains<ReturnKey, ReturnEntry>(&arg0.entries, v22);
        if (v24) {
            0x2::table::add<ReturnKey, ReturnEntry>(&mut arg0.entries, v22, new_entry(v15, 0xdcedfbd5aa43274ada0a8416766cc18718b5ee8be151ad5ed43ff941343395d9::oft_compose_msg_codec::src_eid(&v12), v20));
        };
        let v25 = 0x2::table::borrow_mut<ReturnKey, ReturnEntry>(&mut arg0.entries, v22);
        assert!(v25.vault == v15, 7);
        assert!(!v25.has_token, 9);
        let v26 = if (v16 == 0) {
            if (v24) {
                !v23
            } else {
                false
            }
        } else {
            false
        };
        if (v26) {
            v25.status = 2;
        };
        if (v23) {
            assert!(v25.has_usdc && 0x1::option::is_some<LegBinding>(&v25.binding), 37);
            assert!(binding_matches(0x1::option::borrow<LegBinding>(&v25.binding), v13, v16, v17, v18), 36);
        };
        v25.has_token = true;
        v25.token_amount = v13;
        v25.usdc_expected = v16;
        v25.ref_sqrt_price = v17;
        v25.ref_ms = v18;
        let v27 = v25.status == 0;
        if (v27) {
            0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::deposit_return<T0, T1, 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::MigrationAuth>(arg6, 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::migration_auth(), arg4, arg5, v19, 0x2::coin::into_balance<T0>(v11), 0x2::balance::zero<T1>());
        } else {
            0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::deposit_reserve<T0, T1, 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::MigrationAuth>(arg6, 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::migration_auth(), arg4, arg5, 0x2::coin::into_balance<T0>(v11), 0x2::balance::zero<T1>());
        };
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::report_bridged_out<T0, T1, 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::MigrationAuth>(arg6, 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::migration_auth(), arg4, arg5, 0x17a7c3e26065d9ed8a3d0cd9d0ea64d6b575ab5fb36e58b98bd3ec8988f9fc29::oft::escrow_value<T0>(arg9), arg10);
        let v28 = ReturnTokenLegReceived{
            token_id       : v21,
            rid            : v19,
            vault          : v15,
            amount         : v13,
            usdc_expected  : v16,
            ref_sqrt_price : v17,
            ref_ms         : v18,
            held           : v27,
        };
        0x2::event::emit<ReturnTokenLegReceived>(v28);
    }

    public fun resumed_at_ms(arg0: &ReturnReceiver) : u64 {
        arg0.resumed_at_ms
    }

    public fun version(arg0: &ReturnReceiver) : u64 {
        arg0.version
    }

    public fun complete_return_quote_first<T0, T1>(arg0: &mut ReturnReceiver, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg2: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg3: &mut 0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::MultichainVault<T0, T1>, arg4: &0x2::coin_registry::Currency<T0>, arg5: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg6: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg7: u64, arg8: &0x2::clock::Clock) {
        assert_live(arg0);
        let (v0, v1) = begin_complete<T0, T1>(arg0, arg3, arg4, arg7, 0x1::option::none<u128>(), arg8);
        if (v1) {
            0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::assert_checkpoint_spot<T0, T1>(arg3, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T1, T0>(arg6), arg8);
        };
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::complete_return_quote_first<T0, T1, 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::MigrationAuth>(arg3, 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::migration_auth(), arg1, arg2, arg5, arg6, arg7, v0, arg8);
    }

    public fun complete_return_token_first<T0, T1>(arg0: &mut ReturnReceiver, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg2: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg3: &mut 0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::MultichainVault<T0, T1>, arg4: &0x2::coin_registry::Currency<T0>, arg5: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg6: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg7: u64, arg8: &0x2::clock::Clock) {
        assert_live(arg0);
        let (v0, v1) = begin_complete<T0, T1>(arg0, arg3, arg4, arg7, 0x1::option::none<u128>(), arg8);
        if (v1) {
            0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::assert_checkpoint_spot<T0, T1>(arg3, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg6), arg8);
        };
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::complete_return_token_first<T0, T1, 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::MigrationAuth>(arg3, 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::migration_auth(), arg1, arg2, arg5, arg6, arg7, v0, arg8);
    }

    fun assert_version(arg0: &ReturnReceiver) {
        assert!(arg0.version == 1, 0);
    }

    fun add_u64<T0: copy + drop + store>(arg0: &mut 0x2::object::UID, arg1: T0, arg2: u64) {
        if (!0x2::dynamic_field::exists<T0>(arg0, arg1)) {
            0x2::dynamic_field::add<T0, u64>(arg0, arg1, 0);
        };
        let v0 = 0x2::dynamic_field::borrow_mut<T0, u64>(arg0, arg1);
        *v0 = *v0 + arg2;
    }

    fun assert_live(arg0: &ReturnReceiver) {
        assert_version(arg0);
        assert!(!arg0.paused, 26);
    }

    fun begin_complete<T0, T1>(arg0: &mut ReturnReceiver, arg1: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::MultichainVault<T0, T1>, arg2: &0x2::coin_registry::Currency<T0>, arg3: u64, arg4: 0x1::option::Option<u128>, arg5: &0x2::clock::Clock) : (u128, bool) {
        assert_version(arg0);
        let v0 = 0x2::object::id_address<0x2::coin_registry::Currency<T0>>(arg2);
        let v1 = ReturnKey{
            token_id : v0,
            rid      : arg3,
        };
        assert!(0x2::table::contains<ReturnKey, ReturnEntry>(&arg0.entries, v1), 14);
        let v2 = 0x2::table::borrow_mut<ReturnKey, ReturnEntry>(&mut arg0.entries, v1);
        assert!(v2.vault == 0x2::object::id_address<0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::MultichainVault<T0, T1>>(arg1), 7);
        assert!(v2.status == 0, 15);
        let v3 = if (v2.has_token) {
            if (v2.has_usdc) {
                v2.usdc_deposited
            } else {
                false
            }
        } else {
            false
        };
        assert!(v3, 16);
        assert!(legs_match(v2), 36);
        v2.status = 1;
        let v4 = 0x1::option::is_some<u128>(&arg4);
        let v5 = !v4 && 0x2::clock::timestamp_ms(arg5) > v2.ref_ms + 7200000;
        let v6 = if (v4) {
            0x1::option::destroy_some<u128>(arg4)
        } else {
            assert!(0x2::clock::timestamp_ms(arg5) <= v2.ref_ms + 86400000, 17);
            0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::payload::ref_sqrt_price_usdc_per_token(v2.ref_sqrt_price, 0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::is_token_first<T0, T1>(arg1))
        };
        let v7 = ReturnCompletedEvent{
            token_id       : v0,
            rid            : arg3,
            vault          : v2.vault,
            ref_sqrt_price : v6,
            by_admin       : v4,
        };
        0x2::event::emit<ReturnCompletedEvent>(v7);
        (v6, v5)
    }

    fun binding_matches(arg0: &LegBinding, arg1: u64, arg2: u64, arg3: u128, arg4: u64) : bool {
        if (arg1 == arg0.token_amount) {
            if (arg2 == arg0.usdc_expected) {
                if (arg3 == arg0.ref_sqrt_price) {
                    arg4 == arg0.ref_ms
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        }
    }

    public fun bridge_seen<T0>(arg0: &ReturnReceiver) : (bool, u64) {
        let v0 = BridgeSeenKey{coin_type: 0x1::type_name::with_defining_ids<T0>()};
        if (!0x2::dynamic_field::exists<BridgeSeenKey>(&arg0.id, v0)) {
            return (false, 0)
        };
        let v1 = 0x2::dynamic_field::borrow<BridgeSeenKey, BridgeSeen>(&arg0.id, v0);
        (v1.paused, v1.resumed_ms)
    }

    public fun cctp_begin(arg0: &ReturnReceiver, arg1: vector<u8>, arg2: vector<u8>) : (0x16bcfcfc465f96281663a344641c017de84529370e11aa3879d0dce43ad6db87::receive_message::ReceiveMessageTicket<ReturnCctpAuth>, CctpReceive) {
        assert_version(arg0);
        let v0 = ReturnCctpAuth{dummy_field: false};
        let v1 = CctpReceive{nonce: 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::payload::cctp_nonce(&arg1)};
        (0x16bcfcfc465f96281663a344641c017de84529370e11aa3879d0dce43ad6db87::receive_message::create_receive_message_ticket<ReturnCctpAuth>(v0, arg1, arg2), v1)
    }

    public fun cctp_check(arg0: &mut ReturnReceiver, arg1: &0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::DispatcherConfig, arg2: CctpReceive, arg3: &0x16bcfcfc465f96281663a344641c017de84529370e11aa3879d0dce43ad6db87::receive_message::Receipt, arg4: &0x2::tx_context::TxContext) : CctpChecked {
        assert_version(arg0);
        check_inner(arg0, arg1, arg2, arg3, false, arg4)
    }

    public fun cctp_check_admin(arg0: &0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::DispatcherAdminCap, arg1: &mut ReturnReceiver, arg2: &0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::DispatcherConfig, arg3: CctpReceive, arg4: &0x16bcfcfc465f96281663a344641c017de84529370e11aa3879d0dce43ad6db87::receive_message::Receipt, arg5: &0x2::tx_context::TxContext) : CctpChecked {
        assert_version(arg1);
        check_inner(arg1, arg2, arg3, arg4, true, arg5)
    }

    public fun cctp_destination_caller() : address {
        let v0 = 0x1::type_name::into_string(0x1::type_name::with_defining_ids<ReturnCctpAuth>());
        0x2::address::from_bytes(0x2::hash::keccak256(0x1::ascii::as_bytes(&v0)))
    }

    public fun cctp_record<T0, T1>(arg0: &mut ReturnReceiver, arg1: CctpChecked, arg2: &0xeb14978abfe93a37c5d5bf86a0623b923553a5f0e794daac7724f1e2fdbfb830::handle_receive_message::MintReceipt<T1>, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::MultichainVault<T0, T1>, arg4: &0x2::coin_registry::Currency<T0>, arg5: &0x2::clock::Clock) {
        assert_live(arg0);
        let CctpChecked {
            token_id    : v0,
            rid         : v1,
            vault       : v2,
            src_eid     : v3,
            gross       : v4,
            fee         : v5,
            nonce       : v6,
            hook_ok     : v7,
            row_enabled : v8,
            binding     : v9,
        } = arg1;
        assert!(v8, 34);
        assert!(v7, 32);
        assert!(0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::has_network<T0, T1>(arg3, v3), 5);
        assert!(v2 == 0x2::object::id_address<0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::MultichainVault<T0, T1>>(arg3), 7);
        assert!(v0 == 0x2::object::id_address<0x2::coin_registry::Currency<T0>>(arg4), 31);
        let (_, v11, v12, v13) = 0xeb14978abfe93a37c5d5bf86a0623b923553a5f0e794daac7724f1e2fdbfb830::handle_receive_message::get_mint_details<T1>(arg2);
        assert!(v11 == 0x2::object::id_address<ReturnReceiver>(arg0), 12);
        let v14 = if (v13 == v5) {
            if ((v12 as u128) + (v5 as u128) == (v4 as u128)) {
                v12 > 0
            } else {
                false
            }
        } else {
            false
        };
        assert!(v14, 13);
        let v15 = ReturnKey{
            token_id : v0,
            rid      : v1,
        };
        if (!0x2::table::contains<ReturnKey, ReturnEntry>(&arg0.entries, v15)) {
            0x2::table::add<ReturnKey, ReturnEntry>(&mut arg0.entries, v15, new_entry(v2, v3, 0x2::clock::timestamp_ms(arg5)));
        };
        let v16 = 0x2::table::borrow_mut<ReturnKey, ReturnEntry>(&mut arg0.entries, v15);
        assert!(v16.vault == v2, 7);
        assert!(!v16.has_usdc, 9);
        v16.has_usdc = true;
        v16.usdc_amount = v12;
        v16.usdc_type = 0x1::option::some<0x1::type_name::TypeName>(0x1::type_name::with_original_ids<T1>());
        v16.binding = v9;
        let v17 = OwedKey<T1>{dummy_field: false};
        if (!0x2::dynamic_field::exists<OwedKey<T1>>(&arg0.id, v17)) {
            let v18 = OwedKey<T1>{dummy_field: false};
            0x2::dynamic_field::add<OwedKey<T1>, u64>(&mut arg0.id, v18, 0);
        };
        let v19 = OwedKey<T1>{dummy_field: false};
        let v20 = 0x2::dynamic_field::borrow_mut<OwedKey<T1>, u64>(&mut arg0.id, v19);
        *v20 = *v20 + v12;
        let v21 = ReturnUsdcLegRecorded{
            token_id : v0,
            rid      : v1,
            vault    : v2,
            amount   : v12,
            fee      : v5,
            nonce    : v6,
        };
        0x2::event::emit<ReturnUsdcLegRecorded>(v21);
    }

    public fun cctp_record_stray<T0>(arg0: &0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::DispatcherAdminCap, arg1: &mut ReturnReceiver, arg2: CctpChecked, arg3: &0xeb14978abfe93a37c5d5bf86a0623b923553a5f0e794daac7724f1e2fdbfb830::handle_receive_message::MintReceipt<T0>) {
        assert_version(arg1);
        let CctpChecked {
            token_id    : v0,
            rid         : v1,
            vault       : v2,
            src_eid     : v3,
            gross       : v4,
            fee         : v5,
            nonce       : v6,
            hook_ok     : v7,
            row_enabled : _,
            binding     : _,
        } = arg2;
        let (_, v11, v12, v13) = 0xeb14978abfe93a37c5d5bf86a0623b923553a5f0e794daac7724f1e2fdbfb830::handle_receive_message::get_mint_details<T0>(arg3);
        assert!(v11 == 0x2::object::id_address<ReturnReceiver>(arg1), 12);
        let v14 = if (v13 == v5) {
            if ((v12 as u128) + (v5 as u128) == (v4 as u128)) {
                v12 > 0
            } else {
                false
            }
        } else {
            false
        };
        assert!(v14, 13);
        if (v7) {
            let v15 = ReturnKey{
                token_id : v0,
                rid      : v1,
            };
            let v16 = if (!0x2::table::contains<ReturnKey, ReturnEntry>(&arg1.entries, v15)) {
                true
            } else {
                let v17 = 0x2::table::borrow<ReturnKey, ReturnEntry>(&arg1.entries, v15);
                if (v17.vault != v2) {
                    true
                } else if (v17.eid != v3) {
                    true
                } else {
                    v17.has_usdc
                }
            };
            assert!(v16, 28);
            let v18 = &mut arg1.id;
            let v19 = StuckVaultKey<T0>{vault: v2};
            add_u64<StuckVaultKey<T0>>(v18, v19, v12);
            let v20 = &mut arg1.id;
            let v21 = StuckTotalKey<T0>{dummy_field: false};
            add_u64<StuckTotalKey<T0>>(v20, v21, v12);
            let v22 = &mut arg1.id;
            let v23 = StuckTokenKey<T0>{
                token_id : v0,
                vault    : v2,
            };
            add_u64<StuckTokenKey<T0>>(v22, v23, v12);
        } else {
            let v24 = &mut arg1.id;
            let v25 = StuckKey<T0>{dummy_field: false};
            add_u64<StuckKey<T0>>(v24, v25, v12);
        };
        let v26 = UsdcLegStuck{
            token_id : v0,
            rid      : v1,
            vault    : v2,
            amount   : v12,
            fee      : v5,
            nonce    : v6,
            hook_ok  : v7,
        };
        0x2::event::emit<UsdcLegStuck>(v26);
    }

    public fun cctp_token_messenger_identity() : address {
        let v0 = 0x1::type_name::into_string(0x1::type_name::with_defining_ids<0xeb14978abfe93a37c5d5bf86a0623b923553a5f0e794daac7724f1e2fdbfb830::message_transmitter_authenticator::MessageTransmitterAuthenticator>());
        0x2::address::from_bytes(0x2::hash::keccak256(0x1::ascii::as_bytes(&v0)))
    }

    fun check_inner(arg0: &mut ReturnReceiver, arg1: &0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::DispatcherConfig, arg2: CctpReceive, arg3: &0x16bcfcfc465f96281663a344641c017de84529370e11aa3879d0dce43ad6db87::receive_message::Receipt, arg4: bool, arg5: &0x2::tx_context::TxContext) : CctpChecked {
        0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::assert_version(arg1);
        let CctpReceive { nonce: v0 } = arg2;
        assert!(0x16bcfcfc465f96281663a344641c017de84529370e11aa3879d0dce43ad6db87::receive_message::nonce(arg3) == v0 && 0x16bcfcfc465f96281663a344641c017de84529370e11aa3879d0dce43ad6db87::receive_message::caller(arg3) == cctp_destination_caller(), 10);
        assert!(0x16bcfcfc465f96281663a344641c017de84529370e11aa3879d0dce43ad6db87::receive_message::recipient(arg3) == cctp_token_messenger_identity(), 23);
        let v1 = 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::networks(arg1);
        let v2 = 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::networks::eid_of_domain(v1, 0x16bcfcfc465f96281663a344641c017de84529370e11aa3879d0dce43ad6db87::receive_message::source_domain(arg3));
        assert!(0x1::option::is_some<u32>(&v2), 11);
        let (v3, v4, v5, v6) = 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::networks::return_source_of_domain_any(v1, 0x16bcfcfc465f96281663a344641c017de84529370e11aa3879d0dce43ad6db87::receive_message::source_domain(arg3));
        assert!(v6 || arg4, 34);
        assert!(0x16bcfcfc465f96281663a344641c017de84529370e11aa3879d0dce43ad6db87::receive_message::sender(arg3) == v4, 24);
        let v7 = *0x2::tx_context::digest(arg5);
        let v8 = CctpTxKey{dummy_field: false};
        if (0x2::dynamic_field::exists<CctpTxKey>(&arg0.id, v8)) {
            let v9 = CctpTxKey{dummy_field: false};
            let v10 = 0x2::dynamic_field::borrow_mut<CctpTxKey, vector<u8>>(&mut arg0.id, v9);
            assert!(*v10 != v7, 25);
            *v10 = v7;
        } else {
            let v11 = CctpTxKey{dummy_field: false};
            0x2::dynamic_field::add<CctpTxKey, vector<u8>>(&mut arg0.id, v11, v7);
        };
        let (v12, v13, v14, v15, v16) = 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::payload::decode_burn_body(0x16bcfcfc465f96281663a344641c017de84529370e11aa3879d0dce43ad6db87::receive_message::message_body(arg3));
        let v17 = v16;
        assert!(v12 == 0x2::object::id_address<ReturnReceiver>(arg0), 12);
        assert!(v14 == v5, 6);
        let v18 = if (v13 > 0) {
            if (v13 <= 18446744073709551615) {
                v15 < v13
            } else {
                false
            }
        } else {
            false
        };
        assert!(v18, 8);
        let v19 = 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::networks::binds_token_leg(v1, v3);
        let v20 = if (v19) {
            0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::payload::bound_hook_data_len()
        } else {
            0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::payload::hook_data_len()
        };
        let v21 = 0x1::vector::length<u8>(&v17) == v20;
        let v22 = 0x1::option::none<LegBinding>();
        let (v23, v24, v25) = if (!v21) {
            (@0x0, 0, @0x0)
        } else {
            let (v26, v27, v28) = if (v19) {
                let (v29, v30, v31, v32, v33, v34, v35) = 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::payload::decode_bound_hook_data(&v17);
                let v36 = LegBinding{
                    token_amount   : v32,
                    usdc_expected  : v33,
                    ref_sqrt_price : v34,
                    ref_ms         : v35,
                };
                v22 = 0x1::option::some<LegBinding>(v36);
                (v30, v31, v29)
            } else {
                let (v37, v38, v39) = 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::payload::decode_hook_data(&v17);
                (v38, v39, v37)
            };
            (v28, v26, v27)
        };
        let v40 = v21 && v24 < 4294967296;
        let v41 = if (v40) {
            scoped_rid(v3, v24)
        } else {
            0
        };
        CctpChecked{
            token_id    : v23,
            rid         : v41,
            vault       : v25,
            src_eid     : v3,
            gross       : (v13 as u64),
            fee         : (v15 as u64),
            nonce       : v0,
            hook_ok     : v40,
            row_enabled : v6,
            binding     : v22,
        }
    }

    public fun claim_usdc<T0>(arg0: &mut ReturnReceiver, arg1: 0x2::transfer::Receiving<0x2::coin::Coin<T0>>) {
        assert_version(arg0);
        let v0 = 0x2::transfer::public_receive<0x2::coin::Coin<T0>>(&mut arg0.id, arg1);
        let v1 = PoolKey<T0>{dummy_field: false};
        if (!0x2::dynamic_field::exists<PoolKey<T0>>(&arg0.id, v1)) {
            let v2 = PoolKey<T0>{dummy_field: false};
            0x2::dynamic_field::add<PoolKey<T0>, 0x2::balance::Balance<T0>>(&mut arg0.id, v2, 0x2::balance::zero<T0>());
        };
        let v3 = PoolKey<T0>{dummy_field: false};
        0x2::balance::join<T0>(0x2::dynamic_field::borrow_mut<PoolKey<T0>, 0x2::balance::Balance<T0>>(&mut arg0.id, v3), 0x2::coin::into_balance<T0>(v0));
        let v4 = UsdcClaimed{
            quote  : 0x1::type_name::into_string(0x1::type_name::with_original_ids<T0>()),
            amount : 0x2::coin::value<T0>(&v0),
        };
        0x2::event::emit<UsdcClaimed>(v4);
    }

    public fun complete_return_admin_quote_first<T0, T1>(arg0: &0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::DispatcherAdminCap, arg1: &mut ReturnReceiver, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg4: &mut 0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::MultichainVault<T0, T1>, arg5: &0x2::coin_registry::Currency<T0>, arg6: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg7: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg8: u64, arg9: u128, arg10: &0x2::clock::Clock) {
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::assert_checkpoint_spot<T0, T1>(arg4, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T1, T0>(arg7), arg10);
        let (v0, _) = begin_complete<T0, T1>(arg1, arg4, arg5, arg8, 0x1::option::some<u128>(arg9), arg10);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::complete_return_quote_first<T0, T1, 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::MigrationAuth>(arg4, 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::migration_auth(), arg2, arg3, arg6, arg7, arg8, v0, arg10);
    }

    public fun complete_return_admin_token_first<T0, T1>(arg0: &0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::DispatcherAdminCap, arg1: &mut ReturnReceiver, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg4: &mut 0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::MultichainVault<T0, T1>, arg5: &0x2::coin_registry::Currency<T0>, arg6: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg7: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg8: u64, arg9: u128, arg10: &0x2::clock::Clock) {
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::assert_checkpoint_spot<T0, T1>(arg4, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg7), arg10);
        let (v0, _) = begin_complete<T0, T1>(arg1, arg4, arg5, arg8, 0x1::option::some<u128>(arg9), arg10);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::complete_return_token_first<T0, T1, 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::MigrationAuth>(arg4, 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::migration_auth(), arg2, arg3, arg6, arg7, arg8, v0, arg10);
    }

    public fun composer(arg0: &0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::DispatcherConfig) : address {
        0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::lz_sender(arg0)
    }

    public fun deposit_usdc<T0, T1>(arg0: &mut ReturnReceiver, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg2: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg3: &mut 0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::MultichainVault<T0, T1>, arg4: &0x2::coin_registry::Currency<T0>, arg5: u64) {
        assert_live(arg0);
        deposit_usdc_inner<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5);
    }

    public fun deposit_usdc_admin<T0, T1>(arg0: &0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::DispatcherAdminCap, arg1: &mut ReturnReceiver, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg4: &mut 0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::MultichainVault<T0, T1>, arg5: &0x2::coin_registry::Currency<T0>, arg6: u64) {
        assert_version(arg1);
        deposit_usdc_inner<T0, T1>(arg1, arg2, arg3, arg4, arg5, arg6);
    }

    fun deposit_usdc_inner<T0, T1>(arg0: &mut ReturnReceiver, arg1: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg2: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg3: &mut 0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::MultichainVault<T0, T1>, arg4: &0x2::coin_registry::Currency<T0>, arg5: u64) {
        let v0 = 0x2::object::id_address<0x2::coin_registry::Currency<T0>>(arg4);
        let v1 = ReturnKey{
            token_id : v0,
            rid      : arg5,
        };
        assert!(0x2::table::contains<ReturnKey, ReturnEntry>(&arg0.entries, v1), 14);
        let v2 = *0x2::table::borrow<ReturnKey, ReturnEntry>(&arg0.entries, v1);
        assert!(v2.vault == 0x2::object::id_address<0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::MultichainVault<T0, T1>>(arg3), 7);
        assert!(v2.has_usdc, 19);
        assert!(!v2.usdc_deposited, 20);
        assert!(v2.usdc_type == 0x1::option::some<0x1::type_name::TypeName>(0x1::type_name::with_original_ids<T1>()), 21);
        assert!(usdc_claimed<T1>(arg0) >= v2.usdc_amount, 22);
        let v3 = PoolKey<T1>{dummy_field: false};
        0x2::table::borrow_mut<ReturnKey, ReturnEntry>(&mut arg0.entries, v1).usdc_deposited = true;
        let v4 = OwedKey<T1>{dummy_field: false};
        let v5 = 0x2::dynamic_field::borrow_mut<OwedKey<T1>, u64>(&mut arg0.id, v4);
        *v5 = *v5 - v2.usdc_amount;
        let v6 = v2.status == 0;
        if (v6) {
            0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::deposit_return<T0, T1, 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::MigrationAuth>(arg3, 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::migration_auth(), arg1, arg2, arg5, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(0x2::dynamic_field::borrow_mut<PoolKey<T1>, 0x2::balance::Balance<T1>>(&mut arg0.id, v3), v2.usdc_amount));
        } else {
            0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::deposit_reserve<T0, T1, 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::MigrationAuth>(arg3, 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::migration_auth(), arg1, arg2, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(0x2::dynamic_field::borrow_mut<PoolKey<T1>, 0x2::balance::Balance<T1>>(&mut arg0.id, v3), v2.usdc_amount));
        };
        let v7 = ReturnUsdcDeposited{
            token_id : v0,
            rid      : arg5,
            amount   : v2.usdc_amount,
            held     : v6,
        };
        0x2::event::emit<ReturnUsdcDeposited>(v7);
    }

    public fun entry(arg0: &ReturnReceiver, arg1: address, arg2: u64) : 0x1::option::Option<ReturnEntry> {
        let v0 = ReturnKey{
            token_id : arg1,
            rid      : arg2,
        };
        if (0x2::table::contains<ReturnKey, ReturnEntry>(&arg0.entries, v0)) {
            0x1::option::some<ReturnEntry>(*0x2::table::borrow<ReturnKey, ReturnEntry>(&arg0.entries, v0))
        } else {
            0x1::option::none<ReturnEntry>()
        }
    }

    public fun entry_eid(arg0: &ReturnEntry) : u32 {
        arg0.eid
    }

    public fun entry_opened_ms(arg0: &ReturnEntry) : u64 {
        arg0.opened_ms
    }

    public fun entry_ref(arg0: &ReturnEntry) : (u128, u64, u64) {
        (arg0.ref_sqrt_price, arg0.ref_ms, arg0.usdc_expected)
    }

    public fun entry_status(arg0: &ReturnEntry) : u8 {
        arg0.status
    }

    public fun entry_token(arg0: &ReturnEntry) : (bool, u64) {
        (arg0.has_token, arg0.token_amount)
    }

    public fun entry_usdc(arg0: &ReturnEntry) : (bool, u64, bool) {
        (arg0.has_usdc, arg0.usdc_amount, arg0.usdc_deposited)
    }

    public fun entry_vault(arg0: &ReturnEntry) : address {
        arg0.vault
    }

    fun expire_inner<T0, T1>(arg0: &mut ReturnReceiver, arg1: &0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::DispatcherConfig, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg4: &mut 0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::MultichainVault<T0, T1>, arg5: &0x2::coin_registry::Currency<T0>, arg6: u64, arg7: bool, arg8: &0x2::clock::Clock) {
        0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::assert_version(arg1);
        let v0 = 0x2::object::id_address<0x2::coin_registry::Currency<T0>>(arg5);
        let v1 = ReturnKey{
            token_id : v0,
            rid      : arg6,
        };
        assert!(0x2::table::contains<ReturnKey, ReturnEntry>(&arg0.entries, v1), 14);
        let v2 = 0x2::table::borrow_mut<ReturnKey, ReturnEntry>(&mut arg0.entries, v1);
        assert!(v2.vault == 0x2::object::id_address<0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::MultichainVault<T0, T1>>(arg4), 7);
        assert!(v2.status == 0, 15);
        let v3 = 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::networks::borrow(0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::networks(arg1), v2.eid);
        assert!(0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::networks::is_enabled(v3), 34);
        let v4 = 0x2::clock::timestamp_ms(arg8);
        assert!(v4 >= v2.opened_ms + 604800000, 18);
        assert!(!arg7 || v4 >= 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::networks::enabled_at_ms(v3) + 172800000, 18);
        assert!(!arg7 || !0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::is_paused(arg3), 26);
        assert!(!arg7 || v4 >= 0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::resumed_at_ms(arg3) + 172800000, 18);
        assert!(!arg7 || v4 >= arg0.resumed_at_ms + 172800000, 18);
        assert!(!arg7 || is_version_current(arg2, arg3), 38);
        let v5 = v2.has_token && v2.has_usdc;
        let v6 = if (!v5) {
            true
        } else if (v4 > v2.ref_ms + 86400000) {
            true
        } else {
            !legs_match(v2)
        };
        assert!(v6, 33);
        v2.status = 2;
        let v7 = 0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::pending_return<T0, T1>(arg4, arg6);
        if (0x1::option::is_some<vector<u64>>(&v7)) {
            0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::abandon_return<T0, T1, 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::MigrationAuth>(arg4, 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::migration_auth(), arg2, arg3, arg6);
        };
        let v8 = ReturnExpired{
            token_id  : v0,
            rid       : arg6,
            vault     : 0x2::object::id_address<0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::MultichainVault<T0, T1>>(arg4),
            had_token : v2.has_token,
            had_usdc  : v2.has_usdc,
        };
        0x2::event::emit<ReturnExpired>(v8);
    }

    public fun expire_return<T0, T1>(arg0: &mut ReturnReceiver, arg1: &0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::DispatcherConfig, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg4: &0x17a7c3e26065d9ed8a3d0cd9d0ea64d6b575ab5fb36e58b98bd3ec8988f9fc29::registry::BridgeRegistry, arg5: &mut 0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::MultichainVault<T0, T1>, arg6: &0x2::coin_registry::Currency<T0>, arg7: u64, arg8: &0x2::clock::Clock) {
        assert_live(arg0);
        assert!(!0x17a7c3e26065d9ed8a3d0cd9d0ea64d6b575ab5fb36e58b98bd3ec8988f9fc29::registry::is_paused<T0>(arg4), 26);
        let (v0, v1) = bridge_seen<T0>(arg0);
        assert!(!v0, 39);
        assert!(0x2::clock::timestamp_ms(arg8) >= v1 + 172800000, 18);
        expire_inner<T0, T1>(arg0, arg1, arg2, arg3, arg5, arg6, arg7, true, arg8);
    }

    public fun expire_return_admin<T0, T1>(arg0: &0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::DispatcherAdminCap, arg1: &mut ReturnReceiver, arg2: &0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::DispatcherConfig, arg3: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg4: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg5: &mut 0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::MultichainVault<T0, T1>, arg6: &0x2::coin_registry::Currency<T0>, arg7: u64, arg8: &0x2::clock::Clock) {
        assert_version(arg1);
        expire_inner<T0, T1>(arg1, arg2, arg3, arg4, arg5, arg6, arg7, false, arg8);
    }

    fun get_u64<T0: copy + drop + store>(arg0: &0x2::object::UID, arg1: T0) : u64 {
        if (0x2::dynamic_field::exists<T0>(arg0, arg1)) {
            *0x2::dynamic_field::borrow<T0, u64>(arg0, arg1)
        } else {
            0
        }
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        0x2::transfer::share_object<ReturnReceiver>(new(arg0));
    }

    public fun is_version_current(arg0: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg1: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig) : bool {
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::version(arg1) == 0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::package_version() && 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::version(arg0) == 0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::package_version()
    }

    fun legs_match(arg0: &ReturnEntry) : bool {
        if (0x1::option::is_none<LegBinding>(&arg0.binding)) {
            return true
        };
        binding_matches(0x1::option::borrow<LegBinding>(&arg0.binding), arg0.token_amount, arg0.usdc_expected, arg0.ref_sqrt_price, arg0.ref_ms)
    }

    public fun lz_compose_stray<T0, T1>(arg0: &0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::DispatcherAdminCap, arg1: &mut ReturnReceiver, arg2: &0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::DispatcherConfig, arg3: 0x28de9e8e087a6347001907fb698fdf8ab0467b342229b74b19264067aebc4ae9::call::Call<0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::lz_compose::LzComposeParam, 0x28de9e8e087a6347001907fb698fdf8ab0467b342229b74b19264067aebc4ae9::call::Void>, arg4: 0x2::transfer::Receiving<0xdcedfbd5aa43274ada0a8416766cc18718b5ee8be151ad5ed43ff941343395d9::compose_transfer::ComposeTransfer<T0>>, arg5: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg6: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg7: &mut 0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::MultichainVault<T0, T1>, arg8: &0x2::coin_registry::Currency<T0>, arg9: &0x17a7c3e26065d9ed8a3d0cd9d0ea64d6b575ab5fb36e58b98bd3ec8988f9fc29::registry::BridgeRegistry, arg10: &0x17a7c3e26065d9ed8a3d0cd9d0ea64d6b575ab5fb36e58b98bd3ec8988f9fc29::oft::OFT<T0>, arg11: &0x2::clock::Clock, arg12: &mut 0x2::tx_context::TxContext) {
        assert_version(arg1);
        0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::assert_version(arg2);
        let (v0, v1, v2, _, _, v5) = 0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::lz_compose::destroy(0x28de9e8e087a6347001907fb698fdf8ab0467b342229b74b19264067aebc4ae9::call::complete_and_destroy<0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::lz_compose::LzComposeParam>(arg3, 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::call_cap(arg2)));
        let v6 = v5;
        let v7 = v2;
        if (0x1::option::is_some<0x2::coin::Coin<0x2::sui::SUI>>(&v6)) {
            0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x1::option::destroy_some<0x2::coin::Coin<0x2::sui::SUI>>(v6), 0x2::tx_context::sender(arg12));
        } else {
            0x1::option::destroy_none<0x2::coin::Coin<0x2::sui::SUI>>(v6);
        };
        0x17a7c3e26065d9ed8a3d0cd9d0ea64d6b575ab5fb36e58b98bd3ec8988f9fc29::registry::assert_canonical<T0>(arg9, arg10);
        assert!(v0 == 0x17a7c3e26065d9ed8a3d0cd9d0ea64d6b575ab5fb36e58b98bd3ec8988f9fc29::oft::oft_cap_id<T0>(arg10), 4);
        let (v8, v9, v10) = 0xdcedfbd5aa43274ada0a8416766cc18718b5ee8be151ad5ed43ff941343395d9::compose_transfer::destroy<T0>(0x2::transfer::public_receive<0xdcedfbd5aa43274ada0a8416766cc18718b5ee8be151ad5ed43ff941343395d9::compose_transfer::ComposeTransfer<T0>>(&mut arg1.id, arg4));
        let v11 = v10;
        assert!(v8 == v0 && v9 == v1, 4);
        let v12 = 0xdcedfbd5aa43274ada0a8416766cc18718b5ee8be151ad5ed43ff941343395d9::oft_compose_msg_codec::decode(&v7);
        let v13 = if (0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::has_network<T0, T1>(arg7, 0xdcedfbd5aa43274ada0a8416766cc18718b5ee8be151ad5ed43ff941343395d9::oft_compose_msg_codec::src_eid(&v12))) {
            if (0x2::coin::value<T0>(&v11) > 0) {
                if (0xdcedfbd5aa43274ada0a8416766cc18718b5ee8be151ad5ed43ff941343395d9::oft_compose_msg_codec::amount_ld(&v12) == 0x2::coin::value<T0>(&v11)) {
                    let v14 = 0xdcedfbd5aa43274ada0a8416766cc18718b5ee8be151ad5ed43ff941343395d9::oft_compose_msg_codec::compose_from(&v12);
                    if (0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::networks::is_compose_source_any(0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::networks(arg2), 0xdcedfbd5aa43274ada0a8416766cc18718b5ee8be151ad5ed43ff941343395d9::oft_compose_msg_codec::src_eid(&v12), 0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::bytes32::to_address(&v14))) {
                        if (0x1::vector::length<u8>(0xdcedfbd5aa43274ada0a8416766cc18718b5ee8be151ad5ed43ff941343395d9::oft_compose_msg_codec::compose_msg(&v12)) == 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::payload::compose_payload_len()) {
                            let (v15, v16, v17, v18, v19) = 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::payload::decode_compose_payload(0xdcedfbd5aa43274ada0a8416766cc18718b5ee8be151ad5ed43ff941343395d9::oft_compose_msg_codec::compose_msg(&v12));
                            let v20 = ReturnKey{
                                token_id : 0x2::object::id_address<0x2::coin_registry::Currency<T0>>(arg8),
                                rid      : scoped_rid(0xdcedfbd5aa43274ada0a8416766cc18718b5ee8be151ad5ed43ff941343395d9::oft_compose_msg_codec::src_eid(&v12), v15 % 4294967296),
                            };
                            if (v15 < 4294967296) {
                                if (v16 == 0x2::object::id_address<0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::MultichainVault<T0, T1>>(arg7)) {
                                    if (v19 <= 0x2::clock::timestamp_ms(arg11) + 600000) {
                                        if (!0x2::table::contains<ReturnKey, ReturnEntry>(&arg1.entries, v20)) {
                                            true
                                        } else {
                                            let v21 = 0x2::table::borrow<ReturnKey, ReturnEntry>(&arg1.entries, v20);
                                            if (v21.vault == v16) {
                                                if (!v21.has_token) {
                                                    if (!0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::networks::binds_token_leg(0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::networks(arg2), 0xdcedfbd5aa43274ada0a8416766cc18718b5ee8be151ad5ed43ff941343395d9::oft_compose_msg_codec::src_eid(&v12))) {
                                                        true
                                                    } else if (!v21.has_usdc) {
                                                        true
                                                    } else {
                                                        0x1::option::is_some<LegBinding>(&v21.binding) && binding_matches(0x1::option::borrow<LegBinding>(&v21.binding), 0x2::coin::value<T0>(&v11), v17, v18, v19)
                                                    }
                                                } else {
                                                    false
                                                }
                                            } else {
                                                false
                                            }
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
        assert!(!v13, 28);
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::deposit_reserve<T0, T1, 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::MigrationAuth>(arg7, 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::migration_auth(), arg5, arg6, 0x2::coin::into_balance<T0>(v11), 0x2::balance::zero<T1>());
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::report_bridged_out<T0, T1, 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::MigrationAuth>(arg7, 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::migration_auth(), arg5, arg6, 0x17a7c3e26065d9ed8a3d0cd9d0ea64d6b575ab5fb36e58b98bd3ec8988f9fc29::oft::escrow_value<T0>(arg10), arg11);
        let v22 = StraySwept{
            vault  : 0x2::object::id_address<0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::MultichainVault<T0, T1>>(arg7),
            tokens : 0x2::coin::value<T0>(&v11),
            quote  : 0,
        };
        0x2::event::emit<StraySwept>(v22);
    }

    public fun max_remote_rid() : u64 {
        4294967296
    }

    public fun migrate_version(arg0: &0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::DispatcherAdminCap, arg1: &mut ReturnReceiver) {
        assert!(arg1.version < 1, 0);
        arg1.version = 1;
    }

    fun new_entry(arg0: address, arg1: u32, arg2: u64) : ReturnEntry {
        ReturnEntry{
            vault          : arg0,
            eid            : arg1,
            opened_ms      : arg2,
            status         : 0,
            has_token      : false,
            token_amount   : 0,
            usdc_expected  : 0,
            ref_sqrt_price : 0,
            ref_ms         : 0,
            has_usdc       : false,
            usdc_amount    : 0,
            usdc_type      : 0x1::option::none<0x1::type_name::TypeName>(),
            usdc_deposited : false,
            binding        : 0x1::option::none<LegBinding>(),
        }
    }

    public fun note_bridge_state<T0>(arg0: &mut ReturnReceiver, arg1: &0x17a7c3e26065d9ed8a3d0cd9d0ea64d6b575ab5fb36e58b98bd3ec8988f9fc29::registry::BridgeRegistry, arg2: &0x2::clock::Clock) {
        assert_version(arg0);
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        let v1 = BridgeSeenKey{coin_type: v0};
        let v2 = 0x17a7c3e26065d9ed8a3d0cd9d0ea64d6b575ab5fb36e58b98bd3ec8988f9fc29::registry::is_paused<T0>(arg1);
        if (!0x2::dynamic_field::exists<BridgeSeenKey>(&arg0.id, v1)) {
            if (!v2) {
                return
            };
            let v3 = BridgeSeen{
                paused     : true,
                resumed_ms : 0,
            };
            0x2::dynamic_field::add<BridgeSeenKey, BridgeSeen>(&mut arg0.id, v1, v3);
            let v4 = BridgeStateNoted{
                coin_type  : v0,
                paused     : true,
                resumed_ms : 0,
            };
            0x2::event::emit<BridgeStateNoted>(v4);
            return
        };
        let v5 = 0x2::dynamic_field::borrow_mut<BridgeSeenKey, BridgeSeen>(&mut arg0.id, v1);
        if (v2 == v5.paused) {
            return
        };
        v5.paused = v2;
        if (!v2) {
            v5.resumed_ms = 0x2::clock::timestamp_ms(arg2);
        };
        let v6 = BridgeStateNoted{
            coin_type  : v0,
            paused     : v2,
            resumed_ms : v5.resumed_ms,
        };
        0x2::event::emit<BridgeStateNoted>(v6);
    }

    public fun pause_by_brake(arg0: &mut ReturnReceiver, arg1: &0x17a7c3e26065d9ed8a3d0cd9d0ea64d6b575ab5fb36e58b98bd3ec8988f9fc29::registry::BridgeRegistry, arg2: &0x17a7c3e26065d9ed8a3d0cd9d0ea64d6b575ab5fb36e58b98bd3ec8988f9fc29::registry::BrakeCap) {
        assert!(0x17a7c3e26065d9ed8a3d0cd9d0ea64d6b575ab5fb36e58b98bd3ec8988f9fc29::registry::is_brake_cap(arg1, 0x2::object::id_address<0x17a7c3e26065d9ed8a3d0cd9d0ea64d6b575ab5fb36e58b98bd3ec8988f9fc29::registry::BrakeCap>(arg2)), 27);
        arg0.paused = true;
        let v0 = ReturnPaused{
            paused   : true,
            by_brake : true,
        };
        0x2::event::emit<ReturnPaused>(v0);
    }

    public fun reassign_stuck<T0, T1>(arg0: &0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::DispatcherAdminCap, arg1: &mut ReturnReceiver, arg2: &0x2::coin_registry::Currency<T0>, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::MultichainVault<T0, T1>, arg4: address) {
        assert_version(arg1);
        let v0 = 0x2::object::id_address<0x2::coin_registry::Currency<T0>>(arg2);
        let v1 = 0x2::object::id_address<0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::MultichainVault<T0, T1>>(arg3);
        assert!(arg4 != v1, 30);
        let v2 = StuckTokenKey<T1>{
            token_id : v0,
            vault    : arg4,
        };
        let v3 = get_u64<StuckTokenKey<T1>>(&arg1.id, v2);
        assert!(v3 > 0, 30);
        let v4 = &mut arg1.id;
        let v5 = StuckTokenKey<T1>{
            token_id : v0,
            vault    : arg4,
        };
        sub_u64<StuckTokenKey<T1>>(v4, v5, v3);
        let v6 = &mut arg1.id;
        let v7 = StuckVaultKey<T1>{vault: arg4};
        sub_u64<StuckVaultKey<T1>>(v6, v7, v3);
        let v8 = &mut arg1.id;
        let v9 = StuckTokenKey<T1>{
            token_id : v0,
            vault    : v1,
        };
        add_u64<StuckTokenKey<T1>>(v8, v9, v3);
        let v10 = &mut arg1.id;
        let v11 = StuckVaultKey<T1>{vault: v1};
        add_u64<StuckVaultKey<T1>>(v10, v11, v3);
        let v12 = StuckReassigned{
            token_id   : v0,
            from_vault : arg4,
            to_vault   : v1,
            amount     : v3,
        };
        0x2::event::emit<StuckReassigned>(v12);
    }

    public fun reenable_grace_ms() : u64 {
        172800000
    }

    public fun ref_max_age_ms() : u64 {
        86400000
    }

    public fun return_timeout_ms() : u64 {
        604800000
    }

    public fun scoped_rid(arg0: u32, arg1: u64) : u64 {
        (arg0 as u64) << 32 | arg1
    }

    public fun set_deposit_address(arg0: &0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::DispatcherAdminCap, arg1: &ReturnReceiver, arg2: &0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::DispatcherConfig, arg3: &mut 0xdcedfbd5aa43274ada0a8416766cc18718b5ee8be151ad5ed43ff941343395d9::oft_composer_manager::OFTComposerManager) {
        assert_version(arg1);
        0xdcedfbd5aa43274ada0a8416766cc18718b5ee8be151ad5ed43ff941343395d9::oft_composer_manager::set_deposit_address(arg3, 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::call_cap(arg2), 0x2::object::id_address<ReturnReceiver>(arg1));
    }

    public fun set_paused(arg0: &0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::DispatcherAdminCap, arg1: &mut ReturnReceiver, arg2: bool, arg3: &0x2::clock::Clock) {
        if (arg1.paused && !arg2) {
            arg1.resumed_at_ms = 0x2::clock::timestamp_ms(arg3);
        };
        arg1.paused = arg2;
        let v0 = ReturnPaused{
            paused   : arg2,
            by_brake : false,
        };
        0x2::event::emit<ReturnPaused>(v0);
    }

    public fun status_completed() : u8 {
        1
    }

    public fun status_expired() : u8 {
        2
    }

    public fun status_open() : u8 {
        0
    }

    fun sub_u64<T0: copy + drop + store>(arg0: &mut 0x2::object::UID, arg1: T0, arg2: u64) {
        if (arg2 == 0) {
            return
        };
        let v0 = 0x2::dynamic_field::borrow_mut<T0, u64>(arg0, arg1);
        *v0 = *v0 - arg2;
    }

    public fun sweep_usdc<T0, T1>(arg0: &0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::DispatcherAdminCap, arg1: &mut ReturnReceiver, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg4: &mut 0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::MultichainVault<T0, T1>, arg5: address) {
        assert_version(arg1);
        let v0 = 0x2::object::id_address<0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::MultichainVault<T0, T1>>(arg4);
        let v1 = usdc_claimed<T1>(arg1);
        let v2 = usdc_owed<T1>(arg1);
        let v3 = if (v1 > v2) {
            v1 - v2
        } else {
            0
        };
        let v4 = StuckTotalKey<T1>{dummy_field: false};
        let v5 = get_u64<StuckTotalKey<T1>>(&arg1.id, v4);
        let v6 = StuckTokenKey<T1>{
            token_id : arg5,
            vault    : v0,
        };
        let v7 = get_u64<StuckTokenKey<T1>>(&arg1.id, v6);
        let v8 = if (v3 > v5) {
            v3 - v5
        } else {
            0
        };
        let v9 = v5 - v7;
        let v10 = if (v3 > v9) {
            v3 - v9
        } else {
            0
        };
        let v11 = 0x1::u64::min(v7, v10);
        let v12 = v8 + v11;
        assert!(v12 > 0, 30);
        let v13 = &mut arg1.id;
        let v14 = StuckTokenKey<T1>{
            token_id : arg5,
            vault    : v0,
        };
        sub_u64<StuckTokenKey<T1>>(v13, v14, v11);
        let v15 = &mut arg1.id;
        let v16 = StuckVaultKey<T1>{vault: v0};
        sub_u64<StuckVaultKey<T1>>(v15, v16, v11);
        let v17 = &mut arg1.id;
        let v18 = StuckTotalKey<T1>{dummy_field: false};
        sub_u64<StuckTotalKey<T1>>(v17, v18, v11);
        let v19 = StuckKey<T1>{dummy_field: false};
        let v20 = &mut arg1.id;
        let v21 = StuckKey<T1>{dummy_field: false};
        sub_u64<StuckKey<T1>>(v20, v21, 0x1::u64::min(get_u64<StuckKey<T1>>(&arg1.id, v19), v8));
        let v22 = PoolKey<T1>{dummy_field: false};
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::deposit_reserve<T0, T1, 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::MigrationAuth>(arg4, 0x8e9eb537c94f4ab3960ed3f98e2da4377f7b921c20baed787f1c26ef3bd4eeab::dispatch::migration_auth(), arg2, arg3, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(0x2::dynamic_field::borrow_mut<PoolKey<T1>, 0x2::balance::Balance<T1>>(&mut arg1.id, v22), v12));
        let v23 = StraySwept{
            vault  : v0,
            tokens : 0,
            quote  : v12,
        };
        0x2::event::emit<StraySwept>(v23);
    }

    public fun usdc_claimed<T0>(arg0: &ReturnReceiver) : u64 {
        let v0 = PoolKey<T0>{dummy_field: false};
        if (!0x2::dynamic_field::exists<PoolKey<T0>>(&arg0.id, v0)) {
            return 0
        };
        let v1 = PoolKey<T0>{dummy_field: false};
        0x2::balance::value<T0>(0x2::dynamic_field::borrow<PoolKey<T0>, 0x2::balance::Balance<T0>>(&arg0.id, v1))
    }

    public fun usdc_owed<T0>(arg0: &ReturnReceiver) : u64 {
        let v0 = OwedKey<T0>{dummy_field: false};
        if (!0x2::dynamic_field::exists<OwedKey<T0>>(&arg0.id, v0)) {
            return 0
        };
        let v1 = OwedKey<T0>{dummy_field: false};
        *0x2::dynamic_field::borrow<OwedKey<T0>, u64>(&arg0.id, v1)
    }

    public fun usdc_stuck<T0>(arg0: &ReturnReceiver) : u64 {
        let v0 = StuckKey<T0>{dummy_field: false};
        let v1 = StuckTotalKey<T0>{dummy_field: false};
        get_u64<StuckKey<T0>>(&arg0.id, v0) + get_u64<StuckTotalKey<T0>>(&arg0.id, v1)
    }

    public fun usdc_stuck_by_token<T0>(arg0: &ReturnReceiver, arg1: address, arg2: address) : u64 {
        let v0 = StuckTokenKey<T0>{
            token_id : arg1,
            vault    : arg2,
        };
        get_u64<StuckTokenKey<T0>>(&arg0.id, v0)
    }

    public fun usdc_stuck_for<T0>(arg0: &ReturnReceiver, arg1: address) : u64 {
        let v0 = StuckVaultKey<T0>{vault: arg1};
        get_u64<StuckVaultKey<T0>>(&arg0.id, v0)
    }

    // decompiled from Move bytecode v7
}

