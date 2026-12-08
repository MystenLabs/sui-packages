module 0x5cf800bd3a5aaeaee06c04e93c4e270b7ad1594851381d29c490abf7159cb4d0::message {
    struct Message has copy, drop {
        sender: address,
        text: 0x1::string::String,
    }

    public fun post(arg0: 0x1::string::String, arg1: &0x2::tx_context::TxContext) {
        let v0 = Message{
            sender : 0x2::tx_context::sender(arg1),
            text   : arg0,
        };
        0x2::event::emit<Message>(v0);
    }

    // decompiled from Move bytecode v7
}

