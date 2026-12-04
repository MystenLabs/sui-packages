module 0xacf5eae14e1b804c8388cc6aa65afec0b088d7cd9e59cee71593acbeaaead9ec::tc1 {
    struct TC1 has drop {
        dummy_field: bool,
    }

    struct Treasury has key {
        id: 0x2::object::UID,
        cap: 0x2::coin::TreasuryCap<TC1>,
    }

    public fun mint(arg0: &mut Treasury, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<TC1> {
        0x2::coin::mint<TC1>(&mut arg0.cap, arg1, arg2)
    }

    fun init(arg0: TC1, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = 6;
        let (v1, v2) = 0x2::coin::create_currency<TC1>(arg0, v0, b"TC1", b"TC1", b"Test TC", 0x1::option::none<0x2::url::Url>(), arg1);
        let v3 = v1;
        0x2::coin::mint_and_transfer<TC1>(&mut v3, 0x1::u64::pow(10, v0), 0x2::tx_context::sender(arg1), arg1);
        let v4 = Treasury{
            id  : 0x2::object::new(arg1),
            cap : v3,
        };
        0x2::transfer::share_object<Treasury>(v4);
        0x2::transfer::public_freeze_object<0x2::coin::CoinMetadata<TC1>>(v2);
    }

    // decompiled from Move bytecode v7
}

