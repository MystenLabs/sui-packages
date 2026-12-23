module 0xc19a8c2c8195a09a8e3238efff6147dafd6c11088d84f7e923eda9e2f87bbab0::probe {
    struct ProtocolHoldingKey<phantom T0> has copy, drop, store {
        protocol_id: u8,
    }

    struct Vault<phantom T0> has key {
        id: 0x2::object::UID,
        owner: address,
        mode: u8,
        remaining: u64,
        receipt_coin: address,
    }

    struct Opened<phantom T0> has copy, drop {
        owner: address,
        mode: u8,
        holder: address,
        shares: u64,
        receipt_coin: address,
    }

    struct Taken<phantom T0> has copy, drop {
        vault: address,
        owner: address,
        amount: u64,
        remaining: u64,
    }

    fun account<T0>(arg0: &mut Vault<T0>, arg1: u64) {
        assert!(arg1 > 0 && arg1 <= arg0.remaining, 2);
        arg0.remaining = arg0.remaining - arg1;
        let v0 = Taken<T0>{
            vault     : 0x2::object::id_address<Vault<T0>>(arg0),
            owner     : arg0.owner,
            amount    : arg1,
            remaining : arg0.remaining,
        };
        0x2::event::emit<Taken<T0>>(v0);
    }

    fun check<T0>(arg0: &Vault<T0>, arg1: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg1) == arg0.owner, 1);
    }

    public fun collect_balance<T0>(arg0: &mut Vault<T0>, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) {
        check<T0>(arg0, arg2);
        assert!(arg1 > 0, 2);
        0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::redeem_funds<0x2::sui::SUI>(0x2::balance::withdraw_funds_from_object<0x2::sui::SUI>(&mut arg0.id, arg1), arg2), arg0.owner);
    }

    public fun collect_coin<T0>(arg0: &mut Vault<T0>, arg1: 0x2::transfer::Receiving<0x2::coin::Coin<0x2::sui::SUI>>, arg2: &0x2::tx_context::TxContext) {
        check<T0>(arg0, arg2);
        0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::transfer::public_receive<0x2::coin::Coin<0x2::sui::SUI>>(&mut arg0.id, arg1), arg0.owner);
    }

    public fun deposit<T0>(arg0: &0xc63078660d7e3ed001e565b8bd7e2e6eb7313ef809051165cda901621e1db842::registry::LendingRegistry, arg1: &mut 0xc63078660d7e3ed001e565b8bd7e2e6eb7313ef809051165cda901621e1db842::lending_state::LendingState<T0>, arg2: &0x3dbce0f4cbd6325ca81414cc63a82f35e32bb941610b9120fab0997bc70daa3::registry::Registry, arg3: &mut 0x3dbce0f4cbd6325ca81414cc63a82f35e32bb941610b9120fab0997bc70daa3::reserve::TokenReserve<T0>, arg4: 0x2::coin::Coin<T0>, arg5: u64, arg6: u8, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        assert!(arg6 <= 3, 3);
        assert!(arg5 > 0 && 0x2::coin::value<T0>(&arg4) > 0, 2);
        let v0 = if (0x2::object::id_address<0xc63078660d7e3ed001e565b8bd7e2e6eb7313ef809051165cda901621e1db842::registry::LendingRegistry>(arg0) == @0x98307ab7e769b60257f4b12c20e0976fb57bbe898409b568a3044cf94b3f5647) {
            if (0x2::object::id_address<0xc63078660d7e3ed001e565b8bd7e2e6eb7313ef809051165cda901621e1db842::lending_state::LendingState<T0>>(arg1) == @0x11bacb8b84491e096083f871496099d5522dfc115a0314199121e7d9f3ecb5de) {
                if (0x2::object::id_address<0x3dbce0f4cbd6325ca81414cc63a82f35e32bb941610b9120fab0997bc70daa3::registry::Registry>(arg2) == @0xddeb96aeff09698e7fdcdefb6923642d0e2da1febcaf656371cf7e55bb339a0a) {
                    0x2::object::id_address<0x3dbce0f4cbd6325ca81414cc63a82f35e32bb941610b9120fab0997bc70daa3::reserve::TokenReserve<T0>>(arg3) == @0x87b5457e6f842b7109554f93fead63077284f61f341f3a1b032d1462e105cda3
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 5);
        let v1 = 0xc63078660d7e3ed001e565b8bd7e2e6eb7313ef809051165cda901621e1db842::user::deposit_with_min_amount_out<T0>(arg0, arg1, arg2, arg3, 0x2::coin::into_balance<T0>(arg4), arg5, arg7, arg8);
        assert!(0x2::balance::value<0xc63078660d7e3ed001e565b8bd7e2e6eb7313ef809051165cda901621e1db842::lending_state::FToken<T0>>(&v1) >= arg5, 2);
        place<0xc63078660d7e3ed001e565b8bd7e2e6eb7313ef809051165cda901621e1db842::lending_state::FToken<T0>>(v1, arg6, arg8);
    }

    fun key<T0>() : ProtocolHoldingKey<0x2::balance::Balance<T0>> {
        ProtocolHoldingKey<0x2::balance::Balance<T0>>{protocol_id: 8}
    }

    fun place<T0>(arg0: 0x2::balance::Balance<T0>, arg1: u8, arg2: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg2);
        let v1 = 0x2::balance::value<T0>(&arg0);
        assert!(v1 > 0, 2);
        if (arg1 == 0) {
            let v2 = 0x2::coin::from_balance<T0>(arg0, arg2);
            let v3 = Opened<T0>{
                owner        : v0,
                mode         : arg1,
                holder       : v0,
                shares       : v1,
                receipt_coin : 0x2::object::id_address<0x2::coin::Coin<T0>>(&v2),
            };
            0x2::event::emit<Opened<T0>>(v3);
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(v2, v0);
            return
        };
        let v4 = Vault<T0>{
            id           : 0x2::object::new(arg2),
            owner        : v0,
            mode         : arg1,
            remaining    : v1,
            receipt_coin : @0x0,
        };
        let v5 = 0x2::object::id_address<Vault<T0>>(&v4);
        if (arg1 == 1) {
            0x2::dynamic_field::add<ProtocolHoldingKey<0x2::balance::Balance<T0>>, 0x2::balance::Balance<T0>>(&mut v4.id, key<T0>(), arg0);
        } else if (arg1 == 2) {
            0x2::balance::send_funds<T0>(arg0, v5);
        } else {
            assert!(arg1 == 3, 3);
            let v6 = 0x2::coin::from_balance<T0>(arg0, arg2);
            v4.receipt_coin = 0x2::object::id_address<0x2::coin::Coin<T0>>(&v6);
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(v6, v5);
        };
        let v7 = Opened<T0>{
            owner        : v0,
            mode         : arg1,
            holder       : v5,
            shares       : v1,
            receipt_coin : v4.receipt_coin,
        };
        0x2::event::emit<Opened<T0>>(v7);
        0x2::transfer::share_object<Vault<T0>>(v4);
    }

    public fun take<T0>(arg0: &mut Vault<T0>, arg1: u64, arg2: &0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        check<T0>(arg0, arg2);
        assert!(arg0.mode == 1 || arg0.mode == 2, 3);
        account<T0>(arg0, arg1);
        if (arg0.mode == 1) {
            0x2::balance::split<T0>(0x2::dynamic_field::borrow_mut<ProtocolHoldingKey<0x2::balance::Balance<T0>>, 0x2::balance::Balance<T0>>(&mut arg0.id, key<T0>()), arg1)
        } else {
            0x2::balance::redeem_funds<T0>(0x2::balance::withdraw_funds_from_object<T0>(&mut arg0.id, arg1))
        }
    }

    public fun take_coin<T0>(arg0: &mut Vault<T0>, arg1: 0x2::transfer::Receiving<0x2::coin::Coin<T0>>, arg2: &0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        check<T0>(arg0, arg2);
        assert!(arg0.mode == 3, 3);
        let v0 = 0x2::transfer::public_receive<0x2::coin::Coin<T0>>(&mut arg0.id, arg1);
        assert!(0x2::object::id_address<0x2::coin::Coin<T0>>(&v0) == arg0.receipt_coin && 0x2::coin::value<T0>(&v0) == arg0.remaining, 4);
        account<T0>(arg0, 0x2::coin::value<T0>(&v0));
        0x2::coin::into_balance<T0>(v0)
    }

    // decompiled from Move bytecode v7
}

