module 0x599652f3ad6588bebb68c54672b59a1385cb934fd2fc48dbf9f7dcf3e4414d59::royalty {
    struct Rule has drop {
        dummy_field: bool,
    }

    struct RuleConfig has drop, store {
        platform_bps: u64,
        creator_bps: u64,
    }

    struct RoyaltyPaid has copy, drop {
        item: 0x2::object::ID,
        price: u64,
        platform: u64,
        creator: u64,
        creator_address: address,
    }

    public(friend) fun add<T0>(arg0: &mut 0x2::transfer_policy::TransferPolicy<T0>, arg1: &0x2::transfer_policy::TransferPolicyCap<T0>, arg2: u64, arg3: u64) {
        let v0 = Rule{dummy_field: false};
        let v1 = RuleConfig{
            platform_bps : arg2,
            creator_bps  : arg3,
        };
        0x2::transfer_policy::add_rule<T0, Rule, RuleConfig>(v0, arg0, arg1, v1);
    }

    fun bps_of(arg0: u64, arg1: u64) : u64 {
        (((arg0 as u128) * (arg1 as u128) / (10000 as u128)) as u64)
    }

    public fun fee_for<T0>(arg0: &0x2::transfer_policy::TransferPolicy<T0>, arg1: u64) : u64 {
        let v0 = Rule{dummy_field: false};
        let v1 = 0x2::transfer_policy::get_rule<T0, Rule, RuleConfig>(v0, arg0);
        bps_of(arg1, v1.platform_bps) + bps_of(arg1, v1.creator_bps)
    }

    public fun pay<T0>(arg0: &0x2::transfer_policy::TransferPolicy<T0>, arg1: &mut 0x2::transfer_policy::TransferRequest<T0>, arg2: &0x599652f3ad6588bebb68c54672b59a1385cb934fd2fc48dbf9f7dcf3e4414d59::config::Config, arg3: &0x2::kiosk::Kiosk, arg4: 0x2::coin::Coin<0x2::sui::SUI>, arg5: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0x2::sui::SUI> {
        let v0 = 0x2::transfer_policy::item<T0>(arg1);
        assert!(0x2::kiosk::is_locked(arg3, v0), 500);
        let v1 = 0x2::transfer_policy::paid<T0>(arg1);
        let v2 = Rule{dummy_field: false};
        let v3 = 0x2::transfer_policy::get_rule<T0, Rule, RuleConfig>(v2, arg0);
        let v4 = bps_of(v1, v3.platform_bps);
        let v5 = bps_of(v1, v3.creator_bps);
        assert!(0x2::coin::value<0x2::sui::SUI>(&arg4) >= v4 + v5, 501);
        let v6 = 0x599652f3ad6588bebb68c54672b59a1385cb934fd2fc48dbf9f7dcf3e4414d59::config::creator_of(arg2, v0);
        if (v4 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::split<0x2::sui::SUI>(&mut arg4, v4, arg5), 0x599652f3ad6588bebb68c54672b59a1385cb934fd2fc48dbf9f7dcf3e4414d59::config::treasury(arg2));
        };
        if (v5 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::split<0x2::sui::SUI>(&mut arg4, v5, arg5), v6);
        };
        let v7 = RoyaltyPaid{
            item            : v0,
            price           : v1,
            platform        : v4,
            creator         : v5,
            creator_address : v6,
        };
        0x2::event::emit<RoyaltyPaid>(v7);
        let v8 = Rule{dummy_field: false};
        0x2::transfer_policy::add_receipt<T0, Rule>(v8, arg1);
        arg4
    }

    // decompiled from Move bytecode v7
}

