module 0x1e6c366bfc77091d82424cf161de946714696a4798e316e4b19538c354715606::name_gen {
    public fun new_female_name(arg0: &mut 0x2::random::RandomGenerator) : 0x1::string::String {
        let v0 = 0x1::string::utf8(b"");
        let v1 = if (0x2::random::generate_bool(arg0)) {
            0x1e6c366bfc77091d82424cf161de946714696a4798e316e4b19538c354715606::consonant::select(0x2::random::generate_u8_in_range(arg0, 0, 30), 0x2::random::generate_u8_in_range(arg0, 0, 30))
        } else {
            0x1e6c366bfc77091d82424cf161de946714696a4798e316e4b19538c354715606::last_name::select(0x2::random::generate_u16_in_range(arg0, 0, 1481))
        };
        0x1::string::append(&mut v0, 0x1e6c366bfc77091d82424cf161de946714696a4798e316e4b19538c354715606::female::select(0x2::random::generate_u16_in_range(arg0, 0, 341)));
        0x1::string::append_utf8(&mut v0, b" ");
        0x1::string::append(&mut v0, v1);
        v0
    }

    public fun new_male_name(arg0: &mut 0x2::random::RandomGenerator) : 0x1::string::String {
        let v0 = 0x1::string::utf8(b"");
        let v1 = if (0x2::random::generate_bool(arg0)) {
            0x1e6c366bfc77091d82424cf161de946714696a4798e316e4b19538c354715606::consonant::select(0x2::random::generate_u8_in_range(arg0, 0, 30), 0x2::random::generate_u8_in_range(arg0, 0, 30))
        } else {
            0x1e6c366bfc77091d82424cf161de946714696a4798e316e4b19538c354715606::last_name::select(0x2::random::generate_u16_in_range(arg0, 0, 1481))
        };
        0x1::string::append(&mut v0, 0x1e6c366bfc77091d82424cf161de946714696a4798e316e4b19538c354715606::male::select(0x2::random::generate_u16_in_range(arg0, 0, 343)));
        0x1::string::append_utf8(&mut v0, b" ");
        0x1::string::append(&mut v0, v1);
        v0
    }

    // decompiled from Move bytecode v7
}

