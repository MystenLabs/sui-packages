module 0xfb84401251e61ef93fc9462fb63199c3f8b5aa50bdc8817d835141fe6a141294::nft {
    struct NFT has drop {
        dummy_field: bool,
    }

    struct PurchaseReceipt has store, key {
        id: 0x2::object::UID,
        name: 0x1::string::String,
        description: 0x1::string::String,
        image_url: 0x2::url::Url,
        animation_url: 0x2::url::Url,
        metadata_url: 0x2::url::Url,
        project_url: 0x2::url::Url,
        creator: address,
        serial: u64,
        order_id: 0x1::string::String,
    }

    struct AdminConfig has key {
        id: 0x2::object::UID,
        root_admin: address,
        admins: vector<address>,
        frozen: bool,
        mint_paused: bool,
        last_serial: u64,
    }

    struct NFTMinted has copy, drop {
        object_id: 0x2::object::ID,
        serial: u64,
        order_id: 0x1::string::String,
        creator: address,
        recipient: address,
        name: 0x1::string::String,
    }

    struct NFTBurned has copy, drop {
        object_id: 0x2::object::ID,
        owner: address,
    }

    struct FreezeChanged has copy, drop {
        frozen: bool,
        admin: address,
    }

    struct AdminAdded has copy, drop {
        admin: address,
        added_by: address,
    }

    struct AdminRemoved has copy, drop {
        admin: address,
        removed_by: address,
    }

    struct RootAdminTransferred has copy, drop {
        old_root_admin: address,
        new_root_admin: address,
    }

    struct MintPauseChanged has copy, drop {
        paused: bool,
        admin: address,
    }

    public fun add_admin(arg0: &mut AdminConfig, arg1: address, arg2: &0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg2);
        assert_root_admin(arg0, v0);
        assert_not_zero(arg1);
        assert!(!contains(&arg0.admins, arg1), 2);
        0x1::vector::push_back<address>(&mut arg0.admins, arg1);
        let v1 = AdminAdded{
            admin    : arg1,
            added_by : v0,
        };
        0x2::event::emit<AdminAdded>(v1);
    }

    public fun animation_url(arg0: &PurchaseReceipt) : &0x2::url::Url {
        &arg0.animation_url
    }

    fun assert_admin(arg0: &AdminConfig, arg1: address) {
        assert!(contains(&arg0.admins, arg1), 1);
    }

    fun assert_admin_or_root(arg0: &AdminConfig, arg1: address) {
        assert!(arg0.root_admin == arg1 || contains(&arg0.admins, arg1), 1);
    }

    fun assert_bytes_len(arg0: &vector<u8>, arg1: u64) {
        assert!(0x1::vector::length<u8>(arg0) <= arg1, 8);
    }

    fun assert_not_zero(arg0: address) {
        assert!(arg0 != @0x0, 3);
    }

    fun assert_root_admin(arg0: &AdminConfig, arg1: address) {
        assert!(arg0.root_admin == arg1, 7);
    }

    public fun burn(arg0: PurchaseReceipt, arg1: &mut 0x2::tx_context::TxContext) {
        let PurchaseReceipt {
            id            : v0,
            name          : _,
            description   : _,
            image_url     : _,
            animation_url : _,
            metadata_url  : _,
            project_url   : _,
            creator       : _,
            serial        : _,
            order_id      : _,
        } = arg0;
        0x2::object::delete(v0);
        let v10 = NFTBurned{
            object_id : 0x2::object::id<PurchaseReceipt>(&arg0),
            owner     : 0x2::tx_context::sender(arg1),
        };
        0x2::event::emit<NFTBurned>(v10);
    }

    fun contains(arg0: &vector<address>, arg1: address) : bool {
        let v0 = 0;
        while (v0 < 0x1::vector::length<address>(arg0)) {
            if (*0x1::vector::borrow<address>(arg0, v0) == arg1) {
                return true
            };
            v0 = v0 + 1;
        };
        false
    }

    public fun creator(arg0: &PurchaseReceipt) : address {
        arg0.creator
    }

    public fun description(arg0: &PurchaseReceipt) : &0x1::string::String {
        &arg0.description
    }

    public fun image_url(arg0: &PurchaseReceipt) : &0x2::url::Url {
        &arg0.image_url
    }

    fun init(arg0: NFT, arg1: &mut 0x2::tx_context::TxContext) {
        0x2::transfer::public_transfer<0x2::package::Publisher>(0x2::package::claim<NFT>(arg0, arg1), 0x2::tx_context::sender(arg1));
        let v0 = 0x1::vector::empty<address>();
        0x1::vector::push_back<address>(&mut v0, 0x2::tx_context::sender(arg1));
        let v1 = AdminConfig{
            id          : 0x2::object::new(arg1),
            root_admin  : 0x2::tx_context::sender(arg1),
            admins      : v0,
            frozen      : false,
            mint_paused : false,
            last_serial : 0,
        };
        0x2::transfer::share_object<AdminConfig>(v1);
    }

    public fun is_admin(arg0: &AdminConfig, arg1: address) : bool {
        contains(&arg0.admins, arg1)
    }

    public fun is_frozen(arg0: &AdminConfig) : bool {
        arg0.frozen
    }

    public fun is_mint_paused(arg0: &AdminConfig) : bool {
        arg0.mint_paused
    }

    public fun max_mints() : u64 {
        999999
    }

    public fun metadata_url(arg0: &PurchaseReceipt) : &0x2::url::Url {
        &arg0.metadata_url
    }

    public fun mint_to(arg0: vector<u8>, arg1: vector<u8>, arg2: vector<u8>, arg3: vector<u8>, arg4: vector<u8>, arg5: vector<u8>, arg6: address, arg7: vector<u8>, arg8: &mut AdminConfig, arg9: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg9);
        assert_admin(arg8, v0);
        assert!(!arg8.mint_paused, 9);
        assert!(total_minted(arg8) < 999999, 12);
        assert_not_zero(arg6);
        assert_bytes_len(&arg0, 128);
        assert_bytes_len(&arg1, 1024);
        assert_bytes_len(&arg2, 2048);
        assert_bytes_len(&arg3, 2048);
        assert!(!0x1::vector::is_empty<u8>(&arg7) && 0x1::vector::length<u8>(&arg7) <= 64, 10);
        let v1 = 0x1::string::utf8(arg7);
        assert!(!0x2::dynamic_field::exists<0x1::string::String>(&arg8.id, v1), 11);
        arg8.last_serial = arg8.last_serial + 1;
        let v2 = arg8.last_serial;
        0x1::vector::append<u8>(&mut arg4, 0x1::string::into_bytes(0x1::u64::to_string(v2)));
        0x1::vector::append<u8>(&mut arg4, b".json");
        assert_bytes_len(&arg4, 2048);
        assert_bytes_len(&arg5, 2048);
        let v3 = PurchaseReceipt{
            id            : 0x2::object::new(arg9),
            name          : 0x1::string::utf8(arg0),
            description   : 0x1::string::utf8(arg1),
            image_url     : 0x2::url::new_unsafe_from_bytes(arg2),
            animation_url : 0x2::url::new_unsafe_from_bytes(arg3),
            metadata_url  : 0x2::url::new_unsafe_from_bytes(arg4),
            project_url   : 0x2::url::new_unsafe_from_bytes(arg5),
            creator       : v0,
            serial        : v2,
            order_id      : v1,
        };
        0x2::dynamic_field::add<0x1::string::String, 0x2::object::ID>(&mut arg8.id, v1, 0x2::object::id<PurchaseReceipt>(&v3));
        let v4 = NFTMinted{
            object_id : 0x2::object::id<PurchaseReceipt>(&v3),
            serial    : v2,
            order_id  : v1,
            creator   : v0,
            recipient : arg6,
            name      : v3.name,
        };
        0x2::event::emit<NFTMinted>(v4);
        0x2::transfer::public_transfer<PurchaseReceipt>(v3, arg6);
    }

    public fun name(arg0: &PurchaseReceipt) : &0x1::string::String {
        &arg0.name
    }

    public fun order_id(arg0: &PurchaseReceipt) : &0x1::string::String {
        &arg0.order_id
    }

    public fun project_url(arg0: &PurchaseReceipt) : &0x2::url::Url {
        &arg0.project_url
    }

    public fun register_display(arg0: &mut 0x2::display_registry::DisplayRegistry, arg1: &mut 0x2::package::Publisher, arg2: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::display_registry::new_with_publisher<PurchaseReceipt>(arg0, arg1, arg2);
        let v2 = v1;
        let v3 = v0;
        0x2::display_registry::set<PurchaseReceipt>(&mut v3, &v2, 0x1::string::utf8(b"name"), 0x1::string::utf8(b"{name}"));
        0x2::display_registry::set<PurchaseReceipt>(&mut v3, &v2, 0x1::string::utf8(b"description"), 0x1::string::utf8(b"{description}"));
        0x2::display_registry::set<PurchaseReceipt>(&mut v3, &v2, 0x1::string::utf8(b"image_url"), 0x1::string::utf8(b"{image_url}"));
        0x2::display_registry::set<PurchaseReceipt>(&mut v3, &v2, 0x1::string::utf8(b"animation_url"), 0x1::string::utf8(b"{animation_url}"));
        0x2::display_registry::set<PurchaseReceipt>(&mut v3, &v2, 0x1::string::utf8(b"link"), 0x1::string::utf8(b"{project_url}"));
        0x2::display_registry::set<PurchaseReceipt>(&mut v3, &v2, 0x1::string::utf8(b"metadata_url"), 0x1::string::utf8(b"{metadata_url}"));
        0x2::display_registry::set<PurchaseReceipt>(&mut v3, &v2, 0x1::string::utf8(b"creator"), 0x1::string::utf8(b"{creator}"));
        0x2::display_registry::set<PurchaseReceipt>(&mut v3, &v2, 0x1::string::utf8(b"serial"), 0x1::string::utf8(b"{serial}"));
        0x2::display_registry::set<PurchaseReceipt>(&mut v3, &v2, 0x1::string::utf8(b"order_id"), 0x1::string::utf8(b"{order_id}"));
        0x2::display_registry::share<PurchaseReceipt>(v3);
        0x2::transfer::public_transfer<0x2::display_registry::DisplayCap<PurchaseReceipt>>(v2, 0x2::tx_context::sender(arg2));
    }

    public fun remove_admin(arg0: &mut AdminConfig, arg1: address, arg2: &0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg2);
        assert_root_admin(arg0, v0);
        assert!(0x1::vector::length<address>(&arg0.admins) > 1, 5);
        let v1 = 0;
        while (v1 < 0x1::vector::length<address>(&arg0.admins)) {
            if (*0x1::vector::borrow<address>(&arg0.admins, v1) == arg1) {
                0x1::vector::remove<address>(&mut arg0.admins, v1);
                let v2 = AdminRemoved{
                    admin      : arg1,
                    removed_by : v0,
                };
                0x2::event::emit<AdminRemoved>(v2);
                return
            };
            v1 = v1 + 1;
        };
        abort 4
    }

    public fun root_admin(arg0: &AdminConfig) : address {
        arg0.root_admin
    }

    public fun serial(arg0: &PurchaseReceipt) : u64 {
        arg0.serial
    }

    public fun set_frozen(arg0: &mut AdminConfig, arg1: bool, arg2: &0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg2);
        assert_admin(arg0, v0);
        arg0.frozen = arg1;
        let v1 = FreezeChanged{
            frozen : arg1,
            admin  : v0,
        };
        0x2::event::emit<FreezeChanged>(v1);
    }

    public fun set_mint_paused(arg0: &mut AdminConfig, arg1: bool, arg2: &0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg2);
        if (arg1) {
            assert_admin_or_root(arg0, v0);
        } else {
            assert_root_admin(arg0, v0);
        };
        arg0.mint_paused = arg1;
        let v1 = MintPauseChanged{
            paused : arg1,
            admin  : v0,
        };
        0x2::event::emit<MintPauseChanged>(v1);
    }

    public fun total_minted(arg0: &AdminConfig) : u64 {
        arg0.last_serial
    }

    public fun transfer_nft(arg0: PurchaseReceipt, arg1: address, arg2: &AdminConfig, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(!arg2.frozen, 6);
        assert_not_zero(arg1);
        0x2::transfer::public_transfer<PurchaseReceipt>(arg0, arg1);
    }

    public fun transfer_root_admin(arg0: &mut AdminConfig, arg1: address, arg2: &0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg2);
        assert_root_admin(arg0, v0);
        assert_not_zero(arg1);
        arg0.root_admin = arg1;
        let v1 = RootAdminTransferred{
            old_root_admin : v0,
            new_root_admin : arg1,
        };
        0x2::event::emit<RootAdminTransferred>(v1);
    }

    // decompiled from Move bytecode v7
}

