module 0x75e5db3ffac98562781cb57b2039ab6bb8de4038168f4d2457a82cc4fca72916::vault {
    struct Vault has key {
        id: 0x2::object::UID,
        computer: 0x2::object::ID,
        key_epoch: u64,
        sealed_master_key: vector<u8>,
        session: address,
        balances: 0x2::bag::Bag,
        allowances: 0x2::table::Table<0x1::type_name::TypeName, Allowance>,
        allowance_types: vector<0x1::type_name::TypeName>,
        objects: 0x2::object_bag::ObjectBag,
        manifest_blob: vector<u8>,
        manifest_seq: u64,
        machine_blob: vector<u8>,
        machine_seq: u64,
        quota_bytes: u64,
        used_bytes: u64,
    }

    struct Allowance has store {
        per_window: u64,
        window_ms: u64,
        window_start_ms: u64,
        drawn: u64,
    }

    struct Borrow {
        vault: 0x2::object::ID,
        object: 0x2::object::ID,
    }

    struct OwnerKey has copy, drop, store {
        pos0: 0x2::object::ID,
    }

    struct Minted has copy, drop {
        computer: 0x2::object::ID,
        vault: 0x2::object::ID,
        serial: u64,
        minter: address,
        session: address,
        wal_type: 0x1::type_name::TypeName,
        sui_deposited: u64,
        wal_deposited: u64,
        starter_mist: u64,
    }

    struct SealedKeySet has copy, drop {
        vault: 0x2::object::ID,
        key_epoch: u64,
        len: u64,
    }

    struct MadeItMine has copy, drop {
        vault: 0x2::object::ID,
        computer: 0x2::object::ID,
        by: address,
        old_session: address,
        new_session: address,
        key_epoch: u64,
        sealed_key_len: u64,
        starter_mist: u64,
    }

    struct AllowanceSet has copy, drop {
        vault: 0x2::object::ID,
        coin_type: 0x1::type_name::TypeName,
        per_window: u64,
        window_ms: u64,
    }

    struct AllowancesReset has copy, drop {
        vault: 0x2::object::ID,
        window_start_ms: u64,
        count: u64,
    }

    struct Deposited has copy, drop {
        vault: 0x2::object::ID,
        coin_type: 0x1::type_name::TypeName,
        amount: u64,
    }

    struct Withdrawn has copy, drop {
        vault: 0x2::object::ID,
        coin_type: 0x1::type_name::TypeName,
        amount: u64,
        by: address,
    }

    struct Drawn has copy, drop {
        vault: 0x2::object::ID,
        coin_type: 0x1::type_name::TypeName,
        amount: u64,
        session: address,
        drawn_in_window: u64,
        window_start_ms: u64,
    }

    struct ObjectStored has copy, drop {
        vault: 0x2::object::ID,
        object: 0x2::object::ID,
        object_type: 0x1::type_name::TypeName,
        by_owner: bool,
    }

    struct ObjectBorrowed has copy, drop {
        vault: 0x2::object::ID,
        object: 0x2::object::ID,
    }

    struct ObjectReturned has copy, drop {
        vault: 0x2::object::ID,
        object: 0x2::object::ID,
    }

    struct ObjectTaken has copy, drop {
        vault: 0x2::object::ID,
        object: 0x2::object::ID,
        by: address,
    }

    struct ManifestSet has copy, drop {
        vault: 0x2::object::ID,
        blob_id: vector<u8>,
        seq: u64,
        by_owner: bool,
    }

    struct MachineSet has copy, drop {
        vault: 0x2::object::ID,
        blob_id: vector<u8>,
        seq: u64,
        by_owner: bool,
    }

    struct UsageSet has copy, drop {
        vault: 0x2::object::ID,
        used_bytes: u64,
    }

    struct QuotaSet has copy, drop {
        vault: 0x2::object::ID,
        quota_bytes: u64,
    }

    public fun computer(arg0: &Vault) : 0x2::object::ID {
        arg0.computer
    }

    fun add_allowance_if_absent<T0>(arg0: &mut Vault, arg1: u64, arg2: u64, arg3: u64) {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        if (0x2::table::contains<0x1::type_name::TypeName, Allowance>(&arg0.allowances, v0)) {
            return
        };
        let v1 = Allowance{
            per_window      : arg1,
            window_ms       : arg2,
            window_start_ms : arg3,
            drawn           : 0,
        };
        0x2::table::add<0x1::type_name::TypeName, Allowance>(&mut arg0.allowances, v0, v1);
        0x1::vector::push_back<0x1::type_name::TypeName>(&mut arg0.allowance_types, v0);
        let v2 = AllowanceSet{
            vault      : 0x2::object::id<Vault>(arg0),
            coin_type  : v0,
            per_window : arg1,
            window_ms  : arg2,
        };
        0x2::event::emit<AllowanceSet>(v2);
    }

    public fun allowance_of<T0>(arg0: &Vault) : (u64, u64, u64, u64) {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        assert!(0x2::table::contains<0x1::type_name::TypeName, Allowance>(&arg0.allowances, v0), 11);
        let v1 = 0x2::table::borrow<0x1::type_name::TypeName, Allowance>(&arg0.allowances, v0);
        (v1.per_window, v1.window_ms, v1.window_start_ms, v1.drawn)
    }

    public fun allowance_types(arg0: &Vault) : &vector<0x1::type_name::TypeName> {
        &arg0.allowance_types
    }

    fun assert_owner(arg0: &Vault, arg1: &0x75e5db3ffac98562781cb57b2039ab6bb8de4038168f4d2457a82cc4fca72916::computer::Computer) {
        assert!(arg0.computer == 0x2::object::id<0x75e5db3ffac98562781cb57b2039ab6bb8de4038168f4d2457a82cc4fca72916::computer::Computer>(arg1), 1);
    }

    fun assert_session(arg0: &Vault, arg1: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg1) == arg0.session, 0);
    }

    public fun available_to_draw<T0>(arg0: &Vault, arg1: &0x2::clock::Clock) : u64 {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        if (!0x2::table::contains<0x1::type_name::TypeName, Allowance>(&arg0.allowances, v0)) {
            return 0
        };
        let v1 = 0x2::table::borrow<0x1::type_name::TypeName, Allowance>(&arg0.allowances, v0);
        let v2 = if (0x2::clock::timestamp_ms(arg1) >= v1.window_start_ms + v1.window_ms) {
            0
        } else {
            v1.drawn
        };
        let v3 = if (v2 >= v1.per_window) {
            0
        } else {
            v1.per_window - v2
        };
        let v4 = balance_of<T0>(arg0);
        if (v3 < v4) {
            v3
        } else {
            v4
        }
    }

    public fun balance_of<T0>(arg0: &Vault) : u64 {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        if (0x2::bag::contains<0x1::type_name::TypeName>(&arg0.balances, v0)) {
            0x2::balance::value<T0>(0x2::bag::borrow<0x1::type_name::TypeName, 0x2::balance::Balance<T0>>(&arg0.balances, v0))
        } else {
            0
        }
    }

    public fun be64(arg0: u64) : vector<u8> {
        let v0 = b"";
        let v1 = 64;
        while (v1 > 0) {
            v1 = v1 - 8;
            0x1::vector::push_back<u8>(&mut v0, ((arg0 >> v1 & 255) as u8));
        };
        v0
    }

    public fun borrow_object<T0: store + key>(arg0: &mut Vault, arg1: 0x2::object::ID, arg2: &mut 0x2::tx_context::TxContext) : (T0, Borrow) {
        assert_session(arg0, arg2);
        assert!(0x2::object_bag::contains<0x2::object::ID>(&arg0.objects, arg1), 23);
        let v0 = 0x2::object::id<Vault>(arg0);
        let v1 = ObjectBorrowed{
            vault  : v0,
            object : arg1,
        };
        0x2::event::emit<ObjectBorrowed>(v1);
        let v2 = Borrow{
            vault  : v0,
            object : arg1,
        };
        (0x2::object_bag::remove<0x2::object::ID, T0>(&mut arg0.objects, arg1), v2)
    }

    fun check_pointer(arg0: &vector<u8>, arg1: u64, arg2: u64) {
        assert!(!0x1::vector::is_empty<u8>(arg0), 17);
        assert!(0x1::vector::length<u8>(arg0) <= 256, 18);
        assert!(arg2 > arg1, 15);
        assert!(arg2 - arg1 <= 1000000, 16);
    }

    public fun check_seal_access(arg0: &vector<u8>, arg1: &0x75e5db3ffac98562781cb57b2039ab6bb8de4038168f4d2457a82cc4fca72916::computer::Computer, arg2: &Vault) : bool {
        if (arg2.computer != 0x2::object::id<0x75e5db3ffac98562781cb57b2039ab6bb8de4038168f4d2457a82cc4fca72916::computer::Computer>(arg1) || 0x75e5db3ffac98562781cb57b2039ab6bb8de4038168f4d2457a82cc4fca72916::computer::vault(arg1) != 0x2::object::id<Vault>(arg2)) {
            return false
        };
        let v0 = 0x2::object::id_bytes<Vault>(arg2);
        0x1::vector::append<u8>(&mut v0, be64(arg2.key_epoch));
        let v1 = 0x1::vector::length<u8>(&v0);
        if (0x1::vector::length<u8>(arg0) < v1) {
            return false
        };
        let v2 = 0;
        while (v2 < v1) {
            if (*0x1::vector::borrow<u8>(arg0, v2) != *0x1::vector::borrow<u8>(&v0, v2)) {
                return false
            };
            v2 = v2 + 1;
        };
        true
    }

    public fun deposit<T0>(arg0: &mut Vault, arg1: 0x2::coin::Coin<T0>) {
        let v0 = 0x2::coin::value<T0>(&arg1);
        assert!(v0 > 0, 14);
        join_balance<T0>(arg0, 0x2::coin::into_balance<T0>(arg1));
        let v1 = Deposited{
            vault     : 0x2::object::id<Vault>(arg0),
            coin_type : 0x1::type_name::with_defining_ids<T0>(),
            amount    : v0,
        };
        0x2::event::emit<Deposited>(v1);
    }

    public fun draw<T0>(arg0: &mut Vault, arg1: u64, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        assert_session(arg0, arg3);
        assert!(arg1 > 0, 14);
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        assert!(0x2::table::contains<0x1::type_name::TypeName, Allowance>(&arg0.allowances, v0), 11);
        let v1 = 0x2::clock::timestamp_ms(arg2);
        let v2 = 0x2::table::borrow_mut<0x1::type_name::TypeName, Allowance>(&mut arg0.allowances, v0);
        if (v1 >= v2.window_start_ms + v2.window_ms) {
            v2.window_start_ms = v1;
            v2.drawn = 0;
        };
        assert!(v2.drawn <= v2.per_window && arg1 <= v2.per_window - v2.drawn, 12);
        v2.drawn = v2.drawn + arg1;
        let v3 = v2.window_start_ms;
        let v4 = split_balance<T0>(arg0, arg1);
        let v5 = Drawn{
            vault           : 0x2::object::id<Vault>(arg0),
            coin_type       : v0,
            amount          : arg1,
            session         : 0x2::tx_context::sender(arg3),
            drawn_in_window : v2.drawn,
            window_start_ms : v3,
        };
        0x2::event::emit<Drawn>(v5);
        0x2::coin::from_balance<T0>(v4, arg3)
    }

    public fun has_allowance<T0>(arg0: &Vault) : bool {
        0x2::table::contains<0x1::type_name::TypeName, Allowance>(&arg0.allowances, 0x1::type_name::with_defining_ids<T0>())
    }

    public fun has_object(arg0: &Vault, arg1: 0x2::object::ID) : bool {
        0x2::object_bag::contains<0x2::object::ID>(&arg0.objects, arg1)
    }

    public fun has_owner_object(arg0: &Vault, arg1: 0x2::object::ID) : bool {
        let v0 = OwnerKey{pos0: arg1};
        0x2::object_bag::contains<OwnerKey>(&arg0.objects, v0)
    }

    fun join_balance<T0>(arg0: &mut Vault, arg1: 0x2::balance::Balance<T0>) {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        if (0x2::bag::contains<0x1::type_name::TypeName>(&arg0.balances, v0)) {
            0x2::balance::join<T0>(0x2::bag::borrow_mut<0x1::type_name::TypeName, 0x2::balance::Balance<T0>>(&mut arg0.balances, v0), arg1);
        } else {
            0x2::bag::add<0x1::type_name::TypeName, 0x2::balance::Balance<T0>>(&mut arg0.balances, v0, arg1);
        };
    }

    public fun key_epoch(arg0: &Vault) : u64 {
        arg0.key_epoch
    }

    public fun machine(arg0: &Vault) : (vector<u8>, u64) {
        (arg0.machine_blob, arg0.machine_seq)
    }

    public fun make_it_mine(arg0: &0x75e5db3ffac98562781cb57b2039ab6bb8de4038168f4d2457a82cc4fca72916::computer::Computer, arg1: &mut Vault, arg2: vector<u8>, arg3: address, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        assert_owner(arg1, arg0);
        assert!(arg3 != @0x0, 5);
        assert!(arg3 != arg1.session, 9);
        assert!(arg4 <= 200000000, 4);
        assert!(0x1::vector::length<u8>(&arg2) <= 4096, 8);
        let v0 = arg1.session;
        arg1.key_epoch = arg1.key_epoch + 1;
        arg1.sealed_master_key = arg2;
        arg1.session = arg3;
        let v1 = 0x2::clock::timestamp_ms(arg5);
        let v2 = 0;
        let v3 = 0x1::vector::length<0x1::type_name::TypeName>(&arg1.allowance_types);
        while (v2 < v3) {
            let v4 = 0x2::table::borrow_mut<0x1::type_name::TypeName, Allowance>(&mut arg1.allowances, *0x1::vector::borrow<0x1::type_name::TypeName>(&arg1.allowance_types, v2));
            v4.drawn = 0;
            v4.window_start_ms = v1;
            v2 = v2 + 1;
        };
        let v5 = 0x2::object::id<Vault>(arg1);
        let v6 = AllowancesReset{
            vault           : v5,
            window_start_ms : v1,
            count           : v3,
        };
        0x2::event::emit<AllowancesReset>(v6);
        if (arg4 > 0) {
            let v7 = split_balance<0x2::sui::SUI>(arg1, arg4);
            0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(v7, arg6), arg3);
        };
        let v8 = MadeItMine{
            vault          : v5,
            computer       : arg1.computer,
            by             : 0x2::tx_context::sender(arg6),
            old_session    : v0,
            new_session    : arg3,
            key_epoch      : arg1.key_epoch,
            sealed_key_len : 0x1::vector::length<u8>(&arg2),
            starter_mist   : arg4,
        };
        0x2::event::emit<MadeItMine>(v8);
    }

    public fun manifest(arg0: &Vault) : (vector<u8>, u64) {
        (arg0.manifest_blob, arg0.manifest_seq)
    }

    public fun max_starter_mist() : u64 {
        200000000
    }

    public fun min_sui() : u64 {
        1000000000
    }

    public fun min_wal_units() : u64 {
        5000000000
    }

    public fun mint<T0>(arg0: &mut 0x75e5db3ffac98562781cb57b2039ab6bb8de4038168f4d2457a82cc4fca72916::computer::Registry, arg1: 0x2::coin::Coin<0x2::sui::SUI>, arg2: 0x2::coin::Coin<T0>, arg3: 0x1::string::String, arg4: 0x1::string::String, arg5: address, arg6: u64, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : 0x75e5db3ffac98562781cb57b2039ab6bb8de4038168f4d2457a82cc4fca72916::computer::Computer {
        assert!(0x2::coin::value<0x2::sui::SUI>(&arg1) >= 1000000000, 2);
        assert!(0x2::coin::value<T0>(&arg2) >= 5000000000, 3);
        assert!(arg6 <= 200000000, 4);
        assert!(arg5 != @0x0, 5);
        let v0 = 0x2::object::new(arg8);
        let v1 = 0x2::object::uid_to_inner(&v0);
        let v2 = 0x75e5db3ffac98562781cb57b2039ab6bb8de4038168f4d2457a82cc4fca72916::computer::new(arg0, arg3, arg4, v1, arg8);
        let v3 = 0x2::clock::timestamp_ms(arg7);
        let v4 = Vault{
            id                : v0,
            computer          : 0x2::object::id<0x75e5db3ffac98562781cb57b2039ab6bb8de4038168f4d2457a82cc4fca72916::computer::Computer>(&v2),
            key_epoch         : 1,
            sealed_master_key : b"",
            session           : arg5,
            balances          : 0x2::bag::new(arg8),
            allowances        : 0x2::table::new<0x1::type_name::TypeName, Allowance>(arg8),
            allowance_types   : 0x1::vector::empty<0x1::type_name::TypeName>(),
            objects           : 0x2::object_bag::new(arg8),
            manifest_blob     : b"",
            manifest_seq      : 0,
            machine_blob      : b"",
            machine_seq       : 0,
            quota_bytes       : 1073741824,
            used_bytes        : 0,
        };
        let v5 = 0x2::coin::into_balance<0x2::sui::SUI>(arg1);
        if (arg6 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut v5, arg6), arg8), arg5);
        };
        let v6 = &mut v4;
        join_balance<0x2::sui::SUI>(v6, v5);
        let v7 = &mut v4;
        join_balance<T0>(v7, 0x2::coin::into_balance<T0>(arg2));
        let v8 = &mut v4;
        add_allowance_if_absent<0x2::sui::SUI>(v8, 250000000, 86400000, v3);
        let v9 = &mut v4;
        add_allowance_if_absent<T0>(v9, 5000000000, 86400000, v3);
        let v10 = Minted{
            computer      : 0x2::object::id<0x75e5db3ffac98562781cb57b2039ab6bb8de4038168f4d2457a82cc4fca72916::computer::Computer>(&v2),
            vault         : v1,
            serial        : 0x75e5db3ffac98562781cb57b2039ab6bb8de4038168f4d2457a82cc4fca72916::computer::serial(&v2),
            minter        : 0x2::tx_context::sender(arg8),
            session       : arg5,
            wal_type      : 0x1::type_name::with_defining_ids<T0>(),
            sui_deposited : 0x2::balance::value<0x2::sui::SUI>(&v5),
            wal_deposited : 0x2::coin::value<T0>(&arg2),
            starter_mist  : arg6,
        };
        0x2::event::emit<Minted>(v10);
        0x2::transfer::share_object<Vault>(v4);
        v2
    }

    public fun object_count(arg0: &Vault) : u64 {
        0x2::object_bag::length(&arg0.objects)
    }

    public fun quota_bytes(arg0: &Vault) : u64 {
        arg0.quota_bytes
    }

    public fun return_object<T0: store + key>(arg0: &mut Vault, arg1: T0, arg2: Borrow) {
        let Borrow {
            vault  : v0,
            object : v1,
        } = arg2;
        assert!(v0 == 0x2::object::id<Vault>(arg0), 22);
        assert!(0x2::object::id<T0>(&arg1) == v1, 21);
        0x2::object_bag::add<0x2::object::ID, T0>(&mut arg0.objects, v1, arg1);
        let v2 = ObjectReturned{
            vault  : v0,
            object : v1,
        };
        0x2::event::emit<ObjectReturned>(v2);
    }

    entry fun seal_approve(arg0: vector<u8>, arg1: &0x75e5db3ffac98562781cb57b2039ab6bb8de4038168f4d2457a82cc4fca72916::computer::Computer, arg2: &Vault) {
        assert!(check_seal_access(&arg0, arg1, arg2), 24);
    }

    public fun sealed_master_key(arg0: &Vault) : &vector<u8> {
        &arg0.sealed_master_key
    }

    public fun session(arg0: &Vault) : address {
        arg0.session
    }

    public fun set_allowance<T0>(arg0: &0x75e5db3ffac98562781cb57b2039ab6bb8de4038168f4d2457a82cc4fca72916::computer::Computer, arg1: &mut Vault, arg2: u64, arg3: u64) {
        assert_owner(arg1, arg0);
        assert!(arg3 > 0 && arg3 <= 31536000000, 10);
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        if (0x2::table::contains<0x1::type_name::TypeName, Allowance>(&arg1.allowances, v0)) {
            let v1 = 0x2::table::borrow_mut<0x1::type_name::TypeName, Allowance>(&mut arg1.allowances, v0);
            v1.per_window = arg2;
            v1.window_ms = arg3;
        } else {
            let v2 = Allowance{
                per_window      : arg2,
                window_ms       : arg3,
                window_start_ms : 0,
                drawn           : 0,
            };
            0x2::table::add<0x1::type_name::TypeName, Allowance>(&mut arg1.allowances, v0, v2);
            0x1::vector::push_back<0x1::type_name::TypeName>(&mut arg1.allowance_types, v0);
        };
        let v3 = AllowanceSet{
            vault      : 0x2::object::id<Vault>(arg1),
            coin_type  : v0,
            per_window : arg2,
            window_ms  : arg3,
        };
        0x2::event::emit<AllowanceSet>(v3);
    }

    public fun set_machine(arg0: &mut Vault, arg1: vector<u8>, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) {
        assert_session(arg0, arg3);
        set_machine_internal(arg0, arg1, arg2, false);
    }

    fun set_machine_internal(arg0: &mut Vault, arg1: vector<u8>, arg2: u64, arg3: bool) {
        check_pointer(&arg1, arg0.machine_seq, arg2);
        arg0.machine_blob = arg1;
        arg0.machine_seq = arg2;
        let v0 = MachineSet{
            vault    : 0x2::object::id<Vault>(arg0),
            blob_id  : arg1,
            seq      : arg2,
            by_owner : arg3,
        };
        0x2::event::emit<MachineSet>(v0);
    }

    public fun set_machine_owner(arg0: &0x75e5db3ffac98562781cb57b2039ab6bb8de4038168f4d2457a82cc4fca72916::computer::Computer, arg1: &mut Vault, arg2: vector<u8>, arg3: u64) {
        assert_owner(arg1, arg0);
        set_machine_internal(arg1, arg2, arg3, true);
    }

    public fun set_manifest(arg0: &mut Vault, arg1: vector<u8>, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) {
        assert_session(arg0, arg3);
        set_manifest_internal(arg0, arg1, arg2, false);
    }

    fun set_manifest_internal(arg0: &mut Vault, arg1: vector<u8>, arg2: u64, arg3: bool) {
        check_pointer(&arg1, arg0.manifest_seq, arg2);
        arg0.manifest_blob = arg1;
        arg0.manifest_seq = arg2;
        let v0 = ManifestSet{
            vault    : 0x2::object::id<Vault>(arg0),
            blob_id  : arg1,
            seq      : arg2,
            by_owner : arg3,
        };
        0x2::event::emit<ManifestSet>(v0);
    }

    public fun set_manifest_owner(arg0: &0x75e5db3ffac98562781cb57b2039ab6bb8de4038168f4d2457a82cc4fca72916::computer::Computer, arg1: &mut Vault, arg2: vector<u8>, arg3: u64) {
        assert_owner(arg1, arg0);
        set_manifest_internal(arg1, arg2, arg3, true);
    }

    public fun set_quota(arg0: &0x75e5db3ffac98562781cb57b2039ab6bb8de4038168f4d2457a82cc4fca72916::computer::Computer, arg1: &mut Vault, arg2: u64) {
        assert_owner(arg1, arg0);
        assert!(arg2 >= arg1.used_bytes, 20);
        arg1.quota_bytes = arg2;
        let v0 = QuotaSet{
            vault       : 0x2::object::id<Vault>(arg1),
            quota_bytes : arg2,
        };
        0x2::event::emit<QuotaSet>(v0);
    }

    public fun set_sealed_master_key(arg0: &mut Vault, arg1: vector<u8>, arg2: &mut 0x2::tx_context::TxContext) {
        assert_session(arg0, arg2);
        assert!(0x1::vector::is_empty<u8>(&arg0.sealed_master_key), 6);
        assert!(!0x1::vector::is_empty<u8>(&arg1), 7);
        assert!(0x1::vector::length<u8>(&arg1) <= 4096, 8);
        arg0.sealed_master_key = arg1;
        let v0 = SealedKeySet{
            vault     : 0x2::object::id<Vault>(arg0),
            key_epoch : arg0.key_epoch,
            len       : 0x1::vector::length<u8>(&arg1),
        };
        0x2::event::emit<SealedKeySet>(v0);
    }

    public fun set_usage(arg0: &mut Vault, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) {
        assert_session(arg0, arg2);
        assert!(arg1 <= arg0.quota_bytes, 19);
        arg0.used_bytes = arg1;
        let v0 = UsageSet{
            vault      : 0x2::object::id<Vault>(arg0),
            used_bytes : arg1,
        };
        0x2::event::emit<UsageSet>(v0);
    }

    fun split_balance<T0>(arg0: &mut Vault, arg1: u64) : 0x2::balance::Balance<T0> {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        assert!(0x2::bag::contains<0x1::type_name::TypeName>(&arg0.balances, v0), 13);
        let v1 = 0x2::bag::borrow_mut<0x1::type_name::TypeName, 0x2::balance::Balance<T0>>(&mut arg0.balances, v0);
        assert!(0x2::balance::value<T0>(v1) >= arg1, 13);
        0x2::balance::split<T0>(v1, arg1)
    }

    public fun store_object<T0: store + key>(arg0: &mut Vault, arg1: T0, arg2: &mut 0x2::tx_context::TxContext) {
        assert_session(arg0, arg2);
        let v0 = 0x2::object::id<T0>(&arg1);
        0x2::object_bag::add<0x2::object::ID, T0>(&mut arg0.objects, v0, arg1);
        let v1 = ObjectStored{
            vault       : 0x2::object::id<Vault>(arg0),
            object      : v0,
            object_type : 0x1::type_name::with_defining_ids<T0>(),
            by_owner    : false,
        };
        0x2::event::emit<ObjectStored>(v1);
    }

    public fun store_object_owner<T0: store + key>(arg0: &0x75e5db3ffac98562781cb57b2039ab6bb8de4038168f4d2457a82cc4fca72916::computer::Computer, arg1: &mut Vault, arg2: T0) {
        assert_owner(arg1, arg0);
        let v0 = 0x2::object::id<T0>(&arg2);
        let v1 = OwnerKey{pos0: v0};
        0x2::object_bag::add<OwnerKey, T0>(&mut arg1.objects, v1, arg2);
        let v2 = ObjectStored{
            vault       : 0x2::object::id<Vault>(arg1),
            object      : v0,
            object_type : 0x1::type_name::with_defining_ids<T0>(),
            by_owner    : true,
        };
        0x2::event::emit<ObjectStored>(v2);
    }

    public fun take_object<T0: store + key>(arg0: &0x75e5db3ffac98562781cb57b2039ab6bb8de4038168f4d2457a82cc4fca72916::computer::Computer, arg1: &mut Vault, arg2: 0x2::object::ID, arg3: &mut 0x2::tx_context::TxContext) : T0 {
        assert_owner(arg1, arg0);
        let v0 = OwnerKey{pos0: arg2};
        let v1 = if (0x2::object_bag::contains<OwnerKey>(&arg1.objects, v0)) {
            let v2 = OwnerKey{pos0: arg2};
            0x2::object_bag::remove<OwnerKey, T0>(&mut arg1.objects, v2)
        } else {
            assert!(0x2::object_bag::contains<0x2::object::ID>(&arg1.objects, arg2), 23);
            0x2::object_bag::remove<0x2::object::ID, T0>(&mut arg1.objects, arg2)
        };
        let v3 = ObjectTaken{
            vault  : 0x2::object::id<Vault>(arg1),
            object : arg2,
            by     : 0x2::tx_context::sender(arg3),
        };
        0x2::event::emit<ObjectTaken>(v3);
        v1
    }

    public fun used_bytes(arg0: &Vault) : u64 {
        arg0.used_bytes
    }

    public fun withdraw<T0>(arg0: &0x75e5db3ffac98562781cb57b2039ab6bb8de4038168f4d2457a82cc4fca72916::computer::Computer, arg1: &mut Vault, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        assert_owner(arg1, arg0);
        assert!(arg2 > 0, 14);
        let v0 = split_balance<T0>(arg1, arg2);
        let v1 = Withdrawn{
            vault     : 0x2::object::id<Vault>(arg1),
            coin_type : 0x1::type_name::with_defining_ids<T0>(),
            amount    : arg2,
            by        : 0x2::tx_context::sender(arg3),
        };
        0x2::event::emit<Withdrawn>(v1);
        0x2::coin::from_balance<T0>(v0, arg3)
    }

    // decompiled from Move bytecode v7
}

