module 0x5349952254b7d4247a3eff41ebd2cc406386e21c4c3f085e5cb6a50bab39043e::direct_rule {
    struct DirectRule has drop {
        dummy_field: bool,
    }

    public fun consume_deposit_direct<T0>(arg0: &mut 0x5349952254b7d4247a3eff41ebd2cc406386e21c4c3f085e5cb6a50bab39043e::account::AccountRegistry, arg1: 0x5349952254b7d4247a3eff41ebd2cc406386e21c4c3f085e5cb6a50bab39043e::account::DepositRequest<T0>) {
        let (v0, v1, _) = 0x5349952254b7d4247a3eff41ebd2cc406386e21c4c3f085e5cb6a50bab39043e::account::consume_deposit<T0, DirectRule>(arg0, arg1, witness());
        0x5349952254b7d4247a3eff41ebd2cc406386e21c4c3f085e5cb6a50bab39043e::account::put<T0, DirectRule>(arg0, v0, v1, witness());
    }

    public fun consume_withdraw_direct<T0>(arg0: &mut 0x5349952254b7d4247a3eff41ebd2cc406386e21c4c3f085e5cb6a50bab39043e::account::AccountRegistry, arg1: 0x5349952254b7d4247a3eff41ebd2cc406386e21c4c3f085e5cb6a50bab39043e::account::WithdrawRequest<T0>) {
        let (_, v1, v2, _) = 0x5349952254b7d4247a3eff41ebd2cc406386e21c4c3f085e5cb6a50bab39043e::account::consume_withdraw<T0, DirectRule>(arg0, arg1, witness());
        0x2::balance::send_funds<T0>(v1, v2);
    }

    public(friend) fun witness() : DirectRule {
        DirectRule{dummy_field: false}
    }

    // decompiled from Move bytecode v7
}

