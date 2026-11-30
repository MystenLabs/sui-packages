module 0x78fc3f33125af3e348388e0c5195579defd368d78fa9f2519c06bfd1594d3f01::adapter {
    struct AccordWalrus has drop {
        dummy_field: bool,
    }

    struct StorageBought has copy, drop {
        intent_id: 0x2::object::ID,
        owner: address,
        bytes: u64,
        epochs: u32,
        hold_micros: u64,
        paid_micros: u64,
        back_micros: u64,
        wal_charged: u64,
    }

    struct Reserved {
        storage: 0xfdc88f7d7cf30afab2f82e8380d11ee8f70efb90e863d1de8616fae1bb09ea77::storage_resource::Storage,
        charged: u64,
    }

    struct ReservedV2 {
        intent_id: 0x2::object::ID,
        storage: 0xfdc88f7d7cf30afab2f82e8380d11ee8f70efb90e863d1de8616fae1bb09ea77::storage_resource::Storage,
        charged: u64,
    }

    struct Rate has copy, drop {
        price: u64,
        expo: u64,
        decimals: u8,
    }

    public fun version() : u64 {
        3
    }

    fun close<T0>(arg0: 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::ticket::Ticket<T0>, arg1: 0xfdc88f7d7cf30afab2f82e8380d11ee8f70efb90e863d1de8616fae1bb09ea77::storage_resource::Storage, arg2: u64, arg3: &0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::ConvertRegistry, arg4: &mut 0xfdc88f7d7cf30afab2f82e8380d11ee8f70efb90e863d1de8616fae1bb09ea77::system::System, arg5: u64, arg6: u64, arg7: u64, arg8: 0x2::coin::Coin<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>, arg9: 0x2::coin::Coin<T0>) {
        0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::assert_adapter_version<AccordWalrus>(arg3, 3);
        assert!(0x2::object::id_address<0xfdc88f7d7cf30afab2f82e8380d11ee8f70efb90e863d1de8616fae1bb09ea77::system::System>(arg4) == 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::ticket::recipient<T0>(&arg0), 1);
        let (v0, v1) = terms_of(0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::ticket::terms<T0>(&arg0));
        assert!(0xfdc88f7d7cf30afab2f82e8380d11ee8f70efb90e863d1de8616fae1bb09ea77::storage_resource::size(&arg1) == v0 && 0xfdc88f7d7cf30afab2f82e8380d11ee8f70efb90e863d1de8616fae1bb09ea77::storage_resource::end_epoch(&arg1) - 0xfdc88f7d7cf30afab2f82e8380d11ee8f70efb90e863d1de8616fae1bb09ea77::storage_resource::start_epoch(&arg1) == v1, 5);
        assert!(0xfdc88f7d7cf30afab2f82e8380d11ee8f70efb90e863d1de8616fae1bb09ea77::storage_resource::start_epoch(&arg1) == 0xfdc88f7d7cf30afab2f82e8380d11ee8f70efb90e863d1de8616fae1bb09ea77::system::epoch(arg4), 5);
        assert!(arg6 <= arg5, 3);
        let v2 = 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::dollar_entry<T0>(arg3);
        let v3 = 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::route<T0, 0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>(arg3);
        let v4 = 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::dollar_micros(&v2, 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::ticket::hold<T0>(&arg0));
        let v5 = 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::dollar_micros(&v2, 0x2::coin::value<T0>(&arg9));
        let v6 = if (v5 >= v4) {
            0
        } else {
            v4 - v5
        };
        assert!(v6 <= arg6 + 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::allowance_micros(&v3, arg6), 4);
        assert!(arg7 <= 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::dust_micros(&v3), 9);
        let (v7, v8) = terms_of(0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::ticket::terms<T0>(&arg0));
        let v9 = StorageBought{
            intent_id   : 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::ticket::intent_id<T0>(&arg0),
            owner       : 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::ticket::owner<T0>(&arg0),
            bytes       : v7,
            epochs      : v8,
            hold_micros : v4,
            paid_micros : v6,
            back_micros : v5,
            wal_charged : arg2,
        };
        0x2::event::emit<StorageBought>(v9);
        if (0x2::coin::value<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>(&arg8) == 0) {
            0x2::coin::destroy_zero<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>(arg8);
        } else {
            0xfdc88f7d7cf30afab2f82e8380d11ee8f70efb90e863d1de8616fae1bb09ea77::system::add_subsidy(arg4, arg8, v8);
        };
        0x2::transfer::public_transfer<0xfdc88f7d7cf30afab2f82e8380d11ee8f70efb90e863d1de8616fae1bb09ea77::storage_resource::Storage>(arg1, 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::ticket::owner<T0>(&arg0));
        0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::ticket::refund<T0, T0>(&arg0, arg9);
        let v10 = AccordWalrus{dummy_field: false};
        0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::ticket::close<T0, AccordWalrus>(v10, arg0);
    }

    public(friend) fun begin_v3<T0>(arg0: &0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::ticket::Ticket<T0>, arg1: &mut 0x2::coin::Coin<T0>, arg2: u64, arg3: &0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::ConvertRegistry, arg4: &0xfdc88f7d7cf30afab2f82e8380d11ee8f70efb90e863d1de8616fae1bb09ea77::system::System, arg5: 0x2::object::ID, arg6: &Rate, arg7: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, u64) {
        0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::assert_adapter_version<AccordWalrus>(arg3, 3);
        0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::ticket::assert_adapter<T0, AccordWalrus>(arg0);
        assert!(0x2::object::id_address<0xfdc88f7d7cf30afab2f82e8380d11ee8f70efb90e863d1de8616fae1bb09ea77::system::System>(arg4) == 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::ticket::recipient<T0>(arg0), 1);
        assert!(0x2::coin::value<T0>(arg1) == 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::ticket::hold<T0>(arg0), 12);
        let v0 = 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::dollar_entry<T0>(arg3);
        let v1 = 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::route<T0, 0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>(arg3);
        let v2 = 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::pools(&v1);
        assert!(0x1::vector::contains<0x2::object::ID>(&v2, &arg5), 11);
        let v3 = 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::cost_bps(&v1);
        let v4 = wal_micros(arg6, arg2);
        assert!(arg2 > 0 && v4 <= 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::dollar_micros(&v0, 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::ticket::hold<T0>(arg0)), 13);
        let v5 = ((10000 - v3) as u128);
        (0x2::coin::split<T0>(arg1, (0x1::u128::min(dollar_units_up(&v0, ((v4 as u128) * 10000 + v5 - 1) / v5), (0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::ticket::hold<T0>(arg0) as u128)) as u64), arg7), v3)
    }

    public(friend) fun check_swap<T0>(arg0: &0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::ConvertRegistry, arg1: u64, arg2: u64, arg3: u64, arg4: bool) {
        let v0 = 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::dollar_entry<T0>(arg0);
        let (v1, v2) = if (arg4) {
            (0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::dollar_micros(&v0, arg2), arg3)
        } else {
            (arg3, 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::dollar_micros(&v0, arg2))
        };
        assert!((v2 as u128) * 10000 >= (v1 as u128) * ((10000 - arg1) as u128), 14);
    }

    public(friend) fun close_v3<T0>(arg0: 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::ticket::Ticket<T0>, arg1: 0xfdc88f7d7cf30afab2f82e8380d11ee8f70efb90e863d1de8616fae1bb09ea77::storage_resource::Storage, arg2: u64, arg3: &0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::ConvertRegistry, arg4: &mut 0xfdc88f7d7cf30afab2f82e8380d11ee8f70efb90e863d1de8616fae1bb09ea77::system::System, arg5: u64, arg6: u64, arg7: u64, arg8: 0x2::coin::Coin<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>, arg9: 0x2::coin::Coin<T0>) {
        close<T0>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9);
    }

    fun dollar_units_up(arg0: &0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::Entry, arg1: u128) : u128 {
        let v0 = (0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::decimals(arg0) as u64);
        if (v0 >= 6) {
            arg1 * pow10(v0 - 6)
        } else {
            let v2 = pow10(6 - v0);
            (arg1 + v2 - 1) / v2
        }
    }

    public fun finish<T0>(arg0: 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::ticket::Ticket<T0>, arg1: &0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::ConvertRegistry, arg2: &mut 0xfdc88f7d7cf30afab2f82e8380d11ee8f70efb90e863d1de8616fae1bb09ea77::system::System, arg3: 0x2::coin::Coin<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>, arg4: 0x2::coin::Coin<T0>, arg5: &mut 0x2::tx_context::TxContext) {
        abort 6
    }

    public fun finish_priced<T0>(arg0: 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::ticket::Ticket<T0>, arg1: &0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::ConvertRegistry, arg2: &mut 0xfdc88f7d7cf30afab2f82e8380d11ee8f70efb90e863d1de8616fae1bb09ea77::system::System, arg3: 0x2::coin::Coin<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>, arg4: 0x2::coin::Coin<T0>, arg5: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        abort 6
    }

    fun is_mainnet(arg0: address) : bool {
        arg0 == @0x78fc3f33125af3e348388e0c5195579defd368d78fa9f2519c06bfd1594d3f01
    }

    fun number(arg0: &vector<u8>, arg1: u64) : (u64, u64) {
        let v0 = arg1;
        let v1 = 0;
        loop {
            let v2 = if (v0 < 0x1::vector::length<u8>(arg0)) {
                if (*0x1::vector::borrow<u8>(arg0, v0) >= 48) {
                    *0x1::vector::borrow<u8>(arg0, v0) <= 57
                } else {
                    false
                }
            } else {
                false
            };
            if (v2) {
                assert!(v0 - arg1 < 19, 2);
                let v3 = v0 == arg1 + 1 && *0x1::vector::borrow<u8>(arg0, arg1) == 48;
                assert!(!v3, 2);
                let v4 = v1 * 10;
                v1 = v4 + ((*0x1::vector::borrow<u8>(arg0, v0) - 48) as u64);
                v0 = v0 + 1;
            } else {
                break
            };
        };
        assert!(v0 > arg1, 2);
        (v1, v0)
    }

    fun original_id() : address {
        let v0 = 0x1::type_name::with_original_ids<AccordWalrus>();
        let v1 = 0x1::type_name::address_string(&v0);
        0x2::address::from_ascii_bytes(0x1::ascii::as_bytes(&v1))
    }

    fun par(arg0: &0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::ConvertRegistry) : (0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::Entry, Rate) {
        assert!(!is_mainnet(original_id()), 15);
        let v0 = 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::dollar_entry<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>(arg0);
        let v1 = Rate{
            price    : 1,
            expo     : 0,
            decimals : 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::decimals(&v0),
        };
        (v0, v1)
    }

    fun pow10(arg0: u64) : u128 {
        let v0 = 1;
        let v1 = 0;
        while (v1 < arg0) {
            v0 = v0 * 10;
            v1 = v1 + 1;
        };
        v0
    }

    fun pyth_rates(arg0: &0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::Entry, arg1: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg2: &0x2::clock::Clock) : (Rate, Rate, Rate) {
        0xa4b03889b311bec2b3d664a5f3cd944ec28c995c493ad4eb7795a72a04d0a793::price::check_edges<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>(arg0, arg1, arg2);
        let v0 = 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::pyth::get_price_no_older_than(arg1, arg2, 60);
        let v1 = 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price::get_price(&v0);
        let v2 = 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::i64::get_magnitude_if_positive(&v1);
        let v3 = 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price::get_conf(&v0);
        let v4 = 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price::get_expo(&v0);
        let v5 = 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::i64::get_magnitude_if_negative(&v4);
        let v6 = 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::decimals(arg0);
        let v7 = Rate{
            price    : v2 - v3,
            expo     : v5,
            decimals : v6,
        };
        let v8 = Rate{
            price    : v2,
            expo     : v5,
            decimals : v6,
        };
        let v9 = Rate{
            price    : v2 + v3,
            expo     : v5,
            decimals : v6,
        };
        (v7, v8, v9)
    }

    public fun register_seller(arg0: &0xfdc88f7d7cf30afab2f82e8380d11ee8f70efb90e863d1de8616fae1bb09ea77::system::System, arg1: &0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::Version, arg2: vector<u8>, arg3: &mut 0x2::tx_context::TxContext) : 0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::seller::SellerCap {
        0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::seller::register_external_with_permit<AccordWalrus>(0x2::object::id_address<0xfdc88f7d7cf30afab2f82e8380d11ee8f70efb90e863d1de8616fae1bb09ea77::system::System>(arg0), arg1, arg2, 0x1::internal::permit<AccordWalrus>(), arg3)
    }

    public fun reserve<T0>(arg0: &0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::ticket::Ticket<T0>, arg1: &mut 0xfdc88f7d7cf30afab2f82e8380d11ee8f70efb90e863d1de8616fae1bb09ea77::system::System, arg2: 0x2::coin::Coin<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>, arg3: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>, Reserved) {
        abort 7
    }

    public(friend) fun reserve_exact<T0>(arg0: &0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::ticket::Ticket<T0>, arg1: &mut 0xfdc88f7d7cf30afab2f82e8380d11ee8f70efb90e863d1de8616fae1bb09ea77::system::System, arg2: 0x2::coin::Coin<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>, arg3: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>, 0xfdc88f7d7cf30afab2f82e8380d11ee8f70efb90e863d1de8616fae1bb09ea77::storage_resource::Storage, u64) {
        assert!(0x2::object::id_address<0xfdc88f7d7cf30afab2f82e8380d11ee8f70efb90e863d1de8616fae1bb09ea77::system::System>(arg1) == 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::ticket::recipient<T0>(arg0), 1);
        let (v0, v1) = terms_of(0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::ticket::terms<T0>(arg0));
        let v2 = 0xfdc88f7d7cf30afab2f82e8380d11ee8f70efb90e863d1de8616fae1bb09ea77::system::reserve_space(arg1, v0, v1, &mut arg2, arg3);
        assert!(0xfdc88f7d7cf30afab2f82e8380d11ee8f70efb90e863d1de8616fae1bb09ea77::storage_resource::size(&v2) == v0 && 0xfdc88f7d7cf30afab2f82e8380d11ee8f70efb90e863d1de8616fae1bb09ea77::storage_resource::end_epoch(&v2) - 0xfdc88f7d7cf30afab2f82e8380d11ee8f70efb90e863d1de8616fae1bb09ea77::storage_resource::start_epoch(&v2) == v1, 5);
        assert!(0xfdc88f7d7cf30afab2f82e8380d11ee8f70efb90e863d1de8616fae1bb09ea77::storage_resource::start_epoch(&v2) == 0xfdc88f7d7cf30afab2f82e8380d11ee8f70efb90e863d1de8616fae1bb09ea77::system::epoch(arg1), 5);
        (arg2, v2, 0x2::coin::value<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>(&arg2) - 0x2::coin::value<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>(&arg2))
    }

    public fun reserve_v2<T0>(arg0: &0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::ticket::Ticket<T0>, arg1: &mut 0xfdc88f7d7cf30afab2f82e8380d11ee8f70efb90e863d1de8616fae1bb09ea77::system::System, arg2: 0x2::coin::Coin<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>, arg3: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>, ReservedV2) {
        abort 10
    }

    public fun settle<T0>(arg0: 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::ticket::Ticket<T0>, arg1: Reserved, arg2: &0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::ConvertRegistry, arg3: &mut 0xfdc88f7d7cf30afab2f82e8380d11ee8f70efb90e863d1de8616fae1bb09ea77::system::System, arg4: 0x2::coin::Coin<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>, arg5: 0x2::coin::Coin<T0>) {
        abort 7
    }

    public fun settle_priced<T0>(arg0: 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::ticket::Ticket<T0>, arg1: Reserved, arg2: &0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::ConvertRegistry, arg3: &mut 0xfdc88f7d7cf30afab2f82e8380d11ee8f70efb90e863d1de8616fae1bb09ea77::system::System, arg4: 0x2::coin::Coin<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>, arg5: 0x2::coin::Coin<T0>, arg6: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg7: &0x2::clock::Clock) {
        abort 7
    }

    public fun settle_priced_v2<T0>(arg0: 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::ticket::Ticket<T0>, arg1: ReservedV2, arg2: &0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::ConvertRegistry, arg3: &mut 0xfdc88f7d7cf30afab2f82e8380d11ee8f70efb90e863d1de8616fae1bb09ea77::system::System, arg4: 0x2::coin::Coin<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>, arg5: 0x2::coin::Coin<T0>, arg6: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg7: &0x2::clock::Clock) {
        abort 10
    }

    public fun settle_priced_v3<T0>(arg0: 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::ticket::Ticket<T0>, arg1: 0x2::coin::Coin<T0>, arg2: u64, arg3: &0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::ConvertRegistry, arg4: &mut 0xfdc88f7d7cf30afab2f82e8380d11ee8f70efb90e863d1de8616fae1bb09ea77::system::System, arg5: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, 0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>, arg6: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::enabled_entry<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>(arg3);
        let (v1, v2, v3) = pyth_rates(&v0, arg6, arg7);
        let v4 = v2;
        let v5 = v3;
        let v6 = v1;
        let v7 = &mut arg1;
        let (v8, v9) = begin_v3<T0>(&arg0, v7, arg2, arg3, arg4, 0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, 0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>>(arg5), &v4, arg8);
        let v10 = v8;
        let (v11, v12, v13) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::swap_exact_base_for_quote<T0, 0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>(arg5, v10, 0x2::coin::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg8), 0, arg7, arg8);
        0x2::coin::destroy_zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v13);
        let v14 = v12;
        let v15 = v11;
        check_swap<T0>(arg3, v9, 0x2::coin::value<T0>(&v10) - 0x2::coin::value<T0>(&v15), wal_micros(&v4, 0x2::coin::value<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>(&v14)), true);
        0x2::coin::join<T0>(&mut arg1, v15);
        let (v16, v17, v18) = reserve_exact<T0>(&arg0, arg4, v14, arg8);
        let v19 = v16;
        let (v20, v21, v22) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::swap_exact_quote_for_base<T0, 0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>(arg5, v19, 0x2::coin::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg8), 0, arg7, arg8);
        0x2::coin::destroy_zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v22);
        let v23 = v20;
        let v24 = v21;
        check_swap<T0>(arg3, v9, 0x2::coin::value<T0>(&v23), wal_micros(&v4, 0x2::coin::value<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>(&v19) - 0x2::coin::value<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>(&v24)), false);
        0x2::coin::join<T0>(&mut arg1, v23);
        close_v3<T0>(arg0, v17, v18, arg3, arg4, 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::cap_micros(&v0), wal_micros(&v5, v18), wal_micros(&v6, 0x2::coin::value<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>(&v24)), v24, arg1);
    }

    public fun settle_priced_v3_wal_base<T0>(arg0: 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::ticket::Ticket<T0>, arg1: 0x2::coin::Coin<T0>, arg2: u64, arg3: &0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::ConvertRegistry, arg4: &mut 0xfdc88f7d7cf30afab2f82e8380d11ee8f70efb90e863d1de8616fae1bb09ea77::system::System, arg5: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL, T0>, arg6: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::enabled_entry<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>(arg3);
        let (v1, v2, v3) = pyth_rates(&v0, arg6, arg7);
        let v4 = v2;
        let v5 = v3;
        let v6 = v1;
        let v7 = &mut arg1;
        let (v8, v9) = begin_v3<T0>(&arg0, v7, arg2, arg3, arg4, 0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL, T0>>(arg5), &v4, arg8);
        let v10 = v8;
        let (v11, v12, v13) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::swap_exact_quote_for_base<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL, T0>(arg5, v10, 0x2::coin::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg8), 0, arg7, arg8);
        0x2::coin::destroy_zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v13);
        let v14 = v11;
        let v15 = v12;
        check_swap<T0>(arg3, v9, 0x2::coin::value<T0>(&v10) - 0x2::coin::value<T0>(&v15), wal_micros(&v4, 0x2::coin::value<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>(&v14)), true);
        0x2::coin::join<T0>(&mut arg1, v15);
        let (v16, v17, v18) = reserve_exact<T0>(&arg0, arg4, v14, arg8);
        let v19 = v16;
        let (v20, v21, v22) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::swap_exact_base_for_quote<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL, T0>(arg5, v19, 0x2::coin::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg8), 0, arg7, arg8);
        0x2::coin::destroy_zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v22);
        let v23 = v21;
        let v24 = v20;
        check_swap<T0>(arg3, v9, 0x2::coin::value<T0>(&v23), wal_micros(&v4, 0x2::coin::value<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>(&v19) - 0x2::coin::value<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>(&v24)), false);
        0x2::coin::join<T0>(&mut arg1, v23);
        close_v3<T0>(arg0, v17, v18, arg3, arg4, 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::cap_micros(&v0), wal_micros(&v5, v18), wal_micros(&v6, 0x2::coin::value<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>(&v24)), v24, arg1);
    }

    public fun settle_v2<T0>(arg0: 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::ticket::Ticket<T0>, arg1: ReservedV2, arg2: &0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::ConvertRegistry, arg3: &mut 0xfdc88f7d7cf30afab2f82e8380d11ee8f70efb90e863d1de8616fae1bb09ea77::system::System, arg4: 0x2::coin::Coin<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>, arg5: 0x2::coin::Coin<T0>) {
        abort 10
    }

    public fun settle_v3<T0>(arg0: 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::ticket::Ticket<T0>, arg1: 0x2::coin::Coin<T0>, arg2: u64, arg3: &0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::ConvertRegistry, arg4: &mut 0xfdc88f7d7cf30afab2f82e8380d11ee8f70efb90e863d1de8616fae1bb09ea77::system::System, arg5: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, 0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = par(arg3);
        let v2 = v0;
        let v3 = v1;
        let v4 = v1;
        let v5 = v1;
        let v6 = &mut arg1;
        let (v7, v8) = begin_v3<T0>(&arg0, v6, arg2, arg3, arg4, 0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, 0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>>(arg5), &v3, arg7);
        let v9 = v7;
        let (v10, v11, v12) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::swap_exact_base_for_quote<T0, 0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>(arg5, v9, 0x2::coin::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg7), 0, arg6, arg7);
        0x2::coin::destroy_zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v12);
        let v13 = v11;
        let v14 = v10;
        check_swap<T0>(arg3, v8, 0x2::coin::value<T0>(&v9) - 0x2::coin::value<T0>(&v14), wal_micros(&v3, 0x2::coin::value<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>(&v13)), true);
        0x2::coin::join<T0>(&mut arg1, v14);
        let (v15, v16, v17) = reserve_exact<T0>(&arg0, arg4, v13, arg7);
        let v18 = v15;
        let (v19, v20, v21) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::swap_exact_quote_for_base<T0, 0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>(arg5, v18, 0x2::coin::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg7), 0, arg6, arg7);
        0x2::coin::destroy_zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v21);
        let v22 = v19;
        let v23 = v20;
        check_swap<T0>(arg3, v8, 0x2::coin::value<T0>(&v22), wal_micros(&v3, 0x2::coin::value<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>(&v18) - 0x2::coin::value<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>(&v23)), false);
        0x2::coin::join<T0>(&mut arg1, v22);
        close_v3<T0>(arg0, v16, v17, arg3, arg4, 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::cap_micros(&v2), wal_micros(&v4, v17), wal_micros(&v5, 0x2::coin::value<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>(&v23)), v23, arg1);
    }

    public fun settle_v3_wal_base<T0>(arg0: 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::ticket::Ticket<T0>, arg1: 0x2::coin::Coin<T0>, arg2: u64, arg3: &0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::ConvertRegistry, arg4: &mut 0xfdc88f7d7cf30afab2f82e8380d11ee8f70efb90e863d1de8616fae1bb09ea77::system::System, arg5: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL, T0>, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = par(arg3);
        let v2 = v0;
        let v3 = v1;
        let v4 = v1;
        let v5 = v1;
        let v6 = &mut arg1;
        let (v7, v8) = begin_v3<T0>(&arg0, v6, arg2, arg3, arg4, 0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL, T0>>(arg5), &v3, arg7);
        let v9 = v7;
        let (v10, v11, v12) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::swap_exact_quote_for_base<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL, T0>(arg5, v9, 0x2::coin::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg7), 0, arg6, arg7);
        0x2::coin::destroy_zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v12);
        let v13 = v10;
        let v14 = v11;
        check_swap<T0>(arg3, v8, 0x2::coin::value<T0>(&v9) - 0x2::coin::value<T0>(&v14), wal_micros(&v3, 0x2::coin::value<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>(&v13)), true);
        0x2::coin::join<T0>(&mut arg1, v14);
        let (v15, v16, v17) = reserve_exact<T0>(&arg0, arg4, v13, arg7);
        let v18 = v15;
        let (v19, v20, v21) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::swap_exact_base_for_quote<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL, T0>(arg5, v18, 0x2::coin::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg7), 0, arg6, arg7);
        0x2::coin::destroy_zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v21);
        let v22 = v20;
        let v23 = v19;
        check_swap<T0>(arg3, v8, 0x2::coin::value<T0>(&v22), wal_micros(&v3, 0x2::coin::value<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>(&v18) - 0x2::coin::value<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>(&v23)), false);
        0x2::coin::join<T0>(&mut arg1, v22);
        close_v3<T0>(arg0, v16, v17, arg3, arg4, 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::cap_micros(&v2), wal_micros(&v4, v17), wal_micros(&v5, 0x2::coin::value<0x356a26eb9e012a68958082340d4c4116e7f55615cf27affcff209cf0ae544f59::wal::WAL>(&v23)), v23, arg1);
    }

    public fun start<T0>(arg0: &mut 0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::intent::ExternalPayouts<T0>, arg1: &0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::intent::Intent<T0>, arg2: &0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::Version, arg3: &0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::ConvertRegistry, arg4: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::ticket::Ticket<T0>) {
        0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::assert_adapter_version<AccordWalrus>(arg3, 3);
        let v0 = 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::dollar_entry<T0>(arg3);
        let (v1, v2, v3, v4, _, v6) = 0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::intent::release_external_with_refund<T0, AccordWalrus>(arg0, arg1, arg2, 0x1::internal::permit<AccordWalrus>(), arg4);
        assert!(0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::dollar_micros(&v0, v4) <= 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::registry::cap_micros(&v0), 3);
        let (_, _) = terms_of(v3);
        let v9 = AccordWalrus{dummy_field: false};
        (v1, 0x1aeea29ac7913a6192e7dae0add7b9647811588ae1b4ceb60b7c2a04668fa3ae::ticket::open<T0, AccordWalrus>(v9, 0x2::object::id<0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::intent::Intent<T0>>(arg1), v6, v4, v2, v3))
    }

    public fun terms_of(arg0: vector<u8>) : (u64, u32) {
        let v0 = b"storage:";
        let v1 = 0x1::vector::length<u8>(&arg0);
        assert!(v1 > 0x1::vector::length<u8>(&v0), 2);
        let v2 = 0;
        while (v2 < 0x1::vector::length<u8>(&v0)) {
            assert!(*0x1::vector::borrow<u8>(&arg0, v2) == *0x1::vector::borrow<u8>(&v0, v2), 2);
            v2 = v2 + 1;
        };
        let (v3, v4) = number(&arg0, v2);
        assert!(v4 < v1 && *0x1::vector::borrow<u8>(&arg0, v4) == 58, 2);
        let (v5, v6) = number(&arg0, v4 + 1);
        assert!(v6 == v1, 2);
        let v7 = if (v3 > 0) {
            if (v5 > 0) {
                v5 <= 4294967295
            } else {
                false
            }
        } else {
            false
        };
        assert!(v7, 2);
        (v3, (v5 as u32))
    }

    public(friend) fun wal_micros(arg0: &Rate, arg1: u64) : u64 {
        let v0 = (arg1 as u128) * (arg0.price as u128) * 1000000 / pow10((arg0.decimals as u64)) * pow10(arg0.expo);
        assert!(v0 <= 18446744073709551615, 16);
        (v0 as u64)
    }

    // decompiled from Move bytecode v7
}

