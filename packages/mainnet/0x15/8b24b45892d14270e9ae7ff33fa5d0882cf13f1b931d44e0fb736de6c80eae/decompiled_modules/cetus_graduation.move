module 0x158b24b45892d14270e9ae7ff33fa5d0882cf13f1b931d44e0fb736de6c80eae::cetus_graduation {
    struct GraduationVault<phantom T0> has key {
        id: 0x2::object::UID,
        initiator: address,
        sui_reserves: 0x2::balance::Balance<0x2::sui::SUI>,
        token_reserves: 0x2::balance::Balance<T0>,
    }

    struct GraduationInitiatedEvent has copy, drop {
        vault_id: address,
        sui_reserves: u64,
        token_reserves: u64,
    }

    struct GraduationExecutedEvent has copy, drop {
        vault_id: address,
        sui_added: u64,
        tokens_added: u64,
    }

    public fun compute_initial_sqrt_price_x64(arg0: u64, arg1: u64) : u128 {
        assert!(arg0 > 0 && arg1 > 0, 1);
        let v0 = (isqrt_u256(((arg1 as u256) << 128) / (arg0 as u256)) as u128);
        if (v0 < 4295048016) {
            4295048016
        } else if (v0 > 79226673515401279992447579055) {
            79226673515401279992447579055
        } else {
            v0
        }
    }

    public fun execute_graduation<T0>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: GraduationVault<T0>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<0x2::sui::SUI, T0>, arg3: 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg5) == arg1.initiator, 2);
        let GraduationVault {
            id             : v0,
            initiator      : _,
            sui_reserves   : v2,
            token_reserves : v3,
        } = arg1;
        let v4 = v3;
        let v5 = v2;
        let v6 = v0;
        let v7 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::add_liquidity_fix_coin<0x2::sui::SUI, T0>(arg0, arg2, &mut arg3, 0x2::balance::value<0x2::sui::SUI>(&v5), true, arg4);
        let (v8, v9) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::add_liquidity_pay_amount<0x2::sui::SUI, T0>(&v7);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_add_liquidity<0x2::sui::SUI, T0>(arg0, arg2, 0x2::balance::split<0x2::sui::SUI>(&mut v5, v8), 0x2::balance::split<T0>(&mut v4, v9), v7);
        let v10 = GraduationExecutedEvent{
            vault_id     : 0x2::object::uid_to_address(&v6),
            sui_added    : v8,
            tokens_added : v9,
        };
        0x2::event::emit<GraduationExecutedEvent>(v10);
        0x2::transfer::public_freeze_object<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(arg3);
        0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(v5, arg5), @0x0);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(v4, arg5), @0x0);
        0x2::object::delete(v6);
    }

    public fun graduate_tunnel_to_vault<T0>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::factory::Pools, arg2: 0x158b24b45892d14270e9ae7ff33fa5d0882cf13f1b931d44e0fb736de6c80eae::agent_tunnel::BondingCurveTunnel<T0>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x158b24b45892d14270e9ae7ff33fa5d0882cf13f1b931d44e0fb736de6c80eae::agent_tunnel::extract_graduated_reserves<T0>(arg2, arg4);
        initiate_graduation<T0>(arg0, arg1, v0, v1, arg3, arg4);
    }

    public fun initiate_graduation<T0>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::factory::Pools, arg2: 0x2::coin::Coin<0x2::sui::SUI>, arg3: 0x2::coin::Coin<T0>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::coin::value<0x2::sui::SUI>(&arg2);
        let v1 = 0x2::coin::value<T0>(&arg3);
        assert!(v0 > 0 && v1 > 0, 1);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::factory::create_pool<0x2::sui::SUI, T0>(arg1, arg0, 60, compute_initial_sqrt_price_x64(v0, v1), 0x1::string::utf8(b""), arg4, arg5);
        let v2 = 0x2::object::new(arg5);
        let v3 = GraduationVault<T0>{
            id             : v2,
            initiator      : 0x2::tx_context::sender(arg5),
            sui_reserves   : 0x2::coin::into_balance<0x2::sui::SUI>(arg2),
            token_reserves : 0x2::coin::into_balance<T0>(arg3),
        };
        let v4 = GraduationInitiatedEvent{
            vault_id       : 0x2::object::uid_to_address(&v2),
            sui_reserves   : v0,
            token_reserves : v1,
        };
        0x2::event::emit<GraduationInitiatedEvent>(v4);
        0x2::transfer::share_object<GraduationVault<T0>>(v3);
    }

    fun isqrt_u256(arg0: u256) : u256 {
        if (arg0 == 0) {
            return 0
        };
        let v0 = arg0;
        let v1 = 1;
        let v2 = v1;
        if (arg0 >= 340282366920938463463374607431768211456) {
            v0 = arg0 >> 128;
            v2 = v1 << 64;
        };
        if (v0 >= 18446744073709551616) {
            v0 = v0 >> 64;
            v2 = v2 << 32;
        };
        if (v0 >= 4294967296) {
            v0 = v0 >> 32;
            v2 = v2 << 16;
        };
        if (v0 >= 65536) {
            v0 = v0 >> 16;
            v2 = v2 << 8;
        };
        if (v0 >= 256) {
            v0 = v0 >> 8;
            v2 = v2 << 4;
        };
        if (v0 >= 16) {
            v0 = v0 >> 4;
            v2 = v2 << 2;
        };
        if (v0 >= 4) {
            v2 = v2 << 1;
        };
        let v3 = v2 << 1;
        let v4 = v3 + arg0 / v3 >> 1;
        while (v4 < v3) {
            let v5 = v4 + arg0 / v4;
            v4 = v5 >> 1;
        };
        v3
    }

    // decompiled from Move bytecode v7
}

