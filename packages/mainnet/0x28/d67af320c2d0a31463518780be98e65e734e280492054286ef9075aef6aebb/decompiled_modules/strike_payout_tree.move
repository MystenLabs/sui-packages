module 0x89aea622e7bb3bdd598bde87dde40ee31c9eed4971b9546e23ec83de3c48bbba::strike_payout_tree {
    struct StrikePayoutTree has store {
        root: 0x1::option::Option<u64>,
        nodes: 0x2::table::Table<u64, PayoutNode>,
        node_count: u64,
        base: u64,
        snapshot_seq: u64,
        snapshot_active: bool,
        snapshot_base: u64,
    }

    struct PayoutSummary has copy, drop, store {
        start: u64,
        end: u64,
        max_payout_prefix_gain: u64,
    }

    struct PayoutNode has copy, drop, store {
        height: u64,
        left: 0x1::option::Option<u64>,
        right: 0x1::option::Option<u64>,
        local_start: u64,
        local_end: u64,
        snapshot_local_start: u64,
        snapshot_local_end: u64,
        snapshot_seq: u64,
        summary: PayoutSummary,
    }

    public(friend) fun new(arg0: &mut 0x2::tx_context::TxContext) : StrikePayoutTree {
        StrikePayoutTree{
            root            : 0x1::option::none<u64>(),
            nodes           : 0x2::table::new<u64, PayoutNode>(arg0),
            node_count      : 0,
            base            : 0,
            snapshot_seq    : 0,
            snapshot_active : false,
            snapshot_base   : 0,
        }
    }

    fun ad_ext(arg0: &mut StrikePayoutTree, arg1: u64, arg2: u64, arg3: bool) {
        let v0 = if (arg0.snapshot_active) {
            arg0.snapshot_seq
        } else {
            0
        };
        let v1 = &mut arg0.nodes;
        ap_ext(v1, arg0.root, arg1, arg2, arg3, v0);
    }

    fun ap_dlt(arg0: &mut StrikePayoutTree, arg1: u64, arg2: u64, arg3: bool, arg4: bool, arg5: &0x2::vec_map::VecMap<u64, u64>) {
        let v0 = 0x2::table::contains<u64, PayoutNode>(&arg0.nodes, arg1);
        let v1 = if (arg0.snapshot_active) {
            arg0.snapshot_seq
        } else {
            0
        };
        let v2 = &mut arg0.nodes;
        arg0.root = apply_at(v2, arg0.root, arg1, arg2, arg3, arg4, v1, arg5);
        let v3 = 0x2::table::contains<u64, PayoutNode>(&arg0.nodes, arg1);
        if (!v0 && v3) {
            arg0.node_count = arg0.node_count + 1;
        } else if (v0 && !v3) {
            arg0.node_count = arg0.node_count - 1;
        };
    }

    fun ap_ext(arg0: &mut 0x2::table::Table<u64, PayoutNode>, arg1: 0x1::option::Option<u64>, arg2: u64, arg3: u64, arg4: bool, arg5: u64) {
        assert!(0x1::option::is_some<u64>(&arg1), 5);
        let v0 = *0x1::option::borrow<u64>(&arg1);
        let v1 = *0x2::table::borrow<u64, PayoutNode>(arg0, v0);
        if (arg2 == v0) {
            let v2 = &mut v1;
            captr(v2, arg5);
            if (arg4) {
                let v3 = &mut v1.local_start;
                apply_net(v3, arg3, true);
            } else {
                let v4 = &mut v1.local_end;
                apply_net(v4, arg3, true);
            };
        } else if (arg2 < v0) {
            ap_ext(arg0, v1.left, arg2, arg3, arg4, arg5);
        } else {
            ap_ext(arg0, v1.right, arg2, arg3, arg4, arg5);
        };
        resum(arg0, v0, v1);
    }

    fun ap_rng(arg0: &mut StrikePayoutTree, arg1: u64, arg2: u64, arg3: u64, arg4: bool, arg5: &0x2::vec_map::VecMap<u64, u64>) {
        if (arg3 == 0) {
            return
        };
        if (arg1 == 0) {
            let v0 = &mut arg0.base;
            apply_net(v0, arg3, arg4);
            ap_dlt(arg0, arg2, arg3, false, arg4, arg5);
        } else {
            ap_dlt(arg0, arg1, arg3, true, arg4, arg5);
            if (arg2 != 1073741823) {
                ap_dlt(arg0, arg2, arg3, false, arg4, arg5);
            };
        };
    }

    fun apply_at(arg0: &mut 0x2::table::Table<u64, PayoutNode>, arg1: 0x1::option::Option<u64>, arg2: u64, arg3: u64, arg4: bool, arg5: bool, arg6: u64, arg7: &0x2::vec_map::VecMap<u64, u64>) : 0x1::option::Option<u64> {
        if (0x1::option::is_none<u64>(&arg1)) {
            assert!(arg5, 0);
            0x2::table::add<u64, PayoutNode>(arg0, arg2, nw_lf(arg3, arg4, arg6));
            return 0x1::option::some<u64>(arg2)
        };
        let v0 = *0x1::option::borrow<u64>(&arg1);
        let v1 = *0x2::table::borrow<u64, PayoutNode>(arg0, v0);
        if (arg2 == v0) {
            let v2 = &mut v1;
            captr(v2, arg6);
            if (arg4) {
                let v3 = &mut v1.local_start;
                apply_net(v3, arg3, arg5);
            } else {
                let v4 = &mut v1.local_end;
                apply_net(v4, arg3, arg5);
            };
            let v5 = if (emp_nd(v1)) {
                if (!snp_kp(&v1, arg6)) {
                    !0x2::vec_map::contains<u64, u64>(arg7, &v0)
                } else {
                    false
                }
            } else {
                false
            };
            if (v5) {
                0x2::table::remove<u64, PayoutNode>(arg0, v0);
                return jn_tr(arg0, v1.left, v1.right)
            };
            resum(arg0, v0, v1);
            return 0x1::option::some<u64>(v0)
        };
        if (arg2 < v0) {
            let v6 = apply_at(arg0, v1.left, arg2, arg3, arg4, arg5, arg6, arg7);
            v1.left = v6;
        } else {
            let v7 = apply_at(arg0, v1.right, arg2, arg3, arg4, arg5, arg6, arg7);
            v1.right = v7;
        };
        0x1::option::some<u64>(rebal(arg0, v0, v1))
    }

    fun apply_net(arg0: &mut u64, arg1: u64, arg2: bool) {
        if (arg2) {
            *arg0 = *arg0 + arg1;
        } else {
            assert!(*arg0 >= arg1, 0);
            *arg0 = *arg0 - arg1;
        };
    }

    fun bnd_sm(arg0: u64, arg1: u64) : PayoutSummary {
        PayoutSummary{
            start                  : arg0,
            end                    : arg1,
            max_payout_prefix_gain : ps_dlt(arg0, arg1, 0),
        }
    }

    fun captr(arg0: &mut PayoutNode, arg1: u64) {
        if (arg1 == 0 || arg0.snapshot_seq == arg1) {
            return
        };
        arg0.snapshot_local_start = arg0.local_start;
        arg0.snapshot_local_end = arg0.local_end;
        arg0.snapshot_seq = arg1;
    }

    fun comb(arg0: PayoutSummary, arg1: PayoutSummary) : PayoutSummary {
        PayoutSummary{
            start                  : arg0.start + arg1.start,
            end                    : arg0.end + arg1.end,
            max_payout_prefix_gain : 0x1::u64::max(arg0.max_payout_prefix_gain, ps_dlt(arg0.start, arg0.end, arg1.max_payout_prefix_gain)),
        }
    }

    fun detach_tick(arg0: &mut 0x2::table::Table<u64, PayoutNode>, arg1: 0x1::option::Option<u64>, arg2: u64) : 0x1::option::Option<u64> {
        let v0 = *0x1::option::borrow<u64>(&arg1);
        let v1 = *0x2::table::borrow<u64, PayoutNode>(arg0, v0);
        if (arg2 == v0) {
            0x2::table::remove<u64, PayoutNode>(arg0, v0);
            return jn_tr(arg0, v1.left, v1.right)
        };
        if (arg2 < v0) {
            let v2 = detach_tick(arg0, v1.left, arg2);
            v1.left = v2;
        } else {
            let v3 = detach_tick(arg0, v1.right, arg2);
            v1.right = v3;
        };
        0x1::option::some<u64>(rebal(arg0, v0, v1))
    }

    fun emp_nd(arg0: PayoutNode) : bool {
        arg0.local_start == 0 && arg0.local_end == 0
    }

    public(friend) fun ens_nd(arg0: &mut StrikePayoutTree, arg1: u64) : bool {
        let v0 = if (arg1 == 0) {
            true
        } else if (arg1 == 1073741823) {
            true
        } else {
            0x2::table::contains<u64, PayoutNode>(&arg0.nodes, arg1)
        };
        if (v0) {
            return false
        };
        assert!(arg0.node_count + 1 <= 960, 1);
        let v1 = 0x2::vec_map::empty<u64, u64>();
        ap_dlt(arg0, arg1, 0, true, true, &v1);
        true
    }

    fun fnd_hk(arg0: &0x2::table::Table<u64, PayoutNode>, arg1: 0x1::option::Option<u64>, arg2: &0x2::vec_map::VecMap<u64, u64>, arg3: &mut vector<u64>) {
        if (0x1::option::is_none<u64>(&arg1)) {
            return
        };
        let v0 = *0x1::option::borrow<u64>(&arg1);
        let v1 = *0x2::table::borrow<u64, PayoutNode>(arg0, v0);
        fnd_hk(arg0, v1.left, arg2, arg3);
        if (emp_nd(v1) && !0x2::vec_map::contains<u64, u64>(arg2, &v0)) {
            0x1::vector::push_back<u64>(arg3, v0);
        };
        fnd_hk(arg0, v1.right, arg2, arg3);
    }

    public(friend) fun has_ns(arg0: &StrikePayoutTree, arg1: u64, arg2: u64) : bool {
        (arg1 == 0 || 0x2::table::contains<u64, PayoutNode>(&arg0.nodes, arg1)) && (arg2 == 1073741823 || 0x2::table::contains<u64, PayoutNode>(&arg0.nodes, arg2))
    }

    public(friend) fun insold(arg0: &mut StrikePayoutTree, arg1: u64, arg2: u64, arg3: u64) {
        assert!(has_ns(arg0, arg1, arg2), 5);
        if (arg3 == 0) {
            return
        };
        if (arg1 == 0) {
            let v0 = &mut arg0.base;
            apply_net(v0, arg3, true);
            ad_ext(arg0, arg2, arg3, false);
        } else {
            ad_ext(arg0, arg1, arg3, true);
            if (arg2 != 1073741823) {
                ad_ext(arg0, arg2, arg3, false);
            };
        };
    }

    fun jn_tr(arg0: &mut 0x2::table::Table<u64, PayoutNode>, arg1: 0x1::option::Option<u64>, arg2: 0x1::option::Option<u64>) : 0x1::option::Option<u64> {
        if (0x1::option::is_none<u64>(&arg1)) {
            return arg2
        };
        if (0x1::option::is_none<u64>(&arg2)) {
            return arg1
        };
        let (v0, v1) = tk_min(arg0, *0x1::option::borrow<u64>(&arg2));
        let v2 = *0x2::table::borrow<u64, PayoutNode>(arg0, v0);
        v2.left = arg1;
        v2.right = v1;
        0x1::option::some<u64>(rebal(arg0, v0, v2))
    }

    public(friend) fun lb_at(arg0: &StrikePayoutTree, arg1: u64, arg2: u64) : u64 {
        pfx_py(&arg0.nodes, arg0.root, 0x89aea622e7bb3bdd598bde87dde40ee31c9eed4971b9546e23ec83de3c48bbba::range_codec::limit_tick(arg1, arg2), arg0.base)
    }

    public(friend) fun node_count(arg0: &StrikePayoutTree) : u64 {
        arg0.node_count
    }

    fun nw_lf(arg0: u64, arg1: bool, arg2: u64) : PayoutNode {
        let (v0, v1) = if (arg1) {
            (arg0, 0)
        } else {
            (0, arg0)
        };
        PayoutNode{
            height               : 1,
            left                 : 0x1::option::none<u64>(),
            right                : 0x1::option::none<u64>(),
            local_start          : v0,
            local_end            : v1,
            snapshot_local_start : 0,
            snapshot_local_end   : 0,
            snapshot_seq         : arg2,
            summary              : bnd_sm(v0, v1),
        }
    }

    public(friend) fun outmax(arg0: &StrikePayoutTree, arg1: u64, arg2: u64) : u64 {
        let v0 = if (arg1 == 0) {
            0
        } else {
            range_max(arg0, 0, arg1)
        };
        let v1 = if (arg2 == 1073741823) {
            0
        } else {
            range_max(arg0, arg2, 1073741823)
        };
        0x1::u64::max(v0, v1)
    }

    fun pfx_py(arg0: &0x2::table::Table<u64, PayoutNode>, arg1: 0x1::option::Option<u64>, arg2: u64, arg3: u64) : u64 {
        if (0x1::option::is_none<u64>(&arg1)) {
            return arg3
        };
        let v0 = *0x1::option::borrow<u64>(&arg1);
        let v1 = *0x2::table::borrow<u64, PayoutNode>(arg0, v0);
        if (arg2 <= v0) {
            return pfx_py(arg0, v1.left, arg2, arg3)
        };
        let v2 = tr_sum(arg0, v1.left);
        let v3 = &mut arg3;
        apply_net(v3, v2.start, true);
        let v4 = &mut arg3;
        apply_net(v4, v2.end, false);
        let v5 = &mut arg3;
        apply_net(v5, v1.local_start, true);
        let v6 = &mut arg3;
        apply_net(v6, v1.local_end, false);
        pfx_py(arg0, v1.right, arg2, arg3)
    }

    public(friend) fun prn_n(arg0: &mut StrikePayoutTree, arg1: u64, arg2: &0x2::vec_map::VecMap<u64, u64>) : bool {
        if (!0x2::table::contains<u64, PayoutNode>(&arg0.nodes, arg1) || 0x2::vec_map::contains<u64, u64>(arg2, &arg1)) {
            return false
        };
        let v0 = *0x2::table::borrow<u64, PayoutNode>(&arg0.nodes, arg1);
        let v1 = if (arg0.snapshot_active) {
            arg0.snapshot_seq
        } else {
            0
        };
        if (!emp_nd(v0) || snp_kp(&v0, v1)) {
            return false
        };
        let v2 = &mut arg0.nodes;
        arg0.root = detach_tick(v2, arg0.root, arg1);
        arg0.node_count = arg0.node_count - 1;
        true
    }

    fun ps_dlt(arg0: u64, arg1: u64, arg2: u64) : u64 {
        0x1::u64::saturating_sub(arg0 + arg2, arg1)
    }

    public(friend) fun range_max(arg0: &StrikePayoutTree, arg1: u64, arg2: u64) : u64 {
        let v0 = wnd_sm(&arg0.nodes, arg0.root, arg1, arg2, 0, 1073741823);
        pfx_py(&arg0.nodes, arg0.root, arg1 + 1, arg0.base) + v0.max_payout_prefix_gain
    }

    fun rebal(arg0: &mut 0x2::table::Table<u64, PayoutNode>, arg1: u64, arg2: PayoutNode) : u64 {
        let v0 = tr_ht(arg0, arg2.left);
        let v1 = tr_ht(arg0, arg2.right);
        if (v0 > v1 + 1) {
            let v3 = *0x1::option::borrow<u64>(&arg2.left);
            let v4 = *0x2::table::borrow<u64, PayoutNode>(arg0, v3);
            if (tr_ht(arg0, v4.right) > tr_ht(arg0, v4.left)) {
                let v5 = rot_l(arg0, v3, v4);
                arg2.left = 0x1::option::some<u64>(v5);
            };
            rot_r(arg0, arg1, arg2)
        } else if (v1 > v0 + 1) {
            let v6 = *0x1::option::borrow<u64>(&arg2.right);
            let v7 = *0x2::table::borrow<u64, PayoutNode>(arg0, v6);
            if (tr_ht(arg0, v7.left) > tr_ht(arg0, v7.right)) {
                let v8 = rot_r(arg0, v6, v7);
                arg2.right = 0x1::option::some<u64>(v8);
            };
            rot_l(arg0, arg1, arg2)
        } else {
            resum(arg0, arg1, arg2);
            arg1
        }
    }

    public(friend) fun remove_range(arg0: &mut StrikePayoutTree, arg1: u64, arg2: u64, arg3: u64, arg4: &0x2::vec_map::VecMap<u64, u64>) {
        ap_rng(arg0, arg1, arg2, arg3, false, arg4);
    }

    fun resum(arg0: &mut 0x2::table::Table<u64, PayoutNode>, arg1: u64, arg2: PayoutNode) {
        let (v0, v1) = tr_fct(arg0, arg2.left);
        let (v2, v3) = tr_fct(arg0, arg2.right);
        arg2.summary = comb(comb(v0, bnd_sm(arg2.local_start, arg2.local_end)), v2);
        arg2.height = 1 + 0x1::u64::max(v1, v3);
        *0x2::table::borrow_mut<u64, PayoutNode>(arg0, arg1) = arg2;
    }

    fun rot_l(arg0: &mut 0x2::table::Table<u64, PayoutNode>, arg1: u64, arg2: PayoutNode) : u64 {
        let v0 = *0x1::option::borrow<u64>(&arg2.right);
        let v1 = *0x2::table::borrow<u64, PayoutNode>(arg0, v0);
        arg2.right = v1.left;
        resum(arg0, arg1, arg2);
        v1.left = 0x1::option::some<u64>(arg1);
        resum(arg0, v0, v1);
        v0
    }

    fun rot_r(arg0: &mut 0x2::table::Table<u64, PayoutNode>, arg1: u64, arg2: PayoutNode) : u64 {
        let v0 = *0x1::option::borrow<u64>(&arg2.left);
        let v1 = *0x2::table::borrow<u64, PayoutNode>(arg0, v0);
        arg2.left = v1.right;
        resum(arg0, arg1, arg2);
        v1.right = 0x1::option::some<u64>(arg1);
        resum(arg0, v0, v1);
        v0
    }

    public(friend) fun rsv_terms(arg0: &StrikePayoutTree) : (u64, u64) {
        let v0 = arg0.base;
        let v1 = v0;
        let v2 = arg0.base;
        let v3 = v2;
        if (0x1::option::is_some<u64>(&arg0.root)) {
            let v4 = 0x2::table::borrow<u64, PayoutNode>(&arg0.nodes, *0x1::option::borrow<u64>(&arg0.root)).summary;
            v1 = v0 + v4.max_payout_prefix_gain;
            v3 = v2 + v4.start;
        };
        (v1, v3)
    }

    public(friend) fun snap_done(arg0: &mut StrikePayoutTree, arg1: &0x2::vec_map::VecMap<u64, u64>) {
        arg0.snapshot_active = false;
        let v0 = vector[];
        let v1 = &mut v0;
        fnd_hk(&arg0.nodes, arg0.root, arg1, v1);
        0x1::vector::reverse<u64>(&mut v0);
        let v2 = 0;
        while (v2 < 0x1::vector::length<u64>(&v0)) {
            let v3 = &mut arg0.nodes;
            arg0.root = detach_tick(v3, arg0.root, 0x1::vector::pop_back<u64>(&mut v0));
            arg0.node_count = arg0.node_count - 1;
            v2 = v2 + 1;
        };
        0x1::vector::destroy_empty<u64>(v0);
    }

    public(friend) fun snap_on(arg0: &mut StrikePayoutTree, arg1: u64) {
        assert!(arg1 > arg0.snapshot_seq, 4);
        arg0.snapshot_seq = arg1;
        arg0.snapshot_active = true;
        arg0.snapshot_base = arg0.base;
    }

    fun snp_kp(arg0: &PayoutNode, arg1: u64) : bool {
        if (arg1 != 0) {
            if (arg0.snapshot_seq == arg1) {
                arg0.snapshot_local_start != 0 || arg0.snapshot_local_end != 0
            } else {
                false
            }
        } else {
            false
        }
    }

    public(friend) fun snp_of(arg0: &mut StrikePayoutTree) {
        arg0.snapshot_active = false;
    }

    fun tk_min(arg0: &mut 0x2::table::Table<u64, PayoutNode>, arg1: u64) : (u64, 0x1::option::Option<u64>) {
        let v0 = *0x2::table::borrow<u64, PayoutNode>(arg0, arg1);
        if (0x1::option::is_none<u64>(&v0.left)) {
            return (arg1, v0.right)
        };
        let (v1, v2) = tk_min(arg0, *0x1::option::borrow<u64>(&v0.left));
        v0.left = v2;
        (v1, 0x1::option::some<u64>(rebal(arg0, arg1, v0)))
    }

    fun tr_fct(arg0: &0x2::table::Table<u64, PayoutNode>, arg1: 0x1::option::Option<u64>) : (PayoutSummary, u64) {
        if (0x1::option::is_none<u64>(&arg1)) {
            return (zr_sum(), 0)
        };
        let v0 = *0x2::table::borrow<u64, PayoutNode>(arg0, *0x1::option::borrow<u64>(&arg1));
        (v0.summary, v0.height)
    }

    fun tr_ht(arg0: &0x2::table::Table<u64, PayoutNode>, arg1: 0x1::option::Option<u64>) : u64 {
        if (0x1::option::is_none<u64>(&arg1)) {
            return 0
        };
        0x2::table::borrow<u64, PayoutNode>(arg0, *0x1::option::borrow<u64>(&arg1)).height
    }

    fun tr_sum(arg0: &0x2::table::Table<u64, PayoutNode>, arg1: 0x1::option::Option<u64>) : PayoutSummary {
        if (0x1::option::is_none<u64>(&arg1)) {
            return zr_sum()
        };
        0x2::table::borrow<u64, PayoutNode>(arg0, *0x1::option::borrow<u64>(&arg1)).summary
    }

    public(friend) fun walk_frozen(arg0: &StrikePayoutTree, arg1: &0x89aea622e7bb3bdd598bde87dde40ee31c9eed4971b9546e23ec83de3c48bbba::pricing::Pricer, arg2: u64, arg3: u64) : u64 {
        let v0 = if (arg0.snapshot_active) {
            if (arg0.snapshot_seq == arg3) {
                arg3 != 0
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 3);
        let v1 = 0x1::option::none<u64>();
        let v2 = &mut v1;
        let (v3, v4) = wlk_tr(&arg0.nodes, arg0.root, arg1, arg2, arg3, v2);
        0x1::u64::saturating_sub(arg0.snapshot_base + v3, v4)
    }

    public(friend) fun walk_linear(arg0: &StrikePayoutTree, arg1: &0x89aea622e7bb3bdd598bde87dde40ee31c9eed4971b9546e23ec83de3c48bbba::pricing::Pricer, arg2: u64) : u64 {
        let v0 = 0x1::option::none<u64>();
        let v1 = &mut v0;
        let (v2, v3) = wlk_tr(&arg0.nodes, arg0.root, arg1, arg2, 0, v1);
        0x1::u64::saturating_sub(arg0.base + v2, v3)
    }

    fun wlk_tr(arg0: &0x2::table::Table<u64, PayoutNode>, arg1: 0x1::option::Option<u64>, arg2: &0x89aea622e7bb3bdd598bde87dde40ee31c9eed4971b9546e23ec83de3c48bbba::pricing::Pricer, arg3: u64, arg4: u64, arg5: &mut 0x1::option::Option<u64>) : (u64, u64) {
        if (0x1::option::is_none<u64>(&arg1)) {
            return (0, 0)
        };
        let v0 = *0x1::option::borrow<u64>(&arg1);
        let v1 = *0x2::table::borrow<u64, PayoutNode>(arg0, v0);
        let (v2, v3) = wlk_tr(arg0, v1.left, arg2, arg3, arg4, arg5);
        let (v4, v5) = if (arg4 != 0 && v1.snapshot_seq == arg4) {
            (v1.snapshot_local_start, v1.snapshot_local_end)
        } else {
            (v1.local_start, v1.local_end)
        };
        let v6 = 0;
        let v7 = 0;
        if (v4 != 0 || v5 != 0) {
            let v8 = 0x89aea622e7bb3bdd598bde87dde40ee31c9eed4971b9546e23ec83de3c48bbba::pricing::up_price(arg2, 0x89aea622e7bb3bdd598bde87dde40ee31c9eed4971b9546e23ec83de3c48bbba::range_codec::strike_from_tick(v0, arg3));
            if (0x1::option::is_some<u64>(arg5)) {
                let v9 = *0x1::option::borrow<u64>(arg5);
                assert!(v8 <= v9 + 2, 2);
                if (v8 > v9) {
                    v6 = 0x52ec2d263bb9ad545d1be1c00f6779cc577ed7c0408cdea8d589c2664adc22db::math::mul_div_up(v8 - v9, v5, 1000000000);
                };
                *arg5 = 0x1::option::some<u64>(0x1::u64::min(v9, v8));
            } else {
                *arg5 = 0x1::option::some<u64>(v8);
            };
            if (v4 != v5) {
                v6 = v6 + 0x52ec2d263bb9ad545d1be1c00f6779cc577ed7c0408cdea8d589c2664adc22db::math::mul_down(v8, v4);
                v7 = 0x52ec2d263bb9ad545d1be1c00f6779cc577ed7c0408cdea8d589c2664adc22db::math::mul_down(v8, v5);
            };
        };
        let (v10, v11) = wlk_tr(arg0, v1.right, arg2, arg3, arg4, arg5);
        (v6 + v2 + v10, v7 + v3 + v11)
    }

    fun wnd_sm(arg0: &0x2::table::Table<u64, PayoutNode>, arg1: 0x1::option::Option<u64>, arg2: u64, arg3: u64, arg4: u64, arg5: u64) : PayoutSummary {
        if (0x1::option::is_none<u64>(&arg1)) {
            return zr_sum()
        };
        if (arg4 >= arg2 && arg5 <= arg3) {
            return tr_sum(arg0, arg1)
        };
        let v0 = *0x1::option::borrow<u64>(&arg1);
        let v1 = *0x2::table::borrow<u64, PayoutNode>(arg0, v0);
        if (v0 <= arg2) {
            return wnd_sm(arg0, v1.right, arg2, arg3, v0, arg5)
        };
        if (v0 >= arg3) {
            return wnd_sm(arg0, v1.left, arg2, arg3, arg4, v0)
        };
        comb(comb(wnd_sm(arg0, v1.left, arg2, arg3, arg4, v0), bnd_sm(v1.local_start, v1.local_end)), wnd_sm(arg0, v1.right, arg2, arg3, v0, arg5))
    }

    fun zr_sum() : PayoutSummary {
        PayoutSummary{
            start                  : 0,
            end                    : 0,
            max_payout_prefix_gain : 0,
        }
    }

    // decompiled from Move bytecode v7
}

