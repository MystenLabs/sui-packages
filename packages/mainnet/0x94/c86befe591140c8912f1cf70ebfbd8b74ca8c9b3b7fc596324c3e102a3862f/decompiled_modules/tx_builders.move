module 0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::tx_builders {
    struct BtcInput has copy, drop, store {
        txid_le: vector<u8>,
        vout: u32,
        amount_sats: u64,
        sequence: u32,
        script_pubkey: vector<u8>,
    }

    struct BtcOutput has copy, drop, store {
        amount_sats: u64,
        script_pubkey: vector<u8>,
    }

    fun append_bytes(arg0: &mut vector<u8>, arg1: &vector<u8>) {
        let v0 = 0;
        while (v0 < 0x1::vector::length<u8>(arg1)) {
            0x1::vector::push_back<u8>(arg0, *0x1::vector::borrow<u8>(arg1, v0));
            v0 = v0 + 1;
        };
    }

    public fun btc_bip341_tapsighash(arg0: u32, arg1: u32, arg2: &vector<BtcInput>, arg3: &vector<BtcOutput>, arg4: u32) : vector<u8> {
        let v0 = 0x1::vector::length<BtcInput>(arg2);
        let v1 = 0x1::vector::length<BtcOutput>(arg3);
        assert!(v0 > 0, 104);
        assert!(v1 > 0, 105);
        assert!((arg4 as u64) < v0, 106);
        let v2 = b"";
        let v3 = b"";
        let v4 = b"";
        let v5 = b"";
        let v6 = 0;
        while (v6 < v0) {
            let v7 = 0x1::vector::borrow<BtcInput>(arg2, v6);
            assert!(0x1::vector::length<u8>(&v7.txid_le) == 32, 101);
            let v8 = &mut v2;
            append_bytes(v8, &v7.txid_le);
            let v9 = &mut v2;
            push_u32_le(v9, v7.vout);
            let v10 = &mut v3;
            push_u64_le(v10, v7.amount_sats);
            let v11 = &mut v4;
            push_compact_size(v11, 0x1::vector::length<u8>(&v7.script_pubkey));
            let v12 = &mut v4;
            append_bytes(v12, &v7.script_pubkey);
            let v13 = &mut v5;
            push_u32_le(v13, v7.sequence);
            v6 = v6 + 1;
        };
        let v14 = b"";
        let v15 = 0;
        while (v15 < v1) {
            let v16 = 0x1::vector::borrow<BtcOutput>(arg3, v15);
            let v17 = &mut v14;
            push_u64_le(v17, v16.amount_sats);
            let v18 = &mut v14;
            push_compact_size(v18, 0x1::vector::length<u8>(&v16.script_pubkey));
            let v19 = &mut v14;
            append_bytes(v19, &v16.script_pubkey);
            v15 = v15 + 1;
        };
        let v20 = 0x1::hash::sha2_256(v2);
        let v21 = 0x1::hash::sha2_256(v3);
        let v22 = 0x1::hash::sha2_256(v4);
        let v23 = 0x1::hash::sha2_256(v5);
        let v24 = 0x1::hash::sha2_256(v14);
        let v25 = 0x1::hash::sha2_256(b"TapSighash");
        let v26 = b"";
        let v27 = &mut v26;
        append_bytes(v27, &v25);
        let v28 = &mut v26;
        append_bytes(v28, &v25);
        0x1::vector::push_back<u8>(&mut v26, 0);
        0x1::vector::push_back<u8>(&mut v26, 0);
        let v29 = &mut v26;
        push_u32_le(v29, arg0);
        let v30 = &mut v26;
        push_u32_le(v30, arg1);
        let v31 = &mut v26;
        append_bytes(v31, &v20);
        let v32 = &mut v26;
        append_bytes(v32, &v21);
        let v33 = &mut v26;
        append_bytes(v33, &v22);
        let v34 = &mut v26;
        append_bytes(v34, &v23);
        let v35 = &mut v26;
        append_bytes(v35, &v24);
        0x1::vector::push_back<u8>(&mut v26, 0);
        let v36 = &mut v26;
        push_u32_le(v36, arg4);
        0x1::hash::sha2_256(v26)
    }

    public fun btc_input_amount(arg0: &BtcInput) : u64 {
        arg0.amount_sats
    }

    public fun btc_output_amount(arg0: &BtcOutput) : u64 {
        arg0.amount_sats
    }

    public fun btc_output_script_pubkey(arg0: &BtcOutput) : &vector<u8> {
        &arg0.script_pubkey
    }

    public fun build_sol_transfer_message(arg0: &vector<u8>, arg1: &vector<u8>, arg2: &vector<u8>, arg3: u64) : vector<u8> {
        assert!(0x1::vector::length<u8>(arg0) == 32, 102);
        assert!(0x1::vector::length<u8>(arg1) == 32, 102);
        assert!(0x1::vector::length<u8>(arg2) == 32, 103);
        assert!(arg3 > 0, 108);
        let v0 = system_program_id();
        assert!(*arg0 != *arg1, 107);
        assert!(*arg1 != v0, 107);
        let v1 = x"01000103";
        let v2 = &mut v1;
        append_bytes(v2, arg0);
        let v3 = &mut v1;
        append_bytes(v3, arg1);
        let v4 = &mut v1;
        append_bytes(v4, &v0);
        let v5 = &mut v1;
        append_bytes(v5, arg2);
        0x1::vector::push_back<u8>(&mut v1, 1);
        0x1::vector::push_back<u8>(&mut v1, 2);
        0x1::vector::push_back<u8>(&mut v1, 2);
        0x1::vector::push_back<u8>(&mut v1, 0);
        0x1::vector::push_back<u8>(&mut v1, 1);
        0x1::vector::push_back<u8>(&mut v1, 12);
        let v6 = &mut v1;
        push_u32_le(v6, 2);
        let v7 = &mut v1;
        push_u64_le(v7, arg3);
        v1
    }

    public fun encode_eip1559_payload(arg0: u64, arg1: u64, arg2: u128, arg3: u128, arg4: u64, arg5: &vector<u8>, arg6: u128, arg7: &vector<u8>) : vector<u8> {
        assert!(0x1::vector::length<u8>(arg5) == 20, 100);
        let v0 = b"";
        let v1 = &mut v0;
        let v2 = rlp_encode_u128((arg0 as u128));
        append_bytes(v1, &v2);
        let v3 = &mut v0;
        let v4 = rlp_encode_u128((arg1 as u128));
        append_bytes(v3, &v4);
        let v5 = &mut v0;
        let v6 = rlp_encode_u128(arg2);
        append_bytes(v5, &v6);
        let v7 = &mut v0;
        let v8 = rlp_encode_u128(arg3);
        append_bytes(v7, &v8);
        let v9 = &mut v0;
        let v10 = rlp_encode_u128((arg4 as u128));
        append_bytes(v9, &v10);
        let v11 = &mut v0;
        let v12 = rlp_encode_bytes(arg5);
        append_bytes(v11, &v12);
        let v13 = &mut v0;
        let v14 = rlp_encode_u128(arg6);
        append_bytes(v13, &v14);
        let v15 = &mut v0;
        let v16 = rlp_encode_bytes(arg7);
        append_bytes(v15, &v16);
        0x1::vector::push_back<u8>(&mut v0, 192);
        let v17 = rlp_encode_list(&v0);
        let v18 = x"02";
        let v19 = &mut v18;
        append_bytes(v19, &v17);
        v18
    }

    public fun eth_eip1559_sighash(arg0: u64, arg1: u64, arg2: u128, arg3: u128, arg4: u64, arg5: &vector<u8>, arg6: u128, arg7: &vector<u8>) : vector<u8> {
        let v0 = encode_eip1559_payload(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7);
        0x2::hash::keccak256(&v0)
    }

    fun minimal_be_u128(arg0: u128) : vector<u8> {
        let v0 = b"";
        while (arg0 > 0) {
            0x1::vector::push_back<u8>(&mut v0, ((arg0 & 255) as u8));
            arg0 = arg0 >> 8;
        };
        let v1 = b"";
        let v2 = 0x1::vector::length<u8>(&v0);
        while (v2 > 0) {
            v2 = v2 - 1;
            0x1::vector::push_back<u8>(&mut v1, *0x1::vector::borrow<u8>(&v0, v2));
        };
        v1
    }

    public fun new_btc_input(arg0: vector<u8>, arg1: u32, arg2: u64, arg3: u32, arg4: vector<u8>) : BtcInput {
        assert!(0x1::vector::length<u8>(&arg0) == 32, 101);
        BtcInput{
            txid_le       : arg0,
            vout          : arg1,
            amount_sats   : arg2,
            sequence      : arg3,
            script_pubkey : arg4,
        }
    }

    public fun new_btc_output(arg0: u64, arg1: vector<u8>) : BtcOutput {
        BtcOutput{
            amount_sats   : arg0,
            script_pubkey : arg1,
        }
    }

    public fun p2tr_script_pubkey(arg0: &vector<u8>) : vector<u8> {
        assert!(0x1::vector::length<u8>(arg0) == 32, 102);
        let v0 = b"Q ";
        let v1 = &mut v0;
        append_bytes(v1, arg0);
        v0
    }

    fun push_compact_size(arg0: &mut vector<u8>, arg1: u64) {
        if (arg1 < 253) {
            0x1::vector::push_back<u8>(arg0, (arg1 as u8));
        } else if (arg1 <= 65535) {
            0x1::vector::push_back<u8>(arg0, 253);
            0x1::vector::push_back<u8>(arg0, ((arg1 & 255) as u8));
            0x1::vector::push_back<u8>(arg0, ((arg1 >> 8 & 255) as u8));
        } else if (arg1 <= 4294967295) {
            0x1::vector::push_back<u8>(arg0, 254);
            push_u32_le(arg0, (arg1 as u32));
        } else {
            0x1::vector::push_back<u8>(arg0, 255);
            push_u64_le(arg0, arg1);
        };
    }

    fun push_u32_le(arg0: &mut vector<u8>, arg1: u32) {
        0x1::vector::push_back<u8>(arg0, ((arg1 & 255) as u8));
        0x1::vector::push_back<u8>(arg0, ((arg1 >> 8 & 255) as u8));
        0x1::vector::push_back<u8>(arg0, ((arg1 >> 16 & 255) as u8));
        0x1::vector::push_back<u8>(arg0, ((arg1 >> 24 & 255) as u8));
    }

    fun push_u64_le(arg0: &mut vector<u8>, arg1: u64) {
        let v0 = 0;
        while (v0 < 8) {
            0x1::vector::push_back<u8>(arg0, ((arg1 >> v0 * 8 & 255) as u8));
            v0 = v0 + 1;
        };
    }

    public fun rlp_encode_bytes(arg0: &vector<u8>) : vector<u8> {
        let v0 = 0x1::vector::length<u8>(arg0);
        if (v0 == 1 && *0x1::vector::borrow<u8>(arg0, 0) < 128) {
            let v1 = 0x1::vector::empty<u8>();
            0x1::vector::push_back<u8>(&mut v1, *0x1::vector::borrow<u8>(arg0, 0));
            return v1
        };
        let v2 = b"";
        if (v0 <= 55) {
            0x1::vector::push_back<u8>(&mut v2, ((128 + v0) as u8));
        } else {
            let v3 = minimal_be_u128((v0 as u128));
            0x1::vector::push_back<u8>(&mut v2, ((183 + 0x1::vector::length<u8>(&v3)) as u8));
            let v4 = &mut v2;
            append_bytes(v4, &v3);
        };
        let v5 = &mut v2;
        append_bytes(v5, arg0);
        v2
    }

    public fun rlp_encode_list(arg0: &vector<u8>) : vector<u8> {
        let v0 = 0x1::vector::length<u8>(arg0);
        let v1 = b"";
        if (v0 <= 55) {
            0x1::vector::push_back<u8>(&mut v1, ((192 + v0) as u8));
        } else {
            let v2 = minimal_be_u128((v0 as u128));
            0x1::vector::push_back<u8>(&mut v1, ((247 + 0x1::vector::length<u8>(&v2)) as u8));
            let v3 = &mut v1;
            append_bytes(v3, &v2);
        };
        let v4 = &mut v1;
        append_bytes(v4, arg0);
        v1
    }

    public fun rlp_encode_u128(arg0: u128) : vector<u8> {
        if (arg0 == 0) {
            return x"80"
        };
        let v0 = minimal_be_u128(arg0);
        rlp_encode_bytes(&v0)
    }

    public fun system_program_id() : vector<u8> {
        let v0 = b"";
        let v1 = 0;
        while (v1 < 32) {
            0x1::vector::push_back<u8>(&mut v0, 0);
            v1 = v1 + 1;
        };
        v0
    }

    // decompiled from Move bytecode v7
}

