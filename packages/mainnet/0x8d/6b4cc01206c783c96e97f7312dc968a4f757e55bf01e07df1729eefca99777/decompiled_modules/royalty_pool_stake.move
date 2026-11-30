module 0x8d6b4cc01206c783c96e97f7312dc968a4f757e55bf01e07df1729eefca99777::royalty_pool_stake {
    struct RoyaltyPoolStake has store, key {
        id: 0x2::object::UID,
        shares: 0x3eec857cdad5345932bc4a3f7f50729a4e4a77ccc155260de78d4b27fea1e972::share::Share,
        registrations: 0x2::vec_map::VecMap<0x2::object::ID, u256>,
    }

    struct RoyaltyPoolStakeCreatedEvent has copy, drop {
        stake_id: 0x2::object::ID,
        issuance_id: 0x2::object::ID,
        shares: u64,
    }

    struct RoyaltyPoolStakeDestroyedEvent has copy, drop {
        stake_id: 0x2::object::ID,
        issuance_id: 0x2::object::ID,
        shares: u64,
    }

    public fun new(arg0: 0x3eec857cdad5345932bc4a3f7f50729a4e4a77ccc155260de78d4b27fea1e972::share::Share, arg1: &mut 0x2::tx_context::TxContext) : RoyaltyPoolStake {
        let v0 = 0x3eec857cdad5345932bc4a3f7f50729a4e4a77ccc155260de78d4b27fea1e972::share::value(&arg0);
        assert!(v0 > 0, 0);
        let v1 = RoyaltyPoolStake{
            id            : 0x2::object::new(arg1),
            shares        : arg0,
            registrations : 0x2::vec_map::empty<0x2::object::ID, u256>(),
        };
        let v2 = RoyaltyPoolStakeCreatedEvent{
            stake_id    : 0x2::object::uid_to_inner(&v1.id),
            issuance_id : 0x3eec857cdad5345932bc4a3f7f50729a4e4a77ccc155260de78d4b27fea1e972::share::issuance_id(&arg0),
            shares      : v0,
        };
        0x2::event::emit<RoyaltyPoolStakeCreatedEvent>(v2);
        v1
    }

    public fun issuance_id(arg0: &RoyaltyPoolStake) : 0x2::object::ID {
        0x3eec857cdad5345932bc4a3f7f50729a4e4a77ccc155260de78d4b27fea1e972::share::issuance_id(&arg0.shares)
    }

    public fun value(arg0: &RoyaltyPoolStake) : u64 {
        0x3eec857cdad5345932bc4a3f7f50729a4e4a77ccc155260de78d4b27fea1e972::share::value(&arg0.shares)
    }

    public fun destroy(arg0: RoyaltyPoolStake) : 0x3eec857cdad5345932bc4a3f7f50729a4e4a77ccc155260de78d4b27fea1e972::share::Share {
        let RoyaltyPoolStake {
            id            : v0,
            shares        : v1,
            registrations : v2,
        } = arg0;
        let v3 = v2;
        let v4 = v1;
        let v5 = v0;
        assert!(0x2::vec_map::is_empty<0x2::object::ID, u256>(&v3), 1);
        let v6 = RoyaltyPoolStakeDestroyedEvent{
            stake_id    : 0x2::object::uid_to_inner(&v5),
            issuance_id : 0x3eec857cdad5345932bc4a3f7f50729a4e4a77ccc155260de78d4b27fea1e972::share::issuance_id(&v4),
            shares      : 0x3eec857cdad5345932bc4a3f7f50729a4e4a77ccc155260de78d4b27fea1e972::share::value(&v4),
        };
        0x2::event::emit<RoyaltyPoolStakeDestroyedEvent>(v6);
        0x2::object::delete(v5);
        v4
    }

    public fun has_registration(arg0: &RoyaltyPoolStake, arg1: 0x2::object::ID) : bool {
        0x2::vec_map::contains<0x2::object::ID, u256>(&arg0.registrations, &arg1)
    }

    public fun pool_ids(arg0: &RoyaltyPoolStake) : vector<0x2::object::ID> {
        0x2::vec_map::keys<0x2::object::ID, u256>(&arg0.registrations)
    }

    public(friend) fun registrations(arg0: &RoyaltyPoolStake) : &0x2::vec_map::VecMap<0x2::object::ID, u256> {
        &arg0.registrations
    }

    public(friend) fun registrations_mut(arg0: &mut RoyaltyPoolStake) : &mut 0x2::vec_map::VecMap<0x2::object::ID, u256> {
        &mut arg0.registrations
    }

    // decompiled from Move bytecode v7
}

