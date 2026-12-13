module 0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::coins {
    struct AcceptedKey has copy, drop, store {
        dummy_field: bool,
    }

    struct FundsKey<phantom T0> has copy, drop, store {
        dummy_field: bool,
    }

    struct CoinInfo has copy, drop, store {
        decimals: u8,
        open: bool,
    }

    struct Accepted has store {
        coins: 0x2::vec_map::VecMap<0x1::type_name::TypeName, CoinInfo>,
    }

    struct CoinAccepted has copy, drop {
        coin: 0x1::type_name::TypeName,
        decimals: u8,
    }

    struct CoinStopped has copy, drop {
        coin: 0x1::type_name::TypeName,
    }

    public fun decimals<T0>(arg0: &0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::gate::BillingConfig) : 0x1::option::Option<u8> {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        let v1 = info_of(arg0, &v0);
        if (0x1::option::is_none<CoinInfo>(&v1)) {
            return 0x1::option::none<u8>()
        };
        let v2 = 0x1::option::destroy_some<CoinInfo>(v1);
        0x1::option::some<u8>(v2.decimals)
    }

    fun accept(arg0: &mut 0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::gate::BillingConfig, arg1: 0x1::type_name::TypeName, arg2: u8) {
        assert!(arg2 >= 6 && arg2 <= 12, 1);
        let v0 = sui_name();
        let v1 = accepted_mut(arg0);
        let v2 = 0;
        while (v2 < 0x2::vec_map::length<0x1::type_name::TypeName, CoinInfo>(&v1.coins)) {
            let (v3, v4) = 0x2::vec_map::get_entry_by_idx<0x1::type_name::TypeName, CoinInfo>(&v1.coins, v2);
            if (v4.open && *v3 != arg1) {
                assert!(*v3 != v0 && arg1 != v0, 2);
            };
            v2 = v2 + 1;
        };
        if (0x2::vec_map::contains<0x1::type_name::TypeName, CoinInfo>(&v1.coins, &arg1)) {
            let v5 = 0x2::vec_map::get_mut<0x1::type_name::TypeName, CoinInfo>(&mut v1.coins, &arg1);
            assert!(v5.decimals == arg2, 1);
            v5.open = true;
        } else {
            let v6 = CoinInfo{
                decimals : arg2,
                open     : true,
            };
            0x2::vec_map::insert<0x1::type_name::TypeName, CoinInfo>(&mut v1.coins, arg1, v6);
        };
        let v7 = CoinAccepted{
            coin     : arg1,
            decimals : arg2,
        };
        0x2::event::emit_authenticated<CoinAccepted>(v7);
    }

    public(friend) entry fun accept_coin<T0>(arg0: &mut 0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::gate::BillingConfig, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::AdminCap, arg2: &0x2::coin::CoinMetadata<T0>) {
        0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::gate::check(arg0);
        accept(arg0, 0x1::type_name::with_defining_ids<T0>(), 0x2::coin::get_decimals<T0>(arg2));
    }

    public(friend) entry fun accept_currency<T0>(arg0: &mut 0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::gate::BillingConfig, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::AdminCap, arg2: &0x2::coin_registry::Currency<T0>) {
        0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::gate::check(arg0);
        accept(arg0, 0x1::type_name::with_defining_ids<T0>(), 0x2::coin_registry::decimals<T0>(arg2));
    }

    public(friend) entry fun accept_sui(arg0: &mut 0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::gate::BillingConfig, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::AdminCap) {
        0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::gate::check(arg0);
        accept(arg0, sui_name(), 9);
    }

    fun accepted_mut(arg0: &mut 0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::gate::BillingConfig) : &mut Accepted {
        let v0 = 0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::gate::uid_mut(arg0);
        let v1 = AcceptedKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<AcceptedKey>(v0, v1)) {
            let v2 = AcceptedKey{dummy_field: false};
            let v3 = Accepted{coins: 0x2::vec_map::empty<0x1::type_name::TypeName, CoinInfo>()};
            0x2::dynamic_field::add<AcceptedKey, Accepted>(v0, v2, v3);
        };
        let v4 = AcceptedKey{dummy_field: false};
        0x2::dynamic_field::borrow_mut<AcceptedKey, Accepted>(v0, v4)
    }

    public(friend) fun assert_accepted<T0>(arg0: &0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::gate::BillingConfig) {
        assert!(is_accepted<T0>(arg0), 3);
    }

    fun fit(arg0: u128) : u64 {
        assert!(arg0 <= 18446744073709551615, 4);
        (arg0 as u64)
    }

    public(friend) fun funds<T0>(arg0: &0x2::object::UID) : u64 {
        let v0 = FundsKey<T0>{dummy_field: false};
        if (0x2::dynamic_field::exists<FundsKey<T0>>(arg0, v0)) {
            let v2 = FundsKey<T0>{dummy_field: false};
            0x2::balance::value<T0>(0x2::dynamic_field::borrow<FundsKey<T0>, 0x2::balance::Balance<T0>>(arg0, v2))
        } else {
            0
        }
    }

    fun info_of(arg0: &0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::gate::BillingConfig, arg1: &0x1::type_name::TypeName) : 0x1::option::Option<CoinInfo> {
        let v0 = 0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::gate::uid(arg0);
        let v1 = AcceptedKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<AcceptedKey>(v0, v1)) {
            return 0x1::option::none<CoinInfo>()
        };
        let v2 = AcceptedKey{dummy_field: false};
        let v3 = 0x2::dynamic_field::borrow<AcceptedKey, Accepted>(v0, v2);
        if (0x2::vec_map::contains<0x1::type_name::TypeName, CoinInfo>(&v3.coins, arg1)) {
            0x1::option::some<CoinInfo>(*0x2::vec_map::get<0x1::type_name::TypeName, CoinInfo>(&v3.coins, arg1))
        } else {
            0x1::option::none<CoinInfo>()
        }
    }

    public fun is_accepted<T0>(arg0: &0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::gate::BillingConfig) : bool {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        let v1 = info_of(arg0, &v0);
        0x1::option::is_some<CoinInfo>(&v1) && 0x1::option::borrow<CoinInfo>(&v1).open
    }

    public fun micro_down(arg0: u128) : u64 {
        fit(arg0 / 1000000)
    }

    public fun micro_up(arg0: u128) : u64 {
        fit((arg0 + 1000000 - 1) / 1000000)
    }

    public(friend) fun name<T0>() : 0x1::type_name::TypeName {
        0x1::type_name::with_defining_ids<T0>()
    }

    public(friend) fun open_scale_by_name(arg0: &0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::gate::BillingConfig, arg1: &0x1::type_name::TypeName) : u64 {
        let v0 = info_of(arg0, arg1);
        if (0x1::option::is_none<CoinInfo>(&v0)) {
            return 0
        };
        let v1 = 0x1::option::destroy_some<CoinInfo>(v0);
        if (v1.open) {
            pow10(v1.decimals - 6)
        } else {
            0
        }
    }

    fun pow10(arg0: u8) : u64 {
        let v0 = 1;
        let v1 = 0;
        while (v1 < arg0) {
            v0 = v0 * 10;
            v1 = v1 + 1;
        };
        v0
    }

    public(friend) fun put<T0>(arg0: &mut 0x2::object::UID, arg1: 0x2::balance::Balance<T0>) : bool {
        if (0x2::balance::value<T0>(&arg1) == 0) {
            0x2::balance::destroy_zero<T0>(arg1);
            return false
        };
        let v0 = FundsKey<T0>{dummy_field: false};
        if (0x2::dynamic_field::exists<FundsKey<T0>>(arg0, v0)) {
            let v2 = FundsKey<T0>{dummy_field: false};
            0x2::balance::join<T0>(0x2::dynamic_field::borrow_mut<FundsKey<T0>, 0x2::balance::Balance<T0>>(arg0, v2), arg1);
            false
        } else {
            let v3 = FundsKey<T0>{dummy_field: false};
            0x2::dynamic_field::add<FundsKey<T0>, 0x2::balance::Balance<T0>>(arg0, v3, arg1);
            true
        }
    }

    public fun scale<T0>(arg0: &0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::gate::BillingConfig) : u64 {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        let v1 = info_of(arg0, &v0);
        assert!(0x1::option::is_some<CoinInfo>(&v1), 3);
        let v2 = 0x1::option::destroy_some<CoinInfo>(v1);
        pow10(v2.decimals - 6)
    }

    public(friend) fun scale_by_name(arg0: &0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::gate::BillingConfig, arg1: &0x1::type_name::TypeName) : u64 {
        let v0 = info_of(arg0, arg1);
        if (0x1::option::is_none<CoinInfo>(&v0)) {
            0
        } else {
            let v2 = 0x1::option::destroy_some<CoinInfo>(v0);
            pow10(v2.decimals - 6)
        }
    }

    public fun split_share(arg0: u64, arg1: u64) : (u64, u64) {
        assert!(arg1 <= 10000, 5);
        let v0 = (((arg0 as u128) * (arg1 as u128) / (10000 as u128)) as u64);
        (arg0 - v0, v0)
    }

    public(friend) entry fun stop_coin<T0>(arg0: &mut 0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::gate::BillingConfig, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::AdminCap) {
        0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::gate::check(arg0);
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        let v1 = accepted_mut(arg0);
        assert!(0x2::vec_map::contains<0x1::type_name::TypeName, CoinInfo>(&v1.coins, &v0), 3);
        0x2::vec_map::get_mut<0x1::type_name::TypeName, CoinInfo>(&mut v1.coins, &v0).open = false;
        let v2 = CoinStopped{coin: v0};
        0x2::event::emit_authenticated<CoinStopped>(v2);
    }

    fun sui_name() : 0x1::type_name::TypeName {
        0x1::type_name::with_defining_ids<0x2::sui::SUI>()
    }

    public(friend) fun take<T0>(arg0: &mut 0x2::object::UID, arg1: u64) : (0x2::balance::Balance<T0>, bool) {
        if (arg1 == 0) {
            return (0x2::balance::zero<T0>(), false)
        };
        let v0 = FundsKey<T0>{dummy_field: false};
        let v1 = 0x2::dynamic_field::borrow_mut<FundsKey<T0>, 0x2::balance::Balance<T0>>(arg0, v0);
        if (0x2::balance::value<T0>(v1) > 0) {
            return (0x2::balance::split<T0>(v1, arg1), false)
        };
        let v2 = FundsKey<T0>{dummy_field: false};
        0x2::balance::destroy_zero<T0>(0x2::dynamic_field::remove<FundsKey<T0>, 0x2::balance::Balance<T0>>(arg0, v2));
        (0x2::balance::split<T0>(v1, arg1), true)
    }

    public fun to_micro(arg0: u64, arg1: u64) : u64 {
        arg0 / arg1
    }

    public fun to_micro_up(arg0: u64, arg1: u64) : u64 {
        let v0 = if (arg0 % arg1 == 0) {
            0
        } else {
            1
        };
        arg0 / arg1 + v0
    }

    public fun to_units(arg0: u64, arg1: u64) : u64 {
        fit((arg0 as u128) * (arg1 as u128))
    }

    public fun within_cap(arg0: u64, arg1: u64, arg2: u64) : bool {
        (arg0 as u128) <= (arg1 as u128) * (arg2 as u128)
    }

    // decompiled from Move bytecode v7
}

