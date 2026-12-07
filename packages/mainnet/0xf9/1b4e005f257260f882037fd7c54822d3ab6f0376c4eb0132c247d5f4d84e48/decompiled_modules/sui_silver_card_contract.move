module 0xf91b4e005f257260f882037fd7c54822d3ab6f0376c4eb0132c247d5f4d84e48::sui_silver_card_contract {
    struct CardConfigs has key {
        id: 0x2::object::UID,
        version: u64,
        owner: 0x2::object::ID,
        pending_owner: 0x1::option::Option<address>,
        admin: 0x2::object::ID,
        paused: bool,
        native_fee: u64,
        non_native_fee: u64,
        usdc_address: address,
        revenue_vault: address,
        card_vault: address,
        revenue_fee: u64,
        min_card_amount: u64,
        max_card_amount: u64,
        daily_card_buy_limit: u64,
    }

    struct PurchaseRecord has key {
        id: 0x2::object::UID,
        timestamp_in_record: u64,
        total_card_bought_per_day: u64,
    }

    struct FeeTier has drop, store {
        minAmount: u64,
        maxAmount: u64,
        fee: u64,
    }

    struct FeeTierList has store, key {
        id: 0x2::object::UID,
        version: u64,
        tiers: vector<FeeTier>,
    }

    struct SwapFee has drop, store {
        token_type: 0x1::ascii::String,
        fee: u64,
    }

    struct SwapFeeList has store, key {
        id: 0x2::object::UID,
        version: u64,
        swap_fees: vector<SwapFee>,
    }

    struct OwnerCap has key {
        id: 0x2::object::UID,
    }

    struct AdminCap has key {
        id: 0x2::object::UID,
    }

    struct Date has copy, drop, store {
        year: u64,
        month: u8,
        day: u8,
    }

    struct CardPurchased has copy, drop {
        from: address,
        amount: u64,
        src_token_type: 0x1::ascii::String,
        user_email: 0x1::ascii::String,
    }

    struct CurrentDate has copy, drop {
        date: Date,
    }

    struct OwnershipProposed has copy, drop {
        owner_cap: 0x2::object::ID,
        proposed_owner: address,
    }

    struct OwnershipProposalCancelled has copy, drop {
        owner_cap: 0x2::object::ID,
        proposed_owner: address,
    }

    struct OwnershipTransferred has copy, drop {
        old_owner_cap: 0x2::object::ID,
        new_owner_cap: 0x2::object::ID,
        new_owner: address,
    }

    struct AdminRotated has copy, drop {
        old_admin_cap: 0x2::object::ID,
        new_admin_cap: 0x2::object::ID,
        new_admin: address,
    }

    struct PauseStateChanged has copy, drop {
        paused: bool,
    }

    struct RevenueVaultUpdated has copy, drop {
        old_vault: address,
        new_vault: address,
    }

    struct CardVaultUpdated has copy, drop {
        old_vault: address,
        new_vault: address,
    }

    struct UsdcAddressUpdated has copy, drop {
        old_address: address,
        new_address: address,
    }

    struct ConfigUpdated has copy, drop {
        name: 0x1::ascii::String,
        old_value: u64,
        new_value: u64,
    }

    struct FeeTierChanged has copy, drop {
        min_amount: u64,
        max_amount: u64,
        fee: u64,
        removed: bool,
    }

    struct SwapFeeChanged has copy, drop {
        token_type: 0x1::ascii::String,
        fee: u64,
        removed: bool,
    }

    public fun accept_ownership(arg0: &mut CardConfigs, arg1: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.version == 1, 3);
        assert!(0x1::option::is_some<address>(&arg0.pending_owner), 13);
        let v0 = 0x1::option::extract<address>(&mut arg0.pending_owner);
        assert!(v0 == 0x2::tx_context::sender(arg1), 14);
        let v1 = OwnerCap{id: 0x2::object::new(arg1)};
        arg0.owner = 0x2::object::id<OwnerCap>(&v1);
        let v2 = OwnershipTransferred{
            old_owner_cap : arg0.owner,
            new_owner_cap : 0x2::object::id<OwnerCap>(&v1),
            new_owner     : v0,
        };
        0x2::event::emit<OwnershipTransferred>(v2);
        0x2::transfer::transfer<OwnerCap>(v1, v0);
    }

    public fun add_fee_tier(arg0: &AdminCap, arg1: &CardConfigs, arg2: &mut FeeTierList, arg3: u64, arg4: u64, arg5: u64) {
        assert_admin(arg1, arg0);
        assert!(arg2.version == 1, 3);
        assert!(arg3 <= arg4, 12);
        assert!(arg5 <= 1000, 10);
        let v0 = &arg2.tiers;
        let v1 = 0;
        let v2;
        while (v1 < 0x1::vector::length<FeeTier>(v0)) {
            let v3 = 0x1::vector::borrow<FeeTier>(v0, v1);
            if (v3.minAmount == arg3 && v3.maxAmount == arg4) {
                v2 = 0x1::option::some<u64>(v1);
                /* label 16 */
                assert!(0x1::option::is_none<u64>(&v2), 16);
                let v4 = FeeTier{
                    minAmount : arg3,
                    maxAmount : arg4,
                    fee       : arg5,
                };
                0x1::vector::push_back<FeeTier>(&mut arg2.tiers, v4);
                let v5 = FeeTierChanged{
                    min_amount : arg3,
                    max_amount : arg4,
                    fee        : arg5,
                    removed    : false,
                };
                0x2::event::emit<FeeTierChanged>(v5);
                return
            };
            v1 = v1 + 1;
        };
        v2 = 0x1::option::none<u64>();
        /* goto 16 */
    }

    public fun add_swap_fee(arg0: &AdminCap, arg1: &CardConfigs, arg2: &mut SwapFeeList, arg3: 0x1::ascii::String, arg4: u64) {
        assert_admin(arg1, arg0);
        assert!(arg2.version == 1, 3);
        assert!(arg4 <= 1000, 10);
        let v0 = &arg2.swap_fees;
        let v1 = 0;
        let v2;
        while (v1 < 0x1::vector::length<SwapFee>(v0)) {
            if (0x1::vector::borrow<SwapFee>(v0, v1).token_type == arg3) {
                v2 = 0x1::option::some<u64>(v1);
                /* label 11 */
                assert!(0x1::option::is_none<u64>(&v2), 16);
                let v3 = SwapFee{
                    token_type : arg3,
                    fee        : arg4,
                };
                0x1::vector::push_back<SwapFee>(&mut arg2.swap_fees, v3);
                let v4 = SwapFeeChanged{
                    token_type : arg3,
                    fee        : arg4,
                    removed    : false,
                };
                0x2::event::emit<SwapFeeChanged>(v4);
                return
            };
            v1 = v1 + 1;
        };
        v2 = 0x1::option::none<u64>();
        /* goto 11 */
    }

    public fun admin_cap_id(arg0: &CardConfigs) : 0x2::object::ID {
        arg0.admin
    }

    fun assert_admin(arg0: &CardConfigs, arg1: &AdminCap) {
        assert!(arg0.version == 1, 3);
        assert!(arg0.admin == 0x2::object::id<AdminCap>(arg1), 2);
    }

    fun assert_owner(arg0: &CardConfigs, arg1: &OwnerCap) {
        assert!(arg0.version == 1, 3);
        assert!(arg0.owner == 0x2::object::id<OwnerCap>(arg1), 8);
    }

    public fun buy_card_direct<T0>(arg0: &mut 0x2::coin::Coin<T0>, arg1: 0x1::ascii::String, arg2: u64, arg3: 0x1::ascii::String, arg4: &CardConfigs, arg5: &mut PurchaseRecord, arg6: &FeeTierList, arg7: &SwapFeeList, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) {
        assert!(arg4.version == 1, 3);
        assert!(!arg4.paused, 9);
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        assert!(0x2::address::to_ascii_string(arg4.usdc_address) == 0x1::type_name::address_string(&v0), 6);
        assert!(0x2::coin::value<T0>(arg0) >= arg2, 0);
        let v1 = arg2 * get_swap_fee_from_list(arg7, arg1) / 10000;
        if (v1 != 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::split<T0>(arg0, v1, arg9), arg4.revenue_vault);
        };
        let v2 = arg2 - v1;
        assert!(v2 >= arg4.min_card_amount && v2 <= arg4.max_card_amount, 1);
        let v3 = v2 * get_fee_from_tiers(arg6, v2) / 10000;
        let v4 = 0x2::clock::timestamp_ms(arg8);
        if (calculate_date(v4 / 1000) == calculate_date(arg5.timestamp_in_record / 1000)) {
            arg5.total_card_bought_per_day = arg5.total_card_bought_per_day + v2;
        } else {
            arg5.timestamp_in_record = v4;
            arg5.total_card_bought_per_day = v2;
        };
        assert!(arg5.total_card_bought_per_day <= arg4.daily_card_buy_limit, 5);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::split<T0>(arg0, v3, arg9), arg4.revenue_vault);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::split<T0>(arg0, v2 - v3, arg9), arg4.card_vault);
        let v5 = CardPurchased{
            from           : 0x2::tx_context::sender(arg9),
            amount         : v2,
            src_token_type : arg1,
            user_email     : arg3,
        };
        0x2::event::emit<CardPurchased>(v5);
    }

    fun calculate_date(arg0: u64) : Date {
        let v0 = arg0;
        let v1 = 1970;
        loop {
            let v2 = if (is_leap_year(v1)) {
                366 * 86400
            } else {
                365 * 86400
            };
            if (v0 >= v2) {
                let v3 = if (is_leap_year(v1)) {
                    366 * 86400
                } else {
                    365 * 86400
                };
                v0 = v0 - v3;
                v1 = v1 + 1;
            } else {
                break
            };
        };
        let v4 = x"1f1c1f1e1f1e1f1f1e1f1e1f";
        if (is_leap_year(v1)) {
            *0x1::vector::borrow_mut<u8>(&mut v4, 1) = 29;
        };
        let v5 = 0;
        while (v0 >= (*0x1::vector::borrow<u8>(&v4, v5) as u64) * 86400) {
            v0 = v0 - (*0x1::vector::borrow<u8>(&v4, v5) as u64) * 86400;
            v5 = v5 + 1;
        };
        Date{
            year  : v1,
            month : ((v5 + 1) as u8),
            day   : ((v0 / 86400) as u8) + 1,
        }
    }

    public fun cancel_owner_proposal(arg0: &OwnerCap, arg1: &mut CardConfigs) {
        assert_owner(arg1, arg0);
        assert!(0x1::option::is_some<address>(&arg1.pending_owner), 13);
        let v0 = OwnershipProposalCancelled{
            owner_cap      : 0x2::object::id<OwnerCap>(arg0),
            proposed_owner : 0x1::option::extract<address>(&mut arg1.pending_owner),
        };
        0x2::event::emit<OwnershipProposalCancelled>(v0);
    }

    public fun card_vault(arg0: &CardConfigs) : address {
        arg0.card_vault
    }

    public fun create_purchase_profile(arg0: address, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = PurchaseRecord{
            id                        : 0x2::object::new(arg1),
            timestamp_in_record       : 0,
            total_card_bought_per_day : 0,
        };
        0x2::transfer::transfer<PurchaseRecord>(v0, arg0);
    }

    fun emit_config_updated(arg0: vector<u8>, arg1: u64, arg2: u64) {
        let v0 = ConfigUpdated{
            name      : 0x1::ascii::string(arg0),
            old_value : arg1,
            new_value : arg2,
        };
        0x2::event::emit<ConfigUpdated>(v0);
    }

    public fun get_current_date(arg0: &0x2::clock::Clock) : Date {
        let v0 = calculate_date(0x2::clock::timestamp_ms(arg0) / 1000);
        let v1 = CurrentDate{date: v0};
        0x2::event::emit<CurrentDate>(v1);
        v0
    }

    public fun get_fee_from_tiers(arg0: &FeeTierList, arg1: u64) : u64 {
        let v0 = &arg0.tiers;
        let v1 = 0;
        let v2;
        while (v1 < 0x1::vector::length<FeeTier>(v0)) {
            let v3 = 0x1::vector::borrow<FeeTier>(v0, v1);
            if (arg1 >= v3.minAmount && arg1 <= v3.maxAmount) {
                v2 = 0x1::option::some<u64>(v1);
                /* label 10 */
                return if (0x1::option::is_some<u64>(&v2)) {
                    0x1::vector::borrow<FeeTier>(&arg0.tiers, 0x1::option::destroy_some<u64>(v2)).fee
                } else {
                    0
                }
            };
            v1 = v1 + 1;
        };
        v2 = 0x1::option::none<u64>();
        /* goto 10 */
    }

    public fun get_swap_fee_from_list(arg0: &SwapFeeList, arg1: 0x1::ascii::String) : u64 {
        let v0 = &arg0.swap_fees;
        let v1 = 0;
        let v2;
        while (v1 < 0x1::vector::length<SwapFee>(v0)) {
            if (0x1::vector::borrow<SwapFee>(v0, v1).token_type == arg1) {
                v2 = 0x1::option::some<u64>(v1);
                /* label 6 */
                return if (0x1::option::is_some<u64>(&v2)) {
                    0x1::vector::borrow<SwapFee>(&arg0.swap_fees, 0x1::option::destroy_some<u64>(v2)).fee
                } else {
                    500
                }
            };
            v1 = v1 + 1;
        };
        v2 = 0x1::option::none<u64>();
        /* goto 6 */
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = OwnerCap{id: 0x2::object::new(arg0)};
        let v1 = AdminCap{id: 0x2::object::new(arg0)};
        let v2 = FeeTierList{
            id      : 0x2::object::new(arg0),
            version : 1,
            tiers   : 0x1::vector::empty<FeeTier>(),
        };
        0x2::transfer::share_object<FeeTierList>(v2);
        let v3 = SwapFeeList{
            id        : 0x2::object::new(arg0),
            version   : 1,
            swap_fees : 0x1::vector::empty<SwapFee>(),
        };
        0x2::transfer::share_object<SwapFeeList>(v3);
        let v4 = CardConfigs{
            id                   : 0x2::object::new(arg0),
            version              : 1,
            owner                : 0x2::object::id<OwnerCap>(&v0),
            pending_owner        : 0x1::option::none<address>(),
            admin                : 0x2::object::id<AdminCap>(&v1),
            paused               : true,
            native_fee           : 150,
            non_native_fee       : 500,
            usdc_address         : @0xdba34672e30cb065b1f93e3ab55318768fd6fef66c15942c9f7cb846e2f900e7,
            revenue_vault        : @0x0,
            card_vault           : @0x0,
            revenue_fee          : 200,
            min_card_amount      : 5000000,
            max_card_amount      : 1500000000,
            daily_card_buy_limit : 1500000000,
        };
        0x2::transfer::share_object<CardConfigs>(v4);
        0x2::transfer::transfer<OwnerCap>(v0, 0x2::tx_context::sender(arg0));
        0x2::transfer::transfer<AdminCap>(v1, 0x2::tx_context::sender(arg0));
    }

    fun is_leap_year(arg0: u64) : bool {
        arg0 % 4 == 0 && arg0 % 100 != 0 || arg0 % 400 == 0
    }

    public fun is_paused(arg0: &CardConfigs) : bool {
        arg0.paused
    }

    entry fun migrate(arg0: &mut CardConfigs, arg1: &mut FeeTierList, arg2: &mut SwapFeeList, arg3: &OwnerCap) {
        assert!(arg0.owner == 0x2::object::id<OwnerCap>(arg3), 8);
        assert!(arg0.version < 1, 4);
        arg0.version = 1;
        arg1.version = 1;
        arg2.version = 1;
    }

    public fun owner_cap_id(arg0: &CardConfigs) : 0x2::object::ID {
        arg0.owner
    }

    public fun pause(arg0: &AdminCap, arg1: &mut CardConfigs) {
        assert_admin(arg1, arg0);
        arg1.paused = true;
        let v0 = PauseStateChanged{paused: true};
        0x2::event::emit<PauseStateChanged>(v0);
    }

    public fun pause_by_owner(arg0: &OwnerCap, arg1: &mut CardConfigs) {
        assert_owner(arg1, arg0);
        arg1.paused = true;
        let v0 = PauseStateChanged{paused: true};
        0x2::event::emit<PauseStateChanged>(v0);
    }

    public fun pending_owner(arg0: &CardConfigs) : 0x1::option::Option<address> {
        arg0.pending_owner
    }

    public fun propose_owner(arg0: &OwnerCap, arg1: &mut CardConfigs, arg2: address) {
        assert_owner(arg1, arg0);
        assert!(arg2 != @0x0, 11);
        arg1.pending_owner = 0x1::option::some<address>(arg2);
        let v0 = OwnershipProposed{
            owner_cap      : 0x2::object::id<OwnerCap>(arg0),
            proposed_owner : arg2,
        };
        0x2::event::emit<OwnershipProposed>(v0);
    }

    public fun remove_fee_tier(arg0: &AdminCap, arg1: &CardConfigs, arg2: &mut FeeTierList, arg3: u64, arg4: u64) {
        assert_admin(arg1, arg0);
        assert!(arg2.version == 1, 3);
        let v0 = &arg2.tiers;
        let v1 = 0;
        let v2;
        while (v1 < 0x1::vector::length<FeeTier>(v0)) {
            let v3 = 0x1::vector::borrow<FeeTier>(v0, v1);
            if (v3.minAmount == arg3 && v3.maxAmount == arg4) {
                v2 = 0x1::option::some<u64>(v1);
                /* label 12 */
                assert!(0x1::option::is_some<u64>(&v2), 7);
                let FeeTier {
                    minAmount : _,
                    maxAmount : _,
                    fee       : v6,
                } = 0x1::vector::remove<FeeTier>(&mut arg2.tiers, 0x1::option::destroy_some<u64>(v2));
                let v7 = FeeTierChanged{
                    min_amount : arg3,
                    max_amount : arg4,
                    fee        : v6,
                    removed    : true,
                };
                0x2::event::emit<FeeTierChanged>(v7);
                return
            };
            v1 = v1 + 1;
        };
        v2 = 0x1::option::none<u64>();
        /* goto 12 */
    }

    public fun remove_swap_fee(arg0: &AdminCap, arg1: &CardConfigs, arg2: &mut SwapFeeList, arg3: 0x1::ascii::String) {
        assert_admin(arg1, arg0);
        assert!(arg2.version == 1, 3);
        let v0 = &arg2.swap_fees;
        let v1 = 0;
        let v2;
        while (v1 < 0x1::vector::length<SwapFee>(v0)) {
            if (0x1::vector::borrow<SwapFee>(v0, v1).token_type == arg3) {
                v2 = 0x1::option::some<u64>(v1);
                /* label 9 */
                assert!(0x1::option::is_some<u64>(&v2), 7);
                let SwapFee {
                    token_type : _,
                    fee        : v4,
                } = 0x1::vector::remove<SwapFee>(&mut arg2.swap_fees, 0x1::option::destroy_some<u64>(v2));
                let v5 = SwapFeeChanged{
                    token_type : arg3,
                    fee        : v4,
                    removed    : true,
                };
                0x2::event::emit<SwapFeeChanged>(v5);
                return
            };
            v1 = v1 + 1;
        };
        v2 = 0x1::option::none<u64>();
        /* goto 9 */
    }

    public fun revenue_vault(arg0: &CardConfigs) : address {
        arg0.revenue_vault
    }

    public fun rotate_admin(arg0: &OwnerCap, arg1: &mut CardConfigs, arg2: address, arg3: &mut 0x2::tx_context::TxContext) {
        assert_owner(arg1, arg0);
        assert!(arg2 != @0x0, 11);
        let v0 = AdminCap{id: 0x2::object::new(arg3)};
        arg1.admin = 0x2::object::id<AdminCap>(&v0);
        let v1 = AdminRotated{
            old_admin_cap : arg1.admin,
            new_admin_cap : 0x2::object::id<AdminCap>(&v0),
            new_admin     : arg2,
        };
        0x2::event::emit<AdminRotated>(v1);
        0x2::transfer::transfer<AdminCap>(v0, arg2);
    }

    public fun set_card_vault(arg0: &OwnerCap, arg1: &mut CardConfigs, arg2: address) {
        assert_owner(arg1, arg0);
        assert!(arg2 != @0x0, 11);
        let v0 = CardVaultUpdated{
            old_vault : arg1.card_vault,
            new_vault : arg2,
        };
        0x2::event::emit<CardVaultUpdated>(v0);
        arg1.card_vault = arg2;
    }

    public fun set_daily_limit(arg0: &AdminCap, arg1: &mut CardConfigs, arg2: u64) {
        assert_admin(arg1, arg0);
        emit_config_updated(b"daily_card_buy_limit", arg1.daily_card_buy_limit, arg2);
        arg1.daily_card_buy_limit = arg2;
    }

    public fun set_max_card_amount(arg0: &AdminCap, arg1: &mut CardConfigs, arg2: u64) {
        assert_admin(arg1, arg0);
        assert!(arg2 >= arg1.min_card_amount, 12);
        emit_config_updated(b"max_card_amount", arg1.max_card_amount, arg2);
        arg1.max_card_amount = arg2;
    }

    public fun set_min_card_amount(arg0: &AdminCap, arg1: &mut CardConfigs, arg2: u64) {
        assert_admin(arg1, arg0);
        assert!(arg2 <= arg1.max_card_amount, 12);
        emit_config_updated(b"min_card_amount", arg1.min_card_amount, arg2);
        arg1.min_card_amount = arg2;
    }

    public fun set_native_fee(arg0: &AdminCap, arg1: &mut CardConfigs, arg2: u64) {
        assert_admin(arg1, arg0);
        assert!(arg2 <= 1000, 10);
        emit_config_updated(b"native_fee", arg1.native_fee, arg2);
        arg1.native_fee = arg2;
    }

    public fun set_non_native_fee(arg0: &AdminCap, arg1: &mut CardConfigs, arg2: u64) {
        assert_admin(arg1, arg0);
        assert!(arg2 <= 1000, 10);
        emit_config_updated(b"non_native_fee", arg1.non_native_fee, arg2);
        arg1.non_native_fee = arg2;
    }

    public fun set_revenue_fee(arg0: &AdminCap, arg1: &mut CardConfigs, arg2: u64) {
        assert_admin(arg1, arg0);
        assert!(arg2 <= 1000, 10);
        emit_config_updated(b"revenue_fee", arg1.revenue_fee, arg2);
        arg1.revenue_fee = arg2;
    }

    public fun set_revenue_vault(arg0: &OwnerCap, arg1: &mut CardConfigs, arg2: address) {
        assert_owner(arg1, arg0);
        assert!(arg2 != @0x0, 11);
        let v0 = RevenueVaultUpdated{
            old_vault : arg1.revenue_vault,
            new_vault : arg2,
        };
        0x2::event::emit<RevenueVaultUpdated>(v0);
        arg1.revenue_vault = arg2;
    }

    public fun set_usdc_address(arg0: &OwnerCap, arg1: &mut CardConfigs, arg2: address) {
        assert_owner(arg1, arg0);
        assert!(arg2 != @0x0, 11);
        let v0 = UsdcAddressUpdated{
            old_address : arg1.usdc_address,
            new_address : arg2,
        };
        0x2::event::emit<UsdcAddressUpdated>(v0);
        arg1.usdc_address = arg2;
    }

    public fun unpause(arg0: &OwnerCap, arg1: &mut CardConfigs) {
        assert_owner(arg1, arg0);
        assert!(arg1.revenue_vault != @0x0 && arg1.card_vault != @0x0, 15);
        arg1.paused = false;
        let v0 = PauseStateChanged{paused: false};
        0x2::event::emit<PauseStateChanged>(v0);
    }

    public fun update_fee_tier(arg0: &AdminCap, arg1: &CardConfigs, arg2: &mut FeeTierList, arg3: u64, arg4: u64, arg5: u64) {
        assert_admin(arg1, arg0);
        assert!(arg2.version == 1, 3);
        assert!(arg5 <= 1000, 10);
        let v0 = &arg2.tiers;
        let v1 = 0;
        let v2;
        while (v1 < 0x1::vector::length<FeeTier>(v0)) {
            let v3 = 0x1::vector::borrow<FeeTier>(v0, v1);
            if (v3.minAmount == arg3 && v3.maxAmount == arg4) {
                v2 = 0x1::option::some<u64>(v1);
                /* label 15 */
                assert!(0x1::option::is_some<u64>(&v2), 7);
                0x1::vector::borrow_mut<FeeTier>(&mut arg2.tiers, 0x1::option::destroy_some<u64>(v2)).fee = arg5;
                let v4 = FeeTierChanged{
                    min_amount : arg3,
                    max_amount : arg4,
                    fee        : arg5,
                    removed    : false,
                };
                0x2::event::emit<FeeTierChanged>(v4);
                return
            };
            v1 = v1 + 1;
        };
        v2 = 0x1::option::none<u64>();
        /* goto 15 */
    }

    public fun update_swap_fee(arg0: &AdminCap, arg1: &CardConfigs, arg2: &mut SwapFeeList, arg3: 0x1::ascii::String, arg4: u64) {
        assert_admin(arg1, arg0);
        assert!(arg2.version == 1, 3);
        assert!(arg4 <= 1000, 10);
        let v0 = &arg2.swap_fees;
        let v1 = 0;
        let v2;
        while (v1 < 0x1::vector::length<SwapFee>(v0)) {
            if (0x1::vector::borrow<SwapFee>(v0, v1).token_type == arg3) {
                v2 = 0x1::option::some<u64>(v1);
                /* label 11 */
                assert!(0x1::option::is_some<u64>(&v2), 7);
                0x1::vector::borrow_mut<SwapFee>(&mut arg2.swap_fees, 0x1::option::destroy_some<u64>(v2)).fee = arg4;
                let v3 = SwapFeeChanged{
                    token_type : arg3,
                    fee        : arg4,
                    removed    : false,
                };
                0x2::event::emit<SwapFeeChanged>(v3);
                return
            };
            v1 = v1 + 1;
        };
        v2 = 0x1::option::none<u64>();
        /* goto 11 */
    }

    // decompiled from Move bytecode v7
}

