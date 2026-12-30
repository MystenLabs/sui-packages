module 0x3f139f81d47679ce20779e66df56d59e25d772c48a32082817b9193dc3d32205::trade {
    struct Admin has key {
        id: 0x2::object::UID,
        created: bool,
    }

    struct Reporter has key {
        id: 0x2::object::UID,
        market: 0x2::object::ID,
    }

    struct Market<phantom T0, phantom T1> has key {
        id: 0x2::object::UID,
        price: u64,
        day_open: u64,
        updated_ms: u64,
        quote_ms: u64,
        max_age_ms: u64,
        buy_fees: 0x2::balance::Balance<T1>,
        sell_fees: 0x2::balance::Balance<T1>,
        profit_fees: 0x2::balance::Balance<T1>,
        records: 0x2::table::Table<address, bool>,
        accounts: 0x2::table::Table<address, Holding>,
    }

    struct Holding has drop, store {
        units: u64,
        principal: u64,
        gifts: u64,
    }

    struct Position<phantom T0> has key {
        id: 0x2::object::UID,
        market: 0x2::object::ID,
        tokens: 0x2::balance::Balance<T0>,
        path: vector<address>,
        return_basis: u64,
        earned: bool,
    }

    struct Permit<phantom T0> has key {
        id: 0x2::object::UID,
        market: 0x2::object::ID,
        holder: address,
        units: u64,
        cost: u64,
    }

    struct StakedLot has drop, store {
        units: u64,
        basis: u64,
        path: vector<address>,
        earned: bool,
    }

    struct Bought has copy, drop {
        market: 0x2::object::ID,
        holder: address,
        position: 0x2::object::ID,
        units: u64,
        cost: u64,
        buy_fee: u64,
    }

    struct Given has copy, drop {
        market: 0x2::object::ID,
        sender: address,
        recipient: address,
        units: u64,
        returned: bool,
    }

    struct Sold has copy, drop {
        market: 0x2::object::ID,
        holder: address,
        units: u64,
        gross: u64,
        profit_sold: u64,
        principal_sold: u64,
        remaining_principal: u64,
        gifted_units: u64,
        gifted_gross: u64,
        sell_bps: u64,
        sell_fee: u64,
        profit_fee: u64,
        net: u64,
    }

    fun allocate_mixed(arg0: &mut Holding, arg1: u64, arg2: u64, arg3: u64, arg4: u64) : (u64, u64, u64) {
        assert!(arg1 > 0 && arg2 == 0x1::u64::min(arg1, arg0.gifts), 2);
        arg0.gifts = arg0.gifts - arg2;
        if (arg1 == arg2) {
            return (arg3, 0, arg3)
        };
        let v0 = (((arg3 as u128) * (arg2 as u128) / (arg1 as u128)) as u64);
        let (v1, v2) = allocate_sale(arg0, arg1 - arg2, arg3 - v0, arg4);
        (v0 + v1, v2, v0)
    }

    fun allocate_sale(arg0: &mut Holding, arg1: u64, arg2: u64, arg3: u64) : (u64, u64) {
        assert!(arg1 > 0 && arg1 <= arg0.units, 2);
        arg0.units = arg0.units - arg1;
        let v0 = 0x1::u64::min((((arg0.principal as u128) - 0x1::u128::min((arg0.units as u128) * (arg3 as u128) / 1000000000, (arg0.principal as u128))) as u64), arg2);
        let v1 = if (arg0.units == 0) {
            0
        } else {
            arg0.principal - v0
        };
        arg0.principal = v1;
        (arg2 - v0, v0)
    }

    public fun approve<T0, T1>(arg0: &Admin, arg1: &mut Market<T0, T1>, arg2: address, arg3: address, arg4: u64, arg5: u64, arg6: &mut 0x2::tx_context::TxContext) {
        assert!(arg4 > 0 && !0x2::table::contains<address, bool>(&arg1.records, arg2), 5);
        0x2::table::add<address, bool>(&mut arg1.records, arg2, true);
        let v0 = Permit<T0>{
            id     : 0x2::object::new(arg6),
            market : 0x2::object::id<Market<T0, T1>>(arg1),
            holder : arg3,
            units  : arg4,
            cost   : arg5,
        };
        0x2::transfer::transfer<Permit<T0>>(v0, arg3);
    }

    public fun buy<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut Market<T0, T1>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, 0x2::sui::SUI>, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, 0x2::sui::SUI>, arg4: 0x2::coin::Coin<T1>, arg5: u64, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        check_pools<T0, T1>(arg2, arg3);
        let v0 = 0x2::coin::value<T1>(&arg4);
        let v1 = 0x2::coin::into_balance<T1>(arg4);
        let v2 = &mut v1;
        let v3 = &mut arg1.buy_fees;
        let v4 = collect_buy_fee<T1>(v2, v3);
        let v5 = from_sui<T0>(arg0, arg2, to_sui<T1>(arg0, arg3, v1, arg6), arg6);
        let v6 = 0x2::balance::value<T0>(&v5);
        assert!(arg5 > 0 && v6 >= arg5, 3);
        let v7 = 0x2::object::id<Market<T0, T1>>(arg1);
        let v8 = &mut arg1.accounts;
        credit(v8, 0x2::tx_context::sender(arg7), v6, v0);
        let v9 = Position<T0>{
            id           : 0x2::object::new(arg7),
            market       : v7,
            tokens       : v5,
            path         : vector[],
            return_basis : 0,
            earned       : false,
        };
        let v10 = Bought{
            market   : v7,
            holder   : 0x2::tx_context::sender(arg7),
            position : 0x2::object::id<Position<T0>>(&v9),
            units    : v6,
            cost     : v0,
            buy_fee  : v4,
        };
        0x2::event::emit<Bought>(v10);
        0x2::transfer::transfer<Position<T0>>(v9, 0x2::tx_context::sender(arg7));
    }

    fun check_pools<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, 0x2::sui::SUI>, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, 0x2::sui::SUI>) {
        assert!(0x2::object::id_address<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, 0x2::sui::SUI>>(arg0) == @0xc383336beb4b5ec4fedb67dfdf36f2c127f5d544ba93cc9872e47686900dc175 && 0x2::object::id_address<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, 0x2::sui::SUI>>(arg1) == @0x51e883ba7c0b566a26cbc8a94cd33eb0abd418a77cc1e60ad22fd9b1f29cd2ab, 1);
    }

    fun check_quote(arg0: u64, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: u64) {
        let v0 = if (arg0 > 0) {
            if (arg1 > 0) {
                arg5 > 0
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 4);
        let v1 = if (arg2 <= arg3) {
            if (arg3 <= arg4) {
                if (arg4 - arg2 <= arg5) {
                    arg3 / 86400000 == arg4 / 86400000
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 4);
    }

    fun collect_buy_fee<T0>(arg0: &mut 0x2::balance::Balance<T0>, arg1: &mut 0x2::balance::Balance<T0>) : u64 {
        let v0 = (((0x2::balance::value<T0>(arg0) as u128) * 350 / 10000) as u64);
        0x2::balance::join<T0>(arg1, 0x2::balance::split<T0>(arg0, v0));
        v0
    }

    public fun create<T0, T1>(arg0: &mut Admin, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, 0x2::sui::SUI>, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, 0x2::sui::SUI>, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: address, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) {
        check_pools<T0, T1>(arg1, arg2);
        assert!(!arg0.created, 4);
        check_quote(arg3, arg4, arg5, arg6, 0x2::clock::timestamp_ms(arg9), arg7);
        arg0.created = true;
        let v0 = 0x2::object::new(arg10);
        let v1 = Reporter{
            id     : 0x2::object::new(arg10),
            market : 0x2::object::uid_to_inner(&v0),
        };
        0x2::transfer::transfer<Reporter>(v1, arg8);
        let v2 = Market<T0, T1>{
            id          : v0,
            price       : arg3,
            day_open    : arg4,
            updated_ms  : arg5,
            quote_ms    : arg6,
            max_age_ms  : arg7,
            buy_fees    : 0x2::balance::zero<T1>(),
            sell_fees   : 0x2::balance::zero<T1>(),
            profit_fees : 0x2::balance::zero<T1>(),
            records     : 0x2::table::new<address, bool>(arg10),
            accounts    : 0x2::table::new<address, Holding>(arg10),
        };
        0x2::transfer::share_object<Market<T0, T1>>(v2);
    }

    fun credit(arg0: &mut 0x2::table::Table<address, Holding>, arg1: address, arg2: u64, arg3: u64) {
        if (!0x2::table::contains<address, Holding>(arg0, arg1)) {
            let v0 = Holding{
                units     : 0,
                principal : 0,
                gifts     : 0,
            };
            0x2::table::add<address, Holding>(arg0, arg1, v0);
        };
        let v1 = 0x2::table::borrow_mut<address, Holding>(arg0, arg1);
        v1.units = v1.units + arg2;
        v1.principal = v1.principal + arg3;
    }

    fun fees(arg0: u64, arg1: u64, arg2: u64, arg3: u64) : (u64, u64, u64, u64) {
        let v0 = ((arg1 - 0x1::u64::min(arg0, arg1)) as u128) * 10000 / (arg1 as u128);
        let v1 = if (v0 >= 3000) {
            2000
        } else if (v0 >= 2000) {
            1500
        } else if (v0 >= 1000) {
            1000
        } else {
            350
        };
        let v2 = arg3 / 10;
        let v3 = arg2 - v2;
        let v4 = (((v3 as u128) * (v1 as u128) / 10000) as u64);
        (v1, v4, v2, v3 - v4)
    }

    fun finish<T0>(arg0: Position<T0>, arg1: address) {
        if (0x2::balance::value<T0>(&arg0.tokens) > 0) {
            0x2::transfer::transfer<Position<T0>>(arg0, arg1);
        } else {
            let Position {
                id           : v0,
                market       : _,
                tokens       : v2,
                path         : _,
                return_basis : v4,
                earned       : _,
            } = arg0;
            assert!(v4 == 0, 2);
            0x2::balance::destroy_zero<T0>(v2);
            0x2::object::delete(v0);
        };
    }

    fun from_sui<T0>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, 0x2::sui::SUI>, arg2: 0x2::balance::Balance<0x2::sui::SUI>, arg3: &0x2::clock::Clock) : 0x2::balance::Balance<T0> {
        let v0 = 0x2::balance::value<0x2::sui::SUI>(&arg2);
        let (v1, v2, v3) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, 0x2::sui::SUI>(arg0, arg1, false, true, v0, 79226673515401279992447579055, arg3);
        let v4 = v3;
        let v5 = v1;
        let v6 = if (v0 > 0) {
            if (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, 0x2::sui::SUI>(&v4) == v0) {
                0x2::balance::value<T0>(&v5) > 0
            } else {
                false
            }
        } else {
            false
        };
        assert!(v6, 2);
        0x2::balance::destroy_zero<0x2::sui::SUI>(v2);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, 0x2::sui::SUI>(arg0, arg1, 0x2::balance::zero<T0>(), arg2, v4);
        v5
    }

    fun gift_basis(arg0: &mut Holding, arg1: u64) : u64 {
        assert!(arg1 > 0 && arg1 <= arg0.units, 2);
        let v0 = (((arg0.principal as u128) * (arg1 as u128) / (arg0.units as u128)) as u64);
        arg0.principal = arg0.principal - v0;
        arg0.units = arg0.units - arg1;
        v0
    }

    public fun give<T0, T1>(arg0: &mut Market<T0, T1>, arg1: Position<T0>, arg2: u64, arg3: address, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(arg1.market == 0x2::object::id<Market<T0, T1>>(arg0), 1);
        let v0 = !0x1::vector::is_empty<address>(&arg1.path) && *0x1::vector::borrow<address>(&arg1.path, 0x1::vector::length<address>(&arg1.path) - 1) == arg3;
        let v1 = &mut arg0.accounts;
        let v2 = &mut arg1;
        let v3 = 0x2::tx_context::sender(arg4);
        let v4 = transfer_part<T0>(v1, v2, arg2, v3, arg3, arg4);
        let v5 = Given{
            market    : 0x2::object::id<Market<T0, T1>>(arg0),
            sender    : 0x2::tx_context::sender(arg4),
            recipient : arg3,
            units     : arg2,
            returned  : v0,
        };
        0x2::event::emit<Given>(v5);
        0x2::transfer::transfer<Position<T0>>(v4, arg3);
        finish<T0>(arg1, 0x2::tx_context::sender(arg4));
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = Admin{
            id      : 0x2::object::new(arg0),
            created : false,
        };
        0x2::transfer::transfer<Admin>(v0, 0x2::tx_context::sender(arg0));
    }

    public fun migrate<T0, T1>(arg0: &mut Market<T0, T1>, arg1: Permit<T0>, arg2: 0x2::coin::Coin<T0>, arg3: &mut 0x2::tx_context::TxContext) {
        let Permit {
            id     : v0,
            market : v1,
            holder : v2,
            units  : v3,
            cost   : v4,
        } = arg1;
        assert!(0x2::coin::value<T0>(&arg2) == v3 && v2 == 0x2::tx_context::sender(arg3), 5);
        assert!(v1 == 0x2::object::id<Market<T0, T1>>(arg0), 1);
        0x2::object::delete(v0);
        let v5 = &mut arg0.accounts;
        credit(v5, v2, v3, v4);
        let v6 = Position<T0>{
            id           : 0x2::object::new(arg3),
            market       : v1,
            tokens       : 0x2::coin::into_balance<T0>(arg2),
            path         : vector[],
            return_basis : 0,
            earned       : false,
        };
        0x2::transfer::transfer<Position<T0>>(v6, v2);
    }

    public(friend) fun pay_reward<T0, T1>(arg0: &mut Market<T0, T1>, arg1: 0x2::balance::Balance<T0>, arg2: &mut 0x2::tx_context::TxContext) {
        if (0x2::balance::value<T0>(&arg1) == 0) {
            0x2::balance::destroy_zero<T0>(arg1);
            return
        };
        let v0 = &mut arg0.accounts;
        credit(v0, 0x2::tx_context::sender(arg2), 0, 0);
        let v1 = 0x2::table::borrow_mut<address, Holding>(&mut arg0.accounts, 0x2::tx_context::sender(arg2));
        v1.gifts = v1.gifts + 0x2::balance::value<T0>(&arg1);
        let v2 = Position<T0>{
            id           : 0x2::object::new(arg2),
            market       : 0x2::object::id<Market<T0, T1>>(arg0),
            tokens       : arg1,
            path         : vector[],
            return_basis : 0,
            earned       : true,
        };
        0x2::transfer::transfer<Position<T0>>(v2, 0x2::tx_context::sender(arg2));
    }

    public fun record_price<T0, T1>(arg0: &Reporter, arg1: &mut Market<T0, T1>, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock) {
        assert!(arg0.market == 0x2::object::id<Market<T0, T1>>(arg1), 1);
        check_quote(arg2, arg3, arg4, arg5, 0x2::clock::timestamp_ms(arg6), arg1.max_age_ms);
        assert!(arg5 > arg1.quote_ms && arg4 >= arg1.updated_ms, 4);
        if (arg5 / 86400000 == arg1.quote_ms / 86400000) {
            assert!(arg3 == arg1.day_open, 4);
        };
        arg1.price = arg2;
        arg1.day_open = arg3;
        arg1.updated_ms = arg4;
        arg1.quote_ms = arg5;
    }

    public(friend) fun redeem_stake<T0, T1>(arg0: &mut Market<T0, T1>, arg1: &mut vector<StakedLot>, arg2: u64, arg3: 0x2::balance::Balance<T0>, arg4: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x1::u64::min(0x2::balance::value<T0>(&arg3), arg2);
        let v1 = 0;
        let v2 = 0;
        let v3 = v2;
        while (!0x1::vector::is_empty<StakedLot>(arg1)) {
            let StakedLot {
                units  : v4,
                basis  : v5,
                path   : v6,
                earned : v7,
            } = 0x1::vector::pop_back<StakedLot>(arg1);
            let v8 = v6;
            let v9 = v1 + v4;
            v1 = v9;
            let v10 = (((v9 as u128) * (v0 as u128) / (arg2 as u128)) as u64);
            let v11 = v10 - v2;
            v3 = v10;
            if (v11 > 0) {
                let v12 = if (0x1::vector::is_empty<address>(&v8) && !v7) {
                    let v13 = &mut arg0.accounts;
                    credit(v13, 0x2::tx_context::sender(arg4), v11, (((v5 as u128) * (v11 as u128) / (v4 as u128)) as u64));
                    0
                } else {
                    let v14 = 0x2::table::borrow_mut<address, Holding>(&mut arg0.accounts, 0x2::tx_context::sender(arg4));
                    v14.gifts = v14.gifts + v11;
                    (((v5 as u128) * (v11 as u128) / (v4 as u128)) as u64)
                };
                let v15 = Position<T0>{
                    id           : 0x2::object::new(arg4),
                    market       : 0x2::object::id<Market<T0, T1>>(arg0),
                    tokens       : 0x2::balance::split<T0>(&mut arg3, v11),
                    path         : v8,
                    return_basis : v12,
                    earned       : v7,
                };
                0x2::transfer::transfer<Position<T0>>(v15, 0x2::tx_context::sender(arg4));
            };
        };
        assert!(v1 == arg2 && v3 == v0, 2);
        pay_reward<T0, T1>(arg0, arg3, arg4);
    }

    public fun sell<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut Market<T0, T1>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, 0x2::sui::SUI>, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, 0x2::sui::SUI>, arg4: vector<Position<T0>>, arg5: u64, arg6: u64, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        check_pools<T0, T1>(arg2, arg3);
        let v0 = 0x2::object::id<Market<T0, T1>>(arg1);
        check_quote(arg1.price, arg1.day_open, arg1.updated_ms, arg1.quote_ms, 0x2::clock::timestamp_ms(arg7), arg1.max_age_ms);
        assert!(arg5 > 0, 2);
        let v1 = 0x2::balance::zero<T0>();
        let v2 = 0;
        0x1::vector::reverse<Position<T0>>(&mut arg4);
        while (!0x1::vector::is_empty<Position<T0>>(&arg4)) {
            let v3 = 0x1::vector::pop_back<Position<T0>>(&mut arg4);
            assert!(v3.market == v0 && 0x2::balance::value<T0>(&v1) < arg5, 1);
            let v4 = 0x1::u64::min(0x2::balance::value<T0>(&v3.tokens), arg5 - 0x2::balance::value<T0>(&v1));
            if (v3.earned || !0x1::vector::is_empty<address>(&v3.path)) {
                let v5 = &mut v3;
                split_return_basis<T0>(v5, v4);
                v2 = v2 + v4;
            };
            0x2::balance::join<T0>(&mut v1, 0x2::balance::split<T0>(&mut v3.tokens, v4));
            finish<T0>(v3, 0x2::tx_context::sender(arg8));
        };
        0x1::vector::destroy_empty<Position<T0>>(arg4);
        assert!(0x2::balance::value<T0>(&v1) == arg5, 2);
        let v6 = from_sui<T1>(arg0, arg3, to_sui<T0>(arg0, arg2, v1, arg7), arg7);
        let v7 = 0x2::balance::value<T1>(&v6);
        let v8 = 0x2::table::borrow_mut<address, Holding>(&mut arg1.accounts, 0x2::tx_context::sender(arg8));
        let (v9, v10, v11) = allocate_mixed(v8, arg5, v2, v7, arg1.price);
        let (v12, v13, v14, v15) = fees(arg1.price, arg1.day_open, v7, v9);
        assert!(arg6 > 0 && v15 >= arg6, 3);
        0x2::balance::join<T1>(&mut arg1.sell_fees, 0x2::balance::split<T1>(&mut v6, v13));
        0x2::balance::join<T1>(&mut arg1.profit_fees, 0x2::balance::split<T1>(&mut v6, v14));
        0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(0x2::coin::from_balance<T1>(v6, arg8), 0x2::tx_context::sender(arg8));
        let v16 = Sold{
            market              : v0,
            holder              : 0x2::tx_context::sender(arg8),
            units               : arg5,
            gross               : v7,
            profit_sold         : v9,
            principal_sold      : v10,
            remaining_principal : v8.principal,
            gifted_units        : v2,
            gifted_gross        : v11,
            sell_bps            : v12,
            sell_fee            : v13,
            profit_fee          : v14,
            net                 : v15,
        };
        0x2::event::emit<Sold>(v16);
    }

    fun split_return_basis<T0>(arg0: &mut Position<T0>, arg1: u64) : u64 {
        let v0 = 0x2::balance::value<T0>(&arg0.tokens);
        assert!(arg1 > 0 && arg1 <= v0, 2);
        let v1 = (((arg0.return_basis as u128) * (arg1 as u128) / (v0 as u128)) as u64);
        arg0.return_basis = arg0.return_basis - v1;
        v1
    }

    public(friend) fun stake<T0, T1>(arg0: &mut Market<T0, T1>, arg1: vector<Position<T0>>, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, vector<StakedLot>) {
        assert!(arg2 > 0, 2);
        let v0 = 0x2::balance::zero<T0>();
        let v1 = 0x1::vector::empty<StakedLot>();
        0x1::vector::reverse<Position<T0>>(&mut arg1);
        while (!0x1::vector::is_empty<Position<T0>>(&arg1)) {
            let v2 = 0x1::vector::pop_back<Position<T0>>(&mut arg1);
            assert!(v2.market == 0x2::object::id<Market<T0, T1>>(arg0) && 0x2::balance::value<T0>(&v0) < arg2, 1);
            let v3 = 0x1::u64::min(0x2::balance::value<T0>(&v2.tokens), arg2 - 0x2::balance::value<T0>(&v0));
            let v4 = 0x2::table::borrow_mut<address, Holding>(&mut arg0.accounts, 0x2::tx_context::sender(arg3));
            let v5 = if (0x1::vector::is_empty<address>(&v2.path) && !v2.earned) {
                gift_basis(v4, v3)
            } else {
                v4.gifts = v4.gifts - v3;
                let v6 = &mut v2;
                split_return_basis<T0>(v6, v3)
            };
            let v7 = StakedLot{
                units  : v3,
                basis  : v5,
                path   : v2.path,
                earned : v2.earned,
            };
            0x1::vector::push_back<StakedLot>(&mut v1, v7);
            0x2::balance::join<T0>(&mut v0, 0x2::balance::split<T0>(&mut v2.tokens, v3));
            finish<T0>(v2, 0x2::tx_context::sender(arg3));
        };
        0x1::vector::destroy_empty<Position<T0>>(arg1);
        assert!(0x2::balance::value<T0>(&v0) == arg2, 2);
        (0x2::coin::from_balance<T0>(v0, arg3), v1)
    }

    fun to_sui<T0>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, 0x2::sui::SUI>, arg2: 0x2::balance::Balance<T0>, arg3: &0x2::clock::Clock) : 0x2::balance::Balance<0x2::sui::SUI> {
        let v0 = 0x2::balance::value<T0>(&arg2);
        assert!(v0 > 0, 2);
        let (v1, v2, v3) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, 0x2::sui::SUI>(arg0, arg1, true, true, v0, 4295048016, arg3);
        let v4 = v3;
        let v5 = v2;
        assert!(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, 0x2::sui::SUI>(&v4) == v0 && 0x2::balance::value<0x2::sui::SUI>(&v5) > 0, 2);
        0x2::balance::destroy_zero<T0>(v1);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, 0x2::sui::SUI>(arg0, arg1, arg2, 0x2::balance::zero<0x2::sui::SUI>(), v4);
        v5
    }

    fun transfer_part<T0>(arg0: &mut 0x2::table::Table<address, Holding>, arg1: &mut Position<T0>, arg2: u64, arg3: address, arg4: address, arg5: &mut 0x2::tx_context::TxContext) : Position<T0> {
        assert!(arg2 > 0 && arg3 != arg4, 2);
        let v0 = 0x2::table::borrow_mut<address, Holding>(arg0, arg3);
        let v1 = arg1.path;
        let v2 = if (0x1::vector::is_empty<address>(&v1) && !arg1.earned) {
            gift_basis(v0, arg2)
        } else {
            v0.gifts = v0.gifts - arg2;
            split_return_basis<T0>(arg1, arg2)
        };
        if (!0x1::vector::is_empty<address>(&v1) && *0x1::vector::borrow<address>(&v1, 0x1::vector::length<address>(&v1) - 1) == arg4) {
            0x1::vector::pop_back<address>(&mut v1);
        } else {
            0x1::vector::push_back<address>(&mut v1, arg3);
        };
        if (0x1::vector::is_empty<address>(&v1) && !arg1.earned) {
            credit(arg0, arg4, arg2, v2);
        } else {
            credit(arg0, arg4, 0, 0);
            let v3 = 0x2::table::borrow_mut<address, Holding>(arg0, arg4);
            v3.gifts = v3.gifts + arg2;
        };
        let v4 = if (0x1::vector::is_empty<address>(&v1)) {
            0
        } else {
            v2
        };
        Position<T0>{
            id           : 0x2::object::new(arg5),
            market       : arg1.market,
            tokens       : 0x2::balance::split<T0>(&mut arg1.tokens, arg2),
            path         : v1,
            return_basis : v4,
            earned       : arg1.earned,
        }
    }

    // decompiled from Move bytecode v7
}

