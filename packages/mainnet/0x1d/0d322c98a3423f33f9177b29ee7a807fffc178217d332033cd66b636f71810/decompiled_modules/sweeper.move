module 0xc1cf3b8b7125e88a85a6a8356f5098cc01b6c6dd7b230bdc981680e00569a77d::sweeper {
    struct Vault<phantom T0, phantom T1> has key {
        id: 0x2::object::UID,
        owner: address,
        trader: address,
        base: 0x2::balance::Balance<T0>,
        quote: 0x2::balance::Balance<T1>,
        max_base_in: u64,
        max_quote_in: u64,
        last_seq: u64,
        paused: bool,
    }

    struct Sweep {
        vault: 0x2::object::ID,
        seq: u64,
        active: bool,
        swaps: u64,
    }

    struct VaultCreated has copy, drop {
        vault: 0x2::object::ID,
        owner: address,
        trader: address,
    }

    struct FundsMoved has copy, drop {
        vault: 0x2::object::ID,
        deposit: bool,
        base: u64,
        quote: u64,
    }

    struct Swapped has copy, drop {
        vault: 0x2::object::ID,
        seq: u64,
        venue: u8,
        pool: 0x2::object::ID,
        buy: bool,
        amount_in: u64,
        amount_out: u64,
        sqrt_price_before: u128,
        sqrt_price_after: u128,
    }

    struct SweepDone has copy, drop {
        vault: 0x2::object::ID,
        seq: u64,
        active: bool,
        swaps: u64,
    }

    struct ProposedOwnerKey has copy, drop, store {
        dummy_field: bool,
    }

    struct OwnerProposed has copy, drop {
        vault: 0x2::object::ID,
        owner: address,
        proposed: address,
    }

    struct OwnerChanged has copy, drop {
        vault: 0x2::object::ID,
        old_owner: address,
        new_owner: address,
    }

    public fun accept_owner<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x2::tx_context::TxContext) {
        let v0 = ProposedOwnerKey{dummy_field: false};
        assert!(0x2::dynamic_field::exists<ProposedOwnerKey>(&arg0.id, v0), 3);
        let v1 = ProposedOwnerKey{dummy_field: false};
        assert!(*0x2::dynamic_field::borrow<ProposedOwnerKey, address>(&arg0.id, v1) == 0x2::tx_context::sender(arg1), 4);
        let v2 = ProposedOwnerKey{dummy_field: false};
        let v3 = 0x2::dynamic_field::remove<ProposedOwnerKey, address>(&mut arg0.id, v2);
        let v4 = OwnerChanged{
            vault     : 0x2::object::id<Vault<T0, T1>>(arg0),
            old_owner : arg0.owner,
            new_owner : v3,
        };
        0x2::event::emit<OwnerChanged>(v4);
        arg0.owner = v3;
    }

    public fun active(arg0: &Sweep) : bool {
        arg0.active
    }

    fun amount_to_offer<T0, T1>(arg0: &Sweep, arg1: &Vault<T0, T1>, arg2: bool, arg3: u128, arg4: u128, arg5: u128, arg6: bool, arg7: u64) : u64 {
        assert!(arg0.vault == 0x2::object::id<Vault<T0, T1>>(arg1), 2);
        let v0 = past_target(arg2, arg3, arg4) && past_target(arg2, arg3, arg5);
        if (!arg0.active || !v0) {
            return 0
        };
        let v1 = if (arg6) {
            0x1::u64::min(0x1::u64::min(arg7, arg1.max_quote_in), 0x2::balance::value<T1>(&arg1.quote))
        } else {
            0x1::u64::min(0x1::u64::min(arg7, arg1.max_base_in), 0x2::balance::value<T0>(&arg1.base))
        };
        if (v1 < 10000) {
            0
        } else {
            v1
        }
    }

    public fun base_value<T0, T1>(arg0: &Vault<T0, T1>) : u64 {
        0x2::balance::value<T0>(&arg0.base)
    }

    public fun begin<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: u64, arg2: u64, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) : Sweep {
        assert!(0x2::tx_context::sender(arg4) == arg0.trader, 1);
        let v0 = if (!arg0.paused) {
            if (0x2::clock::timestamp_ms(arg3) <= arg2) {
                arg1 > arg0.last_seq
            } else {
                false
            }
        } else {
            false
        };
        if (v0) {
            arg0.last_seq = arg1;
        };
        Sweep{
            vault  : 0x2::object::id<Vault<T0, T1>>(arg0),
            seq    : arg1,
            active : v0,
            swaps  : 0,
        }
    }

    public fun bluefin<T0, T1>(arg0: &mut Sweep, arg1: &mut Vault<T0, T1>, arg2: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg3: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg4: bool, arg5: u128, arg6: u128, arg7: u64, arg8: &0x2::clock::Clock) {
        let v0 = !arg4;
        let v1 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_sqrt_price<T0, T1>(arg3);
        let v2 = amount_to_offer<T0, T1>(arg0, arg1, v0, v1, arg5, arg6, arg4, arg7);
        if (v2 == 0) {
            return
        };
        let (v3, v4, v5) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::flash_swap<T0, T1>(arg8, arg2, arg3, v0, true, v2, arg6);
        let v6 = v5;
        let v7 = v4;
        let v8 = v3;
        let v9 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap_pay_amount<T0, T1>(&v6);
        let v10 = if (arg4) {
            0x2::balance::value<T0>(&v8)
        } else {
            0x2::balance::value<T1>(&v7)
        };
        let (v11, v12) = take_payment<T0, T1>(arg1, arg4, v9);
        0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::repay_flash_swap<T0, T1>(arg2, arg3, v12, v11, v6);
        0x2::balance::join<T0>(&mut arg1.base, v8);
        0x2::balance::join<T1>(&mut arg1.quote, v7);
        record(arg0, 1, 0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>>(arg3), arg4, v9, v10, v1, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_sqrt_price<T0, T1>(arg3));
    }

    public fun cetus<T0, T1>(arg0: &mut Sweep, arg1: &mut Vault<T0, T1>, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg4: bool, arg5: u128, arg6: u128, arg7: u64, arg8: &0x2::clock::Clock) {
        let v0 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T1, T0>(arg3);
        let v1 = amount_to_offer<T0, T1>(arg0, arg1, arg4, v0, arg5, arg6, arg4, arg7);
        if (v1 == 0) {
            return
        };
        let (v2, v3, v4) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T1, T0>(arg2, arg3, arg4, true, v1, arg6, arg8);
        let v5 = v4;
        let v6 = v3;
        let v7 = v2;
        let v8 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T1, T0>(&v5);
        let v9 = if (arg4) {
            0x2::balance::value<T0>(&v6)
        } else {
            0x2::balance::value<T1>(&v7)
        };
        let (v10, v11) = take_payment<T0, T1>(arg1, arg4, v8);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T1, T0>(arg2, arg3, v10, v11, v5);
        0x2::balance::join<T0>(&mut arg1.base, v6);
        0x2::balance::join<T1>(&mut arg1.quote, v7);
        record(arg0, 0, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>>(arg3), arg4, v8, v9, v0, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T1, T0>(arg3));
    }

    public fun create<T0, T1>(arg0: address, arg1: u64, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) {
        let v0 = Vault<T0, T1>{
            id           : 0x2::object::new(arg3),
            owner        : 0x2::tx_context::sender(arg3),
            trader       : arg0,
            base         : 0x2::balance::zero<T0>(),
            quote        : 0x2::balance::zero<T1>(),
            max_base_in  : arg1,
            max_quote_in : arg2,
            last_seq     : 0,
            paused       : false,
        };
        let v1 = VaultCreated{
            vault  : 0x2::object::id<Vault<T0, T1>>(&v0),
            owner  : 0x2::tx_context::sender(arg3),
            trader : arg0,
        };
        0x2::event::emit<VaultCreated>(v1);
        0x2::transfer::share_object<Vault<T0, T1>>(v0);
    }

    public fun deposit<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: 0x2::coin::Coin<T0>, arg2: 0x2::coin::Coin<T1>, arg3: &0x2::tx_context::TxContext) {
        0x2::balance::join<T0>(&mut arg0.base, 0x2::coin::into_balance<T0>(arg1));
        0x2::balance::join<T1>(&mut arg0.quote, 0x2::coin::into_balance<T1>(arg2));
        let v0 = FundsMoved{
            vault   : 0x2::object::id<Vault<T0, T1>>(arg0),
            deposit : true,
            base    : 0x2::coin::value<T0>(&arg1),
            quote   : 0x2::coin::value<T1>(&arg2),
        };
        0x2::event::emit<FundsMoved>(v0);
    }

    public fun finish(arg0: Sweep) {
        let Sweep {
            vault  : v0,
            seq    : v1,
            active : v2,
            swaps  : v3,
        } = arg0;
        let v4 = SweepDone{
            vault  : v0,
            seq    : v1,
            active : v2,
            swaps  : v3,
        };
        0x2::event::emit<SweepDone>(v4);
    }

    public fun last_seq<T0, T1>(arg0: &Vault<T0, T1>) : u64 {
        arg0.last_seq
    }

    public fun momentum<T0, T1>(arg0: &mut Sweep, arg1: &mut Vault<T0, T1>, arg2: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg3: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg4: bool, arg5: u128, arg6: u128, arg7: u64, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) {
        let v0 = !arg4;
        let v1 = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::sqrt_price<T0, T1>(arg2);
        let v2 = amount_to_offer<T0, T1>(arg0, arg1, v0, v1, arg5, arg6, arg4, arg7);
        if (v2 == 0) {
            return
        };
        let (v3, v4, v5) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::flash_swap<T0, T1>(arg2, v0, true, v2, arg6, arg8, arg3, arg9);
        let v6 = v5;
        let v7 = v4;
        let v8 = v3;
        let (v9, v10) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::swap_receipt_debts(&v6);
        let v11 = if (arg4) {
            v10
        } else {
            v9
        };
        let v12 = if (arg4) {
            0x2::balance::value<T0>(&v8)
        } else {
            0x2::balance::value<T1>(&v7)
        };
        let (v13, v14) = take_payment<T0, T1>(arg1, arg4, v11);
        0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::repay_flash_swap<T0, T1>(arg2, v6, v14, v13, arg3, arg9);
        0x2::balance::join<T0>(&mut arg1.base, v8);
        0x2::balance::join<T1>(&mut arg1.quote, v7);
        record(arg0, 3, 0x2::object::id<0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>>(arg2), arg4, v11, v12, v1, 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::sqrt_price<T0, T1>(arg2));
    }

    public fun owner<T0, T1>(arg0: &Vault<T0, T1>) : address {
        arg0.owner
    }

    fun past_target(arg0: bool, arg1: u128, arg2: u128) : bool {
        arg0 && arg1 > arg2 || arg1 < arg2
    }

    public fun paused<T0, T1>(arg0: &Vault<T0, T1>) : bool {
        arg0.paused
    }

    public fun propose_owner<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: address, arg2: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg2) == arg0.owner, 0);
        let v0 = ProposedOwnerKey{dummy_field: false};
        if (0x2::dynamic_field::exists<ProposedOwnerKey>(&arg0.id, v0)) {
            let v1 = ProposedOwnerKey{dummy_field: false};
            0x2::dynamic_field::remove<ProposedOwnerKey, address>(&mut arg0.id, v1);
        };
        let v2 = ProposedOwnerKey{dummy_field: false};
        0x2::dynamic_field::add<ProposedOwnerKey, address>(&mut arg0.id, v2, arg1);
        let v3 = OwnerProposed{
            vault    : 0x2::object::id<Vault<T0, T1>>(arg0),
            owner    : arg0.owner,
            proposed : arg1,
        };
        0x2::event::emit<OwnerProposed>(v3);
    }

    public fun proposed_owner<T0, T1>(arg0: &Vault<T0, T1>) : 0x1::option::Option<address> {
        let v0 = ProposedOwnerKey{dummy_field: false};
        if (0x2::dynamic_field::exists<ProposedOwnerKey>(&arg0.id, v0)) {
            let v2 = ProposedOwnerKey{dummy_field: false};
            0x1::option::some<address>(*0x2::dynamic_field::borrow<ProposedOwnerKey, address>(&arg0.id, v2))
        } else {
            0x1::option::none<address>()
        }
    }

    public fun quote_value<T0, T1>(arg0: &Vault<T0, T1>) : u64 {
        0x2::balance::value<T1>(&arg0.quote)
    }

    fun record(arg0: &mut Sweep, arg1: u8, arg2: 0x2::object::ID, arg3: bool, arg4: u64, arg5: u64, arg6: u128, arg7: u128) {
        arg0.swaps = arg0.swaps + 1;
        let v0 = Swapped{
            vault             : arg0.vault,
            seq               : arg0.seq,
            venue             : arg1,
            pool              : arg2,
            buy               : arg3,
            amount_in         : arg4,
            amount_out        : arg5,
            sqrt_price_before : arg6,
            sqrt_price_after  : arg7,
        };
        0x2::event::emit<Swapped>(v0);
    }

    public fun set_caps<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: u64, arg2: u64, arg3: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg3) == arg0.owner, 0);
        arg0.max_base_in = arg1;
        arg0.max_quote_in = arg2;
    }

    public fun set_paused<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: bool, arg2: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg2) == arg0.owner, 0);
        arg0.paused = arg1;
    }

    public fun set_trader<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: address, arg2: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg2) == arg0.owner, 0);
        arg0.trader = arg1;
    }

    public fun suidex<T0, T1>(arg0: &mut Sweep, arg1: &mut Vault<T0, T1>, arg2: &mut 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg3: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::version::Version, arg4: bool, arg5: u128, arg6: u128, arg7: u64, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) {
        let v0 = !arg4;
        let v1 = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::sqrt_price<T0, T1>(arg2);
        let v2 = amount_to_offer<T0, T1>(arg0, arg1, v0, v1, arg5, arg6, arg4, arg7);
        if (v2 == 0) {
            return
        };
        let (v3, v4, v5) = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::flash_swap<T0, T1>(arg2, v0, true, v2, arg6, arg8, arg3, arg9);
        let v6 = v5;
        let v7 = v4;
        let v8 = v3;
        let (v9, v10) = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::swap_receipt_debts(&v6);
        let v11 = if (arg4) {
            v10
        } else {
            v9
        };
        let v12 = if (arg4) {
            0x2::balance::value<T0>(&v8)
        } else {
            0x2::balance::value<T1>(&v7)
        };
        let (v13, v14) = take_payment<T0, T1>(arg1, arg4, v11);
        0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::repay_flash_swap<T0, T1>(arg2, v6, v14, v13, arg3, arg9);
        0x2::balance::join<T0>(&mut arg1.base, v8);
        0x2::balance::join<T1>(&mut arg1.quote, v7);
        record(arg0, 4, 0x2::object::id<0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>>(arg2), arg4, v11, v12, v1, 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::sqrt_price<T0, T1>(arg2));
    }

    public fun swaps(arg0: &Sweep) : u64 {
        arg0.swaps
    }

    fun take_payment<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: bool, arg2: u64) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T0>) {
        if (arg1) {
            (0x2::balance::split<T1>(&mut arg0.quote, arg2), 0x2::balance::zero<T0>())
        } else {
            (0x2::balance::zero<T1>(), 0x2::balance::split<T0>(&mut arg0.base, arg2))
        }
    }

    public fun trader<T0, T1>(arg0: &Vault<T0, T1>) : address {
        arg0.trader
    }

    public fun turbos<T0, T1, T2>(arg0: &mut Sweep, arg1: &mut Vault<T0, T1>, arg2: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg3: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg4: bool, arg5: u128, arg6: u128, arg7: u64, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) {
        let v0 = !arg4;
        let v1 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_sqrt_price<T0, T1, T2>(arg2);
        let v2 = amount_to_offer<T0, T1>(arg0, arg1, v0, v1, arg5, arg6, arg4, arg7);
        if (v2 == 0) {
            return
        };
        let (v3, v4, v5) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::flash_swap<T0, T1, T2>(arg2, 0x2::tx_context::sender(arg9), v0, (v2 as u128), true, arg6, arg8, arg3, arg9);
        let v6 = v5;
        let v7 = v4;
        let v8 = v3;
        let (_, _, v11) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_flash_swap_receipt_info<T0, T1>(&v6);
        let v12 = if (arg4) {
            0x2::coin::value<T0>(&v8)
        } else {
            0x2::coin::value<T1>(&v7)
        };
        let (v13, v14) = take_payment<T0, T1>(arg1, arg4, v11);
        0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::repay_flash_swap<T0, T1, T2>(arg2, 0x2::coin::from_balance<T0>(v14, arg9), 0x2::coin::from_balance<T1>(v13, arg9), v6, arg3);
        0x2::balance::join<T0>(&mut arg1.base, 0x2::coin::into_balance<T0>(v8));
        0x2::balance::join<T1>(&mut arg1.quote, 0x2::coin::into_balance<T1>(v7));
        record(arg0, 2, 0x2::object::id<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>>(arg2), arg4, v11, v12, v1, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_sqrt_price<T0, T1, T2>(arg2));
    }

    public fun withdraw<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: u64, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>) {
        assert!(0x2::tx_context::sender(arg3) == arg0.owner, 0);
        let v0 = FundsMoved{
            vault   : 0x2::object::id<Vault<T0, T1>>(arg0),
            deposit : false,
            base    : arg1,
            quote   : arg2,
        };
        0x2::event::emit<FundsMoved>(v0);
        (0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg0.base, arg1), arg3), 0x2::coin::from_balance<T1>(0x2::balance::split<T1>(&mut arg0.quote, arg2), arg3))
    }

    public fun withdraw_all<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>) {
        let v0 = 0x2::balance::value<T0>(&arg0.base);
        let v1 = 0x2::balance::value<T1>(&arg0.quote);
        withdraw<T0, T1>(arg0, v0, v1, arg1)
    }

    // decompiled from Move bytecode v7
}

