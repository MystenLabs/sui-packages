module 0x9954ebbadb24475085c045b53e908c92ec781b4a224b7ee0e0c1c1cd72b3e51f::record_sale_allowance {
    struct RecordPurchasedEvent<phantom T0> has copy, drop {
        allowance_id: 0x2::object::ID,
        record_id: 0x2::object::ID,
        pressing_id: 0x2::object::ID,
        recipient: address,
        price: u64,
        reference: vector<u8>,
    }

    public fun issue<T0>(arg0: 0x2::allowance::AllowanceProposal<0x2::balance::Balance<T0>>, arg1: &mut 0x2::tx_context::TxContext) {
        0x2::allowance::issue<0x2::balance::Balance<T0>, 0x9954ebbadb24475085c045b53e908c92ec781b4a224b7ee0e0c1c1cd72b3e51f::witness::Witness>(arg0, 0x2::allowance::settings_permit<0x9954ebbadb24475085c045b53e908c92ec781b4a224b7ee0e0c1c1cd72b3e51f::witness::Witness>(0x9954ebbadb24475085c045b53e908c92ec781b4a224b7ee0e0c1c1cd72b3e51f::witness::permit()), arg1);
    }

    public fun purchase<T0>(arg0: &mut 0x2::allowance::Allowance<0x2::balance::Balance<T0>>, arg1: &mut 0x6692d8f0576501fb35bca7ed15f978bb4ecf0cbf32ff3bbff535328cfa299d07::pressing::Pressing, arg2: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::release::Release, arg3: &0x779c31ddfbb43ec6097a5b50a677a49623456c9cbeb8e5c56f612c34ee3e1f1::release_license::ReleaseLicense, arg4: 0x2::allowance::AllowanceWithdrawal<0x2::balance::Balance<T0>>, arg5: address, arg6: vector<u8>, arg7: &mut 0x2::tx_context::TxContext) {
        assert!(0x1::vector::length<u8>(&arg6) <= 32, 0);
        let v0 = 0x2::allowance::app_balance_spend<T0, 0x9954ebbadb24475085c045b53e908c92ec781b4a224b7ee0e0c1c1cd72b3e51f::witness::Witness>(arg0, 0x2::allowance::spend_permit<0x9954ebbadb24475085c045b53e908c92ec781b4a224b7ee0e0c1c1cd72b3e51f::witness::Witness>(0x9954ebbadb24475085c045b53e908c92ec781b4a224b7ee0e0c1c1cd72b3e51f::witness::permit()), arg4, 0x2::clock::borrow(), arg7);
        let v1 = 0xa8e642eab01619308ea2d53e5becb3b0788da960ed0e431c37b86b61668de9f0::sale::purchase<T0>(arg1, arg2, arg3, v0);
        let v2 = RecordPurchasedEvent<T0>{
            allowance_id : 0x2::object::id<0x2::allowance::Allowance<0x2::balance::Balance<T0>>>(arg0),
            record_id    : 0x2::object::id<0x6692d8f0576501fb35bca7ed15f978bb4ecf0cbf32ff3bbff535328cfa299d07::record::Record>(&v1),
            pressing_id  : 0x2::object::id<0x6692d8f0576501fb35bca7ed15f978bb4ecf0cbf32ff3bbff535328cfa299d07::pressing::Pressing>(arg1),
            recipient    : arg5,
            price        : 0x2::balance::value<T0>(&v0),
            reference    : arg6,
        };
        0x2::event::emit<RecordPurchasedEvent<T0>>(v2);
        0x2::transfer::public_transfer<0x6692d8f0576501fb35bca7ed15f978bb4ecf0cbf32ff3bbff535328cfa299d07::record::Record>(v1, arg5);
    }

    // decompiled from Move bytecode v7
}

