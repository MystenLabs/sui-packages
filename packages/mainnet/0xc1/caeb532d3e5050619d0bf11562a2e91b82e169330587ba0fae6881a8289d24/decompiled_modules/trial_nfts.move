module 0xc1caeb532d3e5050619d0bf11562a2e91b82e169330587ba0fae6881a8289d24::trial_nfts {
    struct TRIAL_NFTS has drop {
        dummy_field: bool,
    }

    struct AdminCap has store, key {
        id: 0x2::object::UID,
    }

    struct Trial has copy, drop, store {
        tier: u8,
        nft_id: 0x2::object::ID,
        granted_at_ms: u64,
        ends_at_ms: u64,
    }

    struct TrialRegistry has key {
        id: 0x2::object::UID,
        trials: 0x2::table::Table<address, Trial>,
        total_silver_granted: u64,
        total_golden_granted: u64,
        paused: bool,
        version: u64,
    }

    struct TrialNFT has key {
        id: 0x2::object::UID,
        name: 0x1::string::String,
        description: 0x1::string::String,
        image_url: 0x1::string::String,
        tier: u8,
        granted_at_ms: u64,
        owner: address,
    }

    struct TrialGranted has copy, drop {
        nft_id: 0x2::object::ID,
        recipient: address,
        tier: u8,
        ends_at_ms: u64,
        granted_by: address,
        timestamp_ms: u64,
    }

    struct TrialExtended has copy, drop {
        holder: address,
        tier: u8,
        ends_at_ms: u64,
        extended_by: address,
        timestamp_ms: u64,
    }

    struct TrialEnded has copy, drop {
        holder: address,
        tier: u8,
        ended_by: address,
        timestamp_ms: u64,
    }

    struct TrialBurned has copy, drop {
        nft_id: 0x2::object::ID,
        holder: address,
        timestamp_ms: u64,
    }

    public fun burn(arg0: TrialNFT, arg1: &mut TrialRegistry, arg2: &0x2::clock::Clock) {
        assert!(arg1.version == 1, 8);
        let TrialNFT {
            id            : v0,
            name          : _,
            description   : _,
            image_url     : _,
            tier          : _,
            granted_at_ms : _,
            owner         : v6,
        } = arg0;
        let v7 = v0;
        let v8 = 0x2::object::uid_to_inner(&v7);
        let v9 = 0x2::clock::timestamp_ms(arg2);
        if (0x2::table::contains<address, Trial>(&arg1.trials, v6)) {
            let v10 = *0x2::table::borrow<address, Trial>(&arg1.trials, v6);
            if (v10.nft_id == v8) {
                assert!(v10.ends_at_ms <= v9, 4);
                0x2::table::remove<address, Trial>(&mut arg1.trials, v6);
            };
        };
        let v11 = TrialBurned{
            nft_id       : v8,
            holder       : v6,
            timestamp_ms : v9,
        };
        0x2::event::emit<TrialBurned>(v11);
        0x2::object::delete(v7);
    }

    public fun create_admin_cap(arg0: &AdminCap, arg1: address, arg2: &mut 0x2::tx_context::TxContext) {
        let v0 = AdminCap{id: 0x2::object::new(arg2)};
        0x2::transfer::public_transfer<AdminCap>(v0, arg1);
    }

    public fun create_display(arg0: &AdminCap, arg1: &mut 0x2::display_registry::DisplayRegistry, arg2: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::display_registry::new<TrialNFT>(arg1, 0x1::internal::permit<TrialNFT>(), arg2);
        let v2 = v1;
        let v3 = v0;
        0x2::display_registry::set<TrialNFT>(&mut v3, &v2, 0x1::string::utf8(b"name"), 0x1::string::utf8(b"{name}"));
        0x2::display_registry::set<TrialNFT>(&mut v3, &v2, 0x1::string::utf8(b"description"), 0x1::string::utf8(b"{description}"));
        0x2::display_registry::set<TrialNFT>(&mut v3, &v2, 0x1::string::utf8(b"image_url"), 0x1::string::utf8(b"{image_url}"));
        0x2::display_registry::set<TrialNFT>(&mut v3, &v2, 0x1::string::utf8(b"link"), 0x1::string::utf8(b"https://www.netstream.app"));
        0x2::display_registry::set<TrialNFT>(&mut v3, &v2, 0x1::string::utf8(b"project_url"), 0x1::string::utf8(b"https://www.netstream.app"));
        0x2::display_registry::set<TrialNFT>(&mut v3, &v2, 0x1::string::utf8(b"creator"), 0x1::string::utf8(b"NETSTREAM"));
        0x2::display_registry::share<TrialNFT>(v3);
        0x2::transfer::public_transfer<0x2::display_registry::DisplayCap<TrialNFT>>(v2, 0x2::tx_context::sender(arg2));
    }

    public fun end_now(arg0: &AdminCap, arg1: &mut TrialRegistry, arg2: address, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        assert!(arg1.version == 1, 8);
        assert!(0x2::table::contains<address, Trial>(&arg1.trials, arg2), 5);
        let v0 = 0x2::clock::timestamp_ms(arg3);
        let v1 = 0x2::table::borrow_mut<address, Trial>(&mut arg1.trials, arg2);
        assert!(v1.ends_at_ms > v0, 6);
        v1.ends_at_ms = v0;
        let v2 = TrialEnded{
            holder       : arg2,
            tier         : v1.tier,
            ended_by     : 0x2::tx_context::sender(arg4),
            timestamp_ms : v0,
        };
        0x2::event::emit<TrialEnded>(v2);
    }

    public fun extend(arg0: &AdminCap, arg1: &mut TrialRegistry, arg2: address, arg3: u64, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        assert!(arg1.version == 1, 8);
        assert!(!arg1.paused, 1);
        assert!(arg3 >= 1 && arg3 <= 366, 3);
        assert!(0x2::table::contains<address, Trial>(&arg1.trials, arg2), 5);
        let v0 = 0x2::clock::timestamp_ms(arg4);
        let v1 = 0x2::table::borrow_mut<address, Trial>(&mut arg1.trials, arg2);
        let v2 = if (v1.ends_at_ms > v0) {
            v1.ends_at_ms
        } else {
            v0
        };
        let v3 = v2 + arg3 * 86400000;
        assert!(v3 <= v0 + 366 * 86400000, 7);
        v1.ends_at_ms = v3;
        let v4 = TrialExtended{
            holder       : arg2,
            tier         : v1.tier,
            ends_at_ms   : v3,
            extended_by  : 0x2::tx_context::sender(arg5),
            timestamp_ms : v0,
        };
        0x2::event::emit<TrialExtended>(v4);
    }

    public fun grant(arg0: &AdminCap, arg1: &mut TrialRegistry, arg2: address, arg3: u8, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        assert!(arg1.version == 1, 8);
        assert!(!arg1.paused, 1);
        assert!(arg3 == 1 || arg3 == 2, 2);
        assert!(arg4 >= 1 && arg4 <= 366, 3);
        let v0 = 0x2::clock::timestamp_ms(arg5);
        if (0x2::table::contains<address, Trial>(&arg1.trials, arg2)) {
            assert!(0x2::table::borrow<address, Trial>(&arg1.trials, arg2).ends_at_ms <= v0, 4);
            0x2::table::remove<address, Trial>(&mut arg1.trials, arg2);
        };
        let v1 = 0x2::object::new(arg6);
        let v2 = 0x2::object::uid_to_inner(&v1);
        let v3 = v0 + arg4 * 86400000;
        let v4 = Trial{
            tier          : arg3,
            nft_id        : v2,
            granted_at_ms : v0,
            ends_at_ms    : v3,
        };
        0x2::table::add<address, Trial>(&mut arg1.trials, arg2, v4);
        if (arg3 == 1) {
            arg1.total_silver_granted = arg1.total_silver_granted + 1;
        } else {
            arg1.total_golden_granted = arg1.total_golden_granted + 1;
        };
        let (v5, v6, v7) = if (arg3 == 1) {
            (b"NETSTREAM Silver Trial NFT", b"A free, time-limited NFT from NETSTREAM with Silver-tier access while it is valid. Its end date is kept on the chain and shown in the NETSTREAM app. It can't be transferred.", b"https://www.netstream.app/nft/trial-silver.png")
        } else {
            (b"NETSTREAM Golden Trial NFT", b"A free, time-limited NFT from NETSTREAM with Golden-tier access while it is valid. Its end date is kept on the chain and shown in the NETSTREAM app. It can't be transferred.", b"https://www.netstream.app/nft/trial-golden.png")
        };
        let v8 = TrialGranted{
            nft_id       : v2,
            recipient    : arg2,
            tier         : arg3,
            ends_at_ms   : v3,
            granted_by   : 0x2::tx_context::sender(arg6),
            timestamp_ms : v0,
        };
        0x2::event::emit<TrialGranted>(v8);
        let v9 = TrialNFT{
            id            : v1,
            name          : 0x1::string::utf8(v5),
            description   : 0x1::string::utf8(v6),
            image_url     : 0x1::string::utf8(v7),
            tier          : arg3,
            granted_at_ms : v0,
            owner         : arg2,
        };
        0x2::transfer::transfer<TrialNFT>(v9, arg2);
    }

    fun init(arg0: TRIAL_NFTS, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = AdminCap{id: 0x2::object::new(arg1)};
        0x2::transfer::public_transfer<AdminCap>(v0, 0x2::tx_context::sender(arg1));
        let v1 = TrialRegistry{
            id                   : 0x2::object::new(arg1),
            trials               : 0x2::table::new<address, Trial>(arg1),
            total_silver_granted : 0,
            total_golden_granted : 0,
            paused               : false,
            version              : 1,
        };
        0x2::transfer::share_object<TrialRegistry>(v1);
    }

    public fun is_paused(arg0: &TrialRegistry) : bool {
        arg0.paused
    }

    public fun nft_granted_at_ms(arg0: &TrialNFT) : u64 {
        arg0.granted_at_ms
    }

    public fun nft_tier(arg0: &TrialNFT) : u8 {
        arg0.tier
    }

    public fun set_paused(arg0: &AdminCap, arg1: &mut TrialRegistry, arg2: bool) {
        assert!(arg1.version == 1, 8);
        arg1.paused = arg2;
    }

    public fun total_golden_granted(arg0: &TrialRegistry) : u64 {
        arg0.total_golden_granted
    }

    public fun total_silver_granted(arg0: &TrialRegistry) : u64 {
        arg0.total_silver_granted
    }

    public fun trial_of(arg0: &TrialRegistry, arg1: address) : (u8, u64) {
        if (!0x2::table::contains<address, Trial>(&arg0.trials, arg1)) {
            return (0, 0)
        };
        let v0 = 0x2::table::borrow<address, Trial>(&arg0.trials, arg1);
        (v0.tier, v0.ends_at_ms)
    }

    public fun valid_tier(arg0: &TrialRegistry, arg1: address, arg2: &0x2::clock::Clock) : u8 {
        let (v0, v1) = trial_of(arg0, arg1);
        if (v1 > 0x2::clock::timestamp_ms(arg2)) {
            v0
        } else {
            0
        }
    }

    public fun version(arg0: &TrialRegistry) : u64 {
        arg0.version
    }

    // decompiled from Move bytecode v7
}

