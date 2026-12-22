module 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::router {
    struct DebugCaptureCap has key {
        id: 0x2::object::UID,
        vault_id: address,
        operator: address,
    }

    struct SwapPlanV1 has drop {
        vault_id: address,
        signer_version: u64,
        policy_version: u64,
        sender: address,
        from: vector<u8>,
        target: vector<u8>,
        quote_amount_in: u64,
        quote_amount_out: u64,
        quote_id: vector<u8>,
        expiry_ms: u64,
    }

    struct SwapContext {
        quote_id: 0x1::string::String,
        from: 0x1::type_name::TypeName,
        target: 0x1::type_name::TypeName,
        amount_in: u64,
        quote_amount_in: u64,
        quote_amount_out: u64,
        min_amount_out: u64,
        vault_id: address,
        plan_policy_version: u64,
        signer_version: u64,
        balances: 0x2::bag::Bag,
    }

    struct ConfirmSwapEvent has copy, drop {
        quote_id: 0x1::string::String,
        from: 0x1::type_name::TypeName,
        target: 0x1::type_name::TypeName,
        sender: address,
        vault_id: 0x2::object::ID,
        quote_amount_in: u64,
        quote_amount_out: u64,
        amount_in: u64,
        gross_amount_out: u64,
        amount_out: u64,
        expect_amount_out: u64,
        amount_out_limit: u64,
        protocol_fee_amount: u64,
        integrator_fee_amount: u64,
        surplus_amount: u64,
        captured_amount: u64,
        fee_rate: u32,
        fee_recipient: address,
        capture_rate: u64,
        volume_cap_rate: u64,
        vault_policy_version: u64,
        plan_policy_version: u64,
        signer_version: u64,
        capture_armed: bool,
        capture_paused: bool,
    }

    struct CapturePreviewTier has copy, drop, store {
        capture_rate_bps: u64,
        captured_amount: u64,
        net_amount_out: u64,
    }

    struct CapturePreviewEvent has copy, drop {
        quote_id: 0x1::string::String,
        vault_id: 0x2::object::ID,
        quote_amount_out: u64,
        gross_amount_out: u64,
        surplus_amount: u64,
        volume_cap_rate: u64,
        tiers: vector<CapturePreviewTier>,
    }

    struct MergeSwapInput has drop {
        coin_type: vector<u8>,
        amount: u64,
    }

    struct MergeSwapPlanV1 has drop {
        vault_id: address,
        signer_version: u64,
        policy_version: u64,
        sender: address,
        inputs: vector<MergeSwapInput>,
        target: vector<u8>,
        quote_amount_out: u64,
        quote_id: vector<u8>,
        expiry_ms: u64,
    }

    struct MergeSwapContext<phantom T0> {
        id: address,
        plan: MergeSwapPlanV1,
        next_input: u64,
        leg_open: bool,
        min_amount_out: u64,
        output: 0x2::balance::Balance<T0>,
    }

    struct ConfirmMergeSwapEvent has copy, drop {
        quote_id: 0x1::string::String,
        target: 0x1::type_name::TypeName,
        sender: address,
        vault_id: 0x2::object::ID,
        input_count: u64,
        quote_amount_out: u64,
        gross_amount_out: u64,
        amount_out: u64,
        amount_out_limit: u64,
        surplus_amount: u64,
        captured_amount: u64,
        signer_version: u64,
        plan_policy_version: u64,
        vault_policy_version: u64,
        capture_armed: bool,
    }

    struct OverlayFeeKey has copy, drop, store {
        dummy_field: bool,
    }

    struct OverlayFee has copy, drop, store {
        rate: u32,
        recipient: address,
    }

    struct MergeOverlayFeeEvent has copy, drop {
        quote_id: 0x1::string::String,
        target: 0x1::type_name::TypeName,
        sender: address,
        vault_id: 0x2::object::ID,
        fee_rate: u32,
        fee_recipient: address,
        protocol_fee_amount: u64,
        integrator_fee_amount: u64,
    }

    struct MergeLegKey has copy, drop, store {
        dummy_field: bool,
    }

    struct SwapEvent has copy, drop {
        quote_id: 0x1::string::String,
        pool_id: 0x2::object::ID,
        dex: 0x1::string::String,
        from: 0x1::type_name::TypeName,
        target: 0x1::type_name::TypeName,
        amount_in: u64,
        amount_out: u64,
        amount_in_remaining: u64,
    }

    fun build_swap_context<T0>(arg0: 0x1::string::String, arg1: 0x1::type_name::TypeName, arg2: address, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: 0x2::coin::Coin<T0>, arg9: u32, arg10: address, arg11: &mut 0x2::tx_context::TxContext) : SwapContext {
        assert!(arg5 > 0, 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::errors::err_amount_in_is_zero());
        assert!(0x2::coin::value<T0>(&arg8) == arg5, 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::errors::err_plan_amount_in_mismatch());
        assert!(arg6 > 0, 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::errors::err_amount_out_is_zero());
        assert!(arg7 > 0, 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::errors::err_amount_out_limit_is_zero());
        let v0 = 0x2::bag::new(arg11);
        if (arg9 > 0) {
            let v1 = OverlayFeeKey{dummy_field: false};
            0x2::bag::add<OverlayFeeKey, OverlayFee>(&mut v0, v1, overlay_fee(arg9, arg10));
        };
        let v2 = 0x1::type_name::with_defining_ids<T0>();
        0x2::bag::add<0x1::type_name::TypeName, 0x2::balance::Balance<T0>>(&mut v0, v2, 0x2::coin::into_balance<T0>(arg8));
        SwapContext{
            quote_id            : arg0,
            from                : v2,
            target              : arg1,
            amount_in           : 0x2::coin::value<T0>(&arg8),
            quote_amount_in     : arg5,
            quote_amount_out    : arg6,
            min_amount_out      : arg7,
            vault_id            : arg2,
            plan_policy_version : arg3,
            signer_version      : arg4,
            balances            : v0,
        }
    }

    fun capture_amount(arg0: u64, arg1: u64, arg2: u64, arg3: u64) : u64 {
        let v0 = 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::rate_denominator();
        let v1 = mul_div(arg0, arg2, v0);
        let v2 = mul_div(arg1, arg3, v0);
        if (v1 < v2) {
            v1
        } else {
            v2
        }
    }

    fun capture_output<T0>(arg0: &mut 0x2::balance::Balance<T0>, arg1: &0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::ProtocolFeeVault, arg2: u64, arg3: u64) : (u64, u64, bool) {
        let v0 = 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::capture_rate(arg1);
        let v1 = 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::volume_cap_rate(arg1);
        let v2 = if (!0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::capture_paused(arg1)) {
            if (arg3 == 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::policy_version(arg1)) {
                if (v0 > 0) {
                    v1 > 0
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        let v3 = 0x2::balance::value<T0>(arg0);
        let v4 = positive_surplus(v3, arg2);
        let v5 = if (v2 && v4 > 0) {
            let v6 = capture_amount(v4, v3, v0, v1);
            0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::deposit<T0>(arg1, 0x2::balance::split<T0>(arg0, v6));
            v6
        } else {
            0
        };
        (v4, v5, v2)
    }

    fun check_signer(arg0: &0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::ProtocolFeeVault, arg1: u64, arg2: vector<u8>) {
        let v0 = 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::signer_pubkey(arg0, arg1);
        assert!(0x1::option::is_some<vector<u8>>(&v0) && *0x1::option::borrow<vector<u8>>(&v0) == arg2, 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::errors::err_unknown_plan_signer());
    }

    public fun confirm_merge_swap<T0>(arg0: MergeSwapContext<T0>, arg1: &0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::versioned::Versioned, arg2: &0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::ProtocolFeeVault, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        confirm_merge_swap_with_fee<T0>(arg0, arg1, arg2, 0, @0x0, arg3)
    }

    public fun confirm_merge_swap_with_fee<T0>(arg0: MergeSwapContext<T0>, arg1: &0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::versioned::Versioned, arg2: &0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::ProtocolFeeVault, arg3: u32, arg4: address, arg5: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::versioned::check_version(arg1);
        let MergeSwapContext {
            id             : _,
            plan           : v1,
            next_input     : v2,
            leg_open       : v3,
            min_amount_out : v4,
            output         : v5,
        } = arg0;
        let v6 = v5;
        let v7 = v1;
        assert!(!v3 && v2 == 0x1::vector::length<MergeSwapInput>(&v7.inputs), 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::errors::err_invalid_plan());
        assert!(v7.vault_id == 0x2::object::id_address<0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::ProtocolFeeVault>(arg2), 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::errors::err_plan_vault_mismatch());
        let v8 = &mut v6;
        let (v9, v10, v11) = capture_output<T0>(v8, arg2, v7.quote_amount_out, v7.policy_version);
        let v12 = &mut v6;
        let (v13, v14) = settle_overlay<T0>(v12, arg2, overlay_fee(arg3, arg4), v4, arg5);
        if (arg3 > 0) {
            let v15 = MergeOverlayFeeEvent{
                quote_id              : 0x1::string::utf8(v7.quote_id),
                target                : 0x1::type_name::with_defining_ids<T0>(),
                sender                : 0x2::tx_context::sender(arg5),
                vault_id              : 0x2::object::id<0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::ProtocolFeeVault>(arg2),
                fee_rate              : arg3,
                fee_recipient         : arg4,
                protocol_fee_amount   : v13,
                integrator_fee_amount : v14,
            };
            0x2::event::emit<MergeOverlayFeeEvent>(v15);
        };
        let v16 = ConfirmMergeSwapEvent{
            quote_id             : 0x1::string::utf8(v7.quote_id),
            target               : 0x1::type_name::with_defining_ids<T0>(),
            sender               : 0x2::tx_context::sender(arg5),
            vault_id             : 0x2::object::id<0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::ProtocolFeeVault>(arg2),
            input_count          : v2,
            quote_amount_out     : v7.quote_amount_out,
            gross_amount_out     : 0x2::balance::value<T0>(&v6),
            amount_out           : 0x2::balance::value<T0>(&v6),
            amount_out_limit     : v4,
            surplus_amount       : v9,
            captured_amount      : v10,
            signer_version       : v7.signer_version,
            plan_policy_version  : v7.policy_version,
            vault_policy_version : 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::policy_version(arg2),
            capture_armed        : v11,
        };
        0x2::event::emit<ConfirmMergeSwapEvent>(v16);
        0x2::coin::from_balance<T0>(v6, arg5)
    }

    public fun confirm_swap<T0>(arg0: SwapContext, arg1: &0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::versioned::Versioned, arg2: &0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::ProtocolFeeVault, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::versioned::check_version(arg1);
        settle_swap<T0>(arg0, arg2, 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::capture_rate(arg2), arg3)
    }

    public fun confirm_swap_debug<T0>(arg0: SwapContext, arg1: &0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::versioned::Versioned, arg2: &0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::ProtocolFeeVault, arg3: &DebugCaptureCap, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::versioned::check_version(arg1);
        assert!(arg3.vault_id == 0x2::object::id_address<0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::ProtocolFeeVault>(arg2) && arg3.operator == 0x2::tx_context::sender(arg5), 1);
        let v0 = if (arg4 == 0) {
            true
        } else if (arg4 == 2500) {
            true
        } else if (arg4 == 5000) {
            true
        } else {
            arg4 == 10000
        };
        assert!(v0, 1);
        settle_swap<T0>(arg0, arg2, arg4 * 100, arg5)
    }

    fun decode_merge_swap_plan(arg0: vector<u8>) : MergeSwapPlanV1 {
        let v0 = 0x2::bcs::new(arg0);
        let v1 = &mut v0;
        let v2 = 0x1::vector::empty<MergeSwapInput>();
        let v3 = 0;
        while (v3 < 0x2::bcs::peel_vec_length(v1)) {
            let v4 = MergeSwapInput{
                coin_type : 0x2::bcs::peel_vec_u8(v1),
                amount    : 0x2::bcs::peel_u64(v1),
            };
            0x1::vector::push_back<MergeSwapInput>(&mut v2, v4);
            v3 = v3 + 1;
        };
        let v5 = 0x2::bcs::into_remainder_bytes(v0);
        assert!(0x1::vector::is_empty<u8>(&v5), 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::errors::err_invalid_plan());
        MergeSwapPlanV1{
            vault_id         : 0x2::bcs::peel_address(&mut v0),
            signer_version   : 0x2::bcs::peel_u64(&mut v0),
            policy_version   : 0x2::bcs::peel_u64(&mut v0),
            sender           : 0x2::bcs::peel_address(&mut v0),
            inputs           : v2,
            target           : 0x2::bcs::peel_vec_u8(&mut v0),
            quote_amount_out : 0x2::bcs::peel_u64(&mut v0),
            quote_id         : 0x2::bcs::peel_vec_u8(&mut v0),
            expiry_ms        : 0x2::bcs::peel_u64(&mut v0),
        }
    }

    fun decode_swap_plan(arg0: vector<u8>) : SwapPlanV1 {
        let v0 = 0x2::bcs::new(arg0);
        let v1 = 0x2::bcs::into_remainder_bytes(v0);
        assert!(0x1::vector::is_empty<u8>(&v1), 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::errors::err_invalid_plan());
        SwapPlanV1{
            vault_id         : 0x2::bcs::peel_address(&mut v0),
            signer_version   : 0x2::bcs::peel_u64(&mut v0),
            policy_version   : 0x2::bcs::peel_u64(&mut v0),
            sender           : 0x2::bcs::peel_address(&mut v0),
            from             : 0x2::bcs::peel_vec_u8(&mut v0),
            target           : 0x2::bcs::peel_vec_u8(&mut v0),
            quote_amount_in  : 0x2::bcs::peel_u64(&mut v0),
            quote_amount_out : 0x2::bcs::peel_u64(&mut v0),
            quote_id         : 0x2::bcs::peel_vec_u8(&mut v0),
            expiry_ms        : 0x2::bcs::peel_u64(&mut v0),
        }
    }

    public fun destroy_debug_capture(arg0: DebugCaptureCap) {
        let DebugCaptureCap {
            id       : v0,
            vault_id : _,
            operator : _,
        } = arg0;
        0x2::object::delete(v0);
    }

    public fun emit_swap_event<T0, T1>(arg0: &SwapContext, arg1: vector<u8>, arg2: 0x2::object::ID, arg3: u64, arg4: u64, arg5: u64) {
        let v0 = SwapEvent{
            quote_id            : arg0.quote_id,
            pool_id             : arg2,
            dex                 : 0x1::string::utf8(arg1),
            from                : 0x1::type_name::with_defining_ids<T0>(),
            target              : 0x1::type_name::with_defining_ids<T1>(),
            amount_in           : arg3,
            amount_out          : arg4,
            amount_in_remaining : arg5,
        };
        0x2::event::emit<SwapEvent>(v0);
    }

    public fun finish_merge_swap_leg<T0>(arg0: &mut MergeSwapContext<T0>, arg1: SwapContext) {
        assert!(arg0.leg_open, 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::errors::err_invalid_plan());
        let SwapContext {
            quote_id            : _,
            from                : _,
            target              : v2,
            amount_in           : _,
            quote_amount_in     : _,
            quote_amount_out    : _,
            min_amount_out      : _,
            vault_id            : _,
            plan_policy_version : _,
            signer_version      : _,
            balances            : v10,
        } = arg1;
        let v11 = v10;
        let v12 = MergeLegKey{dummy_field: false};
        assert!(0x2::bag::remove<MergeLegKey, address>(&mut v11, v12) == arg0.id, 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::errors::err_invalid_plan());
        if (0x2::bag::contains<0x1::type_name::TypeName>(&v11, v2)) {
            0x2::balance::join<T0>(&mut arg0.output, 0x2::bag::remove<0x1::type_name::TypeName, 0x2::balance::Balance<T0>>(&mut v11, v2));
        };
        assert!(0x2::bag::is_empty(&v11), 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::errors::err_remains_balance());
        0x2::bag::destroy_empty(v11);
        arg0.next_input = arg0.next_input + 1;
        arg0.leg_open = false;
    }

    public fun grant_debug_capture(arg0: &0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::admin_cap::AdminCap, arg1: &0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::versioned::Versioned, arg2: &0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::ProtocolFeeVault, arg3: address, arg4: &mut 0x2::tx_context::TxContext) {
        0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::versioned::check_version(arg1);
        let v0 = DebugCaptureCap{
            id       : 0x2::object::new(arg4),
            vault_id : 0x2::object::id_address<0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::ProtocolFeeVault>(arg2),
            operator : arg3,
        };
        0x2::transfer::transfer<DebugCaptureCap>(v0, arg3);
    }

    public fun max_amount_in() : u64 {
        18446744073709551615
    }

    public fun merge_balance<T0>(arg0: &mut SwapContext, arg1: 0x2::balance::Balance<T0>) {
        if (0x2::balance::value<T0>(&arg1) == 0) {
            0x2::balance::destroy_zero<T0>(arg1);
            return
        };
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        if (0x2::bag::contains<0x1::type_name::TypeName>(&arg0.balances, v0)) {
            0x2::balance::join<T0>(0x2::bag::borrow_mut<0x1::type_name::TypeName, 0x2::balance::Balance<T0>>(&mut arg0.balances, v0), arg1);
        } else {
            0x2::bag::add<0x1::type_name::TypeName, 0x2::balance::Balance<T0>>(&mut arg0.balances, v0, arg1);
        };
    }

    fun mul_div(arg0: u64, arg1: u64, arg2: u64) : u64 {
        let v0 = (arg0 as u128) * (arg1 as u128) / (arg2 as u128);
        assert!(v0 <= (18446744073709551615 as u128), 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::errors::err_expect_amount_out_overflow());
        (v0 as u64)
    }

    public fun new_merge_swap_context<T0>(arg0: &0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::versioned::Versioned, arg1: &0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::ProtocolFeeVault, arg2: vector<u8>, arg3: vector<u8>, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : MergeSwapContext<T0> {
        0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::versioned::check_version(arg0);
        new_merge_swap_context_with_plan<T0>(arg1, arg2, arg3, arg4, 0x2::clock::timestamp_ms(arg5), arg6)
    }

    fun new_merge_swap_context_with_plan<T0>(arg0: &0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::ProtocolFeeVault, arg1: vector<u8>, arg2: vector<u8>, arg3: u64, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) : MergeSwapContext<T0> {
        let v0 = decode_merge_swap_plan(arg1);
        check_signer(arg0, v0.signer_version, verify_signature(b"Cetus-Agg-Sui-MergeSwapPlan-v1", arg1, arg2));
        assert!(v0.vault_id == 0x2::object::id_address<0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::ProtocolFeeVault>(arg0), 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::errors::err_plan_vault_mismatch());
        assert!(v0.sender == @0x0 || v0.sender == 0x2::tx_context::sender(arg5), 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::errors::err_plan_sender_mismatch());
        assert!(v0.target == 0x1::ascii::into_bytes(0x1::type_name::into_string(0x1::type_name::with_defining_ids<T0>())), 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::errors::err_plan_coin_mismatch());
        assert!(arg4 < v0.expiry_ms, 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::errors::err_plan_expired());
        assert!(!0x1::vector::is_empty<MergeSwapInput>(&v0.inputs), 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::errors::err_invalid_plan());
        assert!(v0.quote_amount_out > 0, 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::errors::err_amount_out_is_zero());
        assert!(arg3 > 0, 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::errors::err_amount_out_limit_is_zero());
        MergeSwapContext<T0>{
            id             : 0x2::tx_context::fresh_object_address(arg5),
            plan           : v0,
            next_input     : 0,
            leg_open       : false,
            min_amount_out : arg3,
            output         : 0x2::balance::zero<T0>(),
        }
    }

    public fun new_swap_context<T0, T1>(arg0: &0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::versioned::Versioned, arg1: &0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::ProtocolFeeVault, arg2: vector<u8>, arg3: vector<u8>, arg4: u64, arg5: 0x2::coin::Coin<T0>, arg6: u32, arg7: address, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) : SwapContext {
        0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::versioned::check_version(arg0);
        new_swap_context_with_plan<T0, T1>(arg1, 0x2::object::id_address<0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::ProtocolFeeVault>(arg1), 0x1::ascii::into_bytes(0x1::type_name::into_string(0x1::type_name::with_defining_ids<T0>())), 0x1::ascii::into_bytes(0x1::type_name::into_string(0x1::type_name::with_defining_ids<T1>())), arg2, arg3, arg4, arg5, arg6, arg7, 0x2::clock::timestamp_ms(arg8), arg9)
    }

    fun new_swap_context_with_plan<T0, T1>(arg0: &0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::ProtocolFeeVault, arg1: address, arg2: vector<u8>, arg3: vector<u8>, arg4: vector<u8>, arg5: vector<u8>, arg6: u64, arg7: 0x2::coin::Coin<T0>, arg8: u32, arg9: address, arg10: u64, arg11: &mut 0x2::tx_context::TxContext) : SwapContext {
        let SwapPlanV1 {
            vault_id         : v0,
            signer_version   : v1,
            policy_version   : v2,
            sender           : _,
            from             : _,
            target           : _,
            quote_amount_in  : v6,
            quote_amount_out : v7,
            quote_id         : v8,
            expiry_ms        : v9,
        } = verify_plan(arg0, arg1, 0x2::tx_context::sender(arg11), arg2, arg3, arg4, arg5);
        assert!(arg10 < v9, 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::errors::err_plan_expired());
        build_swap_context<T0>(0x1::string::utf8(v8), 0x1::type_name::with_defining_ids<T1>(), v0, v2, v1, v6, v7, arg6, arg7, arg8, arg9, arg11)
    }

    fun overlay_fee(arg0: u32, arg1: address) : OverlayFee {
        assert!(arg0 <= 100000, 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::errors::err_too_large_fee_rate());
        assert!(arg0 == 0 == arg1 == @0x0, 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::errors::err_invalid_fee_recipient());
        OverlayFee{
            rate      : arg0,
            recipient : arg1,
        }
    }

    fun positive_surplus(arg0: u64, arg1: u64) : u64 {
        if (arg0 > arg1) {
            arg0 - arg1
        } else {
            0
        }
    }

    public fun preview_swap_capture<T0>(arg0: &SwapContext, arg1: &0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::versioned::Versioned, arg2: &0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::ProtocolFeeVault, arg3: vector<u64>) {
        0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::versioned::check_version(arg1);
        assert!(arg0.vault_id == 0x2::object::id_address<0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::ProtocolFeeVault>(arg2), 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::errors::err_plan_vault_mismatch());
        let v0 = OverlayFeeKey{dummy_field: false};
        let v1 = 0x2::bag::contains<OverlayFeeKey>(&arg0.balances, v0);
        let v2 = if (v1) {
            let v3 = OverlayFeeKey{dummy_field: false};
            0x2::bag::borrow<OverlayFeeKey, OverlayFee>(&arg0.balances, v3).rate
        } else {
            0
        };
        let v4 = if (v1) {
            2
        } else {
            1
        };
        assert!(0x2::bag::length(&arg0.balances) == v4, 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::errors::err_remains_balance());
        assert!(!0x1::vector::is_empty<u64>(&arg3) && 0x1::vector::length<u64>(&arg3) <= 4, 1);
        let v5 = 0x2::balance::value<T0>(0x2::bag::borrow<0x1::type_name::TypeName, 0x2::balance::Balance<T0>>(&arg0.balances, arg0.target));
        let v6 = positive_surplus(v5, arg0.quote_amount_out);
        let v7 = 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::volume_cap_rate(arg2);
        let v8 = !0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::capture_paused(arg2) && arg0.plan_policy_version == 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::policy_version(arg2);
        let v9 = 0x1::vector::empty<CapturePreviewTier>();
        let v10 = 0;
        while (v10 < 0x1::vector::length<u64>(&arg3)) {
            let v11 = *0x1::vector::borrow<u64>(&arg3, v10);
            assert!(v11 <= 10000, 1);
            let v12 = if (v8) {
                capture_amount(v6, v5, v11 * 100, v7)
            } else {
                0
            };
            let v13 = v5 - v12;
            let v14 = CapturePreviewTier{
                capture_rate_bps : v11,
                captured_amount  : v12,
                net_amount_out   : v13 - mul_div(v13, (v2 as u64), 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::rate_denominator()),
            };
            0x1::vector::push_back<CapturePreviewTier>(&mut v9, v14);
            v10 = v10 + 1;
        };
        let v15 = CapturePreviewEvent{
            quote_id         : arg0.quote_id,
            vault_id         : 0x2::object::id<0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::ProtocolFeeVault>(arg2),
            quote_amount_out : arg0.quote_amount_out,
            gross_amount_out : v5,
            surplus_amount   : v6,
            volume_cap_rate  : v7,
            tiers            : v9,
        };
        0x2::event::emit<CapturePreviewEvent>(v15);
    }

    fun settle_overlay<T0>(arg0: &mut 0x2::balance::Balance<T0>, arg1: &0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::ProtocolFeeVault, arg2: OverlayFee, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) : (u64, u64) {
        let v0 = 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::rate_denominator();
        let v1 = mul_div(0x2::balance::value<T0>(arg0), (arg2.rate as u64), v0);
        assert!(0x2::balance::value<T0>(arg0) - v1 >= arg3, 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::errors::err_amount_out_slippage_check_failed());
        if (v1 == 0) {
            return (0, 0)
        };
        let v2 = mul_div(v1, 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::protocol_cut_rate(arg1), v0);
        let v3 = v1 - v2;
        0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::deposit<T0>(arg1, 0x2::balance::split<T0>(arg0, v2));
        transfer_balance<T0>(0x2::balance::split<T0>(arg0, v3), arg2.recipient, arg4);
        (v2, v3)
    }

    fun settle_swap<T0>(arg0: SwapContext, arg1: &0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::ProtocolFeeVault, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        let SwapContext {
            quote_id            : v0,
            from                : v1,
            target              : v2,
            amount_in           : v3,
            quote_amount_in     : v4,
            quote_amount_out    : v5,
            min_amount_out      : v6,
            vault_id            : v7,
            plan_policy_version : v8,
            signer_version      : v9,
            balances            : v10,
        } = arg0;
        let v11 = v10;
        assert!(v7 == 0x2::object::id_address<0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::ProtocolFeeVault>(arg1), 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::errors::err_plan_vault_mismatch());
        let v12 = 0x2::bag::remove<0x1::type_name::TypeName, 0x2::balance::Balance<T0>>(&mut v11, v2);
        let v13 = 0x2::balance::value<T0>(&v12);
        let v14 = OverlayFeeKey{dummy_field: false};
        let v15 = if (0x2::bag::contains<OverlayFeeKey>(&v11, v14)) {
            let v16 = OverlayFeeKey{dummy_field: false};
            0x2::bag::remove<OverlayFeeKey, OverlayFee>(&mut v11, v16)
        } else {
            OverlayFee{rate: 0, recipient: @0x0}
        };
        let v17 = v15;
        assert!(0x2::bag::is_empty(&v11), 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::errors::err_remains_balance());
        0x2::bag::destroy_empty(v11);
        let v18 = 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::volume_cap_rate(arg1);
        let v19 = 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::policy_version(arg1);
        let v20 = 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::capture_paused(arg1);
        let v21 = if (!v20) {
            if (v8 == v19) {
                if (arg2 > 0) {
                    v18 > 0
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        let v22 = positive_surplus(v13, v5);
        let v23 = if (v21 && v22 > 0) {
            let v24 = capture_amount(v22, v13, arg2, v18);
            0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::deposit<T0>(arg1, 0x2::balance::split<T0>(&mut v12, v24));
            v24
        } else {
            0
        };
        let v25 = &mut v12;
        let (v26, v27) = settle_overlay<T0>(v25, arg1, v17, v6, arg3);
        let v28 = ConfirmSwapEvent{
            quote_id              : v0,
            from                  : v1,
            target                : v2,
            sender                : 0x2::tx_context::sender(arg3),
            vault_id              : 0x2::object::id<0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::ProtocolFeeVault>(arg1),
            quote_amount_in       : v4,
            quote_amount_out      : v5,
            amount_in             : v3,
            gross_amount_out      : v13,
            amount_out            : 0x2::balance::value<T0>(&v12),
            expect_amount_out     : v5,
            amount_out_limit      : v6,
            protocol_fee_amount   : v26,
            integrator_fee_amount : v27,
            surplus_amount        : v22,
            captured_amount       : v23,
            fee_rate              : v17.rate,
            fee_recipient         : v17.recipient,
            capture_rate          : arg2,
            volume_cap_rate       : v18,
            vault_policy_version  : v19,
            plan_policy_version   : v8,
            signer_version        : v9,
            capture_armed         : v21,
            capture_paused        : v20,
        };
        0x2::event::emit<ConfirmSwapEvent>(v28);
        0x2::coin::from_balance<T0>(v12, arg3)
    }

    public fun start_merge_swap_leg<T0, T1>(arg0: &mut MergeSwapContext<T1>, arg1: 0x2::coin::Coin<T0>, arg2: &mut 0x2::tx_context::TxContext) : SwapContext {
        assert!(!arg0.leg_open && arg0.next_input < 0x1::vector::length<MergeSwapInput>(&arg0.plan.inputs), 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::errors::err_invalid_plan());
        let v0 = 0x1::vector::borrow<MergeSwapInput>(&arg0.plan.inputs, arg0.next_input);
        let v1 = 0x1::type_name::with_defining_ids<T0>();
        let v2 = 0x1::type_name::with_defining_ids<T1>();
        assert!(v1 != v2 && v0.coin_type == 0x1::ascii::into_bytes(0x1::type_name::into_string(v1)), 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::errors::err_plan_coin_mismatch());
        assert!(v0.amount > 0 && v0.amount == 0x2::coin::value<T0>(&arg1), 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::errors::err_plan_amount_in_mismatch());
        let v3 = 0x2::bag::new(arg2);
        0x2::bag::add<0x1::type_name::TypeName, 0x2::balance::Balance<T0>>(&mut v3, v1, 0x2::coin::into_balance<T0>(arg1));
        let v4 = MergeLegKey{dummy_field: false};
        0x2::bag::add<MergeLegKey, address>(&mut v3, v4, arg0.id);
        arg0.leg_open = true;
        SwapContext{
            quote_id            : 0x1::string::utf8(arg0.plan.quote_id),
            from                : v1,
            target              : v2,
            amount_in           : v0.amount,
            quote_amount_in     : v0.amount,
            quote_amount_out    : 0,
            min_amount_out      : 0,
            vault_id            : arg0.plan.vault_id,
            plan_policy_version : arg0.plan.policy_version,
            signer_version      : arg0.plan.signer_version,
            balances            : v3,
        }
    }

    public fun take_balance<T0>(arg0: &mut SwapContext, arg1: u64) : 0x2::balance::Balance<T0> {
        if (arg1 == 0) {
            return 0x2::balance::zero<T0>()
        };
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        if (!0x2::bag::contains<0x1::type_name::TypeName>(&arg0.balances, v0)) {
            return 0x2::balance::zero<T0>()
        };
        let v1 = 0x2::bag::borrow_mut<0x1::type_name::TypeName, 0x2::balance::Balance<T0>>(&mut arg0.balances, v0);
        if (0x2::balance::value<T0>(v1) <= arg1) {
            0x2::bag::remove<0x1::type_name::TypeName, 0x2::balance::Balance<T0>>(&mut arg0.balances, v0)
        } else {
            0x2::balance::split<T0>(v1, arg1)
        }
    }

    public fun transfer_balance<T0>(arg0: 0x2::balance::Balance<T0>, arg1: address, arg2: &mut 0x2::tx_context::TxContext) {
        if (0x2::balance::value<T0>(&arg0) == 0) {
            0x2::balance::destroy_zero<T0>(arg0);
            return
        };
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(arg0, arg2), arg1);
    }

    public fun transfer_or_destroy_coin<T0>(arg0: 0x2::coin::Coin<T0>, arg1: &0x2::tx_context::TxContext) {
        if (0x2::coin::value<T0>(&arg0) > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(arg0, 0x2::tx_context::sender(arg1));
        } else {
            0x2::coin::destroy_zero<T0>(arg0);
        };
    }

    fun verify_plan(arg0: &0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::ProtocolFeeVault, arg1: address, arg2: address, arg3: vector<u8>, arg4: vector<u8>, arg5: vector<u8>, arg6: vector<u8>) : SwapPlanV1 {
        assert!(0x1::vector::length<u8>(&arg6) == 96, 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::errors::err_invalid_plan());
        let v0 = b"";
        let v1 = b"";
        let v2 = 0;
        while (v2 < 32) {
            0x1::vector::push_back<u8>(&mut v0, *0x1::vector::borrow<u8>(&arg6, v2));
            v2 = v2 + 1;
        };
        while (v2 < 96) {
            0x1::vector::push_back<u8>(&mut v1, *0x1::vector::borrow<u8>(&arg6, v2));
            v2 = v2 + 1;
        };
        let v3 = x"43657475732d4167672d5375692d53776170506c616e2d763100000000000000";
        0x1::vector::append<u8>(&mut v3, arg5);
        assert!(0x2::ed25519::ed25519_verify(&v1, &v0, &v3), 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::errors::err_bad_plan_signature());
        let v4 = decode_swap_plan(arg5);
        let v5 = 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::protocol_fee::signer_pubkey(arg0, v4.signer_version);
        assert!(0x1::option::is_some<vector<u8>>(&v5) && *0x1::option::borrow<vector<u8>>(&v5) == v0, 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::errors::err_unknown_plan_signer());
        assert!(v4.vault_id == arg1, 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::errors::err_plan_vault_mismatch());
        assert!(v4.sender == @0x0 || v4.sender == arg2, 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::errors::err_plan_sender_mismatch());
        assert!(v4.from == arg3 && v4.target == arg4, 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::errors::err_plan_coin_mismatch());
        v4
    }

    fun verify_signature(arg0: vector<u8>, arg1: vector<u8>, arg2: vector<u8>) : vector<u8> {
        assert!(0x1::vector::length<u8>(&arg2) == 96, 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::errors::err_invalid_plan());
        let v0 = b"";
        let v1 = b"";
        let v2 = 0;
        while (v2 < 32) {
            0x1::vector::push_back<u8>(&mut v0, *0x1::vector::borrow<u8>(&arg2, v2));
            v2 = v2 + 1;
        };
        while (v2 < 96) {
            0x1::vector::push_back<u8>(&mut v1, *0x1::vector::borrow<u8>(&arg2, v2));
            v2 = v2 + 1;
        };
        0x1::vector::append<u8>(&mut arg0, arg1);
        assert!(0x2::ed25519::ed25519_verify(&v1, &v0, &arg0), 0xb0e5e87c15aae553e2c1557e42c459766db869d27b72ce11de77383df3dc709a::errors::err_bad_plan_signature());
        v0
    }

    // decompiled from Move bytecode v7
}

