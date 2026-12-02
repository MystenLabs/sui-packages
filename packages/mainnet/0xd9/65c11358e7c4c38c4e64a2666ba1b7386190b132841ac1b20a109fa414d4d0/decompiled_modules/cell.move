module 0xd965c11358e7c4c38c4e64a2666ba1b7386190b132841ac1b20a109fa414d4d0::cell {
    struct Cell has copy, drop, store {
        pos0: u16,
        pos1: u16,
    }

    public fun to_string(arg0: &Cell) : 0x1::string::String {
        let v0 = 0x1::string::utf8(b"[");
        let Cell {
            pos0 : v1,
            pos1 : v2,
        } = *arg0;
        0x1::string::append(&mut v0, 0x1::u16::to_string(v1));
        0x1::string::append_utf8(&mut v0, b", ");
        0x1::string::append(&mut v0, 0x1::u16::to_string(v2));
        0x1::string::append_utf8(&mut v0, b"]");
        v0
    }

    public fun new(arg0: u16, arg1: u16) : Cell {
        Cell{
            pos0 : arg0,
            pos1 : arg1,
        }
    }

    public fun to_bytes(arg0: &Cell) : vector<u8> {
        0x2::bcs::to_bytes<Cell>(arg0)
    }

    public fun chebyshev_distance(arg0: &Cell, arg1: &Cell) : u16 {
        let v0 = arg0.pos0;
        let v1 = arg1.pos0;
        let v2 = if (v0 > v1) {
            v0 - v1
        } else {
            v1 - v0
        };
        let v3 = arg0.pos1;
        let v4 = arg1.pos1;
        let v5 = if (v3 > v4) {
            v3 - v4
        } else {
            v4 - v3
        };
        if (v2 > v5) {
            v2
        } else {
            v5
        }
    }

    public fun col(arg0: &Cell) : u16 {
        arg0.pos1
    }

    public fun direction_to(arg0: &Cell, arg1: &Cell) : u8 {
        let v0 = arg0.pos0;
        let v1 = arg1.pos0;
        let v2 = if (v0 > v1) {
            v0 - v1
        } else {
            v1 - v0
        };
        let v3 = arg0.pos1;
        let v4 = arg1.pos1;
        let v5 = if (v3 > v4) {
            v3 - v4
        } else {
            v4 - v3
        };
        if (v2 == 0 && v5 == 0) {
            0
        } else {
            let v7 = if (arg0.pos0 < arg1.pos0) {
                4
            } else if (arg0.pos0 > arg1.pos0) {
                1
            } else {
                0
            };
            let v8 = if (arg0.pos1 < arg1.pos1) {
                2
            } else if (arg0.pos1 > arg1.pos1) {
                8
            } else {
                0
            };
            if (v7 == 0 || v5 > v2) {
                v8
            } else if (v8 == 0 || v2 > v5) {
                v7
            } else {
                v7 | v8
            }
        }
    }

    public fun euclidean_distance(arg0: &Cell, arg1: &Cell) : u16 {
        let v0 = arg0.pos0;
        let v1 = arg1.pos0;
        let v2 = if (v0 > v1) {
            v0 - v1
        } else {
            v1 - v0
        };
        let v3 = (v2 as u32);
        let v4 = arg0.pos1;
        let v5 = arg1.pos1;
        let v6 = if (v4 > v5) {
            v4 - v5
        } else {
            v5 - v4
        };
        let v7 = (v6 as u32);
        (0x1::u32::sqrt(v3 * v3 + v7 * v7) as u16)
    }

    public fun from_bcs(arg0: &mut 0x2::bcs::BCS) : Cell {
        Cell{
            pos0 : 0x2::bcs::peel_u16(arg0),
            pos1 : 0x2::bcs::peel_u16(arg0),
        }
    }

    public fun from_bytes(arg0: vector<u8>) : Cell {
        let v0 = 0x2::bcs::new(arg0);
        let v1 = &mut v0;
        from_bcs(v1)
    }

    public fun from_vector(arg0: vector<u16>) : Cell {
        Cell{
            pos0 : *0x1::vector::borrow<u16>(&arg0, 0),
            pos1 : *0x1::vector::borrow<u16>(&arg0, 1),
        }
    }

    public fun from_world(arg0: u16, arg1: u16) : Cell {
        Cell{
            pos0 : arg1,
            pos1 : arg0,
        }
    }

    public fun is_within_bounds(arg0: &Cell, arg1: u16, arg2: u16) : bool {
        arg0.pos0 < arg1 && arg0.pos1 < arg2
    }

    public fun le(arg0: &Cell, arg1: &Cell) : bool {
        arg0.pos0 == arg1.pos0 && arg0.pos1 <= arg1.pos1 || arg0.pos0 < arg1.pos0
    }

    public fun manhattan_distance(arg0: &Cell, arg1: &Cell) : u16 {
        let v0 = arg0.pos0;
        let v1 = arg1.pos0;
        let v2 = if (v0 > v1) {
            v0 - v1
        } else {
            v1 - v0
        };
        let v3 = arg0.pos1;
        let v4 = arg1.pos1;
        let v5 = if (v3 > v4) {
            v3 - v4
        } else {
            v4 - v3
        };
        v2 + v5
    }

    public fun moore_neighbors(arg0: &Cell, arg1: u16) : vector<Cell> {
        if (arg1 == 0) {
            return 0x1::vector::empty<Cell>()
        };
        let v0 = 0x1::vector::empty<Cell>();
        let Cell {
            pos0 : v1,
            pos1 : v2,
        } = *arg0;
        let v3 = v1 - 0x1::u16::min(arg1, v1);
        let v4 = v2 - 0x1::u16::min(arg1, v2);
        let v5 = v1 + arg1;
        let v6 = v2 + arg1;
        if (v3 > v5) {
        } else {
            loop {
                if (v4 > v6) {
                } else {
                    loop {
                        if (v3 != v1 || v4 != v2) {
                            let v7 = Cell{
                                pos0 : v3,
                                pos1 : v4,
                            };
                            0x1::vector::push_back<Cell>(&mut v0, v7);
                        };
                        if (v4 >= v6) {
                            break
                        };
                        v4 = v4 + 1;
                    };
                };
                if (v3 >= v5) {
                    break
                };
                v3 = v3 + 1;
            };
        };
        v0
    }

    public fun row(arg0: &Cell) : u16 {
        arg0.pos0
    }

    public fun to_values(arg0: &Cell) : (u16, u16) {
        (arg0.pos0, arg0.pos1)
    }

    public fun to_vector(arg0: &Cell) : vector<u16> {
        let v0 = 0x1::vector::empty<u16>();
        let v1 = &mut v0;
        0x1::vector::push_back<u16>(v1, arg0.pos0);
        0x1::vector::push_back<u16>(v1, arg0.pos1);
        v0
    }

    public fun to_world(arg0: &Cell) : (u16, u16) {
        (arg0.pos1, arg0.pos0)
    }

    public fun von_neumann_neighbors(arg0: &Cell, arg1: u16) : vector<Cell> {
        if (arg1 == 0) {
            return 0x1::vector::empty<Cell>()
        };
        let v0 = 0x1::vector::empty<Cell>();
        let Cell {
            pos0 : v1,
            pos1 : v2,
        } = *arg0;
        if (arg1 == 1) {
            if (v1 > 0) {
                let v3 = Cell{
                    pos0 : v1 - 1,
                    pos1 : v2,
                };
                0x1::vector::push_back<Cell>(&mut v0, v3);
            };
            if (v2 > 0) {
                let v4 = Cell{
                    pos0 : v1,
                    pos1 : v2 - 1,
                };
                0x1::vector::push_back<Cell>(&mut v0, v4);
            };
            let v5 = Cell{
                pos0 : v1 + 1,
                pos1 : v2,
            };
            0x1::vector::push_back<Cell>(&mut v0, v5);
            let v6 = Cell{
                pos0 : v1,
                pos1 : v2 + 1,
            };
            0x1::vector::push_back<Cell>(&mut v0, v6);
            return v0
        };
        if (arg1 == 2) {
            if (v1 > 1) {
                let v7 = Cell{
                    pos0 : v1 - 2,
                    pos1 : v2,
                };
                0x1::vector::push_back<Cell>(&mut v0, v7);
            };
            if (v2 > 1) {
                let v8 = Cell{
                    pos0 : v1,
                    pos1 : v2 - 2,
                };
                0x1::vector::push_back<Cell>(&mut v0, v8);
            };
            if (v1 > 0) {
                let v9 = Cell{
                    pos0 : v1 - 1,
                    pos1 : v2,
                };
                0x1::vector::push_back<Cell>(&mut v0, v9);
            };
            if (v2 > 0) {
                let v10 = Cell{
                    pos0 : v1,
                    pos1 : v2 - 1,
                };
                0x1::vector::push_back<Cell>(&mut v0, v10);
            };
            let v11 = Cell{
                pos0 : v1 + 1,
                pos1 : v2,
            };
            0x1::vector::push_back<Cell>(&mut v0, v11);
            let v12 = Cell{
                pos0 : v1,
                pos1 : v2 + 1,
            };
            0x1::vector::push_back<Cell>(&mut v0, v12);
            let v13 = Cell{
                pos0 : v1 + 2,
                pos1 : v2,
            };
            0x1::vector::push_back<Cell>(&mut v0, v13);
            let v14 = Cell{
                pos0 : v1,
                pos1 : v2 + 2,
            };
            0x1::vector::push_back<Cell>(&mut v0, v14);
            if (v1 > 0 && v2 > 0) {
                let v15 = Cell{
                    pos0 : v1 - 1,
                    pos1 : v2 - 1,
                };
                0x1::vector::push_back<Cell>(&mut v0, v15);
            };
            if (v1 > 0) {
                let v16 = Cell{
                    pos0 : v1 - 1,
                    pos1 : v2 + 1,
                };
                0x1::vector::push_back<Cell>(&mut v0, v16);
            };
            if (v2 > 0) {
                let v17 = Cell{
                    pos0 : v1 + 1,
                    pos1 : v2 - 1,
                };
                0x1::vector::push_back<Cell>(&mut v0, v17);
            };
            let v18 = Cell{
                pos0 : v1 + 1,
                pos1 : v2 + 1,
            };
            0x1::vector::push_back<Cell>(&mut v0, v18);
            return v0
        };
        let v19 = v1 - 0x1::u16::min(arg1, v1);
        let v20 = v2 - 0x1::u16::min(arg1, v2);
        let v21 = v1 + arg1;
        let v22 = v2 + arg1;
        if (v19 > v21) {
        } else {
            loop {
                if (v20 > v22) {
                } else {
                    loop {
                        if (v19 == v1 && v20 == v2) {
                        } else {
                            let v23 = if (v19 > v1) {
                                v19 - v1
                            } else {
                                v1 - v19
                            };
                            let v24 = if (v20 > v2) {
                                v20 - v2
                            } else {
                                v2 - v20
                            };
                            if (v23 + v24 <= arg1) {
                                let v25 = Cell{
                                    pos0 : v19,
                                    pos1 : v20,
                                };
                                0x1::vector::push_back<Cell>(&mut v0, v25);
                            };
                        };
                        if (v20 >= v22) {
                            break
                        };
                        v20 = v20 + 1;
                    };
                };
                if (v19 >= v21) {
                    break
                };
                v19 = v19 + 1;
            };
        };
        v0
    }

    // decompiled from Move bytecode v7
}

