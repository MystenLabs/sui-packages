module 0xf5facce54c142fc2219aeb1f234e5061b01df9510a01595c6154cdff66eaad9b::config_script {
    public fun add_fee_tier(arg0: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: u32, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::add_fee_tier(arg0, arg1, arg2, arg3);
    }

    public fun add_role(arg0: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::AdminCap, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg2: address, arg3: u8) {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::add_role(arg0, arg1, arg2, arg3);
    }

    public fun delete_fee_tier(arg0: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: u32, arg2: &mut 0x2::tx_context::TxContext) {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::delete_fee_tier(arg0, arg1, arg2);
    }

    public fun remove_member(arg0: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::AdminCap, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg2: address) {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::remove_member(arg0, arg1, arg2);
    }

    public fun remove_role(arg0: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::AdminCap, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg2: address, arg3: u8) {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::remove_role(arg0, arg1, arg2, arg3);
    }

    public fun set_roles(arg0: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::AdminCap, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg2: address, arg3: u128) {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::set_roles(arg0, arg1, arg2, arg3);
    }

    public fun update_fee_tier(arg0: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: u32, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::update_fee_tier(arg0, arg1, arg2, arg3);
    }

    public fun update_protocol_fee_rate(arg0: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::update_protocol_fee_rate(arg0, arg1, arg2);
    }

    public fun init_fee_tiers(arg0: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0x2::tx_context::TxContext) {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::add_fee_tier(arg0, 2, 100, arg1);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::add_fee_tier(arg0, 10, 500, arg1);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::add_fee_tier(arg0, 60, 2500, arg1);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::add_fee_tier(arg0, 200, 10000, arg1);
    }

    public fun set_position_display(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0x2::display_registry::DisplayRegistry, arg2: &mut 0x2::package::Publisher, arg3: 0x1::string::String, arg4: 0x1::string::String, arg5: 0x1::string::String, arg6: 0x1::string::String, arg7: 0x1::string::String, arg8: &mut 0x2::tx_context::TxContext) {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::set_display(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8);
    }

    // decompiled from Move bytecode v7
}

