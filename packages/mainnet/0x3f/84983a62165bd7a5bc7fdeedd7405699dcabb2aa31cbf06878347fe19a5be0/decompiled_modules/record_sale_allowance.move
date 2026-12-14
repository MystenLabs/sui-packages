module 0x3f84983a62165bd7a5bc7fdeedd7405699dcabb2aa31cbf06878347fe19a5be0::record_sale_allowance {
    struct RecordPurchasedEvent<phantom T0> has copy, drop {
        allowance_id: 0x2::object::ID,
        record_id: 0x2::object::ID,
        pressing_id: 0x2::object::ID,
        recipient: address,
        price: u64,
        reference: vector<u8>,
    }

    public fun issue<T0>(arg0: 0x2::allowance::AllowanceProposal<0x2::balance::Balance<T0>>, arg1: &mut 0x2::tx_context::TxContext) {
        0x2::allowance::issue<0x2::balance::Balance<T0>, 0x3f84983a62165bd7a5bc7fdeedd7405699dcabb2aa31cbf06878347fe19a5be0::witness::Witness>(arg0, 0x2::allowance::settings_permit<0x3f84983a62165bd7a5bc7fdeedd7405699dcabb2aa31cbf06878347fe19a5be0::witness::Witness>(0x3f84983a62165bd7a5bc7fdeedd7405699dcabb2aa31cbf06878347fe19a5be0::witness::permit()), arg1);
    }

    public fun purchase<T0>(arg0: &mut 0x2::allowance::Allowance<0x2::balance::Balance<T0>>, arg1: &mut 0x2182822572dd76f40703c7d374ac1f70d8519b2d506b88363067b7d2a4851b82::pressing::Pressing, arg2: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::release::Release, arg3: &0xb94ee2f2c52203c1f9d80efe5273d23b3fc41574054e97c5dc9ac24f85807c0d::release_license::ReleaseLicense, arg4: 0x2::allowance::AllowanceWithdrawal<0x2::balance::Balance<T0>>, arg5: address, arg6: vector<u8>, arg7: &mut 0x2::tx_context::TxContext) {
        assert!(0x1::vector::length<u8>(&arg6) <= 32, 0);
        let v0 = 0x2::allowance::app_balance_spend<T0, 0x3f84983a62165bd7a5bc7fdeedd7405699dcabb2aa31cbf06878347fe19a5be0::witness::Witness>(arg0, 0x2::allowance::spend_permit<0x3f84983a62165bd7a5bc7fdeedd7405699dcabb2aa31cbf06878347fe19a5be0::witness::Witness>(0x3f84983a62165bd7a5bc7fdeedd7405699dcabb2aa31cbf06878347fe19a5be0::witness::permit()), arg4, 0x2::clock::borrow(), arg7);
        let v1 = 0x8bead89ccfcc62b5d80764f329cd040e16005d6e5b8fccffa40d952116561c1::sale::purchase<T0>(arg1, arg2, arg3, v0);
        let v2 = RecordPurchasedEvent<T0>{
            allowance_id : 0x2::object::id<0x2::allowance::Allowance<0x2::balance::Balance<T0>>>(arg0),
            record_id    : 0x2::object::id<0x2182822572dd76f40703c7d374ac1f70d8519b2d506b88363067b7d2a4851b82::record::Record>(&v1),
            pressing_id  : 0x2::object::id<0x2182822572dd76f40703c7d374ac1f70d8519b2d506b88363067b7d2a4851b82::pressing::Pressing>(arg1),
            recipient    : arg5,
            price        : 0x2::balance::value<T0>(&v0),
            reference    : arg6,
        };
        0x2::event::emit<RecordPurchasedEvent<T0>>(v2);
        0x2::transfer::public_transfer<0x2182822572dd76f40703c7d374ac1f70d8519b2d506b88363067b7d2a4851b82::record::Record>(v1, arg5);
    }

    // decompiled from Move bytecode v7
}

