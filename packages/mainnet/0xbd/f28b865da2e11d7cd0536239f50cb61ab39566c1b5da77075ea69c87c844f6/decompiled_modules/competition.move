module 0xdd2794f696b4ee8616b8787c1ed2ef1d42c0efde912dc30cbae8a90fa25fc50a::competition {
    struct CompetitionConfig has key {
        id: 0x2::object::UID,
        boost_bp: u64,
        is_active: bool,
        program_name: 0x1::ascii::String,
        u64_padding: vector<u64>,
    }

    struct CompetitionStatusEvent has copy, drop {
        program_name: 0x1::ascii::String,
        is_active: bool,
    }

    public(friend) fun add_score(arg0: &0xb1e85d680af8ec0cecdf754ba7bb897ec81d8f556e7fdef459e35e7caf402bc2::admin::Version, arg1: &0xaba234775fb161cbb46640335385e5277c09c5a23e8f10045e4e7f59ab32ead1::ecosystem::Version, arg2: &mut 0xaba234775fb161cbb46640335385e5277c09c5a23e8f10045e4e7f59ab32ead1::leaderboard::LeaderboardRegistry, arg3: &CompetitionConfig, arg4: u64, arg5: address, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        0xdd2794f696b4ee8616b8787c1ed2ef1d42c0efde912dc30cbae8a90fa25fc50a::core_admin::version_check(arg0);
        if (0xdd2794f696b4ee8616b8787c1ed2ef1d42c0efde912dc30cbae8a90fa25fc50a::core_admin::competition_scoring_disabled(arg0)) {
            return
        };
        if (!arg3.is_active) {
            return
        };
        let v0 = score_for(arg3, arg4);
        if (v0 > 0) {
            0xdd2794f696b4ee8616b8787c1ed2ef1d42c0efde912dc30cbae8a90fa25fc50a::core_admin::add_competition_leaderboard(arg0, arg1, arg2, arg3.program_name, arg5, v0, arg6, arg7);
        };
    }

    fun assert_boost_in_range(arg0: u64) {
        assert!(arg0 <= 1000000, 2101);
    }

    entry fun new_competition_config(arg0: &mut 0xb1e85d680af8ec0cecdf754ba7bb897ec81d8f556e7fdef459e35e7caf402bc2::admin::Version, arg1: u64, arg2: 0x1::ascii::String, arg3: &mut 0x2::tx_context::TxContext) {
        0xdd2794f696b4ee8616b8787c1ed2ef1d42c0efde912dc30cbae8a90fa25fc50a::core_admin::verify(arg0, arg3);
        assert_boost_in_range(arg1);
        let v0 = CompetitionConfig{
            id           : 0x2::object::new(arg3),
            boost_bp     : arg1,
            is_active    : true,
            program_name : arg2,
            u64_padding  : 0x1::vector::empty<u64>(),
        };
        0xdd2794f696b4ee8616b8787c1ed2ef1d42c0efde912dc30cbae8a90fa25fc50a::core_admin::note_competition_config(arg0, 0x2::object::id<CompetitionConfig>(&v0));
        0x2::transfer::share_object<CompetitionConfig>(v0);
    }

    entry fun resume_competition_config(arg0: &0xb1e85d680af8ec0cecdf754ba7bb897ec81d8f556e7fdef459e35e7caf402bc2::admin::Version, arg1: &mut CompetitionConfig, arg2: &0x2::tx_context::TxContext) {
        0xdd2794f696b4ee8616b8787c1ed2ef1d42c0efde912dc30cbae8a90fa25fc50a::core_admin::verify(arg0, arg2);
        if (!arg1.is_active) {
            arg1.is_active = true;
            let v0 = CompetitionStatusEvent{
                program_name : arg1.program_name,
                is_active    : true,
            };
            0x2::event::emit<CompetitionStatusEvent>(v0);
        };
    }

    fun score_for(arg0: &CompetitionConfig, arg1: u64) : u64 {
        let v0 = (arg1 as u128) * (arg0.boost_bp as u128) / (0xb1e85d680af8ec0cecdf754ba7bb897ec81d8f556e7fdef459e35e7caf402bc2::math::get_bp_scale() as u128);
        if (v0 > 18446744073709551615) {
            18446744073709551615
        } else {
            (v0 as u64)
        }
    }

    entry fun set_boost_bp(arg0: &0xb1e85d680af8ec0cecdf754ba7bb897ec81d8f556e7fdef459e35e7caf402bc2::admin::Version, arg1: &mut CompetitionConfig, arg2: u64, arg3: &0x2::tx_context::TxContext) {
        0xdd2794f696b4ee8616b8787c1ed2ef1d42c0efde912dc30cbae8a90fa25fc50a::core_admin::verify(arg0, arg3);
        assert_boost_in_range(arg2);
        assert!(arg1.is_active, 2100);
        arg1.boost_bp = arg2;
    }

    entry fun suspend_competition_config(arg0: &0xb1e85d680af8ec0cecdf754ba7bb897ec81d8f556e7fdef459e35e7caf402bc2::admin::Version, arg1: &mut CompetitionConfig, arg2: &0x2::tx_context::TxContext) {
        0xdd2794f696b4ee8616b8787c1ed2ef1d42c0efde912dc30cbae8a90fa25fc50a::core_admin::verify(arg0, arg2);
        if (arg1.is_active) {
            arg1.is_active = false;
            let v0 = CompetitionStatusEvent{
                program_name : arg1.program_name,
                is_active    : false,
            };
            0x2::event::emit<CompetitionStatusEvent>(v0);
        };
    }

    // decompiled from Move bytecode v7
}

