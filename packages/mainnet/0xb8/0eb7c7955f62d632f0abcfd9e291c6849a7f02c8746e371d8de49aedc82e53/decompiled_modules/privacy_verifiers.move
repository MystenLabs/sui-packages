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
        verify_bn254(x"3d1ab97c87ce7535183abc2c70592d94a2efa2364eb41ac02e456a6b149b96225b15cff1fe0f96df29bc0f957fcfb9180bb9f2e4685272738ca567256853b42f7a19fdf8ac8932d2a59577ba85f01a735d435280b8083135c815f3a77cfc0485edf692d95cbdde46ddda5ef7d422436779445c5e66006a42761e1f12efde0018c212f3aeb785e49712e7a9353349aaf1255dfb31b7bf60723a480d9293938e19a80b8ab20b2a7150d8879a3c751cd7d2da3e3f9b363793904ad48feeb90b2b264e459358b9e5e8f64ef4a3856f89ca55099c96aa6e87836be21525ef4f7157a60500000000000000c44d843376df7b842a9ecd6dc18a19ba972aa67acb0b43079ced1a4306a75a1387e639b4dbf240f17979cb18e392e7c67c6fdfca41fbb74a07b07857b41f420822379370d790494c4bf90016fdaa51b7478cdded45ccb482a930d811100b95023701fcee32840031741a75a0ebb84055c425c56f17a3351fb8403ce3bf964993b69a774487ef9a20e3bcff790b1383dd324abcd0142c34be2b2954cd7120fc9e", v0, arg3)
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
        verify_bn254(x"3d1ab97c87ce7535183abc2c70592d94a2efa2364eb41ac02e456a6b149b96225b15cff1fe0f96df29bc0f957fcfb9180bb9f2e4685272738ca567256853b42f7a19fdf8ac8932d2a59577ba85f01a735d435280b8083135c815f3a77cfc0485edf692d95cbdde46ddda5ef7d422436779445c5e66006a42761e1f12efde0018c212f3aeb785e49712e7a9353349aaf1255dfb31b7bf60723a480d9293938e19fb5f58de1a1fb31d6438fb28976d18e68b2c6f079732632cb3038ba2c2f93b18a3fe690710c08ccdc246774624faf58db6ec2be65e161e7940b52a8c80d442270700000000000000fe57fd10d1bb35357a512605af88c6548b235bdab57b4472e0c1f16f64cb8da45f130095719e06579611fb297d2ccccae7ee22de473113a78ba11c5c559530258e597704e3dc578fa1d82a1beb858b39d6f122c93a65c4943c27d82fcf4fdd077bb540f64c7a2ee0e831ebad5dbcae5bb65c9000ae4a5514a64329ba6de3aa84811839091faa4ef5485903abe0bdcffde8dac52c8f350dd73aee1e3b2aa9e506758a7b566a0b499edd39a919d0f2b8d21cfcc5ac71be0b1603b85bdbb30e000fed5e5c584c79cd2e54807ddb1e8c04590c0f4a02efbb096a6cde1c5358f03120", v0, arg5)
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
        verify_bn254(x"3d1ab97c87ce7535183abc2c70592d94a2efa2364eb41ac02e456a6b149b96225b15cff1fe0f96df29bc0f957fcfb9180bb9f2e4685272738ca567256853b42f7a19fdf8ac8932d2a59577ba85f01a735d435280b8083135c815f3a77cfc0485edf692d95cbdde46ddda5ef7d422436779445c5e66006a42761e1f12efde0018c212f3aeb785e49712e7a9353349aaf1255dfb31b7bf60723a480d9293938e197296aa8be898855f233b9d1c33db2048bd6860c63715699e7e6ac1a40a6bf2218d60d20423b2ccf07c335fc631438b08e3a3cbb110c3ffc6933e3f71273a1395060000000000000020b56ca1bf1b8ce3d28986367d7625e564604d7cce093eeb34a7fd8b33a25c8212040c51d663659c792dc30d271f5dd75636e1758469efdfe2be780ae0fe6eaf0af936abb1e7f17548de485d28710ce7c2a6d6330456e541b29537ebc63aaa159aec1a3eda137cc6cc1b58b44146a64532cf8185752a0fcf93c091b3591af10eeac6e15a6dd5c309c591f3c4b2ed07a27ec127d3c6e67fc0a12a50ccf941b00cd366bdffaed11e6a2afc1ba0e87261296961bf1cb7ae8fb87f850d8c3487aea1", v0, arg4)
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
        verify_bn254(x"3d1ab97c87ce7535183abc2c70592d94a2efa2364eb41ac02e456a6b149b96225b15cff1fe0f96df29bc0f957fcfb9180bb9f2e4685272738ca567256853b42f7a19fdf8ac8932d2a59577ba85f01a735d435280b8083135c815f3a77cfc0485edf692d95cbdde46ddda5ef7d422436779445c5e66006a42761e1f12efde0018c212f3aeb785e49712e7a9353349aaf1255dfb31b7bf60723a480d9293938e19354c56321a706fb5e31b046b90afa2b0bfb461858b64a124764068c4ce94712db1db42cc6070c6c733f51b992092f035e9c01ec1786e3bac8b4a144b4d638b1209000000000000009cb3f81978017af30f5d93329310df2ccda89b6f6a9f84879b6b1fa46463aa09d6e078ccbc8cef2014ae9f558b0e1f6eb62b87c7d0d7e9afe11cf01b4773e4aeada06e0dd6e930fabf2626d70944d11f758344fcf80ba284019bbf7c0ddb4b295122dc5c5274512f218a06606365bb3d1ca90149456383a2ab04c3f5fe1e46aab903908800853eb16fca3b50286bbcf1ed70932c9d38f85c18aa50fbc716931a7819d96d9a7404bad5d3c28ffdcc4c61c2d930bfdc0f506bf6567e9c84fb588428226f1978d00208c5b7176f50ff46de7f5081791cf6e842cee5c0e49cc54c0eadb09f75ddc294531ca23b6494a71c41c15c4e1dd6b9d27ea37d3cbab071620fe21cf0e89e1992cb54609fdc49b146988e52a63a3b5801a2619740ba738b5f8a", v0, arg7)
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
        verify_bn254(x"3d1ab97c87ce7535183abc2c70592d94a2efa2364eb41ac02e456a6b149b96225b15cff1fe0f96df29bc0f957fcfb9180bb9f2e4685272738ca567256853b42f7a19fdf8ac8932d2a59577ba85f01a735d435280b8083135c815f3a77cfc0485edf692d95cbdde46ddda5ef7d422436779445c5e66006a42761e1f12efde0018c212f3aeb785e49712e7a9353349aaf1255dfb31b7bf60723a480d9293938e19c87af1d02c8e194c00f9673464a5876856e387ba98eb2fc8b578dda996ca001b19f6419144fb3a1fe035baf0b9e2a171772187c89a760f8a8b7b8de7fb105887080000000000000096cd1697fb63ecb5133325b52aefd57660f5e8e3af995a30d9b49ca16a5f2f28c839b14fcc2e5d416faabdedf7a2c2f6548979716eed7ca7ab803da3dc7643909c5fdd5414859d29d83b026f8ec934250d35a5fc456a2d34f3e0d306b456db2ef291c56c5e369e3eed0cfae48e19c5266667f309ab054ea7eed2305b64ec109604c8e71817dc9f76f3d0e8364e6f94dccb9ac605270cf2ebb91ddeb11c83b0279d5623dfe84280907ceca9aca4e2a3014393aa202f74fb49f099d18936f050857dcd77a27b67c23e5a588d5312e256bc965357a739e86a81a15ce0776971a6913aeafa798a099a64d9f47e0405e252b762fd4358678b2f70f908724114daa228", v0, arg6)
    }

    public fun verify_hangman_word_v1(arg0: u256, arg1: u256, arg2: vector<u8>) : bool {
        let v0 = 0x1::vector::empty<u256>();
        let v1 = &mut v0;
        0x1::vector::push_back<u256>(v1, 296379956802978813970911061978737414171);
        0x1::vector::push_back<u256>(v1, arg0);
        0x1::vector::push_back<u256>(v1, 363932802101508231123622949054109570239431873301788105353705741830303430161);
        0x1::vector::push_back<u256>(v1, arg1);
        verify_bn254(x"3d1ab97c87ce7535183abc2c70592d94a2efa2364eb41ac02e456a6b149b96225b15cff1fe0f96df29bc0f957fcfb9180bb9f2e4685272738ca567256853b42f7a19fdf8ac8932d2a59577ba85f01a735d435280b8083135c815f3a77cfc0485edf692d95cbdde46ddda5ef7d422436779445c5e66006a42761e1f12efde0018c212f3aeb785e49712e7a9353349aaf1255dfb31b7bf60723a480d9293938e19f7baefbf96434ce6d0e1ac171541ec32878e56a010cd4324c937a4f7f355c107399430a3b669550e1c725e8bf041032ea6c18c4af13342edc69d61d515e4bf0c05000000000000005d7a1e73350ee6115c6377daf2c34ccee0bb2b49f8bdfb47a6638a5ceeec1c8667ad44dde3352d5a93a4b6929b2600e34c4f65f9ed090b61acb754b36a312d2d7735878c99569bfadd5d0dc4979b481bd190abea3e360db42c257d5f0a07718def562adad17da0dda7c6e0d0049acfa9a3ca703621203dc11698229598c6478bc4e6d1cf926a9d30e0843a37ce38cbde805648aba1a5997792557940209edd05", v0, arg2)
    }

    // decompiled from Move bytecode v7
}

