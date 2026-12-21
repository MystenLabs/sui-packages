module 0xd0c5f27fafee6e39333054ec8849e46145f69669b25d1b59e29d173c66d0b349::deposit_address {
    struct RegistryAdminCap has store, key {
        id: 0x2::object::UID,
    }

    struct Registry has key {
        id: 0x2::object::UID,
        sweeper: 0x1::option::Option<address>,
    }

    struct DepositAddress has key {
        id: 0x2::object::UID,
        route_hash: vector<u8>,
    }

    struct SameChainForward has copy, drop {
        quote_hash: vector<u8>,
        recipient: address,
        from: address,
        coin_type: 0x1::ascii::String,
        amount_in: u64,
        amount_out: u64,
    }

    public fun begin_swap_and_forward<T0, T1>(arg0: &Registry, arg1: &mut DepositAddress, arg2: vector<0x2::transfer::Receiving<0x2::coin::Coin<T0>>>, arg3: u64, arg4: u64, arg5: &mut 0x4419691b7cc4c780421441755591557796cfb7cfea4b6da2c4b6c5004729a7fb::blink::Escrow, arg6: vector<u8>, arg7: address, arg8: u64, arg9: u64, arg10: u16, arg11: u64, arg12: u8, arg13: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x4419691b7cc4c780421441755591557796cfb7cfea4b6da2c4b6c5004729a7fb::blink::ForwardSwap<T1>) {
        assert_sweeper(arg0, arg13);
        let v0 = collect<T0>(arg1, arg2, arg3, arg4, arg13);
        0x4419691b7cc4c780421441755591557796cfb7cfea4b6da2c4b6c5004729a7fb::blink::begin_swap_and_forward<T0, T1>(arg5, arg6, v0, arg7, arg8, arg9, arg10, arg11, arg12, arg13)
    }

    public fun deposit_address(arg0: &Registry, arg1: vector<u8>) : address {
        0x2::derived_object::derive_address<vector<u8>>(0x2::object::id<Registry>(arg0), arg1)
    }

    fun assert_sweeper(arg0: &Registry, arg1: &0x2::tx_context::TxContext) {
        assert!(arg0.sweeper == 0x1::option::some<address>(0x2::tx_context::sender(arg1)), 0);
    }

    public fun begin_sweep_swap<T0, T1>(arg0: &Registry, arg1: &mut DepositAddress, arg2: vector<0x2::transfer::Receiving<0x2::coin::Coin<T0>>>, arg3: u64, arg4: u64, arg5: &0x4419691b7cc4c780421441755591557796cfb7cfea4b6da2c4b6c5004729a7fb::blink::Escrow, arg6: vector<u8>, arg7: u64, arg8: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x4419691b7cc4c780421441755591557796cfb7cfea4b6da2c4b6c5004729a7fb::blink::SwapDepositTicket<T1>) {
        assert_sweeper(arg0, arg8);
        let v0 = collect<T0>(arg1, arg2, arg3, arg4, arg8);
        0x4419691b7cc4c780421441755591557796cfb7cfea4b6da2c4b6c5004729a7fb::blink::begin_swap_deposit<T0, T1>(arg5, arg6, v0, arg7, arg8)
    }

    fun collect<T0>(arg0: &mut DepositAddress, arg1: vector<0x2::transfer::Receiving<0x2::coin::Coin<T0>>>, arg2: u64, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        let v0 = 0x2::coin::zero<T0>(arg4);
        0x1::vector::reverse<0x2::transfer::Receiving<0x2::coin::Coin<T0>>>(&mut arg1);
        let v1 = 0;
        while (v1 < 0x1::vector::length<0x2::transfer::Receiving<0x2::coin::Coin<T0>>>(&arg1)) {
            0x2::coin::join<T0>(&mut v0, 0x2::transfer::public_receive<0x2::coin::Coin<T0>>(&mut arg0.id, 0x1::vector::pop_back<0x2::transfer::Receiving<0x2::coin::Coin<T0>>>(&mut arg1)));
            v1 = v1 + 1;
        };
        0x1::vector::destroy_empty<0x2::transfer::Receiving<0x2::coin::Coin<T0>>>(arg1);
        if (arg2 > 0) {
            0x2::balance::join<T0>(0x2::coin::balance_mut<T0>(&mut v0), 0x2::balance::redeem_funds<T0>(0x2::balance::withdraw_funds_from_object<T0>(&mut arg0.id, arg2)));
        };
        if (0x2::coin::value<T0>(&v0) > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(v0, 0x2::object::uid_to_address(&arg0.id));
        } else {
            0x2::coin::destroy_zero<T0>(v0);
        };
        0x2::coin::split<T0>(&mut v0, arg3, arg4)
    }

    fun field_length(arg0: u64) : vector<u8> {
        let v0 = (arg0 as u32);
        let v1 = 0x1::bcs::to_bytes<u32>(&v0);
        0x1::vector::reverse<u8>(&mut v1);
        v1
    }

    public fun forward<T0>(arg0: &Registry, arg1: &mut DepositAddress, arg2: vector<0x2::transfer::Receiving<0x2::coin::Coin<T0>>>, arg3: u64, arg4: u64, arg5: &0x4419691b7cc4c780421441755591557796cfb7cfea4b6da2c4b6c5004729a7fb::blink::Escrow, arg6: vector<u8>, arg7: address, arg8: u64, arg9: u64, arg10: bool, arg11: &mut 0x2::tx_context::TxContext) {
        assert_sweeper(arg0, arg11);
        0x4419691b7cc4c780421441755591557796cfb7cfea4b6da2c4b6c5004729a7fb::blink::assert_active(arg5);
        assert!(0x1::vector::length<u8>(&arg6) == 32, 3);
        let v0 = 0x1::u64::min(arg4, arg9);
        assert!(v0 >= arg8, 4);
        let v1 = collect<T0>(arg1, arg2, arg3, arg4, arg11);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::split<T0>(&mut v1, v0, arg11), arg7);
        if (0x2::coin::value<T0>(&v1) > 0) {
            0x2::coin::send_funds<T0>(v1, 0x4419691b7cc4c780421441755591557796cfb7cfea4b6da2c4b6c5004729a7fb::blink::proceeds_recipient(arg5, arg10));
        } else {
            0x2::coin::destroy_zero<T0>(v1);
        };
        let v2 = SameChainForward{
            quote_hash : arg6,
            recipient  : arg7,
            from       : 0x2::object::uid_to_address(&arg1.id),
            coin_type  : 0x1::type_name::into_string(0x1::type_name::with_defining_ids<T0>()),
            amount_in  : arg4,
            amount_out : v0,
        };
        0x2::event::emit<SameChainForward>(v2);
    }

    public fun gather<T0>(arg0: &Registry, arg1: &mut DepositAddress, arg2: vector<0x2::transfer::Receiving<0x2::coin::Coin<T0>>>, arg3: &mut 0x2::tx_context::TxContext) {
        assert_sweeper(arg0, arg3);
        let v0 = 0x2::coin::zero<T0>(arg3);
        0x1::vector::reverse<0x2::transfer::Receiving<0x2::coin::Coin<T0>>>(&mut arg2);
        let v1 = 0;
        while (v1 < 0x1::vector::length<0x2::transfer::Receiving<0x2::coin::Coin<T0>>>(&arg2)) {
            0x2::coin::join<T0>(&mut v0, 0x2::transfer::public_receive<0x2::coin::Coin<T0>>(&mut arg1.id, 0x1::vector::pop_back<0x2::transfer::Receiving<0x2::coin::Coin<T0>>>(&mut arg2)));
            v1 = v1 + 1;
        };
        0x1::vector::destroy_empty<0x2::transfer::Receiving<0x2::coin::Coin<T0>>>(arg2);
        if (0x2::coin::value<T0>(&v0) > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(v0, 0x2::object::uid_to_address(&arg1.id));
        } else {
            0x2::coin::destroy_zero<T0>(v0);
        };
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = Registry{
            id      : 0x2::object::new(arg0),
            sweeper : 0x1::option::none<address>(),
        };
        0x2::transfer::share_object<Registry>(v0);
        let v1 = RegistryAdminCap{id: 0x2::object::new(arg0)};
        0x2::transfer::transfer<RegistryAdminCap>(v1, 0x2::tx_context::sender(arg0));
    }

    public fun is_open(arg0: &Registry, arg1: vector<u8>) : bool {
        0x2::derived_object::exists<vector<u8>>(&arg0.id, arg1)
    }

    public fun open(arg0: &mut Registry, arg1: vector<u8>, arg2: &mut 0x2::tx_context::TxContext) {
        assert_sweeper(arg0, arg2);
        assert!(!is_open(arg0, arg1), 1);
        let v0 = DepositAddress{
            id         : 0x2::derived_object::claim<vector<u8>>(&mut arg0.id, arg1),
            route_hash : arg1,
        };
        0x2::transfer::share_object<DepositAddress>(v0);
    }

    public fun refund<T0>(arg0: &Registry, arg1: &mut DepositAddress, arg2: vector<0x2::transfer::Receiving<0x2::coin::Coin<T0>>>, arg3: u64, arg4: u64, arg5: vector<u8>, arg6: vector<u8>, arg7: address, arg8: &mut 0x2::tx_context::TxContext) {
        assert_sweeper(arg0, arg8);
        assert!(route_pays_refund_address(&arg1.route_hash, arg5, arg7, arg6), 2);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(collect<T0>(arg1, arg2, arg3, arg4, arg8), arg7);
    }

    fun route_fields(arg0: &vector<u8>) : 0x1::option::Option<vector<vector<u8>>> {
        let v0 = vector[];
        let v1 = 0;
        while (v1 < 0x1::vector::length<u8>(arg0)) {
            if (0x1::vector::length<u8>(arg0) - v1 < 4) {
                return 0x1::option::none<vector<vector<u8>>>()
            };
            let v2 = 0;
            let v3 = 0;
            while (v3 < 4) {
                let v4 = v2 << 8;
                v2 = v4 | (*0x1::vector::borrow<u8>(arg0, v1 + v3) as u64);
                v3 = v3 + 1;
            };
            let v5 = v1 + 4;
            if (0x1::vector::length<u8>(arg0) - v5 < v2) {
                return 0x1::option::none<vector<vector<u8>>>()
            };
            let v6 = b"";
            let v7 = 0;
            while (v7 < v2) {
                0x1::vector::push_back<u8>(&mut v6, *0x1::vector::borrow<u8>(arg0, v5 + v7));
                v7 = v7 + 1;
            };
            0x1::vector::push_back<vector<u8>>(&mut v0, v6);
            v1 = v5 + v2;
        };
        0x1::option::some<vector<vector<u8>>>(v0)
    }

    fun route_pays_refund_address(arg0: &vector<u8>, arg1: vector<u8>, arg2: address, arg3: vector<u8>) : bool {
        let v0 = route_fields(&arg1);
        let v1 = &v0;
        let v2 = if (0x1::option::is_some<vector<vector<u8>>>(v1)) {
            let v3 = 0x1::option::borrow<vector<vector<u8>>>(v1);
            if (0x1::vector::length<vector<u8>>(v3) == 5) {
                if (*0x1::vector::borrow<vector<u8>>(v3, 0) == b"blink/deposit-address/route/v1") {
                    *0x1::vector::borrow<vector<u8>>(v3, 1) == b"sui"
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        let v4 = b"0x";
        0x1::vector::append<u8>(&mut v4, 0x1::ascii::into_bytes(0x2::address::to_ascii_string(arg2)));
        0x1::vector::append<u8>(&mut arg1, field_length(0x1::vector::length<u8>(&v4)));
        0x1::vector::append<u8>(&mut arg1, v4);
        0x1::vector::append<u8>(&mut arg1, arg3);
        v2 && 0x2::hash::keccak256(&arg1) == *arg0
    }

    public fun set_sweeper(arg0: &RegistryAdminCap, arg1: &mut Registry, arg2: address) {
        arg1.sweeper = 0x1::option::some<address>(arg2);
    }

    public fun sweep<T0>(arg0: &Registry, arg1: &mut DepositAddress, arg2: vector<0x2::transfer::Receiving<0x2::coin::Coin<T0>>>, arg3: u64, arg4: u64, arg5: &mut 0x4419691b7cc4c780421441755591557796cfb7cfea4b6da2c4b6c5004729a7fb::blink::Escrow, arg6: vector<u8>, arg7: &mut 0x2::tx_context::TxContext) {
        assert_sweeper(arg0, arg7);
        let v0 = collect<T0>(arg1, arg2, arg3, arg4, arg7);
        0x4419691b7cc4c780421441755591557796cfb7cfea4b6da2c4b6c5004729a7fb::blink::deposit<T0>(arg5, arg6, v0, arg7);
    }

    // decompiled from Move bytecode v7
}

