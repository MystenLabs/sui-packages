module 0xd14f072e0cdff42747ca9949f59c49ce901a082c75d2370fd138c1a8c7d03dcb::shop {
    struct Purchase has drop {
        dummy_field: bool,
    }

    struct Piece has copy, drop, store {
        name: 0x1::string::String,
        kind: 0x1::string::String,
        design: 0x1::string::String,
        colourway: 0x1::string::String,
        rarity: 0x1::string::String,
        description: 0x1::string::String,
        key: 0x1::string::String,
    }

    struct Listing has store {
        currency: 0x1::type_name::TypeName,
        price: u64,
        total: u64,
        early: u64,
        sold: u64,
        numbered: bool,
        open: bool,
        drop_edition: 0x1::option::Option<0x1::string::String>,
        pieces: vector<Piece>,
        choices: vector<vector<Piece>>,
    }

    struct Shop has key {
        id: 0x2::object::UID,
        version: u64,
        phase: u8,
        edition: 0x1::string::String,
        allowance: 0x2::table::Table<address, u64>,
        listings: 0x2::table::Table<0x1::string::String, Listing>,
    }

    struct Bought has copy, drop {
        buyer: address,
        listing: 0x1::string::String,
        serial: u64,
        price: u64,
        picks: vector<u64>,
    }

    struct CoinPriceKey has copy, drop, store {
        token: 0x1::type_name::TypeName,
        coin: 0x1::type_name::TypeName,
    }

    struct CoinPrice has copy, drop, store {
        per_token: u64,
        to: address,
    }

    struct BoughtWithCoin has copy, drop {
        buyer: address,
        listing: 0x1::string::String,
        serial: u64,
        price: u64,
        coin: 0x1::type_name::TypeName,
        paid: u64,
        to: address,
        picks: vector<u64>,
    }

    struct Taken has drop {
        listing: 0x1::string::String,
        nth: u64,
        price: u64,
        picks: vector<u64>,
        minting: vector<Piece>,
    }

    struct CoinPriceSet has copy, drop {
        token: 0x1::type_name::TypeName,
        coin: 0x1::type_name::TypeName,
        per_token: u64,
        to: address,
    }

    public fun add_choice(arg0: &mut Shop, arg1: &0xd14f072e0cdff42747ca9949f59c49ce901a082c75d2370fd138c1a8c7d03dcb::universe::AdminCap, arg2: 0x1::string::String, arg3: vector<Piece>) {
        let v0 = 0x2::table::borrow_mut<0x1::string::String, Listing>(&mut arg0.listings, arg2);
        assert!(v0.sold == 0, 13906836381958864932);
        assert!(!0x1::vector::is_empty<Piece>(&arg3), 13906836386253570080);
        0x1::vector::push_back<vector<Piece>>(&mut v0.choices, arg3);
    }

    public fun add_listing<T0>(arg0: &mut Shop, arg1: &0xd14f072e0cdff42747ca9949f59c49ce901a082c75d2370fd138c1a8c7d03dcb::universe::AdminCap, arg2: 0x1::string::String, arg3: u64, arg4: u64, arg5: u64, arg6: bool, arg7: vector<Piece>) {
        assert!(!0x2::table::contains<0x1::string::String, Listing>(&arg0.listings, arg2), 13906836270288928792);
        assert!(!0x1::vector::is_empty<Piece>(&arg7), 13906836274584420384);
        assert!(arg5 <= arg4, 13906836278878601236);
        let v0 = Listing{
            currency     : 0x1::type_name::with_original_ids<T0>(),
            price        : arg3,
            total        : arg4,
            early        : arg5,
            sold         : 0,
            numbered     : arg6,
            open         : true,
            drop_edition : 0x1::option::none<0x1::string::String>(),
            pieces       : arg7,
            choices      : 0x1::vector::empty<vector<Piece>>(),
        };
        0x2::table::add<0x1::string::String, Listing>(&mut arg0.listings, arg2, v0);
    }

    public fun allowance(arg0: &Shop, arg1: address) : u64 {
        if (0x2::table::contains<address, u64>(&arg0.allowance, arg1)) {
            *0x2::table::borrow<address, u64>(&arg0.allowance, arg1)
        } else {
            0
        }
    }

    entry fun buy<T0>(arg0: &mut Shop, arg1: &0xe2f75f77648329be3eac31d8455c81df95003dcb5ed50964102b7e1d44f82ad5::policy::Policy<0x2::balance::Balance<T0>>, arg2: &mut 0xe2f75f77648329be3eac31d8455c81df95003dcb5ed50964102b7e1d44f82ad5::account::Account, arg3: &0xe2f75f77648329be3eac31d8455c81df95003dcb5ed50964102b7e1d44f82ad5::account::Account, arg4: 0x1::string::String, arg5: vector<u64>, arg6: &0x2::random::Random, arg7: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.version == 1, 13906835235200630790);
        assert!(0x2::table::contains<0x1::string::String, Listing>(&arg0.listings, arg4), 13906835239495991308);
        assert!(0xe2f75f77648329be3eac31d8455c81df95003dcb5ed50964102b7e1d44f82ad5::account::owner(arg3) == 0x2::object::uid_to_address(&arg0.id), 13906835243792924714);
        let v0 = 0x2::tx_context::sender(arg7);
        let v1 = take_copy(arg0, arg4, &arg5, 0x1::option::some<0x1::type_name::TypeName>(0x1::type_name::with_original_ids<T0>()), v0);
        let v2 = 0x2::table::borrow<0x1::string::String, Listing>(&arg0.listings, arg4).price;
        let v3 = 0xe2f75f77648329be3eac31d8455c81df95003dcb5ed50964102b7e1d44f82ad5::account::new_auth(arg7);
        let v4 = 0xe2f75f77648329be3eac31d8455c81df95003dcb5ed50964102b7e1d44f82ad5::account::unlock_balance<T0>(arg2, &v3, v2, arg7);
        let v5 = Purchase{dummy_field: false};
        0xe2f75f77648329be3eac31d8455c81df95003dcb5ed50964102b7e1d44f82ad5::request::approve<0xe2f75f77648329be3eac31d8455c81df95003dcb5ed50964102b7e1d44f82ad5::unlock_funds::UnlockFunds<0x2::balance::Balance<T0>>, Purchase>(&mut v4, v5);
        0xe2f75f77648329be3eac31d8455c81df95003dcb5ed50964102b7e1d44f82ad5::account::deposit_balance<T0>(arg3, 0xe2f75f77648329be3eac31d8455c81df95003dcb5ed50964102b7e1d44f82ad5::unlock_funds::resolve<0x2::balance::Balance<T0>>(v4, arg1));
        let v6 = Bought{
            buyer   : v0,
            listing : arg4,
            serial  : mint_copy(arg0, arg4, v1, v0, arg6, arg7),
            price   : v2,
            picks   : arg5,
        };
        0x2::event::emit<Bought>(v6);
    }

    entry fun buy_cart<T0>(arg0: &mut Shop, arg1: &0xe2f75f77648329be3eac31d8455c81df95003dcb5ed50964102b7e1d44f82ad5::policy::Policy<0x2::balance::Balance<T0>>, arg2: &mut 0xe2f75f77648329be3eac31d8455c81df95003dcb5ed50964102b7e1d44f82ad5::account::Account, arg3: &0xe2f75f77648329be3eac31d8455c81df95003dcb5ed50964102b7e1d44f82ad5::account::Account, arg4: vector<0x1::string::String>, arg5: vector<vector<u64>>, arg6: u64, arg7: &0x2::random::Random, arg8: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.version == 1, 13906835492898668550);
        assert!(0xe2f75f77648329be3eac31d8455c81df95003dcb5ed50964102b7e1d44f82ad5::account::owner(arg3) == 0x2::object::uid_to_address(&arg0.id), 13906835497195995178);
        let v0 = 0x2::tx_context::sender(arg8);
        let (v1, v2) = take_cart(arg0, arg4, arg5, 0x1::type_name::with_original_ids<T0>(), v0);
        assert!(v2 <= arg6, 13906835510081683510);
        let v3 = 0xe2f75f77648329be3eac31d8455c81df95003dcb5ed50964102b7e1d44f82ad5::account::new_auth(arg8);
        let v4 = 0xe2f75f77648329be3eac31d8455c81df95003dcb5ed50964102b7e1d44f82ad5::account::unlock_balance<T0>(arg2, &v3, v2, arg8);
        let v5 = Purchase{dummy_field: false};
        0xe2f75f77648329be3eac31d8455c81df95003dcb5ed50964102b7e1d44f82ad5::request::approve<0xe2f75f77648329be3eac31d8455c81df95003dcb5ed50964102b7e1d44f82ad5::unlock_funds::UnlockFunds<0x2::balance::Balance<T0>>, Purchase>(&mut v4, v5);
        0xe2f75f77648329be3eac31d8455c81df95003dcb5ed50964102b7e1d44f82ad5::account::deposit_balance<T0>(arg3, 0xe2f75f77648329be3eac31d8455c81df95003dcb5ed50964102b7e1d44f82ad5::unlock_funds::resolve<0x2::balance::Balance<T0>>(v4, arg1));
        let v6 = v1;
        0x1::vector::reverse<Taken>(&mut v6);
        let v7 = 0;
        while (v7 < 0x1::vector::length<Taken>(&v6)) {
            let Taken {
                listing : v8,
                nth     : v9,
                price   : v10,
                picks   : v11,
                minting : v12,
            } = 0x1::vector::pop_back<Taken>(&mut v6);
            let v13 = Bought{
                buyer   : v0,
                listing : v8,
                serial  : mint_nth(arg0, v8, v9, v12, v0, arg7, arg8),
                price   : v10,
                picks   : v11,
            };
            0x2::event::emit<Bought>(v13);
            v7 = v7 + 1;
        };
        0x1::vector::destroy_empty<Taken>(v6);
    }

    entry fun buy_cart_with<T0, T1>(arg0: &mut Shop, arg1: 0x2::coin::Coin<T1>, arg2: vector<0x1::string::String>, arg3: vector<vector<u64>>, arg4: &0x2::random::Random, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.version == 1, 13906835613157752838);
        let v0 = 0x2::tx_context::sender(arg5);
        let v1 = 0x1::type_name::with_original_ids<T0>();
        let v2 = 0x1::type_name::with_original_ids<T1>();
        let (v3, v4) = take_cart(arg0, arg2, arg3, v1, v0);
        let v5 = CoinPriceKey{
            token : v1,
            coin  : v2,
        };
        assert!(0x2::dynamic_field::exists<CoinPriceKey>(&arg0.id, v5), 13906835643225014316);
        let CoinPrice {
            per_token : v6,
            to        : v7,
        } = *0x2::dynamic_field::borrow<CoinPriceKey, CoinPrice>(&arg0.id, v5);
        assert!(0x2::coin::value<T1>(&arg1) == v4 * v6, 13906835651815079982);
        0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(arg1, v7);
        let v8 = v3;
        0x1::vector::reverse<Taken>(&mut v8);
        let v9 = 0;
        while (v9 < 0x1::vector::length<Taken>(&v8)) {
            let Taken {
                listing : v10,
                nth     : v11,
                price   : v12,
                picks   : v13,
                minting : v14,
            } = 0x1::vector::pop_back<Taken>(&mut v8);
            let v15 = BoughtWithCoin{
                buyer   : v0,
                listing : v10,
                serial  : mint_nth(arg0, v10, v11, v14, v0, arg4, arg5),
                price   : v12,
                coin    : v2,
                paid    : v12 * v6,
                to      : v7,
                picks   : v13,
            };
            0x2::event::emit<BoughtWithCoin>(v15);
            v9 = v9 + 1;
        };
        0x1::vector::destroy_empty<Taken>(v8);
    }

    entry fun buy_with<T0>(arg0: &mut Shop, arg1: 0x2::coin::Coin<T0>, arg2: 0x1::string::String, arg3: vector<u64>, arg4: &0x2::random::Random, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.version == 1, 13906835346869780486);
        assert!(0x2::table::contains<0x1::string::String, Listing>(&arg0.listings, arg2), 13906835351165141004);
        let v0 = 0x2::tx_context::sender(arg5);
        let v1 = take_copy(arg0, arg2, &arg3, 0x1::option::none<0x1::type_name::TypeName>(), v0);
        let v2 = 0x2::table::borrow<0x1::string::String, Listing>(&arg0.listings, arg2);
        let v3 = 0x1::type_name::with_original_ids<T0>();
        let v4 = CoinPriceKey{
            token : v2.currency,
            coin  : v3,
        };
        assert!(0x2::dynamic_field::exists<CoinPriceKey>(&arg0.id, v4), 13906835381232009260);
        let CoinPrice {
            per_token : v5,
            to        : v6,
        } = *0x2::dynamic_field::borrow<CoinPriceKey, CoinPrice>(&arg0.id, v4);
        let v7 = v2.price;
        let v8 = v7 * v5;
        assert!(0x2::coin::value<T0>(&arg1) == v8, 13906835398412009518);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(arg1, v6);
        let v9 = BoughtWithCoin{
            buyer   : v0,
            listing : arg2,
            serial  : mint_copy(arg0, arg2, v1, v0, arg4, arg5),
            price   : v7,
            coin    : v3,
            paid    : v8,
            to      : v6,
            picks   : arg3,
        };
        0x2::event::emit<BoughtWithCoin>(v9);
    }

    public fun coin_price<T0, T1>(arg0: &Shop) : (u64, address) {
        let v0 = CoinPriceKey{
            token : 0x1::type_name::with_original_ids<T0>(),
            coin  : 0x1::type_name::with_original_ids<T1>(),
        };
        if (!0x2::dynamic_field::exists<CoinPriceKey>(&arg0.id, v0)) {
            return (0, @0x0)
        };
        let CoinPrice {
            per_token : v1,
            to        : v2,
        } = *0x2::dynamic_field::borrow<CoinPriceKey, CoinPrice>(&arg0.id, v0);
        (v1, v2)
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = Shop{
            id        : 0x2::object::new(arg0),
            version   : 1,
            phase     : 0,
            edition   : 0x1::string::utf8(b"Genesis"),
            allowance : 0x2::table::new<address, u64>(arg0),
            listings  : 0x2::table::new<0x1::string::String, Listing>(arg0),
        };
        0x2::transfer::share_object<Shop>(v0);
    }

    public fun is_drop(arg0: &Shop, arg1: 0x1::string::String) : bool {
        0x2::table::contains<0x1::string::String, Listing>(&arg0.listings, arg1) && 0x1::option::is_some<0x1::string::String>(&0x2::table::borrow<0x1::string::String, Listing>(&arg0.listings, arg1).drop_edition)
    }

    public fun listing_choices(arg0: &Shop, arg1: 0x1::string::String) : vector<u64> {
        let v0 = &0x2::table::borrow<0x1::string::String, Listing>(&arg0.listings, arg1).choices;
        let v1 = vector[];
        let v2 = 0;
        while (v2 < 0x1::vector::length<vector<Piece>>(v0)) {
            0x1::vector::push_back<u64>(&mut v1, 0x1::vector::length<Piece>(0x1::vector::borrow<vector<Piece>>(v0, v2)));
            v2 = v2 + 1;
        };
        v1
    }

    public fun listing_early(arg0: &Shop, arg1: 0x1::string::String) : u64 {
        0x2::table::borrow<0x1::string::String, Listing>(&arg0.listings, arg1).early
    }

    public fun listing_edition(arg0: &Shop, arg1: 0x1::string::String) : 0x1::string::String {
        let v0 = 0x2::table::borrow<0x1::string::String, Listing>(&arg0.listings, arg1).drop_edition;
        if (0x1::option::is_some<0x1::string::String>(&v0)) {
            0x1::option::destroy_some<0x1::string::String>(v0)
        } else {
            0x1::option::destroy_none<0x1::string::String>(v0);
            arg0.edition
        }
    }

    public fun listing_price(arg0: &Shop, arg1: 0x1::string::String) : u64 {
        0x2::table::borrow<0x1::string::String, Listing>(&arg0.listings, arg1).price
    }

    public fun listing_price_in<T0>(arg0: &Shop, arg1: 0x1::string::String) : u64 {
        let v0 = 0x2::table::borrow<0x1::string::String, Listing>(&arg0.listings, arg1);
        let v1 = CoinPriceKey{
            token : v0.currency,
            coin  : 0x1::type_name::with_original_ids<T0>(),
        };
        if (!0x2::dynamic_field::exists<CoinPriceKey>(&arg0.id, v1)) {
            return 0
        };
        v0.price * 0x2::dynamic_field::borrow<CoinPriceKey, CoinPrice>(&arg0.id, v1).per_token
    }

    public fun listing_sold(arg0: &Shop, arg1: 0x1::string::String) : u64 {
        0x2::table::borrow<0x1::string::String, Listing>(&arg0.listings, arg1).sold
    }

    public fun listing_total(arg0: &Shop, arg1: 0x1::string::String) : u64 {
        0x2::table::borrow<0x1::string::String, Listing>(&arg0.listings, arg1).total
    }

    public fun make_drop(arg0: &mut Shop, arg1: &0xd14f072e0cdff42747ca9949f59c49ce901a082c75d2370fd138c1a8c7d03dcb::universe::AdminCap, arg2: 0x1::string::String, arg3: 0x1::string::String) {
        assert!(arg0.version == 1, 13906836442086440966);
        assert!(0x2::table::contains<0x1::string::String, Listing>(&arg0.listings, arg2), 13906836446381801484);
        let v0 = 0x2::table::borrow_mut<0x1::string::String, Listing>(&mut arg0.listings, arg2);
        assert!(v0.sold == 0, 13906836454973440038);
        v0.drop_edition = 0x1::option::some<0x1::string::String>(arg3);
    }

    public fun migrate(arg0: &mut Shop, arg1: &0xd14f072e0cdff42747ca9949f59c49ce901a082c75d2370fd138c1a8c7d03dcb::universe::AdminCap) {
        assert!(arg0.version < 1, 13906836536577949736);
        arg0.version = 1;
    }

    fun mint_copy(arg0: &Shop, arg1: 0x1::string::String, arg2: vector<Piece>, arg3: address, arg4: &0x2::random::Random, arg5: &mut 0x2::tx_context::TxContext) : u64 {
        mint_nth(arg0, arg1, 0x2::table::borrow<0x1::string::String, Listing>(&arg0.listings, arg1).sold, arg2, arg3, arg4, arg5)
    }

    fun mint_nth(arg0: &Shop, arg1: 0x1::string::String, arg2: u64, arg3: vector<Piece>, arg4: address, arg5: &0x2::random::Random, arg6: &mut 0x2::tx_context::TxContext) : u64 {
        let v0 = 0x2::table::borrow<0x1::string::String, Listing>(&arg0.listings, arg1);
        let (v1, v2) = if (v0.numbered) {
            (arg2, v0.total)
        } else {
            (0, 0)
        };
        let v3 = 0x2::random::new_generator(arg5, arg6);
        0x1::vector::reverse<Piece>(&mut arg3);
        let v4 = 0;
        while (v4 < 0x1::vector::length<Piece>(&arg3)) {
            let v5 = 0x1::vector::pop_back<Piece>(&mut arg3);
            0xd14f072e0cdff42747ca9949f59c49ce901a082c75d2370fd138c1a8c7d03dcb::universe::deliver(0xd14f072e0cdff42747ca9949f59c49ce901a082c75d2370fd138c1a8c7d03dcb::universe::new(0xd14f072e0cdff42747ca9949f59c49ce901a082c75d2370fd138c1a8c7d03dcb::universe::numbered_name(v5.name, v1, v2), v5.kind, v5.design, v5.colourway, v5.rarity, listing_edition(arg0, arg1), v5.description, v5.key, v1, v2, 0xd14f072e0cdff42747ca9949f59c49ce901a082c75d2370fd138c1a8c7d03dcb::universe::roll_wear(&mut v3), arg6), arg4);
            v4 = v4 + 1;
        };
        0x1::vector::destroy_empty<Piece>(arg3);
        v1
    }

    public fun new_piece(arg0: 0x1::string::String, arg1: 0x1::string::String, arg2: 0x1::string::String, arg3: 0x1::string::String, arg4: 0x1::string::String, arg5: 0x1::string::String, arg6: 0x1::string::String) : Piece {
        Piece{
            name        : arg0,
            kind        : arg1,
            design      : arg2,
            colourway   : arg3,
            rarity      : arg4,
            description : arg5,
            key         : arg6,
        }
    }

    public fun phase(arg0: &Shop) : u8 {
        arg0.phase
    }

    public fun remove_listing(arg0: &mut Shop, arg1: &0xd14f072e0cdff42747ca9949f59c49ce901a082c75d2370fd138c1a8c7d03dcb::universe::AdminCap, arg2: 0x1::string::String) {
        let Listing {
            currency     : _,
            price        : _,
            total        : _,
            early        : _,
            sold         : v4,
            numbered     : _,
            open         : _,
            drop_edition : _,
            pieces       : _,
            choices      : _,
        } = 0x2::table::remove<0x1::string::String, Listing>(&mut arg0.listings, arg2);
        assert!(v4 == 0, 13906836416317947930);
    }

    public fun send_payments<T0>(arg0: &mut Shop, arg1: &0xd14f072e0cdff42747ca9949f59c49ce901a082c75d2370fd138c1a8c7d03dcb::universe::AdminCap, arg2: &mut 0xe2f75f77648329be3eac31d8455c81df95003dcb5ed50964102b7e1d44f82ad5::account::Account, arg3: &0xe2f75f77648329be3eac31d8455c81df95003dcb5ed50964102b7e1d44f82ad5::account::Account, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) : 0xe2f75f77648329be3eac31d8455c81df95003dcb5ed50964102b7e1d44f82ad5::request::Request<0xe2f75f77648329be3eac31d8455c81df95003dcb5ed50964102b7e1d44f82ad5::send_funds::SendFunds<0x2::balance::Balance<T0>>> {
        let v0 = 0xe2f75f77648329be3eac31d8455c81df95003dcb5ed50964102b7e1d44f82ad5::account::new_auth_as_object(&mut arg0.id);
        0xe2f75f77648329be3eac31d8455c81df95003dcb5ed50964102b7e1d44f82ad5::account::send_balance<T0>(arg2, &v0, arg3, arg4, arg5)
    }

    public fun set_allowance(arg0: &mut Shop, arg1: &0xd14f072e0cdff42747ca9949f59c49ce901a082c75d2370fd138c1a8c7d03dcb::universe::AdminCap, arg2: vector<address>, arg3: vector<u64>) {
        assert!(0x1::vector::length<address>(&arg2) == 0x1::vector::length<u64>(&arg3), 13906836734145789982);
        0x1::vector::reverse<u64>(&mut arg3);
        assert!(0x1::vector::length<address>(&arg2) == 0x1::vector::length<u64>(&arg3), 13906836742733823999);
        0x1::vector::reverse<address>(&mut arg2);
        let v0 = 0;
        while (v0 < 0x1::vector::length<address>(&arg2)) {
            let v1 = 0x1::vector::pop_back<address>(&mut arg2);
            if (0x2::table::contains<address, u64>(&arg0.allowance, v1)) {
                *0x2::table::borrow_mut<address, u64>(&mut arg0.allowance, v1) = 0x1::vector::pop_back<u64>(&mut arg3);
            } else {
                0x2::table::add<address, u64>(&mut arg0.allowance, v1, 0x1::vector::pop_back<u64>(&mut arg3));
            };
            v0 = v0 + 1;
        };
        0x1::vector::destroy_empty<address>(arg2);
        0x1::vector::destroy_empty<u64>(arg3);
    }

    public fun set_coin_price<T0, T1>(arg0: &mut Shop, arg1: &0xd14f072e0cdff42747ca9949f59c49ce901a082c75d2370fd138c1a8c7d03dcb::universe::AdminCap, arg2: u64, arg3: address) {
        let v0 = 0x1::type_name::with_original_ids<T0>();
        let v1 = 0x1::type_name::with_original_ids<T1>();
        let v2 = CoinPriceKey{
            token : v0,
            coin  : v1,
        };
        if (0x2::dynamic_field::exists<CoinPriceKey>(&arg0.id, v2)) {
            0x2::dynamic_field::remove<CoinPriceKey, CoinPrice>(&mut arg0.id, v2);
        };
        if (arg2 > 0) {
            let v3 = CoinPrice{
                per_token : arg2,
                to        : arg3,
            };
            0x2::dynamic_field::add<CoinPriceKey, CoinPrice>(&mut arg0.id, v2, v3);
        };
        let v4 = CoinPriceSet{
            token     : v0,
            coin      : v1,
            per_token : arg2,
            to        : arg3,
        };
        0x2::event::emit<CoinPriceSet>(v4);
    }

    public fun set_early(arg0: &mut Shop, arg1: &0xd14f072e0cdff42747ca9949f59c49ce901a082c75d2370fd138c1a8c7d03dcb::universe::AdminCap, arg2: 0x1::string::String, arg3: u64) {
        let v0 = 0x2::table::borrow_mut<0x1::string::String, Listing>(&mut arg0.listings, arg2);
        assert!(arg3 <= v0.total, 13906836643950821396);
        v0.early = arg3;
    }

    public fun set_open(arg0: &mut Shop, arg1: &0xd14f072e0cdff42747ca9949f59c49ce901a082c75d2370fd138c1a8c7d03dcb::universe::AdminCap, arg2: 0x1::string::String, arg3: bool) {
        0x2::table::borrow_mut<0x1::string::String, Listing>(&mut arg0.listings, arg2).open = arg3;
    }

    public fun set_phase(arg0: &mut Shop, arg1: &0xd14f072e0cdff42747ca9949f59c49ce901a082c75d2370fd138c1a8c7d03dcb::universe::AdminCap, arg2: u8) {
        assert!(arg2 <= 2, 13906836686901018652);
        arg0.phase = arg2;
    }

    public fun set_price(arg0: &mut Shop, arg1: &0xd14f072e0cdff42747ca9949f59c49ce901a082c75d2370fd138c1a8c7d03dcb::universe::AdminCap, arg2: 0x1::string::String, arg3: u64) {
        0x2::table::borrow_mut<0x1::string::String, Listing>(&mut arg0.listings, arg2).price = arg3;
    }

    fun take_cart(arg0: &mut Shop, arg1: vector<0x1::string::String>, arg2: vector<vector<u64>>, arg3: 0x1::type_name::TypeName, arg4: address) : (vector<Taken>, u64) {
        assert!(!0x1::vector::is_empty<0x1::string::String>(&arg1), 13906835733419589680);
        assert!(0x1::vector::length<0x1::string::String>(&arg1) == 0x1::vector::length<vector<u64>>(&arg2), 13906835737714819124);
        let v0 = 0;
        let v1 = 0;
        let v2 = 0x1::vector::empty<Taken>();
        0x1::vector::reverse<vector<u64>>(&mut arg2);
        assert!(0x1::vector::length<0x1::string::String>(&arg1) == 0x1::vector::length<vector<u64>>(&arg2), 13906835754891345919);
        0x1::vector::reverse<0x1::string::String>(&mut arg1);
        let v3 = 0;
        while (v3 < 0x1::vector::length<0x1::string::String>(&arg1)) {
            let v4 = 0x1::vector::pop_back<0x1::string::String>(&mut arg1);
            let v5 = &mut v2;
            let v6 = 0x1::vector::pop_back<vector<u64>>(&mut arg2);
            assert!(0x2::table::contains<0x1::string::String, Listing>(&arg0.listings, v4), 13906835754892066828);
            let v7 = take_copy(arg0, v4, &v6, 0x1::option::some<0x1::type_name::TypeName>(arg3), arg4);
            let v8 = v1 + 0x1::vector::length<Piece>(&v7);
            v1 = v8;
            assert!(v8 <= 20, 13906835767779459122);
            let v9 = 0x2::table::borrow<0x1::string::String, Listing>(&arg0.listings, v4);
            v0 = v0 + v9.price;
            let v10 = Taken{
                listing : v4,
                nth     : v9.sold,
                price   : v9.price,
                picks   : v6,
                minting : v7,
            };
            0x1::vector::push_back<Taken>(v5, v10);
            v3 = v3 + 1;
        };
        0x1::vector::destroy_empty<0x1::string::String>(arg1);
        0x1::vector::destroy_empty<vector<u64>>(arg2);
        (v2, v0)
    }

    fun take_copy(arg0: &mut Shop, arg1: 0x1::string::String, arg2: &vector<u64>, arg3: 0x1::option::Option<0x1::type_name::TypeName>, arg4: address) : vector<Piece> {
        let v0 = is_drop(arg0, arg1);
        if (!v0) {
            assert!(arg0.phase != 0, 13906835853676052488);
        };
        let v1 = !v0 && arg0.phase == 1;
        if (v1) {
            assert!(allowance(arg0, arg4) > 0, 13906835866561085450);
            let v2 = 0x2::table::borrow_mut<address, u64>(&mut arg0.allowance, arg4);
            *v2 = *v2 - 1;
        };
        let v3 = 0x2::table::borrow_mut<0x1::string::String, Listing>(&mut arg0.listings, arg1);
        assert!(v3.open, 13906835892331151374);
        if (v1) {
            assert!(v3.sold < v3.early, 13906835896626380818);
        };
        if (0x1::option::is_some<0x1::type_name::TypeName>(&arg3)) {
            assert!(v3.currency == 0x1::option::destroy_some<0x1::type_name::TypeName>(arg3), 13906835900921610262);
        } else {
            0x1::option::destroy_none<0x1::type_name::TypeName>(arg3);
        };
        assert!(v3.sold < v3.total, 13906835905216184336);
        assert!(0x1::vector::length<u64>(arg2) == 0x1::vector::length<vector<Piece>>(&v3.choices), 13906835909512331298);
        let v4 = v3.pieces;
        let v5 = &v3.choices;
        let v6 = 0x1::vector::length<u64>(arg2);
        assert!(v6 == 0x1::vector::length<vector<Piece>>(v5), 13906835922395070463);
        let v7 = 0;
        while (v7 < v6) {
            let v8 = 0x1::vector::borrow<u64>(arg2, v7);
            let v9 = 0x1::vector::borrow<vector<Piece>>(v5, v7);
            assert!(*v8 < 0x1::vector::length<Piece>(v9), 13906835922397233186);
            0x1::vector::push_back<Piece>(&mut v4, *0x1::vector::borrow<Piece>(v9, *v8));
            v7 = v7 + 1;
        };
        v3.sold = v3.sold + 1;
        v4
    }

    public fun version(arg0: &Shop) : u64 {
        arg0.version
    }

    // decompiled from Move bytecode v7
}

