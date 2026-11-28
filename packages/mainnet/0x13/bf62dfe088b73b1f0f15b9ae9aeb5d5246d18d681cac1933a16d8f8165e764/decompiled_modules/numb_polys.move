module 0x13bf62dfe088b73b1f0f15b9ae9aeb5d5246d18d681cac1933a16d8f8165e764::numb_polys {
    struct NUMB_POLYS has drop {
        dummy_field: bool,
    }

    struct NumbPolys has store, key {
        id: 0x2::object::UID,
        mint_id: u64,
        lore_name: 0x1::string::String,
        rarity_tier: 0x1::string::String,
        image_url: 0x1::string::String,
        original_minter: address,
        attributes: 0x2::vec_map::VecMap<0x1::string::String, 0x1::string::String>,
        revision: u64,
    }

    struct Trait has store, key {
        id: 0x2::object::UID,
        category: 0x1::string::String,
        name: 0x1::string::String,
        image_url: 0x1::string::String,
    }

    struct AdminCap has store, key {
        id: 0x2::object::UID,
    }

    struct WhitelistTicket has store, key {
        id: 0x2::object::UID,
    }

    struct GtdTicket has store, key {
        id: 0x2::object::UID,
    }

    struct FcfsTicket has store, key {
        id: 0x2::object::UID,
    }

    struct StakeReceipt has store, key {
        id: 0x2::object::UID,
        poly_id: address,
        staker: address,
        stake_timestamp: u64,
    }

    struct MintRegistry has key {
        id: 0x2::object::UID,
        version: u64,
        admin_minted: u64,
        public_minted: u64,
        mint_price: u64,
        gtd_price: u64,
        fcfs_price: u64,
        phase: u8,
        staking_active: bool,
        royalty_recipient: address,
        royalty_bps: u64,
        royalty_mode: u8,
        render_pubkey: vector<u8>,
        pending_image_url: 0x1::string::String,
        categories: vector<0x1::string::String>,
        balance: 0x2::balance::Balance<0x2::sui::SUI>,
    }

    struct NumbPolyMinted has copy, drop {
        object_id: address,
        mint_id: u64,
        minter: address,
    }

    struct TraitEquipped has copy, drop {
        poly_id: address,
        trait_id: address,
        category: 0x1::string::String,
        revision: u64,
    }

    struct TraitUnequipped has copy, drop {
        poly_id: address,
        trait_id: address,
        category: 0x1::string::String,
        revision: u64,
    }

    struct ImageAttested has copy, drop {
        poly_id: address,
        revision: u64,
        image_url: 0x1::string::String,
    }

    struct CategoryAdded has copy, drop {
        category: 0x1::string::String,
    }

    struct RoyaltyConfigUpdated has copy, drop {
        recipient: address,
        bps: u64,
        mode: u8,
    }

    public fun admin_add_category(arg0: &AdminCap, arg1: &mut MintRegistry, arg2: 0x1::string::String) {
        assert!(arg1.version == 1, 100);
        assert!(!0x1::vector::contains<0x1::string::String>(&arg1.categories, &arg2), 105);
        0x1::vector::push_back<0x1::string::String>(&mut arg1.categories, arg2);
        let v0 = CategoryAdded{category: arg2};
        0x2::event::emit<CategoryAdded>(v0);
    }

    public fun admin_burn_reserve(arg0: &AdminCap, arg1: &mut MintRegistry, arg2: NumbPolys) {
        assert!(arg1.version == 1, 100);
        assert!(arg2.mint_id <= 111, 107);
        let v0 = 0;
        while (v0 < 0x1::vector::length<0x1::string::String>(&arg1.categories)) {
            let v1 = *0x1::vector::borrow<0x1::string::String>(&arg1.categories, v0);
            if (0x2::dynamic_object_field::exists<0x1::string::String>(&arg2.id, v1)) {
                let Trait {
                    id        : v2,
                    category  : _,
                    name      : _,
                    image_url : _,
                } = 0x2::dynamic_object_field::remove<0x1::string::String, Trait>(&mut arg2.id, v1);
                0x2::object::delete(v2);
            };
            v0 = v0 + 1;
        };
        let NumbPolys {
            id              : v6,
            mint_id         : _,
            lore_name       : _,
            rarity_tier     : _,
            image_url       : _,
            original_minter : _,
            attributes      : _,
            revision        : _,
        } = arg2;
        0x2::object::delete(v6);
        if (arg1.admin_minted > 0) {
            arg1.admin_minted = arg1.admin_minted - 1;
        };
    }

    public fun admin_mint_standalone_trait(arg0: &AdminCap, arg1: &MintRegistry, arg2: address, arg3: 0x1::string::String, arg4: 0x1::string::String, arg5: 0x1::string::String, arg6: &mut 0x2::tx_context::TxContext) {
        assert!(arg1.version == 1, 100);
        assert!(0x1::vector::contains<0x1::string::String>(&arg1.categories, &arg3), 101);
        let v0 = Trait{
            id        : 0x2::object::new(arg6),
            category  : arg3,
            name      : arg4,
            image_url : arg5,
        };
        0x2::transfer::public_transfer<Trait>(v0, arg2);
    }

    public fun admin_set_pending_image(arg0: &AdminCap, arg1: &mut MintRegistry, arg2: 0x1::string::String) {
        assert!(arg1.version == 1, 100);
        arg1.pending_image_url = arg2;
    }

    public fun admin_set_render_key(arg0: &AdminCap, arg1: &mut MintRegistry, arg2: vector<u8>) {
        assert!(arg1.version == 1, 100);
        assert!(0x1::vector::length<u8>(&arg2) == 32, 106);
        arg1.render_pubkey = arg2;
    }

    public fun admin_set_version(arg0: &AdminCap, arg1: &mut MintRegistry, arg2: u64) {
        arg1.version = arg2;
    }

    public fun admin_update_config(arg0: &AdminCap, arg1: &mut MintRegistry, arg2: u64, arg3: u64, arg4: u64, arg5: u8, arg6: address) {
        assert!(arg1.version == 1, 100);
        arg1.gtd_price = arg2;
        arg1.fcfs_price = arg3;
        arg1.royalty_bps = arg4;
        arg1.royalty_mode = arg5;
        arg1.royalty_recipient = arg6;
        let v0 = RoyaltyConfigUpdated{
            recipient : arg6,
            bps       : arg4,
            mode      : arg5,
        };
        0x2::event::emit<RoyaltyConfigUpdated>(v0);
    }

    public fun admin_update_poly_metadata(arg0: &AdminCap, arg1: &MintRegistry, arg2: &mut NumbPolys, arg3: 0x1::string::String, arg4: 0x1::string::String) {
        assert!(arg1.version == 1, 100);
        arg2.lore_name = arg3;
        arg2.image_url = arg4;
    }

    public fun admin_update_trait_image(arg0: &AdminCap, arg1: &MintRegistry, arg2: &mut NumbPolys, arg3: 0x1::string::String, arg4: 0x1::string::String) {
        assert!(arg1.version == 1, 100);
        0x2::dynamic_object_field::borrow_mut<0x1::string::String, Trait>(&mut arg2.id, arg3).image_url = arg4;
    }

    public fun attach_attested_image(arg0: &MintRegistry, arg1: &mut NumbPolys, arg2: 0x1::string::String, arg3: vector<u8>) {
        assert!(arg0.version == 1, 100);
        verify_and_apply_image(arg0, arg1, arg2, arg3);
    }

    public fun attestation_message(arg0: &MintRegistry, arg1: &0x2::vec_map::VecMap<0x1::string::String, 0x1::string::String>, arg2: &0x1::string::String) : vector<u8> {
        let v0 = b"";
        let v1 = 0;
        while (v1 < 0x1::vector::length<0x1::string::String>(&arg0.categories)) {
            let v2 = *0x1::vector::borrow<0x1::string::String>(&arg0.categories, v1);
            0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<0x1::string::String>(&v2));
            let v3 = if (0x2::vec_map::contains<0x1::string::String, 0x1::string::String>(arg1, &v2)) {
                *0x2::vec_map::get<0x1::string::String, 0x1::string::String>(arg1, &v2)
            } else {
                0x1::string::utf8(b"")
            };
            let v4 = v3;
            0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<0x1::string::String>(&v4));
            v1 = v1 + 1;
        };
        let v5 = b"NUMBPOLYS_IMAGE_V1";
        0x1::vector::append<u8>(&mut v5, 0x2::hash::blake2b256(&v0));
        0x1::vector::append<u8>(&mut v5, 0x2::bcs::to_bytes<0x1::string::String>(arg2));
        v5
    }

    public fun batch_issue_fcfs(arg0: &AdminCap, arg1: vector<address>, arg2: &mut 0x2::tx_context::TxContext) {
        while (!0x1::vector::is_empty<address>(&arg1)) {
            let v0 = FcfsTicket{id: 0x2::object::new(arg2)};
            0x2::transfer::public_transfer<FcfsTicket>(v0, 0x1::vector::pop_back<address>(&mut arg1));
        };
    }

    public fun batch_issue_gtd(arg0: &AdminCap, arg1: vector<address>, arg2: &mut 0x2::tx_context::TxContext) {
        while (!0x1::vector::is_empty<address>(&arg1)) {
            let v0 = GtdTicket{id: 0x2::object::new(arg2)};
            0x2::transfer::public_transfer<GtdTicket>(v0, 0x1::vector::pop_back<address>(&mut arg1));
        };
    }

    public fun claim_reserve(arg0: &AdminCap, arg1: &mut MintRegistry, arg2: 0x1::string::String, arg3: 0x1::string::String, arg4: 0x1::string::String, arg5: vector<0x1::string::String>, arg6: vector<0x1::string::String>, arg7: vector<0x1::string::String>, arg8: &mut 0x2::tx_context::TxContext) {
        assert!(arg1.version == 1, 100);
        assert!(arg1.admin_minted < 111, 1);
        arg1.admin_minted = arg1.admin_minted + 1;
        construct_and_deliver(arg1, arg1.admin_minted, arg2, arg3, arg4, arg5, arg6, arg7, arg8);
    }

    fun construct_and_deliver(arg0: &MintRegistry, arg1: u64, arg2: 0x1::string::String, arg3: 0x1::string::String, arg4: 0x1::string::String, arg5: vector<0x1::string::String>, arg6: vector<0x1::string::String>, arg7: vector<0x1::string::String>, arg8: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x1::vector::length<0x1::string::String>(&arg5);
        assert!(v0 == 0x1::vector::length<0x1::string::String>(&arg6) && v0 == 0x1::vector::length<0x1::string::String>(&arg7), 103);
        let v1 = 0x2::tx_context::sender(arg8);
        let v2 = 0x2::vec_map::empty<0x1::string::String, 0x1::string::String>();
        0x2::vec_map::insert<0x1::string::String, 0x1::string::String>(&mut v2, 0x1::string::utf8(b"Rarity"), arg3);
        let v3 = NumbPolys{
            id              : 0x2::object::new(arg8),
            mint_id         : arg1,
            lore_name       : arg2,
            rarity_tier     : arg3,
            image_url       : arg4,
            original_minter : v1,
            attributes      : v2,
            revision        : 0,
        };
        let v4 = 0x1::string::utf8(b"None");
        let v5 = 0x1::string::utf8(b"none");
        let v6 = 0x1::string::utf8(b"");
        let v7 = 0;
        while (v7 < v0) {
            let v8 = *0x1::vector::borrow<0x1::string::String>(&arg5, v7);
            let v9 = *0x1::vector::borrow<0x1::string::String>(&arg6, v7);
            let v10 = *0x1::vector::borrow<0x1::string::String>(&arg7, v7);
            let v11 = if (v9 != v4) {
                if (v9 != v5) {
                    if (v9 != v6) {
                        if (v10 != v4) {
                            if (v10 != v5) {
                                v10 != v6
                            } else {
                                false
                            }
                        } else {
                            false
                        }
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            };
            if (v11) {
                assert!(0x1::vector::contains<0x1::string::String>(&arg0.categories, &v8), 101);
                assert!(!0x2::dynamic_object_field::exists<0x1::string::String>(&v3.id, v8), 7);
                let v12 = Trait{
                    id        : 0x2::object::new(arg8),
                    category  : v8,
                    name      : v9,
                    image_url : v10,
                };
                0x2::dynamic_object_field::add<0x1::string::String, Trait>(&mut v3.id, v8, v12);
                0x2::vec_map::insert<0x1::string::String, 0x1::string::String>(&mut v3.attributes, v8, v9);
            };
            v7 = v7 + 1;
        };
        let v13 = NumbPolyMinted{
            object_id : 0x2::object::uid_to_address(&v3.id),
            mint_id   : arg1,
            minter    : v1,
        };
        0x2::event::emit<NumbPolyMinted>(v13);
        0x2::transfer::public_transfer<NumbPolys>(v3, v1);
    }

    public fun equip_fallback(arg0: &MintRegistry, arg1: &mut NumbPolys, arg2: Trait, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.version == 1, 100);
        let v0 = arg2.category;
        assert!(0x1::vector::contains<0x1::string::String>(&arg0.categories, &v0), 101);
        assert!(!0x2::dynamic_object_field::exists<0x1::string::String>(&arg1.id, v0), 7);
        0x2::dynamic_object_field::add<0x1::string::String, Trait>(&mut arg1.id, v0, arg2);
        0x2::vec_map::insert<0x1::string::String, 0x1::string::String>(&mut arg1.attributes, v0, arg2.name);
        arg1.revision = arg1.revision + 1;
        arg1.image_url = arg0.pending_image_url;
        let v1 = TraitEquipped{
            poly_id  : 0x2::object::uid_to_address(&arg1.id),
            trait_id : 0x2::object::uid_to_address(&arg2.id),
            category : v0,
            revision : arg1.revision,
        };
        0x2::event::emit<TraitEquipped>(v1);
    }

    public fun equip_with_image(arg0: &MintRegistry, arg1: &mut NumbPolys, arg2: Trait, arg3: 0x1::string::String, arg4: vector<u8>, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.version == 1, 100);
        let v0 = arg2.category;
        assert!(0x1::vector::contains<0x1::string::String>(&arg0.categories, &v0), 101);
        assert!(!0x2::dynamic_object_field::exists<0x1::string::String>(&arg1.id, v0), 7);
        0x2::dynamic_object_field::add<0x1::string::String, Trait>(&mut arg1.id, v0, arg2);
        0x2::vec_map::insert<0x1::string::String, 0x1::string::String>(&mut arg1.attributes, v0, arg2.name);
        arg1.revision = arg1.revision + 1;
        verify_and_apply_image(arg0, arg1, arg3, arg4);
        let v1 = TraitEquipped{
            poly_id  : 0x2::object::uid_to_address(&arg1.id),
            trait_id : 0x2::object::uid_to_address(&arg2.id),
            category : v0,
            revision : arg1.revision,
        };
        0x2::event::emit<TraitEquipped>(v1);
    }

    public fun fcfs_mint(arg0: &mut MintRegistry, arg1: FcfsTicket, arg2: 0x2::coin::Coin<0x2::sui::SUI>, arg3: 0x1::string::String, arg4: 0x1::string::String, arg5: 0x1::string::String, arg6: vector<0x1::string::String>, arg7: vector<0x1::string::String>, arg8: vector<0x1::string::String>, arg9: vector<u8>, arg10: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.version == 1, 100);
        assert!(arg0.phase == 2, 4);
        assert!(arg0.public_minted < 1111, 2);
        let v0 = arg0.public_minted + 1;
        verify_mint_attestation(arg0, v0, 0x2::tx_context::sender(arg10), &arg3, &arg4, &arg5, &arg6, &arg7, &arg8, &arg9);
        let FcfsTicket { id: v1 } = arg1;
        0x2::object::delete(v1);
        let v2 = arg0.fcfs_price;
        process_payment(arg0, arg2, v2, arg10);
        arg0.public_minted = v0;
        construct_and_deliver(arg0, v0, arg3, arg4, arg5, arg6, arg7, arg8, arg10);
    }

    public fun gtd_mint(arg0: &mut MintRegistry, arg1: GtdTicket, arg2: 0x2::coin::Coin<0x2::sui::SUI>, arg3: 0x1::string::String, arg4: 0x1::string::String, arg5: 0x1::string::String, arg6: vector<0x1::string::String>, arg7: vector<0x1::string::String>, arg8: vector<0x1::string::String>, arg9: vector<u8>, arg10: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.version == 1, 100);
        assert!(arg0.phase == 1, 3);
        assert!(arg0.public_minted < 1111, 2);
        let v0 = arg0.public_minted + 1;
        verify_mint_attestation(arg0, v0, 0x2::tx_context::sender(arg10), &arg3, &arg4, &arg5, &arg6, &arg7, &arg8, &arg9);
        let GtdTicket { id: v1 } = arg1;
        0x2::object::delete(v1);
        let v2 = arg0.gtd_price;
        process_payment(arg0, arg2, v2, arg10);
        arg0.public_minted = v0;
        construct_and_deliver(arg0, v0, arg3, arg4, arg5, arg6, arg7, arg8, arg10);
    }

    fun init(arg0: NUMB_POLYS, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg1);
        0x2::transfer::public_transfer<0x2::package::Publisher>(0x2::package::claim<NUMB_POLYS>(arg0, arg1), v0);
        let v1 = AdminCap{id: 0x2::object::new(arg1)};
        0x2::transfer::public_transfer<AdminCap>(v1, v0);
        let v2 = 0x1::vector::empty<0x1::string::String>();
        let v3 = &mut v2;
        0x1::vector::push_back<0x1::string::String>(v3, 0x1::string::utf8(b"Background"));
        0x1::vector::push_back<0x1::string::String>(v3, 0x1::string::utf8(b"Base Body"));
        0x1::vector::push_back<0x1::string::String>(v3, 0x1::string::utf8(b"Outfit"));
        0x1::vector::push_back<0x1::string::String>(v3, 0x1::string::utf8(b"Eyes"));
        0x1::vector::push_back<0x1::string::String>(v3, 0x1::string::utf8(b"Hair"));
        0x1::vector::push_back<0x1::string::String>(v3, 0x1::string::utf8(b"Headwear"));
        let v4 = MintRegistry{
            id                : 0x2::object::new(arg1),
            version           : 1,
            admin_minted      : 0,
            public_minted     : 111,
            mint_price        : 5000000000,
            gtd_price         : 2500000000,
            fcfs_price        : 3500000000,
            phase             : 0,
            staking_active    : false,
            royalty_recipient : v0,
            royalty_bps       : 500,
            royalty_mode      : 0,
            render_pubkey     : b"",
            pending_image_url : 0x1::string::utf8(b"https://numbpolys.wal.app/branded-assets/pending.png"),
            categories        : v2,
            balance           : 0x2::balance::zero<0x2::sui::SUI>(),
        };
        0x2::transfer::share_object<MintRegistry>(v4);
    }

    public fun init_displays(arg0: &AdminCap, arg1: &mut 0x2::display_registry::DisplayRegistry, arg2: &mut 0x2::package::Publisher, arg3: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg3);
        let (v1, v2) = 0x2::display_registry::new_with_publisher<NumbPolys>(arg1, arg2, arg3);
        let v3 = v2;
        let v4 = v1;
        0x2::display_registry::set<NumbPolys>(&mut v4, &v3, 0x1::string::utf8(b"name"), 0x1::string::utf8(b"Numb Poly #{mint_id}"));
        0x2::display_registry::set<NumbPolys>(&mut v4, &v3, 0x1::string::utf8(b"description"), 0x1::string::utf8(b"{lore_name} // Rarity: {rarity_tier} // 1,111 dynamic, composable 3D constructs on Sui Mainnet powered by Move and Walrus decentralized storage. Every trait is an independent, equippable on-chain object."));
        0x2::display_registry::set<NumbPolys>(&mut v4, &v3, 0x1::string::utf8(b"image_url"), 0x1::string::utf8(b"{image_url}"));
        0x2::display_registry::set<NumbPolys>(&mut v4, &v3, 0x1::string::utf8(b"thumbnail_url"), 0x1::string::utf8(b"{image_url}"));
        0x2::display_registry::set<NumbPolys>(&mut v4, &v3, 0x1::string::utf8(b"project_url"), 0x1::string::utf8(b"https://numbpolys.xyz"));
        0x2::display_registry::set<NumbPolys>(&mut v4, &v3, 0x1::string::utf8(b"creator"), 0x1::string::utf8(b"Numb Polys"));
        0x2::display_registry::set<NumbPolys>(&mut v4, &v3, 0x1::string::utf8(b"lore_name"), 0x1::string::utf8(b"{lore_name}"));
        0x2::display_registry::set<NumbPolys>(&mut v4, &v3, 0x1::string::utf8(b"rarity_tier"), 0x1::string::utf8(b"{rarity_tier}"));
        0x2::display_registry::set<NumbPolys>(&mut v4, &v3, 0x1::string::utf8(b"mint_id"), 0x1::string::utf8(b"{mint_id}"));
        0x2::display_registry::set<NumbPolys>(&mut v4, &v3, 0x1::string::utf8(b"number"), 0x1::string::utf8(b"{mint_id}"));
        0x2::display_registry::set<NumbPolys>(&mut v4, &v3, 0x1::string::utf8(b"attributes"), 0x1::string::utf8(b"{attributes:json}"));
        0x2::display_registry::set<NumbPolys>(&mut v4, &v3, 0x1::string::utf8(b"project_name"), 0x1::string::utf8(b"Numb Polys"));
        0x2::display_registry::set<NumbPolys>(&mut v4, &v3, 0x1::string::utf8(b"project_image_url"), 0x1::string::utf8(b"https://numbpolys.wal.app/branded-assets/logo.png"));
        0x2::display_registry::set<NumbPolys>(&mut v4, &v3, 0x1::string::utf8(b"collection_name"), 0x1::string::utf8(b"Numb Polys"));
        0x2::display_registry::set<NumbPolys>(&mut v4, &v3, 0x1::string::utf8(b"collection_description"), 0x1::string::utf8(b"1,111 dynamic, composable 3D constructs on Sui Mainnet powered by Move and Walrus decentralized storage. Every trait is an independent, equippable on-chain object."));
        0x2::display_registry::set<NumbPolys>(&mut v4, &v3, 0x1::string::utf8(b"collection_cover_url"), 0x1::string::utf8(b"https://numbpolys.wal.app/branded-assets/cover.png"));
        0x2::display_registry::share<NumbPolys>(v4);
        0x2::transfer::public_transfer<0x2::display_registry::DisplayCap<NumbPolys>>(v3, v0);
        let (v5, v6) = 0x2::display_registry::new_with_publisher<Trait>(arg1, arg2, arg3);
        let v7 = v6;
        let v8 = v5;
        0x2::display_registry::set<Trait>(&mut v8, &v7, 0x1::string::utf8(b"name"), 0x1::string::utf8(b"{name} ({category})"));
        0x2::display_registry::set<Trait>(&mut v8, &v7, 0x1::string::utf8(b"description"), 0x1::string::utf8(b"A dynamic, standalone equippable trait for the Numb Polys ecosystem."));
        0x2::display_registry::set<Trait>(&mut v8, &v7, 0x1::string::utf8(b"image_url"), 0x1::string::utf8(b"{image_url}"));
        0x2::display_registry::set<Trait>(&mut v8, &v7, 0x1::string::utf8(b"thumbnail_url"), 0x1::string::utf8(b"{image_url}"));
        0x2::display_registry::set<Trait>(&mut v8, &v7, 0x1::string::utf8(b"project_url"), 0x1::string::utf8(b"https://numbpolys.xyz"));
        0x2::display_registry::set<Trait>(&mut v8, &v7, 0x1::string::utf8(b"creator"), 0x1::string::utf8(b"Numb Polys"));
        0x2::display_registry::set<Trait>(&mut v8, &v7, 0x1::string::utf8(b"category"), 0x1::string::utf8(b"{category}"));
        0x2::display_registry::set<Trait>(&mut v8, &v7, 0x1::string::utf8(b"project_name"), 0x1::string::utf8(b"Numb Polys Traits"));
        0x2::display_registry::set<Trait>(&mut v8, &v7, 0x1::string::utf8(b"project_image_url"), 0x1::string::utf8(b"https://numbpolys.wal.app/branded-assets/logo.png"));
        0x2::display_registry::set<Trait>(&mut v8, &v7, 0x1::string::utf8(b"collection_name"), 0x1::string::utf8(b"Numb Polys Traits"));
        0x2::display_registry::set<Trait>(&mut v8, &v7, 0x1::string::utf8(b"collection_description"), 0x1::string::utf8(b"Independent, equippable on-chain traits for Numb Polys constructs."));
        0x2::display_registry::set<Trait>(&mut v8, &v7, 0x1::string::utf8(b"collection_cover_url"), 0x1::string::utf8(b"https://numbpolys.wal.app/branded-assets/cover.png"));
        0x2::display_registry::share<Trait>(v8);
        0x2::transfer::public_transfer<0x2::display_registry::DisplayCap<Trait>>(v7, v0);
        let (v9, v10) = 0x2::display_registry::new_with_publisher<GtdTicket>(arg1, arg2, arg3);
        let v11 = v10;
        let v12 = v9;
        0x2::display_registry::set<GtdTicket>(&mut v12, &v11, 0x1::string::utf8(b"name"), 0x1::string::utf8(b"Numb Polys // GTD Clearance Pass"));
        0x2::display_registry::set<GtdTicket>(&mut v12, &v11, 0x1::string::utf8(b"description"), 0x1::string::utf8(b"Guaranteed Phase 1 mint clearance pass for Numb Polys."));
        0x2::display_registry::set<GtdTicket>(&mut v12, &v11, 0x1::string::utf8(b"image_url"), 0x1::string::utf8(b"https://numbpolys.wal.app/branded-assets/gtd-pass.png"));
        0x2::display_registry::set<GtdTicket>(&mut v12, &v11, 0x1::string::utf8(b"project_url"), 0x1::string::utf8(b"https://numbpolys.xyz"));
        0x2::display_registry::share<GtdTicket>(v12);
        0x2::transfer::public_transfer<0x2::display_registry::DisplayCap<GtdTicket>>(v11, v0);
        let (v13, v14) = 0x2::display_registry::new_with_publisher<FcfsTicket>(arg1, arg2, arg3);
        let v15 = v14;
        let v16 = v13;
        0x2::display_registry::set<FcfsTicket>(&mut v16, &v15, 0x1::string::utf8(b"name"), 0x1::string::utf8(b"Numb Polys // FCFS Clearance Pass"));
        0x2::display_registry::set<FcfsTicket>(&mut v16, &v15, 0x1::string::utf8(b"description"), 0x1::string::utf8(b"FCFS Phase 2 mint clearance pass for Numb Polys."));
        0x2::display_registry::set<FcfsTicket>(&mut v16, &v15, 0x1::string::utf8(b"image_url"), 0x1::string::utf8(b"https://numbpolys.wal.app/branded-assets/fcfs-pass.png"));
        0x2::display_registry::set<FcfsTicket>(&mut v16, &v15, 0x1::string::utf8(b"project_url"), 0x1::string::utf8(b"https://numbpolys.xyz"));
        0x2::display_registry::share<FcfsTicket>(v16);
        0x2::transfer::public_transfer<0x2::display_registry::DisplayCap<FcfsTicket>>(v15, v0);
        let (v17, v18) = 0x2::display_registry::new_with_publisher<WhitelistTicket>(arg1, arg2, arg3);
        let v19 = v18;
        let v20 = v17;
        0x2::display_registry::set<WhitelistTicket>(&mut v20, &v19, 0x1::string::utf8(b"name"), 0x1::string::utf8(b"Numb Polys // Whitelist Clearance Pass"));
        0x2::display_registry::set<WhitelistTicket>(&mut v20, &v19, 0x1::string::utf8(b"description"), 0x1::string::utf8(b"Whitelist mint clearance pass for Numb Polys."));
        0x2::display_registry::set<WhitelistTicket>(&mut v20, &v19, 0x1::string::utf8(b"image_url"), 0x1::string::utf8(b"https://numbpolys.wal.app/branded-assets/wl-pass.png"));
        0x2::display_registry::set<WhitelistTicket>(&mut v20, &v19, 0x1::string::utf8(b"project_url"), 0x1::string::utf8(b"https://numbpolys.xyz"));
        0x2::display_registry::share<WhitelistTicket>(v20);
        0x2::transfer::public_transfer<0x2::display_registry::DisplayCap<WhitelistTicket>>(v19, v0);
        let (v21, v22) = 0x2::display_registry::new_with_publisher<StakeReceipt>(arg1, arg2, arg3);
        let v23 = v22;
        let v24 = v21;
        0x2::display_registry::set<StakeReceipt>(&mut v24, &v23, 0x1::string::utf8(b"name"), 0x1::string::utf8(b"Numb Polys // Staked Construct Receipt"));
        0x2::display_registry::set<StakeReceipt>(&mut v24, &v23, 0x1::string::utf8(b"description"), 0x1::string::utf8(b"Active staking receipt for a Numb Polys construct."));
        0x2::display_registry::set<StakeReceipt>(&mut v24, &v23, 0x1::string::utf8(b"image_url"), 0x1::string::utf8(b"https://numbpolys.wal.app/branded-assets/stake-receipt.png"));
        0x2::display_registry::set<StakeReceipt>(&mut v24, &v23, 0x1::string::utf8(b"project_url"), 0x1::string::utf8(b"https://numbpolys.xyz"));
        0x2::display_registry::share<StakeReceipt>(v24);
        0x2::transfer::public_transfer<0x2::display_registry::DisplayCap<StakeReceipt>>(v23, v0);
    }

    public fun issue_fcfs_ticket(arg0: &AdminCap, arg1: address, arg2: &mut 0x2::tx_context::TxContext) {
        let v0 = FcfsTicket{id: 0x2::object::new(arg2)};
        0x2::transfer::public_transfer<FcfsTicket>(v0, arg1);
    }

    public fun issue_gtd_ticket(arg0: &AdminCap, arg1: address, arg2: &mut 0x2::tx_context::TxContext) {
        let v0 = GtdTicket{id: 0x2::object::new(arg2)};
        0x2::transfer::public_transfer<GtdTicket>(v0, arg1);
    }

    public fun issue_whitelist_ticket(arg0: &AdminCap, arg1: address, arg2: &mut 0x2::tx_context::TxContext) {
        let v0 = WhitelistTicket{id: 0x2::object::new(arg2)};
        0x2::transfer::public_transfer<WhitelistTicket>(v0, arg1);
    }

    fun process_payment(arg0: &mut MintRegistry, arg1: 0x2::coin::Coin<0x2::sui::SUI>, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::coin::value<0x2::sui::SUI>(&arg1) >= arg2, 6);
        let v0 = 0x2::coin::into_balance<0x2::sui::SUI>(arg1);
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.balance, 0x2::balance::split<0x2::sui::SUI>(&mut v0, arg2));
        if (0x2::balance::value<0x2::sui::SUI>(&v0) > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(v0, arg3), 0x2::tx_context::sender(arg3));
        } else {
            0x2::balance::destroy_zero<0x2::sui::SUI>(v0);
        };
    }

    public fun public_mint(arg0: &mut MintRegistry, arg1: 0x2::coin::Coin<0x2::sui::SUI>, arg2: 0x1::string::String, arg3: 0x1::string::String, arg4: 0x1::string::String, arg5: vector<0x1::string::String>, arg6: vector<0x1::string::String>, arg7: vector<0x1::string::String>, arg8: vector<u8>, arg9: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.version == 1, 100);
        assert!(arg0.phase == 3, 5);
        assert!(arg0.public_minted < 1111, 2);
        let v0 = arg0.public_minted + 1;
        verify_mint_attestation(arg0, v0, 0x2::tx_context::sender(arg9), &arg2, &arg3, &arg4, &arg5, &arg6, &arg7, &arg8);
        let v1 = arg0.mint_price;
        process_payment(arg0, arg1, v1, arg9);
        arg0.public_minted = v0;
        construct_and_deliver(arg0, v0, arg2, arg3, arg4, arg5, arg6, arg7, arg9);
    }

    public fun stake_poly(arg0: &mut MintRegistry, arg1: NumbPolys, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.version == 1, 100);
        assert!(arg0.staking_active, 9);
        let v0 = 0x2::object::uid_to_address(&arg1.id);
        0x2::dynamic_object_field::add<address, NumbPolys>(&mut arg0.id, v0, arg1);
        let v1 = StakeReceipt{
            id              : 0x2::object::new(arg3),
            poly_id         : v0,
            staker          : 0x2::tx_context::sender(arg3),
            stake_timestamp : 0x2::clock::timestamp_ms(arg2),
        };
        0x2::transfer::public_transfer<StakeReceipt>(v1, 0x2::tx_context::sender(arg3));
    }

    public fun toggle_staking(arg0: &AdminCap, arg1: &mut MintRegistry, arg2: bool) {
        assert!(arg1.version == 1, 100);
        arg1.staking_active = arg2;
    }

    public fun unequip_fallback(arg0: &MintRegistry, arg1: &mut NumbPolys, arg2: 0x1::string::String, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.version == 1, 100);
        assert!(0x2::dynamic_object_field::exists<0x1::string::String>(&arg1.id, arg2), 8);
        let v0 = 0x2::dynamic_object_field::remove<0x1::string::String, Trait>(&mut arg1.id, arg2);
        let (_, _) = 0x2::vec_map::remove<0x1::string::String, 0x1::string::String>(&mut arg1.attributes, &arg2);
        arg1.revision = arg1.revision + 1;
        arg1.image_url = arg0.pending_image_url;
        let v3 = TraitUnequipped{
            poly_id  : 0x2::object::uid_to_address(&arg1.id),
            trait_id : 0x2::object::uid_to_address(&v0.id),
            category : arg2,
            revision : arg1.revision,
        };
        0x2::event::emit<TraitUnequipped>(v3);
        0x2::transfer::public_transfer<Trait>(v0, 0x2::tx_context::sender(arg3));
    }

    public fun unequip_with_image(arg0: &MintRegistry, arg1: &mut NumbPolys, arg2: 0x1::string::String, arg3: 0x1::string::String, arg4: vector<u8>, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.version == 1, 100);
        assert!(0x2::dynamic_object_field::exists<0x1::string::String>(&arg1.id, arg2), 8);
        let v0 = 0x2::dynamic_object_field::remove<0x1::string::String, Trait>(&mut arg1.id, arg2);
        let (_, _) = 0x2::vec_map::remove<0x1::string::String, 0x1::string::String>(&mut arg1.attributes, &arg2);
        arg1.revision = arg1.revision + 1;
        verify_and_apply_image(arg0, arg1, arg3, arg4);
        let v3 = TraitUnequipped{
            poly_id  : 0x2::object::uid_to_address(&arg1.id),
            trait_id : 0x2::object::uid_to_address(&v0.id),
            category : arg2,
            revision : arg1.revision,
        };
        0x2::event::emit<TraitUnequipped>(v3);
        0x2::transfer::public_transfer<Trait>(v0, 0x2::tx_context::sender(arg5));
    }

    public fun unstake_poly(arg0: &mut MintRegistry, arg1: StakeReceipt, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.version == 1, 100);
        let StakeReceipt {
            id              : v0,
            poly_id         : v1,
            staker          : v2,
            stake_timestamp : _,
        } = arg1;
        assert!(v2 == 0x2::tx_context::sender(arg2), 10);
        0x2::object::delete(v0);
        0x2::transfer::public_transfer<NumbPolys>(0x2::dynamic_object_field::remove<address, NumbPolys>(&mut arg0.id, v1), v2);
    }

    public fun update_phase(arg0: &AdminCap, arg1: &mut MintRegistry, arg2: u8) {
        assert!(arg1.version == 1, 100);
        arg1.phase = arg2;
    }

    public fun update_price(arg0: &AdminCap, arg1: &mut MintRegistry, arg2: u64) {
        assert!(arg1.version == 1, 100);
        arg1.mint_price = arg2;
    }

    public fun update_public_price(arg0: &AdminCap, arg1: &mut MintRegistry, arg2: u64) {
        assert!(arg1.version == 1, 100);
        arg1.mint_price = arg2;
    }

    fun verify_and_apply_image(arg0: &MintRegistry, arg1: &mut NumbPolys, arg2: 0x1::string::String, arg3: vector<u8>) {
        assert!(!0x1::vector::is_empty<u8>(&arg0.render_pubkey), 104);
        let v0 = attestation_message(arg0, &arg1.attributes, &arg2);
        assert!(0x2::ed25519::ed25519_verify(&arg3, &arg0.render_pubkey, &v0), 102);
        arg1.image_url = arg2;
        let v1 = ImageAttested{
            poly_id   : 0x2::object::uid_to_address(&arg1.id),
            revision  : arg1.revision,
            image_url : arg2,
        };
        0x2::event::emit<ImageAttested>(v1);
    }

    fun verify_mint_attestation(arg0: &MintRegistry, arg1: u64, arg2: address, arg3: &0x1::string::String, arg4: &0x1::string::String, arg5: &0x1::string::String, arg6: &vector<0x1::string::String>, arg7: &vector<0x1::string::String>, arg8: &vector<0x1::string::String>, arg9: &vector<u8>) {
        assert!(!0x1::vector::is_empty<u8>(&arg0.render_pubkey), 104);
        let v0 = b"NUMBPOLYS_MINT_V1";
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<u64>(&arg1));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<address>(&arg2));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<0x1::string::String>(arg3));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<0x1::string::String>(arg4));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<0x1::string::String>(arg5));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<vector<0x1::string::String>>(arg6));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<vector<0x1::string::String>>(arg7));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<vector<0x1::string::String>>(arg8));
        let v1 = 0x2::hash::blake2b256(&v0);
        assert!(0x2::ed25519::ed25519_verify(arg9, &arg0.render_pubkey, &v1), 102);
    }

    public fun whitelist_mint(arg0: &mut MintRegistry, arg1: WhitelistTicket, arg2: 0x2::coin::Coin<0x2::sui::SUI>, arg3: 0x1::string::String, arg4: 0x1::string::String, arg5: 0x1::string::String, arg6: vector<0x1::string::String>, arg7: vector<0x1::string::String>, arg8: vector<0x1::string::String>, arg9: vector<u8>, arg10: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.version == 1, 100);
        assert!(arg0.phase == 1 || arg0.phase == 2, 3);
        assert!(arg0.public_minted < 1111, 2);
        let v0 = arg0.public_minted + 1;
        verify_mint_attestation(arg0, v0, 0x2::tx_context::sender(arg10), &arg3, &arg4, &arg5, &arg6, &arg7, &arg8, &arg9);
        let WhitelistTicket { id: v1 } = arg1;
        0x2::object::delete(v1);
        let v2 = if (arg0.phase == 1) {
            arg0.gtd_price
        } else {
            arg0.fcfs_price
        };
        process_payment(arg0, arg2, v2, arg10);
        arg0.public_minted = v0;
        construct_and_deliver(arg0, v0, arg3, arg4, arg5, arg6, arg7, arg8, arg10);
    }

    public fun withdraw_funds(arg0: &AdminCap, arg1: &mut MintRegistry, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(arg1.version == 1, 100);
        0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg1.balance, 0x2::balance::value<0x2::sui::SUI>(&arg1.balance)), arg2), 0x2::tx_context::sender(arg2));
    }

    // decompiled from Move bytecode v7
}

