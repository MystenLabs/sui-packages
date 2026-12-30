module 0x2181ed994caf30b30878d16a7309c79fa36b3a25e35b3a973cd2c9a6bc615d9a::armour {
    struct ARMOUR has drop {
        dummy_field: bool,
    }

    struct Armour has store, key {
        id: 0x2::object::UID,
        name: 0x1::string::String,
        description: 0x1::string::String,
        media_url: 0x1::string::String,
        kind: u8,
        rarity: u8,
        serial: u64,
        attributes: 0x2::vec_map::VecMap<0x1::string::String, 0x1::string::String>,
        level: u8,
        units: u64,
    }

    public fun attributes(arg0: &Armour) : &0x2::vec_map::VecMap<0x1::string::String, 0x1::string::String> {
        &arg0.attributes
    }

    public(friend) fun burn(arg0: Armour) {
        let Armour {
            id          : v0,
            name        : _,
            description : _,
            media_url   : _,
            kind        : _,
            rarity      : _,
            serial      : _,
            attributes  : _,
            level       : _,
            units       : _,
        } = arg0;
        0x2::object::delete(v0);
    }

    fun init(arg0: ARMOUR, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::package::claim<ARMOUR>(arg0, arg1);
        let (v1, v2) = 0x2::transfer_policy::new<Armour>(&v0, arg1);
        0x2::transfer::public_share_object<0x2::transfer_policy::TransferPolicy<Armour>>(v1);
        let v3 = 0x2::tx_context::sender(arg1);
        0x2::transfer::public_transfer<0x2::package::Publisher>(v0, v3);
        0x2::transfer::public_transfer<0x2::transfer_policy::TransferPolicyCap<Armour>>(v2, v3);
    }

    public fun kind(arg0: &Armour) : u8 {
        arg0.kind
    }

    public fun level(arg0: &Armour) : u8 {
        arg0.level
    }

    public fun media_url(arg0: &Armour) : 0x1::string::String {
        arg0.media_url
    }

    public(friend) fun mint(arg0: u8, arg1: u8, arg2: u64, arg3: 0x1::string::String, arg4: 0x1::string::String, arg5: 0x1::string::String, arg6: 0x2::vec_map::VecMap<0x1::string::String, 0x1::string::String>, arg7: &mut 0x2::tx_context::TxContext) : Armour {
        Armour{
            id          : 0x2::object::new(arg7),
            name        : arg3,
            description : arg4,
            media_url   : arg5,
            kind        : arg0,
            rarity      : arg1,
            serial      : arg2,
            attributes  : arg6,
            level       : 1,
            units       : 1,
        }
    }

    public fun name(arg0: &Armour) : 0x1::string::String {
        arg0.name
    }

    public fun rarity(arg0: &Armour) : u8 {
        arg0.rarity
    }

    public fun register_display(arg0: &mut 0x2::display_registry::DisplayRegistry, arg1: &mut 0x2::package::Publisher, arg2: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::display_registry::new_with_publisher<Armour>(arg0, arg1, arg2);
        let v2 = v1;
        let v3 = v0;
        0x2::display_registry::set<Armour>(&mut v3, &v2, 0x1::string::utf8(b"name"), 0x1::string::utf8(b"{name}"));
        0x2::display_registry::set<Armour>(&mut v3, &v2, 0x1::string::utf8(b"description"), 0x1::string::utf8(b"{description}"));
        0x2::display_registry::set<Armour>(&mut v3, &v2, 0x1::string::utf8(b"image_url"), 0x1::string::utf8(b"{media_url}"));
        0x2::display_registry::set<Armour>(&mut v3, &v2, 0x1::string::utf8(b"thumbnail_url"), 0x1::string::utf8(b"{media_url}"));
        0x2::display_registry::set<Armour>(&mut v3, &v2, 0x1::string::utf8(b"link"), 0x1::string::utf8(b"https://boombots.fun/#armory"));
        0x2::display_registry::set<Armour>(&mut v3, &v2, 0x1::string::utf8(b"project_url"), 0x1::string::utf8(b"https://boombots.fun"));
        0x2::display_registry::set<Armour>(&mut v3, &v2, 0x1::string::utf8(b"creator"), 0x1::string::utf8(b"Boom Bots AI"));
        0x2::display_registry::set<Armour>(&mut v3, &v2, 0x1::string::utf8(b"collection_name"), 0x1::string::utf8(b"Boom Bots Armour"));
        0x2::display_registry::share<Armour>(v3);
        0x2::transfer::public_transfer<0x2::display_registry::DisplayCap<Armour>>(v2, 0x2::tx_context::sender(arg2));
    }

    public fun serial(arg0: &Armour) : u64 {
        arg0.serial
    }

    public(friend) fun set_progress(arg0: &mut Armour, arg1: u64, arg2: u8) {
        arg0.units = arg1;
        arg0.level = arg2;
        let v0 = 0x1::string::utf8(b"LEVEL");
        *0x2::vec_map::get_mut<0x1::string::String, 0x1::string::String>(&mut arg0.attributes, &v0) = 0x1::u8::to_string(arg2);
    }

    public fun units(arg0: &Armour) : u64 {
        arg0.units
    }

    // decompiled from Move bytecode v7
}

