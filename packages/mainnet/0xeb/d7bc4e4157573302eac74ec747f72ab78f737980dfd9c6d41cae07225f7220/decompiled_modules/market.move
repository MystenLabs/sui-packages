module 0xe880c32f605597060783aab7b8079817afad8a7d5dffeb777d31c95fe32b2643::market {
    struct Registry has key {
        id: 0x2::object::UID,
        currency: 0x1::ascii::String,
    }

    struct ModeratorCap has key {
        id: 0x2::object::UID,
    }

    struct Terms has copy, drop, store {
        creator: address,
        royalty_bps: u64,
    }

    struct Collection<phantom T0> has key {
        id: 0x2::object::UID,
        authority: 0x2::object::ID,
        policy: address,
        name: 0x1::string::String,
        sample: address,
        terms: Terms,
        revision: u64,
        hidden: bool,
        currency: 0x1::ascii::String,
    }

    struct Listing<phantom T0> has key {
        id: 0x2::object::UID,
        collection_id: 0x2::object::ID,
        item_id: 0x2::object::ID,
        seller: address,
        kiosk_id: address,
        start_price: u64,
        floor_price: u64,
        start_ms: u64,
        end_ms: u64,
        terms: Terms,
    }

    struct Offer<phantom T0, phantom T1> has key {
        id: 0x2::object::UID,
        collection_id: 0x2::object::ID,
        bidder: address,
        kiosk_id: address,
        escrow: 0x2::balance::Balance<T1>,
        expires_ms: u64,
        terms: Terms,
    }

    struct Delivery has drop {
        dummy_field: bool,
    }

    struct Registered has copy, drop {
        collection_id: 0x2::object::ID,
        item_type: 0x1::type_name::TypeName,
        terms: Terms,
        revision: u64,
    }

    struct Moderated has copy, drop {
        collection_id: 0x2::object::ID,
        hidden: bool,
    }

    struct Listed has copy, drop {
        collection_id: 0x2::object::ID,
        listing_id: 0x2::object::ID,
        item_type: 0x1::type_name::TypeName,
        item_id: 0x2::object::ID,
        seller: address,
        start_price: u64,
        floor_price: u64,
        start_ms: u64,
        end_ms: u64,
        terms: Terms,
    }

    struct Delisted has copy, drop {
        collection_id: 0x2::object::ID,
        listing_id: 0x2::object::ID,
        item_type: 0x1::type_name::TypeName,
        item_id: 0x2::object::ID,
        seller: address,
    }

    struct Sold has copy, drop {
        collection_id: 0x2::object::ID,
        listing_id: 0x2::object::ID,
        item_type: 0x1::type_name::TypeName,
        item_id: 0x2::object::ID,
        seller: address,
        buyer: address,
        price: u64,
        royalty: u64,
        fee: u64,
        creator: address,
        auction: bool,
        offer: bool,
    }

    struct Offered has copy, drop {
        collection_id: 0x2::object::ID,
        bid_id: 0x2::object::ID,
        item_type: 0x1::type_name::TypeName,
        bidder: address,
        amount: u64,
        expires_ms: u64,
        terms: Terms,
    }

    struct Cancelled has copy, drop {
        collection_id: 0x2::object::ID,
        bid_id: 0x2::object::ID,
        item_type: 0x1::type_name::TypeName,
        bidder: address,
        amount: u64,
    }

    struct Selection<phantom T0, phantom T1> has key {
        id: 0x2::object::UID,
        collection_id: 0x2::object::ID,
        bidder: address,
        kiosk_id: address,
        policy: address,
        escrow: 0x2::balance::Balance<T1>,
        expires_ms: u64,
        terms: Terms,
        targets: vector<address>,
    }

    public fun place<T0: store + key, T1>(arg0: &Collection<T0>, arg1: u64, arg2: 0x2::coin::Coin<T1>, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.policy == @0x0, 11);
        offer<T0, T1>(arg0, arg1, @0x0, arg2, arg3, arg4, arg5);
    }

    public fun accept<T0: store + key, T1>(arg0: &Collection<T0>, arg1: Offer<T0, T1>, arg2: T0, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(arg1.kiosk_id == @0x0, 11);
        fill<T0, T1>(arg0, arg1, 0x2::object::id<T0>(&arg2), arg3, arg4);
        0x2::transfer::public_transfer<T0>(arg2, arg1.bidder);
    }

    public fun accept_locked<T0: store + key, T1>(arg0: &Collection<T0>, arg1: Offer<T0, T1>, arg2: &mut 0x2::kiosk::Kiosk, arg3: &0x2::kiosk::KioskOwnerCap, arg4: 0x2::object::ID, arg5: &mut 0x2::kiosk::Kiosk, arg6: &0x2::transfer_policy::TransferPolicy<T0>, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : 0x2::transfer_policy::TransferRequest<T0> {
        assert!(0x2::object::id_address<0x2::kiosk::Kiosk>(arg5) == arg1.kiosk_id && 0x2::object::id_address<0x2::transfer_policy::TransferPolicy<T0>>(arg6) == arg0.policy, 11);
        fill<T0, T1>(arg0, arg1, arg4, arg7, arg8);
        deliver_item<T0>(arg2, arg3, arg4, arg5, arg6, arg8)
    }

    public fun accept_selection<T0: store + key, T1>(arg0: &Collection<T0>, arg1: Selection<T0, T1>, arg2: T0, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(!arg0.hidden, 5);
        assert!(arg1.kiosk_id == @0x0, 11);
        settle_selection<T0, T1>(0x2::object::id<Collection<T0>>(arg0), arg1, 0x2::object::id<T0>(&arg2), false, arg3, arg4);
        0x2::transfer::public_transfer<T0>(arg2, arg1.bidder);
    }

    public fun accept_selection_locked<T0: store + key, T1>(arg0: &Collection<T0>, arg1: Selection<T0, T1>, arg2: &mut 0x2::kiosk::Kiosk, arg3: &0x2::kiosk::KioskOwnerCap, arg4: 0x2::object::ID, arg5: &mut 0x2::kiosk::Kiosk, arg6: &0x2::transfer_policy::TransferPolicy<T0>, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : 0x2::transfer_policy::TransferRequest<T0> {
        assert!(!arg0.hidden, 5);
        assert!(0x2::object::id_address<0x2::kiosk::Kiosk>(arg5) == arg1.kiosk_id && 0x2::object::id_address<0x2::transfer_policy::TransferPolicy<T0>>(arg6) == arg1.policy, 11);
        settle_selection<T0, T1>(0x2::object::id<Collection<T0>>(arg0), arg1, arg4, false, arg7, arg8);
        deliver_item<T0>(arg2, arg3, arg4, arg5, arg6, arg8)
    }

    public fun accept_standard<T0: store + key, T1>(arg0: &Registry, arg1: Selection<T0, T1>, arg2: T0, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        unregistered<T0, T1>(arg0);
        assert!(arg1.kiosk_id == @0x0, 11);
        settle_selection<T0, T1>(0x2::object::id<Registry>(arg0), arg1, 0x2::object::id<T0>(&arg2), true, arg3, arg4);
        0x2::transfer::public_transfer<T0>(arg2, arg1.bidder);
    }

    public fun accept_standard_locked<T0: store + key, T1>(arg0: &Registry, arg1: Selection<T0, T1>, arg2: &mut 0x2::kiosk::Kiosk, arg3: &0x2::kiosk::KioskOwnerCap, arg4: 0x2::object::ID, arg5: &mut 0x2::kiosk::Kiosk, arg6: &0x2::transfer_policy::TransferPolicy<T0>, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : 0x2::transfer_policy::TransferRequest<T0> {
        unregistered<T0, T1>(arg0);
        assert!(0x2::object::id_address<0x2::kiosk::Kiosk>(arg5) == arg1.kiosk_id && 0x2::object::id_address<0x2::transfer_policy::TransferPolicy<T0>>(arg6) == arg1.policy, 11);
        settle_selection<T0, T1>(0x2::object::id<Registry>(arg0), arg1, arg4, true, arg7, arg8);
        deliver_item<T0>(arg2, arg3, arg4, arg5, arg6, arg8)
    }

    public fun buy<T0: store + key, T1>(arg0: &Collection<T0>, arg1: Listing<T0>, arg2: 0x2::object::ID, arg3: 0x2::coin::Coin<T1>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        settle<T0, T1>(arg0, &arg1, arg2, arg3, arg4, arg5);
        0x2::transfer::public_transfer<T0>(finish<T0, T0>(arg1, 0), 0x2::tx_context::sender(arg5));
    }

    public fun buy_locked<T0: store + key, T1>(arg0: &Collection<T0>, arg1: Listing<T0>, arg2: 0x2::object::ID, arg3: 0x2::coin::Coin<T1>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : 0x2::kiosk::PurchaseCap<T0> {
        settle<T0, T1>(arg0, &arg1, arg2, arg3, arg4, arg5);
        finish<T0, 0x2::kiosk::PurchaseCap<T0>>(arg1, 1)
    }

    fun cancel<T0>(arg0: &Listing<T0>, arg1: &0x2::tx_context::TxContext) {
        assert!(arg0.seller == 0x2::tx_context::sender(arg1), 12);
        let v0 = Delisted{
            collection_id : arg0.collection_id,
            listing_id    : 0x2::object::id<Listing<T0>>(arg0),
            item_type     : 0x1::type_name::with_defining_ids<T0>(),
            item_id       : arg0.item_id,
            seller        : arg0.seller,
        };
        0x2::event::emit<Delisted>(v0);
    }

    public fun cancel_offer<T0, T1>(arg0: Offer<T0, T1>, arg1: &0x2::clock::Clock, arg2: &mut 0x2::tx_context::TxContext) {
        let Offer {
            id            : v0,
            collection_id : v1,
            bidder        : v2,
            kiosk_id      : _,
            escrow        : v4,
            expires_ms    : v5,
            terms         : _,
        } = arg0;
        let v7 = v4;
        let v8 = v0;
        assert!(0x2::tx_context::sender(arg2) == v2 || 0x2::clock::timestamp_ms(arg1) >= v5, 12);
        let v9 = Cancelled{
            collection_id : v1,
            bid_id        : 0x2::object::uid_to_inner(&v8),
            item_type     : 0x1::type_name::with_defining_ids<T0>(),
            bidder        : v2,
            amount        : 0x2::balance::value<T1>(&v7),
        };
        0x2::event::emit<Cancelled>(v9);
        0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(0x2::coin::from_balance<T1>(v7, arg2), v2);
        0x2::object::delete(v8);
    }

    public fun cancel_selection<T0, T1>(arg0: Selection<T0, T1>, arg1: &0x2::clock::Clock, arg2: &mut 0x2::tx_context::TxContext) {
        let Selection {
            id            : v0,
            collection_id : v1,
            bidder        : v2,
            kiosk_id      : _,
            policy        : _,
            escrow        : v5,
            expires_ms    : v6,
            terms         : _,
            targets       : _,
        } = arg0;
        let v9 = v5;
        let v10 = v0;
        assert!(0x2::tx_context::sender(arg2) == v2 || 0x2::clock::timestamp_ms(arg1) >= v6, 12);
        let v11 = Cancelled{
            collection_id : v1,
            bid_id        : 0x2::object::uid_to_inner(&v10),
            item_type     : 0x1::type_name::with_defining_ids<T0>(),
            bidder        : v2,
            amount        : 0x2::balance::value<T1>(&v9),
        };
        0x2::event::emit<Cancelled>(v11);
        0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(0x2::coin::from_balance<T1>(v9, arg2), v2);
        0x2::object::delete(v10);
    }

    fun check_currency<T0, T1>(arg0: &Collection<T0>) {
        assert!(0x1::type_name::into_string(0x1::type_name::with_defining_ids<T1>()) == arg0.currency, 10);
    }

    fun claim<T0>(arg0: &mut Collection<T0>, arg1: address, arg2: 0x2::package::UpgradeCap, arg3: u64, arg4: u64, arg5: &0x2::tx_context::TxContext) {
        let v0 = 0x1::type_name::with_original_ids<T0>();
        assert!(0x2::address::to_ascii_string(arg1) == 0x1::type_name::address_string(&v0), 1);
        0x2::transfer::public_transfer<0x2::package::UpgradeCap>(arg2, 0x2::tx_context::sender(arg5));
        assert!(0x2::object::id_to_address(&arg0.authority) == @0x0 && arg0.terms.creator == 0x2::object::id_address<Collection<T0>>(arg0), 1);
        assert!(arg0.revision == arg3, 6);
        assert!(arg4 <= 2000, 4);
        0x2::dynamic_field::add<u8, address>(&mut arg0.id, 1, 0x2::tx_context::sender(arg5));
        arg0.authority = 0x2::object::id<0x2::package::UpgradeCap>(&arg2);
        let v1 = Terms{
            creator     : 0x2::tx_context::sender(arg5),
            royalty_bps : arg4,
        };
        arg0.terms = v1;
        arg0.revision = arg0.revision + 1;
        let v2 = Registered{
            collection_id : 0x2::object::id<Collection<T0>>(arg0),
            item_type     : 0x1::type_name::with_defining_ids<T0>(),
            terms         : arg0.terms,
            revision      : arg0.revision,
        };
        0x2::event::emit<Registered>(v2);
    }

    public fun claim_upgrade<T0: store + key>(arg0: &mut Collection<T0>, arg1: 0x2::package::UpgradeCap, arg2: u64, arg3: u64, arg4: &0x2::tx_context::TxContext) {
        let v0 = 0x2::package::original_package_id(&arg1);
        claim<T0>(arg0, 0x2::object::id_to_address(&v0), arg1, arg2, arg3, arg4);
    }

    fun create(arg0: 0x1::ascii::String, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = Registry{
            id       : 0x2::object::new(arg1),
            currency : arg0,
        };
        0x2::transfer::share_object<Registry>(v0);
        let v1 = ModeratorCap{id: 0x2::object::new(arg1)};
        0x2::transfer::transfer<ModeratorCap>(v1, 0x2::tx_context::sender(arg1));
    }

    public fun current_price<T0>(arg0: &Listing<T0>, arg1: &0x2::clock::Clock) : u64 {
        let v0 = 0x2::clock::timestamp_ms(arg1);
        if (v0 >= arg0.end_ms) {
            return arg0.floor_price
        };
        if (v0 <= arg0.start_ms) {
            return arg0.start_price
        };
        arg0.start_price - ((((arg0.start_price - arg0.floor_price) as u128) * ((v0 - arg0.start_ms) as u128) / ((arg0.end_ms - arg0.start_ms) as u128)) as u64)
    }

    public fun delist<T0: store + key>(arg0: Listing<T0>, arg1: &0x2::tx_context::TxContext) {
        cancel<T0>(&arg0, arg1);
        0x2::transfer::public_transfer<T0>(finish<T0, T0>(arg0, 0), arg0.seller);
    }

    public fun delist_locked<T0: store + key>(arg0: Listing<T0>, arg1: &mut 0x2::kiosk::Kiosk, arg2: &0x2::tx_context::TxContext) {
        cancel<T0>(&arg0, arg2);
        0x2::kiosk::return_purchase_cap<T0>(arg1, finish<T0, 0x2::kiosk::PurchaseCap<T0>>(arg0, 1));
    }

    public fun deliver<T0, T1>(arg0: &mut Collection<T0>, arg1: vector<0x2::transfer::Receiving<0x2::coin::Coin<T1>>>, arg2: &mut 0x2::tx_context::TxContext) {
        check_currency<T0, T1>(arg0);
        assert!(0x2::dynamic_field::exists<u8>(&arg0.id, 1), 1);
        let v0 = 0x2::coin::zero<T1>(arg2);
        while (!0x1::vector::is_empty<0x2::transfer::Receiving<0x2::coin::Coin<T1>>>(&arg1)) {
            0x2::coin::join<T1>(&mut v0, 0x2::transfer::public_receive<0x2::coin::Coin<T1>>(&mut arg0.id, 0x1::vector::pop_back<0x2::transfer::Receiving<0x2::coin::Coin<T1>>>(&mut arg1)));
        };
        0x1::vector::destroy_empty<0x2::transfer::Receiving<0x2::coin::Coin<T1>>>(arg1);
        0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(v0, *0x2::dynamic_field::borrow<u8, address>(&arg0.id, 1));
    }

    fun deliver_item<T0: store + key>(arg0: &mut 0x2::kiosk::Kiosk, arg1: &0x2::kiosk::KioskOwnerCap, arg2: 0x2::object::ID, arg3: &mut 0x2::kiosk::Kiosk, arg4: &0x2::transfer_policy::TransferPolicy<T0>, arg5: &mut 0x2::tx_context::TxContext) : 0x2::transfer_policy::TransferRequest<T0> {
        let (v0, v1) = 0x2::kiosk::purchase_with_cap<T0>(arg0, 0x2::kiosk::list_with_purchase_cap<T0>(arg0, arg1, arg2, 0, arg5), 0x2::coin::zero<0x2::sui::SUI>(arg5));
        let v2 = 0x1::ascii::string(b"434b5bd8f6a7b05fede0ff46c6e511d71ea326ed38056e3bcd681d2d7c2a7879::kiosk_lock_rule::Rule");
        let v3 = 0x2::vec_set::keys<0x1::type_name::TypeName>(0x2::transfer_policy::rules<T0>(arg4));
        let v4 = 0;
        let v5;
        while (v4 < 0x1::vector::length<0x1::type_name::TypeName>(v3)) {
            if (0x1::type_name::as_string(0x1::vector::borrow<0x1::type_name::TypeName>(v3, v4)) == &v2) {
                v5 = true;
                /* label 6 */
                if (v5) {
                    let v6 = Delivery{dummy_field: false};
                    0x2::kiosk_extension::lock<Delivery, T0>(v6, arg3, v0, arg4);
                } else {
                    let v7 = Delivery{dummy_field: false};
                    0x2::kiosk_extension::place<Delivery, T0>(v7, arg3, v0, arg4);
                };
                return v1
            };
            v4 = v4 + 1;
        };
        v5 = false;
        /* goto 6 */
    }

    fun destination(arg0: &mut 0x2::kiosk::Kiosk, arg1: &0x2::kiosk::KioskOwnerCap, arg2: &mut 0x2::tx_context::TxContext) : address {
        assert!(0x2::kiosk::has_access(arg0, arg1), 11);
        if (!0x2::kiosk_extension::is_installed<Delivery>(arg0)) {
            let v0 = Delivery{dummy_field: false};
            0x2::kiosk_extension::add<Delivery>(v0, arg0, arg1, 2, arg2);
        } else if (!0x2::kiosk_extension::is_enabled<Delivery>(arg0)) {
            0x2::kiosk_extension::enable<Delivery>(arg0, arg1);
        };
        0x2::object::id_address<0x2::kiosk::Kiosk>(arg0)
    }

    public fun feature<T0: store + key>(arg0: &ModeratorCap, arg1: &mut Registry, arg2: &0x2::transfer_policy::TransferPolicy<T0>, arg3: 0x1::string::String, arg4: address, arg5: u64, arg6: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        assert!(!0x2::dynamic_field::exists<0x1::type_name::TypeName>(&arg1.id, v0), 2);
        let v1 = if (0x1::string::length(&arg3) > 0) {
            if (0x1::string::length(&arg3) <= 64) {
                arg4 != @0x0
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 3);
        assert!(arg5 > 0 && arg5 <= 2000, 4);
        let v2 = 0x2::object::new(arg6);
        let v3 = Terms{
            creator     : 0x2::object::uid_to_address(&v2),
            royalty_bps : arg5,
        };
        let v4 = Collection<T0>{
            id        : v2,
            authority : 0x2::object::id_from_address(@0x0),
            policy    : 0x2::object::id_address<0x2::transfer_policy::TransferPolicy<T0>>(arg2),
            name      : arg3,
            sample    : arg4,
            terms     : v3,
            revision  : 1,
            hidden    : false,
            currency  : arg1.currency,
        };
        let v5 = 0x2::object::id<Collection<T0>>(&v4);
        0x2::dynamic_field::add<0x1::type_name::TypeName, 0x2::object::ID>(&mut arg1.id, v0, v5);
        let v6 = Registered{
            collection_id : v5,
            item_type     : v0,
            terms         : v3,
            revision      : 1,
        };
        0x2::event::emit<Registered>(v6);
        0x2::transfer::share_object<Collection<T0>>(v4);
    }

    public fun fees(arg0: u64, arg1: u64) : (u64, u64) {
        assert!(arg1 <= 2000, 4);
        let v0 = if (arg1 < 400) {
            400
        } else {
            arg1
        };
        ((((arg0 as u128) * (arg1 as u128) / 10000) as u64), (((arg0 as u128) * (v0 as u128) / 40000) as u64))
    }

    fun fill<T0, T1>(arg0: &Collection<T0>, arg1: Offer<T0, T1>, arg2: 0x2::object::ID, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        let Offer {
            id            : v0,
            collection_id : v1,
            bidder        : v2,
            kiosk_id      : _,
            escrow        : v4,
            expires_ms    : v5,
            terms         : v6,
        } = arg1;
        let v7 = v4;
        let v8 = v0;
        assert!(!arg0.hidden, 5);
        assert!(0x2::object::id<Collection<T0>>(arg0) == v1, 9);
        assert!(0x2::clock::timestamp_ms(arg3) < v5, 13);
        let v9 = 0x2::tx_context::sender(arg4);
        let v10 = 0x2::coin::from_balance<T1>(v7, arg4);
        pay<T0, T1>(v1, 0x2::object::uid_to_inner(&v8), arg2, v9, v2, 0x2::balance::value<T1>(&v7), v6, v10, false, true, arg4);
        0x2::object::delete(v8);
    }

    fun finish<T0, T1: store + key>(arg0: Listing<T0>, arg1: u8) : T1 {
        let Listing {
            id            : v0,
            collection_id : _,
            item_id       : _,
            seller        : _,
            kiosk_id      : _,
            start_price   : _,
            floor_price   : _,
            start_ms      : _,
            end_ms        : _,
            terms         : _,
        } = arg0;
        let v10 = v0;
        0x2::object::delete(v10);
        0x2::dynamic_object_field::remove<u8, T1>(&mut v10, arg1)
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        create(0x1::ascii::string(b"3766e534b5dc6cdb7defd998debf19f72565f4a7b8224e36b050f690b71a8819::boom::BOOM"), arg0);
    }

    public fun list<T0: store + key>(arg0: &Collection<T0>, arg1: u64, arg2: T0, arg3: u64, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        let v0 = listing<T0>(arg0, arg1, 0x2::object::id<T0>(&arg2), @0x0, arg3, arg4, arg5, arg6, arg7);
        0x2::dynamic_object_field::add<u8, T0>(&mut v0.id, 0, arg2);
        0x2::transfer::share_object<Listing<T0>>(v0);
    }

    public fun list_locked<T0: store + key>(arg0: &Collection<T0>, arg1: u64, arg2: &mut 0x2::kiosk::Kiosk, arg3: &0x2::kiosk::KioskOwnerCap, arg4: 0x2::object::ID, arg5: u64, arg6: u64, arg7: u64, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.policy != @0x0, 11);
        assert!(0x2::kiosk::has_item_with_type<T0>(arg2, arg4), 9);
        let v0 = listing<T0>(arg0, arg1, arg4, 0x2::object::id_address<0x2::kiosk::Kiosk>(arg2), arg5, arg6, arg7, arg8, arg9);
        0x2::dynamic_object_field::add<u8, 0x2::kiosk::PurchaseCap<T0>>(&mut v0.id, 1, 0x2::kiosk::list_with_purchase_cap<T0>(arg2, arg3, arg4, 0, arg9));
        0x2::transfer::share_object<Listing<T0>>(v0);
    }

    fun listing<T0>(arg0: &Collection<T0>, arg1: u64, arg2: 0x2::object::ID, arg3: address, arg4: u64, arg5: u64, arg6: u64, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : Listing<T0> {
        assert!(arg5 > 0 && arg4 >= arg5, 7);
        assert!(arg6 == 0 && arg4 == arg5 || arg6 >= 3600000 && arg6 <= 2592000000, 8);
        let v0 = 0x2::clock::timestamp_ms(arg7);
        let v1 = v0 + arg6;
        let v2 = terms<T0>(arg0, arg1);
        let v3 = Listing<T0>{
            id            : 0x2::object::new(arg8),
            collection_id : 0x2::object::id<Collection<T0>>(arg0),
            item_id       : arg2,
            seller        : 0x2::tx_context::sender(arg8),
            kiosk_id      : arg3,
            start_price   : arg4,
            floor_price   : arg5,
            start_ms      : v0,
            end_ms        : v1,
            terms         : v2,
        };
        let v4 = Listed{
            collection_id : v3.collection_id,
            listing_id    : 0x2::object::id<Listing<T0>>(&v3),
            item_type     : 0x1::type_name::with_defining_ids<T0>(),
            item_id       : arg2,
            seller        : v3.seller,
            start_price   : arg4,
            floor_price   : arg5,
            start_ms      : v0,
            end_ms        : v1,
            terms         : v2,
        };
        0x2::event::emit<Listed>(v4);
        v3
    }

    public fun moderate<T0>(arg0: &ModeratorCap, arg1: &mut Collection<T0>, arg2: bool) {
        arg1.hidden = arg2;
        let v0 = Moderated{
            collection_id : 0x2::object::id<Collection<T0>>(arg1),
            hidden        : arg2,
        };
        0x2::event::emit<Moderated>(v0);
    }

    fun offer<T0, T1>(arg0: &Collection<T0>, arg1: u64, arg2: address, arg3: 0x2::coin::Coin<T1>, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        check_currency<T0, T1>(arg0);
        let v0 = 0x2::coin::value<T1>(&arg3);
        assert!(v0 > 0, 7);
        let v1 = 0x2::clock::timestamp_ms(arg5);
        assert!(arg4 > v1 && arg4 <= v1 + 2592000000, 13);
        let v2 = terms<T0>(arg0, arg1);
        let v3 = Offer<T0, T1>{
            id            : 0x2::object::new(arg6),
            collection_id : 0x2::object::id<Collection<T0>>(arg0),
            bidder        : 0x2::tx_context::sender(arg6),
            kiosk_id      : arg2,
            escrow        : 0x2::coin::into_balance<T1>(arg3),
            expires_ms    : arg4,
            terms         : v2,
        };
        let v4 = Offered{
            collection_id : v3.collection_id,
            bid_id        : 0x2::object::id<Offer<T0, T1>>(&v3),
            item_type     : 0x1::type_name::with_defining_ids<T0>(),
            bidder        : v3.bidder,
            amount        : v0,
            expires_ms    : arg4,
            terms         : v2,
        };
        0x2::event::emit<Offered>(v4);
        0x2::transfer::share_object<Offer<T0, T1>>(v3);
    }

    fun pay<T0, T1>(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: 0x2::object::ID, arg3: address, arg4: address, arg5: u64, arg6: Terms, arg7: 0x2::coin::Coin<T1>, arg8: bool, arg9: bool, arg10: &mut 0x2::tx_context::TxContext) {
        assert!(arg4 != arg3, 14);
        let v0 = 0x2::coin::value<T1>(&arg7);
        assert!(v0 >= arg5, 7);
        if (v0 > arg5) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(0x2::coin::split<T1>(&mut arg7, v0 - arg5, arg10), arg4);
        };
        let (v1, v2) = fees(arg5, arg6.royalty_bps);
        if (v2 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(0x2::coin::split<T1>(&mut arg7, v2, arg10), @0x5077e43c411dec5ef5464ae9b337c2644d0300140b9caecad860a14fd7a22711);
        };
        if (v1 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(0x2::coin::split<T1>(&mut arg7, v1, arg10), arg6.creator);
        };
        0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(arg7, arg3);
        let v3 = Sold{
            collection_id : arg0,
            listing_id    : arg1,
            item_type     : 0x1::type_name::with_defining_ids<T0>(),
            item_id       : arg2,
            seller        : arg3,
            buyer         : arg4,
            price         : arg5,
            royalty       : v1,
            fee           : v2,
            creator       : arg6.creator,
            auction       : arg8,
            offer         : arg9,
        };
        0x2::event::emit<Sold>(v3);
    }

    public fun place_locked<T0: store + key, T1>(arg0: &Collection<T0>, arg1: u64, arg2: &mut 0x2::kiosk::Kiosk, arg3: &0x2::kiosk::KioskOwnerCap, arg4: 0x2::coin::Coin<T1>, arg5: u64, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.policy != @0x0, 11);
        let v0 = destination(arg2, arg3, arg7);
        offer<T0, T1>(arg0, arg1, v0, arg4, arg5, arg6, arg7);
    }

    fun register<T0: store + key>(arg0: &mut Registry, arg1: 0x2::object::ID, arg2: address, arg3: 0x1::string::String, arg4: address, arg5: u64, arg6: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        assert!(!0x2::dynamic_field::exists<0x1::type_name::TypeName>(&arg0.id, v0), 2);
        assert!(0x1::string::length(&arg3) > 0 && 0x1::string::length(&arg3) <= 64, 3);
        assert!(arg5 <= 2000, 4);
        let v1 = Terms{
            creator     : 0x2::tx_context::sender(arg6),
            royalty_bps : arg5,
        };
        let v2 = Collection<T0>{
            id        : 0x2::object::new(arg6),
            authority : arg1,
            policy    : arg2,
            name      : arg3,
            sample    : arg4,
            terms     : v1,
            revision  : 1,
            hidden    : false,
            currency  : arg0.currency,
        };
        let v3 = 0x2::object::id<Collection<T0>>(&v2);
        0x2::dynamic_field::add<0x1::type_name::TypeName, 0x2::object::ID>(&mut arg0.id, v0, v3);
        let v4 = Registered{
            collection_id : v3,
            item_type     : v0,
            terms         : v1,
            revision      : 1,
        };
        0x2::event::emit<Registered>(v4);
        0x2::transfer::share_object<Collection<T0>>(v2);
    }

    public fun register_policy<T0: store + key>(arg0: &mut Registry, arg1: 0x2::transfer_policy::TransferPolicyCap<T0>, arg2: &mut 0x2::transfer_policy::TransferPolicy<T0>, arg3: 0x1::string::String, arg4: address, arg5: u64, arg6: &mut 0x2::tx_context::TxContext) {
        0x2::transfer_policy::uid_mut_as_owner<T0>(arg2, &arg1);
        register<T0>(arg0, 0x2::object::id<0x2::transfer_policy::TransferPolicyCap<T0>>(&arg1), 0x2::object::id_address<0x2::transfer_policy::TransferPolicy<T0>>(arg2), arg3, arg4, arg5, arg6);
        0x2::transfer::public_transfer<0x2::transfer_policy::TransferPolicyCap<T0>>(arg1, 0x2::tx_context::sender(arg6));
    }

    public fun register_publisher<T0: store + key>(arg0: &mut Registry, arg1: 0x2::package::Publisher, arg2: address, arg3: 0x1::string::String, arg4: address, arg5: u64, arg6: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::package::from_package<T0>(&arg1), 1);
        register<T0>(arg0, 0x2::object::id<0x2::package::Publisher>(&arg1), arg2, arg3, arg4, arg5, arg6);
        0x2::transfer::public_transfer<0x2::package::Publisher>(arg1, 0x2::tx_context::sender(arg6));
    }

    public fun register_upgrade<T0: store + key>(arg0: &mut Registry, arg1: 0x2::package::UpgradeCap, arg2: address, arg3: 0x1::string::String, arg4: address, arg5: u64, arg6: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::package::original_package_id(&arg1);
        let v1 = 0x1::type_name::with_original_ids<T0>();
        assert!(0x2::address::to_ascii_string(0x2::object::id_to_address(&v0)) == 0x1::type_name::address_string(&v1), 1);
        register<T0>(arg0, 0x2::object::id<0x2::package::UpgradeCap>(&arg1), arg2, arg3, arg4, arg5, arg6);
        0x2::transfer::public_transfer<0x2::package::UpgradeCap>(arg1, 0x2::tx_context::sender(arg6));
    }

    fun reserve<T0>(arg0: &mut Collection<T0>) {
        assert!(0x2::object::id_to_address(&arg0.authority) == @0x0 && arg0.terms.creator == 0x2::object::id_address<Collection<T0>>(arg0), 1);
        assert!(arg0.revision == 1, 6);
        arg0.authority = 0x2::object::id<Collection<T0>>(arg0);
        arg0.revision = arg0.revision + 1;
        let v0 = Registered{
            collection_id : 0x2::object::id<Collection<T0>>(arg0),
            item_type     : 0x1::type_name::with_defining_ids<T0>(),
            terms         : arg0.terms,
            revision      : arg0.revision,
        };
        0x2::event::emit<Registered>(v0);
    }

    public fun reserve_pairs<T0>(arg0: &ModeratorCap, arg1: &mut Collection<T0>) {
        assert!(0x2::object::id_address<Collection<T0>>(arg1) == @0x11d825d18da53f1e01f30a9c149c75f645779c17395314dc2c42599cd887dde3, 1);
        reserve<T0>(arg1);
    }

    public fun select<T0: store + key, T1>(arg0: &Collection<T0>, arg1: u64, arg2: vector<address>, arg3: 0x2::coin::Coin<T1>, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        check_currency<T0, T1>(arg0);
        select_ids<T0, T1>(0x2::object::id<Collection<T0>>(arg0), arg0.policy, @0x0, terms<T0>(arg0, arg1), arg2, arg3, arg4, arg5, arg6);
    }

    fun select_ids<T0, T1>(arg0: 0x2::object::ID, arg1: address, arg2: address, arg3: Terms, arg4: vector<address>, arg5: 0x2::coin::Coin<T1>, arg6: u64, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        assert!(arg1 == @0x0 == arg2 == @0x0, 11);
        assert!(0x1::vector::length<address>(&arg4) > 0 && 0x1::vector::length<address>(&arg4) <= 400, 9);
        let v0 = @0x0;
        let v1 = &arg4;
        let v2 = 0;
        while (v2 < 0x1::vector::length<address>(v1)) {
            let v3 = 0x1::vector::borrow<address>(v1, v2);
            assert!(0x2::address::to_u256(*v3) > 0x2::address::to_u256(v0), 9);
            v0 = *v3;
            v2 = v2 + 1;
        };
        let v4 = 0x2::coin::value<T1>(&arg5);
        assert!(v4 > 0, 7);
        let v5 = 0x2::clock::timestamp_ms(arg7);
        assert!(arg6 > v5 && arg6 <= v5 + 2592000000, 13);
        let v6 = Selection<T0, T1>{
            id            : 0x2::object::new(arg8),
            collection_id : arg0,
            bidder        : 0x2::tx_context::sender(arg8),
            kiosk_id      : arg2,
            policy        : arg1,
            escrow        : 0x2::coin::into_balance<T1>(arg5),
            expires_ms    : arg6,
            terms         : arg3,
            targets       : arg4,
        };
        let v7 = Offered{
            collection_id : arg0,
            bid_id        : 0x2::object::id<Selection<T0, T1>>(&v6),
            item_type     : 0x1::type_name::with_defining_ids<T0>(),
            bidder        : v6.bidder,
            amount        : v4,
            expires_ms    : arg6,
            terms         : arg3,
        };
        0x2::event::emit<Offered>(v7);
        0x2::transfer::share_object<Selection<T0, T1>>(v6);
    }

    public fun select_locked<T0: store + key, T1>(arg0: &Collection<T0>, arg1: u64, arg2: &mut 0x2::kiosk::Kiosk, arg3: &0x2::kiosk::KioskOwnerCap, arg4: vector<address>, arg5: 0x2::coin::Coin<T1>, arg6: u64, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        check_currency<T0, T1>(arg0);
        let v0 = destination(arg2, arg3, arg8);
        select_ids<T0, T1>(0x2::object::id<Collection<T0>>(arg0), arg0.policy, v0, terms<T0>(arg0, arg1), arg4, arg5, arg6, arg7, arg8);
    }

    public fun select_standard<T0: store + key, T1>(arg0: &Registry, arg1: vector<address>, arg2: 0x2::coin::Coin<T1>, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        select_ids<T0, T1>(0x2::object::id<Registry>(arg0), @0x0, @0x0, unregistered<T0, T1>(arg0), arg1, arg2, arg3, arg4, arg5);
    }

    public fun select_standard_locked<T0: store + key, T1>(arg0: &Registry, arg1: &0x2::transfer_policy::TransferPolicy<T0>, arg2: &mut 0x2::kiosk::Kiosk, arg3: &0x2::kiosk::KioskOwnerCap, arg4: vector<address>, arg5: 0x2::coin::Coin<T1>, arg6: u64, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        let v0 = destination(arg2, arg3, arg8);
        select_ids<T0, T1>(0x2::object::id<Registry>(arg0), 0x2::object::id_address<0x2::transfer_policy::TransferPolicy<T0>>(arg1), v0, unregistered<T0, T1>(arg0), arg4, arg5, arg6, arg7, arg8);
    }

    public fun set_pairs_royalty<T0>(arg0: &mut Collection<T0>, arg1: u64, arg2: u64, arg3: &0x2::tx_context::TxContext) {
        assert!(0x2::object::id_address<Collection<T0>>(arg0) == @0x11d825d18da53f1e01f30a9c149c75f645779c17395314dc2c42599cd887dde3, 1);
        set_reserved<T0>(arg0, arg1, arg2, arg3);
    }

    fun set_reserved<T0>(arg0: &mut Collection<T0>, arg1: u64, arg2: u64, arg3: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg3) == @0x852855b79085c41056dff849a728f55577aef16ef9b65cd8c2c9d85aa2192202 && arg0.authority == 0x2::object::id<Collection<T0>>(arg0), 1);
        assert!(arg0.revision == arg1, 6);
        assert!(arg2 <= 2000, 4);
        if (arg0.terms.creator == 0x2::object::id_address<Collection<T0>>(arg0)) {
            0x2::dynamic_field::add<u8, address>(&mut arg0.id, 1, @0x852855b79085c41056dff849a728f55577aef16ef9b65cd8c2c9d85aa2192202);
        } else {
            assert!(arg0.terms.creator == @0x852855b79085c41056dff849a728f55577aef16ef9b65cd8c2c9d85aa2192202, 1);
        };
        let v0 = Terms{
            creator     : @0x852855b79085c41056dff849a728f55577aef16ef9b65cd8c2c9d85aa2192202,
            royalty_bps : arg2,
        };
        arg0.terms = v0;
        arg0.revision = arg0.revision + 1;
        let v1 = Registered{
            collection_id : 0x2::object::id<Collection<T0>>(arg0),
            item_type     : 0x1::type_name::with_defining_ids<T0>(),
            terms         : arg0.terms,
            revision      : arg0.revision,
        };
        0x2::event::emit<Registered>(v1);
    }

    fun settle<T0, T1>(arg0: &Collection<T0>, arg1: &Listing<T0>, arg2: 0x2::object::ID, arg3: 0x2::coin::Coin<T1>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(!arg0.hidden, 5);
        assert!(0x2::object::id<Collection<T0>>(arg0) == arg1.collection_id && arg2 == arg1.item_id, 9);
        check_currency<T0, T1>(arg0);
        assert!(0x2::coin::value<T1>(&arg3) <= arg1.start_price, 7);
        let v0 = 0x2::tx_context::sender(arg5);
        pay<T0, T1>(arg1.collection_id, 0x2::object::id<Listing<T0>>(arg1), arg2, arg1.seller, v0, current_price<T0>(arg1, arg4), arg1.terms, arg3, arg1.end_ms > arg1.start_ms, false, arg5);
    }

    fun settle_selection<T0, T1>(arg0: 0x2::object::ID, arg1: Selection<T0, T1>, arg2: 0x2::object::ID, arg3: bool, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        let Selection {
            id            : v0,
            collection_id : v1,
            bidder        : v2,
            kiosk_id      : _,
            policy        : _,
            escrow        : v5,
            expires_ms    : v6,
            terms         : v7,
            targets       : v8,
        } = arg1;
        let v9 = v8;
        let v10 = v5;
        let v11 = v0;
        let v12 = if (arg0 == v1) {
            let v13 = 0x2::object::id_to_address(&arg2);
            0x1::vector::contains<address>(&v9, &v13)
        } else {
            false
        };
        assert!(v12, 9);
        assert!(0x2::clock::timestamp_ms(arg4) < v6, 13);
        let v14 = 0x2::balance::value<T1>(&v10);
        let v15 = 0x2::coin::from_balance<T1>(v10, arg5);
        if (arg3) {
            let v16 = 0x2::tx_context::sender(arg5);
            assert!(v16 != v2, 14);
            let v17 = v14 / 20;
            if (v17 > 0) {
                0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(0x2::coin::split<T1>(&mut v15, v17, arg5), @0x5077e43c411dec5ef5464ae9b337c2644d0300140b9caecad860a14fd7a22711);
            };
            0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(v15, v16);
            let v18 = Sold{
                collection_id : v1,
                listing_id    : 0x2::object::uid_to_inner(&v11),
                item_type     : 0x1::type_name::with_defining_ids<T0>(),
                item_id       : arg2,
                seller        : v16,
                buyer         : v2,
                price         : v14,
                royalty       : 0,
                fee           : v17,
                creator       : @0x0,
                auction       : false,
                offer         : true,
            };
            0x2::event::emit<Sold>(v18);
        } else {
            let v19 = 0x2::tx_context::sender(arg5);
            pay<T0, T1>(v1, 0x2::object::uid_to_inner(&v11), arg2, v19, v2, v14, v7, v15, false, true, arg5);
        };
        0x2::object::delete(v11);
    }

    fun terms<T0>(arg0: &Collection<T0>, arg1: u64) : Terms {
        assert!(!arg0.hidden, 5);
        assert!(arg1 == arg0.revision, 6);
        arg0.terms
    }

    fun unregistered<T0, T1>(arg0: &Registry) : Terms {
        assert!(!0x2::dynamic_field::exists<0x1::type_name::TypeName>(&arg0.id, 0x1::type_name::with_defining_ids<T0>()), 2);
        assert!(0x1::type_name::into_string(0x1::type_name::with_defining_ids<T1>()) == arg0.currency, 10);
        Terms{
            creator     : @0x0,
            royalty_bps : 0,
        }
    }

    public fun update<T0, T1: store + key>(arg0: &mut Collection<T0>, arg1: T1, arg2: u64, arg3: u64, arg4: &0x2::tx_context::TxContext) {
        assert!(0x2::object::id<T1>(&arg1) == arg0.authority, 1);
        assert!(arg0.revision == arg2, 6);
        assert!(arg3 <= 2000, 4);
        let v0 = Terms{
            creator     : 0x2::tx_context::sender(arg4),
            royalty_bps : arg3,
        };
        arg0.terms = v0;
        arg0.revision = arg0.revision + 1;
        let v1 = Registered{
            collection_id : 0x2::object::id<Collection<T0>>(arg0),
            item_type     : 0x1::type_name::with_defining_ids<T0>(),
            terms         : arg0.terms,
            revision      : arg0.revision,
        };
        0x2::event::emit<Registered>(v1);
        0x2::transfer::public_transfer<T1>(arg1, 0x2::tx_context::sender(arg4));
    }

    // decompiled from Move bytecode v7
}

