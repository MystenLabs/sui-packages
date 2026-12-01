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

    struct ZecInput has copy, drop, store {
        prev_txid: vector<u8>,
        prev_index: u32,
        sequence: u32,
        amount_zatoshis: u64,
        script_pubkey: vector<u8>,
    }

    struct ZecOutput has copy, drop, store {
        amount_zatoshis: u64,
        script_pubkey: vector<u8>,
    }

    struct OrchardAction has copy, drop, store {
        nullifier: vector<u8>,
        cmx: vector<u8>,
        ephemeral_key: vector<u8>,
        enc_compact_52: vector<u8>,
        cv: vector<u8>,
        rk: vector<u8>,
        enc_suffix_16: vector<u8>,
        out_ciphertext_80: vector<u8>,
    }

    fun add2_32(arg0: u32, arg1: u32) : u32 {
        (((arg0 as u64) + (arg1 as u64) & 4294967295) as u32)
    }

    fun add3_32(arg0: u32, arg1: u32, arg2: u32) : u32 {
        (((arg0 as u64) + (arg1 as u64) + (arg2 as u64) & 4294967295) as u32)
    }

    fun add4_32(arg0: u32, arg1: u32, arg2: u32, arg3: u32) : u32 {
        (((arg0 as u64) + (arg1 as u64) + (arg2 as u64) + (arg3 as u64) & 4294967295) as u32)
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

    public fun build_sol_durable_nonce_transfer_message(arg0: &vector<u8>, arg1: &vector<u8>, arg2: &vector<u8>, arg3: &vector<u8>, arg4: u64) : vector<u8> {
        assert!(0x1::vector::length<u8>(arg0) == 32, 102);
        assert!(0x1::vector::length<u8>(arg1) == 32, 102);
        assert!(0x1::vector::length<u8>(arg2) == 32, 102);
        assert!(0x1::vector::length<u8>(arg3) == 32, 103);
        assert!(arg4 > 0, 108);
        let v0 = system_program_id();
        let v1 = sysvar_recent_blockhashes_id();
        assert!(*arg0 != *arg2, 107);
        assert!(*arg2 != v0 && *arg2 != v1, 107);
        let v2 = if (*arg1 != *arg0) {
            if (*arg1 != *arg2) {
                if (*arg1 != v0) {
                    *arg1 != v1
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v2, 107);
        let v3 = x"01000205";
        let v4 = &mut v3;
        append_bytes(v4, arg0);
        let v5 = &mut v3;
        append_bytes(v5, arg1);
        let v6 = &mut v3;
        append_bytes(v6, arg2);
        let v7 = &mut v3;
        append_bytes(v7, &v1);
        let v8 = &mut v3;
        append_bytes(v8, &v0);
        let v9 = &mut v3;
        append_bytes(v9, arg3);
        0x1::vector::push_back<u8>(&mut v3, 2);
        0x1::vector::push_back<u8>(&mut v3, 4);
        0x1::vector::push_back<u8>(&mut v3, 3);
        0x1::vector::push_back<u8>(&mut v3, 1);
        0x1::vector::push_back<u8>(&mut v3, 3);
        0x1::vector::push_back<u8>(&mut v3, 0);
        0x1::vector::push_back<u8>(&mut v3, 4);
        let v10 = &mut v3;
        push_u32_le(v10, 4);
        0x1::vector::push_back<u8>(&mut v3, 4);
        0x1::vector::push_back<u8>(&mut v3, 2);
        0x1::vector::push_back<u8>(&mut v3, 0);
        0x1::vector::push_back<u8>(&mut v3, 2);
        0x1::vector::push_back<u8>(&mut v3, 12);
        let v11 = &mut v3;
        push_u32_le(v11, 2);
        let v12 = &mut v3;
        push_u64_le(v12, arg4);
        v3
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

    public fun hash160(arg0: &vector<u8>) : vector<u8> {
        let v0 = 0x1::hash::sha2_256(*arg0);
        ripemd160(&v0)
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

    public fun new_orchard_action(arg0: vector<u8>, arg1: vector<u8>, arg2: vector<u8>, arg3: vector<u8>, arg4: vector<u8>, arg5: vector<u8>, arg6: vector<u8>, arg7: vector<u8>) : OrchardAction {
        assert!(0x1::vector::length<u8>(&arg0) == 32, 113);
        assert!(0x1::vector::length<u8>(&arg1) == 32, 113);
        assert!(0x1::vector::length<u8>(&arg2) == 32, 113);
        assert!(0x1::vector::length<u8>(&arg3) == 52, 113);
        assert!(0x1::vector::length<u8>(&arg4) == 32, 113);
        assert!(0x1::vector::length<u8>(&arg5) == 32, 113);
        assert!(0x1::vector::length<u8>(&arg6) == 16, 113);
        assert!(0x1::vector::length<u8>(&arg7) == 80, 113);
        OrchardAction{
            nullifier         : arg0,
            cmx               : arg1,
            ephemeral_key     : arg2,
            enc_compact_52    : arg3,
            cv                : arg4,
            rk                : arg5,
            enc_suffix_16     : arg6,
            out_ciphertext_80 : arg7,
        }
    }

    public fun new_zec_input(arg0: vector<u8>, arg1: u32, arg2: u32, arg3: u64, arg4: vector<u8>) : ZecInput {
        assert!(0x1::vector::length<u8>(&arg0) == 32, 101);
        ZecInput{
            prev_txid       : arg0,
            prev_index      : arg1,
            sequence        : arg2,
            amount_zatoshis : arg3,
            script_pubkey   : arg4,
        }
    }

    public fun new_zec_output(arg0: u64, arg1: vector<u8>) : ZecOutput {
        ZecOutput{
            amount_zatoshis : arg0,
            script_pubkey   : arg1,
        }
    }

    public fun orchard_action_cmx(arg0: &OrchardAction) : &vector<u8> {
        &arg0.cmx
    }

    public fun orchard_action_cv(arg0: &OrchardAction) : &vector<u8> {
        &arg0.cv
    }

    public fun orchard_action_enc_compact_52(arg0: &OrchardAction) : &vector<u8> {
        &arg0.enc_compact_52
    }

    public fun orchard_action_enc_suffix_16(arg0: &OrchardAction) : &vector<u8> {
        &arg0.enc_suffix_16
    }

    public fun orchard_action_ephemeral_key(arg0: &OrchardAction) : &vector<u8> {
        &arg0.ephemeral_key
    }

    public fun orchard_action_nullifier(arg0: &OrchardAction) : &vector<u8> {
        &arg0.nullifier
    }

    public fun orchard_action_out_ciphertext_80(arg0: &OrchardAction) : &vector<u8> {
        &arg0.out_ciphertext_80
    }

    public fun orchard_action_rk(arg0: &OrchardAction) : &vector<u8> {
        &arg0.rk
    }

    public fun p2pkh_script_pubkey(arg0: &vector<u8>) : vector<u8> {
        assert!(0x1::vector::length<u8>(arg0) == 20, 109);
        let v0 = x"76a914";
        let v1 = &mut v0;
        append_bytes(v1, arg0);
        0x1::vector::push_back<u8>(&mut v0, 136);
        0x1::vector::push_back<u8>(&mut v0, 172);
        v0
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

    fun push_u128_le(arg0: &mut vector<u8>, arg1: u128) {
        let v0 = 0;
        while (v0 < 16) {
            0x1::vector::push_back<u8>(arg0, ((arg1 >> v0 * 8 & 255) as u8));
            v0 = v0 + 1;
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

    fun push_zeros(arg0: &mut vector<u8>, arg1: u64) {
        let v0 = 0;
        while (v0 < arg1) {
            0x1::vector::push_back<u8>(arg0, 0);
            v0 = v0 + 1;
        };
    }

    public fun ripemd160(arg0: &vector<u8>) : vector<u8> {
        let v0 = *arg0;
        0x1::vector::push_back<u8>(&mut v0, 128);
        while (0x1::vector::length<u8>(&v0) % 64 != 56) {
            0x1::vector::push_back<u8>(&mut v0, 0);
        };
        let v1 = &mut v0;
        push_u64_le(v1, 0x1::vector::length<u8>(arg0) * 8);
        let v2 = x"000102030405060708090a0b0c0d0e0f07040d010a060f030c000905020e0b08030a0e04090f0801020700060d0b050c01090b0a00080c040d03070f0e05060204000509070c020a0e0103080b060f0d";
        let v3 = x"050e070009020b040d060f08010a030c060b0307000d050a0e0f080c040901020f050103070e06090b080c020a00040d08060401030b0f00050c020d09070a0e0c0f0a040105080706020d0e0003090b";
        let v4 = x"0b0e0f0c050807090b0d0e0f060709080706080d0b09070f070c0f090b070d0c0b0d06070e090d0f0e080d06050c07050b0c0e0f0e0f0908090e05060806050c090f050b06080d0c050c0d0e0b080506";
        let v5 = x"0809090b0d0f0f050707080b0e0e0c06090d0f070c08090b07070c07060f0d0b09070f0b0806060e0c0d050e0d0d07050f05080b0e0e060e06090c090c050f0808050c090c050e06080d06050f0d0b0b";
        let v6 = 1732584193;
        let v7 = v6;
        let v8 = 4023233417;
        let v9 = 2562383102;
        let v10 = 271733878;
        let v11 = 3285377520;
        let v12 = 0;
        while (v12 < 0x1::vector::length<u8>(&v0)) {
            let v13 = vector[];
            let v14 = 0;
            while (v14 < 16) {
                let v15 = v12 + v14 * 4;
                0x1::vector::push_back<u32>(&mut v13, (*0x1::vector::borrow<u8>(&v0, v15) as u32) | (*0x1::vector::borrow<u8>(&v0, v15 + 1) as u32) << 8 | (*0x1::vector::borrow<u8>(&v0, v15 + 2) as u32) << 16 | (*0x1::vector::borrow<u8>(&v0, v15 + 3) as u32) << 24);
                v14 = v14 + 1;
            };
            let v16 = v8;
            let v17 = v10;
            let v18 = v8;
            let v19 = v9;
            let v20 = v10;
            let v21 = 0;
            while (v21 < 80) {
                v16 = add2_32(rotl32(add4_32(v7, rmd_f(v21, v16, v9, v17), *0x1::vector::borrow<u32>(&v13, (*0x1::vector::borrow<u8>(&v2, v21) as u64)), rmd_kl(v21)), *0x1::vector::borrow<u8>(&v4, v21)), v11);
                v17 = rotl32(v9, 10);
                v18 = add2_32(rotl32(add4_32(v7, rmd_f(79 - v21, v18, v9, v20), *0x1::vector::borrow<u32>(&v13, (*0x1::vector::borrow<u8>(&v3, v21) as u64)), rmd_kr(v21)), *0x1::vector::borrow<u8>(&v5, v21)), v11);
                v20 = rotl32(v9, 10);
                v19 = v8;
                v21 = v21 + 1;
            };
            let v22 = add3_32(v8, v9, v20);
            v8 = add3_32(v9, v17, v11);
            v9 = add3_32(v10, v11, v6);
            v10 = add3_32(v11, v6, v18);
            v11 = add3_32(v6, v16, v19);
            v7 = v22;
            v12 = v12 + 64;
        };
        let v23 = b"";
        let v24 = &mut v23;
        push_u32_le(v24, v7);
        let v25 = &mut v23;
        push_u32_le(v25, v8);
        let v26 = &mut v23;
        push_u32_le(v26, v9);
        let v27 = &mut v23;
        push_u32_le(v27, v10);
        let v28 = &mut v23;
        push_u32_le(v28, v11);
        v23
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

    fun rmd_f(arg0: u64, arg1: u32, arg2: u32, arg3: u32) : u32 {
        if (arg0 < 16) {
            arg1 ^ arg2 ^ arg3
        } else if (arg0 < 32) {
            arg1 & arg2 | (arg1 ^ 4294967295) & arg3
        } else if (arg0 < 48) {
            (arg1 | arg2 ^ 4294967295) ^ arg3
        } else if (arg0 < 64) {
            arg1 & arg3 | arg2 & (arg3 ^ 4294967295)
        } else {
            arg1 ^ (arg2 | arg3 ^ 4294967295)
        }
    }

    fun rmd_kl(arg0: u64) : u32 {
        if (arg0 < 16) {
            0
        } else if (arg0 < 32) {
            1518500249
        } else if (arg0 < 48) {
            1859775393
        } else if (arg0 < 64) {
            2400959708
        } else {
            2840853838
        }
    }

    fun rmd_kr(arg0: u64) : u32 {
        if (arg0 < 16) {
            1352829926
        } else if (arg0 < 32) {
            1548603684
        } else if (arg0 < 48) {
            1836072691
        } else if (arg0 < 64) {
            2053994217
        } else {
            0
        }
    }

    fun rotl32(arg0: u32, arg1: u8) : u32 {
        arg0 << arg1 | arg0 >> 32 - arg1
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

    public fun sysvar_recent_blockhashes_id() : vector<u8> {
        x"06a7d517192c568ee08a845f73d29788cf035c3145b21ab344d8062ea9400000"
    }

    public fun xmr_groth16_public_inputs(arg0: &vector<u8>, arg1: u64, arg2: &vector<u8>, arg3: u128, arg4: u128, arg5: &vector<u8>) : vector<u8> {
        assert!(0x1::vector::length<u8>(arg0) == 32, 111);
        assert!(0x1::vector::length<u8>(arg2) == 32, 110);
        assert!(0x1::vector::length<u8>(arg5) == 32, 102);
        let v0 = b"";
        let v1 = &mut v0;
        push_u64_le(v1, arg1);
        let v2 = &mut v0;
        push_zeros(v2, 24);
        let v3 = &mut v0;
        push_u128_le(v3, arg3);
        let v4 = &mut v0;
        push_zeros(v4, 16);
        let v5 = &mut v0;
        push_u128_le(v5, arg4);
        let v6 = &mut v0;
        push_zeros(v6, 16);
        let v7 = b"";
        let v8 = &mut v7;
        append_bytes(v8, arg0);
        let v9 = &mut v7;
        append_bytes(v9, arg2);
        let v10 = &mut v7;
        append_bytes(v10, arg5);
        let v11 = b"SquidXmrPolicyV1";
        let v12 = 0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::blake2b_personal::blake2b256_personal(&v7, &v11);
        *0x1::vector::borrow_mut<u8>(&mut v12, 31) = *0x1::vector::borrow<u8>(&v12, 31) & 31;
        let v13 = &mut v0;
        append_bytes(v13, &v12);
        v0
    }

    public fun zec_input_amount(arg0: &ZecInput) : u64 {
        arg0.amount_zatoshis
    }

    public fun zec_input_prev_index(arg0: &ZecInput) : u32 {
        arg0.prev_index
    }

    public fun zec_input_prev_txid(arg0: &ZecInput) : &vector<u8> {
        &arg0.prev_txid
    }

    public fun zec_input_script_pubkey(arg0: &ZecInput) : &vector<u8> {
        &arg0.script_pubkey
    }

    public fun zec_input_sequence(arg0: &ZecInput) : u32 {
        arg0.sequence
    }

    public fun zec_orchard_groth16_public_inputs(arg0: &vector<u8>, arg1: &vector<u8>, arg2: u64, arg3: u64, arg4: u64) : vector<u8> {
        assert!(0x1::vector::length<u8>(arg0) == 32, 114);
        assert!(0x1::vector::length<u8>(arg1) == 32, 102);
        let v0 = b"";
        let v1 = *arg0;
        *0x1::vector::borrow_mut<u8>(&mut v1, 31) = *0x1::vector::borrow<u8>(&v1, 31) & 31;
        let v2 = &mut v0;
        append_bytes(v2, &v1);
        let v3 = *arg1;
        *0x1::vector::borrow_mut<u8>(&mut v3, 31) = *0x1::vector::borrow<u8>(&v3, 31) & 31;
        let v4 = &mut v0;
        append_bytes(v4, &v3);
        let v5 = &mut v0;
        push_u64_le(v5, arg2);
        let v6 = &mut v0;
        push_zeros(v6, 24);
        let v7 = &mut v0;
        push_u64_le(v7, arg3);
        let v8 = &mut v0;
        push_zeros(v8, 24);
        let v9 = &mut v0;
        push_u64_le(v9, arg4);
        let v10 = &mut v0;
        push_zeros(v10, 24);
        v0
    }

    public fun zec_output_amount(arg0: &ZecOutput) : u64 {
        arg0.amount_zatoshis
    }

    public fun zec_output_script_pubkey(arg0: &ZecOutput) : &vector<u8> {
        &arg0.script_pubkey
    }

    public fun zec_p2pkh_script_pubkey_from_pubkey(arg0: &vector<u8>) : vector<u8> {
        assert!(0x1::vector::length<u8>(arg0) == 33, 102);
        let v0 = hash160(arg0);
        p2pkh_script_pubkey(&v0)
    }

    public fun zec_redpallas_challenge(arg0: &vector<u8>, arg1: &vector<u8>, arg2: &vector<u8>) : vector<u8> {
        assert!(0x1::vector::length<u8>(arg0) == 32, 102);
        assert!(0x1::vector::length<u8>(arg1) == 32, 102);
        assert!(0x1::vector::length<u8>(arg2) == 32, 114);
        let v0 = b"";
        let v1 = &mut v0;
        append_bytes(v1, arg0);
        let v2 = &mut v0;
        append_bytes(v2, arg1);
        let v3 = &mut v0;
        append_bytes(v3, arg2);
        let v4 = b"Zcash_RedPallasH";
        let v5 = 0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::blake2b_personal::blake2b512_personal(&v4, &v0);
        0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::blake2b_personal::reduce_pallas_scalar_64le(&v5)
    }

    public fun zec_zip244_orchard_digest(arg0: &vector<OrchardAction>, arg1: &vector<u8>, arg2: u8, arg3: &vector<u8>, arg4: &vector<u8>) : vector<u8> {
        let v0 = b"ZTxIdOrchardHash";
        if (0x1::vector::is_empty<OrchardAction>(arg0)) {
            let v1 = b"";
            return 0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::blake2b_personal::blake2b256_personal(&v1, &v0)
        };
        assert!(0x1::vector::length<u8>(arg1) == 32, 113);
        assert!(0x1::vector::length<u8>(arg3) == 8, 113);
        assert!(0x1::vector::length<u8>(arg4) == 32, 113);
        let v2 = b"";
        let v3 = b"";
        let v4 = 0;
        while (v4 < 0x1::vector::length<OrchardAction>(arg0)) {
            let v5 = 0x1::vector::borrow<OrchardAction>(arg0, v4);
            assert!(0x1::vector::length<u8>(&v5.nullifier) == 32, 113);
            assert!(0x1::vector::length<u8>(&v5.cmx) == 32, 113);
            assert!(0x1::vector::length<u8>(&v5.ephemeral_key) == 32, 113);
            assert!(0x1::vector::length<u8>(&v5.enc_compact_52) == 52, 113);
            assert!(0x1::vector::length<u8>(&v5.cv) == 32, 113);
            assert!(0x1::vector::length<u8>(&v5.rk) == 32, 113);
            assert!(0x1::vector::length<u8>(&v5.enc_suffix_16) == 16, 113);
            assert!(0x1::vector::length<u8>(&v5.out_ciphertext_80) == 80, 113);
            let v6 = &mut v2;
            append_bytes(v6, &v5.nullifier);
            let v7 = &mut v2;
            append_bytes(v7, &v5.cmx);
            let v8 = &mut v2;
            append_bytes(v8, &v5.ephemeral_key);
            let v9 = &mut v2;
            append_bytes(v9, &v5.enc_compact_52);
            let v10 = &mut v3;
            append_bytes(v10, &v5.cv);
            let v11 = &mut v3;
            append_bytes(v11, &v5.rk);
            let v12 = &mut v3;
            append_bytes(v12, &v5.enc_suffix_16);
            let v13 = &mut v3;
            append_bytes(v13, &v5.out_ciphertext_80);
            v4 = v4 + 1;
        };
        let v14 = b"ZTxIdOrcActCHash";
        let v15 = b"ZTxIdOrcActNHash";
        let v16 = 0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::blake2b_personal::blake2b256_personal(&v2, &v14);
        let v17 = 0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::blake2b_personal::blake2b256_personal(&v3, &v15);
        let v18 = b"";
        let v19 = &mut v18;
        append_bytes(v19, &v16);
        let v20 = &mut v18;
        append_bytes(v20, arg1);
        let v21 = &mut v18;
        append_bytes(v21, &v17);
        0x1::vector::push_back<u8>(&mut v18, arg2);
        let v22 = &mut v18;
        append_bytes(v22, arg3);
        let v23 = &mut v18;
        append_bytes(v23, arg4);
        0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::blake2b_personal::blake2b256_personal(&v18, &v0)
    }

    public fun zec_zip244_orchard_sighash(arg0: &vector<ZecInput>, arg1: &vector<ZecOutput>, arg2: &vector<OrchardAction>, arg3: &vector<u8>, arg4: u8, arg5: &vector<u8>, arg6: &vector<u8>, arg7: u32, arg8: u32, arg9: u32) : vector<u8> {
        assert!(arg9 > 0, 112);
        let v0 = b"ZTxIdHeadersHash";
        let v1 = b"";
        let v2 = &mut v1;
        push_u32_le(v2, 2147483653);
        let v3 = &mut v1;
        push_u32_le(v3, 648488714);
        let v4 = &mut v1;
        push_u32_le(v4, arg9);
        let v5 = &mut v1;
        push_u32_le(v5, arg7);
        let v6 = &mut v1;
        push_u32_le(v6, arg8);
        let v7 = 0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::blake2b_personal::blake2b256_personal(&v1, &v0);
        let v8 = b"ZTxIdTranspaHash";
        let v9 = if (0x1::vector::is_empty<ZecInput>(arg0) && 0x1::vector::is_empty<ZecOutput>(arg1)) {
            let v10 = b"";
            0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::blake2b_personal::blake2b256_personal(&v10, &v8)
        } else {
            let v11 = b"ZTxIdPrevoutHash";
            let v12 = b"ZTxIdSequencHash";
            let v13 = b"ZTxIdOutputsHash";
            let v14 = b"";
            let v15 = b"";
            let v16 = 0;
            while (v16 < 0x1::vector::length<ZecInput>(arg0)) {
                let v17 = 0x1::vector::borrow<ZecInput>(arg0, v16);
                assert!(0x1::vector::length<u8>(&v17.prev_txid) == 32, 101);
                let v18 = &mut v14;
                append_bytes(v18, &v17.prev_txid);
                let v19 = &mut v14;
                push_u32_le(v19, v17.prev_index);
                let v20 = &mut v15;
                push_u32_le(v20, v17.sequence);
                v16 = v16 + 1;
            };
            let v21 = b"";
            let v22 = 0;
            while (v22 < 0x1::vector::length<ZecOutput>(arg1)) {
                let v23 = 0x1::vector::borrow<ZecOutput>(arg1, v22);
                let v24 = &mut v21;
                push_u64_le(v24, v23.amount_zatoshis);
                let v25 = &mut v21;
                push_compact_size(v25, 0x1::vector::length<u8>(&v23.script_pubkey));
                let v26 = &mut v21;
                append_bytes(v26, &v23.script_pubkey);
                v22 = v22 + 1;
            };
            let v27 = 0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::blake2b_personal::blake2b256_personal(&v14, &v11);
            let v28 = 0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::blake2b_personal::blake2b256_personal(&v15, &v12);
            let v29 = 0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::blake2b_personal::blake2b256_personal(&v21, &v13);
            let v30 = b"";
            let v31 = &mut v30;
            append_bytes(v31, &v27);
            let v32 = &mut v30;
            append_bytes(v32, &v28);
            let v33 = &mut v30;
            append_bytes(v33, &v29);
            0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::blake2b_personal::blake2b256_personal(&v30, &v8)
        };
        let v34 = v9;
        let v35 = b"ZTxIdSaplingHash";
        let v36 = b"";
        let v37 = 0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::blake2b_personal::blake2b256_personal(&v36, &v35);
        let v38 = zec_zip244_orchard_digest(arg2, arg3, arg4, arg5, arg6);
        let v39 = b"ZcashTxHash_";
        let v40 = &mut v39;
        push_u32_le(v40, arg9);
        let v41 = b"";
        let v42 = &mut v41;
        append_bytes(v42, &v7);
        let v43 = &mut v41;
        append_bytes(v43, &v34);
        let v44 = &mut v41;
        append_bytes(v44, &v37);
        let v45 = &mut v41;
        append_bytes(v45, &v38);
        0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::blake2b_personal::blake2b256_personal(&v41, &v39)
    }

    public fun zec_zip244_sighash(arg0: &vector<ZecInput>, arg1: &vector<ZecOutput>, arg2: u64, arg3: u32, arg4: u32, arg5: u32) : vector<u8> {
        let v0 = 0x1::vector::length<ZecInput>(arg0);
        let v1 = 0x1::vector::length<ZecOutput>(arg1);
        assert!(v0 > 0, 104);
        assert!(v1 > 0, 105);
        assert!(arg2 < v0, 106);
        assert!(arg5 > 0, 112);
        let v2 = b"ZTxIdHeadersHash";
        let v3 = b"ZTxIdPrevoutHash";
        let v4 = b"ZTxTrAmountsHash";
        let v5 = b"ZTxTrScriptsHash";
        let v6 = b"ZTxIdSequencHash";
        let v7 = b"ZTxIdOutputsHash";
        let v8 = b"Zcash___TxInHash";
        let v9 = b"ZTxIdTranspaHash";
        let v10 = b"ZTxIdSaplingHash";
        let v11 = b"ZTxIdOrchardHash";
        let v12 = b"";
        let v13 = &mut v12;
        push_u32_le(v13, 2147483653);
        let v14 = &mut v12;
        push_u32_le(v14, 648488714);
        let v15 = &mut v12;
        push_u32_le(v15, arg5);
        let v16 = &mut v12;
        push_u32_le(v16, arg3);
        let v17 = &mut v12;
        push_u32_le(v17, arg4);
        let v18 = 0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::blake2b_personal::blake2b256_personal(&v12, &v2);
        let v19 = b"";
        let v20 = b"";
        let v21 = b"";
        let v22 = b"";
        let v23 = 0;
        while (v23 < v0) {
            let v24 = 0x1::vector::borrow<ZecInput>(arg0, v23);
            assert!(0x1::vector::length<u8>(&v24.prev_txid) == 32, 101);
            let v25 = &mut v19;
            append_bytes(v25, &v24.prev_txid);
            let v26 = &mut v19;
            push_u32_le(v26, v24.prev_index);
            let v27 = &mut v20;
            push_u64_le(v27, v24.amount_zatoshis);
            let v28 = &mut v21;
            push_compact_size(v28, 0x1::vector::length<u8>(&v24.script_pubkey));
            let v29 = &mut v21;
            append_bytes(v29, &v24.script_pubkey);
            let v30 = &mut v22;
            push_u32_le(v30, v24.sequence);
            v23 = v23 + 1;
        };
        let v31 = b"";
        let v32 = 0;
        while (v32 < v1) {
            let v33 = 0x1::vector::borrow<ZecOutput>(arg1, v32);
            let v34 = &mut v31;
            push_u64_le(v34, v33.amount_zatoshis);
            let v35 = &mut v31;
            push_compact_size(v35, 0x1::vector::length<u8>(&v33.script_pubkey));
            let v36 = &mut v31;
            append_bytes(v36, &v33.script_pubkey);
            v32 = v32 + 1;
        };
        let v37 = 0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::blake2b_personal::blake2b256_personal(&v19, &v3);
        let v38 = 0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::blake2b_personal::blake2b256_personal(&v20, &v4);
        let v39 = 0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::blake2b_personal::blake2b256_personal(&v21, &v5);
        let v40 = 0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::blake2b_personal::blake2b256_personal(&v22, &v6);
        let v41 = 0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::blake2b_personal::blake2b256_personal(&v31, &v7);
        let v42 = 0x1::vector::borrow<ZecInput>(arg0, arg2);
        let v43 = b"";
        let v44 = &mut v43;
        append_bytes(v44, &v42.prev_txid);
        let v45 = &mut v43;
        push_u32_le(v45, v42.prev_index);
        let v46 = &mut v43;
        push_u64_le(v46, v42.amount_zatoshis);
        let v47 = &mut v43;
        push_compact_size(v47, 0x1::vector::length<u8>(&v42.script_pubkey));
        let v48 = &mut v43;
        append_bytes(v48, &v42.script_pubkey);
        let v49 = &mut v43;
        push_u32_le(v49, v42.sequence);
        let v50 = 0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::blake2b_personal::blake2b256_personal(&v43, &v8);
        let v51 = 0x1::vector::empty<u8>();
        0x1::vector::push_back<u8>(&mut v51, 1);
        let v52 = &mut v51;
        append_bytes(v52, &v37);
        let v53 = &mut v51;
        append_bytes(v53, &v38);
        let v54 = &mut v51;
        append_bytes(v54, &v39);
        let v55 = &mut v51;
        append_bytes(v55, &v40);
        let v56 = &mut v51;
        append_bytes(v56, &v41);
        let v57 = &mut v51;
        append_bytes(v57, &v50);
        let v58 = 0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::blake2b_personal::blake2b256_personal(&v51, &v9);
        let v59 = b"";
        let v60 = 0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::blake2b_personal::blake2b256_personal(&v59, &v10);
        let v61 = 0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::blake2b_personal::blake2b256_personal(&v59, &v11);
        let v62 = b"ZcashTxHash_";
        let v63 = &mut v62;
        push_u32_le(v63, arg5);
        let v64 = b"";
        let v65 = &mut v64;
        append_bytes(v65, &v18);
        let v66 = &mut v64;
        append_bytes(v66, &v58);
        let v67 = &mut v64;
        append_bytes(v67, &v60);
        let v68 = &mut v64;
        append_bytes(v68, &v61);
        0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::blake2b_personal::blake2b256_personal(&v64, &v62)
    }

    // decompiled from Move bytecode v7
}

