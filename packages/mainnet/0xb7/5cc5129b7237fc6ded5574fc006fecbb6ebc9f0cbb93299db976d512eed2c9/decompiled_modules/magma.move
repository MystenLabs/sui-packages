module 0xb75cc5129b7237fc6ded5574fc006fecbb6ebc9f0cbb93299db976d512eed2c9::magma {
    struct MAGMA has drop {
        dummy_field: bool,
    }

    fun init(arg0: MAGMA, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::coin_registry::new_currency_with_otw<MAGMA>(arg0, 9, 0x1::string::utf8(b"MAGMA"), 0x1::string::utf8(b"Magma Token"), 0x1::string::utf8(b"MAGMA is the native token of Magma Protocol."), 0x1::string::utf8(b"https://strapi-space-bucket-fra1-1.fra1.cdn.digitaloceanspaces.com/Magma_Token_logo_36ca6d409d.jpg"), arg1);
        let v2 = v1;
        0x2::transfer::public_transfer<0x2::coin::Coin<MAGMA>>(0x2::coin::mint<MAGMA>(&mut v2, 190000000000000000, arg1), 0x2::tx_context::sender(arg1));
        0x2::transfer::public_freeze_object<0x2::coin::TreasuryCap<MAGMA>>(v2);
        0x2::transfer::public_transfer<0x2::coin_registry::MetadataCap<MAGMA>>(0x2::coin_registry::finalize<MAGMA>(v0, arg1), 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

