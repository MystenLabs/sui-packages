module 0x2b88413bc1d2df3d9da044ce08bb7bed20f77d8eb5993cd34adf3d4ce802a6fb::gate_oracles {
    public fun assert_supra_pair_fresh(arg0: &0x5d8fbbf6f908a4af8c6d072669a462d53e03eb3c1d863bd0359dc818c69ea706::SupraSValueFeed::OracleHolder, arg1: u32, arg2: u64, arg3: &0x2::clock::Clock) {
        assert!(0x5d8fbbf6f908a4af8c6d072669a462d53e03eb3c1d863bd0359dc818c69ea706::SupraSValueFeed::is_pair_exist(arg0, arg1), 301);
        let (_, _, v2, _) = 0x5d8fbbf6f908a4af8c6d072669a462d53e03eb3c1d863bd0359dc818c69ea706::SupraSValueFeed::get_price(arg0, arg1);
        if (arg2 > 0) {
            assert!(0x2::clock::timestamp_ms(arg3) <= (v2 as u64) + arg2, 302);
        };
    }

    public fun push_stork_batch_evm(arg0: &mut 0xbc96aa8e79e0831131f00e7d9568fb40f283e6b96c2516dd99aa26b67459b60a::state::StorkState, arg1: vector<vector<u8>>, arg2: vector<u64>, arg3: vector<u128>, arg4: vector<bool>, arg5: vector<vector<u8>>, arg6: vector<vector<u8>>, arg7: vector<vector<u8>>, arg8: vector<vector<u8>>, arg9: vector<u8>, arg10: &mut 0x2::coin::Coin<0x2::sui::SUI>, arg11: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x1::vector::length<vector<u8>>(&arg1);
        if (v0 == 0) {
            return
        };
        let v1 = 0xbc96aa8e79e0831131f00e7d9568fb40f283e6b96c2516dd99aa26b67459b60a::state::get_total_fees_in_mist(arg0, v0);
        let v2 = if (v1 == 0) {
            0x2::coin::zero<0x2::sui::SUI>(arg11)
        } else {
            0x2::coin::split<0x2::sui::SUI>(arg10, v1, arg11)
        };
        0xbc96aa8e79e0831131f00e7d9568fb40f283e6b96c2516dd99aa26b67459b60a::stork::update_multiple_temporal_numeric_values_evm(arg0, 0xbc96aa8e79e0831131f00e7d9568fb40f283e6b96c2516dd99aa26b67459b60a::update_temporal_numeric_value_evm_input_vec::new(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9), v2, arg11);
    }

    public fun push_supra_oracle_proof(arg0: &0x3a75968d0951fc99e7b336b26088d0f6888efd691b9cf2ac61c3958cfaa6d41b::validator_v2::DkgState, arg1: &mut 0x5d8fbbf6f908a4af8c6d072669a462d53e03eb3c1d863bd0359dc818c69ea706::SupraSValueFeed::OracleHolder, arg2: &mut 0x5d8fbbf6f908a4af8c6d072669a462d53e03eb3c1d863bd0359dc818c69ea706::price_data_pull_v2::MerkleRootHash, arg3: &0x2::clock::Clock, arg4: vector<u8>, arg5: &mut 0x2::tx_context::TxContext) : u64 {
        let v0 = 0x5d8fbbf6f908a4af8c6d072669a462d53e03eb3c1d863bd0359dc818c69ea706::price_data_pull_v2::verify_oracle_proof(arg0, arg1, arg2, arg3, arg4, arg5);
        0x1::vector::length<0x5d8fbbf6f908a4af8c6d072669a462d53e03eb3c1d863bd0359dc818c69ea706::price_data_pull_v2::PriceData>(&v0)
    }

    public fun redeem_stork_fee_sip58(arg0: &0xbc96aa8e79e0831131f00e7d9568fb40f283e6b96c2516dd99aa26b67459b60a::state::StorkState, arg1: u64, arg2: 0x2::funds_accumulator::Withdrawal<0x2::balance::Balance<0x2::sui::SUI>>, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0x2::sui::SUI> {
        if (arg1 > 0 && 0xbc96aa8e79e0831131f00e7d9568fb40f283e6b96c2516dd99aa26b67459b60a::state::get_total_fees_in_mist(arg0, arg1) > 0) {
            0x2::coin::redeem_funds<0x2::sui::SUI>(arg2, arg3)
        } else {
            0x2::coin::zero<0x2::sui::SUI>(arg3)
        }
    }

    public fun verify_pyth_lazer_v1(arg0: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::state::State, arg1: &0x2::clock::Clock, arg2: vector<u8>) : 0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::update::Update {
        0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::pyth_lazer::parse_and_verify_le_ecdsa_update(arg0, arg1, arg2)
    }

    public fun verify_pyth_lazer_v2(arg0: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::state::State, arg1: &0x2::clock::Clock, arg2: vector<u8>) : 0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::update_v2::Update {
        0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::pyth_lazer::parse_and_verify_le_ecdsa_update_v2(arg0, arg1, arg2)
    }

    // decompiled from Move bytecode v7
}

