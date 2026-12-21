module 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::vault {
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

    struct SponsorPosition has key {
        id: 0x2::object::UID,
        vault_id: 0x2::object::ID,
        original_sponsor: address,
        shares: u64,
        amount_contributed: u64,
        funding_source: 0x1::string::String,
        created_at: u64,
        last_deposit_at: u64,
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
        stake: u64,
        prize: u64,
        profit: u64,
        sponsors_share: u64,
        new_vault_balance: u64,
        timestamp: u64,
    }

    struct LossRecorded has copy, drop {
        vault_id: 0x2::object::ID,
        amount_lost: u64,
        timestamp: u64,
    }

    struct FundsReturnedToVault has copy, drop {
        vault_id: 0x2::object::ID,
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
        timestamp: u64,
    }

    struct SponsorWithdrawalRequested has copy, drop {
        vault_id: 0x2::object::ID,
        sponsor: address,
        proportional_share: u64,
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
        amount: u64,
        timestamp: u64,
    }

    struct SponsorPositionCreated has copy, drop {
        position_id: 0x2::object::ID,
        vault_id: 0x2::object::ID,
        sponsor: address,
        amount: u64,
        shares: u64,
        funding_source: 0x1::string::String,
        timestamp: u64,
    }

    struct SponsorPositionBurned has copy, drop {
        position_id: 0x2::object::ID,
        vault_id: 0x2::object::ID,
        original_sponsor: address,
        withdrawn_by: address,
        shares_burned: u64,
        amount_contributed: u64,
        amount_withdrawn: u64,
        timestamp: u64,
    }

    struct SponsorContributionUpdated has copy, drop {
        vault_id: 0x2::object::ID,
        sponsor: address,
        new_shares: u64,
        new_amount_contributed: u64,
        timestamp: u64,
    }

    public fun id(arg0: &SponsorVault) : 0x2::object::ID {
        0x2::object::id<SponsorVault>(arg0)
    }

    public fun create_vault(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg1: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::AccountAuth, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        abort 19
    }

    public fun owner_reset_empty_vault(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg1: &mut SponsorVault, arg2: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg3: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::AccountAuth, arg4: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::config::ConfigStore, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        abort 19
    }

    public fun player_share_bps() : u64 {
        5000
    }

    public fun share_price(arg0: &SponsorVault) : u64 {
        abort 19
    }

    public fun sponsor_burn_settled_position(arg0: &SponsorVault, arg1: SponsorPosition, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) {
        abort 19
    }

    public fun sponsor_deposit(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg2: &mut SponsorVault, arg3: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg4: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::AccountAuth, arg5: u64, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        abort 19
    }

    public fun sponsor_deposit_with_purchased_credits(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg2: &mut SponsorVault, arg3: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg4: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::AccountAuth, arg5: u64, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        abort 19
    }

    public fun sponsor_deposit_with_tokens(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg2: &mut SponsorVault, arg3: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg4: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::AccountAuth, arg5: &mut 0x2::token::TokenPolicy<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko_credits::ZENKO_CREDITS>, arg6: 0x2::token::Token<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko_credits::ZENKO_CREDITS>, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        abort 19
    }

    public fun sponsor_deposit_with_usdsui(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg2: &mut SponsorVault, arg3: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg4: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::AccountAuth, arg5: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko_credits::CreditsStore, arg6: 0x2::coin::Coin<0x44f838219cf67b058f3b37907b655f226153c18e33dfcd0da559a844fea9b1c1::usdsui::USDSUI>, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        abort 19
    }

    public fun sponsor_execute_withdrawal(arg0: &mut SponsorVault, arg1: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko_credits::CreditsStore, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        abort 19
    }

    public fun sponsor_recall_unused(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg1: &mut SponsorVault, arg2: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg3: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::AccountAuth, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        abort 19
    }

    public fun sponsor_request_withdrawal(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg1: &mut SponsorVault, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) {
        abort 19
    }

    public fun sponsor_withdraw_with_position(arg0: &mut SponsorVault, arg1: SponsorPosition, arg2: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko_credits::CreditsStore, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        abort 19
    }

    // decompiled from Move bytecode v7
}

