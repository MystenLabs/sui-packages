module 0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::seller {
    struct Seller has key {
        id: 0x2::object::UID,
        payout: address,
        name_hash: vector<u8>,
        adapter: 0x1::option::Option<0x1::type_name::TypeName>,
    }

    struct SellerCap has store, key {
        id: 0x2::object::UID,
        seller_id: 0x2::object::ID,
    }

    struct SellerRegistered has copy, drop {
        seller_id: 0x2::object::ID,
        cap_id: 0x2::object::ID,
        payout: address,
    }

    struct ExternalSellerRegistered has copy, drop {
        seller_id: 0x2::object::ID,
        adapter: 0x1::type_name::TypeName,
    }

    struct PayoutChanged has copy, drop {
        seller_id: 0x2::object::ID,
        payout: address,
    }

    struct PayoutProposed has copy, drop {
        seller_id: 0x2::object::ID,
        new_payout: address,
        ready_at_ms: u64,
    }

    struct PayoutProposalCancelled has copy, drop {
        seller_id: 0x2::object::ID,
        payout: address,
    }

    struct PendingPayoutKey has copy, drop, store {
        dummy_field: bool,
    }

    struct PendingPayout has copy, drop, store {
        payout: address,
        ready_at_ms: u64,
    }

    struct CapKey has copy, drop, store {
        dummy_field: bool,
    }

    struct PayoutProposalVetoed has copy, drop {
        seller_id: 0x2::object::ID,
        by: address,
    }

    struct SellerCapRotated has copy, drop {
        seller_id: 0x2::object::ID,
        cap_id: 0x2::object::ID,
    }

    fun new(arg0: address, arg1: vector<u8>, arg2: 0x1::option::Option<0x1::type_name::TypeName>, arg3: &mut 0x2::tx_context::TxContext) : SellerCap {
        let v0 = Seller{
            id        : 0x2::object::new(arg3),
            payout    : arg0,
            name_hash : arg1,
            adapter   : arg2,
        };
        let v1 = 0x2::object::id<Seller>(&v0);
        let v2 = SellerCap{
            id        : 0x2::object::new(arg3),
            seller_id : v1,
        };
        let v3 = CapKey{dummy_field: false};
        0x2::dynamic_field::add<CapKey, 0x2::object::ID>(&mut v0.id, v3, 0x2::object::id<SellerCap>(&v2));
        let v4 = SellerRegistered{
            seller_id : v1,
            cap_id    : 0x2::object::id<SellerCap>(&v2),
            payout    : arg0,
        };
        0x2::event::emit<SellerRegistered>(v4);
        0x2::transfer::share_object<Seller>(v0);
        v2
    }

    public fun adapter(arg0: &Seller) : 0x1::option::Option<0x1::type_name::TypeName> {
        arg0.adapter
    }

    fun assert_cap(arg0: &Seller, arg1: &SellerCap) {
        assert!(arg1.seller_id == 0x2::object::id<Seller>(arg0), 40);
        let v0 = CapKey{dummy_field: false};
        if (0x2::dynamic_field::exists<CapKey>(&arg0.id, v0)) {
            let v1 = CapKey{dummy_field: false};
            assert!(0x2::object::id<SellerCap>(arg1) == *0x2::dynamic_field::borrow<CapKey, 0x2::object::ID>(&arg0.id, v1), 101);
        };
    }

    public(friend) fun assert_current_cap(arg0: &Seller, arg1: &SellerCap) {
        assert_cap(arg0, arg1);
    }

    public fun cancel_payout(arg0: &mut Seller, arg1: &SellerCap) {
        assert_cap(arg0, arg1);
        let v0 = PendingPayoutKey{dummy_field: false};
        assert!(0x2::dynamic_field::exists<PendingPayoutKey>(&arg0.id, v0), 93);
        let v1 = PendingPayoutKey{dummy_field: false};
        let v2 = 0x2::dynamic_field::remove<PendingPayoutKey, PendingPayout>(&mut arg0.id, v1);
        let v3 = PayoutProposalCancelled{
            seller_id : arg1.seller_id,
            payout    : v2.payout,
        };
        0x2::event::emit<PayoutProposalCancelled>(v3);
    }

    public fun cancel_payout_as_payout(arg0: &mut Seller, arg1: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg1) == arg0.payout, 102);
        let v0 = PendingPayoutKey{dummy_field: false};
        assert!(0x2::dynamic_field::exists<PendingPayoutKey>(&arg0.id, v0), 93);
        let v1 = PendingPayoutKey{dummy_field: false};
        0x2::dynamic_field::remove<PendingPayoutKey, PendingPayout>(&mut arg0.id, v1);
        let v2 = PayoutProposalVetoed{
            seller_id : 0x2::object::id<Seller>(arg0),
            by        : 0x2::tx_context::sender(arg1),
        };
        0x2::event::emit<PayoutProposalVetoed>(v2);
    }

    public fun cap_seller_id(arg0: &SellerCap) : 0x2::object::ID {
        arg0.seller_id
    }

    public fun current_cap(arg0: &Seller) : 0x1::option::Option<0x2::object::ID> {
        let v0 = CapKey{dummy_field: false};
        if (0x2::dynamic_field::exists<CapKey>(&arg0.id, v0)) {
            let v2 = CapKey{dummy_field: false};
            0x1::option::some<0x2::object::ID>(*0x2::dynamic_field::borrow<CapKey, 0x2::object::ID>(&arg0.id, v2))
        } else {
            0x1::option::none<0x2::object::ID>()
        }
    }

    public fun finalize_payout(arg0: &mut Seller, arg1: &0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::Version, arg2: &0x2::clock::Clock) {
        0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::assert_current(arg1);
        let v0 = PendingPayoutKey{dummy_field: false};
        assert!(0x2::dynamic_field::exists<PendingPayoutKey>(&arg0.id, v0), 93);
        let v1 = PendingPayoutKey{dummy_field: false};
        let v2 = *0x2::dynamic_field::borrow<PendingPayoutKey, PendingPayout>(&arg0.id, v1);
        assert!(0x2::clock::timestamp_ms(arg2) >= v2.ready_at_ms, 94);
        let v3 = PendingPayoutKey{dummy_field: false};
        0x2::dynamic_field::remove<PendingPayoutKey, PendingPayout>(&mut arg0.id, v3);
        arg0.payout = v2.payout;
        let v4 = PayoutChanged{
            seller_id : 0x2::object::id<Seller>(arg0),
            payout    : v2.payout,
        };
        0x2::event::emit<PayoutChanged>(v4);
    }

    public(friend) fun min_payout_delay_for(arg0: address) : u64 {
        if (arg0 == @0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320) {
            172800000
        } else {
            0
        }
    }

    public fun min_payout_delay_ms() : u64 {
        min_payout_delay_for(0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::original_package())
    }

    public fun payout(arg0: &Seller) : address {
        arg0.payout
    }

    public fun payout_ready_at_ms(arg0: &Seller) : 0x1::option::Option<u64> {
        let v0 = PendingPayoutKey{dummy_field: false};
        if (0x2::dynamic_field::exists<PendingPayoutKey>(&arg0.id, v0)) {
            let v2 = PendingPayoutKey{dummy_field: false};
            0x1::option::some<u64>(0x2::dynamic_field::borrow<PendingPayoutKey, PendingPayout>(&arg0.id, v2).ready_at_ms)
        } else {
            0x1::option::none<u64>()
        }
    }

    public fun pending_payout(arg0: &Seller) : 0x1::option::Option<address> {
        let v0 = PendingPayoutKey{dummy_field: false};
        if (0x2::dynamic_field::exists<PendingPayoutKey>(&arg0.id, v0)) {
            let v2 = PendingPayoutKey{dummy_field: false};
            0x1::option::some<address>(0x2::dynamic_field::borrow<PendingPayoutKey, PendingPayout>(&arg0.id, v2).payout)
        } else {
            0x1::option::none<address>()
        }
    }

    public fun propose_payout(arg0: &mut Seller, arg1: &0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::Version, arg2: &SellerCap, arg3: address, arg4: u64, arg5: &0x2::clock::Clock) {
        0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::assert_current(arg1);
        assert_cap(arg0, arg2);
        assert!(0x1::option::is_none<0x1::type_name::TypeName>(&arg0.adapter), 48);
        assert!(arg4 >= min_payout_delay_ms(), 92);
        let v0 = 0x2::clock::timestamp_ms(arg5) + arg4;
        let v1 = PendingPayoutKey{dummy_field: false};
        if (0x2::dynamic_field::exists<PendingPayoutKey>(&arg0.id, v1)) {
            let v2 = PendingPayoutKey{dummy_field: false};
            0x2::dynamic_field::remove<PendingPayoutKey, PendingPayout>(&mut arg0.id, v2);
        };
        let v3 = PendingPayoutKey{dummy_field: false};
        let v4 = PendingPayout{
            payout      : arg3,
            ready_at_ms : v0,
        };
        0x2::dynamic_field::add<PendingPayoutKey, PendingPayout>(&mut arg0.id, v3, v4);
        let v5 = PayoutProposed{
            seller_id   : arg2.seller_id,
            new_payout  : arg3,
            ready_at_ms : v0,
        };
        0x2::event::emit<PayoutProposed>(v5);
    }

    public fun register(arg0: address, arg1: &0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::Version, arg2: vector<u8>, arg3: &mut 0x2::tx_context::TxContext) : SellerCap {
        0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::assert_current(arg1);
        new(arg0, arg2, 0x1::option::none<0x1::type_name::TypeName>(), arg3)
    }

    public fun register_external<T0>(arg0: address, arg1: &0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::Version, arg2: vector<u8>, arg3: &mut 0x2::tx_context::TxContext) : SellerCap {
        abort 63
    }

    public fun register_external_with_permit<T0>(arg0: address, arg1: &0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::Version, arg2: vector<u8>, arg3: 0x1::internal::Permit<T0>, arg4: &mut 0x2::tx_context::TxContext) : SellerCap {
        0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::assert_current(arg1);
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        let v1 = new(arg0, arg2, 0x1::option::some<0x1::type_name::TypeName>(v0), arg4);
        let v2 = ExternalSellerRegistered{
            seller_id : v1.seller_id,
            adapter   : v0,
        };
        0x2::event::emit<ExternalSellerRegistered>(v2);
        v1
    }

    public fun rotate_cap(arg0: &mut Seller, arg1: &0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::Version, arg2: &mut 0x2::tx_context::TxContext) {
        0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::assert_current(arg1);
        assert!(0x2::tx_context::sender(arg2) == arg0.payout, 102);
        let v0 = 0x2::object::id<Seller>(arg0);
        let v1 = SellerCap{
            id        : 0x2::object::new(arg2),
            seller_id : v0,
        };
        let v2 = 0x2::object::id<SellerCap>(&v1);
        let v3 = CapKey{dummy_field: false};
        if (0x2::dynamic_field::exists<CapKey>(&arg0.id, v3)) {
            let v4 = CapKey{dummy_field: false};
            *0x2::dynamic_field::borrow_mut<CapKey, 0x2::object::ID>(&mut arg0.id, v4) = v2;
        } else {
            let v5 = CapKey{dummy_field: false};
            0x2::dynamic_field::add<CapKey, 0x2::object::ID>(&mut arg0.id, v5, v2);
        };
        let v6 = SellerCapRotated{
            seller_id : v0,
            cap_id    : v2,
        };
        0x2::event::emit<SellerCapRotated>(v6);
        0x2::transfer::public_transfer<SellerCap>(v1, 0x2::tx_context::sender(arg2));
    }

    public fun set_payout(arg0: &mut Seller, arg1: &0xdf9873490d446acd8d50a87cb69ed68d7144a25567ed1b24a90de30e4387320::version::Version, arg2: &SellerCap, arg3: address) {
        abort 63
    }

    // decompiled from Move bytecode v7
}

