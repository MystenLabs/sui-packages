module 0x1d95364da9b97f050fc1617c024ebac88f1ba9a008707bf34b4991674d7b8bcb::solver {
    struct GridSolver {
        inputs: vector<u64>,
        amounts: vector<u64>,
        expected_hops: u64,
        quoted_hops: u64,
        exec_hops: u64,
        min_profit: u64,
        solved: bool,
        active: bool,
        best_in: u64,
        best_out: u64,
    }

    public(friend) fun begin_exec_hop(arg0: &mut GridSolver) : u64 {
        assert!(arg0.solved && arg0.exec_hops < arg0.expected_hops, 155);
        arg0.exec_hops = arg0.exec_hops + 1;
        if (arg0.active) {
            arg0.best_in
        } else {
            0
        }
    }

    public fun best_input(arg0: &GridSolver) : u64 {
        arg0.best_in
    }

    public fun best_profit(arg0: &GridSolver) : u64 {
        if (arg0.active && arg0.best_out > arg0.best_in) {
            arg0.best_out - arg0.best_in
        } else {
            0
        }
    }

    public fun choose_three(arg0: &mut GridSolver, arg1: &mut GridSolver, arg2: &mut GridSolver) {
        if (!arg0.solved) {
            solve(arg0);
        };
        if (!arg1.solved) {
            solve(arg1);
        };
        if (!arg2.solved) {
            solve(arg2);
        };
        let v0 = best_profit(arg0);
        let v1 = best_profit(arg1);
        let v2 = best_profit(arg2);
        if (v0 >= v1 && v0 >= v2) {
            disable(arg1);
            disable(arg2);
        } else if (v1 >= v2) {
            disable(arg0);
            disable(arg2);
        } else {
            disable(arg0);
            disable(arg1);
        };
        let v3 = if (arg0.active) {
            true
        } else if (arg1.active) {
            true
        } else {
            arg2.active
        };
        assert!(v3, 159);
    }

    public fun choose_two(arg0: &mut GridSolver, arg1: &mut GridSolver) {
        if (!arg0.solved) {
            solve(arg0);
        };
        if (!arg1.solved) {
            solve(arg1);
        };
        if (best_profit(arg0) >= best_profit(arg1)) {
            disable(arg1);
        } else {
            disable(arg0);
        };
        assert!(arg0.active || arg1.active, 159);
    }

    public fun disable(arg0: &mut GridSolver) {
        assert!(arg0.solved, 153);
        arg0.active = false;
        arg0.best_in = 0;
        arg0.best_out = 0;
    }

    public fun expected_output(arg0: &GridSolver) : u64 {
        arg0.best_out
    }

    public fun finalize<T0>(arg0: GridSolver, arg1: 0x2::balance::Balance<T0>, arg2: address) {
        let GridSolver {
            inputs        : _,
            amounts       : _,
            expected_hops : v2,
            quoted_hops   : _,
            exec_hops     : v4,
            min_profit    : v5,
            solved        : v6,
            active        : v7,
            best_in       : _,
            best_out      : _,
        } = arg0;
        assert!(v6 && v4 == v2, 155);
        if (v7) {
            assert!(0x2::balance::value<T0>(&arg1) >= v5, 159);
        };
        send_or_destroy<T0>(arg1, arg2);
    }

    public(friend) fun finish_quote_hop(arg0: &mut GridSolver) {
        assert!(!arg0.solved && arg0.quoted_hops < arg0.expected_hops, 155);
        arg0.quoted_hops = arg0.quoted_hops + 1;
    }

    public(friend) fun grid_len(arg0: &GridSolver) : u64 {
        0x1::vector::length<u64>(&arg0.amounts)
    }

    public fun is_active(arg0: &GridSolver) : bool {
        arg0.active
    }

    public fun min_profit(arg0: &GridSolver) : u64 {
        arg0.min_profit
    }

    public fun new(arg0: vector<u64>, arg1: u64, arg2: u64, arg3: u64, arg4: &0x2::clock::Clock) : GridSolver {
        if (arg3 > 0) {
            assert!(0x2::clock::timestamp_ms(arg4) <= arg3, 150);
        };
        assert!(arg1 >= 2, 155);
        let v0 = 0x1::vector::length<u64>(&arg0);
        assert!(v0 >= 1 && v0 <= 8, 152);
        let v1 = 0;
        while (v1 < v0) {
            let v2 = *0x1::vector::borrow<u64>(&arg0, v1);
            assert!(v2 > 0, 152);
            if (v1 > 0) {
                assert!(v2 > *0x1::vector::borrow<u64>(&arg0, v1 - 1), 152);
            };
            v1 = v1 + 1;
        };
        GridSolver{
            inputs        : arg0,
            amounts       : arg0,
            expected_hops : arg1,
            quoted_hops   : 0,
            exec_hops     : 0,
            min_profit    : arg2,
            solved        : false,
            active        : false,
            best_in       : 0,
            best_out      : 0,
        }
    }

    public(friend) fun repay_split<T0>(arg0: 0x2::balance::Balance<T0>, arg1: u64, arg2: u64) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T0>) {
        let v0 = 0x2::balance::value<T0>(&arg0);
        assert!(v0 >= arg1, 160);
        assert!(v0 - arg1 >= arg2, 159);
        (0x2::balance::split<T0>(&mut arg0, arg1), arg0)
    }

    public(friend) fun rung_amount(arg0: &GridSolver, arg1: u64) : u64 {
        *0x1::vector::borrow<u64>(&arg0.amounts, arg1)
    }

    public(friend) fun send_or_destroy<T0>(arg0: 0x2::balance::Balance<T0>, arg1: address) {
        if (0x2::balance::value<T0>(&arg0) == 0) {
            0x2::balance::destroy_zero<T0>(arg0);
        } else {
            0x2::balance::send_funds<T0>(arg0, arg1);
        };
    }

    public(friend) fun set_rung_amount(arg0: &mut GridSolver, arg1: u64, arg2: u64) {
        assert!(!arg0.solved, 153);
        *0x1::vector::borrow_mut<u64>(&mut arg0.amounts, arg1) = arg2;
    }

    public fun solve(arg0: &mut GridSolver) {
        assert!(!arg0.solved && arg0.quoted_hops == arg0.expected_hops, 155);
        arg0.solved = true;
        let v0 = 0;
        let v1 = v0;
        let v2 = 0;
        while (v2 < 0x1::vector::length<u64>(&arg0.inputs)) {
            let v3 = *0x1::vector::borrow<u64>(&arg0.inputs, v2);
            let v4 = *0x1::vector::borrow<u64>(&arg0.amounts, v2);
            if (v4 > v3) {
                let v5 = v4 - v3;
                if (v5 > v0) {
                    v1 = v5;
                    arg0.best_in = v3;
                    arg0.best_out = v4;
                };
            };
            v2 = v2 + 1;
        };
        if (v1 >= arg0.min_profit && v1 > 0) {
            arg0.active = true;
        } else {
            arg0.active = false;
            arg0.best_in = 0;
            arg0.best_out = 0;
        };
    }

    public fun solve_assert(arg0: &mut GridSolver) {
        solve(arg0);
        assert!(arg0.active, 159);
    }

    // decompiled from Move bytecode v7
}

