module 0xb89453095a8466a8e0f8900b9e99cc9d744c66800dec9af6472ab9dccdb0fffa::aftermath_reader {
    public fun current<T0>(arg0: &0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::Pool<T0>, arg1: &0x2d9316f1f1a95f6d7c85a4e690ef7c359e6649773ef2c37ad7d9857adb6bef06::vault::ProtocolFeeVault, arg2: bool) : (u128, u128, u64, u64, u64, u64, u128, u128, u64, bool) {
        if (0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::flatness<T0>(arg0) != 0) {
            return (0, 0, 0, 0, 0, 0, 0, 0, 0, false)
        };
        decode_pool(0x1::bcs::to_bytes<0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::Pool<T0>>(arg0), 0x2d9316f1f1a95f6d7c85a4e690ef7c359e6649773ef2c37ad7d9857adb6bef06::vault::total_protocol_fee(arg1), arg2)
    }

    public fun current_unless_selected<T0>(arg0: &0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::Pool<T0>, arg1: &0x2d9316f1f1a95f6d7c85a4e690ef7c359e6649773ef2c37ad7d9857adb6bef06::vault::ProtocolFeeVault, arg2: bool, arg3: &vector<bool>) : (u128, u128, u64, u64, u64, u64, u128, u128, u64, bool) {
        let v0 = true;
        if (0x1::vector::contains<bool>(arg3, &v0)) {
            return (1, 1, 1, 1, 1, 1, 1, 1, 1, false)
        };
        current<T0>(arg0, arg1, arg2)
    }

    fun decode_pool(arg0: vector<u8>, arg1: u64, arg2: bool) : (u128, u128, u64, u64, u64, u64, u128, u128, u64, bool) {
        let v0 = 0xb89453095a8466a8e0f8900b9e99cc9d744c66800dec9af6472ab9dccdb0fffa::cursor::new(arg0);
        0xb89453095a8466a8e0f8900b9e99cc9d744c66800dec9af6472ab9dccdb0fffa::cursor::skip(&mut v0, 32);
        let v1 = &mut v0;
        skip_bytes(v1);
        0xb89453095a8466a8e0f8900b9e99cc9d744c66800dec9af6472ab9dccdb0fffa::cursor::skip(&mut v0, 48);
        0xb89453095a8466a8e0f8900b9e99cc9d744c66800dec9af6472ab9dccdb0fffa::cursor::skip(&mut v0, 1);
        let v2 = &mut v0;
        skip_bytes(v2);
        let v3 = &mut v0;
        skip_bytes(v3);
        let v4 = &mut v0;
        let (v5, v6) = pair_u128(v4);
        let v7 = &mut v0;
        let (v8, v9) = pair_u64(v7);
        0xb89453095a8466a8e0f8900b9e99cc9d744c66800dec9af6472ab9dccdb0fffa::cursor::skip(&mut v0, 8);
        let v10 = &mut v0;
        let (v11, v12) = pair_u64(v10);
        let v13 = &mut v0;
        let (v14, v15) = pair_u64(v13);
        0xb89453095a8466a8e0f8900b9e99cc9d744c66800dec9af6472ab9dccdb0fffa::cursor::skip(&mut v0, 34);
        if (0xb89453095a8466a8e0f8900b9e99cc9d744c66800dec9af6472ab9dccdb0fffa::cursor::boolean(&mut v0)) {
            let v16 = &mut v0;
            skip_bytes(v16);
        };
        let v17 = &mut v0;
        let (v18, v19) = pair_u128(v17);
        let (v20, v21, v22, v23, v24, v25, v26, v27, v28) = if (arg2) {
            (v5, true, v6, v8, v9, v11, v15, v18, v19)
        } else {
            (v6, true, v5, v9, v8, v12, v14, v19, v18)
        };
        (v20, v22, v23, v24, v25, v26, v27, v28, arg1, v21)
    }

    fun pair_u128(arg0: &mut 0xb89453095a8466a8e0f8900b9e99cc9d744c66800dec9af6472ab9dccdb0fffa::cursor::Cursor) : (u128, u128) {
        0xb89453095a8466a8e0f8900b9e99cc9d744c66800dec9af6472ab9dccdb0fffa::cursor::skip(arg0, 1);
        (0xb89453095a8466a8e0f8900b9e99cc9d744c66800dec9af6472ab9dccdb0fffa::cursor::read_u128(arg0), 0xb89453095a8466a8e0f8900b9e99cc9d744c66800dec9af6472ab9dccdb0fffa::cursor::read_u128(arg0))
    }

    fun pair_u64(arg0: &mut 0xb89453095a8466a8e0f8900b9e99cc9d744c66800dec9af6472ab9dccdb0fffa::cursor::Cursor) : (u64, u64) {
        0xb89453095a8466a8e0f8900b9e99cc9d744c66800dec9af6472ab9dccdb0fffa::cursor::skip(arg0, 1);
        (0xb89453095a8466a8e0f8900b9e99cc9d744c66800dec9af6472ab9dccdb0fffa::cursor::read_u64(arg0), 0xb89453095a8466a8e0f8900b9e99cc9d744c66800dec9af6472ab9dccdb0fffa::cursor::read_u64(arg0))
    }

    fun skip_bytes(arg0: &mut 0xb89453095a8466a8e0f8900b9e99cc9d744c66800dec9af6472ab9dccdb0fffa::cursor::Cursor) {
        0xb89453095a8466a8e0f8900b9e99cc9d744c66800dec9af6472ab9dccdb0fffa::cursor::skip(arg0, 0xb89453095a8466a8e0f8900b9e99cc9d744c66800dec9af6472ab9dccdb0fffa::cursor::length(arg0));
    }

    // decompiled from Move bytecode v7
}

