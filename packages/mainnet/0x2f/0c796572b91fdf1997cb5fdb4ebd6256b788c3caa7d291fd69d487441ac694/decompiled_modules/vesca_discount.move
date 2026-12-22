module 0x78a13a0eb94d4370ad8e4f3c238b83c5e61a866350ca233e3811131c07de42df::vesca_discount {
    public fun discount_bps(arg0: &0x78a13a0eb94d4370ad8e4f3c238b83c5e61a866350ca233e3811131c07de42df::market::Market, arg1: 0x2::object::ID, arg2: &0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::VeScaTable, arg3: &0x2::clock::Clock) : u64 {
        0x78a13a0eb94d4370ad8e4f3c238b83c5e61a866350ca233e3811131c07de42df::market::discount_bps(arg0, 0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::ve_sca_amount(arg1, arg2, arg3))
    }

    public fun quote<T0: store + key>(arg0: &0x78a13a0eb94d4370ad8e4f3c238b83c5e61a866350ca233e3811131c07de42df::market::Market, arg1: 0x2::object::ID, arg2: 0x2::object::ID, arg3: &0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::VeScaTable, arg4: &0x2::clock::Clock) : (u64, u64) {
        let (v0, v1) = 0x78a13a0eb94d4370ad8e4f3c238b83c5e61a866350ca233e3811131c07de42df::market::quote<T0>(arg0, arg1);
        (v0, 0x78a13a0eb94d4370ad8e4f3c238b83c5e61a866350ca233e3811131c07de42df::fee::after_discount(v1, discount_bps(arg0, arg2, arg3, arg4)))
    }

    public fun buy<T0: store + key>(arg0: &mut 0x78a13a0eb94d4370ad8e4f3c238b83c5e61a866350ca233e3811131c07de42df::market::Market, arg1: &mut 0x2::kiosk::Kiosk, arg2: 0x2::object::ID, arg3: 0x2::object::ID, arg4: &0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::VeScaKey, arg5: &0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::VeScaTable, arg6: 0x2::coin::Coin<0x2::sui::SUI>, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : (T0, 0x2::transfer_policy::TransferRequest<T0>) {
        0x78a13a0eb94d4370ad8e4f3c238b83c5e61a866350ca233e3811131c07de42df::market::buy_discounted<T0>(arg0, arg1, arg2, arg3, discount_bps(arg0, 0x2::object::id<0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::VeScaKey>(arg4), arg5, arg7), arg6, arg8)
    }

    public fun buy_held<T0: store + key>(arg0: &mut 0x78a13a0eb94d4370ad8e4f3c238b83c5e61a866350ca233e3811131c07de42df::market::Market, arg1: 0x2::object::ID, arg2: 0x2::object::ID, arg3: &0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::VeScaKey, arg4: &0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::VeScaTable, arg5: 0x2::coin::Coin<0x2::sui::SUI>, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) : T0 {
        0x78a13a0eb94d4370ad8e4f3c238b83c5e61a866350ca233e3811131c07de42df::market::buy_held_discounted<T0>(arg0, arg1, arg2, discount_bps(arg0, 0x2::object::id<0xcfe2d87aa5712b67cad2732edb6a2201bfdf592377e5c0968b7cb02099bd8e21::ve_sca::VeScaKey>(arg3), arg4, arg6), arg5, arg7)
    }

    // decompiled from Move bytecode v6
}

