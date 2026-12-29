module 0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::system_bet {
    struct SystemBetKey has copy, drop, store {
        system_bet_id: u64,
    }

    struct SystemBetCloseKey has copy, drop, store {
        system_bet_id: u64,
    }

    struct SystemBet has copy, drop, store {
        account_id: 0x2::object::ID,
        stake_per_group: u64,
        use_voucher: bool,
        parlay_ids: vector<u64>,
        close_group_ids: 0x1::option::Option<vector<u64>>,
    }

    struct SystemBetPlaced has copy, drop {
        registry_id: 0x2::object::ID,
        system_bet_id: u64,
        account_id: 0x2::object::ID,
        parlay_ids: vector<u64>,
        stake_per_group: u64,
        use_voucher: bool,
        timestamp_ms: u64,
    }

    struct SystemBetFilled has copy, drop {
        registry_id: 0x2::object::ID,
        system_bet_id: u64,
        gross_payout: u128,
        timestamp_ms: u64,
    }

    struct SystemBetClosed has copy, drop {
        registry_id: 0x2::object::ID,
        system_bet_id: u64,
        parlay_ids: vector<u64>,
        timestamp_ms: u64,
    }

    struct SystemBetCloseRequestedV2 has copy, drop {
        registry_id: 0x2::object::ID,
        system_bet_id: u64,
        close_order_id: u64,
        account_id: 0x2::object::ID,
        parlay_ids: vector<u64>,
        expires_at_ms: u64,
        timestamp_ms: u64,
    }

    struct SystemBetCloseCancelledV2 has copy, drop {
        registry_id: 0x2::object::ID,
        system_bet_id: u64,
        close_order_id: u64,
        account_id: 0x2::object::ID,
        parlay_ids: vector<u64>,
        timestamp_ms: u64,
    }

    struct SystemBetClosedV2 has copy, drop {
        registry_id: 0x2::object::ID,
        system_bet_id: u64,
        close_order_id: u64,
        account_id: 0x2::object::ID,
        parlay_ids: vector<u64>,
        timestamp_ms: u64,
    }

    public(friend) fun borrow(arg0: &0x2::object::UID, arg1: u64) : &SystemBet {
        let v0 = SystemBetKey{system_bet_id: arg1};
        0x2::dynamic_field::borrow<SystemBetKey, SystemBet>(arg0, v0)
    }

    public fun account_id(arg0: &SystemBet) : 0x2::object::ID {
        arg0.account_id
    }

    public fun close_group_ids(arg0: &SystemBet) : 0x1::option::Option<vector<u64>> {
        arg0.close_group_ids
    }

    public(friend) fun close_order_id(arg0: &0x2::object::UID, arg1: u64) : 0x1::option::Option<u64> {
        let v0 = SystemBetCloseKey{system_bet_id: arg1};
        if (!0x2::dynamic_field::exists<SystemBetCloseKey>(arg0, v0)) {
            return 0x1::option::none<u64>()
        };
        0x1::option::some<u64>(*0x2::dynamic_field::borrow<SystemBetCloseKey, u64>(arg0, v0))
    }

    public(friend) fun emit_close_cancelled_v2(arg0: 0x2::object::ID, arg1: u64, arg2: u64, arg3: 0x2::object::ID, arg4: vector<u64>, arg5: u64) {
        let v0 = SystemBetCloseCancelledV2{
            registry_id    : arg0,
            system_bet_id  : arg1,
            close_order_id : arg2,
            account_id     : arg3,
            parlay_ids     : arg4,
            timestamp_ms   : arg5,
        };
        0x2::event::emit<SystemBetCloseCancelledV2>(v0);
    }

    public(friend) fun emit_close_requested_v2(arg0: 0x2::object::ID, arg1: u64, arg2: u64, arg3: 0x2::object::ID, arg4: vector<u64>, arg5: u64, arg6: u64) {
        let v0 = SystemBetCloseRequestedV2{
            registry_id    : arg0,
            system_bet_id  : arg1,
            close_order_id : arg2,
            account_id     : arg3,
            parlay_ids     : arg4,
            expires_at_ms  : arg5,
            timestamp_ms   : arg6,
        };
        0x2::event::emit<SystemBetCloseRequestedV2>(v0);
    }

    public(friend) fun emit_closed(arg0: 0x2::object::ID, arg1: u64, arg2: vector<u64>, arg3: u64) {
        let v0 = SystemBetClosed{
            registry_id   : arg0,
            system_bet_id : arg1,
            parlay_ids    : arg2,
            timestamp_ms  : arg3,
        };
        0x2::event::emit<SystemBetClosed>(v0);
    }

    public(friend) fun emit_closed_v2(arg0: 0x2::object::ID, arg1: u64, arg2: u64, arg3: 0x2::object::ID, arg4: vector<u64>, arg5: u64) {
        let v0 = SystemBetClosedV2{
            registry_id    : arg0,
            system_bet_id  : arg1,
            close_order_id : arg2,
            account_id     : arg3,
            parlay_ids     : arg4,
            timestamp_ms   : arg5,
        };
        0x2::event::emit<SystemBetClosedV2>(v0);
    }

    public(friend) fun emit_filled(arg0: 0x2::object::ID, arg1: u64, arg2: u128, arg3: u64) {
        let v0 = SystemBetFilled{
            registry_id   : arg0,
            system_bet_id : arg1,
            gross_payout  : arg2,
            timestamp_ms  : arg3,
        };
        0x2::event::emit<SystemBetFilled>(v0);
    }

    public(friend) fun emit_placed(arg0: 0x2::object::ID, arg1: u64, arg2: 0x2::object::ID, arg3: vector<u64>, arg4: u64, arg5: bool, arg6: u64) {
        let v0 = SystemBetPlaced{
            registry_id     : arg0,
            system_bet_id   : arg1,
            account_id      : arg2,
            parlay_ids      : arg3,
            stake_per_group : arg4,
            use_voucher     : arg5,
            timestamp_ms    : arg6,
        };
        0x2::event::emit<SystemBetPlaced>(v0);
    }

    public(friend) fun get(arg0: &0x2::object::UID, arg1: u64) : 0x1::option::Option<SystemBet> {
        let v0 = SystemBetKey{system_bet_id: arg1};
        if (0x2::dynamic_field::exists<SystemBetKey>(arg0, v0)) {
            0x1::option::some<SystemBet>(*0x2::dynamic_field::borrow<SystemBetKey, SystemBet>(arg0, v0))
        } else {
            0x1::option::none<SystemBet>()
        }
    }

    public fun parlay_ids(arg0: &SystemBet) : vector<u64> {
        arg0.parlay_ids
    }

    public(friend) fun register(arg0: &mut 0x2::object::UID, arg1: u64, arg2: 0x2::object::ID, arg3: u64, arg4: bool, arg5: vector<u64>) {
        let v0 = SystemBetKey{system_bet_id: arg1};
        let v1 = SystemBet{
            account_id      : arg2,
            stake_per_group : arg3,
            use_voucher     : arg4,
            parlay_ids      : arg5,
            close_group_ids : 0x1::option::none<vector<u64>>(),
        };
        0x2::dynamic_field::add<SystemBetKey, SystemBet>(arg0, v0, v1);
    }

    public(friend) fun set_close(arg0: &mut 0x2::object::UID, arg1: u64, arg2: vector<u64>, arg3: 0x1::option::Option<u64>) {
        let v0 = SystemBetKey{system_bet_id: arg1};
        let v1 = 0x2::dynamic_field::borrow_mut<SystemBetKey, SystemBet>(arg0, v0);
        assert!(0x1::option::is_none<vector<u64>>(&v1.close_group_ids), 44);
        v1.close_group_ids = 0x1::option::some<vector<u64>>(arg2);
        if (0x1::option::is_some<u64>(&arg3)) {
            let v2 = SystemBetCloseKey{system_bet_id: arg1};
            0x2::dynamic_field::add<SystemBetCloseKey, u64>(arg0, v2, 0x1::option::destroy_some<u64>(arg3));
        };
    }

    public fun stake_per_group(arg0: &SystemBet) : u64 {
        arg0.stake_per_group
    }

    public(friend) fun take_close(arg0: &mut 0x2::object::UID, arg1: u64, arg2: 0x1::option::Option<u64>) : (0x2::object::ID, vector<u64>) {
        let v0 = close_order_id(arg0, arg1);
        if (0x1::option::is_some<u64>(&arg2)) {
            assert!(v0 == arg2, 52);
            let v1 = SystemBetCloseKey{system_bet_id: arg1};
            0x2::dynamic_field::remove<SystemBetCloseKey, u64>(arg0, v1);
        } else {
            assert!(0x1::option::is_none<u64>(&v0), 53);
        };
        let v2 = SystemBetKey{system_bet_id: arg1};
        let v3 = 0x2::dynamic_field::borrow_mut<SystemBetKey, SystemBet>(arg0, v2);
        assert!(0x1::option::is_some<vector<u64>>(&v3.close_group_ids), 45);
        (v3.account_id, 0x1::option::extract<vector<u64>>(&mut v3.close_group_ids))
    }

    public fun use_voucher(arg0: &SystemBet) : bool {
        arg0.use_voucher
    }

    public(friend) fun validate_groups(arg0: &vector<vector<0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::parlay::ParlayLeg>>) {
        assert!(!0x1::vector::is_empty<vector<0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::parlay::ParlayLeg>>(arg0), 40);
        let v0 = 0;
        while (v0 < 0x1::vector::length<vector<0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::parlay::ParlayLeg>>(arg0)) {
            let v1 = 0x1::vector::borrow<vector<0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::parlay::ParlayLeg>>(arg0, v0);
            assert!(0x1::vector::length<0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::parlay::ParlayLeg>(v1) >= 2 && 0x1::vector::length<0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::parlay::ParlayLeg>(v1) <= 8, 40);
            let v2 = 0x1::vector::empty<0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::parlay::ParlayLeg>();
            let v3 = 0;
            while (v3 < 0x1::vector::length<0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::parlay::ParlayLeg>(v1)) {
                let v4 = *0x1::vector::borrow<0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::parlay::ParlayLeg>(v1, v3);
                assert!(!0x1::vector::contains<0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::parlay::ParlayLeg>(&v2, &v4), 40);
                0x1::vector::push_back<0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::parlay::ParlayLeg>(&mut v2, v4);
                v3 = v3 + 1;
            };
            let v5 = 0;
            while (v5 < v0) {
                let v6 = 0x1::vector::borrow<vector<0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::parlay::ParlayLeg>>(arg0, v5);
                if (0x1::vector::length<0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::parlay::ParlayLeg>(v6) == 0x1::vector::length<0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::parlay::ParlayLeg>(v1)) {
                    let v7 = 0;
                    while (v7 < 0x1::vector::length<0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::parlay::ParlayLeg>(v1) && 0x1::vector::contains<0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::parlay::ParlayLeg>(v6, 0x1::vector::borrow<0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::parlay::ParlayLeg>(v1, v7))) {
                        v7 = v7 + 1;
                    };
                    assert!(v7 != 0x1::vector::length<0xa5cfafe6660a8bf37eedf1a09dba633048da374c30b835668473689668f9ef57::parlay::ParlayLeg>(v1), 49);
                };
                v5 = v5 + 1;
            };
            v0 = v0 + 1;
        };
    }

    // decompiled from Move bytecode v7
}

