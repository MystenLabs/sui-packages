module 0x2b7bfa5a52ff4bc129b483b174b8d93ee9aeba4e6a701ec5fa37a362c17bf2af::holder_nft {
    struct HOLDER_NFT has drop {
        dummy_field: bool,
    }

    struct AdminCap has store, key {
        id: 0x2::object::UID,
        collection: 0x1::option::Option<0x2::object::ID>,
    }

    struct SHHolderNFT has store, key {
        id: 0x2::object::UID,
        name: 0x1::string::String,
        description: 0x1::string::String,
        image_url: 0x1::string::String,
        number: u64,
        epoch: u64,
        variant: u64,
        collection_id: 0x2::object::ID,
    }

    struct Collection<phantom T0> has key {
        id: 0x2::object::UID,
        name: 0x1::string::String,
        description: 0x1::string::String,
        epoch: u64,
        minting_enabled: bool,
        mode: u8,
        minted: u64,
        mint_deadline_ms: u64,
        image_base: 0x1::string::String,
        image_suffix: 0x1::string::String,
        variants: u64,
        minters: 0x2::table::Table<address, bool>,
        allowlist: 0x2::table::Table<address, bool>,
    }

    struct CollectionCreated has copy, drop {
        collection_id: 0x2::object::ID,
        coin_type: 0x1::type_name::TypeName,
        fee: u64,
        epoch: u64,
        mint_deadline_ms: u64,
    }

    struct Minted has copy, drop {
        collection_id: 0x2::object::ID,
        nft_id: 0x2::object::ID,
        minter: address,
        number: u64,
        epoch: u64,
        variant: u64,
        mode: u8,
        fee: u64,
    }

    struct ConfigChanged has copy, drop {
        collection_id: 0x2::object::ID,
        minting_enabled: bool,
        mode: u8,
        variants: u64,
    }

    public fun add_to_allowlist<T0>(arg0: &AdminCap, arg1: &mut Collection<T0>, arg2: vector<address>) {
        check<T0>(arg0, arg1);
        0x1::vector::reverse<address>(&mut arg2);
        let v0 = 0;
        while (v0 < 0x1::vector::length<address>(&arg2)) {
            let v1 = 0x1::vector::pop_back<address>(&mut arg2);
            if (!0x2::table::contains<address, bool>(&arg1.allowlist, v1)) {
                0x2::table::add<address, bool>(&mut arg1.allowlist, v1, true);
            };
            v0 = v0 + 1;
        };
        0x1::vector::destroy_empty<address>(arg2);
    }

    fun check<T0>(arg0: &AdminCap, arg1: &Collection<T0>) {
        let v0 = 0x2::object::id<Collection<T0>>(arg1);
        assert!(0x1::option::contains<0x2::object::ID>(&arg0.collection, &v0), 6);
    }

    public fun collection_deadline_ms<T0>(arg0: &Collection<T0>) : u64 {
        arg0.mint_deadline_ms
    }

    public fun collection_epoch<T0>(arg0: &Collection<T0>) : u64 {
        arg0.epoch
    }

    public fun collection_id<T0>(arg0: &Collection<T0>) : 0x2::object::ID {
        0x2::object::id<Collection<T0>>(arg0)
    }

    public fun create_collection<T0>(arg0: &mut AdminCap, arg1: &mut 0x2::tx_context::TxContext) {
        assert!(0x1::option::is_none<0x2::object::ID>(&arg0.collection), 7);
        let v0 = Collection<T0>{
            id               : 0x2::object::new(arg1),
            name             : 0x1::string::utf8(b"SH Genesis"),
            description      : 0x1::string::utf8(x"47656e65736973204469616d6f6e6420c2b72045706f63682030"),
            epoch            : 0,
            minting_enabled  : false,
            mode             : 0,
            minted           : 0,
            mint_deadline_ms : 1824051600000,
            image_base       : 0x1::string::utf8(b""),
            image_suffix     : 0x1::string::utf8(b""),
            variants         : 1,
            minters          : 0x2::table::new<address, bool>(arg1),
            allowlist        : 0x2::table::new<address, bool>(arg1),
        };
        let v1 = 0x2::object::id<Collection<T0>>(&v0);
        arg0.collection = 0x1::option::some<0x2::object::ID>(v1);
        let v2 = CollectionCreated{
            collection_id    : v1,
            coin_type        : 0x1::type_name::with_defining_ids<T0>(),
            fee              : 100000000,
            epoch            : 0,
            mint_deadline_ms : 1824051600000,
        };
        0x2::event::emit<CollectionCreated>(v2);
        0x2::transfer::share_object<Collection<T0>>(v0);
    }

    fun do_mint<T0>(arg0: &mut Collection<T0>, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg1);
        assert!(arg0.minting_enabled, 0);
        assert!(!0x2::table::contains<address, bool>(&arg0.minters, v0), 1);
        0x2::table::add<address, bool>(&mut arg0.minters, v0, true);
        arg0.minted = arg0.minted + 1;
        let v1 = arg0.minted;
        let v2 = (v1 - 1) % arg0.variants;
        let v3 = 0x2::object::id<Collection<T0>>(arg0);
        let v4 = arg0.epoch;
        let v5 = arg0.image_base;
        if (arg0.variants > 1) {
            0x1::string::append(&mut v5, 0x1::u64::to_string(v2));
            0x1::string::append(&mut v5, arg0.image_suffix);
        };
        let v6 = SHHolderNFT{
            id            : 0x2::object::new(arg1),
            name          : genesis_name(v4, v1),
            description   : arg0.description,
            image_url     : v5,
            number        : v1,
            epoch         : v4,
            variant       : v2,
            collection_id : v3,
        };
        let v7 = Minted{
            collection_id : v3,
            nft_id        : 0x2::object::id<SHHolderNFT>(&v6),
            minter        : v0,
            number        : v1,
            epoch         : v4,
            variant       : v2,
            mode          : arg0.mode,
            fee           : 100000000,
        };
        0x2::event::emit<Minted>(v7);
        0x2::transfer::public_transfer<SHHolderNFT>(v6, v0);
    }

    fun emit_config<T0>(arg0: &Collection<T0>) {
        let v0 = ConfigChanged{
            collection_id   : 0x2::object::id<Collection<T0>>(arg0),
            minting_enabled : arg0.minting_enabled,
            mode            : arg0.mode,
            variants        : arg0.variants,
        };
        0x2::event::emit<ConfigChanged>(v0);
    }

    fun genesis_name(arg0: u64, arg1: u64) : 0x1::string::String {
        let v0 = 0x1::string::utf8(x"53482047656e6573697320c2b72045706f636820");
        0x1::string::append(&mut v0, 0x1::u64::to_string(arg0));
        0x1::string::append(&mut v0, 0x1::string::utf8(b" #"));
        0x1::string::append(&mut v0, 0x1::u64::to_string(arg1));
        v0
    }

    public fun has_minted<T0>(arg0: &Collection<T0>, arg1: address) : bool {
        0x2::table::contains<address, bool>(&arg0.minters, arg1)
    }

    fun init(arg0: HOLDER_NFT, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg1);
        0x2::transfer::public_transfer<0x2::package::Publisher>(0x2::package::claim<HOLDER_NFT>(arg0, arg1), v0);
        let v1 = AdminCap{
            id         : 0x2::object::new(arg1),
            collection : 0x1::option::none<0x2::object::ID>(),
        };
        0x2::transfer::public_transfer<AdminCap>(v1, v0);
    }

    public fun is_allowlisted<T0>(arg0: &Collection<T0>, arg1: address) : bool {
        0x2::table::contains<address, bool>(&arg0.allowlist, arg1)
    }

    public fun mint<T0>(arg0: &mut Collection<T0>, arg1: 0x2::coin::Coin<T0>, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::clock::timestamp_ms(arg2) < arg0.mint_deadline_ms, 5);
        if (arg0.mode == 1) {
            assert!(0x2::table::contains<address, bool>(&arg0.allowlist, 0x2::tx_context::sender(arg3)), 4);
        } else {
            assert!(arg0.mode == 0, 3);
        };
        assert!(0x2::coin::value<T0>(&arg1) >= 100000000, 2);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::split<T0>(&mut arg1, 100000000, arg3), @0x0);
        if (0x2::coin::value<T0>(&arg1) == 0) {
            0x2::coin::destroy_zero<T0>(arg1);
        } else {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(arg1, 0x2::tx_context::sender(arg3));
        };
        do_mint<T0>(arg0, arg3);
    }

    public fun mint_deadline_ms() : u64 {
        1824051600000
    }

    public fun mint_fee() : u64 {
        100000000
    }

    public fun minted_count<T0>(arg0: &Collection<T0>) : u64 {
        arg0.minted
    }

    public fun minting_enabled<T0>(arg0: &Collection<T0>) : bool {
        arg0.minting_enabled
    }

    public fun mode<T0>(arg0: &Collection<T0>) : u8 {
        arg0.mode
    }

    public fun nft_collection_id(arg0: &SHHolderNFT) : 0x2::object::ID {
        arg0.collection_id
    }

    public fun nft_description(arg0: &SHHolderNFT) : 0x1::string::String {
        arg0.description
    }

    public fun nft_epoch(arg0: &SHHolderNFT) : u64 {
        arg0.epoch
    }

    public fun nft_image_url(arg0: &SHHolderNFT) : 0x1::string::String {
        arg0.image_url
    }

    public fun nft_name(arg0: &SHHolderNFT) : 0x1::string::String {
        arg0.name
    }

    public fun nft_number(arg0: &SHHolderNFT) : u64 {
        arg0.number
    }

    public fun nft_variant(arg0: &SHHolderNFT) : u64 {
        arg0.variant
    }

    public fun remove_from_allowlist<T0>(arg0: &AdminCap, arg1: &mut Collection<T0>, arg2: vector<address>) {
        check<T0>(arg0, arg1);
        0x1::vector::reverse<address>(&mut arg2);
        let v0 = 0;
        while (v0 < 0x1::vector::length<address>(&arg2)) {
            let v1 = 0x1::vector::pop_back<address>(&mut arg2);
            if (0x2::table::contains<address, bool>(&arg1.allowlist, v1)) {
                0x2::table::remove<address, bool>(&mut arg1.allowlist, v1);
            };
            v0 = v0 + 1;
        };
        0x1::vector::destroy_empty<address>(arg2);
    }

    public fun set_description<T0>(arg0: &AdminCap, arg1: &mut Collection<T0>, arg2: 0x1::string::String) {
        check<T0>(arg0, arg1);
        arg1.description = arg2;
    }

    public fun set_image<T0>(arg0: &AdminCap, arg1: &mut Collection<T0>, arg2: 0x1::string::String) {
        set_images<T0>(arg0, arg1, arg2, 0x1::string::utf8(b""), 1);
    }

    public fun set_images<T0>(arg0: &AdminCap, arg1: &mut Collection<T0>, arg2: 0x1::string::String, arg3: 0x1::string::String, arg4: u64) {
        check<T0>(arg0, arg1);
        assert!(arg4 > 0, 11);
        arg1.image_base = arg2;
        arg1.image_suffix = arg3;
        arg1.variants = arg4;
        emit_config<T0>(arg1);
    }

    public fun set_minting_enabled<T0>(arg0: &AdminCap, arg1: &mut Collection<T0>, arg2: bool) {
        check<T0>(arg0, arg1);
        arg1.minting_enabled = arg2;
        emit_config<T0>(arg1);
    }

    public fun set_mode<T0>(arg0: &AdminCap, arg1: &mut Collection<T0>, arg2: u8) {
        check<T0>(arg0, arg1);
        assert!(arg2 == 0 || arg2 == 1, 9);
        arg1.mode = arg2;
        emit_config<T0>(arg1);
    }

    public fun set_name<T0>(arg0: &AdminCap, arg1: &mut Collection<T0>, arg2: 0x1::string::String) {
        check<T0>(arg0, arg1);
        arg1.name = arg2;
    }

    public fun setup_display(arg0: &mut 0x2::display_registry::DisplayRegistry, arg1: &mut 0x2::package::Publisher, arg2: 0x1::string::String, arg3: 0x1::string::String, arg4: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::display_registry::new_with_publisher<SHHolderNFT>(arg0, arg1, arg4);
        let v2 = v1;
        let v3 = v0;
        0x2::display_registry::set<SHHolderNFT>(&mut v3, &v2, 0x1::string::utf8(b"name"), 0x1::string::utf8(x"53482047656e6573697320c2b72045706f6368207b65706f63687d20237b6e756d6265727d"));
        0x2::display_registry::set<SHHolderNFT>(&mut v3, &v2, 0x1::string::utf8(b"description"), 0x1::string::utf8(b"{description}"));
        0x2::display_registry::set<SHHolderNFT>(&mut v3, &v2, 0x1::string::utf8(b"image_url"), 0x1::string::utf8(b"{image_url}"));
        0x2::display_registry::set<SHHolderNFT>(&mut v3, &v2, 0x1::string::utf8(b"project_url"), arg2);
        0x2::display_registry::set<SHHolderNFT>(&mut v3, &v2, 0x1::string::utf8(b"creator"), arg3);
        0x2::display_registry::share<SHHolderNFT>(v3);
        0x2::transfer::public_transfer<0x2::display_registry::DisplayCap<SHHolderNFT>>(v2, 0x2::tx_context::sender(arg4));
    }

    // decompiled from Move bytecode v7
}

