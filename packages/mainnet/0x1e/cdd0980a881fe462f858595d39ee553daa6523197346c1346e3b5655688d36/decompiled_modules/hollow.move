module 0x1ecdd0980a881fe462f858595d39ee553daa6523197346c1346e3b5655688d36::hollow {
    struct Vault has key {
        id: 0x2::object::UID,
        backing: 0x2::balance::Balance<0x2::sui::SUI>,
        bonus: 0x2::balance::Balance<0x2::sui::SUI>,
        minted: u64,
        opened: u64,
        replays: u64,
        solos: u64,
        pairs: u64,
        waiting: u64,
        awarded: u64,
    }

    struct Box has key {
        id: 0x2::object::UID,
        number: u64,
        stage: u8,
        title: 0x1::string::String,
        path: u8,
        seed: u64,
        round: u64,
        depth: u64,
        steps: u64,
        marks: u16,
        trail: vector<u8>,
        socket: 0x1::option::Option<0x2::object::ID>,
        attuned: u8,
        traded: bool,
        key_id: 0x1::option::Option<0x2::object::ID>,
        signal: 0x1::option::Option<0x2::object::ID>,
        partner: 0x1::option::Option<0x2::object::ID>,
        partner_path: u8,
        earned: u64,
        claimed: u64,
        prize: 0x2::balance::Balance<0x2::sui::SUI>,
    }

    struct Key has store, key {
        id: 0x2::object::UID,
        path: u8,
        turns: u64,
    }

    struct Signal has key {
        id: 0x2::object::UID,
        host: 0x2::object::ID,
        sender: address,
        number: u64,
        path: u8,
        partner: 0x1::option::Option<0x2::object::ID>,
        partner_path: u8,
        prize: 0x2::balance::Balance<0x2::sui::SUI>,
    }

    struct Minted has copy, drop {
        box_id: 0x2::object::ID,
        number: u64,
        owner: address,
    }

    struct Solved has copy, drop {
        box_id: 0x2::object::ID,
        path: u8,
        step: u64,
    }

    struct Paired has copy, drop {
        first: 0x2::object::ID,
        second: 0x2::object::ID,
        each: u64,
    }

    struct Claimed has copy, drop {
        box_id: 0x2::object::ID,
        amount: u64,
        owner: address,
    }

    public fun answer(arg0: &mut Vault, arg1: &mut Box, arg2: &mut Signal, arg3: &0x2::tx_context::TxContext) {
        assert!(arg1.stage == 2, 2);
        assert!(0x1::option::is_none<0x2::object::ID>(&arg2.partner), 5);
        assert!(0x2::tx_context::sender(arg3) != arg2.sender, 6);
        assert!(arg1.path != arg2.path, 7);
        unlist(arg0, arg2);
        let v0 = 0x1::u64::min(0x2::balance::value<0x2::sui::SUI>(&arg0.bonus) / 8, 5000000);
        let v1 = 30000000 + v0;
        arg0.pairs = arg0.pairs + 1;
        arg0.awarded = arg0.awarded + 2 * v1;
        arg2.partner = 0x1::option::some<0x2::object::ID>(0x2::object::id<Box>(arg1));
        arg2.partner_path = arg1.path;
        let v2 = pair_share(arg0, v0);
        0x2::balance::join<0x2::sui::SUI>(&mut arg2.prize, v2);
        award(arg1, pair_share(arg0, v0), 0x1::option::some<0x2::object::ID>(arg2.host), arg2.path);
        let v3 = Paired{
            first  : arg2.host,
            second : 0x2::object::id<Box>(arg1),
            each   : v1,
        };
        0x2::event::emit<Paired>(v3);
    }

    fun assert_host(arg0: &Box, arg1: &Signal) {
        assert!(arg0.stage == 3, 2);
        assert!(arg0.signal == 0x1::option::some<0x2::object::ID>(0x2::object::id<Signal>(arg1)) && arg1.host == 0x2::object::id<Box>(arg0), 4);
    }

    fun award(arg0: &mut Box, arg1: 0x2::balance::Balance<0x2::sui::SUI>, arg2: 0x1::option::Option<0x2::object::ID>, arg3: u8) {
        let v0 = 0x2::dynamic_object_field::borrow_mut<vector<u8>, Key>(&mut arg0.id, b"key");
        v0.turns = v0.turns + 1;
        arg0.earned = arg0.earned + 0x2::balance::value<0x2::sui::SUI>(&arg1);
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.prize, arg1);
        arg0.partner = arg2;
        arg0.partner_path = arg3;
        arg0.stage = 4;
        arg0.title = 0x1::string::utf8(b"Revealed");
    }

    public fun cancel(arg0: &mut Vault, arg1: &mut Box, arg2: Signal) {
        assert_host(arg1, &arg2);
        assert!(0x1::option::is_none<0x2::object::ID>(&arg2.partner), 5);
        unlist(arg0, &arg2);
        let Signal {
            id           : v0,
            host         : _,
            sender       : _,
            number       : _,
            path         : _,
            partner      : _,
            partner_path : _,
            prize        : v7,
        } = arg2;
        0x2::object::delete(v0);
        0x2::balance::destroy_zero<0x2::sui::SUI>(v7);
        arg1.signal = 0x1::option::none<0x2::object::ID>();
        arg1.stage = 2;
        arg1.title = 0x1ecdd0980a881fe462f858595d39ee553daa6523197346c1346e3b5655688d36::riddles::title(arg1.path);
    }

    public fun claim(arg0: &mut Box, arg1: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.stage == 4, 2);
        arg0.stage = 5;
        let v0 = 0x2::balance::value<0x2::sui::SUI>(&arg0.prize);
        arg0.claimed = arg0.claimed + v0;
        let v1 = if (0x1::option::is_some<0x2::object::ID>(&arg0.partner)) {
            b"Confluence"
        } else {
            b"Solitude"
        };
        arg0.title = 0x1::string::utf8(v1);
        let v2 = Claimed{
            box_id : 0x2::object::id<Box>(arg0),
            amount : v0,
            owner  : 0x2::tx_context::sender(arg1),
        };
        0x2::event::emit<Claimed>(v2);
        0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::withdraw_all<0x2::sui::SUI>(&mut arg0.prize), arg1), 0x2::tx_context::sender(arg1));
    }

    public fun claim_signal(arg0: &mut Box, arg1: Signal, arg2: &mut 0x2::tx_context::TxContext) {
        assert_host(arg0, &arg1);
        assert!(0x1::option::is_some<0x2::object::ID>(&arg1.partner), 8);
        let Signal {
            id           : v0,
            host         : _,
            sender       : _,
            number       : _,
            path         : _,
            partner      : v5,
            partner_path : v6,
            prize        : v7,
        } = arg1;
        0x2::object::delete(v0);
        arg0.signal = 0x1::option::none<0x2::object::ID>();
        award(arg0, v7, v5, v6);
        claim(arg0, arg2);
    }

    public fun forge(arg0: &mut 0x1ecdd0980a881fe462f858595d39ee553daa6523197346c1346e3b5655688d36::relics::Forge, arg1: &Box, arg2: 0x2::coin::Coin<0x1ecdd0980a881fe462f858595d39ee553daa6523197346c1346e3b5655688d36::relics::GLEAM>, arg3: &mut 0x2::tx_context::TxContext) : 0x1ecdd0980a881fe462f858595d39ee553daa6523197346c1346e3b5655688d36::relics::Relic {
        assert!(arg1.path != 0, 2);
        0x1ecdd0980a881fe462f858595d39ee553daa6523197346c1346e3b5655688d36::relics::craft(arg0, 0x2::object::id<Box>(arg1), arg1.path, 0x1ecdd0980a881fe462f858595d39ee553daa6523197346c1346e3b5655688d36::riddles::title(arg1.path), arg2, arg3)
    }

    public fun gift(arg0: Box, arg1: address) {
        assert!(arg0.stage == 5, 2);
        0x2::transfer::transfer<Box>(arg0, arg1);
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = Vault{
            id      : 0x2::object::new(arg0),
            backing : 0x2::balance::zero<0x2::sui::SUI>(),
            bonus   : 0x2::balance::zero<0x2::sui::SUI>(),
            minted  : 0,
            opened  : 0,
            replays : 0,
            solos   : 0,
            pairs   : 0,
            waiting : 0,
            awarded : 0,
        };
        0x2::transfer::share_object<Vault>(v0);
    }

    public fun invite(arg0: &mut Vault, arg1: &mut Box, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(arg1.stage == 2, 2);
        let v0 = Signal{
            id           : 0x2::object::new(arg2),
            host         : 0x2::object::id<Box>(arg1),
            sender       : 0x2::tx_context::sender(arg2),
            number       : arg1.number,
            path         : arg1.path,
            partner      : 0x1::option::none<0x2::object::ID>(),
            partner_path : 0,
            prize        : 0x2::balance::zero<0x2::sui::SUI>(),
        };
        let v1 = 0x2::object::id<Signal>(&v0);
        0x2::dynamic_field::add<0x2::object::ID, u8>(&mut arg0.id, v1, arg1.path);
        arg0.waiting = arg0.waiting + 1;
        arg1.signal = 0x1::option::some<0x2::object::ID>(v1);
        arg1.stage = 3;
        arg1.title = 0x1::string::utf8(b"Calling");
        0x2::transfer::share_object<Signal>(v0);
    }

    public fun mint(arg0: &mut Vault, arg1: 0x2::coin::Coin<0x2::sui::SUI>, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::coin::value<0x2::sui::SUI>(&arg1) == 10000000, 1);
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.backing, 0x2::coin::into_balance<0x2::sui::SUI>(arg1));
        arg0.minted = arg0.minted + 1;
        let v0 = Box{
            id           : 0x2::object::new(arg2),
            number       : arg0.minted,
            stage        : 0,
            title        : 0x1::string::utf8(b"Sealed"),
            path         : 0,
            seed         : arg0.minted % 2147483647,
            round        : 1,
            depth        : 0,
            steps        : 0,
            marks        : 0,
            trail        : b"",
            socket       : 0x1::option::none<0x2::object::ID>(),
            attuned      : 0,
            traded       : false,
            key_id       : 0x1::option::none<0x2::object::ID>(),
            signal       : 0x1::option::none<0x2::object::ID>(),
            partner      : 0x1::option::none<0x2::object::ID>(),
            partner_path : 0,
            earned       : 0,
            claimed      : 0,
            prize        : 0x2::balance::zero<0x2::sui::SUI>(),
        };
        let v1 = Minted{
            box_id : 0x2::object::id<Box>(&v0),
            number : v0.number,
            owner  : 0x2::tx_context::sender(arg2),
        };
        0x2::event::emit<Minted>(v1);
        0x2::transfer::transfer<Box>(v0, 0x2::tx_context::sender(arg2));
    }

    fun pair_share(arg0: &mut Vault, arg1: u64) : 0x2::balance::Balance<0x2::sui::SUI> {
        let v0 = 0x2::balance::split<0x2::sui::SUI>(&mut arg0.backing, 30000000);
        0x2::balance::join<0x2::sui::SUI>(&mut v0, 0x2::balance::split<0x2::sui::SUI>(&mut arg0.bonus, arg1));
        v0
    }

    public fun register(arg0: &mut 0x2::display_registry::DisplayRegistry, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::display_registry::new<Box>(arg0, 0x1::internal::permit<Box>(), arg1);
        let v2 = v1;
        let v3 = v0;
        0x2::display_registry::set<Box>(&mut v3, &v2, 0x1::string::utf8(b"name"), 0x1::string::utf8(b"Hollow #{number} - {title}"));
        0x2::display_registry::set<Box>(&mut v3, &v2, 0x1::string::utf8(b"description"), 0x1::string::utf8(b"Journey {round}, room {depth}. Path {path}. Earned {earned} MIST. Claimed {claimed} MIST."));
        0x2::display_registry::set<Box>(&mut v3, &v2, 0x1::string::utf8(b"image_url"), 0x1ecdd0980a881fe462f858595d39ee553daa6523197346c1346e3b5655688d36::portrait::image());
        0x2::display_registry::set<Box>(&mut v3, &v2, 0x1::string::utf8(b"stage"), 0x1::string::utf8(b"{stage}"));
        0x2::display_registry::set<Box>(&mut v3, &v2, 0x1::string::utf8(b"path"), 0x1::string::utf8(b"{path}"));
        0x2::display_registry::set<Box>(&mut v3, &v2, 0x1::string::utf8(b"earned_mist"), 0x1::string::utf8(b"{earned}"));
        0x2::display_registry::set<Box>(&mut v3, &v2, 0x1::string::utf8(b"claimed_mist"), 0x1::string::utf8(b"{claimed}"));
        0x2::display_registry::set<Box>(&mut v3, &v2, 0x1::string::utf8(b"rooms_solved"), 0x1::string::utf8(b"{steps}"));
        0x2::display_registry::set<Box>(&mut v3, &v2, 0x1::string::utf8(b"inscribed_paths"), 0x1::string::utf8(b"{marks}"));
        0x2::display_registry::set<Box>(&mut v3, &v2, 0x1::string::utf8(b"relic"), 0x1::string::utf8(b"{attuned}"));
        0x2::display_registry::share<Box>(v3);
        0x2::transfer::public_freeze_object<0x2::display_registry::DisplayCap<Box>>(v2);
        let (v4, v5) = 0x2::display_registry::new<Key>(arg0, 0x1::internal::permit<Key>(), arg1);
        let v6 = v5;
        let v7 = v4;
        0x2::display_registry::set<Key>(&mut v7, &v6, 0x1::string::utf8(b"name"), 0x1::string::utf8(b"Hollow Key / {path}"));
        0x2::display_registry::set<Key>(&mut v7, &v6, 0x1::string::utf8(b"description"), 0x1::string::utf8(b"The key inside the box. Turned {turns} times."));
        0x2::display_registry::share<Key>(v7);
        0x2::transfer::public_freeze_object<0x2::display_registry::DisplayCap<Key>>(v6);
    }

    public fun replay(arg0: &mut Vault, arg1: &mut Box, arg2: 0x2::coin::Coin<0x2::sui::SUI>) {
        assert!(arg1.stage == 5, 2);
        assert!(0x2::coin::value<0x2::sui::SUI>(&arg2) == 30000000, 1);
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.backing, 0x2::coin::into_balance<0x2::sui::SUI>(arg2));
        arg0.replays = arg0.replays + 1;
        arg1.round = arg1.round + 1;
        arg1.depth = 0;
        arg1.stage = 1;
        arg1.path = 0;
        arg1.partner = 0x1::option::none<0x2::object::ID>();
        arg1.partner_path = 0;
        arg1.title = 0x1::string::utf8(b"Unsealed");
        0x2::dynamic_object_field::borrow_mut<vector<u8>, Key>(&mut arg1.id, b"key").path = 0;
    }

    public fun socket(arg0: &mut Box, arg1: 0x1ecdd0980a881fe462f858595d39ee553daa6523197346c1346e3b5655688d36::relics::Relic) {
        assert!(0x1::option::is_none<0x2::object::ID>(&arg0.socket), 10);
        arg0.attuned = 0x1ecdd0980a881fe462f858595d39ee553daa6523197346c1346e3b5655688d36::relics::path(&arg1);
        arg0.traded = 0x1ecdd0980a881fe462f858595d39ee553daa6523197346c1346e3b5655688d36::relics::exchanged(&arg1);
        arg0.socket = 0x1::option::some<0x2::object::ID>(0x2::object::id<0x1ecdd0980a881fe462f858595d39ee553daa6523197346c1346e3b5655688d36::relics::Relic>(&arg1));
        0x2::dynamic_object_field::add<vector<u8>, 0x1ecdd0980a881fe462f858595d39ee553daa6523197346c1346e3b5655688d36::relics::Relic>(&mut arg0.id, b"relic", arg1);
    }

    public fun solo(arg0: &mut Vault, arg1: &mut Box) {
        assert!(arg1.stage == 2, 2);
        arg0.solos = arg0.solos + 1;
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.bonus, 0x2::balance::split<0x2::sui::SUI>(&mut arg0.backing, 30000000 - 20000000));
        arg0.awarded = arg0.awarded + 20000000;
        award(arg1, 0x2::balance::split<0x2::sui::SUI>(&mut arg0.backing, 20000000), 0x1::option::none<0x2::object::ID>(), 0);
    }

    public fun solve(arg0: &mut 0x1ecdd0980a881fe462f858595d39ee553daa6523197346c1346e3b5655688d36::relics::Forge, arg1: &mut Box, arg2: u64, arg3: u8, arg4: vector<u8>, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(arg1.stage == 1 || arg1.stage == 2, 2);
        assert!(arg2 == arg1.steps, 11);
        assert!(0x1ecdd0980a881fe462f858595d39ee553daa6523197346c1346e3b5655688d36::riddles::offered(arg1.seed, arg1.depth, arg1.attuned, arg1.traded, arg1.marks, arg3), 9);
        assert!(0x1ecdd0980a881fe462f858595d39ee553daa6523197346c1346e3b5655688d36::riddles::accepts(arg1.seed, arg3, &arg4), 3);
        let v0 = 0x2::dynamic_object_field::borrow_mut<vector<u8>, Key>(&mut arg1.id, b"key");
        v0.path = arg3;
        v0.turns = v0.turns + 1;
        arg1.path = arg3;
        arg1.steps = arg1.steps + 1;
        arg1.depth = arg1.depth + 1;
        arg1.seed = 0x1ecdd0980a881fe462f858595d39ee553daa6523197346c1346e3b5655688d36::riddles::next(arg1.seed, arg3, arg1.steps);
        arg1.marks = arg1.marks | 1 << arg3 - 1;
        if (0x1::vector::length<u8>(&arg1.trail) == 24) {
            0x1::vector::remove<u8>(&mut arg1.trail, 0);
        };
        0x1::vector::push_back<u8>(&mut arg1.trail, arg3);
        arg1.stage = 2;
        arg1.title = 0x1ecdd0980a881fe462f858595d39ee553daa6523197346c1346e3b5655688d36::riddles::title(arg3);
        0x1ecdd0980a881fe462f858595d39ee553daa6523197346c1346e3b5655688d36::relics::reward(arg0, arg5);
        let v1 = Solved{
            box_id : 0x2::object::id<Box>(arg1),
            path   : arg3,
            step   : arg1.steps,
        };
        0x2::event::emit<Solved>(v1);
    }

    fun unlist(arg0: &mut Vault, arg1: &Signal) {
        0x2::dynamic_field::remove<0x2::object::ID, u8>(&mut arg0.id, 0x2::object::id<Signal>(arg1));
        arg0.waiting = arg0.waiting - 1;
    }

    public fun unlock(arg0: &mut Vault, arg1: &mut Box, arg2: 0x2::coin::Coin<0x2::sui::SUI>, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(arg1.stage == 0, 2);
        assert!(0x2::coin::value<0x2::sui::SUI>(&arg2) == 20000000, 1);
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.backing, 0x2::coin::into_balance<0x2::sui::SUI>(arg2));
        arg0.opened = arg0.opened + 1;
        let v0 = Key{
            id    : 0x2::object::new(arg3),
            path  : 0,
            turns : 0,
        };
        arg1.key_id = 0x1::option::some<0x2::object::ID>(0x2::object::id<Key>(&v0));
        0x2::dynamic_object_field::add<vector<u8>, Key>(&mut arg1.id, b"key", v0);
        arg1.stage = 1;
        arg1.title = 0x1::string::utf8(b"Unsealed");
    }

    public fun unsocket(arg0: &mut Box) : 0x1ecdd0980a881fe462f858595d39ee553daa6523197346c1346e3b5655688d36::relics::Relic {
        assert!(0x1::option::is_some<0x2::object::ID>(&arg0.socket), 10);
        arg0.attuned = 0;
        arg0.traded = false;
        arg0.socket = 0x1::option::none<0x2::object::ID>();
        0x2::dynamic_object_field::remove<vector<u8>, 0x1ecdd0980a881fe462f858595d39ee553daa6523197346c1346e3b5655688d36::relics::Relic>(&mut arg0.id, b"relic")
    }

    // decompiled from Move bytecode v7
}

