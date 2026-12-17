module 0x3548cc77f3703e2a5ede355be462537b6ec636972bcc3faf2fd19b203444017d::fee_rate {
    struct FeeRate has key {
        id: 0x2::object::UID,
        fee: 0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::bps::Bps,
    }

    fun new(arg0: &mut 0x2::tx_context::TxContext) : FeeRate {
        FeeRate{
            id  : 0x2::object::new(arg0),
            fee : 0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::bps::new(5),
        }
    }

    public fun fee(arg0: &FeeRate) : 0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::bps::Bps {
        arg0.fee
    }

    public(friend) fun half_fee_down(arg0: 0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::bps::Bps, arg1: u64) : u64 {
        0x1::u64::mul_div(arg1, 0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::bps::value(arg0), 20000)
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        0x2::transfer::share_object<FeeRate>(new(arg0));
    }

    public fun set_fee_bps(arg0: &mut FeeRate, arg1: &0xb4c52669d7a07ce26d8fc91ba577b0a05f1f3d0cb9b1ba230c6419fb7ddd55fd::package_version::PackageVersion<0x3548cc77f3703e2a5ede355be462537b6ec636972bcc3faf2fd19b203444017d::blast_orders::BLAST_ORDERS>, arg2: &0xb4c52669d7a07ce26d8fc91ba577b0a05f1f3d0cb9b1ba230c6419fb7ddd55fd::blast_acl::AdminWitness<0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::blast_domain::FeeAdmin>, arg3: u64) {
        0xb4c52669d7a07ce26d8fc91ba577b0a05f1f3d0cb9b1ba230c6419fb7ddd55fd::package_version::assert_current<0x3548cc77f3703e2a5ede355be462537b6ec636972bcc3faf2fd19b203444017d::blast_orders::BLAST_ORDERS>(arg1, 1);
        assert!(arg3 <= 100, 8);
        let v0 = 0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::bps::value(arg0.fee);
        assert!(v0 != arg3, 9);
        arg0.fee = 0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::bps::new(arg3);
        0x3548cc77f3703e2a5ede355be462537b6ec636972bcc3faf2fd19b203444017d::events::fee_changed(v0, arg3);
    }

    // decompiled from Move bytecode v7
}

