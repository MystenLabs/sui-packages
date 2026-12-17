module 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::factory {
    struct PoolRegistry has key {
        id: 0x2::object::UID,
        pools: 0x2::table::Table<PoolKey, 0x2::object::ID>,
        pool_count: u64,
    }

    struct PoolKey has copy, drop, store {
        pool_type: u8,
        coin_type_0: 0x1::type_name::TypeName,
        coin_type_1: 0x1::type_name::TypeName,
        tick_spacing: u32,
    }

    struct PoolCreated has copy, drop {
        pool_id: 0x2::object::ID,
        pool_type: u8,
        coin_type_0: 0x1::type_name::TypeName,
        coin_type_1: 0x1::type_name::TypeName,
        tick_spacing: u32,
        fee_rate: u64,
        initial_sqrt_price_x64: u128,
    }

    fun assert_coins_ordered<T0, T1>() {
        assert!(0x1::type_name::with_defining_ids<T0>() != 0x1::type_name::with_defining_ids<T1>(), 13835340389252464643);
        assert!(coins_are_ordered<T0, T1>(), 13835621868524273669);
    }

    public fun coins_are_ordered<T0, T1>() : bool {
        let v0 = 0x1::ascii::into_bytes(0x1::type_name::into_string(0x1::type_name::with_defining_ids<T0>()));
        let v1 = 0x1::ascii::into_bytes(0x1::type_name::into_string(0x1::type_name::with_defining_ids<T1>()));
        compare_bytes(&v0, &v1)
    }

    fun compare_bytes(arg0: &vector<u8>, arg1: &vector<u8>) : bool {
        let v0 = 0x1::vector::length<u8>(arg0);
        let v1 = 0x1::vector::length<u8>(arg1);
        let v2 = if (v0 < v1) {
            v0
        } else {
            v1
        };
        let v3 = 0;
        while (v3 < v2) {
            if (*0x1::vector::borrow<u8>(arg0, v3) != *0x1::vector::borrow<u8>(arg1, v3)) {
                return *0x1::vector::borrow<u8>(arg0, v3) < *0x1::vector::borrow<u8>(arg1, v3)
            };
            v3 = v3 + 1;
        };
        v0 < v1
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = PoolRegistry{
            id         : 0x2::object::new(arg0),
            pools      : 0x2::table::new<PoolKey, 0x2::object::ID>(arg0),
            pool_count : 0,
        };
        0x2::transfer::share_object<PoolRegistry>(v0);
    }

    public(friend) fun new_pool<T0, T1>(arg0: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::admin::PoolAdminCap, arg1: &mut PoolRegistry, arg2: &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::VersionConfig, arg3: u32, arg4: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::SqrtPriceX64, arg5: u64, arg6: u64, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::Pool<T0, T1> {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::version::assert_current(arg2);
        assert!(0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::lp_fee::is_supported(arg3), 13835902948364124167);
        assert_coins_ordered<T0, T1>();
        let v0 = pool_key<T0, T1>(1, arg3);
        assert!(!0x2::table::contains<PoolKey, 0x2::object::ID>(&arg1.pools, v0), 13835058540613468161);
        let v1 = arg1.pool_count;
        let v2 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::new<T0, T1>(v1, arg3, arg4, arg5, arg6, arg7, arg8);
        let v3 = 0x2::object::id<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::Pool<T0, T1>>(&v2);
        0x2::table::add<PoolKey, 0x2::object::ID>(&mut arg1.pools, v0, v3);
        arg1.pool_count = v1 + 1;
        let v4 = PoolCreated{
            pool_id                : v3,
            pool_type              : v0.pool_type,
            coin_type_0            : v0.coin_type_0,
            coin_type_1            : v0.coin_type_1,
            tick_spacing           : arg3,
            fee_rate               : 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::fee_rate<T0, T1>(&v2),
            initial_sqrt_price_x64 : 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::value(arg4),
        };
        0x2::event::emit<PoolCreated>(v4);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool::emit_initial_deposit_ceiling<T0, T1>(&v2);
        v2
    }

    public fun pool_count(arg0: &PoolRegistry) : u64 {
        arg0.pool_count
    }

    public fun pool_exists<T0, T1>(arg0: &PoolRegistry, arg1: u32) : bool {
        0x2::table::contains<PoolKey, 0x2::object::ID>(&arg0.pools, pool_key<T0, T1>(1, arg1))
    }

    public fun pool_id<T0, T1>(arg0: &PoolRegistry, arg1: u32) : 0x2::object::ID {
        *0x2::table::borrow<PoolKey, 0x2::object::ID>(&arg0.pools, pool_key<T0, T1>(1, arg1))
    }

    fun pool_key<T0, T1>(arg0: u8, arg1: u32) : PoolKey {
        PoolKey{
            pool_type    : arg0,
            coin_type_0  : 0x1::type_name::with_defining_ids<T0>(),
            coin_type_1  : 0x1::type_name::with_defining_ids<T1>(),
            tick_spacing : arg1,
        }
    }

    public fun pool_type_clmm() : u8 {
        1
    }

    // decompiled from Move bytecode v7
}

