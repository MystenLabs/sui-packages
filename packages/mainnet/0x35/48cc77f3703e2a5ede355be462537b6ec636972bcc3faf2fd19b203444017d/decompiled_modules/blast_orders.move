module 0x3548cc77f3703e2a5ede355be462537b6ec636972bcc3faf2fd19b203444017d::blast_orders {
    struct BLAST_ORDERS has drop {
        dummy_field: bool,
    }

    struct PackageWitness has drop {
        dummy_field: bool,
    }

    struct OrderKeeper {
        dummy_field: bool,
    }

    fun init(arg0: BLAST_ORDERS, arg1: &mut 0x2::tx_context::TxContext) {
        0xb4c52669d7a07ce26d8fc91ba577b0a05f1f3d0cb9b1ba230c6419fb7ddd55fd::package_version::keep<BLAST_ORDERS>(0xb4c52669d7a07ce26d8fc91ba577b0a05f1f3d0cb9b1ba230c6419fb7ddd55fd::package_version::new_publication<BLAST_ORDERS, PackageWitness>(arg0, 3, arg1), arg1);
    }

    public fun unpause(arg0: &mut 0xb4c52669d7a07ce26d8fc91ba577b0a05f1f3d0cb9b1ba230c6419fb7ddd55fd::package_version::PackageVersion<BLAST_ORDERS>, arg1: &0xb4c52669d7a07ce26d8fc91ba577b0a05f1f3d0cb9b1ba230c6419fb7ddd55fd::blast_acl::AdminWitness<0xb4c52669d7a07ce26d8fc91ba577b0a05f1f3d0cb9b1ba230c6419fb7ddd55fd::package_admin::UnpauseAdmin<BLAST_ORDERS>>, arg2: &0xb4c52669d7a07ce26d8fc91ba577b0a05f1f3d0cb9b1ba230c6419fb7ddd55fd::package_admin::PackageAdmin<BLAST_ORDERS>, arg3: &0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::blast_treasury::Treasury, arg4: u8) {
        0xb4c52669d7a07ce26d8fc91ba577b0a05f1f3d0cb9b1ba230c6419fb7ddd55fd::package_version::assert_current<BLAST_ORDERS>(arg0, 1);
        assert!(0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::blast_treasury::is_guarded(arg3), 17);
        let v0 = PackageWitness{dummy_field: false};
        0xb4c52669d7a07ce26d8fc91ba577b0a05f1f3d0cb9b1ba230c6419fb7ddd55fd::package_admin::clear_pause_bits<BLAST_ORDERS, PackageWitness>(arg2, arg1, v0, arg0, arg4);
    }

    // decompiled from Move bytecode v7
}

