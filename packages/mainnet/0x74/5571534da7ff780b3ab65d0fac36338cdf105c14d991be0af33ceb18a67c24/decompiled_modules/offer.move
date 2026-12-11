module 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::offer {
    struct SignedSheet has copy, drop {
        registry_id: 0x2::object::ID,
        grid_id: 0x2::object::ID,
        epoch_ms: u64,
        pricer_version: u64,
        n_leaves: u64,
        root: vector<u8>,
        key_id: u64,
    }

    struct OfferKeyV1 has copy, drop, store {
        key_id: u64,
        public_key: vector<u8>,
        valid_from_ms: u64,
        valid_until_ms: u64,
    }

    struct OfferConfigV1 has copy, drop, store {
        required: bool,
        max_age_ms: u64,
        max_lead_ms: u64,
        keys: vector<OfferKeyV1>,
    }

    struct OfferConfigKey has copy, drop, store {
        dummy_field: bool,
    }

    fun check_sheet<T0>(arg0: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: u64, arg3: u64, arg4: u64, arg5: vector<u8>, arg6: u64, arg7: &0x2::clock::Clock) : (SignedSheet, vector<u8>) {
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_version<T0>(arg0);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::assert_registry<T0>(arg1, arg0);
        let v0 = offer_config<T0>(arg0);
        let v1 = key_of(&v0.keys, arg6);
        let v2 = 0x2::clock::timestamp_ms(arg7);
        let v3 = if (arg2 % 1000 == 0) {
            if (arg2 <= v2 + v0.max_lead_ms) {
                if (v2 <= arg2 + v0.max_age_ms) {
                    if (v1.valid_from_ms <= v2) {
                        v2 < v1.valid_until_ms
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v3, 13835621520631922693);
        assert!(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::pricer_live_at<T0>(arg1, arg2) == 0x1::option::some<u64>(arg3), 13835903004198699015);
        let v4 = SignedSheet{
            registry_id    : 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::id<T0>(arg0),
            grid_id        : 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::id<T0>(arg1),
            epoch_ms       : arg2,
            pricer_version : arg3,
            n_leaves       : arg4,
            root           : arg5,
            key_id         : arg6,
        };
        (v4, v1.public_key)
    }

    fun config_mut<T0>(arg0: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>) : &mut OfferConfigV1 {
        let v0 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::extra_fields_mut<T0>(arg0);
        let v1 = OfferConfigKey{dummy_field: false};
        if (!0x2::bag::contains<OfferConfigKey>(v0, v1)) {
            let v2 = OfferConfigKey{dummy_field: false};
            0x2::bag::add<OfferConfigKey, OfferConfigV1>(v0, v2, default_config());
        };
        let v3 = OfferConfigKey{dummy_field: false};
        0x2::bag::borrow_mut<OfferConfigKey, OfferConfigV1>(v0, v3)
    }

    fun default_config() : OfferConfigV1 {
        OfferConfigV1{
            required    : false,
            max_age_ms  : 3000,
            max_lead_ms : 1000,
            keys        : 0x1::vector::empty<OfferKeyV1>(),
        }
    }

    public fun guardian_revoke_offer_key<T0>(arg0: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PAUSE_GUARDIAN>, arg3: u64, arg4: &0x2::clock::Clock) {
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_version<T0>(arg0);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_guardian<T0>(arg0, arg1, arg2);
        revoke<T0>(arg0, arg3, arg4);
    }

    fun index_of(arg0: &vector<OfferKeyV1>, arg1: u64) : u64 {
        let v0 = 0;
        let v1;
        while (v0 < 0x1::vector::length<OfferKeyV1>(arg0)) {
            if (0x1::vector::borrow<OfferKeyV1>(arg0, v0).key_id == arg1) {
                v1 = 0x1::option::some<u64>(v0);
                /* label 6 */
                assert!(0x1::option::is_some<u64>(&v1), 13835059369542156289);
                return 0x1::option::destroy_some<u64>(v1)
            };
            v0 = v0 + 1;
        };
        v1 = 0x1::option::none<u64>();
        /* goto 6 */
    }

    fun is_sound_key(arg0: &vector<u8>) : bool {
        if (0x1::vector::length<u8>(arg0) != 32) {
            return false
        };
        let v0 = *arg0;
        *0x1::vector::borrow_mut<u8>(&mut v0, 31) = *0x1::vector::borrow<u8>(&v0, 31) & 127;
        let v1 = *0x1::vector::borrow<u8>(&v0, 31) == 127;
        let v2 = 1;
        while (v1 && v2 < 31) {
            v1 = *0x1::vector::borrow<u8>(&v0, v2) == 255;
            v2 = v2 + 1;
        };
        let v3 = v1 && *0x1::vector::borrow<u8>(&v0, 0) >= 237;
        if (!v3) {
            let v5 = vector[x"0100000000000000000000000000000000000000000000000000000000000000", x"ecffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff7f", x"0000000000000000000000000000000000000000000000000000000000000000", x"26e8958fc2b227b045c3f489f2ef98f0d5dfac05d3c63339b13802886d53fc05", x"c7176a703d4dd84fba3c0b760d10670f2a2053fa2c39ccc64ec7fd7792ac037a"];
            !0x1::vector::contains<vector<u8>>(&v5, &v0)
        } else {
            false
        }
    }

    fun key_of(arg0: &vector<OfferKeyV1>, arg1: u64) : OfferKeyV1 {
        *0x1::vector::borrow<OfferKeyV1>(arg0, index_of(arg0, arg1))
    }

    fun message_of(arg0: &SignedSheet) : vector<u8> {
        sheet_message(arg0.registry_id, arg0.grid_id, arg0.epoch_ms, arg0.pricer_version, arg0.n_leaves, arg0.key_id, &arg0.root)
    }

    public fun offer_config<T0>(arg0: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>) : OfferConfigV1 {
        let v0 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::extra_fields<T0>(arg0);
        let v1 = OfferConfigKey{dummy_field: false};
        if (0x2::bag::contains<OfferConfigKey>(v0, v1)) {
            let v3 = OfferConfigKey{dummy_field: false};
            *0x2::bag::borrow<OfferConfigKey, OfferConfigV1>(v0, v3)
        } else {
            default_config()
        }
    }

    public fun offer_required<T0>(arg0: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>) : bool {
        let v0 = offer_config<T0>(arg0);
        v0.required
    }

    fun push_be(arg0: &mut vector<u8>, arg1: u64) {
        let v0 = 0x1::bcs::to_bytes<u64>(&arg1);
        0x1::vector::reverse<u8>(&mut v0);
        0x1::vector::append<u8>(arg0, v0);
    }

    public fun remove_offer_key<T0>(arg0: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg2: u64) {
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_version<T0>(arg0);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_admin<T0>(arg0, arg1);
        let v0 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::id<T0>(arg0);
        let v1 = config_mut<T0>(arg0);
        let v2 = 0x1::vector::remove<OfferKeyV1>(&mut v1.keys, index_of(&v1.keys, arg2));
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_offer_key_event(v0, arg2, v2.public_key, v2.valid_from_ms, v2.valid_until_ms, true);
    }

    public fun report_equivocation<T0>(arg0: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: u64, arg3: u64, arg4: u64, arg5: vector<u8>, arg6: u64, arg7: vector<u8>, arg8: u64, arg9: u64, arg10: vector<u8>, arg11: u64, arg12: vector<u8>, arg13: &0x2::clock::Clock, arg14: &0x2::tx_context::TxContext) {
        let v0 = if (arg5 != arg10) {
            true
        } else if (arg4 != arg9) {
            true
        } else {
            arg3 != arg8
        };
        assert!(v0, 13837028985710444559);
        let v1 = verify_sheet<T0>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg13);
        let v2 = verify_sheet<T0>(arg0, arg1, arg2, arg8, arg9, arg10, arg11, arg12, arg13);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::pause_accepts_for_dispute<T0>(arg0);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_report_equivocation_event(v1.registry_id, v1.grid_id, arg2, v1.root, v2.root, arg6, arg11, 0x2::tx_context::sender(arg14));
    }

    fun revoke<T0>(arg0: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: u64, arg2: &0x2::clock::Clock) {
        let v0 = 0x2::clock::timestamp_ms(arg2);
        let v1 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::id<T0>(arg0);
        let v2 = config_mut<T0>(arg0);
        let v3 = 0x1::vector::borrow_mut<OfferKeyV1>(&mut v2.keys, index_of(&v2.keys, arg1));
        if (v3.valid_until_ms > v0) {
            v3.valid_until_ms = v0;
        };
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_offer_key_event(v1, arg1, v3.public_key, v3.valid_from_ms, v3.valid_until_ms, false);
    }

    public fun revoke_offer_key<T0>(arg0: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg2: u64, arg3: &0x2::clock::Clock) {
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_version<T0>(arg0);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_admin<T0>(arg0, arg1);
        revoke<T0>(arg0, arg2, arg3);
    }

    public fun set_offer_key<T0>(arg0: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg2: u64, arg3: vector<u8>, arg4: u64, arg5: u64) {
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_version<T0>(arg0);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_admin<T0>(arg0, arg1);
        assert!(is_sound_key(&arg3) && arg4 < arg5, 13836184754053447689);
        let v0 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::id<T0>(arg0);
        let v1 = config_mut<T0>(arg0);
        let v2 = OfferKeyV1{
            key_id         : arg2,
            public_key     : arg3,
            valid_from_ms  : arg4,
            valid_until_ms : arg5,
        };
        let v3 = &v1.keys;
        let v4 = 0;
        let v5;
        while (v4 < 0x1::vector::length<OfferKeyV1>(v3)) {
            if (0x1::vector::borrow<OfferKeyV1>(v3, v4).key_id == arg2) {
                v5 = 0x1::option::some<u64>(v4);
                /* label 12 */
                if (0x1::option::is_some<u64>(&v5)) {
                    *0x1::vector::borrow_mut<OfferKeyV1>(&mut v1.keys, 0x1::option::destroy_some<u64>(v5)) = v2;
                } else {
                    assert!(0x1::vector::length<OfferKeyV1>(&v1.keys) < 4, 13836747738366869517);
                    0x1::vector::push_back<OfferKeyV1>(&mut v1.keys, v2);
                };
                0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_offer_key_event(v0, arg2, arg3, arg4, arg5, false);
                return
            };
            v4 = v4 + 1;
        };
        v5 = 0x1::option::none<u64>();
        /* goto 12 */
    }

    public fun set_offer_policy<T0>(arg0: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg2: bool, arg3: u64, arg4: u64) {
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_version<T0>(arg0);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_admin<T0>(arg0, arg1);
        assert!(arg3 <= 10000 && arg4 <= 10000, 13836466499613229067);
        let v0 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::id<T0>(arg0);
        let v1 = config_mut<T0>(arg0);
        v1.required = arg2;
        v1.max_age_ms = arg3;
        v1.max_lead_ms = arg4;
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_offer_policy_event(v0, arg2, arg3, arg4);
    }

    public(friend) fun sheet_fields(arg0: &SignedSheet) : (0x2::object::ID, 0x2::object::ID, u64, u64, u64, vector<u8>, u64) {
        (arg0.registry_id, arg0.grid_id, arg0.epoch_ms, arg0.pricer_version, arg0.n_leaves, arg0.root, arg0.key_id)
    }

    public fun sheet_message(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: &vector<u8>) : vector<u8> {
        let v0 = b"PARCHMENT_TAP_SHEET_V1";
        0x1::vector::append<u8>(&mut v0, 0x2::object::id_to_bytes(&arg0));
        0x1::vector::append<u8>(&mut v0, 0x2::object::id_to_bytes(&arg1));
        let v1 = &mut v0;
        push_be(v1, arg2);
        let v2 = &mut v0;
        push_be(v2, arg3);
        let v3 = &mut v0;
        push_be(v3, arg4);
        let v4 = &mut v0;
        push_be(v4, arg5);
        0x1::vector::append<u8>(&mut v0, *arg6);
        v0
    }

    public fun verify_sheet<T0>(arg0: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: u64, arg3: u64, arg4: u64, arg5: vector<u8>, arg6: u64, arg7: vector<u8>, arg8: &0x2::clock::Clock) : SignedSheet {
        let (v0, v1) = check_sheet<T0>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg8);
        let v2 = v1;
        let v3 = v0;
        let v4 = message_of(&v3);
        assert!(0x2::ed25519::ed25519_verify(&arg7, &v2, &v4), 13835339968345669635);
        v3
    }

    // decompiled from Move bytecode v7
}

