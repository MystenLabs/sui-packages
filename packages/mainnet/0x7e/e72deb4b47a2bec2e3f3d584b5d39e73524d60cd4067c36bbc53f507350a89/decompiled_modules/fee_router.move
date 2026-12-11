module 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::fee_router {
    struct BucketSettledEvent has copy, drop {
        token: 0x1::type_name::TypeName,
        bucket: u8,
        amount: u64,
        destination_id: 0x2::object::ID,
    }

    public fun settle_vesca<T0>(arg0: &mut 0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::admin::Version, arg1: &0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::rewards_admin::Version, arg2: &mut 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::revenue_share::RevenueVault, arg3: &0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VeScaBindingRegistry) {
        0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::admin::assert_version(arg0);
        0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::rewards_admin::version_check(arg1);
        0x3f2639b1158168915808765c5f4d42438d20682d846911093e9ceefb37d542bc::core_admin::assert_revenue_destination(arg0, 0x2::object::id<0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::revenue_share::RevenueVault>(arg2), 0x2::object::id<0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::vesca_booster::VeScaBindingRegistry>(arg3));
        let v0 = 0x3f2639b1158168915808765c5f4d42438d20682d846911093e9ceefb37d542bc::core_admin::take_vesca_bucket<T0>(arg0, 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::revenue_share::bucket_cap(arg2));
        let v1 = 0x2::balance::value<T0>(&v0);
        assert!(v1 > 0, 2401);
        let v2 = 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::revenue_share::deposit<T0>(arg0, arg1, arg2, arg3, v0);
        let v3 = v1 - 0x2::balance::value<T0>(&v2);
        0x3f2639b1158168915808765c5f4d42438d20682d846911093e9ceefb37d542bc::core_admin::return_vesca_bucket<T0>(arg0, 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::revenue_share::bucket_cap(arg2), v2);
        if (v3 > 0) {
            let v4 = BucketSettledEvent{
                token          : 0x1::type_name::with_defining_ids<T0>(),
                bucket         : 0x3f2639b1158168915808765c5f4d42438d20682d846911093e9ceefb37d542bc::core_admin::bucket_vesca(),
                amount         : v3,
                destination_id : 0x2::object::id<0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::revenue_share::RevenueVault>(arg2),
            };
            0x2::event::emit<BucketSettledEvent>(v4);
        };
    }

    // decompiled from Move bytecode v7
}

