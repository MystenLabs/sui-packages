module 0x427e56c1f417607a3277f0cdf1d1fcfc8f4f5fd3fd02e16d137d3d78bd0c9d19::dispatch {
    struct DISPATCH has drop {
        dummy_field: bool,
    }

    struct MigrationAuth has drop {
        dummy_field: bool,
    }

    struct CctpAuth has drop {
        dummy_field: bool,
    }

    struct DispatcherAdminCap has store, key {
        id: 0x2::object::UID,
    }

    struct DispatcherConfig has key {
        id: 0x2::object::UID,
        version: u64,
        call_cap: 0x28de9e8e087a6347001907fb698fdf8ab0467b342229b74b19264067aebc4ae9::call_cap::CallCap,
        networks: 0x427e56c1f417607a3277f0cdf1d1fcfc8f4f5fd3fd02e16d137d3d78bd0c9d19::networks::Networks,
        cctp_max_fee_bps: u64,
    }

    struct CctpMaxFeeSet has copy, drop {
        bps: u64,
    }

    struct MigrationDispatched has copy, drop {
        vault_id: 0x2::object::ID,
        migration_id: u64,
        dst_eid: u32,
        cctp_domain: u32,
        receiver: address,
        sui_token_id: address,
        token_amount: u64,
        usdc_amount: u64,
        cctp_max_fee: u64,
        ref_sqrt_price: u128,
        escrow_after: u64,
    }

    struct MigrationTokenLegSent has copy, drop {
        guid: address,
        nonce: u64,
        amount_sent: u64,
        amount_received: u64,
    }

    fun sender(arg0: &DispatcherConfig) : 0x17a7c3e26065d9ed8a3d0cd9d0ea64d6b575ab5fb36e58b98bd3ec8988f9fc29::oft_sender::OFTSender {
        0x17a7c3e26065d9ed8a3d0cd9d0ea64d6b575ab5fb36e58b98bd3ec8988f9fc29::oft_sender::call_cap_sender(&arg0.call_cap)
    }

    public(friend) fun call_cap(arg0: &DispatcherConfig) : &0x28de9e8e087a6347001907fb698fdf8ab0467b342229b74b19264067aebc4ae9::call_cap::CallCap {
        &arg0.call_cap
    }

    public fun dispatch<T0, T1: drop>(arg0: 0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::Migration<T0, T1>, arg1: &DispatcherConfig, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg4: &mut 0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::MultichainVault<T0, T1>, arg5: &0x2::coin_registry::Currency<T0>, arg6: &0x17a7c3e26065d9ed8a3d0cd9d0ea64d6b575ab5fb36e58b98bd3ec8988f9fc29::registry::BridgeRegistry, arg7: &mut 0x17a7c3e26065d9ed8a3d0cd9d0ea64d6b575ab5fb36e58b98bd3ec8988f9fc29::oft::OFT<T0>, arg8: &mut 0xc49aa0705cf748d7fdcccdae3d4dd1749f172c28e5ad3e5332e5066a394d0021::oapp::OApp, arg9: 0x2::coin::Coin<0x2::sui::SUI>, arg10: &0x2::clock::Clock, arg11: &mut 0x2::tx_context::TxContext) : (0x28de9e8e087a6347001907fb698fdf8ab0467b342229b74b19264067aebc4ae9::call::Call<0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::endpoint_send::SendParam, 0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::messaging_receipt::MessagingReceipt>, 0x17a7c3e26065d9ed8a3d0cd9d0ea64d6b575ab5fb36e58b98bd3ec8988f9fc29::oft_send_context::OFTSendContext, 0xeb14978abfe93a37c5d5bf86a0623b923553a5f0e794daac7724f1e2fdbfb830::deposit_for_burn::DepositForBurnWithPackageAuthTicket<T1, CctpAuth>) {
        assert_version(arg1);
        let v0 = MigrationAuth{dummy_field: false};
        let (v1, v2, v3, v4) = 0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::unpack_migration<T0, T1, MigrationAuth>(arg0, v0, arg2, arg3);
        let v5 = v3;
        let v6 = v2;
        let v7 = v1;
        0x2::coin::join<0x2::sui::SUI>(&mut arg9, 0x2::coin::from_balance<0x2::sui::SUI>(v4, arg11));
        let v8 = 0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::info_migration_id(&v7);
        let v9 = 0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::info_vault_id(&v7);
        let v10 = 0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::info_dst_eid(&v7);
        let (v11, v12, v13, v14, v15) = 0x427e56c1f417607a3277f0cdf1d1fcfc8f4f5fd3fd02e16d137d3d78bd0c9d19::networks::liquidity_destination(&arg1.networks, v10);
        assert!(0x2::object::id<0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::MultichainVault<T0, T1>>(arg4) == v9, 5);
        let v16 = 0x2::balance::value<T0>(&v6);
        let v17 = 0x2::balance::value<T1>(&v5);
        assert!(v16 > 0 && v17 > 0, 9);
        assert!(0x2::coin_registry::decimals<T0>(arg5) == 6, 10);
        check_token_leg(v16);
        0x17a7c3e26065d9ed8a3d0cd9d0ea64d6b575ab5fb36e58b98bd3ec8988f9fc29::registry::assert_canonical<T0>(arg6, arg7);
        assert!(!0x17a7c3e26065d9ed8a3d0cd9d0ea64d6b575ab5fb36e58b98bd3ec8988f9fc29::registry::is_paused<T0>(arg6), 6);
        assert!(0x17a7c3e26065d9ed8a3d0cd9d0ea64d6b575ab5fb36e58b98bd3ec8988f9fc29::registry::is_pathway_current<T0>(arg6, v10), 7);
        0x17a7c3e26065d9ed8a3d0cd9d0ea64d6b575ab5fb36e58b98bd3ec8988f9fc29::registry::apply_fee_exempt_sender<T0>(arg6, arg7);
        assert!(0x17a7c3e26065d9ed8a3d0cd9d0ea64d6b575ab5fb36e58b98bd3ec8988f9fc29::oft::fee_exempt_sender<T0>(arg7) == 0x1::option::some<address>(lz_sender(arg1)), 14);
        let v18 = 0x2::object::id_to_address(&v9);
        let v19 = 0x2::object::id_address<0x2::coin_registry::Currency<T0>>(arg5);
        let v20 = 0x427e56c1f417607a3277f0cdf1d1fcfc8f4f5fd3fd02e16d137d3d78bd0c9d19::payload::ref_sqrt_price_usdc_per_token(0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::info_ref_sqrt_price(&v7), 0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::info_token_first(&v7));
        let v21 = 0x17a7c3e26065d9ed8a3d0cd9d0ea64d6b575ab5fb36e58b98bd3ec8988f9fc29::send_param::create(v10, 0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::bytes32::from_address(v11), v16, v16, 0x427e56c1f417607a3277f0cdf1d1fcfc8f4f5fd3fd02e16d137d3d78bd0c9d19::payload::lz_compose_options_with_value(v14, v15), 0x427e56c1f417607a3277f0cdf1d1fcfc8f4f5fd3fd02e16d137d3d78bd0c9d19::payload::compose_payload(v8, v18, v17, v20, 0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::info_ref_ms(&v7)), b"");
        let v22 = 0x2::coin::from_balance<T0>(v6, arg11);
        let v23 = sender(arg1);
        let (v24, v25) = 0x17a7c3e26065d9ed8a3d0cd9d0ea64d6b575ab5fb36e58b98bd3ec8988f9fc29::oft::send<T0>(arg7, arg8, &v23, &v21, &mut v22, arg9, 0x1::option::none<0x2::coin::Coin<0x3de1504cf3fd75762759e353d9d95389618e557d0552697f19b52e4e927c1dee::zro::ZRO>>(), 0x1::option::some<address>(0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::info_refund_to(&v7)), arg10, arg11);
        assert!(0x2::coin::value<T0>(&v22) == 0, 13);
        0x2::coin::destroy_zero<T0>(v22);
        let v26 = 0x17a7c3e26065d9ed8a3d0cd9d0ea64d6b575ab5fb36e58b98bd3ec8988f9fc29::oft::escrow_value<T0>(arg7);
        let v27 = MigrationAuth{dummy_field: false};
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::report_bridged_out<T0, T1, MigrationAuth>(arg4, v27, arg2, arg3, v26, arg10);
        let v28 = cctp_max_fee(v17, arg1.cctp_max_fee_bps);
        let v29 = MigrationDispatched{
            vault_id       : v9,
            migration_id   : v8,
            dst_eid        : v10,
            cctp_domain    : v13,
            receiver       : v11,
            sui_token_id   : v19,
            token_amount   : v16,
            usdc_amount    : v17,
            cctp_max_fee   : v28,
            ref_sqrt_price : v20,
            escrow_after   : v26,
        };
        0x2::event::emit<MigrationDispatched>(v29);
        (v24, v25, cctp_ticket<T1>(0x2::coin::from_balance<T1>(v5, arg11), v13, v12, v11, v28, v19, v8, v18))
    }

    public fun add_network(arg0: &DispatcherAdminCap, arg1: &mut DispatcherConfig, arg2: u32, arg3: u8, arg4: 0x1::option::Option<u32>, arg5: 0x1::option::Option<address>, arg6: u128) {
        assert_version(arg1);
        0x427e56c1f417607a3277f0cdf1d1fcfc8f4f5fd3fd02e16d137d3d78bd0c9d19::networks::add(&mut arg1.networks, arg2, arg3, arg4, arg5, arg6);
    }

    public(friend) fun assert_version(arg0: &DispatcherConfig) {
        assert!(arg0.version == 1, 0);
    }

    public fun cctp_finality() : u32 {
        2000
    }

    fun cctp_max_fee(arg0: u64, arg1: u64) : u64 {
        (((arg0 as u128) * (arg1 as u128) / (10000 as u128)) as u64)
    }

    public fun cctp_max_fee_bps(arg0: &DispatcherConfig) : u64 {
        arg0.cctp_max_fee_bps
    }

    public fun cctp_message_sender() : address {
        let v0 = 0x1::type_name::into_string(0x1::type_name::with_defining_ids<CctpAuth>());
        0x2::address::from_bytes(0x2::hash::keccak256(0x1::ascii::as_bytes(&v0)))
    }

    fun cctp_ticket<T0: drop>(arg0: 0x2::coin::Coin<T0>, arg1: u32, arg2: address, arg3: address, arg4: u64, arg5: address, arg6: u64, arg7: address) : 0xeb14978abfe93a37c5d5bf86a0623b923553a5f0e794daac7724f1e2fdbfb830::deposit_for_burn::DepositForBurnWithPackageAuthTicket<T0, CctpAuth> {
        let v0 = CctpAuth{dummy_field: false};
        0xeb14978abfe93a37c5d5bf86a0623b923553a5f0e794daac7724f1e2fdbfb830::deposit_for_burn::create_deposit_for_burn_with_package_auth_ticket<T0, CctpAuth>(arg0, arg1, arg2, arg3, (arg4 as u256), 2000, 0x427e56c1f417607a3277f0cdf1d1fcfc8f4f5fd3fd02e16d137d3d78bd0c9d19::payload::hook_data(arg5, arg6, arg7), v0)
    }

    fun check_token_leg(arg0: u64) {
        assert!(is_token_leg_ok(arg0), 8);
    }

    public fun compose_gas(arg0: &DispatcherConfig, arg1: u32) : u128 {
        0x427e56c1f417607a3277f0cdf1d1fcfc8f4f5fd3fd02e16d137d3d78bd0c9d19::networks::compose_gas(0x427e56c1f417607a3277f0cdf1d1fcfc8f4f5fd3fd02e16d137d3d78bd0c9d19::networks::borrow(&arg0.networks, arg1))
    }

    public fun finish_send<T0>(arg0: &DispatcherConfig, arg1: &0x17a7c3e26065d9ed8a3d0cd9d0ea64d6b575ab5fb36e58b98bd3ec8988f9fc29::oft::OFT<T0>, arg2: &mut 0xc49aa0705cf748d7fdcccdae3d4dd1749f172c28e5ad3e5332e5066a394d0021::oapp::OApp, arg3: 0x28de9e8e087a6347001907fb698fdf8ab0467b342229b74b19264067aebc4ae9::call::Call<0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::endpoint_send::SendParam, 0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::messaging_receipt::MessagingReceipt>, arg4: 0x17a7c3e26065d9ed8a3d0cd9d0ea64d6b575ab5fb36e58b98bd3ec8988f9fc29::oft_send_context::OFTSendContext) : (0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::messaging_receipt::MessagingReceipt, 0x17a7c3e26065d9ed8a3d0cd9d0ea64d6b575ab5fb36e58b98bd3ec8988f9fc29::oft_receipt::OFTReceipt) {
        assert_version(arg0);
        let v0 = sender(arg0);
        let (v1, v2, v3, v4) = 0x17a7c3e26065d9ed8a3d0cd9d0ea64d6b575ab5fb36e58b98bd3ec8988f9fc29::oft::confirm_send<T0>(arg1, arg2, &v0, arg3, arg4);
        let v5 = v2;
        let v6 = v1;
        0x1::option::destroy_none<0x2::coin::Coin<0x2::sui::SUI>>(v3);
        0x1::option::destroy_none<0x2::coin::Coin<0x3de1504cf3fd75762759e353d9d95389618e557d0552697f19b52e4e927c1dee::zro::ZRO>>(v4);
        let v7 = 0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::messaging_receipt::guid(&v6);
        let v8 = MigrationTokenLegSent{
            guid            : 0x245ba36f7a1cc643a2b037450dff1e4399e18069c6545fb5fcaaf37d39d7dc::bytes32::to_address(&v7),
            nonce           : 0x31beaef889b08b9c3b37d19280fc1f8b75bae5b2de2410fc3120f403e9a36dac::messaging_receipt::nonce(&v6),
            amount_sent     : 0x17a7c3e26065d9ed8a3d0cd9d0ea64d6b575ab5fb36e58b98bd3ec8988f9fc29::oft_receipt::amount_sent_ld(&v5),
            amount_received : 0x17a7c3e26065d9ed8a3d0cd9d0ea64d6b575ab5fb36e58b98bd3ec8988f9fc29::oft_receipt::amount_received_ld(&v5),
        };
        0x2::event::emit<MigrationTokenLegSent>(v8);
        (v6, v5)
    }

    fun init(arg0: DISPATCH, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x28de9e8e087a6347001907fb698fdf8ab0467b342229b74b19264067aebc4ae9::call_cap::new_package_cap<DISPATCH>(&arg0, arg1);
        let v1 = new_config(v0, arg1);
        0x2::transfer::share_object<DispatcherConfig>(v1);
        let v2 = DispatcherAdminCap{id: 0x2::object::new(arg1)};
        0x2::transfer::public_transfer<DispatcherAdminCap>(v2, 0x2::tx_context::sender(arg1));
    }

    public fun is_token_leg_ok(arg0: u64) : bool {
        (arg0 as u128) * (10000 as u128) <= (0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::curve::total_supply() as u128) * (2500 as u128)
    }

    public fun lz_sender(arg0: &DispatcherConfig) : address {
        0x28de9e8e087a6347001907fb698fdf8ab0467b342229b74b19264067aebc4ae9::call_cap::id(&arg0.call_cap)
    }

    public fun max_token_leg_supply_bps() : u64 {
        2500
    }

    public fun migrate_version(arg0: &DispatcherAdminCap, arg1: &mut DispatcherConfig) {
        assert!(arg1.version < 1, 0);
        arg1.version = 1;
    }

    public(friend) fun migration_auth() : MigrationAuth {
        MigrationAuth{dummy_field: false}
    }

    public fun network(arg0: &DispatcherConfig, arg1: u32) : 0x1::option::Option<0x427e56c1f417607a3277f0cdf1d1fcfc8f4f5fd3fd02e16d137d3d78bd0c9d19::networks::Network> {
        0x427e56c1f417607a3277f0cdf1d1fcfc8f4f5fd3fd02e16d137d3d78bd0c9d19::networks::get(&arg0.networks, arg1)
    }

    public fun networks(arg0: &DispatcherConfig) : &0x427e56c1f417607a3277f0cdf1d1fcfc8f4f5fd3fd02e16d137d3d78bd0c9d19::networks::Networks {
        &arg0.networks
    }

    fun new_config(arg0: 0x28de9e8e087a6347001907fb698fdf8ab0467b342229b74b19264067aebc4ae9::call_cap::CallCap, arg1: &mut 0x2::tx_context::TxContext) : DispatcherConfig {
        DispatcherConfig{
            id               : 0x2::object::new(arg1),
            version          : 1,
            call_cap         : arg0,
            networks         : 0x427e56c1f417607a3277f0cdf1d1fcfc8f4f5fd3fd02e16d137d3d78bd0c9d19::networks::new(),
            cctp_max_fee_bps : 0,
        }
    }

    public fun receiver(arg0: &DispatcherConfig, arg1: u32) : 0x1::option::Option<address> {
        0x427e56c1f417607a3277f0cdf1d1fcfc8f4f5fd3fd02e16d137d3d78bd0c9d19::networks::receiver(0x427e56c1f417607a3277f0cdf1d1fcfc8f4f5fd3fd02e16d137d3d78bd0c9d19::networks::borrow(&arg0.networks, arg1))
    }

    public fun set_cctp_max_fee_bps(arg0: &DispatcherAdminCap, arg1: &mut DispatcherConfig, arg2: u64) {
        assert_version(arg1);
        assert!(arg2 <= 50, 12);
        arg1.cctp_max_fee_bps = arg2;
        let v0 = CctpMaxFeeSet{bps: arg2};
        0x2::event::emit<CctpMaxFeeSet>(v0);
    }

    public fun set_cctp_mint_recipient_once(arg0: &DispatcherAdminCap, arg1: &mut DispatcherConfig, arg2: u32, arg3: address) {
        assert_version(arg1);
        0x427e56c1f417607a3277f0cdf1d1fcfc8f4f5fd3fd02e16d137d3d78bd0c9d19::networks::set_cctp_mint_recipient_once(&mut arg1.networks, arg2, arg3);
    }

    public fun set_compose_gas(arg0: &DispatcherAdminCap, arg1: &mut DispatcherConfig, arg2: u32, arg3: u128) {
        assert_version(arg1);
        0x427e56c1f417607a3277f0cdf1d1fcfc8f4f5fd3fd02e16d137d3d78bd0c9d19::networks::set_compose_gas(&mut arg1.networks, arg2, arg3);
    }

    public fun set_compose_value(arg0: &DispatcherAdminCap, arg1: &mut DispatcherConfig, arg2: u32, arg3: u128) {
        assert_version(arg1);
        0x427e56c1f417607a3277f0cdf1d1fcfc8f4f5fd3fd02e16d137d3d78bd0c9d19::networks::set_compose_value(&mut arg1.networks, arg2, arg3);
    }

    public fun set_network_addr_kind(arg0: &DispatcherAdminCap, arg1: &mut DispatcherConfig, arg2: u32, arg3: u8) {
        assert_version(arg1);
        0x427e56c1f417607a3277f0cdf1d1fcfc8f4f5fd3fd02e16d137d3d78bd0c9d19::networks::set_addr_kind(&mut arg1.networks, arg2, arg3);
    }

    public fun set_network_cctp_domain(arg0: &DispatcherAdminCap, arg1: &mut DispatcherConfig, arg2: u32, arg3: u32, arg4: address) {
        assert_version(arg1);
        0x427e56c1f417607a3277f0cdf1d1fcfc8f4f5fd3fd02e16d137d3d78bd0c9d19::networks::set_cctp_domain(&mut arg1.networks, arg2, arg3, arg4);
    }

    public fun set_network_cctp_messenger(arg0: &DispatcherAdminCap, arg1: &mut DispatcherConfig, arg2: u32, arg3: address) {
        assert_version(arg1);
        0x427e56c1f417607a3277f0cdf1d1fcfc8f4f5fd3fd02e16d137d3d78bd0c9d19::networks::set_cctp_messenger(&mut arg1.networks, arg2, arg3);
    }

    public fun set_network_enabled(arg0: &DispatcherAdminCap, arg1: &mut DispatcherConfig, arg2: u32, arg3: bool, arg4: &0x2::clock::Clock) {
        assert_version(arg1);
        0x427e56c1f417607a3277f0cdf1d1fcfc8f4f5fd3fd02e16d137d3d78bd0c9d19::networks::set_enabled(&mut arg1.networks, arg2, arg3, 0x2::clock::timestamp_ms(arg4));
    }

    public fun set_receiver_once(arg0: &DispatcherAdminCap, arg1: &mut DispatcherConfig, arg2: u32, arg3: address) {
        assert_version(arg1);
        0x427e56c1f417607a3277f0cdf1d1fcfc8f4f5fd3fd02e16d137d3d78bd0c9d19::networks::set_receiver_once(&mut arg1.networks, arg2, arg3);
    }

    public fun set_return_compose_from(arg0: &DispatcherAdminCap, arg1: &mut DispatcherConfig, arg2: u32, arg3: address) {
        assert_version(arg1);
        0x427e56c1f417607a3277f0cdf1d1fcfc8f4f5fd3fd02e16d137d3d78bd0c9d19::networks::set_return_compose_from(&mut arg1.networks, arg2, arg3);
    }

    public fun set_return_sender_once(arg0: &DispatcherAdminCap, arg1: &mut DispatcherConfig, arg2: u32, arg3: address) {
        assert_version(arg1);
        0x427e56c1f417607a3277f0cdf1d1fcfc8f4f5fd3fd02e16d137d3d78bd0c9d19::networks::set_return_sender_once(&mut arg1.networks, arg2, arg3);
    }

    public fun sync_bridged_out<T0, T1>(arg0: &DispatcherConfig, arg1: &mut 0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::MultichainVault<T0, T1>, arg2: &0x918d32f8a0b349584e96113ec425708374161d4798f8c28d63362602831b33ef::config::Config, arg3: &0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mc_config::McConfig, arg4: &0x17a7c3e26065d9ed8a3d0cd9d0ea64d6b575ab5fb36e58b98bd3ec8988f9fc29::registry::BridgeRegistry, arg5: &0x17a7c3e26065d9ed8a3d0cd9d0ea64d6b575ab5fb36e58b98bd3ec8988f9fc29::oft::OFT<T0>, arg6: &0x2::clock::Clock) {
        assert_version(arg0);
        0x17a7c3e26065d9ed8a3d0cd9d0ea64d6b575ab5fb36e58b98bd3ec8988f9fc29::registry::assert_canonical<T0>(arg4, arg5);
        let v0 = MigrationAuth{dummy_field: false};
        0x62b78dd3ef506e1c39d5ab1e8f9dc7f49e441f6063efd46ff7f38043e5bae630::mvault::report_bridged_out<T0, T1, MigrationAuth>(arg1, v0, arg2, arg3, 0x17a7c3e26065d9ed8a3d0cd9d0ea64d6b575ab5fb36e58b98bd3ec8988f9fc29::oft::escrow_value<T0>(arg5), arg6);
    }

    public fun token_decimals() : u8 {
        6
    }

    public fun version(arg0: &DispatcherConfig) : u64 {
        arg0.version
    }

    // decompiled from Move bytecode v7
}

