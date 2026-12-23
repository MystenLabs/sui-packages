module 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::mood {
    struct MoodAnchor has key {
        id: 0x2::object::UID,
        epoch: u64,
        baseline: u128,
        spot: u128,
        mood: u8,
        updated_ms: u64,
        deepbook_pool: 0x1::option::Option<0x2::object::ID>,
    }

    struct MoodSynced has copy, drop {
        chip_id: 0x2::object::ID,
        mood: u8,
        spot: u128,
    }

    public fun anchor_epoch(arg0: &MoodAnchor) : u64 {
        arg0.epoch
    }

    fun apply_price_sample(arg0: &mut MoodAnchor, arg1: u128, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) {
        assert_spot(arg1);
        if (arg0.baseline == 0 || arg0.epoch != 0x2::tx_context::epoch(arg3)) {
            arg0.epoch = 0x2::tx_context::epoch(arg3);
            arg0.baseline = arg1;
        };
        arg0.spot = arg1;
        arg0.mood = mood_from_spot(arg0.baseline, arg1);
        arg0.updated_ms = 0x2::clock::timestamp_ms(arg2);
    }

    fun assert_spot(arg0: u128) {
        assert!(arg0 > 0, 44);
        assert!(arg0 <= 1000000000000000000, 45);
    }

    public fun baseline(arg0: &MoodAnchor) : u128 {
        arg0.baseline
    }

    fun chip_svg(arg0: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg1: u8) : 0x1::string::String {
        if (arg1 == 1) {
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::render::standalone(arg0, b"module:mood_chip_bull", b"MOOD BULL")
        } else if (arg1 == 2) {
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::render::standalone(arg0, b"module:mood_chip_bear", b"MOOD BEAR")
        } else {
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::render::standalone(arg0, b"module:mood_chip", b"MOOD CHIP")
        }
    }

    public(friend) fun create_anchor(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = MoodAnchor{
            id            : 0x2::object::new(arg0),
            epoch         : 0,
            baseline      : 0,
            spot          : 0,
            mood          : 0,
            updated_ms    : 0,
            deepbook_pool : 0x1::option::none<0x2::object::ID>(),
        };
        0x2::transfer::share_object<MoodAnchor>(v0);
    }

    public fun current_mood(arg0: &MoodAnchor) : u8 {
        arg0.mood
    }

    public fun deepbook_pool(arg0: &MoodAnchor) : 0x1::option::Option<0x2::object::ID> {
        arg0.deepbook_pool
    }

    public fun format_spot(arg0: u128) : 0x1::string::String {
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::u128_to_string(arg0)
    }

    public fun max_spot() : u128 {
        1000000000000000000
    }

    fun mint_chip_for_slot(arg0: &mut 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::CollectionState, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg2: u64, arg3: 0x2::coin::Coin<0x2::sui::SUI>, arg4: &mut 0x2::tx_context::TxContext) : 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::MoodChip {
        let v0 = if (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::total_minted(arg0) >= 1111) {
            true
        } else if (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::unwrap_unlocked(arg0)) {
            true
        } else {
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::modules_unlocked_override(arg0)
        };
        assert!(v0, 40);
        assert!(0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::mood_minted(arg0) < 555, 41);
        let v1 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::take_fee_payment(arg0, arg3, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::mood_chip_price(arg0), arg4);
        if (0x2::coin::value<0x2::sui::SUI>(&v1) == 0) {
            0x2::coin::destroy_zero<0x2::sui::SUI>(v1);
        } else {
            0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(v1, 0x2::tx_context::sender(arg4));
        };
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::bump_mood(arg0, arg2);
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::mint_mood_chip(0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::mood_minted(arg0) + 1, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::render::standalone(arg1, b"module:mood_chip", b"MOOD CHIP"), arg4)
    }

    public entry fun mint_mood_chip(arg0: &mut 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::CollectionState, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg2: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot, arg3: 0x2::coin::Coin<0x2::sui::SUI>, arg4: &mut 0x2::kiosk::Kiosk, arg5: &0x2::kiosk::KioskOwnerCap, arg6: &0x2::transfer_policy::TransferPolicy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::MoodChip>, arg7: &mut 0x2::tx_context::TxContext) {
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::assert_version(arg0);
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::kiosk_ops::lock_item<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::MoodChip>(arg4, arg5, arg6, mint_chip_for_slot(arg0, arg1, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::slot(arg2), arg3, arg7));
    }

    public entry fun mint_mood_chip_in_kiosk(arg0: &mut 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::CollectionState, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg2: &mut 0x2::kiosk::Kiosk, arg3: &0x2::kiosk::KioskOwnerCap, arg4: 0x2::object::ID, arg5: 0x2::coin::Coin<0x2::sui::SUI>, arg6: &0x2::transfer_policy::TransferPolicy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::MoodChip>, arg7: &mut 0x2::tx_context::TxContext) {
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::assert_version(arg0);
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::kiosk_ops::lock_item<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::MoodChip>(arg2, arg3, arg6, mint_chip_for_slot(arg0, arg1, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::slot(0x2::kiosk::borrow<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot>(arg2, arg3, arg4)), arg5, arg7));
    }

    public fun mood_bear() : u8 {
        2
    }

    public fun mood_bull() : u8 {
        1
    }

    public fun mood_flat() : u8 {
        0
    }

    public fun mood_from_spot(arg0: u128, arg1: u128) : u8 {
        assert!(arg0 > 0, 42);
        assert_spot(arg0);
        assert_spot(arg1);
        if (arg1 >= arg0) {
            if ((arg1 - arg0) * (10000 as u128) / arg0 > (200 as u128)) {
                1
            } else {
                0
            }
        } else if ((arg0 - arg1) * (10000 as u128) / arg0 > (200 as u128)) {
            2
        } else {
            0
        }
    }

    public fun mood_label(arg0: u8) : vector<u8> {
        if (arg0 == 1) {
            b"BULL"
        } else if (arg0 == 2) {
            b"BEAR"
        } else {
            b"FLAT"
        }
    }

    public fun piggyback_refresh(arg0: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg1: &MoodAnchor, arg2: &mut 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot, arg3: &0x2::tx_context::TxContext) {
        if (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::has_mood_chip(arg2)) {
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::set_mood(arg2, arg1.mood);
        };
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::refresh_svg(arg0, arg2, arg3);
    }

    entry fun set_deepbook_pool(arg0: &mut MoodAnchor, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::admin::AdminCap, arg2: 0x2::object::ID) {
        arg0.deepbook_pool = 0x1::option::some<0x2::object::ID>(arg2);
    }

    public fun spot(arg0: &MoodAnchor) : u128 {
        arg0.spot
    }

    public fun spot_from_reserves(arg0: u64, arg1: u64) : u128 {
        assert!(arg0 > 0 && arg1 > 0, 43);
        (arg1 as u128) * 1000000000 / (arg0 as u128)
    }

    public entry fun sync_mood(arg0: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg1: &MoodAnchor, arg2: &mut 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot, arg3: &0x2::tx_context::TxContext) {
        assert!(0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::has_mood_chip(arg2), 46);
        assert!(arg1.baseline > 0, 42);
        let v0 = arg1.mood;
        let v1 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::borrow_mood_chip_mut(arg2);
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::set_mood_chip(v1, v0, chip_svg(arg0, v0));
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::set_mood(arg2, v0);
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::refresh_svg(arg0, arg2, arg3);
        let v2 = MoodSynced{
            chip_id : 0x2::object::id<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::MoodChip>(v1),
            mood    : v0,
            spot    : arg1.spot,
        };
        0x2::event::emit<MoodSynced>(v2);
    }

    public entry fun sync_mood_from_deepbook<T0, T1>(arg0: &mut MoodAnchor, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) {
        assert!(0x1::option::is_some<0x2::object::ID>(&arg0.deepbook_pool), 47);
        assert!(0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>>(arg1) == *0x1::option::borrow<0x2::object::ID>(&arg0.deepbook_pool), 48);
        apply_price_sample(arg0, (0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::mid_price<T0, T1>(arg1, arg2) as u128), arg2, arg3);
    }

    public entry fun sync_standalone_chip(arg0: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg1: &MoodAnchor, arg2: &mut 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::MoodChip) {
        assert!(arg1.baseline > 0, 42);
        let v0 = arg1.mood;
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::set_mood_chip(arg2, v0, chip_svg(arg0, v0));
        let v1 = MoodSynced{
            chip_id : 0x2::object::id<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::MoodChip>(arg2),
            mood    : v0,
            spot    : arg1.spot,
        };
        0x2::event::emit<MoodSynced>(v1);
    }

    // decompiled from Move bytecode v7
}

