module 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::z2 {
    struct Desk<phantom T0> has key {
        id: 0x2::object::UID,
        vault: 0x2::object::ID,
        account: 0x2::object::ID,
        account_num: u64,
        cap: 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::authority::ACCOUNT, 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::ASSISTANT>,
        trade: 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultTradeCap<T0>,
        traders: vector<address>,
        paused: bool,
        max_order_e6: u64,
        max_position_e6: u64,
        max_margin_e6: u64,
        min_edge_bps: u64,
        max_edge_bps: u64,
        max_flatten_band_bps: u64,
    }

    struct DeskCreated has copy, drop {
        desk: 0x2::object::ID,
        vault: 0x2::object::ID,
        account: 0x2::object::ID,
        account_num: u64,
    }

    struct Limits has copy, drop {
        desk: 0x2::object::ID,
        max_order_e6: u64,
        max_position_e6: u64,
        max_margin_e6: u64,
        min_edge_bps: u64,
        max_edge_bps: u64,
        max_flatten_band_bps: u64,
    }

    struct Added has copy, drop {
        desk: 0x2::object::ID,
        by: address,
        amount: u64,
    }

    struct Quoted has copy, drop {
        desk: 0x2::object::ID,
        house: 0x2::object::ID,
        mark: u64,
        bid_price: u64,
        ask_price: u64,
        size: u64,
        bids: vector<u128>,
        asks: vector<u128>,
        cancelled: u64,
        placed: u64,
        position_size: u64,
        position_long: bool,
    }

    struct Flat has copy, drop {
        desk: 0x2::object::ID,
        house: 0x2::object::ID,
        side_is_ask: bool,
        quantity: u64,
        limit: u64,
        before: u64,
        long_before: bool,
        after: u64,
        long_after: bool,
    }

    public fun account<T0>(arg0: &Desk<T0>) : 0x2::object::ID {
        arg0.account
    }

    public fun account_num<T0>(arg0: &Desk<T0>) : u64 {
        arg0.account_num
    }

    public fun add_collateral<T0>(arg0: &Desk<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg2: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg3: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::registry::Registry, arg4: 0x2::coin::Coin<T0>, arg5: &0x2::tx_context::TxContext) {
        assert_vault<T0>(arg0, arg1);
        assert_account<T0>(arg0, arg2);
        assert!(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::trading_open(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::locked_mode<T0>(arg1)), 5);
        let v0 = 0x2::coin::value<T0>(&arg4);
        assert!(v0 > 0, 2);
        0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::deposit_collateral<T0, 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::ASSISTANT>(arg2, &arg0.cap, arg3, arg4);
        let v1 = Added{
            desk   : 0x2::object::id<Desk<T0>>(arg0),
            by     : 0x2::tx_context::sender(arg5),
            amount : v0,
        };
        0x2::event::emit<Added>(v1);
    }

    public fun vault<T0>(arg0: &Desk<T0>) : 0x2::object::ID {
        arg0.vault
    }

    public fun add_trader<T0>(arg0: &mut Desk<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T0>, arg3: address) {
        assert_admin<T0>(arg0, arg1, arg2);
        if (!0x1::vector::contains<address>(&arg0.traders, &arg3)) {
            0x1::vector::push_back<address>(&mut arg0.traders, arg3);
        };
    }

    public fun allocate<T0>(arg0: &Desk<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg2: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg3: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg4: u64, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        assert_risk<T0>(arg0, arg1, arg5, arg6);
        assert_account<T0>(arg0, arg3);
        if (!0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::exists_position<T0>(arg2, arg0.account_num)) {
            0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::create_market_position<T0, 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::ASSISTANT>(arg2, &arg0.cap, arg3);
        };
        if (arg4 > 0) {
            0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::allocate_collateral<T0, 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::ASSISTANT>(arg2, &arg0.cap, arg3, arg4);
        };
        assert!(margin_ok(0x9196fffe0341b2f0ca7424926b22d9e9e35b4807a1f625fc20eeea1382d08dec::position::collateral(0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::position<T0>(arg2, arg0.account_num)), arg0.max_margin_e6), 6);
    }

    fun assert_account<T0>(arg0: &Desk<T0>, arg1: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>) {
        assert!(0x2::object::id<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>>(arg1) == arg0.account, 4);
    }

    fun assert_admin<T0>(arg0: &Desk<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T0>) {
        assert_vault<T0>(arg0, arg1);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_admin<T0>(arg1, arg2);
    }

    fun assert_risk<T0>(arg0: &Desk<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) {
        assert!(!arg0.paused, 3);
        assert_trader<T0>(arg0, arg3);
        assert_vault<T0>(arg0, arg1);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_trade_cap<T0>(arg1, &arg0.trade);
        assert!(!0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::pause_flag<T0>(arg1), 3);
        let v0 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::locked_mode<T0>(arg1);
        let v1 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::terms(v0);
        assert!(in_term(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::phase(v0), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::maturity_ms(&v1), 0x2::clock::timestamp_ms(arg2)), 5);
    }

    fun assert_trader<T0>(arg0: &Desk<T0>, arg1: &0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg1);
        assert!(0x1::vector::contains<address>(&arg0.traders, &v0), 1);
    }

    fun assert_vault<T0>(arg0: &Desk<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>) {
        assert!(arg0.vault == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T0>(arg1), 4);
    }

    fun best(arg0: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::orderbook::Orderbook, arg1: bool) : u64 {
        0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::z1::option_u64(0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::orderbook::best_price(arg0, arg1))
    }

    public fun cancel<T0>(arg0: &Desk<T0>, arg1: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg2: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg3: vector<u128>, arg4: &0x2::tx_context::TxContext) {
        assert_trader<T0>(arg0, arg4);
        assert_account<T0>(arg0, arg2);
        if (!0x1::vector::is_empty<u128>(&arg3)) {
            0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::try_cancel_orders<T0, 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::ASSISTANT>(arg1, &arg0.cap, arg2, &arg3);
        };
    }

    public fun create<T0, T1>(arg0: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::aftermath_perp_adapter::PerpAccount<T0, T1>, arg3: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T1>, arg4: 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::authority::ACCOUNT, 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::ASSISTANT>, arg5: 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultTradeCap<T1>, arg6: &mut 0x2::tx_context::TxContext) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_admin<T1>(arg0, arg1);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_trade_cap<T1>(arg0, &arg5);
        assert!(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::is_locked<T1>(arg0), 4);
        let v0 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::account_id<T1>(arg3);
        assert!(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::aftermath_perp_adapter::account_vault_id<T0, T1>(arg2) == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T1>(arg0) && 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::aftermath_perp_adapter::account_num<T0, T1>(arg2) == v0, 4);
        let v1 = Desk<T1>{
            id                   : 0x2::object::new(arg6),
            vault                : 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T1>(arg0),
            account              : 0x2::object::id<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T1>>(arg3),
            account_num          : v0,
            cap                  : arg4,
            trade                : arg5,
            traders              : vector[],
            paused               : true,
            max_order_e6         : 50000000,
            max_position_e6      : 150000000,
            max_margin_e6        : 60000000,
            min_edge_bps         : 5,
            max_edge_bps         : 300,
            max_flatten_band_bps : 50,
        };
        let v2 = DeskCreated{
            desk        : 0x2::object::id<Desk<T1>>(&v1),
            vault       : v1.vault,
            account     : v1.account,
            account_num : v0,
        };
        0x2::event::emit<DeskCreated>(v2);
        0x2::transfer::share_object<Desk<T1>>(v1);
    }

    public fun deallocate<T0>(arg0: &Desk<T0>, arg1: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg2: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg3: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg4: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg5: u64, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) : u64 {
        assert_trader<T0>(arg0, arg7);
        assert_account<T0>(arg0, arg2);
        0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::deallocate_collateral<T0, 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::ASSISTANT>(arg1, &arg0.cap, arg2, arg3, arg4, arg5, arg6)
    }

    fun edge_price(arg0: u256, arg1: bool, arg2: u64, arg3: u64) : u64 {
        if (arg0 == 0 || arg3 == 0) {
            return 0
        };
        let v0 = (arg2 as u256);
        let v1 = (arg3 as u256);
        let v2 = if (arg1) {
            let v3 = 10000 * 1000000000;
            ((arg0 * (10000 + v0) + v3 - 1) / v3 + v1 - 1) / v1 * v1
        } else {
            if (v0 >= 10000) {
                return 0
            };
            arg0 * (10000 - v0) / 10000 * 1000000000 / v1 * v1
        };
        if (v2 > 18446744073709551615) {
            0
        } else {
            (v2 as u64)
        }
    }

    public fun flatten<T0>(arg0: &Desk<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg2: 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg3: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg4: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg5: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg6: vector<u128>, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        assert_trader<T0>(arg0, arg10);
        assert_vault<T0>(arg0, arg1);
        assert_account<T0>(arg0, arg3);
        assert!(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::trading_open(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::locked_mode<T0>(arg1)), 5);
        assert!(arg8 <= arg0.max_flatten_band_bps && 0x1::vector::length<u128>(&arg6) <= 50, 2);
        if (!0x1::vector::is_empty<u128>(&arg6)) {
            0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::try_cancel_orders<T0, 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::ASSISTANT>(&mut arg2, &arg0.cap, arg3, &arg6);
        };
        let (v0, v1) = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::z1::base_size<T0>(&arg2, arg0.account_num);
        let v2 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::market_params<T0>(&arg2);
        let v3 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::market::lot_size(v2);
        let v4 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::mark_price<T0>(&arg2, arg4, arg9);
        let v5 = 0x1::u64::min(v0, 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::z1::ceil_size((arg7 as u256) * 1000000000000, v4, v3));
        let v6 = if (v3 == 0) {
            0
        } else {
            v5 - v5 % v3
        };
        let v7 = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::z1::flatten_limit(best(0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::orderbook<T0>(&arg2), !v1), v4, v1, arg8, 0, 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::market::tick_size(v2));
        if (v6 == 0 || v7 == 0) {
            0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::share<T0>(arg2);
            let v8 = Flat{
                desk        : 0x2::object::id<Desk<T0>>(arg0),
                house       : 0x2::object::id<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>>(&arg2),
                side_is_ask : v1,
                quantity    : 0,
                limit       : v7,
                before      : v0,
                long_before : v1,
                after       : v0,
                long_after  : v1,
            };
            0x2::event::emit<Flat>(v8);
            return
        };
        let v9 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::start_session<T0, 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::ASSISTANT>(arg2, &arg0.cap, arg3, arg4, arg5, 0x1::option::none<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::IntegratorInfo>(), arg9, arg10);
        0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::place_limit_order<T0>(&mut v9, v1, v6, v7, 3, 0x1::option::none<u64>(), true, 0x1::option::none<u64>());
        let (v10, _) = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::end_session<T0, 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::ASSISTANT>(v9, &arg0.cap, arg3, false, false);
        let v12 = v10;
        let (v13, v14) = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::z1::base_size<T0>(&v12, arg0.account_num);
        0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::share<T0>(v12);
        let v15 = Flat{
            desk        : 0x2::object::id<Desk<T0>>(arg0),
            house       : 0x2::object::id<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>>(&arg2),
            side_is_ask : v1,
            quantity    : v6,
            limit       : v7,
            before      : v0,
            long_before : v1,
            after       : v13,
            long_after  : v14,
        };
        0x2::event::emit<Flat>(v15);
    }

    public fun halt<T0>(arg0: &mut Desk<T0>, arg1: &0x2::tx_context::TxContext) {
        assert_trader<T0>(arg0, arg1);
        arg0.paused = true;
    }

    fun in_term(arg0: u8, arg1: u64, arg2: u64) : bool {
        arg0 == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::phase_locked() && arg2 < arg1
    }

    public fun is_trader<T0>(arg0: &Desk<T0>, arg1: address) : bool {
        0x1::vector::contains<address>(&arg0.traders, &arg1)
    }

    fun keeps(arg0: u64, arg1: u64, arg2: u64, arg3: bool, arg4: u64) : bool {
        let v0 = if (arg0 == 0) {
            true
        } else if (arg1 == 0) {
            true
        } else {
            arg2 == 0
        };
        if (v0) {
            return false
        };
        if (arg3 && arg0 < arg2 || arg0 > arg2) {
            return false
        };
        let v1 = if (arg0 > arg1) {
            arg0 - arg1
        } else {
            arg1 - arg0
        };
        (v1 as u256) * 10000 <= (arg1 as u256) * (arg4 as u256)
    }

    fun margin_ok(arg0: u256, arg1: u64) : bool {
        0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::is_neg(arg0) || arg0 <= (arg1 as u256) * 1000000000000
    }

    public fun paused<T0>(arg0: &Desk<T0>) : bool {
        arg0.paused
    }

    fun plan(arg0: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::orderbook::Orderbook, arg1: &vector<u128>, arg2: u64, arg3: bool, arg4: u64, arg5: u256, arg6: u64, arg7: bool, arg8: u64, arg9: u64, arg10: u64, arg11: u64) : (vector<u128>, vector<u128>) {
        let v0 = vector[];
        let v1 = vector[];
        let v2 = 0;
        while (v2 < 0x1::vector::length<u128>(arg1)) {
            let v3 = *0x1::vector::borrow<u128>(arg1, v2);
            let v4 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::orderbook::get_order(arg0, v3);
            if (0x1::option::is_some<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::orderbook::Order>(&v4)) {
                let (v5, _, _, v8, _, _) = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::orderbook::as_parts(0x1::option::borrow<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::orderbook::Order>(&v4));
                let v11 = v8;
                let v12 = if (0x1::option::is_some<u64>(&v11)) {
                    let v13 = *0x1::option::borrow<u64>(&v11);
                    v13 > arg10 && v13 - arg10 > arg11
                } else {
                    true
                };
                let v14 = if (v5 == arg2) {
                    if (!0x1::vector::contains<u128>(&v0, &v3)) {
                        !0x1::vector::contains<u128>(&v1, &v3)
                    } else {
                        false
                    }
                } else {
                    false
                };
                if (v14) {
                    let v15 = if (arg3) {
                        if (0x1::vector::length<u128>(&v0) < arg6) {
                            if (v12) {
                                keeps(0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::z1::order_price(v3, arg7), arg4, edge_price(arg5, arg7, arg8, 1), arg7, arg9)
                            } else {
                                false
                            }
                        } else {
                            false
                        }
                    } else {
                        false
                    };
                    if (v15) {
                        0x1::vector::push_back<u128>(&mut v0, v3);
                    } else {
                        0x1::vector::push_back<u128>(&mut v1, v3);
                    };
                };
            };
            v2 = v2 + 1;
        };
        (v0, v1)
    }

    public fun quote<T0>(arg0: &Desk<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg2: 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg3: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg4: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg5: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg6: vector<u128>, arg7: vector<u128>, arg8: u64, arg9: u64, arg10: u64, arg11: u64, arg12: u64, arg13: u64, arg14: u64, arg15: &0x2::clock::Clock, arg16: &0x2::tx_context::TxContext) {
        assert_risk<T0>(arg0, arg1, arg15, arg16);
        assert_account<T0>(arg0, arg3);
        let v0 = if (arg10 <= 8) {
            if (arg13 > arg14) {
                if (arg13 <= 3600000) {
                    if (arg12 <= 1000) {
                        if (0x1::vector::length<u128>(&arg6) <= 50) {
                            0x1::vector::length<u128>(&arg7) <= 50
                        } else {
                            false
                        }
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 2);
        let v1 = 0x2::clock::timestamp_ms(arg15);
        let v2 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::market_params<T0>(&arg2);
        let v3 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::market::tick_size(v2);
        let v4 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::mark_price<T0>(&arg2, arg4, arg15);
        let v5 = (0x1::u64::min(arg11, arg0.max_order_e6) as u256) * 1000000000000;
        let v6 = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::z1::ceil_size(v5, v4, 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::market::lot_size(v2));
        let v7 = (v6 as u256) * v4 / 1000000000;
        let v8 = if (v6 > 0) {
            if (v7 >= 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::market::min_order_usd_value(v2)) {
                v7 <= 2 * v5
            } else {
                false
            }
        } else {
            false
        };
        let (v9, v10) = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::z1::base_size<T0>(&arg2, arg0.account_num);
        let v11 = (v9 as u256) * v4 / 1000000000;
        let v12 = (arg0.max_position_e6 as u256) * 1000000000000;
        let v13 = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::z1::side_count(arg10, v7, v11, v10, v12, true);
        let v14 = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::z1::side_count(arg10, v7, v11, v10, v12, false);
        let v15 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::orderbook<T0>(&arg2);
        let v16 = target(arg8, v4, best(v15, true), false, arg0.min_edge_bps, arg0.max_edge_bps, v3);
        let v17 = target(arg9, v4, best(v15, false), true, arg0.min_edge_bps, arg0.max_edge_bps, v3);
        let v18 = if (v8) {
            if (v13 > 0) {
                v16 > 0
            } else {
                false
            }
        } else {
            false
        };
        let v19 = if (v8) {
            if (v14 > 0) {
                v17 > 0
            } else {
                false
            }
        } else {
            false
        };
        let v20 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::orderbook<T0>(&arg2);
        let (v21, v22) = plan(v20, &arg6, arg0.account_num, v18, v16, v4, v13, false, arg0.min_edge_bps, arg12, v1, arg14);
        let (v23, v24) = plan(v20, &arg7, arg0.account_num, v19, v17, v4, v14, true, arg0.min_edge_bps, arg12, v1, arg14);
        let v25 = v23;
        let v26 = v21;
        let v27 = v22;
        0x1::vector::append<u128>(&mut v27, v24);
        if (!0x1::vector::is_empty<u128>(&v27)) {
            0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::try_cancel_orders<T0, 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::ASSISTANT>(&mut arg2, &arg0.cap, arg3, &v27);
        };
        let v28 = if (v18) {
            v13 - 0x1::vector::length<u128>(&v26)
        } else {
            0
        };
        let v29 = if (v19) {
            v14 - 0x1::vector::length<u128>(&v25)
        } else {
            0
        };
        if (v28 + v29 > 0) {
            let v30 = v1 + arg13;
            let v31 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::start_session<T0, 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::ASSISTANT>(arg2, &arg0.cap, arg3, arg4, arg5, 0x1::option::none<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::IntegratorInfo>(), arg15, arg16);
            let v32 = 0;
            while (v32 < 0x1::u64::max(v28, v29)) {
                if (v32 < v28) {
                    0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::z1::place<T0>(&mut v31, false, v6, v16, v30, &mut v26);
                };
                if (v32 < v29) {
                    0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::z1::place<T0>(&mut v31, true, v6, v17, v30, &mut v25);
                };
                v32 = v32 + 1;
            };
            let (v33, _) = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::end_session<T0, 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::ASSISTANT>(v31, &arg0.cap, arg3, false, false);
            0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::share<T0>(v33);
        } else {
            0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::share<T0>(arg2);
        };
        let v35 = if (v18) {
            v16
        } else {
            0
        };
        let v36 = if (v19) {
            v17
        } else {
            0
        };
        let v37 = Quoted{
            desk          : 0x2::object::id<Desk<T0>>(arg0),
            house         : 0x2::object::id<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>>(&arg2),
            mark          : ((v4 / 1000000000) as u64),
            bid_price     : v35,
            ask_price     : v36,
            size          : v6,
            bids          : v26,
            asks          : v25,
            cancelled     : 0x1::vector::length<u128>(&v27),
            placed        : v28 + v29,
            position_size : v9,
            position_long : v10,
        };
        0x2::event::emit<Quoted>(v37);
    }

    public fun remove_trader<T0>(arg0: &mut Desk<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T0>, arg3: address) {
        assert_admin<T0>(arg0, arg1, arg2);
        let (v0, v1) = 0x1::vector::index_of<address>(&arg0.traders, &arg3);
        if (v0) {
            0x1::vector::remove<address>(&mut arg0.traders, v1);
        };
    }

    public fun set_limits<T0>(arg0: &mut Desk<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T0>, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: u64) {
        assert_admin<T0>(arg0, arg1, arg2);
        let v0 = if (arg3 > 0) {
            if (arg3 <= arg4) {
                if (arg4 <= 100000000000) {
                    if (arg5 > 0) {
                        if (arg5 <= 100000000000) {
                            if (arg6 > 0) {
                                if (arg6 < arg7) {
                                    if (arg7 <= 2000) {
                                        arg8 <= 1000
                                    } else {
                                        false
                                    }
                                } else {
                                    false
                                }
                            } else {
                                false
                            }
                        } else {
                            false
                        }
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 2);
        arg0.max_order_e6 = arg3;
        arg0.max_position_e6 = arg4;
        arg0.max_margin_e6 = arg5;
        arg0.min_edge_bps = arg6;
        arg0.max_edge_bps = arg7;
        arg0.max_flatten_band_bps = arg8;
        let v1 = Limits{
            desk                 : 0x2::object::id<Desk<T0>>(arg0),
            max_order_e6         : arg3,
            max_position_e6      : arg4,
            max_margin_e6        : arg5,
            min_edge_bps         : arg6,
            max_edge_bps         : arg7,
            max_flatten_band_bps : arg8,
        };
        0x2::event::emit<Limits>(v1);
    }

    public fun set_margin_ratio<T0>(arg0: &Desk<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T0>, arg3: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg4: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg5: u256) {
        assert_admin<T0>(arg0, arg1, arg2);
        assert_account<T0>(arg0, arg4);
        0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::set_position_initial_margin_ratio<T0, 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::ASSISTANT>(arg3, &arg0.cap, arg4, arg5);
    }

    public fun set_paused<T0>(arg0: &mut Desk<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T0>, arg3: bool) {
        assert_admin<T0>(arg0, arg1, arg2);
        arg0.paused = arg3;
    }

    fun target(arg0: u64, arg1: u256, arg2: u64, arg3: bool, arg4: u64, arg5: u64, arg6: u64) : u64 {
        if (arg0 == 0) {
            return 0
        };
        let v0 = edge_price(arg1, arg3, arg4, arg6);
        let v1 = edge_price(arg1, arg3, arg5, arg6);
        if (v0 == 0 || v1 == 0) {
            return 0
        };
        if (arg3) {
            let v3 = arg0 % arg6;
            let v4 = if (v3 == 0) {
                arg0
            } else {
                if (arg0 > 18446744073709551615 - arg6) {
                    return 0
                };
                arg0 + arg6 - v3
            };
            let v5 = 0x1::u64::max(v4, v0);
            let v6 = v5;
            if (arg2 > 0) {
                v6 = 0x1::u64::max(v5, arg2 + arg6);
            };
            if (v6 > v1) {
                0
            } else {
                v6
            }
        } else {
            let v7 = 0x1::u64::min(arg0 - arg0 % arg6, v0);
            let v8 = v7;
            if (arg2 > 0) {
                if (arg2 <= arg6) {
                    return 0
                };
                v8 = 0x1::u64::min(v7, arg2 - arg6);
            };
            if (v8 < v1) {
                0
            } else {
                v8
            }
        }
    }

    // decompiled from Move bytecode v7
}

