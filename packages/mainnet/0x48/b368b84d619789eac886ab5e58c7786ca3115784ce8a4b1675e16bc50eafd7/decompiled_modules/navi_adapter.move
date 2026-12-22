module 0x960570d81eeb6c4563c5be94d5c53b32db7aa75c17ddd2dd2eaef9cb779862b8::navi_adapter {
    struct NaviVenue has drop {
        dummy_field: bool,
    }

    struct NaviAccount<phantom T0, phantom T1> has key {
        id: 0x2::object::UID,
        vault_id: 0x2::object::ID,
        storage_id: 0x2::object::ID,
        base_asset: u8,
        quote_asset: u8,
        base_pool_id: 0x2::object::ID,
        quote_pool_id: 0x2::object::ID,
        cap: 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::account::AccountCap,
        min_health_bps: u64,
        own_base: u256,
        own_quote: u256,
    }

    struct HealthFloorSet has copy, drop {
        account: 0x2::object::ID,
        old_bps: u64,
        new_bps: u64,
    }

    public fun account_owner<T0, T1>(arg0: &NaviAccount<T0, T1>) : address {
        0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::account::account_owner(&arg0.cap)
    }

    public fun account_storage_id<T0, T1>(arg0: &NaviAccount<T0, T1>) : 0x2::object::ID {
        arg0.storage_id
    }

    public fun account_vault_id<T0, T1>(arg0: &NaviAccount<T0, T1>) : 0x2::object::ID {
        arg0.vault_id
    }

    fun assert_asset<T0>(arg0: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg1: u8) {
        assert!(0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::get_coin_type(arg0, arg1) == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::asset_key<T0>(), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::lending_asset_mismatch());
    }

    fun assert_base_pool<T0, T1>(arg0: &NaviAccount<T0, T1>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg2: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg3: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>) {
        assert_binding<T0, T1>(arg0, arg1, arg2);
        assert!(0x2::object::id<0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>>(arg3) == arg0.base_pool_id, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::lending_binding());
    }

    fun assert_binding<T0, T1>(arg0: &NaviAccount<T0, T1>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg2: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage) {
        assert!(arg0.vault_id == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T1>(arg1), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::lending_binding());
        assert!(arg0.storage_id == 0x2::object::id<0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage>(arg2), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::lending_binding());
    }

    fun assert_healthy<T0, T1>(arg0: &NaviAccount<T0, T1>, arg1: &0x2::clock::Clock, arg2: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg4: u64) {
        let v0 = 0x1::vector::empty<address>();
        0x1::vector::push_back<address>(&mut v0, 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::account::account_owner(&arg0.cap));
        let v1 = 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::logic::user_health_factor_batch(arg1, arg2, arg3, v0);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::assert_health(health_bps(*0x1::vector::borrow<u256>(&v1, 0)), arg4);
    }

    fun assert_quote_pool<T0, T1>(arg0: &NaviAccount<T0, T1>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg2: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg3: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>) {
        assert_binding<T0, T1>(arg0, arg1, arg2);
        assert!(0x2::object::id<0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>>(arg3) == arg0.quote_pool_id, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::lending_binding());
    }

    public fun assets<T0, T1>(arg0: &NaviAccount<T0, T1>) : (u8, u8) {
        (arg0.base_asset, arg0.quote_asset)
    }

    public fun borrow_base<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &NaviAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: u64, arg5: &0x2::clock::Clock, arg6: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::oracle::PriceOracle<T0, T1>, arg7: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg8: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg9: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg10: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg11: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg12: &mut 0x3::sui_system::SuiSystemState, arg13: u64, arg14: &mut 0x2::tx_context::TxContext) {
        let v0 = NaviVenue{dummy_field: false};
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::assert_can_add_risk<T1, NaviVenue>(v0, arg0, arg2, arg3, arg4, 0x2::object::id<NaviAccount<T0, T1>>(arg1));
        assert_base_pool<T0, T1>(arg1, arg0, arg8, arg9);
        let v1 = NaviVenue{dummy_field: false};
        let (_, _) = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::put_base<T1, T0, NaviVenue>(v1, arg0, 0x2::object::id<NaviAccount<T0, T1>>(arg1), 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::borrow_with_account_cap_v2<T0>(arg5, arg7, arg8, arg9, arg1.base_asset, arg13, arg10, arg11, &arg1.cap, arg12, arg14), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::flow_borrow(), arg6, arg3, arg5);
        assert_healthy<T0, T1>(arg1, arg5, arg7, arg8, arg1.min_health_bps);
    }

    public fun borrow_quote<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &NaviAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: u64, arg5: &0x2::clock::Clock, arg6: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg8: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>, arg9: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg10: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg11: &mut 0x3::sui_system::SuiSystemState, arg12: u64, arg13: &mut 0x2::tx_context::TxContext) {
        let v0 = NaviVenue{dummy_field: false};
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::assert_can_add_risk<T1, NaviVenue>(v0, arg0, arg2, arg3, arg4, 0x2::object::id<NaviAccount<T0, T1>>(arg1));
        assert_quote_pool<T0, T1>(arg1, arg0, arg7, arg8);
        let v1 = NaviVenue{dummy_field: false};
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::put_quote<T1, NaviVenue>(v1, arg0, arg3, 0x2::object::id<NaviAccount<T0, T1>>(arg1), 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::borrow_with_account_cap_v2<T1>(arg5, arg6, arg7, arg8, arg1.quote_asset, arg12, arg9, arg10, &arg1.cap, arg11, arg13), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::flow_borrow());
        assert_healthy<T0, T1>(arg1, arg5, arg6, arg7, arg1.min_health_bps);
    }

    fun do_withdraw_base<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut NaviAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: &0x2::clock::Clock, arg4: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::oracle::PriceOracle<T0, T1>, arg5: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg8: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg9: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg10: &mut 0x3::sui_system::SuiSystemState, arg11: u64, arg12: &mut 0x2::tx_context::TxContext) {
        let v0 = take_base_out<T0, T1>(arg0, arg1, arg3, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12);
        let v1 = NaviVenue{dummy_field: false};
        let (_, _) = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::put_base<T1, T0, NaviVenue>(v1, arg0, 0x2::object::id<NaviAccount<T0, T1>>(arg1), v0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::flow_withdraw(), arg4, arg2, arg3);
        assert_healthy<T0, T1>(arg1, arg3, arg5, arg6, arg1.min_health_bps);
    }

    fun do_withdraw_quote<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut NaviAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: &0x2::clock::Clock, arg4: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg8: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg9: &mut 0x3::sui_system::SuiSystemState, arg10: u64, arg11: u64, arg12: &mut 0x2::tx_context::TxContext) {
        assert_quote_pool<T0, T1>(arg1, arg0, arg5, arg6);
        let v0 = scaled_supply<T0, T1>(arg1, arg5, arg1.quote_asset);
        let v1 = 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::withdraw_with_account_cap_v2<T1>(arg3, arg4, arg5, arg6, arg1.quote_asset, arg10, arg7, arg8, &arg1.cap, arg9, arg12);
        record_quote<T0, T1>(arg1, arg5, v0);
        let v2 = NaviVenue{dummy_field: false};
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::put_quote<T1, NaviVenue>(v2, arg0, arg2, 0x2::object::id<NaviAccount<T0, T1>>(arg1), v1, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::flow_withdraw());
        assert_healthy<T0, T1>(arg1, arg3, arg4, arg5, arg11);
    }

    fun finish_repay_base<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &NaviAccount<T0, T1>, arg2: &0x2::clock::Clock, arg3: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg8: 0x2::balance::Balance<T0>, arg9: u64, arg10: u64, arg11: &mut 0x2::tx_context::TxContext) {
        let v0 = NaviVenue{dummy_field: false};
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::untake_base<T1, T0, NaviVenue>(v0, arg0, 0x2::object::id<NaviAccount<T0, T1>>(arg1), 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::repay_with_account_cap<T0>(arg2, arg3, arg4, arg5, arg1.base_asset, 0x2::coin::from_balance<T0>(arg8, arg11), arg6, arg7, &arg1.cap), arg9, arg10, arg2);
    }

    fun finish_repay_quote<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &NaviAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: &0x2::clock::Clock, arg4: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg8: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg9: 0x2::balance::Balance<T1>, arg10: &mut 0x2::tx_context::TxContext) {
        let v0 = NaviVenue{dummy_field: false};
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::put_quote<T1, NaviVenue>(v0, arg0, arg2, 0x2::object::id<NaviAccount<T0, T1>>(arg1), 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::repay_with_account_cap<T1>(arg3, arg4, arg5, arg6, arg1.quote_asset, 0x2::coin::from_balance<T1>(arg9, arg10), arg7, arg8, &arg1.cap), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::flow_repay());
    }

    public fun health_bps(arg0: u256) : u128 {
        let v0 = arg0 / 1000000000000000000000000000 / 10000;
        if (v0 > 340282366920938463463374607431768211455) {
            340282366920938463463374607431768211455
        } else {
            (v0 as u128)
        }
    }

    public fun holder_repay_base<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &NaviAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::LockedShareCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: &0x2::clock::Clock, arg5: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg8: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg9: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg10: u64, arg11: &mut 0x2::tx_context::TxContext) {
        assert_base_pool<T0, T1>(arg1, arg0, arg6, arg7);
        let v0 = NaviVenue{dummy_field: false};
        let (v1, v2) = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::holder_take_base_to_repay<T1, T0, NaviVenue>(v0, arg0, arg2, arg3, 0x2::object::id<NaviAccount<T0, T1>>(arg1), arg10);
        finish_repay_base<T0, T1>(arg0, arg1, arg4, arg5, arg6, arg7, arg8, arg9, v1, arg10, v2, arg11);
    }

    public fun holder_repay_quote<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &NaviAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::LockedShareCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: &0x2::clock::Clock, arg5: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>, arg8: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg9: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg10: u64, arg11: &mut 0x2::tx_context::TxContext) {
        assert_quote_pool<T0, T1>(arg1, arg0, arg6, arg7);
        let v0 = NaviVenue{dummy_field: false};
        let v1 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::holder_take_quote_to_repay<T1, NaviVenue>(v0, arg0, arg2, arg3, 0x2::object::id<NaviAccount<T0, T1>>(arg1), arg10);
        finish_repay_quote<T0, T1>(arg0, arg1, arg3, arg4, arg5, arg6, arg7, arg8, arg9, v1, arg11);
    }

    public fun holder_withdraw_base<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut NaviAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::LockedShareCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: &0x2::clock::Clock, arg5: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg8: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg9: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg10: &mut 0x3::sui_system::SuiSystemState, arg11: u64, arg12: &mut 0x2::tx_context::TxContext) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_closed_holder<T1>(arg0, arg2);
        let v0 = take_base_out<T0, T1>(arg0, arg1, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12);
        let v1 = NaviVenue{dummy_field: false};
        let (_, _) = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::put_base_at_cost<T1, T0, NaviVenue>(v1, arg0, arg3, 0x2::object::id<NaviAccount<T0, T1>>(arg1), v0, 0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::flow_withdraw(), arg4);
        assert_healthy<T0, T1>(arg1, arg4, arg5, arg6, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::min_health_floor_bps());
    }

    public fun holder_withdraw_quote<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut NaviAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::LockedShareCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: &0x2::clock::Clock, arg5: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>, arg8: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg9: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg10: &mut 0x3::sui_system::SuiSystemState, arg11: u64, arg12: &mut 0x2::tx_context::TxContext) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_closed_holder<T1>(arg0, arg2);
        do_withdraw_quote<T0, T1>(arg0, arg1, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::min_health_floor_bps(), arg12);
    }

    public fun mark_account<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut NaviAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg4: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg5: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>, arg6: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::oracle::PriceOracle<T0, T1>, arg7: &0x2::clock::Clock) {
        assert_binding<T0, T1>(arg1, arg0, arg3);
        assert!(0x2::object::id<0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>>(arg4) == arg1.base_pool_id && 0x2::object::id<0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>>(arg5) == arg1.quote_pool_id, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::lending_binding());
        let v0 = 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::account::account_owner(&arg1.cap);
        0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::lending::update_state_of_user(arg7, arg3, v0);
        sync<T0, T1>(arg1, arg3);
        let (v1, v2) = position<T1>(arg3, arg5, arg1.quote_asset, v0, arg1.own_quote);
        let (v3, v4) = position<T0>(arg3, arg4, arg1.base_asset, v0, arg1.own_base);
        let v5 = 0x1::vector::empty<0x1::ascii::String>();
        if (v1 > 0 || v2 > 0) {
            0x1::vector::push_back<0x1::ascii::String>(&mut v5, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::asset_key<T1>());
        };
        if (v3 > 0 || v4 > 0) {
            0x1::vector::push_back<0x1::ascii::String>(&mut v5, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::asset_key<T0>());
        };
        let v6 = NaviVenue{dummy_field: false};
        let v7 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::begin_mark<T1, NaviVenue>(v6, arg0, arg2, 0x2::object::id<NaviAccount<T0, T1>>(arg1), v5);
        if (v1 > 0 || v2 > 0) {
            let v8 = NaviVenue{dummy_field: false};
            0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::mark_quote_leg<T1, NaviVenue>(v8, &mut v7, v1, v2);
        };
        if (v3 > 0 || v4 > 0) {
            let v9 = NaviVenue{dummy_field: false};
            0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::mark_base_leg<T1, T0, NaviVenue>(v9, &mut v7, v3, v4, arg6, arg2, arg7);
        };
        let v10 = NaviVenue{dummy_field: false};
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::finish_mark<T1, NaviVenue>(v10, v7, arg0, arg2, arg7);
    }

    public fun min_health_bps<T0, T1>(arg0: &NaviAccount<T0, T1>) : u64 {
        arg0.min_health_bps
    }

    public fun new_account<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: u64, arg4: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg5: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg6: u8, arg7: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>, arg8: u8, arg9: u64, arg10: &0x2::clock::Clock, arg11: &mut 0x2::tx_context::TxContext) : NaviAccount<T0, T1> {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::assert_health_param(arg9);
        assert!(0x1::type_name::with_defining_ids<T0>() != 0x1::type_name::with_defining_ids<T1>(), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::lending_asset_mismatch());
        assert_asset<T0>(arg4, arg6);
        assert_asset<T1>(arg4, arg8);
        0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::verify_market_storage_pool<T0>(arg4, arg5);
        0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::verify_market_storage_pool<T1>(arg4, arg7);
        let v0 = NaviAccount<T0, T1>{
            id             : 0x2::object::new(arg11),
            vault_id       : 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T1>(arg0),
            storage_id     : 0x2::object::id<0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage>(arg4),
            base_asset     : arg6,
            quote_asset    : arg8,
            base_pool_id   : 0x2::object::id<0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>>(arg5),
            quote_pool_id  : 0x2::object::id<0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>>(arg7),
            cap            : 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::lending::create_account(arg11),
            min_health_bps : arg9,
            own_base       : 0,
            own_quote      : 0,
        };
        let v1 = NaviVenue{dummy_field: false};
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::open_leg<T1, NaviVenue>(v1, arg0, arg1, arg2, arg3, 0x2::object::id<NaviAccount<T0, T1>>(&v0), 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::account::account_owner(&v0.cap), arg10);
        v0
    }

    public fun next_own(arg0: u256, arg1: u256, arg2: u256) : u256 {
        let v0 = 0x1::u256::min(arg0, arg1);
        if (arg2 >= arg1) {
            v0 + arg2 - arg1
        } else {
            let v2 = arg1 - arg2;
            if (v0 > v2) {
                v0 - v2
            } else {
                0
            }
        }
    }

    public fun own_scaled_supply<T0, T1>(arg0: &NaviAccount<T0, T1>) : (u256, u256) {
        (arg0.own_base, arg0.own_quote)
    }

    fun position<T0>(arg0: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg1: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg2: u8, arg3: address, arg4: u256) : (u64, u64) {
        let (v0, v1) = 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::get_user_balance(arg0, arg2, arg3);
        let (v2, v3) = 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::get_index(arg0, arg2);
        let v4 = 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::get_coin_decimal<T0>(arg1);
        (to_native(ray_mul(0x1::u256::min(v0, arg4), v2, false), v4, false), to_native(ray_mul(v1, v3, true), v4, true))
    }

    fun pow10(arg0: u8) : u256 {
        let v0 = 1;
        let v1 = 0;
        while (v1 < arg0) {
            v0 = v0 * 10;
            v1 = v1 + 1;
        };
        v0
    }

    public fun private_repay_base<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &NaviAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: &0x2::clock::Clock, arg4: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg8: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg9: u64, arg10: &mut 0x2::tx_context::TxContext) {
        assert_base_pool<T0, T1>(arg1, arg0, arg5, arg6);
        let v0 = NaviVenue{dummy_field: false};
        let (v1, v2) = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::depositor_take_base_to_repay<T1, T0, NaviVenue>(v0, arg0, arg2, 0x2::object::id<NaviAccount<T0, T1>>(arg1), arg9, arg10);
        finish_repay_base<T0, T1>(arg0, arg1, arg3, arg4, arg5, arg6, arg7, arg8, v1, arg9, v2, arg10);
    }

    public fun private_repay_quote<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &NaviAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: &0x2::clock::Clock, arg4: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg8: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg9: u64, arg10: &mut 0x2::tx_context::TxContext) {
        assert_quote_pool<T0, T1>(arg1, arg0, arg5, arg6);
        let v0 = NaviVenue{dummy_field: false};
        let v1 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::depositor_take_quote_to_repay<T1, NaviVenue>(v0, arg0, arg2, 0x2::object::id<NaviAccount<T0, T1>>(arg1), arg9, arg10);
        finish_repay_quote<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, v1, arg10);
    }

    public fun private_withdraw_base<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut NaviAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: &0x2::clock::Clock, arg4: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::oracle::PriceOracle<T0, T1>, arg5: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg8: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg9: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg10: &mut 0x3::sui_system::SuiSystemState, arg11: u64, arg12: &mut 0x2::tx_context::TxContext) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_private_depositor<T1>(arg0, arg12);
        do_withdraw_base<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12);
    }

    public fun private_withdraw_quote<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut NaviAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: &0x2::clock::Clock, arg4: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg8: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg9: &mut 0x3::sui_system::SuiSystemState, arg10: u64, arg11: &mut 0x2::tx_context::TxContext) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_private_depositor<T1>(arg0, arg11);
        let v0 = arg1.min_health_bps;
        do_withdraw_quote<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, v0, arg11);
    }

    public fun ray_mul(arg0: u256, arg1: u256, arg2: bool) : u256 {
        if (arg2) {
            (arg0 * arg1 + 1000000000000000000000000000 - 1) / 1000000000000000000000000000
        } else {
            arg0 * arg1 / 1000000000000000000000000000
        }
    }

    fun record_base<T0, T1>(arg0: &mut NaviAccount<T0, T1>, arg1: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg2: u256) {
        arg0.own_base = next_own(arg0.own_base, arg2, scaled_supply<T0, T1>(arg0, arg1, arg0.base_asset));
    }

    fun record_quote<T0, T1>(arg0: &mut NaviAccount<T0, T1>, arg1: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg2: u256) {
        arg0.own_quote = next_own(arg0.own_quote, arg2, scaled_supply<T0, T1>(arg0, arg1, arg0.quote_asset));
    }

    public fun repay_base<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &NaviAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: &0x2::clock::Clock, arg5: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg8: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg9: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg10: u64, arg11: &mut 0x2::tx_context::TxContext) {
        assert_base_pool<T0, T1>(arg1, arg0, arg6, arg7);
        let v0 = NaviVenue{dummy_field: false};
        let (v1, v2) = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::take_base_to_repay<T1, T0, NaviVenue>(v0, arg0, arg2, arg3, 0x2::object::id<NaviAccount<T0, T1>>(arg1), arg10);
        finish_repay_base<T0, T1>(arg0, arg1, arg4, arg5, arg6, arg7, arg8, arg9, v1, arg10, v2, arg11);
    }

    public fun repay_quote<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &NaviAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: &0x2::clock::Clock, arg5: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>, arg8: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg9: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg10: u64, arg11: &mut 0x2::tx_context::TxContext) {
        assert_quote_pool<T0, T1>(arg1, arg0, arg6, arg7);
        let v0 = NaviVenue{dummy_field: false};
        let v1 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::take_quote_to_repay<T1, NaviVenue>(v0, arg0, arg2, arg3, 0x2::object::id<NaviAccount<T0, T1>>(arg1), arg10);
        finish_repay_quote<T0, T1>(arg0, arg1, arg3, arg4, arg5, arg6, arg7, arg8, arg9, v1, arg11);
    }

    public fun retire_account<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut NaviAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg4: &0x2::clock::Clock) {
        assert_binding<T0, T1>(arg1, arg0, arg3);
        sync<T0, T1>(arg1, arg3);
        let (_, v1) = 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::get_user_assets(arg3, 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::account::account_owner(&arg1.cap));
        let v2 = v1;
        let v3 = if (arg1.own_base == 0) {
            if (arg1.own_quote == 0) {
                0x1::vector::is_empty<u8>(&v2)
            } else {
                false
            }
        } else {
            false
        };
        assert!(v3, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::custody_not_empty());
        let v4 = NaviVenue{dummy_field: false};
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::retire_leg<T1, NaviVenue>(v4, arg0, arg2, 0x2::object::id<NaviAccount<T0, T1>>(arg1), arg4);
    }

    fun scaled_supply<T0, T1>(arg0: &NaviAccount<T0, T1>, arg1: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg2: u8) : u256 {
        let (v0, _) = 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::get_user_balance(arg1, arg2, 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::account::account_owner(&arg0.cap));
        v0
    }

    public fun set_min_health<T0, T1>(arg0: &mut NaviAccount<T0, T1>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T1>, arg3: u64) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_admin<T1>(arg1, arg2);
        assert!(arg0.vault_id == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T1>(arg1), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::lending_binding());
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::assert_health_param(arg3);
        arg0.min_health_bps = arg3;
        let v0 = HealthFloorSet{
            account : 0x2::object::id<NaviAccount<T0, T1>>(arg0),
            old_bps : arg0.min_health_bps,
            new_bps : arg3,
        };
        0x2::event::emit<HealthFloorSet>(v0);
    }

    public fun share_account<T0, T1>(arg0: NaviAccount<T0, T1>) {
        0x2::transfer::share_object<NaviAccount<T0, T1>>(arg0);
    }

    public fun supply_base<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut NaviAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg8: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg9: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg10: u64, arg11: &mut 0x2::tx_context::TxContext) {
        assert_base_pool<T0, T1>(arg1, arg0, arg6, arg7);
        let v0 = NaviVenue{dummy_field: false};
        let (v1, _) = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::take_base<T1, T0, NaviVenue>(v0, arg0, arg2, arg3, arg4, 0x2::object::id<NaviAccount<T0, T1>>(arg1), arg10, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::flow_supply());
        let v3 = scaled_supply<T0, T1>(arg1, arg6, arg1.base_asset);
        0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::deposit_with_account_cap<T0>(arg5, arg6, arg7, arg1.base_asset, 0x2::coin::from_balance<T0>(v1, arg11), arg8, arg9, &arg1.cap);
        record_base<T0, T1>(arg1, arg6, v3);
    }

    public fun supply_quote<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut NaviAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>, arg8: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg9: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg10: u64, arg11: &mut 0x2::tx_context::TxContext) {
        assert_quote_pool<T0, T1>(arg1, arg0, arg6, arg7);
        let v0 = NaviVenue{dummy_field: false};
        let v1 = scaled_supply<T0, T1>(arg1, arg6, arg1.quote_asset);
        0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::deposit_with_account_cap<T1>(arg5, arg6, arg7, arg1.quote_asset, 0x2::coin::from_balance<T1>(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::take_quote<T1, NaviVenue>(v0, arg0, arg2, arg3, arg4, 0x2::object::id<NaviAccount<T0, T1>>(arg1), arg10, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::flow_supply()), arg11), arg8, arg9, &arg1.cap);
        record_quote<T0, T1>(arg1, arg6, v1);
    }

    fun sync<T0, T1>(arg0: &mut NaviAccount<T0, T1>, arg1: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage) {
        let v0 = scaled_supply<T0, T1>(arg0, arg1, arg0.quote_asset);
        arg0.own_quote = next_own(arg0.own_quote, v0, v0);
        let v1 = scaled_supply<T0, T1>(arg0, arg1, arg0.base_asset);
        arg0.own_base = next_own(arg0.own_base, v1, v1);
    }

    fun take_base_out<T0, T1>(arg0: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut NaviAccount<T0, T1>, arg2: &0x2::clock::Clock, arg3: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg8: &mut 0x3::sui_system::SuiSystemState, arg9: u64, arg10: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        assert_base_pool<T0, T1>(arg1, arg0, arg4, arg5);
        let v0 = scaled_supply<T0, T1>(arg1, arg4, arg1.base_asset);
        let v1 = 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::withdraw_with_account_cap_v2<T0>(arg2, arg3, arg4, arg5, arg1.base_asset, arg9, arg6, arg7, &arg1.cap, arg8, arg10);
        record_base<T0, T1>(arg1, arg4, v0);
        v1
    }

    public fun to_native(arg0: u256, arg1: u8, arg2: bool) : u64 {
        let v0 = if (arg1 == 9) {
            arg0
        } else if (arg1 < 9) {
            let v1 = pow10(9 - arg1);
            if (arg2) {
                (arg0 + v1 - 1) / v1
            } else {
                arg0 / v1
            }
        } else {
            arg0 * pow10(arg1 - 9)
        };
        assert!(v0 <= 18446744073709551615, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::overflow());
        (v0 as u64)
    }

    public fun withdraw_base<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut NaviAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: &0x2::clock::Clock, arg5: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::oracle::PriceOracle<T0, T1>, arg6: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg8: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg9: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg10: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg11: &mut 0x3::sui_system::SuiSystemState, arg12: u64, arg13: &mut 0x2::tx_context::TxContext) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_admin<T1>(arg0, arg2);
        do_withdraw_base<T0, T1>(arg0, arg1, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13);
    }

    public fun withdraw_quote<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut NaviAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: &0x2::clock::Clock, arg5: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>, arg8: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg9: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg10: &mut 0x3::sui_system::SuiSystemState, arg11: u64, arg12: &mut 0x2::tx_context::TxContext) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_admin<T1>(arg0, arg2);
        let v0 = arg1.min_health_bps;
        do_withdraw_quote<T0, T1>(arg0, arg1, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, v0, arg12);
    }

    // decompiled from Move bytecode v7
}

