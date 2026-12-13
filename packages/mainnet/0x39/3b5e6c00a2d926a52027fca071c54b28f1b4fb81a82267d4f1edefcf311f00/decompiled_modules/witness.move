module 0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::witness {
    struct BillingWitness has drop {
        dummy_field: bool,
    }

    public(friend) fun w() : BillingWitness {
        BillingWitness{dummy_field: false}
    }

    // decompiled from Move bytecode v7
}

