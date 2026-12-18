module 0xc92c446786a4fc701b4ceba594a6138b0886cf21737e804f861252158be5670::streak {
    struct Streak has key {
        id: 0x2::object::UID,
        owner: address,
        last_day: u64,
        streak_days: u64,
        total_points: u64,
        today_mask: u8,
    }

    struct MissionDone has copy, drop {
        owner: address,
        mission: u8,
        day: u64,
        streak_days: u64,
        total_points: u64,
    }

    fun apply_mission(arg0: &mut Streak, arg1: u8, arg2: u64, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg4) == arg0.owner, 1);
        let v0 = 0x2::clock::timestamp_ms(arg3) / 86400000;
        let v1 = 1 << arg1;
        if (arg0.streak_days == 0) {
            arg0.streak_days = 1;
            arg0.today_mask = v1;
            arg0.last_day = v0;
        } else if (v0 == arg0.last_day) {
            assert!(arg0.today_mask & v1 == 0, 0);
            arg0.today_mask = arg0.today_mask | v1;
        } else if (v0 == arg0.last_day + 1) {
            arg0.streak_days = arg0.streak_days + 1;
            arg0.today_mask = v1;
            arg0.last_day = v0;
        } else {
            assert!(v0 > arg0.last_day + 1, 2);
            arg0.streak_days = 1;
            arg0.today_mask = v1;
            arg0.last_day = v0;
        };
        arg0.total_points = arg0.total_points + arg2;
        let v2 = MissionDone{
            owner        : arg0.owner,
            mission      : arg1,
            day          : v0,
            streak_days  : arg0.streak_days,
            total_points : arg0.total_points,
        };
        0x2::event::emit<MissionDone>(v2);
    }

    public entry fun check_in(arg0: &mut Streak, arg1: &0x2::clock::Clock, arg2: &0x2::tx_context::TxContext) {
        apply_mission(arg0, 0, 15, arg1, arg2);
    }

    public entry fun create(arg0: &0x2::clock::Clock, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = Streak{
            id           : 0x2::object::new(arg1),
            owner        : 0x2::tx_context::sender(arg1),
            last_day     : 0,
            streak_days  : 0,
            total_points : 0,
            today_mask   : 0,
        };
        0x2::transfer::transfer<Streak>(v0, 0x2::tx_context::sender(arg1));
    }

    public entry fun gm(arg0: &mut Streak, arg1: &0x2::clock::Clock, arg2: &0x2::tx_context::TxContext) {
        apply_mission(arg0, 1, 25, arg1, arg2);
    }

    public entry fun gn(arg0: &mut Streak, arg1: &0x2::clock::Clock, arg2: &0x2::tx_context::TxContext) {
        apply_mission(arg0, 2, 25, arg1, arg2);
    }

    public fun last_day(arg0: &Streak) : u64 {
        arg0.last_day
    }

    public fun owner(arg0: &Streak) : address {
        arg0.owner
    }

    public fun streak_days(arg0: &Streak) : u64 {
        arg0.streak_days
    }

    public fun today_mask(arg0: &Streak) : u8 {
        arg0.today_mask
    }

    public fun total_points(arg0: &Streak) : u64 {
        arg0.total_points
    }

    // decompiled from Move bytecode v7
}

