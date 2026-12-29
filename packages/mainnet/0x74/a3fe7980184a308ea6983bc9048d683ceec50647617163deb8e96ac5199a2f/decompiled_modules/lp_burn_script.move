module 0x74a3fe7980184a308ea6983bc9048d683ceec50647617163deb8e96ac5199a2f::lp_burn_script {
    public fun burn_position<T0, T1>(arg0: &0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg1: &0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::pool::Pool<T0, T1>, arg2: 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::position::Position, arg3: &mut 0x2::tx_context::TxContext) {
        0x2::transfer::public_transfer<0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::lp_burn::BurnedPosition>(0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::lp_burn::burn_position<T0, T1>(arg0, arg1, arg2, arg3), 0x2::tx_context::sender(arg3));
    }

    public fun collect_fee<T0, T1>(arg0: &0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg1: &mut 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::pool::Pool<T0, T1>, arg2: &mut 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::lp_burn::BurnedPosition, arg3: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::lp_burn::collect_fee<T0, T1>(arg0, arg1, arg2);
        0x74a3fe7980184a308ea6983bc9048d683ceec50647617163deb8e96ac5199a2f::utils::send_coin<T0>(0x2::coin::from_balance<T0>(v0, arg3), 0x2::tx_context::sender(arg3));
        0x74a3fe7980184a308ea6983bc9048d683ceec50647617163deb8e96ac5199a2f::utils::send_coin<T1>(0x2::coin::from_balance<T1>(v1, arg3), 0x2::tx_context::sender(arg3));
    }

    public fun collect_reward<T0, T1, T2>(arg0: &0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg1: &mut 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::pool::Pool<T0, T1>, arg2: &mut 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::lp_burn::BurnedPosition, arg3: &mut 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::rewarder::RewarderGlobalVault, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        0x74a3fe7980184a308ea6983bc9048d683ceec50647617163deb8e96ac5199a2f::utils::send_coin<T2>(0x2::coin::from_balance<T2>(0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::lp_burn::collect_reward<T0, T1, T2>(arg0, arg1, arg2, arg3, arg4), arg5), 0x2::tx_context::sender(arg5));
    }

    // decompiled from Move bytecode v7
}

