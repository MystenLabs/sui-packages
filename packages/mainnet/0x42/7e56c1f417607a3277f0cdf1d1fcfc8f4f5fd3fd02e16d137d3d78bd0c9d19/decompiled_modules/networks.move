module 0x427e56c1f417607a3277f0cdf1d1fcfc8f4f5fd3fd02e16d137d3d78bd0c9d19::networks {
    struct Network has copy, drop, store {
        eid: u32,
        addr_kind: u8,
        cctp_domain: 0x1::option::Option<u32>,
        cctp_token_messenger: 0x1::option::Option<address>,
        receiver: 0x1::option::Option<address>,
        return_sender: 0x1::option::Option<address>,
        compose_gas: u128,
        cctp_mint_recipient: 0x1::option::Option<address>,
        return_compose_from: 0x1::option::Option<address>,
        compose_value: u128,
        enabled: bool,
        enabled_at_ms: u64,
        ever_enabled: bool,
    }

    struct Networks has store {
        rows: 0x2::vec_map::VecMap<u32, Network>,
        domains: 0x2::vec_map::VecMap<u32, u32>,
    }

    struct NetworkAdded has copy, drop {
        eid: u32,
        addr_kind: u8,
        cctp_domain: 0x1::option::Option<u32>,
        cctp_token_messenger: 0x1::option::Option<address>,
        compose_gas: u128,
    }

    struct NetworkCctpSet has copy, drop {
        eid: u32,
        cctp_domain: 0x1::option::Option<u32>,
        cctp_token_messenger: 0x1::option::Option<address>,
    }

    struct NetworkEnabledSet has copy, drop {
        eid: u32,
        enabled: bool,
    }

    struct ReceiverSet has copy, drop {
        eid: u32,
        receiver: address,
    }

    struct ReturnSenderSet has copy, drop {
        eid: u32,
        sender: address,
    }

    struct ComposeGasSet has copy, drop {
        eid: u32,
        gas: u128,
    }

    struct MintRecipientSet has copy, drop {
        eid: u32,
        recipient: address,
    }

    struct ReturnComposeFromSet has copy, drop {
        eid: u32,
        from: address,
    }

    struct ComposeValueSet has copy, drop {
        eid: u32,
        value: u128,
    }

    struct NetworkAddrKindSet has copy, drop {
        eid: u32,
        addr_kind: u8,
    }

    public fun borrow(arg0: &Networks, arg1: u32) : &Network {
        let v0 = 0x2::vec_map::get_idx_opt<u32, Network>(&arg0.rows, &arg1);
        assert!(0x1::option::is_some<u64>(&v0), 0);
        let (_, v2) = 0x2::vec_map::get_entry_by_idx<u32, Network>(&arg0.rows, 0x1::option::destroy_some<u64>(v0));
        v2
    }

    public fun contains(arg0: &Networks, arg1: u32) : bool {
        0x2::vec_map::contains<u32, Network>(&arg0.rows, &arg1)
    }

    public fun get(arg0: &Networks, arg1: u32) : 0x1::option::Option<Network> {
        if (0x2::vec_map::contains<u32, Network>(&arg0.rows, &arg1)) {
            0x1::option::some<Network>(*0x2::vec_map::get<u32, Network>(&arg0.rows, &arg1))
        } else {
            0x1::option::none<Network>()
        }
    }

    public(friend) fun add(arg0: &mut Networks, arg1: u32, arg2: u8, arg3: 0x1::option::Option<u32>, arg4: 0x1::option::Option<address>, arg5: u128) {
        let v0 = if (arg1 != 0) {
            if (arg1 != 30378) {
                arg1 != 40378
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 5);
        assert!(!0x2::vec_map::contains<u32, Network>(&arg0.rows, &arg1), 1);
        assert!(arg2 <= 2, 2);
        assert!(arg5 <= max_compose_gas(arg2), 9);
        let v1 = Network{
            eid                  : arg1,
            addr_kind            : arg2,
            cctp_domain          : 0x1::option::none<u32>(),
            cctp_token_messenger : 0x1::option::none<address>(),
            receiver             : 0x1::option::none<address>(),
            return_sender        : 0x1::option::none<address>(),
            compose_gas          : arg5,
            cctp_mint_recipient  : 0x1::option::none<address>(),
            return_compose_from  : 0x1::option::none<address>(),
            compose_value        : 0,
            enabled              : false,
            enabled_at_ms        : 0,
            ever_enabled         : false,
        };
        0x2::vec_map::insert<u32, Network>(&mut arg0.rows, arg1, v1);
        put_cctp(arg0, arg1, arg3, arg4);
        let v2 = NetworkAdded{
            eid                  : arg1,
            addr_kind            : arg2,
            cctp_domain          : arg3,
            cctp_token_messenger : arg4,
            compose_gas          : arg5,
        };
        0x2::event::emit<NetworkAdded>(v2);
    }

    public fun addr_bytes32() : u8 {
        2
    }

    public fun addr_evm() : u8 {
        0
    }

    public fun addr_kind(arg0: &Network) : u8 {
        arg0.addr_kind
    }

    public fun addr_starknet() : u8 {
        1
    }

    public(friend) fun binds_token_leg(arg0: &Networks, arg1: u32) : bool {
        0x2::vec_map::contains<u32, Network>(&arg0.rows, &arg1) && 0x1::option::is_some<address>(&0x2::vec_map::get<u32, Network>(&arg0.rows, &arg1).return_compose_from)
    }

    public fun cctp_domain(arg0: &Network) : 0x1::option::Option<u32> {
        arg0.cctp_domain
    }

    public fun cctp_mint_recipient(arg0: &Network) : 0x1::option::Option<address> {
        arg0.cctp_mint_recipient
    }

    public fun cctp_token_messenger(arg0: &Network) : 0x1::option::Option<address> {
        arg0.cctp_token_messenger
    }

    public fun compose_gas(arg0: &Network) : u128 {
        arg0.compose_gas
    }

    public(friend) fun compose_sender_of(arg0: &Networks, arg1: u32) : address {
        let v0 = borrow(arg0, arg1);
        if (0x1::option::is_some<address>(&v0.return_compose_from)) {
            *0x1::option::borrow<address>(&v0.return_compose_from)
        } else {
            return_sender_of(arg0, arg1)
        }
    }

    public fun compose_value(arg0: &Network) : u128 {
        arg0.compose_value
    }

    public fun eid(arg0: &Network) : u32 {
        arg0.eid
    }

    public fun eid_of_domain(arg0: &Networks, arg1: u32) : 0x1::option::Option<u32> {
        if (0x2::vec_map::contains<u32, u32>(&arg0.domains, &arg1)) {
            0x1::option::some<u32>(*0x2::vec_map::get<u32, u32>(&arg0.domains, &arg1))
        } else {
            0x1::option::none<u32>()
        }
    }

    public fun eids(arg0: &Networks) : vector<u32> {
        0x2::vec_map::keys<u32, Network>(&arg0.rows)
    }

    public fun enabled_at_ms(arg0: &Network) : u64 {
        arg0.enabled_at_ms
    }

    public fun ever_enabled(arg0: &Network) : bool {
        arg0.ever_enabled
    }

    public fun has_cctp(arg0: &Network) : bool {
        0x1::option::is_some<u32>(&arg0.cctp_domain)
    }

    public(friend) fun is_compose_source_any(arg0: &Networks, arg1: u32, arg2: address) : bool {
        if (!0x2::vec_map::contains<u32, Network>(&arg0.rows, &arg1)) {
            return false
        };
        let v0 = 0x2::vec_map::get<u32, Network>(&arg0.rows, &arg1);
        if (0x1::option::is_none<u32>(&v0.cctp_domain) || 0x1::option::is_none<address>(&v0.return_sender)) {
            return false
        };
        0x1::option::is_some<address>(&v0.return_compose_from) && *0x1::option::borrow<address>(&v0.return_compose_from) == arg2 || *0x1::option::borrow<address>(&v0.return_sender) == arg2
    }

    public fun is_enabled(arg0: &Network) : bool {
        arg0.enabled
    }

    public(friend) fun is_enabled_eid(arg0: &Networks, arg1: u32) : bool {
        0x2::vec_map::contains<u32, Network>(&arg0.rows, &arg1) && 0x2::vec_map::get<u32, Network>(&arg0.rows, &arg1).enabled
    }

    public(friend) fun is_return_source_any(arg0: &Networks, arg1: u32, arg2: address) : bool {
        if (!0x2::vec_map::contains<u32, Network>(&arg0.rows, &arg1)) {
            return false
        };
        let v0 = 0x2::vec_map::get<u32, Network>(&arg0.rows, &arg1);
        0x1::option::is_some<u32>(&v0.cctp_domain) && v0.return_sender == 0x1::option::some<address>(arg2)
    }

    public fun is_valid_address(arg0: u8, arg1: address) : bool {
        let v0 = 0x2::address::to_u256(arg1);
        if (v0 == 0) {
            return false
        };
        arg0 == 0 && v0 < 1461501637330902918203684832716283019655932542976 || arg0 == 1 && v0 < 3618502788666131106986593281521497120414687020801267626233049500247285301248 || arg0 == 2
    }

    public(friend) fun liquidity_destination(arg0: &Networks, arg1: u32) : (address, address, u32, u128, u128) {
        let v0 = borrow(arg0, arg1);
        assert!(v0.enabled, 10);
        assert!(0x1::option::is_some<u32>(&v0.cctp_domain), 11);
        assert!(0x1::option::is_some<address>(&v0.receiver), 12);
        let v1 = *0x1::option::borrow<address>(&v0.receiver);
        let v2 = if (v0.addr_kind == 2) {
            assert!(0x1::option::is_some<address>(&v0.cctp_mint_recipient), 19);
            *0x1::option::borrow<address>(&v0.cctp_mint_recipient)
        } else {
            v1
        };
        (v1, v2, *0x1::option::borrow<u32>(&v0.cctp_domain), v0.compose_gas, v0.compose_value)
    }

    public fun max_compose_gas(arg0: u8) : u128 {
        if (arg0 == 0) {
            5000000
        } else {
            100000000
        }
    }

    public fun max_compose_value(arg0: u8) : u128 {
        if (arg0 == 2) {
            1000000000
        } else {
            0
        }
    }

    public(friend) fun new() : Networks {
        Networks{
            rows    : 0x2::vec_map::empty<u32, Network>(),
            domains : 0x2::vec_map::empty<u32, u32>(),
        }
    }

    fun put_cctp(arg0: &mut Networks, arg1: u32, arg2: 0x1::option::Option<u32>, arg3: 0x1::option::Option<address>) {
        let v0 = *0x2::vec_map::get<u32, Network>(&arg0.rows, &arg1);
        assert!(0x1::option::is_some<u32>(&arg2) == 0x1::option::is_some<address>(&arg3), 3);
        if (0x1::option::is_some<u32>(&arg2)) {
            let v1 = *0x1::option::borrow<u32>(&arg2);
            assert!(v1 != 8, 5);
            assert!(!0x2::vec_map::contains<u32, u32>(&arg0.domains, &v1), 4);
            assert!(is_valid_address(v0.addr_kind, *0x1::option::borrow<address>(&arg3)), 3);
            0x2::vec_map::insert<u32, u32>(&mut arg0.domains, v1, arg1);
        };
        let v2 = 0x2::vec_map::get_mut<u32, Network>(&mut arg0.rows, &arg1);
        v2.cctp_domain = arg2;
        v2.cctp_token_messenger = arg3;
    }

    public fun receiver(arg0: &Network) : 0x1::option::Option<address> {
        arg0.receiver
    }

    public fun return_compose_from(arg0: &Network) : 0x1::option::Option<address> {
        arg0.return_compose_from
    }

    public fun return_sender(arg0: &Network) : 0x1::option::Option<address> {
        arg0.return_sender
    }

    public(friend) fun return_sender_of(arg0: &Networks, arg1: u32) : address {
        let v0 = borrow(arg0, arg1);
        assert!(v0.enabled, 10);
        assert!(0x1::option::is_some<u32>(&v0.cctp_domain), 11);
        assert!(0x1::option::is_some<address>(&v0.return_sender), 13);
        *0x1::option::borrow<address>(&v0.return_sender)
    }

    public(friend) fun return_source_of_domain(arg0: &Networks, arg1: u32) : (u32, address, address) {
        let (v0, v1, v2, v3) = return_source_of_domain_any(arg0, arg1);
        assert!(v3, 10);
        (v0, v1, v2)
    }

    public(friend) fun return_source_of_domain_any(arg0: &Networks, arg1: u32) : (u32, address, address, bool) {
        assert!(0x2::vec_map::contains<u32, u32>(&arg0.domains, &arg1), 0);
        let v0 = *0x2::vec_map::get<u32, u32>(&arg0.domains, &arg1);
        let v1 = borrow(arg0, v0);
        assert!(0x1::option::is_some<address>(&v1.return_sender), 13);
        (v0, *0x1::option::borrow<address>(&v1.cctp_token_messenger), *0x1::option::borrow<address>(&v1.return_sender), v1.enabled)
    }

    fun row_mut(arg0: &mut Networks, arg1: u32) : &mut Network {
        let v0 = 0x2::vec_map::get_idx_opt<u32, Network>(&arg0.rows, &arg1);
        assert!(0x1::option::is_some<u64>(&v0), 0);
        let (_, v2) = 0x2::vec_map::get_entry_by_idx_mut<u32, Network>(&mut arg0.rows, 0x1::option::destroy_some<u64>(v0));
        v2
    }

    public(friend) fun set_addr_kind(arg0: &mut Networks, arg1: u32, arg2: u8) {
        assert!(arg2 <= 2, 2);
        let v0 = row_mut(arg0, arg1);
        let v1 = if (0x1::option::is_none<address>(&v0.receiver)) {
            if (0x1::option::is_none<address>(&v0.return_sender)) {
                if (0x1::option::is_none<address>(&v0.cctp_mint_recipient)) {
                    0x1::option::is_none<address>(&v0.return_compose_from)
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 15);
        if (0x1::option::is_some<address>(&v0.cctp_token_messenger)) {
            assert!(is_valid_address(arg2, *0x1::option::borrow<address>(&v0.cctp_token_messenger)), 3);
        };
        assert!(v0.compose_gas <= max_compose_gas(arg2), 9);
        v0.addr_kind = arg2;
        let v2 = NetworkAddrKindSet{
            eid       : arg1,
            addr_kind : arg2,
        };
        0x2::event::emit<NetworkAddrKindSet>(v2);
    }

    public(friend) fun set_cctp_domain(arg0: &mut Networks, arg1: u32, arg2: u32, arg3: address) {
        let v0 = borrow(arg0, arg1);
        assert!(0x1::option::is_none<address>(&v0.receiver) && !v0.ever_enabled, 14);
        let v1 = v0.cctp_domain;
        if (0x1::option::is_some<u32>(&v1)) {
            let (_, _) = 0x2::vec_map::remove<u32, u32>(&mut arg0.domains, 0x1::option::borrow<u32>(&v1));
        };
        let v4 = 0x1::option::some<u32>(arg2);
        let v5 = 0x1::option::some<address>(arg3);
        put_cctp(arg0, arg1, v4, v5);
        let v6 = NetworkCctpSet{
            eid                  : arg1,
            cctp_domain          : v4,
            cctp_token_messenger : v5,
        };
        0x2::event::emit<NetworkCctpSet>(v6);
    }

    public(friend) fun set_cctp_messenger(arg0: &mut Networks, arg1: u32, arg2: address) {
        let v0 = row_mut(arg0, arg1);
        assert!(0x1::option::is_some<u32>(&v0.cctp_domain), 11);
        assert!(is_valid_address(v0.addr_kind, arg2), 3);
        v0.cctp_token_messenger = 0x1::option::some<address>(arg2);
        let v1 = NetworkCctpSet{
            eid                  : arg1,
            cctp_domain          : v0.cctp_domain,
            cctp_token_messenger : v0.cctp_token_messenger,
        };
        0x2::event::emit<NetworkCctpSet>(v1);
    }

    public(friend) fun set_cctp_mint_recipient_once(arg0: &mut Networks, arg1: u32, arg2: address) {
        let v0 = row_mut(arg0, arg1);
        assert!(v0.addr_kind == 2, 18);
        assert!(0x1::option::is_none<address>(&v0.cctp_mint_recipient), 16);
        assert!(is_valid_address(v0.addr_kind, arg2), 6);
        0x1::option::fill<address>(&mut v0.cctp_mint_recipient, arg2);
        let v1 = MintRecipientSet{
            eid       : arg1,
            recipient : arg2,
        };
        0x2::event::emit<MintRecipientSet>(v1);
    }

    public(friend) fun set_compose_gas(arg0: &mut Networks, arg1: u32, arg2: u128) {
        let v0 = row_mut(arg0, arg1);
        assert!(arg2 <= max_compose_gas(v0.addr_kind), 9);
        v0.compose_gas = arg2;
        let v1 = ComposeGasSet{
            eid : arg1,
            gas : arg2,
        };
        0x2::event::emit<ComposeGasSet>(v1);
    }

    public(friend) fun set_compose_value(arg0: &mut Networks, arg1: u32, arg2: u128) {
        let v0 = row_mut(arg0, arg1);
        assert!(arg2 <= max_compose_value(v0.addr_kind), 17);
        v0.compose_value = arg2;
        let v1 = ComposeValueSet{
            eid   : arg1,
            value : arg2,
        };
        0x2::event::emit<ComposeValueSet>(v1);
    }

    public(friend) fun set_enabled(arg0: &mut Networks, arg1: u32, arg2: bool, arg3: u64) {
        let v0 = row_mut(arg0, arg1);
        if (arg2 && !v0.enabled) {
            v0.enabled_at_ms = arg3;
            v0.ever_enabled = true;
        };
        v0.enabled = arg2;
        let v1 = NetworkEnabledSet{
            eid     : arg1,
            enabled : arg2,
        };
        0x2::event::emit<NetworkEnabledSet>(v1);
    }

    public(friend) fun set_receiver_once(arg0: &mut Networks, arg1: u32, arg2: address) {
        let v0 = row_mut(arg0, arg1);
        assert!(0x1::option::is_none<address>(&v0.receiver), 7);
        assert!(is_valid_address(v0.addr_kind, arg2), 6);
        0x1::option::fill<address>(&mut v0.receiver, arg2);
        let v1 = ReceiverSet{
            eid      : arg1,
            receiver : arg2,
        };
        0x2::event::emit<ReceiverSet>(v1);
    }

    public(friend) fun set_return_compose_from(arg0: &mut Networks, arg1: u32, arg2: address) {
        let v0 = row_mut(arg0, arg1);
        assert!(v0.addr_kind == 2, 18);
        assert!(is_valid_address(v0.addr_kind, arg2), 6);
        v0.return_compose_from = 0x1::option::some<address>(arg2);
        let v1 = ReturnComposeFromSet{
            eid  : arg1,
            from : arg2,
        };
        0x2::event::emit<ReturnComposeFromSet>(v1);
    }

    public(friend) fun set_return_sender_once(arg0: &mut Networks, arg1: u32, arg2: address) {
        let v0 = row_mut(arg0, arg1);
        assert!(0x1::option::is_none<address>(&v0.return_sender), 8);
        assert!(is_valid_address(v0.addr_kind, arg2), 6);
        0x1::option::fill<address>(&mut v0.return_sender, arg2);
        let v1 = ReturnSenderSet{
            eid    : arg1,
            sender : arg2,
        };
        0x2::event::emit<ReturnSenderSet>(v1);
    }

    // decompiled from Move bytecode v7
}

