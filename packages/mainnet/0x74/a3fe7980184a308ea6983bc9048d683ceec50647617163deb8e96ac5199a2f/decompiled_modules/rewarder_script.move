module 0x74a3fe7980184a308ea6983bc9048d683ceec50647617163deb8e96ac5199a2f::rewarder_script {
    public fun deposit_reward<T0>(arg0: &0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg1: &mut 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::rewarder::RewarderGlobalVault, arg2: 0x2::coin::Coin<T0>, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::coin::value<T0>(&arg2) >= arg3, 1);
        0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::rewarder::deposit_reward<T0>(arg0, arg1, 0x2::coin::into_balance<T0>(0x2::coin::split<T0>(&mut arg2, arg3, arg4)));
        0x74a3fe7980184a308ea6983bc9048d683ceec50647617163deb8e96ac5199a2f::utils::send_coin<T0>(arg2, 0x2::tx_context::sender(arg4));
    }

    public fun emergent_withdraw<T0>(arg0: &mut 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::AdminCap, arg1: &0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg2: &mut 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::rewarder::RewarderGlobalVault, arg3: u64, arg4: address, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(arg4 != @0x0, 3);
        assert!(withdrawable_amount<T0>(arg2) >= arg3, 2);
        0x74a3fe7980184a308ea6983bc9048d683ceec50647617163deb8e96ac5199a2f::utils::send_coin<T0>(0x2::coin::from_balance<T0>(0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::rewarder::emergent_withdraw<T0>(arg0, arg1, arg2, arg3), arg5), arg4);
    }

    public fun emergent_withdraw_all<T0>(arg0: &mut 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::AdminCap, arg1: &0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg2: &mut 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::rewarder::RewarderGlobalVault, arg3: address, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(arg3 != @0x0, 3);
        0x74a3fe7980184a308ea6983bc9048d683ceec50647617163deb8e96ac5199a2f::utils::send_coin<T0>(0x2::coin::from_balance<T0>(0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::rewarder::emergent_withdraw<T0>(arg0, arg1, arg2, withdrawable_amount<T0>(arg2)), arg4), arg3);
    }

    fun withdrawable_amount<T0>(arg0: &0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::rewarder::RewarderGlobalVault) : u64 {
        ((0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::rewarder::get_available_balance<T0>(arg0) >> 64) as u64)
    }

    // decompiled from Move bytecode v7
}

