module 0x78a13a0eb94d4370ad8e4f3c238b83c5e61a866350ca233e3811131c07de42df::market {
    struct AdminCap has store, key {
        id: 0x2::object::UID,
    }

    struct Market has key {
        id: 0x2::object::UID,
        version: u64,
        paused: bool,
        fee_bps: u64,
        fees: 0x2::balance::Balance<0x2::sui::SUI>,
    }

    struct CollectionKey<phantom T0> has copy, drop, store {
        dummy_field: bool,
    }

    struct Collection has drop, store {
        from_kiosk: bool,
    }

    struct TiersKey has copy, drop, store {
        dummy_field: bool,
    }

    struct Tier has copy, drop, store {
        min_ve_sca: u64,
        discount_bps: u64,
    }

    struct Listing<phantom T0: store + key> has store, key {
        id: 0x2::object::UID,
        nft_id: 0x2::object::ID,
        price: u64,
        seller: address,
        purchase_cap: 0x1::option::Option<0x2::kiosk::PurchaseCap<T0>>,
    }

    struct NftKey has copy, drop, store {
        dummy_field: bool,
    }

    struct Listed has copy, drop {
        listing_id: 0x2::object::ID,
        nft_id: 0x2::object::ID,
        nft_type: 0x1::ascii::String,
        seller: address,
        price: u64,
        kiosk_id: 0x1::option::Option<0x2::object::ID>,
    }

    struct Repriced has copy, drop {
        listing_id: 0x2::object::ID,
        nft_id: 0x2::object::ID,
        nft_type: 0x1::ascii::String,
        seller: address,
        old_price: u64,
        price: u64,
        kiosk_id: 0x1::option::Option<0x2::object::ID>,
    }

    struct Cancelled has copy, drop {
        listing_id: 0x2::object::ID,
        nft_id: 0x2::object::ID,
        nft_type: 0x1::ascii::String,
        seller: address,
        price: u64,
        kiosk_id: 0x1::option::Option<0x2::object::ID>,
    }

    struct Sold has copy, drop {
        listing_id: 0x2::object::ID,
        nft_id: 0x2::object::ID,
        nft_type: 0x1::ascii::String,
        seller: address,
        buyer: address,
        price: u64,
        fee: u64,
        kiosk_id: 0x1::option::Option<0x2::object::ID>,
    }

    struct FeeChanged has copy, drop {
        old_fee_bps: u64,
        fee_bps: u64,
    }

    struct PausedChanged has copy, drop {
        paused: bool,
    }

    struct CollectionChanged has copy, drop {
        nft_type: 0x1::ascii::String,
        enabled: bool,
        from_kiosk: bool,
    }

    struct DiscountTiersChanged has copy, drop {
        min_ve_sca: vector<u64>,
        discount_bps: vector<u64>,
    }

    struct FeesWithdrawn has copy, drop {
        amount: u64,
    }

    fun add_listing<T0: store + key>(arg0: &mut Market, arg1: 0x2::object::ID, arg2: u64, arg3: 0x1::option::Option<0x2::kiosk::PurchaseCap<T0>>, arg4: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        let v0 = Listing<T0>{
            id           : 0x2::object::new(arg4),
            nft_id       : arg1,
            price        : arg2,
            seller       : 0x2::tx_context::sender(arg4),
            purchase_cap : arg3,
        };
        let v1 = 0x2::object::id<Listing<T0>>(&v0);
        let v2 = Listed{
            listing_id : v1,
            nft_id     : arg1,
            nft_type   : nft_type<T0>(),
            seller     : v0.seller,
            price      : arg2,
            kiosk_id   : kiosk_id<T0>(&v0),
        };
        0x2::event::emit<Listed>(v2);
        0x2::dynamic_object_field::add<0x2::object::ID, Listing<T0>>(&mut arg0.id, arg1, v0);
        v1
    }

    fun assert_held<T0: store + key>(arg0: &Listing<T0>) {
        assert!(0x1::option::is_none<0x2::kiosk::PurchaseCap<T0>>(&arg0.purchase_cap), 3);
    }

    fun assert_in_kiosk<T0: store + key>(arg0: &Listing<T0>, arg1: &0x2::kiosk::Kiosk) {
        assert!(0x1::option::is_some<0x2::kiosk::PurchaseCap<T0>>(&arg0.purchase_cap), 3);
        assert!(0x2::kiosk::purchase_cap_kiosk<T0>(0x1::option::borrow<0x2::kiosk::PurchaseCap<T0>>(&arg0.purchase_cap)) == 0x2::object::id<0x2::kiosk::Kiosk>(arg1), 7);
    }

    fun assert_open<T0>(arg0: &Market, arg1: bool) {
        assert_version(arg0);
        assert!(!arg0.paused, 1);
        assert!(is_enabled<T0>(arg0), 2);
        let v0 = CollectionKey<T0>{dummy_field: false};
        assert!(0x2::dynamic_field::borrow<CollectionKey<T0>, Collection>(&arg0.id, v0).from_kiosk == arg1, 3);
    }

    fun assert_price(arg0: u64) {
        assert!(arg0 > 0 && arg0 <= 0x78a13a0eb94d4370ad8e4f3c238b83c5e61a866350ca233e3811131c07de42df::fee::max_price(), 4);
    }

    fun assert_version(arg0: &Market) {
        assert!(arg0.version == 1, 0);
    }

    public fun buy<T0: store + key>(arg0: &mut Market, arg1: &mut 0x2::kiosk::Kiosk, arg2: 0x2::object::ID, arg3: 0x2::object::ID, arg4: 0x2::coin::Coin<0x2::sui::SUI>, arg5: &mut 0x2::tx_context::TxContext) : (T0, 0x2::transfer_policy::TransferRequest<T0>) {
        buy_discounted<T0>(arg0, arg1, arg2, arg3, 0, arg4, arg5)
    }

    public(friend) fun buy_discounted<T0: store + key>(arg0: &mut Market, arg1: &mut 0x2::kiosk::Kiosk, arg2: 0x2::object::ID, arg3: 0x2::object::ID, arg4: u64, arg5: 0x2::coin::Coin<0x2::sui::SUI>, arg6: &mut 0x2::tx_context::TxContext) : (T0, 0x2::transfer_policy::TransferRequest<T0>) {
        assert_open<T0>(arg0, true);
        let v0 = 0x2::dynamic_object_field::remove<0x2::object::ID, Listing<T0>>(&mut arg0.id, arg2);
        assert!(0x2::object::id<Listing<T0>>(&v0) == arg3, 10);
        assert_in_kiosk<T0>(&v0, arg1);
        let Listing {
            id           : v1,
            nft_id       : _,
            price        : _,
            seller       : _,
            purchase_cap : v5,
        } = v0;
        0x2::object::delete(v1);
        0x2::kiosk::purchase_with_cap<T0>(arg1, 0x1::option::destroy_some<0x2::kiosk::PurchaseCap<T0>>(v5), take_fee<T0>(arg0, &v0, arg4, arg5, arg6))
    }

    public fun buy_held<T0: store + key>(arg0: &mut Market, arg1: 0x2::object::ID, arg2: 0x2::object::ID, arg3: 0x2::coin::Coin<0x2::sui::SUI>, arg4: &mut 0x2::tx_context::TxContext) : T0 {
        buy_held_discounted<T0>(arg0, arg1, arg2, 0, arg3, arg4)
    }

    public(friend) fun buy_held_discounted<T0: store + key>(arg0: &mut Market, arg1: 0x2::object::ID, arg2: 0x2::object::ID, arg3: u64, arg4: 0x2::coin::Coin<0x2::sui::SUI>, arg5: &mut 0x2::tx_context::TxContext) : T0 {
        assert_open<T0>(arg0, false);
        let v0 = 0x2::dynamic_object_field::remove<0x2::object::ID, Listing<T0>>(&mut arg0.id, arg1);
        assert!(0x2::object::id<Listing<T0>>(&v0) == arg2, 10);
        assert_held<T0>(&v0);
        0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(take_fee<T0>(arg0, &v0, arg3, arg4, arg5), v0.seller);
        take_held<T0>(v0)
    }

    public fun cancel<T0: store + key>(arg0: &mut Market, arg1: &mut 0x2::kiosk::Kiosk, arg2: &0x2::kiosk::KioskOwnerCap, arg3: 0x2::object::ID) {
        assert!(0x2::kiosk::has_access(arg1, arg2), 6);
        let v0 = 0x2::dynamic_object_field::remove<0x2::object::ID, Listing<T0>>(&mut arg0.id, arg3);
        assert_in_kiosk<T0>(&v0, arg1);
        emit_cancelled<T0>(&v0);
        let Listing {
            id           : v1,
            nft_id       : _,
            price        : _,
            seller       : _,
            purchase_cap : v5,
        } = v0;
        0x2::object::delete(v1);
        0x2::kiosk::return_purchase_cap<T0>(arg1, 0x1::option::destroy_some<0x2::kiosk::PurchaseCap<T0>>(v5));
    }

    public(friend) entry fun cancel_held<T0: store + key>(arg0: &mut Market, arg1: 0x2::object::ID, arg2: &0x2::tx_context::TxContext) {
        let v0 = 0x2::dynamic_object_field::remove<0x2::object::ID, Listing<T0>>(&mut arg0.id, arg1);
        assert_held<T0>(&v0);
        let v1 = v0.seller;
        assert!(v1 == 0x2::tx_context::sender(arg2), 6);
        emit_cancelled<T0>(&v0);
        0x2::transfer::public_transfer<T0>(take_held<T0>(v0), v1);
    }

    public fun disable<T0: store + key>(arg0: &AdminCap, arg1: &mut Market) {
        assert_version(arg1);
        assert!(is_enabled<T0>(arg1), 2);
        let v0 = CollectionKey<T0>{dummy_field: false};
        let Collection { from_kiosk: v1 } = 0x2::dynamic_field::remove<CollectionKey<T0>, Collection>(&mut arg1.id, v0);
        let v2 = CollectionChanged{
            nft_type   : nft_type<T0>(),
            enabled    : false,
            from_kiosk : v1,
        };
        0x2::event::emit<CollectionChanged>(v2);
    }

    public fun discount_bps(arg0: &Market, arg1: u64) : u64 {
        let v0 = 0;
        let v1 = TiersKey{dummy_field: false};
        if (0x2::dynamic_field::exists_<TiersKey>(&arg0.id, v1)) {
            let v2 = TiersKey{dummy_field: false};
            let v3 = 0x2::dynamic_field::borrow<TiersKey, vector<Tier>>(&arg0.id, v2);
            let v4 = 0;
            while (v4 < 0x1::vector::length<Tier>(v3)) {
                let v5 = 0x1::vector::borrow<Tier>(v3, v4);
                if (arg1 >= v5.min_ve_sca) {
                    v0 = v5.discount_bps;
                };
                v4 = v4 + 1;
            };
        };
        v0
    }

    fun emit_cancelled<T0: store + key>(arg0: &Listing<T0>) {
        let v0 = Cancelled{
            listing_id : 0x2::object::id<Listing<T0>>(arg0),
            nft_id     : arg0.nft_id,
            nft_type   : nft_type<T0>(),
            seller     : arg0.seller,
            price      : arg0.price,
            kiosk_id   : kiosk_id<T0>(arg0),
        };
        0x2::event::emit<Cancelled>(v0);
    }

    fun enable<T0>(arg0: &mut Market, arg1: bool) {
        assert_version(arg0);
        let v0 = CollectionKey<T0>{dummy_field: false};
        0x2::dynamic_field::remove_if_exists<CollectionKey<T0>, Collection>(&mut arg0.id, v0);
        let v1 = Collection{from_kiosk: arg1};
        0x2::dynamic_field::add<CollectionKey<T0>, Collection>(&mut arg0.id, v0, v1);
        let v2 = CollectionChanged{
            nft_type   : nft_type<T0>(),
            enabled    : true,
            from_kiosk : arg1,
        };
        0x2::event::emit<CollectionChanged>(v2);
    }

    public fun enable_from_kiosk<T0: store + key>(arg0: &AdminCap, arg1: &mut Market, arg2: &0x2::transfer_policy::TransferPolicy<T0>) {
        enable<T0>(arg1, true);
    }

    public fun enable_held<T0: store + key>(arg0: &AdminCap, arg1: &mut Market) {
        enable<T0>(arg1, false);
    }

    public fun fee_bps(arg0: &Market) : u64 {
        arg0.fee_bps
    }

    public fun fees_value(arg0: &Market) : u64 {
        0x2::balance::value<0x2::sui::SUI>(&arg0.fees)
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = Market{
            id      : 0x2::object::new(arg0),
            version : 1,
            paused  : true,
            fee_bps : 0,
            fees    : 0x2::balance::zero<0x2::sui::SUI>(),
        };
        0x2::transfer::share_object<Market>(v0);
        let v1 = AdminCap{id: 0x2::object::new(arg0)};
        0x2::transfer::transfer<AdminCap>(v1, 0x2::tx_context::sender(arg0));
    }

    public fun is_enabled<T0>(arg0: &Market) : bool {
        let v0 = CollectionKey<T0>{dummy_field: false};
        0x2::dynamic_field::exists_with_type<CollectionKey<T0>, Collection>(&arg0.id, v0)
    }

    public fun is_listed(arg0: &Market, arg1: 0x2::object::ID) : bool {
        0x2::dynamic_object_field::exists_<0x2::object::ID>(&arg0.id, arg1)
    }

    public fun is_open<T0>(arg0: &Market, arg1: bool) : bool {
        if (arg0.version == 1) {
            if (!arg0.paused) {
                if (is_enabled<T0>(arg0)) {
                    let v1 = CollectionKey<T0>{dummy_field: false};
                    0x2::dynamic_field::borrow<CollectionKey<T0>, Collection>(&arg0.id, v1).from_kiosk == arg1
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        }
    }

    public fun is_paused(arg0: &Market) : bool {
        arg0.paused
    }

    fun kiosk_id<T0: store + key>(arg0: &Listing<T0>) : 0x1::option::Option<0x2::object::ID> {
        let v0 = &arg0.purchase_cap;
        if (0x1::option::is_some<0x2::kiosk::PurchaseCap<T0>>(v0)) {
            0x1::option::some<0x2::object::ID>(0x2::kiosk::purchase_cap_kiosk<T0>(0x1::option::borrow<0x2::kiosk::PurchaseCap<T0>>(v0)))
        } else {
            0x1::option::none<0x2::object::ID>()
        }
    }

    public fun list<T0: store + key>(arg0: &mut Market, arg1: &mut 0x2::kiosk::Kiosk, arg2: &0x2::kiosk::KioskOwnerCap, arg3: 0x2::object::ID, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        assert_open<T0>(arg0, true);
        assert_price(arg4);
        let v0 = 0x1::option::some<0x2::kiosk::PurchaseCap<T0>>(0x2::kiosk::list_with_purchase_cap<T0>(arg1, arg2, arg3, arg4, arg5));
        add_listing<T0>(arg0, arg3, arg4, v0, arg5)
    }

    public fun list_held<T0: store + key>(arg0: &mut Market, arg1: T0, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        assert_open<T0>(arg0, false);
        assert_price(arg2);
        let v0 = 0x2::object::id<T0>(&arg1);
        let v1 = add_listing<T0>(arg0, v0, arg2, 0x1::option::none<0x2::kiosk::PurchaseCap<T0>>(), arg3);
        let v2 = NftKey{dummy_field: false};
        0x2::dynamic_object_field::add<NftKey, T0>(&mut 0x2::dynamic_object_field::borrow_mut<0x2::object::ID, Listing<T0>>(&mut arg0.id, v0).id, v2, arg1);
        v1
    }

    public fun listing_id<T0: store + key>(arg0: &Market, arg1: 0x2::object::ID) : 0x2::object::ID {
        0x2::object::id<Listing<T0>>(0x2::dynamic_object_field::borrow<0x2::object::ID, Listing<T0>>(&arg0.id, arg1))
    }

    public fun migrate(arg0: &AdminCap, arg1: &mut Market) {
        assert!(arg1.version < 1, 9);
        arg1.version = 1;
    }

    fun nft_type<T0>() : 0x1::ascii::String {
        0x1::type_name::into_string(0x1::type_name::with_defining_ids<T0>())
    }

    public fun quote<T0: store + key>(arg0: &Market, arg1: 0x2::object::ID) : (u64, u64) {
        let v0 = 0x2::dynamic_object_field::borrow<0x2::object::ID, Listing<T0>>(&arg0.id, arg1);
        (v0.price, 0x78a13a0eb94d4370ad8e4f3c238b83c5e61a866350ca233e3811131c07de42df::fee::on_price(v0.price, arg0.fee_bps))
    }

    public fun reprice<T0: store + key>(arg0: &mut Market, arg1: &mut 0x2::kiosk::Kiosk, arg2: &0x2::kiosk::KioskOwnerCap, arg3: 0x2::object::ID, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) {
        assert_version(arg0);
        assert_price(arg4);
        assert!(0x2::kiosk::has_access(arg1, arg2), 6);
        let v0 = 0x2::dynamic_object_field::borrow_mut<0x2::object::ID, Listing<T0>>(&mut arg0.id, arg3);
        assert_in_kiosk<T0>(v0, arg1);
        0x2::kiosk::return_purchase_cap<T0>(arg1, 0x1::option::extract<0x2::kiosk::PurchaseCap<T0>>(&mut v0.purchase_cap));
        0x1::option::fill<0x2::kiosk::PurchaseCap<T0>>(&mut v0.purchase_cap, 0x2::kiosk::list_with_purchase_cap<T0>(arg1, arg2, arg3, arg4, arg5));
        set_price<T0>(v0, arg4);
    }

    public(friend) entry fun reprice_held<T0: store + key>(arg0: &mut Market, arg1: 0x2::object::ID, arg2: u64, arg3: &0x2::tx_context::TxContext) {
        assert_version(arg0);
        assert_price(arg2);
        let v0 = 0x2::dynamic_object_field::borrow_mut<0x2::object::ID, Listing<T0>>(&mut arg0.id, arg1);
        assert_held<T0>(v0);
        assert!(v0.seller == 0x2::tx_context::sender(arg3), 6);
        set_price<T0>(v0, arg2);
    }

    public fun set_discount_tiers(arg0: &AdminCap, arg1: &mut Market, arg2: vector<u64>, arg3: vector<u64>) {
        assert_version(arg1);
        assert!(0x1::vector::length<u64>(&arg2) == 0x1::vector::length<u64>(&arg3), 11);
        let v0 = 0x1::vector::empty<Tier>();
        let v1 = 0;
        while (v1 < 0x1::vector::length<u64>(&arg2)) {
            assert!(v1 == 0 || *0x1::vector::borrow<u64>(&arg2, v1) > *0x1::vector::borrow<u64>(&arg2, v1 - 1), 11);
            assert!(*0x1::vector::borrow<u64>(&arg3, v1) <= 10000, 11);
            let v2 = Tier{
                min_ve_sca   : *0x1::vector::borrow<u64>(&arg2, v1),
                discount_bps : *0x1::vector::borrow<u64>(&arg3, v1),
            };
            0x1::vector::push_back<Tier>(&mut v0, v2);
            v1 = v1 + 1;
        };
        let v3 = TiersKey{dummy_field: false};
        0x2::dynamic_field::remove_if_exists<TiersKey, vector<Tier>>(&mut arg1.id, v3);
        let v4 = TiersKey{dummy_field: false};
        0x2::dynamic_field::add<TiersKey, vector<Tier>>(&mut arg1.id, v4, v0);
        let v5 = DiscountTiersChanged{
            min_ve_sca   : arg2,
            discount_bps : arg3,
        };
        0x2::event::emit<DiscountTiersChanged>(v5);
    }

    public fun set_fee_bps(arg0: &AdminCap, arg1: &mut Market, arg2: u64) {
        assert_version(arg1);
        assert!(arg2 <= 0x78a13a0eb94d4370ad8e4f3c238b83c5e61a866350ca233e3811131c07de42df::fee::max_fee_bps(), 8);
        let v0 = FeeChanged{
            old_fee_bps : arg1.fee_bps,
            fee_bps     : arg2,
        };
        0x2::event::emit<FeeChanged>(v0);
        arg1.fee_bps = arg2;
    }

    public fun set_paused(arg0: &AdminCap, arg1: &mut Market, arg2: bool) {
        assert_version(arg1);
        arg1.paused = arg2;
        let v0 = PausedChanged{paused: arg2};
        0x2::event::emit<PausedChanged>(v0);
    }

    fun set_price<T0: store + key>(arg0: &mut Listing<T0>, arg1: u64) {
        let v0 = Repriced{
            listing_id : 0x2::object::id<Listing<T0>>(arg0),
            nft_id     : arg0.nft_id,
            nft_type   : nft_type<T0>(),
            seller     : arg0.seller,
            old_price  : arg0.price,
            price      : arg1,
            kiosk_id   : kiosk_id<T0>(arg0),
        };
        0x2::event::emit<Repriced>(v0);
        arg0.price = arg1;
    }

    fun take_fee<T0: store + key>(arg0: &mut Market, arg1: &Listing<T0>, arg2: u64, arg3: 0x2::coin::Coin<0x2::sui::SUI>, arg4: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0x2::sui::SUI> {
        let v0 = arg1.price;
        let v1 = 0x78a13a0eb94d4370ad8e4f3c238b83c5e61a866350ca233e3811131c07de42df::fee::after_discount(0x78a13a0eb94d4370ad8e4f3c238b83c5e61a866350ca233e3811131c07de42df::fee::on_price(v0, arg0.fee_bps), arg2);
        assert!(0x2::coin::value<0x2::sui::SUI>(&arg3) == v0 + v1, 5);
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.fees, 0x2::coin::into_balance<0x2::sui::SUI>(0x2::coin::split<0x2::sui::SUI>(&mut arg3, v1, arg4)));
        let v2 = Sold{
            listing_id : 0x2::object::id<Listing<T0>>(arg1),
            nft_id     : arg1.nft_id,
            nft_type   : nft_type<T0>(),
            seller     : arg1.seller,
            buyer      : 0x2::tx_context::sender(arg4),
            price      : v0,
            fee        : v1,
            kiosk_id   : kiosk_id<T0>(arg1),
        };
        0x2::event::emit<Sold>(v2);
        arg3
    }

    fun take_held<T0: store + key>(arg0: Listing<T0>) : T0 {
        let v0 = NftKey{dummy_field: false};
        let Listing {
            id           : v1,
            nft_id       : _,
            price        : _,
            seller       : _,
            purchase_cap : v5,
        } = arg0;
        0x1::option::destroy_none<0x2::kiosk::PurchaseCap<T0>>(v5);
        0x2::object::delete(v1);
        0x2::dynamic_object_field::remove<NftKey, T0>(&mut arg0.id, v0)
    }

    public fun version(arg0: &Market) : u64 {
        arg0.version
    }

    public fun withdraw_fees(arg0: &AdminCap, arg1: &mut Market, arg2: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0x2::sui::SUI> {
        assert_version(arg1);
        let v0 = 0x2::balance::withdraw_all<0x2::sui::SUI>(&mut arg1.fees);
        let v1 = FeesWithdrawn{amount: 0x2::balance::value<0x2::sui::SUI>(&v0)};
        0x2::event::emit<FeesWithdrawn>(v1);
        0x2::coin::from_balance<0x2::sui::SUI>(v0, arg2)
    }

    // decompiled from Move bytecode v6
}

