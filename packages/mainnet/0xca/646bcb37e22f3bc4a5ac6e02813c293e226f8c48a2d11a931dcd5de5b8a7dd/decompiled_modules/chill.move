module 0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::chill {
    struct Level has copy, drop, store {
        walls: u64,
        start: u8,
        exit: u8,
        par: u8,
    }

    struct LevelBook has key {
        id: 0x2::object::UID,
        levels: vector<Level>,
    }

    struct Session has key {
        id: 0x2::object::UID,
        player: address,
        boards: vector<u64>,
        block: 0x1::option::Option<0x2::object::ID>,
        started_at: u64,
    }

    struct ChillProof has drop {
        player: address,
        block: 0x1::option::Option<0x2::object::ID>,
        started_at: u64,
    }

    struct SessionStarted has copy, drop {
        session: 0x2::object::ID,
        player: address,
        boards: vector<u64>,
        block: 0x1::option::Option<0x2::object::ID>,
    }

    struct SessionFinished has copy, drop {
        session: 0x2::object::ID,
        player: address,
        block: 0x1::option::Option<0x2::object::ID>,
        moves: u64,
        par: u64,
        took_ms: u64,
    }

    public fun abandon(arg0: Session) {
        let Session {
            id         : v0,
            player     : _,
            boards     : _,
            block      : _,
            started_at : _,
        } = arg0;
        0x2::object::delete(v0);
    }

    public fun add_level(arg0: &0xca646bcb37e22f3bc4a5ac6e02813c293e226f8c48a2d11a931dcd5de5b8a7dd::registry::AdminCap, arg1: &mut LevelBook, arg2: u64, arg3: u8, arg4: u8, arg5: vector<u8>) {
        let v0 = if (arg3 < 64) {
            if (arg4 < 64) {
                arg3 != arg4
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 13906834586660831242);
        assert!(!is_wall(arg2, arg3) && !is_wall(arg2, arg4), 13906834590955798538);
        let v1 = Level{
            walls : arg2,
            start : arg3,
            exit  : arg4,
            par   : (0x1::vector::length<u8>(&arg5) as u8),
        };
        assert!(solves(&v1, &arg5), 13906834599545733130);
        0x1::vector::push_back<Level>(&mut arg1.levels, v1);
    }

    public fun block(arg0: &ChillProof) : 0x1::option::Option<0x2::object::ID> {
        arg0.block
    }

    public fun boards(arg0: &Session) : vector<u64> {
        arg0.boards
    }

    public fun finish(arg0: Session, arg1: &LevelBook, arg2: vector<vector<u8>>, arg3: &0x2::clock::Clock) : ChillProof {
        let v0 = 0x2::clock::timestamp_ms(arg3) - arg0.started_at;
        assert!(v0 >= 60000, 13906834792819916820);
        assert!(0x1::vector::length<vector<u8>>(&arg2) == 0x1::vector::length<u64>(&arg0.boards), 13906834797114621968);
        let v1 = 0;
        let v2 = 0;
        let v3 = 0;
        while (v3 < 0x1::vector::length<u64>(&arg0.boards)) {
            let v4 = 0x1::vector::borrow<Level>(&arg1.levels, *0x1::vector::borrow<u64>(&arg0.boards, v3));
            assert!(solves(v4, 0x1::vector::borrow<vector<u8>>(&arg2, v3)), 13906834818589589522);
            v1 = v1 + 0x1::vector::length<u8>(0x1::vector::borrow<vector<u8>>(&arg2, v3));
            v2 = v2 + (v4.par as u64);
            v3 = v3 + 1;
        };
        let Session {
            id         : v5,
            player     : v6,
            boards     : _,
            block      : v8,
            started_at : v9,
        } = arg0;
        let v10 = v5;
        let v11 = SessionFinished{
            session : 0x2::object::uid_to_inner(&v10),
            player  : v6,
            block   : v8,
            moves   : v1,
            par     : v2,
            took_ms : v0,
        };
        0x2::event::emit<SessionFinished>(v11);
        0x2::object::delete(v10);
        ChillProof{
            player     : v6,
            block      : v8,
            started_at : v9,
        }
    }

    public fun game_began_at(arg0: &ChillProof) : u64 {
        arg0.started_at
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = LevelBook{
            id     : 0x2::object::new(arg0),
            levels : 0x1::vector::empty<Level>(),
        };
        0x2::transfer::share_object<LevelBook>(v0);
    }

    fun is_wall(arg0: u64, arg1: u8) : bool {
        arg0 >> arg1 & 1 == 1
    }

    public fun player(arg0: &ChillProof) : address {
        arg0.player
    }

    public fun size(arg0: &LevelBook) : u64 {
        0x1::vector::length<Level>(&arg0.levels)
    }

    public fun slide(arg0: u64, arg1: u8, arg2: u8) : u8 {
        assert!(arg2 <= 3, 13906834925963378700);
        let v0 = arg1;
        loop {
            let v1 = v0 / 8;
            let v2 = v0 % 8;
            let v3 = if (arg2 == 0 && v1 == 0) {
                true
            } else if (arg2 == 1 && v2 == 8 - 1) {
                true
            } else if (arg2 == 2 && v1 == 8 - 1) {
                true
            } else {
                arg2 == 3 && v2 == 0
            };
            if (v3) {
                return v0
            };
            let v4 = if (arg2 == 0) {
                v0 - 8
            } else if (arg2 == 1) {
                v0 + 1
            } else if (arg2 == 2) {
                v0 + 8
            } else {
                v0 - 1
            };
            if (is_wall(arg0, v4)) {
                break
            };
            v0 = v4;
        };
        arg1
    }

    public fun solves(arg0: &Level, arg1: &vector<u8>) : bool {
        if (0x1::vector::is_empty<u8>(arg1) || 0x1::vector::length<u8>(arg1) > 64) {
            return false
        };
        let v0 = arg0.start;
        let v1 = 0;
        while (v1 < 0x1::vector::length<u8>(arg1)) {
            v0 = slide(arg0.walls, v0, *0x1::vector::borrow<u8>(arg1, v1));
            v1 = v1 + 1;
        };
        v0 == arg0.exit
    }

    entry fun start(arg0: &LevelBook, arg1: 0x1::option::Option<0x2::object::ID>, arg2: &0x2::random::Random, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x1::vector::length<Level>(&arg0.levels);
        assert!(v0 >= 3, 13906834659675537422);
        let v1 = 0x2::random::new_generator(arg2, arg4);
        let v2 = vector[];
        let v3 = 0;
        while (v3 < v0) {
            0x1::vector::push_back<u64>(&mut v2, v3);
            v3 = v3 + 1;
        };
        let v4 = vector[];
        let v5 = 0;
        while (v5 < 3) {
            0x1::vector::push_back<u64>(&mut v4, 0x1::vector::swap_remove<u64>(&mut v2, 0x2::random::generate_u64_in_range(&mut v1, 0, 0x1::vector::length<u64>(&v2) - 1)));
            v5 = v5 + 1;
        };
        let v6 = Session{
            id         : 0x2::object::new(arg4),
            player     : 0x2::tx_context::sender(arg4),
            boards     : v4,
            block      : arg1,
            started_at : 0x2::clock::timestamp_ms(arg3),
        };
        let v7 = SessionStarted{
            session : 0x2::object::id<Session>(&v6),
            player  : v6.player,
            boards  : v6.boards,
            block   : arg1,
        };
        0x2::event::emit<SessionStarted>(v7);
        0x2::transfer::transfer<Session>(v6, 0x2::tx_context::sender(arg4));
    }

    public fun started_at(arg0: &Session) : u64 {
        arg0.started_at
    }

    // decompiled from Move bytecode v7
}

