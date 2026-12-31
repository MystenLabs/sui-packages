module 0x6cbac9da77c7eef3579c3db8d720f82fb582215c022e224421bd7da8b658908::vault {
    struct AdminCap has store, key {
        id: 0x2::object::UID,
    }

    struct Ext has drop {
        dummy_field: bool,
    }

    struct Vault<phantom T0> has key {
        id: 0x2::object::UID,
        version: u64,
        kiosk: 0x2::object::ID,
        open: bool,
        root: vector<u8>,
        types: 0x2::vec_set::VecSet<0x1::type_name::TypeName>,
        points: vector<u64>,
        points_per_token: u64,
        leftover: 0x2::table::Table<address, u64>,
        burned: u64,
        paid: u64,
    }

    struct Burned has copy, drop {
        vault: 0x2::object::ID,
        piece: 0x2::object::ID,
        burner: address,
        category: u8,
        points: u64,
        tokens: u64,
    }

    struct RootSet has copy, drop {
        vault: 0x2::object::ID,
        root: vector<u8>,
    }

    struct RatesSet has copy, drop {
        vault: 0x2::object::ID,
        points: vector<u64>,
        points_per_token: u64,
    }

    struct Withdrawn has copy, drop {
        vault: 0x2::object::ID,
        recipient: address,
        amount: u64,
    }

    struct Leaf has drop {
        prefix: u8,
        piece: 0x2::object::ID,
        category: u8,
    }

    struct Node has drop {
        prefix: u8,
        low: address,
        high: address,
    }

    public fun new<T0>(arg0: &AdminCap, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::kiosk::new(arg1);
        let v2 = v1;
        let v3 = v0;
        let v4 = 0x2::object::new(arg1);
        let v5 = Ext{dummy_field: false};
        0x2::kiosk_extension::add<Ext>(v5, &mut v3, &v2, 3, arg1);
        0x434b5bd8f6a7b05fede0ff46c6e511d71ea326ed38056e3bcd681d2d7c2a7879::personal_kiosk::create_for(&mut v3, v2, 0x2::object::uid_to_address(&v4), arg1);
        let v6 = Vault<T0>{
            id               : v4,
            version          : 1,
            kiosk            : 0x2::object::id<0x2::kiosk::Kiosk>(&v3),
            open             : false,
            root             : b"",
            types            : 0x2::vec_set::empty<0x1::type_name::TypeName>(),
            points           : vector[],
            points_per_token : 0,
            leftover         : 0x2::table::new<address, u64>(arg1),
            burned           : 0,
            paid             : 0,
        };
        0x2::transfer::share_object<Vault<T0>>(v6);
        0x2::transfer::public_share_object<0x2::kiosk::Kiosk>(v3);
    }

    public(friend) fun lock<T0, T1: store + key>(arg0: &Vault<T0>, arg1: &mut 0x2::kiosk::Kiosk, arg2: &0x2::transfer_policy::TransferPolicy<T1>, arg3: T1) {
        assert_version<T0>(arg0);
        assert!(0x2::object::id<0x2::kiosk::Kiosk>(arg1) == arg0.kiosk, 13835903974861307911);
        let v0 = 0x1::type_name::with_defining_ids<T1>();
        assert!(0x2::vec_set::contains<0x1::type_name::TypeName>(&arg0.types, &v0), 13836185454133116937);
        let v1 = Ext{dummy_field: false};
        0x2::kiosk_extension::lock<Ext, T1>(v1, arg1, arg3, arg2);
    }

    public fun add_type<T0, T1: store + key>(arg0: &mut Vault<T0>, arg1: &AdminCap) {
        assert_version<T0>(arg0);
        assert!(!arg0.open, 13835622031733030917);
        0x2::vec_set::insert<0x1::type_name::TypeName>(&mut arg0.types, 0x1::type_name::with_defining_ids<T1>());
    }

    fun assert_version<T0>(arg0: &Vault<T0>) {
        assert!(arg0.version == 1, 13835059829103656961);
    }

    public fun burn<T0, T1: store + key>(arg0: &mut Vault<T0>, arg1: &mut 0x2::kiosk::Kiosk, arg2: &0x2::transfer_policy::TransferPolicy<T1>, arg3: &mut 0xe2f75f77648329be3eac31d8455c81df95003dcb5ed50964102b7e1d44f82ad5::account::Account, arg4: T1, arg5: u8, arg6: vector<vector<u8>>, arg7: &mut 0x2::tx_context::TxContext) : 0xe2f75f77648329be3eac31d8455c81df95003dcb5ed50964102b7e1d44f82ad5::request::Request<0xe2f75f77648329be3eac31d8455c81df95003dcb5ed50964102b7e1d44f82ad5::send_funds::SendFunds<0x2::balance::Balance<T0>>> {
        assert_version<T0>(arg0);
        assert!(arg0.open, 13835340848813965315);
        assert!(0x2::object::id<0x2::kiosk::Kiosk>(arg1) == arg0.kiosk, 13835903803062616071);
        let v0 = 0x1::type_name::with_defining_ids<T1>();
        assert!(0x2::vec_set::contains<0x1::type_name::TypeName>(&arg0.types, &v0), 13836185282334425097);
        let v1 = 0x2::object::id<T1>(&arg4);
        assert!(verify(arg0.root, leaf(v1, arg5), arg6), 13836466765901201419);
        let v2 = points_of<T0>(arg0, arg5);
        assert!(v2 > 0, 13836185299514294281);
        let v3 = Ext{dummy_field: false};
        0x2::kiosk_extension::lock<Ext, T1>(v3, arg1, arg4, arg2);
        let v4 = 0x2::tx_context::sender(arg7);
        let v5 = if (0x2::table::contains<address, u64>(&arg0.leftover, v4)) {
            0x2::table::remove<address, u64>(&mut arg0.leftover, v4)
        } else {
            0
        };
        let v6 = v2 + v5;
        let v7 = v6 / arg0.points_per_token;
        let v8 = v6 % arg0.points_per_token;
        if (v8 > 0) {
            0x2::table::add<address, u64>(&mut arg0.leftover, v4, v8);
        };
        arg0.burned = arg0.burned + 1;
        arg0.paid = arg0.paid + v7;
        let v9 = Burned{
            vault    : 0x2::object::uid_to_inner(&arg0.id),
            piece    : v1,
            burner   : v4,
            category : arg5,
            points   : v2,
            tokens   : v7,
        };
        0x2::event::emit<Burned>(v9);
        let v10 = 0xe2f75f77648329be3eac31d8455c81df95003dcb5ed50964102b7e1d44f82ad5::account::new_auth_as_object(&mut arg0.id);
        0xe2f75f77648329be3eac31d8455c81df95003dcb5ed50964102b7e1d44f82ad5::account::unsafe_send_balance<T0>(arg3, &v10, v4, v7, arg7)
    }

    public fun burned<T0>(arg0: &Vault<T0>) : u64 {
        arg0.burned
    }

    public fun improve_rates<T0>(arg0: &mut Vault<T0>, arg1: &AdminCap, arg2: vector<u64>, arg3: u64, arg4: vector<address>) {
        assert_version<T0>(arg0);
        assert!(!arg0.open, 13835621924358848517);
        assert!(arg3 > 0, 13837029303538024463);
        let v0 = arg0.points_per_token;
        assert!(0x1::vector::length<u64>(&arg2) == 0x1::vector::length<u64>(&arg0.points), 13838155212035325975);
        let v1 = 0;
        while (v1 < 0x1::vector::length<u64>(&arg2)) {
            let v2 = *0x1::vector::borrow<u64>(&arg0.points, v1);
            let v3 = *0x1::vector::borrow<u64>(&arg2, v1);
            assert!(v2 == 0 == v3 == 0, 13838155224920227863);
            assert!(v3 * v0 >= v2 * arg3, 13838155233510162455);
            v1 = v1 + 1;
        };
        if (arg3 > v0) {
            let v4 = vector[];
            0x1::vector::reverse<address>(&mut arg4);
            let v5 = 0;
            while (v5 < 0x1::vector::length<address>(&arg4)) {
                0x1::vector::push_back<u64>(&mut v4, (0x2::table::remove<address, u64>(&mut arg0.leftover, 0x1::vector::pop_back<address>(&mut arg4)) * arg3 + v0 - 1) / v0);
                v5 = v5 + 1;
            };
            0x1::vector::destroy_empty<address>(arg4);
            assert!(0x2::table::is_empty<address, u64>(&arg0.leftover), 13838436734256807961);
            0x1::vector::reverse<u64>(&mut v4);
            assert!(0x1::vector::length<address>(&arg4) == 0x1::vector::length<u64>(&v4), 13906835162185859071);
            0x1::vector::reverse<address>(&mut arg4);
            let v6 = 0;
            while (v6 < 0x1::vector::length<address>(&arg4)) {
                0x2::table::add<address, u64>(&mut arg0.leftover, 0x1::vector::pop_back<address>(&mut arg4), 0x1::vector::pop_back<u64>(&mut v4));
                v6 = v6 + 1;
            };
            0x1::vector::destroy_empty<address>(arg4);
            0x1::vector::destroy_empty<u64>(v4);
        } else {
            assert!(0x1::vector::is_empty<address>(&arg4), 13838718217823584283);
        };
        arg0.points = arg2;
        arg0.points_per_token = arg3;
        let v7 = RatesSet{
            vault            : 0x2::object::uid_to_inner(&arg0.id),
            points           : arg2,
            points_per_token : arg3,
        };
        0x2::event::emit<RatesSet>(v7);
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = AdminCap{id: 0x2::object::new(arg0)};
        0x2::transfer::public_transfer<AdminCap>(v0, 0x2::tx_context::sender(arg0));
    }

    public fun is_open<T0>(arg0: &Vault<T0>) : bool {
        arg0.open
    }

    public fun kiosk_id<T0>(arg0: &Vault<T0>) : 0x2::object::ID {
        arg0.kiosk
    }

    public fun leaf(arg0: 0x2::object::ID, arg1: u8) : vector<u8> {
        let v0 = Leaf{
            prefix   : 0,
            piece    : arg0,
            category : arg1,
        };
        let v1 = 0x2::bcs::to_bytes<Leaf>(&v0);
        0x2::hash::blake2b256(&v1)
    }

    public fun leftover_of<T0>(arg0: &Vault<T0>, arg1: address) : u64 {
        if (0x2::table::contains<address, u64>(&arg0.leftover, arg1)) {
            *0x2::table::borrow<address, u64>(&arg0.leftover, arg1)
        } else {
            0
        }
    }

    public fun leftover_wallets<T0>(arg0: &Vault<T0>) : u64 {
        0x2::table::length<address, u64>(&arg0.leftover)
    }

    public fun migrate<T0>(arg0: &mut Vault<T0>, arg1: &AdminCap) {
        assert!(arg0.version < 1, 13837592536959549459);
        arg0.version = 1;
    }

    public fun paid<T0>(arg0: &Vault<T0>) : u64 {
        arg0.paid
    }

    fun parent(arg0: address, arg1: address) : address {
        let (v0, v1) = if (0x2::address::to_u256(arg0) < 0x2::address::to_u256(arg1)) {
            (arg0, arg1)
        } else {
            (arg1, arg0)
        };
        let v2 = Node{
            prefix : 1,
            low    : v0,
            high   : v1,
        };
        let v3 = 0x2::bcs::to_bytes<Node>(&v2);
        0x2::address::from_bytes(0x2::hash::blake2b256(&v3))
    }

    public fun points_of<T0>(arg0: &Vault<T0>, arg1: u8) : u64 {
        let v0 = (arg1 as u64);
        if (v0 < 0x1::vector::length<u64>(&arg0.points)) {
            *0x1::vector::borrow<u64>(&arg0.points, v0)
        } else {
            0
        }
    }

    public fun points_per_token<T0>(arg0: &Vault<T0>) : u64 {
        arg0.points_per_token
    }

    public fun remove_type<T0, T1: store + key>(arg0: &mut Vault<T0>, arg1: &AdminCap) {
        assert_version<T0>(arg0);
        assert!(!arg0.open, 13835622061797801989);
        let v0 = 0x1::type_name::with_defining_ids<T1>();
        0x2::vec_set::remove<0x1::type_name::TypeName>(&mut arg0.types, &v0);
    }

    public fun root<T0>(arg0: &Vault<T0>) : vector<u8> {
        arg0.root
    }

    public fun set_open<T0>(arg0: &mut Vault<T0>, arg1: &AdminCap, arg2: bool) {
        assert_version<T0>(arg0);
        if (arg2) {
            if (0x1::vector::length<u8>(&arg0.root) == 32) {
                let v0 = &arg0.points;
                let v1 = 0;
                while (v1 < 0x1::vector::length<u64>(v0)) {
                    if (*0x1::vector::borrow<u64>(v0, v1) > 0) {
                        /* label 8 */
                        let v2 = !0x2::vec_set::is_empty<0x1::type_name::TypeName>(&arg0.types);
                        /* label 11 */
                        assert!(v2, 13837310954608525329);
                        /* goto 14 */
                    } else {
                        /* goto 15 */
                    };
                };
            } else {
                /* goto 17 */
            };
        };
        /* label 14 */
        arg0.open = arg2;
        return
        /* label 15 */
        /* goto 3 */
        continue;
        /* goto 8 */
        /* label 17 */
        /* goto 11 */
    }

    public fun set_rates<T0>(arg0: &mut Vault<T0>, arg1: &AdminCap, arg2: vector<u64>, arg3: u64) {
        assert_version<T0>(arg0);
        assert!(!arg0.open, 13835621829869568005);
        assert!(arg0.burned == 0, 13837873633979269141);
        assert!(arg3 > 0, 13837029213343711247);
        arg0.points = arg2;
        arg0.points_per_token = arg3;
        let v0 = RatesSet{
            vault            : 0x2::object::uid_to_inner(&arg0.id),
            points           : arg2,
            points_per_token : arg3,
        };
        0x2::event::emit<RatesSet>(v0);
    }

    public fun set_root<T0>(arg0: &mut Vault<T0>, arg1: &AdminCap, arg2: vector<u8>) {
        assert_version<T0>(arg0);
        assert!(!arg0.open, 13835621765445058565);
        assert!(0x1::vector::length<u8>(&arg2) == 32, 13836747669647392781);
        arg0.root = arg2;
        let v0 = RootSet{
            vault : 0x2::object::uid_to_inner(&arg0.id),
            root  : arg2,
        };
        0x2::event::emit<RootSet>(v0);
    }

    public fun takes<T0, T1>(arg0: &Vault<T0>) : bool {
        let v0 = 0x1::type_name::with_defining_ids<T1>();
        0x2::vec_set::contains<0x1::type_name::TypeName>(&arg0.types, &v0)
    }

    public fun verify(arg0: vector<u8>, arg1: vector<u8>, arg2: vector<vector<u8>>) : bool {
        let v0 = 0x2::address::from_bytes(arg1);
        0x1::vector::reverse<vector<u8>>(&mut arg2);
        let v1 = 0;
        while (v1 < 0x1::vector::length<vector<u8>>(&arg2)) {
            v0 = parent(v0, 0x2::address::from_bytes(0x1::vector::pop_back<vector<u8>>(&mut arg2)));
            v1 = v1 + 1;
        };
        0x1::vector::destroy_empty<vector<u8>>(arg2);
        v0 == 0x2::address::from_bytes(arg0)
    }

    public fun withdraw<T0>(arg0: &mut Vault<T0>, arg1: &AdminCap, arg2: &mut 0xe2f75f77648329be3eac31d8455c81df95003dcb5ed50964102b7e1d44f82ad5::account::Account, arg3: address, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) : 0xe2f75f77648329be3eac31d8455c81df95003dcb5ed50964102b7e1d44f82ad5::request::Request<0xe2f75f77648329be3eac31d8455c81df95003dcb5ed50964102b7e1d44f82ad5::send_funds::SendFunds<0x2::balance::Balance<T0>>> {
        assert_version<T0>(arg0);
        assert!(!arg0.open, 13835622177761918981);
        let v0 = Withdrawn{
            vault     : 0x2::object::uid_to_inner(&arg0.id),
            recipient : arg3,
            amount    : arg4,
        };
        0x2::event::emit<Withdrawn>(v0);
        let v1 = 0xe2f75f77648329be3eac31d8455c81df95003dcb5ed50964102b7e1d44f82ad5::account::new_auth_as_object(&mut arg0.id);
        0xe2f75f77648329be3eac31d8455c81df95003dcb5ed50964102b7e1d44f82ad5::account::unsafe_send_balance<T0>(arg2, &v1, arg3, arg4, arg5)
    }

    // decompiled from Move bytecode v7
}

