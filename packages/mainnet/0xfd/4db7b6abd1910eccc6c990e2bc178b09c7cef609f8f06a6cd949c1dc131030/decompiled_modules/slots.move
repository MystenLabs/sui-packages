module 0xfd4db7b6abd1910eccc6c990e2bc178b09c7cef609f8f06a6cd949c1dc131030::slots {
    struct SlotCommitment<phantom T0> has key {
        id: 0x2::object::UID,
        house_id: 0x2::object::ID,
        player: address,
        stake: 0x2::balance::Balance<T0>,
        wager: u64,
        game: u8,
        reserve: u64,
        reveal_deadline_ms: u64,
    }

    struct SlotPayout<phantom T0> has key {
        id: 0x2::object::UID,
        player: address,
        amount: u64,
        payout: 0x2::balance::Balance<T0>,
    }

    struct SlotRoundCommittedEvent has copy, drop {
        commitment_id: 0x2::object::ID,
        house_id: 0x2::object::ID,
        player: address,
        game: u8,
        stake: u64,
        reserve: u64,
        reveal_deadline_ms: u64,
    }

    struct SlotRoundEvent has copy, drop {
        player: address,
        game: u8,
        stake: u64,
        base_payout: u64,
        bonus_payout: u64,
        payout: u64,
        fee: u64,
        won: bool,
        round: u64,
        reels: vector<u8>,
        winning_lines: vector<u8>,
        bonus_kind: u8,
        bonus_grids: vector<vector<u8>>,
        bonus_lines: vector<vector<u8>>,
        bonus_payouts: vector<u64>,
        bonus_multipliers: vector<u8>,
        expanded_reels: vector<u8>,
        bonus_prize_codes: vector<u8>,
    }

    struct SlotPayoutCreatedEvent has copy, drop {
        payout_id: 0x2::object::ID,
        player: address,
        amount: u64,
        round: u64,
    }

    struct SlotRoundExpiredEvent has copy, drop {
        commitment_id: 0x2::object::ID,
        player: address,
        game: u8,
        stake: u64,
        round: u64,
    }

    struct SlotResolution<phantom T0> {
        id: 0x2::object::UID,
        player: address,
        wager: u64,
        game: u8,
        reserve: u64,
        stake: 0x2::balance::Balance<T0>,
        base_payout: u64,
        bonus_payout: u64,
        payout: u64,
        fee: u64,
        reels: vector<u8>,
        winning_lines: vector<u8>,
        bonus_kind: u8,
        bonus_grids: vector<vector<u8>>,
        bonus_lines: vector<vector<u8>>,
        bonus_payouts: vector<u64>,
        bonus_multipliers: vector<u8>,
        expanded_reels: vector<u8>,
        bonus_prize_codes: vector<u8>,
    }

    struct ExpiredSlot<phantom T0> {
        id: 0x2::object::UID,
        commitment_id: 0x2::object::ID,
        player: address,
        game: u8,
        wager: u64,
        reserve: u64,
        fee: u64,
        stake: 0x2::balance::Balance<T0>,
    }

    entry fun claim_slot_payout<T0>(arg0: SlotPayout<T0>, arg1: &mut 0x2::tx_context::TxContext) {
        let SlotPayout {
            id     : v0,
            player : v1,
            amount : _,
            payout : v3,
        } = arg0;
        assert!(v1 == 0x2::tx_context::sender(arg1), 2);
        0x2::object::delete(v0);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(v3, arg1), v1);
    }

    entry fun commit_jason_slot_spin(arg0: &mut 0xfd4db7b6abd1910eccc6c990e2bc178b09c7cef609f8f06a6cd949c1dc131030::casino::JasonHouse, arg1: u8, arg2: 0x2::coin::Coin<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::coin::value<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&arg2);
        let v1 = v0 * 2500 / 100 + v0 * 250 / 10000;
        create_commitment<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(0xfd4db7b6abd1910eccc6c990e2bc178b09c7cef609f8f06a6cd949c1dc131030::casino::reserve_jason_slot(arg0, v0, v1), arg1, arg2, v1, arg3, arg4);
    }

    entry fun commit_sui_slot_spin(arg0: &mut 0xfd4db7b6abd1910eccc6c990e2bc178b09c7cef609f8f06a6cd949c1dc131030::casino::House, arg1: u8, arg2: 0x2::coin::Coin<0x2::sui::SUI>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::coin::value<0x2::sui::SUI>(&arg2);
        let v1 = v0 * 2500 / 100 + v0 * 250 / 10000;
        create_commitment<0x2::sui::SUI>(0xfd4db7b6abd1910eccc6c990e2bc178b09c7cef609f8f06a6cd949c1dc131030::casino::reserve_sui_slot(arg0, v0, v1), arg1, arg2, v1, arg3, arg4);
    }

    fun create_commitment<T0>(arg0: 0x2::object::ID, arg1: u8, arg2: 0x2::coin::Coin<T0>, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(arg1 <= 4, 1);
        let v0 = 0x2::coin::value<T0>(&arg2);
        assert!(v0 > 0, 0);
        let v1 = 0x2::tx_context::sender(arg5);
        let v2 = SlotCommitment<T0>{
            id                 : 0x2::object::new(arg5),
            house_id           : arg0,
            player             : v1,
            stake              : 0x2::coin::into_balance<T0>(arg2),
            wager              : v0,
            game               : arg1,
            reserve            : arg3,
            reveal_deadline_ms : 0x2::clock::timestamp_ms(arg4) + 300000,
        };
        let v3 = SlotRoundCommittedEvent{
            commitment_id      : 0x2::object::uid_to_inner(&v2.id),
            house_id           : arg0,
            player             : v1,
            game               : arg1,
            stake              : v0,
            reserve            : arg3,
            reveal_deadline_ms : v2.reveal_deadline_ms,
        };
        0x2::event::emit<SlotRoundCommittedEvent>(v3);
        0x2::transfer::transfer<SlotCommitment<T0>>(v2, v1);
    }

    fun draw_grid(arg0: &mut 0x2::random::RandomGenerator) : vector<u8> {
        let v0 = 0x1::vector::empty<u8>();
        let v1 = 0;
        while (v1 < 15) {
            0x1::vector::push_back<u8>(&mut v0, draw_symbol(arg0));
            v1 = v1 + 1;
        };
        v0
    }

    fun draw_symbol(arg0: &mut 0x2::random::RandomGenerator) : u8 {
        let v0 = 0x2::random::generate_u8_in_range(arg0, 0, 100);
        if (v0 < 60) {
            v0 / 12
        } else if (v0 < 72) {
            5
        } else if (v0 < 90) {
            6
        } else {
            7
        }
    }

    entry fun expire_jason_slot_spin(arg0: SlotCommitment<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg1: &mut 0xfd4db7b6abd1910eccc6c990e2bc178b09c7cef609f8f06a6cd949c1dc131030::casino::JasonHouse, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::clock::timestamp_ms(arg2) > arg0.reveal_deadline_ms, 3);
        0xfd4db7b6abd1910eccc6c990e2bc178b09c7cef609f8f06a6cd949c1dc131030::casino::assert_jason_slot_house(arg1, arg0.house_id);
        let ExpiredSlot {
            id            : v0,
            commitment_id : v1,
            player        : v2,
            game          : v3,
            wager         : v4,
            reserve       : v5,
            fee           : v6,
            stake         : v7,
        } = take_expired<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(arg0);
        let v8 = SlotRoundExpiredEvent{
            commitment_id : v1,
            player        : v2,
            game          : v3,
            stake         : v4,
            round         : 0xfd4db7b6abd1910eccc6c990e2bc178b09c7cef609f8f06a6cd949c1dc131030::casino::expire_jason_slot(arg1, v7, v5, v6, arg3),
        };
        0x2::event::emit<SlotRoundExpiredEvent>(v8);
        0x2::object::delete(v0);
    }

    entry fun expire_sui_slot_spin(arg0: SlotCommitment<0x2::sui::SUI>, arg1: &mut 0xfd4db7b6abd1910eccc6c990e2bc178b09c7cef609f8f06a6cd949c1dc131030::casino::House, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::clock::timestamp_ms(arg2) > arg0.reveal_deadline_ms, 3);
        0xfd4db7b6abd1910eccc6c990e2bc178b09c7cef609f8f06a6cd949c1dc131030::casino::assert_sui_slot_house(arg1, arg0.house_id);
        let ExpiredSlot {
            id            : v0,
            commitment_id : v1,
            player        : v2,
            game          : v3,
            wager         : v4,
            reserve       : v5,
            fee           : v6,
            stake         : v7,
        } = take_expired<0x2::sui::SUI>(arg0);
        let v8 = SlotRoundExpiredEvent{
            commitment_id : v1,
            player        : v2,
            game          : v3,
            stake         : v4,
            round         : 0xfd4db7b6abd1910eccc6c990e2bc178b09c7cef609f8f06a6cd949c1dc131030::casino::expire_sui_slot(arg1, v7, v5, v6, arg3),
        };
        0x2::event::emit<SlotRoundExpiredEvent>(v8);
        0x2::object::delete(v0);
    }

    fun grid_payout(arg0: &vector<u8>, arg1: u64, arg2: u64, arg3: u8) : (u64, vector<u8>) {
        let v0 = 0;
        let v1 = 0x1::vector::empty<u8>();
        let v2 = 0;
        while (v2 < 10) {
            let v3 = *arg0;
            if (arg3 < 5) {
                let v4 = 0;
                while (v4 < 3) {
                    *0x1::vector::borrow_mut<u8>(&mut v3, ((arg3 * 3 + v4) as u64)) = 6;
                    v4 = v4 + 1;
                };
            };
            let v5 = line_payout(&v3, arg1, arg2, v2);
            if (v5 > 0) {
                0x1::vector::push_back<u8>(&mut v1, v2);
                v0 = v0 + v5;
            };
            v2 = v2 + 1;
        };
        (v0, v1)
    }

    fun line_payout(arg0: &vector<u8>, arg1: u64, arg2: u64, arg3: u8) : u64 {
        let v0 = 6;
        let v1 = 0;
        while (v1 < 5 && v0 == 6) {
            let v2 = *0x1::vector::borrow<u8>(arg0, ((v1 * 3 + line_row(arg3, v1)) as u64));
            if (v2 != 6) {
                v0 = v2;
            };
            v1 = v1 + 1;
        };
        if (v0 == 7) {
            return 0
        };
        let v3 = 0;
        let v4 = 0;
        while (v4 < 5) {
            let v5 = *0x1::vector::borrow<u8>(arg0, ((v4 * 3 + line_row(arg3, v4)) as u64));
            if (v5 == 7 || v5 != 6 && v5 != v0) {
                v4 = 5;
                continue
            };
            v3 = v3 + 1;
            v4 = v4 + 1;
        };
        let v6 = if (v3 >= 5) {
            300
        } else if (v3 == 4) {
            60
        } else if (v3 == 3) {
            18
        } else {
            0
        };
        if (v6 == 0) {
            0
        } else {
            arg1 * v6 * arg2 / 10000
        }
    }

    fun line_row(arg0: u8, arg1: u8) : u8 {
        if (arg0 == 0) {
            1
        } else if (arg0 == 1) {
            0
        } else if (arg0 == 2) {
            2
        } else if (arg0 == 3) {
            if (arg1 == 2) {
                1
            } else {
                0
            }
        } else if (arg0 == 4) {
            if (arg1 == 2) {
                1
            } else {
                2
            }
        } else if (arg0 == 5) {
            if (arg1 == 0 || arg1 == 4) {
                0
            } else {
                1
            }
        } else if (arg0 == 6) {
            if (arg1 == 0 || arg1 == 4) {
                2
            } else {
                1
            }
        } else if (arg0 == 7) {
            let v1 = if (arg1 == 1) {
                true
            } else if (arg1 == 2) {
                true
            } else {
                arg1 == 3
            };
            if (v1) {
                0
            } else {
                1
            }
        } else if (arg0 == 8) {
            let v2 = if (arg1 == 1) {
                true
            } else if (arg1 == 2) {
                true
            } else {
                arg1 == 3
            };
            if (v2) {
                2
            } else {
                1
            }
        } else if (arg0 == 9) {
            if (arg1 == 1 || arg1 == 3) {
                1
            } else {
                0
            }
        } else {
            1
        }
    }

    fun min_u64(arg0: u64, arg1: u64) : u64 {
        if (arg0 < arg1) {
            arg0
        } else {
            arg1
        }
    }

    fun min_u8(arg0: u8, arg1: u8) : u8 {
        if (arg0 < arg1) {
            arg0
        } else {
            arg1
        }
    }

    fun resolve_bonus(arg0: &mut 0x2::random::RandomGenerator, arg1: u8, arg2: &vector<u8>, arg3: u64, arg4: u64) : (u8, vector<vector<u8>>, vector<vector<u8>>, vector<u64>, vector<u8>, vector<u8>, vector<u8>) {
        let v0 = 0x1::vector::empty<vector<u8>>();
        let v1 = 0x1::vector::empty<vector<u8>>();
        let v2 = 0x1::vector::empty<u64>();
        let v3 = 0x1::vector::empty<u8>();
        let v4 = 0x1::vector::empty<u8>();
        let v5 = 0x1::vector::empty<u8>();
        if (!(scatter_count(arg2) >= 3)) {
            return (0, v0, v1, v2, v3, v4, v5)
        };
        if (arg1 == 1) {
            let v6 = 0;
            let v7 = 0;
            while (v6 < 3) {
                let v8 = 0x2::random::generate_u8_in_range(arg0, 0, 7);
                let v9 = min_u64(arg3 * tidal_reward_x100(v8) / 100, arg4 - v7);
                v7 = v7 + v9;
                0x1::vector::push_back<vector<u8>>(&mut v0, 0x1::vector::empty<u8>());
                0x1::vector::push_back<vector<u8>>(&mut v1, 0x1::vector::empty<u8>());
                0x1::vector::push_back<u64>(&mut v2, v9);
                0x1::vector::push_back<u8>(&mut v3, 0);
                0x1::vector::push_back<u8>(&mut v4, 255);
                0x1::vector::push_back<u8>(&mut v5, v8);
                v6 = v6 + 1;
            };
        } else {
            let v10 = if (arg1 == 0 || arg1 == 2) {
                4
            } else if (arg1 == 3) {
                3
            } else {
                4
            };
            let v11 = 0;
            let v12 = 0;
            let v13 = v10;
            while (v11 < v13 && v11 < 10) {
                let v14 = draw_grid(arg0);
                let v15 = if (arg1 == 0) {
                    true
                } else if (arg1 == 2) {
                    true
                } else {
                    arg1 == 4
                };
                let v16 = if (v15) {
                    0x2::random::generate_u8_in_range(arg0, 0, 4)
                } else {
                    255
                };
                let v17 = if (arg1 == 3) {
                    ((v11 + 1) as u8)
                } else {
                    1
                };
                let v18 = if (arg1 == 3) {
                    20
                } else if (arg1 == 4) {
                    9
                } else {
                    11
                };
                let (v19, v20) = grid_payout(&v14, arg3 * v18 / 100, (v17 as u64) * 100, v16);
                let v21 = min_u64(v19, arg4 - v12);
                v12 = v12 + v21;
                0x1::vector::push_back<vector<u8>>(&mut v0, v14);
                0x1::vector::push_back<vector<u8>>(&mut v1, v20);
                0x1::vector::push_back<u64>(&mut v2, v21);
                0x1::vector::push_back<u8>(&mut v3, v17);
                0x1::vector::push_back<u8>(&mut v4, v16);
                0x1::vector::push_back<u8>(&mut v5, 255);
                if (should_retrigger_jadefire(arg1, v11, 0x1::vector::borrow<vector<u8>>(&v0, 0x1::vector::length<vector<u8>>(&v0) - 1))) {
                    let v22 = v13 + 1;
                    v13 = min_u8(v22, 10);
                };
                v11 = v11 + 1;
            };
        };
        (arg1 + 1, v0, v1, v2, v3, v4, v5)
    }

    fun resolve_commitment<T0>(arg0: SlotCommitment<T0>, arg1: &0x2::random::Random, arg2: &mut 0x2::tx_context::TxContext) : SlotResolution<T0> {
        let SlotCommitment {
            id                 : v0,
            house_id           : _,
            player             : v2,
            stake              : v3,
            wager              : v4,
            game               : v5,
            reserve            : v6,
            reveal_deadline_ms : _,
        } = arg0;
        let v8 = 0x2::random::new_generator(arg1, arg2);
        let v9 = &mut v8;
        let v10 = draw_grid(v9);
        let (v11, v12) = grid_payout(&v10, v4, 100, 255);
        let v13 = v4 * 2500 / 100;
        let v14 = min_u64(v11, v13);
        let v15 = &mut v8;
        let (v16, v17, v18, v19, v20, v21, v22) = resolve_bonus(v15, v5, &v10, v4, v13 - v14);
        let v23 = v19;
        let v24 = 0;
        let v25 = 0;
        while (v25 < 0x1::vector::length<u64>(&v23)) {
            v24 = v24 + *0x1::vector::borrow<u64>(&v23, v25);
            v25 = v25 + 1;
        };
        SlotResolution<T0>{
            id                : v0,
            player            : v2,
            wager             : v4,
            game              : v5,
            reserve           : v6,
            stake             : v3,
            base_payout       : v14,
            bonus_payout      : v24,
            payout            : v14 + v24,
            fee               : v4 * 250 / 10000,
            reels             : v10,
            winning_lines     : v12,
            bonus_kind        : v16,
            bonus_grids       : v17,
            bonus_lines       : v18,
            bonus_payouts     : v23,
            bonus_multipliers : v20,
            expanded_reels    : v21,
            bonus_prize_codes : v22,
        }
    }

    entry fun reveal_jason_slot_spin(arg0: SlotCommitment<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg1: &mut 0xfd4db7b6abd1910eccc6c990e2bc178b09c7cef609f8f06a6cd949c1dc131030::casino::JasonHouse, arg2: &0x2::random::Random, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.player == 0x2::tx_context::sender(arg4), 2);
        assert!(0x2::clock::timestamp_ms(arg3) <= arg0.reveal_deadline_ms, 3);
        0xfd4db7b6abd1910eccc6c990e2bc178b09c7cef609f8f06a6cd949c1dc131030::casino::assert_jason_slot_house(arg1, arg0.house_id);
        let v0 = resolve_commitment<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(arg0, arg2, arg4);
        settle_jason_reveal(arg1, v0, arg4);
    }

    entry fun reveal_sui_slot_spin(arg0: SlotCommitment<0x2::sui::SUI>, arg1: &mut 0xfd4db7b6abd1910eccc6c990e2bc178b09c7cef609f8f06a6cd949c1dc131030::casino::House, arg2: &0x2::random::Random, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.player == 0x2::tx_context::sender(arg4), 2);
        assert!(0x2::clock::timestamp_ms(arg3) <= arg0.reveal_deadline_ms, 3);
        0xfd4db7b6abd1910eccc6c990e2bc178b09c7cef609f8f06a6cd949c1dc131030::casino::assert_sui_slot_house(arg1, arg0.house_id);
        let v0 = resolve_commitment<0x2::sui::SUI>(arg0, arg2, arg4);
        settle_sui_reveal(arg1, v0, arg4);
    }

    fun scatter_count(arg0: &vector<u8>) : u8 {
        let v0 = 0;
        let v1 = 0;
        while (v1 < 0x1::vector::length<u8>(arg0)) {
            if (*0x1::vector::borrow<u8>(arg0, v1) == 7) {
                v0 = v0 + 1;
            };
            v1 = v1 + 1;
        };
        v0
    }

    fun settle_jason_reveal(arg0: &mut 0xfd4db7b6abd1910eccc6c990e2bc178b09c7cef609f8f06a6cd949c1dc131030::casino::JasonHouse, arg1: SlotResolution<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg2: &mut 0x2::tx_context::TxContext) {
        let SlotResolution {
            id                : v0,
            player            : v1,
            wager             : v2,
            game              : v3,
            reserve           : v4,
            stake             : v5,
            base_payout       : v6,
            bonus_payout      : v7,
            payout            : v8,
            fee               : v9,
            reels             : v10,
            winning_lines     : v11,
            bonus_kind        : v12,
            bonus_grids       : v13,
            bonus_lines       : v14,
            bonus_payouts     : v15,
            bonus_multipliers : v16,
            expanded_reels    : v17,
            bonus_prize_codes : v18,
        } = arg1;
        let (v19, v20) = 0xfd4db7b6abd1910eccc6c990e2bc178b09c7cef609f8f06a6cd949c1dc131030::casino::settle_jason_slot(arg0, v5, v4, v8, v9, arg2);
        if (v8 > 0) {
            let v21 = 0x2::object::new(arg2);
            let v22 = SlotPayout<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>{
                id     : v21,
                player : v1,
                amount : v8,
                payout : v19,
            };
            0x2::transfer::transfer<SlotPayout<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>>(v22, v1);
            let v23 = SlotPayoutCreatedEvent{
                payout_id : 0x2::object::uid_to_inner(&v21),
                player    : v1,
                amount    : v8,
                round     : v20,
            };
            0x2::event::emit<SlotPayoutCreatedEvent>(v23);
        } else {
            0x2::balance::destroy_zero<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(v19);
        };
        0x2::object::delete(v0);
        let v24 = SlotRoundEvent{
            player            : v1,
            game              : v3,
            stake             : v2,
            base_payout       : v6,
            bonus_payout      : v7,
            payout            : v8,
            fee               : v9,
            won               : v8 > 0,
            round             : v20,
            reels             : v10,
            winning_lines     : v11,
            bonus_kind        : v12,
            bonus_grids       : v13,
            bonus_lines       : v14,
            bonus_payouts     : v15,
            bonus_multipliers : v16,
            expanded_reels    : v17,
            bonus_prize_codes : v18,
        };
        0x2::event::emit<SlotRoundEvent>(v24);
    }

    fun settle_sui_reveal(arg0: &mut 0xfd4db7b6abd1910eccc6c990e2bc178b09c7cef609f8f06a6cd949c1dc131030::casino::House, arg1: SlotResolution<0x2::sui::SUI>, arg2: &mut 0x2::tx_context::TxContext) {
        let SlotResolution {
            id                : v0,
            player            : v1,
            wager             : v2,
            game              : v3,
            reserve           : v4,
            stake             : v5,
            base_payout       : v6,
            bonus_payout      : v7,
            payout            : v8,
            fee               : v9,
            reels             : v10,
            winning_lines     : v11,
            bonus_kind        : v12,
            bonus_grids       : v13,
            bonus_lines       : v14,
            bonus_payouts     : v15,
            bonus_multipliers : v16,
            expanded_reels    : v17,
            bonus_prize_codes : v18,
        } = arg1;
        let (v19, v20) = 0xfd4db7b6abd1910eccc6c990e2bc178b09c7cef609f8f06a6cd949c1dc131030::casino::settle_sui_slot(arg0, v5, v4, v8, v9, arg2);
        if (v8 > 0) {
            let v21 = 0x2::object::new(arg2);
            let v22 = SlotPayout<0x2::sui::SUI>{
                id     : v21,
                player : v1,
                amount : v8,
                payout : v19,
            };
            0x2::transfer::transfer<SlotPayout<0x2::sui::SUI>>(v22, v1);
            let v23 = SlotPayoutCreatedEvent{
                payout_id : 0x2::object::uid_to_inner(&v21),
                player    : v1,
                amount    : v8,
                round     : v20,
            };
            0x2::event::emit<SlotPayoutCreatedEvent>(v23);
        } else {
            0x2::balance::destroy_zero<0x2::sui::SUI>(v19);
        };
        0x2::object::delete(v0);
        let v24 = SlotRoundEvent{
            player            : v1,
            game              : v3,
            stake             : v2,
            base_payout       : v6,
            bonus_payout      : v7,
            payout            : v8,
            fee               : v9,
            won               : v8 > 0,
            round             : v20,
            reels             : v10,
            winning_lines     : v11,
            bonus_kind        : v12,
            bonus_grids       : v13,
            bonus_lines       : v14,
            bonus_payouts     : v15,
            bonus_multipliers : v16,
            expanded_reels    : v17,
            bonus_prize_codes : v18,
        };
        0x2::event::emit<SlotRoundEvent>(v24);
    }

    fun should_retrigger_jadefire(arg0: u8, arg1: u8, arg2: &vector<u8>) : bool {
        if (arg0 == 4) {
            if (arg1 < 6) {
                scatter_count(arg2) >= 3
            } else {
                false
            }
        } else {
            false
        }
    }

    fun take_expired<T0>(arg0: SlotCommitment<T0>) : ExpiredSlot<T0> {
        let SlotCommitment {
            id                 : v0,
            house_id           : _,
            player             : v2,
            stake              : v3,
            wager              : v4,
            game               : v5,
            reserve            : v6,
            reveal_deadline_ms : _,
        } = arg0;
        let v8 = v0;
        ExpiredSlot<T0>{
            id            : v8,
            commitment_id : 0x2::object::uid_to_inner(&v8),
            player        : v2,
            game          : v5,
            wager         : v4,
            reserve       : v6,
            fee           : v4 * 250 / 10000,
            stake         : v3,
        }
    }

    fun tidal_reward_x100(arg0: u8) : u64 {
        if (arg0 < 2) {
            0
        } else if (arg0 < 4) {
            20
        } else if (arg0 < 6) {
            30
        } else if (arg0 == 6) {
            50
        } else {
            80
        }
    }

    // decompiled from Move bytecode v7
}

