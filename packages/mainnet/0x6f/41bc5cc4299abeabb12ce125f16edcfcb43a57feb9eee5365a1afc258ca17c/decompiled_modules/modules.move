module 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::modules {
    fun cassette_occupied(arg0: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot) : bool {
        if (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::has_chrome_cassette(arg0)) {
            true
        } else if (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::has_neon_mixtape(arg0)) {
            true
        } else {
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::has_cracker_cassette(arg0)
        }
    }

    public fun chrome_unlock_at() : u64 {
        555
    }

    public entry fun claim_chrome(arg0: &mut 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::CollectionState, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg2: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot, arg3: &mut 0x2::kiosk::Kiosk, arg4: &0x2::kiosk::KioskOwnerCap, arg5: &0x2::transfer_policy::TransferPolicy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeCassette>, arg6: &mut 0x2::tx_context::TxContext) {
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::assert_version(arg0);
        claim_chrome_for_slot(arg0, arg1, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::slot(arg2), arg3, arg4, arg5, arg6);
    }

    fun claim_chrome_for_slot(arg0: &mut 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::CollectionState, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg2: u64, arg3: &mut 0x2::kiosk::Kiosk, arg4: &0x2::kiosk::KioskOwnerCap, arg5: &0x2::transfer_policy::TransferPolicy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeCassette>, arg6: &mut 0x2::tx_context::TxContext) {
        let v0 = if (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::total_minted(arg0) >= 555) {
            true
        } else if (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::unwrap_unlocked(arg0)) {
            true
        } else {
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::modules_unlocked_override(arg0)
        };
        assert!(v0, 50);
        assert!(0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::chrome_minted(arg0) < 2222, 52);
        assert!(arg2 >= 1 && arg2 <= 2222, 53);
        assert!(!0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::chrome_claimed(arg0, arg2), 51);
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::bump_chrome(arg0, arg2);
        lock_or_transfer_chrome(arg3, arg4, arg5, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::mint_chrome(arg2, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::render::standalone(arg1, b"module:chrome", b"CHROME TDK-90"), arg6));
    }

    public entry fun claim_chrome_in_kiosk(arg0: &mut 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::CollectionState, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg2: &mut 0x2::kiosk::Kiosk, arg3: &0x2::kiosk::KioskOwnerCap, arg4: 0x2::object::ID, arg5: &0x2::transfer_policy::TransferPolicy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeCassette>, arg6: &mut 0x2::tx_context::TxContext) {
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::assert_version(arg0);
        let v0 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::slot(0x2::kiosk::borrow<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot>(arg2, arg3, arg4));
        claim_chrome_for_slot(arg0, arg1, v0, arg2, arg3, arg5, arg6);
    }

    fun clear_cassette_fields(arg0: &mut 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot) {
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::set_equipped(arg0, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::module_none());
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::set_mixtape(arg0, 0x1::string::utf8(b""));
    }

    public entry fun clear_mixtape(arg0: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg1: &mut 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot, arg2: &0x2::tx_context::TxContext) {
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::set_mixtape(arg1, 0x1::string::utf8(b""));
        refresh(arg0, arg1, arg2);
    }

    public entry fun equip_chrome(arg0: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg1: &mut 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot, arg2: 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeCassette, arg3: &0x2::tx_context::TxContext) {
        assert!(!cassette_occupied(arg1), 58);
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::set_equipped(arg1, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::module_chrome());
        0x2::dynamic_object_field::add<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeSlot, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeCassette>(0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::uid_mut(arg1), 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::chrome_key(), arg2);
        refresh(arg0, arg1, arg3);
    }

    public entry fun equip_chrome_from_kiosk(arg0: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::CollectionState, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg2: &mut 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot, arg3: &mut 0x2::kiosk::Kiosk, arg4: &0x2::kiosk::KioskOwnerCap, arg5: 0x2::object::ID, arg6: &mut 0x2::tx_context::TxContext) {
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::assert_version(arg0);
        equip_chrome(arg1, arg2, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::kiosk_ops::take_item<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeCassette>(arg3, arg4, arg5, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::protocol_policy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeCassette>(arg0), arg6), arg6);
    }

    public entry fun equip_chrome_in_kiosk(arg0: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::CollectionState, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg2: &mut 0x2::kiosk::Kiosk, arg3: &0x2::kiosk::KioskOwnerCap, arg4: 0x2::object::ID, arg5: 0x2::object::ID, arg6: &mut 0x2::tx_context::TxContext) {
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::assert_version(arg0);
        let v0 = 0x2::kiosk::borrow_mut<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot>(arg2, arg3, arg4);
        equip_chrome(arg1, v0, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::kiosk_ops::take_item<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeCassette>(arg2, arg3, arg5, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::protocol_policy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeCassette>(arg0), arg6), arg6);
    }

    public entry fun equip_cracker(arg0: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg1: &mut 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot, arg2: 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::FrequencyCracker, arg3: &0x2::tx_context::TxContext) {
        assert!(!cassette_occupied(arg1), 58);
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::set_equipped(arg1, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::module_cracker());
        0x2::dynamic_object_field::add<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::CrackerSlot, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::FrequencyCracker>(0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::uid_mut(arg1), 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::cracker_key(), arg2);
        refresh(arg0, arg1, arg3);
    }

    public entry fun equip_cracker_from_kiosk(arg0: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::CollectionState, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg2: &mut 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot, arg3: &mut 0x2::kiosk::Kiosk, arg4: &0x2::kiosk::KioskOwnerCap, arg5: 0x2::object::ID, arg6: &mut 0x2::tx_context::TxContext) {
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::assert_version(arg0);
        equip_cracker(arg1, arg2, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::kiosk_ops::take_item<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::FrequencyCracker>(arg3, arg4, arg5, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::protocol_policy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::FrequencyCracker>(arg0), arg6), arg6);
    }

    public entry fun equip_cracker_in_kiosk(arg0: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::CollectionState, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg2: &mut 0x2::kiosk::Kiosk, arg3: &0x2::kiosk::KioskOwnerCap, arg4: 0x2::object::ID, arg5: 0x2::object::ID, arg6: &mut 0x2::tx_context::TxContext) {
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::assert_version(arg0);
        let v0 = 0x2::kiosk::borrow_mut<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot>(arg2, arg3, arg4);
        equip_cracker(arg1, v0, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::kiosk_ops::take_item<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::FrequencyCracker>(arg2, arg3, arg5, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::protocol_policy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::FrequencyCracker>(arg0), arg6), arg6);
    }

    public entry fun equip_mood(arg0: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::mood::MoodAnchor, arg2: &mut 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot, arg3: 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::MoodChip, arg4: &0x2::tx_context::TxContext) {
        assert!(!0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::has_mood_chip(arg2), 58);
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::set_mood(arg2, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::mood::current_mood(arg1));
        0x2::dynamic_object_field::add<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::MoodSlot, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::MoodChip>(0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::uid_mut(arg2), 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::mood_key(), arg3);
        refresh(arg0, arg2, arg4);
    }

    public entry fun equip_mood_from_kiosk(arg0: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::CollectionState, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg2: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::mood::MoodAnchor, arg3: &mut 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot, arg4: &mut 0x2::kiosk::Kiosk, arg5: &0x2::kiosk::KioskOwnerCap, arg6: 0x2::object::ID, arg7: &mut 0x2::tx_context::TxContext) {
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::assert_version(arg0);
        equip_mood(arg1, arg2, arg3, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::kiosk_ops::take_item<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::MoodChip>(arg4, arg5, arg6, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::protocol_policy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::MoodChip>(arg0), arg7), arg7);
    }

    public entry fun equip_mood_in_kiosk(arg0: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::CollectionState, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg2: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::mood::MoodAnchor, arg3: &mut 0x2::kiosk::Kiosk, arg4: &0x2::kiosk::KioskOwnerCap, arg5: 0x2::object::ID, arg6: 0x2::object::ID, arg7: &mut 0x2::tx_context::TxContext) {
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::assert_version(arg0);
        let v0 = 0x2::kiosk::borrow_mut<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot>(arg3, arg4, arg5);
        equip_mood(arg1, arg2, v0, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::kiosk_ops::take_item<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::MoodChip>(arg3, arg4, arg6, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::protocol_policy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::MoodChip>(arg0), arg7), arg7);
    }

    public entry fun equip_neon(arg0: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg1: &mut 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot, arg2: 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::NeonMixtape, arg3: &0x2::tx_context::TxContext) {
        assert!(!cassette_occupied(arg1), 58);
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::set_equipped(arg1, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::module_neon());
        0x2::dynamic_object_field::add<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::NeonSlot, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::NeonMixtape>(0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::uid_mut(arg1), 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::neon_key(), arg2);
        refresh(arg0, arg1, arg3);
    }

    public entry fun equip_neon_from_kiosk(arg0: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::CollectionState, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg2: &mut 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot, arg3: &mut 0x2::kiosk::Kiosk, arg4: &0x2::kiosk::KioskOwnerCap, arg5: 0x2::object::ID, arg6: &mut 0x2::tx_context::TxContext) {
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::assert_version(arg0);
        equip_neon(arg1, arg2, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::kiosk_ops::take_item<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::NeonMixtape>(arg3, arg4, arg5, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::protocol_policy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::NeonMixtape>(arg0), arg6), arg6);
    }

    public entry fun equip_neon_in_kiosk(arg0: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::CollectionState, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg2: &mut 0x2::kiosk::Kiosk, arg3: &0x2::kiosk::KioskOwnerCap, arg4: 0x2::object::ID, arg5: 0x2::object::ID, arg6: &mut 0x2::tx_context::TxContext) {
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::assert_version(arg0);
        let v0 = 0x2::kiosk::borrow_mut<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot>(arg2, arg3, arg4);
        equip_neon(arg1, v0, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::kiosk_ops::take_item<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::NeonMixtape>(arg2, arg3, arg5, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::protocol_policy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::NeonMixtape>(arg0), arg6), arg6);
    }

    fun forge_inner(arg0: &mut 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::CollectionState, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg2: 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeCassette, arg3: 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeCassette, arg4: 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeCassette, arg5: 0x2::coin::Coin<0x2::sui::SUI>, arg6: &mut 0x2::tx_context::TxContext) : 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::NeonMixtape {
        let v0 = if (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::total_minted(arg0) >= 1666) {
            true
        } else if (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::unwrap_unlocked(arg0)) {
            true
        } else {
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::modules_unlocked_override(arg0)
        };
        assert!(v0, 50);
        assert!(0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::neon_minted(arg0) < 740, 52);
        let v1 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::take_fee_payment(arg0, arg5, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::neon_forge_fee(arg0), arg6);
        if (0x2::coin::value<0x2::sui::SUI>(&v1) == 0) {
            0x2::coin::destroy_zero<0x2::sui::SUI>(v1);
        } else {
            0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(v1, 0x2::tx_context::sender(arg6));
        };
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::destroy_chrome(arg2);
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::destroy_chrome(arg3);
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::destroy_chrome(arg4);
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::bump_neon(arg0);
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::mint_neon(0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::neon_minted(arg0) + 1, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::render::standalone(arg1, b"module:neon", b"NEON MIXTAPE"), arg6)
    }

    public entry fun forge_neon_from_kiosk(arg0: &mut 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::CollectionState, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg2: &mut 0x2::kiosk::Kiosk, arg3: &0x2::kiosk::KioskOwnerCap, arg4: 0x2::object::ID, arg5: 0x2::object::ID, arg6: 0x2::object::ID, arg7: 0x2::coin::Coin<0x2::sui::SUI>, arg8: &0x2::transfer_policy::TransferPolicy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::NeonMixtape>, arg9: &mut 0x2::tx_context::TxContext) {
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::assert_version(arg0);
        forge_to_kiosk(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9);
    }

    fun forge_to_kiosk(arg0: &mut 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::CollectionState, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg2: &mut 0x2::kiosk::Kiosk, arg3: &0x2::kiosk::KioskOwnerCap, arg4: 0x2::object::ID, arg5: 0x2::object::ID, arg6: 0x2::object::ID, arg7: 0x2::coin::Coin<0x2::sui::SUI>, arg8: &0x2::transfer_policy::TransferPolicy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::NeonMixtape>, arg9: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        let v0 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::kiosk_ops::take_item<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeCassette>(arg2, arg3, arg4, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::protocol_policy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeCassette>(arg0), arg9);
        let v1 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::kiosk_ops::take_item<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeCassette>(arg2, arg3, arg5, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::protocol_policy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeCassette>(arg0), arg9);
        let v2 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::kiosk_ops::take_item<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeCassette>(arg2, arg3, arg6, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::protocol_policy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeCassette>(arg0), arg9);
        let v3 = forge_inner(arg0, arg1, v0, v1, v2, arg7, arg9);
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::kiosk_ops::lock_item<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::NeonMixtape>(arg2, arg3, arg8, v3);
        0x2::object::id<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::NeonMixtape>(&v3)
    }

    public fun has_chrome(arg0: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot) : bool {
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::has_chrome_cassette(arg0)
    }

    public fun has_mood(arg0: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot) : bool {
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::has_mood_chip(arg0)
    }

    fun lock_detached_cassette(arg0: &mut 0x2::kiosk::Kiosk, arg1: &0x2::kiosk::KioskOwnerCap, arg2: &0x2::transfer_policy::TransferPolicy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeCassette>, arg3: &0x2::transfer_policy::TransferPolicy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::NeonMixtape>, arg4: &0x2::transfer_policy::TransferPolicy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::FrequencyCracker>, arg5: vector<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeCassette>, arg6: vector<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::NeonMixtape>, arg7: vector<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::FrequencyCracker>) {
        if (!0x1::vector::is_empty<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeCassette>(&arg5)) {
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::kiosk_ops::lock_item<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeCassette>(arg0, arg1, arg2, 0x1::vector::pop_back<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeCassette>(&mut arg5));
        };
        if (!0x1::vector::is_empty<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::NeonMixtape>(&arg6)) {
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::kiosk_ops::lock_item<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::NeonMixtape>(arg0, arg1, arg3, 0x1::vector::pop_back<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::NeonMixtape>(&mut arg6));
        };
        if (!0x1::vector::is_empty<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::FrequencyCracker>(&arg7)) {
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::kiosk_ops::lock_item<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::FrequencyCracker>(arg0, arg1, arg4, 0x1::vector::pop_back<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::FrequencyCracker>(&mut arg7));
        };
        0x1::vector::destroy_empty<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeCassette>(arg5);
        0x1::vector::destroy_empty<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::NeonMixtape>(arg6);
        0x1::vector::destroy_empty<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::FrequencyCracker>(arg7);
    }

    fun lock_or_transfer_chrome(arg0: &mut 0x2::kiosk::Kiosk, arg1: &0x2::kiosk::KioskOwnerCap, arg2: &0x2::transfer_policy::TransferPolicy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeCassette>, arg3: 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeCassette) {
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::kiosk_ops::lock_item<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeCassette>(arg0, arg1, arg2, arg3);
    }

    public fun neon_unlock_at() : u64 {
        1666
    }

    public entry fun record_mixtape(arg0: &mut 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::CollectionState, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg2: &mut 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot, arg3: 0x2::coin::Coin<0x2::sui::SUI>, arg4: 0x1::string::String, arg5: &mut 0x2::tx_context::TxContext) {
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::assert_version(arg0);
        let v0 = if (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::total_minted(arg0) >= 1666) {
            true
        } else if (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::unwrap_unlocked(arg0)) {
            true
        } else {
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::modules_unlocked_override(arg0)
        };
        assert!(v0, 50);
        let v1 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::equipped_module(arg2);
        assert!(v1 == 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::module_neon() || v1 == 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::module_cracker(), 57);
        assert!(0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::is_printable_mixtape(&arg4), 56);
        let v2 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::take_fee_payment(arg0, arg3, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::record_mixtape_fee(arg0), arg5);
        if (0x2::coin::value<0x2::sui::SUI>(&v2) == 0) {
            0x2::coin::destroy_zero<0x2::sui::SUI>(v2);
        } else {
            0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(v2, 0x2::tx_context::sender(arg5));
        };
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::set_mixtape(arg2, arg4);
        refresh(arg1, arg2, arg5);
    }

    public entry fun record_mixtape_cracker(arg0: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::CollectionState, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg2: &mut 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot, arg3: 0x1::string::String, arg4: &0x2::tx_context::TxContext) {
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::assert_version(arg0);
        let v0 = if (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::total_minted(arg0) >= 1666) {
            true
        } else if (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::cracker_unlocked(arg0)) {
            true
        } else if (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::unwrap_unlocked(arg0)) {
            true
        } else {
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::modules_unlocked_override(arg0)
        };
        assert!(v0, 50);
        assert!(0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::equipped_module(arg2) == 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::module_cracker(), 57);
        assert!(0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::svg::is_printable_mixtape(&arg3), 56);
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::set_mixtape(arg2, arg3);
        refresh(arg1, arg2, arg4);
    }

    fun refresh(arg0: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg1: &mut 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot, arg2: &0x2::tx_context::TxContext) {
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::refresh_svg(arg0, arg1, arg2);
    }

    public entry fun unequip(arg0: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg1: &mut 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot, arg2: &mut 0x2::kiosk::Kiosk, arg3: &0x2::kiosk::KioskOwnerCap, arg4: &0x2::transfer_policy::TransferPolicy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeCassette>, arg5: &0x2::transfer_policy::TransferPolicy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::NeonMixtape>, arg6: &0x2::transfer_policy::TransferPolicy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::MoodChip>, arg7: &0x2::transfer_policy::TransferPolicy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::FrequencyCracker>, arg8: &0x2::tx_context::TxContext) {
        if (cassette_occupied(arg1)) {
            unequip_cassette_inner(arg1, arg2, arg3, arg4, arg5, arg7);
        } else {
            assert!(0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::has_mood_chip(arg1), 55);
            unequip_mood_inner(arg1, arg2, arg3, arg6);
        };
        refresh(arg0, arg1, arg8);
    }

    public entry fun unequip_cassette(arg0: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg1: &mut 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot, arg2: &mut 0x2::kiosk::Kiosk, arg3: &0x2::kiosk::KioskOwnerCap, arg4: &0x2::transfer_policy::TransferPolicy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeCassette>, arg5: &0x2::transfer_policy::TransferPolicy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::NeonMixtape>, arg6: &0x2::transfer_policy::TransferPolicy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::FrequencyCracker>, arg7: &0x2::tx_context::TxContext) {
        assert!(cassette_occupied(arg1), 55);
        unequip_cassette_inner(arg1, arg2, arg3, arg4, arg5, arg6);
        refresh(arg0, arg1, arg7);
    }

    public entry fun unequip_cassette_in_kiosk(arg0: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg1: &mut 0x2::kiosk::Kiosk, arg2: &0x2::kiosk::KioskOwnerCap, arg3: 0x2::object::ID, arg4: &0x2::transfer_policy::TransferPolicy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeCassette>, arg5: &0x2::transfer_policy::TransferPolicy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::NeonMixtape>, arg6: &0x2::transfer_policy::TransferPolicy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::FrequencyCracker>, arg7: &0x2::tx_context::TxContext) {
        unequip_cassette_in_kiosk_inner(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7);
    }

    fun unequip_cassette_in_kiosk_inner(arg0: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg1: &mut 0x2::kiosk::Kiosk, arg2: &0x2::kiosk::KioskOwnerCap, arg3: 0x2::object::ID, arg4: &0x2::transfer_policy::TransferPolicy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeCassette>, arg5: &0x2::transfer_policy::TransferPolicy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::NeonMixtape>, arg6: &0x2::transfer_policy::TransferPolicy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::FrequencyCracker>, arg7: &0x2::tx_context::TxContext) {
        let v0 = 0x1::vector::empty<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeCassette>();
        let v1 = 0x1::vector::empty<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::NeonMixtape>();
        let v2 = 0x1::vector::empty<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::FrequencyCracker>();
        let v3 = 0x2::kiosk::borrow_mut<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot>(arg1, arg2, arg3);
        assert!(cassette_occupied(v3), 55);
        let v4 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::uid_mut(v3);
        if (0x2::dynamic_object_field::exists_with_type<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeSlot, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeCassette>(v4, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::chrome_key())) {
            0x1::vector::push_back<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeCassette>(&mut v0, 0x2::dynamic_object_field::remove<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeSlot, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeCassette>(v4, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::chrome_key()));
        };
        if (0x2::dynamic_object_field::exists_with_type<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::NeonSlot, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::NeonMixtape>(v4, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::neon_key())) {
            0x1::vector::push_back<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::NeonMixtape>(&mut v1, 0x2::dynamic_object_field::remove<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::NeonSlot, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::NeonMixtape>(v4, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::neon_key()));
        };
        if (0x2::dynamic_object_field::exists_with_type<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::CrackerSlot, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::FrequencyCracker>(v4, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::cracker_key())) {
            0x1::vector::push_back<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::FrequencyCracker>(&mut v2, 0x2::dynamic_object_field::remove<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::CrackerSlot, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::FrequencyCracker>(v4, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::cracker_key()));
        };
        clear_cassette_fields(v3);
        refresh(arg0, v3, arg7);
        lock_detached_cassette(arg1, arg2, arg4, arg5, arg6, v0, v1, v2);
    }

    fun unequip_cassette_inner(arg0: &mut 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot, arg1: &mut 0x2::kiosk::Kiosk, arg2: &0x2::kiosk::KioskOwnerCap, arg3: &0x2::transfer_policy::TransferPolicy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeCassette>, arg4: &0x2::transfer_policy::TransferPolicy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::NeonMixtape>, arg5: &0x2::transfer_policy::TransferPolicy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::FrequencyCracker>) {
        let v0 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::uid_mut(arg0);
        if (0x2::dynamic_object_field::exists_with_type<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeSlot, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeCassette>(v0, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::chrome_key())) {
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::kiosk_ops::lock_item<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeCassette>(arg1, arg2, arg3, 0x2::dynamic_object_field::remove<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeSlot, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeCassette>(v0, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::chrome_key()));
        };
        if (0x2::dynamic_object_field::exists_with_type<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::NeonSlot, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::NeonMixtape>(v0, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::neon_key())) {
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::kiosk_ops::lock_item<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::NeonMixtape>(arg1, arg2, arg4, 0x2::dynamic_object_field::remove<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::NeonSlot, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::NeonMixtape>(v0, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::neon_key()));
        };
        if (0x2::dynamic_object_field::exists_with_type<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::CrackerSlot, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::FrequencyCracker>(v0, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::cracker_key())) {
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::kiosk_ops::lock_item<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::FrequencyCracker>(arg1, arg2, arg5, 0x2::dynamic_object_field::remove<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::CrackerSlot, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::FrequencyCracker>(v0, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::cracker_key()));
        };
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::set_equipped(arg0, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::module_none());
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::set_mixtape(arg0, 0x1::string::utf8(b""));
    }

    public entry fun unequip_in_kiosk(arg0: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg1: &mut 0x2::kiosk::Kiosk, arg2: &0x2::kiosk::KioskOwnerCap, arg3: 0x2::object::ID, arg4: &0x2::transfer_policy::TransferPolicy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeCassette>, arg5: &0x2::transfer_policy::TransferPolicy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::NeonMixtape>, arg6: &0x2::transfer_policy::TransferPolicy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::MoodChip>, arg7: &0x2::transfer_policy::TransferPolicy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::FrequencyCracker>, arg8: &mut 0x2::tx_context::TxContext) {
        if (cassette_occupied(0x2::kiosk::borrow<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot>(arg1, arg2, arg3))) {
            unequip_cassette_in_kiosk_inner(arg0, arg1, arg2, arg3, arg4, arg5, arg7, arg8);
        } else {
            unequip_mood_in_kiosk_inner(arg0, arg1, arg2, arg3, arg6, arg8);
        };
    }

    public entry fun unequip_mood(arg0: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg1: &mut 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot, arg2: &mut 0x2::kiosk::Kiosk, arg3: &0x2::kiosk::KioskOwnerCap, arg4: &0x2::transfer_policy::TransferPolicy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::MoodChip>, arg5: &0x2::tx_context::TxContext) {
        assert!(0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::has_mood_chip(arg1), 55);
        unequip_mood_inner(arg1, arg2, arg3, arg4);
        refresh(arg0, arg1, arg5);
    }

    public entry fun unequip_mood_in_kiosk(arg0: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg1: &mut 0x2::kiosk::Kiosk, arg2: &0x2::kiosk::KioskOwnerCap, arg3: 0x2::object::ID, arg4: &0x2::transfer_policy::TransferPolicy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::MoodChip>, arg5: &mut 0x2::tx_context::TxContext) {
        unequip_mood_in_kiosk_inner(arg0, arg1, arg2, arg3, arg4, arg5);
    }

    fun unequip_mood_in_kiosk_inner(arg0: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg1: &mut 0x2::kiosk::Kiosk, arg2: &0x2::kiosk::KioskOwnerCap, arg3: 0x2::object::ID, arg4: &0x2::transfer_policy::TransferPolicy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::MoodChip>, arg5: &0x2::tx_context::TxContext) {
        let v0 = 0x2::kiosk::borrow_mut<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot>(arg1, arg2, arg3);
        assert!(0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::has_mood_chip(v0), 55);
        let v1 = 0x2::dynamic_object_field::remove<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::MoodSlot, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::MoodChip>(0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::uid_mut(v0), 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::mood_key());
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::set_mood(v0, 0);
        refresh(arg0, v0, arg5);
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::kiosk_ops::lock_item<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::MoodChip>(arg1, arg2, arg4, v1);
    }

    fun unequip_mood_inner(arg0: &mut 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot, arg1: &mut 0x2::kiosk::Kiosk, arg2: &0x2::kiosk::KioskOwnerCap, arg3: &0x2::transfer_policy::TransferPolicy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::MoodChip>) {
        let v0 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::uid_mut(arg0);
        if (0x2::dynamic_object_field::exists_with_type<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::MoodSlot, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::MoodChip>(v0, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::mood_key())) {
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::kiosk_ops::lock_item<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::MoodChip>(arg1, arg2, arg3, 0x2::dynamic_object_field::remove<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::MoodSlot, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::MoodChip>(v0, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::mood_key()));
        };
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::set_mood(arg0, 0);
    }

    // decompiled from Move bytecode v7
}

