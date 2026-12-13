module 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::witness {
    struct InfraWitness has drop {
        dummy_field: bool,
    }

    public(friend) fun w() : InfraWitness {
        InfraWitness{dummy_field: false}
    }

    // decompiled from Move bytecode v7
}

