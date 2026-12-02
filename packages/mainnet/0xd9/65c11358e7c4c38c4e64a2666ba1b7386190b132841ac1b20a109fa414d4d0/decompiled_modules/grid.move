module 0xd965c11358e7c4c38c4e64a2666ba1b7386190b132841ac1b20a109fa414d4d0::grid {
    struct Grid<T0> has copy, drop, store {
        grid: vector<vector<T0>>,
        rows: u16,
        cols: u16,
    }

    public fun borrow<T0>(arg0: &Grid<T0>, arg1: u16, arg2: u16) : &T0 {
        assert!(arg1 < arg0.rows && arg2 < arg0.cols, 1);
        0x1::vector::borrow<T0>(0x1::vector::borrow<vector<T0>>(&arg0.grid, (arg1 as u64)), (arg2 as u64))
    }

    public fun borrow_mut<T0>(arg0: &mut Grid<T0>, arg1: u16, arg2: u16) : &mut T0 {
        assert!(arg1 < arg0.rows && arg2 < arg0.cols, 1);
        0x1::vector::borrow_mut<T0>(0x1::vector::borrow_mut<vector<T0>>(&mut arg0.grid, (arg1 as u64)), (arg2 as u64))
    }

    public fun swap<T0>(arg0: &mut Grid<T0>, arg1: u16, arg2: u16, arg3: T0) : T0 {
        assert!(arg1 < arg0.rows && arg2 < arg0.cols, 1);
        0x1::vector::push_back<T0>(0x1::vector::borrow_mut<vector<T0>>(&mut arg0.grid, (arg1 as u64)), arg3);
        0x1::vector::swap_remove<T0>(0x1::vector::borrow_mut<vector<T0>>(&mut arg0.grid, (arg1 as u64)), (arg2 as u64))
    }

    public fun moore_neighbors<T0>(arg0: &Grid<T0>, arg1: 0xd965c11358e7c4c38c4e64a2666ba1b7386190b132841ac1b20a109fa414d4d0::cell::Cell, arg2: u16) : vector<0xd965c11358e7c4c38c4e64a2666ba1b7386190b132841ac1b20a109fa414d4d0::cell::Cell> {
        let v0 = 0x1::vector::empty<0xd965c11358e7c4c38c4e64a2666ba1b7386190b132841ac1b20a109fa414d4d0::cell::Cell>();
        let v1 = 0xd965c11358e7c4c38c4e64a2666ba1b7386190b132841ac1b20a109fa414d4d0::cell::moore_neighbors(&arg1, arg2);
        0x1::vector::reverse<0xd965c11358e7c4c38c4e64a2666ba1b7386190b132841ac1b20a109fa414d4d0::cell::Cell>(&mut v1);
        let v2 = 0;
        while (v2 < 0x1::vector::length<0xd965c11358e7c4c38c4e64a2666ba1b7386190b132841ac1b20a109fa414d4d0::cell::Cell>(&v1)) {
            let v3 = 0x1::vector::pop_back<0xd965c11358e7c4c38c4e64a2666ba1b7386190b132841ac1b20a109fa414d4d0::cell::Cell>(&mut v1);
            let (v4, v5) = 0xd965c11358e7c4c38c4e64a2666ba1b7386190b132841ac1b20a109fa414d4d0::cell::to_values(&v3);
            if (v4 < arg0.rows && v5 < arg0.cols) {
                0x1::vector::push_back<0xd965c11358e7c4c38c4e64a2666ba1b7386190b132841ac1b20a109fa414d4d0::cell::Cell>(&mut v0, v3);
            };
            v2 = v2 + 1;
        };
        0x1::vector::destroy_empty<0xd965c11358e7c4c38c4e64a2666ba1b7386190b132841ac1b20a109fa414d4d0::cell::Cell>(v1);
        v0
    }

    public fun von_neumann_neighbors<T0>(arg0: &Grid<T0>, arg1: 0xd965c11358e7c4c38c4e64a2666ba1b7386190b132841ac1b20a109fa414d4d0::cell::Cell, arg2: u16) : vector<0xd965c11358e7c4c38c4e64a2666ba1b7386190b132841ac1b20a109fa414d4d0::cell::Cell> {
        let v0 = 0x1::vector::empty<0xd965c11358e7c4c38c4e64a2666ba1b7386190b132841ac1b20a109fa414d4d0::cell::Cell>();
        let v1 = 0xd965c11358e7c4c38c4e64a2666ba1b7386190b132841ac1b20a109fa414d4d0::cell::von_neumann_neighbors(&arg1, arg2);
        0x1::vector::reverse<0xd965c11358e7c4c38c4e64a2666ba1b7386190b132841ac1b20a109fa414d4d0::cell::Cell>(&mut v1);
        let v2 = 0;
        while (v2 < 0x1::vector::length<0xd965c11358e7c4c38c4e64a2666ba1b7386190b132841ac1b20a109fa414d4d0::cell::Cell>(&v1)) {
            let v3 = 0x1::vector::pop_back<0xd965c11358e7c4c38c4e64a2666ba1b7386190b132841ac1b20a109fa414d4d0::cell::Cell>(&mut v1);
            let (v4, v5) = 0xd965c11358e7c4c38c4e64a2666ba1b7386190b132841ac1b20a109fa414d4d0::cell::to_values(&v3);
            if (v4 < rows<T0>(arg0) && v5 < cols<T0>(arg0)) {
                0x1::vector::push_back<0xd965c11358e7c4c38c4e64a2666ba1b7386190b132841ac1b20a109fa414d4d0::cell::Cell>(&mut v0, v3);
            };
            v2 = v2 + 1;
        };
        0x1::vector::destroy_empty<0xd965c11358e7c4c38c4e64a2666ba1b7386190b132841ac1b20a109fa414d4d0::cell::Cell>(v1);
        v0
    }

    public fun borrow_cell<T0>(arg0: &Grid<T0>, arg1: &0xd965c11358e7c4c38c4e64a2666ba1b7386190b132841ac1b20a109fa414d4d0::cell::Cell) : &T0 {
        let (v0, v1) = 0xd965c11358e7c4c38c4e64a2666ba1b7386190b132841ac1b20a109fa414d4d0::cell::to_values(arg1);
        assert!(v0 < arg0.rows && v1 < arg0.cols, 1);
        0x1::vector::borrow<T0>(0x1::vector::borrow<vector<T0>>(&arg0.grid, (v0 as u64)), (v1 as u64))
    }

    public fun borrow_cell_mut<T0>(arg0: &mut Grid<T0>, arg1: &0xd965c11358e7c4c38c4e64a2666ba1b7386190b132841ac1b20a109fa414d4d0::cell::Cell) : &mut T0 {
        let (v0, v1) = 0xd965c11358e7c4c38c4e64a2666ba1b7386190b132841ac1b20a109fa414d4d0::cell::to_values(arg1);
        assert!(v0 < arg0.rows && v1 < arg0.cols, 1);
        0x1::vector::borrow_mut<T0>(0x1::vector::borrow_mut<vector<T0>>(&mut arg0.grid, (v0 as u64)), (v1 as u64))
    }

    public fun cols<T0>(arg0: &Grid<T0>) : u16 {
        arg0.cols
    }

    public fun from_vector<T0>(arg0: vector<vector<T0>>) : Grid<T0> {
        assert!(0x1::vector::length<vector<T0>>(&arg0) > 0, 0);
        let v0 = 0x1::vector::length<T0>(0x1::vector::borrow<vector<T0>>(&arg0, 0));
        let v1 = &arg0;
        let v2 = 0;
        while (v2 < 0x1::vector::length<vector<T0>>(v1)) {
            assert!(0x1::vector::length<T0>(0x1::vector::borrow<vector<T0>>(v1, v2)) == v0, 0);
            v2 = v2 + 1;
        };
        Grid<T0>{
            grid : arg0,
            rows : (0x1::vector::length<vector<T0>>(&arg0) as u16),
            cols : (v0 as u16),
        }
    }

    public fun from_vector_unchecked<T0>(arg0: vector<vector<T0>>) : Grid<T0> {
        Grid<T0>{
            grid : arg0,
            rows : (0x1::vector::length<vector<T0>>(&arg0) as u16),
            cols : (0x1::vector::length<T0>(0x1::vector::borrow<vector<T0>>(&arg0, 0)) as u16),
        }
    }

    public fun inner<T0>(arg0: &Grid<T0>) : &vector<vector<T0>> {
        &arg0.grid
    }

    public fun into_vector<T0>(arg0: Grid<T0>) : vector<vector<T0>> {
        let Grid {
            grid : v0,
            rows : _,
            cols : _,
        } = arg0;
        v0
    }

    public fun rotate<T0>(arg0: &mut Grid<T0>, arg1: u8) {
        let v0 = arg1 % 4;
        if (v0 == 0) {
            return
        };
        if (v0 == 1) {
            let v1 = &mut arg0.grid;
            let v2 = (arg0.cols as u64);
            let v3 = 0x1::vector::empty<vector<T0>>();
            let v4 = 0x1::vector::pop_back<vector<T0>>(v1);
            0x1::vector::reverse<T0>(&mut v4);
            let v5 = 0;
            while (v5 < 0x1::vector::length<T0>(&v4)) {
                let v6 = 0x1::vector::empty<T0>();
                0x1::vector::push_back<T0>(&mut v6, 0x1::vector::pop_back<T0>(&mut v4));
                0x1::vector::push_back<vector<T0>>(&mut v3, v6);
                v5 = v5 + 1;
            };
            0x1::vector::destroy_empty<T0>(v4);
            let v7 = 0;
            while (v7 < (arg0.rows as u64) - 1) {
                let v8 = 0x1::vector::pop_back<vector<T0>>(v1);
                let v9 = 0;
                while (v9 < v2) {
                    0x1::vector::push_back<T0>(0x1::vector::borrow_mut<vector<T0>>(&mut v3, v2 - v9 - 1), 0x1::vector::pop_back<T0>(&mut v8));
                    v9 = v9 + 1;
                };
                0x1::vector::destroy_empty<T0>(v8);
                v7 = v7 + 1;
            };
            0x1::vector::reverse<vector<T0>>(&mut v3);
            let v10 = 0;
            while (v10 < 0x1::vector::length<vector<T0>>(&v3)) {
                0x1::vector::push_back<vector<T0>>(v1, 0x1::vector::pop_back<vector<T0>>(&mut v3));
                v10 = v10 + 1;
            };
            0x1::vector::destroy_empty<vector<T0>>(v3);
        };
        if (v0 == 2) {
            0x1::vector::reverse<vector<T0>>(&mut arg0.grid);
            let v11 = &mut arg0.grid;
            let v12 = 0;
            while (v12 < 0x1::vector::length<vector<T0>>(v11)) {
                0x1::vector::reverse<T0>(0x1::vector::borrow_mut<vector<T0>>(v11, v12));
                v12 = v12 + 1;
            };
        };
        if (v0 == 3) {
            let v13 = &mut arg0.grid;
            let v14 = (arg0.cols as u64);
            let v15 = 0x1::vector::empty<vector<T0>>();
            0x1::vector::reverse<vector<T0>>(v13);
            let v16 = 0x1::vector::pop_back<vector<T0>>(v13);
            0x1::vector::reverse<T0>(&mut v16);
            let v17 = 0;
            while (v17 < 0x1::vector::length<T0>(&v16)) {
                let v18 = 0x1::vector::empty<T0>();
                0x1::vector::push_back<T0>(&mut v18, 0x1::vector::pop_back<T0>(&mut v16));
                0x1::vector::push_back<vector<T0>>(&mut v15, v18);
                v17 = v17 + 1;
            };
            0x1::vector::destroy_empty<T0>(v16);
            let v19 = 0;
            while (v19 < (arg0.rows as u64) - 1) {
                let v20 = 0x1::vector::pop_back<vector<T0>>(v13);
                let v21 = 0;
                while (v21 < v14) {
                    0x1::vector::push_back<T0>(0x1::vector::borrow_mut<vector<T0>>(&mut v15, v14 - v21 - 1), 0x1::vector::pop_back<T0>(&mut v20));
                    v21 = v21 + 1;
                };
                0x1::vector::destroy_empty<T0>(v20);
                v19 = v19 + 1;
            };
            let v22 = 0;
            while (v22 < 0x1::vector::length<vector<T0>>(&v15)) {
                0x1::vector::push_back<vector<T0>>(v13, 0x1::vector::pop_back<vector<T0>>(&mut v15));
                v22 = v22 + 1;
            };
            0x1::vector::destroy_empty<vector<T0>>(v15);
        };
    }

    public fun rows<T0>(arg0: &Grid<T0>) : u16 {
        arg0.rows
    }

    public fun swap_cell<T0>(arg0: &mut Grid<T0>, arg1: &0xd965c11358e7c4c38c4e64a2666ba1b7386190b132841ac1b20a109fa414d4d0::cell::Cell, arg2: T0) : T0 {
        let (v0, v1) = 0xd965c11358e7c4c38c4e64a2666ba1b7386190b132841ac1b20a109fa414d4d0::cell::to_values(arg1);
        assert!(v0 < arg0.rows && v1 < arg0.cols, 1);
        swap<T0>(arg0, v0, v1, arg2)
    }

    // decompiled from Move bytecode v7
}

