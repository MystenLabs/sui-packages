module 0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::payment {
    struct PaymentMade has copy, drop {
        challenge_id: vector<u8>,
        payer: address,
        recipient: address,
        amount: u64,
        coin_type: 0x1::ascii::String,
    }

    public fun settle<T0>(arg0: &0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::ExclusionDirectory, arg1: &mut 0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::RecipientRegistry, arg2: 0x2::coin::Coin<T0>, arg3: address, arg4: vector<u8>, arg5: u64, arg6: u64, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        assert!(arg3 != @0x0, 5);
        assert!(arg5 >= 100, 4);
        0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::claim(arg0, arg1, arg3, 0x1::hash::sha2_256(arg4), arg5, 0x1::ascii::into_bytes(0x1::type_name::into_string(0x1::type_name::with_defining_ids<T0>())), arg6, arg7);
        settle_inner<T0>(arg2, arg3, arg4, arg5, arg8);
    }

    public fun settle_direct_to_refund_vault<T0>(arg0: &0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::ExclusionDirectory, arg1: &mut 0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::RecipientRegistry, arg2: 0x2::coin::Coin<T0>, arg3: address, arg4: vector<u8>, arg5: u64, arg6: u64, arg7: &0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::refund_vault::RefundConfig, arg8: u64, arg9: &0x2::clock::Clock, arg10: u64, arg11: u64, arg12: vector<u8>, arg13: address, arg14: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        let v0 = 0x1::vector::length<u8>(&arg4);
        assert!(v0 > 0 && v0 <= 128, 2);
        assert!(0x2::tx_context::sender(arg14) == arg13, 3);
        let v1 = 0x2::coin::value<T0>(&arg2);
        assert!(v1 == arg5, 1);
        assert!(v1 >= 100, 4);
        let (v2, v3) = 0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::refund_vault::deadlines_from_windows(arg9, arg10, arg11);
        let v4 = 0x2::tx_context::sender(arg14);
        0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::refund_vault::create_vault_derived<T0, 0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::VaultKey>(0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::registry_uid_mut(arg1), 0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::offer_exclusion::claim_for_vault(arg0, arg1, arg3, 0x1::hash::sha2_256(arg4), v1, 0x1::ascii::into_bytes(0x1::type_name::into_string(0x1::type_name::with_defining_ids<T0>())), arg8, arg9), arg7, arg2, 0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::refund_vault::compute_payment_key(arg6, 0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::refund_vault::package_id(), b"direct", arg4, v4, arg12), v4, arg3, arg6, v2, v3, 0x7a7f42731c1013e67695c258a25a9fe4152a001c4c98d5fe141c30974387e90e::refund_vault::config_arbiter_pubkey(arg7))
    }

    fun settle_inner<T0>(arg0: 0x2::coin::Coin<T0>, arg1: address, arg2: vector<u8>, arg3: u64, arg4: &0x2::tx_context::TxContext) {
        let v0 = 0x1::vector::length<u8>(&arg2);
        assert!(v0 > 0 && v0 <= 128, 2);
        let v1 = 0x2::coin::value<T0>(&arg0);
        assert!(v1 == arg3, 1);
        let v2 = PaymentMade{
            challenge_id : arg2,
            payer        : 0x2::tx_context::sender(arg4),
            recipient    : arg1,
            amount       : v1,
            coin_type    : 0x1::type_name::into_string(0x1::type_name::with_defining_ids<T0>()),
        };
        0x2::event::emit<PaymentMade>(v2);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(arg0, arg1);
    }

    // decompiled from Move bytecode v7
}

