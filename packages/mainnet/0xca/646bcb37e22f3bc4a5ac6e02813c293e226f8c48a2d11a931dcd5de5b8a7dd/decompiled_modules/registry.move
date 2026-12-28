module 0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::registry {
    struct REGISTRY has drop {
        dummy_field: bool,
    }

    struct AdminCap has store, key {
        id: 0x2::object::UID,
    }

    struct LofiCap has store, key {
        id: 0x2::object::UID,
    }

    struct Registry has key {
        id: 0x2::object::UID,
        adapters: 0x2::vec_map::VecMap<0x1::type_name::TypeName, bool>,
        quotes: 0x2::vec_set::VecSet<0x1::type_name::TypeName>,
        pools: 0x2::table::Table<0x2::object::ID, bool>,
        deposit_caps: 0x2::vec_map::VecMap<0x1::type_name::TypeName, u64>,
        lofi_cap: 0x2::object::ID,
    }

    public fun add_adapter<T0: drop>(arg0: &AdminCap, arg1: &mut Registry) {
        set_adapter<T0>(arg1, true);
    }

    public fun allow_quote<T0>(arg0: &AdminCap, arg1: &mut Registry) {
        0x2::vec_set::insert<0x1::type_name::TypeName>(&mut arg1.quotes, 0x1::type_name::with_defining_ids<T0>());
    }

    public fun can_buy(arg0: &Registry, arg1: 0x2::object::ID) : bool {
        0x2::table::contains<0x2::object::ID, bool>(&arg0.pools, arg1) && *0x2::table::borrow<0x2::object::ID, bool>(&arg0.pools, arg1)
    }

    public fun can_buy_with<T0: drop>(arg0: &Registry) : bool {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        0x2::vec_map::contains<0x1::type_name::TypeName, bool>(&arg0.adapters, &v0) && *0x2::vec_map::get<0x1::type_name::TypeName, bool>(&arg0.adapters, &v0)
    }

    public fun can_sell(arg0: &Registry, arg1: 0x2::object::ID) : bool {
        0x2::table::contains<0x2::object::ID, bool>(&arg0.pools, arg1)
    }

    public fun can_sell_with<T0: drop>(arg0: &Registry) : bool {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        0x2::vec_map::contains<0x1::type_name::TypeName, bool>(&arg0.adapters, &v0)
    }

    public fun delist_pool(arg0: &AdminCap, arg1: &mut Registry, arg2: 0x2::object::ID) {
        assert!(0x2::table::contains<0x2::object::ID, bool>(&arg1.pools, arg2), 13906834522235863043);
        *0x2::table::borrow_mut<0x2::object::ID, bool>(&mut arg1.pools, arg2) = false;
    }

    public fun deposit_cap<T0>(arg0: &Registry) : u64 {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        assert!(0x2::vec_map::contains<0x1::type_name::TypeName, u64>(&arg0.deposit_caps, &v0), 13906834702624358401);
        *0x2::vec_map::get<0x1::type_name::TypeName, u64>(&arg0.deposit_caps, &v0)
    }

    public fun disallow_quote<T0>(arg0: &AdminCap, arg1: &mut Registry) {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        0x2::vec_set::remove<0x1::type_name::TypeName>(&mut arg1.quotes, &v0);
    }

    fun init(arg0: REGISTRY, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = LofiCap{id: 0x2::object::new(arg1)};
        let v1 = Registry{
            id           : 0x2::object::new(arg1),
            adapters     : 0x2::vec_map::empty<0x1::type_name::TypeName, bool>(),
            quotes       : 0x2::vec_set::empty<0x1::type_name::TypeName>(),
            pools        : 0x2::table::new<0x2::object::ID, bool>(arg1),
            deposit_caps : 0x2::vec_map::empty<0x1::type_name::TypeName, u64>(),
            lofi_cap     : 0x2::object::id<LofiCap>(&v0),
        };
        0x2::transfer::share_object<Registry>(v1);
        0x2::package::claim_and_keep<REGISTRY>(arg0, arg1);
        0x2::transfer::public_transfer<LofiCap>(v0, 0x2::tx_context::sender(arg1));
        let v2 = AdminCap{id: 0x2::object::new(arg1)};
        0x2::transfer::public_transfer<AdminCap>(v2, 0x2::tx_context::sender(arg1));
    }

    public fun is_active_lofi(arg0: &Registry, arg1: &LofiCap) : bool {
        arg0.lofi_cap == 0x2::object::id<LofiCap>(arg1)
    }

    public fun is_quote<T0>(arg0: &Registry) : bool {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        0x2::vec_set::contains<0x1::type_name::TypeName>(&arg0.quotes, &v0)
    }

    public fun list_pool(arg0: &AdminCap, arg1: &mut Registry, arg2: 0x2::object::ID) {
        if (0x2::table::contains<0x2::object::ID, bool>(&arg1.pools, arg2)) {
            *0x2::table::borrow_mut<0x2::object::ID, bool>(&mut arg1.pools, arg2) = true;
        } else {
            0x2::table::add<0x2::object::ID, bool>(&mut arg1.pools, arg2, true);
        };
    }

    public fun retire_adapter<T0: drop>(arg0: &AdminCap, arg1: &mut Registry) {
        assert!(can_sell_with<T0>(arg1), 13906834436336648197);
        set_adapter<T0>(arg1, false);
    }

    public fun rotate_lofi_cap(arg0: &AdminCap, arg1: &mut Registry, arg2: &mut 0x2::tx_context::TxContext) : LofiCap {
        let v0 = LofiCap{id: 0x2::object::new(arg2)};
        arg1.lofi_cap = 0x2::object::id<LofiCap>(&v0);
        v0
    }

    fun set_adapter<T0: drop>(arg0: &mut Registry, arg1: bool) {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        if (0x2::vec_map::contains<0x1::type_name::TypeName, bool>(&arg0.adapters, &v0)) {
            let (_, _) = 0x2::vec_map::remove<0x1::type_name::TypeName, bool>(&mut arg0.adapters, &v0);
        };
        0x2::vec_map::insert<0x1::type_name::TypeName, bool>(&mut arg0.adapters, v0, arg1);
    }

    public fun set_deposit_cap<T0>(arg0: &AdminCap, arg1: &mut Registry, arg2: u64) {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        if (0x2::vec_map::contains<0x1::type_name::TypeName, u64>(&arg1.deposit_caps, &v0)) {
            let (_, _) = 0x2::vec_map::remove<0x1::type_name::TypeName, u64>(&mut arg1.deposit_caps, &v0);
        };
        0x2::vec_map::insert<0x1::type_name::TypeName, u64>(&mut arg1.deposit_caps, v0, arg2);
    }

    public(friend) fun uid(arg0: &Registry) : &0x2::object::UID {
        &arg0.id
    }

    public(friend) fun uid_mut(arg0: &mut Registry) : &mut 0x2::object::UID {
        &mut arg0.id
    }

    // decompiled from Move bytecode v7
}

