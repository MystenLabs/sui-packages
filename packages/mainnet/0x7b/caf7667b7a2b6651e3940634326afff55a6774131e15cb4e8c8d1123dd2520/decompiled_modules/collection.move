module 0x7bcaf7667b7a2b6651e3940634326afff55a6774131e15cb4e8c8d1123dd2520::collection {
    struct COLLECTION has drop {
        dummy_field: bool,
    }

    struct AccessorySlot has copy, drop, store {
        slot: 0x1::string::String,
    }

    struct NftCollection has key {
        id: 0x2::object::UID,
        creator: address,
        name: 0x1::string::String,
        symbol: 0x1::string::String,
        description: 0x1::string::String,
        cover_url: 0x1::string::String,
        max_supply: u64,
        minted_count: u64,
        mint_price_mist: u64,
        royalty_bps: u16,
        lock_in_kiosk_default: bool,
        mutable_metadata: bool,
        mint_paused: bool,
        royalty_balance: 0x2::balance::Balance<0x2::sui::SUI>,
    }

    struct CollectionAdminCap has store, key {
        id: 0x2::object::UID,
        collection_id: 0x2::object::ID,
    }

    struct Attribute has copy, drop, store {
        trait_type: 0x1::string::String,
        value: 0x1::string::String,
    }

    struct IWalletNft has store, key {
        id: 0x2::object::UID,
        name: 0x1::string::String,
        description: 0x1::string::String,
        url: 0x2::url::Url,
        collection_id: 0x2::object::ID,
        collection_name: 0x1::string::String,
        token_id: u64,
        website: 0x2::url::Url,
        creator: address,
        tier: 0x1::string::String,
        media_type: 0x1::string::String,
        animated: bool,
        animation_url: 0x1::string::String,
        attributes: vector<Attribute>,
        metadata_frozen: bool,
    }

    struct CollectionCreatedEvent has copy, drop {
        collection_id: 0x2::object::ID,
        creator: address,
        name: 0x1::string::String,
        symbol: 0x1::string::String,
        max_supply: u64,
        mint_price_mist: u64,
        royalty_bps: u16,
        lock_in_kiosk_default: bool,
        mutable_metadata: bool,
    }

    struct CollectionUpdatedEvent has copy, drop {
        collection_id: 0x2::object::ID,
        mint_price_mist: u64,
        max_supply: u64,
        royalty_bps: u16,
        lock_in_kiosk_default: bool,
        mint_paused: bool,
    }

    struct NftMintedEvent has copy, drop {
        nft_id: 0x2::object::ID,
        collection_id: 0x2::object::ID,
        edition: u64,
        name: 0x1::string::String,
        creator: address,
        minted_by: address,
    }

    struct NftMutatedEvent has copy, drop {
        nft_id: 0x2::object::ID,
        collection_id: 0x2::object::ID,
        name: 0x1::string::String,
        tier: 0x1::string::String,
        metadata_frozen: bool,
    }

    struct NftAccessoryEvent has copy, drop {
        nft_id: 0x2::object::ID,
        slot: 0x1::string::String,
        accessory_name: 0x1::string::String,
        attached: bool,
    }

    struct NftBurnedEvent has copy, drop {
        nft_id: 0x2::object::ID,
        collection_id: 0x2::object::ID,
        edition: u64,
    }

    struct RoyaltyDepositedEvent has copy, drop {
        collection_id: 0x2::object::ID,
        amount_mist: u64,
    }

    struct ProceedsWithdrawnEvent has copy, drop {
        collection_id: 0x2::object::ID,
        creator: address,
        amount_mist: u64,
    }

    public fun url(arg0: &IWalletNft) : &0x2::url::Url {
        &arg0.url
    }

    public fun name(arg0: &IWalletNft) : &0x1::string::String {
        &arg0.name
    }

    public fun attach_accessory(arg0: &mut IWalletNft, arg1: &NftCollection, arg2: 0x1::string::String, arg3: 0x1::string::String, arg4: 0x1::string::String, arg5: 0x1::string::String, arg6: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.collection_id == 0x2::object::id<NftCollection>(arg1), 7);
        assert!(!arg0.metadata_frozen && arg1.mutable_metadata, 6);
        let v0 = AccessorySlot{slot: arg2};
        assert!(!0x2::dynamic_object_field::exists<AccessorySlot>(&arg0.id, v0), 9);
        let v1 = 0x7bcaf7667b7a2b6651e3940634326afff55a6774131e15cb4e8c8d1123dd2520::accessory::new(arg2, arg3, arg4, arg5, arg6);
        let v2 = NftAccessoryEvent{
            nft_id         : 0x2::object::id<IWalletNft>(arg0),
            slot           : *0x7bcaf7667b7a2b6651e3940634326afff55a6774131e15cb4e8c8d1123dd2520::accessory::slot(&v1),
            accessory_name : *0x7bcaf7667b7a2b6651e3940634326afff55a6774131e15cb4e8c8d1123dd2520::accessory::name(&v1),
            attached       : true,
        };
        0x2::event::emit<NftAccessoryEvent>(v2);
        0x2::dynamic_object_field::add<AccessorySlot, 0x7bcaf7667b7a2b6651e3940634326afff55a6774131e15cb4e8c8d1123dd2520::accessory::NftAccessory>(&mut arg0.id, v0, v1);
    }

    public fun burn_accessory(arg0: 0x7bcaf7667b7a2b6651e3940634326afff55a6774131e15cb4e8c8d1123dd2520::accessory::NftAccessory) {
        0x7bcaf7667b7a2b6651e3940634326afff55a6774131e15cb4e8c8d1123dd2520::accessory::burn(arg0);
    }

    public fun burn_nft(arg0: IWalletNft) {
        let IWalletNft {
            id              : v0,
            name            : _,
            description     : _,
            url             : _,
            collection_id   : v4,
            collection_name : _,
            token_id        : v6,
            website         : _,
            creator         : _,
            tier            : _,
            media_type      : _,
            animated        : _,
            animation_url   : _,
            attributes      : _,
            metadata_frozen : _,
        } = arg0;
        let v15 = NftBurnedEvent{
            nft_id        : 0x2::object::id<IWalletNft>(&arg0),
            collection_id : v4,
            edition       : v6,
        };
        0x2::event::emit<NftBurnedEvent>(v15);
        0x2::object::delete(v0);
    }

    public fun collection_id(arg0: &IWalletNft) : 0x2::object::ID {
        arg0.collection_id
    }

    public fun collection_url(arg0: &NftCollection) : &0x1::string::String {
        &arg0.cover_url
    }

    public fun create_collection(arg0: address, arg1: 0x1::string::String, arg2: 0x1::string::String, arg3: 0x1::string::String, arg4: 0x1::string::String, arg5: u64, arg6: u64, arg7: u16, arg8: bool, arg9: bool, arg10: &mut 0x2::tx_context::TxContext) : CollectionAdminCap {
        assert!(arg7 <= 2500, 5);
        let v0 = NftCollection{
            id                    : 0x2::object::new(arg10),
            creator               : arg0,
            name                  : arg1,
            symbol                : arg2,
            description           : arg3,
            cover_url             : arg4,
            max_supply            : arg5,
            minted_count          : 0,
            mint_price_mist       : arg6,
            royalty_bps           : arg7,
            lock_in_kiosk_default : arg8,
            mutable_metadata      : arg9,
            mint_paused           : false,
            royalty_balance       : 0x2::balance::zero<0x2::sui::SUI>(),
        };
        let v1 = 0x2::object::id<NftCollection>(&v0);
        let v2 = CollectionCreatedEvent{
            collection_id         : v1,
            creator               : arg0,
            name                  : v0.name,
            symbol                : v0.symbol,
            max_supply            : arg5,
            mint_price_mist       : arg6,
            royalty_bps           : arg7,
            lock_in_kiosk_default : arg8,
            mutable_metadata      : arg9,
        };
        0x2::event::emit<CollectionCreatedEvent>(v2);
        0x2::transfer::share_object<NftCollection>(v0);
        CollectionAdminCap{
            id            : 0x2::object::new(arg10),
            collection_id : v1,
        }
    }

    public fun creator(arg0: &NftCollection) : address {
        arg0.creator
    }

    public(friend) fun deposit_royalty(arg0: &mut NftCollection, arg1: 0x2::coin::Coin<0x2::sui::SUI>) {
        let v0 = 0x2::coin::value<0x2::sui::SUI>(&arg1);
        if (v0 > 0) {
            0x2::balance::join<0x2::sui::SUI>(&mut arg0.royalty_balance, 0x2::coin::into_balance<0x2::sui::SUI>(arg1));
            let v1 = RoyaltyDepositedEvent{
                collection_id : 0x2::object::id<NftCollection>(arg0),
                amount_mist   : v0,
            };
            0x2::event::emit<RoyaltyDepositedEvent>(v1);
        } else {
            0x2::coin::destroy_zero<0x2::sui::SUI>(arg1);
        };
    }

    public fun description(arg0: &IWalletNft) : &0x1::string::String {
        &arg0.description
    }

    public fun detach_accessory(arg0: &mut IWalletNft, arg1: &NftCollection, arg2: 0x1::string::String) : 0x7bcaf7667b7a2b6651e3940634326afff55a6774131e15cb4e8c8d1123dd2520::accessory::NftAccessory {
        assert!(arg0.collection_id == 0x2::object::id<NftCollection>(arg1), 7);
        assert!(!arg0.metadata_frozen && arg1.mutable_metadata, 6);
        let v0 = AccessorySlot{slot: arg2};
        assert!(0x2::dynamic_object_field::exists<AccessorySlot>(&arg0.id, v0), 10);
        let v1 = 0x2::dynamic_object_field::remove<AccessorySlot, 0x7bcaf7667b7a2b6651e3940634326afff55a6774131e15cb4e8c8d1123dd2520::accessory::NftAccessory>(&mut arg0.id, v0);
        let v2 = NftAccessoryEvent{
            nft_id         : 0x2::object::id<IWalletNft>(arg0),
            slot           : *0x7bcaf7667b7a2b6651e3940634326afff55a6774131e15cb4e8c8d1123dd2520::accessory::slot(&v1),
            accessory_name : *0x7bcaf7667b7a2b6651e3940634326afff55a6774131e15cb4e8c8d1123dd2520::accessory::name(&v1),
            attached       : false,
        };
        0x2::event::emit<NftAccessoryEvent>(v2);
        v1
    }

    public fun freeze_metadata(arg0: &mut IWalletNft) {
        arg0.metadata_frozen = true;
        let v0 = NftMutatedEvent{
            nft_id          : 0x2::object::id<IWalletNft>(arg0),
            collection_id   : arg0.collection_id,
            name            : arg0.name,
            tier            : arg0.tier,
            metadata_frozen : true,
        };
        0x2::event::emit<NftMutatedEvent>(v0);
    }

    public fun has_accessory(arg0: &IWalletNft, arg1: 0x1::string::String) : bool {
        let v0 = AccessorySlot{slot: arg1};
        0x2::dynamic_object_field::exists<AccessorySlot>(&arg0.id, v0)
    }

    fun init(arg0: COLLECTION, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::package::claim<COLLECTION>(arg0, arg1);
        let (v1, v2) = 0x2::transfer_policy::new<IWalletNft>(&v0, arg1);
        0x2::transfer::public_share_object<0x2::transfer_policy::TransferPolicy<IWalletNft>>(v1);
        0x2::transfer::public_transfer<0x2::transfer_policy::TransferPolicyCap<IWalletNft>>(v2, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0x2::package::Publisher>(v0, 0x2::tx_context::sender(arg1));
    }

    public fun is_metadata_frozen(arg0: &IWalletNft) : bool {
        arg0.metadata_frozen
    }

    public fun lock_in_kiosk_default(arg0: &NftCollection) : bool {
        arg0.lock_in_kiosk_default
    }

    public fun max_supply(arg0: &NftCollection) : u64 {
        arg0.max_supply
    }

    fun mint_internal(arg0: &mut NftCollection, arg1: 0x1::string::String, arg2: 0x1::string::String, arg3: vector<u8>, arg4: vector<u8>, arg5: 0x1::string::String, arg6: 0x1::string::String, arg7: bool, arg8: 0x1::string::String, arg9: vector<0x1::string::String>, arg10: vector<0x1::string::String>, arg11: &mut 0x2::tx_context::TxContext) : IWalletNft {
        assert!(arg0.max_supply == 0 || arg0.minted_count < arg0.max_supply, 2);
        assert!(0x1::vector::length<0x1::string::String>(&arg9) == 0x1::vector::length<0x1::string::String>(&arg10), 8);
        arg0.minted_count = arg0.minted_count + 1;
        let v0 = arg0.minted_count;
        let v1 = 0x1::vector::empty<Attribute>();
        let v2 = 0;
        while (v2 < 0x1::vector::length<0x1::string::String>(&arg9)) {
            let v3 = *0x1::vector::borrow<0x1::string::String>(&arg9, v2);
            let v4 = *0x1::vector::borrow<0x1::string::String>(&arg10, v2);
            let v5 = 0;
            let v6 = false;
            while (v5 < 0x1::vector::length<Attribute>(&v1)) {
                let v7 = 0x1::vector::borrow_mut<Attribute>(&mut v1, v5);
                if (v7.trait_type == v3) {
                    v7.value = v4;
                    v6 = true;
                    break
                };
                v5 = v5 + 1;
            };
            if (!v6) {
                let v8 = Attribute{
                    trait_type : v3,
                    value      : v4,
                };
                0x1::vector::push_back<Attribute>(&mut v1, v8);
            };
            v2 = v2 + 1;
        };
        let v9 = IWalletNft{
            id              : 0x2::object::new(arg11),
            name            : arg1,
            description     : arg2,
            url             : 0x2::url::new_unsafe_from_bytes(arg3),
            collection_id   : 0x2::object::id<NftCollection>(arg0),
            collection_name : arg0.name,
            token_id        : v0,
            website         : 0x2::url::new_unsafe_from_bytes(arg4),
            creator         : arg0.creator,
            tier            : arg5,
            media_type      : arg6,
            animated        : arg7,
            animation_url   : arg8,
            attributes      : v1,
            metadata_frozen : !arg0.mutable_metadata,
        };
        let v10 = NftMintedEvent{
            nft_id        : 0x2::object::id<IWalletNft>(&v9),
            collection_id : 0x2::object::id<NftCollection>(arg0),
            edition       : v0,
            name          : v9.name,
            creator       : arg0.creator,
            minted_by     : 0x2::tx_context::sender(arg11),
        };
        0x2::event::emit<NftMintedEvent>(v10);
        v9
    }

    public fun mint_nft(arg0: &mut NftCollection, arg1: &CollectionAdminCap, arg2: 0x1::string::String, arg3: 0x1::string::String, arg4: vector<u8>, arg5: vector<u8>, arg6: 0x1::string::String, arg7: 0x1::string::String, arg8: bool, arg9: 0x1::string::String, arg10: vector<0x1::string::String>, arg11: vector<0x1::string::String>, arg12: &mut 0x2::tx_context::TxContext) : IWalletNft {
        assert!(arg1.collection_id == 0x2::object::id<NftCollection>(arg0), 1);
        mint_internal(arg0, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12)
    }

    public fun mint_price_mist(arg0: &NftCollection) : u64 {
        arg0.mint_price_mist
    }

    public fun mint_public(arg0: &mut NftCollection, arg1: 0x1::string::String, arg2: 0x1::string::String, arg3: vector<u8>, arg4: vector<u8>, arg5: 0x1::string::String, arg6: 0x1::string::String, arg7: bool, arg8: 0x1::string::String, arg9: vector<0x1::string::String>, arg10: vector<0x1::string::String>, arg11: 0x2::coin::Coin<0x2::sui::SUI>, arg12: &mut 0x2::tx_context::TxContext) : IWalletNft {
        assert!(!arg0.mint_paused, 3);
        let v0 = arg0.mint_price_mist;
        assert!(0x2::coin::value<0x2::sui::SUI>(&arg11) >= v0, 4);
        if (v0 > 0) {
            0x2::balance::join<0x2::sui::SUI>(&mut arg0.royalty_balance, 0x2::coin::into_balance<0x2::sui::SUI>(0x2::coin::split<0x2::sui::SUI>(&mut arg11, v0, arg12)));
        };
        if (0x2::coin::value<0x2::sui::SUI>(&arg11) > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(arg11, 0x2::tx_context::sender(arg12));
        } else {
            0x2::coin::destroy_zero<0x2::sui::SUI>(arg11);
        };
        mint_internal(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg12)
    }

    public fun mint_public_to_address(arg0: &mut NftCollection, arg1: address, arg2: 0x1::string::String, arg3: 0x1::string::String, arg4: vector<u8>, arg5: vector<u8>, arg6: 0x1::string::String, arg7: 0x1::string::String, arg8: bool, arg9: 0x1::string::String, arg10: vector<0x1::string::String>, arg11: vector<0x1::string::String>, arg12: 0x2::coin::Coin<0x2::sui::SUI>, arg13: &mut 0x2::tx_context::TxContext) {
        0x2::transfer::public_transfer<IWalletNft>(mint_public(arg0, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13), arg1);
    }

    public fun mint_public_to_kiosk(arg0: &mut NftCollection, arg1: &mut 0x2::kiosk::Kiosk, arg2: &0x2::kiosk::KioskOwnerCap, arg3: &0x2::transfer_policy::TransferPolicy<IWalletNft>, arg4: 0x1::string::String, arg5: 0x1::string::String, arg6: vector<u8>, arg7: vector<u8>, arg8: 0x1::string::String, arg9: 0x1::string::String, arg10: bool, arg11: 0x1::string::String, arg12: vector<0x1::string::String>, arg13: vector<0x1::string::String>, arg14: 0x2::coin::Coin<0x2::sui::SUI>, arg15: &mut 0x2::tx_context::TxContext) {
        0x2::kiosk::lock<IWalletNft>(arg1, arg2, arg3, mint_public(arg0, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13, arg14, arg15));
    }

    public fun mint_to_address(arg0: &mut NftCollection, arg1: &CollectionAdminCap, arg2: address, arg3: 0x1::string::String, arg4: 0x1::string::String, arg5: vector<u8>, arg6: vector<u8>, arg7: 0x1::string::String, arg8: 0x1::string::String, arg9: bool, arg10: 0x1::string::String, arg11: vector<0x1::string::String>, arg12: vector<0x1::string::String>, arg13: &mut 0x2::tx_context::TxContext) {
        assert!(arg1.collection_id == 0x2::object::id<NftCollection>(arg0), 1);
        0x2::transfer::public_transfer<IWalletNft>(mint_internal(arg0, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13), arg2);
    }

    public fun mint_to_kiosk(arg0: &mut NftCollection, arg1: &CollectionAdminCap, arg2: &mut 0x2::kiosk::Kiosk, arg3: &0x2::kiosk::KioskOwnerCap, arg4: &0x2::transfer_policy::TransferPolicy<IWalletNft>, arg5: 0x1::string::String, arg6: 0x1::string::String, arg7: vector<u8>, arg8: vector<u8>, arg9: 0x1::string::String, arg10: 0x1::string::String, arg11: bool, arg12: 0x1::string::String, arg13: vector<0x1::string::String>, arg14: vector<0x1::string::String>, arg15: &mut 0x2::tx_context::TxContext) {
        assert!(arg1.collection_id == 0x2::object::id<NftCollection>(arg0), 1);
        0x2::kiosk::lock<IWalletNft>(arg2, arg3, arg4, mint_internal(arg0, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13, arg14, arg15));
    }

    public fun minted_count(arg0: &NftCollection) : u64 {
        arg0.minted_count
    }

    public fun mutate_metadata(arg0: &mut IWalletNft, arg1: &NftCollection, arg2: 0x1::string::String, arg3: 0x1::string::String, arg4: vector<u8>, arg5: 0x1::string::String) {
        assert!(arg0.collection_id == 0x2::object::id<NftCollection>(arg1), 7);
        assert!(!arg0.metadata_frozen && arg1.mutable_metadata, 6);
        arg0.name = arg2;
        arg0.description = arg3;
        arg0.url = 0x2::url::new_unsafe_from_bytes(arg4);
        arg0.tier = arg5;
        let v0 = NftMutatedEvent{
            nft_id          : 0x2::object::id<IWalletNft>(arg0),
            collection_id   : arg0.collection_id,
            name            : arg0.name,
            tier            : arg0.tier,
            metadata_frozen : arg0.metadata_frozen,
        };
        0x2::event::emit<NftMutatedEvent>(v0);
    }

    public fun nft_edition(arg0: &IWalletNft) : u64 {
        arg0.token_id
    }

    public fun nft_name(arg0: &IWalletNft) : 0x1::string::String {
        arg0.name
    }

    public fun nft_tier(arg0: &IWalletNft) : 0x1::string::String {
        arg0.tier
    }

    public fun remove_attribute(arg0: &mut IWalletNft, arg1: &NftCollection, arg2: 0x1::string::String) {
        assert!(arg0.collection_id == 0x2::object::id<NftCollection>(arg1), 7);
        assert!(!arg0.metadata_frozen && arg1.mutable_metadata, 6);
        let v0 = 0;
        while (v0 < 0x1::vector::length<Attribute>(&arg0.attributes)) {
            if (0x1::vector::borrow<Attribute>(&arg0.attributes, v0).trait_type == arg2) {
                0x1::vector::swap_remove<Attribute>(&mut arg0.attributes, v0);
                return
            };
            v0 = v0 + 1;
        };
    }

    public fun royalty_balance_value(arg0: &NftCollection) : u64 {
        0x2::balance::value<0x2::sui::SUI>(&arg0.royalty_balance)
    }

    public fun royalty_bps(arg0: &NftCollection) : u16 {
        arg0.royalty_bps
    }

    public fun set_attribute(arg0: &mut IWalletNft, arg1: &NftCollection, arg2: 0x1::string::String, arg3: 0x1::string::String) {
        assert!(arg0.collection_id == 0x2::object::id<NftCollection>(arg1), 7);
        assert!(!arg0.metadata_frozen && arg1.mutable_metadata, 6);
        let v0 = 0;
        while (v0 < 0x1::vector::length<Attribute>(&arg0.attributes)) {
            let v1 = 0x1::vector::borrow_mut<Attribute>(&mut arg0.attributes, v0);
            if (v1.trait_type == arg2) {
                v1.value = arg3;
                return
            };
            v0 = v0 + 1;
        };
        let v2 = Attribute{
            trait_type : arg2,
            value      : arg3,
        };
        0x1::vector::push_back<Attribute>(&mut arg0.attributes, v2);
    }

    public fun setup_display_v2(arg0: &mut 0x2::display_registry::DisplayRegistry, arg1: &mut 0x2::package::Publisher, arg2: &mut 0x2::tx_context::TxContext) {
        setup_display_v2_with_project_url(arg0, arg1, 0x1::string::utf8(b"https://paywithiwallet.vercel.app/"), arg2);
    }

    public fun setup_display_v2_with_project_url(arg0: &mut 0x2::display_registry::DisplayRegistry, arg1: &mut 0x2::package::Publisher, arg2: 0x1::string::String, arg3: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::display_registry::new_with_publisher<IWalletNft>(arg0, arg1, arg3);
        let v2 = v1;
        let v3 = v0;
        0x2::display_registry::set<IWalletNft>(&mut v3, &v2, 0x1::string::utf8(b"name"), 0x1::string::utf8(b"{name}"));
        0x2::display_registry::set<IWalletNft>(&mut v3, &v2, 0x1::string::utf8(b"description"), 0x1::string::utf8(b"{description}"));
        0x2::display_registry::set<IWalletNft>(&mut v3, &v2, 0x1::string::utf8(b"image_url"), 0x1::string::utf8(b"{url}"));
        0x2::display_registry::set<IWalletNft>(&mut v3, &v2, 0x1::string::utf8(b"collection"), 0x1::string::utf8(b"{collection_name}"));
        0x2::display_registry::set<IWalletNft>(&mut v3, &v2, 0x1::string::utf8(b"creator"), 0x1::string::utf8(b"{creator}"));
        0x2::display_registry::set<IWalletNft>(&mut v3, &v2, 0x1::string::utf8(b"link"), 0x1::string::utf8(b"{website}"));
        0x2::display_registry::set<IWalletNft>(&mut v3, &v2, 0x1::string::utf8(b"project_url"), arg2);
        0x2::display_registry::share<IWalletNft>(v3);
        0x2::transfer::public_transfer<0x2::display_registry::DisplayCap<IWalletNft>>(v2, 0x2::tx_context::sender(arg3));
    }

    public fun update_collection(arg0: &mut NftCollection, arg1: &CollectionAdminCap, arg2: 0x1::string::String, arg3: 0x1::string::String, arg4: u64, arg5: u64, arg6: u16, arg7: bool, arg8: bool) {
        assert!(arg1.collection_id == 0x2::object::id<NftCollection>(arg0), 1);
        assert!(arg6 <= 2500, 5);
        assert!(arg4 == 0 || arg4 >= arg0.minted_count, 11);
        arg0.description = arg2;
        arg0.cover_url = arg3;
        arg0.max_supply = arg4;
        arg0.mint_price_mist = arg5;
        arg0.royalty_bps = arg6;
        arg0.lock_in_kiosk_default = arg7;
        arg0.mint_paused = arg8;
        let v0 = CollectionUpdatedEvent{
            collection_id         : 0x2::object::id<NftCollection>(arg0),
            mint_price_mist       : arg5,
            max_supply            : arg4,
            royalty_bps           : arg6,
            lock_in_kiosk_default : arg7,
            mint_paused           : arg8,
        };
        0x2::event::emit<CollectionUpdatedEvent>(v0);
    }

    public fun website(arg0: &IWalletNft) : &0x2::url::Url {
        &arg0.website
    }

    public fun withdraw_collection_proceeds(arg0: &mut NftCollection, arg1: &CollectionAdminCap, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0x2::sui::SUI> {
        assert!(arg1.collection_id == 0x2::object::id<NftCollection>(arg0), 1);
        let v0 = 0x2::balance::value<0x2::sui::SUI>(&arg0.royalty_balance);
        let v1 = if (arg2 == 0) {
            v0
        } else {
            arg2
        };
        assert!(v1 > 0 && v1 <= v0, 12);
        let v2 = ProceedsWithdrawnEvent{
            collection_id : 0x2::object::id<NftCollection>(arg0),
            creator       : arg0.creator,
            amount_mist   : v1,
        };
        0x2::event::emit<ProceedsWithdrawnEvent>(v2);
        0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg0.royalty_balance, v1), arg3)
    }

    // decompiled from Move bytecode v7
}

