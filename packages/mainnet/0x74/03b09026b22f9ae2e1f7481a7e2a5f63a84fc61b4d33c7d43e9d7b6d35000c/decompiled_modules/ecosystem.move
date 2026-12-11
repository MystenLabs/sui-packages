module 0x7403b09026b22f9ae2e1f7481a7e2a5f63a84fc61b4d33c7d43e9d7b6d35000c::ecosystem {
    struct ManagerCap has store {
        dummy_field: bool,
    }

    struct Version has key {
        id: 0x2::object::UID,
        value: u64,
        fee_pool: FeePool,
        authority: 0x2::vec_set::VecSet<address>,
        u64_padding: vector<u64>,
    }

    struct AuthorityChanged has copy, drop {
        authority: address,
        added: bool,
        sender: address,
    }

    struct FeePool has store, key {
        id: 0x2::object::UID,
        fee_infos: vector<FeeInfo>,
    }

    struct FeeInfo has copy, drop, store {
        token: 0x1::type_name::TypeName,
        value: u64,
    }

    struct SendFeeEvent has copy, drop {
        token: 0x1::type_name::TypeName,
        log: vector<u64>,
        bcs_padding: vector<vector<u8>>,
    }

    entry fun add_authorized_user(arg0: &mut Version, arg1: address, arg2: &0x2::tx_context::TxContext) {
        verify(arg0, arg2);
        assert!(!0x2::vec_set::contains<address>(&arg0.authority, &arg1), 0);
        0x2::vec_set::insert<address>(&mut arg0.authority, arg1);
        let v0 = AuthorityChanged{
            authority : arg1,
            added     : true,
            sender    : 0x2::tx_context::sender(arg2),
        };
        0x2::event::emit<AuthorityChanged>(v0);
    }

    fun assert_fee_address_set(arg0: address) {
        assert!(arg0 != @0x1 && arg0 != @0x0, 5);
    }

    public(friend) fun borrow_uid(arg0: &Version) : &0x2::object::UID {
        &arg0.id
    }

    public(friend) fun borrow_uid_mut(arg0: &mut Version) : &mut 0x2::object::UID {
        &mut arg0.id
    }

    public fun burn_manager_cap(arg0: &Version, arg1: ManagerCap, arg2: &0x2::tx_context::TxContext) {
        verify(arg0, arg2);
        let ManagerCap {  } = arg1;
    }

    public(friend) fun charge_fee<T0>(arg0: &mut Version, arg1: 0x2::balance::Balance<T0>) {
        version_check(arg0);
        if (0x2::balance::value<T0>(&arg1) == 0) {
            0x2::balance::destroy_zero<T0>(arg1);
            return
        };
        let v0 = 0;
        while (v0 < 0x1::vector::length<FeeInfo>(&arg0.fee_pool.fee_infos)) {
            let v1 = 0x1::vector::borrow_mut<FeeInfo>(&mut arg0.fee_pool.fee_infos, v0);
            if (v1.token == 0x1::type_name::with_defining_ids<T0>()) {
                v1.value = v1.value + 0x2::balance::value<T0>(&arg1);
                0x2::balance::join<T0>(0x2::dynamic_field::borrow_mut<0x1::type_name::TypeName, 0x2::balance::Balance<T0>>(&mut arg0.fee_pool.id, 0x1::type_name::with_defining_ids<T0>()), arg1);
                return
            };
            v0 = v0 + 1;
        };
        let v2 = FeeInfo{
            token : 0x1::type_name::with_defining_ids<T0>(),
            value : 0x2::balance::value<T0>(&arg1),
        };
        0x1::vector::push_back<FeeInfo>(&mut arg0.fee_pool.fee_infos, v2);
        0x2::dynamic_field::add<0x1::type_name::TypeName, 0x2::balance::Balance<T0>>(&mut arg0.fee_pool.id, 0x1::type_name::with_defining_ids<T0>(), arg1);
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        assert_fee_address_set(@0x6c99c11b912fe8261fba69507342dce24955d63caefa6d680b9bc51ecf06c626);
        init_(arg0);
    }

    fun init_(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = FeePool{
            id        : 0x2::object::new(arg0),
            fee_infos : 0x1::vector::empty<FeeInfo>(),
        };
        let v1 = Version{
            id          : 0x2::object::new(arg0),
            value       : 1,
            fee_pool    : v0,
            authority   : 0x2::vec_set::singleton<address>(0x2::tx_context::sender(arg0)),
            u64_padding : vector[],
        };
        0x2::transfer::share_object<Version>(v1);
    }

    public fun issue_manager_cap(arg0: &Version, arg1: &0x2::tx_context::TxContext) : ManagerCap {
        verify(arg0, arg1);
        ManagerCap{dummy_field: false}
    }

    entry fun remove_authorized_user(arg0: &mut Version, arg1: address, arg2: &0x2::tx_context::TxContext) {
        verify(arg0, arg2);
        assert!(0x2::vec_set::contains<address>(&arg0.authority, &arg1), 1);
        0x2::vec_set::remove<address>(&mut arg0.authority, &arg1);
        assert!(0x2::vec_set::length<address>(&arg0.authority) > 0, 2);
        let v0 = AuthorityChanged{
            authority : arg1,
            added     : false,
            sender    : 0x2::tx_context::sender(arg2),
        };
        0x2::event::emit<AuthorityChanged>(v0);
    }

    entry fun send_fee<T0>(arg0: &mut Version, arg1: &mut 0x2::tx_context::TxContext) {
        version_check(arg0);
        let v0 = 0;
        while (v0 < 0x1::vector::length<FeeInfo>(&arg0.fee_pool.fee_infos)) {
            let v1 = 0x1::vector::borrow_mut<FeeInfo>(&mut arg0.fee_pool.fee_infos, v0);
            if (v1.token == 0x1::type_name::with_defining_ids<T0>()) {
                0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(0x2::balance::withdraw_all<T0>(0x2::dynamic_field::borrow_mut<0x1::type_name::TypeName, 0x2::balance::Balance<T0>>(&mut arg0.fee_pool.id, 0x1::type_name::with_defining_ids<T0>())), arg1), @0x6c99c11b912fe8261fba69507342dce24955d63caefa6d680b9bc51ecf06c626);
                let v2 = 0x1::vector::empty<u64>();
                0x1::vector::push_back<u64>(&mut v2, v1.value);
                let v3 = SendFeeEvent{
                    token       : 0x1::type_name::with_defining_ids<T0>(),
                    log         : v2,
                    bcs_padding : vector[],
                };
                0x2::event::emit<SendFeeEvent>(v3);
                v1.value = 0;
            };
            v0 = v0 + 1;
        };
    }

    entry fun upgrade(arg0: &mut Version, arg1: &0x2::tx_context::TxContext) {
        verify(arg0, arg1);
        arg0.value = 1;
    }

    public(friend) fun verify(arg0: &Version, arg1: &0x2::tx_context::TxContext) {
        version_check(arg0);
        let v0 = 0x2::tx_context::sender(arg1);
        assert!(0x2::vec_set::contains<address>(&arg0.authority, &v0), 4);
    }

    public(friend) fun version_check(arg0: &Version) {
        assert!(1 >= arg0.value, 3);
    }

    // decompiled from Move bytecode v7
}

