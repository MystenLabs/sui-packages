module 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::earnings {
    struct Withdrawn has copy, drop {
        purse: 0x2::object::ID,
        operator: address,
        coin: 0x1::type_name::TypeName,
        amount: u64,
        to: address,
    }

    public(friend) entry fun withdraw<T0>(arg0: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::earnings_purse::EarningsPurse, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg3: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::assert_current(arg1);
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::assert_current(arg2);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg3, arg5, arg6);
        assert!(v0 == 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::earnings_purse::operator(arg0), 1);
        let v1 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::operator(arg2, v0);
        let v2 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::operator_payout(&v1);
        assert!(v2 != @0x0, 2);
        assert!(!0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::is_passkey_account(arg3, v2) && !0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::has_passkey_binding(arg3, v2), 3);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::earnings_purse::take<T0>(arg0, arg1, arg4), arg6), v2);
        let v3 = Withdrawn{
            purse    : 0x2::object::id<0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::earnings_purse::EarningsPurse>(arg0),
            operator : v0,
            coin     : 0x1::type_name::with_defining_ids<T0>(),
            amount   : arg4,
            to       : v2,
        };
        0x2::event::emit_authenticated<Withdrawn>(v3);
    }

    // decompiled from Move bytecode v7
}

