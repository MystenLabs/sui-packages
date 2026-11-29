module 0xbf92ca82120c27e70396f52568ba053d5823eaf5e62cb88640cce93a14de738b::fee_router {
    struct BucketSettledEvent has copy, drop {
        token: 0x1::type_name::TypeName,
        bucket: u8,
        amount: u64,
        destination_id: 0x2::object::ID,
    }

    public fun settle_vesca<T0>(arg0: &mut 0xb0dde49e23c3cba80037bbc207242ce7d05bfadf1afbedd031f3f7ad0daf0d38::admin::Version, arg1: &0xbf92ca82120c27e70396f52568ba053d5823eaf5e62cb88640cce93a14de738b::rewards_admin::Version, arg2: &mut 0xbf92ca82120c27e70396f52568ba053d5823eaf5e62cb88640cce93a14de738b::revenue_share::RevenueVault, arg3: &0xbf92ca82120c27e70396f52568ba053d5823eaf5e62cb88640cce93a14de738b::vesca_booster::VeScaBindingRegistry) {
        0xb0dde49e23c3cba80037bbc207242ce7d05bfadf1afbedd031f3f7ad0daf0d38::admin::assert_version(arg0);
        0xbf92ca82120c27e70396f52568ba053d5823eaf5e62cb88640cce93a14de738b::rewards_admin::version_check(arg1);
        0xe4fa28cedf42b2af600f3ff2f7006ed146838d8c8b4372d8d8e3247157df0ee::core_admin::assert_revenue_destination(arg0, 0x2::object::id<0xbf92ca82120c27e70396f52568ba053d5823eaf5e62cb88640cce93a14de738b::revenue_share::RevenueVault>(arg2), 0x2::object::id<0xbf92ca82120c27e70396f52568ba053d5823eaf5e62cb88640cce93a14de738b::vesca_booster::VeScaBindingRegistry>(arg3));
        let v0 = 0xe4fa28cedf42b2af600f3ff2f7006ed146838d8c8b4372d8d8e3247157df0ee::core_admin::take_vesca_bucket<T0>(arg0, 0xbf92ca82120c27e70396f52568ba053d5823eaf5e62cb88640cce93a14de738b::revenue_share::bucket_cap(arg2));
        let v1 = 0x2::balance::value<T0>(&v0);
        assert!(v1 > 0, 2401);
        let v2 = 0xbf92ca82120c27e70396f52568ba053d5823eaf5e62cb88640cce93a14de738b::revenue_share::deposit<T0>(arg0, arg1, arg2, arg3, v0);
        let v3 = v1 - 0x2::balance::value<T0>(&v2);
        0xe4fa28cedf42b2af600f3ff2f7006ed146838d8c8b4372d8d8e3247157df0ee::core_admin::return_vesca_bucket<T0>(arg0, 0xbf92ca82120c27e70396f52568ba053d5823eaf5e62cb88640cce93a14de738b::revenue_share::bucket_cap(arg2), v2);
        if (v3 > 0) {
            let v4 = BucketSettledEvent{
                token          : 0x1::type_name::with_defining_ids<T0>(),
                bucket         : 0xe4fa28cedf42b2af600f3ff2f7006ed146838d8c8b4372d8d8e3247157df0ee::core_admin::bucket_vesca(),
                amount         : v3,
                destination_id : 0x2::object::id<0xbf92ca82120c27e70396f52568ba053d5823eaf5e62cb88640cce93a14de738b::revenue_share::RevenueVault>(arg2),
            };
            0x2::event::emit<BucketSettledEvent>(v4);
        };
    }

    // decompiled from Move bytecode v7
}

