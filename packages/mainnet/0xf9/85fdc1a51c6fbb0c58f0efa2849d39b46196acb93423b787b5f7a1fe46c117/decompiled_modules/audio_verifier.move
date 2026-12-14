module 0xf985fdc1a51c6fbb0c58f0efa2849d39b46196acb93423b787b5f7a1fe46c117::audio_verifier {
    struct AUDIO_VERIFIER has drop {
        dummy_field: bool,
    }

    struct AudioVerifier has drop {
        dummy_field: bool,
    }

    struct AudioPayload has copy, drop {
        recording_id: address,
        channels: u8,
        bit_depth: u8,
        sample_rate_hz: u32,
        samples_per_channel: u64,
        pcm_digest: vector<u8>,
        channel_layout: vector<u8>,
        blob_id: u256,
        sealed_dek: vector<u8>,
    }

    struct AudioVerifiedEvent has copy, drop {
        pk: vector<u8>,
        policy_version: u64,
        verified_at_ms: u64,
        recording_id: 0x2::object::ID,
        format: 0x85a22ac13c6539d352a799350ab221cfa49c26767620af062a2e0c1b6e6b5c00::audio_format_pcm::Pcm,
        layout: 0xe0bf7fc9ea528a0d78965b3427e6ce9dbb742e2b74a4fe757e334259c126822a::audio_channel_layout::ChannelLayout,
        data: 0xadefbe1aeb900807ed03144bddd80dc6478030c28ede3b2990f8e792606f317a::data::WalrusBlob,
    }

    fun init(arg0: AUDIO_VERIFIER, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x293444b56abd61d02f54945ed53183cf4a47c60725912137ff79ae1a2c3521e4::enclave::new<AUDIO_VERIFIER>(arg0, arg1);
        0x293444b56abd61d02f54945ed53183cf4a47c60725912137ff79ae1a2c3521e4::enclave::share<AUDIO_VERIFIER>(v0);
        0x2::transfer::public_transfer<0x293444b56abd61d02f54945ed53183cf4a47c60725912137ff79ae1a2c3521e4::enclave::EnclavePolicyAdminCap<AUDIO_VERIFIER>>(v1, 0x2::tx_context::sender(arg1));
    }

    public fun verify_audio(arg0: &0x293444b56abd61d02f54945ed53183cf4a47c60725912137ff79ae1a2c3521e4::enclave::EnclavePolicy<AUDIO_VERIFIER>, arg1: &mut 0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording, arg2: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::RecordingAdminCap, arg3: address, arg4: u8, arg5: u8, arg6: u32, arg7: u64, arg8: vector<u8>, arg9: vector<u8>, arg10: u256, arg11: vector<u8>, arg12: vector<u8>, arg13: u64, arg14: vector<u8>) {
        let v0 = AudioPayload{
            recording_id        : arg3,
            channels            : arg4,
            bit_depth           : arg5,
            sample_rate_hz      : arg6,
            samples_per_channel : arg7,
            pcm_digest          : arg8,
            channel_layout      : arg9,
            blob_id             : arg10,
            sealed_dek          : arg11,
        };
        0x293444b56abd61d02f54945ed53183cf4a47c60725912137ff79ae1a2c3521e4::enclave::verify_signature<AUDIO_VERIFIER, AudioPayload>(arg0, arg12, 0, arg13, v0, &arg14);
        let v1 = 0x2::object::id<0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording>(arg1);
        assert!(arg3 == 0x2::object::id_to_address(&v1), 1);
        let v2 = 0x85a22ac13c6539d352a799350ab221cfa49c26767620af062a2e0c1b6e6b5c00::audio_format_pcm::new(arg4, arg5, arg6, arg7, arg8);
        assert!(0x1::vector::length<u8>(&arg9) == (arg4 as u64), 0);
        let v3 = 0xe0bf7fc9ea528a0d78965b3427e6ce9dbb742e2b74a4fe757e334259c126822a::audio_channel_layout::new(arg9);
        let v4 = 0xadefbe1aeb900807ed03144bddd80dc6478030c28ede3b2990f8e792606f317a::data::new_blob(arg10, 0xadefbe1aeb900807ed03144bddd80dc6478030c28ede3b2990f8e792606f317a::confidentiality::new_encrypted(arg11));
        let v5 = AudioVerifier{dummy_field: false};
        0x80f85ed65ba3add3992503bb8c39d05dd072db00e58c43e55c1cf4e6e90939c5::recording_master::add_master<AudioVerifier, 0x85a22ac13c6539d352a799350ab221cfa49c26767620af062a2e0c1b6e6b5c00::audio_format_pcm::Pcm, 0xe0bf7fc9ea528a0d78965b3427e6ce9dbb742e2b74a4fe757e334259c126822a::audio_channel_layout::ChannelLayout>(arg1, arg2, 0xf34d635f288518f6bead6ad9bfea7a484dc2556eb256ad2933fb553883df8e59::audio::new<AudioVerifier, 0x85a22ac13c6539d352a799350ab221cfa49c26767620af062a2e0c1b6e6b5c00::audio_format_pcm::Pcm, 0xe0bf7fc9ea528a0d78965b3427e6ce9dbb742e2b74a4fe757e334259c126822a::audio_channel_layout::ChannelLayout>(v5, v2, v3, v4));
        let v6 = AudioVerifiedEvent{
            pk             : arg12,
            policy_version : 0x293444b56abd61d02f54945ed53183cf4a47c60725912137ff79ae1a2c3521e4::enclave::version<AUDIO_VERIFIER>(arg0),
            verified_at_ms : arg13,
            recording_id   : 0x2::object::id<0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording>(arg1),
            format         : v2,
            layout         : v3,
            data           : v4,
        };
        0x2::event::emit<AudioVerifiedEvent>(v6);
    }

    // decompiled from Move bytecode v7
}

