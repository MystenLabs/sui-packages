module 0xf51cce3f12d3488faecb79a282f4d782d9888ad4dd3829184435e305865b8c31::oft_impl {
    struct OFT_IMPL has drop {
        dummy_field: bool,
    }

    struct OFTInitTicket has key {
        id: 0x2::object::UID,
        oft_cap: 0x28de9e8e087a6347001907fb698fdf8ab0467b342229b74b19264067aebc4ae9::call_cap::CallCap,
        oapp_object: address,
        admin_cap: 0x29bd6786bba375e8ba74a2c359a9acf4eb16b63ae1008a05bf176db57714ade::oapp::AdminCap,
    }

    public fun init_oft<T0>(arg0: OFTInitTicket, arg1: &0x29bd6786bba375e8ba74a2c359a9acf4eb16b63ae1008a05bf176db57714ade::oapp::OApp, arg2: 0x2::coin::TreasuryCap<T0>, arg3: &0x2::coin_registry::Currency<T0>, arg4: u8, arg5: &mut 0x2::tx_context::TxContext) : (0x29bd6786bba375e8ba74a2c359a9acf4eb16b63ae1008a05bf176db57714ade::oapp::AdminCap, 0xdcedfbd5aa43274ada0a8416766cc18718b5ee8be151ad5ed43ff941343395d9::migration::MigrationCap) {
        let (v0, v1) = destroy_oft_init_ticket(arg0, arg1);
        (v1, 0xf51cce3f12d3488faecb79a282f4d782d9888ad4dd3829184435e305865b8c31::oft::init_oft<T0>(arg1, v0, arg2, arg3, arg4, arg5))
    }

    public fun init_oft_adapter<T0>(arg0: OFTInitTicket, arg1: &0x29bd6786bba375e8ba74a2c359a9acf4eb16b63ae1008a05bf176db57714ade::oapp::OApp, arg2: &0x2::coin_registry::Currency<T0>, arg3: u8, arg4: &mut 0x2::tx_context::TxContext) : (0x29bd6786bba375e8ba74a2c359a9acf4eb16b63ae1008a05bf176db57714ade::oapp::AdminCap, 0xdcedfbd5aa43274ada0a8416766cc18718b5ee8be151ad5ed43ff941343395d9::migration::MigrationCap) {
        let (v0, v1) = destroy_oft_init_ticket(arg0, arg1);
        (v1, 0xf51cce3f12d3488faecb79a282f4d782d9888ad4dd3829184435e305865b8c31::oft::init_oft_adapter<T0>(arg1, v0, arg2, arg3, arg4))
    }

    fun destroy_oft_init_ticket(arg0: OFTInitTicket, arg1: &0x29bd6786bba375e8ba74a2c359a9acf4eb16b63ae1008a05bf176db57714ade::oapp::OApp) : (0x28de9e8e087a6347001907fb698fdf8ab0467b342229b74b19264067aebc4ae9::call_cap::CallCap, 0x29bd6786bba375e8ba74a2c359a9acf4eb16b63ae1008a05bf176db57714ade::oapp::AdminCap) {
        let OFTInitTicket {
            id          : v0,
            oft_cap     : v1,
            oapp_object : v2,
            admin_cap   : v3,
        } = arg0;
        assert!(v2 == 0x2::object::id_address<0x29bd6786bba375e8ba74a2c359a9acf4eb16b63ae1008a05bf176db57714ade::oapp::OApp>(arg1), 1);
        0x2::object::delete(v0);
        (v1, v3)
    }

    fun init(arg0: OFT_IMPL, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1, v2) = 0x29bd6786bba375e8ba74a2c359a9acf4eb16b63ae1008a05bf176db57714ade::oapp::new<OFT_IMPL>(&arg0, arg1);
        let v3 = OFTInitTicket{
            id          : 0x2::object::new(arg1),
            oft_cap     : v0,
            oapp_object : v2,
            admin_cap   : v1,
        };
        0x2::transfer::transfer<OFTInitTicket>(v3, 0x2::tx_context::sender(arg1));
    }

    // decompiled from Move bytecode v7
}

