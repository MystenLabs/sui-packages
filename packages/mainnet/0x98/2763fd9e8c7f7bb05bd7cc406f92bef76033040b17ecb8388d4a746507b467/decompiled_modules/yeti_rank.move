module 0x982763fd9e8c7f7bb05bd7cc406f92bef76033040b17ecb8388d4a746507b467::yeti_rank {
    struct AdminCap has store, key {
        id: 0x2::object::UID,
    }

    struct YetiRanks has key {
        id: 0x2::object::UID,
        recorder: address,
        yetis: 0x2::table::Table<0x2::object::ID, Yeti>,
        count: u64,
    }

    struct Yeti has copy, drop, store {
        meters: u64,
        runs: u64,
        long_runs: u64,
        best: u64,
        near_misses: u64,
        stardust: u64,
        horns: u64,
        cards: u64,
        days: u64,
        points: u64,
        rank: u8,
    }

    struct Recorded has copy, drop {
        yeti: 0x2::object::ID,
        points: u64,
        rank: u8,
    }

    struct RankUp has copy, drop {
        yeti: 0x2::object::ID,
        from: u8,
        to: u8,
        points: u64,
    }

    public fun count(arg0: &YetiRanks) : u64 {
        arg0.count
    }

    public fun has(arg0: &YetiRanks, arg1: 0x2::object::ID) : bool {
        0x2::table::contains<0x2::object::ID, Yeti>(&arg0.yetis, arg1)
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = YetiRanks{
            id       : 0x2::object::new(arg0),
            recorder : 0x2::tx_context::sender(arg0),
            yetis    : 0x2::table::new<0x2::object::ID, Yeti>(arg0),
            count    : 0,
        };
        0x2::transfer::share_object<YetiRanks>(v0);
        let v1 = AdminCap{id: 0x2::object::new(arg0)};
        0x2::transfer::public_transfer<AdminCap>(v1, 0x2::tx_context::sender(arg0));
    }

    public fun meters_of(arg0: &YetiRanks, arg1: 0x2::object::ID) : u64 {
        if (0x2::table::contains<0x2::object::ID, Yeti>(&arg0.yetis, arg1)) {
            0x2::table::borrow<0x2::object::ID, Yeti>(&arg0.yetis, arg1).meters
        } else {
            0
        }
    }

    public fun points_for(arg0: u64, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64) : u64 {
        arg0 / 10 + arg3 * 5 + arg4 / 5 + arg5 * 20 + arg6 * 10 + arg1 * 20 + arg7 * 50 + arg2 / 10
    }

    public fun points_of(arg0: &YetiRanks, arg1: 0x2::object::ID) : u64 {
        if (0x2::table::contains<0x2::object::ID, Yeti>(&arg0.yetis, arg1)) {
            0x2::table::borrow<0x2::object::ID, Yeti>(&arg0.yetis, arg1).points
        } else {
            0
        }
    }

    public fun rank_for(arg0: u64) : u8 {
        let v0 = vector[0, 150, 190, 250, 310, 400, 520, 660, 840, 1100, 1400, 1750, 2250, 2900, 3700, 4750, 6100, 7800, 9950, 13000, 16500, 21000, 27000, 34500, 44000, 56000, 72000, 92000, 120000, 150000, 195000, 245000, 315000, 405000, 520000];
        let v1 = 0;
        let v2 = 0;
        while (v2 < 0x1::vector::length<u64>(&v0)) {
            if (arg0 >= *0x1::vector::borrow<u64>(&v0, v2)) {
                v1 = (v2 as u8);
            };
            v2 = v2 + 1;
        };
        v1
    }

    public fun rank_name(arg0: u8) : 0x1::string::String {
        let v0 = vector[b"Stowaway", b"Space Cadet", b"Launch Rookie", b"Stardust Collector", b"Asteroid Chaser", b"Rock Dodger", b"Speed Booster", b"Comet Rider", b"Near-Miss Ninja", b"Warp Jumper", b"Magnet Master", b"Nebula Runner", b"Meteor Chaser", b"Shield Bearer", b"Horn Hunter", b"Nova Blaster", b"Orbit Breaker", b"Slow-Mo Sage", b"Radar Ace", b"Void Walker", b"Star Surfer", b"Belt Breaker", b"Galactic Drifter", b"Deep Space Diver", b"Milky Way Cruiser", b"Warp Master", b"Supernova", b"Pulsar", b"Quasar", b"Black Hole Rider", b"Cosmic Titan", b"Frost Legend", b"Yeti Commander", b"Galactic Legend", b"Mystic Yeti God"];
        0x1::string::utf8(*0x1::vector::borrow<vector<u8>>(&v0, 0x1::u64::min((arg0 as u64), 34)))
    }

    public fun rank_of(arg0: &YetiRanks, arg1: 0x2::object::ID) : u8 {
        if (0x2::table::contains<0x2::object::ID, Yeti>(&arg0.yetis, arg1)) {
            0x2::table::borrow<0x2::object::ID, Yeti>(&arg0.yetis, arg1).rank
        } else {
            0
        }
    }

    public fun record(arg0: &mut YetiRanks, arg1: 0x2::object::ID, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: u64, arg10: u64, arg11: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg11) == arg0.recorder, 1);
        let v0 = points_for(arg2, arg4, arg5, arg6, arg7, arg8, arg9, arg10);
        let v1 = rank_for(v0);
        let v2 = Yeti{
            meters      : arg2,
            runs        : arg3,
            long_runs   : arg4,
            best        : arg5,
            near_misses : arg6,
            stardust    : arg7,
            horns       : arg8,
            cards       : arg9,
            days        : arg10,
            points      : v0,
            rank        : v1,
        };
        let v3 = 0;
        if (0x2::table::contains<0x2::object::ID, Yeti>(&arg0.yetis, arg1)) {
            let v4 = 0x2::table::borrow_mut<0x2::object::ID, Yeti>(&mut arg0.yetis, arg1);
            let v5 = if (arg2 >= v4.meters) {
                if (arg3 >= v4.runs) {
                    if (arg4 >= v4.long_runs) {
                        if (arg5 >= v4.best) {
                            if (arg6 >= v4.near_misses) {
                                if (arg7 >= v4.stardust) {
                                    if (arg8 >= v4.horns) {
                                        if (arg9 >= v4.cards) {
                                            arg10 >= v4.days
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
            assert!(v5, 2);
            v3 = v4.rank;
            *v4 = v2;
        } else {
            0x2::table::add<0x2::object::ID, Yeti>(&mut arg0.yetis, arg1, v2);
            arg0.count = arg0.count + 1;
        };
        if (v1 > v3) {
            let v6 = RankUp{
                yeti   : arg1,
                from   : v3,
                to     : v1,
                points : v0,
            };
            0x2::event::emit<RankUp>(v6);
        };
        let v7 = Recorded{
            yeti   : arg1,
            points : v0,
            rank   : v1,
        };
        0x2::event::emit<Recorded>(v7);
    }

    public fun recorder(arg0: &YetiRanks) : address {
        arg0.recorder
    }

    public fun set_recorder(arg0: &AdminCap, arg1: &mut YetiRanks, arg2: address) {
        arg1.recorder = arg2;
    }

    public fun stats_of(arg0: &YetiRanks, arg1: 0x2::object::ID) : (u64, u64, u64, u64, u64, u64, u64, u64, u64) {
        if (!0x2::table::contains<0x2::object::ID, Yeti>(&arg0.yetis, arg1)) {
            return (0, 0, 0, 0, 0, 0, 0, 0, 0)
        };
        let v0 = 0x2::table::borrow<0x2::object::ID, Yeti>(&arg0.yetis, arg1);
        (v0.meters, v0.runs, v0.long_runs, v0.best, v0.near_misses, v0.stardust, v0.horns, v0.cards, v0.days)
    }

    // decompiled from Move bytecode v7
}

