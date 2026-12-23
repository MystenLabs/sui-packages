module 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault {
    struct VaultWitness has drop {
        dummy_field: bool,
    }

    struct SponsorVault has key {
        id: 0x2::object::UID,
        owner_account_id: 0x2::object::ID,
        vault_balance: u64,
        outstanding_principal: u64,
        total_shares: u64,
        sponsors: 0x2::table::Table<address, SponsorContribution>,
        sponsor_addresses: vector<address>,
        total_contributions: u64,
        lifetime_deposits: u64,
        lifetime_used: u64,
        lifetime_won: u64,
        lifetime_lost: u64,
        vault_funded_wins: u64,
        vault_funded_losses: u64,
        last_used_at: u64,
        last_loss_at: u64,
        refundable_losses: vector<0x2::object::ID>,
        pending_sponsor_withdrawals: 0x2::table::Table<address, SponsorWithdrawalRequest>,
        created_at: u64,
        updated_at: u64,
    }

    struct SponsorContribution has drop, store {
        sponsor_address: address,
        shares: u64,
        amount_contributed: u64,
        contribution_timestamp: u64,
        last_used_timestamp: u64,
    }

    struct SponsorWithdrawalRequest has drop, store {
        sponsor_address: address,
        requested_at: u64,
        executable_at: u64,
        snapshot_amount: u64,
    }

    struct VaultCreated has copy, drop {
        vault_id: 0x2::object::ID,
        owner_account_id: 0x2::object::ID,
        created_at: u64,
    }

    struct SponsorDeposit has copy, drop {
        vault_id: 0x2::object::ID,
        sponsor_account_id: 0x2::object::ID,
        sponsor: address,
        amount: u64,
        shares_issued: u64,
        share_price: u64,
        new_vault_balance: u64,
        new_total_shares: u64,
        timestamp: u64,
    }

    struct VaultFundsUsed has copy, drop {
        vault_id: 0x2::object::ID,
        amount: u64,
        usage_type: 0x1::string::String,
        new_vault_balance: u64,
        timestamp: u64,
    }

    struct WinningsDistributed has copy, drop {
        vault_id: 0x2::object::ID,
        contest_id: 0x2::object::ID,
        stake: u64,
        prize: u64,
        profit: u64,
        sponsors_share: u64,
        new_vault_balance: u64,
        timestamp: u64,
    }

    struct LossRecorded has copy, drop {
        vault_id: 0x2::object::ID,
        contest_id: 0x2::object::ID,
        amount_lost: u64,
        timestamp: u64,
    }

    struct FundsReturnedToVault has copy, drop {
        vault_id: 0x2::object::ID,
        contest_id: 0x2::object::ID,
        reverses_loss: bool,
        amount: u64,
        new_vault_balance: u64,
        timestamp: u64,
    }

    struct CommittedPrincipalReleased has copy, drop {
        vault_id: 0x2::object::ID,
        amount: u64,
        reason: 0x1::string::String,
        new_outstanding_principal: u64,
        timestamp: u64,
    }

    struct SponsorRecall has copy, drop {
        vault_id: 0x2::object::ID,
        sponsor: address,
        amount: u64,
        amount_contributed: u64,
        shares_burned: u64,
        new_vault_balance: u64,
        timestamp: u64,
    }

    struct SponsorWithdrawalRequested has copy, drop {
        vault_id: 0x2::object::ID,
        sponsor: address,
        proportional_share: u64,
        shares_burned: u64,
        new_vault_balance: u64,
        executable_at: u64,
        timestamp: u64,
    }

    struct SponsorWithdrawal has copy, drop {
        vault_id: 0x2::object::ID,
        sponsor: address,
        amount: u64,
        timestamp: u64,
    }

    struct VaultOwnerReset has copy, drop {
        vault_id: 0x2::object::ID,
        owner: address,
        amount: u64,
        shares_cleared: u64,
        timestamp: u64,
    }

    struct VaultRefundUnclaimed has copy, drop {
        vault_id: 0x2::object::ID,
        contest_id: 0x2::object::ID,
        amount: u64,
        timestamp: u64,
    }

    struct RefundSharesIssued has copy, drop {
        vault_id: 0x2::object::ID,
        issued: vector<IssuedShares>,
        new_total_shares: u64,
        timestamp: u64,
    }

    struct IssuedShares has copy, drop, store {
        sponsor_account_id: 0x2::object::ID,
        sponsor: address,
        shares: u64,
        new_shares: u64,
    }

    struct RefundHeld has copy, drop {
        vault_id: 0x2::object::ID,
        contest_id: 0x2::object::ID,
        amount: u64,
        total_held: u64,
        timestamp: u64,
    }

    struct HeldRefundsReturned has copy, drop {
        vault_id: 0x2::object::ID,
        held: u64,
        returned: u64,
        new_vault_balance: u64,
        timestamp: u64,
    }

    struct SharesShrunk has copy, drop {
        vault_id: 0x2::object::ID,
        divisor: u64,
        new_total_shares: u64,
        timestamp: u64,
    }

    struct SponsorFollowedAccount has copy, drop {
        vault_id: 0x2::object::ID,
        sponsor_account_id: 0x2::object::ID,
        from: address,
        to: address,
        shares: u64,
        uncollected: u64,
        timestamp: u64,
    }

    struct SponsorContributionUpdated has copy, drop {
        vault_id: 0x2::object::ID,
        sponsor: address,
        new_shares: u64,
        new_amount_contributed: u64,
        timestamp: u64,
    }

    struct VaultConfig has key {
        id: 0x2::object::UID,
        version: u64,
        deposits_open: bool,
        max_sponsors: u64,
        min_new_sponsor_deposit: u64,
    }

    struct VaultDepositsSwitched has copy, drop {
        config_id: 0x2::object::ID,
        open: bool,
        updated_by: address,
    }

    struct MaxSponsorsUpdated has copy, drop {
        config_id: 0x2::object::ID,
        old_value: u64,
        new_value: u64,
        updated_by: address,
    }

    struct MinNewSponsorDepositUpdated has copy, drop {
        config_id: 0x2::object::ID,
        old_value: u64,
        new_value: u64,
        updated_by: address,
    }

    struct VaultsMigrated has copy, drop {
        config_id: 0x2::object::ID,
        old_version: u64,
        new_version: u64,
    }

    public(friend) fun id(arg0: &SponsorVault) : 0x2::object::ID {
        0x2::object::id<SponsorVault>(arg0)
    }

    public(friend) fun assert_version(arg0: &VaultConfig) {
        let v0 = arg0.version;
        assert!(v0 == 2 || v0 == 2 - 1, 28);
    }

    fun assert_migrated(arg0: &VaultConfig) {
        assert!(arg0.version == 2, 28);
    }

    fun assert_sponsor_deposit_head(arg0: &VaultConfig, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg3: &SponsorVault, arg4: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg5: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::AccountAuth, arg6: &0x2::tx_context::TxContext) {
        assert_migrated(arg0);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::assert_version(arg1);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::assert_not_paused(arg1);
        assert!(arg0.deposits_open, 21);
        assert!(arg3.outstanding_principal == 0, 29);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::verify_auth(arg4, arg5);
        assert!(0x2::tx_context::sender(arg6) == 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::owner_address(arg4), 25);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::assert_not_blacklisted(arg2, 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::owner_address(arg4));
        assert!(arg3.owner_account_id != 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::id(arg4), 10);
    }

    fun calculate_share_value(arg0: u64, arg1: u64, arg2: u64) : u64 {
        if (arg1 == 0 || arg2 == 0) {
            return 0
        };
        0x1::u64::mul_div(arg0, arg2, arg1)
    }

    fun clear_places_without_shares(arg0: &mut SponsorVault, arg1: u64) {
        let v0 = vector[];
        let v1 = 0x1::vector::length<address>(&arg0.sponsor_addresses);
        while (v1 > arg1) {
            v1 = v1 - 1;
            let v2 = *0x1::vector::borrow<address>(&arg0.sponsor_addresses, v1);
            if (0x2::table::borrow<address, SponsorContribution>(&arg0.sponsors, v2).shares == 0) {
                0x2::table::remove<address, SponsorContribution>(&mut arg0.sponsors, v2);
                0x1::vector::remove<address>(&mut arg0.sponsor_addresses, v1);
                0x1::vector::push_back<u64>(&mut v0, v1);
            };
        };
        if (!0x1::vector::is_empty<u64>(&v0)) {
            0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::places::unjoin(&mut arg0.id, v0);
        };
    }

    fun close_stretch(arg0: &mut SponsorVault) {
        let v0 = arg0.refundable_losses;
        if (0x1::vector::is_empty<0x2::object::ID>(&v0)) {
            return
        };
        arg0.refundable_losses = 0x1::vector::empty<0x2::object::ID>();
        let v1 = places_with_shares(arg0);
        if (v1 == 0) {
            return
        };
        let v2 = vector[];
        let v3 = 0;
        while (v3 < v1) {
            0x1::vector::push_back<u64>(&mut v2, 0x2::table::borrow<address, SponsorContribution>(&arg0.sponsors, *0x1::vector::borrow<address>(&arg0.sponsor_addresses, v3)).shares);
            v3 = v3 + 1;
        };
        0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::places::open(&mut arg0.id, &arg0.sponsor_addresses, arg0.lifetime_lost);
        0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::places::keep_snapshot(&mut arg0.id, v0, v2);
    }

    public fun create_vault(arg0: &VaultConfig, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg3: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::AccountAuth, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        assert_version(arg0);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::assert_version(arg1);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::verify_auth(arg2, arg3);
        let v0 = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::sponsor_vault_id(arg2);
        assert!(0x1::option::is_none<0x2::object::ID>(&v0), 8);
        let v1 = 0x2::clock::timestamp_ms(arg4);
        let v2 = SponsorVault{
            id                          : 0x2::object::new(arg5),
            owner_account_id            : 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::id(arg2),
            vault_balance               : 0,
            outstanding_principal       : 0,
            total_shares                : 0,
            sponsors                    : 0x2::table::new<address, SponsorContribution>(arg5),
            sponsor_addresses           : vector[],
            total_contributions         : 0,
            lifetime_deposits           : 0,
            lifetime_used               : 0,
            lifetime_won                : 0,
            lifetime_lost               : 0,
            vault_funded_wins           : 0,
            vault_funded_losses         : 0,
            last_used_at                : 0,
            last_loss_at                : 0,
            refundable_losses           : 0x1::vector::empty<0x2::object::ID>(),
            pending_sponsor_withdrawals : 0x2::table::new<address, SponsorWithdrawalRequest>(arg5),
            created_at                  : v1,
            updated_at                  : v1,
        };
        let v3 = 0x2::object::id<SponsorVault>(&v2);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::set_sponsor_vault_external<VaultWitness>(arg1, witness(), arg2, v3, arg5);
        let v4 = VaultCreated{
            vault_id         : v3,
            owner_account_id : 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::id(arg2),
            created_at       : v1,
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<VaultWitness, VaultCreated>(arg1, witness(), v4);
        0x2::transfer::share_object<SponsorVault>(v2);
        v3
    }

    public(friend) fun credit_refund(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg1: &mut SponsorVault, arg2: 0x2::object::ID, arg3: u64, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        let (v0, v1) = 0x1::vector::index_of<0x2::object::ID>(&arg1.refundable_losses, &arg2);
        let v2 = if (v0) {
            0x1::vector::remove<0x2::object::ID>(&mut arg1.refundable_losses, v1);
            0x1::vector::empty<0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::places::Holder>()
        } else {
            0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::places::take_loss(&mut arg1.id, arg2)
        };
        if (arg3 == 0) {
            return
        };
        let v3 = 0x2::clock::timestamp_ms(arg4);
        arg1.updated_at = v3;
        let v4 = 0;
        let v5 = 0;
        if (v0) {
            if (arg1.total_shares > 0) {
                v4 = arg3;
            };
        } else {
            let (v6, v7) = seat_holders(arg1, v2, arg3, v3);
            if (v7 > 0 && arg1.outstanding_principal == 0) {
                v4 = issue_shares(arg0, arg1, v6, v7, v3);
            } else if (v7 > 0) {
                v5 = v7;
                let v8 = RefundHeld{
                    vault_id   : 0x2::object::id<SponsorVault>(arg1),
                    contest_id : arg2,
                    amount     : v7,
                    total_held : 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::places::hold(&mut arg1.id, arg2, v7, v6),
                    timestamp  : v3,
                };
                0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<VaultWitness, RefundHeld>(arg0, witness(), v8);
            };
        };
        if (v4 > 0) {
            arg1.vault_balance = arg1.vault_balance + v4;
            let v9 = FundsReturnedToVault{
                vault_id          : 0x2::object::id<SponsorVault>(arg1),
                contest_id        : arg2,
                reverses_loss     : true,
                amount            : v4,
                new_vault_balance : arg1.vault_balance,
                timestamp         : v3,
            };
            0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<VaultWitness, FundsReturnedToVault>(arg0, witness(), v9);
        };
        if (v4 + v5 < arg3) {
            let v10 = VaultRefundUnclaimed{
                vault_id   : 0x2::object::id<SponsorVault>(arg1),
                contest_id : arg2,
                amount     : arg3 - v4 - v5,
                timestamp  : v3,
            };
            0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<VaultWitness, VaultRefundUnclaimed>(arg0, witness(), v10);
        };
    }

    public(friend) fun distribute_winnings(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg1: &mut SponsorVault, arg2: 0x2::object::ID, arg3: u64, arg4: u64, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        let v0 = 0x2::clock::timestamp_ms(arg5);
        let v1 = if (arg4 > arg3) {
            arg4 - arg3
        } else {
            0
        };
        arg1.outstanding_principal = arg1.outstanding_principal - arg3;
        arg1.vault_balance = arg1.vault_balance + arg4;
        arg1.lifetime_won = arg1.lifetime_won + arg4;
        arg1.vault_funded_wins = arg1.vault_funded_wins + 1;
        arg1.updated_at = v0;
        let v2 = WinningsDistributed{
            vault_id          : 0x2::object::id<SponsorVault>(arg1),
            contest_id        : arg2,
            stake             : arg3,
            prize             : arg4,
            profit            : v1,
            sponsors_share    : v1,
            new_vault_balance : arg1.vault_balance,
            timestamp         : v0,
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<VaultWitness, WinningsDistributed>(arg0, witness(), v2);
        issue_held_refunds(arg0, arg1, v0);
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = VaultConfig{
            id                      : 0x2::object::new(arg0),
            version                 : 2,
            deposits_open           : false,
            max_sponsors            : 100,
            min_new_sponsor_deposit : 1000,
        };
        0x2::transfer::share_object<VaultConfig>(v0);
    }

    fun issue_held_refunds(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg1: &mut SponsorVault, arg2: u64) {
        if (arg1.outstanding_principal > 0 || !0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::places::refunds_wait(&arg1.id)) {
            return
        };
        let (v0, v1) = 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::places::take_waiting(&mut arg1.id);
        let v2 = issue_shares(arg0, arg1, v1, v0, arg2);
        arg1.vault_balance = arg1.vault_balance + v2;
        let v3 = HeldRefundsReturned{
            vault_id          : 0x2::object::id<SponsorVault>(arg1),
            held              : v0,
            returned          : v2,
            new_vault_balance : arg1.vault_balance,
            timestamp         : arg2,
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<VaultWitness, HeldRefundsReturned>(arg0, witness(), v3);
    }

    fun issue_shares(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg1: &mut SponsorVault, arg2: vector<u128>, arg3: u64, arg4: u64) : u64 {
        close_stretch(arg1);
        shrink_shares(arg0, arg1, arg4);
        let v0 = places_with_shares(arg1);
        let v1 = (arg1.total_shares as u128);
        let v2 = if (v1 == 0) {
            (arg3 as u128)
        } else {
            (arg3 as u128) * v1 / price_nav(arg1)
        };
        let v3 = 0x1::u128::min(v2, 18446744073709551615 - v1);
        let v4 = 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::places::accounts(&arg1.id);
        let v5 = 0;
        0x1::vector::reverse<u128>(&mut arg2);
        let v6 = 0;
        while (v6 < 0x1::vector::length<u128>(&arg2)) {
            v5 = v5 + (0x1::vector::pop_back<u128>(&mut arg2) as u256);
            v6 = v6 + 1;
        };
        0x1::vector::destroy_empty<u128>(arg2);
        let v7 = 0;
        let v8 = 0x1::vector::empty<IssuedShares>();
        let v9 = 0;
        while (v9 < 0x1::vector::length<u128>(&arg2)) {
            v7 = v7 + (*0x1::vector::borrow<u128>(&arg2, v9) as u256);
            let v10 = (((v3 as u256) * v7 / v5 - 0) as u64);
            if (v10 > 0) {
                let v11 = *0x1::vector::borrow<address>(&arg1.sponsor_addresses, v9);
                let v12 = 0x2::table::borrow_mut<address, SponsorContribution>(&mut arg1.sponsors, v11);
                v12.shares = v12.shares + v10;
                if (v12.last_used_timestamp == 0) {
                    v12.last_used_timestamp = arg4;
                };
                let v13 = IssuedShares{
                    sponsor_account_id : *0x1::vector::borrow<0x2::object::ID>(&v4, v9),
                    sponsor            : v11,
                    shares             : v10,
                    new_shares         : v12.shares,
                };
                0x1::vector::push_back<IssuedShares>(&mut v8, v13);
            };
            v9 = v9 + 1;
        };
        arg1.total_shares = arg1.total_shares + (v3 as u64);
        clear_places_without_shares(arg1, v0);
        if (!0x1::vector::is_empty<IssuedShares>(&v8)) {
            let v14 = RefundSharesIssued{
                vault_id         : 0x2::object::id<SponsorVault>(arg1),
                issued           : v8,
                new_total_shares : arg1.total_shares,
                timestamp        : arg4,
            };
            0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<VaultWitness, RefundSharesIssued>(arg0, witness(), v14);
        };
        if (v3 == v2) {
            arg3
        } else {
            (0x1::u128::div_ceil((arg3 as u128) * v3, v2) as u64)
        }
    }

    public fun migrate(arg0: &mut VaultConfig, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg3: &0x2::tx_context::TxContext) {
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::assert_super_admin(arg2, arg3);
        let v0 = arg0.version;
        assert!(v0 < 2, 20);
        arg0.version = 2;
        let v1 = VaultsMigrated{
            config_id   : 0x2::object::id<VaultConfig>(arg0),
            old_version : v0,
            new_version : 2,
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<VaultWitness, VaultsMigrated>(arg1, witness(), v1);
    }

    fun nav(arg0: &SponsorVault) : u64 {
        arg0.vault_balance + arg0.outstanding_principal
    }

    public fun owner_reset_empty_vault(arg0: &VaultConfig, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &mut SponsorVault, arg3: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg4: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::AccountAuth, arg5: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::config::ConfigStore, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        assert_migrated(arg0);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::assert_version(arg1);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::verify_auth(arg3, arg4);
        assert!(arg2.owner_account_id == 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::id(arg3), 0);
        assert!(arg2.outstanding_principal == 0, 15);
        assert!(arg2.total_shares == 0 || arg2.vault_balance == 0, 17);
        assert!(arg2.total_shares > 0 || arg2.vault_balance > 0, 6);
        let v0 = arg2.vault_balance;
        let v1 = arg2.total_shares;
        let v2 = 0x2::clock::timestamp_ms(arg6);
        if (v1 > 0) {
            assert!(v2 >= arg2.last_loss_at + 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::config::challenge_dispute_window_ms(arg5), 18);
            close_stretch(arg2);
            let v3 = arg2.sponsor_addresses;
            arg2.sponsor_addresses = vector[];
            let v4 = &v3;
            let v5 = 0;
            while (v5 < 0x1::vector::length<address>(v4)) {
                0x2::table::remove<address, SponsorContribution>(&mut arg2.sponsors, *0x1::vector::borrow<address>(v4, v5));
                v5 = v5 + 1;
            };
            0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::places::wipe(&mut arg2.id, v3, arg2.lifetime_lost);
            arg2.total_shares = 0;
            arg2.total_contributions = 0;
        };
        if (v0 > 0) {
            arg2.vault_balance = 0;
            0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::add_bonus_credits_external<VaultWitness>(arg1, witness(), arg3, v0, 0x1::string::utf8(b"vault_owner_reset"), arg7);
        };
        arg2.updated_at = v2;
        let v6 = VaultOwnerReset{
            vault_id       : 0x2::object::id<SponsorVault>(arg2),
            owner          : 0x2::tx_context::sender(arg7),
            amount         : v0,
            shares_cleared : v1,
            timestamp      : v2,
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<VaultWitness, VaultOwnerReset>(arg1, witness(), v6);
    }

    fun places_with_shares(arg0: &SponsorVault) : u64 {
        let v0 = 0x1::vector::length<address>(&arg0.sponsor_addresses);
        while (v0 > 0 && 0x2::table::borrow<address, SponsorContribution>(&arg0.sponsors, *0x1::vector::borrow<address>(&arg0.sponsor_addresses, v0 - 1)).shares == 0) {
            v0 = v0 - 1;
        };
        v0
    }

    public(friend) fun player_share_bps() : u64 {
        5000
    }

    fun price_nav(arg0: &SponsorVault) : u128 {
        (0x1::u64::max(nav(arg0), 1) as u128)
    }

    fun process_vault_deposit_internal(arg0: &VaultConfig, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &mut SponsorVault, arg3: address, arg4: 0x2::object::ID, arg5: u64, arg6: u64) {
        close_stretch(arg2);
        shrink_shares(arg1, arg2, arg6);
        let v0 = nav(arg2);
        let v1 = if (arg2.total_shares == 0 && v0 == 0) {
            assert!(arg5 >= 1000, 11);
            arg5
        } else {
            if (arg2.total_shares == 0 || v0 == 0) {
                abort 12
            };
            let v2 = (arg5 as u128) * (arg2.total_shares as u128) / (v0 as u128);
            assert!(v2 + (arg2.total_shares as u128) <= 18446744073709551615, 32);
            (v2 as u64)
        };
        assert!(v1 > 0, 6);
        arg2.vault_balance = arg2.vault_balance + arg5;
        arg2.total_shares = arg2.total_shares + v1;
        assert!(calculate_share_value(v1, arg2.total_shares, arg2.vault_balance) >= 0x1::u64::mul_div(arg5, 9900, 10000), 27);
        0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::places::open(&mut arg2.id, &arg2.sponsor_addresses, arg2.lifetime_lost);
        if (0x2::table::contains<address, SponsorContribution>(&arg2.sponsors, arg3)) {
            let (_, v4) = 0x1::vector::index_of<address>(&arg2.sponsor_addresses, &arg3);
            assert!(0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::places::is_accounts(&mut arg2.id, v4, arg3, arg4), 30);
            let v5 = 0x2::table::borrow_mut<address, SponsorContribution>(&mut arg2.sponsors, arg3);
            v5.shares = v5.shares + v1;
            v5.amount_contributed = v5.amount_contributed + arg5;
        } else {
            let (v6, _) = 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::places::find(&arg2.id, arg4);
            assert!(!v6, 31);
            assert!(0x1::vector::length<address>(&arg2.sponsor_addresses) < arg0.max_sponsors, 22);
            assert!(arg5 >= arg0.min_new_sponsor_deposit, 23);
            let v8 = SponsorContribution{
                sponsor_address        : arg3,
                shares                 : v1,
                amount_contributed     : arg5,
                contribution_timestamp : arg6,
                last_used_timestamp    : 0,
            };
            0x2::table::add<address, SponsorContribution>(&mut arg2.sponsors, arg3, v8);
            0x1::vector::push_back<address>(&mut arg2.sponsor_addresses, arg3);
            let v9 = 0x1::vector::empty<0x2::object::ID>();
            0x1::vector::push_back<0x2::object::ID>(&mut v9, arg4);
            0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::places::join(&mut arg2.id, v9);
        };
        let v10 = 0x2::table::borrow<address, SponsorContribution>(&arg2.sponsors, arg3);
        let v11 = SponsorContributionUpdated{
            vault_id               : 0x2::object::id<SponsorVault>(arg2),
            sponsor                : arg3,
            new_shares             : v10.shares,
            new_amount_contributed : v10.amount_contributed,
            timestamp              : arg6,
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<VaultWitness, SponsorContributionUpdated>(arg1, witness(), v11);
        arg2.total_contributions = arg2.total_contributions + arg5;
        arg2.lifetime_deposits = arg2.lifetime_deposits + arg5;
        arg2.updated_at = arg6;
        let v12 = SponsorDeposit{
            vault_id           : 0x2::object::id<SponsorVault>(arg2),
            sponsor_account_id : arg4,
            sponsor            : arg3,
            amount             : arg5,
            shares_issued      : v1,
            share_price        : share_price(arg2),
            new_vault_balance  : arg2.vault_balance,
            new_total_shares   : arg2.total_shares,
            timestamp          : arg6,
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<VaultWitness, SponsorDeposit>(arg1, witness(), v12);
    }

    fun put_back(arg0: &mut SponsorVault, arg1: &0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::places::Holder, arg2: u64) : bool {
        if (0x1::vector::length<address>(&arg0.sponsor_addresses) >= 250) {
            return false
        };
        let v0 = 0x1::option::destroy_some<address>(0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::places::now_at(arg1));
        let v1 = if (0x2::table::contains<address, SponsorContribution>(&arg0.sponsors, v0)) {
            let v2 = 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::places::account_id(arg1);
            0x2::object::id_to_address(&v2)
        } else {
            v0
        };
        if (0x2::table::contains<address, SponsorContribution>(&arg0.sponsors, v1)) {
            return false
        };
        let v3 = SponsorContribution{
            sponsor_address        : v1,
            shares                 : 0,
            amount_contributed     : 0,
            contribution_timestamp : arg2,
            last_used_timestamp    : arg2,
        };
        0x2::table::add<address, SponsorContribution>(&mut arg0.sponsors, v1, v3);
        0x1::vector::push_back<address>(&mut arg0.sponsor_addresses, v1);
        true
    }

    public(friend) fun record_loss(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg1: &mut SponsorVault, arg2: 0x2::object::ID, arg3: u64, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        assert!(arg3 > 0, 6);
        let v0 = 0x2::clock::timestamp_ms(arg4);
        arg1.outstanding_principal = arg1.outstanding_principal - arg3;
        arg1.lifetime_lost = arg1.lifetime_lost + arg3;
        arg1.vault_funded_losses = arg1.vault_funded_losses + 1;
        arg1.updated_at = v0;
        arg1.last_loss_at = v0;
        if (0x1::vector::length<0x2::object::ID>(&arg1.refundable_losses) == 100) {
            0x1::vector::remove<0x2::object::ID>(&mut arg1.refundable_losses, 0);
        };
        0x1::vector::push_back<0x2::object::ID>(&mut arg1.refundable_losses, arg2);
        let v1 = LossRecorded{
            vault_id    : 0x2::object::id<SponsorVault>(arg1),
            contest_id  : arg2,
            amount_lost : arg3,
            timestamp   : v0,
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<VaultWitness, LossRecorded>(arg0, witness(), v1);
        issue_held_refunds(arg0, arg1, v0);
    }

    public(friend) fun release_committed_principal(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg1: &mut SponsorVault, arg2: u64, arg3: 0x1::string::String, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        if (arg2 == 0) {
            return
        };
        let v0 = 0x2::clock::timestamp_ms(arg4);
        arg1.outstanding_principal = arg1.outstanding_principal - arg2;
        arg1.updated_at = v0;
        let v1 = CommittedPrincipalReleased{
            vault_id                  : 0x2::object::id<SponsorVault>(arg1),
            amount                    : arg2,
            reason                    : arg3,
            new_outstanding_principal : arg1.outstanding_principal,
            timestamp                 : v0,
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<VaultWitness, CommittedPrincipalReleased>(arg0, witness(), v1);
    }

    fun remove_sponsor(arg0: &mut SponsorVault, arg1: address) : 0x1::option::Option<0x2::object::ID> {
        0x2::table::remove<address, SponsorContribution>(&mut arg0.sponsors, arg1);
        let (_, v1) = 0x1::vector::index_of<address>(&arg0.sponsor_addresses, &arg1);
        0x1::vector::remove<address>(&mut arg0.sponsor_addresses, v1);
        0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::places::leave(&mut arg0.id, v1)
    }

    public(friend) fun return_to_vault(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg1: &mut SponsorVault, arg2: 0x2::object::ID, arg3: u64, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        let v0 = 0x2::clock::timestamp_ms(arg4);
        arg1.outstanding_principal = arg1.outstanding_principal - arg3;
        arg1.vault_balance = arg1.vault_balance + arg3;
        arg1.updated_at = v0;
        let v1 = FundsReturnedToVault{
            vault_id          : 0x2::object::id<SponsorVault>(arg1),
            contest_id        : arg2,
            reverses_loss     : false,
            amount            : arg3,
            new_vault_balance : arg1.vault_balance,
            timestamp         : v0,
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<VaultWitness, FundsReturnedToVault>(arg0, witness(), v1);
        issue_held_refunds(arg0, arg1, v0);
    }

    fun seat_holders(arg0: &mut SponsorVault, arg1: vector<0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::places::Holder>, arg2: u64, arg3: u64) : (vector<u128>, u64) {
        let v0 = 0;
        0x1::vector::reverse<0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::places::Holder>(&mut arg1);
        let v1 = 0;
        while (v1 < 0x1::vector::length<0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::places::Holder>(&arg1)) {
            let v2 = 0x1::vector::pop_back<0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::places::Holder>(&mut arg1);
            v0 = v0 + (0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::places::shares(&v2) as u128);
            v1 = v1 + 1;
        };
        0x1::vector::destroy_empty<0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::places::Holder>(arg1);
        if (v0 == 0) {
            return (vector[], 0)
        };
        0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::places::open(&mut arg0.id, &arg0.sponsor_addresses, arg0.lifetime_lost);
        let v3 = vector[];
        let v4 = 0;
        while (v4 < 0x1::vector::length<address>(&arg0.sponsor_addresses)) {
            0x1::vector::push_back<u128>(&mut v3, 0);
            v4 = v4 + 1;
        };
        let v5 = 0x1::vector::empty<0x2::object::ID>();
        let v6 = 0;
        0x1::vector::reverse<0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::places::Holder>(&mut arg1);
        let v7 = 0;
        while (v7 < 0x1::vector::length<0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::places::Holder>(&arg1)) {
            let v8 = 0x1::vector::pop_back<0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::places::Holder>(&mut arg1);
            let v9 = 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::places::place(&v8);
            if (0x1::option::is_some<u64>(&v9)) {
                *0x1::vector::borrow_mut<u128>(&mut v3, 0x1::option::destroy_some<u64>(0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::places::place(&v8))) = (0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::places::shares(&v8) as u128);
            } else if (put_back(arg0, &v8, arg3)) {
                0x1::vector::push_back<u128>(&mut v3, (0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::places::shares(&v8) as u128));
                0x1::vector::push_back<0x2::object::ID>(&mut v5, 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::places::account_id(&v8));
            } else {
                v6 = v6 + (0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::places::shares(&v8) as u128);
            };
            v7 = v7 + 1;
        };
        0x1::vector::destroy_empty<0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::places::Holder>(arg1);
        0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::places::join(&mut arg0.id, v5);
        (v3, arg2 - (((arg2 as u128) * v6 / v0) as u64))
    }

    public fun set_deposits_open(arg0: &mut VaultConfig, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg3: bool, arg4: &0x2::tx_context::TxContext) {
        assert_version(arg0);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::assert_super_admin(arg2, arg4);
        arg0.deposits_open = arg3;
        let v0 = VaultDepositsSwitched{
            config_id  : 0x2::object::id<VaultConfig>(arg0),
            open       : arg3,
            updated_by : 0x2::tx_context::sender(arg4),
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<VaultWitness, VaultDepositsSwitched>(arg1, witness(), v0);
    }

    public fun set_max_sponsors(arg0: &mut VaultConfig, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg3: u64, arg4: &0x2::tx_context::TxContext) {
        assert_version(arg0);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::assert_super_admin(arg2, arg4);
        assert!(arg3 <= 250, 24);
        arg0.max_sponsors = arg3;
        let v0 = MaxSponsorsUpdated{
            config_id  : 0x2::object::id<VaultConfig>(arg0),
            old_value  : arg0.max_sponsors,
            new_value  : arg3,
            updated_by : 0x2::tx_context::sender(arg4),
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<VaultWitness, MaxSponsorsUpdated>(arg1, witness(), v0);
    }

    public fun set_min_new_sponsor_deposit(arg0: &mut VaultConfig, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg3: u64, arg4: &0x2::tx_context::TxContext) {
        assert_version(arg0);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::assert_super_admin(arg2, arg4);
        arg0.min_new_sponsor_deposit = arg3;
        let v0 = MinNewSponsorDepositUpdated{
            config_id  : 0x2::object::id<VaultConfig>(arg0),
            old_value  : arg0.min_new_sponsor_deposit,
            new_value  : arg3,
            updated_by : 0x2::tx_context::sender(arg4),
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<VaultWitness, MinNewSponsorDepositUpdated>(arg1, witness(), v0);
    }

    public(friend) fun share_price(arg0: &SponsorVault) : u64 {
        if (arg0.total_shares == 0) {
            1000000
        } else {
            0x1::u64::mul_div(nav(arg0), 1000000, arg0.total_shares)
        }
    }

    fun shrink_shares(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg1: &mut SponsorVault, arg2: u64) {
        let v0 = price_nav(arg1);
        let v1 = (arg1.total_shares as u128);
        if (v1 <= v0 * 1000000000) {
            return
        };
        let v2 = ((v1 / v0 * 1000000) as u64);
        let v3 = 0;
        let v4 = &arg1.sponsor_addresses;
        let v5 = 0;
        while (v5 < 0x1::vector::length<address>(v4)) {
            let v6 = 0x2::table::borrow_mut<address, SponsorContribution>(&mut arg1.sponsors, *0x1::vector::borrow<address>(v4, v5));
            v6.shares = 0x1::u64::div_ceil(v6.shares, v2);
            v3 = v3 + v6.shares;
            v5 = v5 + 1;
        };
        arg1.total_shares = v3;
        let v7 = SharesShrunk{
            vault_id         : 0x2::object::id<SponsorVault>(arg1),
            divisor          : v2,
            new_total_shares : v3,
            timestamp        : arg2,
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<VaultWitness, SharesShrunk>(arg0, witness(), v7);
    }

    public fun sponsor_deposit_with_purchased_credits(arg0: &VaultConfig, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg3: &mut SponsorVault, arg4: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg5: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::AccountAuth, arg6: u64, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        assert_sponsor_deposit_head(arg0, arg1, arg2, arg3, arg4, arg5, arg8);
        assert!(arg6 > 0, 6);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::spend_purchased_credits_external<VaultWitness>(arg1, witness(), arg4, arg6, 0x1::string::utf8(b"vault_sponsorship"), arg8);
        process_vault_deposit_internal(arg0, arg1, arg3, 0x2::tx_context::sender(arg8), 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::id(arg4), arg6, 0x2::clock::timestamp_ms(arg7));
    }

    public fun sponsor_execute_withdrawal(arg0: &VaultConfig, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &mut SponsorVault, arg3: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko_credits::CreditsStore, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        assert_version(arg0);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko_credits::assert_version(arg3);
        let v0 = 0x2::tx_context::sender(arg5);
        let v1 = 0x2::clock::timestamp_ms(arg4);
        assert!(0x2::table::contains<address, SponsorWithdrawalRequest>(&arg2.pending_sponsor_withdrawals, v0), 3);
        let v2 = 0x2::table::borrow<address, SponsorWithdrawalRequest>(&arg2.pending_sponsor_withdrawals, v0);
        assert!(v1 >= v2.executable_at, 4);
        let v3 = v2.snapshot_amount;
        0x2::table::remove<address, SponsorWithdrawalRequest>(&mut arg2.pending_sponsor_withdrawals, v0);
        0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::places::take_uncollected(&mut arg2.id, v0);
        if (v3 > 0) {
            0x2::token::keep<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko_credits::ZENKO_CREDITS>(0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko_credits::mint_earnings_external<VaultWitness>(arg1, witness(), arg3, v3, 0x1::string::utf8(b"vault_sponsor_withdrawal"), arg5), arg5);
        };
        arg2.updated_at = v1;
        let v4 = SponsorWithdrawal{
            vault_id  : 0x2::object::id<SponsorVault>(arg2),
            sponsor   : v0,
            amount    : v3,
            timestamp : v1,
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<VaultWitness, SponsorWithdrawal>(arg1, witness(), v4);
    }

    public fun sponsor_follow_account(arg0: &VaultConfig, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &mut SponsorVault, arg3: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg4: &0x2::clock::Clock) : bool {
        assert_version(arg0);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::assert_version(arg1);
        let v0 = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::id(arg3);
        let v1 = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::owner_address(arg3);
        let v2 = 0x2::object::id<SponsorVault>(arg2);
        let v3 = 0x2::clock::timestamp_ms(arg4);
        let (v4, v5) = 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::places::find(&arg2.id, v0);
        let v6 = v4 && *0x1::vector::borrow<address>(&arg2.sponsor_addresses, v5) != v1;
        let v7 = 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::places::uncollected_at(&arg2.id, v0);
        let v8 = vector[];
        0x1::vector::reverse<address>(&mut v7);
        let v9 = 0;
        while (v9 < 0x1::vector::length<address>(&v7)) {
            let v10 = 0x1::vector::pop_back<address>(&mut v7);
            let v11 = &v10;
            if (*v11 != v1 && 0x2::table::borrow<address, SponsorWithdrawalRequest>(&arg2.pending_sponsor_withdrawals, *v11).snapshot_amount > 0) {
                0x1::vector::push_back<address>(&mut v8, v10);
            };
            v9 = v9 + 1;
        };
        0x1::vector::destroy_empty<address>(v7);
        let v12 = 0x2::table::contains<address, SponsorWithdrawalRequest>(&arg2.pending_sponsor_withdrawals, v1) && !0x1::vector::contains<address>(&v7, &v1);
        if (v6 && 0x2::table::contains<address, SponsorContribution>(&arg2.sponsors, v1)) {
            return false
        };
        if (!0x1::vector::is_empty<address>(&v8) && v12) {
            return false
        };
        let v13 = v6 || !0x1::vector::is_empty<address>(&v8);
        let v14 = v13;
        if (v6) {
            let v15 = *0x1::vector::borrow<address>(&arg2.sponsor_addresses, v5);
            let v16 = 0x2::table::remove<address, SponsorContribution>(&mut arg2.sponsors, v15);
            v16.sponsor_address = v1;
            0x2::table::add<address, SponsorContribution>(&mut arg2.sponsors, v1, v16);
            *0x1::vector::borrow_mut<address>(&mut arg2.sponsor_addresses, v5) = v1;
            let v17 = SponsorFollowedAccount{
                vault_id           : v2,
                sponsor_account_id : v0,
                from               : v15,
                to                 : v1,
                shares             : v16.shares,
                uncollected        : 0,
                timestamp          : v3,
            };
            0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<VaultWitness, SponsorFollowedAccount>(arg1, witness(), v17);
        };
        0x1::vector::reverse<address>(&mut v8);
        let v18 = 0;
        while (v18 < 0x1::vector::length<address>(&v8)) {
            let v19 = 0x1::vector::pop_back<address>(&mut v8);
            let v20 = 0x2::table::remove<address, SponsorWithdrawalRequest>(&mut arg2.pending_sponsor_withdrawals, v19);
            0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::places::take_uncollected(&mut arg2.id, v19);
            let v21 = SponsorFollowedAccount{
                vault_id           : v2,
                sponsor_account_id : v0,
                from               : v19,
                to                 : v1,
                shares             : 0,
                uncollected        : v20.snapshot_amount,
                timestamp          : v3,
            };
            0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<VaultWitness, SponsorFollowedAccount>(arg1, witness(), v21);
            if (0x2::table::contains<address, SponsorWithdrawalRequest>(&arg2.pending_sponsor_withdrawals, v1)) {
                let v22 = 0x2::table::borrow_mut<address, SponsorWithdrawalRequest>(&mut arg2.pending_sponsor_withdrawals, v1);
                v22.snapshot_amount = v22.snapshot_amount + v20.snapshot_amount;
                v22.executable_at = 0x1::u64::max(v22.executable_at, v20.executable_at);
            } else {
                v20.sponsor_address = v1;
                0x2::table::add<address, SponsorWithdrawalRequest>(&mut arg2.pending_sponsor_withdrawals, v1, v20);
                0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::places::note_uncollected(&mut arg2.id, v1, v0);
            };
            v18 = v18 + 1;
        };
        0x1::vector::destroy_empty<address>(v8);
        let v23 = 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::places::follow_wiped(&mut arg2.id, v0, v1);
        0x1::vector::reverse<address>(&mut v23);
        let v24 = 0;
        while (v24 < 0x1::vector::length<address>(&v23)) {
            v14 = true;
            let v25 = SponsorFollowedAccount{
                vault_id           : v2,
                sponsor_account_id : v0,
                from               : 0x1::vector::pop_back<address>(&mut v23),
                to                 : v1,
                shares             : 0,
                uncollected        : 0,
                timestamp          : v3,
            };
            0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<VaultWitness, SponsorFollowedAccount>(arg1, witness(), v25);
            v24 = v24 + 1;
        };
        0x1::vector::destroy_empty<address>(v23);
        if (v14) {
            arg2.updated_at = v3;
        };
        v14
    }

    public fun sponsor_recall_unused(arg0: &VaultConfig, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &mut SponsorVault, arg3: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg4: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::AccountAuth, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        assert_version(arg0);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::assert_version(arg1);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::assert_not_paused(arg1);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::verify_auth(arg3, arg4);
        let v0 = 0x2::tx_context::sender(arg6);
        let v1 = 0x2::clock::timestamp_ms(arg5);
        assert!(0x2::table::contains<address, SponsorContribution>(&arg2.sponsors, v0), 5);
        assert!(arg2.outstanding_principal == 0, 15);
        let v2 = 0x2::table::borrow<address, SponsorContribution>(&arg2.sponsors, v0);
        assert!(v2.last_used_timestamp == 0, 7);
        assert!(v1 - v2.contribution_timestamp <= 604800000, 7);
        let v3 = v2.amount_contributed;
        let v4 = v2.shares;
        let v5 = if (v4 == arg2.total_shares) {
            calculate_share_value(v4, arg2.total_shares, arg2.vault_balance)
        } else {
            0x1::u64::min(v3, calculate_share_value(v4, arg2.total_shares, arg2.vault_balance))
        };
        assert!(v5 <= arg2.vault_balance, 1);
        arg2.vault_balance = arg2.vault_balance - v5;
        arg2.total_shares = arg2.total_shares - v4;
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::return_purchased_credits_external<VaultWitness>(arg1, witness(), arg3, v5, 0x1::string::utf8(b"vault_recall"), arg6);
        arg2.total_contributions = arg2.total_contributions - v3;
        remove_sponsor(arg2, v0);
        arg2.updated_at = v1;
        let v6 = SponsorRecall{
            vault_id           : 0x2::object::id<SponsorVault>(arg2),
            sponsor            : v0,
            amount             : v5,
            amount_contributed : v3,
            shares_burned      : v4,
            new_vault_balance  : arg2.vault_balance,
            timestamp          : v1,
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<VaultWitness, SponsorRecall>(arg1, witness(), v6);
    }

    public fun sponsor_request_withdrawal(arg0: &VaultConfig, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &mut SponsorVault, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        assert_version(arg0);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::assert_version(arg1);
        let v0 = 0x2::tx_context::sender(arg4);
        let v1 = 0x2::clock::timestamp_ms(arg3);
        assert!(0x2::table::contains<address, SponsorContribution>(&arg2.sponsors, v0), 5);
        assert!(!0x2::table::contains<address, SponsorWithdrawalRequest>(&arg2.pending_sponsor_withdrawals, v0), 14);
        assert!(arg2.outstanding_principal == 0, 15);
        let v2 = 0x2::table::borrow<address, SponsorContribution>(&arg2.sponsors, v0);
        let v3 = v2.shares;
        let v4 = v2.amount_contributed;
        let v5 = calculate_share_value(v3, arg2.total_shares, arg2.vault_balance);
        assert!(v5 <= arg2.vault_balance, 1);
        arg2.vault_balance = arg2.vault_balance - v5;
        arg2.total_shares = arg2.total_shares - v3;
        arg2.total_contributions = arg2.total_contributions - v4;
        let v6 = remove_sponsor(arg2, v0);
        if (0x1::option::is_some<0x2::object::ID>(&v6)) {
            0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::places::note_uncollected(&mut arg2.id, v0, 0x1::option::destroy_some<0x2::object::ID>(v6));
        } else {
            0x1::option::destroy_none<0x2::object::ID>(v6);
        };
        let v7 = v1 + 0;
        let v8 = SponsorWithdrawalRequest{
            sponsor_address : v0,
            requested_at    : v1,
            executable_at   : v7,
            snapshot_amount : v5,
        };
        0x2::table::add<address, SponsorWithdrawalRequest>(&mut arg2.pending_sponsor_withdrawals, v0, v8);
        arg2.updated_at = v1;
        let v9 = SponsorWithdrawalRequested{
            vault_id           : 0x2::object::id<SponsorVault>(arg2),
            sponsor            : v0,
            proportional_share : v5,
            shares_burned      : v3,
            new_vault_balance  : arg2.vault_balance,
            executable_at      : v7,
            timestamp          : v1,
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<VaultWitness, SponsorWithdrawalRequested>(arg1, witness(), v9);
    }

    public(friend) fun use_vault_for_entry(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg1: &mut SponsorVault, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg3: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::AccountAuth, arg4: u64, arg5: 0x1::string::String, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) : u64 {
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::verify_auth(arg2, arg3);
        use_vault_internal(arg0, arg1, arg2, arg4, arg5, 0x2::clock::timestamp_ms(arg6), arg7)
    }

    fun use_vault_internal(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg1: &mut SponsorVault, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg3: u64, arg4: 0x1::string::String, arg5: u64, arg6: &0x2::tx_context::TxContext) : u64 {
        assert!(arg1.owner_account_id == 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::id(arg2), 0);
        assert!(arg3 > 0, 6);
        assert!(arg3 <= arg1.vault_balance, 1);
        arg1.vault_balance = arg1.vault_balance - arg3;
        arg1.outstanding_principal = arg1.outstanding_principal + arg3;
        arg1.lifetime_used = arg1.lifetime_used + arg3;
        arg1.last_used_at = arg5;
        arg1.updated_at = arg5;
        let v0 = 0;
        while (v0 < 0x1::vector::length<address>(&arg1.sponsor_addresses)) {
            0x2::table::borrow_mut<address, SponsorContribution>(&mut arg1.sponsors, *0x1::vector::borrow<address>(&arg1.sponsor_addresses, v0)).last_used_timestamp = arg5;
            v0 = v0 + 1;
        };
        let v1 = VaultFundsUsed{
            vault_id          : 0x2::object::id<SponsorVault>(arg1),
            amount            : arg3,
            usage_type        : arg4,
            new_vault_balance : arg1.vault_balance,
            timestamp         : arg5,
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<VaultWitness, VaultFundsUsed>(arg0, witness(), v1);
        arg3
    }

    public(friend) fun witness() : VaultWitness {
        VaultWitness{dummy_field: false}
    }

    // decompiled from Move bytecode v7
}

