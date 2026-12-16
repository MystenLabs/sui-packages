module 0xf5facce54c142fc2219aeb1f234e5061b01df9510a01595c6154cdff66eaad9b::rewarder_script {
    public fun deposit_reward<T0>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder::RewarderGlobalVault, arg2: 0x2::coin::Coin<T0>, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::coin::value<T0>(&arg2) >= arg3, 1);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder::deposit_reward<T0>(arg0, arg1, 0x2::coin::into_balance<T0>(0x2::coin::split<T0>(&mut arg2, arg3, arg4)));
        0xf5facce54c142fc2219aeb1f234e5061b01df9510a01595c6154cdff66eaad9b::utils::send_coin<T0>(arg2, 0x2::tx_context::sender(arg4));
    }

    public fun emergent_withdraw<T0>(arg0: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::AdminCap, arg1: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder::RewarderGlobalVault, arg3: u64, arg4: address, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(arg4 != @0x0, 3);
        assert!(withdrawable_amount<T0>(arg2) >= arg3, 2);
        0xf5facce54c142fc2219aeb1f234e5061b01df9510a01595c6154cdff66eaad9b::utils::send_coin<T0>(0x2::coin::from_balance<T0>(0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder::emergent_withdraw<T0>(arg0, arg1, arg2, arg3), arg5), arg4);
    }

    public fun emergent_withdraw_all<T0>(arg0: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::AdminCap, arg1: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder::RewarderGlobalVault, arg3: address, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(arg3 != @0x0, 3);
        0xf5facce54c142fc2219aeb1f234e5061b01df9510a01595c6154cdff66eaad9b::utils::send_coin<T0>(0x2::coin::from_balance<T0>(0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder::emergent_withdraw<T0>(arg0, arg1, arg2, withdrawable_amount<T0>(arg2)), arg4), arg3);
    }

    fun withdrawable_amount<T0>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder::RewarderGlobalVault) : u64 {
        ((0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder::get_available_balance<T0>(arg0) >> 64) as u64)
    }

    // decompiled from Move bytecode v7
}

