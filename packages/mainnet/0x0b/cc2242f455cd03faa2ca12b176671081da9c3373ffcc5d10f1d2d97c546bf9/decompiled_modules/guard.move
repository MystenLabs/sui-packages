module 0xbcc2242f455cd03faa2ca12b176671081da9c3373ffcc5d10f1d2d97c546bf9::guard {
    public fun assert_alphalend_debt(arg0: &mut 0xd631cd66138909636fc3f73ed75820d0c5b76332d1644608ed1c85ea2b8219b4::alpha_lending::LendingProtocol, arg1: u64, arg2: 0x2::object::ID, arg3: &0x2::clock::Clock, arg4: u64) {
        let v0 = 0xd631cd66138909636fc3f73ed75820d0c5b76332d1644608ed1c85ea2b8219b4::alpha_lending::get_borrow_amount(arg0, arg1, arg2, arg3);
        assert!(v0 > 0 && v0 >= arg4, 1);
    }

    public fun assert_alphalend_position(arg0: &mut 0xd631cd66138909636fc3f73ed75820d0c5b76332d1644608ed1c85ea2b8219b4::alpha_lending::LendingProtocol, arg1: 0x2::object::ID, arg2: &0x2::clock::Clock, arg3: u64, arg4: u64, arg5: u64, arg6: u64) {
        let v0 = 0xd631cd66138909636fc3f73ed75820d0c5b76332d1644608ed1c85ea2b8219b4::alpha_lending::get_borrow_amount(arg0, arg3, arg1, arg2);
        assert!(v0 > 0 && v0 >= arg4, 1);
        let v1 = 0xd631cd66138909636fc3f73ed75820d0c5b76332d1644608ed1c85ea2b8219b4::alpha_lending::get_collateral_amount(arg0, arg5, arg1, arg2);
        assert!(v1 > 0 && v1 >= arg6, 5);
    }

    public fun assert_pebble_vault_active<T0, T1>(arg0: &0x937156ee38d5c0a9e061dedd549867aeee88c478fad7f3213b66ca4f95906743::vault_market::VaultMarket<T0, T1>, arg1: u128) {
        assert!(!0xdb1caa95193a0bda87e56a9aaf9878672ca8bea7039447e5c789a572a0621969::tick_math::is_cold(0x937156ee38d5c0a9e061dedd549867aeee88c478fad7f3213b66ca4f95906743::vault_market::get_top_tick<T0, T1>(arg0)) || 0x937156ee38d5c0a9e061dedd549867aeee88c478fad7f3213b66ca4f95906743::vault_market::absorbed_debt_amount<T0, T1>(arg0) > 0, 1);
        assert!(0x937156ee38d5c0a9e061dedd549867aeee88c478fad7f3213b66ca4f95906743::vault_market::get_total_borrow<T0, T1>(arg0) >= arg1, 1);
    }

    public fun assert_pebble_vault_top_tick<T0, T1>(arg0: &0x937156ee38d5c0a9e061dedd549867aeee88c478fad7f3213b66ca4f95906743::vault_market::VaultMarket<T0, T1>, arg1: u32, arg2: bool, arg3: u128) {
        let v0 = 0x937156ee38d5c0a9e061dedd549867aeee88c478fad7f3213b66ca4f95906743::vault_market::get_top_tick<T0, T1>(arg0);
        assert!(!0xdb1caa95193a0bda87e56a9aaf9878672ca8bea7039447e5c789a572a0621969::tick_math::is_cold(v0), 1);
        let v1 = 0xdb1caa95193a0bda87e56a9aaf9878672ca8bea7039447e5c789a572a0621969::tick_math::tick(arg1, arg2);
        assert!(0xdb1caa95193a0bda87e56a9aaf9878672ca8bea7039447e5c789a572a0621969::tick_math::ge(v0, v1), 1);
        0xdb1caa95193a0bda87e56a9aaf9878672ca8bea7039447e5c789a572a0621969::tick_math::diff_u32(v0, v1);
        assert!(0x937156ee38d5c0a9e061dedd549867aeee88c478fad7f3213b66ca4f95906743::vault_market::get_total_borrow<T0, T1>(arg0) >= arg3, 1);
    }

    // decompiled from Move bytecode v7
}

