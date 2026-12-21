module 0xb49c14ef41d3d350a66b7b9f7dcd2c9e179c5b3fdcb62db926f48d20ff9914d2::withdraw {
    struct WithdrawEvent has copy, drop {
        vault_id: 0x2::object::ID,
        liquidity_initial: u128,
        liquidity_final: u128,
        vault_coin_burnt: u64,
        withdraw_coin_a: u64,
        withdraw_coin_b: u64,
        sender: address,
    }

    public fun withdraw<T0, T1, T2>(arg0: &mut 0xb49c14ef41d3d350a66b7b9f7dcd2c9e179c5b3fdcb62db926f48d20ff9914d2::vault::Vault<T0, T1, T2>, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg3: 0x2::coin::Coin<T2>, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock, arg7: &0xb49c14ef41d3d350a66b7b9f7dcd2c9e179c5b3fdcb62db926f48d20ff9914d2::version::Version, arg8: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>) {
        abort 0
    }

    public entry fun withdraw_entry<T0, T1, T2>(arg0: &mut 0xb49c14ef41d3d350a66b7b9f7dcd2c9e179c5b3fdcb62db926f48d20ff9914d2::vault::Vault<T0, T1, T2>, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg3: 0x2::coin::Coin<T2>, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock, arg7: &0xb49c14ef41d3d350a66b7b9f7dcd2c9e179c5b3fdcb62db926f48d20ff9914d2::version::Version, arg8: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    // decompiled from Move bytecode v7
}

