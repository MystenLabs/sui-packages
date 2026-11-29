module 0x3622a76efc6f1f3307ac0562424ea7bcf5de7a154d83ba74300a3743590595c6::record_sale_allowance {
    struct RecordPurchasedEvent<phantom T0> has copy, drop {
        allowance_id: 0x2::object::ID,
        record_id: 0x2::object::ID,
        pressing_id: 0x2::object::ID,
        recipient: address,
        price: u64,
        reference: vector<u8>,
    }

    public fun issue<T0>(arg0: 0x2::allowance::AllowanceProposal<0x2::balance::Balance<T0>>, arg1: &mut 0x2::tx_context::TxContext) {
        0x2::allowance::issue<0x2::balance::Balance<T0>, 0x3622a76efc6f1f3307ac0562424ea7bcf5de7a154d83ba74300a3743590595c6::witness::Witness>(arg0, 0x2::allowance::settings_permit<0x3622a76efc6f1f3307ac0562424ea7bcf5de7a154d83ba74300a3743590595c6::witness::Witness>(0x3622a76efc6f1f3307ac0562424ea7bcf5de7a154d83ba74300a3743590595c6::witness::permit()), arg1);
    }

    public fun purchase<T0>(arg0: &mut 0x2::allowance::Allowance<0x2::balance::Balance<T0>>, arg1: &mut 0x428736685cb8dc84f9564f8293fc2868a4ab98c5d7222fde16b41e24587b0eb7::pressing::Pressing, arg2: &0xd958fc04212d0be5c92fd89964e6d2fa1065be489b19eaf7668f77ca46c6dba::release::Release, arg3: &0x73c189fe3357bfd3eede39c646a2bcc277362708f3e8e209f1fcca9be748d42e::release_license::ReleaseLicense, arg4: 0x2::allowance::AllowanceWithdrawal<0x2::balance::Balance<T0>>, arg5: address, arg6: vector<u8>, arg7: &mut 0x2::tx_context::TxContext) {
        assert!(0x1::vector::length<u8>(&arg6) <= 32, 0);
        let v0 = 0x2::allowance::app_balance_spend<T0, 0x3622a76efc6f1f3307ac0562424ea7bcf5de7a154d83ba74300a3743590595c6::witness::Witness>(arg0, 0x2::allowance::spend_permit<0x3622a76efc6f1f3307ac0562424ea7bcf5de7a154d83ba74300a3743590595c6::witness::Witness>(0x3622a76efc6f1f3307ac0562424ea7bcf5de7a154d83ba74300a3743590595c6::witness::permit()), arg4, 0x2::clock::borrow(), arg7);
        let v1 = 0x3cf0c41eb1b47a75afddfdeef3e740e1dca17ed4a674ada62e909eaed144a982::sale::purchase<T0>(arg1, arg2, arg3, v0);
        let v2 = RecordPurchasedEvent<T0>{
            allowance_id : 0x2::object::id<0x2::allowance::Allowance<0x2::balance::Balance<T0>>>(arg0),
            record_id    : 0x2::object::id<0x428736685cb8dc84f9564f8293fc2868a4ab98c5d7222fde16b41e24587b0eb7::record::Record>(&v1),
            pressing_id  : 0x2::object::id<0x428736685cb8dc84f9564f8293fc2868a4ab98c5d7222fde16b41e24587b0eb7::pressing::Pressing>(arg1),
            recipient    : arg5,
            price        : 0x2::balance::value<T0>(&v0),
            reference    : arg6,
        };
        0x2::event::emit<RecordPurchasedEvent<T0>>(v2);
        0x2::transfer::public_transfer<0x428736685cb8dc84f9564f8293fc2868a4ab98c5d7222fde16b41e24587b0eb7::record::Record>(v1, arg5);
    }

    // decompiled from Move bytecode v7
}

