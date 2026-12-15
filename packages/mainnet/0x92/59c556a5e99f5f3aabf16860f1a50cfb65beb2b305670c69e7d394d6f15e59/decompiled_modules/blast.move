module 0xd235c76addfe5f5500812bc82dd24d0f6a36db13f819b561e188e7090816d0c7::blast {
    struct BlastWitness has drop {
        dummy_field: bool,
    }

    public fun buy<T0, T1>(arg0: &mut 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, BlastWitness, T1>, arg1: &mut 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch::Launch<T0, T1>, arg2: &0xb4c52669d7a07ce26d8fc91ba577b0a05f1f3d0cb9b1ba230c6419fb7ddd55fd::package_version::PackageVersion<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::blast_fun::BLAST_FUN>, arg3: &0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::runtime_config::RuntimeConfig, arg4: &mut 0x2::tx_context::TxContext) {
        buy_and_record<T0, T1>(arg0, arg1, arg2, arg3, false, arg4);
    }

    public fun sell<T0, T1>(arg0: 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::SellOrder<T0>, arg1: &0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::protocol::Protocol, arg2: &mut 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch::Launch<T0, T1>, arg3: &0xb4c52669d7a07ce26d8fc91ba577b0a05f1f3d0cb9b1ba230c6419fb7ddd55fd::package_version::PackageVersion<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::blast_fun::BLAST_FUN>, arg4: &0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::runtime_config::RuntimeConfig, arg5: &mut 0x2::tx_context::TxContext) : 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Proceeds<T0, T1> {
        let v0 = BlastWitness{dummy_field: false};
        let (v1, v2) = 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::take_for_sale<T0, BlastWitness>(arg0, &v0, arg1, 0x2::object::id<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch::Launch<T0, T1>>(arg2));
        0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::record_sale<T0, T1>(v2, 0x2::coin::into_balance<T1>(0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch::sell<T0, T1>(arg2, arg3, arg4, 0x2::coin::from_balance<T0>(v1, arg5), 1, arg5)))
    }

    fun buy_and_record<T0, T1>(arg0: &mut 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, BlastWitness, T1>, arg1: &mut 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch::Launch<T0, T1>, arg2: &0xb4c52669d7a07ce26d8fc91ba577b0a05f1f3d0cb9b1ba230c6419fb7ddd55fd::package_version::PackageVersion<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::blast_fun::BLAST_FUN>, arg3: &0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::runtime_config::RuntimeConfig, arg4: bool, arg5: &mut 0x2::tx_context::TxContext) {
        if (0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::max_venue_fee_bps<T0, BlastWitness, T1>(arg0) < 10000) {
            assert!(quote_fee_bps<T0, T1>(arg1) <= 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::max_venue_fee_bps<T0, BlastWitness, T1>(arg0), 0);
        };
        let v0 = BlastWitness{dummy_field: false};
        let v1 = if (arg4) {
            0
        } else {
            0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::min_out<T0, BlastWitness, T1>(arg0)
        };
        let (v2, v3) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch::buy<T0, T1>(arg1, arg2, arg3, 0x2::coin::from_balance<T1>(0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::take_payment<T0, BlastWitness, T1>(arg0, &v0, 0x2::object::id<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch::Launch<T0, T1>>(arg1)), arg5), v1, arg5);
        0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::record_purchase<T0, BlastWitness, T1>(arg0, &v0, 0x2::coin::into_balance<T1>(v3), 0x2::coin::into_balance<T0>(v2));
    }

    public fun buy_instant<T0, T1>(arg0: &mut 0x844091722d1b6f1e0a782e64a884b50fca7bc418cdc4e377e479ab149495e843::vault::Order<T0, BlastWitness, T1>, arg1: &mut 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch::Launch<T0, T1>, arg2: &0xb4c52669d7a07ce26d8fc91ba577b0a05f1f3d0cb9b1ba230c6419fb7ddd55fd::package_version::PackageVersion<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::blast_fun::BLAST_FUN>, arg3: &0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::runtime_config::RuntimeConfig, arg4: &mut 0x2::tx_context::TxContext) {
        buy_and_record<T0, T1>(arg0, arg1, arg2, arg3, true, arg4);
    }

    fun quote_fee_bps<T0, T1>(arg0: &0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch::Launch<T0, T1>) : u64 {
        let v0 = 0x2::bcs::new(0x2::bcs::to_bytes<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch::Launch<T0, T1>>(arg0));
        0x2::bcs::peel_address(&mut v0);
        assert!(0x2::bcs::peel_enum_tag(&mut v0) == 1 && 0x2::bcs::peel_vec_length(&mut v0) == 1, 0);
        0x2::bcs::peel_u64(&mut v0);
        0x2::bcs::peel_u64(&mut v0);
        0x2::bcs::peel_u64(&mut v0);
        0x2::bcs::peel_u64(&mut v0);
        0x2::bcs::peel_u64(&mut v0);
        0x2::bcs::peel_u64(&mut v0);
        0x2::bcs::peel_u64(&mut v0);
        0x2::bcs::peel_u64(&mut v0);
        0x2::bcs::peel_u64(&mut v0)
    }

    // decompiled from Move bytecode v7
}

