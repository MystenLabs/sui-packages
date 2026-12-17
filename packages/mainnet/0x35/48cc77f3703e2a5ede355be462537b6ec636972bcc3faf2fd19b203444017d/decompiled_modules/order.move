module 0x3548cc77f3703e2a5ede355be462537b6ec636972bcc3faf2fd19b203444017d::order {
    struct Order<phantom T0, phantom T1> has key {
        id: 0x2::object::UID,
        owner: address,
        recipient: address,
        trigger: 0x3548cc77f3703e2a5ede355be462537b6ec636972bcc3faf2fd19b203444017d::trigger::Trigger,
        balance: 0x2::balance::Balance<T0>,
        floor: 0x3548cc77f3703e2a5ede355be462537b6ec636972bcc3faf2fd19b203444017d::price::Price,
        fee: 0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::bps::Bps,
        fills_left: u64,
        next_fill_at_ms: u64,
        expires_at_ms: u64,
        filled_input: u64,
        filled_output: u64,
    }

    struct Fill<phantom T0, phantom T1> {
        order_id: 0x2::object::ID,
        input: u64,
    }

    public fun new<T0, T1>(arg0: &0x3548cc77f3703e2a5ede355be462537b6ec636972bcc3faf2fd19b203444017d::fee_rate::FeeRate, arg1: &0xb4c52669d7a07ce26d8fc91ba577b0a05f1f3d0cb9b1ba230c6419fb7ddd55fd::package_version::PackageVersion<0x3548cc77f3703e2a5ede355be462537b6ec636972bcc3faf2fd19b203444017d::blast_orders::BLAST_ORDERS>, arg2: 0x2::coin::Coin<T0>, arg3: 0x3548cc77f3703e2a5ede355be462537b6ec636972bcc3faf2fd19b203444017d::trigger::Trigger, arg4: 0x3548cc77f3703e2a5ede355be462537b6ec636972bcc3faf2fd19b203444017d::price::Price, arg5: address, arg6: u64, arg7: u64, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) : Order<T0, T1> {
        0xb4c52669d7a07ce26d8fc91ba577b0a05f1f3d0cb9b1ba230c6419fb7ddd55fd::package_version::assert_current<0x3548cc77f3703e2a5ede355be462537b6ec636972bcc3faf2fd19b203444017d::blast_orders::BLAST_ORDERS>(arg1, 1);
        0xb4c52669d7a07ce26d8fc91ba577b0a05f1f3d0cb9b1ba230c6419fb7ddd55fd::package_version::assert_not_paused<0x3548cc77f3703e2a5ede355be462537b6ec636972bcc3faf2fd19b203444017d::blast_orders::BLAST_ORDERS>(arg1, 1);
        let v0 = 0x3548cc77f3703e2a5ede355be462537b6ec636972bcc3faf2fd19b203444017d::fee_rate::fee(arg0);
        assert!(arg7 == 0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::bps::value(v0), 7);
        assert!(arg5 != @0x0, 1);
        assert!(0x1::type_name::with_original_ids<T0>() != 0x1::type_name::with_original_ids<T1>(), 0);
        let v1 = 0x3548cc77f3703e2a5ede355be462537b6ec636972bcc3faf2fd19b203444017d::trigger::stop(&arg3);
        let v2 = &v1;
        assert!(0x1::option::is_none<0x3548cc77f3703e2a5ede355be462537b6ec636972bcc3faf2fd19b203444017d::price::Price>(v2) || 0x3548cc77f3703e2a5ede355be462537b6ec636972bcc3faf2fd19b203444017d::price::is_at_least(0x1::option::borrow<0x3548cc77f3703e2a5ede355be462537b6ec636972bcc3faf2fd19b203444017d::price::Price>(v2), &arg4), 19);
        let v3 = 0x2::clock::timestamp_ms(arg8);
        assert!(arg6 > v3 && arg6 - v3 <= 31622400000, 3);
        let v4 = 0x3548cc77f3703e2a5ede355be462537b6ec636972bcc3faf2fd19b203444017d::trigger::fills(&arg3);
        assert!((v4 - 1) * 0x3548cc77f3703e2a5ede355be462537b6ec636972bcc3faf2fd19b203444017d::trigger::interval_duration_ms(&arg3) < arg6 - v3, 5);
        let v5 = 0x2::coin::value<T0>(&arg2);
        assert!(v5 >= v4, 6);
        let v6 = Order<T0, T1>{
            id              : 0x2::object::new(arg9),
            owner           : 0x2::tx_context::sender(arg9),
            recipient       : arg5,
            trigger         : arg3,
            balance         : 0x2::coin::into_balance<T0>(arg2),
            floor           : arg4,
            fee             : v0,
            fills_left      : v4,
            next_fill_at_ms : v3,
            expires_at_ms   : arg6,
            filled_input    : 0,
            filled_output   : 0,
        };
        0x3548cc77f3703e2a5ede355be462537b6ec636972bcc3faf2fd19b203444017d::events::order_created<T0, T1>(0x2::object::uid_to_inner(&v6.id), arg5, arg3, v5, arg4, arg6, 0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::bps::value(v0));
        v6
    }

    public fun fee<T0, T1>(arg0: &Order<T0, T1>) : 0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::bps::Bps {
        arg0.fee
    }

    public fun balance_value<T0, T1>(arg0: &Order<T0, T1>) : u64 {
        0x2::balance::value<T0>(&arg0.balance)
    }

    public fun cancel<T0, T1>(arg0: Order<T0, T1>, arg1: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        assert!(arg0.owner == 0x2::tx_context::sender(arg1), 10);
        0x2::coin::from_balance<T0>(delete_into_refund<T0, T1>(arg0, true), arg1)
    }

    fun delete_into_refund<T0, T1>(arg0: Order<T0, T1>, arg1: bool) : 0x2::balance::Balance<T0> {
        let Order {
            id              : v0,
            owner           : _,
            recipient       : _,
            trigger         : _,
            balance         : v4,
            floor           : _,
            fee             : _,
            fills_left      : _,
            next_fill_at_ms : _,
            expires_at_ms   : _,
            filled_input    : _,
            filled_output   : _,
        } = arg0;
        let v12 = v4;
        let v13 = v0;
        0x2::object::delete(v13);
        0x3548cc77f3703e2a5ede355be462537b6ec636972bcc3faf2fd19b203444017d::events::order_closed<T0, T1>(0x2::object::uid_to_inner(&v13), 0x2::balance::value<T0>(&v12), arg1);
        v12
    }

    public fun expires_at_ms<T0, T1>(arg0: &Order<T0, T1>) : u64 {
        arg0.expires_at_ms
    }

    public fun filled_input<T0, T1>(arg0: &Order<T0, T1>) : u64 {
        arg0.filled_input
    }

    public fun filled_output<T0, T1>(arg0: &Order<T0, T1>) : u64 {
        arg0.filled_output
    }

    public fun fills_left<T0, T1>(arg0: &Order<T0, T1>) : u64 {
        arg0.fills_left
    }

    public fun floor<T0, T1>(arg0: &Order<T0, T1>) : 0x3548cc77f3703e2a5ede355be462537b6ec636972bcc3faf2fd19b203444017d::price::Price {
        arg0.floor
    }

    public fun trigger<T0, T1>(arg0: &Order<T0, T1>) : 0x3548cc77f3703e2a5ede355be462537b6ec636972bcc3faf2fd19b203444017d::trigger::Trigger {
        arg0.trigger
    }

    public fun next_fill_at_ms<T0, T1>(arg0: &Order<T0, T1>) : u64 {
        arg0.next_fill_at_ms
    }

    public fun next_slice<T0, T1>(arg0: &Order<T0, T1>) : u64 {
        if (arg0.fills_left == 0) {
            0
        } else {
            0x2::balance::value<T0>(&arg0.balance) / arg0.fills_left
        }
    }

    public fun owner<T0, T1>(arg0: &Order<T0, T1>) : address {
        arg0.owner
    }

    public fun recipient<T0, T1>(arg0: &Order<T0, T1>) : address {
        arg0.recipient
    }

    public fun retire<T0, T1>(arg0: Order<T0, T1>, arg1: &0x2::clock::Clock, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.fills_left == 0 || 0x2::clock::timestamp_ms(arg1) >= arg0.expires_at_ms, 16);
        let v0 = delete_into_refund<T0, T1>(arg0, false);
        if (0x2::balance::value<T0>(&v0) == 0) {
            0x2::balance::destroy_zero<T0>(v0);
        } else {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(v0, arg2), arg0.owner);
        };
    }

    public fun settle_fill<T0, T1>(arg0: &mut Order<T0, T1>, arg1: &0xb4c52669d7a07ce26d8fc91ba577b0a05f1f3d0cb9b1ba230c6419fb7ddd55fd::package_version::PackageVersion<0x3548cc77f3703e2a5ede355be462537b6ec636972bcc3faf2fd19b203444017d::blast_orders::BLAST_ORDERS>, arg2: &0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::blast_treasury::Treasury, arg3: Fill<T0, T1>, arg4: 0x2::coin::Coin<T1>, arg5: &mut 0x2::tx_context::TxContext) {
        0xb4c52669d7a07ce26d8fc91ba577b0a05f1f3d0cb9b1ba230c6419fb7ddd55fd::package_version::assert_current<0x3548cc77f3703e2a5ede355be462537b6ec636972bcc3faf2fd19b203444017d::blast_orders::BLAST_ORDERS>(arg1, 1);
        let Fill {
            order_id : v0,
            input    : v1,
        } = arg3;
        assert!(v0 == 0x2::object::uid_to_inner(&arg0.id), 14);
        let v2 = 0x2::coin::value<T1>(&arg4);
        assert!(0x3548cc77f3703e2a5ede355be462537b6ec636972bcc3faf2fd19b203444017d::price::is_met_by(&arg0.floor, v1, v2), 15);
        let v3 = 0x3548cc77f3703e2a5ede355be462537b6ec636972bcc3faf2fd19b203444017d::fee_rate::half_fee_down(arg0.fee, v2);
        arg0.filled_input = arg0.filled_input + v1;
        arg0.filled_output = arg0.filled_output + v2;
        if (v3 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(0x2::coin::split<T1>(&mut arg4, v3, arg5), 0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::blast_treasury::destination(arg2));
        };
        0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(arg4, arg0.recipient);
        0x3548cc77f3703e2a5ede355be462537b6ec636972bcc3faf2fd19b203444017d::events::order_filled<T0, T1>(v0, v1, v2, 0x3548cc77f3703e2a5ede355be462537b6ec636972bcc3faf2fd19b203444017d::fee_rate::half_fee_down(arg0.fee, v1), v3, arg0.fills_left);
    }

    public fun share<T0, T1>(arg0: Order<T0, T1>) {
        0x2::transfer::share_object<Order<T0, T1>>(arg0);
    }

    public fun take_slice<T0, T1>(arg0: &mut Order<T0, T1>, arg1: &0xb4c52669d7a07ce26d8fc91ba577b0a05f1f3d0cb9b1ba230c6419fb7ddd55fd::package_version::PackageVersion<0x3548cc77f3703e2a5ede355be462537b6ec636972bcc3faf2fd19b203444017d::blast_orders::BLAST_ORDERS>, arg2: &0xb4c52669d7a07ce26d8fc91ba577b0a05f1f3d0cb9b1ba230c6419fb7ddd55fd::blast_acl::AdminWitness<0x3548cc77f3703e2a5ede355be462537b6ec636972bcc3faf2fd19b203444017d::blast_orders::OrderKeeper>, arg3: &0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::blast_treasury::Treasury, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : (Fill<T0, T1>, 0x2::coin::Coin<T0>) {
        0xb4c52669d7a07ce26d8fc91ba577b0a05f1f3d0cb9b1ba230c6419fb7ddd55fd::package_version::assert_current<0x3548cc77f3703e2a5ede355be462537b6ec636972bcc3faf2fd19b203444017d::blast_orders::BLAST_ORDERS>(arg1, 1);
        0xb4c52669d7a07ce26d8fc91ba577b0a05f1f3d0cb9b1ba230c6419fb7ddd55fd::package_version::assert_not_paused<0x3548cc77f3703e2a5ede355be462537b6ec636972bcc3faf2fd19b203444017d::blast_orders::BLAST_ORDERS>(arg1, 2);
        assert!(arg0.fills_left > 0, 11);
        let v0 = 0x2::clock::timestamp_ms(arg4);
        assert!(v0 < arg0.expires_at_ms, 12);
        assert!(v0 >= arg0.next_fill_at_ms, 13);
        let v1 = 0x2::balance::value<T0>(&arg0.balance) / arg0.fills_left;
        let v2 = 0x3548cc77f3703e2a5ede355be462537b6ec636972bcc3faf2fd19b203444017d::fee_rate::half_fee_down(arg0.fee, v1);
        arg0.fills_left = arg0.fills_left - 1;
        arg0.next_fill_at_ms = v0 + 0x3548cc77f3703e2a5ede355be462537b6ec636972bcc3faf2fd19b203444017d::trigger::interval_duration_ms(&arg0.trigger);
        let v3 = 0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg0.balance, v1), arg5);
        if (v2 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::split<T0>(&mut v3, v2, arg5), 0xd70a8d11582fd1997380bc59bfd56a2f9028ebe11da74514ea3d386258d932fc::blast_treasury::destination(arg3));
        };
        let v4 = Fill<T0, T1>{
            order_id : 0x2::object::uid_to_inner(&arg0.id),
            input    : v1,
        };
        (v4, v3)
    }

    // decompiled from Move bytecode v7
}

