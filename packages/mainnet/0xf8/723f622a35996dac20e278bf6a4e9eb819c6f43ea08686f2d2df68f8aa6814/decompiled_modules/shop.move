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

    struct ListingCoinPricesKey has copy, drop, store {
        listing: 0x1::string::String,
    }

    struct ListingCoinPrice has copy, drop, store {
        amount: u64,
        to: address,
    }

    struct ListingCoinPriceSet has copy, drop {
        listing: 0x1::string::String,
        coin: 0x1::type_name::TypeName,
        amount: u64,
        to: address,
    }

    struct BoughtInCoin has copy, drop {
        buyer: address,
        listing: 0x1::string::String,
        serial: u64,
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

    struct CoinPriceSet has copy, drop {
        token: 0x1::type_name::TypeName,
        coin: 0x1::type_name::TypeName,
        per_token: u64,
        to: address,
    }

    struct Retired has copy, drop, store {
        dummy_field: bool,
    }

    public fun add_choice(arg0: &mut Shop, arg1: &0xd14f072e0cdff42747ca9949f59c49ce901a082c75d2370fd138c1a8c7d03dcb::universe::AdminCap, arg2: 0x1::string::String, arg3: vector<Piece>) {
        let v0 = 0x2::table::borrow_mut<0x1::string::String, Listing>(&mut arg0.listings, arg2);
        assert!(v0.sold == 0, 13906836536577687588);
        assert!(!0x1::vector::is_empty<Piece>(&arg3), 13906836540872392736);
        0x1::vector::push_back<vector<Piece>>(&mut v0.choices, arg3);
    }

    public fun add_listing<T0>(arg0: &mut Shop, arg1: &0xd14f072e0cdff42747ca9949f59c49ce901a082c75d2370fd138c1a8c7d03dcb::universe::AdminCap, arg2: 0x1::string::String, arg3: u64, arg4: u64, arg5: u64, arg6: bool, arg7: vector<Piece>) {
        assert!(!0x2::table::contains<0x1::string::String, Listing>(&arg0.listings, arg2), 13906836424907751448);
        assert!(!0x1::vector::is_empty<Piece>(&arg7), 13906836429203243040);
        assert!(arg5 <= arg4, 13906836433497423892);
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
        assert!(arg0.version == 1, 13906835415589257222);
        assert!(0x2::table::contains<0x1::string::String, Listing>(&arg0.listings, arg4), 13906835419884617740);
        assert!(0xe2f75f77648329be3eac31d8455c81df95003dcb5ed50964102b7e1d44f82ad5::account::owner(arg3) == 0x2::object::uid_to_address(&arg0.id), 13906835424181551146);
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
        assert!(arg0.version == 1, 13906835651812458502);
        assert!(0xe2f75f77648329be3eac31d8455c81df95003dcb5ed50964102b7e1d44f82ad5::account::owner(arg3) == 0x2::object::uid_to_address(&arg0.id), 13906835656109785130);
        let v0 = 0x2::tx_context::sender(arg8);
        let (v1, v2) = take_cart(arg0, arg4, arg5, 0x1::type_name::with_original_ids<T0>(), v0);
        assert!(v2 <= arg6, 13906835668995473462);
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
        assert!(arg0.version == 1, 13906835772071542790);
        let v0 = 0x2::tx_context::sender(arg5);
        let (v1, _) = take_cart(arg0, arg2, arg3, 0x1::type_name::with_original_ids<T0>(), v0);
        let v3 = 0x1::vector::empty<ListingCoinPrice>();
        0x1::vector::reverse<0x1::string::String>(&mut arg2);
        let v4 = 0;
        while (v4 < 0x1::vector::length<0x1::string::String>(&arg2)) {
            let v5 = &mut v3;
            let v6 = coin_price_of<T1>(arg0, 0x1::vector::pop_back<0x1::string::String>(&mut arg2));
            if (0x1::option::is_some<ListingCoinPrice>(&v6)) {
                0x1::vector::push_back<ListingCoinPrice>(v5, 0x1::option::destroy_some<ListingCoinPrice>(v6));
                v4 = v4 + 1;
            } else {
                0x1::option::destroy_none<ListingCoinPrice>(v6);
                abort 13906835789253902380
            };
        };
        0x1::vector::destroy_empty<0x1::string::String>(arg2);
        let v7 = 0x1::vector::borrow<ListingCoinPrice>(&v3, 0).to;
        let v8 = &v3;
        let v9 = 0;
        let v10;
        while (v9 < 0x1::vector::length<ListingCoinPrice>(v8)) {
            if (!(0x1::vector::borrow<ListingCoinPrice>(v8, v9).to == v7)) {
                v10 = false;
                /* label 14 */
                assert!(v10, 13906835797844885564);
                let v11 = 0;
                0x1::vector::reverse<ListingCoinPrice>(&mut v3);
                let v12 = 0;
                while (v12 < 0x1::vector::length<ListingCoinPrice>(&v3)) {
                    let v13 = 0x1::vector::pop_back<ListingCoinPrice>(&mut v3);
                    v11 = v11 + v13.amount;
                    v12 = v12 + 1;
                };
                0x1::vector::destroy_empty<ListingCoinPrice>(v3);
                assert!(0x2::coin::value<T1>(&arg1) == v11, 13906835802138935342);
                0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(arg1, v7);
                let v14 = v1;
                0x1::vector::reverse<ListingCoinPrice>(&mut v3);
                assert!(0x1::vector::length<Taken>(&v14) == 0x1::vector::length<ListingCoinPrice>(&v3), 13906835823610822655);
                0x1::vector::reverse<Taken>(&mut v14);
                let v15 = 0;
                while (v15 < 0x1::vector::length<Taken>(&v14)) {
                    let v16 = 0x1::vector::pop_back<ListingCoinPrice>(&mut v3);
                    let Taken {
                        listing : v17,
                        nth     : v18,
                        price   : _,
                        picks   : v20,
                        minting : v21,
                    } = 0x1::vector::pop_back<Taken>(&mut v14);
                    let v22 = BoughtInCoin{
                        buyer   : v0,
                        listing : v17,
                        serial  : mint_nth(arg0, v17, v18, v21, v0, arg4, arg5),
                        coin    : 0x1::type_name::with_original_ids<T1>(),
                        paid    : v16.amount,
                        to      : v7,
                        picks   : v20,
                    };
                    0x2::event::emit<BoughtInCoin>(v22);
                    v15 = v15 + 1;
                };
                0x1::vector::destroy_empty<Taken>(v14);
                0x1::vector::destroy_empty<ListingCoinPrice>(v3);
                return
            };
            v9 = v9 + 1;
        };
        v10 = true;
        /* goto 14 */
    }

    entry fun buy_with<T0>(arg0: &mut Shop, arg1: 0x2::coin::Coin<T0>, arg2: 0x1::string::String, arg3: vector<u64>, arg4: &0x2::random::Random, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.version == 1, 13906835527258406918);
        assert!(0x2::table::contains<0x1::string::String, Listing>(&arg0.listings, arg2), 13906835531553767436);
        let v0 = 0x2::tx_context::sender(arg5);
        let v1 = take_copy(arg0, arg2, &arg3, 0x1::option::none<0x1::type_name::TypeName>(), v0);
        let v2 = coin_price_of<T0>(arg0, arg2);
        if (0x1::option::is_some<ListingCoinPrice>(&v2)) {
            let ListingCoinPrice {
                amount : v3,
                to     : v4,
            } = 0x1::option::destroy_some<ListingCoinPrice>(v2);
            assert!(0x2::coin::value<T0>(&arg1) == v3, 13906835553030832174);
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(arg1, v4);
            let v5 = BoughtInCoin{
                buyer   : v0,
                listing : arg2,
                serial  : mint_copy(arg0, arg2, v1, v0, arg4, arg5),
                coin    : 0x1::type_name::with_original_ids<T0>(),
                paid    : v3,
                to      : v4,
                picks   : arg3,
            };
            0x2::event::emit<BoughtInCoin>(v5);
            return
        } else {
            0x1::option::destroy_none<ListingCoinPrice>(v2);
            abort 13906835548735733804
        };
    }

    public fun clear_listing_coin_price<T0>(arg0: &mut Shop, arg1: &0xd14f072e0cdff42747ca9949f59c49ce901a082c75d2370fd138c1a8c7d03dcb::universe::AdminCap, arg2: 0x1::string::String) {
        assert!(arg0.version == 1, 13906836910237876230);
        let v0 = coin_price_of<T0>(arg0, arg2);
        if (0x1::option::is_none<ListingCoinPrice>(&v0)) {
            return
        };
        let v1 = 0x1::type_name::with_original_ids<T0>();
        let v2 = ListingCoinPricesKey{listing: arg2};
        let v3 = 0x2::dynamic_field::borrow_mut<ListingCoinPricesKey, 0x2::vec_map::VecMap<0x1::type_name::TypeName, ListingCoinPrice>>(&mut arg0.id, v2);
        let (_, _) = 0x2::vec_map::remove<0x1::type_name::TypeName, ListingCoinPrice>(v3, &v1);
        if (0x2::vec_map::is_empty<0x1::type_name::TypeName, ListingCoinPrice>(v3)) {
            0x2::dynamic_field::remove<ListingCoinPricesKey, 0x2::vec_map::VecMap<0x1::type_name::TypeName, ListingCoinPrice>>(&mut arg0.id, v2);
        };
        let v6 = ListingCoinPriceSet{
            listing : arg2,
            coin    : v1,
            amount  : 0,
            to      : @0x0,
        };
        0x2::event::emit<ListingCoinPriceSet>(v6);
    }

    public fun coin_price<T0, T1>(arg0: &Shop) : (u64, address) {
        (0, @0x0)
    }

    fun coin_price_of<T0>(arg0: &Shop, arg1: 0x1::string::String) : 0x1::option::Option<ListingCoinPrice> {
        let v0 = ListingCoinPricesKey{listing: arg1};
        if (!0x2::dynamic_field::exists<ListingCoinPricesKey>(&arg0.id, v0)) {
            return 0x1::option::none<ListingCoinPrice>()
        };
        let v1 = 0x1::type_name::with_original_ids<T0>();
        0x2::vec_map::try_get<0x1::type_name::TypeName, ListingCoinPrice>(0x2::dynamic_field::borrow<ListingCoinPricesKey, 0x2::vec_map::VecMap<0x1::type_name::TypeName, ListingCoinPrice>>(&arg0.id, v0), &v1)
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

    public fun listing_payee_in<T0>(arg0: &Shop, arg1: 0x1::string::String) : address {
        let v0 = coin_price_of<T0>(arg0, arg1);
        let v1 = if (0x1::option::is_some<ListingCoinPrice>(&v0)) {
            let v2 = 0x1::option::destroy_some<ListingCoinPrice>(v0);
            0x1::option::some<address>(v2.to)
        } else {
            0x1::option::destroy_none<ListingCoinPrice>(v0);
            0x1::option::none<address>()
        };
        let v3 = v1;
        if (0x1::option::is_some<address>(&v3)) {
            0x1::option::destroy_some<address>(v3)
        } else {
            0x1::option::destroy_none<address>(v3);
            @0x0
        }
    }

    public fun listing_price(arg0: &Shop, arg1: 0x1::string::String) : u64 {
        0x2::table::borrow<0x1::string::String, Listing>(&arg0.listings, arg1).price
    }

    public fun listing_price_in<T0>(arg0: &Shop, arg1: 0x1::string::String) : u64 {
        let v0 = coin_price_of<T0>(arg0, arg1);
        let v1 = if (0x1::option::is_some<ListingCoinPrice>(&v0)) {
            let v2 = 0x1::option::destroy_some<ListingCoinPrice>(v0);
            0x1::option::some<u64>(v2.amount)
        } else {
            0x1::option::destroy_none<ListingCoinPrice>(v0);
            0x1::option::none<u64>()
        };
        let v3 = v1;
        if (0x1::option::is_some<u64>(&v3)) {
            0x1::option::destroy_some<u64>(v3)
        } else {
            0x1::option::destroy_none<u64>(v3);
            0
        }
    }

    public fun listing_sold(arg0: &Shop, arg1: 0x1::string::String) : u64 {
        0x2::table::borrow<0x1::string::String, Listing>(&arg0.listings, arg1).sold
    }

    public fun listing_total(arg0: &Shop, arg1: 0x1::string::String) : u64 {
        0x2::table::borrow<0x1::string::String, Listing>(&arg0.listings, arg1).total
    }

    public fun make_drop(arg0: &mut Shop, arg1: &0xd14f072e0cdff42747ca9949f59c49ce901a082c75d2370fd138c1a8c7d03dcb::universe::AdminCap, arg2: 0x1::string::String, arg3: 0x1::string::String) {
        assert!(arg0.version == 1, 13906836618180100102);
        assert!(0x2::table::contains<0x1::string::String, Listing>(&arg0.listings, arg2), 13906836622475460620);
        let v0 = 0x2::table::borrow_mut<0x1::string::String, Listing>(&mut arg0.listings, arg2);
        assert!(v0.sold == 0, 13906836631067099174);
        v0.drop_edition = 0x1::option::some<0x1::string::String>(arg3);
    }

    public fun migrate(arg0: &mut Shop, arg1: &0xd14f072e0cdff42747ca9949f59c49ce901a082c75d2370fd138c1a8c7d03dcb::universe::AdminCap) {
        assert!(arg0.version < 1, 13906836712671608872);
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
        assert!(v4 == 0, 13906836575231737882);
        let v10 = ListingCoinPricesKey{listing: arg2};
        0x2::dynamic_field::remove_opt<ListingCoinPricesKey, 0x2::vec_map::VecMap<0x1::type_name::TypeName, ListingCoinPrice>>(&mut arg0.id, v10);
    }

    public fun send_payments<T0>(arg0: &mut Shop, arg1: &0xd14f072e0cdff42747ca9949f59c49ce901a082c75d2370fd138c1a8c7d03dcb::universe::AdminCap, arg2: &mut 0xe2f75f77648329be3eac31d8455c81df95003dcb5ed50964102b7e1d44f82ad5::account::Account, arg3: &0xe2f75f77648329be3eac31d8455c81df95003dcb5ed50964102b7e1d44f82ad5::account::Account, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) : 0xe2f75f77648329be3eac31d8455c81df95003dcb5ed50964102b7e1d44f82ad5::request::Request<0xe2f75f77648329be3eac31d8455c81df95003dcb5ed50964102b7e1d44f82ad5::send_funds::SendFunds<0x2::balance::Balance<T0>>> {
        let v0 = 0xe2f75f77648329be3eac31d8455c81df95003dcb5ed50964102b7e1d44f82ad5::account::new_auth_as_object(&mut arg0.id);
        0xe2f75f77648329be3eac31d8455c81df95003dcb5ed50964102b7e1d44f82ad5::account::send_balance<T0>(arg2, &v0, arg3, arg4, arg5)
    }

    public fun set_allowance(arg0: &mut Shop, arg1: &0xd14f072e0cdff42747ca9949f59c49ce901a082c75d2370fd138c1a8c7d03dcb::universe::AdminCap, arg2: vector<address>, arg3: vector<u64>) {
        assert!(0x1::vector::length<address>(&arg2) == 0x1::vector::length<u64>(&arg3), 13906837090628075550);
        0x1::vector::reverse<u64>(&mut arg3);
        assert!(0x1::vector::length<address>(&arg2) == 0x1::vector::length<u64>(&arg3), 13906837099216109567);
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
        abort 13906836974665662520
    }

    public fun set_early(arg0: &mut Shop, arg1: &0xd14f072e0cdff42747ca9949f59c49ce901a082c75d2370fd138c1a8c7d03dcb::universe::AdminCap, arg2: 0x1::string::String, arg3: u64) {
        let v0 = 0x2::table::borrow_mut<0x1::string::String, Listing>(&mut arg0.listings, arg2);
        assert!(arg3 <= v0.total, 13906837000433106964);
        v0.early = arg3;
    }

    public fun set_listing_coin_price<T0>(arg0: &mut Shop, arg1: &0xd14f072e0cdff42747ca9949f59c49ce901a082c75d2370fd138c1a8c7d03dcb::universe::AdminCap, arg2: 0x1::string::String, arg3: u64, arg4: address) {
        assert!(arg0.version == 1, 13906836785683824646);
        assert!(0x2::table::contains<0x1::string::String, Listing>(&arg0.listings, arg2), 13906836789979185164);
        assert!(arg3 > 0, 13906836794277167162);
        let v0 = 0x1::type_name::with_original_ids<T0>();
        let v1 = CoinPriceKey{
            token : 0x2::table::borrow<0x1::string::String, Listing>(&arg0.listings, arg2).currency,
            coin  : v0,
        };
        shut_retired_price(arg0, v1);
        let v2 = ListingCoinPricesKey{listing: arg2};
        if (!0x2::dynamic_field::exists<ListingCoinPricesKey>(&arg0.id, v2)) {
            0x2::dynamic_field::add<ListingCoinPricesKey, 0x2::vec_map::VecMap<0x1::type_name::TypeName, ListingCoinPrice>>(&mut arg0.id, v2, 0x2::vec_map::empty<0x1::type_name::TypeName, ListingCoinPrice>());
        };
        let v3 = 0x2::dynamic_field::borrow_mut<ListingCoinPricesKey, 0x2::vec_map::VecMap<0x1::type_name::TypeName, ListingCoinPrice>>(&mut arg0.id, v2);
        if (0x2::vec_map::contains<0x1::type_name::TypeName, ListingCoinPrice>(v3, &v0)) {
            let (_, _) = 0x2::vec_map::remove<0x1::type_name::TypeName, ListingCoinPrice>(v3, &v0);
        };
        let v6 = ListingCoinPrice{
            amount : arg3,
            to     : arg4,
        };
        0x2::vec_map::insert<0x1::type_name::TypeName, ListingCoinPrice>(v3, v0, v6);
        let v7 = ListingCoinPriceSet{
            listing : arg2,
            coin    : v0,
            amount  : arg3,
            to      : arg4,
        };
        0x2::event::emit<ListingCoinPriceSet>(v7);
    }

    public fun set_open(arg0: &mut Shop, arg1: &0xd14f072e0cdff42747ca9949f59c49ce901a082c75d2370fd138c1a8c7d03dcb::universe::AdminCap, arg2: 0x1::string::String, arg3: bool) {
        0x2::table::borrow_mut<0x1::string::String, Listing>(&mut arg0.listings, arg2).open = arg3;
    }

    public fun set_phase(arg0: &mut Shop, arg1: &0xd14f072e0cdff42747ca9949f59c49ce901a082c75d2370fd138c1a8c7d03dcb::universe::AdminCap, arg2: u8) {
        assert!(arg2 <= 2, 13906837043383304220);
        arg0.phase = arg2;
    }

    public fun set_price(arg0: &mut Shop, arg1: &0xd14f072e0cdff42747ca9949f59c49ce901a082c75d2370fd138c1a8c7d03dcb::universe::AdminCap, arg2: 0x1::string::String, arg3: u64) {
        0x2::table::borrow_mut<0x1::string::String, Listing>(&mut arg0.listings, arg2).price = arg3;
    }

    fun shut_retired_price(arg0: &mut Shop, arg1: CoinPriceKey) {
        if (0x2::dynamic_field::exists_with_type<CoinPriceKey, Retired>(&arg0.id, arg1)) {
            return
        };
        0x2::dynamic_field::remove_opt<CoinPriceKey, CoinPrice>(&mut arg0.id, arg1);
        let v0 = Retired{dummy_field: false};
        0x2::dynamic_field::add<CoinPriceKey, Retired>(&mut arg0.id, arg1, v0);
    }

    fun take_cart(arg0: &mut Shop, arg1: vector<0x1::string::String>, arg2: vector<vector<u64>>, arg3: 0x1::type_name::TypeName, arg4: address) : (vector<Taken>, u64) {
        assert!(!0x1::vector::is_empty<0x1::string::String>(&arg1), 13906835888038412336);
        assert!(0x1::vector::length<0x1::string::String>(&arg1) == 0x1::vector::length<vector<u64>>(&arg2), 13906835892333641780);
        let v0 = 0;
        let v1 = 0;
        let v2 = 0x1::vector::empty<Taken>();
        0x1::vector::reverse<vector<u64>>(&mut arg2);
        assert!(0x1::vector::length<0x1::string::String>(&arg1) == 0x1::vector::length<vector<u64>>(&arg2), 13906835909510168575);
        0x1::vector::reverse<0x1::string::String>(&mut arg1);
        let v3 = 0;
        while (v3 < 0x1::vector::length<0x1::string::String>(&arg1)) {
            let v4 = 0x1::vector::pop_back<0x1::string::String>(&mut arg1);
            let v5 = &mut v2;
            let v6 = 0x1::vector::pop_back<vector<u64>>(&mut arg2);
            assert!(0x2::table::contains<0x1::string::String, Listing>(&arg0.listings, v4), 13906835909510889484);
            let v7 = take_copy(arg0, v4, &v6, 0x1::option::some<0x1::type_name::TypeName>(arg3), arg4);
            let v8 = v1 + 0x1::vector::length<Piece>(&v7);
            v1 = v8;
            assert!(v8 <= 20, 13906835922398281778);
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
            assert!(arg0.phase != 0, 13906836008294875144);
        };
        let v1 = !v0 && arg0.phase == 1;
        if (v1) {
            assert!(allowance(arg0, arg4) > 0, 13906836021179908106);
            let v2 = 0x2::table::borrow_mut<address, u64>(&mut arg0.allowance, arg4);
            *v2 = *v2 - 1;
        };
        let v3 = 0x2::table::borrow_mut<0x1::string::String, Listing>(&mut arg0.listings, arg1);
        assert!(v3.open, 13906836046949974030);
        if (v1) {
            assert!(v3.sold < v3.early, 13906836051245203474);
        };
        if (0x1::option::is_some<0x1::type_name::TypeName>(&arg3)) {
            assert!(v3.currency == 0x1::option::destroy_some<0x1::type_name::TypeName>(arg3), 13906836055540432918);
        } else {
            0x1::option::destroy_none<0x1::type_name::TypeName>(arg3);
        };
        assert!(v3.sold < v3.total, 13906836059835006992);
        assert!(0x1::vector::length<u64>(arg2) == 0x1::vector::length<vector<Piece>>(&v3.choices), 13906836064131153954);
        let v4 = v3.pieces;
        let v5 = &v3.choices;
        let v6 = 0x1::vector::length<u64>(arg2);
        assert!(v6 == 0x1::vector::length<vector<Piece>>(v5), 13906836077013893119);
        let v7 = 0;
        while (v7 < v6) {
            let v8 = 0x1::vector::borrow<u64>(arg2, v7);
            let v9 = 0x1::vector::borrow<vector<Piece>>(v5, v7);
            assert!(*v8 < 0x1::vector::length<Piece>(v9), 13906836077016055842);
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

