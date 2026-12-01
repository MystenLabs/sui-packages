module 0x61ee8654eb94f5673ba09451624149f48eefd24c1a5b310784b43837c36df986::auth {
    struct ManagerAuth has drop {
        dummy_field: bool,
    }

    public(friend) fun new_auth() : ManagerAuth {
        ManagerAuth{dummy_field: false}
    }

    // decompiled from Move bytecode v7
}

