module 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::art_v2 {
    public fun assemble(arg0: 0x1::string::String, arg1: 0x1::string::String, arg2: 0x1::string::String, arg3: 0x1::string::String, arg4: 0x1::string::String, arg5: 0x1::string::String, arg6: 0x1::string::String, arg7: 0x1::string::String, arg8: 0x1::string::String, arg9: 0x1::string::String, arg10: 0x1::string::String, arg11: 0x1::string::String) : 0x1::string::String {
        let v0 = 0x1::vector::empty<0x1::string::String>();
        let v1 = &mut v0;
        0x1::vector::push_back<0x1::string::String>(v1, arg0);
        0x1::vector::push_back<0x1::string::String>(v1, arg1);
        0x1::vector::push_back<0x1::string::String>(v1, arg2);
        0x1::vector::push_back<0x1::string::String>(v1, arg3);
        0x1::vector::push_back<0x1::string::String>(v1, arg4);
        0x1::vector::push_back<0x1::string::String>(v1, arg5);
        0x1::vector::push_back<0x1::string::String>(v1, arg6);
        0x1::vector::push_back<0x1::string::String>(v1, arg7);
        0x1::vector::push_back<0x1::string::String>(v1, arg8);
        0x1::vector::push_back<0x1::string::String>(v1, arg9);
        0x1::vector::push_back<0x1::string::String>(v1, arg10);
        0x1::vector::push_back<0x1::string::String>(v1, arg11);
        concat(v0)
    }

    public fun concat(arg0: vector<0x1::string::String>) : 0x1::string::String {
        let v0 = 0x1::string::utf8(b"");
        let v1 = 0;
        while (v1 < 0x1::vector::length<0x1::string::String>(&arg0)) {
            0x1::string::append(&mut v0, *0x1::vector::borrow<0x1::string::String>(&arg0, v1));
            v1 = v1 + 1;
        };
        v0
    }

    public fun identity(arg0: &0x1::string::String) : 0x1::string::String {
        *arg0
    }

    public fun xmlns() : 0x1::string::String {
        0x1::string::utf8(b"http://www.w3.org/2000/svg")
    }

    // decompiled from Move bytecode v7
}

