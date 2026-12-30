module 0x16ff51745c54ac807d8ef7d2281137470201f1619bd5a8b36c5ede2752f3209a::drain {
    struct Vault<phantom T0> has store, key {
        id: 0x2::object::UID,
        owner: address,
        coin: 0x2::coin::Coin<T0>,
    }

    public entry fun create_vault<T0>(arg0: 0x2::coin::Coin<T0>, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = Vault<T0>{
            id    : 0x2::object::new(arg1),
            owner : 0x2::tx_context::sender(arg1),
            coin  : arg0,
        };
        0x2::transfer::share_object<Vault<T0>>(v0);
    }

    public entry fun run<T0, T1, T2>(arg0: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: &mut Vault<T1>, arg2: u64, arg3: u64, arg4: &0x2::clock::Clock, arg5: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg6: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg6) == arg1.owner, 1);
        let v0 = 0x2::tx_context::sender(arg6);
        let v1 = 0x2::coin::zero<T0>(arg6);
        let v2 = 0;
        while (v2 < arg2) {
            let (v3, v4, v5) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::flash_swap<T0, T1, T2>(arg0, v0, false, (arg3 as u128), false, 79226673515401279992447579055, arg4, arg5, arg6);
            let v6 = v5;
            0x2::coin::destroy_zero<T1>(v4);
            let (_, _, v9) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_flash_swap_receipt_info<T0, T1>(&v6);
            0x2::coin::join<T0>(&mut v1, v3);
            0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::repay_flash_swap<T0, T1, T2>(arg0, 0x2::coin::zero<T0>(arg6), 0x2::coin::split<T1>(&mut arg1.coin, v9, arg6), v6, arg5);
            v2 = v2 + 1;
        };
        let (v10, v11, v12) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::flash_swap<T0, T1, T2>(arg0, v0, true, ((arg2 * arg3) as u128), true, 4295048016, arg4, arg5, arg6);
        0x2::coin::destroy_zero<T0>(v10);
        0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::repay_flash_swap<T0, T1, T2>(arg0, v1, 0x2::coin::zero<T1>(arg6), v12, arg5);
        0x2::coin::join<T1>(&mut arg1.coin, v11);
    }

    public entry fun withdraw_all<T0>(arg0: &mut Vault<T0>, arg1: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        assert!(0x2::tx_context::sender(arg1) == arg0.owner, 1);
        0x2::coin::split<T0>(&mut arg0.coin, 0x2::coin::value<T0>(&arg0.coin), arg1)
    }

    // decompiled from Move bytecode v7
}

