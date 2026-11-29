module 0x3fdaf6491b0fdfcbeefa67f3e8c8e927d42d0ee4507232f634422d0401be853d::token {
    struct TOKEN has drop {
        dummy_field: bool,
    }

    fun init(arg0: TOKEN, arg1: &mut 0x2::tx_context::TxContext) {
        0x2::package::claim_and_keep<TOKEN>(arg0, arg1);
    }

    // decompiled from Move bytecode v7
}

