module 0xdf1c0b616da3ea8485c886bee911b756f1dd04265e46624f61db2c832ba82628::yeti_game {
    struct CampaignAdminCap has store, key {
        id: 0x2::object::UID,
    }

    struct CampaignPool has key {
        id: 0x2::object::UID,
        organizer: address,
        balance: 0x2::balance::Balance<0x2::sui::SUI>,
        total_distributed_mist: u64,
        payouts_count: u64,
    }

    struct LeaderboardEntry has copy, drop, store {
        player: address,
        character_id: 0x1::string::String,
        score: u64,
        distance_m: u64,
    }

    struct SeasonLeaderboard has key {
        id: 0x2::object::UID,
        entries: vector<LeaderboardEntry>,
    }

    struct YetiRunnerPass has store, key {
        id: 0x2::object::UID,
        owner: address,
        claimed_lofi_coins: u64,
        best_score: u64,
        best_distance_m: u64,
        total_runs_verified: u64,
    }

    struct YetiCharacterNFT has store, key {
        id: 0x2::object::UID,
        character_id: 0x1::string::String,
        name: 0x1::string::String,
        tier: 0x1::string::String,
        home_world: 0x1::string::String,
        perk_name: 0x1::string::String,
        walrus_metadata_blob_id: 0x1::string::String,
        minted_by: address,
    }

    struct RunRewardsClaimed has copy, drop {
        player: address,
        amount: u64,
        total_claimed: u64,
    }

    struct YetiMinted has copy, drop {
        player: address,
        character_id: 0x1::string::String,
        name: 0x1::string::String,
        tier: 0x1::string::String,
        walrus_metadata_blob_id: 0x1::string::String,
    }

    struct HighScoreSubmitted has copy, drop {
        player: address,
        score: u64,
        distance_m: u64,
        character_id: 0x1::string::String,
    }

    struct CampaignFunded has copy, drop {
        funder: address,
        amount_mist: u64,
        new_balance_mist: u64,
    }

    struct CampaignRewardPaid has copy, drop {
        recipient: address,
        amount_mist: u64,
        rank: u64,
    }

    public entry fun claim_run_rewards(arg0: &mut YetiRunnerPass, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(arg1 > 0, 1);
        arg0.claimed_lofi_coins = arg0.claimed_lofi_coins + arg1;
        let v0 = RunRewardsClaimed{
            player        : 0x2::tx_context::sender(arg2),
            amount        : arg1,
            total_claimed : arg0.claimed_lofi_coins,
        };
        0x2::event::emit<RunRewardsClaimed>(v0);
    }

    public entry fun create_runner_pass(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg0);
        let v1 = YetiRunnerPass{
            id                  : 0x2::object::new(arg0),
            owner               : v0,
            claimed_lofi_coins  : 0,
            best_score          : 0,
            best_distance_m     : 0,
            total_runs_verified : 0,
        };
        0x2::transfer::public_transfer<YetiRunnerPass>(v1, v0);
    }

    public entry fun distribute_campaign_reward(arg0: &CampaignAdminCap, arg1: &mut CampaignPool, arg2: address, arg3: u64, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(arg3 > 0, 1);
        assert!(0x2::balance::value<0x2::sui::SUI>(&arg1.balance) >= arg3, 3);
        arg1.total_distributed_mist = arg1.total_distributed_mist + arg3;
        arg1.payouts_count = arg1.payouts_count + 1;
        0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg1.balance, arg3), arg5), arg2);
        let v0 = CampaignRewardPaid{
            recipient   : arg2,
            amount_mist : arg3,
            rank        : arg4,
        };
        0x2::event::emit<CampaignRewardPaid>(v0);
    }

    public entry fun fund_campaign_pool(arg0: &mut CampaignPool, arg1: 0x2::coin::Coin<0x2::sui::SUI>, arg2: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::coin::value<0x2::sui::SUI>(&arg1);
        assert!(v0 > 0, 1);
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.balance, 0x2::coin::into_balance<0x2::sui::SUI>(arg1));
        let v1 = CampaignFunded{
            funder           : 0x2::tx_context::sender(arg2),
            amount_mist      : v0,
            new_balance_mist : 0x2::balance::value<0x2::sui::SUI>(&arg0.balance),
        };
        0x2::event::emit<CampaignFunded>(v1);
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg0);
        let v1 = CampaignAdminCap{id: 0x2::object::new(arg0)};
        0x2::transfer::public_transfer<CampaignAdminCap>(v1, v0);
        let v2 = CampaignPool{
            id                     : 0x2::object::new(arg0),
            organizer              : v0,
            balance                : 0x2::balance::zero<0x2::sui::SUI>(),
            total_distributed_mist : 0,
            payouts_count          : 0,
        };
        0x2::transfer::share_object<CampaignPool>(v2);
        let v3 = SeasonLeaderboard{
            id      : 0x2::object::new(arg0),
            entries : 0x1::vector::empty<LeaderboardEntry>(),
        };
        0x2::transfer::share_object<SeasonLeaderboard>(v3);
    }

    public entry fun mint_yeti_nft(arg0: vector<u8>, arg1: vector<u8>, arg2: vector<u8>, arg3: vector<u8>, arg4: vector<u8>, arg5: vector<u8>, arg6: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg6);
        let v1 = 0x1::string::utf8(arg0);
        let v2 = 0x1::string::utf8(arg1);
        let v3 = 0x1::string::utf8(arg2);
        let v4 = 0x1::string::utf8(arg5);
        let v5 = YetiMinted{
            player                  : v0,
            character_id            : v1,
            name                    : v2,
            tier                    : v3,
            walrus_metadata_blob_id : v4,
        };
        0x2::event::emit<YetiMinted>(v5);
        let v6 = YetiCharacterNFT{
            id                      : 0x2::object::new(arg6),
            character_id            : v1,
            name                    : v2,
            tier                    : v3,
            home_world              : 0x1::string::utf8(arg3),
            perk_name               : 0x1::string::utf8(arg4),
            walrus_metadata_blob_id : v4,
            minted_by               : v0,
        };
        0x2::transfer::public_transfer<YetiCharacterNFT>(v6, v0);
    }

    public entry fun submit_run_score(arg0: &mut YetiRunnerPass, arg1: u64, arg2: u64, arg3: vector<u8>, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(arg1 > 0, 2);
        if (arg1 > arg0.best_score) {
            arg0.best_score = arg1;
        };
        if (arg2 > arg0.best_distance_m) {
            arg0.best_distance_m = arg2;
        };
        arg0.total_runs_verified = arg0.total_runs_verified + 1;
        let v0 = HighScoreSubmitted{
            player       : 0x2::tx_context::sender(arg4),
            score        : arg1,
            distance_m   : arg2,
            character_id : 0x1::string::utf8(arg3),
        };
        0x2::event::emit<HighScoreSubmitted>(v0);
    }

    public entry fun submit_run_score_to_board(arg0: &mut YetiRunnerPass, arg1: &mut SeasonLeaderboard, arg2: u64, arg3: u64, arg4: vector<u8>, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(arg2 > 0, 2);
        let v0 = 0x2::tx_context::sender(arg5);
        let v1 = 0x1::string::utf8(arg4);
        if (arg2 > arg0.best_score) {
            arg0.best_score = arg2;
        };
        if (arg3 > arg0.best_distance_m) {
            arg0.best_distance_m = arg3;
        };
        arg0.total_runs_verified = arg0.total_runs_verified + 1;
        let v2 = HighScoreSubmitted{
            player       : v0,
            score        : arg2,
            distance_m   : arg3,
            character_id : v1,
        };
        0x2::event::emit<HighScoreSubmitted>(v2);
        let v3 = 0;
        let v4 = false;
        while (v3 < 0x1::vector::length<LeaderboardEntry>(&arg1.entries)) {
            let v5 = 0x1::vector::borrow_mut<LeaderboardEntry>(&mut arg1.entries, v3);
            if (v5.player == v0) {
                v4 = true;
                if (arg2 > v5.score) {
                    v5.score = arg2;
                    v5.distance_m = arg3;
                    v5.character_id = v1;
                    break
                } else {
                    break
                };
            };
            v3 = v3 + 1;
        };
        if (!v4) {
            let v6 = LeaderboardEntry{
                player       : v0,
                character_id : v1,
                score        : arg2,
                distance_m   : arg3,
            };
            0x1::vector::push_back<LeaderboardEntry>(&mut arg1.entries, v6);
        };
        let v7 = 1;
        while (v7 < 0x1::vector::length<LeaderboardEntry>(&arg1.entries)) {
            while (v7 > 0) {
                if (0x1::vector::borrow<LeaderboardEntry>(&arg1.entries, v7).score > 0x1::vector::borrow<LeaderboardEntry>(&arg1.entries, v7 - 1).score) {
                    0x1::vector::swap<LeaderboardEntry>(&mut arg1.entries, v7 - 1, v7);
                    v7 = v7 - 1;
                } else {
                    break
                };
            };
            v7 = v7 + 1;
        };
        while (0x1::vector::length<LeaderboardEntry>(&arg1.entries) > 10) {
            0x1::vector::pop_back<LeaderboardEntry>(&mut arg1.entries);
        };
    }

    // decompiled from Move bytecode v7
}

