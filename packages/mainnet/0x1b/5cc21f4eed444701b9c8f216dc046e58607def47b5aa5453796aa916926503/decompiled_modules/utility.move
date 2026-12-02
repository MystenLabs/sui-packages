module 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::utility {
    struct Utility has store, key {
        id: 0x2::object::UID,
        name: 0x1::string::String,
        stats: 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::Stats,
        actions: vector<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::Action>,
    }

    public(friend) fun permit() : 0x1::internal::Permit<Utility> {
        0x1::internal::permit<Utility>()
    }

    public(friend) fun new(arg0: 0x1::string::String, arg1: 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::Stats, arg2: vector<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::Action>, arg3: &mut 0x2::tx_context::TxContext) : Utility {
        Utility{
            id      : 0x2::object::new(arg3),
            name    : arg0,
            stats   : arg1,
            actions : arg2,
        }
    }

    public fun stats(arg0: &Utility) : &0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::stats::Stats {
        &arg0.stats
    }

    public fun actions(arg0: &Utility) : &vector<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::action::Action> {
        &arg0.actions
    }

    public fun destroy(arg0: Utility) {
        let Utility {
            id      : v0,
            name    : _,
            stats   : _,
            actions : _,
        } = arg0;
        0x2::object::delete(v0);
    }

    public fun name(arg0: &Utility) : 0x1::string::String {
        arg0.name
    }

    // decompiled from Move bytecode v7
}

