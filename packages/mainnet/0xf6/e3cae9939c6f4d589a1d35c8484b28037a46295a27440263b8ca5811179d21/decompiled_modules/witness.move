module 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::witness {
    struct InfraWitness has drop {
        dummy_field: bool,
    }

    public(friend) fun w() : InfraWitness {
        InfraWitness{dummy_field: false}
    }

    // decompiled from Move bytecode v7
}

