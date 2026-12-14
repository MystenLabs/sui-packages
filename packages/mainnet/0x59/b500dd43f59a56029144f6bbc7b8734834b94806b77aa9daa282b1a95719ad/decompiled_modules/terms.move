module 0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::terms {
    struct TermsRegistry has key {
        id: 0x2::object::UID,
    }

    struct TermsKey has copy, drop, store {
        creator_vault: 0x2::object::ID,
    }

    struct TierPrice has copy, drop, store {
        text: u64,
        image: u64,
    }

    struct Terms has key {
        id: 0x2::object::UID,
        creator_vault: 0x2::object::ID,
        version: u64,
        accepting: bool,
        audience: u8,
        text_price: u64,
        image_price: u64,
        images_enabled: bool,
        tier_prices: 0x2::vec_map::VecMap<0x2::object::ID, TierPrice>,
    }

    struct TipFloor has drop {
        creator_vault: 0x2::object::ID,
        valid: bool,
        text_minor: u64,
    }

    struct TermsChanged has copy, drop {
        terms: 0x2::object::ID,
        creator_vault: 0x2::object::ID,
        version: u64,
        accepting: bool,
        audience: u8,
        text_price: u64,
        image_price: u64,
        images_enabled: bool,
        tier_prices: 0x2::vec_map::VecMap<0x2::object::ID, TierPrice>,
    }

    public fun accepting(arg0: &Terms) : bool {
        arg0.accepting
    }

    fun assert_principal(arg0: &0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault, arg1: &0x2::tx_context::TxContext) {
        let v0 = 0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::payment_principal(arg0);
        let v1 = 0x2::tx_context::sender(arg1);
        assert!(0x1::option::contains<address>(&v0, &v1), 2);
    }

    public fun audience(arg0: &Terms) : u8 {
        arg0.audience
    }

    fun check_settings(arg0: u8, arg1: u64, arg2: u64, arg3: vector<0x2::object::ID>, arg4: vector<u64>, arg5: vector<u64>) : 0x2::vec_map::VecMap<0x2::object::ID, TierPrice> {
        assert!(arg0 == 0 || arg0 == 1, 5);
        assert!(is_valid_price(arg1) && is_valid_price(arg2), 4);
        let v0 = 0x1::vector::length<0x2::object::ID>(&arg3);
        let v1 = if (v0 <= 100) {
            if (0x1::vector::length<u64>(&arg4) == v0) {
                0x1::vector::length<u64>(&arg5) == v0
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 6);
        let v2 = 0x1::vector::empty<TierPrice>();
        let v3 = 0;
        while (v3 < v0) {
            let v4 = *0x1::vector::borrow<u64>(&arg4, v3);
            let v5 = *0x1::vector::borrow<u64>(&arg5, v3);
            assert!(is_valid_price(v4) && is_valid_price(v5), 4);
            assert!(!(arg0 == 0) || v4 <= arg1 && v5 <= arg2, 8);
            let v6 = TierPrice{
                text  : v4,
                image : v5,
            };
            0x1::vector::push_back<TierPrice>(&mut v2, v6);
            v3 = v3 + 1;
        };
        0x2::vec_map::from_keys_values<0x2::object::ID, TierPrice>(arg3, v2)
    }

    public fun create(arg0: &mut TermsRegistry, arg1: &0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault, arg2: &0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::VaultRole, arg3: bool, arg4: u8, arg5: u64, arg6: u64, arg7: bool, arg8: vector<0x2::object::ID>, arg9: vector<u64>, arg10: vector<u64>, arg11: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::object::id<0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault>(arg1);
        assert!(0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::binding_vault_id(arg2) == v0 && 0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::binding_role(arg2) == 0x1160aabf01cbac42e6b9a93ba548dce12520df822a0d18b7e7bd0919407e0b16::billing::creator_role(), 1);
        assert_principal(arg1, arg11);
        let v1 = TermsKey{creator_vault: v0};
        let v2 = Terms{
            id             : 0x2::derived_object::claim<TermsKey>(&mut arg0.id, v1),
            creator_vault  : v0,
            version        : 1,
            accepting      : arg3,
            audience       : arg4,
            text_price     : arg5,
            image_price    : arg6,
            images_enabled : arg7,
            tier_prices    : check_settings(arg4, arg5, arg6, arg8, arg9, arg10),
        };
        emit_changed(&v2);
        0x2::transfer::share_object<Terms>(v2);
    }

    public fun creator_vault(arg0: &Terms) : 0x2::object::ID {
        arg0.creator_vault
    }

    fun emit_changed(arg0: &Terms) {
        let v0 = TermsChanged{
            terms          : 0x2::object::id<Terms>(arg0),
            creator_vault  : arg0.creator_vault,
            version        : arg0.version,
            accepting      : arg0.accepting,
            audience       : arg0.audience,
            text_price     : arg0.text_price,
            image_price    : arg0.image_price,
            images_enabled : arg0.images_enabled,
            tier_prices    : arg0.tier_prices,
        };
        0x2::event::emit<TermsChanged>(v0);
    }

    public fun everyone() : u8 {
        0
    }

    public fun floor_creator_vault(arg0: &TipFloor) : 0x2::object::ID {
        arg0.creator_vault
    }

    public fun floor_valid(arg0: &TipFloor) : bool {
        arg0.valid
    }

    public fun image_kind() : u8 {
        1
    }

    public fun image_price(arg0: &Terms) : u64 {
        arg0.image_price
    }

    public fun images_enabled(arg0: &Terms) : bool {
        arg0.images_enabled
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = TermsRegistry{id: 0x2::object::new(arg0)};
        0x2::transfer::share_object<TermsRegistry>(v0);
    }

    public fun is_message_kind(arg0: u8) : bool {
        arg0 == 0 || arg0 == 1
    }

    public fun is_tip_kind(arg0: u8) : bool {
        arg0 == 2 || arg0 == 3
    }

    fun is_valid_price(arg0: u64) : bool {
        arg0 == 0 || arg0 >= 25 && arg0 <= 2000
    }

    public fun max_price() : u64 {
        2000
    }

    public fun max_tier_prices() : u64 {
        100
    }

    public fun min_price() : u64 {
        25
    }

    public fun min_tip(arg0: &TipFloor, arg1: u8) : u64 {
        assert!(is_tip_kind(arg1), 7);
        if (arg1 == 3) {
            0x1::u64::max(arg0.text_minor, 25)
        } else {
            25
        }
    }

    public fun open_to(arg0: &Terms, arg1: bool) : bool {
        arg0.audience == 0 || arg1
    }

    public fun price_for(arg0: &Terms, arg1: u8, arg2: 0x1::option::Option<0x2::object::ID>) : u64 {
        assert!(is_message_kind(arg1), 7);
        if (0x1::option::is_some<0x2::object::ID>(&arg2) && 0x2::vec_map::contains<0x2::object::ID, TierPrice>(&arg0.tier_prices, 0x1::option::borrow<0x2::object::ID>(&arg2))) {
            if (arg1 == 0) {
                0x2::vec_map::get<0x2::object::ID, TierPrice>(&arg0.tier_prices, 0x1::option::borrow<0x2::object::ID>(&arg2)).text
            } else {
                0x2::vec_map::get<0x2::object::ID, TierPrice>(&arg0.tier_prices, 0x1::option::borrow<0x2::object::ID>(&arg2)).image
            }
        } else if (arg1 == 0) {
            arg0.text_price
        } else {
            arg0.image_price
        }
    }

    public fun subscribers() : u8 {
        1
    }

    public fun terms_address(arg0: 0x2::object::ID, arg1: 0x2::object::ID) : address {
        let v0 = TermsKey{creator_vault: arg1};
        0x2::derived_object::derive_address<TermsKey>(arg0, v0)
    }

    public fun text_kind() : u8 {
        0
    }

    public fun text_price(arg0: &Terms) : u64 {
        arg0.text_price
    }

    public fun tier_image_price(arg0: &TierPrice) : u64 {
        arg0.image
    }

    public fun tier_prices(arg0: &Terms) : &0x2::vec_map::VecMap<0x2::object::ID, TierPrice> {
        &arg0.tier_prices
    }

    public fun tier_text_price(arg0: &TierPrice) : u64 {
        arg0.text
    }

    public fun tip_floor(arg0: &Terms) : TipFloor {
        let v0 = arg0.text_price;
        let v1 = 0;
        while (v1 < 0x2::vec_map::length<0x2::object::ID, TierPrice>(&arg0.tier_prices)) {
            let (_, v3) = 0x2::vec_map::get_entry_by_idx<0x2::object::ID, TierPrice>(&arg0.tier_prices, v1);
            v0 = 0x1::u64::max(v0, v3.text);
            v1 = v1 + 1;
        };
        TipFloor{
            creator_vault : arg0.creator_vault,
            valid         : true,
            text_minor    : v0,
        }
    }

    public fun tip_floor_unset(arg0: &TermsRegistry, arg1: 0x2::object::ID) : TipFloor {
        let v0 = TermsKey{creator_vault: arg1};
        TipFloor{
            creator_vault : arg1,
            valid         : !0x2::derived_object::exists<TermsKey>(&arg0.id, v0),
            text_minor    : 0,
        }
    }

    public fun tip_kind() : u8 {
        2
    }

    public fun tip_text_kind() : u8 {
        3
    }

    public fun update(arg0: &mut Terms, arg1: &0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault, arg2: bool, arg3: u8, arg4: u64, arg5: u64, arg6: bool, arg7: vector<0x2::object::ID>, arg8: vector<u64>, arg9: vector<u64>, arg10: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.creator_vault == 0x2::object::id<0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault>(arg1), 3);
        assert_principal(arg1, arg10);
        arg0.tier_prices = check_settings(arg3, arg4, arg5, arg7, arg8, arg9);
        arg0.version = arg0.version + 1;
        arg0.accepting = arg2;
        arg0.audience = arg3;
        arg0.text_price = arg4;
        arg0.image_price = arg5;
        arg0.images_enabled = arg6;
        emit_changed(arg0);
    }

    public fun version(arg0: &Terms) : u64 {
        arg0.version
    }

    // decompiled from Move bytecode v7
}

