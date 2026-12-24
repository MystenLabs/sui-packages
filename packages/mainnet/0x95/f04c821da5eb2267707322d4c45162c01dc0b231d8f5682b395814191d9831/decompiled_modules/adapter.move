module 0x1591b4d3b8bef8ad45a59d98507f62066405a6c4599398d62ded5b634a6f9fcd::adapter {
    struct DeepbookWitness {
        dummy_field: bool,
    }

    struct ChangeReturned has copy, drop {
        pool_id: 0x2::object::ID,
        coin: 0x1::type_name::TypeName,
        amount: u64,
        recipient: address,
    }

    public fun direct_forward<T0, T1>(arg0: 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::NoMid, T1>, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::NoMid, T1> {
        let v0 = DeepbookWitness{dummy_field: false};
        let (v1, v2) = 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::open_direct<T0, T1, DeepbookWitness, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>>(arg0, arg1, &v0, arg2, true);
        let v3 = v2;
        let (v4, v5) = swap_forward<T0, T1, T0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::NoMid, T1>(arg2, v1, &v3, arg3, arg4);
        let DeepbookWitness {  } = v0;
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::close_direct<T0, T1, DeepbookWitness, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>>(v3, arg1, &v0, arg2, true, v4, v5)
    }

    public fun direct_forward_returning_change<T0, T1>(arg0: 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::NoMid, T1>, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::NoMid, T1> {
        let v0 = DeepbookWitness{dummy_field: false};
        let (v1, v2) = 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::open_direct<T0, T1, DeepbookWitness, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>>(arg0, arg1, &v0, arg2, true);
        let v3 = v2;
        let (v4, v5) = swap_forward<T0, T1, T0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::NoMid, T1>(arg2, v1, &v3, arg3, arg4);
        let DeepbookWitness {  } = v0;
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::close_direct<T0, T1, DeepbookWitness, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>>(v3, arg1, &v0, arg2, true, return_change<T0, T1, T0>(arg2, v4, arg4), v5)
    }

    public fun direct_forward_with_account<T0, T1>(arg0: 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::NoMid, T1>, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: &mut 0x1591b4d3b8bef8ad45a59d98507f62066405a6c4599398d62ded5b634a6f9fcd::discount::Account, arg3: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::NoMid, T1> {
        let v0 = DeepbookWitness{dummy_field: false};
        let (v1, v2) = 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::open_direct<T0, T1, DeepbookWitness, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>>(arg0, arg1, &v0, arg3, true);
        let v3 = v2;
        let (v4, v5) = 0x1591b4d3b8bef8ad45a59d98507f62066405a6c4599398d62ded5b634a6f9fcd::discount::swap_forward<T0, T1>(arg2, arg3, v1, venue_min_out<T0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::NoMid, T1>(&v3), arg4, arg5);
        let DeepbookWitness {  } = v0;
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::close_direct<T0, T1, DeepbookWitness, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>>(v3, arg1, &v0, arg3, true, v4, v5)
    }

    public fun direct_forward_with_account_returning_change<T0, T1>(arg0: 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::NoMid, T1>, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: &mut 0x1591b4d3b8bef8ad45a59d98507f62066405a6c4599398d62ded5b634a6f9fcd::discount::Account, arg3: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::NoMid, T1> {
        let v0 = DeepbookWitness{dummy_field: false};
        let (v1, v2) = 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::open_direct<T0, T1, DeepbookWitness, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>>(arg0, arg1, &v0, arg3, true);
        let v3 = v2;
        let (v4, v5) = 0x1591b4d3b8bef8ad45a59d98507f62066405a6c4599398d62ded5b634a6f9fcd::discount::swap_forward<T0, T1>(arg2, arg3, v1, venue_min_out<T0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::NoMid, T1>(&v3), arg4, arg5);
        let DeepbookWitness {  } = v0;
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::close_direct<T0, T1, DeepbookWitness, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>>(v3, arg1, &v0, arg3, true, return_change<T0, T1, T0>(arg3, v4, arg5), v5)
    }

    public fun direct_reverse<T0, T1>(arg0: 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::NoMid, T1>, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T0>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::NoMid, T1> {
        let v0 = DeepbookWitness{dummy_field: false};
        let (v1, v2) = 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::open_direct<T0, T1, DeepbookWitness, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T0>>(arg0, arg1, &v0, arg2, false);
        let v3 = v2;
        let (v4, v5) = swap_reverse<T1, T0, T0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::NoMid, T1>(arg2, v1, &v3, arg3, arg4);
        let DeepbookWitness {  } = v0;
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::close_direct<T0, T1, DeepbookWitness, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T0>>(v3, arg1, &v0, arg2, false, v4, v5)
    }

    public fun direct_reverse_returning_change<T0, T1>(arg0: 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::NoMid, T1>, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T0>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::NoMid, T1> {
        let v0 = DeepbookWitness{dummy_field: false};
        let (v1, v2) = 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::open_direct<T0, T1, DeepbookWitness, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T0>>(arg0, arg1, &v0, arg2, false);
        let v3 = v2;
        let (v4, v5) = swap_reverse<T1, T0, T0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::NoMid, T1>(arg2, v1, &v3, arg3, arg4);
        let DeepbookWitness {  } = v0;
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::close_direct<T0, T1, DeepbookWitness, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T0>>(v3, arg1, &v0, arg2, false, return_change<T1, T0, T0>(arg2, v4, arg4), v5)
    }

    public fun direct_reverse_with_account<T0, T1>(arg0: 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::NoMid, T1>, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: &mut 0x1591b4d3b8bef8ad45a59d98507f62066405a6c4599398d62ded5b634a6f9fcd::discount::Account, arg3: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T0>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::NoMid, T1> {
        let v0 = DeepbookWitness{dummy_field: false};
        let (v1, v2) = 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::open_direct<T0, T1, DeepbookWitness, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T0>>(arg0, arg1, &v0, arg3, false);
        let v3 = v2;
        let (v4, v5) = 0x1591b4d3b8bef8ad45a59d98507f62066405a6c4599398d62ded5b634a6f9fcd::discount::swap_reverse<T1, T0>(arg2, arg3, v1, venue_min_out<T0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::NoMid, T1>(&v3), arg4, arg5);
        let DeepbookWitness {  } = v0;
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::close_direct<T0, T1, DeepbookWitness, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T0>>(v3, arg1, &v0, arg3, false, v4, v5)
    }

    public fun direct_reverse_with_account_returning_change<T0, T1>(arg0: 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::NoMid, T1>, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: &mut 0x1591b4d3b8bef8ad45a59d98507f62066405a6c4599398d62ded5b634a6f9fcd::discount::Account, arg3: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T0>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::NoMid, T1> {
        let v0 = DeepbookWitness{dummy_field: false};
        let (v1, v2) = 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::open_direct<T0, T1, DeepbookWitness, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T0>>(arg0, arg1, &v0, arg3, false);
        let v3 = v2;
        let (v4, v5) = 0x1591b4d3b8bef8ad45a59d98507f62066405a6c4599398d62ded5b634a6f9fcd::discount::swap_reverse<T1, T0>(arg2, arg3, v1, venue_min_out<T0, 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::NoMid, T1>(&v3), arg4, arg5);
        let DeepbookWitness {  } = v0;
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::close_direct<T0, T1, DeepbookWitness, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T0>>(v3, arg1, &v0, arg3, false, return_change<T1, T0, T0>(arg3, v4, arg5), v5)
    }

    public fun first_forward<T0, T1, T2>(arg0: 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2>, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2> {
        let v0 = DeepbookWitness{dummy_field: false};
        let (v1, v2) = 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::open_first<T0, T1, T2, DeepbookWitness, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>>(arg0, arg1, &v0, arg2, true);
        let v3 = v2;
        let (v4, v5) = swap_forward<T0, T1, T0, T1, T2>(arg2, v1, &v3, arg3, arg4);
        let DeepbookWitness {  } = v0;
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::close_first<T0, T1, T2, DeepbookWitness, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>>(v3, arg1, &v0, arg2, true, v4, v5)
    }

    public fun first_forward_returning_change<T0, T1, T2>(arg0: 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2>, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2> {
        let v0 = DeepbookWitness{dummy_field: false};
        let (v1, v2) = 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::open_first<T0, T1, T2, DeepbookWitness, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>>(arg0, arg1, &v0, arg2, true);
        let v3 = v2;
        let (v4, v5) = swap_forward<T0, T1, T0, T1, T2>(arg2, v1, &v3, arg3, arg4);
        let DeepbookWitness {  } = v0;
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::close_first<T0, T1, T2, DeepbookWitness, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>>(v3, arg1, &v0, arg2, true, return_change<T0, T1, T0>(arg2, v4, arg4), v5)
    }

    public fun first_forward_with_account<T0, T1, T2>(arg0: 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2>, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: &mut 0x1591b4d3b8bef8ad45a59d98507f62066405a6c4599398d62ded5b634a6f9fcd::discount::Account, arg3: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2> {
        let v0 = DeepbookWitness{dummy_field: false};
        let (v1, v2) = 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::open_first<T0, T1, T2, DeepbookWitness, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>>(arg0, arg1, &v0, arg3, true);
        let v3 = v2;
        let (v4, v5) = 0x1591b4d3b8bef8ad45a59d98507f62066405a6c4599398d62ded5b634a6f9fcd::discount::swap_forward<T0, T1>(arg2, arg3, v1, venue_min_out<T0, T1, T2>(&v3), arg4, arg5);
        let DeepbookWitness {  } = v0;
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::close_first<T0, T1, T2, DeepbookWitness, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>>(v3, arg1, &v0, arg3, true, v4, v5)
    }

    public fun first_forward_with_account_returning_change<T0, T1, T2>(arg0: 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2>, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: &mut 0x1591b4d3b8bef8ad45a59d98507f62066405a6c4599398d62ded5b634a6f9fcd::discount::Account, arg3: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2> {
        let v0 = DeepbookWitness{dummy_field: false};
        let (v1, v2) = 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::open_first<T0, T1, T2, DeepbookWitness, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>>(arg0, arg1, &v0, arg3, true);
        let v3 = v2;
        let (v4, v5) = 0x1591b4d3b8bef8ad45a59d98507f62066405a6c4599398d62ded5b634a6f9fcd::discount::swap_forward<T0, T1>(arg2, arg3, v1, venue_min_out<T0, T1, T2>(&v3), arg4, arg5);
        let DeepbookWitness {  } = v0;
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::close_first<T0, T1, T2, DeepbookWitness, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>>(v3, arg1, &v0, arg3, true, return_change<T0, T1, T0>(arg3, v4, arg5), v5)
    }

    public fun first_reverse<T0, T1, T2>(arg0: 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2>, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T0>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2> {
        let v0 = DeepbookWitness{dummy_field: false};
        let (v1, v2) = 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::open_first<T0, T1, T2, DeepbookWitness, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T0>>(arg0, arg1, &v0, arg2, false);
        let v3 = v2;
        let (v4, v5) = swap_reverse<T1, T0, T0, T1, T2>(arg2, v1, &v3, arg3, arg4);
        let DeepbookWitness {  } = v0;
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::close_first<T0, T1, T2, DeepbookWitness, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T0>>(v3, arg1, &v0, arg2, false, v4, v5)
    }

    public fun first_reverse_returning_change<T0, T1, T2>(arg0: 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2>, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T0>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2> {
        let v0 = DeepbookWitness{dummy_field: false};
        let (v1, v2) = 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::open_first<T0, T1, T2, DeepbookWitness, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T0>>(arg0, arg1, &v0, arg2, false);
        let v3 = v2;
        let (v4, v5) = swap_reverse<T1, T0, T0, T1, T2>(arg2, v1, &v3, arg3, arg4);
        let DeepbookWitness {  } = v0;
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::close_first<T0, T1, T2, DeepbookWitness, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T0>>(v3, arg1, &v0, arg2, false, return_change<T1, T0, T0>(arg2, v4, arg4), v5)
    }

    public fun first_reverse_with_account<T0, T1, T2>(arg0: 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2>, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: &mut 0x1591b4d3b8bef8ad45a59d98507f62066405a6c4599398d62ded5b634a6f9fcd::discount::Account, arg3: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T0>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2> {
        let v0 = DeepbookWitness{dummy_field: false};
        let (v1, v2) = 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::open_first<T0, T1, T2, DeepbookWitness, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T0>>(arg0, arg1, &v0, arg3, false);
        let v3 = v2;
        let (v4, v5) = 0x1591b4d3b8bef8ad45a59d98507f62066405a6c4599398d62ded5b634a6f9fcd::discount::swap_reverse<T1, T0>(arg2, arg3, v1, venue_min_out<T0, T1, T2>(&v3), arg4, arg5);
        let DeepbookWitness {  } = v0;
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::close_first<T0, T1, T2, DeepbookWitness, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T0>>(v3, arg1, &v0, arg3, false, v4, v5)
    }

    public fun first_reverse_with_account_returning_change<T0, T1, T2>(arg0: 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2>, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: &mut 0x1591b4d3b8bef8ad45a59d98507f62066405a6c4599398d62ded5b634a6f9fcd::discount::Account, arg3: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T0>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2> {
        let v0 = DeepbookWitness{dummy_field: false};
        let (v1, v2) = 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::open_first<T0, T1, T2, DeepbookWitness, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T0>>(arg0, arg1, &v0, arg3, false);
        let v3 = v2;
        let (v4, v5) = 0x1591b4d3b8bef8ad45a59d98507f62066405a6c4599398d62ded5b634a6f9fcd::discount::swap_reverse<T1, T0>(arg2, arg3, v1, venue_min_out<T0, T1, T2>(&v3), arg4, arg5);
        let DeepbookWitness {  } = v0;
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::close_first<T0, T1, T2, DeepbookWitness, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T0>>(v3, arg1, &v0, arg3, false, return_change<T1, T0, T0>(arg3, v4, arg5), v5)
    }

    fun return_change<T0, T1, T2>(arg0: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: 0x2::balance::Balance<T2>, arg2: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T2> {
        let v0 = 0x2::balance::value<T2>(&arg1);
        if (v0 == 0) {
            return arg1
        };
        let v1 = 0x2::tx_context::sender(arg2);
        let v2 = ChangeReturned{
            pool_id   : 0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>>(arg0),
            coin      : 0x1::type_name::with_defining_ids<T2>(),
            amount    : v0,
            recipient : v1,
        };
        0x2::event::emit<ChangeReturned>(v2);
        0x2::transfer::public_transfer<0x2::coin::Coin<T2>>(0x2::coin::from_balance<T2>(arg1, arg2), v1);
        0x2::balance::zero<T2>()
    }

    public fun second_forward<T0, T1, T2>(arg0: 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2>, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T2>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2> {
        let v0 = DeepbookWitness{dummy_field: false};
        let (v1, v2) = 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::open_second<T0, T1, T2, DeepbookWitness, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T2>>(arg0, arg1, &v0, arg2, true);
        let v3 = v2;
        let (v4, v5) = swap_forward<T1, T2, T0, T1, T2>(arg2, v1, &v3, arg3, arg4);
        let DeepbookWitness {  } = v0;
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::close_second<T0, T1, T2, DeepbookWitness, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T2>>(v3, arg1, &v0, arg2, true, v4, v5)
    }

    public fun second_forward_with_account<T0, T1, T2>(arg0: 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2>, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: &mut 0x1591b4d3b8bef8ad45a59d98507f62066405a6c4599398d62ded5b634a6f9fcd::discount::Account, arg3: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T2>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2> {
        let v0 = DeepbookWitness{dummy_field: false};
        let (v1, v2) = 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::open_second<T0, T1, T2, DeepbookWitness, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T2>>(arg0, arg1, &v0, arg3, true);
        let v3 = v2;
        let (v4, v5) = 0x1591b4d3b8bef8ad45a59d98507f62066405a6c4599398d62ded5b634a6f9fcd::discount::swap_forward<T1, T2>(arg2, arg3, v1, venue_min_out<T0, T1, T2>(&v3), arg4, arg5);
        let DeepbookWitness {  } = v0;
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::close_second<T0, T1, T2, DeepbookWitness, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T2>>(v3, arg1, &v0, arg3, true, v4, v5)
    }

    public fun second_reverse<T0, T1, T2>(arg0: 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2>, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T2, T1>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2> {
        let v0 = DeepbookWitness{dummy_field: false};
        let (v1, v2) = 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::open_second<T0, T1, T2, DeepbookWitness, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T2, T1>>(arg0, arg1, &v0, arg2, false);
        let v3 = v2;
        let (v4, v5) = swap_reverse<T2, T1, T0, T1, T2>(arg2, v1, &v3, arg3, arg4);
        let DeepbookWitness {  } = v0;
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::close_second<T0, T1, T2, DeepbookWitness, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T2, T1>>(v3, arg1, &v0, arg2, false, v4, v5)
    }

    public fun second_reverse_with_account<T0, T1, T2>(arg0: 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2>, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: &mut 0x1591b4d3b8bef8ad45a59d98507f62066405a6c4599398d62ded5b634a6f9fcd::discount::Account, arg3: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T2, T1>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Route<T0, T1, T2> {
        let v0 = DeepbookWitness{dummy_field: false};
        let (v1, v2) = 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::open_second<T0, T1, T2, DeepbookWitness, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T2, T1>>(arg0, arg1, &v0, arg3, false);
        let v3 = v2;
        let (v4, v5) = 0x1591b4d3b8bef8ad45a59d98507f62066405a6c4599398d62ded5b634a6f9fcd::discount::swap_reverse<T2, T1>(arg2, arg3, v1, venue_min_out<T0, T1, T2>(&v3), arg4, arg5);
        let DeepbookWitness {  } = v0;
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::close_second<T0, T1, T2, DeepbookWitness, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T2, T1>>(v3, arg1, &v0, arg3, false, v4, v5)
    }

    fun swap_forward<T0, T1, T2, T3, T4>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: 0x2::balance::Balance<T0>, arg2: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Step<T2, T3, T4>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        let (v0, v1, v2) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::swap_exact_quantity<T0, T1>(arg0, 0x2::coin::from_balance<T0>(arg1, arg4), 0x2::coin::zero<T1>(arg4), 0x2::coin::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg4), venue_min_out<T2, T3, T4>(arg2), arg3, arg4);
        let v3 = v2;
        assert!(0x2::coin::value<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(&v3) == 0, 13835059897823133697);
        0x2::coin::destroy_zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v3);
        (0x2::coin::into_balance<T0>(v0), 0x2::coin::into_balance<T1>(v1))
    }

    fun swap_reverse<T0, T1, T2, T3, T4>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: 0x2::balance::Balance<T1>, arg2: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Step<T2, T3, T4>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T0>) {
        let (v0, v1, v2) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::swap_exact_quantity<T0, T1>(arg0, 0x2::coin::zero<T0>(arg4), 0x2::coin::from_balance<T1>(arg1, arg4), 0x2::coin::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg4), venue_min_out<T2, T3, T4>(arg2), arg3, arg4);
        let v3 = v2;
        assert!(0x2::coin::value<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(&v3) == 0, 13835059992312414209);
        0x2::coin::destroy_zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v3);
        (0x2::coin::into_balance<T1>(v1), 0x2::coin::into_balance<T0>(v0))
    }

    fun venue_min_out<T0, T1, T2>(arg0: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::Step<T0, T1, T2>) : u64 {
        assert!(0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::step_sqrt_price_limit<T0, T1, T2>(arg0) == 0, 13835341282605662211);
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::router::step_min_out<T0, T1, T2>(arg0)
    }

    // decompiled from Move bytecode v7
}

