module 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db {
    public fun delete<T0: drop>(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: T0, arg2: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: vector<u8>, arg4: vector<u8>, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) : u64 {
        write_one<T0>(arg0, arg1, arg2, arg3, 3, arg4, arg5, arg6)
    }

    public fun delete_all<T0: drop>(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: T0, arg2: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: vector<u8>, arg4: vector<vector<u8>>, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        write_same<T0>(arg0, arg1, arg2, arg3, 3, arg4, arg5, arg6);
    }

    public fun delete_kind() : u8 {
        3
    }

    public fun insert<T0: drop>(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: T0, arg2: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: vector<u8>, arg4: vector<u8>, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) : u64 {
        write_one<T0>(arg0, arg1, arg2, arg3, 1, arg4, arg5, arg6)
    }

    public fun insert_all<T0: drop>(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: T0, arg2: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: vector<u8>, arg4: vector<vector<u8>>, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        write_same<T0>(arg0, arg1, arg2, arg3, 1, arg4, arg5, arg6);
    }

    public fun insert_kind() : u8 {
        1
    }

    public fun update<T0: drop>(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: T0, arg2: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: vector<u8>, arg4: vector<u8>, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) : u64 {
        write_one<T0>(arg0, arg1, arg2, arg3, 2, arg4, arg5, arg6)
    }

    public fun update_all<T0: drop>(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: T0, arg2: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: vector<u8>, arg4: vector<vector<u8>>, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        write_same<T0>(arg0, arg1, arg2, arg3, 2, arg4, arg5, arg6);
    }

    public fun update_kind() : u8 {
        2
    }

    public fun write<T0: drop>(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: T0, arg2: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: vector<vector<u8>>, arg4: vector<u8>, arg5: vector<vector<u8>>, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        let v0 = 0x1::vector::length<vector<u8>>(&arg5);
        assert!(0x1::vector::length<vector<u8>>(&arg3) == v0 && 0x1::vector::length<u8>(&arg4) == v0, 1);
        if (v0 == 0) {
            return
        };
        let v1 = 0x1::vector::empty<0x1::string::String>();
        0x1::vector::reverse<vector<u8>>(&mut arg3);
        let v2 = 0;
        while (v2 < 0x1::vector::length<vector<u8>>(&arg3)) {
            0x1::vector::push_back<0x1::string::String>(&mut v1, 0x1::string::utf8(0x1::vector::pop_back<vector<u8>>(&mut arg3)));
            v2 = v2 + 1;
        };
        0x1::vector::destroy_empty<vector<u8>>(arg3);
        let v3 = 0x1::vector::empty<0x1::string::String>();
        let v4 = 0;
        while (v4 < v0) {
            0x1::vector::push_back<0x1::string::String>(&mut v3, 0x1::string::utf8(b"policy_member"));
            v4 = v4 + 1;
        };
        let (_, _) = 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::append_batch_as<T0>(arg0, arg2, arg1, arg5, v3, v1, arg4, arg6, arg7);
    }

    fun write_one<T0: drop>(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: T0, arg2: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: vector<u8>, arg4: u8, arg5: vector<u8>, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) : u64 {
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::append_as<T0>(arg0, arg2, arg1, arg5, 0x1::string::utf8(b"policy_member"), 0x1::string::utf8(arg3), arg4, 0, arg6, arg7)
    }

    fun write_same<T0: drop>(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: T0, arg2: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: vector<u8>, arg4: u8, arg5: vector<vector<u8>>, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        let v0 = 0x1::vector::length<vector<u8>>(&arg5);
        if (v0 == 0) {
            return
        };
        let v1 = 0x1::vector::empty<0x1::string::String>();
        let v2 = 0;
        while (v2 < v0) {
            0x1::vector::push_back<0x1::string::String>(&mut v1, 0x1::string::utf8(arg3));
            v2 = v2 + 1;
        };
        let v3 = 0x1::vector::empty<0x1::string::String>();
        let v4 = 0;
        while (v4 < v0) {
            0x1::vector::push_back<0x1::string::String>(&mut v3, 0x1::string::utf8(b"policy_member"));
            v4 = v4 + 1;
        };
        let v5 = b"";
        let v6 = 0;
        while (v6 < v0) {
            0x1::vector::push_back<u8>(&mut v5, arg4);
            v6 = v6 + 1;
        };
        let (_, _) = 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::append_batch_as<T0>(arg0, arg2, arg1, arg5, v3, v1, v5, arg6, arg7);
    }

    // decompiled from Move bytecode v7
}

