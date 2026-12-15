module 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_rate {
    struct GasRatePolicyKey<phantom T0> has copy, drop, store {
        dummy_field: bool,
    }

    struct GasRatePolicy has copy, drop, store {
        min_rate_units: u64,
        max_rate_units: u64,
        per_mist: u64,
        max_drift_bps_per_hour: u64,
        max_age_ms: u64,
        buffer_bps: u64,
        rate_poster: address,
    }

    struct GasRateValueKey<phantom T0> has copy, drop, store {
        dummy_field: bool,
    }

    struct GasRateValue has copy, drop, store {
        units: u64,
        updated_ms: u64,
    }

    struct GasRateDriftKey<phantom T0> has copy, drop, store {
        dummy_field: bool,
    }

    struct GasRateDrift has copy, drop, store {
        bucket_bps_ms: u128,
    }

    struct GasRatePolicySet has copy, drop {
        coin: 0x1::type_name::TypeName,
        min_rate_units: u64,
        max_rate_units: u64,
        per_mist: u64,
        max_drift_bps_per_hour: u64,
        max_age_ms: u64,
        buffer_bps: u64,
        rate_poster: address,
    }

    struct GasRatePosted has copy, drop {
        coin: 0x1::type_name::TypeName,
        units: u64,
        updated_ms: u64,
        poster: address,
        admin_reset: bool,
    }

    public fun bounds() : (u64, u64, u64, u64) {
        (60000, 1800000, 500, 5000)
    }

    public fun has_policy<T0>(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool) : bool {
        let v0 = GasRatePolicyKey<T0>{dummy_field: false};
        0x2::dynamic_field::exists<GasRatePolicyKey<T0>>(0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::uid(arg0), v0)
    }

    public fun has_rate<T0>(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool) : bool {
        let v0 = GasRateValueKey<T0>{dummy_field: false};
        0x2::dynamic_field::exists<GasRateValueKey<T0>>(0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::uid(arg0), v0)
    }

    public fun is_fresh<T0>(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: &0x2::clock::Clock) : bool {
        let v0 = 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::uid(arg0);
        let v1 = GasRatePolicyKey<T0>{dummy_field: false};
        let v2 = if (!0x2::dynamic_field::exists<GasRatePolicyKey<T0>>(v0, v1)) {
            true
        } else {
            let v3 = GasRateValueKey<T0>{dummy_field: false};
            !0x2::dynamic_field::exists<GasRateValueKey<T0>>(v0, v3)
        };
        if (v2) {
            return false
        };
        let v4 = GasRatePolicyKey<T0>{dummy_field: false};
        let v5 = 0x2::dynamic_field::borrow<GasRatePolicyKey<T0>, GasRatePolicy>(v0, v4);
        let v6 = GasRateValueKey<T0>{dummy_field: false};
        let v7 = 0x2::dynamic_field::borrow<GasRateValueKey<T0>, GasRateValue>(v0, v6);
        let v8 = 0x2::clock::timestamp_ms(arg1);
        if (v8 >= v7.updated_ms) {
            if (v8 - v7.updated_ms <= v5.max_age_ms) {
                if (v7.units >= v5.min_rate_units) {
                    v7.units <= v5.max_rate_units
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        }
    }

    public fun max_gas_owed<T0>(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: u64, arg2: &0x2::clock::Clock) : u64 {
        let v0 = 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::uid(arg0);
        let v1 = GasRatePolicyKey<T0>{dummy_field: false};
        let v2 = if (0x2::dynamic_field::exists<GasRatePolicyKey<T0>>(v0, v1)) {
            let v3 = GasRateValueKey<T0>{dummy_field: false};
            0x2::dynamic_field::exists<GasRateValueKey<T0>>(v0, v3)
        } else {
            false
        };
        assert!(v2, 5);
        let v4 = GasRatePolicyKey<T0>{dummy_field: false};
        let v5 = 0x2::dynamic_field::borrow<GasRatePolicyKey<T0>, GasRatePolicy>(v0, v4);
        let v6 = GasRateValueKey<T0>{dummy_field: false};
        let v7 = 0x2::dynamic_field::borrow<GasRateValueKey<T0>, GasRateValue>(v0, v6);
        let v8 = 0x2::clock::timestamp_ms(arg2);
        assert!(v8 >= v7.updated_ms && v8 - v7.updated_ms <= v5.max_age_ms, 9);
        assert!(v7.units >= v5.min_rate_units && v7.units <= v5.max_rate_units, 6);
        if (arg1 == 0) {
            return 0
        };
        let v9 = (v5.per_mist as u256) * (10000 as u256);
        let v10 = ((arg1 as u256) * (v7.units as u256) * ((10000 + v5.buffer_bps) as u256) + v9 - 1) / v9;
        assert!(v10 <= (18446744073709551615 as u256), 10);
        (v10 as u64)
    }

    fun min_u128(arg0: u128, arg1: u128) : u128 {
        if (arg0 < arg1) {
            arg0
        } else {
            arg1
        }
    }

    public fun policy<T0>(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool) : GasRatePolicy {
        let v0 = 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::uid(arg0);
        let v1 = GasRatePolicyKey<T0>{dummy_field: false};
        assert!(0x2::dynamic_field::exists<GasRatePolicyKey<T0>>(v0, v1), 4);
        let v2 = GasRatePolicyKey<T0>{dummy_field: false};
        *0x2::dynamic_field::borrow<GasRatePolicyKey<T0>, GasRatePolicy>(v0, v2)
    }

    public fun policy_buffer_bps(arg0: &GasRatePolicy) : u64 {
        arg0.buffer_bps
    }

    public fun policy_max_age_ms(arg0: &GasRatePolicy) : u64 {
        arg0.max_age_ms
    }

    public fun policy_max_drift_bps_per_hour(arg0: &GasRatePolicy) : u64 {
        arg0.max_drift_bps_per_hour
    }

    public fun policy_max_rate_units(arg0: &GasRatePolicy) : u64 {
        arg0.max_rate_units
    }

    public fun policy_min_rate_units(arg0: &GasRatePolicy) : u64 {
        arg0.min_rate_units
    }

    public fun policy_per_mist(arg0: &GasRatePolicy) : u64 {
        arg0.per_mist
    }

    public fun policy_rate_poster(arg0: &GasRatePolicy) : address {
        arg0.rate_poster
    }

    public(friend) entry fun post_rate<T0>(arg0: &mut 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: u64, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) {
        let v0 = 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::uid_mut(arg0);
        let v1 = GasRatePolicyKey<T0>{dummy_field: false};
        assert!(0x2::dynamic_field::exists<GasRatePolicyKey<T0>>(v0, v1), 4);
        let v2 = GasRatePolicyKey<T0>{dummy_field: false};
        let v3 = *0x2::dynamic_field::borrow<GasRatePolicyKey<T0>, GasRatePolicy>(v0, v2);
        assert!(0x2::tx_context::sender(arg3) == v3.rate_poster, 3);
        assert!(arg1 >= v3.min_rate_units && arg1 <= v3.max_rate_units, 6);
        let v4 = 0x2::clock::timestamp_ms(arg2);
        let v5 = GasRateValueKey<T0>{dummy_field: false};
        let v6 = if (0x2::dynamic_field::exists<GasRateValueKey<T0>>(v0, v5)) {
            let v7 = GasRateValueKey<T0>{dummy_field: false};
            let v8 = *0x2::dynamic_field::borrow<GasRateValueKey<T0>, GasRateValue>(v0, v7);
            assert!(v4 >= v8.updated_ms, 7);
            let v9 = v4 - v8.updated_ms;
            let v10 = (v3.max_drift_bps_per_hour as u128) * (3600000 as u128);
            let v11 = if (v9 > 3600000) {
                (3600000 as u128)
            } else {
                (v9 as u128)
            };
            let v12 = GasRateDriftKey<T0>{dummy_field: false};
            let v13 = if (0x2::dynamic_field::exists<GasRateDriftKey<T0>>(v0, v12)) {
                let v14 = GasRateDriftKey<T0>{dummy_field: false};
                0x2::dynamic_field::borrow<GasRateDriftKey<T0>, GasRateDrift>(v0, v14).bucket_bps_ms
            } else {
                0
            };
            let v15 = min_u128(min_u128(v13, v10) + (v3.max_drift_bps_per_hour as u128) * v11, v10);
            let v16 = if (arg1 >= v8.units) {
                ((arg1 - v8.units) as u128)
            } else {
                ((v8.units - arg1) as u128)
            };
            let v17 = if (v16 == 0) {
                0
            } else {
                let v18 = (v8.units as u128);
                (v16 * (10000 as u128) * (3600000 as u128) + v18 - 1) / v18
            };
            assert!(v17 <= v15, 8);
            v15 - v17
        } else {
            0
        };
        let v19 = GasRateValue{
            units      : arg1,
            updated_ms : v4,
        };
        put_value<T0>(v0, v19);
        let v20 = GasRateDrift{bucket_bps_ms: v6};
        put_drift<T0>(v0, v20);
        let v21 = GasRatePosted{
            coin        : 0x1::type_name::with_defining_ids<T0>(),
            units       : arg1,
            updated_ms  : v4,
            poster      : 0x2::tx_context::sender(arg3),
            admin_reset : false,
        };
        0x2::event::emit_authenticated<GasRatePosted>(v21);
    }

    fun put_drift<T0>(arg0: &mut 0x2::object::UID, arg1: GasRateDrift) {
        let v0 = GasRateDriftKey<T0>{dummy_field: false};
        if (0x2::dynamic_field::exists<GasRateDriftKey<T0>>(arg0, v0)) {
            let v1 = GasRateDriftKey<T0>{dummy_field: false};
            *0x2::dynamic_field::borrow_mut<GasRateDriftKey<T0>, GasRateDrift>(arg0, v1) = arg1;
        } else {
            let v2 = GasRateDriftKey<T0>{dummy_field: false};
            0x2::dynamic_field::add<GasRateDriftKey<T0>, GasRateDrift>(arg0, v2, arg1);
        };
    }

    fun put_value<T0>(arg0: &mut 0x2::object::UID, arg1: GasRateValue) {
        let v0 = GasRateValueKey<T0>{dummy_field: false};
        if (0x2::dynamic_field::exists<GasRateValueKey<T0>>(arg0, v0)) {
            let v1 = GasRateValueKey<T0>{dummy_field: false};
            *0x2::dynamic_field::borrow_mut<GasRateValueKey<T0>, GasRateValue>(arg0, v1) = arg1;
        } else {
            let v2 = GasRateValueKey<T0>{dummy_field: false};
            0x2::dynamic_field::add<GasRateValueKey<T0>, GasRateValue>(arg0, v2, arg1);
        };
    }

    public fun rate<T0>(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool) : GasRateValue {
        let v0 = 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::uid(arg0);
        let v1 = GasRateValueKey<T0>{dummy_field: false};
        assert!(0x2::dynamic_field::exists<GasRateValueKey<T0>>(v0, v1), 5);
        let v2 = GasRateValueKey<T0>{dummy_field: false};
        *0x2::dynamic_field::borrow<GasRateValueKey<T0>, GasRateValue>(v0, v2)
    }

    public(friend) entry fun set_policy<T0>(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg1: &mut 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: address) {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        assert!(v0 != 0x1::type_name::with_defining_ids<0x2::sui::SUI>(), 1);
        let v1 = if (arg2 > 0) {
            if (arg3 >= arg2) {
                if (arg4 > 0) {
                    if (arg5 > 0) {
                        if (arg5 <= 5000) {
                            if (arg6 >= 60000) {
                                if (arg6 <= 1800000) {
                                    if (arg7 <= 500) {
                                        arg8 != @0x0
                                    } else {
                                        false
                                    }
                                } else {
                                    false
                                }
                            } else {
                                false
                            }
                        } else {
                            false
                        }
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 2);
        let v2 = 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::uid_mut(arg1);
        let v3 = GasRatePolicy{
            min_rate_units         : arg2,
            max_rate_units         : arg3,
            per_mist               : arg4,
            max_drift_bps_per_hour : arg5,
            max_age_ms             : arg6,
            buffer_bps             : arg7,
            rate_poster            : arg8,
        };
        let v4 = false;
        let v5 = GasRatePolicyKey<T0>{dummy_field: false};
        if (0x2::dynamic_field::exists<GasRatePolicyKey<T0>>(v2, v5)) {
            let v6 = GasRatePolicyKey<T0>{dummy_field: false};
            let v7 = 0x2::dynamic_field::borrow_mut<GasRatePolicyKey<T0>, GasRatePolicy>(v2, v6);
            v4 = v7.per_mist != arg4;
            *v7 = v3;
        } else {
            let v8 = GasRatePolicyKey<T0>{dummy_field: false};
            0x2::dynamic_field::add<GasRatePolicyKey<T0>, GasRatePolicy>(v2, v8, v3);
        };
        if (v4) {
            let v9 = GasRateValueKey<T0>{dummy_field: false};
            if (0x2::dynamic_field::exists<GasRateValueKey<T0>>(v2, v9)) {
                let v10 = GasRateValueKey<T0>{dummy_field: false};
                0x2::dynamic_field::remove<GasRateValueKey<T0>, GasRateValue>(v2, v10);
            };
            let v11 = GasRateDriftKey<T0>{dummy_field: false};
            if (0x2::dynamic_field::exists<GasRateDriftKey<T0>>(v2, v11)) {
                let v12 = GasRateDriftKey<T0>{dummy_field: false};
                0x2::dynamic_field::remove<GasRateDriftKey<T0>, GasRateDrift>(v2, v12);
            };
        } else {
            let v13 = (arg5 as u128) * (3600000 as u128);
            let v14 = GasRateDriftKey<T0>{dummy_field: false};
            if (0x2::dynamic_field::exists<GasRateDriftKey<T0>>(v2, v14)) {
                let v15 = GasRateDriftKey<T0>{dummy_field: false};
                let v16 = 0x2::dynamic_field::borrow_mut<GasRateDriftKey<T0>, GasRateDrift>(v2, v15);
                if (v16.bucket_bps_ms > v13) {
                    v16.bucket_bps_ms = v13;
                };
            };
        };
        let v17 = GasRatePolicySet{
            coin                   : v0,
            min_rate_units         : arg2,
            max_rate_units         : arg3,
            per_mist               : arg4,
            max_drift_bps_per_hour : arg5,
            max_age_ms             : arg6,
            buffer_bps             : arg7,
            rate_poster            : arg8,
        };
        0x2::event::emit_authenticated<GasRatePolicySet>(v17);
    }

    public(friend) entry fun set_rate<T0>(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg1: &mut 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg2: u64, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        let v0 = 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::uid_mut(arg1);
        let v1 = GasRatePolicyKey<T0>{dummy_field: false};
        assert!(0x2::dynamic_field::exists<GasRatePolicyKey<T0>>(v0, v1), 4);
        let v2 = GasRatePolicyKey<T0>{dummy_field: false};
        let v3 = *0x2::dynamic_field::borrow<GasRatePolicyKey<T0>, GasRatePolicy>(v0, v2);
        assert!(arg2 >= v3.min_rate_units && arg2 <= v3.max_rate_units, 6);
        let v4 = 0x2::clock::timestamp_ms(arg3);
        let v5 = GasRateValue{
            units      : arg2,
            updated_ms : v4,
        };
        put_value<T0>(v0, v5);
        let v6 = GasRateDrift{bucket_bps_ms: 0};
        put_drift<T0>(v0, v6);
        let v7 = GasRatePosted{
            coin        : 0x1::type_name::with_defining_ids<T0>(),
            units       : arg2,
            updated_ms  : v4,
            poster      : 0x2::tx_context::sender(arg4),
            admin_reset : true,
        };
        0x2::event::emit_authenticated<GasRatePosted>(v7);
    }

    public fun sui_equivalent_down<T0>(arg0: &0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::GasPool, arg1: u64) : u64 {
        if (arg1 == 0) {
            return 0
        };
        let v0 = 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gas_pool::uid(arg0);
        let v1 = GasRatePolicyKey<T0>{dummy_field: false};
        let v2 = if (0x2::dynamic_field::exists<GasRatePolicyKey<T0>>(v0, v1)) {
            let v3 = GasRateValueKey<T0>{dummy_field: false};
            0x2::dynamic_field::exists<GasRateValueKey<T0>>(v0, v3)
        } else {
            false
        };
        assert!(v2, 5);
        let v4 = GasRatePolicyKey<T0>{dummy_field: false};
        let v5 = GasRateValueKey<T0>{dummy_field: false};
        let v6 = (arg1 as u256) * (0x2::dynamic_field::borrow<GasRatePolicyKey<T0>, GasRatePolicy>(v0, v4).per_mist as u256) / (0x2::dynamic_field::borrow<GasRateValueKey<T0>, GasRateValue>(v0, v5).units as u256);
        if (v6 > (18446744073709551615 as u256)) {
            (18446744073709551615 as u64)
        } else {
            (v6 as u64)
        }
    }

    public fun value_units(arg0: &GasRateValue) : u64 {
        arg0.units
    }

    public fun value_updated_ms(arg0: &GasRateValue) : u64 {
        arg0.updated_ms
    }

    // decompiled from Move bytecode v7
}

