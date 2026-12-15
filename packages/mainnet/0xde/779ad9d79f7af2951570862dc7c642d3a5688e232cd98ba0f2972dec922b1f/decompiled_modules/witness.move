module 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::witness {
    struct BillingWitness has drop {
        dummy_field: bool,
    }

    public(friend) fun w() : BillingWitness {
        BillingWitness{dummy_field: false}
    }

    // decompiled from Move bytecode v7
}

