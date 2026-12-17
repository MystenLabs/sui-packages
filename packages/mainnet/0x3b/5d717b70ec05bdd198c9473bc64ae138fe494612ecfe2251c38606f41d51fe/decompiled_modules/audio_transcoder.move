module 0x3b5d717b70ec05bdd198c9473bc64ae138fe494612ecfe2251c38606f41d51fe::audio_transcoder {
    struct AUDIO_TRANSCODER has drop {
        dummy_field: bool,
    }

    struct AudioTranscoder has drop {
        dummy_field: bool,
    }

    struct TranscodePayload has copy, drop {
        recording_id: address,
        master_blob_id: u256,
        source_pcm_digest: vector<u8>,
        quilt_blob_id: u256,
        sealed_dek: vector<u8>,
        preview_start_sample: u64,
        preview_end_sample: u64,
        preview_blob_id: u256,
    }

    struct TranscodeVerifiedEvent has copy, drop {
        pk: vector<u8>,
        policy_version: u64,
        verified_at_ms: u64,
        recording_id: 0x2::object::ID,
        master_blob_id: u256,
        data: 0xadefbe1aeb900807ed03144bddd80dc6478030c28ede3b2990f8e792606f317a::data::WalrusBlob,
        preview: 0x22195cc59258185232c249c4d33ae8236e4f29818b4d43ad56496a441029b38f::recording_transcode::RecordingPreview,
    }

    fun init(arg0: AUDIO_TRANSCODER, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x293444b56abd61d02f54945ed53183cf4a47c60725912137ff79ae1a2c3521e4::enclave::new<AUDIO_TRANSCODER>(arg0, arg1);
        0x293444b56abd61d02f54945ed53183cf4a47c60725912137ff79ae1a2c3521e4::enclave::share<AUDIO_TRANSCODER>(v0);
        0x2::transfer::public_transfer<0x293444b56abd61d02f54945ed53183cf4a47c60725912137ff79ae1a2c3521e4::enclave::EnclavePolicyAdminCap<AUDIO_TRANSCODER>>(v1, 0x2::tx_context::sender(arg1));
    }

    public fun request_transcode(arg0: &mut 0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording, arg1: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::RecordingAdminCap, arg2: &0x293444b56abd61d02f54945ed53183cf4a47c60725912137ff79ae1a2c3521e4::enclave::EnclavePolicy<AUDIO_TRANSCODER>, arg3: u256, arg4: u64, arg5: u64) {
        assert!(arg4 < arg5 && arg5 <= 0x85a22ac13c6539d352a799350ab221cfa49c26767620af062a2e0c1b6e6b5c00::audio_format_pcm::samples_per_channel(0xf34d635f288518f6bead6ad9bfea7a484dc2556eb256ad2933fb553883df8e59::audio::format<0xf985fdc1a51c6fbb0c58f0efa2849d39b46196acb93423b787b5f7a1fe46c117::audio_verifier::AudioVerifier, 0x85a22ac13c6539d352a799350ab221cfa49c26767620af062a2e0c1b6e6b5c00::audio_format_pcm::Pcm, 0xe0bf7fc9ea528a0d78965b3427e6ce9dbb742e2b74a4fe757e334259c126822a::audio_channel_layout::ChannelLayout>(0x80f85ed65ba3add3992503bb8c39d05dd072db00e58c43e55c1cf4e6e90939c5::recording_master::master<0xf985fdc1a51c6fbb0c58f0efa2849d39b46196acb93423b787b5f7a1fe46c117::audio_verifier::AudioVerifier, 0x85a22ac13c6539d352a799350ab221cfa49c26767620af062a2e0c1b6e6b5c00::audio_format_pcm::Pcm, 0xe0bf7fc9ea528a0d78965b3427e6ce9dbb742e2b74a4fe757e334259c126822a::audio_channel_layout::ChannelLayout>(arg0, arg3))), 0);
        0xbe6424b6e6c8426bbaa8cdff96d208f476aad300b9cec29bf7118033803b71ae::recording_master_access::grant<AUDIO_TRANSCODER>(arg0, arg1, arg2, arg3, transcode_terms(arg4, arg5));
    }

    public fun transcode_terms(arg0: u64, arg1: u64) : vector<u8> {
        let v0 = 0x1::bcs::to_bytes<u64>(&arg0);
        0x1::vector::append<u8>(&mut v0, 0x1::bcs::to_bytes<u64>(&arg1));
        v0
    }

    public fun verify_transcode(arg0: &0x293444b56abd61d02f54945ed53183cf4a47c60725912137ff79ae1a2c3521e4::enclave::EnclavePolicy<AUDIO_TRANSCODER>, arg1: &mut 0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording, arg2: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::RecordingAdminCap, arg3: address, arg4: u256, arg5: vector<u8>, arg6: u256, arg7: vector<u8>, arg8: u64, arg9: u64, arg10: u256, arg11: vector<u8>, arg12: u64, arg13: vector<u8>) : 0x22195cc59258185232c249c4d33ae8236e4f29818b4d43ad56496a441029b38f::recording_transcode::RecordingTranscode<AudioTranscoder> {
        let v0 = TranscodePayload{
            recording_id         : arg3,
            master_blob_id       : arg4,
            source_pcm_digest    : arg5,
            quilt_blob_id        : arg6,
            sealed_dek           : arg7,
            preview_start_sample : arg8,
            preview_end_sample   : arg9,
            preview_blob_id      : arg10,
        };
        0x293444b56abd61d02f54945ed53183cf4a47c60725912137ff79ae1a2c3521e4::enclave::verify_signature<AUDIO_TRANSCODER, TranscodePayload>(arg0, arg11, 0, arg12, v0, &arg13);
        let v1 = 0x2::object::id<0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording>(arg1);
        assert!(arg3 == 0x2::object::id_to_address(&v1), 1);
        assert!(0x85a22ac13c6539d352a799350ab221cfa49c26767620af062a2e0c1b6e6b5c00::audio_format_pcm::digest(0xf34d635f288518f6bead6ad9bfea7a484dc2556eb256ad2933fb553883df8e59::audio::format<0xf985fdc1a51c6fbb0c58f0efa2849d39b46196acb93423b787b5f7a1fe46c117::audio_verifier::AudioVerifier, 0x85a22ac13c6539d352a799350ab221cfa49c26767620af062a2e0c1b6e6b5c00::audio_format_pcm::Pcm, 0xe0bf7fc9ea528a0d78965b3427e6ce9dbb742e2b74a4fe757e334259c126822a::audio_channel_layout::ChannelLayout>(0x80f85ed65ba3add3992503bb8c39d05dd072db00e58c43e55c1cf4e6e90939c5::recording_master::master<0xf985fdc1a51c6fbb0c58f0efa2849d39b46196acb93423b787b5f7a1fe46c117::audio_verifier::AudioVerifier, 0x85a22ac13c6539d352a799350ab221cfa49c26767620af062a2e0c1b6e6b5c00::audio_format_pcm::Pcm, 0xe0bf7fc9ea528a0d78965b3427e6ce9dbb742e2b74a4fe757e334259c126822a::audio_channel_layout::ChannelLayout>(arg1, arg4))) == &arg5, 2);
        let v2 = 0xbe6424b6e6c8426bbaa8cdff96d208f476aad300b9cec29bf7118033803b71ae::recording_master_access::consume<AUDIO_TRANSCODER>(arg1, arg2, arg4);
        let v3 = transcode_terms(arg8, arg9);
        assert!(0xbe6424b6e6c8426bbaa8cdff96d208f476aad300b9cec29bf7118033803b71ae::recording_master_access::terms(&v2) == &v3, 3);
        let v4 = 0xadefbe1aeb900807ed03144bddd80dc6478030c28ede3b2990f8e792606f317a::data::new_blob(arg6, 0xadefbe1aeb900807ed03144bddd80dc6478030c28ede3b2990f8e792606f317a::confidentiality::new_encrypted(arg7));
        let v5 = 0x22195cc59258185232c249c4d33ae8236e4f29818b4d43ad56496a441029b38f::recording_transcode::new_preview(arg8, arg9, 0xadefbe1aeb900807ed03144bddd80dc6478030c28ede3b2990f8e792606f317a::data::new_blob(arg10, 0xadefbe1aeb900807ed03144bddd80dc6478030c28ede3b2990f8e792606f317a::confidentiality::new_unencrypted()));
        let v6 = TranscodeVerifiedEvent{
            pk             : arg11,
            policy_version : 0x293444b56abd61d02f54945ed53183cf4a47c60725912137ff79ae1a2c3521e4::enclave::version<AUDIO_TRANSCODER>(arg0),
            verified_at_ms : arg12,
            recording_id   : 0x2::object::id<0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::recording::Recording>(arg1),
            master_blob_id : arg4,
            data           : v4,
            preview        : v5,
        };
        0x2::event::emit<TranscodeVerifiedEvent>(v6);
        let v7 = AudioTranscoder{dummy_field: false};
        0x22195cc59258185232c249c4d33ae8236e4f29818b4d43ad56496a441029b38f::recording_transcode::new<AudioTranscoder>(v7, v4, v5)
    }

    // decompiled from Move bytecode v7
}

