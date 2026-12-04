module 0xd981f21134c874e4333a907975cd52f9539269275ec0d87dddad76c4600a86e6::vault_event_recorder {
    struct VaultStatusRecord has copy, drop {
        total_usd_value: u256,
        principal_price: u256,
        total_shares: u256,
        share_ratio: u256,
    }

    struct VaultStatusRecorded has copy, drop {
        vault_id: address,
        total_usd_value: u256,
        principal_price: u256,
        total_shares: u256,
        share_ratio: u256,
    }

    public fun get_vault_status<T0>(arg0: &0x5ae3fd20d57dade970e9e0b548717b9554e5a65edecf5b39b39c70e953e6c7a7::vault::Vault<T0>, arg1: &0x5ae3fd20d57dade970e9e0b548717b9554e5a65edecf5b39b39c70e953e6c7a7::vault_oracle::OracleConfig, arg2: &0x2::clock::Clock) : (u256, u256, u256, u256) {
        let v0 = 0x1::type_name::into_string(0x1::type_name::with_defining_ids<T0>());
        0x5ae3fd20d57dade970e9e0b548717b9554e5a65edecf5b39b39c70e953e6c7a7::vault::validate_total_usd_value_updated<T0>(arg0, arg2);
        let v1 = 0x5ae3fd20d57dade970e9e0b548717b9554e5a65edecf5b39b39c70e953e6c7a7::vault::get_total_usd_value_without_update<T0>(arg0);
        (v1 * 1000000000 * 0x1::u256::pow(10, 0x5ae3fd20d57dade970e9e0b548717b9554e5a65edecf5b39b39c70e953e6c7a7::vault_oracle::coin_decimals(arg1, v0)) / 0x5ae3fd20d57dade970e9e0b548717b9554e5a65edecf5b39b39c70e953e6c7a7::vault_oracle::get_asset_price(arg1, arg2, v0), v1, 0x5ae3fd20d57dade970e9e0b548717b9554e5a65edecf5b39b39c70e953e6c7a7::vault::total_shares<T0>(arg0), 0x5ae3fd20d57dade970e9e0b548717b9554e5a65edecf5b39b39c70e953e6c7a7::vault::get_share_ratio_without_update<T0>(arg0))
    }

    public fun get_vault_status_with_pending_deposit_amount<T0>(arg0: &0x5ae3fd20d57dade970e9e0b548717b9554e5a65edecf5b39b39c70e953e6c7a7::vault::Vault<T0>, arg1: &0x5ae3fd20d57dade970e9e0b548717b9554e5a65edecf5b39b39c70e953e6c7a7::vault_oracle::OracleConfig, arg2: &0x2::clock::Clock, arg3: u64) : (u256, u256, u256, u256) {
        let v0 = 0x1::type_name::into_string(0x1::type_name::with_defining_ids<T0>());
        0x5ae3fd20d57dade970e9e0b548717b9554e5a65edecf5b39b39c70e953e6c7a7::vault::validate_total_usd_value_updated<T0>(arg0, arg2);
        let v1 = 0x5ae3fd20d57dade970e9e0b548717b9554e5a65edecf5b39b39c70e953e6c7a7::vault::get_total_usd_value_without_update<T0>(arg0);
        (v1 * 1000000000 * 0x1::u256::pow(10, 0x5ae3fd20d57dade970e9e0b548717b9554e5a65edecf5b39b39c70e953e6c7a7::vault_oracle::coin_decimals(arg1, v0)) / 0x5ae3fd20d57dade970e9e0b548717b9554e5a65edecf5b39b39c70e953e6c7a7::vault_oracle::get_asset_price(arg1, arg2, v0) + (arg3 as u256), v1 + (arg3 as u256) * 0x5ae3fd20d57dade970e9e0b548717b9554e5a65edecf5b39b39c70e953e6c7a7::vault_oracle::get_normalized_asset_price(arg1, arg2, v0) / 1000000000, 0x5ae3fd20d57dade970e9e0b548717b9554e5a65edecf5b39b39c70e953e6c7a7::vault::total_shares<T0>(arg0), 0x5ae3fd20d57dade970e9e0b548717b9554e5a65edecf5b39b39c70e953e6c7a7::vault::get_share_ratio_without_update<T0>(arg0))
    }

    public fun record_vault_status<T0>(arg0: &0x5ae3fd20d57dade970e9e0b548717b9554e5a65edecf5b39b39c70e953e6c7a7::vault::Vault<T0>, arg1: &0x5ae3fd20d57dade970e9e0b548717b9554e5a65edecf5b39b39c70e953e6c7a7::vault_oracle::OracleConfig, arg2: &0x2::clock::Clock) {
        0x5ae3fd20d57dade970e9e0b548717b9554e5a65edecf5b39b39c70e953e6c7a7::vault::validate_total_usd_value_updated<T0>(arg0, arg2);
        let v0 = VaultStatusRecorded{
            vault_id        : 0x5ae3fd20d57dade970e9e0b548717b9554e5a65edecf5b39b39c70e953e6c7a7::vault::vault_id<T0>(arg0),
            total_usd_value : 0x5ae3fd20d57dade970e9e0b548717b9554e5a65edecf5b39b39c70e953e6c7a7::vault::get_total_usd_value_without_update<T0>(arg0),
            principal_price : 0x5ae3fd20d57dade970e9e0b548717b9554e5a65edecf5b39b39c70e953e6c7a7::vault_oracle::get_asset_price(arg1, arg2, 0x1::type_name::into_string(0x1::type_name::get<T0>())),
            total_shares    : 0x5ae3fd20d57dade970e9e0b548717b9554e5a65edecf5b39b39c70e953e6c7a7::vault::total_shares<T0>(arg0),
            share_ratio     : 0x5ae3fd20d57dade970e9e0b548717b9554e5a65edecf5b39b39c70e953e6c7a7::vault::get_share_ratio_without_update<T0>(arg0),
        };
        0x2::event::emit<VaultStatusRecorded>(v0);
    }

    // decompiled from Move bytecode v7
}

