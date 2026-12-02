module 0x1fbcc2f95306b6db869466c8b2c1461d5102b158584cced9036ee758c4b8cfce::packs {
    struct House<phantom T0> has key {
        id: 0x2::object::UID,
        treasury: address,
        game: 0x1::type_name::TypeName,
        treasury_bps: u64,
        burn_bps: u64,
        pot: 0x2::balance::Balance<T0>,
        packs: 0x2::vec_map::VecMap<0x2::object::ID, u64>,
        cards: 0x2::vec_map::VecMap<0x2::object::ID, u64>,
    }

    public fun buy<T0>(arg0: &mut House<T0>, arg1: &mut 0x2::coin_registry::Currency<T0>, arg2: 0x2::object::ID, arg3: u64, arg4: 0x2::coin::Coin<T0>, arg5: &mut 0x2::tx_context::TxContext) {
        let v0 = price(&arg0.packs, arg2) * arg3;
        assert!(0x2::coin::value<T0>(&arg4) == v0, 3);
        let v1 = 0x2::coin::split<T0>(&mut arg4, 0x1fbcc2f95306b6db869466c8b2c1461d5102b158584cced9036ee758c4b8cfce::tournament_rewards::portion(v0, arg0.treasury_bps), arg5);
        let v2 = 0x2::coin::split<T0>(&mut arg4, 0x1fbcc2f95306b6db869466c8b2c1461d5102b158584cced9036ee758c4b8cfce::tournament_rewards::portion(v0, arg0.burn_bps), arg5);
        if (0x2::coin::value<T0>(&v1) > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(v1, arg0.treasury);
        } else {
            0x2::coin::destroy_zero<T0>(v1);
        };
        if (0x2::coin::value<T0>(&v2) > 0) {
            0x2::coin_registry::burn<T0>(arg1, v2);
        } else {
            0x2::coin::destroy_zero<T0>(v2);
        };
        0x2::balance::join<T0>(&mut arg0.pot, 0x2::coin::into_balance<T0>(arg4));
    }

    public fun card_price<T0>(arg0: &House<T0>, arg1: 0x2::object::ID) : u64 {
        price(&arg0.cards, arg1)
    }

    public fun create<T0, T1: drop>(arg0: &0x1fbcc2f95306b6db869466c8b2c1461d5102b158584cced9036ee758c4b8cfce::community::CommunityPool<T0>, arg1: u64, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg3) == 0x1fbcc2f95306b6db869466c8b2c1461d5102b158584cced9036ee758c4b8cfce::community::treasury<T0>(arg0), 0);
        open<T0, T1>(arg1, arg2, arg3);
    }

    public fun deposit<T0>(arg0: &mut House<T0>, arg1: 0x2::coin::Coin<T0>) {
        0x2::balance::join<T0>(&mut arg0.pot, 0x2::coin::into_balance<T0>(arg1));
    }

    fun open<T0, T1: drop>(arg0: u64, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(arg0 + arg1 <= 10000, 1);
        let v0 = House<T0>{
            id           : 0x2::object::new(arg2),
            treasury     : 0x2::tx_context::sender(arg2),
            game         : 0x1::type_name::with_original_ids<T1>(),
            treasury_bps : arg0,
            burn_bps     : arg1,
            pot          : 0x2::balance::zero<T0>(),
            packs        : 0x2::vec_map::empty<0x2::object::ID, u64>(),
            cards        : 0x2::vec_map::empty<0x2::object::ID, u64>(),
        };
        0x2::transfer::share_object<House<T0>>(v0);
    }

    public fun pack_price<T0>(arg0: &House<T0>, arg1: 0x2::object::ID) : u64 {
        price(&arg0.packs, arg1)
    }

    public fun pot<T0>(arg0: &House<T0>) : u64 {
        0x2::balance::value<T0>(&arg0.pot)
    }

    fun price(arg0: &0x2::vec_map::VecMap<0x2::object::ID, u64>, arg1: 0x2::object::ID) : u64 {
        assert!(0x2::vec_map::contains<0x2::object::ID, u64>(arg0, &arg1), 2);
        *0x2::vec_map::get<0x2::object::ID, u64>(arg0, &arg1)
    }

    public fun sell<T0, T1: drop>(arg0: &mut House<T0>, arg1: T1, arg2: 0x2::object::ID, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        assert!(arg0.game == 0x1::type_name::with_original_ids<T1>(), 4);
        let v0 = price(&arg0.cards, arg2);
        assert!(0x2::balance::value<T0>(&arg0.pot) >= v0, 5);
        0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg0.pot, v0), arg3)
    }

    fun set(arg0: &mut 0x2::vec_map::VecMap<0x2::object::ID, u64>, arg1: 0x2::object::ID, arg2: u64) {
        if (0x2::vec_map::contains<0x2::object::ID, u64>(arg0, &arg1)) {
            let (_, _) = 0x2::vec_map::remove<0x2::object::ID, u64>(arg0, &arg1);
        };
        if (arg2 > 0) {
            0x2::vec_map::insert<0x2::object::ID, u64>(arg0, arg1, arg2);
        };
    }

    public fun set_card_price<T0>(arg0: &mut House<T0>, arg1: 0x2::object::ID, arg2: u64, arg3: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg3) == arg0.treasury, 0);
        let v0 = &mut arg0.cards;
        set(v0, arg1, arg2);
    }

    public fun set_pack_price<T0>(arg0: &mut House<T0>, arg1: 0x2::object::ID, arg2: u64, arg3: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg3) == arg0.treasury, 0);
        let v0 = &mut arg0.packs;
        set(v0, arg1, arg2);
    }

    public fun withdraw<T0>(arg0: &mut House<T0>, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        assert!(0x2::tx_context::sender(arg2) == arg0.treasury, 0);
        0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg0.pot, arg1), arg2)
    }

    // decompiled from Move bytecode v7
}

