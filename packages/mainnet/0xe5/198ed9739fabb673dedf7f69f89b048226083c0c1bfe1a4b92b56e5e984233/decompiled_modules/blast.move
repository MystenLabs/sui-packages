module 0x13a34b3e20afc29b1f62c0b816d8ca6f685e539a39e202fb1c7a96b39e2bb855::blast {
    struct BlastWitness has drop {
        dummy_field: bool,
    }

    public fun buy<T0, T1>(arg0: &mut 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::Order<T0, BlastWitness, T1>, arg1: &mut 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch::Launch<T0, T1>, arg2: &0xb4c52669d7a07ce26d8fc91ba577b0a05f1f3d0cb9b1ba230c6419fb7ddd55fd::package_version::PackageVersion<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::blast_fun::BLAST_FUN>, arg3: &0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::runtime_config::RuntimeConfig, arg4: &mut 0x2::tx_context::TxContext) {
        if (0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::max_venue_fee_bps<T0, BlastWitness, T1>(arg0) < 10000) {
            assert!(quote_fee_bps<T0, T1>(arg1) <= 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::max_venue_fee_bps<T0, BlastWitness, T1>(arg0), 0);
        };
        let v0 = BlastWitness{dummy_field: false};
        let (v1, v2) = 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch::buy<T0, T1>(arg1, arg2, arg3, 0x2::coin::from_balance<T1>(0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::take_payment<T0, BlastWitness, T1>(arg0, &v0, 0x2::object::id<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch::Launch<T0, T1>>(arg1)), arg4), 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::min_out<T0, BlastWitness, T1>(arg0), arg4);
        0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::record_purchase<T0, BlastWitness, T1>(arg0, &v0, 0x2::coin::into_balance<T1>(v2), 0x2::coin::into_balance<T0>(v1));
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

    public fun sell<T0, T1>(arg0: 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::SellOrder<T0>, arg1: &0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::protocol::Protocol, arg2: &mut 0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch::Launch<T0, T1>, arg3: &0xb4c52669d7a07ce26d8fc91ba577b0a05f1f3d0cb9b1ba230c6419fb7ddd55fd::package_version::PackageVersion<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::blast_fun::BLAST_FUN>, arg4: &0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::runtime_config::RuntimeConfig, arg5: &mut 0x2::tx_context::TxContext) : 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::Proceeds<T0, T1> {
        let v0 = BlastWitness{dummy_field: false};
        let (v1, v2) = 0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::take_for_sale<T0, BlastWitness>(arg0, &v0, arg1, 0x2::object::id<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch::Launch<T0, T1>>(arg2));
        0xb6457093074c80452982bc2ead75b58cd35e9c70f9b34c8cf54af505876f3d30::vault::record_sale<T0, T1>(v2, 0x2::coin::into_balance<T1>(0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::launch::sell<T0, T1>(arg2, arg3, arg4, 0x2::coin::from_balance<T0>(v1, arg5), 1, arg5)))
    }

    // decompiled from Move bytecode v7
}

