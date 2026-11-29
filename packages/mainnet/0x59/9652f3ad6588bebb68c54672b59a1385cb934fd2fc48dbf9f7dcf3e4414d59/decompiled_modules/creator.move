module 0x599652f3ad6588bebb68c54672b59a1385cb934fd2fc48dbf9f7dcf3e4414d59::creator {
    struct CREATOR has drop {
        dummy_field: bool,
    }

    struct CreatorKey has store, key {
        id: 0x2::object::UID,
        coin_type: 0x1::ascii::String,
        original_creator: address,
        coin_symbol: 0x1::string::String,
        coin_name: 0x1::string::String,
        image_url: 0x1::string::String,
    }

    struct CoinInfo<phantom T0> has key {
        id: 0x2::object::UID,
        key_id: 0x2::object::ID,
        creator: address,
        banner_url: 0x1::string::String,
        x_url: 0x1::string::String,
        telegram_url: 0x1::string::String,
        website_url: 0x1::string::String,
        pool_id: 0x1::option::Option<0x2::object::ID>,
        created_ms: u64,
    }

    struct MetaKey has copy, drop, store {
        dummy_field: bool,
    }

    struct TokensKey has copy, drop, store {
        dummy_field: bool,
    }

    struct PositionKey has copy, drop, store {
        dummy_field: bool,
    }

    struct CoinCreated has copy, drop {
        info_id: 0x2::object::ID,
        key_id: 0x2::object::ID,
        creator: address,
        coin_type: 0x1::ascii::String,
    }

    struct CoinEdited has copy, drop {
        info_id: 0x2::object::ID,
        editor: address,
    }

    struct PoolCreated has copy, drop {
        info_id: 0x2::object::ID,
        pool_id: 0x2::object::ID,
        owner: address,
        token_amount: u64,
        sui_amount: u64,
        tick_spacing: u32,
    }

    fun check_links(arg0: &0x1::string::String, arg1: &0x1::string::String, arg2: &0x1::string::String, arg3: &0x1::string::String) {
        let v0 = if (0x1::string::length(arg0) <= 400) {
            if (0x1::string::length(arg1) <= 400) {
                if (0x1::string::length(arg2) <= 400) {
                    0x1::string::length(arg3) <= 400
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 200);
    }

    public fun create<T0>(arg0: &mut 0x599652f3ad6588bebb68c54672b59a1385cb934fd2fc48dbf9f7dcf3e4414d59::config::Config, arg1: &mut 0x2::coin_registry::CoinRegistry, arg2: 0x2::transfer::Receiving<0x2::coin_registry::Currency<T0>>, arg3: 0x2::coin_registry::MetadataCap<T0>, arg4: 0x2::transfer::Receiving<0x2::coin::Coin<T0>>, arg5: 0x2::coin::Coin<0x2::sui::SUI>, arg6: 0x1::string::String, arg7: 0x1::string::String, arg8: 0x1::string::String, arg9: 0x1::string::String, arg10: 0x1::string::String, arg11: 0x1::string::String, arg12: 0x1::string::String, arg13: &mut 0x2::kiosk::Kiosk, arg14: &0x2::kiosk::KioskOwnerCap, arg15: &0x2::transfer_policy::TransferPolicy<CreatorKey>, arg16: &0x2::clock::Clock, arg17: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0x2::sui::SUI> {
        0x599652f3ad6588bebb68c54672b59a1385cb934fd2fc48dbf9f7dcf3e4414d59::config::assert_not_paused(arg0);
        check_links(&arg8, &arg9, &arg10, &arg11);
        let v0 = if (0x1::string::length(&arg12) <= 400) {
            if (0x1::string::length(&arg6) <= 32) {
                0x1::string::length(&arg7) <= 64
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 200);
        0x599652f3ad6588bebb68c54672b59a1385cb934fd2fc48dbf9f7dcf3e4414d59::config::charge(arg0, &mut arg5, 0, arg17);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x599652f3ad6588bebb68c54672b59a1385cb934fd2fc48dbf9f7dcf3e4414d59::config::receive_supply<T0>(arg0, arg4), 0x2::tx_context::sender(arg17));
        0x2::coin_registry::finalize_registration<T0>(arg1, arg2, arg17);
        let v1 = 0x1::type_name::into_string(0x1::type_name::with_defining_ids<T0>());
        let v2 = CreatorKey{
            id               : 0x2::object::new(arg17),
            coin_type        : v1,
            original_creator : 0x2::tx_context::sender(arg17),
            coin_symbol      : arg6,
            coin_name        : arg7,
            image_url        : arg12,
        };
        0x599652f3ad6588bebb68c54672b59a1385cb934fd2fc48dbf9f7dcf3e4414d59::config::record_creator(arg0, 0x2::object::id<CreatorKey>(&v2), 0x2::tx_context::sender(arg17));
        let v3 = MetaKey{dummy_field: false};
        0x2::dynamic_object_field::add<MetaKey, 0x2::coin_registry::MetadataCap<T0>>(&mut v2.id, v3, arg3);
        let v4 = CoinInfo<T0>{
            id           : 0x2::object::new(arg17),
            key_id       : 0x2::object::id<CreatorKey>(&v2),
            creator      : 0x2::tx_context::sender(arg17),
            banner_url   : arg8,
            x_url        : arg9,
            telegram_url : arg10,
            website_url  : arg11,
            pool_id      : 0x1::option::none<0x2::object::ID>(),
            created_ms   : 0x2::clock::timestamp_ms(arg16),
        };
        let v5 = CoinCreated{
            info_id   : 0x2::object::id<CoinInfo<T0>>(&v4),
            key_id    : 0x2::object::id<CreatorKey>(&v2),
            creator   : 0x2::tx_context::sender(arg17),
            coin_type : v1,
        };
        0x2::event::emit<CoinCreated>(v5);
        0x2::transfer::share_object<CoinInfo<T0>>(v4);
        0x2::kiosk::lock<CreatorKey>(arg13, arg14, arg15, v2);
        arg5
    }

    public fun create_creator_display(arg0: &0x599652f3ad6588bebb68c54672b59a1385cb934fd2fc48dbf9f7dcf3e4414d59::loopump::AdminCap, arg1: &mut 0x2::display_registry::DisplayRegistry, arg2: 0x1::string::String, arg3: &mut 0x2::tx_context::TxContext) : 0x2::display_registry::DisplayCap<CreatorKey> {
        let (v0, v1) = 0x2::display_registry::new<CreatorKey>(arg1, 0x1::internal::permit<CreatorKey>(), arg3);
        let v2 = v1;
        let v3 = v0;
        0x2::display_registry::set<CreatorKey>(&mut v3, &v2, 0x1::string::utf8(b"name"), 0x1::string::utf8(x"7b636f696e5f73796d626f6c7d20c2b72043726561746f72204b6579"));
        0x2::display_registry::set<CreatorKey>(&mut v3, &v2, 0x1::string::utf8(b"description"), 0x1::string::utf8(b"LOOPUMP Creator collection. Creator Key of {coin_name} ({coin_symbol}): controls the coin's image, description and links, can open its pool, and carries what its owner puts inside."));
        0x2::display_registry::set<CreatorKey>(&mut v3, &v2, 0x1::string::utf8(b"image_url"), 0x1::string::utf8(b"{image_url}"));
        0x2::display_registry::set<CreatorKey>(&mut v3, &v2, 0x1::string::utf8(b"project_url"), arg2);
        0x2::display_registry::share<CreatorKey>(v3);
        v2
    }

    public fun create_pool<T0>(arg0: &0x599652f3ad6588bebb68c54672b59a1385cb934fd2fc48dbf9f7dcf3e4414d59::config::Config, arg1: &CreatorKey, arg2: &mut CoinInfo<T0>, arg3: &mut 0x2::coin_registry::Currency<T0>, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg5: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::factory::Pools, arg6: &0x2::coin::CoinMetadata<0x2::sui::SUI>, arg7: 0x2::coin::Coin<0x2::sui::SUI>, arg8: 0x2::coin::Coin<T0>, arg9: 0x2::coin::Coin<0x2::sui::SUI>, arg10: u32, arg11: &0x2::clock::Clock, arg12: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<0x2::sui::SUI>, 0x2::coin::Coin<0x2::sui::SUI>) {
        0x599652f3ad6588bebb68c54672b59a1385cb934fd2fc48dbf9f7dcf3e4414d59::config::assert_not_paused(arg0);
        assert!(arg2.key_id == 0x2::object::id<CreatorKey>(arg1), 201);
        assert!(0x1::option::is_none<0x2::object::ID>(&arg2.pool_id), 202);
        assert!(0x599652f3ad6588bebb68c54672b59a1385cb934fd2fc48dbf9f7dcf3e4414d59::cetus_adapter::is_allowed_tick_spacing(arg10), 203);
        let v0 = 0x2::coin::value<T0>(&arg8);
        let v1 = 0x2::coin::value<0x2::sui::SUI>(&arg9);
        assert!(v0 > 0 && v1 > 0, 204);
        0x599652f3ad6588bebb68c54672b59a1385cb934fd2fc48dbf9f7dcf3e4414d59::config::charge(arg0, &mut arg7, 1, arg12);
        let (v2, v3) = 0x2::coin_registry::borrow_legacy_metadata<T0>(arg3, arg12);
        let v4 = v2;
        let (v5, v6, v7) = 0x599652f3ad6588bebb68c54672b59a1385cb934fd2fc48dbf9f7dcf3e4414d59::cetus_adapter::create_full_range_pool<T0, 0x2::sui::SUI>(arg4, arg5, arg10, arg8, arg9, &v4, arg6, 0x2::coin_registry::icon_url<T0>(arg3), arg11, arg12);
        let v8 = v7;
        let v9 = v6;
        let v10 = v5;
        0x2::coin_registry::return_borrowed_legacy_metadata<T0>(arg3, v4, v3, arg12);
        let v11 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::pool_id(&v10);
        arg2.pool_id = 0x1::option::some<0x2::object::ID>(v11);
        let v12 = PoolCreated{
            info_id      : 0x2::object::id<CoinInfo<T0>>(arg2),
            pool_id      : v11,
            owner        : 0x2::tx_context::sender(arg12),
            token_amount : v0 - 0x2::coin::value<T0>(&v9),
            sui_amount   : v1 - 0x2::coin::value<0x2::sui::SUI>(&v8),
            tick_spacing : arg10,
        };
        0x2::event::emit<PoolCreated>(v12);
        0x2::transfer::public_transfer<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(v10, 0x2::tx_context::sender(arg12));
        (v9, v8, arg7)
    }

    public fun deposit_position<T0>(arg0: &mut CreatorKey, arg1: &CoinInfo<T0>, arg2: 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position) {
        assert!(arg1.key_id == 0x2::object::id<CreatorKey>(arg0), 201);
        assert!(0x1::option::is_some<0x2::object::ID>(&arg1.pool_id) && 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::pool_id(&arg2) == *0x1::option::borrow<0x2::object::ID>(&arg1.pool_id), 206);
        let v0 = PositionKey{dummy_field: false};
        0x2::dynamic_object_field::add<PositionKey, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg0.id, v0, arg2);
    }

    public fun deposit_tokens<T0>(arg0: &mut CreatorKey, arg1: 0x2::coin::Coin<T0>) {
        assert!(0x1::type_name::into_string(0x1::type_name::with_defining_ids<T0>()) == arg0.coin_type, 205);
        let v0 = TokensKey{dummy_field: false};
        if (!dynamic_field_exists<0x2::balance::Balance<T0>>(arg0, v0)) {
            let v1 = TokensKey{dummy_field: false};
            0x2::dynamic_field::add<TokensKey, 0x2::balance::Balance<T0>>(&mut arg0.id, v1, 0x2::balance::zero<T0>());
        };
        let v2 = TokensKey{dummy_field: false};
        0x2::balance::join<T0>(0x2::dynamic_field::borrow_mut<TokensKey, 0x2::balance::Balance<T0>>(&mut arg0.id, v2), 0x2::coin::into_balance<T0>(arg1));
    }

    fun dynamic_field_exists<T0: store>(arg0: &CreatorKey, arg1: TokensKey) : bool {
        0x2::dynamic_field::exists_with_type<TokensKey, T0>(&arg0.id, arg1)
    }

    public fun edit<T0>(arg0: &0x599652f3ad6588bebb68c54672b59a1385cb934fd2fc48dbf9f7dcf3e4414d59::config::Config, arg1: &mut CreatorKey, arg2: &mut CoinInfo<T0>, arg3: &mut 0x2::coin_registry::Currency<T0>, arg4: 0x2::coin::Coin<0x2::sui::SUI>, arg5: 0x1::string::String, arg6: 0x1::string::String, arg7: 0x1::string::String, arg8: 0x1::string::String, arg9: 0x1::string::String, arg10: 0x1::string::String, arg11: 0x1::string::String, arg12: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0x2::sui::SUI> {
        assert!(arg2.key_id == 0x2::object::id<CreatorKey>(arg1), 201);
        check_links(&arg7, &arg8, &arg9, &arg10);
        let v0 = if (0x1::string::length(&arg5) <= 1000) {
            if (0x1::string::length(&arg6) <= 400) {
                0x1::string::length(&arg11) <= 400
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 200);
        0x599652f3ad6588bebb68c54672b59a1385cb934fd2fc48dbf9f7dcf3e4414d59::config::charge(arg0, &mut arg4, 2, arg12);
        let v1 = MetaKey{dummy_field: false};
        let v2 = 0x2::dynamic_object_field::borrow<MetaKey, 0x2::coin_registry::MetadataCap<T0>>(&arg1.id, v1);
        0x2::coin_registry::set_description<T0>(arg3, v2, arg5);
        0x2::coin_registry::set_icon_url<T0>(arg3, v2, arg6);
        arg1.coin_symbol = 0x2::coin_registry::symbol<T0>(arg3);
        arg1.coin_name = 0x2::coin_registry::name<T0>(arg3);
        arg1.image_url = arg11;
        arg2.banner_url = arg7;
        arg2.x_url = arg8;
        arg2.telegram_url = arg9;
        arg2.website_url = arg10;
        let v3 = CoinEdited{
            info_id : 0x2::object::id<CoinInfo<T0>>(arg2),
            editor  : 0x2::tx_context::sender(arg12),
        };
        0x2::event::emit<CoinEdited>(v3);
        arg4
    }

    public fun has_position(arg0: &CreatorKey) : bool {
        let v0 = PositionKey{dummy_field: false};
        0x2::dynamic_object_field::exists<PositionKey>(&arg0.id, v0)
    }

    public fun info_creator<T0>(arg0: &CoinInfo<T0>) : address {
        arg0.creator
    }

    public fun info_key_id<T0>(arg0: &CoinInfo<T0>) : 0x2::object::ID {
        arg0.key_id
    }

    public fun info_pool_id<T0>(arg0: &CoinInfo<T0>) : 0x1::option::Option<0x2::object::ID> {
        arg0.pool_id
    }

    fun init(arg0: CREATOR, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::package::claim<CREATOR>(arg0, arg1);
        let (v1, v2) = 0x2::transfer_policy::new<CreatorKey>(&v0, arg1);
        let v3 = v2;
        let v4 = v1;
        0x599652f3ad6588bebb68c54672b59a1385cb934fd2fc48dbf9f7dcf3e4414d59::royalty::add<CreatorKey>(&mut v4, &v3, 300, 300);
        0x2::transfer::public_share_object<0x2::transfer_policy::TransferPolicy<CreatorKey>>(v4);
        0x2::transfer::public_transfer<0x2::transfer_policy::TransferPolicyCap<CreatorKey>>(v3, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0x2::package::Publisher>(v0, 0x2::tx_context::sender(arg1));
    }

    public fun key_coin_type(arg0: &CreatorKey) : 0x1::ascii::String {
        arg0.coin_type
    }

    public fun key_image(arg0: &CreatorKey) : 0x1::string::String {
        arg0.image_url
    }

    public fun key_original_creator(arg0: &CreatorKey) : address {
        arg0.original_creator
    }

    public fun key_symbol(arg0: &CreatorKey) : 0x1::string::String {
        arg0.coin_symbol
    }

    public fun set_pool_id<T0>(arg0: &CreatorKey, arg1: &mut CoinInfo<T0>, arg2: 0x2::object::ID) {
        assert!(arg1.key_id == 0x2::object::id<CreatorKey>(arg0), 201);
        arg1.pool_id = 0x1::option::some<0x2::object::ID>(arg2);
    }

    public fun tokens_inside<T0>(arg0: &CreatorKey) : u64 {
        let v0 = TokensKey{dummy_field: false};
        if (!0x2::dynamic_field::exists_with_type<TokensKey, 0x2::balance::Balance<T0>>(&arg0.id, v0)) {
            return 0
        };
        let v1 = TokensKey{dummy_field: false};
        0x2::balance::value<T0>(0x2::dynamic_field::borrow<TokensKey, 0x2::balance::Balance<T0>>(&arg0.id, v1))
    }

    public fun withdraw_position(arg0: &mut CreatorKey) : 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position {
        let v0 = PositionKey{dummy_field: false};
        assert!(0x2::dynamic_object_field::exists<PositionKey>(&arg0.id, v0), 207);
        let v1 = PositionKey{dummy_field: false};
        0x2::dynamic_object_field::remove<PositionKey, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg0.id, v1)
    }

    public fun withdraw_tokens<T0>(arg0: &mut CreatorKey, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        assert!(0x1::type_name::into_string(0x1::type_name::with_defining_ids<T0>()) == arg0.coin_type, 205);
        let v0 = TokensKey{dummy_field: false};
        0x2::coin::from_balance<T0>(0x2::balance::split<T0>(0x2::dynamic_field::borrow_mut<TokensKey, 0x2::balance::Balance<T0>>(&mut arg0.id, v0), arg1), arg2)
    }

    // decompiled from Move bytecode v7
}

