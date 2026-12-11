module 0x3f2639b1158168915808765c5f4d42438d20682d846911093e9ceefb37d542bc::competition {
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

    public(friend) fun add_score(arg0: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::admin::Version, arg1: &0x7403b09026b22f9ae2e1f7481a7e2a5f63a84fc61b4d33c7d43e9d7b6d35000c::ecosystem::Version, arg2: &mut 0x7403b09026b22f9ae2e1f7481a7e2a5f63a84fc61b4d33c7d43e9d7b6d35000c::leaderboard::LeaderboardRegistry, arg3: &CompetitionConfig, arg4: u64, arg5: address, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        0x3f2639b1158168915808765c5f4d42438d20682d846911093e9ceefb37d542bc::core_admin::version_check(arg0);
        if (0x3f2639b1158168915808765c5f4d42438d20682d846911093e9ceefb37d542bc::core_admin::competition_scoring_disabled(arg0)) {
            return
        };
        if (!arg3.is_active) {
            return
        };
        let v0 = score_for(arg3, arg4);
        if (v0 > 0) {
            0x3f2639b1158168915808765c5f4d42438d20682d846911093e9ceefb37d542bc::core_admin::add_competition_leaderboard(arg0, arg1, arg2, arg3.program_name, arg5, v0, arg6, arg7);
        };
    }

    fun assert_boost_in_range(arg0: u64) {
        assert!(arg0 <= 1000000, 2101);
    }

    entry fun new_competition_config(arg0: &mut 0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::admin::Version, arg1: u64, arg2: 0x1::ascii::String, arg3: &mut 0x2::tx_context::TxContext) {
        0x3f2639b1158168915808765c5f4d42438d20682d846911093e9ceefb37d542bc::core_admin::verify(arg0, arg3);
        assert_boost_in_range(arg1);
        let v0 = CompetitionConfig{
            id           : 0x2::object::new(arg3),
            boost_bp     : arg1,
            is_active    : true,
            program_name : arg2,
            u64_padding  : 0x1::vector::empty<u64>(),
        };
        0x3f2639b1158168915808765c5f4d42438d20682d846911093e9ceefb37d542bc::core_admin::note_competition_config(arg0, 0x2::object::id<CompetitionConfig>(&v0));
        0x2::transfer::share_object<CompetitionConfig>(v0);
    }

    entry fun resume_competition_config(arg0: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::admin::Version, arg1: &mut CompetitionConfig, arg2: &0x2::tx_context::TxContext) {
        0x3f2639b1158168915808765c5f4d42438d20682d846911093e9ceefb37d542bc::core_admin::verify(arg0, arg2);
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
        let v0 = (arg1 as u128) * (arg0.boost_bp as u128) / (0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::math::get_bp_scale() as u128);
        if (v0 > 18446744073709551615) {
            18446744073709551615
        } else {
            (v0 as u64)
        }
    }

    entry fun set_boost_bp(arg0: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::admin::Version, arg1: &mut CompetitionConfig, arg2: u64, arg3: &0x2::tx_context::TxContext) {
        0x3f2639b1158168915808765c5f4d42438d20682d846911093e9ceefb37d542bc::core_admin::verify(arg0, arg3);
        assert_boost_in_range(arg2);
        assert!(arg1.is_active, 2100);
        arg1.boost_bp = arg2;
    }

    entry fun suspend_competition_config(arg0: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::admin::Version, arg1: &mut CompetitionConfig, arg2: &0x2::tx_context::TxContext) {
        0x3f2639b1158168915808765c5f4d42438d20682d846911093e9ceefb37d542bc::core_admin::verify(arg0, arg2);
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

