module 0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::igloo {
    struct Igloo<phantom T0> has key {
        id: 0x2::object::UID,
        owner: address,
        backup: 0x1::option::Option<address>,
        rules: 0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::rules::Rules,
        pending_rules: 0x1::option::Option<Pending<0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::rules::Rules>>,
        pending_backup: 0x1::option::Option<Pending<address>>,
        own_pools: 0x2::vec_map::VecMap<0x2::object::ID, u64>,
        funds: 0x2::bag::Bag,
        positions: 0x2::table::Table<0x1::type_name::TypeName, Position>,
        buys: vector<BuyMark>,
        ice: 0x2::object_table::ObjectTable<0x2::object::ID, IceBlock<T0>>,
        exits: 0x2::object_bag::ObjectBag,
        agents: 0x2::vec_map::VecMap<0x2::object::ID, Agent>,
        trading: bool,
        tally: Tally,
    }

    struct IceBlock<phantom T0> has store, key {
        id: 0x2::object::UID,
        coin: 0x1::type_name::TypeName,
        pool: 0x2::object::ID,
        funds: 0x2::balance::Balance<T0>,
        agent: 0x1::option::Option<0x2::object::ID>,
        flags: u8,
        frozen_at: u64,
        thaw_at: u64,
        lofi_added_ms: u64,
        chilled: bool,
    }

    struct Exit<phantom T0> has store, key {
        id: 0x2::object::UID,
        by: address,
        funds: 0x2::balance::Balance<T0>,
        ready_at: u64,
        tracked: u64,
        cost: u64,
    }

    struct TradeCap has store, key {
        id: 0x2::object::UID,
        igloo: 0x2::object::ID,
    }

    struct Agent has copy, drop, store {
        budget: u64,
        coins: 0x2::vec_map::VecMap<0x1::type_name::TypeName, u64>,
    }

    struct Position has store {
        tracked: u64,
        cost: u64,
        last_loss_at: 0x1::option::Option<u64>,
    }

    struct BuyMark has copy, drop, store {
        at: u64,
        size: u64,
    }

    struct Pending<T0: copy + drop + store> has copy, drop, store {
        value: T0,
        ready_at: u64,
    }

    struct Tally has copy, drop, store {
        calm_buys: u64,
        frozen: u64,
        cancelled: u64,
        confirmed: u64,
        sells: u64,
    }

    struct FundsKey<phantom T0> has copy, drop, store {
        dummy_field: bool,
    }

    struct IglooKey<phantom T0> has copy, drop, store {
        pos0: address,
    }

    struct Access has drop {
        igloo: 0x2::object::ID,
        agent: 0x1::option::Option<0x2::object::ID>,
    }

    struct BuyOrder<phantom T0> {
        igloo: 0x2::object::ID,
        agent: 0x1::option::Option<0x2::object::ID>,
        block: 0x1::option::Option<0x2::object::ID>,
        pool: 0x2::object::ID,
        amount: u64,
        min_out: u64,
    }

    struct SellOrder<phantom T0> {
        igloo: 0x2::object::ID,
        agent: 0x1::option::Option<0x2::object::ID>,
        pool: 0x2::object::ID,
        amount: u64,
        min_out: u64,
    }

    struct BuyTicket<phantom T0, phantom T1> {
        igloo: 0x2::object::ID,
        adapter: 0x1::type_name::TypeName,
        agent: 0x1::option::Option<0x2::object::ID>,
        block: 0x1::option::Option<0x2::object::ID>,
        amount: u64,
        min_out: u64,
    }

    struct SellTicket<phantom T0, phantom T1> {
        igloo: 0x2::object::ID,
        adapter: 0x1::type_name::TypeName,
        agent: 0x1::option::Option<0x2::object::ID>,
        amount: u64,
        min_out: u64,
    }

    struct Opened has copy, drop {
        igloo: 0x2::object::ID,
        owner: address,
        quote: 0x1::type_name::TypeName,
    }

    struct Deposited has copy, drop {
        igloo: 0x2::object::ID,
        coin: 0x1::type_name::TypeName,
        amount: u64,
    }

    struct Bought has copy, drop {
        igloo: 0x2::object::ID,
        coin: 0x1::type_name::TypeName,
        spent: u64,
        received: u64,
        block: 0x1::option::Option<0x2::object::ID>,
        agent: 0x1::option::Option<0x2::object::ID>,
    }

    struct Sold has copy, drop {
        igloo: 0x2::object::ID,
        coin: 0x1::type_name::TypeName,
        sold: u64,
        received: u64,
        at_a_loss: bool,
        agent: 0x1::option::Option<0x2::object::ID>,
    }

    struct Frozen has copy, drop {
        igloo: 0x2::object::ID,
        block: 0x2::object::ID,
        coin: 0x1::type_name::TypeName,
        pool: 0x2::object::ID,
        amount: u64,
        flags: u8,
        thaw_at: u64,
        agent: 0x1::option::Option<0x2::object::ID>,
    }

    struct Hurried has copy, drop {
        igloo: 0x2::object::ID,
        block: 0x2::object::ID,
        thaw_at: u64,
    }

    struct LofiAdded has copy, drop {
        igloo: 0x2::object::ID,
        block: 0x2::object::ID,
        added_ms: u64,
        thaw_at: u64,
    }

    struct Cancelled has copy, drop {
        igloo: 0x2::object::ID,
        block: 0x2::object::ID,
        coin: 0x1::type_name::TypeName,
        amount: u64,
    }

    struct ExitRequested has copy, drop {
        igloo: 0x2::object::ID,
        exit: 0x2::object::ID,
        coin: 0x1::type_name::TypeName,
        amount: u64,
        by: address,
        ready_at: u64,
    }

    struct ExitClaimed has copy, drop {
        igloo: 0x2::object::ID,
        exit: 0x2::object::ID,
        by: address,
    }

    struct ExitCancelled has copy, drop {
        igloo: 0x2::object::ID,
        exit: 0x2::object::ID,
    }

    struct RulesChanged has copy, drop {
        igloo: 0x2::object::ID,
        rules: 0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::rules::Rules,
    }

    struct RulesQueued has copy, drop {
        igloo: 0x2::object::ID,
        rules: 0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::rules::Rules,
        ready_at: u64,
    }

    struct BackupChanged has copy, drop {
        igloo: 0x2::object::ID,
        backup: 0x1::option::Option<address>,
    }

    struct BackupQueued has copy, drop {
        igloo: 0x2::object::ID,
        backup: address,
        ready_at: u64,
    }

    struct PoolAdded has copy, drop {
        igloo: 0x2::object::ID,
        pool: 0x2::object::ID,
        opens_at: u64,
    }

    struct PoolRemoved has copy, drop {
        igloo: 0x2::object::ID,
        pool: 0x2::object::ID,
    }

    struct AgentHired has copy, drop {
        igloo: 0x2::object::ID,
        agent: 0x2::object::ID,
        budget: u64,
    }

    struct AgentRevoked has copy, drop {
        igloo: 0x2::object::ID,
        agent: 0x2::object::ID,
    }

    public fun add_pool<T0>(arg0: &mut Igloo<T0>, arg1: 0x2::object::ID, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) {
        assert_owner<T0>(arg0, arg3);
        if (0x2::vec_map::contains<0x2::object::ID, u64>(&arg0.own_pools, &arg1)) {
            return
        };
        let v0 = 0x2::clock::timestamp_ms(arg2) + 0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::rules::exit_delay_ms(&arg0.rules);
        0x2::vec_map::insert<0x2::object::ID, u64>(&mut arg0.own_pools, arg1, v0);
        let v1 = PoolAdded{
            igloo    : 0x2::object::id<Igloo<T0>>(arg0),
            pool     : arg1,
            opens_at : v0,
        };
        0x2::event::emit<PoolAdded>(v1);
    }

    public fun address_of<T0>(arg0: &0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::registry::Registry, arg1: address) : address {
        let v0 = IglooKey<T0>{pos0: arg1};
        0x2::derived_object::derive_address<IglooKey<T0>>(0x2::object::id<0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::registry::Registry>(arg0), v0)
    }

    public fun agent_coins<T0, T1>(arg0: &Igloo<T0>, arg1: 0x2::object::ID) : u64 {
        let v0 = &0x2::vec_map::get<0x2::object::ID, Agent>(&arg0.agents, &arg1).coins;
        let v1 = name<T1>();
        if (0x2::vec_map::contains<0x1::type_name::TypeName, u64>(v0, &v1)) {
            *0x2::vec_map::get<0x1::type_name::TypeName, u64>(v0, &v1)
        } else {
            0
        }
    }

    public fun apply_backup<T0>(arg0: &mut Igloo<T0>, arg1: &0x2::clock::Clock, arg2: &0x2::tx_context::TxContext) {
        assert_owner<T0>(arg0, arg2);
        let v0 = &mut arg0.pending_backup;
        arg0.backup = 0x1::option::some<address>(ripe<address>(v0, arg1));
        let v1 = BackupChanged{
            igloo  : 0x2::object::id<Igloo<T0>>(arg0),
            backup : arg0.backup,
        };
        0x2::event::emit<BackupChanged>(v1);
    }

    public fun apply_chill<T0>(arg0: &mut Igloo<T0>, arg1: 0x2::object::ID, arg2: 0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::chill::ChillProof, arg3: &0x2::clock::Clock) {
        assert!(0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::chill::player(&arg2) == arg0.owner, 13906836515104030774);
        assert!(0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::chill::block(&arg2) == 0x1::option::some<0x2::object::ID>(arg1), 13906836519398998070);
        let v0 = 0x2::clock::timestamp_ms(arg3);
        let v1 = 0x2::object::id<Igloo<T0>>(arg0);
        let v2 = block_mut<T0>(arg0, arg1);
        assert!(v0 < v2.thaw_at, 13906836536578211884);
        assert!(!v2.chilled, 13906836540873965624);
        assert!(0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::chill::game_began_at(&arg2) >= v2.frozen_at, 13906836545168801846);
        v2.chilled = true;
        v2.thaw_at = 0x1::u64::max(v0 + (v2.thaw_at - v0) / 2, v2.frozen_at + 0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::rules::min_freeze_ms());
        let v3 = Hurried{
            igloo   : v1,
            block   : arg1,
            thaw_at : v2.thaw_at,
        };
        0x2::event::emit<Hurried>(v3);
    }

    public fun apply_rules<T0>(arg0: &mut Igloo<T0>, arg1: &0x2::clock::Clock, arg2: &0x2::tx_context::TxContext) {
        assert_owner<T0>(arg0, arg2);
        let v0 = &mut arg0.pending_rules;
        let v1 = ripe<0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::rules::Rules>(v0, arg1);
        arg0.rules = v1;
        let v2 = RulesChanged{
            igloo : 0x2::object::id<Igloo<T0>>(arg0),
            rules : v1,
        };
        0x2::event::emit<RulesChanged>(v2);
    }

    public fun as_agent<T0>(arg0: &Igloo<T0>, arg1: &TradeCap) : Access {
        assert!(arg1.igloo == 0x2::object::id<Igloo<T0>>(arg0), 13906835673287688204);
        let v0 = 0x2::object::id<TradeCap>(arg1);
        assert!(0x2::vec_map::contains<0x2::object::ID, Agent>(&arg0.agents, &v0), 13906835681877753870);
        Access{
            igloo : arg1.igloo,
            agent : 0x1::option::some<0x2::object::ID>(v0),
        }
    }

    public fun as_owner<T0>(arg0: &Igloo<T0>, arg1: &0x2::tx_context::TxContext) : Access {
        assert_owner<T0>(arg0, arg1);
        Access{
            igloo : 0x2::object::id<Igloo<T0>>(arg0),
            agent : 0x1::option::none<0x2::object::ID>(),
        }
    }

    fun assert_owner<T0>(arg0: &Igloo<T0>, arg1: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg1) == arg0.owner, 13906837657562054660);
    }

    fun assert_owner_or_backup<T0>(arg0: &Igloo<T0>, arg1: &0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg1);
        assert!(v0 == arg0.owner || arg0.backup == 0x1::option::some<address>(v0), 13906837679037022214);
    }

    fun assert_trade<T0, T1>(arg0: &Igloo<T0>, arg1: &Access, arg2: u64) {
        assert!(arg1.igloo == 0x2::object::id<Igloo<T0>>(arg0), 13906837696217284620);
        assert!(name<T0>() != name<T1>(), 13906837700513300508);
        assert!(arg2 > 0, 13906837704807874582);
    }

    public fun backup<T0>(arg0: &Igloo<T0>) : 0x1::option::Option<address> {
        arg0.backup
    }

    public fun begin_buy<T0, T1, T2: drop>(arg0: &mut Igloo<T0>, arg1: T2, arg2: &0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::registry::Registry, arg3: BuyOrder<T1>, arg4: 0x2::object::ID, arg5: &0x2::clock::Clock) : (0x2::balance::Balance<T0>, BuyTicket<T0, T1>) {
        let BuyOrder {
            igloo   : v0,
            agent   : v1,
            block   : v2,
            pool    : v3,
            amount  : v4,
            min_out : v5,
        } = arg3;
        let v6 = v2;
        assert!(0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::registry::can_buy_with<T2>(arg2), 13906836081310760990);
        assert!(arg4 == v3, 13906836085607170100);
        assert!(can_buy_in<T0>(arg0, arg2, arg4, arg5), 13906836089900826656);
        start_trade<T0>(arg0, v0);
        let v7 = if (0x1::option::is_some<0x2::object::ID>(&v6)) {
            take_thawed<T0>(arg0, *0x1::option::borrow<0x2::object::ID>(&v6), arg5)
        } else {
            assert!(check<T0, T1>(arg0, v4, arg5) == 0, 13906836107080826914);
            spend_budget<T0>(arg0, v1, v4);
            take<T0, T0>(arg0, v4)
        };
        let v8 = BuyTicket<T0, T1>{
            igloo   : v0,
            adapter : name<T2>(),
            agent   : v1,
            block   : v6,
            amount  : v4,
            min_out : v5,
        };
        (v7, v8)
    }

    public fun begin_sell<T0, T1, T2: drop>(arg0: &mut Igloo<T0>, arg1: T2, arg2: &0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::registry::Registry, arg3: SellOrder<T1>, arg4: 0x2::object::ID, arg5: &0x2::clock::Clock) : (0x2::balance::Balance<T1>, SellTicket<T0, T1>) {
        let SellOrder {
            igloo   : v0,
            agent   : v1,
            pool    : v2,
            amount  : v3,
            min_out : v4,
        } = arg3;
        assert!(0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::registry::can_sell_with<T2>(arg2), 13906836716965920798);
        assert!(arg4 == v2, 13906836721262329908);
        assert!(0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::registry::can_sell(arg2, arg4) || own_pool_open<T0>(arg0, arg4, arg5), 13906836725555986464);
        start_trade<T0>(arg0, v0);
        spend_coins<T0, T1>(arg0, v1, v3);
        let v5 = SellTicket<T0, T1>{
            igloo   : v0,
            adapter : name<T2>(),
            agent   : v1,
            amount  : v3,
            min_out : v4,
        };
        (take<T0, T1>(arg0, v3), v5)
    }

    public fun block_amount<T0>(arg0: &Igloo<T0>, arg1: 0x2::object::ID) : u64 {
        0x2::balance::value<T0>(&0x2::object_table::borrow<0x2::object::ID, IceBlock<T0>>(&arg0.ice, arg1).funds)
    }

    public fun block_flags<T0>(arg0: &Igloo<T0>, arg1: 0x2::object::ID) : u8 {
        0x2::object_table::borrow<0x2::object::ID, IceBlock<T0>>(&arg0.ice, arg1).flags
    }

    fun block_mut<T0>(arg0: &mut Igloo<T0>, arg1: 0x2::object::ID) : &mut IceBlock<T0> {
        assert!(0x2::object_table::contains<0x2::object::ID, IceBlock<T0>>(&arg0.ice, arg1), 13906838258859835432);
        0x2::object_table::borrow_mut<0x2::object::ID, IceBlock<T0>>(&mut arg0.ice, arg1)
    }

    public fun budget_left<T0>(arg0: &Igloo<T0>, arg1: 0x2::object::ID) : u64 {
        0x2::vec_map::get<0x2::object::ID, Agent>(&arg0.agents, &arg1).budget
    }

    public fun buy_order<T0, T1>(arg0: &Igloo<T0>, arg1: Access, arg2: 0x2::object::ID, arg3: u64, arg4: u64) : BuyOrder<T1> {
        assert_trade<T0, T1>(arg0, &arg1, arg3);
        assert!(arg4 > 0, 13906835840792068118);
        BuyOrder<T1>{
            igloo   : arg1.igloo,
            agent   : arg1.agent,
            block   : 0x1::option::none<0x2::object::ID>(),
            pool    : arg2,
            amount  : arg3,
            min_out : arg4,
        }
    }

    fun can_buy_in<T0>(arg0: &Igloo<T0>, arg1: &0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::registry::Registry, arg2: 0x2::object::ID, arg3: &0x2::clock::Clock) : bool {
        0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::registry::can_buy(arg1, arg2) || own_pool_open<T0>(arg0, arg2, arg3)
    }

    public fun cancel_buy<T0>(arg0: &mut Igloo<T0>, arg1: 0x2::object::ID, arg2: &0x2::tx_context::TxContext) {
        assert_owner_or_backup<T0>(arg0, arg2);
        let v0 = pop_block<T0>(arg0, arg1);
        let IceBlock {
            id            : v1,
            coin          : v2,
            pool          : _,
            funds         : v4,
            agent         : v5,
            flags         : _,
            frozen_at     : _,
            thaw_at       : _,
            lofi_added_ms : _,
            chilled       : _,
        } = v0;
        let v11 = v4;
        0x2::object::delete(v1);
        let v12 = Cancelled{
            igloo  : 0x2::object::id<Igloo<T0>>(arg0),
            block  : arg1,
            coin   : v2,
            amount : 0x2::balance::value<T0>(&v11),
        };
        0x2::event::emit<Cancelled>(v12);
        give_budget<T0>(arg0, v5, 0x2::balance::value<T0>(&v11));
        put<T0, T0>(arg0, v11);
        arg0.tally.cancelled = arg0.tally.cancelled + 1;
    }

    public fun cancel_exit<T0, T1>(arg0: &mut Igloo<T0>, arg1: 0x2::object::ID, arg2: &0x2::tx_context::TxContext) {
        assert_owner_or_backup<T0>(arg0, arg2);
        let v0 = pop_exit<T0, T1>(arg0, arg1);
        let Exit {
            id       : v1,
            by       : _,
            funds    : v3,
            ready_at : _,
            tracked  : v5,
            cost     : v6,
        } = v0;
        0x2::object::delete(v1);
        put<T0, T1>(arg0, v3);
        if (v5 > 0) {
            let v7 = position_mut<T0, T1>(arg0);
            v7.tracked = v7.tracked + v5;
            v7.cost = v7.cost + v6;
        };
        let v8 = ExitCancelled{
            igloo : 0x2::object::id<Igloo<T0>>(arg0),
            exit  : arg1,
        };
        0x2::event::emit<ExitCancelled>(v8);
    }

    public fun check<T0, T1>(arg0: &Igloo<T0>, arg1: u64, arg2: &0x2::clock::Clock) : u8 {
        let v0 = 0x2::clock::timestamp_ms(arg2);
        let v1 = last_loss<T0>(arg0, name<T1>());
        let v2 = if (0x1::option::is_some<u64>(&v1)) {
            0x1::option::some<u64>(v0 - 0x1::option::destroy_some<u64>(v1))
        } else {
            0x1::option::destroy_none<u64>(v1);
            0x1::option::none<u64>()
        };
        let v3 = &arg0.buys;
        let v4 = 0;
        let v5 = 0;
        while (v5 < 0x1::vector::length<BuyMark>(v3)) {
            if (v0 - 0x1::vector::borrow<BuyMark>(v3, v5).at < 3600000) {
                v4 = v4 + 1;
            };
            v5 = v5 + 1;
        };
        let v6 = &arg0.buys;
        let v7 = vector[];
        let v8 = 0;
        while (v8 < 0x1::vector::length<BuyMark>(v6)) {
            0x1::vector::push_back<u64>(&mut v7, 0x1::vector::borrow<BuyMark>(v6, v8).size);
            v8 = v8 + 1;
        };
        0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::rules::flags(&arg0.rules, v2, v4, &v7, arg1)
    }

    public fun claim_exit<T0, T1>(arg0: &mut Igloo<T0>, arg1: 0x2::object::ID, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T1> {
        assert_owner_or_backup<T0>(arg0, arg3);
        let v0 = pop_exit<T0, T1>(arg0, arg1);
        let Exit {
            id       : v1,
            by       : v2,
            funds    : v3,
            ready_at : v4,
            tracked  : _,
            cost     : _,
        } = v0;
        0x2::object::delete(v1);
        assert!(v2 == 0x2::tx_context::sender(arg3), 13906837064856698886);
        assert!(0x2::clock::timestamp_ms(arg2) >= v4, 13906837069155991624);
        let v7 = ExitClaimed{
            igloo : 0x2::object::id<Igloo<T0>>(arg0),
            exit  : arg1,
            by    : v2,
        };
        0x2::event::emit<ExitClaimed>(v7);
        0x2::coin::from_balance<T1>(v3, arg3)
    }

    public fun current_rules<T0>(arg0: &Igloo<T0>) : 0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::rules::Rules {
        arg0.rules
    }

    public fun deposit<T0, T1>(arg0: &mut Igloo<T0>, arg1: &0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::registry::Registry, arg2: 0x2::coin::Coin<T1>) {
        let v0 = 0x2::coin::value<T1>(&arg2);
        assert!(v0 > 0, 13906835522964488214);
        assert!((held<T0, T1>(arg0) as u128) + (v0 as u128) <= (0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::registry::deposit_cap<T1>(arg1) as u128), 13906835535849652250);
        put<T0, T1>(arg0, 0x2::coin::into_balance<T1>(arg2));
        let v1 = Deposited{
            igloo  : 0x2::object::id<Igloo<T0>>(arg0),
            coin   : name<T1>(),
            amount : v0,
        };
        0x2::event::emit<Deposited>(v1);
    }

    public fun discard_trade_cap(arg0: TradeCap) {
        let TradeCap {
            id    : v0,
            igloo : _,
        } = arg0;
        0x2::object::delete(v0);
    }

    public fun freeze_buy<T0, T1>(arg0: &mut Igloo<T0>, arg1: &0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::registry::Registry, arg2: Access, arg3: 0x2::object::ID, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        assert_trade<T0, T1>(arg0, &arg2, arg4);
        assert!(can_buy_in<T0>(arg0, arg1, arg3, arg5), 13906836321829060640);
        let v0 = check<T0, T1>(arg0, arg4, arg5);
        assert!(v0 != 0, 13906836330419257380);
        assert!(0x2::object_table::length<0x2::object::ID, IceBlock<T0>>(&arg0.ice) < 8, 13906836334714355750);
        let v1 = arg2.agent;
        spend_budget<T0>(arg0, v1, arg4);
        let v2 = 0x2::clock::timestamp_ms(arg5);
        let v3 = take<T0, T0>(arg0, arg4);
        let v4 = IceBlock<T0>{
            id            : 0x2::object::new(arg6),
            coin          : name<T1>(),
            pool          : arg3,
            funds         : v3,
            agent         : v1,
            flags         : v0,
            frozen_at     : v2,
            thaw_at       : v2 + 0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::rules::freeze_ms(&arg0.rules),
            lofi_added_ms : 0,
            chilled       : false,
        };
        let v5 = 0x2::object::id<IceBlock<T0>>(&v4);
        let v6 = Frozen{
            igloo   : 0x2::object::id<Igloo<T0>>(arg0),
            block   : v5,
            coin    : v4.coin,
            pool    : arg3,
            amount  : arg4,
            flags   : v0,
            thaw_at : v4.thaw_at,
            agent   : v1,
        };
        0x2::event::emit<Frozen>(v6);
        0x2::object_table::add<0x2::object::ID, IceBlock<T0>>(&mut arg0.ice, v5, v4);
        arg0.tally.frozen = arg0.tally.frozen + 1;
        v5
    }

    fun give_budget<T0>(arg0: &mut Igloo<T0>, arg1: 0x1::option::Option<0x2::object::ID>, arg2: u64) {
        if (0x1::option::is_some<0x2::object::ID>(&arg1)) {
            let v0 = 0x1::option::destroy_some<0x2::object::ID>(arg1);
            if (0x2::vec_map::contains<0x2::object::ID, Agent>(&arg0.agents, &v0)) {
                let v1 = &mut 0x2::vec_map::get_mut<0x2::object::ID, Agent>(&mut arg0.agents, &v0).budget;
                *v1 = *v1 + arg2;
            };
        } else {
            0x1::option::destroy_none<0x2::object::ID>(arg1);
        };
    }

    fun give_coins<T0, T1>(arg0: &mut Igloo<T0>, arg1: 0x1::option::Option<0x2::object::ID>, arg2: u64) {
        if (0x1::option::is_some<0x2::object::ID>(&arg1)) {
            let v0 = 0x1::option::destroy_some<0x2::object::ID>(arg1);
            if (arg2 > 0 && 0x2::vec_map::contains<0x2::object::ID, Agent>(&arg0.agents, &v0)) {
                let v1 = &mut 0x2::vec_map::get_mut<0x2::object::ID, Agent>(&mut arg0.agents, &v0).coins;
                let v2 = name<T1>();
                if (0x2::vec_map::contains<0x1::type_name::TypeName, u64>(v1, &v2)) {
                    let v3 = 0x2::vec_map::get_mut<0x1::type_name::TypeName, u64>(v1, &v2);
                    *v3 = *v3 + arg2;
                } else {
                    0x2::vec_map::insert<0x1::type_name::TypeName, u64>(v1, v2, arg2);
                };
            };
        } else {
            0x1::option::destroy_none<0x2::object::ID>(arg1);
        };
    }

    public fun held<T0, T1>(arg0: &Igloo<T0>) : u64 {
        let v0 = FundsKey<T1>{dummy_field: false};
        if (0x2::bag::contains<FundsKey<T1>>(&arg0.funds, v0)) {
            0x2::balance::value<T1>(0x2::bag::borrow<FundsKey<T1>, 0x2::balance::Balance<T1>>(&arg0.funds, v0))
        } else {
            0
        }
    }

    public fun ice_count<T0>(arg0: &Igloo<T0>) : u64 {
        0x2::object_table::length<0x2::object::ID, IceBlock<T0>>(&arg0.ice)
    }

    public fun issue_trade_cap<T0>(arg0: &mut Igloo<T0>, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) : TradeCap {
        assert_owner<T0>(arg0, arg2);
        assert!(0x2::vec_map::length<0x2::object::ID, Agent>(&arg0.agents) < 8, 13906835707647950868);
        let v0 = TradeCap{
            id    : 0x2::object::new(arg2),
            igloo : 0x2::object::id<Igloo<T0>>(arg0),
        };
        let v1 = Agent{
            budget : arg1,
            coins  : 0x2::vec_map::empty<0x1::type_name::TypeName, u64>(),
        };
        0x2::vec_map::insert<0x2::object::ID, Agent>(&mut arg0.agents, 0x2::object::id<TradeCap>(&v0), v1);
        let v2 = AgentHired{
            igloo  : v0.igloo,
            agent  : 0x2::object::id<TradeCap>(&v0),
            budget : arg1,
        };
        0x2::event::emit<AgentHired>(v2);
        v0
    }

    fun last_loss<T0>(arg0: &Igloo<T0>, arg1: 0x1::type_name::TypeName) : 0x1::option::Option<u64> {
        if (0x2::table::contains<0x1::type_name::TypeName, Position>(&arg0.positions, arg1)) {
            0x2::table::borrow<0x1::type_name::TypeName, Position>(&arg0.positions, arg1).last_loss_at
        } else {
            0x1::option::none<u64>()
        }
    }

    public fun lofi_add_time<T0>(arg0: &mut Igloo<T0>, arg1: &0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::registry::Registry, arg2: &0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::registry::LofiCap, arg3: 0x2::object::ID, arg4: u64, arg5: &0x2::clock::Clock) {
        assert!(0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::registry::is_active_lofi(arg1, arg2), 13906836613888671804);
        let v0 = 0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::rules::ai_max_ms(&arg0.rules);
        let v1 = 0x2::object::id<Igloo<T0>>(arg0);
        let v2 = block_mut<T0>(arg0, arg3);
        assert!(0x2::clock::timestamp_ms(arg5) < v2.thaw_at, 13906836631067492396);
        let v3 = if (arg4 > 0) {
            if (arg4 <= v0) {
                v2.lofi_added_ms + arg4 <= v0
            } else {
                false
            }
        } else {
            false
        };
        assert!(v3, 13906836635363377210);
        v2.lofi_added_ms = v2.lofi_added_ms + arg4;
        v2.thaw_at = v2.thaw_at + arg4;
        let v4 = LofiAdded{
            igloo    : v1,
            block    : arg3,
            added_ms : arg4,
            thaw_at  : v2.thaw_at,
        };
        0x2::event::emit<LofiAdded>(v4);
    }

    fun name<T0>() : 0x1::type_name::TypeName {
        0x1::type_name::with_defining_ids<T0>()
    }

    public fun open<T0>(arg0: &mut 0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::registry::Registry, arg1: 0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::rules::Rules, arg2: 0x1::option::Option<address>, arg3: &mut 0x2::tx_context::TxContext) : Igloo<T0> {
        assert!(0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::registry::is_quote<T0>(arg0), 13906835394114682890);
        let v0 = IglooKey<T0>{pos0: 0x2::tx_context::sender(arg3)};
        assert!(!0x2::derived_object::exists<IglooKey<T0>>(0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::registry::uid(arg0), v0), 13906835402704486408);
        let v1 = Tally{
            calm_buys : 0,
            frozen    : 0,
            cancelled : 0,
            confirmed : 0,
            sells     : 0,
        };
        let v2 = Igloo<T0>{
            id             : 0x2::derived_object::claim<IglooKey<T0>>(0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::registry::uid_mut(arg0), v0),
            owner          : 0x2::tx_context::sender(arg3),
            backup         : arg2,
            rules          : arg1,
            pending_rules  : 0x1::option::none<Pending<0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::rules::Rules>>(),
            pending_backup : 0x1::option::none<Pending<address>>(),
            own_pools      : 0x2::vec_map::empty<0x2::object::ID, u64>(),
            funds          : 0x2::bag::new(arg3),
            positions      : 0x2::table::new<0x1::type_name::TypeName, Position>(arg3),
            buys           : 0x1::vector::empty<BuyMark>(),
            ice            : 0x2::object_table::new<0x2::object::ID, IceBlock<T0>>(arg3),
            exits          : 0x2::object_bag::new(arg3),
            agents         : 0x2::vec_map::empty<0x2::object::ID, Agent>(),
            trading        : false,
            tally          : v1,
        };
        let v3 = Opened{
            igloo : 0x2::object::id<Igloo<T0>>(&v2),
            owner : v2.owner,
            quote : name<T0>(),
        };
        0x2::event::emit<Opened>(v3);
        v2
    }

    fun own_pool_open<T0>(arg0: &Igloo<T0>, arg1: 0x2::object::ID, arg2: &0x2::clock::Clock) : bool {
        0x2::vec_map::contains<0x2::object::ID, u64>(&arg0.own_pools, &arg1) && 0x2::clock::timestamp_ms(arg2) >= *0x2::vec_map::get<0x2::object::ID, u64>(&arg0.own_pools, &arg1)
    }

    public fun owner<T0>(arg0: &Igloo<T0>) : address {
        arg0.owner
    }

    fun pop_block<T0>(arg0: &mut Igloo<T0>, arg1: 0x2::object::ID) : IceBlock<T0> {
        assert!(0x2::object_table::contains<0x2::object::ID, IceBlock<T0>>(&arg0.ice, arg1), 13906838237384998952);
        0x2::object_table::remove<0x2::object::ID, IceBlock<T0>>(&mut arg0.ice, arg1)
    }

    fun pop_exit<T0, T1>(arg0: &mut Igloo<T0>, arg1: 0x2::object::ID) : Exit<T1> {
        assert!(0x2::object_bag::contains_with_type<0x2::object::ID, Exit<T1>>(&arg0.exits, arg1), 13906838280337031244);
        0x2::object_bag::remove<0x2::object::ID, Exit<T1>>(&mut arg0.exits, arg1)
    }

    public fun position<T0, T1>(arg0: &Igloo<T0>) : (u64, u64) {
        let v0 = name<T1>();
        if (!0x2::table::contains<0x1::type_name::TypeName, Position>(&arg0.positions, v0)) {
            return (0, 0)
        };
        let v1 = 0x2::table::borrow<0x1::type_name::TypeName, Position>(&arg0.positions, v0);
        (v1.tracked, v1.cost)
    }

    fun position_mut<T0, T1>(arg0: &mut Igloo<T0>) : &mut Position {
        let v0 = name<T1>();
        if (!0x2::table::contains<0x1::type_name::TypeName, Position>(&arg0.positions, v0)) {
            let v1 = Position{
                tracked      : 0,
                cost         : 0,
                last_loss_at : 0x1::option::none<u64>(),
            };
            0x2::table::add<0x1::type_name::TypeName, Position>(&mut arg0.positions, v0, v1);
        };
        0x2::table::borrow_mut<0x1::type_name::TypeName, Position>(&mut arg0.positions, v0)
    }

    fun put<T0, T1>(arg0: &mut Igloo<T0>, arg1: 0x2::balance::Balance<T1>) {
        if (0x2::balance::value<T1>(&arg1) == 0) {
            0x2::balance::destroy_zero<T1>(arg1);
            return
        };
        let v0 = FundsKey<T1>{dummy_field: false};
        if (!0x2::bag::contains<FundsKey<T1>>(&arg0.funds, v0)) {
            0x2::bag::add<FundsKey<T1>, 0x2::balance::Balance<T1>>(&mut arg0.funds, v0, 0x2::balance::zero<T1>());
        };
        0x2::balance::join<T1>(0x2::bag::borrow_mut<FundsKey<T1>, 0x2::balance::Balance<T1>>(&mut arg0.funds, v0), arg1);
    }

    public fun receive_coin<T0, T1>(arg0: &mut Igloo<T0>, arg1: 0x2::transfer::Receiving<0x2::coin::Coin<T1>>, arg2: &0x2::tx_context::TxContext) {
        assert_owner_or_backup<T0>(arg0, arg2);
        let v0 = 0x2::transfer::public_receive<0x2::coin::Coin<T1>>(&mut arg0.id, arg1);
        let v1 = Deposited{
            igloo  : 0x2::object::id<Igloo<T0>>(arg0),
            coin   : name<T1>(),
            amount : 0x2::coin::value<T1>(&v0),
        };
        0x2::event::emit<Deposited>(v1);
        put<T0, T1>(arg0, 0x2::coin::into_balance<T1>(v0));
    }

    public fun receive_funds<T0, T1>(arg0: &mut Igloo<T0>, arg1: u64, arg2: &0x2::tx_context::TxContext) {
        assert_owner_or_backup<T0>(arg0, arg2);
        let v0 = 0x2::balance::redeem_funds<T1>(0x2::balance::withdraw_funds_from_object<T1>(&mut arg0.id, arg1));
        let v1 = Deposited{
            igloo  : 0x2::object::id<Igloo<T0>>(arg0),
            coin   : name<T1>(),
            amount : arg1,
        };
        0x2::event::emit<Deposited>(v1);
        put<T0, T1>(arg0, v0);
    }

    public fun remove_backup<T0>(arg0: &mut Igloo<T0>, arg1: &0x2::tx_context::TxContext) {
        assert_owner<T0>(arg0, arg1);
        arg0.backup = 0x1::option::none<address>();
        arg0.pending_backup = 0x1::option::none<Pending<address>>();
        let v0 = BackupChanged{
            igloo  : 0x2::object::id<Igloo<T0>>(arg0),
            backup : arg0.backup,
        };
        0x2::event::emit<BackupChanged>(v0);
    }

    public fun remove_pool<T0>(arg0: &mut Igloo<T0>, arg1: 0x2::object::ID, arg2: &0x2::tx_context::TxContext) {
        assert_owner<T0>(arg0, arg2);
        let (_, _) = 0x2::vec_map::remove<0x2::object::ID, u64>(&mut arg0.own_pools, &arg1);
        let v2 = PoolRemoved{
            igloo : 0x2::object::id<Igloo<T0>>(arg0),
            pool  : arg1,
        };
        0x2::event::emit<PoolRemoved>(v2);
    }

    public fun request_exit<T0, T1>(arg0: &mut Igloo<T0>, arg1: u64, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        assert_owner_or_backup<T0>(arg0, arg3);
        assert!(arg1 > 0, 13906836936008728598);
        let v0 = take<T0, T1>(arg0, arg1);
        trim_agents<T0, T1>(arg0);
        let (v1, v2) = uncount<T0, T1>(arg0);
        let v3 = Exit<T1>{
            id       : 0x2::object::new(arg3),
            by       : 0x2::tx_context::sender(arg3),
            funds    : v0,
            ready_at : 0x2::clock::timestamp_ms(arg2) + 0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::rules::exit_delay_ms(&arg0.rules),
            tracked  : v1,
            cost     : v2,
        };
        let v4 = 0x2::object::id<Exit<T1>>(&v3);
        let v5 = ExitRequested{
            igloo    : 0x2::object::id<Igloo<T0>>(arg0),
            exit     : v4,
            coin     : name<T1>(),
            amount   : arg1,
            by       : v3.by,
            ready_at : v3.ready_at,
        };
        0x2::event::emit<ExitRequested>(v5);
        0x2::object_bag::add<0x2::object::ID, Exit<T1>>(&mut arg0.exits, v4, v3);
        v4
    }

    public fun revoke_trade_cap<T0>(arg0: &mut Igloo<T0>, arg1: 0x2::object::ID, arg2: &0x2::tx_context::TxContext) {
        assert_owner_or_backup<T0>(arg0, arg2);
        assert!(0x2::vec_map::contains<0x2::object::ID, Agent>(&arg0.agents, &arg1), 13906835754892197902);
        let (_, _) = 0x2::vec_map::remove<0x2::object::ID, Agent>(&mut arg0.agents, &arg1);
        let v2 = AgentRevoked{
            igloo : 0x2::object::id<Igloo<T0>>(arg0),
            agent : arg1,
        };
        0x2::event::emit<AgentRevoked>(v2);
    }

    fun ripe<T0: copy + drop + store>(arg0: &mut 0x1::option::Option<Pending<T0>>, arg1: &0x2::clock::Clock) : T0 {
        assert!(0x1::option::is_some<Pending<T0>>(arg0), 13906838306106441798);
        let Pending {
            value    : v0,
            ready_at : v1,
        } = 0x1::option::extract<Pending<T0>>(arg0);
        let v2 = 0x2::clock::timestamp_ms(arg1);
        assert!(v2 >= v1, 13906838318991474760);
        assert!(v2 < v1 + 86400000, 13906838323286573130);
        v0
    }

    public fun sell_order<T0, T1>(arg0: &Igloo<T0>, arg1: Access, arg2: 0x2::object::ID, arg3: u64, arg4: u64) : SellOrder<T1> {
        assert_trade<T0, T1>(arg0, &arg1, arg3);
        assert!(arg4 > 0, 13906835991115923478);
        SellOrder<T1>{
            igloo   : arg1.igloo,
            agent   : arg1.agent,
            pool    : arg2,
            amount  : arg3,
            min_out : arg4,
        }
    }

    public fun set_backup<T0>(arg0: &mut Igloo<T0>, arg1: address, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) {
        assert_owner<T0>(arg0, arg3);
        let v0 = 0x2::clock::timestamp_ms(arg2) + 0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::rules::exit_delay_ms(&arg0.rules);
        let v1 = Pending<address>{
            value    : arg1,
            ready_at : v0,
        };
        arg0.pending_backup = 0x1::option::some<Pending<address>>(v1);
        let v2 = BackupQueued{
            igloo    : 0x2::object::id<Igloo<T0>>(arg0),
            backup   : arg1,
            ready_at : v0,
        };
        0x2::event::emit<BackupQueued>(v2);
    }

    public fun set_rules<T0>(arg0: &mut Igloo<T0>, arg1: 0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::rules::Rules, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) {
        assert_owner<T0>(arg0, arg3);
        if (0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::rules::is_loosening(&arg0.rules, &arg1)) {
            let v0 = 0x2::clock::timestamp_ms(arg2) + 0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::rules::exit_delay_ms(&arg0.rules);
            let v1 = Pending<0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::rules::Rules>{
                value    : arg1,
                ready_at : v0,
            };
            arg0.pending_rules = 0x1::option::some<Pending<0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::rules::Rules>>(v1);
            let v2 = RulesQueued{
                igloo    : 0x2::object::id<Igloo<T0>>(arg0),
                rules    : arg1,
                ready_at : v0,
            };
            0x2::event::emit<RulesQueued>(v2);
        } else {
            arg0.rules = arg1;
            arg0.pending_rules = 0x1::option::none<Pending<0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::rules::Rules>>();
            let v3 = RulesChanged{
                igloo : 0x2::object::id<Igloo<T0>>(arg0),
                rules : arg1,
            };
            0x2::event::emit<RulesChanged>(v3);
        };
    }

    public fun settle_buy<T0, T1, T2: drop>(arg0: &mut Igloo<T0>, arg1: T2, arg2: BuyTicket<T0, T1>, arg3: 0x2::balance::Balance<T1>, arg4: 0x2::balance::Balance<T0>, arg5: &0x2::clock::Clock) {
        let BuyTicket {
            igloo   : v0,
            adapter : v1,
            agent   : v2,
            block   : v3,
            amount  : v4,
            min_out : v5,
        } = arg2;
        let v6 = v3;
        assert!(v0 == 0x2::object::id<Igloo<T0>>(arg0) && v1 == name<T2>(), 13906836180097105982);
        assert!(0x2::balance::value<T1>(&arg3) >= v5, 13906836184392335426);
        assert!(0x2::balance::value<T0>(&arg4) < v4, 13906836188687433796);
        arg0.trading = false;
        let v7 = v4 - 0x2::balance::value<T0>(&arg4);
        let v8 = 0x2::balance::value<T1>(&arg3);
        give_budget<T0>(arg0, v2, v4 - v7);
        give_coins<T0, T1>(arg0, v2, v8);
        put<T0, T0>(arg0, arg4);
        put<T0, T1>(arg0, arg3);
        let v9 = position_mut<T0, T1>(arg0);
        v9.tracked = v9.tracked + v8;
        v9.cost = v9.cost + v7;
        if (0x1::vector::length<BuyMark>(&arg0.buys) == 0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::rules::ring()) {
            0x1::vector::remove<BuyMark>(&mut arg0.buys, 0);
        };
        let v10 = BuyMark{
            at   : 0x2::clock::timestamp_ms(arg5),
            size : v7,
        };
        0x1::vector::push_back<BuyMark>(&mut arg0.buys, v10);
        if (0x1::option::is_some<0x2::object::ID>(&v6)) {
            arg0.tally.confirmed = arg0.tally.confirmed + 1;
        } else {
            arg0.tally.calm_buys = arg0.tally.calm_buys + 1;
        };
        let v11 = Bought{
            igloo    : v0,
            coin     : name<T1>(),
            spent    : v7,
            received : v8,
            block    : v6,
            agent    : v2,
        };
        0x2::event::emit<Bought>(v11);
    }

    public fun settle_sell<T0, T1, T2: drop>(arg0: &mut Igloo<T0>, arg1: T2, arg2: SellTicket<T0, T1>, arg3: 0x2::balance::Balance<T0>, arg4: 0x2::balance::Balance<T1>, arg5: &0x2::clock::Clock) {
        let SellTicket {
            igloo   : v0,
            adapter : v1,
            agent   : v2,
            amount  : v3,
            min_out : v4,
        } = arg2;
        assert!(v0 == 0x2::object::id<Igloo<T0>>(arg0) && v1 == name<T2>(), 13906836789982462014);
        assert!(0x2::balance::value<T0>(&arg3) >= v4, 13906836794277691458);
        assert!(0x2::balance::value<T1>(&arg4) < v3, 13906836798572789828);
        arg0.trading = false;
        let v5 = v3 - 0x2::balance::value<T1>(&arg4);
        let v6 = 0x2::balance::value<T0>(&arg3);
        give_coins<T0, T1>(arg0, v2, 0x2::balance::value<T1>(&arg4));
        put<T0, T1>(arg0, arg4);
        put<T0, T0>(arg0, arg3);
        trim_agents<T0, T1>(arg0);
        let v7 = position_mut<T0, T1>(arg0);
        let v8 = 0x1::u64::min(v5, v7.tracked);
        let v9 = false;
        if (v8 > 0) {
            let v10 = share_of(v7.cost, v8, v7.tracked);
            let v11 = share_of(v6, v8, v5) < v10;
            v9 = v11;
            v7.tracked = v7.tracked - v8;
            v7.cost = v7.cost - v10;
            if (v11) {
                v7.last_loss_at = 0x1::option::some<u64>(0x2::clock::timestamp_ms(arg5));
            };
        };
        arg0.tally.sells = arg0.tally.sells + 1;
        let v12 = Sold{
            igloo     : v0,
            coin      : name<T1>(),
            sold      : v5,
            received  : v6,
            at_a_loss : v9,
            agent     : v2,
        };
        0x2::event::emit<Sold>(v12);
    }

    public fun share<T0>(arg0: Igloo<T0>) {
        0x2::transfer::share_object<Igloo<T0>>(arg0);
    }

    fun share_of(arg0: u64, arg1: u64, arg2: u64) : u64 {
        (((arg0 as u128) * (arg1 as u128) / (arg2 as u128)) as u64)
    }

    fun spend_budget<T0>(arg0: &mut Igloo<T0>, arg1: 0x1::option::Option<0x2::object::ID>, arg2: u64) {
        if (0x1::option::is_some<0x2::object::ID>(&arg1)) {
            let v0 = 0x1::option::destroy_some<0x2::object::ID>(arg1);
            assert!(0x2::vec_map::contains<0x2::object::ID, Agent>(&arg0.agents, &v0), 13906837859426172942);
            let v1 = &mut 0x2::vec_map::get_mut<0x2::object::ID, Agent>(&mut arg0.agents, &v0).budget;
            assert!(*v1 >= arg2, 13906837868016238608);
            *v1 = *v1 - arg2;
        } else {
            0x1::option::destroy_none<0x2::object::ID>(arg1);
        };
    }

    fun spend_coins<T0, T1>(arg0: &mut Igloo<T0>, arg1: 0x1::option::Option<0x2::object::ID>, arg2: u64) {
        if (0x1::option::is_some<0x2::object::ID>(&arg1)) {
            let v0 = 0x1::option::destroy_some<0x2::object::ID>(arg1);
            assert!(0x2::vec_map::contains<0x2::object::ID, Agent>(&arg0.agents, &v0), 13906837928145649678);
            assert!(agent_coins<T0, T1>(arg0, v0) >= arg2, 13906837932440879122);
            let v1 = name<T1>();
            let v2 = 0x2::vec_map::get_mut<0x1::type_name::TypeName, u64>(&mut 0x2::vec_map::get_mut<0x2::object::ID, Agent>(&mut arg0.agents, &v0).coins, &v1);
            *v2 = *v2 - arg2;
        } else {
            0x1::option::destroy_none<0x2::object::ID>(arg1);
        };
    }

    fun start_trade<T0>(arg0: &mut Igloo<T0>, arg1: 0x2::object::ID) {
        assert!(arg1 == 0x2::object::id<Igloo<T0>>(arg0), 13906837721987088396);
        assert!(!arg0.trading, 13906837726285463616);
        arg0.trading = true;
    }

    fun take<T0, T1>(arg0: &mut Igloo<T0>, arg1: u64) : 0x2::balance::Balance<T1> {
        assert!(held<T0, T1>(arg0) >= arg1, 13906838164369506328);
        let v0 = FundsKey<T1>{dummy_field: false};
        0x2::balance::split<T1>(0x2::bag::borrow_mut<FundsKey<T1>, 0x2::balance::Balance<T1>>(&mut arg0.funds, v0), arg1)
    }

    fun take_thawed<T0>(arg0: &mut Igloo<T0>, arg1: 0x2::object::ID, arg2: &0x2::clock::Clock) : 0x2::balance::Balance<T0> {
        let v0 = pop_block<T0>(arg0, arg1);
        let IceBlock {
            id            : v1,
            coin          : v2,
            pool          : _,
            funds         : v4,
            agent         : _,
            flags         : _,
            frozen_at     : v7,
            thaw_at       : v8,
            lofi_added_ms : _,
            chilled       : _,
        } = v0;
        0x2::object::delete(v1);
        let v11 = 0x2::clock::timestamp_ms(arg2);
        assert!(v11 >= v8, 13906837773528662058);
        assert!(v11 < v8 + 3600000, 13906837777823891502);
        let v12 = last_loss<T0>(arg0, v2);
        let v13 = &v12;
        let v14 = if (0x1::option::is_some<u64>(v13)) {
            let v15 = 0x1::option::borrow<u64>(v13);
            *v15 > v7 && v11 - *v15 < 0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::rules::rebuy_window_ms(&arg0.rules)
        } else {
            false
        };
        assert!(!v14, 13906837790708924464);
        v4
    }

    public fun tally<T0>(arg0: &Igloo<T0>) : (u64, u64, u64, u64, u64) {
        let v0 = &arg0.tally;
        (v0.calm_buys, v0.frozen, v0.cancelled, v0.confirmed, v0.sells)
    }

    public fun thaw_at<T0>(arg0: &Igloo<T0>, arg1: 0x2::object::ID) : u64 {
        0x2::object_table::borrow<0x2::object::ID, IceBlock<T0>>(&arg0.ice, arg1).thaw_at
    }

    public fun thaw_order<T0, T1>(arg0: &Igloo<T0>, arg1: 0x2::object::ID, arg2: u64, arg3: &0x2::tx_context::TxContext) : BuyOrder<T1> {
        assert_owner<T0>(arg0, arg3);
        assert!(0x2::object_table::contains<0x2::object::ID, IceBlock<T0>>(&arg0.ice, arg1), 13906835896627822632);
        assert!(arg2 > 0, 13906835900921610262);
        let v0 = 0x2::object_table::borrow<0x2::object::ID, IceBlock<T0>>(&arg0.ice, arg1);
        assert!(v0.coin == name<T1>(), 13906835909513379890);
        BuyOrder<T1>{
            igloo   : 0x2::object::id<Igloo<T0>>(arg0),
            agent   : 0x1::option::none<0x2::object::ID>(),
            block   : 0x1::option::some<0x2::object::ID>(arg1),
            pool    : v0.pool,
            amount  : 0x2::balance::value<T0>(&v0.funds),
            min_out : arg2,
        }
    }

    fun trim_agents<T0, T1>(arg0: &mut Igloo<T0>) {
        let v0 = held<T0, T1>(arg0);
        let v1 = name<T1>();
        let v2 = 0;
        while (v2 < 0x2::vec_map::length<0x2::object::ID, Agent>(&arg0.agents)) {
            let (_, v4) = 0x2::vec_map::get_entry_by_idx_mut<0x2::object::ID, Agent>(&mut arg0.agents, v2);
            if (0x2::vec_map::contains<0x1::type_name::TypeName, u64>(&v4.coins, &v1)) {
                let v5 = 0x2::vec_map::get_mut<0x1::type_name::TypeName, u64>(&mut v4.coins, &v1);
                *v5 = 0x1::u64::min(*v5, v0);
                v0 = v0 - *v5;
            };
            v2 = v2 + 1;
        };
    }

    fun uncount<T0, T1>(arg0: &mut Igloo<T0>) : (u64, u64) {
        let v0 = held<T0, T1>(arg0);
        if (!0x2::table::contains<0x1::type_name::TypeName, Position>(&arg0.positions, name<T1>())) {
            return (0, 0)
        };
        let v1 = position_mut<T0, T1>(arg0);
        if (v1.tracked <= v0) {
            return (0, 0)
        };
        let v2 = v1.tracked - v0;
        let v3 = share_of(v1.cost, v2, v1.tracked);
        v1.tracked = v0;
        v1.cost = v1.cost - v3;
        (v2, v3)
    }

    // decompiled from Move bytecode v7
}

