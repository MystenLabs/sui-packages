module 0x2342d4faec70a3a511f6fa3ad5580a3e597ff22fe35a9efb8c37d8ebc2d6cbc4::fee_router {
    struct BucketSettledEvent has copy, drop {
        token: 0x1::type_name::TypeName,
        bucket: u8,
        amount: u64,
        destination_id: 0x2::object::ID,
    }

    public fun settle_vesca<T0>(arg0: &mut 0x9c5f6ce4bd9315bee9da19e6ecc9e333fe85de1f4814dffcc6eda4ba7afbd928::admin::Version, arg1: &0x2342d4faec70a3a511f6fa3ad5580a3e597ff22fe35a9efb8c37d8ebc2d6cbc4::rewards_admin::Version, arg2: &mut 0x2342d4faec70a3a511f6fa3ad5580a3e597ff22fe35a9efb8c37d8ebc2d6cbc4::revenue_share::RevenueVault, arg3: &0x2342d4faec70a3a511f6fa3ad5580a3e597ff22fe35a9efb8c37d8ebc2d6cbc4::vesca_booster::VeScaBindingRegistry) {
        0x9c5f6ce4bd9315bee9da19e6ecc9e333fe85de1f4814dffcc6eda4ba7afbd928::admin::assert_version(arg0);
        0x2342d4faec70a3a511f6fa3ad5580a3e597ff22fe35a9efb8c37d8ebc2d6cbc4::rewards_admin::version_check(arg1);
        0x888b1ad4f82584b87f84be109fac07a5453941de9818fd5105d4cc9ce052fc6::core_admin::assert_revenue_destination(arg0, 0x2::object::id<0x2342d4faec70a3a511f6fa3ad5580a3e597ff22fe35a9efb8c37d8ebc2d6cbc4::revenue_share::RevenueVault>(arg2), 0x2::object::id<0x2342d4faec70a3a511f6fa3ad5580a3e597ff22fe35a9efb8c37d8ebc2d6cbc4::vesca_booster::VeScaBindingRegistry>(arg3));
        let v0 = 0x888b1ad4f82584b87f84be109fac07a5453941de9818fd5105d4cc9ce052fc6::core_admin::take_vesca_bucket<T0>(arg0, 0x2342d4faec70a3a511f6fa3ad5580a3e597ff22fe35a9efb8c37d8ebc2d6cbc4::revenue_share::bucket_cap(arg2));
        let v1 = 0x2::balance::value<T0>(&v0);
        assert!(v1 > 0, 2401);
        let v2 = 0x2342d4faec70a3a511f6fa3ad5580a3e597ff22fe35a9efb8c37d8ebc2d6cbc4::revenue_share::deposit<T0>(arg0, arg1, arg2, arg3, v0);
        let v3 = v1 - 0x2::balance::value<T0>(&v2);
        0x888b1ad4f82584b87f84be109fac07a5453941de9818fd5105d4cc9ce052fc6::core_admin::return_vesca_bucket<T0>(arg0, 0x2342d4faec70a3a511f6fa3ad5580a3e597ff22fe35a9efb8c37d8ebc2d6cbc4::revenue_share::bucket_cap(arg2), v2);
        if (v3 > 0) {
            let v4 = BucketSettledEvent{
                token          : 0x1::type_name::with_defining_ids<T0>(),
                bucket         : 0x888b1ad4f82584b87f84be109fac07a5453941de9818fd5105d4cc9ce052fc6::core_admin::bucket_vesca(),
                amount         : v3,
                destination_id : 0x2::object::id<0x2342d4faec70a3a511f6fa3ad5580a3e597ff22fe35a9efb8c37d8ebc2d6cbc4::revenue_share::RevenueVault>(arg2),
            };
            0x2::event::emit<BucketSettledEvent>(v4);
        };
    }

    // decompiled from Move bytecode v7
}

