module 0x4ccc324262db7eadc7a9bd0253800761d99c9fc03e98bb7c18c0d446385fc076::vault {
    struct Master has key {
        id: 0x2::object::UID,
        vault_id: 0x2::object::ID,
    }

    struct Matrix has key {
        id: 0x2::object::UID,
        vip: 0x2::table::Table<address, bool>,
        infos: 0x2::bag::Bag,
        f: u64,
        version: u64,
        paused: bool,
        flash_locked: bool,
    }

    struct R has copy, drop {
        a: u64,
        b: u64,
    }

    struct DepositEvent has copy, drop {
        sender: address,
        coin: 0x1::type_name::TypeName,
        amount: u64,
    }

    struct WithdrawEvent has copy, drop {
        recipient: address,
        coin: 0x1::type_name::TypeName,
        amount: u64,
    }

    struct VipUpdatedEvent has copy, drop {
        addr: address,
        is_vip: bool,
    }

    struct PauseUpdatedEvent has copy, drop {
        paused: bool,
    }

    struct FeeRateUpdatedEvent has copy, drop {
        old_fee_rate: u64,
        new_fee_rate: u64,
    }

    struct VersionMigratedEvent has copy, drop {
        old_version: u64,
        new_version: u64,
    }

    struct MasterTransferredEvent has copy, drop {
        vault_id: 0x2::object::ID,
        recipient: address,
    }

    struct FlashLoan {
        vault_id: 0x2::object::ID,
        coin: 0x1::type_name::TypeName,
        amount: u64,
    }

    public fun borrow<T0>(arg0: &mut Matrix, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, u64, FlashLoan) {
        assert_version(arg0);
        assert_not_paused(arg0);
        assert_not_locked(arg0);
        assert_vip(arg0, 0x2::tx_context::sender(arg2));
        assert!(arg1 > 0, 1018);
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        assert!(0x2::bag::contains<0x1::type_name::TypeName>(&arg0.infos, v0), 1);
        let v1 = 0x2::bag::borrow_mut<0x1::type_name::TypeName, 0x2::balance::Balance<T0>>(&mut arg0.infos, v0);
        assert!(0x2::balance::value<T0>(v1) >= arg1, 2);
        arg0.flash_locked = true;
        let v2 = 0x2::balance::split<T0>(v1, arg1);
        let v3 = FlashLoan{
            vault_id : 0x2::object::id<Matrix>(arg0),
            coin     : v0,
            amount   : arg1,
        };
        (0x2::coin::from_balance<T0>(v2, arg2), arg1, v3)
    }

    fun assert_master(arg0: &Master, arg1: &Matrix) {
        assert!(arg0.vault_id == 0x2::object::id<Matrix>(arg1), 1015);
    }

    fun assert_not_locked(arg0: &Matrix) {
        assert!(!arg0.flash_locked, 1013);
    }

    fun assert_not_paused(arg0: &Matrix) {
        assert!(!arg0.paused, 1012);
    }

    fun assert_version(arg0: &Matrix) {
        assert!(arg0.version == 1, 1011);
    }

    fun assert_vip(arg0: &Matrix, arg1: address) {
        assert!(0x2::table::contains<address, bool>(&arg0.vip, arg1), 1010);
    }

    public fun borrow_vec<T0>(arg0: &mut Matrix, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) : (vector<0x2::coin::Coin<T0>>, u64, FlashLoan) {
        let (v0, v1, v2) = borrow<T0>(arg0, arg1, arg2);
        let v3 = 0x1::vector::empty<0x2::coin::Coin<T0>>();
        0x1::vector::push_back<0x2::coin::Coin<T0>>(&mut v3, v0);
        (v3, v1, v2)
    }

    public fun fee_rate(arg0: &Matrix) : u64 {
        arg0.f
    }

    public fun in_vip(arg0: &Master, arg1: &mut Matrix, arg2: address) {
        assert_master(arg0, arg1);
        assert_version(arg1);
        assert_not_locked(arg1);
        assert!(arg2 != @0x0, 1021);
        if (!0x2::table::contains<address, bool>(&arg1.vip, arg2)) {
            0x2::table::add<address, bool>(&mut arg1.vip, arg2, true);
        };
        let v0 = VipUpdatedEvent{
            addr   : arg2,
            is_vip : true,
        };
        0x2::event::emit<VipUpdatedEvent>(v0);
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg0);
        assert!(v0 != @0x0, 1021);
        let v1 = 0x2::table::new<address, bool>(arg0);
        0x2::table::add<address, bool>(&mut v1, v0, true);
        let v2 = Matrix{
            id           : 0x2::object::new(arg0),
            vip          : v1,
            infos        : 0x2::bag::new(arg0),
            f            : 0,
            version      : 1,
            paused       : false,
            flash_locked : false,
        };
        let v3 = Master{
            id       : 0x2::object::new(arg0),
            vault_id : 0x2::object::id<Matrix>(&v2),
        };
        0x2::transfer::transfer<Master>(v3, v0);
        0x2::transfer::share_object<Matrix>(v2);
    }

    public fun into<T0>(arg0: &mut Matrix, arg1: 0x2::coin::Coin<T0>, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) {
        assert_version(arg0);
        assert_not_paused(arg0);
        assert_not_locked(arg0);
        assert!(arg2 > 0, 1018);
        assert!(0x2::coin::value<T0>(&arg1) >= arg2, 1019);
        let v0 = 0x2::tx_context::sender(arg3);
        let v1 = 0x1::type_name::with_defining_ids<T0>();
        if (!0x2::bag::contains<0x1::type_name::TypeName>(&arg0.infos, v1)) {
            assert_vip(arg0, v0);
            0x2::bag::add<0x1::type_name::TypeName, 0x2::balance::Balance<T0>>(&mut arg0.infos, v1, 0x2::balance::zero<T0>());
        };
        0x2::balance::join<T0>(0x2::bag::borrow_mut<0x1::type_name::TypeName, 0x2::balance::Balance<T0>>(&mut arg0.infos, v1), 0x2::coin::into_balance<T0>(0x2::coin::split<T0>(&mut arg1, arg2, arg3)));
        if (0x2::coin::value<T0>(&arg1) == 0) {
            0x2::coin::destroy_zero<T0>(arg1);
        } else {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(arg1, v0);
        };
        let v2 = DepositEvent{
            sender : v0,
            coin   : v1,
            amount : arg2,
        };
        0x2::event::emit<DepositEvent>(v2);
    }

    public fun is_paused(arg0: &Matrix) : bool {
        arg0.paused
    }

    public fun is_vip(arg0: &Matrix, arg1: address) : bool {
        0x2::table::contains<address, bool>(&arg0.vip, arg1)
    }

    public fun migrate(arg0: &Master, arg1: &mut Matrix) {
        assert_master(arg0, arg1);
        assert_not_locked(arg1);
        assert!(arg1.version < 1, 1022);
        arg1.version = 1;
        let v0 = VersionMigratedEvent{
            old_version : arg1.version,
            new_version : 1,
        };
        0x2::event::emit<VersionMigratedEvent>(v0);
    }

    public fun out_vip(arg0: &Master, arg1: &mut Matrix, arg2: address) {
        assert_master(arg0, arg1);
        assert_version(arg1);
        assert_not_locked(arg1);
        assert!(0x2::table::contains<address, bool>(&arg1.vip, arg2), 1010);
        0x2::table::remove<address, bool>(&mut arg1.vip, arg2);
        let v0 = VipUpdatedEvent{
            addr   : arg2,
            is_vip : false,
        };
        0x2::event::emit<VipUpdatedEvent>(v0);
    }

    public fun pay<T0>(arg0: &mut Matrix, arg1: FlashLoan, arg2: 0x2::coin::Coin<T0>, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) {
        assert_version(arg0);
        assert_not_paused(arg0);
        assert!(arg0.flash_locked, 1014);
        assert_vip(arg0, 0x2::tx_context::sender(arg4));
        let FlashLoan {
            vault_id : v0,
            coin     : v1,
            amount   : v2,
        } = arg1;
        assert!(v0 == 0x2::object::id<Matrix>(arg0), 1016);
        assert!(v1 == 0x1::type_name::with_defining_ids<T0>(), 1017);
        assert!(0x2::bag::contains<0x1::type_name::TypeName>(&arg0.infos, v1), 1);
        let v3 = 0x2::coin::value<T0>(&arg2);
        assert!(v3 > v2 && (v3 as u128) >= (v2 as u128) + (arg3 as u128), 909);
        arg0.flash_locked = false;
        0x2::balance::join<T0>(0x2::bag::borrow_mut<0x1::type_name::TypeName, 0x2::balance::Balance<T0>>(&mut arg0.infos, v1), 0x2::coin::into_balance<T0>(arg2));
        let v4 = R{
            a : v2,
            b : v3,
        };
        0x2::event::emit<R>(v4);
    }

    public fun repay<T0>(arg0: &mut Matrix, arg1: FlashLoan, arg2: 0x2::coin::Coin<T0>, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) {
        assert_version(arg0);
        assert_not_paused(arg0);
        assert!(arg0.flash_locked, 1014);
        assert_vip(arg0, 0x2::tx_context::sender(arg4));
        let FlashLoan {
            vault_id : v0,
            coin     : v1,
            amount   : v2,
        } = arg1;
        assert!(v0 == 0x2::object::id<Matrix>(arg0), 1016);
        assert!(v1 == 0x1::type_name::with_defining_ids<T0>(), 1017);
        assert!(0x2::bag::contains<0x1::type_name::TypeName>(&arg0.infos, v1), 1);
        let v3 = 0x2::coin::value<T0>(&arg2);
        let v4 = (10000 as u128);
        let v5 = ((v2 as u128) * ((10000 + arg0.f) as u128) + v4 - 1) / v4;
        assert!((v3 as u128) > v5 && (v3 as u128) >= v5 + (arg3 as u128), 909);
        arg0.flash_locked = false;
        0x2::balance::join<T0>(0x2::bag::borrow_mut<0x1::type_name::TypeName, 0x2::balance::Balance<T0>>(&mut arg0.infos, v1), 0x2::coin::into_balance<T0>(arg2));
        let v6 = R{
            a : v2,
            b : v3,
        };
        0x2::event::emit<R>(v6);
    }

    public fun set_pause(arg0: &Master, arg1: &mut Matrix, arg2: bool) {
        assert_master(arg0, arg1);
        assert_version(arg1);
        assert_not_locked(arg1);
        arg1.paused = arg2;
        let v0 = PauseUpdatedEvent{paused: arg2};
        0x2::event::emit<PauseUpdatedEvent>(v0);
    }

    public fun take<T0>(arg0: &Master, arg1: &mut Matrix, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) {
        assert_master(arg0, arg1);
        assert_version(arg1);
        assert_not_locked(arg1);
        assert!(arg2 > 0, 1018);
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        assert!(0x2::bag::contains<0x1::type_name::TypeName>(&arg1.infos, v0), 1);
        let v1 = 0x2::bag::borrow_mut<0x1::type_name::TypeName, 0x2::balance::Balance<T0>>(&mut arg1.infos, v0);
        assert!(0x2::balance::value<T0>(v1) >= arg2, 2);
        let v2 = 0x2::tx_context::sender(arg3);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(0x2::balance::split<T0>(v1, arg2), arg3), v2);
        let v3 = WithdrawEvent{
            recipient : v2,
            coin      : v0,
            amount    : arg2,
        };
        0x2::event::emit<WithdrawEvent>(v3);
    }

    public fun transfer_master(arg0: Master, arg1: address) {
        assert!(arg1 != @0x0, 1021);
        0x2::transfer::transfer<Master>(arg0, arg1);
        let v0 = MasterTransferredEvent{
            vault_id  : arg0.vault_id,
            recipient : arg1,
        };
        0x2::event::emit<MasterTransferredEvent>(v0);
    }

    public fun update_fee_rate(arg0: &Master, arg1: &mut Matrix, arg2: u64) {
        assert_master(arg0, arg1);
        assert_version(arg1);
        assert_not_locked(arg1);
        assert!(arg2 <= 10000, 1020);
        arg1.f = arg2;
        let v0 = FeeRateUpdatedEvent{
            old_fee_rate : arg1.f,
            new_fee_rate : arg2,
        };
        0x2::event::emit<FeeRateUpdatedEvent>(v0);
    }

    public fun vault_balance<T0>(arg0: &Matrix) : u64 {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        if (!0x2::bag::contains<0x1::type_name::TypeName>(&arg0.infos, v0)) {
            0
        } else {
            0x2::balance::value<T0>(0x2::bag::borrow<0x1::type_name::TypeName, 0x2::balance::Balance<T0>>(&arg0.infos, v0))
        }
    }

    public fun version(arg0: &Matrix) : u64 {
        arg0.version
    }

    // decompiled from Move bytecode v7
}

