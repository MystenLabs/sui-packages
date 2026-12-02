module 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::weapon_upgrade {
    struct WeaponUpgrade has store, key {
        id: 0x2::object::UID,
        name: 0x1::string::String,
        kind: u8,
        tier: u8,
        modifier: 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::Stats,
    }

    public(friend) fun permit() : 0x1::internal::Permit<WeaponUpgrade> {
        0x1::internal::permit<WeaponUpgrade>()
    }

    public fun to_string(arg0: &WeaponUpgrade) : 0x1::string::String {
        let v0 = arg0.name;
        0x1::string::append_utf8(&mut v0, b" (Tier ");
        0x1::string::append(&mut v0, 0x1::u8::to_string(arg0.tier));
        0x1::string::append_utf8(&mut v0, b")");
        v0
    }

    public(friend) fun new(arg0: 0x1::string::String, arg1: u8, arg2: u8, arg3: 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::Stats, arg4: &mut 0x2::tx_context::TxContext) : WeaponUpgrade {
        WeaponUpgrade{
            id       : 0x2::object::new(arg4),
            name     : arg0,
            kind     : arg1,
            tier     : arg2,
            modifier : arg3,
        }
    }

    public fun destroy(arg0: WeaponUpgrade) {
        let WeaponUpgrade {
            id       : v0,
            name     : _,
            kind     : _,
            tier     : _,
            modifier : _,
        } = arg0;
        0x2::object::delete(v0);
    }

    public fun kind(arg0: &WeaponUpgrade) : u8 {
        arg0.kind
    }

    public fun modifier(arg0: &WeaponUpgrade) : &0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::Stats {
        &arg0.modifier
    }

    public fun name(arg0: &WeaponUpgrade) : 0x1::string::String {
        arg0.name
    }

    public fun tier(arg0: &WeaponUpgrade) : u8 {
        arg0.tier
    }

    // decompiled from Move bytecode v7
}

