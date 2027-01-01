module 0x1d065e2711d6e41d13350b3e8759ca55c5f9d1bddacdfca3948282939707a202::sweeper {
    struct Vault<phantom T0, phantom T1> has key {
        id: 0x2::object::UID,
        version: u64,
        owner: address,
        proposed_owner: 0x1::option::Option<address>,
        trader: address,
        base: 0x2::balance::Balance<T0>,
        quote: 0x2::balance::Balance<T1>,
        pools: 0x2::vec_set::VecSet<0x2::object::ID>,
        max_base_in: u64,
        max_quote_in: u64,
        window_ms: u64,
        max_base_per_window: u64,
        max_quote_per_window: u64,
        window_start_ms: u64,
        base_spent: u64,
        quote_spent: u64,
        last_seq: u64,
        paused: bool,
    }

    struct Sweep {
        vault: 0x2::object::ID,
        seq: u64,
        active: bool,
        swaps: u64,
    }

    struct DeepKey has copy, drop, store {
        dummy_field: bool,
    }

    struct BookSeqKey has copy, drop, store {
        dummy_field: bool,
    }

    struct DeepMoved has copy, drop {
        vault: 0x2::object::ID,
        deposit: bool,
        amount: u64,
    }

    struct DeepPaid has copy, drop {
        vault: 0x2::object::ID,
        seq: u64,
        pool: 0x2::object::ID,
        expected: u64,
        amount: u64,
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

    struct PoolAllowed has copy, drop {
        vault: 0x2::object::ID,
        pool: 0x2::object::ID,
        allowed: bool,
    }

    struct Configured has copy, drop {
        vault: 0x2::object::ID,
        version: u64,
        trader: address,
        max_base_in: u64,
        max_quote_in: u64,
        window_ms: u64,
        max_base_per_window: u64,
        max_quote_per_window: u64,
        last_seq: u64,
        paused: bool,
    }

    public fun accept_owner<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x2::tx_context::TxContext) {
        assert!(0x1::option::is_some<address>(&arg0.proposed_owner), 3);
        let v0 = 0x1::option::extract<address>(&mut arg0.proposed_owner);
        assert!(v0 == 0x2::tx_context::sender(arg1), 4);
        let v1 = OwnerChanged{
            vault     : 0x2::object::id<Vault<T0, T1>>(arg0),
            old_owner : arg0.owner,
            new_owner : v0,
        };
        0x2::event::emit<OwnerChanged>(v1);
        arg0.owner = v0;
    }

    public fun active(arg0: &Sweep) : bool {
        arg0.active
    }

    public fun allow_pool<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: 0x2::object::ID, arg2: &0x2::tx_context::TxContext) {
        check_owner<T0, T1>(arg0, arg2);
        check_version<T0, T1>(arg0);
        if (!0x2::vec_set::contains<0x2::object::ID>(&arg0.pools, &arg1)) {
            0x2::vec_set::insert<0x2::object::ID>(&mut arg0.pools, arg1);
        };
        let v0 = PoolAllowed{
            vault   : 0x2::object::id<Vault<T0, T1>>(arg0),
            pool    : arg1,
            allowed : true,
        };
        0x2::event::emit<PoolAllowed>(v0);
    }

    fun amount_to_offer<T0, T1>(arg0: &Sweep, arg1: &Vault<T0, T1>, arg2: 0x2::object::ID, arg3: bool, arg4: u128, arg5: u128, arg6: u128, arg7: bool, arg8: u64) : u64 {
        if (past_target(arg3, arg4, arg5) && past_target(arg3, arg4, arg6)) {
            most_to_spend<T0, T1>(arg0, arg1, arg2, arg7, arg8)
        } else {
            0
        }
    }

    public fun base_value<T0, T1>(arg0: &Vault<T0, T1>) : u64 {
        0x2::balance::value<T0>(&arg0.base)
    }

    public fun begin<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: u64, arg2: u64, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) : Sweep {
        check_version<T0, T1>(arg0);
        assert!(0x2::tx_context::sender(arg4) == arg0.trader, 1);
        let v0 = 0x2::clock::timestamp_ms(arg3);
        let v1 = if (!arg0.paused) {
            if (v0 <= arg2) {
                arg1 > arg0.last_seq
            } else {
                false
            }
        } else {
            false
        };
        if (v1) {
            arg0.last_seq = arg1;
            roll_window<T0, T1>(arg0, v0);
        };
        Sweep{
            vault  : 0x2::object::id<Vault<T0, T1>>(arg0),
            seq    : arg1,
            active : v1,
            swaps  : 0,
        }
    }

    public fun begin_book<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: u64, arg2: u64, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) : Sweep {
        check_version<T0, T1>(arg0);
        assert!(0x2::tx_context::sender(arg4) == arg0.trader, 1);
        let v0 = 0x2::clock::timestamp_ms(arg3);
        let v1 = if (!arg0.paused) {
            if (v0 <= arg2) {
                arg1 > last_book_seq<T0, T1>(arg0)
            } else {
                false
            }
        } else {
            false
        };
        if (v1) {
            set_last_book_seq<T0, T1>(arg0, arg1);
            roll_window<T0, T1>(arg0, v0);
        };
        Sweep{
            vault  : 0x2::object::id<Vault<T0, T1>>(arg0),
            seq    : arg1,
            active : v1,
            swaps  : 0,
        }
    }

    public fun bluefin<T0, T1>(arg0: &mut Sweep, arg1: &mut Vault<T0, T1>, arg2: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg3: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg4: bool, arg5: u128, arg6: u128, arg7: u64, arg8: &0x2::clock::Clock) {
        let v0 = !arg4;
        let v1 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_sqrt_price<T0, T1>(arg3);
        let v2 = amount_to_offer<T0, T1>(arg0, arg1, 0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>>(arg3), v0, v1, arg5, arg6, arg4, arg7);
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

    fun book_offer(arg0: &vector<u64>, arg1: &vector<u64>, arg2: bool, arg3: u64) : u64 {
        let v0 = 0;
        let v1 = 0;
        while (v1 < 0x1::vector::length<u64>(arg0) && v0 < (arg3 as u128)) {
            let v2 = if (arg2) {
                (*0x1::vector::borrow<u64>(arg1, v1) as u128) * (*0x1::vector::borrow<u64>(arg0, v1) as u128) / 1000000000
            } else {
                (*0x1::vector::borrow<u64>(arg1, v1) as u128)
            };
            v0 = v0 + v2;
            v1 = v1 + 1;
        };
        (0x1::u128::min(v0, (arg3 as u128)) as u64)
    }

    public fun cetus<T0, T1>(arg0: &mut Sweep, arg1: &mut Vault<T0, T1>, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg4: bool, arg5: u128, arg6: u128, arg7: u64, arg8: &0x2::clock::Clock) {
        let v0 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T1, T0>(arg3);
        let v1 = amount_to_offer<T0, T1>(arg0, arg1, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>>(arg3), arg4, v0, arg5, arg6, arg4, arg7);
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

    fun check_owner<T0, T1>(arg0: &Vault<T0, T1>, arg1: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg1) == arg0.owner, 0);
    }

    fun check_version<T0, T1>(arg0: &Vault<T0, T1>) {
        assert!(arg0.version == 1, 5);
    }

    fun count_spent<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: bool, arg2: u64) {
        if (arg1) {
            arg0.quote_spent = arg0.quote_spent + arg2;
        } else {
            arg0.base_spent = arg0.base_spent + arg2;
        };
    }

    public fun create<T0, T1>(arg0: address, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: &mut 0x2::tx_context::TxContext) {
        let v0 = Vault<T0, T1>{
            id                   : 0x2::object::new(arg6),
            version              : 1,
            owner                : 0x2::tx_context::sender(arg6),
            proposed_owner       : 0x1::option::none<address>(),
            trader               : arg0,
            base                 : 0x2::balance::zero<T0>(),
            quote                : 0x2::balance::zero<T1>(),
            pools                : 0x2::vec_set::empty<0x2::object::ID>(),
            max_base_in          : arg1,
            max_quote_in         : arg2,
            window_ms            : arg3,
            max_base_per_window  : arg4,
            max_quote_per_window : arg5,
            window_start_ms      : 0,
            base_spent           : 0,
            quote_spent          : 0,
            last_seq             : 0,
            paused               : false,
        };
        let v1 = VaultCreated{
            vault  : 0x2::object::id<Vault<T0, T1>>(&v0),
            owner  : 0x2::tx_context::sender(arg6),
            trader : arg0,
        };
        0x2::event::emit<VaultCreated>(v1);
        emit_configured<T0, T1>(&v0);
        0x2::transfer::share_object<Vault<T0, T1>>(v0);
    }

    fun deep_fee<T0, T1>(arg0: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: bool, arg2: u64, arg3: u64) : u64 {
        let v0 = if (arg1) {
            (0x1::u128::min(0x1::u128::div_ceil((arg2 as u128) * 1000000000, (arg3 as u128)), 18446744073709551615) as u64)
        } else {
            arg2
        };
        let (v1, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_order_deep_required<T0, T1>(arg0, v0, arg3);
        v1
    }

    fun deep_mut<T0, T1>(arg0: &mut Vault<T0, T1>) : &mut 0x2::balance::Balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP> {
        let v0 = DeepKey{dummy_field: false};
        0x2::dynamic_field::borrow_mut<DeepKey, 0x2::balance::Balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>>(&mut arg0.id, v0)
    }

    fun deep_to_offer(arg0: u64, arg1: u64) : u64 {
        let v0 = (arg0 as u128) * 12;
        if (v0 <= (arg1 as u128)) {
            (v0 as u64)
        } else {
            0
        }
    }

    public fun deep_value<T0, T1>(arg0: &Vault<T0, T1>) : u64 {
        let v0 = DeepKey{dummy_field: false};
        if (0x2::dynamic_field::exists<DeepKey>(&arg0.id, v0)) {
            let v2 = DeepKey{dummy_field: false};
            0x2::balance::value<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(0x2::dynamic_field::borrow<DeepKey, 0x2::balance::Balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>>(&arg0.id, v2))
        } else {
            0
        }
    }

    public fun deepbook<T0, T1>(arg0: &mut Sweep, arg1: &mut Vault<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg3: bool, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        take_from_book<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, false, arg6, arg7);
    }

    public fun deepbook_paying_deep<T0, T1>(arg0: &mut Sweep, arg1: &mut Vault<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg3: bool, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        take_from_book<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, true, arg6, arg7);
    }

    public fun deposit<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: 0x2::coin::Coin<T0>, arg2: 0x2::coin::Coin<T1>) {
        check_version<T0, T1>(arg0);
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

    public fun deposit_deep<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: 0x2::coin::Coin<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>) {
        check_version<T0, T1>(arg0);
        let v0 = DeepMoved{
            vault   : 0x2::object::id<Vault<T0, T1>>(arg0),
            deposit : true,
            amount  : 0x2::coin::value<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(&arg1),
        };
        0x2::event::emit<DeepMoved>(v0);
        let v1 = DeepKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<DeepKey>(&arg0.id, v1)) {
            let v2 = DeepKey{dummy_field: false};
            0x2::dynamic_field::add<DeepKey, 0x2::balance::Balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>>(&mut arg0.id, v2, 0x2::balance::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>());
        };
        0x2::balance::join<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(deep_mut<T0, T1>(arg0), 0x2::coin::into_balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg1));
    }

    public fun disallow_pool<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: 0x2::object::ID, arg2: &0x2::tx_context::TxContext) {
        check_owner<T0, T1>(arg0, arg2);
        if (0x2::vec_set::contains<0x2::object::ID>(&arg0.pools, &arg1)) {
            0x2::vec_set::remove<0x2::object::ID>(&mut arg0.pools, &arg1);
        };
        let v0 = PoolAllowed{
            vault   : 0x2::object::id<Vault<T0, T1>>(arg0),
            pool    : arg1,
            allowed : false,
        };
        0x2::event::emit<PoolAllowed>(v0);
    }

    fun emit_configured<T0, T1>(arg0: &Vault<T0, T1>) {
        let v0 = Configured{
            vault                : 0x2::object::id<Vault<T0, T1>>(arg0),
            version              : arg0.version,
            trader               : arg0.trader,
            max_base_in          : arg0.max_base_in,
            max_quote_in         : arg0.max_quote_in,
            window_ms            : arg0.window_ms,
            max_base_per_window  : arg0.max_base_per_window,
            max_quote_per_window : arg0.max_quote_per_window,
            last_seq             : arg0.last_seq,
            paused               : arg0.paused,
        };
        0x2::event::emit<Configured>(v0);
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

    public fun is_pool_allowed<T0, T1>(arg0: &Vault<T0, T1>, arg1: 0x2::object::ID) : bool {
        0x2::vec_set::contains<0x2::object::ID>(&arg0.pools, &arg1)
    }

    public fun last_book_seq<T0, T1>(arg0: &Vault<T0, T1>) : u64 {
        let v0 = BookSeqKey{dummy_field: false};
        if (0x2::dynamic_field::exists<BookSeqKey>(&arg0.id, v0)) {
            let v2 = BookSeqKey{dummy_field: false};
            *0x2::dynamic_field::borrow<BookSeqKey, u64>(&arg0.id, v2)
        } else {
            0
        }
    }

    public fun last_seq<T0, T1>(arg0: &Vault<T0, T1>) : u64 {
        arg0.last_seq
    }

    public fun magma<T0, T1>(arg0: &mut Sweep, arg1: &mut Vault<T0, T1>, arg2: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg3: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T1, T0>, arg4: bool, arg5: u128, arg6: u128, arg7: u64, arg8: &0x2::clock::Clock) {
        let v0 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::current_sqrt_price<T1, T0>(arg3);
        let v1 = amount_to_offer<T0, T1>(arg0, arg1, 0x2::object::id<0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T1, T0>>(arg3), arg4, v0, arg5, arg6, arg4, arg7);
        if (v1 == 0) {
            return
        };
        let (v2, v3, v4) = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::flash_swap<T1, T0>(arg2, arg3, arg4, true, v1, arg6, arg8);
        let v5 = v4;
        let v6 = v3;
        let v7 = v2;
        let v8 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::swap_pay_amount<T1, T0>(&v5);
        let v9 = if (arg4) {
            0x2::balance::value<T0>(&v6)
        } else {
            0x2::balance::value<T1>(&v7)
        };
        let (v10, v11) = take_payment<T0, T1>(arg1, arg4, v8);
        0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::repay_flash_swap<T1, T0>(arg2, arg3, v10, v11, v5);
        0x2::balance::join<T0>(&mut arg1.base, v6);
        0x2::balance::join<T1>(&mut arg1.quote, v7);
        record(arg0, 7, 0x2::object::id<0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T1, T0>>(arg3), arg4, v8, v9, v0, 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::current_sqrt_price<T1, T0>(arg3));
    }

    public fun migrate<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x2::tx_context::TxContext) {
        check_owner<T0, T1>(arg0, arg1);
        assert!(arg0.version < 1, 7);
        arg0.version = 1;
        emit_configured<T0, T1>(arg0);
    }

    public fun momentum<T0, T1>(arg0: &mut Sweep, arg1: &mut Vault<T0, T1>, arg2: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg3: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg4: bool, arg5: u128, arg6: u128, arg7: u64, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) {
        let v0 = !arg4;
        let v1 = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::sqrt_price<T0, T1>(arg2);
        let v2 = amount_to_offer<T0, T1>(arg0, arg1, 0x2::object::id<0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>>(arg2), v0, v1, arg5, arg6, arg4, arg7);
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

    public fun version<T0, T1>(arg0: &Vault<T0, T1>) : u64 {
        arg0.version
    }

    fun most_to_spend<T0, T1>(arg0: &Sweep, arg1: &Vault<T0, T1>, arg2: 0x2::object::ID, arg3: bool, arg4: u64) : u64 {
        check_version<T0, T1>(arg1);
        assert!(arg0.vault == 0x2::object::id<Vault<T0, T1>>(arg1), 2);
        assert!(0x2::vec_set::contains<0x2::object::ID>(&arg1.pools, &arg2), 6);
        if (!arg0.active) {
            return 0
        };
        let v0 = if (arg3) {
            0x1::u64::min(0x1::u64::min(0x1::u64::min(arg4, arg1.max_quote_in), 0x2::balance::value<T1>(&arg1.quote)), arg1.max_quote_per_window - 0x1::u64::min(arg1.max_quote_per_window, arg1.quote_spent))
        } else {
            0x1::u64::min(0x1::u64::min(0x1::u64::min(arg4, arg1.max_base_in), 0x2::balance::value<T0>(&arg1.base)), arg1.max_base_per_window - 0x1::u64::min(arg1.max_base_per_window, arg1.base_spent))
        };
        if (v0 < 10000) {
            0
        } else {
            v0
        }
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
        check_owner<T0, T1>(arg0, arg2);
        arg0.proposed_owner = 0x1::option::some<address>(arg1);
        let v0 = OwnerProposed{
            vault    : 0x2::object::id<Vault<T0, T1>>(arg0),
            owner    : arg0.owner,
            proposed : arg1,
        };
        0x2::event::emit<OwnerProposed>(v0);
    }

    public fun proposed_owner<T0, T1>(arg0: &Vault<T0, T1>) : 0x1::option::Option<address> {
        arg0.proposed_owner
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

    public fun reset_book_seq<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: u64, arg2: &0x2::tx_context::TxContext) {
        check_owner<T0, T1>(arg0, arg2);
        check_version<T0, T1>(arg0);
        set_last_book_seq<T0, T1>(arg0, arg1);
    }

    public fun reset_seq<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: u64, arg2: &0x2::tx_context::TxContext) {
        check_owner<T0, T1>(arg0, arg2);
        check_version<T0, T1>(arg0);
        arg0.last_seq = arg1;
        emit_configured<T0, T1>(arg0);
    }

    fun roll_window<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: u64) {
        if (arg1 - arg0.window_start_ms >= arg0.window_ms) {
            arg0.window_start_ms = arg1;
            arg0.base_spent = 0;
            arg0.quote_spent = 0;
        };
    }

    public fun set_caps<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: u64, arg2: u64, arg3: &0x2::tx_context::TxContext) {
        check_owner<T0, T1>(arg0, arg3);
        check_version<T0, T1>(arg0);
        arg0.max_base_in = arg1;
        arg0.max_quote_in = arg2;
        emit_configured<T0, T1>(arg0);
    }

    fun set_last_book_seq<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: u64) {
        let v0 = BookSeqKey{dummy_field: false};
        if (0x2::dynamic_field::exists<BookSeqKey>(&arg0.id, v0)) {
            let v1 = BookSeqKey{dummy_field: false};
            *0x2::dynamic_field::borrow_mut<BookSeqKey, u64>(&mut arg0.id, v1) = arg1;
        } else {
            let v2 = BookSeqKey{dummy_field: false};
            0x2::dynamic_field::add<BookSeqKey, u64>(&mut arg0.id, v2, arg1);
        };
    }

    public fun set_paused<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: bool, arg2: &0x2::tx_context::TxContext) {
        check_owner<T0, T1>(arg0, arg2);
        arg0.paused = arg1;
        emit_configured<T0, T1>(arg0);
    }

    public fun set_trader<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: address, arg2: &0x2::tx_context::TxContext) {
        check_owner<T0, T1>(arg0, arg2);
        check_version<T0, T1>(arg0);
        arg0.trader = arg1;
        emit_configured<T0, T1>(arg0);
    }

    public fun set_window<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: u64, arg2: u64, arg3: u64, arg4: &0x2::tx_context::TxContext) {
        check_owner<T0, T1>(arg0, arg4);
        check_version<T0, T1>(arg0);
        arg0.window_ms = arg1;
        arg0.max_base_per_window = arg2;
        arg0.max_quote_per_window = arg3;
        arg0.window_start_ms = 0;
        arg0.base_spent = 0;
        arg0.quote_spent = 0;
        emit_configured<T0, T1>(arg0);
    }

    public fun spent<T0, T1>(arg0: &Vault<T0, T1>) : (u64, u64) {
        (arg0.base_spent, arg0.quote_spent)
    }

    public fun suidex<T0, T1>(arg0: &mut Sweep, arg1: &mut Vault<T0, T1>, arg2: &mut 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg3: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::version::Version, arg4: bool, arg5: u128, arg6: u128, arg7: u64, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) {
        let v0 = !arg4;
        let v1 = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::sqrt_price<T0, T1>(arg2);
        let v2 = amount_to_offer<T0, T1>(arg0, arg1, 0x2::object::id<0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>>(arg2), v0, v1, arg5, arg6, arg4, arg7);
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

    fun take_from_book<T0, T1>(arg0: &mut Sweep, arg1: &mut Vault<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg3: bool, arg4: u64, arg5: u64, arg6: bool, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        let v0 = most_to_spend<T0, T1>(arg0, arg1, 0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>>(arg2), arg3, arg5);
        let v1 = if (v0 == 0) {
            true
        } else if (arg4 < 1) {
            true
        } else {
            arg4 > 9223372036854775807
        };
        if (v1) {
            return
        };
        let (v2, v3) = if (arg3) {
            (1, arg4)
        } else {
            (arg4, 9223372036854775807)
        };
        let (v4, v5) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_level2_range<T0, T1>(arg2, v2, v3, !arg3, arg7);
        let v6 = v5;
        let v7 = v4;
        let v8 = book_offer(&v7, &v6, arg3, v0);
        if (v8 < 10000) {
            return
        };
        let (v9, v10) = if (arg3) {
            let v10 = 0x2::coin::from_balance<T1>(0x2::balance::split<T1>(&mut arg1.quote, v8), arg8);
            (0x2::coin::zero<T0>(arg8), v10)
        } else {
            let v9 = 0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg1.base, v8), arg8);
            (v9, 0x2::coin::zero<T1>(arg8))
        };
        let v11 = if (arg6 && deep_value<T0, T1>(arg1) > 0) {
            deep_fee<T0, T1>(arg2, arg3, v8, *0x1::vector::borrow<u64>(&v7, 0))
        } else {
            0
        };
        let v12 = deep_to_offer(v11, deep_value<T0, T1>(arg1));
        let v13 = if (v12 > 0) {
            let v14 = deep_mut<T0, T1>(arg1);
            0x2::coin::from_balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(0x2::balance::split<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v14, v12), arg8)
        } else {
            0x2::coin::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg8)
        };
        let (v15, v16, v17) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::swap_exact_quantity<T0, T1>(arg2, v9, v10, v13, 0, arg7, arg8);
        let v18 = v17;
        let v19 = v16;
        let v20 = v15;
        let v21 = 0x2::coin::value<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(&v18);
        if (v21 > 0) {
            let v22 = deep_mut<T0, T1>(arg1);
            0x2::balance::join<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v22, 0x2::coin::into_balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v18));
        } else {
            0x2::coin::destroy_zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v18);
        };
        let (v23, v24) = if (arg3) {
            (0x2::coin::value<T0>(&v20), 0x2::coin::value<T1>(&v19))
        } else {
            (0x2::coin::value<T1>(&v19), 0x2::coin::value<T0>(&v20))
        };
        0x2::balance::join<T0>(&mut arg1.base, 0x2::coin::into_balance<T0>(v20));
        0x2::balance::join<T1>(&mut arg1.quote, 0x2::coin::into_balance<T1>(v19));
        let v25 = v8 - v24;
        if (v25 == 0) {
            return
        };
        count_spent<T0, T1>(arg1, arg3, v25);
        if (v12 > v21) {
            let v26 = DeepPaid{
                vault    : 0x2::object::id<Vault<T0, T1>>(arg1),
                seq      : arg0.seq,
                pool     : 0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>>(arg2),
                expected : v11,
                amount   : v12 - v21,
            };
            0x2::event::emit<DeepPaid>(v26);
        };
        record(arg0, 6, 0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>>(arg2), arg3, v25, v23, (*0x1::vector::borrow<u64>(&v7, 0) as u128), (arg4 as u128));
    }

    fun take_payment<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: bool, arg2: u64) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T0>) {
        count_spent<T0, T1>(arg0, arg1, arg2);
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
        let v2 = amount_to_offer<T0, T1>(arg0, arg1, 0x2::object::id<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>>(arg2), v0, v1, arg5, arg6, arg4, arg7);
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

    public fun turbos_quote_first<T0, T1, T2>(arg0: &mut Sweep, arg1: &mut Vault<T0, T1>, arg2: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T1, T0, T2>, arg3: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg4: bool, arg5: u128, arg6: u128, arg7: u64, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_sqrt_price<T1, T0, T2>(arg2);
        let v1 = amount_to_offer<T0, T1>(arg0, arg1, 0x2::object::id<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T1, T0, T2>>(arg2), arg4, v0, arg5, arg6, arg4, arg7);
        if (v1 == 0) {
            return
        };
        let (v2, v3, v4) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::flash_swap<T1, T0, T2>(arg2, 0x2::tx_context::sender(arg9), arg4, (v1 as u128), true, arg6, arg8, arg3, arg9);
        let v5 = v4;
        let v6 = v3;
        let v7 = v2;
        let (_, _, v10) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_flash_swap_receipt_info<T1, T0>(&v5);
        let v11 = if (arg4) {
            0x2::coin::value<T0>(&v6)
        } else {
            0x2::coin::value<T1>(&v7)
        };
        let (v12, v13) = take_payment<T0, T1>(arg1, arg4, v10);
        0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::repay_flash_swap<T1, T0, T2>(arg2, 0x2::coin::from_balance<T1>(v12, arg9), 0x2::coin::from_balance<T0>(v13, arg9), v5, arg3);
        0x2::balance::join<T0>(&mut arg1.base, 0x2::coin::into_balance<T0>(v6));
        0x2::balance::join<T1>(&mut arg1.quote, 0x2::coin::into_balance<T1>(v7));
        record(arg0, 5, 0x2::object::id<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T1, T0, T2>>(arg2), arg4, v10, v11, v0, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_sqrt_price<T1, T0, T2>(arg2));
    }

    public fun withdraw<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: u64, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>) {
        check_owner<T0, T1>(arg0, arg3);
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

    public fun withdraw_deep<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP> {
        check_owner<T0, T1>(arg0, arg2);
        let v0 = DeepMoved{
            vault   : 0x2::object::id<Vault<T0, T1>>(arg0),
            deposit : false,
            amount  : arg1,
        };
        0x2::event::emit<DeepMoved>(v0);
        0x2::coin::from_balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(0x2::balance::split<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(deep_mut<T0, T1>(arg0), arg1), arg2)
    }

    // decompiled from Move bytecode v7
}

