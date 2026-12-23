module 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::deepbook_adapter {
    struct DeepBookAccount<phantom T0, phantom T1> has key {
        id: 0x2::object::UID,
        config_id: 0x2::object::ID,
        vault_id: 0x2::object::ID,
        pool_id: 0x2::object::ID,
        balance_manager_id: 0x2::object::ID,
        deposit_cap: 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::DepositCap,
        withdraw_cap: 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::WithdrawCap,
        trade_cap: 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::TradeCap,
    }

    public fun account_balance_manager_id<T0, T1>(arg0: &DeepBookAccount<T0, T1>) : 0x2::object::ID {
        abort 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::deepbook_retired()
    }

    public fun account_pool_id<T0, T1>(arg0: &DeepBookAccount<T0, T1>) : 0x2::object::ID {
        abort 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::deepbook_retired()
    }

    public fun account_vault_id<T0, T1>(arg0: &DeepBookAccount<T0, T1>) : 0x2::object::ID {
        abort 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::deepbook_retired()
    }

    public fun balances<T0, T1>(arg0: &DeepBookAccount<T0, T1>, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager) : (u64, u64) {
        abort 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::deepbook_retired()
    }

    public fun cancel_all<T0, T1>(arg0: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &DeepBookAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T1>, arg3: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg4: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        abort 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::deepbook_retired()
    }

    public fun cancel_live_order<T0, T1>(arg0: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &DeepBookAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultTradeCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: u64, arg5: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg6: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg7: u128, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) {
        abort 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::deepbook_retired()
    }

    public fun cancel_live_orders<T0, T1>(arg0: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &DeepBookAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultTradeCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: u64, arg5: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg6: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg7: vector<u128>, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) {
        abort 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::deepbook_retired()
    }

    public fun cancel_order<T0, T1>(arg0: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &DeepBookAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultTradeCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: u64, arg5: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg6: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg7: u128, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) {
        abort 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::deepbook_retired()
    }

    public fun defund<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &DeepBookAccount<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T1>, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) {
        abort 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::deepbook_retired()
    }

    public fun defund_base<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &DeepBookAccount<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T1>, arg4: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::oracle::PriceOracle<T0, T1>, arg5: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg6: u64, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        abort 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::deepbook_retired()
    }

    public fun fund<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &DeepBookAccount<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T1>, arg4: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg5: u64, arg6: u64, arg7: &mut 0x2::tx_context::TxContext) {
        abort 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::deepbook_retired()
    }

    public fun mark_account<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &DeepBookAccount<T0, T1>, arg2: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg3: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg4: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::oracle::PriceOracle<T0, T1>, arg5: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg6: &0x2::clock::Clock) {
        abort 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::deepbook_retired()
    }

    public fun mark_empty_account<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &DeepBookAccount<T0, T1>, arg2: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg3: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg4: &0x2::clock::Clock) {
        abort 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::deepbook_retired()
    }

    public fun migrate<T0, T1, T2: drop>(arg0: T2, arg1: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg2: &DeepBookAccount<T0, T1>, arg3: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg4: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T1>, arg5: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg6: 0x2::object::ID, arg7: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        abort 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::deepbook_retired()
    }

    public fun new_account<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: 0x2::object::ID, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : DeepBookAccount<T0, T1> {
        abort 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::deepbook_retired()
    }

    public fun open_orders<T0, T1>(arg0: &DeepBookAccount<T0, T1>, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager) : vector<u128> {
        abort 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::deepbook_retired()
    }

    public fun place_limit_order<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &DeepBookAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultTradeCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: u64, arg5: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg6: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg7: u64, arg8: u8, arg9: u8, arg10: u64, arg11: u64, arg12: bool, arg13: u64, arg14: &0x2::clock::Clock, arg15: &mut 0x2::tx_context::TxContext) : u128 {
        abort 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::deepbook_retired()
    }

    public fun place_post_only_limit_order<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &DeepBookAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultTradeCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: u64, arg5: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg6: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg7: u64, arg8: u64, arg9: u64, arg10: bool, arg11: u64, arg12: &0x2::clock::Clock, arg13: &mut 0x2::tx_context::TxContext) : 0x1::option::Option<u128> {
        abort 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::deepbook_retired()
    }

    public fun private_cancel_all<T0, T1>(arg0: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &DeepBookAccount<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg3: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        abort 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::deepbook_retired()
    }

    public fun private_defund<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &DeepBookAccount<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) {
        abort 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::deepbook_retired()
    }

    public fun retire_account<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &DeepBookAccount<T0, T1>, arg2: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg3: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg4: &0x2::clock::Clock) {
        abort 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::deepbook_retired()
    }

    public fun share_account<T0, T1>(arg0: DeepBookAccount<T0, T1>) {
        abort 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::deepbook_retired()
    }

    public fun swap_via_manager_bluefin<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &DeepBookAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultTradeCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: u64, arg5: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg6: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg7: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg8: bool, arg9: u64, arg10: u64, arg11: u128, arg12: &0x2::clock::Clock, arg13: &mut 0x2::tx_context::TxContext) : (u64, u64) {
        abort 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::deepbook_retired()
    }

    public fun swap_via_manager_cetus<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &DeepBookAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultTradeCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: u64, arg5: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg6: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg7: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg8: bool, arg9: u64, arg10: u64, arg11: u128, arg12: &0x2::clock::Clock, arg13: &mut 0x2::tx_context::TxContext) : (u64, u64) {
        abort 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::deepbook_retired()
    }

    public fun swap_via_manager_momentum<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &DeepBookAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultTradeCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: u64, arg5: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg6: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg7: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg8: bool, arg9: u64, arg10: u64, arg11: u128, arg12: &0x2::clock::Clock, arg13: &mut 0x2::tx_context::TxContext) : (u64, u64) {
        abort 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::deepbook_retired()
    }

    // decompiled from Move bytecode v7
}

