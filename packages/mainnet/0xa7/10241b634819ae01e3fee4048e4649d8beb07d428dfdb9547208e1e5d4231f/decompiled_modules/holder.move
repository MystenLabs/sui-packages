module 0xa710241b634819ae01e3fee4048e4649d8beb07d428dfdb9547208e1e5d4231f::holder {
    struct Holder has key {
        id: 0x2::object::UID,
        owner: address,
    }

    public fun collect_sui(arg0: &mut Holder, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg2) == arg0.owner, 1);
        assert!(arg1 > 0, 2);
        0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::redeem_funds<0x2::sui::SUI>(0x2::balance::withdraw_funds_from_object<0x2::sui::SUI>(&mut arg0.id, arg1), arg2), arg0.owner);
    }

    public fun create(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = Holder{
            id    : 0x2::object::new(arg0),
            owner : 0x2::tx_context::sender(arg0),
        };
        0x2::transfer::share_object<Holder>(v0);
    }

    public fun take<T0>(arg0: &mut Holder, arg1: 0x2::transfer::Receiving<0x2::coin::Coin<T0>>, arg2: &0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        assert!(0x2::tx_context::sender(arg2) == arg0.owner, 1);
        0x2::transfer::public_receive<0x2::coin::Coin<T0>>(&mut arg0.id, arg1)
    }

    // decompiled from Move bytecode v7
}

