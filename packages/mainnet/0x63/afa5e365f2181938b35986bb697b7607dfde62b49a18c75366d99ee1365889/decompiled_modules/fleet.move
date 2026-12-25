module 0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::fleet {
    struct FLEET has drop {
        dummy_field: bool,
    }

    struct Vehicle has store, key {
        id: 0x2::object::UID,
        kind: u8,
        serial: u64,
        name: 0x1::string::String,
        description: 0x1::string::String,
        media_url: 0x1::string::String,
        repaired_at: u64,
    }

    struct VehicleMinted has copy, drop {
        vehicle_id: 0x2::object::ID,
        owner: address,
        kind: u8,
        serial: u64,
    }

    struct VehicleRepaired has copy, drop {
        vehicle_id: 0x2::object::ID,
        repaired_at: u64,
    }

    public fun build(arg0: &mut 0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::industry::Foundry, arg1: u8, arg2: 0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::industry::Payment, arg3: &mut 0x2::tx_context::TxContext) {
        let v0 = title(arg1);
        0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::industry::consume(arg2, 18 + arg1, 100);
        let v1 = 0x2::object::new(arg3);
        let v2 = 0x2::object::uid_to_inner(&v1);
        let v3 = 0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::industry::register_vehicle(arg0, v2, arg1);
        0x1::string::append(&mut v0, 0x1::string::utf8(b" #"));
        0x1::string::append(&mut v0, 0x1::u64::to_string(v3));
        let v4 = 0x1::string::utf8(b"https://boombots.fun/art/fleet/");
        0x1::string::append(&mut v4, 0x1::u8::to_string(arg1));
        0x1::string::append(&mut v4, 0x1::string::utf8(b".png"));
        let v5 = Vehicle{
            id          : v1,
            kind        : arg1,
            serial      : v3,
            name        : v0,
            description : 0x1::string::utf8(b"A permanent Wastes specialist. Supports your squad when deployed at a base. Wrecks recover free after 24 hours."),
            media_url   : v4,
            repaired_at : 0,
        };
        let v6 = VehicleMinted{
            vehicle_id : v2,
            owner      : 0x2::tx_context::sender(arg3),
            kind       : arg1,
            serial     : v3,
        };
        0x2::event::emit<VehicleMinted>(v6);
        0x2::transfer::public_transfer<Vehicle>(v5, 0x2::tx_context::sender(arg3));
    }

    fun init(arg0: FLEET, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::package::claim<FLEET>(arg0, arg1);
        let (v1, v2) = 0x2::transfer_policy::new<Vehicle>(&v0, arg1);
        0x2::transfer::public_share_object<0x2::transfer_policy::TransferPolicy<Vehicle>>(v1);
        0x2::transfer::public_transfer<0x2::package::Publisher>(v0, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0x2::transfer_policy::TransferPolicyCap<Vehicle>>(v2, 0x2::tx_context::sender(arg1));
    }

    public fun model(arg0: &Vehicle) : u8 {
        arg0.kind
    }

    public fun register_display(arg0: &mut 0x2::display_registry::DisplayRegistry, arg1: &mut 0x2::package::Publisher, arg2: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::display_registry::new_with_publisher<Vehicle>(arg0, arg1, arg2);
        let v2 = v1;
        let v3 = v0;
        0x2::display_registry::set<Vehicle>(&mut v3, &v2, 0x1::string::utf8(b"name"), 0x1::string::utf8(b"{name}"));
        0x2::display_registry::set<Vehicle>(&mut v3, &v2, 0x1::string::utf8(b"description"), 0x1::string::utf8(b"{description}"));
        0x2::display_registry::set<Vehicle>(&mut v3, &v2, 0x1::string::utf8(b"image_url"), 0x1::string::utf8(b"{media_url}"));
        0x2::display_registry::set<Vehicle>(&mut v3, &v2, 0x1::string::utf8(b"thumbnail_url"), 0x1::string::utf8(b"{media_url}"));
        0x2::display_registry::set<Vehicle>(&mut v3, &v2, 0x1::string::utf8(b"link"), 0x1::string::utf8(b"https://boombots.fun/#wastes"));
        0x2::display_registry::set<Vehicle>(&mut v3, &v2, 0x1::string::utf8(b"project_url"), 0x1::string::utf8(b"https://boombots.fun"));
        0x2::display_registry::set<Vehicle>(&mut v3, &v2, 0x1::string::utf8(b"creator"), 0x1::string::utf8(b"Boom Bots AI"));
        0x2::display_registry::set<Vehicle>(&mut v3, &v2, 0x1::string::utf8(b"collection_name"), 0x1::string::utf8(b"Wastes Fleet"));
        0x2::display_registry::share<Vehicle>(v3);
        0x2::transfer::public_transfer<0x2::display_registry::DisplayCap<Vehicle>>(v2, 0x2::tx_context::sender(arg2));
    }

    public fun repair(arg0: &mut Vehicle, arg1: 0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::industry::Payment, arg2: &0x2::clock::Clock) {
        0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::industry::consume(arg1, 18 + arg0.kind, 5);
        arg0.repaired_at = 0x2::clock::timestamp_ms(arg2);
        let v0 = VehicleRepaired{
            vehicle_id  : 0x2::object::id<Vehicle>(arg0),
            repaired_at : arg0.repaired_at,
        };
        0x2::event::emit<VehicleRepaired>(v0);
    }

    public fun repaired_at(arg0: &Vehicle) : u64 {
        arg0.repaired_at
    }

    public fun serial(arg0: &Vehicle) : u64 {
        arg0.serial
    }

    fun title(arg0: u8) : 0x1::string::String {
        if (arg0 == 1) {
            0x1::string::utf8(b"Scout Buggy")
        } else if (arg0 == 2) {
            0x1::string::utf8(b"Armoured Personnel Carrier")
        } else if (arg0 == 3) {
            0x1::string::utf8(b"Flak Truck")
        } else if (arg0 == 4) {
            0x1::string::utf8(b"Mobile Artillery")
        } else if (arg0 == 5) {
            0x1::string::utf8(b"Helicopter")
        } else {
            assert!(arg0 == 6, 40);
            0x1::string::utf8(b"Stealth Drone")
        }
    }

    // decompiled from Move bytecode v7
}

