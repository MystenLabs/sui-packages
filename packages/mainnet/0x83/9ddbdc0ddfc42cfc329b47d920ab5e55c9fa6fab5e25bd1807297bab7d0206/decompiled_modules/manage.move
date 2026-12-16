module 0x839ddbdc0ddfc42cfc329b47d920ab5e55c9fa6fab5e25bd1807297bab7d0206::manage {
    public fun add_new_reward_type<T0>(arg0: &0x839ddbdc0ddfc42cfc329b47d920ab5e55c9fa6fab5e25bd1807297bab7d0206::vault::OwnerCap, arg1: &mut 0x839ddbdc0ddfc42cfc329b47d920ab5e55c9fa6fab5e25bd1807297bab7d0206::reward::RewardManager, arg2: &0x2::clock::Clock) {
        0x839ddbdc0ddfc42cfc329b47d920ab5e55c9fa6fab5e25bd1807297bab7d0206::reward::add_new_reward_type<T0>(arg1, arg2);
    }

    public fun add_reward<T0>(arg0: &0x839ddbdc0ddfc42cfc329b47d920ab5e55c9fa6fab5e25bd1807297bab7d0206::vault::OwnerCap, arg1: &mut 0x839ddbdc0ddfc42cfc329b47d920ab5e55c9fa6fab5e25bd1807297bab7d0206::reward::RewardManager, arg2: 0x2::balance::Balance<T0>) {
        0x839ddbdc0ddfc42cfc329b47d920ab5e55c9fa6fab5e25bd1807297bab7d0206::reward::add_reward<T0>(arg1, arg2);
    }

    public fun claim_penalty_amount<T0>(arg0: &0x839ddbdc0ddfc42cfc329b47d920ab5e55c9fa6fab5e25bd1807297bab7d0206::vault::OwnerCap, arg1: &mut 0x839ddbdc0ddfc42cfc329b47d920ab5e55c9fa6fab5e25bd1807297bab7d0206::vault::VeTokenVault<T0>, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) {
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(0x839ddbdc0ddfc42cfc329b47d920ab5e55c9fa6fab5e25bd1807297bab7d0206::vault::claim_penalty_amount<T0>(arg0, arg1, arg2), arg3), 0x2::tx_context::sender(arg3));
    }

    public fun create_owner_cap(arg0: &0x839ddbdc0ddfc42cfc329b47d920ab5e55c9fa6fab5e25bd1807297bab7d0206::vault::OwnerCap, arg1: address, arg2: &mut 0x2::tx_context::TxContext) {
        0x2::transfer::public_transfer<0x839ddbdc0ddfc42cfc329b47d920ab5e55c9fa6fab5e25bd1807297bab7d0206::vault::OwnerCap>(0x839ddbdc0ddfc42cfc329b47d920ab5e55c9fa6fab5e25bd1807297bab7d0206::vault::create_owner_cap(arg2), arg1);
    }

    public fun create_reward_manager<T0>(arg0: &0x839ddbdc0ddfc42cfc329b47d920ab5e55c9fa6fab5e25bd1807297bab7d0206::vault::OwnerCap, arg1: &mut 0x839ddbdc0ddfc42cfc329b47d920ab5e55c9fa6fab5e25bd1807297bab7d0206::vault::VeTokenVault<T0>, arg2: &mut 0x2::tx_context::TxContext) {
        0x839ddbdc0ddfc42cfc329b47d920ab5e55c9fa6fab5e25bd1807297bab7d0206::reward::create_reward_manager<T0>(arg1, arg2);
    }

    public fun create_vault<T0>(arg0: &0x839ddbdc0ddfc42cfc329b47d920ab5e55c9fa6fab5e25bd1807297bab7d0206::vault::OwnerCap, arg1: &mut 0x2::tx_context::TxContext) {
        0x839ddbdc0ddfc42cfc329b47d920ab5e55c9fa6fab5e25bd1807297bab7d0206::vault::create_vault<T0>(arg1);
    }

    public fun delete_owner_cap(arg0: 0x839ddbdc0ddfc42cfc329b47d920ab5e55c9fa6fab5e25bd1807297bab7d0206::vault::OwnerCap) {
        0x839ddbdc0ddfc42cfc329b47d920ab5e55c9fa6fab5e25bd1807297bab7d0206::vault::delete_owner_cap(arg0);
    }

    public fun distribute_reward<T0, T1>(arg0: &0x839ddbdc0ddfc42cfc329b47d920ab5e55c9fa6fab5e25bd1807297bab7d0206::vault::OwnerCap, arg1: &mut 0x839ddbdc0ddfc42cfc329b47d920ab5e55c9fa6fab5e25bd1807297bab7d0206::reward::RewardManager, arg2: &mut 0x839ddbdc0ddfc42cfc329b47d920ab5e55c9fa6fab5e25bd1807297bab7d0206::vault::VeTokenVault<T0>, arg3: u256, arg4: &0x2::clock::Clock) {
        0x839ddbdc0ddfc42cfc329b47d920ab5e55c9fa6fab5e25bd1807297bab7d0206::reward::distribute_reward<T0, T1>(arg1, arg2, arg3, arg4);
    }

    public fun pause_vault<T0>(arg0: &0x839ddbdc0ddfc42cfc329b47d920ab5e55c9fa6fab5e25bd1807297bab7d0206::vault::OwnerCap, arg1: &mut 0x839ddbdc0ddfc42cfc329b47d920ab5e55c9fa6fab5e25bd1807297bab7d0206::vault::VeTokenVault<T0>, arg2: &mut 0x2::tx_context::TxContext) {
        0x839ddbdc0ddfc42cfc329b47d920ab5e55c9fa6fab5e25bd1807297bab7d0206::vault::disable_vault<T0>(arg1);
    }

    public fun set_display<T0>(arg0: &0x839ddbdc0ddfc42cfc329b47d920ab5e55c9fa6fab5e25bd1807297bab7d0206::vault::OwnerCap, arg1: &0x2::package::Publisher, arg2: &mut 0x2::tx_context::TxContext) {
        0x839ddbdc0ddfc42cfc329b47d920ab5e55c9fa6fab5e25bd1807297bab7d0206::vault::set_display<T0>(arg1, arg2);
    }

    public fun set_reward_rate<T0, T1>(arg0: &0x839ddbdc0ddfc42cfc329b47d920ab5e55c9fa6fab5e25bd1807297bab7d0206::vault::OwnerCap, arg1: &mut 0x839ddbdc0ddfc42cfc329b47d920ab5e55c9fa6fab5e25bd1807297bab7d0206::reward::RewardManager, arg2: &mut 0x839ddbdc0ddfc42cfc329b47d920ab5e55c9fa6fab5e25bd1807297bab7d0206::vault::VeTokenVault<T0>, arg3: u256, arg4: &0x2::clock::Clock) {
        0x839ddbdc0ddfc42cfc329b47d920ab5e55c9fa6fab5e25bd1807297bab7d0206::reward::set_reward_rate<T0, T1>(arg1, arg2, arg3, arg4);
    }

    public fun unpause_vault<T0>(arg0: &0x839ddbdc0ddfc42cfc329b47d920ab5e55c9fa6fab5e25bd1807297bab7d0206::vault::OwnerCap, arg1: &mut 0x839ddbdc0ddfc42cfc329b47d920ab5e55c9fa6fab5e25bd1807297bab7d0206::vault::VeTokenVault<T0>, arg2: &mut 0x2::tx_context::TxContext) {
        0x839ddbdc0ddfc42cfc329b47d920ab5e55c9fa6fab5e25bd1807297bab7d0206::vault::enable_vault<T0>(arg1);
    }

    public fun upgrade_reward_manager(arg0: &0x839ddbdc0ddfc42cfc329b47d920ab5e55c9fa6fab5e25bd1807297bab7d0206::vault::OwnerCap, arg1: &mut 0x839ddbdc0ddfc42cfc329b47d920ab5e55c9fa6fab5e25bd1807297bab7d0206::reward::RewardManager) {
        0x839ddbdc0ddfc42cfc329b47d920ab5e55c9fa6fab5e25bd1807297bab7d0206::reward::upgrade_reward_manager(arg1);
    }

    public fun upgrade_vault<T0>(arg0: &0x839ddbdc0ddfc42cfc329b47d920ab5e55c9fa6fab5e25bd1807297bab7d0206::vault::OwnerCap, arg1: &mut 0x839ddbdc0ddfc42cfc329b47d920ab5e55c9fa6fab5e25bd1807297bab7d0206::vault::VeTokenVault<T0>, arg2: &mut 0x2::tx_context::TxContext) {
        0x839ddbdc0ddfc42cfc329b47d920ab5e55c9fa6fab5e25bd1807297bab7d0206::vault::upgrade_vault<T0>(arg1);
    }

    public fun withdraw_available_reward<T0>(arg0: &0x839ddbdc0ddfc42cfc329b47d920ab5e55c9fa6fab5e25bd1807297bab7d0206::vault::OwnerCap, arg1: &mut 0x839ddbdc0ddfc42cfc329b47d920ab5e55c9fa6fab5e25bd1807297bab7d0206::reward::RewardManager, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) {
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(0x839ddbdc0ddfc42cfc329b47d920ab5e55c9fa6fab5e25bd1807297bab7d0206::reward::withdraw_available_reward<T0>(arg1, arg2), arg3), 0x2::tx_context::sender(arg3));
    }

    // decompiled from Move bytecode v7
}

