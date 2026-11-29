module 0x5cae1fbd88c8252e1f1a627fef8154c09b70b06e5f5058215f342061853336f4::cctp_note {
    struct CCTP_NOTE has drop {
        dummy_field: bool,
    }

    struct Note has store, key {
        id: 0x2::object::UID,
        text: 0x1::string::String,
    }

    struct NoteSent has copy, drop {
        recipient: address,
        text: 0x1::string::String,
    }

    public fun burn(arg0: Note) {
        let Note {
            id   : v0,
            text : _,
        } = arg0;
        0x2::object::delete(v0);
    }

    fun init(arg0: CCTP_NOTE, arg1: &mut 0x2::tx_context::TxContext) {
        0x2::transfer::public_transfer<0x2::package::Publisher>(0x2::package::claim<CCTP_NOTE>(arg0, arg1), 0x2::tx_context::sender(arg1));
    }

    public fun send(arg0: address, arg1: 0x1::string::String, arg2: &mut 0x2::tx_context::TxContext) {
        let v0 = NoteSent{
            recipient : arg0,
            text      : arg1,
        };
        0x2::event::emit<NoteSent>(v0);
        let v1 = Note{
            id   : 0x2::object::new(arg2),
            text : arg1,
        };
        0x2::transfer::public_transfer<Note>(v1, arg0);
    }

    // decompiled from Move bytecode v7
}

