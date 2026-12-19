module 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3 {
    struct DDEOKTST3 has drop {
        dummy_field: bool,
    }

    struct Started has copy, drop {
        start_ms: u64,
    }

    public fun dex_allocation() : u64 {
        259099000000000
    }

    fun init(arg0: DDEOKTST3, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin_registry::new_currency_with_otw<DDEOKTST3>(arg0, 9, 0x1::string::utf8(b"DDEOKTST3"), 0x1::string::utf8(b"DDEOKTST3 (worthless rehearsal coin)"), 0x1::string::utf8(b"Worthless test coin for the NHMH DDEOK mainnet rehearsal. No value. Not DDEOK."), 0x1::string::utf8(b""), arg1);
        let v2 = v1;
        let v3 = v0;
        let v4 = 0x2::coin::mint_balance<DDEOKTST3>(&mut v2, 5181980000000000);
        0x2::coin_registry::make_supply_burn_only_init<DDEOKTST3>(&mut v3, v2);
        assert!(0x2::balance::value<DDEOKTST3>(&v4) == 259099000000000, 13906834453516845066);
        let v5 = 0x2::tx_context::sender(arg1);
        0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::emission::create_and_share<DDEOKTST3>(0x2::balance::split<DDEOKTST3>(&mut v4, 4404683000000000), arg1);
        0x2::transfer::public_transfer<0x2::coin::Coin<DDEOKTST3>>(0x2::coin::from_balance<DDEOKTST3>(v4, arg1), v5);
        0x2::transfer::public_transfer<0x2::coin_registry::MetadataCap<DDEOKTST3>>(0x2::coin_registry::finalize<DDEOKTST3>(v3, arg1), v5);
        0x2::transfer::public_transfer<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vesting::VestingCap>(0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vesting::create_and_share<DDEOKTST3, 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vesting::Team>(0x2::balance::split<DDEOKTST3>(&mut v4, 259099000000000), 12, 36, 7197194444444, arg1), v5);
        0x2::transfer::public_transfer<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vesting::VestingCap>(0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vesting::create_and_share<DDEOKTST3, 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vesting::Community>(0x2::balance::split<DDEOKTST3>(&mut v4, 259099000000000), 0, 48, 5397895833333, arg1), v5);
        0x2::transfer::public_transfer<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::admin::AdminCap>(0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::admin::new(arg1), v5);
    }

    public fun start(arg0: &0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::admin::AdminCap, arg1: &mut 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::emission::Emission<DDEOKTST3>, arg2: &mut 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vesting::Vesting<DDEOKTST3, 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vesting::Team>, arg3: &mut 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vesting::Vesting<DDEOKTST3, 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vesting::Community>, arg4: &0x2::clock::Clock) {
        0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::emission::assert_version<DDEOKTST3>(arg1);
        0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vesting::assert_version<DDEOKTST3, 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vesting::Team>(arg2);
        0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vesting::assert_version<DDEOKTST3, 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vesting::Community>(arg3);
        let v0 = 0x2::clock::timestamp_ms(arg4);
        0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::emission::start<DDEOKTST3>(arg1, v0);
        0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vesting::start<DDEOKTST3, 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vesting::Team>(arg2, v0);
        0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vesting::start<DDEOKTST3, 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vesting::Community>(arg3, v0);
        let v1 = Started{start_ms: v0};
        0x2::event::emit<Started>(v1);
    }

    public fun total_supply() : u64 {
        5181980000000000
    }

    // decompiled from Move bytecode v7
}

