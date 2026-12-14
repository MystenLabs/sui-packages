module 0x3ff9de33db46741d6b9abf0b02e3ea4c6f1815a3bfc2830c0fd9637c93089839::pool {
    struct MakerCap has store, key {
        id: 0x2::object::UID,
        pool_id: 0x2::object::ID,
    }

    struct Window has copy, drop, store {
        cap: u64,
        prev_out: u64,
        cur_out: u64,
    }

    struct Pool<phantom T0, phantom T1> has key {
        id: 0x2::object::UID,
        version: u64,
        signer_pubkey: vector<u8>,
        balance_x: 0x2::balance::Balance<T0>,
        balance_y: 0x2::balance::Balance<T1>,
        paused: bool,
        admin_paused: bool,
        max_out_x: u64,
        max_out_y: u64,
        window_ms: u64,
        window_start_ms: u64,
        window_x: Window,
        window_y: Window,
        nonces: 0x2::table::Table<vector<u8>, u64>,
    }

    struct PoolCreated has copy, drop {
        pool_id: 0x2::object::ID,
        maker_cap_id: 0x2::object::ID,
        type_x: 0x1::ascii::String,
        type_y: 0x1::ascii::String,
        signer_pubkey: vector<u8>,
    }

    struct PoolUpdated has copy, drop {
        pool_id: 0x2::object::ID,
        paused: bool,
        admin_paused: bool,
        max_out_x: u64,
        max_out_y: u64,
        window_ms: u64,
        window_cap_x: u64,
        window_cap_y: u64,
    }

    struct SignerUpdated has copy, drop {
        pool_id: 0x2::object::ID,
        signer_pubkey: vector<u8>,
    }

    struct Deposited has copy, drop {
        pool_id: 0x2::object::ID,
        amount_x: u64,
        amount_y: u64,
    }

    struct Withdrawn has copy, drop {
        pool_id: 0x2::object::ID,
        amount_x: u64,
        amount_y: u64,
    }

    struct NoncesPurged has copy, drop {
        pool_id: 0x2::object::ID,
        count: u64,
    }

    public fun admin_set_paused<T0, T1>(arg0: &0x3ff9de33db46741d6b9abf0b02e3ea4c6f1815a3bfc2830c0fd9637c93089839::config::AdminCap, arg1: &mut Pool<T0, T1>, arg2: bool) {
        assert_version<T0, T1>(arg1);
        arg1.admin_paused = arg2;
        emit_updated<T0, T1>(arg1);
    }

    fun assert_maker<T0, T1>(arg0: &MakerCap, arg1: &Pool<T0, T1>) {
        assert!(arg0.pool_id == 0x2::object::id<Pool<T0, T1>>(arg1), 0);
        assert_version<T0, T1>(arg1);
    }

    fun assert_pubkey(arg0: &vector<u8>) {
        assert!(0x1::vector::length<u8>(arg0) == 33 && (*0x1::vector::borrow<u8>(arg0, 0) == 2 || *0x1::vector::borrow<u8>(arg0, 0) == 3), 1);
        0x2::ecdsa_k1::decompress_pubkey(arg0);
    }

    public(friend) fun assert_version<T0, T1>(arg0: &Pool<T0, T1>) {
        assert!(arg0.version == 1, 9);
    }

    public fun balances<T0, T1>(arg0: &Pool<T0, T1>) : (u64, u64) {
        (0x2::balance::value<T0>(&arg0.balance_x), 0x2::balance::value<T1>(&arg0.balance_y))
    }

    fun consume(arg0: &mut Window, arg1: u64, arg2: u64, arg3: u64, arg4: u64) {
        assert!(arg4 <= headroom(arg0, arg1, arg2, arg3), 6);
        arg0.cur_out = arg0.cur_out + arg4;
    }

    public fun create_pool<T0, T1>(arg0: &0x3ff9de33db46741d6b9abf0b02e3ea4c6f1815a3bfc2830c0fd9637c93089839::config::AdminCap, arg1: &0x3ff9de33db46741d6b9abf0b02e3ea4c6f1815a3bfc2830c0fd9637c93089839::config::Config, arg2: vector<u8>, arg3: &mut 0x2::tx_context::TxContext) : MakerCap {
        0x3ff9de33db46741d6b9abf0b02e3ea4c6f1815a3bfc2830c0fd9637c93089839::config::assert_active(arg1);
        let v0 = 0x1::type_name::with_original_ids<T0>();
        let v1 = 0x1::type_name::with_original_ids<T1>();
        assert!(v0 != v1, 8);
        assert_pubkey(&arg2);
        let v2 = Window{
            cap      : 0,
            prev_out : 0,
            cur_out  : 0,
        };
        let v3 = Pool<T0, T1>{
            id              : 0x2::object::new(arg3),
            version         : 1,
            signer_pubkey   : arg2,
            balance_x       : 0x2::balance::zero<T0>(),
            balance_y       : 0x2::balance::zero<T1>(),
            paused          : true,
            admin_paused    : false,
            max_out_x       : 0,
            max_out_y       : 0,
            window_ms       : 3600000,
            window_start_ms : 0,
            window_x        : v2,
            window_y        : v2,
            nonces          : 0x2::table::new<vector<u8>, u64>(arg3),
        };
        let v4 = 0x2::object::id<Pool<T0, T1>>(&v3);
        let v5 = MakerCap{
            id      : 0x2::object::new(arg3),
            pool_id : v4,
        };
        let v6 = PoolCreated{
            pool_id       : v4,
            maker_cap_id  : 0x2::object::id<MakerCap>(&v5),
            type_x        : 0x1::type_name::into_string(v0),
            type_y        : 0x1::type_name::into_string(v1),
            signer_pubkey : arg2,
        };
        0x2::event::emit<PoolCreated>(v6);
        0x2::transfer::share_object<Pool<T0, T1>>(v3);
        v5
    }

    public fun deposit<T0, T1>(arg0: &MakerCap, arg1: &mut Pool<T0, T1>, arg2: 0x2::coin::Coin<T0>, arg3: 0x2::coin::Coin<T1>) {
        assert_maker<T0, T1>(arg0, arg1);
        0x2::balance::join<T0>(&mut arg1.balance_x, 0x2::coin::into_balance<T0>(arg2));
        0x2::balance::join<T1>(&mut arg1.balance_y, 0x2::coin::into_balance<T1>(arg3));
        let v0 = Deposited{
            pool_id  : 0x2::object::id<Pool<T0, T1>>(arg1),
            amount_x : 0x2::coin::value<T0>(&arg2),
            amount_y : 0x2::coin::value<T1>(&arg3),
        };
        0x2::event::emit<Deposited>(v0);
    }

    fun emit_updated<T0, T1>(arg0: &Pool<T0, T1>) {
        let v0 = PoolUpdated{
            pool_id      : 0x2::object::id<Pool<T0, T1>>(arg0),
            paused       : arg0.paused,
            admin_paused : arg0.admin_paused,
            max_out_x    : arg0.max_out_x,
            max_out_y    : arg0.max_out_y,
            window_ms    : arg0.window_ms,
            window_cap_x : arg0.window_x.cap,
            window_cap_y : arg0.window_y.cap,
        };
        0x2::event::emit<PoolUpdated>(v0);
    }

    public(friend) fun fill_x_to_y<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: vector<u8>, arg2: u64, arg3: 0x2::balance::Balance<T0>, arg4: u64, arg5: u64) : 0x2::balance::Balance<T1> {
        pre_fill<T0, T1>(arg0, arg1, arg2, arg5);
        assert!(arg4 <= arg0.max_out_y, 5);
        let v0 = &mut arg0.window_y;
        consume(v0, arg0.window_start_ms, arg0.window_ms, arg5, arg4);
        assert!(0x2::balance::value<T1>(&arg0.balance_y) >= arg4, 7);
        0x2::balance::join<T0>(&mut arg0.balance_x, arg3);
        0x2::balance::split<T1>(&mut arg0.balance_y, arg4)
    }

    public(friend) fun fill_y_to_x<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: vector<u8>, arg2: u64, arg3: 0x2::balance::Balance<T1>, arg4: u64, arg5: u64) : 0x2::balance::Balance<T0> {
        pre_fill<T0, T1>(arg0, arg1, arg2, arg5);
        assert!(arg4 <= arg0.max_out_x, 5);
        let v0 = &mut arg0.window_x;
        consume(v0, arg0.window_start_ms, arg0.window_ms, arg5, arg4);
        assert!(0x2::balance::value<T0>(&arg0.balance_x) >= arg4, 7);
        0x2::balance::join<T1>(&mut arg0.balance_y, arg3);
        0x2::balance::split<T0>(&mut arg0.balance_x, arg4)
    }

    fun headroom(arg0: &Window, arg1: u64, arg2: u64, arg3: u64) : u64 {
        let v0 = used(arg0, arg1, arg2, arg3);
        if (v0 >= arg0.cap) {
            0
        } else {
            arg0.cap - v0
        }
    }

    public fun is_admin_paused<T0, T1>(arg0: &Pool<T0, T1>) : bool {
        arg0.admin_paused
    }

    public fun is_paused<T0, T1>(arg0: &Pool<T0, T1>) : bool {
        arg0.paused || arg0.admin_paused
    }

    public fun limits<T0, T1>(arg0: &Pool<T0, T1>) : (u64, u64, u64, u64, u64) {
        (arg0.max_out_x, arg0.max_out_y, arg0.window_ms, arg0.window_x.cap, arg0.window_y.cap)
    }

    public fun maker_cap_pool_id(arg0: &MakerCap) : 0x2::object::ID {
        arg0.pool_id
    }

    public fun migrate<T0, T1>(arg0: &MakerCap, arg1: &mut Pool<T0, T1>) {
        assert!(arg0.pool_id == 0x2::object::id<Pool<T0, T1>>(arg1), 0);
        assert!(arg1.version < 1, 10);
        arg1.version = 1;
    }

    public fun nonce_used<T0, T1>(arg0: &Pool<T0, T1>, arg1: vector<u8>) : bool {
        0x2::table::contains<vector<u8>, u64>(&arg0.nonces, arg1)
    }

    fun pre_fill<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: vector<u8>, arg2: u64, arg3: u64) {
        assert_version<T0, T1>(arg0);
        assert!(!arg0.paused && !arg0.admin_paused, 3);
        assert!(!0x2::table::contains<vector<u8>, u64>(&arg0.nonces, arg1), 4);
        0x2::table::add<vector<u8>, u64>(&mut arg0.nonces, arg1, arg2);
        let (v0, v1, v2) = rolled<T0, T1>(arg0, arg3);
        arg0.window_start_ms = v0;
        arg0.window_x = v1;
        arg0.window_y = v2;
    }

    public fun purge_nonces<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: vector<vector<u8>>, arg2: &0x2::clock::Clock) {
        assert_version<T0, T1>(arg0);
        let v0 = 0;
        0x1::vector::reverse<vector<u8>>(&mut arg1);
        let v1 = 0;
        while (v1 < 0x1::vector::length<vector<u8>>(&arg1)) {
            let v2 = 0x1::vector::pop_back<vector<u8>>(&mut arg1);
            if (0x2::table::contains<vector<u8>, u64>(&arg0.nonces, v2) && *0x2::table::borrow<vector<u8>, u64>(&arg0.nonces, v2) < 0x2::clock::timestamp_ms(arg2)) {
                0x2::table::remove<vector<u8>, u64>(&mut arg0.nonces, v2);
                v0 = v0 + 1;
            };
            v1 = v1 + 1;
        };
        0x1::vector::destroy_empty<vector<u8>>(arg1);
        let v3 = NoncesPurged{
            pool_id : 0x2::object::id<Pool<T0, T1>>(arg0),
            count   : v0,
        };
        0x2::event::emit<NoncesPurged>(v3);
    }

    public fun remaining_capacity<T0, T1>(arg0: &Pool<T0, T1>, arg1: &0x2::clock::Clock) : (u64, u64) {
        let v0 = 0x2::clock::timestamp_ms(arg1);
        let (v1, v2, v3) = rolled<T0, T1>(arg0, v0);
        let v4 = v3;
        let v5 = v2;
        (0x1::u64::min(headroom(&v5, v1, arg0.window_ms, v0), arg0.max_out_x), 0x1::u64::min(headroom(&v4, v1, arg0.window_ms, v0), arg0.max_out_y))
    }

    fun roll(arg0: &mut Window, arg1: u64) {
        let v0 = if (arg1 == 1) {
            arg0.cur_out
        } else {
            0
        };
        arg0.prev_out = v0;
        arg0.cur_out = 0;
    }

    fun rolled<T0, T1>(arg0: &Pool<T0, T1>, arg1: u64) : (u64, Window, Window) {
        let v0 = arg0.window_start_ms;
        let v1 = arg0.window_ms;
        let v2 = arg0.window_y;
        let v3 = arg0.window_x;
        if (arg1 < v0) {
            return (v0, v3, v2)
        };
        let v4 = arg1 - v0;
        if (v4 < v1) {
            return (v0, v3, v2)
        };
        let v5 = v4 / v1;
        let v6 = &mut v3;
        roll(v6, v5);
        let v7 = &mut v2;
        roll(v7, v5);
        (v0 + v5 * v1, v3, v2)
    }

    public fun set_limits<T0, T1>(arg0: &MakerCap, arg1: &mut Pool<T0, T1>, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: &0x2::clock::Clock) {
        assert_maker<T0, T1>(arg0, arg1);
        let v0 = if (arg4 > 0) {
            if (arg4 <= 604800000) {
                if (arg2 <= arg5) {
                    arg3 <= arg6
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
        if (arg4 != arg1.window_ms) {
            let v1 = 0x2::clock::timestamp_ms(arg7);
            let (v2, v3, v4) = rolled<T0, T1>(arg1, v1);
            let v5 = v4;
            let v6 = v3;
            let v7 = arg1.window_ms;
            arg1.window_x.prev_out = used(&v6, v2, v7, v1);
            arg1.window_y.prev_out = used(&v5, v2, v7, v1);
            arg1.window_x.cur_out = 0;
            arg1.window_y.cur_out = 0;
            arg1.window_start_ms = v1;
        };
        arg1.max_out_x = arg2;
        arg1.max_out_y = arg3;
        arg1.window_ms = arg4;
        arg1.window_x.cap = arg5;
        arg1.window_y.cap = arg6;
        emit_updated<T0, T1>(arg1);
    }

    public fun set_paused<T0, T1>(arg0: &MakerCap, arg1: &mut Pool<T0, T1>, arg2: bool) {
        assert_maker<T0, T1>(arg0, arg1);
        arg1.paused = arg2;
        emit_updated<T0, T1>(arg1);
    }

    public fun set_signer<T0, T1>(arg0: &MakerCap, arg1: &mut Pool<T0, T1>, arg2: vector<u8>) {
        assert_maker<T0, T1>(arg0, arg1);
        assert_pubkey(&arg2);
        arg1.signer_pubkey = arg2;
        let v0 = SignerUpdated{
            pool_id       : 0x2::object::id<Pool<T0, T1>>(arg1),
            signer_pubkey : arg2,
        };
        0x2::event::emit<SignerUpdated>(v0);
    }

    public fun signer_pubkey<T0, T1>(arg0: &Pool<T0, T1>) : vector<u8> {
        arg0.signer_pubkey
    }

    fun used(arg0: &Window, arg1: u64, arg2: u64, arg3: u64) : u64 {
        let v0 = if (arg3 > arg1) {
            arg3 - arg1
        } else {
            0
        };
        let v1 = if (v0 < arg2) {
            arg2 - v0
        } else {
            0
        };
        let v2 = ((((arg0.prev_out as u128) * (v1 as u128) / (arg2 as u128)) as u64) as u128) + (arg0.cur_out as u128);
        if (v2 > 18446744073709551615) {
            18446744073709551615
        } else {
            (v2 as u64)
        }
    }

    public fun version<T0, T1>(arg0: &Pool<T0, T1>) : u64 {
        arg0.version
    }

    public fun withdraw<T0, T1>(arg0: &MakerCap, arg1: &mut Pool<T0, T1>, arg2: u64, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>) {
        assert_maker<T0, T1>(arg0, arg1);
        let v0 = Withdrawn{
            pool_id  : 0x2::object::id<Pool<T0, T1>>(arg1),
            amount_x : arg2,
            amount_y : arg3,
        };
        0x2::event::emit<Withdrawn>(v0);
        (0x2::coin::take<T0>(&mut arg1.balance_x, arg2, arg4), 0x2::coin::take<T1>(&mut arg1.balance_y, arg3, arg4))
    }

    // decompiled from Move bytecode v7
}

