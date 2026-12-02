module 0xd965c11358e7c4c38c4e64a2666ba1b7386190b132841ac1b20a109fa414d4d0::cursor {
    struct Cursor has copy, drop, store {
        pos0: u16,
        pos1: u16,
        pos2: vector<u8>,
    }

    public fun new(arg0: u16, arg1: u16) : Cursor {
        Cursor{
            pos0 : arg0,
            pos1 : arg1,
            pos2 : b"",
        }
    }

    public fun to_string(arg0: &Cursor) : 0x1::string::String {
        let v0 = to_cell(arg0);
        0xd965c11358e7c4c38c4e64a2666ba1b7386190b132841ac1b20a109fa414d4d0::cell::to_string(&v0)
    }

    public fun to_values(arg0: &Cursor) : (u16, u16) {
        (arg0.pos0, arg0.pos1)
    }

    public fun can_move_to(arg0: &Cursor, arg1: u8) : bool {
        let v0 = &arg0.pos0;
        let v1 = &arg0.pos1;
        let v2 = arg1 & 1 > 0;
        let v3 = arg1 & 8 > 0;
        (v2 && *v0 > 0 || !v2) && (v3 && *v1 > 0 || !v3)
    }

    public fun col(arg0: &Cursor) : u16 {
        arg0.pos1
    }

    public fun from_bcs(arg0: &mut 0x2::bcs::BCS) : Cursor {
        let v0 = b"";
        let v1 = 0;
        while (v1 < 0x2::bcs::peel_vec_length(arg0)) {
            0x1::vector::push_back<u8>(&mut v0, 0x2::bcs::peel_u8(arg0));
            v1 = v1 + 1;
        };
        Cursor{
            pos0 : 0x2::bcs::peel_u16(arg0),
            pos1 : 0x2::bcs::peel_u16(arg0),
            pos2 : v0,
        }
    }

    public fun from_bytes(arg0: vector<u8>) : Cursor {
        let v0 = 0x2::bcs::new(arg0);
        let v1 = &mut v0;
        from_bcs(v1)
    }

    public fun from_cell(arg0: &0xd965c11358e7c4c38c4e64a2666ba1b7386190b132841ac1b20a109fa414d4d0::cell::Cell) : Cursor {
        let (v0, v1) = 0xd965c11358e7c4c38c4e64a2666ba1b7386190b132841ac1b20a109fa414d4d0::cell::to_values(arg0);
        Cursor{
            pos0 : v0,
            pos1 : v1,
            pos2 : b"",
        }
    }

    public fun move_back(arg0: &mut Cursor) {
        assert!(0x1::vector::length<u8>(&arg0.pos2) > 0, 1);
        let v0 = 0x1::vector::pop_back<u8>(&mut arg0.pos2);
        let v1 = &v0;
        let v2 = if (*v1 == 1) {
            4
        } else if (*v1 == 2) {
            8
        } else if (*v1 == 3) {
            12
        } else if (*v1 == 4) {
            1
        } else if (*v1 == 6) {
            9
        } else if (*v1 == 8) {
            2
        } else if (*v1 == 9) {
            6
        } else {
            assert!(*v1 == 12, 13906834767048867839);
            3
        };
        move_to(arg0, v2);
        0x1::vector::pop_back<u8>(&mut arg0.pos2);
    }

    public fun move_to(arg0: &mut Cursor, arg1: u8) {
        let v0 = &mut arg0.pos0;
        let v1 = &mut arg0.pos1;
        let v2 = &mut arg0.pos2;
        if (arg1 & 1 > 0) {
            assert!(*v0 > 0, 0);
            *v0 = *v0 - 1;
        } else if (arg1 & 4 > 0) {
            *v0 = *v0 + 1;
        };
        if (arg1 & 8 > 0) {
            assert!(*v1 > 0, 0);
            *v1 = *v1 - 1;
        } else if (arg1 & 2 > 0) {
            *v1 = *v1 + 1;
        };
        0x1::vector::push_back<u8>(v2, arg1);
    }

    public fun reset(arg0: &mut Cursor, arg1: u16, arg2: u16) {
        arg0.pos0 = arg1;
        arg0.pos1 = arg2;
        arg0.pos2 = b"";
    }

    public fun row(arg0: &Cursor) : u16 {
        arg0.pos0
    }

    public fun to_cell(arg0: &Cursor) : 0xd965c11358e7c4c38c4e64a2666ba1b7386190b132841ac1b20a109fa414d4d0::cell::Cell {
        0xd965c11358e7c4c38c4e64a2666ba1b7386190b132841ac1b20a109fa414d4d0::cell::new(arg0.pos0, arg0.pos1)
    }

    public fun to_vector(arg0: &Cursor) : vector<u16> {
        let v0 = 0x1::vector::empty<u16>();
        let v1 = &mut v0;
        0x1::vector::push_back<u16>(v1, arg0.pos0);
        0x1::vector::push_back<u16>(v1, arg0.pos1);
        v0
    }

    // decompiled from Move bytecode v7
}

