module 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::charge_settings {
    struct SettingsKey has copy, drop, store {
        dummy_field: bool,
    }

    struct ChargeSettings has copy, drop, store {
        fee_per_tx_micro: u64,
        fee_bps: u64,
        platform_share_bps: u64,
        hold_ttl_ms: u64,
        first_hold_micro: u64,
        max_hold_per_station_micro: u64,
        max_stations_per_payer: u64,
        default_daily_limit: u64,
        deposit_cap: 0x1::option::Option<u64>,
        pool_deposit_cap: 0x1::option::Option<u64>,
    }

    struct ChargeSettingsSet has copy, drop {
        settings: ChargeSettings,
    }

    public fun default_daily_limit(arg0: &ChargeSettings) : u64 {
        arg0.default_daily_limit
    }

    public fun defaults() : ChargeSettings {
        ChargeSettings{
            fee_per_tx_micro           : 0,
            fee_bps                    : 0,
            platform_share_bps         : 0,
            hold_ttl_ms                : 86400000,
            first_hold_micro           : 50000,
            max_hold_per_station_micro : 2000000,
            max_stations_per_payer     : 3,
            default_daily_limit        : 0,
            deposit_cap                : 0x1::option::none<u64>(),
            pool_deposit_cap           : 0x1::option::none<u64>(),
        }
    }

    public fun deposit_cap(arg0: &ChargeSettings) : 0x1::option::Option<u64> {
        arg0.deposit_cap
    }

    public fun fee_bps(arg0: &ChargeSettings) : u64 {
        arg0.fee_bps
    }

    public fun fee_of(arg0: &ChargeSettings, arg1: u64, arg2: u64, arg3: u64) : u64 {
        let v0 = (arg1 as u128) * (0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::to_units(arg0.fee_per_tx_micro, arg3) as u128) + ((arg2 as u128) * (arg0.fee_bps as u128) + ((10000 - 1) as u128)) / (10000 as u128);
        assert!(v0 <= 18446744073709551615, 1);
        (v0 as u64)
    }

    public fun fee_per_tx_micro(arg0: &ChargeSettings) : u64 {
        arg0.fee_per_tx_micro
    }

    public fun first_hold_micro(arg0: &ChargeSettings) : u64 {
        arg0.first_hold_micro
    }

    public fun get(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig) : ChargeSettings {
        let v0 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::uid(arg0);
        let v1 = SettingsKey{dummy_field: false};
        if (0x2::dynamic_field::exists<SettingsKey>(v0, v1)) {
            let v3 = SettingsKey{dummy_field: false};
            *0x2::dynamic_field::borrow<SettingsKey, ChargeSettings>(v0, v3)
        } else {
            defaults()
        }
    }

    public fun hold_ttl_ms(arg0: &ChargeSettings) : u64 {
        arg0.hold_ttl_ms
    }

    public fun max_fee_bps() : u64 {
        500
    }

    public fun max_fee_per_tx_micro() : u64 {
        20000
    }

    public fun max_hold_per_station_cap() : u64 {
        25000000
    }

    public fun max_hold_per_station_micro(arg0: &ChargeSettings) : u64 {
        arg0.max_hold_per_station_micro
    }

    public fun max_hold_ttl_ms() : u64 {
        604800000
    }

    public fun max_platform_share_bps() : u64 {
        1000
    }

    public fun max_stations_cap() : u64 {
        8
    }

    public fun max_stations_per_payer(arg0: &ChargeSettings) : u64 {
        arg0.max_stations_per_payer
    }

    public fun min_hold_ttl_ms() : u64 {
        600000
    }

    public fun platform_cut_of(arg0: &ChargeSettings, arg1: u64) : u64 {
        (((arg1 as u128) * (arg0.platform_share_bps as u128) / (10000 as u128)) as u64)
    }

    public fun platform_share_bps(arg0: &ChargeSettings) : u64 {
        arg0.platform_share_bps
    }

    public fun pool_deposit_cap(arg0: &ChargeSettings) : 0x1::option::Option<u64> {
        arg0.pool_deposit_cap
    }

    public(friend) entry fun set_default_daily_limit(arg0: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg2: u64) {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check(arg0);
        let v0 = get(arg0);
        v0.default_daily_limit = arg2;
        store(arg0, v0);
    }

    public(friend) entry fun set_deposit_cap(arg0: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg2: 0x1::option::Option<u64>) {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check(arg0);
        let v0 = get(arg0);
        v0.deposit_cap = arg2;
        store(arg0, v0);
    }

    public(friend) entry fun set_fees(arg0: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg2: u64, arg3: u64, arg4: u64) {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check(arg0);
        let v0 = if (arg2 <= 20000) {
            if (arg3 <= 500) {
                arg4 <= 1000
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 1);
        let v1 = get(arg0);
        v1.fee_per_tx_micro = arg2;
        v1.fee_bps = arg3;
        v1.platform_share_bps = arg4;
        store(arg0, v1);
    }

    public(friend) entry fun set_holds(arg0: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg2: u64, arg3: u64, arg4: u64, arg5: u64) {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check(arg0);
        assert!(arg2 >= 600000 && arg2 <= 604800000, 3);
        assert!(arg4 <= 25000000, 1);
        assert!(arg3 > 0 && arg3 <= arg4, 2);
        assert!(arg5 >= 1 && arg5 <= 8, 4);
        let v0 = get(arg0);
        v0.hold_ttl_ms = arg2;
        v0.first_hold_micro = arg3;
        v0.max_hold_per_station_micro = arg4;
        v0.max_stations_per_payer = arg5;
        store(arg0, v0);
    }

    public(friend) entry fun set_pool_deposit_cap(arg0: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg2: 0x1::option::Option<u64>) {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check(arg0);
        let v0 = get(arg0);
        v0.pool_deposit_cap = arg2;
        store(arg0, v0);
    }

    fun store(arg0: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: ChargeSettings) {
        let v0 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::uid_mut(arg0);
        let v1 = SettingsKey{dummy_field: false};
        if (0x2::dynamic_field::exists<SettingsKey>(v0, v1)) {
            let v2 = SettingsKey{dummy_field: false};
            *0x2::dynamic_field::borrow_mut<SettingsKey, ChargeSettings>(v0, v2) = arg1;
        } else {
            let v3 = SettingsKey{dummy_field: false};
            0x2::dynamic_field::add<SettingsKey, ChargeSettings>(v0, v3, arg1);
        };
        let v4 = ChargeSettingsSet{settings: arg1};
        0x2::event::emit_authenticated<ChargeSettingsSet>(v4);
    }

    // decompiled from Move bytecode v7
}

