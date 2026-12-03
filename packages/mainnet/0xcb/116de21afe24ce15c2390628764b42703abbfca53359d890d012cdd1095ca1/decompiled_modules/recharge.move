module 0xcb116de21afe24ce15c2390628764b42703abbfca53359d890d012cdd1095ca1::recharge {
    struct DepositEvent has copy, drop {
        sender: address,
        account: address,
        coin_type: 0x1::type_name::TypeName,
        deposit_amount: u64,
        is_inner: bool,
    }

    public fun emit_fake<T0>(arg0: address, arg1: u64, arg2: bool, arg3: &mut 0x2::tx_context::TxContext) {
        let v0 = DepositEvent{
            sender         : 0x2::tx_context::sender(arg3),
            account        : arg0,
            coin_type      : 0x1::type_name::get<T0>(),
            deposit_amount : arg1,
            is_inner       : arg2,
        };
        0x2::event::emit<DepositEvent>(v0);
    }

    // decompiled from Move bytecode v7
}

