module 0xfdb2b251d970cf87000ea486bd0cc18c4997d06aae03a8c2f555f16ce1a821a2::recording_credits {
    struct RecordingCredits has store {
        credits: 0x2::vec_map::VecMap<0x2::object::ID, 0x22b37f90bd592b920d6acc0fc72f07e373741f3c8c1b7c9d0a2ae737a1baf3a4::credit::Credit<0xfdb2b251d970cf87000ea486bd0cc18c4997d06aae03a8c2f555f16ce1a821a2::recording_party_role::RecordingPartyRole>>,
    }

    struct RecordingCreditsKey has copy, drop, store {
        dummy_field: bool,
    }

    struct RecordingCreditAddedEvent has copy, drop {
        recording_id: 0x2::object::ID,
        party_id: 0x2::object::ID,
        display_name: 0x1::string::String,
        roles: vector<0xfdb2b251d970cf87000ea486bd0cc18c4997d06aae03a8c2f555f16ce1a821a2::recording_party_role::RecordingPartyRole>,
    }

    struct RecordingCreditRemovedEvent has copy, drop {
        recording_id: 0x2::object::ID,
        party_id: 0x2::object::ID,
    }

    fun borrow(arg0: &0x2::object::UID) : &RecordingCredits {
        let v0 = RecordingCreditsKey{dummy_field: false};
        assert!(0x2::dynamic_field::exists<RecordingCreditsKey>(arg0, v0), 3);
        let v1 = RecordingCreditsKey{dummy_field: false};
        0x2::dynamic_field::borrow<RecordingCreditsKey, RecordingCredits>(arg0, v1)
    }

    public fun add_credit(arg0: &mut 0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording, arg1: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::RecordingAdminCap, arg2: &0xb11906f9134cc6a0035febbe807465dbf125ddd4c1258cc1e64c78a1506c8e81::party::Party, arg3: 0x22b37f90bd592b920d6acc0fc72f07e373741f3c8c1b7c9d0a2ae737a1baf3a4::credit::Credit<0xfdb2b251d970cf87000ea486bd0cc18c4997d06aae03a8c2f555f16ce1a821a2::recording_party_role::RecordingPartyRole>) {
        assert!(0x1::vector::length<0xfdb2b251d970cf87000ea486bd0cc18c4997d06aae03a8c2f555f16ce1a821a2::recording_party_role::RecordingPartyRole>(0x22b37f90bd592b920d6acc0fc72f07e373741f3c8c1b7c9d0a2ae737a1baf3a4::credit::roles<0xfdb2b251d970cf87000ea486bd0cc18c4997d06aae03a8c2f555f16ce1a821a2::recording_party_role::RecordingPartyRole>(&arg3)) <= 10, 0);
        let v0 = 0xfdb2b251d970cf87000ea486bd0cc18c4997d06aae03a8c2f555f16ce1a821a2::recording_party_role::new_primary_role();
        let v1 = if (0x1::vector::contains<0xfdb2b251d970cf87000ea486bd0cc18c4997d06aae03a8c2f555f16ce1a821a2::recording_party_role::RecordingPartyRole>(0x22b37f90bd592b920d6acc0fc72f07e373741f3c8c1b7c9d0a2ae737a1baf3a4::credit::roles<0xfdb2b251d970cf87000ea486bd0cc18c4997d06aae03a8c2f555f16ce1a821a2::recording_party_role::RecordingPartyRole>(&arg3), &v0)) {
            let v2 = 0xfdb2b251d970cf87000ea486bd0cc18c4997d06aae03a8c2f555f16ce1a821a2::recording_party_role::new_featured_role();
            0x1::vector::contains<0xfdb2b251d970cf87000ea486bd0cc18c4997d06aae03a8c2f555f16ce1a821a2::recording_party_role::RecordingPartyRole>(0x22b37f90bd592b920d6acc0fc72f07e373741f3c8c1b7c9d0a2ae737a1baf3a4::credit::roles<0xfdb2b251d970cf87000ea486bd0cc18c4997d06aae03a8c2f555f16ce1a821a2::recording_party_role::RecordingPartyRole>(&arg3), &v2)
        } else {
            false
        };
        assert!(!v1, 5);
        let v3 = 0x2::object::id<0xb11906f9134cc6a0035febbe807465dbf125ddd4c1258cc1e64c78a1506c8e81::party::Party>(arg2);
        let v4 = 0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::uid_mut(arg0, arg1);
        let v5 = RecordingCreditsKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<RecordingCreditsKey>(v4, v5)) {
            let v6 = RecordingCreditsKey{dummy_field: false};
            let v7 = RecordingCredits{credits: 0x2::vec_map::empty<0x2::object::ID, 0x22b37f90bd592b920d6acc0fc72f07e373741f3c8c1b7c9d0a2ae737a1baf3a4::credit::Credit<0xfdb2b251d970cf87000ea486bd0cc18c4997d06aae03a8c2f555f16ce1a821a2::recording_party_role::RecordingPartyRole>>()};
            0x2::dynamic_field::add<RecordingCreditsKey, RecordingCredits>(v4, v6, v7);
        };
        let v8 = RecordingCreditsKey{dummy_field: false};
        let v9 = 0x2::dynamic_field::borrow_mut<RecordingCreditsKey, RecordingCredits>(v4, v8);
        assert!(0x2::vec_map::length<0x2::object::ID, 0x22b37f90bd592b920d6acc0fc72f07e373741f3c8c1b7c9d0a2ae737a1baf3a4::credit::Credit<0xfdb2b251d970cf87000ea486bd0cc18c4997d06aae03a8c2f555f16ce1a821a2::recording_party_role::RecordingPartyRole>>(&v9.credits) < 150, 1);
        assert!(!0x2::vec_map::contains<0x2::object::ID, 0x22b37f90bd592b920d6acc0fc72f07e373741f3c8c1b7c9d0a2ae737a1baf3a4::credit::Credit<0xfdb2b251d970cf87000ea486bd0cc18c4997d06aae03a8c2f555f16ce1a821a2::recording_party_role::RecordingPartyRole>>(&v9.credits, &v3), 2);
        0x2::vec_map::insert<0x2::object::ID, 0x22b37f90bd592b920d6acc0fc72f07e373741f3c8c1b7c9d0a2ae737a1baf3a4::credit::Credit<0xfdb2b251d970cf87000ea486bd0cc18c4997d06aae03a8c2f555f16ce1a821a2::recording_party_role::RecordingPartyRole>>(&mut v9.credits, v3, arg3);
        let v10 = RecordingCreditAddedEvent{
            recording_id : 0x2::object::id<0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording>(arg0),
            party_id     : v3,
            display_name : *0x22b37f90bd592b920d6acc0fc72f07e373741f3c8c1b7c9d0a2ae737a1baf3a4::credit::display_name<0xfdb2b251d970cf87000ea486bd0cc18c4997d06aae03a8c2f555f16ce1a821a2::recording_party_role::RecordingPartyRole>(&arg3),
            roles        : *0x22b37f90bd592b920d6acc0fc72f07e373741f3c8c1b7c9d0a2ae737a1baf3a4::credit::roles<0xfdb2b251d970cf87000ea486bd0cc18c4997d06aae03a8c2f555f16ce1a821a2::recording_party_role::RecordingPartyRole>(&arg3),
        };
        0x2::event::emit<RecordingCreditAddedEvent>(v10);
    }

    public fun credits(arg0: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording) : &0x2::vec_map::VecMap<0x2::object::ID, 0x22b37f90bd592b920d6acc0fc72f07e373741f3c8c1b7c9d0a2ae737a1baf3a4::credit::Credit<0xfdb2b251d970cf87000ea486bd0cc18c4997d06aae03a8c2f555f16ce1a821a2::recording_party_role::RecordingPartyRole>> {
        &borrow(0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::uid(arg0)).credits
    }

    public fun has_credits(arg0: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording) : bool {
        let v0 = RecordingCreditsKey{dummy_field: false};
        0x2::dynamic_field::exists<RecordingCreditsKey>(0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::uid(arg0), v0)
    }

    fun has_role(arg0: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording, arg1: 0x2::object::ID, arg2: 0xfdb2b251d970cf87000ea486bd0cc18c4997d06aae03a8c2f555f16ce1a821a2::recording_party_role::RecordingPartyRole) : bool {
        if (has_credits(arg0)) {
            let v1 = 0x2::vec_map::try_get<0x2::object::ID, 0x22b37f90bd592b920d6acc0fc72f07e373741f3c8c1b7c9d0a2ae737a1baf3a4::credit::Credit<0xfdb2b251d970cf87000ea486bd0cc18c4997d06aae03a8c2f555f16ce1a821a2::recording_party_role::RecordingPartyRole>>(&borrow(0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::uid(arg0)).credits, &arg1);
            let v2 = &v1;
            0x1::option::is_some<0x22b37f90bd592b920d6acc0fc72f07e373741f3c8c1b7c9d0a2ae737a1baf3a4::credit::Credit<0xfdb2b251d970cf87000ea486bd0cc18c4997d06aae03a8c2f555f16ce1a821a2::recording_party_role::RecordingPartyRole>>(v2) && 0x1::vector::contains<0xfdb2b251d970cf87000ea486bd0cc18c4997d06aae03a8c2f555f16ce1a821a2::recording_party_role::RecordingPartyRole>(0x22b37f90bd592b920d6acc0fc72f07e373741f3c8c1b7c9d0a2ae737a1baf3a4::credit::roles<0xfdb2b251d970cf87000ea486bd0cc18c4997d06aae03a8c2f555f16ce1a821a2::recording_party_role::RecordingPartyRole>(0x1::option::borrow<0x22b37f90bd592b920d6acc0fc72f07e373741f3c8c1b7c9d0a2ae737a1baf3a4::credit::Credit<0xfdb2b251d970cf87000ea486bd0cc18c4997d06aae03a8c2f555f16ce1a821a2::recording_party_role::RecordingPartyRole>>(v2)), &arg2)
        } else {
            false
        }
    }

    public fun is_featured_artist(arg0: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording, arg1: 0x2::object::ID) : bool {
        has_role(arg0, arg1, 0xfdb2b251d970cf87000ea486bd0cc18c4997d06aae03a8c2f555f16ce1a821a2::recording_party_role::new_featured_role())
    }

    public fun is_primary_artist(arg0: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording, arg1: 0x2::object::ID) : bool {
        has_role(arg0, arg1, 0xfdb2b251d970cf87000ea486bd0cc18c4997d06aae03a8c2f555f16ce1a821a2::recording_party_role::new_primary_role())
    }

    public fun remove_credit(arg0: &mut 0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording, arg1: &0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::RecordingAdminCap, arg2: 0x2::object::ID) {
        let v0 = 0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::uid_mut(arg0, arg1);
        let v1 = RecordingCreditsKey{dummy_field: false};
        assert!(0x2::dynamic_field::exists<RecordingCreditsKey>(v0, v1), 3);
        let v2 = RecordingCreditsKey{dummy_field: false};
        let v3 = 0x2::dynamic_field::borrow_mut<RecordingCreditsKey, RecordingCredits>(v0, v2);
        assert!(0x2::vec_map::contains<0x2::object::ID, 0x22b37f90bd592b920d6acc0fc72f07e373741f3c8c1b7c9d0a2ae737a1baf3a4::credit::Credit<0xfdb2b251d970cf87000ea486bd0cc18c4997d06aae03a8c2f555f16ce1a821a2::recording_party_role::RecordingPartyRole>>(&v3.credits, &arg2), 4);
        let (_, _) = 0x2::vec_map::remove<0x2::object::ID, 0x22b37f90bd592b920d6acc0fc72f07e373741f3c8c1b7c9d0a2ae737a1baf3a4::credit::Credit<0xfdb2b251d970cf87000ea486bd0cc18c4997d06aae03a8c2f555f16ce1a821a2::recording_party_role::RecordingPartyRole>>(&mut v3.credits, &arg2);
        if (0x2::vec_map::is_empty<0x2::object::ID, 0x22b37f90bd592b920d6acc0fc72f07e373741f3c8c1b7c9d0a2ae737a1baf3a4::credit::Credit<0xfdb2b251d970cf87000ea486bd0cc18c4997d06aae03a8c2f555f16ce1a821a2::recording_party_role::RecordingPartyRole>>(&v3.credits)) {
            let v6 = RecordingCreditsKey{dummy_field: false};
            let RecordingCredits { credits: v7 } = 0x2::dynamic_field::remove<RecordingCreditsKey, RecordingCredits>(v0, v6);
            0x2::vec_map::destroy_empty<0x2::object::ID, 0x22b37f90bd592b920d6acc0fc72f07e373741f3c8c1b7c9d0a2ae737a1baf3a4::credit::Credit<0xfdb2b251d970cf87000ea486bd0cc18c4997d06aae03a8c2f555f16ce1a821a2::recording_party_role::RecordingPartyRole>>(v7);
        };
        let v8 = RecordingCreditRemovedEvent{
            recording_id : 0x2::object::id<0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::recording::Recording>(arg0),
            party_id     : arg2,
        };
        0x2::event::emit<RecordingCreditRemovedEvent>(v8);
    }

    // decompiled from Move bytecode v7
}

