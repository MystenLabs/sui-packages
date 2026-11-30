module 0x998acf171eee058e79a41ac201b1c8c0b3778ed5d587391aa730074922ac7dc::asset {
    struct ASSET has drop {
        dummy_field: bool,
    }

    struct Issued has copy, drop {
        issuer: address,
        recipient: address,
        amount: u64,
        decimals: u8,
    }

    fun init(arg0: ASSET, arg1: &mut 0x2::tx_context::TxContext) {
        assert!(@0xb8b7c6a6bb0ea92d53b84c34c5499af4918ba72e6fefa1432b131cbe17a2e7a6 != @0x0, 0);
        assert!(5000000000000000000 > 0 && 6 <= 9, 1);
        let v0 = b"https://api.a-plus.app/profile/upload/2026/11/30/obdex-icon-1e344dc7-e48a-4002-9ce7-340807f97ed9_20261130101628A007.png";
        let v1 = if (0x1::vector::is_empty<u8>(&v0)) {
            0x1::option::none<0x2::url::Url>()
        } else {
            0x1::option::some<0x2::url::Url>(0x2::url::new_unsafe_from_bytes(b"https://api.a-plus.app/profile/upload/2026/11/30/obdex-icon-1e344dc7-e48a-4002-9ce7-340807f97ed9_20261130101628A007.png"))
        };
        let (v2, v3) = 0x2::coin::create_currency<ASSET>(arg0, 6, b"EVE", b"EVE Token", x"e2809c4d6f62696c69736520696e7465726e6174696f6e616c206361706974616c20666f72207375737461696e61626c6520636f6e737472756374696f6e2c20696e6672617374727563747572652c206865616c7468636172652c206c6f676973746963732c20746f757269736d2c20746563686e6f6c6f677920616e6420726573706f6e7369626c65206e61747572616c207265736f7572636520646576656c6f706d656e742e2020205468652070726f6772616d6d65207365656b7320746f20636f6e6e65637420696e737469747574696f6e616c206361706974616c20776974682076657269666965642070726f6a65637420696e74657265737473207468726f756768206120726567756c61746564206469676974616c20746f6b656e732e", v1, arg1);
        let v4 = v2;
        0x2::transfer::public_freeze_object<0x2::coin::CoinMetadata<ASSET>>(v3);
        0x2::transfer::public_freeze_object<0x2::coin::TreasuryCap<ASSET>>(v4);
        0x2::transfer::public_transfer<0x2::coin::Coin<ASSET>>(0x2::coin::mint<ASSET>(&mut v4, 5000000000000000000, arg1), @0xb8b7c6a6bb0ea92d53b84c34c5499af4918ba72e6fefa1432b131cbe17a2e7a6);
        let v5 = Issued{
            issuer    : 0x2::tx_context::sender(arg1),
            recipient : @0xb8b7c6a6bb0ea92d53b84c34c5499af4918ba72e6fefa1432b131cbe17a2e7a6,
            amount    : 5000000000000000000,
            decimals  : 6,
        };
        0x2::event::emit<Issued>(v5);
    }

    // decompiled from Move bytecode v7
}

