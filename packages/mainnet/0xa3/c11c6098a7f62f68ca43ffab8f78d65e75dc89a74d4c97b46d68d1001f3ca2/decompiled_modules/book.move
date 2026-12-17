module 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book {
    struct BookKey has copy, drop, store {
        slot_start_ms: u64,
    }

    struct UnfundedKey has copy, drop, store {
        bet_id: u64,
    }

    struct BetUnfundedV1 has drop, store {
        decl_id: u64,
        unfunded: u64,
    }

    struct MintNetKey has copy, drop, store {
        account_id: 0x2::object::ID,
    }

    struct MintNetV1 has drop, store {
        open: u64,
        staked: u64,
        paid: u64,
    }

    struct MintNetBetKey has copy, drop, store {
        bet_id: u64,
    }

    struct Bet has store {
        id: u64,
        account_id: 0x2::object::ID,
        owner: address,
        band: u64,
        dir: u8,
        stake: u64,
        mult_bps: u64,
        sheet_mult_bps: u64,
        edge_ppm: u64,
        payout: u64,
        net: u64,
        accepted_ms: u64,
        tracked_part: u64,
    }

    struct Cell has drop, store {
        payout: u64,
        touched: bool,
        bet_ids: vector<u64>,
    }

    struct Seal has copy, drop, store {
        sealed: bool,
        hi: u128,
        lo: u128,
        touch_hi: u128,
        touch_lo: u128,
        hi_ts_ms: u64,
        lo_ts_ms: u64,
        n_updates: u64,
        archive_root: vector<u8>,
        seal_ms: u64,
        by_watcher: bool,
        sealer: address,
        sparse: bool,
        count: u64,
    }

    struct Open has copy, drop, store {
        bets: u64,
        payout: u64,
        net: u64,
        up_payout: u64,
        down_payout: u64,
    }

    struct SlotBook has key {
        id: 0x2::object::UID,
        version: u64,
        registry_id: 0x2::object::ID,
        grid_id: 0x2::object::ID,
        slot_start_ms: u64,
        geometry: 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Geometry,
        policy: 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::ProofPolicy,
        state: u8,
        bets: 0x2::table::Table<u64, Bet>,
        cells: 0x2::table::Table<u64, Cell>,
        bands: vector<u64>,
        cursor: u64,
        account_payout: 0x2::table::Table<0x2::object::ID, u64>,
        open: Open,
        in_fin: bool,
        seal: Seal,
        attested: bool,
        attest_ms: u64,
        disputed: bool,
        held_emitted: bool,
    }

    public fun id(arg0: &SlotBook) : 0x2::object::ID {
        0x2::object::id<SlotBook>(arg0)
    }

    public fun account_payout(arg0: &SlotBook, arg1: 0x2::object::ID) : u64 {
        if (0x2::table::contains<0x2::object::ID, u64>(&arg0.account_payout, arg1)) {
            *0x2::table::borrow<0x2::object::ID, u64>(&arg0.account_payout, arg1)
        } else {
            0
        }
    }

    public(friend) fun add_bet(arg0: &mut SlotBook, arg1: Bet) {
        let v0 = arg1.band;
        if (!0x2::table::contains<u64, Cell>(&arg0.cells, v0)) {
            let v1 = Cell{
                payout  : 0,
                touched : false,
                bet_ids : vector[],
            };
            0x2::table::add<u64, Cell>(&mut arg0.cells, v0, v1);
            0x1::vector::push_back<u64>(&mut arg0.bands, v0);
        };
        let v2 = 0x2::table::borrow_mut<u64, Cell>(&mut arg0.cells, v0);
        v2.payout = v2.payout + arg1.payout;
        0x1::vector::push_back<u64>(&mut v2.bet_ids, arg1.id);
        if (0x2::table::contains<0x2::object::ID, u64>(&arg0.account_payout, arg1.account_id)) {
            let v3 = 0x2::table::borrow_mut<0x2::object::ID, u64>(&mut arg0.account_payout, arg1.account_id);
            *v3 = *v3 + arg1.payout;
        } else {
            0x2::table::add<0x2::object::ID, u64>(&mut arg0.account_payout, arg1.account_id, arg1.payout);
        };
        arg0.open.bets = arg0.open.bets + 1;
        arg0.open.payout = arg0.open.payout + arg1.payout;
        arg0.open.net = arg0.open.net + arg1.net;
        if (arg1.dir != 1) {
            arg0.open.up_payout = arg0.open.up_payout + arg1.payout;
        };
        if (arg1.dir != 0) {
            arg0.open.down_payout = arg0.open.down_payout + arg1.payout;
        };
        let v4 = MintNetKey{account_id: arg1.account_id};
        if (!0x2::dynamic_field::exists<MintNetKey>(&arg0.id, v4)) {
            let v5 = MintNetV1{
                open   : 0,
                staked : 0,
                paid   : 0,
            };
            0x2::dynamic_field::add<MintNetKey, MintNetV1>(&mut arg0.id, v4, v5);
        };
        let v6 = 0x2::dynamic_field::borrow_mut<MintNetKey, MintNetV1>(&mut arg0.id, v4);
        v6.open = v6.open + 1;
        let v7 = MintNetBetKey{bet_id: arg1.id};
        0x2::dynamic_field::add<MintNetBetKey, bool>(&mut arg0.id, v7, true);
        0x2::table::add<u64, Bet>(&mut arg0.bets, arg1.id, arg1);
    }

    public fun assert_grid(arg0: &SlotBook, arg1: 0x2::object::ID) {
        assert_version(arg0);
        assert!(arg0.grid_id == arg1, 13835903369270788097);
    }

    public fun assert_version(arg0: &SlotBook) {
        assert!(arg0.version == 2 || arg0.version == 1, 13835340402137366529);
    }

    public fun attest_ms(arg0: &SlotBook) : u64 {
        arg0.attest_ms
    }

    public fun band_bounds(arg0: &SlotBook, arg1: u64) : (u128, u128) {
        let v0 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::step_wad(&arg0.geometry);
        ((arg1 as u128) * v0, ((arg1 as u128) + 1) * v0)
    }

    public fun bet_account_id(arg0: &Bet) : 0x2::object::ID {
        arg0.account_id
    }

    public fun bet_band(arg0: &Bet) : u64 {
        arg0.band
    }

    public fun bet_dir(arg0: &Bet) : u8 {
        arg0.dir
    }

    public fun bet_edge_ppm(arg0: &Bet) : u64 {
        arg0.edge_ppm
    }

    public fun bet_id(arg0: &Bet) : u64 {
        arg0.id
    }

    public fun bet_mult_bps(arg0: &Bet) : u64 {
        arg0.mult_bps
    }

    public fun bet_net(arg0: &Bet) : u64 {
        arg0.net
    }

    public fun bet_owner(arg0: &Bet) : address {
        arg0.owner
    }

    public fun bet_payout(arg0: &Bet) : u64 {
        arg0.payout
    }

    public fun bet_stake(arg0: &Bet) : u64 {
        arg0.stake
    }

    public fun bet_tracked_part(arg0: &Bet) : u64 {
        arg0.tracked_part
    }

    public fun bet_unfunded(arg0: &SlotBook, arg1: u64) : (u64, u64) {
        let v0 = UnfundedKey{bet_id: arg1};
        if (!0x2::dynamic_field::exists<UnfundedKey>(&arg0.id, v0)) {
            return (0, 0)
        };
        let v1 = 0x2::dynamic_field::borrow<UnfundedKey, BetUnfundedV1>(&arg0.id, v0);
        (v1.decl_id, v1.unfunded)
    }

    public fun book_address(arg0: 0x2::object::ID, arg1: u64) : address {
        let v0 = BookKey{slot_start_ms: arg1};
        0x2::derived_object::derive_address<BookKey>(arg0, v0)
    }

    public fun cell_open_bets(arg0: &SlotBook, arg1: u64) : u64 {
        if (0x2::table::contains<u64, Cell>(&arg0.cells, arg1)) {
            0x1::vector::length<u64>(&0x2::table::borrow<u64, Cell>(&arg0.cells, arg1).bet_ids)
        } else {
            0
        }
    }

    public fun cell_payout(arg0: &SlotBook, arg1: u64) : u64 {
        if (0x2::table::contains<u64, Cell>(&arg0.cells, arg1)) {
            0x2::table::borrow<u64, Cell>(&arg0.cells, arg1).payout
        } else {
            0
        }
    }

    public fun cell_touched(arg0: &SlotBook, arg1: u64) : bool {
        0x2::table::contains<u64, Cell>(&arg0.cells, arg1) && 0x2::table::borrow<u64, Cell>(&arg0.cells, arg1).touched
    }

    public(friend) fun destroy(arg0: SlotBook) {
        let v0 = if (arg0.open.bets == 0) {
            if (arg0.state == 3) {
                true
            } else if (arg0.state == 4) {
                true
            } else {
                arg0.state == 5
            }
        } else {
            false
        };
        assert!(v0, 13835621778329894913);
        let SlotBook {
            id             : v1,
            version        : v2,
            registry_id    : _,
            grid_id        : _,
            slot_start_ms  : _,
            geometry       : _,
            policy         : _,
            state          : _,
            bets           : v9,
            cells          : v10,
            bands          : _,
            cursor         : _,
            account_payout : v13,
            open           : _,
            in_fin         : _,
            seal           : _,
            attested       : _,
            attest_ms      : _,
            disputed       : _,
            held_emitted   : _,
        } = arg0;
        let v21 = v13;
        let v22 = v10;
        0x2::table::destroy_empty<u64, Bet>(v9);
        if (v2 == 1 && !0x2::table::is_empty<u64, Cell>(&v22)) {
            0x2::table::drop<u64, Cell>(v22);
        } else {
            0x2::table::destroy_empty<u64, Cell>(v22);
        };
        if (v2 == 1 && !0x2::table::is_empty<0x2::object::ID, u64>(&v21)) {
            0x2::table::drop<0x2::object::ID, u64>(v21);
        } else {
            0x2::table::destroy_empty<0x2::object::ID, u64>(v21);
        };
        0x2::object::delete(v1);
    }

    public(friend) fun destroy_bet(arg0: Bet) : (u64, 0x2::object::ID, address, u64, u8, u64, u64, u64, u64, u64) {
        let Bet {
            id             : v0,
            account_id     : v1,
            owner          : v2,
            band           : v3,
            dir            : v4,
            stake          : v5,
            mult_bps       : _,
            sheet_mult_bps : _,
            edge_ppm       : v8,
            payout         : v9,
            net            : v10,
            accepted_ms    : _,
            tracked_part   : v12,
        } = arg0;
        (v0, v1, v2, v3, v4, v5, v8, v9, v10, v12)
    }

    public fun exists_for(arg0: &0x2::object::UID, arg1: u64) : bool {
        let v0 = BookKey{slot_start_ms: arg1};
        0x2::derived_object::exists<BookKey>(arg0, v0)
    }

    public fun geometry(arg0: &SlotBook) : 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Geometry {
        arg0.geometry
    }

    public fun grid_id(arg0: &SlotBook) : 0x2::object::ID {
        arg0.grid_id
    }

    public fun has_bet(arg0: &SlotBook, arg1: u64) : bool {
        0x2::table::contains<u64, Bet>(&arg0.bets, arg1)
    }

    public fun held_emitted(arg0: &SlotBook) : bool {
        arg0.held_emitted
    }

    public fun in_fin(arg0: &SlotBook) : bool {
        arg0.in_fin
    }

    public fun is_attested(arg0: &SlotBook) : bool {
        arg0.attested
    }

    public fun is_disputed(arg0: &SlotBook) : bool {
        arg0.disputed
    }

    public fun is_open_state(arg0: &SlotBook) : bool {
        arg0.state == 0
    }

    public fun is_sealed(arg0: &SlotBook) : bool {
        arg0.seal.sealed
    }

    public fun is_terminal(arg0: &SlotBook) : bool {
        if (arg0.state == 3) {
            true
        } else if (arg0.state == 4) {
            true
        } else {
            arg0.state == 5
        }
    }

    public fun is_void(arg0: &SlotBook) : bool {
        arg0.state == 4
    }

    public(friend) fun mark_touched(arg0: &mut SlotBook, arg1: u64) : bool {
        if (!0x2::table::contains<u64, Cell>(&arg0.cells, arg1)) {
            return false
        };
        let v0 = 0x2::table::borrow_mut<u64, Cell>(&mut arg0.cells, arg1);
        v0.touched = true;
        !v0.touched
    }

    public(friend) fun new_bet(arg0: u64, arg1: 0x2::object::ID, arg2: address, arg3: u64, arg4: u8, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: u64, arg10: u64, arg11: u64, arg12: u64) : Bet {
        Bet{
            id             : arg0,
            account_id     : arg1,
            owner          : arg2,
            band           : arg3,
            dir            : arg4,
            stake          : arg5,
            mult_bps       : arg6,
            sheet_mult_bps : arg7,
            edge_ppm       : arg8,
            payout         : arg9,
            net            : arg10,
            accepted_ms    : arg11,
            tracked_part   : arg12,
        }
    }

    public(friend) fun new_seal(arg0: u128, arg1: u128, arg2: u128, arg3: u128, arg4: u64, arg5: u64, arg6: u64, arg7: vector<u8>, arg8: u64, arg9: bool, arg10: address, arg11: bool, arg12: u64) : Seal {
        Seal{
            sealed       : true,
            hi           : arg0,
            lo           : arg1,
            touch_hi     : arg2,
            touch_lo     : arg3,
            hi_ts_ms     : arg4,
            lo_ts_ms     : arg5,
            n_updates    : arg6,
            archive_root : arg7,
            seal_ms      : arg8,
            by_watcher   : arg9,
            sealer       : arg10,
            sparse       : arg11,
            count        : arg12,
        }
    }

    public(friend) fun open(arg0: &mut 0x2::object::UID, arg1: 0x2::object::ID, arg2: u64, arg3: 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Geometry, arg4: 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::ProofPolicy, arg5: &mut 0x2::tx_context::TxContext) : SlotBook {
        let v0 = BookKey{slot_start_ms: arg2};
        assert!(!0x2::derived_object::exists<BookKey>(arg0, v0), 13835058626512814081);
        let v1 = Open{
            bets        : 0,
            payout      : 0,
            net         : 0,
            up_payout   : 0,
            down_payout : 0,
        };
        let v2 = Seal{
            sealed       : false,
            hi           : 0,
            lo           : 0,
            touch_hi     : 0,
            touch_lo     : 0,
            hi_ts_ms     : 0,
            lo_ts_ms     : 0,
            n_updates    : 0,
            archive_root : b"",
            seal_ms      : 0,
            by_watcher   : false,
            sealer       : @0x0,
            sparse       : false,
            count        : 0,
        };
        SlotBook{
            id             : 0x2::derived_object::claim<BookKey>(arg0, v0),
            version        : 2,
            registry_id    : arg1,
            grid_id        : 0x2::object::uid_to_inner(arg0),
            slot_start_ms  : arg2,
            geometry       : arg3,
            policy         : arg4,
            state          : 0,
            bets           : 0x2::table::new<u64, Bet>(arg5),
            cells          : 0x2::table::new<u64, Cell>(arg5),
            bands          : vector[],
            cursor         : 0,
            account_payout : 0x2::table::new<0x2::object::ID, u64>(arg5),
            open           : v1,
            in_fin         : false,
            seal           : v2,
            attested       : false,
            attest_ms      : 0,
            disputed       : false,
            held_emitted   : false,
        }
    }

    public fun open_bets(arg0: &SlotBook) : u64 {
        arg0.open.bets
    }

    public fun open_dir_payout(arg0: &SlotBook) : (u64, u64) {
        (arg0.open.up_payout, arg0.open.down_payout)
    }

    public fun open_net(arg0: &SlotBook) : u64 {
        arg0.open.net
    }

    public fun open_payout(arg0: &SlotBook) : u64 {
        arg0.open.payout
    }

    public fun policy(arg0: &SlotBook) : 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::ProofPolicy {
        arg0.policy
    }

    public(friend) fun pop_any_bet(arg0: &mut SlotBook) : 0x1::option::Option<Bet> {
        while (arg0.cursor < 0x1::vector::length<u64>(&arg0.bands)) {
            let v0 = *0x1::vector::borrow<u64>(&arg0.bands, arg0.cursor);
            let v1 = pop_cell_bet(arg0, v0);
            if (0x1::option::is_some<Bet>(&v1)) {
                return v1
            };
            0x1::option::destroy_none<Bet>(v1);
            arg0.cursor = arg0.cursor + 1;
        };
        0x1::option::none<Bet>()
    }

    public(friend) fun pop_cell_bet(arg0: &mut SlotBook, arg1: u64) : 0x1::option::Option<Bet> {
        if (!0x2::table::contains<u64, Cell>(&arg0.cells, arg1)) {
            return 0x1::option::none<Bet>()
        };
        let v0 = 0x2::table::borrow_mut<u64, Cell>(&mut arg0.cells, arg1);
        if (0x1::vector::is_empty<u64>(&v0.bet_ids)) {
            return 0x1::option::none<Bet>()
        };
        0x1::option::some<Bet>(take(arg0, 0x1::vector::pop_back<u64>(&mut v0.bet_ids)))
    }

    public fun range_touches(arg0: u128, arg1: u128, arg2: u128, arg3: u128) : bool {
        arg0 < arg3 && arg1 >= arg2
    }

    public fun registry_id(arg0: &SlotBook) : 0x2::object::ID {
        arg0.registry_id
    }

    public(friend) fun release_rows(arg0: &mut SlotBook, arg1: u64, arg2: 0x2::object::ID, arg3: u64) {
        if (0x2::table::contains<u64, Cell>(&arg0.cells, arg1) && 0x1::vector::is_empty<u64>(&0x2::table::borrow<u64, Cell>(&arg0.cells, arg1).bet_ids)) {
            0x2::table::remove<u64, Cell>(&mut arg0.cells, arg1);
        };
        if (0x2::table::contains<0x2::object::ID, u64>(&arg0.account_payout, arg2)) {
            let v0 = *0x2::table::borrow<0x2::object::ID, u64>(&arg0.account_payout, arg2);
            if (v0 > arg3) {
                *0x2::table::borrow_mut<0x2::object::ID, u64>(&mut arg0.account_payout, arg2) = v0 - arg3;
            } else {
                0x2::table::remove<0x2::object::ID, u64>(&mut arg0.account_payout, arg2);
            };
        };
    }

    public fun seal(arg0: &SlotBook) : Seal {
        arg0.seal
    }

    public fun seal_archive_root(arg0: &Seal) : vector<u8> {
        arg0.archive_root
    }

    public fun seal_by_watcher(arg0: &Seal) : bool {
        arg0.by_watcher
    }

    public fun seal_count(arg0: &Seal) : u64 {
        arg0.count
    }

    public fun seal_hi(arg0: &Seal) : u128 {
        arg0.hi
    }

    public fun seal_hi_ts(arg0: &Seal) : u64 {
        arg0.hi_ts_ms
    }

    public fun seal_lo(arg0: &Seal) : u128 {
        arg0.lo
    }

    public fun seal_lo_ts(arg0: &Seal) : u64 {
        arg0.lo_ts_ms
    }

    public fun seal_ms(arg0: &Seal) : u64 {
        arg0.seal_ms
    }

    public fun seal_n_updates(arg0: &Seal) : u64 {
        arg0.n_updates
    }

    public fun seal_sealer(arg0: &Seal) : address {
        arg0.sealer
    }

    public fun seal_sparse(arg0: &Seal) : bool {
        arg0.sparse
    }

    public fun seal_touch_hi(arg0: &Seal) : u128 {
        arg0.touch_hi
    }

    public fun seal_touch_lo(arg0: &Seal) : u128 {
        arg0.touch_lo
    }

    public(friend) fun set_attested(arg0: &mut SlotBook, arg1: u64) {
        arg0.attested = true;
        arg0.attest_ms = arg1;
        if (arg0.state == 1) {
            arg0.state = 2;
        };
    }

    public(friend) fun set_disputed(arg0: &mut SlotBook) {
        arg0.disputed = true;
    }

    public(friend) fun set_final(arg0: &mut SlotBook) {
        arg0.state = 3;
    }

    public(friend) fun set_held_emitted(arg0: &mut SlotBook) {
        arg0.held_emitted = true;
    }

    public(friend) fun set_in_fin(arg0: &mut SlotBook) {
        arg0.in_fin = true;
    }

    public(friend) fun set_recovered(arg0: &mut SlotBook) {
        arg0.state = 5;
    }

    public(friend) fun set_seal(arg0: &mut SlotBook, arg1: Seal) {
        arg0.seal = arg1;
        if (arg0.state == 0 || arg0.state == 2) {
            arg0.state = 1;
        };
        arg0.attested = false;
        arg0.attest_ms = 0;
    }

    public(friend) fun set_unfunded(arg0: &mut SlotBook, arg1: u64, arg2: u64, arg3: u64) {
        if (arg3 == 0) {
            return
        };
        let v0 = UnfundedKey{bet_id: arg1};
        let v1 = BetUnfundedV1{
            decl_id  : arg2,
            unfunded : arg3,
        };
        0x2::dynamic_field::add<UnfundedKey, BetUnfundedV1>(&mut arg0.id, v0, v1);
    }

    public(friend) fun set_void(arg0: &mut SlotBook) {
        arg0.state = 4;
    }

    public(friend) fun settle_mint_net(arg0: &mut SlotBook, arg1: 0x2::object::ID, arg2: u64, arg3: u64, arg4: u64) : (bool, bool, u64, u64) {
        let v0 = MintNetBetKey{bet_id: arg2};
        if (!0x2::dynamic_field::exists<MintNetBetKey>(&arg0.id, v0)) {
            return (false, false, 0, 0)
        };
        0x2::dynamic_field::remove<MintNetBetKey, bool>(&mut arg0.id, v0);
        let v1 = MintNetKey{account_id: arg1};
        let v2 = 0x2::dynamic_field::borrow_mut<MintNetKey, MintNetV1>(&mut arg0.id, v1);
        v2.open = v2.open - 1;
        v2.staked = v2.staked + arg3;
        v2.paid = v2.paid + arg4;
        if (v2.open > 0) {
            return (true, false, 0, 0)
        };
        let MintNetV1 {
            open   : _,
            staked : v4,
            paid   : v5,
        } = 0x2::dynamic_field::remove<MintNetKey, MintNetV1>(&mut arg0.id, v1);
        (true, true, v4, v5)
    }

    public(friend) fun share(arg0: SlotBook) {
        0x2::transfer::share_object<SlotBook>(arg0);
    }

    public fun slot_end_ms(arg0: &SlotBook) : u64 {
        arg0.slot_start_ms + 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::slot_ms(&arg0.policy)
    }

    public fun slot_start_ms(arg0: &SlotBook) : u64 {
        arg0.slot_start_ms
    }

    public fun state(arg0: &SlotBook) : u8 {
        arg0.state
    }

    public fun state_attested() : u8 {
        2
    }

    public fun state_final() : u8 {
        3
    }

    public fun state_open() : u8 {
        0
    }

    public fun state_recovered() : u8 {
        5
    }

    public fun state_sealed() : u8 {
        1
    }

    public fun state_void() : u8 {
        4
    }

    fun take(arg0: &mut SlotBook, arg1: u64) : Bet {
        let v0 = 0x2::table::remove<u64, Bet>(&mut arg0.bets, arg1);
        arg0.open.bets = arg0.open.bets - 1;
        arg0.open.payout = arg0.open.payout - v0.payout;
        arg0.open.net = arg0.open.net - v0.net;
        if (v0.dir != 1) {
            arg0.open.up_payout = arg0.open.up_payout - v0.payout;
        };
        if (v0.dir != 0) {
            arg0.open.down_payout = arg0.open.down_payout - v0.payout;
        };
        v0
    }

    public(friend) fun take_unfunded(arg0: &mut SlotBook, arg1: u64) : (u64, u64) {
        let v0 = UnfundedKey{bet_id: arg1};
        if (!0x2::dynamic_field::exists<UnfundedKey>(&arg0.id, v0)) {
            return (0, 0)
        };
        let BetUnfundedV1 {
            decl_id  : v1,
            unfunded : v2,
        } = 0x2::dynamic_field::remove<UnfundedKey, BetUnfundedV1>(&mut arg0.id, v0);
        (v1, v2)
    }

    public(friend) fun touched_bands(arg0: &SlotBook, arg1: u128, arg2: u128) : vector<u64> {
        let v0 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::step_wad(&arg0.geometry);
        let v1 = vector[];
        let v2 = arg0.bands;
        0x1::vector::reverse<u64>(&mut v2);
        let v3 = 0;
        while (v3 < 0x1::vector::length<u64>(&v2)) {
            let v4 = 0x1::vector::pop_back<u64>(&mut v2);
            let v5 = (v4 as u128) * v0;
            if (range_touches(arg1, arg2, v5, v5 + v0)) {
                0x1::vector::push_back<u64>(&mut v1, v4);
            };
            v3 = v3 + 1;
        };
        0x1::vector::destroy_empty<u64>(v2);
        v1
    }

    public fun version(arg0: &SlotBook) : u64 {
        arg0.version
    }

    // decompiled from Move bytecode v7
}

