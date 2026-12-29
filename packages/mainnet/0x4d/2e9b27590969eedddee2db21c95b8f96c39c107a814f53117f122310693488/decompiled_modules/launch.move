module 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::launch {
    struct Genesis has key {
        id: 0x2::object::UID,
    }

    struct Office has store, key {
        id: 0x2::object::UID,
        city: 0x2::object::ID,
    }

    struct Activated has copy, drop {
        city: 0x2::object::ID,
        settlement: 0x1::type_name::TypeName,
        authority: vector<u8>,
    }

    public fun rotate<T0>(arg0: &Office, arg1: &mut 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::City<T0>, arg2: vector<u8>) {
        assert!(arg0.city == 0x2::object::id<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::City<T0>>(arg1), 60);
        0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::rotate<T0>(arg1, arg2);
    }

    public fun activate<T0>(arg0: Genesis, arg1: vector<u8>, arg2: &mut 0x2::display_registry::DisplayRegistry, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        let Genesis { id: v0 } = arg0;
        0x2::object::delete(v0);
        let v1 = 0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::new<T0>(arg1, arg3, arg4);
        let v2 = 0x2::object::id<0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::City<T0>>(&v1);
        let v3 = Activated{
            city       : v2,
            settlement : 0x1::type_name::with_original_ids<T0>(),
            authority  : arg1,
        };
        0x2::event::emit<Activated>(v3);
        0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::market::launch<T0>(v2, arg4);
        0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::assets::displays(arg2, arg4);
        let v4 = Office{
            id   : 0x2::object::new(arg4),
            city : v2,
        };
        0x2::transfer::public_transfer<Office>(v4, 0x2::tx_context::sender(arg4));
        0x4d2e9b27590969eedddee2db21c95b8f96c39c107a814f53117f122310693488::city::launch<T0>(v1);
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = Genesis{id: 0x2::object::new(arg0)};
        0x2::transfer::transfer<Genesis>(v0, 0x2::tx_context::sender(arg0));
    }

    // decompiled from Move bytecode v7
}

