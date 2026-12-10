module 0x1bda79af91d0e93bf3d1b32260a04b2c63baded0880b305fde3e7f6ab4ac10ff::memo {
    struct MemoEvent has copy, drop {
        from: address,
        to: address,
        message: 0x1::string::String,
    }

    entry fun leave_memo(arg0: address, arg1: 0x1::string::String, arg2: &0x2::tx_context::TxContext) {
        let v0 = MemoEvent{
            from    : 0x2::tx_context::sender(arg2),
            to      : arg0,
            message : arg1,
        };
        0x2::event::emit<MemoEvent>(v0);
    }

    // decompiled from Move bytecode v7
}

