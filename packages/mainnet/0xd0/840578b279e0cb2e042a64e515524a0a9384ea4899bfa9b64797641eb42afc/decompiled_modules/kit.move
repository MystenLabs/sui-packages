module 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::kit {
    struct Kit {
        cash: vector<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>,
        cross: vector<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>,
        cash_ids: vector<0x2::object::ID>,
        cross_ids: vector<0x2::object::ID>,
        coins: u64,
        prices: vector<Price>,
        twin: u64,
        other: u64,
        more: vector<u64>,
    }

    struct Price has copy, drop {
        base: u8,
        quote: u8,
        value: u128,
    }

    struct Shot {
        kit: Kit,
        sure: vector<Sure>,
        more: vector<u64>,
        deal: 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::Deal,
        next: u64,
    }

    struct Sure has copy, drop {
        at: u64,
        down: bool,
        amount: u64,
    }

    fun id(arg0: &Shot, arg1: u64) : 0x2::object::ID {
        let v0 = 0x1::vector::length<0x2::object::ID>(&arg0.kit.cash_ids);
        if (arg1 < v0) {
            *0x1::vector::borrow<0x2::object::ID>(&arg0.kit.cash_ids, arg1)
        } else {
            *0x1::vector::borrow<0x2::object::ID>(&arg0.kit.cross_ids, arg1 - v0)
        }
    }

    fun curve(arg0: &Shot, arg1: u64) : &0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve {
        let v0 = 0x1::vector::length<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&arg0.kit.cash);
        if (arg1 < v0) {
            0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&arg0.kit.cash, arg1)
        } else {
            0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&arg0.kit.cross, arg1 - v0)
        }
    }

    fun add(arg0: Kit, arg1: 0x2::object::ID, arg2: 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve) : Kit {
        let v0 = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::a(&arg2);
        let v1 = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::b(&arg2);
        assert!(v0 != v1, 4);
        arg0.coins = 0x1::u64::max(arg0.coins, (0x1::u8::max(v0, v1) as u64) + 1);
        if (v0 == 0 || v1 == 0) {
            0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&mut arg0.cash, arg2);
            0x1::vector::push_back<0x2::object::ID>(&mut arg0.cash_ids, arg1);
        } else {
            0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&mut arg0.cross, arg2);
            0x1::vector::push_back<0x2::object::ID>(&mut arg0.cross_ids, arg1);
        };
        arg0
    }

    public fun begin() : Kit {
        Kit{
            cash      : 0x1::vector::empty<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(),
            cross     : 0x1::vector::empty<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(),
            cash_ids  : 0x1::vector::empty<0x2::object::ID>(),
            cross_ids : 0x1::vector::empty<0x2::object::ID>(),
            coins     : 0,
            prices    : 0x1::vector::empty<Price>(),
            twin      : 255,
            other     : 255,
            more      : vector[],
        }
    }

    public fun borrow_base<T0, T1>(arg0: Shot, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: &mut 0x2::tx_context::TxContext) : (Shot, 0x2::balance::Balance<T0>, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::vault::FlashLoan) {
        let (v0, v1) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_base<T0, T1>(arg1, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::agreed(&arg0.deal)), arg2);
        (arg0, 0x2::coin::into_balance<T0>(v0), v1)
    }

    public fun borrow_quote<T0, T1>(arg0: Shot, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: &mut 0x2::tx_context::TxContext) : (Shot, 0x2::balance::Balance<T1>, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::vault::FlashLoan) {
        let (v0, v1) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_quote<T0, T1>(arg1, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::agreed(&arg0.deal)), arg2);
        (arg0, 0x2::coin::into_balance<T1>(v0), v1)
    }

    public fun check_bluefin<T0, T1>(arg0: Shot, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>) : Shot {
        let (v0, v1, v2, v3) = part(&arg0, 0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>>(arg1));
        if (v2 > 0) {
            let (v4, v5) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::ask_bluefin<T0, T1>(arg1, v1, v2, v3);
            let v6 = &mut arg0;
            heard(v6, v0, v3, v4, v5);
        };
        arg0
    }

    public fun check_cetus<T0, T1>(arg0: Shot, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>) : Shot {
        let (v0, v1, v2, v3) = part(&arg0, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg1));
        if (v2 > 0) {
            let (v4, v5) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::ask_cetus<T0, T1>(arg1, v1, v2, v3);
            let v6 = &mut arg0;
            heard(v6, v0, v3, v4, v5);
        };
        arg0
    }

    public fun check_turbos<T0, T1, T2>(arg0: Shot, arg1: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg2: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : Shot {
        let (v0, v1, v2, v3) = part(&arg0, 0x2::object::id<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>>(arg1));
        if (v2 > 0) {
            let (v4, v5) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::ask_turbos<T0, T1, T2>(arg1, v1, v2, v3, arg2, arg3, arg4);
            let v6 = &mut arg0;
            heard(v6, v0, v3, v4, v5);
        };
        arg0
    }

    fun coin_of(arg0: &0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve) : u8 {
        if (0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::a(arg0) == 0) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::b(arg0)
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::a(arg0)
        }
    }

    fun curve_mut(arg0: &mut Shot, arg1: u64) : &mut 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve {
        let v0 = 0x1::vector::length<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&arg0.kit.cash);
        if (arg1 < v0) {
            0x1::vector::borrow_mut<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&mut arg0.kit.cash, arg1)
        } else {
            0x1::vector::borrow_mut<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&mut arg0.kit.cross, arg1 - v0)
        }
    }

    public fun dust<T0>(arg0: 0x2::balance::Balance<T0>, arg1: address) {
        assert!(arg1 != @0x0, 4);
        if (0x2::balance::value<T0>(&arg0) == 0) {
            0x2::balance::destroy_zero<T0>(arg0);
        } else {
            0x2::balance::send_funds<T0>(arg0, arg1);
        };
    }

    fun heard(arg0: &mut Shot, arg1: u64, arg2: u64, arg3: u64, arg4: u128) {
        let (v0, v1, v2, _) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::ask(&arg0.deal, &arg0.kit.cash, arg1);
        if (!0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::short(arg2, arg3)) {
            let v4 = Sure{
                at     : v0,
                down   : v1,
                amount : v2,
            };
            0x1::vector::push_back<Sure>(&mut arg0.sure, v4);
        };
        if (0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::hear(&mut arg0.deal, &arg0.kit.cash, &arg0.kit.cross, arg1, arg2, arg3)) {
            return
        };
        let v5 = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::tries(&arg0.deal);
        let v6 = curve_mut(arg0, v0);
        0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::cut(v6, v1, arg4, v5);
        let (v7, v8, v9) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::terms(&arg0.deal);
        let (v10, v11) = twins(&arg0.kit);
        let (v12, v13, v14) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::seek_twice(&arg0.kit.cash, &arg0.kit.cross, arg0.kit.coins, v7, v8, v9, v10, v11);
        0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::renew(&mut arg0.deal, &arg0.kit.cross, v12, v13, v14);
    }

    fun pair_up(arg0: &mut Kit, arg1: &0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve) {
        let v0 = if (!0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::is_book(arg1)) {
            true
        } else if (0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::a(arg1) != 0 && 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::b(arg1) != 0) {
            true
        } else {
            arg0.other != 255
        };
        if (v0) {
            return
        };
        if (arg0.twin == 255) {
            arg0.twin = 0x1::vector::length<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&arg0.cash);
        } else if (coin_of(0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&arg0.cash, arg0.twin)) == coin_of(arg1)) {
            arg0.other = 0x1::vector::length<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&arg0.cash);
        };
    }

    fun part(arg0: &Shot, arg1: 0x2::object::ID) : (u64, bool, u64, u64) {
        let v0 = 0;
        while (v0 < 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::legs(0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::agreed(&arg0.deal))) {
            let (v1, v2, v3, v4) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::ask(&arg0.deal, &arg0.kit.cash, v0);
            if (id(arg0, v1) == arg1) {
                let v5 = if (v4) {
                    true
                } else {
                    let v6 = &arg0.sure;
                    let v7 = 0;
                    let v5;
                    while (v7 < 0x1::vector::length<Sure>(v6)) {
                        let v8 = 0x1::vector::borrow<Sure>(v6, v7);
                        let v9 = if (v8.at == v1) {
                            if (v8.down == v2) {
                                v3 <= v8.amount
                            } else {
                                false
                            }
                        } else {
                            false
                        };
                        if (v9) {
                            /* label 19 */
                            v5 = true;
                            /* goto 20 */
                        } else {
                            /* goto 25 */
                        };
                    };
                    v5
                };
                /* label 20 */
                let (v10, v11) = if (v5) {
                    (0, 0)
                } else {
                    (v3, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::out(curve(arg0, v1), v2, v3))
                };
                return (v0, v2, v10, v11)
                /* label 25 */
                /* goto 7 */
                continue;
                /* goto 19 */
            };
            v0 = v0 + 1;
        };
        (0, false, 0, 0)
    }

    public fun plan(arg0: Kit, arg1: u64, arg2: u64, arg3: u64, arg4: u64) : Shot {
        let v0 = if (0 < arg1) {
            if (arg1 <= arg2) {
                arg2 <= 10000000000000000
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 4);
        let (v1, v2) = twins(&arg0);
        Shot{
            kit  : arg0,
            sure : 0x1::vector::empty<Sure>(),
            more : vector[],
            deal : 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::deal(0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::twice(&arg0.cash, &arg0.cross, arg0.coins, arg1, arg2, arg3, v1, v2), &arg0.cross, arg1, arg2, arg3, arg4),
            next : 0,
        }
    }

    fun price<T0, T1>(arg0: &mut Kit, arg1: u8, arg2: u8, arg3: &0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::Oracle, arg4: &0x2::clock::Clock) : u128 {
        let v0 = 0;
        while (v0 < 0x1::vector::length<Price>(&arg0.prices)) {
            let v1 = 0x1::vector::borrow<Price>(&arg0.prices, v0);
            if (v1.base == arg1 && v1.quote == arg2) {
                return v1.value
            };
            v0 = v0 + 1;
        };
        let v2 = if (0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::bolt_is_open(arg3)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::bolt_price<T0, T1>(arg3, arg4)
        } else {
            0
        };
        let v3 = Price{
            base  : arg1,
            quote : arg2,
            value : v2,
        };
        0x1::vector::push_back<Price>(&mut arg0.prices, v3);
        v2
    }

    public fun read_bluefin<T0, T1>(arg0: Kit, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: u8, arg3: u8, arg4: vector<u128>) : Kit {
        add(arg0, 0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>>(arg1), 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::bluefin_curve<T0, T1>(arg1, arg2, arg3, &arg4))
    }

    public fun read_bolt<T0, T1>(arg0: Kit, arg1: &0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::LiquidityPool<T0>, arg2: u8, arg3: u8, arg4: &0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::Oracle, arg5: &0x2::clock::Clock) : Kit {
        let v0 = &mut arg0;
        let v1 = &mut arg0;
        let v2 = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::bolt_curve<T0, T1>(arg1, arg2, arg3, price<T1, T0>(v0, arg3, arg2, arg4, arg5), price<T0, T1>(v1, arg2, arg3, arg4, arg5), arg4, arg5);
        let v3 = &mut arg0;
        pair_up(v3, &v2);
        add(arg0, 0x2::object::id<0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::LiquidityPool<T0>>(arg1), v2)
    }

    public fun read_book<T0, T1>(arg0: Kit, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: u8, arg3: u8, arg4: u64, arg5: &0x2::clock::Clock) : Kit {
        add(arg0, 0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>>(arg1), 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::book_curve<T0, T1>(arg1, arg2, arg3, within(arg4), 0x1::option::none<u64>(), arg5))
    }

    public fun read_book_known<T0, T1>(arg0: Kit, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: u8, arg3: u8, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: &0x2::clock::Clock) : Kit {
        assert!(arg6 > 0, 4);
        let (v0, v1, v2, v3) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_level2_ticks_from_mid<T0, T1>(arg1, within(arg4), arg8);
        add(arg0, 0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>>(arg1), 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::book(arg2, arg3, arg5, 0x1::option::none<u64>(), arg6, arg7, v0, v1, v2, v3))
    }

    public fun read_cetus<T0, T1>(arg0: Kit, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: u8, arg3: u8, arg4: vector<u128>) : Kit {
        add(arg0, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg1), 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::cetus_curve<T0, T1>(arg1, arg2, arg3, &arg4))
    }

    public fun read_dlmm<T0, T1>(arg0: Kit, arg1: &0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::Pool<T0, T1>, arg2: u8, arg3: u8, arg4: u64, arg5: &0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::versioned::Versioned, arg6: &0x2::clock::Clock) : Kit {
        add(arg0, 0x2::object::id<0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::Pool<T0, T1>>(arg1), 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::dlmm_curve<T0, T1>(arg1, arg2, arg3, within(arg4), arg5, arg6))
    }

    public fun read_tide<T0, T1>(arg0: Kit, arg1: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::Pool<T0, T1>, arg2: u8, arg3: u8, arg4: u64, arg5: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::versioned::Versioned, arg6: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::config::GlobalConfig, arg7: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::market_maker::MarketMaker, arg8: &0x2::clock::Clock) : Kit {
        add(arg0, 0x2::object::id<0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::Pool<T0, T1>>(arg1), 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::tide_curve<T0, T1>(arg1, arg2, arg3, within(arg4), arg5, arg6, arg7, arg8))
    }

    public fun read_tide_old<T0, T1>(arg0: Kit, arg1: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook::Pool<T0, T1>, arg2: u8, arg3: u8, arg4: u64, arg5: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::versioned::Versioned, arg6: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::config::GlobalConfig, arg7: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::market_maker::MarketMaker, arg8: &0x2::clock::Clock) : Kit {
        add(arg0, 0x2::object::id<0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook::Pool<T0, T1>>(arg1), 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::old_tide_curve<T0, T1>(arg1, arg2, arg3, within(arg4), arg5, arg6, arg7, arg8))
    }

    public fun read_turbos<T0, T1, T2>(arg0: Kit, arg1: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg2: u8, arg3: u8, arg4: vector<u128>) : Kit {
        add(arg0, 0x2::object::id<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>>(arg1), 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::turbos_curve<T0, T1, T2>(arg1, arg2, arg3, &arg4))
    }

    public fun repay_base<T0, T1>(arg0: Shot, arg1: 0x2::balance::Balance<T0>, arg2: 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::vault::FlashLoan, arg3: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg4: address, arg5: &mut 0x2::tx_context::TxContext) {
        let v0 = &mut arg1;
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_base<T0, T1>(arg3, 0x2::coin::from_balance<T0>(settle<T0>(arg0, v0), arg5), arg2);
        dust<T0>(arg1, arg4);
    }

    public fun repay_quote<T0, T1>(arg0: Shot, arg1: 0x2::balance::Balance<T1>, arg2: 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::vault::FlashLoan, arg3: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg4: address, arg5: &mut 0x2::tx_context::TxContext) {
        let v0 = &mut arg1;
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T0, T1>(arg3, 0x2::coin::from_balance<T1>(settle<T1>(arg0, v0), arg5), arg2);
        dust<T1>(arg1, arg4);
    }

    fun settle<T0>(arg0: Shot, arg1: &mut 0x2::balance::Balance<T0>) : 0x2::balance::Balance<T0> {
        let Shot {
            kit  : v0,
            sure : _,
            more : _,
            deal : v3,
            next : v4,
        } = arg0;
        let v5 = v3;
        let Kit {
            cash      : _,
            cross     : _,
            cash_ids  : _,
            cross_ids : _,
            coins     : _,
            prices    : _,
            twin      : _,
            other     : _,
            more      : _,
        } = v0;
        assert!(v4 == 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::legs(0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::agreed(&v5)), 6);
        let (_, _, v17) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::terms(&v5);
        let v18 = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::agreed(&v5));
        assert!(0x2::balance::value<T0>(arg1) >= v18 && 0x2::balance::value<T0>(arg1) - v18 >= v17, 3);
        0x2::balance::split<T0>(arg1, v18)
    }

    public fun step_bluefin<T0, T1>(arg0: Shot, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T0>, arg3: 0x2::balance::Balance<T1>, arg4: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg5: &0x2::clock::Clock) : (Shot, 0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        let v0 = &mut arg0;
        let (v1, v2, _) = turn(v0, 0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>>(arg1));
        if (v1) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_bluefin<T0, T1>(arg1, v2, &mut arg2, &mut arg3, arg4, arg5);
        };
        (arg0, arg2, arg3)
    }

    public fun step_bolt<T0, T1>(arg0: Shot, arg1: &mut 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::LiquidityPool<T0>, arg2: 0x2::balance::Balance<T0>, arg3: 0x2::balance::Balance<T1>, arg4: &0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::Oracle, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : (Shot, 0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        let v0 = &mut arg0;
        let (v1, v2, v3) = turn(v0, 0x2::object::id<0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::LiquidityPool<T0>>(arg1));
        if (v1) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_bolt<T0, T1>(arg1, v2, &mut arg2, &mut arg3, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::reach(curve(&arg0, v3), v2), arg4, arg5, arg6);
        };
        (arg0, arg2, arg3)
    }

    public fun step_book<T0, T1>(arg0: Shot, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T0>, arg3: 0x2::balance::Balance<T1>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : (Shot, 0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        let v0 = &mut arg0;
        let (v1, v2, _) = turn(v0, 0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>>(arg1));
        if (v1) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_book<T0, T1>(arg1, v2, &mut arg2, &mut arg3, arg4, arg5);
        };
        (arg0, arg2, arg3)
    }

    public fun step_book_sponsored<T0, T1>(arg0: Shot, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T0>, arg3: 0x2::balance::Balance<T1>, arg4: &mut 0xc3bcd467604d19ab2e2e87079e0f7dadba5a71f7c84f2b749b671e3e147dc2e::swap_router::Store, arg5: &mut 0xc263060d3cbb4155057f0010f92f63ca56d5121c298d01f7a33607342ec299b0::treasury::Treasury, arg6: &mut 0xc263060d3cbb4155057f0010f92f63ca56d5121c298d01f7a33607342ec299b0::trade_id_tracker::TradeIdTracker, arg7: &mut 0xc263060d3cbb4155057f0010f92f63ca56d5121c298d01f7a33607342ec299b0::partner_manager::PartnerRegistry, arg8: &0xc263060d3cbb4155057f0010f92f63ca56d5121c298d01f7a33607342ec299b0::versioned::Versioned, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) : (Shot, 0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        let v0 = &mut arg0;
        let (v1, v2, _) = turn(v0, 0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>>(arg1));
        if (v1) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_flowx<T0, T1>(arg1, v2, &mut arg2, &mut arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10);
        };
        (arg0, arg2, arg3)
    }

    public fun step_cetus<T0, T1>(arg0: Shot, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T0>, arg3: 0x2::balance::Balance<T1>, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg5: &0x2::clock::Clock) : (Shot, 0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        let v0 = &mut arg0;
        let (v1, v2, _) = turn(v0, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg1));
        if (v1) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_cetus<T0, T1>(arg1, v2, &mut arg2, &mut arg3, arg4, arg5);
        };
        (arg0, arg2, arg3)
    }

    public fun step_dlmm<T0, T1>(arg0: Shot, arg1: &mut 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T0>, arg3: 0x2::balance::Balance<T1>, arg4: &0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::config::GlobalConfig, arg5: &0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::versioned::Versioned, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) : (Shot, 0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        let v0 = &mut arg0;
        let (v1, v2, v3) = turn(v0, 0x2::object::id<0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::Pool<T0, T1>>(arg1));
        if (v1) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_dlmm<T0, T1>(arg1, v2, &mut arg2, &mut arg3, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::reach(curve(&arg0, v3), v2), arg4, arg5, arg6, arg7);
        };
        (arg0, arg2, arg3)
    }

    public fun step_tide<T0, T1>(arg0: Shot, arg1: &mut 0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::Pool<T0, T1>, arg2: 0x2::balance::Balance<T0>, arg3: 0x2::balance::Balance<T1>, arg4: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::versioned::Versioned, arg5: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::config::GlobalConfig, arg6: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::market_maker::MarketMaker, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : (Shot, 0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        let v0 = &mut arg0;
        let (v1, v2, v3) = turn(v0, 0x2::object::id<0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::Pool<T0, T1>>(arg1));
        if (v1) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_tide<T0, T1>(arg1, v2, &mut arg2, &mut arg3, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::reach(curve(&arg0, v3), v2), arg4, arg5, arg6, arg7, arg8);
        };
        (arg0, arg2, arg3)
    }

    public fun step_tide_old<T0, T1>(arg0: Shot, arg1: &mut 0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook::Pool<T0, T1>, arg2: 0x2::balance::Balance<T0>, arg3: 0x2::balance::Balance<T1>, arg4: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::versioned::Versioned, arg5: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::config::GlobalConfig, arg6: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::market_maker::MarketMaker, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : (Shot, 0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        let v0 = &mut arg0;
        let (v1, v2, v3) = turn(v0, 0x2::object::id<0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook::Pool<T0, T1>>(arg1));
        if (v1) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_old<T0, T1>(arg1, v2, &mut arg2, &mut arg3, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::reach(curve(&arg0, v3), v2), arg4, arg5, arg6, arg7, arg8);
        };
        (arg0, arg2, arg3)
    }

    public fun step_turbos<T0, T1, T2>(arg0: Shot, arg1: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg2: 0x2::balance::Balance<T0>, arg3: 0x2::balance::Balance<T1>, arg4: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : (Shot, 0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        let v0 = &mut arg0;
        let (v1, v2, _) = turn(v0, 0x2::object::id<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>>(arg1));
        if (v1) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_turbos<T0, T1, T2>(arg1, v2, &mut arg2, &mut arg3, arg4, arg5, arg6);
        };
        (arg0, arg2, arg3)
    }

    fun turn(arg0: &mut Shot, arg1: 0x2::object::ID) : (bool, bool, u64) {
        let v0 = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::agreed(&arg0.deal);
        if (arg0.next == 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::legs(v0)) {
            return (false, false, 0)
        };
        let (v1, v2) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::leg(v0, &arg0.kit.cash, arg0.next);
        if (id(arg0, v1) != arg1) {
            return (false, false, 0)
        };
        arg0.next = arg0.next + 1;
        (true, v2, v1)
    }

    fun twins(arg0: &Kit) : (u64, u64) {
        if (arg0.other == 255) {
            (255, 255)
        } else {
            (arg0.twin, arg0.other)
        }
    }

    fun within(arg0: u64) : u64 {
        assert!(0 < arg0 && arg0 <= 10, 4);
        arg0
    }

    // decompiled from Move bytecode v7
}

