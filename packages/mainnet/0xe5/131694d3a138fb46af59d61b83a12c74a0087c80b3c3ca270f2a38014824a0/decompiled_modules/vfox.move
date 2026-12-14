module 0xe5131694d3a138fb46af59d61b83a12c74a0087c80b3c3ca270f2a38014824a0::vfox {
    struct VFOX has drop {
        dummy_field: bool,
    }

    fun init(arg0: VFOX, arg1: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg1) == @0xe348c5b46ac595eeb01aa8ea8bbe184eaaca82c0f209a6102b1e2de8e3803fbf, 0);
        assert!(8400000000000 + 5250000000000 + 3150000000000 + 2100000000000 + 2100000000000 == 21000000000000, 1);
        let (v0, v1) = 0x2::coin_registry::new_currency_with_otw<VFOX>(arg0, 6, 0x1::string::utf8(b"VFOX"), 0x1::string::utf8(b"VaultFox"), 0x1::string::utf8(b"VFOX is the utility token designed for VaultFox vault activations and optional monitoring on Sui."), 0x1::string::utf8(b"https://vaultfox.tech/assets/vfox-token.png"), arg1);
        let v2 = v1;
        let v3 = v0;
        0x2::transfer::public_transfer<0x2::coin::Coin<VFOX>>(0x2::coin::mint<VFOX>(&mut v2, 8400000000000, arg1), @0xd83d0beec248daeb7905856fc0e854cd1b4281195c2b9a29adeed65786aa4dce);
        0x2::transfer::public_transfer<0x2::coin::Coin<VFOX>>(0x2::coin::mint<VFOX>(&mut v2, 5250000000000, arg1), @0xdaabdce9d09e67cbc3448beb303f1d4aa03f7be5686f9f9c31d6f7bbbe6d3145);
        0x2::transfer::public_transfer<0x2::coin::Coin<VFOX>>(0x2::coin::mint<VFOX>(&mut v2, 3150000000000, arg1), @0x8b8976bb8f524a298524e5e204846633337a397aaf6059c21a83fb3b97a0832);
        0x2::transfer::public_transfer<0x2::coin::Coin<VFOX>>(0x2::coin::mint<VFOX>(&mut v2, 2100000000000, arg1), @0xb0edd5a5c0402205e30f4695cd17bc89af45b62bfbe56d7a05c519a4c519dcdd);
        0x2::transfer::public_transfer<0x2::coin::Coin<VFOX>>(0x2::coin::mint<VFOX>(&mut v2, 2100000000000, arg1), @0xd22c33d0973579c0399841e6a12708a328fe60a5698cc4094d0480dca660b5a4);
        0x2::coin_registry::make_supply_burn_only_init<VFOX>(&mut v3, v2);
        0x2::transfer::public_transfer<0x2::coin_registry::MetadataCap<VFOX>>(0x2::coin_registry::finalize<VFOX>(v3, arg1), 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

