module 0x9011a54c8c3a543bfd236b1fabef5ba4dc730c4ad1d0b117288c37cd7ddcd775::witness {
    struct WorkbenchWitness has drop {
        dummy_field: bool,
    }

    public(friend) fun w() : WorkbenchWitness {
        WorkbenchWitness{dummy_field: false}
    }

    // decompiled from Move bytecode v7
}

