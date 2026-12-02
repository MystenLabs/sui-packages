module 0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token {
    struct TOKEN has drop {
        dummy_field: bool,
    }

    struct AdminCap has store, key {
        id: 0x2::object::UID,
    }

    struct SupplyLock has key {
        id: 0x2::object::UID,
        treasury: 0x2::coin::TreasuryCap<TOKEN>,
        max_supply: u64,
        total_burned: u64,
    }

    public fun burn_fee(arg0: &mut SupplyLock, arg1: 0x2::coin::Coin<TOKEN>) {
        0x2::coin::burn<TOKEN>(&mut arg0.treasury, arg1);
        arg0.total_burned = arg0.total_burned + 0x2::coin::value<TOKEN>(&arg1);
    }

    fun init(arg0: TOKEN, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin_registry::new_currency_with_otw<TOKEN>(arg0, 9, 0x1::string::utf8(b"TRY1"), 0x1::string::utf8(b"TRY1"), 0x1::string::utf8(b"Live testing coin. Ten thousand units."), 0x1::string::utf8(b"https://example.com/try1.png"), arg1);
        let v2 = v1;
        0x2::transfer::public_transfer<0x2::coin::Coin<TOKEN>>(0x2::coin::mint<TOKEN>(&mut v2, 10000000000000, arg1), 0x2::tx_context::sender(arg1));
        0x2::coin_registry::finalize_and_delete_metadata_cap<TOKEN>(v0, arg1);
        let v3 = SupplyLock{
            id           : 0x2::object::new(arg1),
            treasury     : v2,
            max_supply   : 10000000000000,
            total_burned : 0,
        };
        0x2::transfer::share_object<SupplyLock>(v3);
        let v4 = AdminCap{id: 0x2::object::new(arg1)};
        0x2::transfer::transfer<AdminCap>(v4, 0x2::tx_context::sender(arg1));
    }

    public fun max_supply() : u64 {
        10000000000000
    }

    public fun total_burned(arg0: &SupplyLock) : u64 {
        arg0.total_burned
    }

    // decompiled from Move bytecode v7
}

