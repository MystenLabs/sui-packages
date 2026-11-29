module 0x1fb5a813ed0faf96c034ef0969a68c792f39aa1e844a045d255f8039fceca67f::fee_router {
    struct BucketSettledEvent has copy, drop {
        token: 0x1::type_name::TypeName,
        bucket: u8,
        amount: u64,
        destination_id: 0x2::object::ID,
    }

    public fun settle_vesca<T0>(arg0: &mut 0xb0dde49e23c3cba80037bbc207242ce7d05bfadf1afbedd031f3f7ad0daf0d38::admin::Version, arg1: &0x1fb5a813ed0faf96c034ef0969a68c792f39aa1e844a045d255f8039fceca67f::rewards_admin::Version, arg2: &mut 0x1fb5a813ed0faf96c034ef0969a68c792f39aa1e844a045d255f8039fceca67f::revenue_share::RevenueVault, arg3: &0x1fb5a813ed0faf96c034ef0969a68c792f39aa1e844a045d255f8039fceca67f::vesca_booster::VeScaBindingRegistry) {
        0xb0dde49e23c3cba80037bbc207242ce7d05bfadf1afbedd031f3f7ad0daf0d38::admin::assert_version(arg0);
        0x1fb5a813ed0faf96c034ef0969a68c792f39aa1e844a045d255f8039fceca67f::rewards_admin::version_check(arg1);
        0xa2a3410090a4eaaac4ef1e1983723f8acbe527b63c61db195d8d45190eecc05b::core_admin::assert_revenue_destination(arg0, 0x2::object::id<0x1fb5a813ed0faf96c034ef0969a68c792f39aa1e844a045d255f8039fceca67f::revenue_share::RevenueVault>(arg2), 0x2::object::id<0x1fb5a813ed0faf96c034ef0969a68c792f39aa1e844a045d255f8039fceca67f::vesca_booster::VeScaBindingRegistry>(arg3));
        let v0 = 0xa2a3410090a4eaaac4ef1e1983723f8acbe527b63c61db195d8d45190eecc05b::core_admin::take_vesca_bucket<T0>(arg0, 0x1fb5a813ed0faf96c034ef0969a68c792f39aa1e844a045d255f8039fceca67f::revenue_share::bucket_cap(arg2));
        let v1 = 0x2::balance::value<T0>(&v0);
        assert!(v1 > 0, 2401);
        let v2 = 0x1fb5a813ed0faf96c034ef0969a68c792f39aa1e844a045d255f8039fceca67f::revenue_share::deposit<T0>(arg0, arg1, arg2, arg3, v0);
        let v3 = v1 - 0x2::balance::value<T0>(&v2);
        0xa2a3410090a4eaaac4ef1e1983723f8acbe527b63c61db195d8d45190eecc05b::core_admin::return_vesca_bucket<T0>(arg0, 0x1fb5a813ed0faf96c034ef0969a68c792f39aa1e844a045d255f8039fceca67f::revenue_share::bucket_cap(arg2), v2);
        if (v3 > 0) {
            let v4 = BucketSettledEvent{
                token          : 0x1::type_name::with_defining_ids<T0>(),
                bucket         : 0xa2a3410090a4eaaac4ef1e1983723f8acbe527b63c61db195d8d45190eecc05b::core_admin::bucket_vesca(),
                amount         : v3,
                destination_id : 0x2::object::id<0x1fb5a813ed0faf96c034ef0969a68c792f39aa1e844a045d255f8039fceca67f::revenue_share::RevenueVault>(arg2),
            };
            0x2::event::emit<BucketSettledEvent>(v4);
        };
    }

    // decompiled from Move bytecode v7
}

