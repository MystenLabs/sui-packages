module 0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::takeover {
    struct ProposalMigrated has copy, drop {
        proposal_id: 0x2::object::ID,
        from_version: u64,
        to_version: u64,
    }

    struct CreatorHeartbeat has copy, drop {
        curve_id: 0x2::object::ID,
        at_ms: u64,
    }

    struct TakeoverProposed has copy, drop {
        curve_id: 0x2::object::ID,
        proposal_id: 0x2::object::ID,
        proposer: address,
        deadline_ms: u64,
    }

    struct TakeoverVoted has copy, drop {
        proposal_id: 0x2::object::ID,
        voter: address,
        amount: u64,
        total_weight: u64,
    }

    struct TakeoverUnvoted has copy, drop {
        proposal_id: 0x2::object::ID,
        voter: address,
        amount: u64,
    }

    struct TakeoverResolved has copy, drop {
        proposal_id: 0x2::object::ID,
        curve_id: 0x2::object::ID,
        succeeded: bool,
        total_weight: u64,
    }

    struct VoteReclaimed has copy, drop {
        proposal_id: 0x2::object::ID,
        voter: address,
        amount: u64,
    }

    struct TakeoverLockVoted has copy, drop {
        proposal_id: 0x2::object::ID,
        lock_id: 0x2::object::ID,
        voter: address,
        amount: u64,
        total_weight: u64,
    }

    struct TakeoverLockUnvoted has copy, drop {
        proposal_id: 0x2::object::ID,
        lock_id: 0x2::object::ID,
        voter: address,
        amount: u64,
        total_weight: u64,
    }

    struct TakeoverProposal<phantom T0> has key {
        id: 0x2::object::UID,
        curve_id: 0x2::object::ID,
        proposer: address,
        proposer_bond: u64,
        opened_at_ms: u64,
        deadline_ms: u64,
        escrow: 0x2::balance::Balance<T0>,
        votes: 0x2::table::Table<address, u64>,
        total_weight: u64,
        quorum_target: u64,
        resolved: bool,
        succeeded: bool,
        version: u64,
    }

    fun assert_proposal_version<T0>(arg0: &TakeoverProposal<T0>) {
        assert!(arg0.version == 0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::version::current(), 13853636047992389667);
    }

    public fun creator_heartbeat<T0, T1>(arg0: &0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::CreatorCap, arg1: &mut 0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::QuoteCurve<T0, T1>, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::assert_curve_version<T0, T1>(arg1);
        0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::assert_active_creator<T0, T1>(arg0, arg1);
        0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::stamp_creator_activity<T0, T1>(arg1, arg2);
        let v0 = CreatorHeartbeat{
            curve_id : 0x2::object::id<0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::QuoteCurve<T0, T1>>(arg1),
            at_ms    : 0x2::clock::timestamp_ms(arg2),
        };
        0x2::event::emit<CreatorHeartbeat>(v0);
    }

    public fun cto_cooldown_ms() : u64 {
        259200000
    }

    public fun cto_inactivity_ms() : u64 {
        432000000
    }

    public fun cto_min_vote() : u64 {
        0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::curve_supply() * 1 / 0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::constants::bps_denominator()
    }

    public fun cto_nominate_bps() : u64 {
        100
    }

    public fun cto_quorum_bps() : u64 {
        2500
    }

    public fun cto_window_ms() : u64 {
        259200000
    }

    public fun destroy_resolved_proposal<T0>(arg0: TakeoverProposal<T0>) {
        assert!(arg0.resolved, 13851385287560134681);
        assert!(0x2::balance::value<T0>(&arg0.escrow) == 0, 13859548066180104223);
        assert!(0x2::table::is_empty<address, u64>(&arg0.votes), 13859829545451913249);
        let TakeoverProposal {
            id            : v0,
            curve_id      : _,
            proposer      : _,
            proposer_bond : _,
            opened_at_ms  : _,
            deadline_ms   : _,
            escrow        : v6,
            votes         : v7,
            total_weight  : _,
            quorum_target : _,
            resolved      : _,
            succeeded     : _,
            version       : _,
        } = arg0;
        0x2::balance::destroy_zero<T0>(v6);
        0x2::table::destroy_empty<address, u64>(v7);
        0x2::object::delete(v0);
    }

    public fun migrate_proposal<T0>(arg0: &mut TakeoverProposal<T0>) {
        assert!(arg0.version < 0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::version::current(), 13853636069467226147);
        arg0.version = 0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::version::current();
        let v0 = ProposalMigrated{
            proposal_id  : 0x2::object::id<TakeoverProposal<T0>>(arg0),
            from_version : arg0.version,
            to_version   : 0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::version::current(),
        };
        0x2::event::emit<ProposalMigrated>(v0);
    }

    public fun proposal_curve_id<T0>(arg0: &TakeoverProposal<T0>) : 0x2::object::ID {
        arg0.curve_id
    }

    public fun proposal_deadline_ms<T0>(arg0: &TakeoverProposal<T0>) : u64 {
        arg0.deadline_ms
    }

    public fun proposal_escrow_value<T0>(arg0: &TakeoverProposal<T0>) : u64 {
        0x2::balance::value<T0>(&arg0.escrow)
    }

    public fun proposal_has_voter<T0>(arg0: &TakeoverProposal<T0>, arg1: address) : bool {
        0x2::table::contains<address, u64>(&arg0.votes, arg1)
    }

    public fun proposal_opened_at_ms<T0>(arg0: &TakeoverProposal<T0>) : u64 {
        arg0.opened_at_ms
    }

    public fun proposal_proposer<T0>(arg0: &TakeoverProposal<T0>) : address {
        arg0.proposer
    }

    public fun proposal_proposer_bond<T0>(arg0: &TakeoverProposal<T0>) : u64 {
        arg0.proposer_bond
    }

    public fun proposal_quorum_target<T0>(arg0: &TakeoverProposal<T0>) : u64 {
        arg0.quorum_target
    }

    public fun proposal_resolved<T0>(arg0: &TakeoverProposal<T0>) : bool {
        arg0.resolved
    }

    public fun proposal_succeeded<T0>(arg0: &TakeoverProposal<T0>) : bool {
        arg0.succeeded
    }

    public fun proposal_total_weight<T0>(arg0: &TakeoverProposal<T0>) : u64 {
        arg0.total_weight
    }

    public fun proposal_version<T0>(arg0: &TakeoverProposal<T0>) : u64 {
        arg0.version
    }

    public fun proposal_voter_weight<T0>(arg0: &TakeoverProposal<T0>, arg1: address) : u64 {
        if (0x2::table::contains<address, u64>(&arg0.votes, arg1)) {
            *0x2::table::borrow<address, u64>(&arg0.votes, arg1)
        } else {
            0
        }
    }

    public fun propose_takeover<T0, T1>(arg0: &mut 0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::QuoteCurve<T0, T1>, arg1: 0x2::coin::Coin<T0>, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::assert_curve_version<T0, T1>(arg0);
        assert!(!0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::graduated<T0, T1>(arg0), 13836184814182465537);
        assert!(!0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::paused<T0, T1>(arg0), 13842940217918619651);
        let v0 = 0x2::clock::timestamp_ms(arg2);
        assert!(v0 - 0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::last_creator_activity_ms<T0, T1>(arg0) >= 432000000, 13846317926229213189);
        let v1 = 0x2::tx_context::sender(arg3);
        assert!(v0 >= 0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::proposer_cooldown_until_ms<T0, T1>(arg0, v1), 13846599409795989511);
        assert!(!0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::has_live_takeover<T0, T1>(arg0), 13850540063765692435);
        let v2 = 0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::circulating_supply<T0, T1>(arg0);
        assert!(v2 > 0, 13851665976557961243);
        let v3 = 0x2::coin::value<T0>(&arg1);
        assert!(v3 > 0, 13851665989442863131);
        assert!(v3 >= v2 * 100 / 0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::constants::bps_denominator(), 13846880919132569609);
        let v4 = 0x2::table::new<address, u64>(arg3);
        0x2::table::add<address, u64>(&mut v4, v1, v3);
        let v5 = TakeoverProposal<T0>{
            id            : 0x2::object::new(arg3),
            curve_id      : 0x2::object::id<0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::QuoteCurve<T0, T1>>(arg0),
            proposer      : v1,
            proposer_bond : v3,
            opened_at_ms  : v0,
            deadline_ms   : v0 + 259200000,
            escrow        : 0x2::coin::into_balance<T0>(arg1),
            votes         : v4,
            total_weight  : v3,
            quorum_target : v2 * 2500 / 0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::constants::bps_denominator(),
            resolved      : false,
            succeeded     : false,
            version       : 0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::version::current(),
        };
        let v6 = 0x2::object::id<TakeoverProposal<T0>>(&v5);
        0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::set_live_takeover<T0, T1>(arg0, v6);
        let v7 = TakeoverProposed{
            curve_id    : 0x2::object::id<0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::QuoteCurve<T0, T1>>(arg0),
            proposal_id : v6,
            proposer    : v1,
            deadline_ms : v5.deadline_ms,
        };
        0x2::event::emit<TakeoverProposed>(v7);
        0x2::transfer::share_object<TakeoverProposal<T0>>(v5);
    }

    public fun reclaim_vote<T0>(arg0: &mut TakeoverProposal<T0>, arg1: address, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.resolved, 13851385210250723353);
        assert!(0x2::table::contains<address, u64>(&arg0.votes, arg1), 13851103739568848919);
        let v0 = 0x2::table::remove<address, u64>(&mut arg0.votes, arg1);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg0.escrow, v0), arg2), arg1);
        let v1 = VoteReclaimed{
            proposal_id : 0x2::object::id<TakeoverProposal<T0>>(arg0),
            voter       : arg1,
            amount      : v0,
        };
        0x2::event::emit<VoteReclaimed>(v1);
    }

    public fun resolve_takeover<T0, T1>(arg0: &mut TakeoverProposal<T0>, arg1: &mut 0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::QuoteCurve<T0, T1>, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::assert_curve_version<T0, T1>(arg1);
        assert!(arg0.curve_id == 0x2::object::id<0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::QuoteCurve<T0, T1>>(arg1), 13847444363007361035);
        let v0 = 0x2::clock::timestamp_ms(arg2);
        assert!(v0 >= arg0.deadline_ms, 13848007321550979087);
        assert!(!arg0.resolved, 13848570275799498769);
        let v1 = arg0.quorum_target;
        let v2 = if (v0 - 0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::last_creator_activity_ms<T0, T1>(arg1) >= 432000000) {
            if (v1 > 0) {
                if (arg0.total_weight > 0) {
                    arg0.total_weight >= v1
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::live_takeover_id<T0, T1>(arg1) == 0x2::object::id<TakeoverProposal<T0>>(arg0), 13847444401662066699);
        arg0.resolved = true;
        arg0.succeeded = v2;
        0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::take_live_takeover<T0, T1>(arg1);
        if (v2) {
            0x2::transfer::public_transfer<0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::CreatorCap>(0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::install_takeover_winner<T0, T1>(arg1, arg0.proposer, v0, arg3), arg0.proposer);
        } else {
            let v3 = if (arg0.total_weight >= v1) {
                0
            } else {
                v1 - arg0.total_weight
            };
            let v4 = if (v1 == 0) {
                259200000
            } else {
                (((259200000 as u128) * (v3 as u128) / (v1 as u128)) as u64)
            };
            0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::set_proposer_cooldown_until_ms<T0, T1>(arg1, arg0.proposer, v0 + v4);
        };
        let v5 = TakeoverResolved{
            proposal_id  : 0x2::object::id<TakeoverProposal<T0>>(arg0),
            curve_id     : 0x2::object::id<0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::curve::QuoteCurve<T0, T1>>(arg1),
            succeeded    : v2,
            total_weight : arg0.total_weight,
        };
        0x2::event::emit<TakeoverResolved>(v5);
    }

    public fun unvote_takeover<T0>(arg0: &mut TakeoverProposal<T0>, arg1: &0x2::clock::Clock, arg2: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        assert_proposal_version<T0>(arg0);
        assert!(!arg0.resolved, 13848570078231003153);
        assert!(0x2::clock::timestamp_ms(arg1) < arg0.deadline_ms, 13847725661890543629);
        let v0 = 0x2::tx_context::sender(arg2);
        assert!(0x2::table::contains<address, u64>(&arg0.votes, v0), 13851103370201661463);
        let v1 = if (v0 == arg0.proposer) {
            let v2 = *0x2::table::borrow<address, u64>(&arg0.votes, v0) - arg0.proposer_bond;
            assert!(v2 > 0, 13851947820901990429);
            *0x2::table::borrow_mut<address, u64>(&mut arg0.votes, v0) = arg0.proposer_bond;
            v2
        } else {
            0x2::table::remove<address, u64>(&mut arg0.votes, v0)
        };
        arg0.total_weight = arg0.total_weight - v1;
        let v3 = TakeoverUnvoted{
            proposal_id : 0x2::object::id<TakeoverProposal<T0>>(arg0),
            voter       : v0,
            amount      : v1,
        };
        0x2::event::emit<TakeoverUnvoted>(v3);
        0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg0.escrow, v1), arg2)
    }

    public fun unvote_with_lock<T0>(arg0: &mut TakeoverProposal<T0>, arg1: &mut 0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::vesting::VestingLock<T0>, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        assert_proposal_version<T0>(arg0);
        assert!(!arg0.resolved, 13848570761130803217);
        assert!(0x2::clock::timestamp_ms(arg2) < arg0.deadline_ms, 13847726344790343693);
        let v0 = 0x2::tx_context::sender(arg3);
        assert!(v0 == 0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::vesting::lock_beneficiary<T0>(arg1), 13844348653661323301);
        let v1 = 0x2::object::id<TakeoverProposal<T0>>(arg0);
        let v2 = 0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::vesting::end_lock_vote<T0>(arg1, v1);
        arg0.total_weight = arg0.total_weight - v2;
        let v3 = TakeoverLockUnvoted{
            proposal_id  : v1,
            lock_id      : 0x2::object::id<0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::vesting::VestingLock<T0>>(arg1),
            voter        : v0,
            amount       : v2,
            total_weight : arg0.total_weight,
        };
        0x2::event::emit<TakeoverLockUnvoted>(v3);
    }

    public fun vote_takeover<T0>(arg0: &mut TakeoverProposal<T0>, arg1: 0x2::coin::Coin<T0>, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        assert_proposal_version<T0>(arg0);
        assert!(!arg0.resolved, 13848569945087016977);
        assert!(0x2::clock::timestamp_ms(arg2) < arg0.deadline_ms, 13847725528746557453);
        let v0 = 0x2::coin::value<T0>(&arg1);
        assert!(v0 >= cto_min_vote(), 13850821762080833557);
        0x2::balance::join<T0>(&mut arg0.escrow, 0x2::coin::into_balance<T0>(arg1));
        let v1 = 0x2::tx_context::sender(arg3);
        if (0x2::table::contains<address, u64>(&arg0.votes, v1)) {
            *0x2::table::borrow_mut<address, u64>(&mut arg0.votes, v1) = *0x2::table::borrow<address, u64>(&arg0.votes, v1) + v0;
        } else {
            0x2::table::add<address, u64>(&mut arg0.votes, v1, v0);
        };
        arg0.total_weight = arg0.total_weight + v0;
        let v2 = TakeoverVoted{
            proposal_id  : 0x2::object::id<TakeoverProposal<T0>>(arg0),
            voter        : v1,
            amount       : v0,
            total_weight : arg0.total_weight,
        };
        0x2::event::emit<TakeoverVoted>(v2);
    }

    public fun vote_with_lock<T0>(arg0: &mut TakeoverProposal<T0>, arg1: &mut 0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::vesting::VestingLock<T0>, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        assert_proposal_version<T0>(arg0);
        assert!(!arg0.resolved, 13848570640871718929);
        assert!(0x2::clock::timestamp_ms(arg2) < arg0.deadline_ms, 13847726224531259405);
        assert!(0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::vesting::lock_curve_id<T0>(arg1) == arg0.curve_id, 13847444753849384971);
        let v0 = 0x2::object::id<TakeoverProposal<T0>>(arg0);
        let v1 = 0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::vesting::begin_lock_vote<T0>(arg1, v0, arg0.deadline_ms, arg3);
        assert!(v1 >= cto_min_vote(), 13850822466455470101);
        arg0.total_weight = arg0.total_weight + v1;
        let v2 = TakeoverLockVoted{
            proposal_id  : v0,
            lock_id      : 0x2::object::id<0x12cef1403b5eaf1d03b8c34e8902dc0abe4b5496ed7727e0f05b3e244e056fc3::vesting::VestingLock<T0>>(arg1),
            voter        : 0x2::tx_context::sender(arg3),
            amount       : v1,
            total_weight : arg0.total_weight,
        };
        0x2::event::emit<TakeoverLockVoted>(v2);
    }

    // decompiled from Move bytecode v7
}

