module 0x519cfe1b86e646b1221ed5750503129c426095b2d7c69c065b436ef2b18f9f1f::witness {
    struct WorkbenchWitness has drop {
        dummy_field: bool,
    }

    public(friend) fun w() : WorkbenchWitness {
        WorkbenchWitness{dummy_field: false}
    }

    // decompiled from Move bytecode v7
}

