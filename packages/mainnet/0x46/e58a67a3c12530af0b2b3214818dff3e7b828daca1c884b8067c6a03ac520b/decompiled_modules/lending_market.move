module 0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::lending_market {
    struct DepositReserveAndObligationEvent has copy, drop {
        obligation_owner: address,
        reserve: address,
        deposit_amount: u64,
        mint_collateral_amount: u64,
        deposited_collateral_amount_obligation: u64,
        total_reserve_supplied: u128,
        total_reserve_mint_collateral: u64,
        new_cumulative_borrow_rate_sf: u256,
        has_debt: bool,
    }

    struct WithdrawObligationCollateralEvent has copy, drop {
        obligation_owner: address,
        reserve: 0x2::object::ID,
        market_type: 0x1::string::String,
        withdraw_amount: u64,
        burn_collateral_amount: u64,
        remaining_deposited_amount_obligation: u64,
        remaining_reserve_supplied_sf: u256,
        remaining_reserve_mint_collateral: u64,
        new_cumulative_borrow_rate_sf: u256,
        has_debt: bool,
    }

    struct BorrowObligationLiquidityEvent has copy, drop {
        obligation_owner: address,
        reserve: 0x2::object::ID,
        market_type: 0x1::string::String,
        borrow_amount: u64,
        total_reserve_borrowed_sf: u256,
        borrowed_amount_obligation_sf: u256,
        new_cumulative_borrow_rate_sf: u256,
        has_debt: bool,
    }

    struct RepayObligationLiquidityEvent has copy, drop {
        obligation_owner: address,
        reserve: 0x2::object::ID,
        market_type: 0x1::string::String,
        repay_amount: u64,
        total_reserve_supplied_sf: u256,
        total_reserve_borrowed_sf: u256,
        remaining_borrowed_amount_obligation_sf: u256,
        new_cumulative_borrow_rate_sf: u256,
        has_debt: bool,
    }

    struct LockReserveEvent has copy, drop {
        owner: address,
        obligation: address,
    }

    struct LiquidationEvent has copy, drop {
        obligation_owner: address,
        liquidate_reserve: address,
        repay_reserve: address,
        repay_liquidity_amount: u64,
        withdraw_liquidity_amount: u64,
        burn_collateral_amount: u64,
        remaining_deposited_amount_obligation: u64,
        remaining_borrowed_amount_obligation_sf: u256,
        total_withdraw_reserve_supplied_sf: u256,
        total_withdraw_reserve_mint_collateral: u64,
        total_repay_reserve_supplied_sf: u256,
        total_repay_reserve_borrowed_sf: u256,
        new_repay_reserve_cumulative_borrow_rate_sf: u256,
        new_withdraw_reserve_cumulative_borrow_rate_sf: u256,
        has_debt: bool,
    }

    public fun add_reward_token_treasury<T0>(arg0: &0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::operator::OperatorCap, arg1: &0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::version::Version, arg2: &mut 0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::token_reward_state::TokenRewardState, arg3: 0x2::coin::TreasuryCap<T0>) {
        abort 5001
    }

    public fun borrow_obligation_liquidity<T0, T1>(arg0: &0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::obligation::ObligationOwnerCap<T0>, arg1: &0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::version::Version, arg2: &mut 0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::reserve::Reserve<T0, T1>, arg3: &mut 0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::obligation::Obligation<T0>, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T1> {
        abort 5001
    }

    public fun calculate_liquidate<T0, T1>(arg0: &0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::operator::OperatorCap, arg1: &0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::version::Version, arg2: &mut 0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::reserve::Reserve<T0, T1>, arg3: &mut 0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::obligation::Obligation<T0>, arg4: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T1> {
        abort 5001
    }

    public fun change_reward_config<T0, T1, T2>(arg0: &0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::operator::OperatorCap, arg1: &0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::version::Version, arg2: &mut 0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::reserve::Reserve<T0, T1>, arg3: u64, arg4: u8, arg5: u64, arg6: u64) {
        abort 5001
    }

    public fun claim_reward<T0, T1>(arg0: &0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::version::Version, arg1: &mut 0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::token_reward_state::TokenRewardState, arg2: &mut 0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::obligation::Obligation<T0>, arg3: address, arg4: u8, arg5: &mut 0x2::tx_context::TxContext) {
        abort 5001
    }

    public fun deposit_ctokens_into_obligation<T0, T1>(arg0: &0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::obligation::ObligationOwnerCap<T0>, arg1: &0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::version::Version, arg2: &mut 0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::reserve::Reserve<T0, T1>, arg3: &mut 0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::obligation::Obligation<T0>, arg4: 0x2::coin::Coin<0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::reserve::CToken<T0, T1>>, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        abort 5001
    }

    public fun deposit_reserve_liquidity_and_mint_ctokens<T0, T1>(arg0: &0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::version::Version, arg1: &mut 0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::reserve::Reserve<T0, T1>, arg2: 0x2::coin::Coin<T1>, arg3: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::reserve::CToken<T0, T1>> {
        abort 5001
    }

    public fun init_market<T0>(arg0: &0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::operator::OperatorCap, arg1: &0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::version::Version, arg2: &mut 0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::market_registry::MarketRegistry, arg3: 0x1::string::String, arg4: &mut 0x2::tx_context::TxContext) {
        abort 5001
    }

    public fun init_obligation<T0>(arg0: &0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::version::Version, arg1: &mut 0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::market::Market<T0>, arg2: address, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : (0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::obligation::ObligationOwnerCap<T0>, 0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::obligation::Obligation<T0>) {
        abort 5001
    }

    public fun init_reserve<T0, T1>(arg0: &0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::operator::OperatorCap, arg1: &0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::version::Version, arg2: &mut 0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::market::Market<T0>, arg3: u16, arg4: u16, arg5: u16, arg6: u16, arg7: u16, arg8: u16, arg9: u16, arg10: u16, arg11: u16, arg12: u64, arg13: u64, arg14: u64, arg15: u64, arg16: u64, arg17: u16, arg18: u16, arg19: u128, arg20: u16, arg21: 0x1::string::String, arg22: u8, arg23: u64, arg24: u64, arg25: u64, arg26: u64, arg27: u64, arg28: u64, arg29: 0x1::option::Option<0x1::string::String>, arg30: 0x1::option::Option<0x1::string::String>, arg31: &0x2::clock::Clock, arg32: &mut 0x2::tx_context::TxContext) {
        abort 5001
    }

    public fun init_reward_config<T0, T1, T2>(arg0: &0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::operator::OperatorCap, arg1: &0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::version::Version, arg2: &mut 0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::reserve::Reserve<T0, T1>, arg3: u8, arg4: u64, arg5: u64, arg6: u64, arg7: &0x2::clock::Clock) {
        abort 5001
    }

    public fun init_user_reward<T0, T1>(arg0: &0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::version::Version, arg1: &mut 0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::obligation::Obligation<T0>, arg2: address, arg3: u8, arg4: u16, arg5: &mut 0x2::tx_context::TxContext) {
        abort 5001
    }

    public fun lock_to_liquidate<T0>(arg0: &0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::operator::OperatorCap, arg1: &0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::version::Version, arg2: &mut 0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::obligation::Obligation<T0>) {
        abort 5001
    }

    public fun refresh_obligation<T0, T1, T2, T3, T4>(arg0: &0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::version::Version, arg1: &mut 0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::obligation::Obligation<T0>, arg2: &0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::reserve::Reserve<T0, T1>, arg3: &0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::reserve::Reserve<T0, T2>, arg4: &0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::reserve::Reserve<T0, T3>, arg5: &0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::reserve::Reserve<T0, T4>, arg6: &0x2::clock::Clock) {
        abort 5001
    }

    public fun refresh_reserve<T0, T1>(arg0: &0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::version::Version, arg1: &mut 0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::reserve::Reserve<T0, T1>, arg2: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg3: &0x2::clock::Clock) {
        abort 5001
    }

    public fun repay_liquidate_reserve<T0, T1, T2>(arg0: &0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::operator::OperatorCap, arg1: &0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::version::Version, arg2: &mut 0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::reserve::Reserve<T0, T1>, arg3: &mut 0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::reserve::Reserve<T0, T2>, arg4: &mut 0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::obligation::Obligation<T0>, arg5: 0x2::coin::Coin<T2>, arg6: u64, arg7: u64, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) {
        abort 5001
    }

    public fun repay_obligation_liquidity<T0, T1>(arg0: &0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::obligation::ObligationOwnerCap<T0>, arg1: &0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::version::Version, arg2: &mut 0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::reserve::Reserve<T0, T1>, arg3: &mut 0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::obligation::Obligation<T0>, arg4: &mut 0x2::coin::Coin<T1>, arg5: u64, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        abort 5001
    }

    public fun share_obligation<T0>(arg0: &0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::version::Version, arg1: 0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::obligation::Obligation<T0>) {
        abort 5001
    }

    public fun update_reserve_config<T0, T1>(arg0: &0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::operator::OperatorCap, arg1: &0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::version::Version, arg2: &mut 0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::reserve::Reserve<T0, T1>, arg3: 0x1::option::Option<u16>, arg4: 0x1::option::Option<u16>, arg5: 0x1::option::Option<u16>, arg6: 0x1::option::Option<u16>, arg7: 0x1::option::Option<u16>, arg8: 0x1::option::Option<u16>, arg9: 0x1::option::Option<u16>, arg10: 0x1::option::Option<u16>, arg11: 0x1::option::Option<u16>, arg12: 0x1::option::Option<u64>, arg13: 0x1::option::Option<u64>, arg14: 0x1::option::Option<u64>, arg15: 0x1::option::Option<u64>, arg16: 0x1::option::Option<u64>, arg17: 0x1::option::Option<u16>, arg18: 0x1::option::Option<u16>, arg19: 0x1::option::Option<u128>, arg20: 0x1::option::Option<u16>, arg21: 0x1::option::Option<u64>, arg22: 0x1::option::Option<u64>, arg23: 0x1::option::Option<u64>, arg24: 0x1::option::Option<u64>, arg25: 0x1::option::Option<u64>, arg26: 0x1::option::Option<u64>, arg27: 0x1::option::Option<0x1::string::String>, arg28: 0x1::option::Option<0x1::string::String>) {
        abort 5001
    }

    public fun update_reward_config<T0, T1>(arg0: &0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::version::Version, arg1: &mut 0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::reserve::Reserve<T0, T1>, arg2: u8, arg3: &0x2::clock::Clock) {
        abort 5001
    }

    public fun update_user_reward<T0, T1>(arg0: &0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::version::Version, arg1: &mut 0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::obligation::Obligation<T0>, arg2: &0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::reserve::Reserve<T0, T1>, arg3: u8, arg4: &0x2::tx_context::TxContext) {
        abort 5001
    }

    public fun withdraw_ctoken_and_redeem_liquidity<T0, T1>(arg0: &0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::obligation::ObligationOwnerCap<T0>, arg1: &0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::version::Version, arg2: &mut 0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::reserve::Reserve<T0, T1>, arg3: &mut 0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::obligation::Obligation<T0>, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T1> {
        abort 5001
    }

    public fun withdraw_protocol_fee<T0, T1>(arg0: &0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::operator::OperatorCap, arg1: &0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::version::Version, arg2: &mut 0x69dfb26296901888fb97624093da331c76f88d0bfa50bdfbcb27041ebba70ab4::reserve::Reserve<T0, T1>, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T1> {
        abort 5001
    }

    // decompiled from Move bytecode v6
}

