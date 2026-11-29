module 0x26e5c3b1f037a100ac138c8c763c84270088a44b335afe40b7a9e3cf8a52394f::token {
    struct TOKEN has drop {
        dummy_field: bool,
    }

    fun init(arg0: TOKEN, arg1: &mut 0x2::tx_context::TxContext) {
        0x2::package::claim_and_keep<TOKEN>(arg0, arg1);
    }

    // decompiled from Move bytecode v7
}

