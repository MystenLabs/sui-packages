module 0x87b342bfc050cdd267d9f3f7f2e2e7294db153d4a62837c80d39276552a8a6d5::royalty_advance {
    struct RoyaltyAdvanceOffer<phantom T0> has key {
        id: 0x2::object::UID,
        pool_id: 0x2::object::ID,
        payment: 0x2::balance::Balance<T0>,
        provider: address,
        owner: address,
        shares: u64,
        terms: 0x7126c9dd7b97bc90e2250bdaee5e3c98a3e400ca0a1f9c0f1a2c31adc8a62fb2::royalty_grant::RoyaltyGrantTerms,
        expires_at_ms: u64,
    }

    struct RoyaltyAdvanceOfferProviderCap has store, key {
        id: 0x2::object::UID,
        offer_id: 0x2::object::ID,
    }

    struct RoyaltyAdvanceOfferProviderCapKey has copy, drop, store {
        dummy_field: bool,
    }

    struct RoyaltyAdvanceOfferCreatedEvent<phantom T0> has copy, drop {
        offer_id: 0x2::object::ID,
        pool_id: 0x2::object::ID,
        provider: address,
        owner: address,
        value: u64,
        shares: u64,
        recipient_share_bps: u16,
        repayment_value: 0x1::option::Option<u64>,
        duration_ms: 0x1::option::Option<u64>,
        expires_at_ms: u64,
    }

    struct RoyaltyAdvanceOfferAcceptedEvent has copy, drop {
        offer_id: 0x2::object::ID,
        grant_id: 0x2::object::ID,
        provider: address,
        owner: address,
        value: u64,
    }

    struct RoyaltyAdvanceOfferCancelledEvent has copy, drop {
        offer_id: 0x2::object::ID,
        provider: address,
        value: u64,
    }

    public fun new<T0>(arg0: &0xa0299233f3ce0aae2ecc8cdac0c8a0567296a36884b27014f60039e88a394b0d::royalty_pool::RoyaltyPool<T0>, arg1: 0x2::balance::Balance<T0>, arg2: address, arg3: address, arg4: u64, arg5: 0x7126c9dd7b97bc90e2250bdaee5e3c98a3e400ca0a1f9c0f1a2c31adc8a62fb2::royalty_grant::RoyaltyGrantTerms, arg6: u64, arg7: &mut 0x2::tx_context::TxContext) : (RoyaltyAdvanceOffer<T0>, RoyaltyAdvanceOfferProviderCap) {
        let v0 = 0x2::balance::value<T0>(&arg1);
        assert!(v0 > 0, 0);
        assert!(arg4 > 0, 1);
        assert!(arg6 > 0x2::clock::timestamp_ms(0x2::clock::borrow()), 2);
        let v1 = 0x2::object::id<0xa0299233f3ce0aae2ecc8cdac0c8a0567296a36884b27014f60039e88a394b0d::royalty_pool::RoyaltyPool<T0>>(arg0);
        let v2 = 0x2::object::new(arg7);
        let v3 = 0x2::object::uid_to_inner(&v2);
        let v4 = RoyaltyAdvanceOfferProviderCapKey{dummy_field: false};
        let v5 = RoyaltyAdvanceOfferProviderCap{
            id       : 0x2::derived_object::claim<RoyaltyAdvanceOfferProviderCapKey>(&mut v2, v4),
            offer_id : v3,
        };
        let v6 = RoyaltyAdvanceOfferCreatedEvent<T0>{
            offer_id            : v3,
            pool_id             : v1,
            provider            : arg2,
            owner               : arg3,
            value               : v0,
            shares              : arg4,
            recipient_share_bps : 0xc470410a4790a5a4a5af09599e3ffb5b2ed47433e265ce6f19c7160ab9ebb266::bps::value(0x7126c9dd7b97bc90e2250bdaee5e3c98a3e400ca0a1f9c0f1a2c31adc8a62fb2::royalty_grant::royalty_grant_terms_recipient_share(&arg5)),
            repayment_value     : 0x7126c9dd7b97bc90e2250bdaee5e3c98a3e400ca0a1f9c0f1a2c31adc8a62fb2::royalty_grant::royalty_grant_terms_repayment_value(&arg5),
            duration_ms         : 0x7126c9dd7b97bc90e2250bdaee5e3c98a3e400ca0a1f9c0f1a2c31adc8a62fb2::royalty_grant::royalty_grant_terms_duration_ms(&arg5),
            expires_at_ms       : arg6,
        };
        0x2::event::emit<RoyaltyAdvanceOfferCreatedEvent<T0>>(v6);
        let v7 = RoyaltyAdvanceOffer<T0>{
            id            : v2,
            pool_id       : v1,
            payment       : arg1,
            provider      : arg2,
            owner         : arg3,
            shares        : arg4,
            terms         : arg5,
            expires_at_ms : arg6,
        };
        (v7, v5)
    }

    public fun accept<T0>(arg0: RoyaltyAdvanceOffer<T0>, arg1: &mut 0xa0299233f3ce0aae2ecc8cdac0c8a0567296a36884b27014f60039e88a394b0d::royalty_pool::RoyaltyPool<T0>, arg2: 0xa0299233f3ce0aae2ecc8cdac0c8a0567296a36884b27014f60039e88a394b0d::royalty_pool_stake::RoyaltyPoolStake, arg3: &0x2::accumulator::AccumulatorRoot, arg4: &mut 0x2::tx_context::TxContext) : (0x7126c9dd7b97bc90e2250bdaee5e3c98a3e400ca0a1f9c0f1a2c31adc8a62fb2::royalty_grant::RoyaltyGrant<T0>, 0x7126c9dd7b97bc90e2250bdaee5e3c98a3e400ca0a1f9c0f1a2c31adc8a62fb2::royalty_grant::RoyaltyGrantOwnerCap) {
        let RoyaltyAdvanceOffer {
            id            : v0,
            pool_id       : v1,
            payment       : v2,
            provider      : v3,
            owner         : v4,
            shares        : v5,
            terms         : v6,
            expires_at_ms : v7,
        } = arg0;
        let v8 = v2;
        let v9 = v0;
        assert!(0x2::object::id<0xa0299233f3ce0aae2ecc8cdac0c8a0567296a36884b27014f60039e88a394b0d::royalty_pool::RoyaltyPool<T0>>(arg1) == v1, 6);
        assert!(0x2::clock::timestamp_ms(0x2::clock::borrow()) < v7, 2);
        assert!(0xa0299233f3ce0aae2ecc8cdac0c8a0567296a36884b27014f60039e88a394b0d::royalty_pool_stake::value(&arg2) == v5, 3);
        0x2::balance::send_funds<T0>(v8, v4);
        let (v10, v11, v12) = 0x7126c9dd7b97bc90e2250bdaee5e3c98a3e400ca0a1f9c0f1a2c31adc8a62fb2::royalty_grant::new_active<T0>(arg1, arg2, v4, v3, v6, arg3, arg4);
        let v13 = v10;
        0x2::transfer::public_transfer<0x7126c9dd7b97bc90e2250bdaee5e3c98a3e400ca0a1f9c0f1a2c31adc8a62fb2::royalty_grant::RoyaltyGrantRecipientCap>(v12, v3);
        let v14 = RoyaltyAdvanceOfferAcceptedEvent{
            offer_id : 0x2::object::uid_to_inner(&v9),
            grant_id : 0x2::object::id<0x7126c9dd7b97bc90e2250bdaee5e3c98a3e400ca0a1f9c0f1a2c31adc8a62fb2::royalty_grant::RoyaltyGrant<T0>>(&v13),
            provider : v3,
            owner    : v4,
            value    : 0x2::balance::value<T0>(&v8),
        };
        0x2::event::emit<RoyaltyAdvanceOfferAcceptedEvent>(v14);
        0x2::object::delete(v9);
        (v13, v11)
    }

    public fun cancel<T0>(arg0: RoyaltyAdvanceOffer<T0>, arg1: RoyaltyAdvanceOfferProviderCap) {
        assert!(arg1.offer_id == 0x2::object::uid_to_inner(&arg0.id), 5);
        let RoyaltyAdvanceOffer {
            id            : v0,
            pool_id       : _,
            payment       : v2,
            provider      : v3,
            owner         : _,
            shares        : _,
            terms         : _,
            expires_at_ms : _,
        } = arg0;
        let v8 = v0;
        let RoyaltyAdvanceOfferProviderCap {
            id       : v9,
            offer_id : _,
        } = arg1;
        0x2::derived_object::release(&mut v8, v9);
        refund_and_delete<T0>(v8, v2, v3);
    }

    public fun cancel_expired<T0>(arg0: RoyaltyAdvanceOffer<T0>) {
        assert!(0x2::clock::timestamp_ms(0x2::clock::borrow()) >= arg0.expires_at_ms, 4);
        let RoyaltyAdvanceOffer {
            id            : v0,
            pool_id       : _,
            payment       : v2,
            provider      : v3,
            owner         : _,
            shares        : _,
            terms         : _,
            expires_at_ms : _,
        } = arg0;
        refund_and_delete<T0>(v0, v2, v3);
    }

    public fun derive_provider_cap_address<T0>(arg0: &RoyaltyAdvanceOffer<T0>) : address {
        let v0 = RoyaltyAdvanceOfferProviderCapKey{dummy_field: false};
        0x2::derived_object::derive_address<RoyaltyAdvanceOfferProviderCapKey>(0x2::object::id<RoyaltyAdvanceOffer<T0>>(arg0), v0)
    }

    public fun destroy_provider_cap(arg0: RoyaltyAdvanceOfferProviderCap) {
        let RoyaltyAdvanceOfferProviderCap {
            id       : v0,
            offer_id : _,
        } = arg0;
        0x2::object::delete(v0);
    }

    public fun expires_at_ms<T0>(arg0: &RoyaltyAdvanceOffer<T0>) : u64 {
        arg0.expires_at_ms
    }

    public fun owner<T0>(arg0: &RoyaltyAdvanceOffer<T0>) : address {
        arg0.owner
    }

    public fun payment_value<T0>(arg0: &RoyaltyAdvanceOffer<T0>) : u64 {
        0x2::balance::value<T0>(&arg0.payment)
    }

    public fun pool_id<T0>(arg0: &RoyaltyAdvanceOffer<T0>) : 0x2::object::ID {
        arg0.pool_id
    }

    public fun provider<T0>(arg0: &RoyaltyAdvanceOffer<T0>) : address {
        arg0.provider
    }

    fun refund_and_delete<T0>(arg0: 0x2::object::UID, arg1: 0x2::balance::Balance<T0>, arg2: address) {
        0x2::balance::send_funds<T0>(arg1, arg2);
        let v0 = RoyaltyAdvanceOfferCancelledEvent{
            offer_id : 0x2::object::uid_to_inner(&arg0),
            provider : arg2,
            value    : 0x2::balance::value<T0>(&arg1),
        };
        0x2::event::emit<RoyaltyAdvanceOfferCancelledEvent>(v0);
        0x2::object::delete(arg0);
    }

    public fun royalty_advance_offer_provider_cap_offer_id(arg0: &RoyaltyAdvanceOfferProviderCap) : 0x2::object::ID {
        arg0.offer_id
    }

    public fun share<T0>(arg0: RoyaltyAdvanceOffer<T0>) {
        0x2::transfer::share_object<RoyaltyAdvanceOffer<T0>>(arg0);
    }

    public fun shares<T0>(arg0: &RoyaltyAdvanceOffer<T0>) : u64 {
        arg0.shares
    }

    public fun terms<T0>(arg0: &RoyaltyAdvanceOffer<T0>) : 0x7126c9dd7b97bc90e2250bdaee5e3c98a3e400ca0a1f9c0f1a2c31adc8a62fb2::royalty_grant::RoyaltyGrantTerms {
        arg0.terms
    }

    // decompiled from Move bytecode v7
}

