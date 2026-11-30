module 0xb81dd5978c431fed49983a0beb876672768a27b0b4601d156a94271d1766dfec::composition {
    struct Composition has key {
        id: 0x2::object::UID,
    }

    struct CompositionAdminCap has store, key {
        id: 0x2::object::UID,
        composition_id: 0x2::object::ID,
    }

    struct CompositionAdminCapKey has copy, drop, store {
        dummy_field: bool,
    }

    struct CompositionCreatedEvent has copy, drop {
        composition_id: 0x2::object::ID,
        composition_admin_cap_id: 0x2::object::ID,
    }

    public fun new(arg0: &mut 0x2::tx_context::TxContext) : (Composition, CompositionAdminCap) {
        let v0 = Composition{id: 0x2::object::new(arg0)};
        let v1 = CompositionAdminCapKey{dummy_field: false};
        let v2 = CompositionAdminCap{
            id             : 0x2::derived_object::claim<CompositionAdminCapKey>(&mut v0.id, v1),
            composition_id : 0x2::object::id<Composition>(&v0),
        };
        let v3 = CompositionCreatedEvent{
            composition_id           : 0x2::object::id<Composition>(&v0),
            composition_admin_cap_id : 0x2::object::id<CompositionAdminCap>(&v2),
        };
        0x2::event::emit<CompositionCreatedEvent>(v3);
        (v0, v2)
    }

    public fun composition_admin_cap_composition_id(arg0: &CompositionAdminCap) : 0x2::object::ID {
        arg0.composition_id
    }

    public fun share(arg0: Composition) {
        0x2::transfer::share_object<Composition>(arg0);
    }

    public fun uid(arg0: &Composition) : &0x2::object::UID {
        &arg0.id
    }

    public fun uid_mut(arg0: &mut Composition, arg1: &CompositionAdminCap) : &mut 0x2::object::UID {
        assert!(arg1.composition_id == 0x2::object::id<Composition>(arg0), 0);
        &mut arg0.id
    }

    // decompiled from Move bytecode v7
}

