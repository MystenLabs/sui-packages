module 0x47d5fde334e3d8fbc2488bbfc91601bc7f728a55150615610eeff38329b693f6::SecondToken {
    struct SECONDTOKEN has drop {
        dummy_field: bool,
    }

    public fun mint(arg0: &mut 0x2::coin::TreasuryCap<SECONDTOKEN>, arg1: u64, arg2: address, arg3: &mut 0x2::tx_context::TxContext) {
        0x2::transfer::public_transfer<0x2::coin::Coin<SECONDTOKEN>>(0x2::coin::mint<SECONDTOKEN>(arg0, arg1, arg3), arg2);
    }

    fun init(arg0: SECONDTOKEN, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin::create_currency<SECONDTOKEN>(arg0, 6, b"SUI", b"Sui", x"4d6f6e657920616e6420776f726b20617265206265696e672068616e64656420746f206167656e74732e205768656e20796f752063616e277420776174636820657665727920616374696f6e2c207468652072756c6573206861766520746f2e204f6e205375692c207468652072756c65732074726176656c207769746820746865206d6f6e657920616e6420686f6c64206174206d616368696e6520737065656420e2809420666f722070656f706c6520616e64206167656e747320616c696b652e20446f6e277420747275737420746865206167656e742e205472757374207468652072756c65732e", 0x1::option::none<0x2::url::Url>(), arg1);
        let v2 = v0;
        0x2::transfer::public_freeze_object<0x2::coin::CoinMetadata<SECONDTOKEN>>(v1);
        0x2::transfer::public_transfer<0x2::coin::Coin<SECONDTOKEN>>(0x2::coin::mint<SECONDTOKEN>(&mut v2, 10000000000000000, arg1), 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<SECONDTOKEN>>(v2, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

