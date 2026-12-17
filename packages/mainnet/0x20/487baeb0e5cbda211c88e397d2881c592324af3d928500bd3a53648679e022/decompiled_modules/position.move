module 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position {
    struct Position<phantom T0, phantom T1> has store, key {
        id: 0x2::object::UID,
        pool_id: 0x2::object::ID,
    }

    struct PositionManager has store {
        positions: 0x2::linked_table::LinkedTable<0x2::object::ID, PositionInfo>,
    }

    struct PositionInfo has copy, drop, store {
        position_id: 0x2::object::ID,
        tick_lower: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32,
        tick_upper: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32,
        liquidity: u128,
        fee_growth_inside_0_last_x64: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth,
        fee_growth_inside_1_last_x64: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth,
        fee_owed_0: u64,
        fee_owed_1: u64,
        rewards_growth_inside_last: vector<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth>,
        rewards_owed: vector<u128>,
        totals: PositionTotals,
    }

    struct PositionTotals has copy, drop, store {
        fees_paid_0: u256,
        fees_paid_1: u256,
        principal_deposited_0: u256,
        principal_deposited_1: u256,
        principal_withdrawn_0: u256,
        principal_withdrawn_1: u256,
        rewards_claimed: vector<u256>,
    }

    public fun contains(arg0: &PositionManager, arg1: 0x2::object::ID) : bool {
        0x2::linked_table::contains<0x2::object::ID, PositionInfo>(&arg0.positions, arg1)
    }

    public fun fees_owed(arg0: &PositionInfo) : (u64, u64) {
        (arg0.fee_owed_0, arg0.fee_owed_1)
    }

    fun accrue_rewards(arg0: &mut PositionInfo, arg1: u128, arg2: &vector<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth>) {
        let v0 = 0x1::vector::length<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth>(arg2);
        while (0x1::vector::length<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth>(&arg0.rewards_growth_inside_last) < v0) {
            0x1::vector::push_back<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth>(&mut arg0.rewards_growth_inside_last, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::zero());
            0x1::vector::push_back<u128>(&mut arg0.rewards_owed, 0);
            0x1::vector::push_back<u256>(&mut arg0.totals.rewards_claimed, 0);
        };
        let v1 = 0;
        while (v1 < v0) {
            *0x1::vector::borrow_mut<u128>(&mut arg0.rewards_owed, v1) = *0x1::vector::borrow<u128>(&arg0.rewards_owed, v1) + 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::owed_x64(0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::sub(*0x1::vector::borrow<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth>(arg2, v1), *0x1::vector::borrow<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth>(&arg0.rewards_growth_inside_last, v1)), arg1);
            *0x1::vector::borrow_mut<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth>(&mut arg0.rewards_growth_inside_last, v1) = *0x1::vector::borrow<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth>(arg2, v1);
            v1 = v1 + 1;
        };
    }

    public fun assert_belongs_to<T0, T1>(arg0: &Position<T0, T1>, arg1: 0x2::object::ID) {
        assert!(arg0.pool_id == arg1, 13835059953657708545);
    }

    public fun borrow_info(arg0: &PositionManager, arg1: 0x2::object::ID) : &PositionInfo {
        assert!(0x2::linked_table::contains<0x2::object::ID, PositionInfo>(&arg0.positions, arg1), 13835903206062161927);
        0x2::linked_table::borrow<0x2::object::ID, PositionInfo>(&arg0.positions, arg1)
    }

    public(friend) fun borrow_mut_info<T0, T1>(arg0: &mut PositionManager, arg1: &mut Position<T0, T1>) : &mut PositionInfo {
        let v0 = 0x2::object::id<Position<T0, T1>>(arg1);
        assert!(0x2::linked_table::contains<0x2::object::ID, PositionInfo>(&arg0.positions, v0), 13835903167407456263);
        0x2::linked_table::borrow_mut<0x2::object::ID, PositionInfo>(&mut arg0.positions, v0)
    }

    public(friend) fun close<T0, T1>(arg0: &mut PositionManager, arg1: Position<T0, T1>) : PositionInfo {
        let Position {
            id      : v0,
            pool_id : _,
        } = arg1;
        let v2 = v0;
        let v3 = 0x2::object::uid_to_inner(&v2);
        assert!(0x2::linked_table::contains<0x2::object::ID, PositionInfo>(&arg0.positions, v3), 13835903060033273863);
        let v4 = 0x2::linked_table::remove<0x2::object::ID, PositionInfo>(&mut arg0.positions, v3);
        assert!(v4.liquidity == 0, 13835340118669524995);
        assert!(!has_unclaimed_rewards(&v4), 13835621602236301317);
        assert!(v4.fee_owed_0 == 0 && v4.fee_owed_1 == 0, 13836466031461793803);
        0x2::object::delete(v2);
        v4
    }

    public fun count(arg0: &PositionManager) : u64 {
        0x2::linked_table::length<0x2::object::ID, PositionInfo>(&arg0.positions)
    }

    public fun fee_growth_inside_last(arg0: &PositionInfo) : (0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth) {
        (arg0.fee_growth_inside_0_last_x64, arg0.fee_growth_inside_1_last_x64)
    }

    public fun fees_paid(arg0: &PositionTotals) : (u256, u256) {
        (arg0.fees_paid_0, arg0.fees_paid_1)
    }

    public fun fetch(arg0: &PositionManager, arg1: 0x1::option::Option<0x2::object::ID>, arg2: u64) : (vector<PositionInfo>, 0x1::option::Option<0x2::object::ID>) {
        assert!(arg2 <= 100, 13836184809888022537);
        let v0 = if (0x1::option::is_some<0x2::object::ID>(&arg1)) {
            assert!(0x2::linked_table::contains<0x2::object::ID, PositionInfo>(&arg0.positions, *0x1::option::borrow<0x2::object::ID>(&arg1)), 13835903347796082695);
            arg1
        } else {
            *0x2::linked_table::front<0x2::object::ID, PositionInfo>(&arg0.positions)
        };
        let v1 = v0;
        let v2 = 0x1::vector::empty<PositionInfo>();
        while (0x1::option::is_some<0x2::object::ID>(&v1) && 0x1::vector::length<PositionInfo>(&v2) < arg2) {
            let v3 = *0x1::option::borrow<0x2::object::ID>(&v1);
            0x1::vector::push_back<PositionInfo>(&mut v2, *0x2::linked_table::borrow<0x2::object::ID, PositionInfo>(&arg0.positions, v3));
            v1 = *0x2::linked_table::next<0x2::object::ID, PositionInfo>(&arg0.positions, v3);
        };
        (v2, v1)
    }

    public fun has_unclaimed_rewards(arg0: &PositionInfo) : bool {
        let v0 = 0;
        while (v0 < 0x1::vector::length<u128>(&arg0.rewards_owed)) {
            if (*0x1::vector::borrow<u128>(&arg0.rewards_owed, v0) >> 64 > 0) {
                return true
            };
            v0 = v0 + 1;
        };
        false
    }

    public fun is_empty(arg0: &PositionInfo) : bool {
        arg0.liquidity == 0
    }

    public fun liquidity(arg0: &PositionInfo) : u128 {
        arg0.liquidity
    }

    public fun max_fetch_limit() : u64 {
        100
    }

    fun new_info(arg0: 0x2::object::ID, arg1: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32, arg2: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32) : PositionInfo {
        let v0 = PositionTotals{
            fees_paid_0           : 0,
            fees_paid_1           : 0,
            principal_deposited_0 : 0,
            principal_deposited_1 : 0,
            principal_withdrawn_0 : 0,
            principal_withdrawn_1 : 0,
            rewards_claimed       : vector[],
        };
        PositionInfo{
            position_id                  : arg0,
            tick_lower                   : arg1,
            tick_upper                   : arg2,
            liquidity                    : 0,
            fee_growth_inside_0_last_x64 : 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::zero(),
            fee_growth_inside_1_last_x64 : 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::zero(),
            fee_owed_0                   : 0,
            fee_owed_1                   : 0,
            rewards_growth_inside_last   : 0x1::vector::empty<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth>(),
            rewards_owed                 : vector[],
            totals                       : v0,
        }
    }

    public(friend) fun new_manager(arg0: &mut 0x2::tx_context::TxContext) : PositionManager {
        PositionManager{positions: 0x2::linked_table::new<0x2::object::ID, PositionInfo>(arg0)}
    }

    public(friend) fun open<T0, T1>(arg0: &mut PositionManager, arg1: 0x2::object::ID, arg2: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32, arg3: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32, arg4: &mut 0x2::tx_context::TxContext) : Position<T0, T1> {
        let v0 = Position<T0, T1>{
            id      : 0x2::object::new(arg4),
            pool_id : arg1,
        };
        let v1 = 0x2::object::id<Position<T0, T1>>(&v0);
        0x2::linked_table::push_back<0x2::object::ID, PositionInfo>(&mut arg0.positions, v1, new_info(v1, arg2, arg3));
        v0
    }

    public fun pool_id<T0, T1>(arg0: &Position<T0, T1>) : 0x2::object::ID {
        arg0.pool_id
    }

    public fun position_id(arg0: &PositionInfo) : 0x2::object::ID {
        arg0.position_id
    }

    public fun principal_deposited(arg0: &PositionTotals) : (u256, u256) {
        (arg0.principal_deposited_0, arg0.principal_deposited_1)
    }

    public fun principal_withdrawn(arg0: &PositionTotals) : (u256, u256) {
        (arg0.principal_withdrawn_0, arg0.principal_withdrawn_1)
    }

    public fun range(arg0: &PositionInfo) : (0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32) {
        (arg0.tick_lower, arg0.tick_upper)
    }

    public(friend) fun record_deposit(arg0: &mut PositionInfo, arg1: u64, arg2: u64) {
        arg0.totals.principal_deposited_0 = arg0.totals.principal_deposited_0 + (arg1 as u256);
        arg0.totals.principal_deposited_1 = arg0.totals.principal_deposited_1 + (arg2 as u256);
    }

    public(friend) fun record_withdrawal(arg0: &mut PositionInfo, arg1: u64, arg2: u64) {
        arg0.totals.principal_withdrawn_0 = arg0.totals.principal_withdrawn_0 + (arg1 as u256);
        arg0.totals.principal_withdrawn_1 = arg0.totals.principal_withdrawn_1 + (arg2 as u256);
    }

    public(friend) fun residual_rewards(arg0: &PositionInfo) : vector<u128> {
        arg0.rewards_owed
    }

    public fun reward_owed_at(arg0: &PositionInfo, arg1: u64) : u64 {
        if (arg1 < 0x1::vector::length<u128>(&arg0.rewards_owed)) {
            ((*0x1::vector::borrow<u128>(&arg0.rewards_owed, arg1) >> 64) as u64)
        } else {
            0
        }
    }

    public fun rewards_claimed(arg0: &PositionTotals) : vector<u256> {
        arg0.rewards_claimed
    }

    public fun rewards_owed(arg0: &PositionInfo) : vector<u64> {
        let v0 = vector[];
        let v1 = 0;
        while (v1 < 0x1::vector::length<u128>(&arg0.rewards_owed)) {
            0x1::vector::push_back<u64>(&mut v0, ((*0x1::vector::borrow<u128>(&arg0.rewards_owed, v1) >> 64) as u64));
            v1 = v1 + 1;
        };
        v0
    }

    public fun rewards_owed_x64(arg0: &PositionInfo) : vector<u128> {
        arg0.rewards_owed
    }

    public(friend) fun take_fees(arg0: &mut PositionInfo) : (u64, u64) {
        let v0 = arg0.fee_owed_0;
        let v1 = arg0.fee_owed_1;
        arg0.fee_owed_0 = 0;
        arg0.fee_owed_1 = 0;
        arg0.totals.fees_paid_0 = arg0.totals.fees_paid_0 + (v0 as u256);
        arg0.totals.fees_paid_1 = arg0.totals.fees_paid_1 + (v1 as u256);
        (v0, v1)
    }

    public(friend) fun take_reward(arg0: &mut PositionInfo, arg1: u64) : u64 {
        if (arg1 >= 0x1::vector::length<u128>(&arg0.rewards_owed)) {
            return 0
        };
        let v0 = *0x1::vector::borrow<u128>(&arg0.rewards_owed, arg1);
        let v1 = ((v0 >> 64) as u64);
        *0x1::vector::borrow_mut<u128>(&mut arg0.rewards_owed, arg1) = v0 - ((v1 as u128) << 64);
        *0x1::vector::borrow_mut<u256>(&mut arg0.totals.rewards_claimed, arg1) = *0x1::vector::borrow<u256>(&arg0.totals.rewards_claimed, arg1) + (v1 as u256);
        v1
    }

    public fun tick_lower(arg0: &PositionInfo) : 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32 {
        arg0.tick_lower
    }

    public fun tick_upper(arg0: &PositionInfo) : 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32 {
        arg0.tick_upper
    }

    public fun totals(arg0: &PositionInfo) : PositionTotals {
        arg0.totals
    }

    public(friend) fun update(arg0: &mut PositionInfo, arg1: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i128::I128, arg2: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth, arg3: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth, arg4: &vector<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth>) : (u64, u64) {
        let v0 = arg0.liquidity;
        arg0.liquidity = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::liquidity_math::add_delta(v0, arg1);
        let v1 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::fees_owed(0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::sub(arg2, arg0.fee_growth_inside_0_last_x64), v0);
        let v2 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::fees_owed(0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::sub(arg3, arg0.fee_growth_inside_1_last_x64), v0);
        arg0.fee_growth_inside_0_last_x64 = arg2;
        arg0.fee_growth_inside_1_last_x64 = arg3;
        arg0.fee_owed_0 = arg0.fee_owed_0 + v1;
        arg0.fee_owed_1 = arg0.fee_owed_1 + v2;
        accrue_rewards(arg0, v0, arg4);
        (v1, v2)
    }

    public(friend) fun update_rewards(arg0: &mut PositionInfo, arg1: &vector<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth>) {
        let v0 = arg0.liquidity;
        accrue_rewards(arg0, v0, arg1);
    }

    // decompiled from Move bytecode v7
}

