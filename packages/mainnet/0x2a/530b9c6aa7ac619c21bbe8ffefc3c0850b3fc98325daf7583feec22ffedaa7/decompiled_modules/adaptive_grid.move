module 0x2a530b9c6aa7ac619c21bbe8ffefc3c0850b3fc98325daf7583feec22ffedaa7::adaptive_grid {
    struct AdaptiveGrid has copy, drop, store {
        min_in: u64,
        max_in: u64,
        steps: u64,
        best_input: u64,
        best_output: u64,
        best_profit: u64,
        evaluated_count: u64,
    }

    public fun best_input(arg0: &AdaptiveGrid) : u64 {
        arg0.best_input
    }

    public fun best_output(arg0: &AdaptiveGrid) : u64 {
        arg0.best_output
    }

    public fun best_profit(arg0: &AdaptiveGrid) : u64 {
        arg0.best_profit
    }

    public fun evaluated_count(arg0: &AdaptiveGrid) : u64 {
        arg0.evaluated_count
    }

    public fun grid_input_at(arg0: &AdaptiveGrid, arg1: u64) : u64 {
        assert!(arg1 < arg0.steps, 2003);
        if (arg1 == 0) {
            return arg0.min_in
        };
        if (arg1 == arg0.steps - 1) {
            return arg0.max_in
        };
        arg0.min_in + ((((arg0.max_in - arg0.min_in) as u128) * (arg1 as u128) / ((arg0.steps - 1) as u128)) as u64)
    }

    public fun max_in(arg0: &AdaptiveGrid) : u64 {
        arg0.max_in
    }

    public fun min_in(arg0: &AdaptiveGrid) : u64 {
        arg0.min_in
    }

    public fun new_adaptive_grid(arg0: u64, arg1: u64, arg2: u64) : AdaptiveGrid {
        assert!(arg0 > 0 && arg1 >= arg0, 2001);
        assert!(arg2 >= 2, 2002);
        AdaptiveGrid{
            min_in          : arg0,
            max_in          : arg1,
            steps           : arg2,
            best_input      : 0,
            best_output     : 0,
            best_profit     : 0,
            evaluated_count : 0,
        }
    }

    public fun pick_optimal(arg0: &AdaptiveGrid) : (u64, u64) {
        (arg0.best_input, arg0.best_profit)
    }

    public fun pick_optimal_or_abort(arg0: &AdaptiveGrid, arg1: u64) : (u64, u64) {
        assert!(arg0.best_input > 0 && arg0.best_profit >= arg1, 2004);
        (arg0.best_input, arg0.best_profit)
    }

    public fun record_quote(arg0: &mut AdaptiveGrid, arg1: u64, arg2: u64) {
        arg0.evaluated_count = arg0.evaluated_count + 1;
        if (arg2 > arg1) {
            let v0 = arg2 - arg1;
            if (v0 > arg0.best_profit) {
                arg0.best_input = arg1;
                arg0.best_output = arg2;
                arg0.best_profit = v0;
            };
        };
    }

    public fun refine_around_best(arg0: &AdaptiveGrid, arg1: u64, arg2: u64) : AdaptiveGrid {
        assert!(arg2 >= 2, 2002);
        if (arg0.best_input == 0) {
            return new_adaptive_grid(arg0.min_in, arg0.max_in, arg2)
        };
        let v0 = if (arg1 > (10000 as u64)) {
            (10000 as u64)
        } else {
            arg1
        };
        let v1 = (((arg0.best_input as u128) * (v0 as u128) / 10000) as u64);
        let v2 = if (arg0.best_input > v1) {
            let v3 = arg0.best_input - v1;
            if (v3 < arg0.min_in) {
                arg0.min_in
            } else {
                v3
            }
        } else {
            arg0.min_in
        };
        let v4 = (arg0.best_input as u128) + (v1 as u128);
        let v5 = if (v4 > (arg0.max_in as u128)) {
            arg0.max_in
        } else {
            (v4 as u64)
        };
        let v6 = new_adaptive_grid(v2, v5, arg2);
        v6.best_input = arg0.best_input;
        v6.best_output = arg0.best_output;
        v6.best_profit = arg0.best_profit;
        v6
    }

    public fun steps(arg0: &AdaptiveGrid) : u64 {
        arg0.steps
    }

    // decompiled from Move bytecode v7
}

