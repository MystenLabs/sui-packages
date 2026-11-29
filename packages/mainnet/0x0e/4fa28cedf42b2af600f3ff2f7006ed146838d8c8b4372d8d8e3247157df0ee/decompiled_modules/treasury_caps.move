module 0xe4fa28cedf42b2af600f3ff2f7006ed146838d8c8b4372d8d8e3247157df0ee::treasury_caps {
    struct TreasuryCaps has store, key {
        id: 0x2::object::UID,
    }

    public(friend) fun get_mut_treasury_cap<T0>(arg0: &mut TreasuryCaps) : &mut 0x2::coin::TreasuryCap<T0> {
        0x2::dynamic_object_field::borrow_mut<0x1::type_name::TypeName, 0x2::coin::TreasuryCap<T0>>(&mut arg0.id, 0x1::type_name::with_defining_ids<T0>())
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = TreasuryCaps{id: 0x2::object::new(arg0)};
        0x2::transfer::share_object<TreasuryCaps>(v0);
    }

    public fun manager_store_treasury_cap<T0>(arg0: &0xb0dde49e23c3cba80037bbc207242ce7d05bfadf1afbedd031f3f7ad0daf0d38::admin::Version, arg1: &mut TreasuryCaps, arg2: 0x2::coin::TreasuryCap<T0>, arg3: &0x2::tx_context::TxContext) {
        0xe4fa28cedf42b2af600f3ff2f7006ed146838d8c8b4372d8d8e3247157df0ee::core_admin::verify(arg0, arg3);
        assert!(0x2::coin::total_supply<T0>(&arg2) == 0, 2703);
        0x2::dynamic_object_field::add<0x1::type_name::TypeName, 0x2::coin::TreasuryCap<T0>>(&mut arg1.id, 0x1::type_name::with_defining_ids<T0>(), arg2);
    }

    // decompiled from Move bytecode v7
}

