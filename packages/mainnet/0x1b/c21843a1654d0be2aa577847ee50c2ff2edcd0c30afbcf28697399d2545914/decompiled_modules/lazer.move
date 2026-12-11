module 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer {
    struct Frame has copy, drop {
        state_id: 0x2::object::ID,
        feed_id: u32,
        channel_ms: u64,
        payload_ts_ms: u64,
        feed_ts_ms: u64,
        price_wad: u128,
        publishers: u64,
    }

    public fun feed_id(arg0: &Frame) : u32 {
        arg0.feed_id
    }

    public fun channel_ms(arg0: &Frame) : u64 {
        arg0.channel_ms
    }

    public fun feed_ts_ms(arg0: &Frame) : u64 {
        arg0.feed_ts_ms
    }

    public fun payload_ts_ms(arg0: &Frame) : u64 {
        arg0.payload_ts_ms
    }

    public fun price_wad(arg0: &Frame) : u128 {
        arg0.price_wad
    }

    public fun publishers(arg0: &Frame) : u64 {
        arg0.publishers
    }

    public fun state_id(arg0: &Frame) : 0x2::object::ID {
        arg0.state_id
    }

    fun to_wad(arg0: 0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::i64::I64, arg1: 0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::i16::I16) : u128 {
        assert!(!0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::i64::get_is_negative(&arg0), 13836184307376848905);
        let v0 = if (0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::i16::get_is_negative(&arg1)) {
            0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::i16::get_magnitude_if_negative(&arg1)
        } else {
            assert!(0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::i16::get_magnitude_if_positive(&arg1) == 0, 13835902853874843655);
            0
        };
        assert!(v0 <= 18, 13835902866759745543);
        let v1 = 1;
        let v2 = 0;
        while (v2 < 18 - v0) {
            v1 = v1 * 10;
            v2 = v2 + 1;
        };
        let v3 = (0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::i64::get_magnitude_if_positive(&arg0) as u256) * v1;
        assert!(v3 <= 340282366920938463463374607431768211455, 13835902901119483911);
        (v3 as u128)
    }

    public fun verify(arg0: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::state::State, arg1: vector<u8>, arg2: u32, arg3: &0x2::clock::Clock) : Frame {
        let v0 = 0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::pyth_lazer::parse_and_verify_le_ecdsa_update_v2(arg0, arg3, arg1);
        let v1 = 0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::update_v2::channel(&v0);
        let v2 = 0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::update_v2::feeds_ref(&v0);
        let v3 = 0;
        let v4;
        while (v3 < 0x1::vector::length<0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::feed::Feed>(v2)) {
            if (0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::feed::feed_id(0x1::vector::borrow<0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::feed::Feed>(v2, v3)) == arg2) {
                v4 = 0x1::option::some<u64>(v3);
                /* label 4 */
                assert!(0x1::option::is_some<u64>(&v4), 13835058282915430401);
                let v5 = 0x1::vector::borrow<0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::feed::Feed>(v2, 0x1::option::destroy_some<u64>(v4));
                let v6 = 0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::feed::exponent(v5);
                assert!(0x1::option::is_some<0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::i16::I16>(&v6), 13835902720730857479);
                let v7 = 0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::feed::price(v5);
                assert!(0x1::option::is_some<0x1::option::Option<0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::i64::I64>>(&v7) && 0x1::option::is_some<0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::i64::I64>(0x1::option::borrow<0x1::option::Option<0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::i64::I64>>(&v7)), 13835339779367108611);
                let v8 = 0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::feed::feed_update_timestamp(v5);
                assert!(0x1::option::is_some<0x1::option::Option<u64>>(&v8) && 0x1::option::is_some<u64>(0x1::option::borrow<0x1::option::Option<u64>>(&v8)), 13835621262933884933);
                let v9 = 0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::feed::publisher_count(v5);
                let v10 = if (0x1::option::is_some<u16>(&v9)) {
                    (0x1::option::destroy_some<u16>(v9) as u64)
                } else {
                    0
                };
                return Frame{
                    state_id      : 0x2::object::id<0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::state::State>(arg0),
                    feed_id       : arg2,
                    channel_ms    : 0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::channel_v2::get_update_interval_ms(&v1),
                    payload_ts_ms : 0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::update_v2::timestamp(&v0) / 1000,
                    feed_ts_ms    : 0x1::option::destroy_some<u64>(0x1::option::destroy_some<0x1::option::Option<u64>>(v8)) / 1000,
                    price_wad     : to_wad(0x1::option::destroy_some<0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::i64::I64>(0x1::option::destroy_some<0x1::option::Option<0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::i64::I64>>(v7)), 0x1::option::destroy_some<0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::i16::I16>(v6)),
                    publishers    : v10,
                }
            };
            v3 = v3 + 1;
        };
        v4 = 0x1::option::none<u64>();
        /* goto 4 */
    }

    // decompiled from Move bytecode v7
}

