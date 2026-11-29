module 0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::ddeoktest {
    struct DDEOKTEST has drop {
        dummy_field: bool,
    }

    struct Started has copy, drop {
        start_ms: u64,
    }

    public fun dex_allocation() : u64 {
        259099000000000
    }

    fun init(arg0: DDEOKTEST, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin_registry::new_currency_with_otw<DDEOKTEST>(arg0, 9, 0x1::string::utf8(b"DDEOKTEST"), 0x1::string::utf8(b"DDEOKTEST (worthless rehearsal coin)"), 0x1::string::utf8(b"Worthless test coin for the NHMH DDEOK mainnet rehearsal. No value. Not DDEOK."), 0x1::string::utf8(b""), arg1);
        let v2 = v1;
        let v3 = v0;
        let v4 = 0x2::coin::mint_balance<DDEOKTEST>(&mut v2, 5181980000000000);
        0x2::coin_registry::make_supply_burn_only_init<DDEOKTEST>(&mut v3, v2);
        assert!(0x2::balance::value<DDEOKTEST>(&v4) == 259099000000000, 13906834453516845066);
        let v5 = 0x2::tx_context::sender(arg1);
        0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::emission::create_and_share<DDEOKTEST>(0x2::balance::split<DDEOKTEST>(&mut v4, 4404683000000000), arg1);
        0x2::transfer::public_transfer<0x2::coin::Coin<DDEOKTEST>>(0x2::coin::from_balance<DDEOKTEST>(v4, arg1), v5);
        0x2::transfer::public_transfer<0x2::coin_registry::MetadataCap<DDEOKTEST>>(0x2::coin_registry::finalize<DDEOKTEST>(v3, arg1), v5);
        0x2::transfer::public_transfer<0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::vesting::VestingCap>(0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::vesting::create_and_share<DDEOKTEST, 0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::vesting::Team>(0x2::balance::split<DDEOKTEST>(&mut v4, 259099000000000), 12, 36, 7197194444444, arg1), v5);
        0x2::transfer::public_transfer<0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::vesting::VestingCap>(0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::vesting::create_and_share<DDEOKTEST, 0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::vesting::Community>(0x2::balance::split<DDEOKTEST>(&mut v4, 259099000000000), 0, 48, 5397895833333, arg1), v5);
        0x2::transfer::public_transfer<0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::admin::AdminCap>(0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::admin::new(arg1), v5);
    }

    public fun start(arg0: &0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::admin::AdminCap, arg1: &mut 0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::emission::Emission<DDEOKTEST>, arg2: &mut 0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::vesting::Vesting<DDEOKTEST, 0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::vesting::Team>, arg3: &mut 0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::vesting::Vesting<DDEOKTEST, 0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::vesting::Community>, arg4: &0x2::clock::Clock) {
        let v0 = 0x2::clock::timestamp_ms(arg4);
        0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::emission::start<DDEOKTEST>(arg1, v0);
        0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::vesting::start<DDEOKTEST, 0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::vesting::Team>(arg2, v0);
        0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::vesting::start<DDEOKTEST, 0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::vesting::Community>(arg3, v0);
        let v1 = Started{start_ms: v0};
        0x2::event::emit<Started>(v1);
    }

    public fun total_supply() : u64 {
        5181980000000000
    }

    // decompiled from Move bytecode v7
}

