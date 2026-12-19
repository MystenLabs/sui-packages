module 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::vault {
    struct QuoteFeesKey has copy, drop, store {
        dummy_field: bool,
    }

    struct ActiveKeeperKey has copy, drop, store {
        dummy_field: bool,
    }

    struct Vault<phantom T0> has key {
        id: 0x2::object::UID,
        version: u64,
        quote: 0x2::balance::Balance<T0>,
        ddeok: 0x2::balance::Balance<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>,
        total_quote_deposited: u64,
        total_ddeok_deposited: u64,
    }

    struct KeeperCap has store, key {
        id: 0x2::object::UID,
        vault_id: 0x2::object::ID,
    }

    struct KeeperRotated has copy, drop {
        vault_id: 0x2::object::ID,
        old: 0x1::option::Option<0x2::object::ID>,
        new: 0x2::object::ID,
    }

    struct VaultCreated has copy, drop {
        vault_id: 0x2::object::ID,
        keeper_cap_id: 0x2::object::ID,
    }

    struct QuoteDeposited<phantom T0> has copy, drop {
        vault_id: 0x2::object::ID,
        sender: address,
        amount: u64,
    }

    struct QuoteFeesDeposited<phantom T0> has copy, drop {
        vault_id: 0x2::object::ID,
        amount: u64,
    }

    struct DdeokDeposited has copy, drop {
        vault_id: 0x2::object::ID,
        sender: address,
        amount: u64,
    }

    public(friend) fun assert_version<T0>(arg0: &Vault<T0>) {
        0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::version::assert_current(arg0.version);
    }

    public fun active_keeper<T0>(arg0: &Vault<T0>) : 0x1::option::Option<0x2::object::ID> {
        let v0 = ActiveKeeperKey{dummy_field: false};
        if (0x2::dynamic_field::exists<ActiveKeeperKey>(&arg0.id, v0)) {
            let v2 = ActiveKeeperKey{dummy_field: false};
            0x1::option::some<0x2::object::ID>(*0x2::dynamic_field::borrow<ActiveKeeperKey, 0x2::object::ID>(&arg0.id, v2))
        } else {
            0x1::option::none<0x2::object::ID>()
        }
    }

    public(friend) fun assert_keeper<T0>(arg0: &KeeperCap, arg1: &Vault<T0>) {
        assert!(arg0.vault_id == 0x2::object::id<Vault<T0>>(arg1), 13906834878718148611);
        let v0 = active_keeper<T0>(arg1);
        let v1 = &v0;
        assert!(0x1::option::is_none<0x2::object::ID>(v1) || *0x1::option::borrow<0x2::object::ID>(v1) == 0x2::object::id<KeeperCap>(arg0), 13906834887308083203);
    }

    public fun create<T0>(arg0: &0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::admin::AdminCap, arg1: &mut 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::emission::Emission<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>, arg2: &mut 0x2::tx_context::TxContext) {
        0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::emission::assert_version<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(arg1);
        let v0 = Vault<T0>{
            id                    : 0x2::object::new(arg2),
            version               : 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::version::current(),
            quote                 : 0x2::balance::zero<T0>(),
            ddeok                 : 0x2::balance::zero<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(),
            total_quote_deposited : 0,
            total_ddeok_deposited : 0,
        };
        let v1 = 0x2::object::id<Vault<T0>>(&v0);
        0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::emission::register_vault<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(arg1, v1);
        let v2 = KeeperCap{
            id       : 0x2::object::new(arg2),
            vault_id : v1,
        };
        let v3 = ActiveKeeperKey{dummy_field: false};
        0x2::dynamic_field::add<ActiveKeeperKey, 0x2::object::ID>(&mut v0.id, v3, 0x2::object::id<KeeperCap>(&v2));
        let v4 = VaultCreated{
            vault_id      : v1,
            keeper_cap_id : 0x2::object::id<KeeperCap>(&v2),
        };
        0x2::event::emit<VaultCreated>(v4);
        0x2::transfer::share_object<Vault<T0>>(v0);
        0x2::transfer::transfer<KeeperCap>(v2, 0x2::tx_context::sender(arg2));
    }

    public fun ddeok_balance<T0>(arg0: &Vault<T0>) : u64 {
        0x2::balance::value<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(&arg0.ddeok)
    }

    public fun deposit_ddeok<T0>(arg0: &mut Vault<T0>, arg1: 0x2::coin::Coin<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>, arg2: &0x2::tx_context::TxContext) {
        assert_version<T0>(arg0);
        let v0 = 0x2::coin::value<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(&arg1);
        assert!(v0 > 0, 13906834809998540801);
        0x2::balance::join<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(&mut arg0.ddeok, 0x2::coin::into_balance<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(arg1));
        arg0.total_ddeok_deposited = arg0.total_ddeok_deposited + v0;
        let v1 = DdeokDeposited{
            vault_id : 0x2::object::id<Vault<T0>>(arg0),
            sender   : 0x2::tx_context::sender(arg2),
            amount   : v0,
        };
        0x2::event::emit<DdeokDeposited>(v1);
    }

    public(friend) fun deposit_fees<T0>(arg0: &mut Vault<T0>, arg1: 0x2::balance::Balance<T0>) {
        assert_version<T0>(arg0);
        let v0 = 0x2::balance::value<T0>(&arg1);
        assert!(v0 > 0, 13906835033336840193);
        0x2::balance::join<T0>(&mut arg0.quote, arg1);
        let v1 = QuoteFeesKey{dummy_field: false};
        if (0x2::dynamic_field::exists<QuoteFeesKey>(&arg0.id, v1)) {
            let v2 = QuoteFeesKey{dummy_field: false};
            *0x2::dynamic_field::borrow_mut<QuoteFeesKey, u64>(&mut arg0.id, v2) = total_quote_fees<T0>(arg0) + v0;
        } else {
            let v3 = QuoteFeesKey{dummy_field: false};
            0x2::dynamic_field::add<QuoteFeesKey, u64>(&mut arg0.id, v3, total_quote_fees<T0>(arg0) + v0);
        };
        let v4 = QuoteFeesDeposited<T0>{
            vault_id : 0x2::object::id<Vault<T0>>(arg0),
            amount   : v0,
        };
        0x2::event::emit<QuoteFeesDeposited<T0>>(v4);
    }

    public fun deposit_quote<T0>(arg0: &mut Vault<T0>, arg1: 0x2::coin::Coin<T0>, arg2: &0x2::tx_context::TxContext) {
        assert_version<T0>(arg0);
        let v0 = 0x2::coin::value<T0>(&arg1);
        assert!(v0 > 0, 13906834767048867841);
        0x2::balance::join<T0>(&mut arg0.quote, 0x2::coin::into_balance<T0>(arg1));
        arg0.total_quote_deposited = arg0.total_quote_deposited + v0;
        let v1 = QuoteDeposited<T0>{
            vault_id : 0x2::object::id<Vault<T0>>(arg0),
            sender   : 0x2::tx_context::sender(arg2),
            amount   : v0,
        };
        0x2::event::emit<QuoteDeposited<T0>>(v1);
    }

    public fun migrate<T0>(arg0: &0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::admin::AdminCap, arg1: &mut Vault<T0>) {
        arg1.version = 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::version::upgrade_from(0x2::object::id<Vault<T0>>(arg1), arg1.version);
    }

    public fun quote_balance<T0>(arg0: &Vault<T0>) : u64 {
        0x2::balance::value<T0>(&arg0.quote)
    }

    public(friend) fun return_leftovers<T0>(arg0: &mut Vault<T0>, arg1: 0x2::balance::Balance<T0>, arg2: 0x2::balance::Balance<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>) {
        assert_version<T0>(arg0);
        0x2::balance::join<T0>(&mut arg0.quote, arg1);
        0x2::balance::join<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(&mut arg0.ddeok, arg2);
    }

    public fun rotate_keeper<T0>(arg0: &0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::admin::AdminCap, arg1: &mut Vault<T0>, arg2: &mut 0x2::tx_context::TxContext) : KeeperCap {
        assert_version<T0>(arg1);
        let v0 = 0x2::object::id<Vault<T0>>(arg1);
        let v1 = KeeperCap{
            id       : 0x2::object::new(arg2),
            vault_id : v0,
        };
        let v2 = 0x2::object::id<KeeperCap>(&v1);
        let v3 = active_keeper<T0>(arg1);
        if (0x1::option::is_some<0x2::object::ID>(&v3)) {
            let v4 = ActiveKeeperKey{dummy_field: false};
            *0x2::dynamic_field::borrow_mut<ActiveKeeperKey, 0x2::object::ID>(&mut arg1.id, v4) = v2;
        } else {
            let v5 = ActiveKeeperKey{dummy_field: false};
            0x2::dynamic_field::add<ActiveKeeperKey, 0x2::object::ID>(&mut arg1.id, v5, v2);
        };
        let v6 = KeeperRotated{
            vault_id : v0,
            old      : v3,
            new      : v2,
        };
        0x2::event::emit<KeeperRotated>(v6);
        v1
    }

    public(friend) fun take_ddeok<T0>(arg0: &mut Vault<T0>) : 0x2::balance::Balance<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3> {
        assert_version<T0>(arg0);
        0x2::balance::withdraw_all<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(&mut arg0.ddeok)
    }

    public fun total_ddeok_deposited<T0>(arg0: &Vault<T0>) : u64 {
        arg0.total_ddeok_deposited
    }

    public fun total_quote_deposited<T0>(arg0: &Vault<T0>) : u64 {
        arg0.total_quote_deposited
    }

    public fun total_quote_fees<T0>(arg0: &Vault<T0>) : u64 {
        let v0 = QuoteFeesKey{dummy_field: false};
        if (0x2::dynamic_field::exists<QuoteFeesKey>(&arg0.id, v0)) {
            let v2 = QuoteFeesKey{dummy_field: false};
            *0x2::dynamic_field::borrow<QuoteFeesKey, u64>(&arg0.id, v2)
        } else {
            0
        }
    }

    public fun vault_id(arg0: &KeeperCap) : 0x2::object::ID {
        arg0.vault_id
    }

    public(friend) fun withdraw_quote<T0>(arg0: &mut Vault<T0>, arg1: u64) : 0x2::balance::Balance<T0> {
        assert_version<T0>(arg0);
        assert!(arg1 > 0, 13906834917372723201);
        0x2::balance::split<T0>(&mut arg0.quote, arg1)
    }

    // decompiled from Move bytecode v7
}

