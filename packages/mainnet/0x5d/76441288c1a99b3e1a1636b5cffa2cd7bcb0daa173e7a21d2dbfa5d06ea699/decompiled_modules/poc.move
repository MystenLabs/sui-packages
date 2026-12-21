module 0x5d76441288c1a99b3e1a1636b5cffa2cd7bcb0daa173e7a21d2dbfa5d06ea699::poc {
    public fun forge_result(arg0: &0xf2ab9aa60c5e879675351a1a89f47131de9dea7cc927327dd0e7282e295c7f5e::aggregator::PriceAggregator<0x2::sui::SUI>, arg1: 0x50a859ff33f5d82bc131f21b8a544a1e48cd61c88652f65c5ce7c6a6b091f98::supra_rule::SupraRule, arg2: u64) : 0xf2ab9aa60c5e879675351a1a89f47131de9dea7cc927327dd0e7282e295c7f5e::result::PriceResult<0x2::sui::SUI> {
        let v0 = 0xf2ab9aa60c5e879675351a1a89f47131de9dea7cc927327dd0e7282e295c7f5e::collector::new<0x2::sui::SUI>();
        0xf2ab9aa60c5e879675351a1a89f47131de9dea7cc927327dd0e7282e295c7f5e::collector::collect<0x2::sui::SUI, 0x50a859ff33f5d82bc131f21b8a544a1e48cd61c88652f65c5ce7c6a6b091f98::supra_rule::SupraRule>(&mut v0, arg1, 0x1::option::some<0x665188033384920a5bb5dcfb2ef21f54b4568d08b431718b97e02e5c184b92cc::float::Float>(0x665188033384920a5bb5dcfb2ef21f54b4568d08b431718b97e02e5c184b92cc::float::from(arg2)));
        0xf2ab9aa60c5e879675351a1a89f47131de9dea7cc927327dd0e7282e295c7f5e::aggregator::aggregate<0x2::sui::SUI>(arg0, v0)
    }

    public fun forge_sui(arg0: &0xf2ab9aa60c5e879675351a1a89f47131de9dea7cc927327dd0e7282e295c7f5e::aggregator::PriceAggregator<0x2::sui::SUI>, arg1: 0x50a859ff33f5d82bc131f21b8a544a1e48cd61c88652f65c5ce7c6a6b091f98::supra_rule::SupraRule, arg2: u64) : u128 {
        let v0 = forge_result(arg0, arg1, arg2);
        0x665188033384920a5bb5dcfb2ef21f54b4568d08b431718b97e02e5c184b92cc::float::to_scaled_val(0xf2ab9aa60c5e879675351a1a89f47131de9dea7cc927327dd0e7282e295c7f5e::result::aggregated_price<0x2::sui::SUI>(&v0))
    }

    // decompiled from Move bytecode v7
}

