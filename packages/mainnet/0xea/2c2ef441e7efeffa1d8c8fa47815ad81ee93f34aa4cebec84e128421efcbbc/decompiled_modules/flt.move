module 0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt {
    struct FLT has drop {
        dummy_field: bool,
    }

    struct AdminCap has store, key {
        id: 0x2::object::UID,
    }

    struct GrantCap has store, key {
        id: 0x2::object::UID,
    }

    struct Mint has key {
        id: 0x2::object::UID,
        version: u64,
        treasury: 0x2::coin::TreasuryCap<FLT>,
        first_grant: u64,
        daily_grant: u64,
        lifetime_cap: u64,
        grant_caps: 0x2::vec_set::VecSet<0x2::object::ID>,
        games: 0x2::vec_set::VecSet<0x1::type_name::TypeName>,
        pending: 0x2::table::Table<address, vector<u8>>,
        identities: 0x2::table::Table<vector<u8>, address>,
        accounts: 0x2::table::Table<address, 0x2::object::ID>,
        pq_keys: 0x2::table::Table<address, bool>,
    }

    struct Account has key {
        id: 0x2::object::UID,
        owner: address,
        delegate: 0x1::option::Option<address>,
        identity: vector<u8>,
        balance: 0x2::balance::Balance<FLT>,
        granted: u64,
        last_day: u64,
    }

    struct Authorized has copy, drop {
        wallet: address,
    }

    struct KeyApproved has copy, drop {
        key: address,
    }

    struct KeyRevoked has copy, drop {
        key: address,
    }

    struct Registered has copy, drop {
        account: 0x2::object::ID,
        owner: address,
        delegate: address,
    }

    struct Granted has copy, drop {
        account: 0x2::object::ID,
        owner: address,
        amount: u64,
        granted: u64,
        day: u64,
    }

    struct DelegateSet has copy, drop {
        account: 0x2::object::ID,
        delegate: 0x1::option::Option<address>,
    }

    struct Staked has copy, drop {
        account: 0x2::object::ID,
        game: 0x1::type_name::TypeName,
        amount: u64,
    }

    struct Paid has copy, drop {
        account: 0x2::object::ID,
        game: 0x1::type_name::TypeName,
        amount: u64,
    }

    struct GrantAmountsSet has copy, drop {
        first_grant: u64,
        daily_grant: u64,
        lifetime_cap: u64,
    }

    struct AdminGranted has copy, drop {
        account: 0x2::object::ID,
        owner: address,
        amount: u64,
    }

    struct GrantCapIssued has copy, drop {
        id: 0x2::object::ID,
    }

    struct GrantCapRevoked has copy, drop {
        id: 0x2::object::ID,
    }

    struct GameAllowed has copy, drop {
        game: 0x1::type_name::TypeName,
    }

    struct GameRemoved has copy, drop {
        game: 0x1::type_name::TypeName,
    }

    struct Migrated has copy, drop {
        from: u64,
        to: u64,
    }

    public fun balance(arg0: &Account) : u64 {
        0x2::balance::value<FLT>(&arg0.balance)
    }

    public fun total_supply(arg0: &Mint) : u64 {
        0x2::coin::total_supply<FLT>(&arg0.treasury)
    }

    public fun account_of(arg0: &Mint, arg1: address) : 0x1::option::Option<0x2::object::ID> {
        if (0x2::table::contains<address, 0x2::object::ID>(&arg0.accounts, arg1)) {
            0x1::option::some<0x2::object::ID>(*0x2::table::borrow<address, 0x2::object::ID>(&arg0.accounts, arg1))
        } else {
            0x1::option::none<0x2::object::ID>()
        }
    }

    public fun admin_grant(arg0: &mut Mint, arg1: &AdminCap, arg2: &mut Account, arg3: u64) {
        check_version(arg0);
        assert!(arg3 > 0, 14);
        0x2::balance::join<FLT>(&mut arg2.balance, 0x2::coin::mint_balance<FLT>(&mut arg0.treasury, arg3 * 1000000000));
        let v0 = AdminGranted{
            account : 0x2::object::id<Account>(arg2),
            owner   : arg2.owner,
            amount  : arg3,
        };
        0x2::event::emit<AdminGranted>(v0);
    }

    public fun allow_game<T0: drop>(arg0: &mut Mint, arg1: &AdminCap) {
        check_version(arg0);
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        0x2::vec_set::insert<0x1::type_name::TypeName>(&mut arg0.games, v0);
        let v1 = GameAllowed{game: v0};
        0x2::event::emit<GameAllowed>(v1);
    }

    fun approve(arg0: &mut Mint, arg1: address) {
        if (0x2::table::contains<address, bool>(&arg0.pq_keys, arg1)) {
            return
        };
        0x2::table::add<address, bool>(&mut arg0.pq_keys, arg1, true);
        let v0 = KeyApproved{key: arg1};
        0x2::event::emit<KeyApproved>(v0);
    }

    public fun approve_key(arg0: &mut Mint, arg1: &GrantCap, arg2: address) {
        check_version(arg0);
        let v0 = 0x2::object::id<GrantCap>(arg1);
        assert!(0x2::vec_set::contains<0x2::object::ID>(&arg0.grant_caps, &v0), 0);
        approve(arg0, arg2);
    }

    fun assert_game<T0: drop>(arg0: &Mint) : 0x1::type_name::TypeName {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        assert!(0x2::vec_set::contains<0x1::type_name::TypeName>(&arg0.games, &v0), 6);
        v0
    }

    public fun assert_grant_cap(arg0: &Mint, arg1: &GrantCap) {
        let v0 = 0x2::object::id<GrantCap>(arg1);
        assert!(0x2::vec_set::contains<0x2::object::ID>(&arg0.grant_caps, &v0), 0);
    }

    public fun assert_pq_key(arg0: &Mint, arg1: address) {
        assert!(0x2::table::contains<address, bool>(&arg0.pq_keys, arg1), 15);
    }

    public fun authorize(arg0: &mut Mint, arg1: &GrantCap, arg2: address, arg3: vector<u8>) {
        check_version(arg0);
        let v0 = 0x2::object::id<GrantCap>(arg1);
        assert!(0x2::vec_set::contains<0x2::object::ID>(&arg0.grant_caps, &v0), 0);
        assert!(0x1::vector::length<u8>(&arg3) == 32, 1);
        assert!(!0x2::table::contains<address, 0x2::object::ID>(&arg0.accounts, arg2), 8);
        if (0x2::table::contains<vector<u8>, address>(&arg0.identities, arg3)) {
            assert!(*0x2::table::borrow<vector<u8>, address>(&arg0.identities, arg3) == arg2, 2);
        };
        if (0x2::table::contains<address, vector<u8>>(&arg0.pending, arg2)) {
            assert!(*0x2::table::borrow<address, vector<u8>>(&arg0.pending, arg2) == arg3, 3);
            return
        };
        0x2::table::add<vector<u8>, address>(&mut arg0.identities, arg3, arg2);
        0x2::table::add<address, vector<u8>>(&mut arg0.pending, arg2, arg3);
        approve(arg0, arg2);
        let v1 = Authorized{wallet: arg2};
        0x2::event::emit<Authorized>(v1);
    }

    public fun bound_wallet(arg0: &Mint, arg1: vector<u8>) : 0x1::option::Option<address> {
        if (0x2::table::contains<vector<u8>, address>(&arg0.identities, arg1)) {
            0x1::option::some<address>(*0x2::table::borrow<vector<u8>, address>(&arg0.identities, arg1))
        } else {
            0x1::option::none<address>()
        }
    }

    fun check_version(arg0: &Mint) {
        assert!(arg0.version == 1, 17);
    }

    public fun daily_grant(arg0: &Mint) : u64 {
        arg0.daily_grant
    }

    public fun delegate(arg0: &Account) : 0x1::option::Option<address> {
        arg0.delegate
    }

    public fun first_grant(arg0: &Mint) : u64 {
        arg0.first_grant
    }

    public fun grant_daily(arg0: &mut Mint, arg1: &GrantCap, arg2: &mut Account, arg3: &0x2::clock::Clock) {
        check_version(arg0);
        let v0 = 0x2::object::id<GrantCap>(arg1);
        assert!(0x2::vec_set::contains<0x2::object::ID>(&arg0.grant_caps, &v0), 0);
        let v1 = 0x2::clock::timestamp_ms(arg3) / 86400000;
        assert!(v1 > arg2.last_day, 4);
        let v2 = if (arg2.granted >= arg0.lifetime_cap) {
            0
        } else {
            arg0.lifetime_cap - arg2.granted
        };
        let v3 = 0x1::u64::min(arg0.daily_grant, v2);
        assert!(v3 > 0, 5);
        0x2::balance::join<FLT>(&mut arg2.balance, 0x2::coin::mint_balance<FLT>(&mut arg0.treasury, v3 * 1000000000));
        arg2.granted = arg2.granted + v3;
        arg2.last_day = v1;
        let v4 = Granted{
            account : 0x2::object::id<Account>(arg2),
            owner   : arg2.owner,
            amount  : v3,
            granted : arg2.granted,
            day     : v1,
        };
        0x2::event::emit<Granted>(v4);
    }

    public fun granted(arg0: &Account) : u64 {
        arg0.granted
    }

    fun init(arg0: FLT, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin_registry::new_currency_with_otw<FLT>(arg0, 9, 0x1::string::utf8(b"FLT"), 0x1::string::utf8(b"FairLottery Ticket"), 0x1::string::utf8(b"Free play tickets for FairLottery. FLT stays in the player's game account and cannot be transferred or sold."), 0x1::string::utf8(b""), arg1);
        0x2::transfer::public_transfer<0x2::coin_registry::MetadataCap<FLT>>(0x2::coin_registry::finalize<FLT>(v0, arg1), 0x2::tx_context::sender(arg1));
        let v2 = Mint{
            id           : 0x2::object::new(arg1),
            version      : 1,
            treasury     : v1,
            first_grant  : 30,
            daily_grant  : 5,
            lifetime_cap : 100,
            grant_caps   : 0x2::vec_set::empty<0x2::object::ID>(),
            games        : 0x2::vec_set::empty<0x1::type_name::TypeName>(),
            pending      : 0x2::table::new<address, vector<u8>>(arg1),
            identities   : 0x2::table::new<vector<u8>, address>(arg1),
            accounts     : 0x2::table::new<address, 0x2::object::ID>(arg1),
            pq_keys      : 0x2::table::new<address, bool>(arg1),
        };
        0x2::transfer::share_object<Mint>(v2);
        let v3 = AdminCap{id: 0x2::object::new(arg1)};
        0x2::transfer::public_transfer<AdminCap>(v3, 0x2::tx_context::sender(arg1));
    }

    public fun is_authorized(arg0: &Mint, arg1: address) : bool {
        0x2::table::contains<address, vector<u8>>(&arg0.pending, arg1)
    }

    public fun is_game<T0: drop>(arg0: &Mint) : bool {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        0x2::vec_set::contains<0x1::type_name::TypeName>(&arg0.games, &v0)
    }

    public fun is_player(arg0: &Account, arg1: address) : bool {
        arg1 == arg0.owner || arg0.delegate == 0x1::option::some<address>(arg1)
    }

    public fun is_pq_key(arg0: &Mint, arg1: address) : bool {
        0x2::table::contains<address, bool>(&arg0.pq_keys, arg1)
    }

    public fun issue_grant_cap(arg0: &mut Mint, arg1: &AdminCap, arg2: &mut 0x2::tx_context::TxContext) : GrantCap {
        check_version(arg0);
        let v0 = GrantCap{id: 0x2::object::new(arg2)};
        let v1 = 0x2::object::id<GrantCap>(&v0);
        0x2::vec_set::insert<0x2::object::ID>(&mut arg0.grant_caps, v1);
        let v2 = GrantCapIssued{id: v1};
        0x2::event::emit<GrantCapIssued>(v2);
        v0
    }

    public fun last_day(arg0: &Account) : u64 {
        arg0.last_day
    }

    public fun lifetime_cap(arg0: &Mint) : u64 {
        arg0.lifetime_cap
    }

    public fun migrate(arg0: &mut Mint) {
        assert!(arg0.version < 1, 18);
        let v0 = Migrated{
            from : arg0.version,
            to   : 1,
        };
        0x2::event::emit<Migrated>(v0);
        arg0.version = 1;
    }

    fun open_account(arg0: &mut Mint, arg1: address, arg2: address, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        assert!(0x2::table::contains<address, vector<u8>>(&arg0.pending, arg1), 9);
        assert!(arg2 != arg1, 10);
        if (arg2 != @0x0) {
            assert_pq_key(arg0, arg2);
        };
        let v0 = 0x2::clock::timestamp_ms(arg3) / 86400000;
        let v1 = 0x1::u64::min(arg0.first_grant, arg0.lifetime_cap);
        let v2 = Account{
            id       : 0x2::object::new(arg4),
            owner    : arg1,
            delegate : 0x1::option::some<address>(arg2),
            identity : 0x2::table::remove<address, vector<u8>>(&mut arg0.pending, arg1),
            balance  : 0x2::coin::mint_balance<FLT>(&mut arg0.treasury, v1 * 1000000000),
            granted  : v1,
            last_day : v0,
        };
        let v3 = 0x2::object::id<Account>(&v2);
        0x2::table::add<address, 0x2::object::ID>(&mut arg0.accounts, arg1, v3);
        0x2::transfer::share_object<Account>(v2);
        let v4 = Registered{
            account  : v3,
            owner    : arg1,
            delegate : arg2,
        };
        0x2::event::emit<Registered>(v4);
        let v5 = Granted{
            account : v3,
            owner   : arg1,
            amount  : v1,
            granted : v1,
            day     : v0,
        };
        0x2::event::emit<Granted>(v5);
        v3
    }

    public fun owner(arg0: &Account) : address {
        arg0.owner
    }

    public fun pay_to_account<T0: drop>(arg0: T0, arg1: &Mint, arg2: &mut Account, arg3: 0x2::coin::Coin<FLT>) {
        0x2::balance::join<FLT>(&mut arg2.balance, 0x2::coin::into_balance<FLT>(arg3));
        let v0 = Paid{
            account : 0x2::object::id<Account>(arg2),
            game    : 0x1::type_name::with_defining_ids<T0>(),
            amount  : 0x2::coin::value<FLT>(&arg3),
        };
        0x2::event::emit<Paid>(v0);
    }

    public fun register(arg0: &mut Mint, arg1: address, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        check_version(arg0);
        let v0 = 0x2::tx_context::sender(arg3);
        open_account(arg0, v0, arg1, arg2, arg3)
    }

    public fun register_for(arg0: &mut Mint, arg1: &GrantCap, arg2: address, arg3: address, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        check_version(arg0);
        let v0 = 0x2::object::id<GrantCap>(arg1);
        assert!(0x2::vec_set::contains<0x2::object::ID>(&arg0.grant_caps, &v0), 0);
        assert!(arg3 != @0x0, 16);
        open_account(arg0, arg2, arg3, arg4, arg5)
    }

    public fun remove_game<T0: drop>(arg0: &mut Mint, arg1: &AdminCap) {
        check_version(arg0);
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        0x2::vec_set::remove<0x1::type_name::TypeName>(&mut arg0.games, &v0);
        let v1 = GameRemoved{game: v0};
        0x2::event::emit<GameRemoved>(v1);
    }

    public fun revoke_grant_cap(arg0: &mut Mint, arg1: &AdminCap, arg2: 0x2::object::ID) {
        check_version(arg0);
        0x2::vec_set::remove<0x2::object::ID>(&mut arg0.grant_caps, &arg2);
        let v0 = GrantCapRevoked{id: arg2};
        0x2::event::emit<GrantCapRevoked>(v0);
    }

    public fun revoke_key(arg0: &mut Mint, arg1: &AdminCap, arg2: address) {
        check_version(arg0);
        if (!0x2::table::contains<address, bool>(&arg0.pq_keys, arg2)) {
            return
        };
        0x2::table::remove<address, bool>(&mut arg0.pq_keys, arg2);
        let v0 = KeyRevoked{key: arg2};
        0x2::event::emit<KeyRevoked>(v0);
    }

    public fun set_delegate(arg0: &Mint, arg1: &mut Account, arg2: 0x1::option::Option<address>, arg3: &0x2::tx_context::TxContext) {
        check_version(arg0);
        assert!(0x2::tx_context::sender(arg3) == arg1.owner, 11);
        assert!(arg2 != 0x1::option::some<address>(arg1.owner), 10);
        if (0x1::option::is_some<address>(&arg2)) {
            assert_pq_key(arg0, *0x1::option::borrow<address>(&arg2));
        };
        arg1.delegate = arg2;
        let v0 = DelegateSet{
            account  : 0x2::object::id<Account>(arg1),
            delegate : arg2,
        };
        0x2::event::emit<DelegateSet>(v0);
    }

    public fun set_grant_amounts(arg0: &mut Mint, arg1: &AdminCap, arg2: u64, arg3: u64, arg4: u64) {
        check_version(arg0);
        let v0 = if (arg2 > 0) {
            if (arg2 <= arg4) {
                arg3 <= arg4
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 7);
        arg0.first_grant = arg2;
        arg0.daily_grant = arg3;
        arg0.lifetime_cap = arg4;
        let v1 = GrantAmountsSet{
            first_grant  : arg2,
            daily_grant  : arg3,
            lifetime_cap : arg4,
        };
        0x2::event::emit<GrantAmountsSet>(v1);
    }

    public fun stake_for_game<T0: drop>(arg0: T0, arg1: &Mint, arg2: &mut Account, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<FLT> {
        check_version(arg1);
        assert!(is_player(arg2, 0x2::tx_context::sender(arg4)), 12);
        assert_pq_key(arg1, 0x2::tx_context::sender(arg4));
        assert!(arg3 > 0 && arg3 <= 0x2::balance::value<FLT>(&arg2.balance), 13);
        let v0 = Staked{
            account : 0x2::object::id<Account>(arg2),
            game    : assert_game<T0>(arg1),
            amount  : arg3,
        };
        0x2::event::emit<Staked>(v0);
        0x2::coin::from_balance<FLT>(0x2::balance::split<FLT>(&mut arg2.balance, arg3), arg4)
    }

    public fun unit() : u64 {
        1000000000
    }

    public fun version(arg0: &Mint) : u64 {
        arg0.version
    }

    // decompiled from Move bytecode v7
}

