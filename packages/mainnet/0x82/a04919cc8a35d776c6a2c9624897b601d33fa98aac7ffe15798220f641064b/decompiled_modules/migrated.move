module 0x560ef01d3aa09775010939355ac532ef691e55f52efa2c2e680fccf601b73082::migrated {
    public(friend) fun launch_id<T0, T1>(arg0: &0xe99278bb86aa754d9a0496b2842d0fb9ac14a7ddec075d472baa069671efdecd::vault::Vault<T0, T1>, arg1: 0x2::object::ID) : 0x2::object::ID {
        assert!(0xe99278bb86aa754d9a0496b2842d0fb9ac14a7ddec075d472baa069671efdecd::vault::pool_id<T0, T1>(arg0) == arg1, 0);
        verified_launch_id(0x2::bcs::to_bytes<0xe99278bb86aa754d9a0496b2842d0fb9ac14a7ddec075d472baa069671efdecd::vault::Vault<T0, T1>>(arg0), 0x2::object::id_address<0xe99278bb86aa754d9a0496b2842d0fb9ac14a7ddec075d472baa069671efdecd::vault::Vault<T0, T1>>(arg0))
    }

    fun verified_launch_id(arg0: vector<u8>, arg1: address) : 0x2::object::ID {
        let v0 = 0x2::bcs::new(arg0);
        assert!(0x2::bcs::peel_address(&mut v0) == arg1, 0);
        assert!(0x2::bcs::peel_vec_u8(&mut v0) == 0x1::ascii::into_bytes(0x1::type_name::into_string(0x1::type_name::with_original_ids<0x9c2cef371c0e80648136f7ae65378ac9476e3fdb860538d00290e6e4f975b192::blast_fun::PackageWitness>())), 0);
        0x2::object::id_from_address(0x2::bcs::peel_address(&mut v0))
    }

    // decompiled from Move bytecode v7
}

