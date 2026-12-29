module 0x8714d3f04af9d083a818a3adad36309d2fe97d9dffd37954b112ef96e783b203::rrt {
    struct RRT has drop {
        dummy_field: bool,
    }

    fun init(arg0: RRT, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin::create_currency<RRT>(arg0, 6, b"RRT", b"Rewards Rebate Test (no value)", b"Test coin without any value. Used only to test rebate payouts.", 0x1::option::none<0x2::url::Url>(), arg1);
        0x2::transfer::public_freeze_object<0x2::coin::CoinMetadata<RRT>>(v1);
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<RRT>>(v0, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

