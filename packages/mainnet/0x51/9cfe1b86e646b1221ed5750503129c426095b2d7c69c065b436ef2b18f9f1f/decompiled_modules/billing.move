module 0x519cfe1b86e646b1221ed5750503129c426095b2d7c69c065b436ef2b18f9f1f::billing {
    struct WorkbenchSettled has copy, drop {
        agent_id: 0x2::object::ID,
        group_id: 0x1::option::Option<0x2::object::ID>,
        debit_kind: u8,
        enclave: address,
        machine: u64,
        operator: address,
        payer_purse: 0x2::object::ID,
        machine_purse: 0x2::object::ID,
        coin: 0x1::type_name::TypeName,
        period: u64,
        minutes: u64,
        price: u64,
        due: u64,
        paid: u64,
        timestamp: u64,
    }

    fun finish_credit<T0>(arg0: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::ReefRegistry, arg1: &mut 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::earnings_purse::EarningsPurse, arg2: 0x2::object::ID, arg3: 0x1::option::Option<0x2::object::ID>, arg4: u8, arg5: address, arg6: u64, arg7: address, arg8: 0x2::object::ID, arg9: u64, arg10: u64, arg11: u64, arg12: u64, arg13: 0x2::balance::Balance<T0>, arg14: u64) {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::earnings_purse::credit_for<0x519cfe1b86e646b1221ed5750503129c426095b2d7c69c065b436ef2b18f9f1f::witness::WorkbenchWitness, T0>(0x519cfe1b86e646b1221ed5750503129c426095b2d7c69c065b436ef2b18f9f1f::witness::w(), arg0, arg1, arg13);
        let v0 = WorkbenchSettled{
            agent_id      : arg2,
            group_id      : arg3,
            debit_kind    : arg4,
            enclave       : arg5,
            machine       : arg6,
            operator      : arg7,
            payer_purse   : arg8,
            machine_purse : 0x2::object::id<0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::earnings_purse::EarningsPurse>(arg1),
            coin          : 0x1::type_name::with_defining_ids<T0>(),
            period        : arg9,
            minutes       : arg10,
            price         : arg11,
            due           : arg12,
            paid          : 0x2::balance::value<T0>(&arg13),
            timestamp     : arg14,
        };
        0x2::event::emit<WorkbenchSettled>(v0);
    }

    public fun max_minutes() : u64 {
        1000000
    }

    public(friend) entry fun settle<T0>(arg0: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::ReefRegistry, arg1: &0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::gate::BillingConfig, arg2: &mut 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::agents::Agent, arg3: &0x519cfe1b86e646b1221ed5750503129c426095b2d7c69c065b436ef2b18f9f1f::machines::Machines, arg4: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg5: &mut 0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::purse::Purse, arg6: &mut 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::earnings_purse::EarningsPurse, arg7: u64, arg8: u64, arg9: u64, arg10: u64, arg11: &0x2::clock::Clock, arg12: &mut 0x2::tx_context::TxContext) {
        0x519cfe1b86e646b1221ed5750503129c426095b2d7c69c065b436ef2b18f9f1f::machines::assert_current(arg3);
        let (v0, v1, v2) = validate_batch(arg3, arg4, arg6, arg8, arg9, arg10, arg11, arg12);
        finish_credit<T0>(arg0, arg6, 0x2::object::id<0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::agents::Agent>(arg2), 0x1::option::none<0x2::object::ID>(), 4, 0x2::tx_context::sender(arg12), arg8, v1, 0x2::object::id<0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::purse::Purse>(arg5), arg7, arg9, arg10, v2, 0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::settlement::charge_agent_for<0x519cfe1b86e646b1221ed5750503129c426095b2d7c69c065b436ef2b18f9f1f::witness::WorkbenchWitness, T0>(0x519cfe1b86e646b1221ed5750503129c426095b2d7c69c065b436ef2b18f9f1f::witness::w(), arg0, arg1, arg2, arg5, 4, v0, arg7, v2, arg11, arg12), 0x2::clock::timestamp_ms(arg11));
    }

    public(friend) entry fun settle_group<T0>(arg0: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::ReefRegistry, arg1: &0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::gate::BillingConfig, arg2: &mut 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup, arg3: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database, arg4: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::roles::RoleRegistry, arg5: &mut 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::agents::Agent, arg6: u8, arg7: &0x519cfe1b86e646b1221ed5750503129c426095b2d7c69c065b436ef2b18f9f1f::machines::Machines, arg8: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg9: &mut 0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::purse::Purse, arg10: &mut 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::earnings_purse::EarningsPurse, arg11: u64, arg12: u64, arg13: u64, arg14: u64, arg15: &0x2::clock::Clock, arg16: &mut 0x2::tx_context::TxContext) {
        0x519cfe1b86e646b1221ed5750503129c426095b2d7c69c065b436ef2b18f9f1f::machines::assert_current(arg7);
        assert!(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::agents::serves(arg2, arg3, arg4, arg5), 8);
        let (v0, v1, v2) = validate_batch(arg7, arg8, arg10, arg12, arg13, arg14, arg15, arg16);
        finish_credit<T0>(arg0, arg10, 0x2::object::id<0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::agents::Agent>(arg5), 0x1::option::some<0x2::object::ID>(0x2::object::id<0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup>(arg2)), 7, 0x2::tx_context::sender(arg16), arg12, v1, 0x2::object::id<0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::purse::Purse>(arg9), arg11, arg13, arg14, v2, 0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::settlement::charge_group_agent_for<0x519cfe1b86e646b1221ed5750503129c426095b2d7c69c065b436ef2b18f9f1f::witness::WorkbenchWitness, T0>(0x519cfe1b86e646b1221ed5750503129c426095b2d7c69c065b436ef2b18f9f1f::witness::w(), arg0, arg1, arg2, arg3, arg4, arg5, arg9, arg6, 16, 7, 0x1::option::none<address>(), v0, arg11, v2, arg15, arg16), 0x2::clock::timestamp_ms(arg15));
    }

    fun validate_batch(arg0: &0x519cfe1b86e646b1221ed5750503129c426095b2d7c69c065b436ef2b18f9f1f::machines::Machines, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg2: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::earnings_purse::EarningsPurse, arg3: u64, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) : (u64, address, u64) {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::assert_current(arg1);
        let v0 = 0x2::tx_context::sender(arg7);
        assert!(0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::is_trusted(arg1, v0, arg6), 5);
        let v1 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::key(arg1, v0);
        let v2 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::key_node(&v1);
        let v3 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::node(arg1, v2);
        assert!(0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::node_kind(&v3) == 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::kind_intelligence(), 5);
        assert!(0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::is_attested(arg1, v0), 6);
        assert!(0x519cfe1b86e646b1221ed5750503129c426095b2d7c69c065b436ef2b18f9f1f::machines::is_usable(arg0, arg1, arg3, arg6) && 0x519cfe1b86e646b1221ed5750503129c426095b2d7c69c065b436ef2b18f9f1f::machines::is_attested(arg0, arg3), 1);
        let v4 = 0x519cfe1b86e646b1221ed5750503129c426095b2d7c69c065b436ef2b18f9f1f::machines::machine(arg0, arg3);
        assert!(0x2::object::id<0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::earnings_purse::EarningsPurse>(arg2) == 0x519cfe1b86e646b1221ed5750503129c426095b2d7c69c065b436ef2b18f9f1f::machines::earnings_purse(&v4), 4);
        assert!(arg4 > 0 && arg4 <= 1000000, 2);
        assert!(arg5 > 0 && arg5 <= 0x519cfe1b86e646b1221ed5750503129c426095b2d7c69c065b436ef2b18f9f1f::machines::price(&v4), 2);
        assert!(arg5 <= 0x519cfe1b86e646b1221ed5750503129c426095b2d7c69c065b436ef2b18f9f1f::machines::minute_price(arg0, arg3), 3);
        let v5 = 0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::coins::micro_down((arg4 as u128) * (arg5 as u128));
        assert!(v5 > 0, 2);
        (v2, 0x519cfe1b86e646b1221ed5750503129c426095b2d7c69c065b436ef2b18f9f1f::machines::operator(&v4), v5)
    }

    // decompiled from Move bytecode v7
}

