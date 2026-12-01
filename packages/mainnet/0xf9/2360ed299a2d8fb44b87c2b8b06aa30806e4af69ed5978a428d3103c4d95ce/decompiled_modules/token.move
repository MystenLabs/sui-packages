module 0xf92360ed299a2d8fb44b87c2b8b06aa30806e4af69ed5978a428d3103c4d95ce::token {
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
        let (v0, v1) = 0x2::coin_registry::new_currency_with_otw<TOKEN>(arg0, 9, 0x1::string::utf8(b"SUI1"), 0x1::string::utf8(b"SUI1"), 0x1::string::utf8(b"SUI1 fixed supply of 1 billion; fee burn, rewards, and insurance vault."), 0x1::string::utf8(b"https://wallet.vn-console.com/tokens/sui1-project-v1.jpg"), arg1);
        let v2 = v1;
        0x2::transfer::public_transfer<0x2::coin::Coin<TOKEN>>(0x2::coin::mint<TOKEN>(&mut v2, 1000000000000000000, arg1), @0x90658227334b2710496428a4404b9a1d0c3a2cf05c46c2110a9caa80016d3193);
        0x2::coin_registry::finalize_and_delete_metadata_cap<TOKEN>(v0, arg1);
        let v3 = SupplyLock{
            id           : 0x2::object::new(arg1),
            treasury     : v2,
            max_supply   : 1000000000000000000,
            total_burned : 0,
        };
        0x2::transfer::share_object<SupplyLock>(v3);
        let v4 = AdminCap{id: 0x2::object::new(arg1)};
        0x2::transfer::transfer<AdminCap>(v4, 0x2::tx_context::sender(arg1));
    }

    public fun max_supply() : u64 {
        1000000000000000000
    }

    public fun total_burned(arg0: &SupplyLock) : u64 {
        arg0.total_burned
    }

    public fun transfer_token(arg0: 0x2::coin::Coin<TOKEN>, arg1: address) {
        0x2::transfer::public_transfer<0x2::coin::Coin<TOKEN>>(arg0, arg1);
    }

    // decompiled from Move bytecode v7
}

