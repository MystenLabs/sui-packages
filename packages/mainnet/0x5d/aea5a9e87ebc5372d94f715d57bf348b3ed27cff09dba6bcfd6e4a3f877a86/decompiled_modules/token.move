module 0x5daea5a9e87ebc5372d94f715d57bf348b3ed27cff09dba6bcfd6e4a3f877a86::token {
    struct TOKEN has key {
        id: 0x2::object::UID,
    }

    struct CreatorCap has key {
        id: 0x2::object::UID,
    }

    public entry fun create_token(arg0: CreatorCap, arg1: &mut 0x2::coin_registry::CoinRegistry, arg2: u8, arg3: 0x1::string::String, arg4: 0x1::string::String, arg5: 0x1::string::String, arg6: 0x1::string::String, arg7: u64, arg8: bool, arg9: &mut 0x2::tx_context::TxContext) {
        assert!(arg7 > 0, 0);
        assert!(arg2 <= 9, 1);
        let CreatorCap { id: v0 } = arg0;
        0x2::object::delete(v0);
        let (v1, v2) = 0x2::coin_registry::new_currency<TOKEN>(arg1, arg2, arg3, arg4, arg5, arg6, arg9);
        let v3 = v2;
        let v4 = v1;
        let v5 = 0x2::tx_context::sender(arg9);
        if (arg8) {
            0x2::coin_registry::make_supply_fixed_init<TOKEN>(&mut v4, v3);
        } else {
            0x2::transfer::public_transfer<0x2::coin::TreasuryCap<TOKEN>>(v3, v5);
        };
        0x2::transfer::public_transfer<0x2::coin::Coin<TOKEN>>(0x2::coin::mint<TOKEN>(&mut v3, arg7, arg9), v5);
        0x2::transfer::public_transfer<0x2::coin_registry::MetadataCap<TOKEN>>(0x2::coin_registry::finalize<TOKEN>(v4, arg9), v5);
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = CreatorCap{id: 0x2::object::new(arg0)};
        0x2::transfer::transfer<CreatorCap>(v0, 0x2::tx_context::sender(arg0));
    }

    // decompiled from Move bytecode v7
}

