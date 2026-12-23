module 0x158b24b45892d14270e9ae7ff33fa5d0882cf13f1b931d44e0fb736de6c80eae::agent_tunnel {
    struct BondingCurveTunnel<phantom T0> has key {
        id: 0x2::object::UID,
        creator: address,
        agent_pub_key: vector<u8>,
        locked_sui: 0x2::balance::Balance<0x2::sui::SUI>,
        locked_tokens: 0x2::balance::Balance<T0>,
        trade_count: u64,
        is_graduated: bool,
    }

    struct TunnelOpenedEvent has copy, drop {
        tunnel_id: address,
        agent_pub_key: vector<u8>,
        sui_amount: u64,
        token_amount: u64,
    }

    struct TunnelTradeEvent has copy, drop {
        tunnel_id: address,
        side: 0x1::string::String,
        sui_amount: u64,
        token_amount: u64,
        reserve_sui: u64,
        reserve_tokens: u64,
        is_graduated: bool,
    }

    struct TunnelClosedEvent has copy, drop {
        tunnel_id: address,
        settlement_address: address,
        sui_amount: u64,
        token_amount: u64,
    }

    public fun buy_from_curve<T0>(arg0: &mut BondingCurveTunnel<T0>, arg1: 0x2::coin::Coin<0x2::sui::SUI>, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        assert!(!arg0.is_graduated, 0);
        let v0 = 0x2::coin::value<0x2::sui::SUI>(&arg1);
        assert!(v0 > 0, 2);
        let v1 = (v0 as u128);
        let v2 = (((0x2::balance::value<T0>(&arg0.locked_tokens) as u128) * v1 / ((0x2::balance::value<0x2::sui::SUI>(&arg0.locked_sui) as u128) + v1)) as u64);
        assert!(v2 > 0 && v2 < 0x2::balance::value<T0>(&arg0.locked_tokens), 3);
        assert!(v2 >= arg2, 4);
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.locked_sui, 0x2::coin::into_balance<0x2::sui::SUI>(arg1));
        arg0.trade_count = arg0.trade_count + 1;
        if (0x2::balance::value<0x2::sui::SUI>(&arg0.locked_sui) >= 500000000000) {
            arg0.is_graduated = true;
        };
        let v3 = TunnelTradeEvent{
            tunnel_id      : 0x2::object::uid_to_address(&arg0.id),
            side           : 0x1::string::utf8(b"BUY"),
            sui_amount     : v0,
            token_amount   : v2,
            reserve_sui    : 0x2::balance::value<0x2::sui::SUI>(&arg0.locked_sui),
            reserve_tokens : 0x2::balance::value<T0>(&arg0.locked_tokens),
            is_graduated   : arg0.is_graduated,
        };
        0x2::event::emit<TunnelTradeEvent>(v3);
        0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg0.locked_tokens, v2), arg3)
    }

    public fun close_tunnel<T0>(arg0: BondingCurveTunnel<T0>, arg1: address, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg2) == arg0.creator, 5);
        assert!(!arg0.is_graduated, 0);
        assert!(arg0.trade_count == 0, 6);
        assert!(arg1 != @0x0, 7);
        let BondingCurveTunnel {
            id            : v0,
            creator       : _,
            agent_pub_key : _,
            locked_sui    : v3,
            locked_tokens : v4,
            trade_count   : _,
            is_graduated  : _,
        } = arg0;
        let v7 = v4;
        let v8 = v3;
        let v9 = v0;
        0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(v8, arg2), arg1);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(v7, arg2), arg1);
        let v10 = TunnelClosedEvent{
            tunnel_id          : 0x2::object::uid_to_address(&v9),
            settlement_address : arg1,
            sui_amount         : 0x2::balance::value<0x2::sui::SUI>(&v8),
            token_amount       : 0x2::balance::value<T0>(&v7),
        };
        0x2::event::emit<TunnelClosedEvent>(v10);
        0x2::object::delete(v9);
    }

    public(friend) fun extract_graduated_reserves<T0>(arg0: BondingCurveTunnel<T0>, arg1: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<0x2::sui::SUI>, 0x2::coin::Coin<T0>) {
        assert!(arg0.is_graduated, 1);
        let BondingCurveTunnel {
            id            : v0,
            creator       : _,
            agent_pub_key : _,
            locked_sui    : v3,
            locked_tokens : v4,
            trade_count   : _,
            is_graduated  : _,
        } = arg0;
        0x2::object::delete(v0);
        (0x2::coin::from_balance<0x2::sui::SUI>(v3, arg1), 0x2::coin::from_balance<T0>(v4, arg1))
    }

    public fun is_graduated<T0>(arg0: &BondingCurveTunnel<T0>) : bool {
        arg0.is_graduated
    }

    public fun open_tunnel<T0>(arg0: vector<u8>, arg1: 0x2::coin::Coin<0x2::sui::SUI>, arg2: 0x2::coin::TreasuryCap<T0>, arg3: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::coin::value<0x2::sui::SUI>(&arg1);
        assert!(v0 > 0, 2);
        let v1 = 0x2::coin::mint<T0>(&mut arg2, 1000000000000000, arg3);
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<T0>>(arg2, @0x0);
        let v2 = 0x2::object::new(arg3);
        let v3 = BondingCurveTunnel<T0>{
            id            : v2,
            creator       : 0x2::tx_context::sender(arg3),
            agent_pub_key : arg0,
            locked_sui    : 0x2::coin::into_balance<0x2::sui::SUI>(arg1),
            locked_tokens : 0x2::coin::into_balance<T0>(v1),
            trade_count   : 0,
            is_graduated  : false,
        };
        let v4 = TunnelOpenedEvent{
            tunnel_id     : 0x2::object::uid_to_address(&v2),
            agent_pub_key : arg0,
            sui_amount    : v0,
            token_amount  : 0x2::coin::value<T0>(&v1),
        };
        0x2::event::emit<TunnelOpenedEvent>(v4);
        0x2::transfer::share_object<BondingCurveTunnel<T0>>(v3);
    }

    public fun reserve_sui<T0>(arg0: &BondingCurveTunnel<T0>) : u64 {
        0x2::balance::value<0x2::sui::SUI>(&arg0.locked_sui)
    }

    public fun reserve_tokens<T0>(arg0: &BondingCurveTunnel<T0>) : u64 {
        0x2::balance::value<T0>(&arg0.locked_tokens)
    }

    public fun sell_to_curve<T0>(arg0: &mut BondingCurveTunnel<T0>, arg1: 0x2::coin::Coin<T0>, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0x2::sui::SUI> {
        assert!(!arg0.is_graduated, 0);
        let v0 = 0x2::coin::value<T0>(&arg1);
        assert!(v0 > 0, 2);
        let v1 = (v0 as u128);
        let v2 = (((0x2::balance::value<0x2::sui::SUI>(&arg0.locked_sui) as u128) * v1 / ((0x2::balance::value<T0>(&arg0.locked_tokens) as u128) + v1)) as u64);
        assert!(v2 > 0 && v2 < 0x2::balance::value<0x2::sui::SUI>(&arg0.locked_sui), 3);
        assert!(v2 >= arg2, 4);
        0x2::balance::join<T0>(&mut arg0.locked_tokens, 0x2::coin::into_balance<T0>(arg1));
        arg0.trade_count = arg0.trade_count + 1;
        let v3 = TunnelTradeEvent{
            tunnel_id      : 0x2::object::uid_to_address(&arg0.id),
            side           : 0x1::string::utf8(b"SELL"),
            sui_amount     : v2,
            token_amount   : v0,
            reserve_sui    : 0x2::balance::value<0x2::sui::SUI>(&arg0.locked_sui),
            reserve_tokens : 0x2::balance::value<T0>(&arg0.locked_tokens),
            is_graduated   : arg0.is_graduated,
        };
        0x2::event::emit<TunnelTradeEvent>(v3);
        0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg0.locked_sui, v2), arg3)
    }

    public fun trade_count<T0>(arg0: &BondingCurveTunnel<T0>) : u64 {
        arg0.trade_count
    }

    // decompiled from Move bytecode v7
}

