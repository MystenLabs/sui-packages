module 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager {
    struct PoolManagerReserveInformation has key {
        id: 0x2::object::UID,
        initialized: bool,
        users: 0x2::table_vec::TableVec<address>,
        user_amount: u128,
        total_collateral: u128,
        total_debt: u128,
        total_pending_loan_deposit: u128,
        total_pending_withdrawal: u128,
        protocol_profit_accumulate: u128,
        total_interest_collected: u128,
        total_liquidation_bonus: u128,
        total_bad_debt: u128,
        interest_update_information: 0x2::table_vec::TableVec<InterestUpdateInformation>,
        liquidate_information: 0x2::table_vec::TableVec<LiquidateInformation>,
    }

    struct LiquidateInformation has copy, drop, store {
        active: bool,
        user: address,
        liquidator: address,
        collateral_price: u128,
        collateral_price_decimal: u8,
        liquidate_debt: u128,
        liquidate_interest: u128,
        liquidate_collateral: u128,
        liquidation_bonus_rate: u128,
        collateral_owed: u128,
    }

    struct InterestUpdateInformation has copy, store {
        base_interest_update: u128,
        timestamp: u64,
    }

    struct PoolManagerReserveInformationView has copy, drop {
        user_amount: u128,
        total_collateral: u128,
        total_debt: u128,
        total_pending_withdrawal: u128,
    }

    struct UserPoolReserveInformationView has copy, drop {
        timestamp_index: u64,
        collateral: u128,
        debt: u128,
        accumulated_interest: u128,
        pending_withdrawal: u128,
    }

    struct UserLiquidationStatusView has copy, drop {
        premium_interest_rate: u128,
        ltv: u128,
        liquidation_threshold: u128,
        recovery_ltv: u128,
        liquidate_buffer: u128,
        can_liquidate: bool,
        liquidate_usdt: u128,
        liquidate_price: u128,
        oracle_decimal: u8,
    }

    struct LoanTokenDeposit has copy, drop {
        user: address,
        amount: u64,
        pending_loan_deposit: u128,
        user_total_debt: u128,
    }

    struct PendingLoanDepositCancelled has copy, drop {
        user: address,
        amount: u128,
        user_total_debt: u128,
        pending_loan_deposit: u128,
    }

    struct Supply has copy, drop {
        user: address,
        amount: u64,
        user_total_supply: u128,
        protocol_total_supply: u128,
    }

    struct Borrow has copy, drop {
        user: address,
        amount: u64,
        user_total_debt: u128,
        protocol_total_debt: u128,
        pending_loan_deposit: u128,
    }

    struct Repay has copy, drop {
        user: address,
        amount: u64,
        interest: u64,
        user_total_debt: u128,
        protocol_total_debt: u128,
    }

    struct Withdraw has copy, drop {
        user: address,
        amount: u64,
        user_total_supply: u128,
        protocol_total_supply: u128,
        pending_withdrawal: u128,
        timestamp: u64,
    }

    struct WithdrawFulfilled has copy, drop {
        user: address,
        amount: u64,
        pending_withdrawal: u128,
    }

    struct Liquidation has copy, drop {
        user: address,
        collateral_decrease: u128,
        debt_decrease: u128,
        interest: u128,
    }

    struct Liquidate has copy, drop {
        user: address,
        liquidator: address,
        liquidate_usdt: u128,
        liquidate_collateral: u128,
        liquidate_price: u128,
        liquidation_uid: u64,
    }

    struct UpdateLiquidateResult has copy, drop {
        target_uid: u64,
        user: address,
        liquidator: address,
        liquidate_price: u128,
        actual_liquidate_collateral: u128,
        bonus: u128,
        interest: u128,
        payment: u128,
        compensation: u128,
    }

    struct LiquidateFulfilled has copy, drop {
        target_uid: u64,
        user: address,
        liquidator: address,
        amount: u64,
    }

    struct BadDebt has copy, drop {
        user: address,
        target_uid: u64,
        amount: u128,
    }

    public entry fun borrow(arg0: u64, arg1: &mut PoolManagerReserveInformation, arg2: &mut 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::Custodian, arg3: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg4: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::access_control::AccessConfig, arg5: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::PoolManagerConfig, arg6: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::oracle::OracleConfig, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::access_control::assert_not_paused(arg4);
        let v0 = 0x2::tx_context::sender(arg8);
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::assert_pool_initialized(v0, arg2);
        assert_valid_amount(arg0);
        update_state(v0, arg1, arg2, arg7);
        let v1 = 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::get_user_pending_loan_deposit(v0, arg2);
        assert!(calculate_max_borrow_amount(0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::ltv(v0, arg2), 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::get_user_collateral(v0, arg2), 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::get_user_debt(v0, arg2) + v1, 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::oracle::get_price(0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::collateral_name(arg5), arg3, arg6, arg7), 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::usdt_decimal(arg5), 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::collateral_decimal(arg5), (0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::oracle::get_decimal(0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::collateral_name(arg5), arg3, arg6, arg7) as u8)) >= (arg0 as u128), 2);
        let v2 = v1 + (arg0 as u128);
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::update_user_pending_loan_deposit(v0, v2, arg2);
        arg1.total_pending_loan_deposit = arg1.total_pending_loan_deposit + (arg0 as u128);
        let v3 = Borrow{
            user                 : v0,
            amount               : arg0,
            user_total_debt      : 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::get_user_debt(v0, arg2),
            protocol_total_debt  : arg1.total_debt,
            pending_loan_deposit : v2,
        };
        0x2::event::emit<Borrow>(v3);
    }

    public entry fun set_user_pool_config(arg0: address, arg1: u128, arg2: u128, arg3: u128, arg4: u128, arg5: &mut PoolManagerReserveInformation, arg6: &mut 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::Custodian, arg7: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::access_control::AccessConfig, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) {
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::access_control::assert_admin_role(0x2::tx_context::sender(arg9), arg7);
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::access_control::assert_not_paused(arg7);
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::assert_pool_initialized(arg0, arg6);
        update_state(arg0, arg5, arg6, arg8);
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::set_user_pool_config(arg0, arg1, arg2, arg3, arg4, arg6);
    }

    fun assert_real_collateral<T0>(arg0: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::PoolManagerConfig) {
        assert!(0x1::string::utf8(0x1::ascii::into_bytes(0x1::type_name::into_string(0x1::type_name::get<T0>()))) == 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::collateral_name(arg0), 1);
    }

    fun assert_real_usdt<T0>(arg0: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::PoolManagerConfig) {
        assert!(0x1::string::utf8(0x1::ascii::into_bytes(0x1::type_name::into_string(0x1::type_name::get<T0>()))) == 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::usdt_name(arg0), 1);
    }

    fun assert_valid_amount(arg0: u64) {
        assert!(arg0 > 0, 3);
    }

    public fun calculate_accumulated_debt(arg0: u128, arg1: u128, arg2: u128, arg3: u64, arg4: u64) : u128 {
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::math_utils::safe_cast_2((arg0 as u256) * 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::math_utils::calculate_compounded_interest(((arg1 + arg2) as u256) * 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::wad_ray_math::ray() / (10000 as u256), arg3, arg4) / 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::wad_ray_math::ray()) - arg0
    }

    public fun calculate_liquidate_amount(arg0: u128, arg1: u128, arg2: u128, arg3: u128, arg4: u128, arg5: u8, arg6: u8, arg7: u8) : (u128, u128) {
        if (arg1 + arg0 >= 10000) {
            return (arg3, arg2)
        };
        let v0 = 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::math_utils::safe_cast_2(((arg3 as u256) - ((arg2 * arg4 * arg0) as u256) * 0x1::u256::pow(10, arg5) / 0x1::u256::pow(10, arg6 + arg7) * (10000 as u256)) * ((10000 - arg1) as u256) / ((10000 - arg1 - arg0) as u256));
        let v1 = v0;
        if (v0 > arg3) {
            v1 = arg3;
        };
        let v2 = 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::math_utils::safe_cast_2(((v1 * 10000) as u256) * 0x1::u256::pow(10, arg6 + arg7) / ((arg4 * (10000 - arg1)) as u256) * 0x1::u256::pow(10, arg5));
        let v3 = v2;
        if (v2 > arg2) {
            v3 = arg2;
        };
        (v1, v3)
    }

    public fun calculate_max_borrow_amount(arg0: u128, arg1: u128, arg2: u128, arg3: u128, arg4: u8, arg5: u8, arg6: u8) : u128 {
        let v0 = 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::math_utils::safe_cast_2(((arg1 * arg3) as u256) * 0x1::u256::pow(10, arg4) / 0x1::u256::pow(10, arg5) * 0x1::u256::pow(10, arg6) * (arg0 as u256) / (10000 as u256));
        if (v0 > arg2) {
            v0 - arg2
        } else {
            0
        }
    }

    public fun calculate_max_withdraw_amount(arg0: u128, arg1: u128, arg2: u128, arg3: u128, arg4: u8, arg5: u8, arg6: u8) : u128 {
        if (arg2 == 0) {
            arg1
        } else {
            let v1 = ((arg3 * arg0) as u256) * 0x1::u256::pow(10, arg4);
            let v2 = 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::math_utils::safe_cast_2(((arg2 as u256) * 0x1::u256::pow(10, arg6 + arg5) * (10000 as u256) + v1 - 1) / v1);
            if (arg1 > v2) {
                arg1 - v2
            } else {
                0
            }
        }
    }

    public entry fun cancel_loan_token_deposit<T0>(arg0: address, arg1: u128, arg2: &mut PoolManagerReserveInformation, arg3: &mut 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::Custodian, arg4: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::PoolManagerConfig, arg5: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::access_control::AccessConfig, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::access_control::assert_not_paused(arg5);
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::access_control::assert_admin_role(0x2::tx_context::sender(arg7), arg5);
        assert_real_usdt<T0>(arg4);
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::assert_pool_initialized(arg0, arg3);
        update_state(arg0, arg2, arg3, arg6);
        assert!(arg1 > 0, 3);
        assert!(arg1 <= 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::get_user_pending_loan_deposit(arg0, arg3), 9);
        cancel_pending_loan_deposit(arg0, arg1, arg2, arg3);
    }

    fun cancel_pending_loan_deposit(arg0: address, arg1: u128, arg2: &mut PoolManagerReserveInformation, arg3: &mut 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::Custodian) {
        let v0 = 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::get_user_pending_loan_deposit(arg0, arg3) - arg1;
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::update_user_pending_loan_deposit(arg0, v0, arg3);
        arg2.total_pending_loan_deposit = arg2.total_pending_loan_deposit - arg1;
        let v1 = PendingLoanDepositCancelled{
            user                 : arg0,
            amount               : arg1,
            user_total_debt      : 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::get_user_debt(arg0, arg3),
            pending_loan_deposit : v0,
        };
        0x2::event::emit<PendingLoanDepositCancelled>(v1);
    }

    public entry fun change_loan_coin<T0>(arg0: &0x2::coin::CoinMetadata<T0>, arg1: &PoolManagerReserveInformation, arg2: &mut 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::PoolManagerConfig, arg3: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::access_control::AccessConfig, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(arg1.total_debt == 0 && arg1.total_pending_loan_deposit == 0, 13);
        let v0 = 0x2::table_vec::length<LiquidateInformation>(&arg1.liquidate_information);
        while (v0 > 0) {
            v0 = v0 - 1;
            assert!(!0x2::table_vec::borrow<LiquidateInformation>(&arg1.liquidate_information, v0).active, 13);
        };
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::set_usdt<T0>(arg0, arg2, arg3, arg4);
    }

    public fun check_liquidate_condition(arg0: u128, arg1: u128, arg2: u128, arg3: u128, arg4: u8, arg5: u8, arg6: u8) : bool {
        arg1 < 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::math_utils::safe_cast_2((arg2 as u256) * 0x1::u256::pow(10, arg6 + arg5) * (10000 as u256) / ((arg3 * arg0) as u256) * 0x1::u256::pow(10, arg4))
    }

    public entry fun create_pool(arg0: address, arg1: &mut PoolManagerReserveInformation, arg2: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::PoolManagerConfig, arg3: &mut 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::Custodian, arg4: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::access_control::AccessConfig, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::access_control::assert_admin_role(0x2::tx_context::sender(arg6), arg4);
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::access_control::assert_not_paused(arg4);
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::create_account(arg0, arg3, arg2, arg5);
        arg1.user_amount = arg1.user_amount + 1;
        0x2::table_vec::push_back<address>(&mut arg1.users, arg0);
    }

    public entry fun fulfill_liquidate<T0>(arg0: u64, arg1: 0x2::coin::Coin<T0>, arg2: &mut PoolManagerReserveInformation, arg3: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::PoolManagerConfig, arg4: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::access_control::AccessConfig, arg5: &mut 0x2::tx_context::TxContext) {
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::access_control::assert_not_paused(arg4);
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::access_control::assert_treasury(0x2::tx_context::sender(arg5), arg4);
        assert_real_collateral<T0>(arg3);
        assert!(arg0 < 0x2::table_vec::length<LiquidateInformation>(&arg2.liquidate_information), 5);
        let v0 = 0x2::table_vec::borrow_mut<LiquidateInformation>(&mut arg2.liquidate_information, arg0);
        assert!(!v0.active && v0.collateral_owed > 0, 12);
        let v1 = 0x2::coin::value<T0>(&arg1);
        assert!((v1 as u128) == v0.collateral_owed, 3);
        v0.collateral_owed = 0;
        let v2 = v0.liquidator;
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(arg1, v2);
        let v3 = LiquidateFulfilled{
            target_uid : arg0,
            user       : v0.user,
            liquidator : v2,
            amount     : v1,
        };
        0x2::event::emit<LiquidateFulfilled>(v3);
    }

    public entry fun fulfill_withdraw<T0>(arg0: address, arg1: 0x2::coin::Coin<T0>, arg2: &mut PoolManagerReserveInformation, arg3: &mut 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::Custodian, arg4: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::PoolManagerConfig, arg5: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::access_control::AccessConfig, arg6: &mut 0x2::tx_context::TxContext) {
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::access_control::assert_not_paused(arg5);
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::access_control::assert_treasury(0x2::tx_context::sender(arg6), arg5);
        assert_real_collateral<T0>(arg4);
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::assert_pool_initialized(arg0, arg3);
        let v0 = 0x2::coin::value<T0>(&arg1);
        assert_valid_amount(v0);
        let v1 = 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::get_user_pending_withdrawal(arg0, arg3);
        assert!((v0 as u128) <= v1, 4);
        let v2 = v1 - (v0 as u128);
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::update_user_pending_withdrawal(arg0, v2, arg3);
        arg2.total_pending_withdrawal = arg2.total_pending_withdrawal - (v0 as u128);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(arg1, arg0);
        let v3 = WithdrawFulfilled{
            user               : arg0,
            amount             : v0,
            pending_withdrawal : v2,
        };
        0x2::event::emit<WithdrawFulfilled>(v3);
    }

    public fun get_accumulate_user_debt_by_page(arg0: u64, arg1: u64, arg2: &PoolManagerReserveInformation, arg3: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::Custodian, arg4: &0x2::clock::Clock) : u128 {
        let v0 = 0;
        while (arg0 < arg1 + 1) {
            let v1 = get_user_pool_reserve_information(*0x2::table_vec::borrow<address>(&arg2.users, arg0), arg2, arg3, arg4);
            v0 = v0 + v1.debt;
            arg0 = arg0 + 1;
        };
        v0
    }

    public fun get_interest_update_information(arg0: &PoolManagerReserveInformation) : vector<0x1::string::String> {
        let v0 = 0x1::vector::empty<0x1::string::String>();
        let v1 = 0;
        while (v1 < 0x2::table_vec::length<InterestUpdateInformation>(&arg0.interest_update_information)) {
            let v2 = 0x2::table_vec::borrow<InterestUpdateInformation>(&arg0.interest_update_information, v1);
            let v3 = 0x1::string::utf8(0x1::bcs::to_bytes<u128>(&v2.base_interest_update));
            0x1::string::append_utf8(&mut v3, 0x1::bcs::to_bytes<u64>(&v2.timestamp));
            0x1::vector::push_back<0x1::string::String>(&mut v0, v3);
            v1 = v1 + 1;
        };
        v0
    }

    public fun get_liquidate_information(arg0: u64, arg1: &PoolManagerReserveInformation) : LiquidateInformation {
        *0x2::table_vec::borrow<LiquidateInformation>(&arg1.liquidate_information, arg0)
    }

    public fun get_pool_manager_reserve_information(arg0: &PoolManagerReserveInformation, arg1: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::Custodian, arg2: &0x2::clock::Clock) : PoolManagerReserveInformationView {
        let v0 = arg0.user_amount;
        let v1 = 0;
        let v2 = 0;
        while (v2 < v0) {
            let v3 = get_user_pool_reserve_information(*0x2::table_vec::borrow<address>(&arg0.users, 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::math_utils::safe_cast(v2)), arg0, arg1, arg2);
            v1 = v1 + v3.debt;
            v2 = v2 + 1;
        };
        PoolManagerReserveInformationView{
            user_amount              : v0,
            total_collateral         : arg0.total_collateral,
            total_debt               : v1,
            total_pending_withdrawal : arg0.total_pending_withdrawal,
        }
    }

    public fun get_total_bad_debt(arg0: &PoolManagerReserveInformation) : u128 {
        arg0.total_bad_debt
    }

    public fun get_total_interest_collected(arg0: &PoolManagerReserveInformation) : u128 {
        arg0.total_interest_collected
    }

    public fun get_total_liquidation_bonus(arg0: &PoolManagerReserveInformation) : u128 {
        arg0.total_liquidation_bonus
    }

    public fun get_total_pending_loan_deposit(arg0: &PoolManagerReserveInformation) : u128 {
        arg0.total_pending_loan_deposit
    }

    public fun get_total_pending_withdrawal(arg0: &PoolManagerReserveInformation) : u128 {
        arg0.total_pending_withdrawal
    }

    public fun get_user_max_borrow_amount(arg0: address, arg1: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::Custodian, arg2: &PoolManagerReserveInformation, arg3: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::PoolManagerConfig, arg4: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg5: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::oracle::OracleConfig, arg6: &0x2::clock::Clock) : u128 {
        let v0 = get_user_pool_reserve_information(arg0, arg2, arg1, arg6);
        calculate_max_borrow_amount(0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::ltv(arg0, arg1), v0.collateral, v0.debt + 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::get_user_pending_loan_deposit(arg0, arg1), 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::oracle::get_price(0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::collateral_name(arg3), arg4, arg5, arg6), 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::usdt_decimal(arg3), 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::collateral_decimal(arg3), (0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::oracle::get_decimal(0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::collateral_name(arg3), arg4, arg5, arg6) as u8))
    }

    public fun get_user_max_withdraw_amount(arg0: address, arg1: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::Custodian, arg2: &PoolManagerReserveInformation, arg3: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::PoolManagerConfig, arg4: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg5: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::oracle::OracleConfig, arg6: &0x2::clock::Clock) : u128 {
        let v0 = get_user_pool_reserve_information(arg0, arg2, arg1, arg6);
        calculate_max_withdraw_amount(0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::ltv(arg0, arg1), v0.collateral, v0.debt + 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::get_user_pending_loan_deposit(arg0, arg1), 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::oracle::get_price(0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::collateral_name(arg3), arg4, arg5, arg6), 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::usdt_decimal(arg3), 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::collateral_decimal(arg3), (0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::oracle::get_decimal(0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::collateral_name(arg3), arg4, arg5, arg6) as u8))
    }

    public fun get_user_pool_reserve_information(arg0: address, arg1: &PoolManagerReserveInformation, arg2: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::Custodian, arg3: &0x2::clock::Clock) : UserPoolReserveInformationView {
        let v0 = 0x2::table_vec::length<InterestUpdateInformation>(&arg1.interest_update_information);
        let v1 = 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::get_user_debt(arg0, arg2);
        let v2 = 0;
        let v3 = v0;
        let v4 = 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::get_user_reserve_timestamp(arg0, arg2);
        while (v3 > 0) {
            if (v4 >= 0x2::table_vec::borrow<InterestUpdateInformation>(&arg1.interest_update_information, v3 - 1).timestamp) {
                v2 = v3 - 1;
                break
            };
            v3 = v3 - 1;
        };
        let v5 = 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::get_user_accumulated_interest(arg0, arg2);
        v3 = v2;
        while (v3 < v0) {
            let v6 = if (v3 + 1 == v0) {
                0x2::clock::timestamp_ms(arg3) / 1000
            } else {
                0x2::table_vec::borrow<InterestUpdateInformation>(&arg1.interest_update_information, v3 + 1).timestamp
            };
            let v7 = calculate_accumulated_debt(v1, 0x2::table_vec::borrow<InterestUpdateInformation>(&arg1.interest_update_information, v3).base_interest_update, 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::premium_interest_rate(arg0, arg2), v4, v6);
            v5 = v5 + v7;
            v1 = v1 + v7;
            v3 = v3 + 1;
        };
        UserPoolReserveInformationView{
            timestamp_index      : 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::get_user_reserve_timestamp(arg0, arg2),
            collateral           : 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::get_user_collateral(arg0, arg2),
            debt                 : v1,
            accumulated_interest : v5,
            pending_withdrawal   : 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::get_user_pending_withdrawal(arg0, arg2),
        }
    }

    public fun get_user_reserve_and_liquidation_status(arg0: address, arg1: &PoolManagerReserveInformation, arg2: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::Custodian, arg3: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg4: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::oracle::OracleConfig, arg5: &0x2::clock::Clock, arg6: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::PoolManagerConfig) : (UserPoolReserveInformationView, UserLiquidationStatusView) {
        let v0 = get_user_pool_reserve_information(arg0, arg1, arg2, arg5);
        let v1 = 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::oracle::get_price(0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::collateral_name(arg6), arg3, arg4, arg5);
        let v2 = (0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::oracle::get_decimal(0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::collateral_name(arg6), arg3, arg4, arg5) as u8);
        let v3 = 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::get_user_collateral(arg0, arg2);
        let v4 = v0.debt;
        let v5 = 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::usdt_decimal(arg6);
        let v6 = 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::collateral_decimal(arg6);
        let v7 = 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::liquidation_threshold(arg0, arg2);
        let v8 = 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::recovery_ltv(arg0, arg2);
        let v9 = 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::buffer(arg0, arg2);
        let v10 = check_liquidate_condition(v7, v3, v4, v1, v5, v6, v2);
        let v11 = 0;
        if (v10) {
            let (v12, _) = calculate_liquidate_amount(v8, v9, v3, v4, v1, v5, v6, v2);
            v11 = v12;
        };
        let v14 = UserLiquidationStatusView{
            premium_interest_rate : 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::premium_interest_rate(arg0, arg2),
            ltv                   : 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::ltv(arg0, arg2),
            liquidation_threshold : v7,
            recovery_ltv          : v8,
            liquidate_buffer      : v9,
            can_liquidate         : v10,
            liquidate_usdt        : v11,
            liquidate_price       : v1,
            oracle_decimal        : v2,
        };
        (v0, v14)
    }

    public fun get_users(arg0: &PoolManagerReserveInformation) : vector<address> {
        let v0 = 0;
        let v1 = vector[];
        while (v0 < 0x2::table_vec::length<address>(&arg0.users)) {
            0x1::vector::push_back<address>(&mut v1, *0x2::table_vec::borrow<address>(&arg0.users, v0));
            v0 = v0 + 1;
        };
        v1
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = InterestUpdateInformation{
            base_interest_update : 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::initial_base_interest_rate(),
            timestamp            : 0,
        };
        let v1 = 0x2::table_vec::empty<InterestUpdateInformation>(arg0);
        0x2::table_vec::push_back<InterestUpdateInformation>(&mut v1, v0);
        let v2 = PoolManagerReserveInformation{
            id                          : 0x2::object::new(arg0),
            initialized                 : false,
            users                       : 0x2::table_vec::empty<address>(arg0),
            user_amount                 : 0,
            total_collateral            : 0,
            total_debt                  : 0,
            total_pending_loan_deposit  : 0,
            total_pending_withdrawal    : 0,
            protocol_profit_accumulate  : 0,
            total_interest_collected    : 0,
            total_liquidation_bonus     : 0,
            total_bad_debt              : 0,
            interest_update_information : v1,
            liquidate_information       : 0x2::table_vec::empty<LiquidateInformation>(arg0),
        };
        0x2::transfer::share_object<PoolManagerReserveInformation>(v2);
    }

    public fun initiallize<T0, T1>(arg0: &0x2::coin::CoinMetadata<T1>, arg1: &0x2::coin::CoinMetadata<T0>, arg2: vector<u8>, arg3: &mut PoolManagerReserveInformation, arg4: &mut 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::PoolManagerConfig, arg5: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::access_control::AccessConfig, arg6: &mut 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::oracle::OracleConfig, arg7: &0x2::clock::Clock, arg8: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::access_control::DefaultAdminCap, arg9: &mut 0x2::tx_context::TxContext) {
        assert!(!arg3.initialized, 0);
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::set_usdt<T1>(arg0, arg4, arg5, arg9);
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::set_collateral<T0>(arg1, arg4, arg5, arg9);
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::set_pyth_oracle<T0>(arg2, arg4, arg5, arg1, arg6, arg7, arg9);
        arg3.initialized = true;
    }

    public entry fun liquidate_legacy(arg0: address, arg1: u128, arg2: u128, arg3: &mut 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::Custodian, arg4: &mut PoolManagerReserveInformation, arg5: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::access_control::AccessConfig, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::access_control::assert_admin_role(0x2::tx_context::sender(arg7), arg5);
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::access_control::assert_not_paused(arg5);
        update_state(arg0, arg4, arg3, arg6);
        let v0 = 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::get_user_pending_loan_deposit(arg0, arg3);
        if (v0 > 0) {
            cancel_pending_loan_deposit(arg0, v0, arg4, arg3);
        };
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::update_user_collateral(arg0, 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::get_user_collateral(arg0, arg3) - arg1, arg3);
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::update_user_debt(arg0, 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::get_user_debt(arg0, arg3) - arg2, arg3);
        arg4.total_collateral = arg4.total_collateral - arg1;
        arg4.total_debt = arg4.total_debt - arg2;
        let v1 = 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::get_user_accumulated_interest(arg0, arg3);
        let v2 = if (v1 > arg2) {
            arg2
        } else {
            v1
        };
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::update_user_accumulated_interest(arg0, v1 - v2, arg3);
        let v3 = Liquidation{
            user                : arg0,
            collateral_decrease : arg1,
            debt_decrease       : arg2,
            interest            : v2,
        };
        0x2::event::emit<Liquidation>(v3);
    }

    public entry fun loan_token_deposit<T0>(arg0: address, arg1: 0x2::coin::Coin<T0>, arg2: &mut PoolManagerReserveInformation, arg3: &mut 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::Custodian, arg4: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg5: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::access_control::AccessConfig, arg6: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::PoolManagerConfig, arg7: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::oracle::OracleConfig, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) {
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::access_control::assert_not_paused(arg5);
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::access_control::assert_admin_role(0x2::tx_context::sender(arg9), arg5);
        assert_real_usdt<T0>(arg6);
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::assert_pool_initialized(arg0, arg3);
        let v0 = 0x2::coin::value<T0>(&arg1);
        assert_valid_amount(v0);
        let v1 = 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::get_user_pending_loan_deposit(arg0, arg3);
        assert!((v0 as u128) <= v1, 9);
        update_state(arg0, arg2, arg3, arg8);
        assert!(calculate_max_borrow_amount(0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::ltv(arg0, arg3), 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::get_user_collateral(arg0, arg3), 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::get_user_debt(arg0, arg3), 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::oracle::get_price(0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::collateral_name(arg6), arg4, arg7, arg8), 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::usdt_decimal(arg6), 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::collateral_decimal(arg6), (0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::oracle::get_decimal(0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::collateral_name(arg6), arg4, arg7, arg8) as u8)) >= (v0 as u128), 2);
        let v2 = v1 - (v0 as u128);
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::update_user_pending_loan_deposit(arg0, v2, arg3);
        arg2.total_pending_loan_deposit = arg2.total_pending_loan_deposit - (v0 as u128);
        let v3 = 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::get_user_debt(arg0, arg3) + (v0 as u128);
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::update_user_debt(arg0, v3, arg3);
        arg2.total_debt = arg2.total_debt + (v0 as u128);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(arg1, arg0);
        let v4 = LoanTokenDeposit{
            user                 : arg0,
            amount               : v0,
            pending_loan_deposit : v2,
            user_total_debt      : v3,
        };
        0x2::event::emit<LoanTokenDeposit>(v4);
    }

    public fun repay<T0>(arg0: 0x2::coin::Coin<T0>, arg1: &mut PoolManagerReserveInformation, arg2: &mut 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::Custodian, arg3: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::access_control::AccessConfig, arg4: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::PoolManagerConfig, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::access_control::assert_not_paused(arg3);
        let v0 = 0x2::tx_context::sender(arg6);
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::assert_pool_initialized(v0, arg2);
        update_state(v0, arg1, arg2, arg5);
        let v1 = 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::get_user_debt(v0, arg2);
        let v2 = 0x2::coin::value<T0>(&arg0);
        let v3 = v2;
        assert_valid_amount(v2);
        assert_real_usdt<T0>(arg4);
        if ((v2 as u128) > v1) {
            v3 = 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::math_utils::safe_cast(v1);
        };
        let v4 = 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::get_user_accumulated_interest(v0, arg2);
        let v5 = if (v4 >= (v3 as u128)) {
            (v3 as u128)
        } else {
            v4
        };
        if (v3 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::split<T0>(&mut arg0, v3, arg6), 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::access_control::get_treasury(arg3));
        };
        arg1.total_interest_collected = arg1.total_interest_collected + v5;
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::update_user_accumulated_interest(v0, v4 - v5, arg2);
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::update_user_debt(v0, v1 - (v3 as u128), arg2);
        arg1.total_debt = arg1.total_debt - (v3 as u128);
        let v6 = Repay{
            user                : v0,
            amount              : v3,
            interest            : (v5 as u64),
            user_total_debt     : 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::get_user_debt(v0, arg2),
            protocol_total_debt : arg1.total_debt,
        };
        0x2::event::emit<Repay>(v6);
        arg0
    }

    public entry fun request_liquidate(arg0: address, arg1: &mut PoolManagerReserveInformation, arg2: &mut 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::Custodian, arg3: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg4: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::oracle::OracleConfig, arg5: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::PoolManagerConfig, arg6: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::access_control::AccessConfig, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::access_control::assert_not_paused(arg6);
        let v0 = 0x2::tx_context::sender(arg8);
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::access_control::assert_liquidator(v0, arg6);
        update_state(arg0, arg1, arg2, arg7);
        let v1 = 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::get_user_collateral(arg0, arg2);
        let v2 = 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::get_user_debt(arg0, arg2);
        let v3 = 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::oracle::get_price(0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::collateral_name(arg5), arg3, arg4, arg7);
        let v4 = 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::usdt_decimal(arg5);
        let v5 = 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::collateral_decimal(arg5);
        let v6 = (0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::oracle::get_decimal(0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::collateral_name(arg5), arg3, arg4, arg7) as u8);
        let v7 = 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::get_user_pending_loan_deposit(arg0, arg2);
        assert!(check_liquidate_condition(0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::liquidation_threshold(arg0, arg2), v1, v2 + v7, v3, v4, v5, v6), 8);
        if (v7 > 0) {
            cancel_pending_loan_deposit(arg0, v7, arg1, arg2);
            if (!check_liquidate_condition(0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::liquidation_threshold(arg0, arg2), v1, v2, v3, v4, v5, v6)) {
                return
            };
        };
        let (v8, v9) = calculate_liquidate_amount(0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::recovery_ltv(arg0, arg2), 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::buffer(arg0, arg2), v1, v2, v3, v4, v5, v6);
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::update_user_collateral(arg0, v1 - v9, arg2);
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::update_user_debt(arg0, v2 - v8, arg2);
        let v10 = 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::get_user_accumulated_interest(arg0, arg2);
        let v11 = if (v10 > v8) {
            v8
        } else {
            v10
        };
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::update_user_accumulated_interest(arg0, v10 - v11, arg2);
        arg1.total_collateral = arg1.total_collateral - v9;
        arg1.total_debt = arg1.total_debt - v8;
        let v12 = LiquidateInformation{
            active                   : true,
            user                     : arg0,
            liquidator               : v0,
            collateral_price         : v3,
            collateral_price_decimal : (v6 as u8),
            liquidate_debt           : v8,
            liquidate_interest       : v11,
            liquidate_collateral     : v9,
            liquidation_bonus_rate   : 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::liquidation_bonus_rate(arg5),
            collateral_owed          : 0,
        };
        0x2::table_vec::push_back<LiquidateInformation>(&mut arg1.liquidate_information, v12);
        let v13 = Liquidate{
            user                 : arg0,
            liquidator           : v0,
            liquidate_usdt       : v8,
            liquidate_collateral : v9,
            liquidate_price      : v3,
            liquidation_uid      : 0x2::table_vec::length<LiquidateInformation>(&arg1.liquidate_information) - 1,
        };
        0x2::event::emit<Liquidate>(v13);
    }

    public entry fun request_withdraw(arg0: u64, arg1: &mut PoolManagerReserveInformation, arg2: &mut 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::Custodian, arg3: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg4: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::oracle::OracleConfig, arg5: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::PoolManagerConfig, arg6: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::access_control::AccessConfig, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::access_control::assert_not_paused(arg6);
        let v0 = 0x2::tx_context::sender(arg8);
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::assert_pool_initialized(v0, arg2);
        assert_valid_amount(arg0);
        update_state(v0, arg1, arg2, arg7);
        let v1 = 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::get_user_debt(v0, arg2) + 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::get_user_pending_loan_deposit(v0, arg2);
        let v2 = if (v1 == 0) {
            0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::get_user_collateral(v0, arg2)
        } else {
            calculate_max_withdraw_amount(0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::ltv(v0, arg2), 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::get_user_collateral(v0, arg2), v1, 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::oracle::get_price(0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::collateral_name(arg5), arg3, arg4, arg7), 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::usdt_decimal(arg5), 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::collateral_decimal(arg5), (0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::oracle::get_decimal(0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::collateral_name(arg5), arg3, arg4, arg7) as u8))
        };
        assert!(v2 >= (arg0 as u128), 2);
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::update_user_collateral(v0, 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::get_user_collateral(v0, arg2) - (arg0 as u128), arg2);
        let v3 = 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::get_user_pending_withdrawal(v0, arg2) + (arg0 as u128);
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::update_user_pending_withdrawal(v0, v3, arg2);
        arg1.total_collateral = arg1.total_collateral - (arg0 as u128);
        arg1.total_pending_withdrawal = arg1.total_pending_withdrawal + (arg0 as u128);
        let v4 = Withdraw{
            user                  : v0,
            amount                : arg0,
            user_total_supply     : 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::get_user_collateral(v0, arg2),
            protocol_total_supply : arg1.total_collateral,
            pending_withdrawal    : v3,
            timestamp             : 0x2::clock::timestamp_ms(arg7) / 1000,
        };
        0x2::event::emit<Withdraw>(v4);
    }

    public entry fun set_base_interest_rate(arg0: u128, arg1: &mut PoolManagerReserveInformation, arg2: &mut 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::PoolManagerConfig, arg3: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::access_control::AccessConfig, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::access_control::assert_admin_role(0x2::tx_context::sender(arg5), arg3);
        let v0 = InterestUpdateInformation{
            base_interest_update : arg0,
            timestamp            : 0x2::clock::timestamp_ms(arg4) / 1000,
        };
        0x2::table_vec::push_back<InterestUpdateInformation>(&mut arg1.interest_update_information, v0);
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::set_base_interest_rate(arg0, arg2);
    }

    public entry fun supply<T0>(arg0: 0x2::coin::Coin<T0>, arg1: &mut PoolManagerReserveInformation, arg2: &mut 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::Custodian, arg3: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::PoolManagerConfig, arg4: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::access_control::AccessConfig, arg5: &mut 0x2::tx_context::TxContext) {
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::access_control::assert_not_paused(arg4);
        let v0 = 0x2::tx_context::sender(arg5);
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::assert_pool_initialized(v0, arg2);
        assert_real_collateral<T0>(arg3);
        let v1 = 0x2::coin::value<T0>(&arg0);
        assert_valid_amount(v1);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(arg0, 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::access_control::get_treasury(arg4));
        arg1.total_collateral = arg1.total_collateral + (v1 as u128);
        let v2 = Supply{
            user                  : v0,
            amount                : v1,
            user_total_supply     : 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::update_user_collateral(v0, 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::get_user_collateral(v0, arg2) + (v1 as u128), arg2),
            protocol_total_supply : arg1.total_collateral,
        };
        0x2::event::emit<Supply>(v2);
    }

    public entry fun update_liquidate_result<T0>(arg0: 0x2::coin::Coin<T0>, arg1: u64, arg2: u128, arg3: &mut PoolManagerReserveInformation, arg4: &mut 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::Custodian, arg5: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg6: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::oracle::OracleConfig, arg7: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::PoolManagerConfig, arg8: &0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::access_control::AccessConfig, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) {
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::access_control::assert_not_paused(arg8);
        let v0 = 0x2::tx_context::sender(arg10);
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::access_control::assert_liquidator(v0, arg8);
        assert_real_usdt<T0>(arg7);
        assert!(arg1 < 0x2::table_vec::length<LiquidateInformation>(&arg3.liquidate_information), 5);
        let v1 = 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::oracle::get_price(0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::collateral_name(arg7), arg5, arg6, arg9);
        let v2 = 0x2::table_vec::borrow_mut<LiquidateInformation>(&mut arg3.liquidate_information, arg1);
        let v3 = v2.user;
        assert!(v2.active, 6);
        assert!(v0 == v2.liquidator, 11);
        assert!(arg2 >= v1 * (10000 - 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::buffer(v3, arg4)) / 10000, 7);
        assert!(arg2 <= v1 * (10000 + 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::buffer(v3, arg4)) / 10000, 7);
        let v4 = v2.liquidate_debt * 0x1::u128::pow(10, v2.collateral_price_decimal + 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::collateral_decimal(arg7)) / arg2 * 0x1::u128::pow(10, 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::usdt_decimal(arg7));
        let v5 = v4;
        let v6 = v2.liquidate_debt;
        let v7 = 0;
        let v8 = 0;
        let v9 = 0;
        let v10 = v2.liquidation_bonus_rate;
        if (v4 > v2.liquidate_collateral) {
            let v11 = v2.liquidate_collateral;
            v5 = v11;
            let v12 = v11 * arg2 * 0x1::u128::pow(10, 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::usdt_decimal(arg7)) / 0x1::u128::pow(10, v2.collateral_price_decimal + 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::pool_manager_config::collateral_decimal(arg7));
            v6 = v12;
            v7 = v2.liquidate_debt - v12;
        } else if (v2.liquidate_collateral > v4 * (10000 + v10) / 10000) {
            v9 = v2.liquidate_collateral - v4 * (10000 + v10) / 10000;
            v8 = v4 * v10 / 10000;
        } else {
            v8 = v2.liquidate_collateral - v4;
        };
        let v13 = if (v2.liquidate_interest < v6) {
            v2.liquidate_interest
        } else {
            v6
        };
        v2.active = false;
        v2.collateral_owed = v5;
        arg3.total_liquidation_bonus = arg3.total_liquidation_bonus + v8;
        arg3.total_interest_collected = arg3.total_interest_collected + v13;
        arg3.total_bad_debt = arg3.total_bad_debt + v7;
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::update_user_collateral(v3, 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::get_user_collateral(v3, arg4) + v9, arg4);
        arg3.total_collateral = arg3.total_collateral + v9;
        assert!(0x2::coin::value<T0>(&arg0) == 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::math_utils::safe_cast(v6), 3);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(arg0, 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::access_control::get_treasury(arg8));
        if (v7 > 0) {
            let v14 = BadDebt{
                user       : v3,
                target_uid : arg1,
                amount     : v7,
            };
            0x2::event::emit<BadDebt>(v14);
        };
        let v15 = UpdateLiquidateResult{
            target_uid                  : arg1,
            user                        : v3,
            liquidator                  : v0,
            liquidate_price             : arg2,
            actual_liquidate_collateral : v5,
            bonus                       : v8,
            interest                    : v13,
            payment                     : v6,
            compensation                : v9,
        };
        0x2::event::emit<UpdateLiquidateResult>(v15);
    }

    fun update_state(arg0: address, arg1: &mut PoolManagerReserveInformation, arg2: &mut 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::Custodian, arg3: &0x2::clock::Clock) {
        let v0 = 0x2::table_vec::length<InterestUpdateInformation>(&arg1.interest_update_information);
        let v1 = 0;
        let v2 = 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::get_user_reserve_timestamp(arg0, arg2);
        let v3 = v0;
        while (v3 > 0) {
            if (v2 >= 0x2::table_vec::borrow<InterestUpdateInformation>(&arg1.interest_update_information, v3 - 1).timestamp) {
                v1 = v3 - 1;
                break
            };
            v3 = v3 - 1;
        };
        let v4 = 0;
        let v5 = 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::get_user_debt(arg0, arg2);
        v3 = v1;
        while (v3 < v0) {
            let v6 = if (v3 + 1 == v0) {
                0x2::clock::timestamp_ms(arg3) / 1000
            } else {
                0x2::table_vec::borrow<InterestUpdateInformation>(&arg1.interest_update_information, v3 + 1).timestamp
            };
            let v7 = calculate_accumulated_debt(v5, 0x2::table_vec::borrow<InterestUpdateInformation>(&arg1.interest_update_information, v3).base_interest_update, 0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::premium_interest_rate(arg0, arg2), v2, v6);
            v4 = v4 + v7;
            v5 = v5 + v7;
            v3 = v3 + 1;
        };
        0xdbb231a638f0cee0073e7b30f271d42ffd00ecf27906a781b6b583a66982f6e8::custodian_wrapper::update_user_reserve(arg0, v4, v5, arg2, arg3);
        arg1.total_debt = arg1.total_debt + v4;
        arg1.protocol_profit_accumulate = arg1.protocol_profit_accumulate + v4;
    }

    // decompiled from Move bytecode v7
}

