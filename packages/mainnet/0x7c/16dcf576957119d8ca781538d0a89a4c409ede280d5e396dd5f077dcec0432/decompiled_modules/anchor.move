module 0x7c16dcf576957119d8ca781538d0a89a4c409ede280d5e396dd5f077dcec0432::anchor {
    struct AnchorCap has key {
        id: 0x2::object::UID,
        last_day: u64,
    }

    struct DailyRoot has copy, drop {
        day: u64,
        merkle_root: vector<u8>,
        walrus_id: 0x1::string::String,
        card_count: u64,
        posted_at: u64,
    }

    public fun day_ms() : u64 {
        86400000
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = AnchorCap{
            id       : 0x2::object::new(arg0),
            last_day : 0,
        };
        0x2::transfer::transfer<AnchorCap>(v0, 0x2::tx_context::sender(arg0));
    }

    public fun last_day(arg0: &AnchorCap) : u64 {
        arg0.last_day
    }

    entry fun post_root(arg0: &mut AnchorCap, arg1: u64, arg2: vector<u8>, arg3: 0x1::string::String, arg4: u64, arg5: &0x2::clock::Clock) {
        assert!(0x1::vector::length<u8>(&arg2) == 32, 1);
        let v0 = 0x1::string::length(&arg3);
        assert!(v0 >= 1 && v0 <= 64, 2);
        assert!(arg1 > arg0.last_day, 3);
        let v1 = 0x2::clock::timestamp_ms(arg5);
        assert!(arg1 < v1 / 86400000, 4);
        arg0.last_day = arg1;
        let v2 = DailyRoot{
            day         : arg1,
            merkle_root : arg2,
            walrus_id   : arg3,
            card_count  : arg4,
            posted_at   : v1,
        };
        0x2::event::emit<DailyRoot>(v2);
    }

    // decompiled from Move bytecode v7
}

