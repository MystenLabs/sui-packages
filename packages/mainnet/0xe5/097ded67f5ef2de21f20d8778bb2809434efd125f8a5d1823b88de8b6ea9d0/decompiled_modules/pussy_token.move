module 0xe5097ded67f5ef2de21f20d8778bb2809434efd125f8a5d1823b88de8b6ea9d0::pussy_token {
    struct PUSSY_TOKEN has drop {
        dummy_field: bool,
    }

    public fun burn(arg0: &mut 0x2::coin::TreasuryCap<PUSSY_TOKEN>, arg1: 0x2::coin::Coin<PUSSY_TOKEN>) {
        0x2::coin::burn<PUSSY_TOKEN>(arg0, arg1);
    }

    fun init(arg0: PUSSY_TOKEN, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin::create_currency<PUSSY_TOKEN>(arg0, 6, b"PUSSY", x"5055535359c2ae2e544f4b454e", b"ONLY +18-21 YEARS OF AGE OR OVER TO VIEW MATERIAL SEEN ON THESE WEB PAGES AFTER PRESSING LINKS. I/WE/US/MYSELF AM NOT LIABLE FOR ANYTHING SUCH AS HARM THAT MAY ARISE FROM THIS COIN. IF YOU ARE IN TROUBLE PLEASE CALL 911 OR THE TIPLINE IN YOUR AREA. THANK YOU!", 0x1::option::some<0x2::url::Url>(0x2::url::new_unsafe_from_bytes(b"https://orange-neighbouring-hippopotamus-114.mypinata.cloud/ipfs/bafybeiemagkydm5tfihmxztffndttcaptqmpwctgx6zgpublbzxnq2rsge")), arg1);
        0x2::transfer::public_transfer<0x2::coin::TreasuryCap<PUSSY_TOKEN>>(v0, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_freeze_object<0x2::coin::CoinMetadata<PUSSY_TOKEN>>(v1);
    }

    public fun mint(arg0: &mut 0x2::coin::TreasuryCap<PUSSY_TOKEN>, arg1: u64, arg2: address, arg3: &mut 0x2::tx_context::TxContext) {
        0x2::coin::mint_and_transfer<PUSSY_TOKEN>(arg0, arg1, arg2, arg3);
    }

    // decompiled from Move bytecode v7
}

