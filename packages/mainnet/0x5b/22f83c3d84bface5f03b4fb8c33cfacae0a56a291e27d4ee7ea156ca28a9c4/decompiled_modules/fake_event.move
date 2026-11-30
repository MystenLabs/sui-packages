module 0x5b22f83c3d84bface5f03b4fb8c33cfacae0a56a291e27d4ee7ea156ca28a9c4::fake_event {
    struct Message has copy, drop {
        conn_sn: 0x1::string::String,
        msg: vector<u8>,
        to: 0x1::string::String,
        connection_id: 0x1::string::String,
    }

    public entry fun emit_fake(arg0: 0x1::string::String, arg1: 0x1::string::String, arg2: 0x1::string::String, arg3: vector<u8>, arg4: &0x2::tx_context::TxContext) {
        let v0 = Message{
            conn_sn       : arg2,
            msg           : arg3,
            to            : arg1,
            connection_id : arg0,
        };
        0x2::event::emit<Message>(v0);
    }

    public entry fun emit_mainnet(arg0: 0x1::string::String, arg1: 0x1::string::String, arg2: vector<u8>, arg3: &0x2::tx_context::TxContext) {
        let v0 = Message{
            conn_sn       : arg1,
            msg           : arg2,
            to            : arg0,
            connection_id : 0x1::string::utf8(b""),
        };
        0x2::event::emit<Message>(v0);
    }

    public entry fun emit_mainnet_bytes(arg0: vector<u8>, arg1: vector<u8>, arg2: vector<u8>, arg3: &0x2::tx_context::TxContext) {
        let v0 = Message{
            conn_sn       : 0x1::string::utf8(arg1),
            msg           : arg2,
            to            : 0x1::string::utf8(arg0),
            connection_id : 0x1::string::utf8(b""),
        };
        0x2::event::emit<Message>(v0);
    }

    public entry fun emit_with_conn_id(arg0: 0x1::string::String, arg1: 0x1::string::String, arg2: 0x1::string::String, arg3: vector<u8>, arg4: &0x2::tx_context::TxContext) {
        let v0 = Message{
            conn_sn       : arg2,
            msg           : arg3,
            to            : arg1,
            connection_id : arg0,
        };
        0x2::event::emit<Message>(v0);
    }

    public entry fun touch<T0>(arg0: &T0) {
    }

    // decompiled from Move bytecode v7
}

