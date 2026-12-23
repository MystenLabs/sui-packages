module 0x9615602e02068fb402b9321f3de1e75910b9fb95c42b71a3d6958a92e1d1e51f::exchange {
    struct Market has key {
        id: 0x2::object::UID,
        counter: u64,
        open: u64,
        trades: u64,
    }

    struct Offer has store, key {
        id: 0x2::object::UID,
        number: u64,
        maker: address,
        side: u8,
        rise_amount: u64,
        sui_amount: u64,
        tokens: 0x2::balance::Balance<0x9615602e02068fb402b9321f3de1e75910b9fb95c42b71a3d6958a92e1d1e51f::rise::RISE>,
        funds: 0x2::balance::Balance<0x2::sui::SUI>,
        ship: 0x1::option::Option<0x9615602e02068fb402b9321f3de1e75910b9fb95c42b71a3d6958a92e1d1e51f::rise::Starship>,
    }

    struct Opened has copy, drop {
        number: u64,
        maker: address,
        side: u8,
        rise_amount: u64,
        sui_amount: u64,
        offer: 0x2::object::ID,
    }

    struct Closed has copy, drop {
        number: u64,
        maker: address,
        taker: address,
        side: u8,
        rise_amount: u64,
        sui_amount: u64,
        cancelled: bool,
    }

    fun remove(arg0: &mut Market, arg1: u64, arg2: bool, arg3: &0x2::tx_context::TxContext) : Offer {
        assert!(0x2::dynamic_object_field::exists<u64>(&arg0.id, arg1), 6);
        let v0 = 0x2::dynamic_object_field::remove<u64, Offer>(&mut arg0.id, arg1);
        let v1 = 0x2::tx_context::sender(arg3);
        if (arg2) {
            assert!(v0.maker == v1, 2);
        } else {
            assert!(v0.maker != v1, 5);
            arg0.trades = arg0.trades + 1;
        };
        arg0.open = arg0.open - 1;
        let v2 = Closed{
            number      : arg1,
            maker       : v0.maker,
            taker       : v1,
            side        : v0.side,
            rise_amount : v0.rise_amount,
            sui_amount  : v0.sui_amount,
            cancelled   : arg2,
        };
        0x2::event::emit<Closed>(v2);
        v0
    }

    public fun bid(arg0: &mut Market, arg1: 0x2::coin::Coin<0x2::sui::SUI>, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) {
        post(arg0, 2, arg2, 0x2::coin::value<0x2::sui::SUI>(&arg1), 0x2::balance::zero<0x9615602e02068fb402b9321f3de1e75910b9fb95c42b71a3d6958a92e1d1e51f::rise::RISE>(), 0x2::coin::into_balance<0x2::sui::SUI>(arg1), 0x1::option::none<0x9615602e02068fb402b9321f3de1e75910b9fb95c42b71a3d6958a92e1d1e51f::rise::Starship>(), arg3);
    }

    public fun buy(arg0: &mut Market, arg1: u64, arg2: 0x2::coin::Coin<0x2::sui::SUI>, arg3: &mut 0x2::tx_context::TxContext) {
        let v0 = remove(arg0, arg1, false, arg3);
        assert!(v0.side == 0 || v0.side == 1, 4);
        assert!(0x2::coin::value<0x2::sui::SUI>(&arg2) == v0.sui_amount, 3);
        0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(arg2, v0.maker);
        let v1 = 0x2::tx_context::sender(arg3);
        deliver(v0, v1, arg3);
    }

    public fun cancel(arg0: &mut Market, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) {
        let v0 = remove(arg0, arg1, true, arg2);
        let v1 = 0x2::tx_context::sender(arg2);
        deliver(v0, v1, arg2);
    }

    fun deliver(arg0: Offer, arg1: address, arg2: &mut 0x2::tx_context::TxContext) {
        let Offer {
            id          : v0,
            number      : _,
            maker       : _,
            side        : _,
            rise_amount : _,
            sui_amount  : _,
            tokens      : v6,
            funds       : v7,
            ship        : v8,
        } = arg0;
        let v9 = v8;
        let v10 = v7;
        let v11 = v6;
        0x2::object::delete(v0);
        if (0x2::balance::value<0x9615602e02068fb402b9321f3de1e75910b9fb95c42b71a3d6958a92e1d1e51f::rise::RISE>(&v11) > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<0x9615602e02068fb402b9321f3de1e75910b9fb95c42b71a3d6958a92e1d1e51f::rise::RISE>>(0x2::coin::from_balance<0x9615602e02068fb402b9321f3de1e75910b9fb95c42b71a3d6958a92e1d1e51f::rise::RISE>(v11, arg2), arg1);
        } else {
            0x2::balance::destroy_zero<0x9615602e02068fb402b9321f3de1e75910b9fb95c42b71a3d6958a92e1d1e51f::rise::RISE>(v11);
        };
        if (0x2::balance::value<0x2::sui::SUI>(&v10) > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(v10, arg2), arg1);
        } else {
            0x2::balance::destroy_zero<0x2::sui::SUI>(v10);
        };
        if (0x1::option::is_some<0x9615602e02068fb402b9321f3de1e75910b9fb95c42b71a3d6958a92e1d1e51f::rise::Starship>(&v9)) {
            0x2::transfer::public_transfer<0x9615602e02068fb402b9321f3de1e75910b9fb95c42b71a3d6958a92e1d1e51f::rise::Starship>(0x1::option::destroy_some<0x9615602e02068fb402b9321f3de1e75910b9fb95c42b71a3d6958a92e1d1e51f::rise::Starship>(v9), arg1);
        } else {
            0x1::option::destroy_none<0x9615602e02068fb402b9321f3de1e75910b9fb95c42b71a3d6958a92e1d1e51f::rise::Starship>(v9);
        };
    }

    public fun fill_bid(arg0: &mut Market, arg1: u64, arg2: 0x2::coin::Coin<0x9615602e02068fb402b9321f3de1e75910b9fb95c42b71a3d6958a92e1d1e51f::rise::RISE>, arg3: &mut 0x2::tx_context::TxContext) {
        let v0 = remove(arg0, arg1, false, arg3);
        assert!(v0.side == 2, 4);
        assert!(0x2::coin::value<0x9615602e02068fb402b9321f3de1e75910b9fb95c42b71a3d6958a92e1d1e51f::rise::RISE>(&arg2) == v0.rise_amount, 3);
        0x2::transfer::public_transfer<0x2::coin::Coin<0x9615602e02068fb402b9321f3de1e75910b9fb95c42b71a3d6958a92e1d1e51f::rise::RISE>>(arg2, v0.maker);
        let v1 = 0x2::tx_context::sender(arg3);
        deliver(v0, v1, arg3);
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = Market{
            id      : 0x2::object::new(arg0),
            counter : 0,
            open    : 0,
            trades  : 0,
        };
        0x2::transfer::share_object<Market>(v0);
    }

    public fun list_ship(arg0: &mut Market, arg1: 0x9615602e02068fb402b9321f3de1e75910b9fb95c42b71a3d6958a92e1d1e51f::rise::Starship, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) {
        post(arg0, 1, 0, arg2, 0x2::balance::zero<0x9615602e02068fb402b9321f3de1e75910b9fb95c42b71a3d6958a92e1d1e51f::rise::RISE>(), 0x2::balance::zero<0x2::sui::SUI>(), 0x1::option::some<0x9615602e02068fb402b9321f3de1e75910b9fb95c42b71a3d6958a92e1d1e51f::rise::Starship>(arg1), arg3);
    }

    public fun list_tokens(arg0: &mut Market, arg1: 0x2::coin::Coin<0x9615602e02068fb402b9321f3de1e75910b9fb95c42b71a3d6958a92e1d1e51f::rise::RISE>, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) {
        post(arg0, 0, 0x2::coin::value<0x9615602e02068fb402b9321f3de1e75910b9fb95c42b71a3d6958a92e1d1e51f::rise::RISE>(&arg1), arg2, 0x2::coin::into_balance<0x9615602e02068fb402b9321f3de1e75910b9fb95c42b71a3d6958a92e1d1e51f::rise::RISE>(arg1), 0x2::balance::zero<0x2::sui::SUI>(), 0x1::option::none<0x9615602e02068fb402b9321f3de1e75910b9fb95c42b71a3d6958a92e1d1e51f::rise::Starship>(), arg3);
    }

    public fun open(arg0: &Market) : u64 {
        arg0.open
    }

    fun post(arg0: &mut Market, arg1: u8, arg2: u64, arg3: u64, arg4: 0x2::balance::Balance<0x9615602e02068fb402b9321f3de1e75910b9fb95c42b71a3d6958a92e1d1e51f::rise::RISE>, arg5: 0x2::balance::Balance<0x2::sui::SUI>, arg6: 0x1::option::Option<0x9615602e02068fb402b9321f3de1e75910b9fb95c42b71a3d6958a92e1d1e51f::rise::Starship>, arg7: &mut 0x2::tx_context::TxContext) {
        assert!(arg3 > 0 && (arg1 == 1 || arg2 > 0), 1);
        arg0.counter = arg0.counter + 1;
        arg0.open = arg0.open + 1;
        let v0 = arg0.counter;
        let v1 = 0x2::tx_context::sender(arg7);
        let v2 = Offer{
            id          : 0x2::object::new(arg7),
            number      : v0,
            maker       : v1,
            side        : arg1,
            rise_amount : arg2,
            sui_amount  : arg3,
            tokens      : arg4,
            funds       : arg5,
            ship        : arg6,
        };
        let v3 = Opened{
            number      : v0,
            maker       : v1,
            side        : arg1,
            rise_amount : arg2,
            sui_amount  : arg3,
            offer       : 0x2::object::id<Offer>(&v2),
        };
        0x2::event::emit<Opened>(v3);
        0x2::dynamic_object_field::add<u64, Offer>(&mut arg0.id, v0, v2);
    }

    public fun trades(arg0: &Market) : u64 {
        arg0.trades
    }

    // decompiled from Move bytecode v7
}

