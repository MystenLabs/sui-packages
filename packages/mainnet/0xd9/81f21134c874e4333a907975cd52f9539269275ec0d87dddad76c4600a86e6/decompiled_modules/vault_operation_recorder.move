module 0xd981f21134c874e4333a907975cd52f9539269275ec0d87dddad76c4600a86e6::vault_operation_recorder {
    struct VaultOperationRecorded has copy, drop {
        operator: address,
        operation_type: 0x1::string::String,
        vault_id: address,
        timestamp: u64,
    }

    public fun record_operation(arg0: address, arg1: 0x1::string::String, arg2: address, arg3: &0x2::clock::Clock) {
        let v0 = VaultOperationRecorded{
            operator       : arg0,
            operation_type : arg1,
            vault_id       : arg2,
            timestamp      : 0x2::clock::timestamp_ms(arg3),
        };
        0x2::event::emit<VaultOperationRecorded>(v0);
    }

    // decompiled from Move bytecode v7
}

