module 0x2004b5930e6ba9b7343565ced9183561452b672a7bf1b0e822f2901b87cdb639::waitlist {
    struct Entry has copy, drop, store {
        link: 0x1::string::String,
        joined_ms: u64,
    }

    struct Waitlist has key {
        id: 0x2::object::UID,
        open: bool,
        count: u64,
        entries: 0x2::table::Table<address, Entry>,
    }

    struct AdminCap has store, key {
        id: 0x2::object::UID,
    }

    struct Joined has copy, drop {
        wallet: address,
        link: 0x1::string::String,
        joined_ms: u64,
        updated: bool,
    }

    public fun contains(arg0: &Waitlist, arg1: address) : bool {
        0x2::table::contains<address, Entry>(&arg0.entries, arg1)
    }

    public fun remove(arg0: &AdminCap, arg1: &mut Waitlist, arg2: vector<address>) {
        0x1::vector::reverse<address>(&mut arg2);
        let v0 = 0;
        while (v0 < 0x1::vector::length<address>(&arg2)) {
            let v1 = 0x1::vector::pop_back<address>(&mut arg2);
            if (0x2::table::contains<address, Entry>(&arg1.entries, v1)) {
                0x2::table::remove<address, Entry>(&mut arg1.entries, v1);
                arg1.count = arg1.count - 1;
            };
            v0 = v0 + 1;
        };
        0x1::vector::destroy_empty<address>(arg2);
    }

    public fun count(arg0: &Waitlist) : u64 {
        arg0.count
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = Waitlist{
            id      : 0x2::object::new(arg0),
            open    : true,
            count   : 0,
            entries : 0x2::table::new<address, Entry>(arg0),
        };
        0x2::transfer::share_object<Waitlist>(v0);
        let v1 = AdminCap{id: 0x2::object::new(arg0)};
        0x2::transfer::transfer<AdminCap>(v1, 0x2::tx_context::sender(arg0));
    }

    public fun is_open(arg0: &Waitlist) : bool {
        arg0.open
    }

    entry fun join(arg0: &mut Waitlist, arg1: 0x1::string::String, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) {
        assert!(arg0.open, 0);
        let v0 = 0x1::string::length(&arg1);
        assert!(v0 > 0 && v0 <= 200, 1);
        let v1 = 0x2::tx_context::sender(arg3);
        let v2 = 0x2::clock::timestamp_ms(arg2);
        let v3 = 0x2::table::contains<address, Entry>(&arg0.entries, v1);
        if (v3) {
            let v4 = Entry{
                link      : arg1,
                joined_ms : v2,
            };
            *0x2::table::borrow_mut<address, Entry>(&mut arg0.entries, v1) = v4;
        } else {
            let v5 = Entry{
                link      : arg1,
                joined_ms : v2,
            };
            0x2::table::add<address, Entry>(&mut arg0.entries, v1, v5);
            arg0.count = arg0.count + 1;
        };
        let v6 = Joined{
            wallet    : v1,
            link      : arg1,
            joined_ms : v2,
            updated   : v3,
        };
        0x2::event::emit<Joined>(v6);
    }

    public fun set_open(arg0: &AdminCap, arg1: &mut Waitlist, arg2: bool) {
        arg1.open = arg2;
    }

    // decompiled from Move bytecode v7
}

