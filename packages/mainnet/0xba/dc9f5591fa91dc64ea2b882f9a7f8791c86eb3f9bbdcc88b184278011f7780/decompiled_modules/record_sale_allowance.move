module 0xbadc9f5591fa91dc64ea2b882f9a7f8791c86eb3f9bbdcc88b184278011f7780::record_sale_allowance {
    struct RecordPurchasedEvent<phantom T0> has copy, drop {
        allowance_id: 0x2::object::ID,
        record_id: 0x2::object::ID,
        pressing_id: 0x2::object::ID,
        recipient: address,
        price: u64,
        reference: vector<u8>,
    }

    public fun issue<T0>(arg0: 0x2::allowance::AllowanceProposal<0x2::balance::Balance<T0>>, arg1: &mut 0x2::tx_context::TxContext) {
        0x2::allowance::issue<0x2::balance::Balance<T0>, 0xbadc9f5591fa91dc64ea2b882f9a7f8791c86eb3f9bbdcc88b184278011f7780::witness::Witness>(arg0, 0x2::allowance::settings_permit<0xbadc9f5591fa91dc64ea2b882f9a7f8791c86eb3f9bbdcc88b184278011f7780::witness::Witness>(0xbadc9f5591fa91dc64ea2b882f9a7f8791c86eb3f9bbdcc88b184278011f7780::witness::permit()), arg1);
    }

    public fun purchase<T0>(arg0: &mut 0x2::allowance::Allowance<0x2::balance::Balance<T0>>, arg1: &mut 0x4b96fe3442f2f6c4ddde773cbc4768e045e36ec40b024d82cd19b06e083ac188::pressing::Pressing, arg2: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::release::Release, arg3: &0x3bcd064395b62c813290bca771571191b97622abc218f9f1ea0bf5bf9369fc03::release_license::ReleaseLicense, arg4: 0x2::allowance::AllowanceWithdrawal<0x2::balance::Balance<T0>>, arg5: address, arg6: vector<u8>, arg7: &mut 0x2::tx_context::TxContext) {
        assert!(0x1::vector::length<u8>(&arg6) <= 32, 0);
        let v0 = 0x2::allowance::app_balance_spend<T0, 0xbadc9f5591fa91dc64ea2b882f9a7f8791c86eb3f9bbdcc88b184278011f7780::witness::Witness>(arg0, 0x2::allowance::spend_permit<0xbadc9f5591fa91dc64ea2b882f9a7f8791c86eb3f9bbdcc88b184278011f7780::witness::Witness>(0xbadc9f5591fa91dc64ea2b882f9a7f8791c86eb3f9bbdcc88b184278011f7780::witness::permit()), arg4, 0x2::clock::borrow(), arg7);
        let v1 = 0x85ffe7aa7a79fe52446a25cf7d6ad6b0c6a0b4c46b81f895513dfb545a887ee::sale::purchase<T0>(arg1, arg2, arg3, v0);
        let v2 = RecordPurchasedEvent<T0>{
            allowance_id : 0x2::object::id<0x2::allowance::Allowance<0x2::balance::Balance<T0>>>(arg0),
            record_id    : 0x2::object::id<0x4b96fe3442f2f6c4ddde773cbc4768e045e36ec40b024d82cd19b06e083ac188::record::Record>(&v1),
            pressing_id  : 0x2::object::id<0x4b96fe3442f2f6c4ddde773cbc4768e045e36ec40b024d82cd19b06e083ac188::pressing::Pressing>(arg1),
            recipient    : arg5,
            price        : 0x2::balance::value<T0>(&v0),
            reference    : arg6,
        };
        0x2::event::emit<RecordPurchasedEvent<T0>>(v2);
        0x2::transfer::public_transfer<0x4b96fe3442f2f6c4ddde773cbc4768e045e36ec40b024d82cd19b06e083ac188::record::Record>(v1, arg5);
    }

    // decompiled from Move bytecode v7
}

