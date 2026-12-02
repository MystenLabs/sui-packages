module 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::armor {
    struct Armor has store, key {
        id: 0x2::object::UID,
        name: 0x1::string::String,
        stats: 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::Stats,
    }

    public(friend) fun permit() : 0x1::internal::Permit<Armor> {
        0x1::internal::permit<Armor>()
    }

    public(friend) fun new(arg0: 0x1::string::String, arg1: 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::Stats, arg2: &mut 0x2::tx_context::TxContext) : Armor {
        Armor{
            id    : 0x2::object::new(arg2),
            name  : arg0,
            stats : arg1,
        }
    }

    public(friend) fun default(arg0: &mut 0x2::tx_context::TxContext) : Armor {
        new(0x1::string::utf8(b"Standard Armor"), 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::default_armor(), arg0)
    }

    public fun destroy(arg0: Armor) {
        let Armor {
            id    : v0,
            name  : _,
            stats : _,
        } = arg0;
        0x2::object::delete(v0);
    }

    public fun name(arg0: &Armor) : 0x1::string::String {
        arg0.name
    }

    public fun stats(arg0: &Armor) : &0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::Stats {
        &arg0.stats
    }

    public fun to_string(arg0: &Armor) : 0x1::string::String {
        arg0.name
    }

    // decompiled from Move bytecode v7
}

