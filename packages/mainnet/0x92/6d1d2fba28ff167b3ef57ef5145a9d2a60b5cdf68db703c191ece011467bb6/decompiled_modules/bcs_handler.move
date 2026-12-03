module 0xe74481697f432ddee8dd6f9bd13b9d0297a5b63d55f3db25c4d3b5d34dad85b7::bcs_handler {
    struct Trade has copy, drop {
        maker_order_signature: vector<u8>,
        taker_order_signature: vector<u8>,
        quantity: u64,
        timestamp: u64,
    }

    struct Deposit has copy, drop {
        id: address,
        asset: 0x1::string::String,
        from: address,
        to: address,
        amount: u64,
        nonce: u128,
        tainted: bool,
    }

    struct OperatorUpdate has copy, drop {
        operator_type: 0x1::string::String,
        previous_operator: address,
        new_operator: address,
    }

    public fun dec_adjust_leverage(arg0: vector<u8>) : (address, address, 0x1::string::String, u64, u64, u64) {
        let v0 = 0x2::bcs::new(arg0);
        let v1 = 0x2::bcs::peel_address(&mut v0);
        let v2 = 0x2::bcs::peel_address(&mut v0);
        let v3 = 0x2::bcs::peel_vec_u8(&mut v0);
        let v4 = 0x2::bcs::peel_u64(&mut v0);
        let v5 = 0x2::bcs::peel_u64(&mut v0);
        let v6 = 0x2::bcs::peel_u64(&mut v0);
        let v7 = 0x2::bcs::to_bytes<address>(&v1);
        0x1::vector::append<u8>(&mut v7, 0x2::bcs::to_bytes<address>(&v2));
        0x1::vector::append<u8>(&mut v7, 0x2::bcs::to_bytes<vector<u8>>(&v3));
        0x1::vector::append<u8>(&mut v7, 0x2::bcs::to_bytes<u64>(&v4));
        0x1::vector::append<u8>(&mut v7, 0x2::bcs::to_bytes<u64>(&v5));
        0x1::vector::append<u8>(&mut v7, 0x2::bcs::to_bytes<u64>(&v6));
        assert!(v7 == arg0, 0xe74481697f432ddee8dd6f9bd13b9d0297a5b63d55f3db25c4d3b5d34dad85b7::errors::non_canonical_payload());
        (v1, v2, 0x1::string::utf8(v3), v4, v5, v6)
    }

    public fun dec_adjust_margin(arg0: vector<u8>) : (address, address, 0x1::string::String, bool, u64, u64, u64) {
        let v0 = 0x2::bcs::new(arg0);
        let v1 = 0x2::bcs::peel_address(&mut v0);
        let v2 = 0x2::bcs::peel_address(&mut v0);
        let v3 = 0x2::bcs::peel_vec_u8(&mut v0);
        let v4 = 0x2::bcs::peel_bool(&mut v0);
        let v5 = 0x2::bcs::peel_u64(&mut v0);
        let v6 = 0x2::bcs::peel_u64(&mut v0);
        let v7 = 0x2::bcs::peel_u64(&mut v0);
        let v8 = 0x2::bcs::to_bytes<address>(&v1);
        0x1::vector::append<u8>(&mut v8, 0x2::bcs::to_bytes<address>(&v2));
        0x1::vector::append<u8>(&mut v8, 0x2::bcs::to_bytes<vector<u8>>(&v3));
        0x1::vector::append<u8>(&mut v8, 0x2::bcs::to_bytes<bool>(&v4));
        0x1::vector::append<u8>(&mut v8, 0x2::bcs::to_bytes<u64>(&v5));
        0x1::vector::append<u8>(&mut v8, 0x2::bcs::to_bytes<u64>(&v6));
        0x1::vector::append<u8>(&mut v8, 0x2::bcs::to_bytes<u64>(&v7));
        assert!(v8 == arg0, 0xe74481697f432ddee8dd6f9bd13b9d0297a5b63d55f3db25c4d3b5d34dad85b7::errors::non_canonical_payload());
        (v1, v2, 0x1::string::utf8(v3), v4, v5, v6, v7)
    }

    public fun dec_adl(arg0: vector<u8>) : (vector<u8>, address, address, address, bool, bool, 0x1::string::String, u64, u64, u64, u64) {
        let v0 = 0x2::bcs::new(arg0);
        (0x2::bcs::peel_vec_u8(&mut v0), 0x2::bcs::peel_address(&mut v0), 0x2::bcs::peel_address(&mut v0), 0x2::bcs::peel_address(&mut v0), 0x2::bcs::peel_bool(&mut v0), 0x2::bcs::peel_bool(&mut v0), 0x1::string::utf8(0x2::bcs::peel_vec_u8(&mut v0)), 0x2::bcs::peel_u64(&mut v0), 0x2::bcs::peel_u64(&mut v0), 0x2::bcs::peel_u64(&mut v0), 0x2::bcs::peel_u64(&mut v0))
    }

    public fun dec_apply_funding_rate(arg0: vector<u8>) : (address, u64, vector<address>, u64, u64, 0x1::string::String) {
        let v0 = 0x2::bcs::new(arg0);
        (0x2::bcs::peel_address(&mut v0), 0x2::bcs::peel_u64(&mut v0), 0x2::bcs::peel_vec_address(&mut v0), 0x2::bcs::peel_u64(&mut v0), 0x2::bcs::peel_u64(&mut v0), 0x1::string::utf8(0x2::bcs::peel_vec_u8(&mut v0)))
    }

    public fun dec_authorization(arg0: vector<u8>) : (address, address, address, bool, u64, u64) {
        let v0 = 0x2::bcs::new(arg0);
        let v1 = 0x2::bcs::peel_address(&mut v0);
        let v2 = 0x2::bcs::peel_address(&mut v0);
        let v3 = 0x2::bcs::peel_address(&mut v0);
        let v4 = 0x2::bcs::peel_bool(&mut v0);
        let v5 = 0x2::bcs::peel_u64(&mut v0);
        let v6 = 0x2::bcs::peel_u64(&mut v0);
        let v7 = 0x2::bcs::to_bytes<address>(&v1);
        0x1::vector::append<u8>(&mut v7, 0x2::bcs::to_bytes<address>(&v2));
        0x1::vector::append<u8>(&mut v7, 0x2::bcs::to_bytes<address>(&v3));
        0x1::vector::append<u8>(&mut v7, 0x2::bcs::to_bytes<bool>(&v4));
        0x1::vector::append<u8>(&mut v7, 0x2::bcs::to_bytes<u64>(&v5));
        0x1::vector::append<u8>(&mut v7, 0x2::bcs::to_bytes<u64>(&v6));
        assert!(v7 == arg0, 0xe74481697f432ddee8dd6f9bd13b9d0297a5b63d55f3db25c4d3b5d34dad85b7::errors::non_canonical_payload());
        (v1, v2, v3, v4, v5, v6)
    }

    public fun dec_authorize_liquidator(arg0: vector<u8>) : (vector<u8>, address, address, bool, u64, u64) {
        let v0 = 0x2::bcs::new(arg0);
        (0x2::bcs::peel_vec_u8(&mut v0), 0x2::bcs::peel_address(&mut v0), 0x2::bcs::peel_address(&mut v0), 0x2::bcs::peel_bool(&mut v0), 0x2::bcs::peel_u64(&mut v0), 0x2::bcs::peel_u64(&mut v0))
    }

    public fun dec_close_position(arg0: vector<u8>) : (address, address, 0x1::string::String, bool, u64, u64) {
        let v0 = 0x2::bcs::new(arg0);
        let v1 = 0x2::bcs::peel_address(&mut v0);
        let v2 = 0x2::bcs::peel_address(&mut v0);
        let v3 = 0x2::bcs::peel_vec_u8(&mut v0);
        let v4 = 0x2::bcs::peel_bool(&mut v0);
        let v5 = 0x2::bcs::peel_u64(&mut v0);
        let v6 = 0x2::bcs::peel_u64(&mut v0);
        let v7 = 0x2::bcs::to_bytes<address>(&v1);
        0x1::vector::append<u8>(&mut v7, 0x2::bcs::to_bytes<address>(&v2));
        0x1::vector::append<u8>(&mut v7, 0x2::bcs::to_bytes<vector<u8>>(&v3));
        0x1::vector::append<u8>(&mut v7, 0x2::bcs::to_bytes<bool>(&v4));
        0x1::vector::append<u8>(&mut v7, 0x2::bcs::to_bytes<u64>(&v5));
        0x1::vector::append<u8>(&mut v7, 0x2::bcs::to_bytes<u64>(&v6));
        assert!(v7 == arg0, 0xe74481697f432ddee8dd6f9bd13b9d0297a5b63d55f3db25c4d3b5d34dad85b7::errors::non_canonical_payload());
        (v1, v2, 0x1::string::utf8(v3), v4, v5, v6)
    }

    public fun dec_liquidation(arg0: vector<u8>) : (vector<u8>, address, address, address, 0x1::string::String, u64, bool, bool, bool, u64, u64, u64, u64) {
        let v0 = 0x2::bcs::new(arg0);
        (0x2::bcs::peel_vec_u8(&mut v0), 0x2::bcs::peel_address(&mut v0), 0x2::bcs::peel_address(&mut v0), 0x2::bcs::peel_address(&mut v0), 0x1::string::utf8(0x2::bcs::peel_vec_u8(&mut v0)), 0x2::bcs::peel_u64(&mut v0), 0x2::bcs::peel_bool(&mut v0), 0x2::bcs::peel_bool(&mut v0), 0x2::bcs::peel_bool(&mut v0), 0x2::bcs::peel_u64(&mut v0), 0x2::bcs::peel_u64(&mut v0), 0x2::bcs::peel_u64(&mut v0), 0x2::bcs::peel_u64(&mut v0))
    }

    public fun dec_market_details(arg0: vector<u8>) : (0x1::string::String, u64, bool, u64) {
        let v0 = 0x2::bcs::new(arg0);
        (0x1::string::utf8(0x2::bcs::peel_vec_u8(&mut v0)), 0x2::bcs::peel_u64(&mut v0), 0x2::bcs::peel_bool(&mut v0), 0x2::bcs::peel_u64(&mut v0))
    }

    public fun dec_order(arg0: vector<u8>) : (vector<u8>, address, address, 0x1::string::String, u64, u64, u64, bool, bool, u64, u64, u64) {
        let v0 = 0x2::bcs::new(arg0);
        let v1 = 0x2::bcs::peel_address(&mut v0);
        let v2 = 0x2::bcs::peel_address(&mut v0);
        let v3 = 0x2::bcs::peel_vec_u8(&mut v0);
        let v4 = 0x2::bcs::peel_u64(&mut v0);
        let v5 = 0x2::bcs::peel_u64(&mut v0);
        let v6 = 0x2::bcs::peel_u64(&mut v0);
        let v7 = 0x2::bcs::peel_vec_u8(&mut v0);
        let v8 = 0x2::bcs::peel_vec_u8(&mut v0);
        let v9 = 0x2::bcs::peel_u64(&mut v0);
        let v10 = 0x2::bcs::peel_u64(&mut v0);
        let v11 = 0x2::bcs::peel_u64(&mut v0);
        let v12 = 0x2::bcs::to_bytes<address>(&v1);
        0x1::vector::append<u8>(&mut v12, 0x2::bcs::to_bytes<address>(&v2));
        0x1::vector::append<u8>(&mut v12, 0x2::bcs::to_bytes<vector<u8>>(&v3));
        0x1::vector::append<u8>(&mut v12, 0x2::bcs::to_bytes<u64>(&v4));
        0x1::vector::append<u8>(&mut v12, 0x2::bcs::to_bytes<u64>(&v5));
        0x1::vector::append<u8>(&mut v12, 0x2::bcs::to_bytes<u64>(&v6));
        0x1::vector::append<u8>(&mut v12, 0x2::bcs::to_bytes<vector<u8>>(&v7));
        0x1::vector::append<u8>(&mut v12, 0x2::bcs::to_bytes<vector<u8>>(&v8));
        0x1::vector::append<u8>(&mut v12, 0x2::bcs::to_bytes<u64>(&v9));
        0x1::vector::append<u8>(&mut v12, 0x2::bcs::to_bytes<u64>(&v10));
        0x1::vector::append<u8>(&mut v12, 0x2::bcs::to_bytes<u64>(&v11));
        assert!(v12 == arg0, 0xe74481697f432ddee8dd6f9bd13b9d0297a5b63d55f3db25c4d3b5d34dad85b7::errors::non_canonical_payload());
        (0x2::hash::blake2b256(&arg0), v1, v2, 0x1::string::utf8(v3), v4, v5, v6, 0x1::string::utf8(v7) == 0xe74481697f432ddee8dd6f9bd13b9d0297a5b63d55f3db25c4d3b5d34dad85b7::constants::position_long(), 0x1::string::utf8(v8) == 0xe74481697f432ddee8dd6f9bd13b9d0297a5b63d55f3db25c4d3b5d34dad85b7::constants::position_isolated(), v9, v10, v11)
    }

    public fun dec_prune_table(arg0: vector<u8>) : (vector<u8>, address, vector<vector<u8>>, u8, u64, u64) {
        let v0 = 0x2::bcs::new(arg0);
        (0x2::bcs::peel_vec_u8(&mut v0), 0x2::bcs::peel_address(&mut v0), 0x2::bcs::peel_vec_vec_u8(&mut v0), 0x2::bcs::peel_u8(&mut v0), 0x2::bcs::peel_u64(&mut v0), 0x2::bcs::peel_u64(&mut v0))
    }

    public fun dec_set_account_type(arg0: vector<u8>) : (vector<u8>, address, address, bool, u64, u64) {
        let v0 = 0x2::bcs::new(arg0);
        (0x2::bcs::peel_vec_u8(&mut v0), 0x2::bcs::peel_address(&mut v0), 0x2::bcs::peel_address(&mut v0), 0x2::bcs::peel_bool(&mut v0), 0x2::bcs::peel_u64(&mut v0), 0x2::bcs::peel_u64(&mut v0))
    }

    public(friend) fun dec_set_deposits_pause(arg0: vector<u8>) : (vector<u8>, address, bool, u64, u64) {
        let v0 = 0x2::bcs::new(arg0);
        (0x2::bcs::peel_vec_u8(&mut v0), 0x2::bcs::peel_address(&mut v0), 0x2::bcs::peel_bool(&mut v0), 0x2::bcs::peel_u64(&mut v0), 0x2::bcs::peel_u64(&mut v0))
    }

    public fun dec_set_fee_tier(arg0: vector<u8>) : (vector<u8>, address, address, u64, u64, bool, u64, u64) {
        let v0 = 0x2::bcs::new(arg0);
        (0x2::bcs::peel_vec_u8(&mut v0), 0x2::bcs::peel_address(&mut v0), 0x2::bcs::peel_address(&mut v0), 0x2::bcs::peel_u64(&mut v0), 0x2::bcs::peel_u64(&mut v0), 0x2::bcs::peel_bool(&mut v0), 0x2::bcs::peel_u64(&mut v0), 0x2::bcs::peel_u64(&mut v0))
    }

    public fun dec_set_funding_rate(arg0: vector<u8>) : (vector<u8>, address, u64, vector<vector<u8>>, u64, u64) {
        let v0 = 0x2::bcs::new(arg0);
        (0x2::bcs::peel_vec_u8(&mut v0), 0x2::bcs::peel_address(&mut v0), 0x2::bcs::peel_u64(&mut v0), 0x2::bcs::peel_vec_vec_u8(&mut v0), 0x2::bcs::peel_u64(&mut v0), 0x2::bcs::peel_u64(&mut v0))
    }

    public fun dec_set_gas_fee(arg0: vector<u8>) : (vector<u8>, address, u64, u64, u64) {
        let v0 = 0x2::bcs::new(arg0);
        (0x2::bcs::peel_vec_u8(&mut v0), 0x2::bcs::peel_address(&mut v0), 0x2::bcs::peel_u64(&mut v0), 0x2::bcs::peel_u64(&mut v0), 0x2::bcs::peel_u64(&mut v0))
    }

    public fun dec_set_gas_pool(arg0: vector<u8>) : (vector<u8>, address, address, u64, u64) {
        let v0 = 0x2::bcs::new(arg0);
        (0x2::bcs::peel_vec_u8(&mut v0), 0x2::bcs::peel_address(&mut v0), 0x2::bcs::peel_address(&mut v0), 0x2::bcs::peel_u64(&mut v0), 0x2::bcs::peel_u64(&mut v0))
    }

    public(friend) fun dec_set_withdrawals_pause(arg0: vector<u8>) : (vector<u8>, address, bool, u64, u64) {
        let v0 = 0x2::bcs::new(arg0);
        (0x2::bcs::peel_vec_u8(&mut v0), 0x2::bcs::peel_address(&mut v0), 0x2::bcs::peel_bool(&mut v0), 0x2::bcs::peel_u64(&mut v0), 0x2::bcs::peel_u64(&mut v0))
    }

    public fun dec_tee_update_account_type(arg0: vector<u8>) : (vector<u8>, address, address, bool, u64, u64) {
        let v0 = 0x2::bcs::new(arg0);
        (0x2::bcs::peel_vec_u8(&mut v0), 0x2::bcs::peel_address(&mut v0), 0x2::bcs::peel_address(&mut v0), 0x2::bcs::peel_bool(&mut v0), 0x2::bcs::peel_u64(&mut v0), 0x2::bcs::peel_u64(&mut v0))
    }

    public fun dec_tee_update_assets(arg0: vector<u8>) : (vector<u8>, address, address, 0x1::string::String, u64, u64, u64) {
        abort 0xe74481697f432ddee8dd6f9bd13b9d0297a5b63d55f3db25c4d3b5d34dad85b7::errors::deprecated_function()
    }

    public(friend) fun dec_tee_update_assets_v2(arg0: vector<u8>) : (vector<u8>, address, address, address, 0x1::string::String, u64, u64, u64) {
        let v0 = 0x2::bcs::new(arg0);
        (0x2::bcs::peel_vec_u8(&mut v0), 0x2::bcs::peel_address(&mut v0), 0x2::bcs::peel_address(&mut v0), 0x2::bcs::peel_address(&mut v0), 0x1::string::utf8(0x2::bcs::peel_vec_u8(&mut v0)), 0x2::bcs::peel_u64(&mut v0), 0x2::bcs::peel_u64(&mut v0), 0x2::bcs::peel_u64(&mut v0))
    }

    public fun dec_tee_update_authorized_account(arg0: vector<u8>) : (vector<u8>, address, address, vector<address>, u64, u64) {
        let v0 = 0x2::bcs::new(arg0);
        (0x2::bcs::peel_vec_u8(&mut v0), 0x2::bcs::peel_address(&mut v0), 0x2::bcs::peel_address(&mut v0), 0x2::bcs::peel_vec_address(&mut v0), 0x2::bcs::peel_u64(&mut v0), 0x2::bcs::peel_u64(&mut v0))
    }

    public fun dec_tee_update_position(arg0: vector<u8>) : (vector<u8>, address, address, 0x1::string::String, u64, u64, u64, u64, bool, bool, 0x1::option::Option<u64>, 0x1::option::Option<u64>, 0x1::option::Option<u64>, 0x1::option::Option<bool>, u64, u64) {
        let v0 = 0x2::bcs::new(arg0);
        (0x2::bcs::peel_vec_u8(&mut v0), 0x2::bcs::peel_address(&mut v0), 0x2::bcs::peel_address(&mut v0), 0x1::string::utf8(0x2::bcs::peel_vec_u8(&mut v0)), 0x2::bcs::peel_u64(&mut v0), 0x2::bcs::peel_u64(&mut v0), 0x2::bcs::peel_u64(&mut v0), 0x2::bcs::peel_u64(&mut v0), 0x2::bcs::peel_bool(&mut v0), 0x2::bcs::peel_bool(&mut v0), 0x2::bcs::peel_option_u64(&mut v0), 0x2::bcs::peel_option_u64(&mut v0), 0x2::bcs::peel_option_u64(&mut v0), 0x2::bcs::peel_option_bool(&mut v0), 0x2::bcs::peel_u64(&mut v0), 0x2::bcs::peel_u64(&mut v0))
    }

    public fun dec_tee_update_user_trade_fee(arg0: vector<u8>) : (vector<u8>, address, address, u64, u64, bool, u64, u64) {
        let v0 = 0x2::bcs::new(arg0);
        (0x2::bcs::peel_vec_u8(&mut v0), 0x2::bcs::peel_address(&mut v0), 0x2::bcs::peel_address(&mut v0), 0x2::bcs::peel_u64(&mut v0), 0x2::bcs::peel_u64(&mut v0), 0x2::bcs::peel_bool(&mut v0), 0x2::bcs::peel_u64(&mut v0), 0x2::bcs::peel_u64(&mut v0))
    }

    public fun dec_trades_batch(arg0: vector<u8>) : (vector<vector<u8>>, vector<vector<u8>>, vector<vector<u8>>, vector<vector<u8>>, vector<u64>) {
        let v0 = 0x2::bcs::new(arg0);
        (0x2::bcs::peel_vec_vec_u8(&mut v0), 0x2::bcs::peel_vec_vec_u8(&mut v0), 0x2::bcs::peel_vec_vec_u8(&mut v0), 0x2::bcs::peel_vec_vec_u8(&mut v0), 0x2::bcs::peel_vec_u64(&mut v0))
    }

    public fun dec_withdrawal(arg0: vector<u8>) : (address, 0x1::string::String, address, u64, u64, u64) {
        let v0 = 0x2::bcs::new(arg0);
        let v1 = 0x2::bcs::peel_address(&mut v0);
        let v2 = 0x2::bcs::peel_vec_u8(&mut v0);
        let v3 = 0x2::bcs::peel_address(&mut v0);
        let v4 = 0x2::bcs::peel_u64(&mut v0);
        let v5 = 0x2::bcs::peel_u64(&mut v0);
        let v6 = 0x2::bcs::peel_u64(&mut v0);
        let v7 = 0x2::bcs::to_bytes<address>(&v1);
        0x1::vector::append<u8>(&mut v7, 0x2::bcs::to_bytes<vector<u8>>(&v2));
        0x1::vector::append<u8>(&mut v7, 0x2::bcs::to_bytes<address>(&v3));
        0x1::vector::append<u8>(&mut v7, 0x2::bcs::to_bytes<u64>(&v4));
        0x1::vector::append<u8>(&mut v7, 0x2::bcs::to_bytes<u64>(&v5));
        0x1::vector::append<u8>(&mut v7, 0x2::bcs::to_bytes<u64>(&v6));
        assert!(v7 == arg0, 0xe74481697f432ddee8dd6f9bd13b9d0297a5b63d55f3db25c4d3b5d34dad85b7::errors::non_canonical_payload());
        (v1, 0x1::string::utf8(v2), v3, v4, v5, v6)
    }

    public fun dec_withdrawal_with_to(arg0: vector<u8>) : (address, 0x1::string::String, address, address, u64, u64, u64) {
        let v0 = 0x2::bcs::new(arg0);
        let v1 = 0x2::bcs::peel_address(&mut v0);
        let v2 = 0x2::bcs::peel_vec_u8(&mut v0);
        let v3 = 0x2::bcs::peel_address(&mut v0);
        let v4 = 0x2::bcs::peel_address(&mut v0);
        let v5 = 0x2::bcs::peel_u64(&mut v0);
        let v6 = 0x2::bcs::peel_u64(&mut v0);
        let v7 = 0x2::bcs::peel_u64(&mut v0);
        let v8 = 0x2::bcs::to_bytes<address>(&v1);
        0x1::vector::append<u8>(&mut v8, 0x2::bcs::to_bytes<vector<u8>>(&v2));
        0x1::vector::append<u8>(&mut v8, 0x2::bcs::to_bytes<address>(&v3));
        0x1::vector::append<u8>(&mut v8, 0x2::bcs::to_bytes<address>(&v4));
        0x1::vector::append<u8>(&mut v8, 0x2::bcs::to_bytes<u64>(&v5));
        0x1::vector::append<u8>(&mut v8, 0x2::bcs::to_bytes<u64>(&v6));
        0x1::vector::append<u8>(&mut v8, 0x2::bcs::to_bytes<u64>(&v7));
        assert!(v8 == arg0, 0xe74481697f432ddee8dd6f9bd13b9d0297a5b63d55f3db25c4d3b5d34dad85b7::errors::non_canonical_payload());
        (v1, 0x1::string::utf8(v2), v3, v4, v5, v6, v7)
    }

    public fun dec_withdrawal_wrapper(arg0: vector<u8>) : (address, 0x1::string::String, address, 0x1::option::Option<address>, u64, u64, u64) {
        if (0x1::vector::length<u8>(&arg0) == 89 + (*0x1::vector::borrow<u8>(&arg0, 32) as u64)) {
            let (v7, v8, v9, v10, v11, v12) = dec_withdrawal(arg0);
            (v7, v8, v9, 0x1::option::none<address>(), v10, v11, v12)
        } else {
            let (v13, v14, v15, v16, v17, v18, v19) = dec_withdrawal_with_to(arg0);
            (v13, v14, v15, 0x1::option::some<address>(v16), v17, v18, v19)
        }
    }

    public fun enc_deposit(arg0: address, arg1: 0x1::string::String, arg2: address, arg3: address, arg4: u64, arg5: u128, arg6: bool) : vector<u8> {
        let v0 = Deposit{
            id      : arg0,
            asset   : arg1,
            from    : arg2,
            to      : arg3,
            amount  : arg4,
            nonce   : arg5,
            tainted : arg6,
        };
        0x2::bcs::to_bytes<Deposit>(&v0)
    }

    public fun enc_operator_update(arg0: 0x1::string::String, arg1: address, arg2: address) : vector<u8> {
        let v0 = OperatorUpdate{
            operator_type     : arg0,
            previous_operator : arg1,
            new_operator      : arg2,
        };
        0x2::bcs::to_bytes<OperatorUpdate>(&v0)
    }

    public fun enc_trade(arg0: vector<u8>, arg1: vector<u8>, arg2: u64, arg3: u64) : vector<u8> {
        let v0 = Trade{
            maker_order_signature : arg0,
            taker_order_signature : arg1,
            quantity              : arg2,
            timestamp             : arg3,
        };
        0x2::bcs::to_bytes<Trade>(&v0)
    }

    // decompiled from Move bytecode v7
}

