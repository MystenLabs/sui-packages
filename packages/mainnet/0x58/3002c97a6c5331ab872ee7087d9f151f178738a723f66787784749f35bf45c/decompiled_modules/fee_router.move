module 0x583002c97a6c5331ab872ee7087d9f151f178738a723f66787784749f35bf45c::fee_router {
    struct BucketSettledEvent has copy, drop {
        token: 0x1::type_name::TypeName,
        bucket: u8,
        amount: u64,
        destination_id: 0x2::object::ID,
    }

    public fun settle_vesca<T0>(arg0: &mut 0xb1e85d680af8ec0cecdf754ba7bb897ec81d8f556e7fdef459e35e7caf402bc2::admin::Version, arg1: &0x583002c97a6c5331ab872ee7087d9f151f178738a723f66787784749f35bf45c::rewards_admin::Version, arg2: &mut 0x583002c97a6c5331ab872ee7087d9f151f178738a723f66787784749f35bf45c::revenue_share::RevenueVault, arg3: &0x583002c97a6c5331ab872ee7087d9f151f178738a723f66787784749f35bf45c::vesca_booster::VeScaBindingRegistry) {
        0xb1e85d680af8ec0cecdf754ba7bb897ec81d8f556e7fdef459e35e7caf402bc2::admin::assert_version(arg0);
        0x583002c97a6c5331ab872ee7087d9f151f178738a723f66787784749f35bf45c::rewards_admin::version_check(arg1);
        0xdd2794f696b4ee8616b8787c1ed2ef1d42c0efde912dc30cbae8a90fa25fc50a::core_admin::assert_revenue_destination(arg0, 0x2::object::id<0x583002c97a6c5331ab872ee7087d9f151f178738a723f66787784749f35bf45c::revenue_share::RevenueVault>(arg2), 0x2::object::id<0x583002c97a6c5331ab872ee7087d9f151f178738a723f66787784749f35bf45c::vesca_booster::VeScaBindingRegistry>(arg3));
        let v0 = 0xdd2794f696b4ee8616b8787c1ed2ef1d42c0efde912dc30cbae8a90fa25fc50a::core_admin::take_vesca_bucket<T0>(arg0, 0x583002c97a6c5331ab872ee7087d9f151f178738a723f66787784749f35bf45c::revenue_share::bucket_cap(arg2));
        let v1 = 0x2::balance::value<T0>(&v0);
        assert!(v1 > 0, 2401);
        let v2 = 0x583002c97a6c5331ab872ee7087d9f151f178738a723f66787784749f35bf45c::revenue_share::deposit<T0>(arg0, arg1, arg2, arg3, v0);
        let v3 = v1 - 0x2::balance::value<T0>(&v2);
        0xdd2794f696b4ee8616b8787c1ed2ef1d42c0efde912dc30cbae8a90fa25fc50a::core_admin::return_vesca_bucket<T0>(arg0, 0x583002c97a6c5331ab872ee7087d9f151f178738a723f66787784749f35bf45c::revenue_share::bucket_cap(arg2), v2);
        if (v3 > 0) {
            let v4 = BucketSettledEvent{
                token          : 0x1::type_name::with_defining_ids<T0>(),
                bucket         : 0xdd2794f696b4ee8616b8787c1ed2ef1d42c0efde912dc30cbae8a90fa25fc50a::core_admin::bucket_vesca(),
                amount         : v3,
                destination_id : 0x2::object::id<0x583002c97a6c5331ab872ee7087d9f151f178738a723f66787784749f35bf45c::revenue_share::RevenueVault>(arg2),
            };
            0x2::event::emit<BucketSettledEvent>(v4);
        };
    }

    // decompiled from Move bytecode v7
}

