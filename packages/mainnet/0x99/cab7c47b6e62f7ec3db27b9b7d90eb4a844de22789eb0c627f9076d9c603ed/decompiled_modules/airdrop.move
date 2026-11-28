module 0x99cab7c47b6e62f7ec3db27b9b7d90eb4a844de22789eb0c627f9076d9c603ed::airdrop {
    struct AdminCap has key {
        id: 0x2::object::UID,
        reward_cap: 0x2::coin::TreasuryCap<0x8041ab4eafa03bc7cf8348ab841d416475d703a0c66d34104a8bcea95a4de67b::suip::SUIP>,
    }

    entry fun deposit_coin<T0>(arg0: &mut 0x99cab7c47b6e62f7ec3db27b9b7d90eb4a844de22789eb0c627f9076d9c603ed::state::State, arg1: address, arg2: 0x2::coin::Coin<T0>, arg3: &mut 0x2::tx_context::TxContext) {
        if (0x99cab7c47b6e62f7ec3db27b9b7d90eb4a844de22789eb0c627f9076d9c603ed::state::live(arg0)) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(arg2, arg1);
        } else {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(arg2, 0x2::tx_context::sender(arg3));
        };
    }

    entry fun deposit_coin_mut<T0>(arg0: &mut 0x99cab7c47b6e62f7ec3db27b9b7d90eb4a844de22789eb0c627f9076d9c603ed::state::State, arg1: address, arg2: &mut 0x2::coin::Coin<T0>, arg3: &mut 0x2::tx_context::TxContext) {
        if (0x99cab7c47b6e62f7ec3db27b9b7d90eb4a844de22789eb0c627f9076d9c603ed::state::live(arg0)) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::split<T0>(arg2, 0x2::coin::value<T0>(arg2), arg3), arg1);
        } else {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::split<T0>(arg2, 0x2::coin::value<T0>(arg2), arg3), 0x2::tx_context::sender(arg3));
        };
    }

    entry fun deposit_object<T0: store + key>(arg0: &mut 0x99cab7c47b6e62f7ec3db27b9b7d90eb4a844de22789eb0c627f9076d9c603ed::state::State, arg1: address, arg2: T0, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(0x99cab7c47b6e62f7ec3db27b9b7d90eb4a844de22789eb0c627f9076d9c603ed::state::live(arg0), 7);
        0x2::transfer::public_transfer<T0>(arg2, arg1);
    }

    entry fun setup(arg0: 0x2::coin::TreasuryCap<0x8041ab4eafa03bc7cf8348ab841d416475d703a0c66d34104a8bcea95a4de67b::suip::SUIP>, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = AdminCap{
            id         : 0x2::object::new(arg1),
            reward_cap : arg0,
        };
        0x2::transfer::share_object<AdminCap>(v0);
    }

    // decompiled from Move bytecode v7
}

