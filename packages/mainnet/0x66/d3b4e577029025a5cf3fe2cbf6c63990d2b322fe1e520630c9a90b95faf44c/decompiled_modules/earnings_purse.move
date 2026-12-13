module 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::earnings_purse {
    struct EarningsPurse has key {
        id: 0x2::object::UID,
        operator: address,
        kind: u8,
        index: u64,
        coins: 0x2::vec_set::VecSet<0x1::type_name::TypeName>,
        treasury_coins: 0x2::vec_set::VecSet<0x1::type_name::TypeName>,
    }

    struct TreasuryVault has key {
        id: 0x2::object::UID,
        destination: 0x1::option::Option<address>,
    }

    struct EarnedKey<phantom T0> has copy, drop, store {
        dummy_field: bool,
    }

    struct TreasuryShareKey<phantom T0> has copy, drop, store {
        dummy_field: bool,
    }

    struct TreasuryVaultMade has copy, drop, store {
        dummy_field: bool,
    }

    struct PurseCreated has copy, drop {
        purse: 0x2::object::ID,
        operator: address,
        kind: u8,
        index: u64,
    }

    struct TreasuryVaultCreated has copy, drop {
        treasury: 0x2::object::ID,
    }

    struct Credited has copy, drop {
        purse: 0x2::object::ID,
        coin: 0x1::type_name::TypeName,
        amount: u64,
        treasury: bool,
    }

    struct TreasuryCollected has copy, drop {
        purse: 0x1::option::Option<0x2::object::ID>,
        coin: 0x1::type_name::TypeName,
        amount: u64,
    }

    struct TreasuryDestinationSet has copy, drop {
        treasury: 0x2::object::ID,
        to: address,
    }

    struct TreasuryPaid has copy, drop {
        coin: 0x1::type_name::TypeName,
        amount: u64,
        to: address,
    }

    public(friend) fun new(arg0: address, arg1: u8, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        assert!(arg1 == 1 || arg1 == 2, 1);
        let v0 = EarningsPurse{
            id             : 0x2::object::new(arg3),
            operator       : arg0,
            kind           : arg1,
            index          : arg2,
            coins          : 0x2::vec_set::empty<0x1::type_name::TypeName>(),
            treasury_coins : 0x2::vec_set::empty<0x1::type_name::TypeName>(),
        };
        let v1 = 0x2::object::id<EarningsPurse>(&v0);
        let v2 = PurseCreated{
            purse    : v1,
            operator : arg0,
            kind     : arg1,
            index    : arg2,
        };
        0x2::event::emit_authenticated<PurseCreated>(v2);
        0x2::transfer::share_object<EarningsPurse>(v0);
        v1
    }

    fun add_money<T0: copy + drop + store, T1>(arg0: &mut 0x2::object::UID, arg1: T0, arg2: 0x2::balance::Balance<T1>) : bool {
        let v0 = !0x2::dynamic_field::exists<T0>(arg0, arg1);
        if (v0) {
            0x2::dynamic_field::add<T0, 0x2::balance::Balance<T1>>(arg0, arg1, arg2);
        } else {
            0x2::balance::join<T1>(0x2::dynamic_field::borrow_mut<T0, 0x2::balance::Balance<T1>>(arg0, arg1), arg2);
        };
        v0
    }

    fun assert_destination(arg0: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg1: address) {
        assert!(arg1 != @0x0, 4);
        assert!(!0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::is_passkey_account(arg0, arg1) && !0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::has_passkey_binding(arg0, arg1), 5);
    }

    public fun coins(arg0: &EarningsPurse) : vector<0x1::type_name::TypeName> {
        *0x2::vec_set::keys<0x1::type_name::TypeName>(&arg0.coins)
    }

    public(friend) entry fun collect_treasury<T0>(arg0: &mut EarningsPurse, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::ReefRegistry, arg2: &mut TreasuryVault) : u64 {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::assert_current(arg1);
        let v0 = treasury_share<T0>(arg0);
        if (v0 == 0) {
            return 0
        };
        let v1 = &mut arg0.id;
        let v2 = &mut arg0.treasury_coins;
        let v3 = TreasuryShareKey<T0>{dummy_field: false};
        let v4 = &mut arg2.id;
        let v5 = EarnedKey<T0>{dummy_field: false};
        add_money<EarnedKey<T0>, T0>(v4, v5, take_from<TreasuryShareKey<T0>, T0>(v1, v2, v3, v0));
        let v6 = TreasuryCollected{
            purse  : 0x1::option::some<0x2::object::ID>(0x2::object::id<EarningsPurse>(arg0)),
            coin   : 0x1::type_name::with_defining_ids<T0>(),
            amount : v0,
        };
        0x2::event::emit<TreasuryCollected>(v6);
        v0
    }

    public(friend) entry fun collect_treasury_funds<T0>(arg0: &mut TreasuryVault, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::ReefRegistry, arg2: u64) : u64 {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::assert_current(arg1);
        if (arg2 == 0) {
            return 0
        };
        let v0 = &mut arg0.id;
        let v1 = EarnedKey<T0>{dummy_field: false};
        add_money<EarnedKey<T0>, T0>(v0, v1, 0x2::balance::redeem_funds<T0>(0x2::balance::withdraw_funds_from_object<T0>(&mut arg0.id, arg2)));
        let v2 = TreasuryCollected{
            purse  : 0x1::option::none<0x2::object::ID>(),
            coin   : 0x1::type_name::with_defining_ids<T0>(),
            amount : arg2,
        };
        0x2::event::emit<TreasuryCollected>(v2);
        arg2
    }

    public(friend) entry fun create_treasury_vault(arg0: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::AdminCap, arg1: &mut 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::ReefRegistry, arg2: &mut 0x2::tx_context::TxContext) {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::assert_current(arg1);
        let v0 = TreasuryVaultMade{dummy_field: false};
        assert!(0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::mark<TreasuryVaultMade>(arg1, v0), 3);
        let v1 = TreasuryVault{
            id          : 0x2::object::new(arg2),
            destination : 0x1::option::none<address>(),
        };
        let v2 = TreasuryVaultCreated{treasury: 0x2::object::id<TreasuryVault>(&v1)};
        0x2::event::emit_authenticated<TreasuryVaultCreated>(v2);
        0x2::transfer::share_object<TreasuryVault>(v1);
    }

    public fun credit_for<T0: drop, T1>(arg0: T0, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::ReefRegistry, arg2: &mut EarningsPurse, arg3: 0x2::balance::Balance<T1>) {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::assert_earnings_payer<T0>(arg1);
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::assert_current(arg1);
        let v0 = 0x2::balance::value<T1>(&arg3);
        if (v0 == 0) {
            0x2::balance::destroy_zero<T1>(arg3);
            return
        };
        let v1 = &mut arg2.id;
        let v2 = &mut arg2.coins;
        let v3 = EarnedKey<T1>{dummy_field: false};
        put<EarnedKey<T1>, T1>(v1, v2, v3, arg3);
        let v4 = Credited{
            purse    : 0x2::object::id<EarningsPurse>(arg2),
            coin     : 0x1::type_name::with_defining_ids<T1>(),
            amount   : v0,
            treasury : false,
        };
        0x2::event::emit<Credited>(v4);
    }

    public fun credit_treasury_for<T0: drop, T1>(arg0: T0, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::ReefRegistry, arg2: &mut EarningsPurse, arg3: 0x2::balance::Balance<T1>) {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::assert_earnings_payer<T0>(arg1);
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::assert_current(arg1);
        let v0 = 0x2::balance::value<T1>(&arg3);
        if (v0 == 0) {
            0x2::balance::destroy_zero<T1>(arg3);
            return
        };
        let v1 = &mut arg2.id;
        let v2 = &mut arg2.treasury_coins;
        let v3 = TreasuryShareKey<T1>{dummy_field: false};
        put<TreasuryShareKey<T1>, T1>(v1, v2, v3, arg3);
        let v4 = Credited{
            purse    : 0x2::object::id<EarningsPurse>(arg2),
            coin     : 0x1::type_name::with_defining_ids<T1>(),
            amount   : v0,
            treasury : true,
        };
        0x2::event::emit<Credited>(v4);
    }

    public fun deposit_treasury_for<T0: drop, T1>(arg0: T0, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::ReefRegistry, arg2: &mut TreasuryVault, arg3: 0x2::balance::Balance<T1>) {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::assert_earnings_payer<T0>(arg1);
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::assert_current(arg1);
        let v0 = 0x2::balance::value<T1>(&arg3);
        if (v0 == 0) {
            0x2::balance::destroy_zero<T1>(arg3);
            return
        };
        let v1 = &mut arg2.id;
        let v2 = EarnedKey<T1>{dummy_field: false};
        add_money<EarnedKey<T1>, T1>(v1, v2, arg3);
        let v3 = TreasuryCollected{
            purse  : 0x1::option::none<0x2::object::ID>(),
            coin   : 0x1::type_name::with_defining_ids<T1>(),
            amount : v0,
        };
        0x2::event::emit<TreasuryCollected>(v3);
    }

    public fun earned<T0>(arg0: &EarningsPurse) : u64 {
        let v0 = EarnedKey<T0>{dummy_field: false};
        if (0x2::dynamic_field::exists<EarnedKey<T0>>(&arg0.id, v0)) {
            let v2 = EarnedKey<T0>{dummy_field: false};
            0x2::balance::value<T0>(0x2::dynamic_field::borrow<EarnedKey<T0>, 0x2::balance::Balance<T0>>(&arg0.id, v2))
        } else {
            0
        }
    }

    public fun index(arg0: &EarningsPurse) : u64 {
        arg0.index
    }

    public fun is_for(arg0: &EarningsPurse, arg1: u8, arg2: u64) : bool {
        arg0.kind == arg1 && arg0.index == arg2
    }

    public fun kind(arg0: &EarningsPurse) : u8 {
        arg0.kind
    }

    public fun kind_machine() : u8 {
        2
    }

    public fun kind_node() : u8 {
        1
    }

    public fun new_for<T0: drop>(arg0: T0, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::ReefRegistry, arg2: address, arg3: u8, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::assert_earnings_payer<T0>(arg1);
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::assert_current(arg1);
        assert!(arg3 == 2, 1);
        new(arg2, arg3, arg4, arg5)
    }

    public fun operator(arg0: &EarningsPurse) : address {
        arg0.operator
    }

    public(friend) entry fun pay_treasury<T0>(arg0: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::AdminCap, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::ReefRegistry, arg2: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg3: &mut TreasuryVault, arg4: &mut 0x2::tx_context::TxContext) : u64 {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::assert_current(arg1);
        assert!(0x1::option::is_some<address>(&arg3.destination), 4);
        let v0 = *0x1::option::borrow<address>(&arg3.destination);
        assert_destination(arg2, v0);
        let v1 = treasury_balance<T0>(arg3);
        assert!(v1 > 0, 6);
        let v2 = &mut arg3.id;
        let v3 = EarnedKey<T0>{dummy_field: false};
        let (v4, _) = split_money<EarnedKey<T0>, T0>(v2, v3, v1);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(v4, arg4), v0);
        let v6 = TreasuryPaid{
            coin   : 0x1::type_name::with_defining_ids<T0>(),
            amount : v1,
            to     : v0,
        };
        0x2::event::emit_authenticated<TreasuryPaid>(v6);
        v1
    }

    fun put<T0: copy + drop + store, T1>(arg0: &mut 0x2::object::UID, arg1: &mut 0x2::vec_set::VecSet<0x1::type_name::TypeName>, arg2: T0, arg3: 0x2::balance::Balance<T1>) {
        if (add_money<T0, T1>(arg0, arg2, arg3)) {
            0x2::vec_set::insert<0x1::type_name::TypeName>(arg1, 0x1::type_name::with_defining_ids<T1>());
        };
    }

    public(friend) entry fun set_treasury_destination(arg0: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::AdminCap, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::ReefRegistry, arg2: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg3: &mut TreasuryVault, arg4: address) {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::assert_current(arg1);
        assert_destination(arg2, arg4);
        arg3.destination = 0x1::option::some<address>(arg4);
        let v0 = TreasuryDestinationSet{
            treasury : 0x2::object::id<TreasuryVault>(arg3),
            to       : arg4,
        };
        0x2::event::emit_authenticated<TreasuryDestinationSet>(v0);
    }

    fun split_money<T0: copy + drop + store, T1>(arg0: &mut 0x2::object::UID, arg1: T0, arg2: u64) : (0x2::balance::Balance<T1>, bool) {
        let v0 = 0x2::dynamic_field::borrow_mut<T0, 0x2::balance::Balance<T1>>(arg0, arg1);
        let v1 = 0x2::balance::value<T1>(v0) == 0;
        if (v1) {
            0x2::balance::destroy_zero<T1>(0x2::dynamic_field::remove<T0, 0x2::balance::Balance<T1>>(arg0, arg1));
        };
        (0x2::balance::split<T1>(v0, arg2), v1)
    }

    public(friend) fun take<T0>(arg0: &mut EarningsPurse, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::ReefRegistry, arg2: u64) : 0x2::balance::Balance<T0> {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::assert_current(arg1);
        assert!(arg2 > 0 && arg2 <= earned<T0>(arg0), 2);
        let v0 = &mut arg0.id;
        let v1 = &mut arg0.coins;
        let v2 = EarnedKey<T0>{dummy_field: false};
        take_from<EarnedKey<T0>, T0>(v0, v1, v2, arg2)
    }

    fun take_from<T0: copy + drop + store, T1>(arg0: &mut 0x2::object::UID, arg1: &mut 0x2::vec_set::VecSet<0x1::type_name::TypeName>, arg2: T0, arg3: u64) : 0x2::balance::Balance<T1> {
        let (v0, v1) = split_money<T0, T1>(arg0, arg2, arg3);
        if (v1) {
            let v2 = 0x1::type_name::with_defining_ids<T1>();
            0x2::vec_set::remove<0x1::type_name::TypeName>(arg1, &v2);
        };
        v0
    }

    public fun treasury_balance<T0>(arg0: &TreasuryVault) : u64 {
        let v0 = EarnedKey<T0>{dummy_field: false};
        if (0x2::dynamic_field::exists<EarnedKey<T0>>(&arg0.id, v0)) {
            let v2 = EarnedKey<T0>{dummy_field: false};
            0x2::balance::value<T0>(0x2::dynamic_field::borrow<EarnedKey<T0>, 0x2::balance::Balance<T0>>(&arg0.id, v2))
        } else {
            0
        }
    }

    public fun treasury_coins(arg0: &EarningsPurse) : vector<0x1::type_name::TypeName> {
        *0x2::vec_set::keys<0x1::type_name::TypeName>(&arg0.treasury_coins)
    }

    public fun treasury_destination(arg0: &TreasuryVault) : 0x1::option::Option<address> {
        arg0.destination
    }

    public fun treasury_share<T0>(arg0: &EarningsPurse) : u64 {
        let v0 = TreasuryShareKey<T0>{dummy_field: false};
        if (0x2::dynamic_field::exists<TreasuryShareKey<T0>>(&arg0.id, v0)) {
            let v2 = TreasuryShareKey<T0>{dummy_field: false};
            0x2::balance::value<T0>(0x2::dynamic_field::borrow<TreasuryShareKey<T0>, 0x2::balance::Balance<T0>>(&arg0.id, v2))
        } else {
            0
        }
    }

    // decompiled from Move bytecode v7
}

