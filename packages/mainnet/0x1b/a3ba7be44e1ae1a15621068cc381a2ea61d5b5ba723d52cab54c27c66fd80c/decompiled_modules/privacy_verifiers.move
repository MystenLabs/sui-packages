module 0xfd4db7b6abd1910eccc6c990e2bc178b09c7cef609f8f06a6cd949c1dc131030::privacy_verifiers {
    public fun compute_battlefield_fleet_commitment(arg0: u256, arg1: u256, arg2: u256, arg3: u256, arg4: u256, arg5: u256) : u256 {
        let v0 = 0x1::vector::empty<u256>();
        let v1 = &mut v0;
        0x1::vector::push_back<u256>(v1, 196535383787678531183630602719066075598);
        0x1::vector::push_back<u256>(v1, arg0);
        0x1::vector::push_back<u256>(v1, arg1);
        0x1::vector::push_back<u256>(v1, arg2);
        0x1::vector::push_back<u256>(v1, arg3);
        0x1::vector::push_back<u256>(v1, arg4);
        0x1::vector::push_back<u256>(v1, arg5);
        0x2::poseidon::poseidon_bn254(&v0)
    }

    public fun domain_battlefield_fleet_v1() : u256 {
        196535383787678531183630602719066075598
    }

    public fun domain_battlefield_shot_v1() : u256 {
        196535383787678531183630602719066075598
    }

    public fun domain_dominoes_deal_v1() : u256 {
        223014449291868716950922158004351704979
    }

    public fun domain_dominoes_play_v1() : u256 {
        223014449291868716950922158004351704979
    }

    public fun domain_hangman_guess_v1() : u256 {
        296379956802978813970911061978737414171
    }

    public fun domain_hangman_word_v1() : u256 {
        296379956802978813970911061978737414171
    }

    public fun hangman_dict_v1_root() : u256 {
        363932802101508231123622949054109570239431873301788105353705741830303430161
    }

    fun pack_inputs(arg0: vector<u256>) : 0x2::groth16::PublicProofInputs {
        let v0 = 0x1::vector::empty<u8>();
        let v1 = 0;
        while (v1 < 0x1::vector::length<u256>(&arg0)) {
            0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<u256>(0x1::vector::borrow<u256>(&arg0, v1)));
            v1 = v1 + 1;
        };
        0x2::groth16::public_proof_inputs_from_bytes(v0)
    }

    public fun verify_battlefield_fleet_v1(arg0: u256, arg1: u256, arg2: u256, arg3: vector<u8>) : bool {
        let v0 = 0x1::vector::empty<u256>();
        let v1 = &mut v0;
        0x1::vector::push_back<u256>(v1, 196535383787678531183630602719066075598);
        0x1::vector::push_back<u256>(v1, arg0);
        0x1::vector::push_back<u256>(v1, arg1);
        0x1::vector::push_back<u256>(v1, arg2);
        verify_bn254(x"533b16079da851c2b5033cf6f8d08301eb1e61a5b561e736cdc31ea5768e2f14d5221644ee7591812c234b2f456fd3e5cb9293914b956ab7d48b14303502a716e134a4b4cb36f9ad7e7db24a32ceb367c08790594341597113f512e70a901ba1edf692d95cbdde46ddda5ef7d422436779445c5e66006a42761e1f12efde0018c212f3aeb785e49712e7a9353349aaf1255dfb31b7bf60723a480d9293938e19c78d0a6196cc3eee4515f43d37463546ca02ce9115665eba6d9d16857153aa1cab9ca63f5be7fe029f052bfc8419e6c294be9a86bfea7c623440bb2d5dc3991d050000000000000028615378910e39450d66d45a81cf41d7d14b24854a1925a3953bd1c3d15d20927b62bcd449195bda68cae8112fd39b195ad2b52db1ea88f95da4441fef076300322ee86a5c4ed16003c7b0ba541f2ab529c277599992f289df2dad90a23bc308c1f20a39f6cc970935fd8bf26f986695e38a17926acde1b2be8c08e1c55d7f2f58b2a34596512c1871200aa6a28eb09868787519d83928f2af657d91f6f721ae", v0, arg3)
    }

    public fun verify_battlefield_shot_v1(arg0: u256, arg1: u256, arg2: u256, arg3: u256, arg4: u256, arg5: vector<u8>) : bool {
        let v0 = 0x1::vector::empty<u256>();
        let v1 = &mut v0;
        0x1::vector::push_back<u256>(v1, 196535383787678531183630602719066075598);
        0x1::vector::push_back<u256>(v1, arg0);
        0x1::vector::push_back<u256>(v1, arg1);
        0x1::vector::push_back<u256>(v1, arg2);
        0x1::vector::push_back<u256>(v1, arg3);
        0x1::vector::push_back<u256>(v1, arg4);
        verify_bn254(x"533b16079da851c2b5033cf6f8d08301eb1e61a5b561e736cdc31ea5768e2f14d5221644ee7591812c234b2f456fd3e5cb9293914b956ab7d48b14303502a716e134a4b4cb36f9ad7e7db24a32ceb367c08790594341597113f512e70a901ba1edf692d95cbdde46ddda5ef7d422436779445c5e66006a42761e1f12efde0018c212f3aeb785e49712e7a9353349aaf1255dfb31b7bf60723a480d9293938e195f9a98bee14731e3d9c5a76b20f129a4071963c53e23ed82628e73c262e4462abd8db6610f61669a2a95c9b3f52f0f1b6c345fb40f7b436ed6edb38b07104d830700000000000000499e696cbde5744f8bd4ac15886437efdf7c5c89b1f15f2725dd834f762409ae2bed099560ab35edb998038ff5bc0b583cd6d52a2650053f5d64eeb52e1873112c2c282efa82bfc0ae05562b92b4a75ee8d97062051e6d071f0e270953fd0c807db94db6dfc610b951133b6bf7c012f58ca7421294cc70c949110ef2a5eeee98a0913ce1f9839a20290aa11505e7a3faa78c335c2bec7519183eb886600704876c50f9731d499bfa9399bf8d21942b369bd706a9c5767c09d9f9b3bd44a06a0791b2a6164dbbc3676b19225bcc5e1c28e4a7f87f24389a1b370cd89a165d161d", v0, arg5)
    }

    fun verify_bn254(arg0: vector<u8>, arg1: vector<u256>, arg2: vector<u8>) : bool {
        let v0 = 0x2::groth16::bn254();
        let v1 = 0x2::groth16::prepare_verifying_key(&v0, &arg0);
        let v2 = pack_inputs(arg1);
        let v3 = 0x2::groth16::proof_points_from_bytes(arg2);
        0x2::groth16::verify_groth16_proof(&v0, &v1, &v2, &v3)
    }

    public fun verify_dominoes_deal_v1(arg0: u256, arg1: u256, arg2: u256, arg3: u256, arg4: vector<u8>) : bool {
        let v0 = 0x1::vector::empty<u256>();
        let v1 = &mut v0;
        0x1::vector::push_back<u256>(v1, 223014449291868716950922158004351704979);
        0x1::vector::push_back<u256>(v1, arg0);
        0x1::vector::push_back<u256>(v1, arg1);
        0x1::vector::push_back<u256>(v1, arg2);
        0x1::vector::push_back<u256>(v1, arg3);
        verify_bn254(x"533b16079da851c2b5033cf6f8d08301eb1e61a5b561e736cdc31ea5768e2f14d5221644ee7591812c234b2f456fd3e5cb9293914b956ab7d48b14303502a716e134a4b4cb36f9ad7e7db24a32ceb367c08790594341597113f512e70a901ba1edf692d95cbdde46ddda5ef7d422436779445c5e66006a42761e1f12efde0018c212f3aeb785e49712e7a9353349aaf1255dfb31b7bf60723a480d9293938e1929dad63a5f451295a80c45eb92ac58e74b68a3adc6ff3aee3047278a6b06c42b8e91d81239973b701dbc67be7939f572c864213442e1dc53348cbf05e10aed9d060000000000000086d4901bc2ede0fb961b8b91b12fe1870ab8cc54c371d000744e7ebf8b26d089d62f59bbe0011cd559063b02b8c68e54e06e5f2f1bb8300a6ca99c2f902c6fadc95e2de7f90a4129fd670dc7093b9dca6d66640cfcb6c5a5601881bd32c91187cdd0ffbebc9c5ddccaee69b25180fc6d9d2026867a4099a47e43306249223f126588bfeda7ef312157e6fc8a236e9ae6ce06386cf29dae19c776925a92e92d8d0e3589080a0bc3d51e1a4d06ad3ce7d69b81473817108241b02b4aebcb365bad", v0, arg4)
    }

    public fun verify_dominoes_play_v1(arg0: u256, arg1: u256, arg2: u256, arg3: u256, arg4: u256, arg5: u256, arg6: u256, arg7: vector<u8>) : bool {
        let v0 = 0x1::vector::empty<u256>();
        let v1 = &mut v0;
        0x1::vector::push_back<u256>(v1, 223014449291868716950922158004351704979);
        0x1::vector::push_back<u256>(v1, arg0);
        0x1::vector::push_back<u256>(v1, arg1);
        0x1::vector::push_back<u256>(v1, arg2);
        0x1::vector::push_back<u256>(v1, arg3);
        0x1::vector::push_back<u256>(v1, arg4);
        0x1::vector::push_back<u256>(v1, arg5);
        0x1::vector::push_back<u256>(v1, arg6);
        verify_bn254(x"533b16079da851c2b5033cf6f8d08301eb1e61a5b561e736cdc31ea5768e2f14d5221644ee7591812c234b2f456fd3e5cb9293914b956ab7d48b14303502a716e134a4b4cb36f9ad7e7db24a32ceb367c08790594341597113f512e70a901ba1edf692d95cbdde46ddda5ef7d422436779445c5e66006a42761e1f12efde0018c212f3aeb785e49712e7a9353349aaf1255dfb31b7bf60723a480d9293938e197cb7308ce913cf2875f674bcb4ffae9f8d6010b9b28cf3ac56122398f8fd6d1593df302ccc3c47dd67a991e58b2de72f70f635e5bb5b9745022801a259652b89090000000000000070d5de777e078bd388daaff9cf64935c15be14337bca10c526a0d1d376ca42928dbd408fce2ab986c439a7fb04d80297318e66f0e145cdb33a5e27aa8b9625964f690a49d6ce0eca5739cf70c7bec5bf0c256c7281737bfe06854172788c9796670762e78f7083ef21d4b3fb170c105772cb4c932bb9131dbfac6c9681047b2f1b3d9d8e710b7f9545873a544154f1e43c8bebb252caa7006ee241cdb47caa2dae927a102b9ddf70409a059014c6828649a71dfa5b6be75346793324bcb7a8afaddc8cf1cc2c5fb0a213a6e355e2252b7c44a3d5f1a3358a47834290662d92a6031165c46cf3ed4e81582165ff859b95d2e5bb8c56924960a22009cca8eff00224fcd0a92ef090df3d64efe574080ac35d949fdec1117697ad47553db515deab", v0, arg7)
    }

    public fun verify_hangman_guess_v1(arg0: u256, arg1: u256, arg2: u256, arg3: u256, arg4: u256, arg5: u256, arg6: vector<u8>) : bool {
        let v0 = 0x1::vector::empty<u256>();
        let v1 = &mut v0;
        0x1::vector::push_back<u256>(v1, 296379956802978813970911061978737414171);
        0x1::vector::push_back<u256>(v1, arg0);
        0x1::vector::push_back<u256>(v1, arg1);
        0x1::vector::push_back<u256>(v1, arg2);
        0x1::vector::push_back<u256>(v1, arg3);
        0x1::vector::push_back<u256>(v1, arg4);
        0x1::vector::push_back<u256>(v1, arg5);
        verify_bn254(x"533b16079da851c2b5033cf6f8d08301eb1e61a5b561e736cdc31ea5768e2f14d5221644ee7591812c234b2f456fd3e5cb9293914b956ab7d48b14303502a716e134a4b4cb36f9ad7e7db24a32ceb367c08790594341597113f512e70a901ba1edf692d95cbdde46ddda5ef7d422436779445c5e66006a42761e1f12efde0018c212f3aeb785e49712e7a9353349aaf1255dfb31b7bf60723a480d9293938e19db4fe20ff5d09df0622e0a4249a0b25461117cbde0cc2a89bd363c9e838cc4160ac179ba99943a3313a89670ee096050dfb15ac1b4866729c568cbc5e370b30a080000000000000020a99d0df174dd1f634e47a9d32f59521ff091722fde7446290a01717d14cb8dc0ac36ca31a920496e3a9047be7fb65dc10cbf1544895ee1db92a00f92aaafa08b5bd7c9639bd7e3eac32fe1713ac5a9945e9353f8b2abfaaadc8b16dd7ea31a1646d0a2ce95652a49c7e7fa7a46dea4bf235a9b6866768eff68f7eed051840023336eab43c85ed5592254f914c7526b6f9b79b2d643f582fa3a0c535f35ea13b79dd615fa13face857ce41e669e9d8417d13ab3c15b616fe03876505d5224145712b8587ff6d8de086b7bfd0c0bc0f87c23a0c76d3a616f49b985d02879082b35a390c80bbac6d1fcd22554e5a979ba6852e6c569d5cf5588020dd70fbb6498", v0, arg6)
    }

    public fun verify_hangman_word_v1(arg0: u256, arg1: u256, arg2: vector<u8>) : bool {
        let v0 = 0x1::vector::empty<u256>();
        let v1 = &mut v0;
        0x1::vector::push_back<u256>(v1, 296379956802978813970911061978737414171);
        0x1::vector::push_back<u256>(v1, arg0);
        0x1::vector::push_back<u256>(v1, 363932802101508231123622949054109570239431873301788105353705741830303430161);
        0x1::vector::push_back<u256>(v1, arg1);
        verify_bn254(x"533b16079da851c2b5033cf6f8d08301eb1e61a5b561e736cdc31ea5768e2f14d5221644ee7591812c234b2f456fd3e5cb9293914b956ab7d48b14303502a716e134a4b4cb36f9ad7e7db24a32ceb367c08790594341597113f512e70a901ba1edf692d95cbdde46ddda5ef7d422436779445c5e66006a42761e1f12efde0018c212f3aeb785e49712e7a9353349aaf1255dfb31b7bf60723a480d9293938e19c03963e5d7351547818990ac7a1cdc1c973d651a3346140e1648d6b4d9bc170c752762759c763e4da239b1e6fba6fb2e9beec48d4dee45b151dbd96080153d0e0500000000000000ba8d3313dc466fae0a8060b355b0dc09bac5471287b11d52b489fa124e2ec4024a45ee9cd989b8376d5eb0605ece232ed9cc4f2b55755714fe197d7fc8f3448964be15a76a343b55050c790dbd436d88dada4e4f2c6549a18c5c0d58666fe69483244394823fec221b74b81fd8261bdfa82456766768ac3f75f5d93f34cd3481d4f2315cebe4432505d4e06baec6dd59973a864e4ce08be8e661ae44e78bb610", v0, arg2)
    }

    // decompiled from Move bytecode v7
}

