module 0x7bcaf7667b7a2b6651e3940634326afff55a6774131e15cb4e8c8d1123dd2520::royalty_rule {
    struct Rule has drop {
        dummy_field: bool,
    }

    struct Config has drop, store {
        dummy_field: bool,
    }

    public fun add(arg0: &mut 0x2::transfer_policy::TransferPolicy<0x7bcaf7667b7a2b6651e3940634326afff55a6774131e15cb4e8c8d1123dd2520::collection::IWalletNft>, arg1: &0x2::transfer_policy::TransferPolicyCap<0x7bcaf7667b7a2b6651e3940634326afff55a6774131e15cb4e8c8d1123dd2520::collection::IWalletNft>) {
        let v0 = Rule{dummy_field: false};
        let v1 = Config{dummy_field: false};
        0x2::transfer_policy::add_rule<0x7bcaf7667b7a2b6651e3940634326afff55a6774131e15cb4e8c8d1123dd2520::collection::IWalletNft, Rule, Config>(v0, arg0, arg1, v1);
    }

    public fun fee_amount(arg0: u64, arg1: u16) : u64 {
        if (arg1 == 0 || arg0 == 0) {
            return 0
        };
        ((((arg0 as u128) * (arg1 as u128) + 9999) / 10000) as u64)
    }

    public fun pay(arg0: &0x7bcaf7667b7a2b6651e3940634326afff55a6774131e15cb4e8c8d1123dd2520::collection::IWalletNft, arg1: &mut 0x2::transfer_policy::TransferRequest<0x7bcaf7667b7a2b6651e3940634326afff55a6774131e15cb4e8c8d1123dd2520::collection::IWalletNft>, arg2: &mut 0x7bcaf7667b7a2b6651e3940634326afff55a6774131e15cb4e8c8d1123dd2520::collection::NftCollection, arg3: 0x2::coin::Coin<0x2::sui::SUI>) {
        assert!(0x2::object::id<0x7bcaf7667b7a2b6651e3940634326afff55a6774131e15cb4e8c8d1123dd2520::collection::IWalletNft>(arg0) == 0x2::transfer_policy::item<0x7bcaf7667b7a2b6651e3940634326afff55a6774131e15cb4e8c8d1123dd2520::collection::IWalletNft>(arg1), 101);
        assert!(0x7bcaf7667b7a2b6651e3940634326afff55a6774131e15cb4e8c8d1123dd2520::collection::collection_id(arg0) == 0x2::object::id<0x7bcaf7667b7a2b6651e3940634326afff55a6774131e15cb4e8c8d1123dd2520::collection::NftCollection>(arg2), 102);
        let v0 = 0x2::transfer_policy::paid<0x7bcaf7667b7a2b6651e3940634326afff55a6774131e15cb4e8c8d1123dd2520::collection::IWalletNft>(arg1);
        let v1 = (0x7bcaf7667b7a2b6651e3940634326afff55a6774131e15cb4e8c8d1123dd2520::collection::royalty_bps(arg2) as u128);
        let v2 = if (v1 == 0 || v0 == 0) {
            0
        } else {
            ((((v0 as u128) * v1 + 9999) / 10000) as u64)
        };
        assert!(0x2::coin::value<0x2::sui::SUI>(&arg3) >= v2, 100);
        0x7bcaf7667b7a2b6651e3940634326afff55a6774131e15cb4e8c8d1123dd2520::collection::deposit_royalty(arg2, arg3);
        let v3 = Rule{dummy_field: false};
        0x2::transfer_policy::add_receipt<0x7bcaf7667b7a2b6651e3940634326afff55a6774131e15cb4e8c8d1123dd2520::collection::IWalletNft, Rule>(v3, arg1);
    }

    // decompiled from Move bytecode v7
}

