module 0xa0673f7ad5e7d2de5c894373091dc679a858dbec424f17c33b0a891aaa54366b::hasui_reader {
    public fun current(arg0: &0xbde4ba4c2e274a60ce15c1cfff9e5c42e41654ac8b6d906a57efa4bd3c29f47d::staking::Staking) : (u64, u64, u64, u64, bool, bool) {
        let v0 = 0x1::bcs::to_bytes<0xbde4ba4c2e274a60ce15c1cfff9e5c42e41654ac8b6d906a57efa4bd3c29f47d::staking::Staking>(arg0);
        let (v1, v2) = decode_pause_flags(&v0);
        (0xbde4ba4c2e274a60ce15c1cfff9e5c42e41654ac8b6d906a57efa4bd3c29f47d::staking::get_total_sui(arg0), 0xbde4ba4c2e274a60ce15c1cfff9e5c42e41654ac8b6d906a57efa4bd3c29f47d::staking::get_stsui_supply(arg0), 0xbde4ba4c2e274a60ce15c1cfff9e5c42e41654ac8b6d906a57efa4bd3c29f47d::config::get_service_fee(0xbde4ba4c2e274a60ce15c1cfff9e5c42e41654ac8b6d906a57efa4bd3c29f47d::staking::get_config(arg0)), 0xbde4ba4c2e274a60ce15c1cfff9e5c42e41654ac8b6d906a57efa4bd3c29f47d::staking::get_sui_vault_amount(arg0), v1, v2)
    }

    public fun current_unless_selected(arg0: &0xbde4ba4c2e274a60ce15c1cfff9e5c42e41654ac8b6d906a57efa4bd3c29f47d::staking::Staking, arg1: &vector<bool>) : (u64, u64, u64, u64, bool, bool) {
        let v0 = true;
        if (0x1::vector::contains<bool>(arg1, &v0)) {
            return (1, 1, 1, 1, false, false)
        };
        current(arg0)
    }

    fun decode_pause_flags(arg0: &vector<u8>) : (bool, bool) {
        let v0 = 0;
        let v1 = &mut v0;
        skip(v1, 288);
        let v2 = &mut v0;
        let v3 = &mut v0;
        skip(v3, read_uleb128(arg0, v2) * 17);
        let v4 = &mut v0;
        skip(v4, 56);
        let v5 = &mut v0;
        let v6 = &mut v0;
        (read_bool(arg0, v5), read_bool(arg0, v6))
    }

    public fun pool_bcs(arg0: &0xbde4ba4c2e274a60ce15c1cfff9e5c42e41654ac8b6d906a57efa4bd3c29f47d::staking::Staking) : vector<u8> {
        0x1::bcs::to_bytes<0xbde4ba4c2e274a60ce15c1cfff9e5c42e41654ac8b6d906a57efa4bd3c29f47d::staking::Staking>(arg0)
    }

    fun read_bool(arg0: &vector<u8>, arg1: &mut u64) : bool {
        read_u8(arg0, arg1) == 1
    }

    fun read_u8(arg0: &vector<u8>, arg1: &mut u64) : u8 {
        *arg1 = *arg1 + 1;
        *0x1::vector::borrow<u8>(arg0, *arg1)
    }

    fun read_uleb128(arg0: &vector<u8>, arg1: &mut u64) : u64 {
        let v0 = 0;
        let v1 = 0;
        loop {
            let v2 = read_u8(arg0, arg1);
            v0 = v0 | ((v2 & 127) as u64) << (v1 as u8);
            if (v2 & 128 == 0) {
                break
            };
            v1 = v1 + 7;
        };
        v0
    }

    fun skip(arg0: &mut u64, arg1: u64) {
        *arg0 = *arg0 + arg1;
    }

    // decompiled from Move bytecode v7
}

