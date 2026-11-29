module 0x6351a5e35c3df5b2ff45955b194911b1306aa2ee738bbd37e0d918c54b3c51b::ddeoktst2 {
    struct DDEOKTST2 has drop {
        dummy_field: bool,
    }

    struct Started has copy, drop {
        start_ms: u64,
    }

    public fun dex_allocation() : u64 {
        259099000000000
    }

    fun init(arg0: DDEOKTST2, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin_registry::new_currency_with_otw<DDEOKTST2>(arg0, 9, 0x1::string::utf8(b"DDEOKTST2"), 0x1::string::utf8(b"DDEOKTST2 (worthless rehearsal coin)"), 0x1::string::utf8(b"Worthless test coin for the NHMH DDEOK mainnet rehearsal. No value. Not DDEOK."), 0x1::string::utf8(b""), arg1);
        let v2 = v1;
        let v3 = v0;
        let v4 = 0x2::coin::mint_balance<DDEOKTST2>(&mut v2, 5181980000000000);
        0x2::coin_registry::make_supply_burn_only_init<DDEOKTST2>(&mut v3, v2);
        assert!(0x2::balance::value<DDEOKTST2>(&v4) == 259099000000000, 13906834453516845066);
        let v5 = 0x2::tx_context::sender(arg1);
        0x6351a5e35c3df5b2ff45955b194911b1306aa2ee738bbd37e0d918c54b3c51b::emission::create_and_share<DDEOKTST2>(0x2::balance::split<DDEOKTST2>(&mut v4, 4404683000000000), arg1);
        0x2::transfer::public_transfer<0x2::coin::Coin<DDEOKTST2>>(0x2::coin::from_balance<DDEOKTST2>(v4, arg1), v5);
        0x2::transfer::public_transfer<0x2::coin_registry::MetadataCap<DDEOKTST2>>(0x2::coin_registry::finalize<DDEOKTST2>(v3, arg1), v5);
        0x2::transfer::public_transfer<0x6351a5e35c3df5b2ff45955b194911b1306aa2ee738bbd37e0d918c54b3c51b::vesting::VestingCap>(0x6351a5e35c3df5b2ff45955b194911b1306aa2ee738bbd37e0d918c54b3c51b::vesting::create_and_share<DDEOKTST2, 0x6351a5e35c3df5b2ff45955b194911b1306aa2ee738bbd37e0d918c54b3c51b::vesting::Team>(0x2::balance::split<DDEOKTST2>(&mut v4, 259099000000000), 12, 36, 7197194444444, arg1), v5);
        0x2::transfer::public_transfer<0x6351a5e35c3df5b2ff45955b194911b1306aa2ee738bbd37e0d918c54b3c51b::vesting::VestingCap>(0x6351a5e35c3df5b2ff45955b194911b1306aa2ee738bbd37e0d918c54b3c51b::vesting::create_and_share<DDEOKTST2, 0x6351a5e35c3df5b2ff45955b194911b1306aa2ee738bbd37e0d918c54b3c51b::vesting::Community>(0x2::balance::split<DDEOKTST2>(&mut v4, 259099000000000), 0, 48, 5397895833333, arg1), v5);
        0x2::transfer::public_transfer<0x6351a5e35c3df5b2ff45955b194911b1306aa2ee738bbd37e0d918c54b3c51b::admin::AdminCap>(0x6351a5e35c3df5b2ff45955b194911b1306aa2ee738bbd37e0d918c54b3c51b::admin::new(arg1), v5);
    }

    public fun start(arg0: &0x6351a5e35c3df5b2ff45955b194911b1306aa2ee738bbd37e0d918c54b3c51b::admin::AdminCap, arg1: &mut 0x6351a5e35c3df5b2ff45955b194911b1306aa2ee738bbd37e0d918c54b3c51b::emission::Emission<DDEOKTST2>, arg2: &mut 0x6351a5e35c3df5b2ff45955b194911b1306aa2ee738bbd37e0d918c54b3c51b::vesting::Vesting<DDEOKTST2, 0x6351a5e35c3df5b2ff45955b194911b1306aa2ee738bbd37e0d918c54b3c51b::vesting::Team>, arg3: &mut 0x6351a5e35c3df5b2ff45955b194911b1306aa2ee738bbd37e0d918c54b3c51b::vesting::Vesting<DDEOKTST2, 0x6351a5e35c3df5b2ff45955b194911b1306aa2ee738bbd37e0d918c54b3c51b::vesting::Community>, arg4: &0x2::clock::Clock) {
        let v0 = 0x2::clock::timestamp_ms(arg4);
        0x6351a5e35c3df5b2ff45955b194911b1306aa2ee738bbd37e0d918c54b3c51b::emission::start<DDEOKTST2>(arg1, v0);
        0x6351a5e35c3df5b2ff45955b194911b1306aa2ee738bbd37e0d918c54b3c51b::vesting::start<DDEOKTST2, 0x6351a5e35c3df5b2ff45955b194911b1306aa2ee738bbd37e0d918c54b3c51b::vesting::Team>(arg2, v0);
        0x6351a5e35c3df5b2ff45955b194911b1306aa2ee738bbd37e0d918c54b3c51b::vesting::start<DDEOKTST2, 0x6351a5e35c3df5b2ff45955b194911b1306aa2ee738bbd37e0d918c54b3c51b::vesting::Community>(arg3, v0);
        let v1 = Started{start_ms: v0};
        0x2::event::emit<Started>(v1);
    }

    public fun total_supply() : u64 {
        5181980000000000
    }

    // decompiled from Move bytecode v7
}

