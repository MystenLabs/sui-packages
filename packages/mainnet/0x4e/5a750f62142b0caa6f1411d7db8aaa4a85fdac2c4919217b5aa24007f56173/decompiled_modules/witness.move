module 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::witness {
    struct ComputeWitness has drop {
        dummy_field: bool,
    }

    public(friend) fun w() : ComputeWitness {
        ComputeWitness{dummy_field: false}
    }

    // decompiled from Move bytecode v7
}

