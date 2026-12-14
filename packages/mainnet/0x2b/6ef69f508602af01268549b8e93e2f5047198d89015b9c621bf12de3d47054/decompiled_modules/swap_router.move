module 0x4911b95a7c10a5b6bb4d47bb565447ce0e01c96ba6a697d2e02b2ae9057a25eb::swap_router {
    public fun swap_exact_x_to_y<T0, T1>(arg0: &mut 0xc263060d3cbb4155057f0010f92f63ca56d5121c298d01f7a33607342ec299b0::universal_router::Route, arg1: &0x3ff9de33db46741d6b9abf0b02e3ea4c6f1815a3bfc2830c0fd9637c93089839::config::Config, arg2: &mut 0x3ff9de33db46741d6b9abf0b02e3ea4c6f1815a3bfc2830c0fd9637c93089839::pool::Pool<T0, T1>, arg3: 0x3ff9de33db46741d6b9abf0b02e3ea4c6f1815a3bfc2830c0fd9637c93089839::quote::Quote<T0, T1>, arg4: vector<vector<u8>>, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        let v0 = 0xc263060d3cbb4155057f0010f92f63ca56d5121c298d01f7a33607342ec299b0::universal_router::borrow_mut_current_path<T0, T1>(arg0);
        let v1 = 0xc263060d3cbb4155057f0010f92f63ca56d5121c298d01f7a33607342ec299b0::universal_router::take_coin_in<T0, T1>(v0);
        0xc263060d3cbb4155057f0010f92f63ca56d5121c298d01f7a33607342ec299b0::utils::refund_if_necessary<T0>(v1, 0x2::tx_context::sender(arg6));
        0xc263060d3cbb4155057f0010f92f63ca56d5121c298d01f7a33607342ec299b0::universal_router::fill_coin_out<T0, T1>(v0, 0x3ff9de33db46741d6b9abf0b02e3ea4c6f1815a3bfc2830c0fd9637c93089839::swap::swap_x_to_y<T0, T1>(arg1, arg2, &mut v1, arg3, arg4, arg5, arg6));
    }

    public fun swap_exact_y_to_x<T0, T1>(arg0: &mut 0xc263060d3cbb4155057f0010f92f63ca56d5121c298d01f7a33607342ec299b0::universal_router::Route, arg1: &0x3ff9de33db46741d6b9abf0b02e3ea4c6f1815a3bfc2830c0fd9637c93089839::config::Config, arg2: &mut 0x3ff9de33db46741d6b9abf0b02e3ea4c6f1815a3bfc2830c0fd9637c93089839::pool::Pool<T0, T1>, arg3: 0x3ff9de33db46741d6b9abf0b02e3ea4c6f1815a3bfc2830c0fd9637c93089839::quote::Quote<T1, T0>, arg4: vector<vector<u8>>, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        let v0 = 0xc263060d3cbb4155057f0010f92f63ca56d5121c298d01f7a33607342ec299b0::universal_router::borrow_mut_current_path<T1, T0>(arg0);
        let v1 = 0xc263060d3cbb4155057f0010f92f63ca56d5121c298d01f7a33607342ec299b0::universal_router::take_coin_in<T1, T0>(v0);
        0xc263060d3cbb4155057f0010f92f63ca56d5121c298d01f7a33607342ec299b0::utils::refund_if_necessary<T1>(v1, 0x2::tx_context::sender(arg6));
        0xc263060d3cbb4155057f0010f92f63ca56d5121c298d01f7a33607342ec299b0::universal_router::fill_coin_out<T1, T0>(v0, 0x3ff9de33db46741d6b9abf0b02e3ea4c6f1815a3bfc2830c0fd9637c93089839::swap::swap_y_to_x<T0, T1>(arg1, arg2, &mut v1, arg3, arg4, arg5, arg6));
    }

    // decompiled from Move bytecode v7
}

