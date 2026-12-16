module 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position {
    struct CreateRewardEvent has copy, drop {
        position_id: 0x2::object::ID,
        reward_index: u64,
        reward_growth_inside: u128,
        reward_amount_owned: u64,
    }

    struct UpdateRewardEvent has copy, drop {
        position_id: 0x2::object::ID,
        reward_index: u64,
        reward_growth_inside: u128,
        reward_amount_owned: u64,
    }

    struct UpdateFeeEvent has copy, drop {
        position_id: 0x2::object::ID,
        fee_owned_a: u64,
        fee_owned_b: u64,
        fee_growth_inside_a: u128,
        fee_growth_inside_b: u128,
    }

    struct PositionManager has store {
        tick_spacing: u32,
        position_index: u64,
        positions: 0x3b3ad1c1f5aef9856bd302c9947dd210798865b4d4f54efb524ec00123931a8a::linked_table::LinkedTable<0x2::object::ID, PositionInfo>,
    }

    struct POSITION has drop {
        dummy_field: bool,
    }

    struct Position has store, key {
        id: 0x2::object::UID,
        pool: 0x2::object::ID,
        index: u64,
        coin_type_a: 0x1::type_name::TypeName,
        coin_type_b: 0x1::type_name::TypeName,
        name: 0x1::string::String,
        description: 0x1::string::String,
        url: 0x1::string::String,
        tick_lower_index: 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::I32,
        tick_upper_index: 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::I32,
        liquidity: u128,
    }

    struct PositionInfo has copy, drop, store {
        position_id: 0x2::object::ID,
        liquidity: u128,
        tick_lower_index: 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::I32,
        tick_upper_index: 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::I32,
        fee_growth_inside_a: u128,
        fee_growth_inside_b: u128,
        fee_owned_a: u64,
        fee_owned_b: u64,
        fee_remainder_a: u64,
        fee_remainder_b: u64,
        rewards: vector<PositionReward>,
    }

    struct PositionReward has copy, drop, store {
        growth_inside: u128,
        amount_owned: u64,
        remainder: u64,
    }

    public(friend) fun new(arg0: u32, arg1: &mut 0x2::tx_context::TxContext) : PositionManager {
        PositionManager{
            tick_spacing   : arg0,
            position_index : 0,
            positions      : 0x3b3ad1c1f5aef9856bd302c9947dd210798865b4d4f54efb524ec00123931a8a::linked_table::new<0x2::object::ID, PositionInfo>(arg1),
        }
    }

    fun accrue(arg0: u128, arg1: u128, arg2: u64) : (u64, u64) {
        let v0 = 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::full_math_u128::full_mul(arg0, arg1) + (arg2 as u256);
        let v1 = v0 >> 64;
        assert!(v1 <= 18446744073709551615, 923065912304623497);
        ((v1 as u64), ((v0 & 18446744073709551615) as u64))
    }

    fun borrow_mut_position_info(arg0: &mut PositionManager, arg1: 0x2::object::ID) : &mut PositionInfo {
        assert!(0x3b3ad1c1f5aef9856bd302c9947dd210798865b4d4f54efb524ec00123931a8a::linked_table::contains<0x2::object::ID, PositionInfo>(&arg0.positions, arg1), 923070870234869348);
        let v0 = 0x3b3ad1c1f5aef9856bd302c9947dd210798865b4d4f54efb524ec00123931a8a::linked_table::borrow_mut<0x2::object::ID, PositionInfo>(&mut arg0.positions, arg1);
        assert!(v0.position_id == arg1, 923070870234869348);
        v0
    }

    public fun borrow_position_info(arg0: &PositionManager, arg1: 0x2::object::ID) : &PositionInfo {
        assert!(0x3b3ad1c1f5aef9856bd302c9947dd210798865b4d4f54efb524ec00123931a8a::linked_table::contains<0x2::object::ID, PositionInfo>(&arg0.positions, arg1), 923070870234869348);
        let v0 = 0x3b3ad1c1f5aef9856bd302c9947dd210798865b4d4f54efb524ec00123931a8a::linked_table::borrow<0x2::object::ID, PositionInfo>(&arg0.positions, arg1);
        assert!(v0.position_id == arg1, 923070870234869348);
        v0
    }

    public fun check_position_tick_range(arg0: 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::I32, arg1: 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::I32, arg2: u32) {
        let v0 = if (0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::lt(arg0, arg1)) {
            if (0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick_math::is_valid_index(arg0, arg2)) {
                0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick_math::is_valid_index(arg1, arg2)
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 923846923867923746);
    }

    public(friend) fun close_position(arg0: &mut PositionManager, arg1: Position) {
        let v0 = 0x2::object::id<Position>(&arg1);
        assert!(is_empty(borrow_position_info(arg0, v0)), 93468306382406723);
        0x3b3ad1c1f5aef9856bd302c9947dd210798865b4d4f54efb524ec00123931a8a::linked_table::remove<0x2::object::ID, PositionInfo>(&mut arg0.positions, v0);
        destroy(arg1);
    }

    public(friend) fun decrease_liquidity(arg0: &mut PositionManager, arg1: &mut Position, arg2: u128, arg3: u128, arg4: u128, arg5: vector<u128>) : u128 {
        let v0 = borrow_mut_position_info(arg0, 0x2::object::id<Position>(arg1));
        if (arg2 == 0) {
            return v0.liquidity
        };
        update_fee_internal(v0, arg3, arg4);
        update_rewards_internal(v0, arg5);
        assert!(v0.liquidity >= arg2, 923879283460923860);
        v0.liquidity = v0.liquidity - arg2;
        arg1.liquidity = v0.liquidity;
        v0.liquidity
    }

    public fun description(arg0: &Position) : 0x1::string::String {
        arg0.description
    }

    fun destroy(arg0: Position) {
        let Position {
            id               : v0,
            pool             : _,
            index            : _,
            coin_type_a      : _,
            coin_type_b      : _,
            name             : _,
            description      : _,
            url              : _,
            tick_lower_index : _,
            tick_upper_index : _,
            liquidity        : _,
        } = arg0;
        0x2::object::delete(v0);
    }

    fun emit_fee_state(arg0: &PositionInfo) {
        let v0 = UpdateFeeEvent{
            position_id         : arg0.position_id,
            fee_owned_a         : arg0.fee_owned_a,
            fee_owned_b         : arg0.fee_owned_b,
            fee_growth_inside_a : arg0.fee_growth_inside_a,
            fee_growth_inside_b : arg0.fee_growth_inside_b,
        };
        0x2::event::emit<UpdateFeeEvent>(v0);
    }

    public fun fetch_positions(arg0: &PositionManager, arg1: 0x1::option::Option<0x2::object::ID>, arg2: u64) : vector<PositionInfo> {
        let v0 = 0x1::vector::empty<PositionInfo>();
        let v1 = if (0x1::option::is_none<0x2::object::ID>(&arg1)) {
            0x3b3ad1c1f5aef9856bd302c9947dd210798865b4d4f54efb524ec00123931a8a::linked_table::head<0x2::object::ID, PositionInfo>(&arg0.positions)
        } else {
            let v2 = *0x1::option::borrow<0x2::object::ID>(&arg1);
            if (!0x3b3ad1c1f5aef9856bd302c9947dd210798865b4d4f54efb524ec00123931a8a::linked_table::contains<0x2::object::ID, PositionInfo>(&arg0.positions, v2)) {
                return v0
            };
            0x1::option::some<0x2::object::ID>(v2)
        };
        let v3 = v1;
        let v4 = 0;
        while (0x1::option::is_some<0x2::object::ID>(&v3) && v4 < arg2) {
            let v5 = *0x1::option::borrow<0x2::object::ID>(&v3);
            if (!0x3b3ad1c1f5aef9856bd302c9947dd210798865b4d4f54efb524ec00123931a8a::linked_table::contains<0x2::object::ID, PositionInfo>(&arg0.positions, v5)) {
                break
            };
            let v6 = 0x3b3ad1c1f5aef9856bd302c9947dd210798865b4d4f54efb524ec00123931a8a::linked_table::borrow_node<0x2::object::ID, PositionInfo>(&arg0.positions, v5);
            0x1::vector::push_back<PositionInfo>(&mut v0, *0x3b3ad1c1f5aef9856bd302c9947dd210798865b4d4f54efb524ec00123931a8a::linked_table::borrow_value<0x2::object::ID, PositionInfo>(v6));
            v3 = 0x3b3ad1c1f5aef9856bd302c9947dd210798865b4d4f54efb524ec00123931a8a::linked_table::next<0x2::object::ID, PositionInfo>(v6);
            v4 = v4 + 1;
        };
        v0
    }

    public(friend) fun increase_liquidity(arg0: &mut PositionManager, arg1: &mut Position, arg2: u128, arg3: u128, arg4: u128, arg5: vector<u128>) : u128 {
        let v0 = borrow_mut_position_info(arg0, 0x2::object::id<Position>(arg1));
        update_fee_internal(v0, arg3, arg4);
        update_rewards_internal(v0, arg5);
        assert!(0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::math_u128::add_check(v0.liquidity, arg2), 923876923470938023);
        v0.liquidity = v0.liquidity + arg2;
        arg1.liquidity = v0.liquidity;
        v0.liquidity
    }

    public fun index(arg0: &Position) : u64 {
        arg0.index
    }

    public fun info_fee_growth_inside(arg0: &PositionInfo) : (u128, u128) {
        (arg0.fee_growth_inside_a, arg0.fee_growth_inside_b)
    }

    public fun info_fee_owned(arg0: &PositionInfo) : (u64, u64) {
        (arg0.fee_owned_a, arg0.fee_owned_b)
    }

    public fun info_liquidity(arg0: &PositionInfo) : u128 {
        arg0.liquidity
    }

    public fun info_position_id(arg0: &PositionInfo) : 0x2::object::ID {
        arg0.position_id
    }

    public fun info_rewards(arg0: &PositionInfo) : &vector<PositionReward> {
        &arg0.rewards
    }

    public fun info_tick_range(arg0: &PositionInfo) : (0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::I32, 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::I32) {
        (arg0.tick_lower_index, arg0.tick_upper_index)
    }

    fun init(arg0: POSITION, arg1: &mut 0x2::tx_context::TxContext) {
        0x2::transfer::public_transfer<0x2::package::Publisher>(0x2::package::claim<POSITION>(arg0, arg1), 0x2::tx_context::sender(arg1));
    }

    public fun inited_rewards_count(arg0: &PositionManager, arg1: 0x2::object::ID) : u64 {
        0x1::vector::length<PositionReward>(&borrow_position_info(arg0, arg1).rewards)
    }

    public fun is_empty(arg0: &PositionInfo) : bool {
        let v0 = true;
        let v1 = 0;
        while (v1 < 0x1::vector::length<PositionReward>(&arg0.rewards)) {
            let v2 = 0x1::vector::borrow<PositionReward>(&arg0.rewards, v1).amount_owned == 0;
            v0 = v2;
            if (!v2) {
                break
            };
            v1 = v1 + 1;
        };
        arg0.liquidity == 0 && arg0.fee_owned_a == 0 && arg0.fee_owned_b == 0 && v0
    }

    public fun is_position_exist(arg0: &PositionManager, arg1: 0x2::object::ID) : bool {
        0x3b3ad1c1f5aef9856bd302c9947dd210798865b4d4f54efb524ec00123931a8a::linked_table::contains<0x2::object::ID, PositionInfo>(&arg0.positions, arg1)
    }

    public fun liquidity(arg0: &Position) : u128 {
        arg0.liquidity
    }

    public fun name(arg0: &Position) : 0x1::string::String {
        arg0.name
    }

    fun new_position_name(arg0: u64, arg1: u64) : 0x1::string::String {
        let v0 = 0x1::string::utf8(b"YetiSwap position:");
        0x1::string::append(&mut v0, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::utils::str(arg0));
        0x1::string::append_utf8(&mut v0, b"-");
        0x1::string::append(&mut v0, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::utils::str(arg1));
        v0
    }

    public(friend) fun open_position<T0, T1>(arg0: &mut PositionManager, arg1: 0x2::object::ID, arg2: u64, arg3: 0x1::string::String, arg4: 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::I32, arg5: 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::I32, arg6: &mut 0x2::tx_context::TxContext) : Position {
        check_position_tick_range(arg4, arg5, arg0.tick_spacing);
        let v0 = arg0.position_index + 1;
        let v1 = Position{
            id               : 0x2::object::new(arg6),
            pool             : arg1,
            index            : v0,
            coin_type_a      : 0x1::type_name::with_defining_ids<T0>(),
            coin_type_b      : 0x1::type_name::with_defining_ids<T1>(),
            name             : new_position_name(arg2, v0),
            description      : 0x1::string::utf8(b"YetiSwap Liquidity Position"),
            url              : arg3,
            tick_lower_index : arg4,
            tick_upper_index : arg5,
            liquidity        : 0,
        };
        let v2 = 0x2::object::id<Position>(&v1);
        let v3 = PositionInfo{
            position_id         : v2,
            liquidity           : 0,
            tick_lower_index    : arg4,
            tick_upper_index    : arg5,
            fee_growth_inside_a : 0,
            fee_growth_inside_b : 0,
            fee_owned_a         : 0,
            fee_owned_b         : 0,
            fee_remainder_a     : 0,
            fee_remainder_b     : 0,
            rewards             : 0x1::vector::empty<PositionReward>(),
        };
        0x3b3ad1c1f5aef9856bd302c9947dd210798865b4d4f54efb524ec00123931a8a::linked_table::push_back<0x2::object::ID, PositionInfo>(&mut arg0.positions, v2, v3);
        arg0.position_index = v0;
        v1
    }

    public fun pool_id(arg0: &Position) : 0x2::object::ID {
        arg0.pool
    }

    public(friend) fun reset_fee(arg0: &mut PositionManager, arg1: 0x2::object::ID) : (u64, u64) {
        let v0 = borrow_mut_position_info(arg0, arg1);
        take_fee_owned(v0)
    }

    public(friend) fun reset_rewarder(arg0: &mut PositionManager, arg1: 0x2::object::ID, arg2: u64) : u64 {
        let v0 = borrow_mut_position_info(arg0, arg1);
        take_reward_owned(v0, arg2)
    }

    public fun reward_amount_owned(arg0: &PositionReward) : u64 {
        arg0.amount_owned
    }

    public fun reward_growth_inside(arg0: &PositionReward) : u128 {
        arg0.growth_inside
    }

    public(friend) fun rewards_amount_owned(arg0: &PositionManager, arg1: 0x2::object::ID) : vector<u64> {
        let v0 = info_rewards(borrow_position_info(arg0, arg1));
        let v1 = 0;
        let v2 = vector[];
        while (v1 < 0x1::vector::length<PositionReward>(v0)) {
            0x1::vector::push_back<u64>(&mut v2, reward_amount_owned(0x1::vector::borrow<PositionReward>(v0, v1)));
            v1 = v1 + 1;
        };
        v2
    }

    public fun set_display(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0x2::display_registry::DisplayRegistry, arg2: &mut 0x2::package::Publisher, arg3: 0x1::string::String, arg4: 0x1::string::String, arg5: 0x1::string::String, arg6: 0x1::string::String, arg7: 0x1::string::String, arg8: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::package::from_module<Position>(arg2), 985489328434574338);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::checked_package_version(arg0);
        let (v0, v1) = 0x2::display_registry::new_with_publisher<Position>(arg1, arg2, arg8);
        let v2 = v1;
        let v3 = v0;
        let v4 = vector[b"name", b"coin_a", b"coin_b", b"link", b"image_url", b"description", b"project_url", b"creator"];
        let v5 = 0x1::vector::empty<0x1::string::String>();
        let v6 = &mut v5;
        0x1::vector::push_back<0x1::string::String>(v6, 0x1::string::utf8(b"{name}"));
        0x1::vector::push_back<0x1::string::String>(v6, 0x1::string::utf8(b"{coin_type_a.name}"));
        0x1::vector::push_back<0x1::string::String>(v6, 0x1::string::utf8(b"{coin_type_b.name}"));
        0x1::vector::push_back<0x1::string::String>(v6, arg4);
        0x1::vector::push_back<0x1::string::String>(v6, arg5);
        0x1::vector::push_back<0x1::string::String>(v6, arg3);
        0x1::vector::push_back<0x1::string::String>(v6, arg6);
        0x1::vector::push_back<0x1::string::String>(v6, arg7);
        let v7 = 0;
        while (v7 < 0x1::vector::length<vector<u8>>(&v4)) {
            0x2::display_registry::set<Position>(&mut v3, &v2, 0x1::string::utf8(*0x1::vector::borrow<vector<u8>>(&v4, v7)), *0x1::vector::borrow<0x1::string::String>(&v5, v7));
            v7 = v7 + 1;
        };
        0x2::display_registry::share<Position>(v3);
        0x2::transfer::public_transfer<0x2::display_registry::DisplayCap<Position>>(v2, 0x2::tx_context::sender(arg8));
    }

    fun take_fee_owned(arg0: &mut PositionInfo) : (u64, u64) {
        let v0 = arg0.fee_owned_a;
        let v1 = arg0.fee_owned_b;
        arg0.fee_owned_a = 0;
        arg0.fee_owned_b = 0;
        if (v0 > 0 || v1 > 0) {
            emit_fee_state(arg0);
        };
        (v0, v1)
    }

    fun take_reward_owned(arg0: &mut PositionInfo, arg1: u64) : u64 {
        let v0 = 0x1::vector::borrow_mut<PositionReward>(&mut arg0.rewards, arg1);
        let v1 = v0.amount_owned;
        v0.amount_owned = 0;
        if (v1 > 0) {
            let v2 = UpdateRewardEvent{
                position_id          : arg0.position_id,
                reward_index         : arg1,
                reward_growth_inside : v0.growth_inside,
                reward_amount_owned  : 0,
            };
            0x2::event::emit<UpdateRewardEvent>(v2);
        };
        v1
    }

    public fun tick_range(arg0: &Position) : (0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::I32, 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::I32) {
        (arg0.tick_lower_index, arg0.tick_upper_index)
    }

    public(friend) fun update_and_reset_fee(arg0: &mut PositionManager, arg1: 0x2::object::ID, arg2: u128, arg3: u128) : (u64, u64) {
        let v0 = borrow_mut_position_info(arg0, arg1);
        update_fee_internal(v0, arg2, arg3);
        take_fee_owned(v0)
    }

    public(friend) fun update_and_reset_rewards(arg0: &mut PositionManager, arg1: 0x2::object::ID, arg2: vector<u128>, arg3: u64) : u64 {
        assert!(0x1::vector::length<u128>(&arg2) > arg3, 932047692306234633);
        let v0 = borrow_mut_position_info(arg0, arg1);
        update_rewards_internal(v0, arg2);
        take_reward_owned(v0, arg3)
    }

    public(friend) fun update_fee(arg0: &mut PositionManager, arg1: 0x2::object::ID, arg2: u128, arg3: u128) : (u64, u64) {
        let v0 = borrow_mut_position_info(arg0, arg1);
        update_fee_internal(v0, arg2, arg3);
        info_fee_owned(v0)
    }

    fun update_fee_internal(arg0: &mut PositionInfo, arg1: u128, arg2: u128) {
        if (arg1 == arg0.fee_growth_inside_a && arg2 == arg0.fee_growth_inside_b) {
            return
        };
        let (v0, v1) = accrue(0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::math_u128::wrapping_sub(arg1, arg0.fee_growth_inside_a), arg0.liquidity, arg0.fee_remainder_a);
        let (v2, v3) = accrue(0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::math_u128::wrapping_sub(arg2, arg0.fee_growth_inside_b), arg0.liquidity, arg0.fee_remainder_b);
        assert!(0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::math_u64::add_check(arg0.fee_owned_a, v0), 923065912304623497);
        assert!(0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::math_u64::add_check(arg0.fee_owned_b, v2), 923065912304623497);
        arg0.fee_owned_a = arg0.fee_owned_a + v0;
        arg0.fee_owned_b = arg0.fee_owned_b + v2;
        arg0.fee_remainder_a = v1;
        arg0.fee_remainder_b = v3;
        arg0.fee_growth_inside_a = arg1;
        arg0.fee_growth_inside_b = arg2;
        emit_fee_state(arg0);
    }

    public(friend) fun update_rewards(arg0: &mut PositionManager, arg1: 0x2::object::ID, arg2: vector<u128>) : vector<u64> {
        let v0 = borrow_mut_position_info(arg0, arg1);
        update_rewards_internal(v0, arg2);
        let v1 = info_rewards(v0);
        let v2 = 0;
        let v3 = vector[];
        while (v2 < 0x1::vector::length<PositionReward>(v1)) {
            0x1::vector::push_back<u64>(&mut v3, reward_amount_owned(0x1::vector::borrow<PositionReward>(v1, v2)));
            v2 = v2 + 1;
        };
        v3
    }

    fun update_rewards_internal(arg0: &mut PositionInfo, arg1: vector<u128>) {
        let v0 = 0;
        while (v0 < 0x1::vector::length<u128>(&arg1)) {
            let v1 = *0x1::vector::borrow<u128>(&arg1, v0);
            if (0x1::vector::length<PositionReward>(&arg0.rewards) > v0) {
                let v2 = 0x1::vector::borrow_mut<PositionReward>(&mut arg0.rewards, v0);
                if (v2.growth_inside != v1) {
                    let (v3, v4) = accrue(0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::math_u128::wrapping_sub(v1, v2.growth_inside), arg0.liquidity, v2.remainder);
                    assert!(0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::math_u64::add_check(v2.amount_owned, v3), 923065912304623497);
                    v2.growth_inside = v1;
                    v2.amount_owned = v2.amount_owned + v3;
                    v2.remainder = v4;
                    let v5 = UpdateRewardEvent{
                        position_id          : arg0.position_id,
                        reward_index         : v0,
                        reward_growth_inside : v2.growth_inside,
                        reward_amount_owned  : v2.amount_owned,
                    };
                    0x2::event::emit<UpdateRewardEvent>(v5);
                };
            } else {
                let (v6, v7) = accrue(v1, arg0.liquidity, 0);
                let v8 = PositionReward{
                    growth_inside : v1,
                    amount_owned  : v6,
                    remainder     : v7,
                };
                let v9 = CreateRewardEvent{
                    position_id          : arg0.position_id,
                    reward_index         : v0,
                    reward_growth_inside : v8.growth_inside,
                    reward_amount_owned  : v8.amount_owned,
                };
                0x2::event::emit<CreateRewardEvent>(v9);
                0x1::vector::push_back<PositionReward>(&mut arg0.rewards, v8);
            };
            v0 = v0 + 1;
        };
    }

    public fun url(arg0: &Position) : 0x1::string::String {
        arg0.url
    }

    public fun validate_position_exists(arg0: &PositionManager, arg1: 0x2::object::ID) {
        assert!(0x3b3ad1c1f5aef9856bd302c9947dd210798865b4d4f54efb524ec00123931a8a::linked_table::contains<0x2::object::ID, PositionInfo>(&arg0.positions, arg1), 923070870234869348);
        assert!(0x3b3ad1c1f5aef9856bd302c9947dd210798865b4d4f54efb524ec00123931a8a::linked_table::borrow<0x2::object::ID, PositionInfo>(&arg0.positions, arg1).position_id == arg1, 923070870234869348);
    }

    // decompiled from Move bytecode v7
}

