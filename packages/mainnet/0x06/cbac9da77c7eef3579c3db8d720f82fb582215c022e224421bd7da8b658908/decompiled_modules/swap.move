module 0x6cbac9da77c7eef3579c3db8d720f82fb582215c022e224421bd7da8b658908::swap {
    struct Swap has key {
        id: 0x2::object::UID,
        version: u64,
        open: bool,
        vault: 0x2::object::ID,
        root: vector<u8>,
        recipes: 0x2::table::Table<u16, Recipe>,
        cap: 0xd14f072e0cdff42747ca9949f59c49ce901a082c75d2370fd138c1a8c7d03dcb::universe::ReissueCap,
    }

    struct Recipe has copy, drop, store {
        parts: vector<u16>,
        name: 0x1::string::String,
        kind: 0x1::string::String,
        design: 0x1::string::String,
        colourway: 0x1::string::String,
        rarity: 0x1::string::String,
        edition: 0x1::string::String,
        description: 0x1::string::String,
        key: 0x1::string::String,
        total: u64,
        made: u64,
    }

    struct Ticket {
        swap: 0x2::object::ID,
        recipe: u16,
        lead: u16,
        missing: vector<u16>,
        wear: u64,
        pieces: vector<0x2::object::ID>,
    }

    struct SwapRootSet has copy, drop {
        swap: 0x2::object::ID,
        root: vector<u8>,
    }

    struct RecipeSet has copy, drop {
        swap: 0x2::object::ID,
        recipe: u16,
        parts: vector<u16>,
        key: 0x1::string::String,
        total: u64,
    }

    struct RecipeRemoved has copy, drop {
        swap: 0x2::object::ID,
        recipe: u16,
    }

    struct Swapped has copy, drop {
        swap: 0x2::object::ID,
        recipe: u16,
        pieces: vector<0x2::object::ID>,
        item: 0x2::object::ID,
        key: 0x1::string::String,
        serial: u64,
        total: u64,
        sender: address,
    }

    struct Leaf has drop {
        prefix: u8,
        piece: 0x2::object::ID,
        part: u16,
        wear: u64,
    }

    public fun add<T0, T1: store + key>(arg0: &Swap, arg1: &mut Ticket, arg2: &0x6cbac9da77c7eef3579c3db8d720f82fb582215c022e224421bd7da8b658908::vault::Vault<T0>, arg3: &mut 0x2::kiosk::Kiosk, arg4: &0x2::transfer_policy::TransferPolicy<T1>, arg5: T1, arg6: u16, arg7: u64, arg8: vector<vector<u8>>) {
        assert_ticket(arg0, arg1);
        assert!(0x2::object::id<0x6cbac9da77c7eef3579c3db8d720f82fb582215c022e224421bd7da8b658908::vault::Vault<T0>>(arg2) == arg0.vault, 13837874046296129557);
        let v0 = &arg1.missing;
        let v1 = 0;
        let v2;
        while (v1 < 0x1::vector::length<u16>(v0)) {
            if (*0x1::vector::borrow<u16>(v0, v1) == arg6) {
                v2 = 0x1::option::some<u64>(v1);
                /* label 9 */
                assert!(0x1::option::is_some<u64>(&v2), 13838155529862905879);
                assert!(arg7 <= 999999, 13839281434065240095);
                let v3 = 0x2::object::id<T1>(&arg5);
                assert!(0x6cbac9da77c7eef3579c3db8d720f82fb582215c022e224421bd7da8b658908::vault::verify(arg0.root, leaf(v3, arg6, arg7), arg8), 13838437017724649497);
                0x1::vector::remove<u16>(&mut arg1.missing, 0x1::option::destroy_some<u64>(v2));
                if (arg6 == arg1.lead) {
                    arg1.wear = arg7;
                };
                0x1::vector::push_back<0x2::object::ID>(&mut arg1.pieces, v3);
                0x6cbac9da77c7eef3579c3db8d720f82fb582215c022e224421bd7da8b658908::vault::lock<T0, T1>(arg2, arg3, arg4, arg5);
                return
            };
            v1 = v1 + 1;
        };
        v2 = 0x1::option::none<u64>();
        /* goto 9 */
    }

    fun assert_changeable(arg0: &Swap) {
        assert_version(arg0);
        assert!(!arg0.open, 13835904150954967047);
    }

    fun assert_ticket(arg0: &Swap, arg1: &Ticket) {
        assert_version(arg0);
        assert!(arg1.swap == 0x2::object::uid_to_inner(&arg0.id), 13837592979341180947);
    }

    fun assert_version(arg0: &Swap) {
        assert!(arg0.version == 1, 13835059743204311041);
    }

    public fun close(arg0: Swap, arg1: &0x6cbac9da77c7eef3579c3db8d720f82fb582215c022e224421bd7da8b658908::vault::AdminCap) {
        assert!(!arg0.open, 13835903545364578311);
        let Swap {
            id      : v0,
            version : _,
            open    : _,
            vault   : _,
            root    : _,
            recipes : v5,
            cap     : v6,
        } = arg0;
        0x2::table::drop<u16, Recipe>(v5);
        0xd14f072e0cdff42747ca9949f59c49ce901a082c75d2370fd138c1a8c7d03dcb::universe::destroy_reissue_cap(v6);
        0x2::object::delete(v0);
    }

    public fun finish(arg0: &mut Swap, arg1: Ticket, arg2: &mut 0x2::tx_context::TxContext) : 0xd14f072e0cdff42747ca9949f59c49ce901a082c75d2370fd138c1a8c7d03dcb::universe::Item {
        assert_ticket(arg0, &arg1);
        let Ticket {
            swap    : _,
            recipe  : v1,
            lead    : _,
            missing : v3,
            wear    : v4,
            pieces  : v5,
        } = arg1;
        let v6 = v3;
        assert!(0x1::vector::is_empty<u16>(&v6), 13838718544241098779);
        let v7 = 0x2::table::borrow_mut<u16, Recipe>(&mut arg0.recipes, v1);
        assert!(v7.made < v7.total, 13839000027807875101);
        v7.made = v7.made + 1;
        let v8 = *v7;
        let v9 = 0xd14f072e0cdff42747ca9949f59c49ce901a082c75d2370fd138c1a8c7d03dcb::universe::reissue(&arg0.cap, numbered(v8.name, v8.made, v8.total), v8.kind, v8.design, v8.colourway, v8.rarity, v8.edition, v8.description, v8.key, v8.made, v8.total, v4, 0x1::string::utf8(b""), arg2);
        let v10 = Swapped{
            swap   : 0x2::object::uid_to_inner(&arg0.id),
            recipe : v1,
            pieces : v5,
            item   : 0x2::object::id<0xd14f072e0cdff42747ca9949f59c49ce901a082c75d2370fd138c1a8c7d03dcb::universe::Item>(&v9),
            key    : v8.key,
            serial : v8.made,
            total  : v8.total,
            sender : 0x2::tx_context::sender(arg2),
        };
        0x2::event::emit<Swapped>(v10);
        v9
    }

    public fun has_recipe(arg0: &Swap, arg1: u16) : bool {
        0x2::table::contains<u16, Recipe>(&arg0.recipes, arg1)
    }

    public fun is_open(arg0: &Swap) : bool {
        arg0.open
    }

    public fun leaf(arg0: 0x2::object::ID, arg1: u16, arg2: u64) : vector<u8> {
        let v0 = Leaf{
            prefix : 2,
            piece  : arg0,
            part   : arg1,
            wear   : arg2,
        };
        let v1 = 0x2::bcs::to_bytes<Leaf>(&v0);
        0x2::hash::blake2b256(&v1)
    }

    public fun made(arg0: &Swap, arg1: u16) : u64 {
        0x2::table::borrow<u16, Recipe>(&arg0.recipes, arg1).made
    }

    public fun migrate(arg0: &mut Swap, arg1: &0x6cbac9da77c7eef3579c3db8d720f82fb582215c022e224421bd7da8b658908::vault::AdminCap) {
        assert!(arg0.version < 1, 13835340565346123779);
        arg0.version = 1;
    }

    fun numbered(arg0: 0x1::string::String, arg1: u64, arg2: u64) : 0x1::string::String {
        0x1::string::append(&mut arg0, 0x1::string::utf8(b" #"));
        0x1::string::append(&mut arg0, 0x1::u64::to_string(arg1));
        0x1::string::append(&mut arg0, 0x1::string::utf8(b"/"));
        0x1::string::append(&mut arg0, 0x1::u64::to_string(arg2));
        arg0
    }

    public fun parts(arg0: &Swap, arg1: u16) : vector<u16> {
        0x2::table::borrow<u16, Recipe>(&arg0.recipes, arg1).parts
    }

    public fun remove_recipe(arg0: &mut Swap, arg1: &0x6cbac9da77c7eef3579c3db8d720f82fb582215c022e224421bd7da8b658908::vault::AdminCap, arg2: u16) {
        assert_changeable(arg0);
        assert!(0x2::table::contains<u16, Recipe>(&arg0.recipes, arg2), 13836747880100790285);
        take_unmade(arg0, arg2);
        let v0 = RecipeRemoved{
            swap   : 0x2::object::uid_to_inner(&arg0.id),
            recipe : arg2,
        };
        0x2::event::emit<RecipeRemoved>(v0);
    }

    public fun root(arg0: &Swap) : vector<u8> {
        arg0.root
    }

    public fun set_open(arg0: &mut Swap, arg1: &0x6cbac9da77c7eef3579c3db8d720f82fb582215c022e224421bd7da8b658908::vault::AdminCap, arg2: bool) {
        assert_version(arg0);
        if (arg2) {
            assert!(0x1::vector::length<u8>(&arg0.root) == 32 && !0x2::table::is_empty<u16, Recipe>(&arg0.recipes), 13836466439483686923);
        };
        arg0.open = arg2;
    }

    public fun set_recipe(arg0: &mut Swap, arg1: &0x6cbac9da77c7eef3579c3db8d720f82fb582215c022e224421bd7da8b658908::vault::AdminCap, arg2: u16, arg3: vector<u16>, arg4: 0x1::string::String, arg5: 0x1::string::String, arg6: 0x1::string::String, arg7: 0x1::string::String, arg8: 0x1::string::String, arg9: 0x1::string::String, arg10: 0x1::string::String, arg11: 0x1::string::String, arg12: u64) {
        assert_changeable(arg0);
        let v0 = 0x1::vector::length<u16>(&arg3);
        let v1 = if (v0 > 0) {
            if (v0 <= 16) {
                arg12 > 0
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 13837029239113515023);
        let v2 = 0;
        /* label 8 */
        while (v2 < v0) {
            let v3 = &arg3;
            let v4 = 0;
            let v5;
            while (v4 < 0x1::vector::length<u16>(v3)) {
                if (*0x1::vector::borrow<u16>(v3, v4) == *0x1::vector::borrow<u16>(&arg3, v2)) {
                    v5 = 0x1::option::some<u64>(v4);
                    /* label 15 */
                    assert!(v5 == 0x1::option::some<u64>(v2), 13837029243408482319);
                    v2 = v2 + 1;
                    /* goto 8 */
                    continue
                };
                v4 = v4 + 1;
            };
            v5 = 0x1::option::none<u64>();
            /* goto 15 */
        };
        if (0x2::table::contains<u16, Recipe>(&arg0.recipes, arg2)) {
            take_unmade(arg0, arg2);
        };
        let v6 = Recipe{
            parts       : arg3,
            name        : arg4,
            kind        : arg5,
            design      : arg6,
            colourway   : arg7,
            rarity      : arg8,
            edition     : arg9,
            description : arg10,
            key         : arg11,
            total       : arg12,
            made        : 0,
        };
        0x2::table::add<u16, Recipe>(&mut arg0.recipes, arg2, v6);
        let v7 = RecipeSet{
            swap   : 0x2::object::uid_to_inner(&arg0.id),
            recipe : arg2,
            parts  : arg3,
            key    : arg11,
            total  : arg12,
        };
        0x2::event::emit<RecipeSet>(v7);
    }

    public fun set_root(arg0: &mut Swap, arg1: &0x6cbac9da77c7eef3579c3db8d720f82fb582215c022e224421bd7da8b658908::vault::AdminCap, arg2: vector<u8>) {
        assert_changeable(arg0);
        assert!(0x1::vector::length<u8>(&arg2) == 32, 13836184711103774729);
        arg0.root = arg2;
        let v0 = SwapRootSet{
            swap : 0x2::object::uid_to_inner(&arg0.id),
            root : arg2,
        };
        0x2::event::emit<SwapRootSet>(v0);
    }

    public fun setup<T0>(arg0: &0x6cbac9da77c7eef3579c3db8d720f82fb582215c022e224421bd7da8b658908::vault::Vault<T0>, arg1: &0x6cbac9da77c7eef3579c3db8d720f82fb582215c022e224421bd7da8b658908::vault::AdminCap, arg2: &0xd14f072e0cdff42747ca9949f59c49ce901a082c75d2370fd138c1a8c7d03dcb::universe::AdminCap, arg3: &mut 0x2::tx_context::TxContext) {
        let v0 = Swap{
            id      : 0x2::object::new(arg3),
            version : 1,
            open    : false,
            vault   : 0x2::object::id<0x6cbac9da77c7eef3579c3db8d720f82fb582215c022e224421bd7da8b658908::vault::Vault<T0>>(arg0),
            root    : b"",
            recipes : 0x2::table::new<u16, Recipe>(arg3),
            cap     : 0xd14f072e0cdff42747ca9949f59c49ce901a082c75d2370fd138c1a8c7d03dcb::universe::new_reissue_cap(arg2),
        };
        0x2::transfer::share_object<Swap>(v0);
    }

    public fun start(arg0: &Swap, arg1: u16) : Ticket {
        assert_version(arg0);
        assert!(arg0.open, 13835622121927344133);
        assert!(0x2::table::contains<u16, Recipe>(&arg0.recipes, arg1), 13836748026129678349);
        let v0 = 0x2::table::borrow<u16, Recipe>(&arg0.recipes, arg1);
        assert!(v0.made < v0.total, 13838999834534346781);
        Ticket{
            swap    : 0x2::object::uid_to_inner(&arg0.id),
            recipe  : arg1,
            lead    : *0x1::vector::borrow<u16>(&v0.parts, 0),
            missing : v0.parts,
            wear    : 0,
            pieces  : 0x1::vector::empty<0x2::object::ID>(),
        }
    }

    fun take_unmade(arg0: &mut Swap, arg1: u16) {
        let v0 = 0x2::table::remove<u16, Recipe>(&mut arg0.recipes, arg1);
        assert!(v0.made == 0, 13837311482889502737);
    }

    public fun total(arg0: &Swap, arg1: u16) : u64 {
        0x2::table::borrow<u16, Recipe>(&arg0.recipes, arg1).total
    }

    public fun vault_id(arg0: &Swap) : 0x2::object::ID {
        arg0.vault
    }

    public fun version(arg0: &Swap) : u64 {
        arg0.version
    }

    // decompiled from Move bytecode v7
}

