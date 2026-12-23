module 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::places {
    struct PlacesKey has copy, drop, store {
        dummy_field: bool,
    }

    struct WipedKey has copy, drop, store {
        slot: u64,
    }

    struct WipedSharesKey has copy, drop, store {
        slot: u64,
    }

    struct WaitingKey has copy, drop, store {
        dummy_field: bool,
    }

    struct UncollectedKey has copy, drop, store {
        sponsor: address,
    }

    struct UncollectedOfKey has copy, drop, store {
        account_id: 0x2::object::ID,
    }

    struct Places has store {
        accounts: vector<0x2::object::ID>,
        snapshots: vector<Snapshot>,
        lost_before: u64,
    }

    struct Snapshot has drop, store {
        contests: vector<0x2::object::ID>,
        shares: vector<u64>,
    }

    struct WipedLedger has drop, store {
        accounts: vector<0x2::object::ID>,
        now_at: vector<address>,
        places: vector<u64>,
        contests: vector<vector<0x2::object::ID>>,
        lost: u64,
    }

    struct WipedShares has drop, store {
        columns: vector<vector<u64>>,
    }

    struct Waiting has drop, store {
        refunds: vector<WaitingRefund>,
        parts: vector<u128>,
    }

    struct WaitingRefund has copy, drop, store {
        contest_id: 0x2::object::ID,
        amount: u64,
    }

    struct Holder has copy, drop {
        account_id: 0x2::object::ID,
        place: 0x1::option::Option<u64>,
        now_at: 0x1::option::Option<address>,
        shares: u64,
    }

    fun borrow(arg0: &0x2::object::UID) : &Places {
        let v0 = PlacesKey{dummy_field: false};
        0x2::dynamic_field::borrow<PlacesKey, Places>(arg0, v0)
    }

    fun borrow_mut(arg0: &mut 0x2::object::UID) : &mut Places {
        let v0 = PlacesKey{dummy_field: false};
        0x2::dynamic_field::borrow_mut<PlacesKey, Places>(arg0, v0)
    }

    public(friend) fun account_id(arg0: &Holder) : 0x2::object::ID {
        arg0.account_id
    }

    public(friend) fun accounts(arg0: &0x2::object::UID) : vector<0x2::object::ID> {
        borrow(arg0).accounts
    }

    fun borrow_wiped(arg0: &0x2::object::UID, arg1: u64) : &WipedLedger {
        let v0 = WipedKey{slot: arg1};
        0x2::dynamic_field::borrow<WipedKey, WipedLedger>(arg0, v0)
    }

    fun borrow_wiped_mut(arg0: &mut 0x2::object::UID, arg1: u64) : &mut WipedLedger {
        let v0 = WipedKey{slot: arg1};
        0x2::dynamic_field::borrow_mut<WipedKey, WipedLedger>(arg0, v0)
    }

    fun borrow_wiped_shares(arg0: &0x2::object::UID, arg1: u64) : &WipedShares {
        let v0 = WipedSharesKey{slot: arg1};
        0x2::dynamic_field::borrow<WipedSharesKey, WipedShares>(arg0, v0)
    }

    fun borrow_wiped_shares_mut(arg0: &mut 0x2::object::UID, arg1: u64) : &mut WipedShares {
        let v0 = WipedSharesKey{slot: arg1};
        0x2::dynamic_field::borrow_mut<WipedSharesKey, WipedShares>(arg0, v0)
    }

    fun cut(arg0: &mut vector<Snapshot>, arg1: u64) {
        let v0 = 0;
        while (v0 < 0x1::vector::length<Snapshot>(arg0)) {
            let v1 = 0x1::vector::borrow_mut<Snapshot>(arg0, v0);
            if (arg1 < 0x1::vector::length<u64>(&v1.shares)) {
                0x1::vector::remove<u64>(&mut v1.shares, arg1);
            };
            v0 = v0 + 1;
        };
        while (!0x1::vector::is_empty<Snapshot>(arg0) && 0x1::vector::is_empty<u64>(&0x1::vector::borrow<Snapshot>(arg0, 0).shares)) {
            0x1::vector::remove<Snapshot>(arg0, 0);
        };
    }

    fun drop_wiped(arg0: &mut 0x2::object::UID, arg1: u64) {
        let v0 = WipedKey{slot: arg1};
        0x2::dynamic_field::remove<WipedKey, WipedLedger>(arg0, v0);
        let v1 = WipedSharesKey{slot: arg1};
        0x2::dynamic_field::remove<WipedSharesKey, WipedShares>(arg0, v1);
    }

    public(friend) fun find(arg0: &0x2::object::UID, arg1: 0x2::object::ID) : (bool, u64) {
        let v0 = PlacesKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<PlacesKey>(arg0, v0)) {
            return (false, 0)
        };
        0x1::vector::index_of<0x2::object::ID>(&borrow(arg0).accounts, &arg1)
    }

    public(friend) fun follow_wiped(arg0: &mut 0x2::object::UID, arg1: 0x2::object::ID, arg2: address) : vector<address> {
        let v0 = vector[];
        let v1 = wiped_slots(arg0);
        0x1::vector::reverse<u64>(&mut v1);
        let v2 = 0;
        while (v2 < 0x1::vector::length<u64>(&v1)) {
            let v3 = 0x1::vector::pop_back<u64>(&mut v1);
            let v4 = borrow_wiped(arg0, v3);
            let (v5, v6) = 0x1::vector::index_of<0x2::object::ID>(&v4.accounts, &arg1);
            if (v5 && *0x1::vector::borrow<address>(&v4.now_at, v6) != arg2) {
                0x1::vector::push_back<address>(&mut v0, *0x1::vector::borrow<address>(&v4.now_at, v6));
                *0x1::vector::borrow_mut<address>(&mut borrow_wiped_mut(arg0, v3).now_at, v6) = arg2;
            };
            v2 = v2 + 1;
        };
        0x1::vector::destroy_empty<u64>(v1);
        v0
    }

    fun has_loss(arg0: &vector<Snapshot>, arg1: 0x2::object::ID) : bool {
        let v0 = 0;
        let v1;
        while (v0 < 0x1::vector::length<Snapshot>(arg0)) {
            if (0x1::vector::contains<0x2::object::ID>(&0x1::vector::borrow<Snapshot>(arg0, v0).contests, &arg1)) {
                v1 = true;
                return v1
            };
            v0 = v0 + 1;
        };
        v1 = false;
        v1
    }

    public(friend) fun hold(arg0: &mut 0x2::object::UID, arg1: 0x2::object::ID, arg2: u64, arg3: vector<u128>) : u64 {
        if (!refunds_wait(arg0)) {
            let v0 = WaitingKey{dummy_field: false};
            let v1 = Waiting{
                refunds : 0x1::vector::empty<WaitingRefund>(),
                parts   : vector[],
            };
            0x2::dynamic_field::add<WaitingKey, Waiting>(arg0, v0, v1);
        };
        let v2 = WaitingKey{dummy_field: false};
        let v3 = 0x2::dynamic_field::borrow_mut<WaitingKey, Waiting>(arg0, v2);
        let v4 = WaitingRefund{
            contest_id : arg1,
            amount     : arg2,
        };
        0x1::vector::push_back<WaitingRefund>(&mut v3.refunds, v4);
        let v5 = 0;
        0x1::vector::reverse<u128>(&mut arg3);
        let v6 = 0;
        while (v6 < 0x1::vector::length<u128>(&arg3)) {
            v5 = v5 + (0x1::vector::pop_back<u128>(&mut arg3) as u256);
            v6 = v6 + 1;
        };
        0x1::vector::destroy_empty<u128>(arg3);
        let v7 = 0;
        let v8 = 0;
        while (v8 < 0x1::vector::length<u128>(&arg3)) {
            v7 = v7 + (*0x1::vector::borrow<u128>(&arg3, v8) as u256);
            if (v8 < 0x1::vector::length<u128>(&v3.parts)) {
                *0x1::vector::borrow_mut<u128>(&mut v3.parts, v8) = *0x1::vector::borrow<u128>(&v3.parts, v8) + (((arg2 as u256) * 1000000 * v7 / v5 - 0) as u128);
            } else {
                0x1::vector::push_back<u128>(&mut v3.parts, (((arg2 as u256) * 1000000 * v7 / v5 - 0) as u128));
            };
            v8 = v8 + 1;
        };
        let v9 = 0;
        let v10 = v3.refunds;
        0x1::vector::reverse<WaitingRefund>(&mut v10);
        let v11 = 0;
        while (v11 < 0x1::vector::length<WaitingRefund>(&v10)) {
            let v12 = 0x1::vector::pop_back<WaitingRefund>(&mut v10);
            v9 = v9 + v12.amount;
            v11 = v11 + 1;
        };
        0x1::vector::destroy_empty<WaitingRefund>(v10);
        v9
    }

    public(friend) fun is_accounts(arg0: &mut 0x2::object::UID, arg1: u64, arg2: address, arg3: 0x2::object::ID) : bool {
        let v0 = 0x1::vector::borrow_mut<0x2::object::ID>(&mut borrow_mut(arg0).accounts, arg1);
        if (*v0 == 0x2::object::id_from_address(arg2)) {
            *v0 = arg3;
        };
        *v0 == arg3
    }

    public(friend) fun join(arg0: &mut 0x2::object::UID, arg1: vector<0x2::object::ID>) {
        0x1::vector::append<0x2::object::ID>(&mut borrow_mut(arg0).accounts, arg1);
    }

    public(friend) fun keep_snapshot(arg0: &mut 0x2::object::UID, arg1: vector<0x2::object::ID>, arg2: vector<u64>) {
        let v0 = &mut borrow_mut(arg0).snapshots;
        let v1 = Snapshot{
            contests : arg1,
            shares   : arg2,
        };
        0x1::vector::push_back<Snapshot>(v0, v1);
        let v2 = 0;
        let v3 = 0;
        while (v3 < 0x1::vector::length<Snapshot>(v0)) {
            v2 = v2 + 0x1::vector::length<0x2::object::ID>(&0x1::vector::borrow<Snapshot>(v0, v3).contests);
            v3 = v3 + 1;
        };
        while (v2 > 100) {
            0x1::vector::remove<0x2::object::ID>(&mut 0x1::vector::borrow_mut<Snapshot>(v0, 0).contests, 0);
            if (0x1::vector::is_empty<0x2::object::ID>(&0x1::vector::borrow<Snapshot>(v0, 0).contests)) {
                0x1::vector::remove<Snapshot>(v0, 0);
            };
            v2 = v2 - 1;
        };
    }

    public(friend) fun leave(arg0: &mut 0x2::object::UID, arg1: u64) : 0x1::option::Option<0x2::object::ID> {
        let v0 = PlacesKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<PlacesKey>(arg0, v0)) {
            return 0x1::option::none<0x2::object::ID>()
        };
        let v1 = borrow_mut(arg0);
        let v2 = 0x1::vector::remove<0x2::object::ID>(&mut v1.accounts, arg1);
        let v3 = &mut v1.snapshots;
        cut(v3, arg1);
        let v4 = wiped_slots(arg0);
        0x1::vector::reverse<u64>(&mut v4);
        let v5 = 0;
        while (v5 < 0x1::vector::length<u64>(&v4)) {
            let v6 = 0x1::vector::pop_back<u64>(&mut v4);
            let (v7, v8) = 0x1::vector::index_of<0x2::object::ID>(&borrow_wiped(arg0, v6).accounts, &v2);
            if (v7) {
                let v9 = borrow_wiped_mut(arg0, v6);
                0x1::vector::remove<0x2::object::ID>(&mut v9.accounts, v8);
                0x1::vector::remove<address>(&mut v9.now_at, v8);
                0x1::vector::remove<u64>(&mut v9.places, v8);
                if (0x1::vector::is_empty<0x2::object::ID>(&v9.accounts)) {
                    v9.lost = 0;
                };
            };
            v5 = v5 + 1;
        };
        0x1::vector::destroy_empty<u64>(v4);
        0x1::option::some<0x2::object::ID>(v2)
    }

    public(friend) fun note_uncollected(arg0: &mut 0x2::object::UID, arg1: address, arg2: 0x2::object::ID) {
        let v0 = UncollectedKey{sponsor: arg1};
        0x2::dynamic_field::add<UncollectedKey, 0x2::object::ID>(arg0, v0, arg2);
        let v1 = UncollectedOfKey{account_id: arg2};
        if (!0x2::dynamic_field::exists<UncollectedOfKey>(arg0, v1)) {
            0x2::dynamic_field::add<UncollectedOfKey, vector<address>>(arg0, v1, vector[]);
        };
        0x1::vector::push_back<address>(0x2::dynamic_field::borrow_mut<UncollectedOfKey, vector<address>>(arg0, v1), arg1);
    }

    public(friend) fun now_at(arg0: &Holder) : 0x1::option::Option<address> {
        arg0.now_at
    }

    public(friend) fun open(arg0: &mut 0x2::object::UID, arg1: &vector<address>, arg2: u64) {
        let v0 = PlacesKey{dummy_field: false};
        if (0x2::dynamic_field::exists<PlacesKey>(arg0, v0)) {
            return
        };
        let v1 = 0x1::vector::empty<0x2::object::ID>();
        let v2 = 0;
        while (v2 < 0x1::vector::length<address>(arg1)) {
            0x1::vector::push_back<0x2::object::ID>(&mut v1, 0x2::object::id_from_address(*0x1::vector::borrow<address>(arg1, v2)));
            v2 = v2 + 1;
        };
        let v3 = PlacesKey{dummy_field: false};
        let v4 = Places{
            accounts    : v1,
            snapshots   : 0x1::vector::empty<Snapshot>(),
            lost_before : arg2,
        };
        0x2::dynamic_field::add<PlacesKey, Places>(arg0, v3, v4);
    }

    public(friend) fun place(arg0: &Holder) : 0x1::option::Option<u64> {
        arg0.place
    }

    public(friend) fun refunds_wait(arg0: &0x2::object::UID) : bool {
        let v0 = WaitingKey{dummy_field: false};
        0x2::dynamic_field::exists<WaitingKey>(arg0, v0)
    }

    public(friend) fun shares(arg0: &Holder) : u64 {
        arg0.shares
    }

    fun take_column(arg0: &mut vector<Snapshot>, arg1: 0x2::object::ID) : vector<u64> {
        let v0 = 0;
        let v1;
        while (v0 < 0x1::vector::length<Snapshot>(arg0)) {
            if (0x1::vector::contains<0x2::object::ID>(&0x1::vector::borrow<Snapshot>(arg0, v0).contests, &arg1)) {
                v1 = 0x1::option::some<u64>(v0);
                /* label 4 */
                let v2 = 0x1::option::destroy_some<u64>(v1);
                let v3 = 0x1::vector::borrow_mut<Snapshot>(arg0, v2);
                let (_, v5) = 0x1::vector::index_of<0x2::object::ID>(&v3.contests, &arg1);
                0x1::vector::remove<0x2::object::ID>(&mut v3.contests, v5);
                if (0x1::vector::is_empty<0x2::object::ID>(&v3.contests)) {
                    0x1::vector::remove<Snapshot>(arg0, v2);
                };
                return v3.shares
            };
            v0 = v0 + 1;
        };
        v1 = 0x1::option::none<u64>();
        /* goto 4 */
    }

    public(friend) fun take_loss(arg0: &mut 0x2::object::UID, arg1: 0x2::object::ID) : vector<Holder> {
        let v0 = 0x1::vector::empty<0x2::object::ID>();
        let v1 = PlacesKey{dummy_field: false};
        if (0x2::dynamic_field::exists<PlacesKey>(arg0, v1)) {
            v0 = borrow(arg0).accounts;
            if (has_loss(&borrow(arg0).snapshots, arg1)) {
                let v2 = &mut borrow_mut(arg0).snapshots;
                let v3 = take_column(v2, arg1);
                let v4 = 0x1::vector::empty<Holder>();
                let v5 = 0;
                while (v5 < 0x1::vector::length<u64>(&v3)) {
                    let v6 = Holder{
                        account_id : *0x1::vector::borrow<0x2::object::ID>(&v0, v5),
                        place      : 0x1::option::some<u64>(v5),
                        now_at     : 0x1::option::none<address>(),
                        shares     : *0x1::vector::borrow<u64>(&v3, v5),
                    };
                    0x1::vector::push_back<Holder>(&mut v4, v6);
                    v5 = v5 + 1;
                };
                return v4
            };
        };
        let v7 = wiped_slots(arg0);
        let v8 = &v7;
        let v9 = 0;
        let v10;
        while (v9 < 0x1::vector::length<u64>(v8)) {
            let v11 = &borrow_wiped(arg0, *0x1::vector::borrow<u64>(v8, v9)).contests;
            let v12 = 0;
            let v13;
            while (v12 < 0x1::vector::length<vector<0x2::object::ID>>(v11)) {
                if (0x1::vector::contains<0x2::object::ID>(0x1::vector::borrow<vector<0x2::object::ID>>(v11, v12), &arg1)) {
                    v13 = true;
                    /* label 15 */
                    if (v13) {
                        v10 = 0x1::option::some<u64>(v9);
                        /* label 19 */
                        if (0x1::option::is_none<u64>(&v10)) {
                            return 0x1::vector::empty<Holder>()
                        };
                        return take_wiped_loss(arg0, *0x1::vector::borrow<u64>(&v7, 0x1::option::destroy_some<u64>(v10)), arg1, &v0)
                    };
                    v9 = v9 + 1;
                    /* goto 7 */
                    continue
                };
                v12 = v12 + 1;
            };
            v13 = false;
            /* goto 15 */
        };
        v10 = 0x1::option::none<u64>();
        /* goto 19 */
    }

    public(friend) fun take_uncollected(arg0: &mut 0x2::object::UID, arg1: address) {
        let v0 = UncollectedKey{sponsor: arg1};
        let v1 = 0x2::dynamic_field::remove_opt<UncollectedKey, 0x2::object::ID>(arg0, v0);
        if (0x1::option::is_some<0x2::object::ID>(&v1)) {
            let v2 = 0x1::option::destroy_some<0x2::object::ID>(v1);
            let v3 = vector[];
            let v4 = uncollected_at(arg0, v2);
            0x1::vector::reverse<address>(&mut v4);
            let v5 = 0;
            while (v5 < 0x1::vector::length<address>(&v4)) {
                let v6 = 0x1::vector::pop_back<address>(&mut v4);
                if (v6 != arg1) {
                    0x1::vector::push_back<address>(&mut v3, v6);
                };
                v5 = v5 + 1;
            };
            0x1::vector::destroy_empty<address>(v4);
            let v7 = UncollectedOfKey{account_id: v2};
            0x2::dynamic_field::remove<UncollectedOfKey, vector<address>>(arg0, v7);
            if (!0x1::vector::is_empty<address>(&v3)) {
                let v8 = UncollectedOfKey{account_id: v2};
                0x2::dynamic_field::add<UncollectedOfKey, vector<address>>(arg0, v8, v3);
            };
        } else {
            0x1::option::destroy_none<0x2::object::ID>(v1);
        };
    }

    public(friend) fun take_waiting(arg0: &mut 0x2::object::UID) : (u64, vector<u128>) {
        let v0 = WaitingKey{dummy_field: false};
        let Waiting {
            refunds : v1,
            parts   : v2,
        } = 0x2::dynamic_field::remove<WaitingKey, Waiting>(arg0, v0);
        let v3 = 0;
        let v4 = v1;
        0x1::vector::reverse<WaitingRefund>(&mut v4);
        let v5 = 0;
        while (v5 < 0x1::vector::length<WaitingRefund>(&v4)) {
            let v6 = 0x1::vector::pop_back<WaitingRefund>(&mut v4);
            v3 = v3 + v6.amount;
            v5 = v5 + 1;
        };
        0x1::vector::destroy_empty<WaitingRefund>(v4);
        (v3, v2)
    }

    fun take_wiped_loss(arg0: &mut 0x2::object::UID, arg1: u64, arg2: 0x2::object::ID, arg3: &vector<0x2::object::ID>) : vector<Holder> {
        let v0 = borrow_wiped_mut(arg0, arg1);
        let v1 = &v0.contests;
        let v2 = 0;
        let v3;
        while (v2 < 0x1::vector::length<vector<0x2::object::ID>>(v1)) {
            if (0x1::vector::contains<0x2::object::ID>(0x1::vector::borrow<vector<0x2::object::ID>>(v1, v2), &arg2)) {
                v3 = 0x1::option::some<u64>(v2);
                /* label 6 */
                let v4 = 0x1::option::destroy_some<u64>(v3);
                let (_, v6) = 0x1::vector::index_of<0x2::object::ID>(0x1::vector::borrow<vector<0x2::object::ID>>(&v0.contests, v4), &arg2);
                0x1::vector::remove<0x2::object::ID>(0x1::vector::borrow_mut<vector<0x2::object::ID>>(&mut v0.contests, v4), v6);
                let v7 = if (0x1::vector::is_empty<0x2::object::ID>(0x1::vector::borrow<vector<0x2::object::ID>>(&v0.contests, v4))) {
                    0x1::vector::remove<vector<0x2::object::ID>>(&mut v0.contests, v4);
                    let v8 = borrow_wiped_shares_mut(arg0, arg1);
                    0x1::vector::remove<vector<u64>>(&mut v8.columns, v4)
                } else {
                    *0x1::vector::borrow<vector<u64>>(&borrow_wiped_shares(arg0, arg1).columns, v4)
                };
                let v9 = v7;
                let v10 = borrow_wiped_shares(arg0, arg1);
                let v11 = borrow_wiped(arg0, arg1);
                let v12 = 0x1::vector::empty<Holder>();
                let v13 = 0;
                while (v13 < 0x1::vector::length<0x2::object::ID>(&v11.accounts)) {
                    let v14 = *0x1::vector::borrow<u64>(&v11.places, v13);
                    if (v14 < 0x1::vector::length<u64>(&v9)) {
                        let v15 = *0x1::vector::borrow<0x2::object::ID>(&v11.accounts, v13);
                        let (v16, v17) = 0x1::vector::index_of<0x2::object::ID>(arg3, &v15);
                        let v18 = if (v16) {
                            0x1::option::some<u64>(v17)
                        } else {
                            0x1::option::none<u64>()
                        };
                        let v19 = Holder{
                            account_id : v15,
                            place      : v18,
                            now_at     : 0x1::option::some<address>(*0x1::vector::borrow<address>(&v11.now_at, v13)),
                            shares     : *0x1::vector::borrow<u64>(&v9, v14),
                        };
                        0x1::vector::push_back<Holder>(&mut v12, v19);
                    };
                    v13 = v13 + 1;
                };
                let v20 = if (0x1::vector::is_empty<vector<u64>>(&v10.columns)) {
                    0
                } else {
                    0x1::vector::length<u64>(0x1::vector::borrow<vector<u64>>(&v10.columns, 0x1::vector::length<vector<u64>>(&v10.columns) - 1))
                };
                let v21 = borrow_wiped_mut(arg0, arg1);
                while (!0x1::vector::is_empty<u64>(&v21.places) && *0x1::vector::borrow<u64>(&v21.places, 0x1::vector::length<u64>(&v21.places) - 1) >= v20) {
                    0x1::vector::pop_back<0x2::object::ID>(&mut v21.accounts);
                    0x1::vector::pop_back<address>(&mut v21.now_at);
                    0x1::vector::pop_back<u64>(&mut v21.places);
                };
                if (0x1::vector::is_empty<u64>(&v21.places)) {
                    drop_wiped(arg0, arg1);
                };
                return v12
            };
            v2 = v2 + 1;
        };
        v3 = 0x1::option::none<u64>();
        /* goto 6 */
    }

    public(friend) fun uncollected_at(arg0: &0x2::object::UID, arg1: 0x2::object::ID) : vector<address> {
        let v0 = UncollectedOfKey{account_id: arg1};
        if (0x2::dynamic_field::exists<UncollectedOfKey>(arg0, v0)) {
            *0x2::dynamic_field::borrow<UncollectedOfKey, vector<address>>(arg0, v0)
        } else {
            vector[]
        }
    }

    public(friend) fun unjoin(arg0: &mut 0x2::object::UID, arg1: vector<u64>) {
        let v0 = &mut borrow_mut(arg0).accounts;
        0x1::vector::reverse<u64>(&mut arg1);
        let v1 = 0;
        while (v1 < 0x1::vector::length<u64>(&arg1)) {
            0x1::vector::remove<0x2::object::ID>(v0, 0x1::vector::pop_back<u64>(&mut arg1));
            v1 = v1 + 1;
        };
        0x1::vector::destroy_empty<u64>(arg1);
    }

    public(friend) fun wipe(arg0: &mut 0x2::object::UID, arg1: vector<address>, arg2: u64) {
        let v0 = PlacesKey{dummy_field: false};
        let v1 = 0x2::dynamic_field::remove_opt<PlacesKey, Places>(arg0, v0);
        if (0x1::option::is_some<Places>(&v1)) {
            let Places {
                accounts    : v2,
                snapshots   : v3,
                lost_before : v4,
            } = 0x1::option::destroy_some<Places>(v1);
            let v5 = v3;
            let v6 = v2;
            if (!0x1::vector::is_empty<Snapshot>(&v5)) {
                let v7 = arg2 - v4;
                let v8 = 0;
                let v9 = 0;
                loop {
                    let v10 = if (v8 < 10) {
                        let v11 = WipedKey{slot: v8};
                        0x2::dynamic_field::exists<WipedKey>(arg0, v11)
                    } else {
                        false
                    };
                    if (v10) {
                        v8 = v8 + 1;
                    } else {
                        break
                    };
                };
                if (v8 == 10 && borrow_wiped(arg0, v9).lost < v7) {
                    drop_wiped(arg0, v9);
                    v8 = v9;
                };
                if (v8 < 10) {
                    let v12 = 0x1::vector::length<u64>(&0x1::vector::borrow<Snapshot>(&v5, 0x1::vector::length<Snapshot>(&v5) - 1).shares);
                    let v13 = WipedKey{slot: v8};
                    let v14 = 0x1::vector::empty<0x2::object::ID>();
                    let v15 = 0;
                    while (v15 < v12) {
                        0x1::vector::push_back<0x2::object::ID>(&mut v14, *0x1::vector::borrow<0x2::object::ID>(&v6, v15));
                        v15 = v15 + 1;
                    };
                    let v16 = vector[];
                    let v17 = 0;
                    while (v17 < v12) {
                        0x1::vector::push_back<address>(&mut v16, *0x1::vector::borrow<address>(&arg1, v17));
                        v17 = v17 + 1;
                    };
                    let v18 = vector[];
                    let v19 = 0;
                    while (v19 < v12) {
                        0x1::vector::push_back<u64>(&mut v18, v19);
                        v19 = v19 + 1;
                    };
                    let v20 = &v5;
                    let v21 = 0x1::vector::empty<vector<0x2::object::ID>>();
                    let v22 = 0;
                    while (v22 < 0x1::vector::length<Snapshot>(v20)) {
                        0x1::vector::push_back<vector<0x2::object::ID>>(&mut v21, 0x1::vector::borrow<Snapshot>(v20, v22).contests);
                        v22 = v22 + 1;
                    };
                    let v23 = WipedLedger{
                        accounts : v14,
                        now_at   : v16,
                        places   : v18,
                        contests : v21,
                        lost     : v7,
                    };
                    0x2::dynamic_field::add<WipedKey, WipedLedger>(arg0, v13, v23);
                    let v24 = WipedSharesKey{slot: v8};
                    let v25 = vector[];
                    0x1::vector::reverse<Snapshot>(&mut v5);
                    let v26 = 0;
                    while (v26 < 0x1::vector::length<Snapshot>(&v5)) {
                        let v27 = 0x1::vector::pop_back<Snapshot>(&mut v5);
                        0x1::vector::push_back<vector<u64>>(&mut v25, v27.shares);
                        v26 = v26 + 1;
                    };
                    0x1::vector::destroy_empty<Snapshot>(v5);
                    let v28 = WipedShares{columns: v25};
                    0x2::dynamic_field::add<WipedSharesKey, WipedShares>(arg0, v24, v28);
                };
            };
        } else {
            0x1::option::destroy_none<Places>(v1);
        };
    }

    fun wiped_slots(arg0: &0x2::object::UID) : vector<u64> {
        let v0 = vector[];
        let v1 = 0;
        while (v1 < 10) {
            0x1::vector::push_back<u64>(&mut v0, v1);
            v1 = v1 + 1;
        };
        let v2 = vector[];
        0x1::vector::reverse<u64>(&mut v0);
        let v3 = 0;
        while (v3 < 0x1::vector::length<u64>(&v0)) {
            let v4 = 0x1::vector::pop_back<u64>(&mut v0);
            let v5 = WipedKey{slot: v4};
            if (0x2::dynamic_field::exists<WipedKey>(arg0, v5)) {
                0x1::vector::push_back<u64>(&mut v2, v4);
            };
            v3 = v3 + 1;
        };
        0x1::vector::destroy_empty<u64>(v0);
        v2
    }

    // decompiled from Move bytecode v7
}

