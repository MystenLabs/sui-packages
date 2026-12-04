module 0x84d5116d5e1a562c1b77088c502280a4e568b6dcf1ed79179654a8b4c11b1bb::policy {
    struct MeishiPolicy has key {
        id: 0x2::object::UID,
        version: u64,
        readers: 0x2::vec_set::VecSet<address>,
        off: 0x2::table::Table<0x2::object::ID, u64>,
    }

    struct PolicyAdminCap has key {
        id: 0x2::object::UID,
    }

    struct CardSwitchedOff has copy, drop {
        receipt: 0x2::object::ID,
        card: 0x2::object::ID,
        at: u64,
    }

    struct AnswersSwitchedOff has copy, drop {
        session: 0x2::object::ID,
        at: u64,
    }

    struct ReaderAdded has copy, drop {
        reader: address,
    }

    struct ReaderRemoved has copy, drop {
        reader: address,
    }

    entry fun add_reader(arg0: &PolicyAdminCap, arg1: &mut MeishiPolicy, arg2: address) {
        assert!(arg1.version == 2, 2);
        assert!(!0x2::vec_set::contains<address>(&arg1.readers, &arg2), 5);
        assert!(0x2::vec_set::length<address>(&arg1.readers) < 16, 7);
        0x2::vec_set::insert<address>(&mut arg1.readers, arg2);
        let v0 = ReaderAdded{reader: arg2};
        0x2::event::emit<ReaderAdded>(v0);
    }

    public fun answers_identity(arg0: 0x2::object::ID, arg1: u64) : vector<u8> {
        kind_identity(3, arg0, arg1)
    }

    public fun card_identity(arg0: 0x2::object::ID, arg1: u64) : vector<u8> {
        let v0 = 0x1::vector::empty<u8>();
        0x1::vector::push_back<u8>(&mut v0, 1);
        0x1::vector::append<u8>(&mut v0, 0x2::object::id_to_bytes(&arg0));
        let v1 = 0;
        while (v1 < 8) {
            0x1::vector::push_back<u8>(&mut v0, ((arg1 >> 8 * (7 - v1) & 255) as u8));
            v1 = v1 + 1;
        };
        v0
    }

    fun card_receipt(arg0: &vector<u8>) : 0x1::option::Option<0x2::object::ID> {
        if (0x1::vector::length<u8>(arg0) != 41 || *0x1::vector::borrow<u8>(arg0, 0) != 1) {
            return 0x1::option::none<0x2::object::ID>()
        };
        let v0 = b"";
        let v1 = 1;
        while (v1 < 33) {
            0x1::vector::push_back<u8>(&mut v0, *0x1::vector::borrow<u8>(arg0, v1));
            v1 = v1 + 1;
        };
        0x1::option::some<0x2::object::ID>(0x2::object::id_from_bytes(v0))
    }

    fun check_answers(arg0: &vector<u8>, arg1: &MeishiPolicy, arg2: 0x2::object::ID, arg3: address, arg4: address) : bool {
        if (arg1.version != 2) {
            return false
        };
        let v0 = kind_object(arg0, 3);
        if (0x1::option::is_none<0x2::object::ID>(&v0) || *0x1::option::borrow<0x2::object::ID>(&v0) != arg2) {
            return false
        };
        if (arg4 != arg3) {
            return false
        };
        !0x2::table::contains<0x2::object::ID, u64>(&arg1.off, arg2)
    }

    fun check_form(arg0: &vector<u8>, arg1: &MeishiPolicy, arg2: 0x2::object::ID, arg3: 0x2::object::ID, arg4: address, arg5: u64, arg6: u64, arg7: address) : bool {
        if (arg1.version != 2) {
            return false
        };
        let v0 = kind_object(arg0, 2);
        if (0x1::option::is_none<0x2::object::ID>(&v0) || *0x1::option::borrow<0x2::object::ID>(&v0) != arg3) {
            return false
        };
        if (arg7 != arg4) {
            return false
        };
        if (arg6 > arg5 + 157852800000) {
            return false
        };
        !0x2::table::contains<0x2::object::ID, u64>(&arg1.off, arg2)
    }

    fun check_owner(arg0: &vector<u8>, arg1: &MeishiPolicy, arg2: 0x2::object::ID, arg3: address, arg4: address) : bool {
        if (arg1.version != 2) {
            return false
        };
        let v0 = card_receipt(arg0);
        if (0x1::option::is_none<0x2::object::ID>(&v0) || *0x1::option::borrow<0x2::object::ID>(&v0) != arg2) {
            return false
        };
        if (arg4 != arg3) {
            return false
        };
        !0x2::table::contains<0x2::object::ID, u64>(&arg1.off, arg2)
    }

    fun check_reader(arg0: &vector<u8>, arg1: &MeishiPolicy, arg2: address) : bool {
        if (arg1.version != 2) {
            return false
        };
        let v0 = card_receipt(arg0);
        if (0x1::option::is_none<0x2::object::ID>(&v0)) {
            return false
        };
        if (!0x2::vec_set::contains<address>(&arg1.readers, &arg2)) {
            return false
        };
        !0x2::table::contains<0x2::object::ID, u64>(&arg1.off, *0x1::option::borrow<0x2::object::ID>(&v0))
    }

    public fun current_version() : u64 {
        2
    }

    public fun form_identity(arg0: 0x2::object::ID, arg1: u64) : vector<u8> {
        kind_identity(2, arg0, arg1)
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = MeishiPolicy{
            id      : 0x2::object::new(arg0),
            version : 2,
            readers : 0x2::vec_set::empty<address>(),
            off     : 0x2::table::new<0x2::object::ID, u64>(arg0),
        };
        0x2::transfer::share_object<MeishiPolicy>(v0);
        let v1 = PolicyAdminCap{id: 0x2::object::new(arg0)};
        0x2::transfer::transfer<PolicyAdminCap>(v1, @0x9b282b46ed5f29ad0f754863a9f3af83133eefa85a91255019aac7c86b9acfdd);
    }

    public fun is_off(arg0: &MeishiPolicy, arg1: 0x2::object::ID) : bool {
        0x2::table::contains<0x2::object::ID, u64>(&arg0.off, arg1)
    }

    public fun is_reader(arg0: &MeishiPolicy, arg1: address) : bool {
        0x2::vec_set::contains<address>(&arg0.readers, &arg1)
    }

    fun kind_identity(arg0: u8, arg1: 0x2::object::ID, arg2: u64) : vector<u8> {
        let v0 = 0x1::vector::empty<u8>();
        0x1::vector::push_back<u8>(&mut v0, arg0);
        0x1::vector::append<u8>(&mut v0, 0x2::object::id_to_bytes(&arg1));
        let v1 = 0;
        while (v1 < 8) {
            0x1::vector::push_back<u8>(&mut v0, ((arg2 >> 8 * (7 - v1) & 255) as u8));
            v1 = v1 + 1;
        };
        v0
    }

    fun kind_object(arg0: &vector<u8>, arg1: u8) : 0x1::option::Option<0x2::object::ID> {
        if (0x1::vector::length<u8>(arg0) != 41 || *0x1::vector::borrow<u8>(arg0, 0) != arg1) {
            return 0x1::option::none<0x2::object::ID>()
        };
        let v0 = b"";
        let v1 = 1;
        while (v1 < 33) {
            0x1::vector::push_back<u8>(&mut v0, *0x1::vector::borrow<u8>(arg0, v1));
            v1 = v1 + 1;
        };
        0x1::option::some<0x2::object::ID>(0x2::object::id_from_bytes(v0))
    }

    entry fun migrate(arg0: &PolicyAdminCap, arg1: &mut MeishiPolicy) {
        assert!(arg1.version < 2, 8);
        arg1.version = 2;
    }

    entry fun remove_reader(arg0: &PolicyAdminCap, arg1: &mut MeishiPolicy, arg2: address) {
        assert!(arg1.version == 2, 2);
        assert!(0x2::vec_set::contains<address>(&arg1.readers, &arg2), 6);
        0x2::vec_set::remove<address>(&mut arg1.readers, &arg2);
        let v0 = ReaderRemoved{reader: arg2};
        0x2::event::emit<ReaderRemoved>(v0);
    }

    entry fun seal_approve(arg0: vector<u8>, arg1: &MeishiPolicy, arg2: &0x79e8b77603c76acaedcc2c918b5c7b53c377f49859dc9a8cfc86e4894611077c::card::Card, arg3: &0x2::tx_context::TxContext) {
        assert!(check_owner(&arg0, arg1, 0x79e8b77603c76acaedcc2c918b5c7b53c377f49859dc9a8cfc86e4894611077c::card::receipt_fingerprint(arg2), 0x79e8b77603c76acaedcc2c918b5c7b53c377f49859dc9a8cfc86e4894611077c::card::owner(arg2), 0x2::tx_context::sender(arg3)), 1);
    }

    entry fun seal_approve_answers(arg0: vector<u8>, arg1: &MeishiPolicy, arg2: &0x682d456a9b6c051c9b70e2f67bcee9602b1244278b898e70348b8c6214c214ab::journey::Session, arg3: &0x2::tx_context::TxContext) {
        assert!(check_answers(&arg0, arg1, 0x2::object::id<0x682d456a9b6c051c9b70e2f67bcee9602b1244278b898e70348b8c6214c214ab::journey::Session>(arg2), 0x682d456a9b6c051c9b70e2f67bcee9602b1244278b898e70348b8c6214c214ab::journey::buyer(arg2), 0x2::tx_context::sender(arg3)), 1);
    }

    entry fun seal_approve_form(arg0: vector<u8>, arg1: &MeishiPolicy, arg2: &0x79e8b77603c76acaedcc2c918b5c7b53c377f49859dc9a8cfc86e4894611077c::receipt::PurchaseReceipt, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        assert!(check_form(&arg0, arg1, 0x2::object::id<0x79e8b77603c76acaedcc2c918b5c7b53c377f49859dc9a8cfc86e4894611077c::receipt::PurchaseReceipt>(arg2), 0x79e8b77603c76acaedcc2c918b5c7b53c377f49859dc9a8cfc86e4894611077c::receipt::journey_id(arg2), 0x79e8b77603c76acaedcc2c918b5c7b53c377f49859dc9a8cfc86e4894611077c::receipt::payer(arg2), 0x79e8b77603c76acaedcc2c918b5c7b53c377f49859dc9a8cfc86e4894611077c::receipt::paid_at_ms(arg2), 0x2::clock::timestamp_ms(arg3), 0x2::tx_context::sender(arg4)), 1);
    }

    entry fun seal_approve_reader(arg0: vector<u8>, arg1: &MeishiPolicy, arg2: &0x2::tx_context::TxContext) {
        assert!(check_reader(&arg0, arg1, 0x2::tx_context::sender(arg2)), 1);
    }

    entry fun switch_off(arg0: &mut MeishiPolicy, arg1: &0x79e8b77603c76acaedcc2c918b5c7b53c377f49859dc9a8cfc86e4894611077c::card::Card, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) {
        assert!(arg0.version == 2, 2);
        assert!(0x2::tx_context::sender(arg3) == 0x79e8b77603c76acaedcc2c918b5c7b53c377f49859dc9a8cfc86e4894611077c::card::owner(arg1), 3);
        let v0 = 0x79e8b77603c76acaedcc2c918b5c7b53c377f49859dc9a8cfc86e4894611077c::card::receipt_fingerprint(arg1);
        assert!(!0x2::table::contains<0x2::object::ID, u64>(&arg0.off, v0), 4);
        let v1 = 0x2::clock::timestamp_ms(arg2);
        0x2::table::add<0x2::object::ID, u64>(&mut arg0.off, v0, v1);
        let v2 = CardSwitchedOff{
            receipt : v0,
            card    : 0x79e8b77603c76acaedcc2c918b5c7b53c377f49859dc9a8cfc86e4894611077c::card::card(arg1),
            at      : v1,
        };
        0x2::event::emit<CardSwitchedOff>(v2);
    }

    entry fun switch_off_answers(arg0: &mut MeishiPolicy, arg1: &0x682d456a9b6c051c9b70e2f67bcee9602b1244278b898e70348b8c6214c214ab::journey::Session, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) {
        assert!(arg0.version == 2, 2);
        assert!(0x2::tx_context::sender(arg3) == 0x682d456a9b6c051c9b70e2f67bcee9602b1244278b898e70348b8c6214c214ab::journey::buyer(arg1), 9);
        let v0 = 0x2::object::id<0x682d456a9b6c051c9b70e2f67bcee9602b1244278b898e70348b8c6214c214ab::journey::Session>(arg1);
        assert!(!0x2::table::contains<0x2::object::ID, u64>(&arg0.off, v0), 4);
        let v1 = 0x2::clock::timestamp_ms(arg2);
        0x2::table::add<0x2::object::ID, u64>(&mut arg0.off, v0, v1);
        let v2 = AnswersSwitchedOff{
            session : v0,
            at      : v1,
        };
        0x2::event::emit<AnswersSwitchedOff>(v2);
    }

    entry fun transfer_admin_cap(arg0: PolicyAdminCap, arg1: address) {
        0x2::transfer::transfer<PolicyAdminCap>(arg0, arg1);
    }

    public fun version(arg0: &MeishiPolicy) : u64 {
        arg0.version
    }

    // decompiled from Move bytecode v7
}

