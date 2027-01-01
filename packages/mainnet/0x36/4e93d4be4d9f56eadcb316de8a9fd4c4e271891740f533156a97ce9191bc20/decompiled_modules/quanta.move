module 0x364e93d4be4d9f56eadcb316de8a9fd4c4e271891740f533156a97ce9191bc20::quanta {
    struct QUANTA has drop {
        dummy_field: bool,
    }

    public fun burn(arg0: &mut 0x2::coin::TreasuryCap<QUANTA>, arg1: 0x2::coin::Coin<QUANTA>) {
        0x2::coin::burn<QUANTA>(arg0, arg1);
    }

    fun init(arg0: QUANTA, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin::create_currency<QUANTA>(arg0, 2, b"QUANTUM", b"QUANTA", x"225175616e74612220617265206469736372657465207061636b657473206f6620706879736963616c207175616e746974696573e28094656e657267792c206368617267652c20616e67756c6172206d6f6d656e74756d2c206f72206c696768742e20546869732064697363726574656e65737320697320776861742064697374696e67756973686573207175616e74756d20706879736963732066726f6d20636c6173736963616c2070687973696373202d20544f54414c4c59204a55535420464f522046554e21204e4f4e20534552494f555320425559455253204f462054484520434f494e2f544f4b454e204f4e4c592e20492f57452f555320415245204e4f54204c4941424c4520464f52204c4f5353204f462056414c5545204f52204741494e204f462056414c554520414654455220494e56455354494e472e205448414e4b20594f5520534f204d55434820464f5220594f5552204b494e444e45535321", 0x1::option::some<0x2::url::Url>(0x2::url::new_unsafe_from_bytes(b"https://ipfs.io/ipfs/bafybeietcvv7rsnhhq6fcxlkkdj3e65ealm5pemji3o7ns52nk7x6la6vu")), arg1);
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<QUANTA>>(v0, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_freeze_object<0x2::coin::CoinMetadata<QUANTA>>(v1);
    }

    public fun mint(arg0: &mut 0x2::coin::TreasuryCap<QUANTA>, arg1: u64, arg2: address, arg3: &mut 0x2::tx_context::TxContext) {
        0x2::coin::mint_and_transfer<QUANTA>(arg0, arg1, arg2, arg3);
    }

    // decompiled from Move bytecode v7
}

