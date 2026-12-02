module 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::param {
    struct Param has copy, drop, store {
        value: u16,
        max_value: u16,
    }

    public fun to_string(arg0: &Param) : 0x1::string::String {
        let v0 = 0x1::u16::to_string(arg0.value);
        0x1::string::append_utf8(&mut v0, b"/");
        0x1::string::append(&mut v0, 0x1::u16::to_string(arg0.max_value));
        v0
    }

    public fun new(arg0: u16) : Param {
        Param{
            value     : arg0,
            max_value : arg0,
        }
    }

    public fun decrease(arg0: &mut Param, arg1: u16) : u16 {
        arg0.value = arg0.value - 0x1::u16::min(arg1, arg0.value);
        arg0.value
    }

    public fun deplete(arg0: &mut Param) {
        arg0.value = 0;
    }

    public(friend) fun from_bcs(arg0: &mut 0x2::bcs::BCS) : Param {
        Param{
            value     : 0x2::bcs::peel_u16(arg0),
            max_value : 0x2::bcs::peel_u16(arg0),
        }
    }

    public fun from_bytes(arg0: vector<u8>) : Param {
        let v0 = 0x2::bcs::new(arg0);
        let v1 = &mut v0;
        from_bcs(v1)
    }

    public fun is_empty(arg0: &Param) : bool {
        arg0.value == 0
    }

    public fun is_full(arg0: &Param) : bool {
        arg0.value == arg0.max_value
    }

    public fun max_value(arg0: &Param) : u16 {
        arg0.max_value
    }

    public fun reset(arg0: &mut Param) {
        arg0.value = arg0.max_value;
    }

    public fun value(arg0: &Param) : u16 {
        arg0.value
    }

    // decompiled from Move bytecode v7
}

