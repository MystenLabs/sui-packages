module 0xf7d46e4a2b6e2eb57a43a11e699246a4ad765e49fc73a4c868ce7587e658d98c::nonce {
    struct Nonce has key {
        id: 0x2::object::UID,
        counter: u64,
    }

    public fun bump(arg0: &mut Nonce) {
        arg0.counter = arg0.counter + 1;
    }

    public fun counter(arg0: &Nonce) : u64 {
        arg0.counter
    }

    public fun create(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = Nonce{
            id      : 0x2::object::new(arg0),
            counter : 0,
        };
        0x2::transfer::transfer<Nonce>(v0, 0x2::tx_context::sender(arg0));
    }

    // decompiled from Move bytecode v7
}

