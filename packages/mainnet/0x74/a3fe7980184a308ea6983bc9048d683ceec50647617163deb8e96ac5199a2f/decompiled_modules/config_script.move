module 0x74a3fe7980184a308ea6983bc9048d683ceec50647617163deb8e96ac5199a2f::config_script {
    public fun add_fee_tier(arg0: &mut 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg1: u32, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) {
        0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::add_fee_tier(arg0, arg1, arg2, arg3);
    }

    public fun add_role(arg0: &mut 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::AdminCap, arg1: &mut 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg2: address, arg3: u8) {
        0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::add_role(arg0, arg1, arg2, arg3);
    }

    public fun delete_fee_tier(arg0: &mut 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg1: u32, arg2: &mut 0x2::tx_context::TxContext) {
        0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::delete_fee_tier(arg0, arg1, arg2);
    }

    public fun init_fee_tiers(arg0: &mut 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg1: &mut 0x2::tx_context::TxContext) {
        0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::add_fee_tier(arg0, 2, 100, arg1);
        0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::add_fee_tier(arg0, 10, 500, arg1);
        0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::add_fee_tier(arg0, 60, 2500, arg1);
        0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::add_fee_tier(arg0, 200, 10000, arg1);
    }

    public fun remove_member(arg0: &mut 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::AdminCap, arg1: &mut 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg2: address) {
        0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::remove_member(arg0, arg1, arg2);
    }

    public fun remove_role(arg0: &mut 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::AdminCap, arg1: &mut 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg2: address, arg3: u8) {
        0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::remove_role(arg0, arg1, arg2, arg3);
    }

    public fun set_position_display(arg0: &0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg1: &mut 0x2::display_registry::DisplayRegistry, arg2: &mut 0x2::package::Publisher, arg3: 0x1::string::String, arg4: 0x1::string::String, arg5: 0x1::string::String, arg6: 0x1::string::String, arg7: 0x1::string::String, arg8: &mut 0x2::tx_context::TxContext) {
        0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::position::set_display(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8);
    }

    public fun set_roles(arg0: &mut 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::AdminCap, arg1: &mut 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg2: address, arg3: u128) {
        0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::set_roles(arg0, arg1, arg2, arg3);
    }

    public fun update_fee_tier(arg0: &mut 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg1: u32, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) {
        0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::update_fee_tier(arg0, arg1, arg2, arg3);
    }

    public fun update_protocol_fee_rate(arg0: &mut 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::GlobalConfig, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) {
        0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::config::update_protocol_fee_rate(arg0, arg1, arg2);
    }

    // decompiled from Move bytecode v7
}

