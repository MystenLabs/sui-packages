module 0xdd3d0739c839f9fd78880656222778e5d7bfc6590df6461ac1a9c1ea9890bf53::allowance {
    struct Allowance<phantom T0> has key {
        id: 0x2::object::UID,
        owner: address,
        agent: address,
        funds: 0x2::balance::Balance<T0>,
        cap_per_epoch: u64,
        spent_this_epoch: u64,
        epoch: u64,
        revoked: bool,
    }

    struct Paid has copy, drop {
        allowance: 0x2::object::ID,
        recipient: address,
        amount: u64,
        spent_this_epoch: u64,
    }

    struct Revoked has copy, drop {
        allowance: 0x2::object::ID,
        returned: u64,
    }

    public fun create<T0>(arg0: 0x2::coin::Coin<T0>, arg1: address, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) {
        let v0 = Allowance<T0>{
            id               : 0x2::object::new(arg3),
            owner            : 0x2::tx_context::sender(arg3),
            agent            : arg1,
            funds            : 0x2::coin::into_balance<T0>(arg0),
            cap_per_epoch    : arg2,
            spent_this_epoch : 0,
            epoch            : 0x2::tx_context::epoch(arg3),
            revoked          : false,
        };
        0x2::transfer::share_object<Allowance<T0>>(v0);
    }

    public fun pay<T0>(arg0: &mut Allowance<T0>, arg1: u64, arg2: address, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg3) == arg0.agent, 1);
        assert!(!arg0.revoked, 4);
        let v0 = 0x2::tx_context::epoch(arg3);
        if (v0 != arg0.epoch) {
            arg0.epoch = v0;
            arg0.spent_this_epoch = 0;
        };
        assert!(arg0.spent_this_epoch + arg1 <= arg0.cap_per_epoch, 2);
        arg0.spent_this_epoch = arg0.spent_this_epoch + arg1;
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::take<T0>(&mut arg0.funds, arg1, arg3), arg2);
        let v1 = Paid{
            allowance        : 0x2::object::id<Allowance<T0>>(arg0),
            recipient        : arg2,
            amount           : arg1,
            spent_this_epoch : arg0.spent_this_epoch,
        };
        0x2::event::emit<Paid>(v1);
    }

    public fun remaining<T0>(arg0: &Allowance<T0>) : u64 {
        0x2::balance::value<T0>(&arg0.funds)
    }

    public fun revoke<T0>(arg0: &mut Allowance<T0>, arg1: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg1) == arg0.owner, 3);
        arg0.revoked = true;
        let v0 = 0x2::balance::value<T0>(&arg0.funds);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::take<T0>(&mut arg0.funds, v0, arg1), arg0.owner);
        let v1 = Revoked{
            allowance : 0x2::object::id<Allowance<T0>>(arg0),
            returned  : v0,
        };
        0x2::event::emit<Revoked>(v1);
    }

    public fun spent_this_epoch<T0>(arg0: &Allowance<T0>) : u64 {
        arg0.spent_this_epoch
    }

    // decompiled from Move bytecode v7
}

