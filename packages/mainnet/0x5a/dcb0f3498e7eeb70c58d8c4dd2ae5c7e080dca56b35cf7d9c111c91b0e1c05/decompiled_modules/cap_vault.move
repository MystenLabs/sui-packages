module 0x5adcb0f3498e7eeb70c58d8c4dd2ae5c7e080dca56b35cf7d9c111c91b0e1c05::cap_vault {
    struct AssistantVault has key {
        id: 0x2::object::UID,
        account_obj_id: 0x2::object::ID,
        account_id: u64,
        cap: 0x1::option::Option<0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::authority::ACCOUNT, 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::ASSISTANT>>,
        paused: bool,
        authorized: 0x2::vec_set::VecSet<address>,
    }

    struct VaultCreatedEvent has copy, drop {
        vault_id: 0x2::object::ID,
        account_obj_id: 0x2::object::ID,
        account_id: u64,
    }

    struct VaultPausedEvent has copy, drop {
        vault_id: 0x2::object::ID,
        paused: bool,
    }

    struct CapWithdrawnEvent has copy, drop {
        vault_id: 0x2::object::ID,
        account_id: u64,
    }

    public fun account_id(arg0: &AssistantVault) : u64 {
        arg0.account_id
    }

    public fun account_obj_id(arg0: &AssistantVault) : 0x2::object::ID {
        arg0.account_obj_id
    }

    public fun add_signer(arg0: &0x5adcb0f3498e7eeb70c58d8c4dd2ae5c7e080dca56b35cf7d9c111c91b0e1c05::seq_gate::AdminCap, arg1: &mut AssistantVault, arg2: address) {
        if (!0x2::vec_set::contains<address>(&arg1.authorized, &arg2)) {
            0x2::vec_set::insert<address>(&mut arg1.authorized, arg2);
        };
    }

    public(friend) fun borrow_cap(arg0: &AssistantVault, arg1: 0x2::object::ID, arg2: u64, arg3: &0x2::tx_context::TxContext) : &0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::authority::ACCOUNT, 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::ASSISTANT> {
        assert!(!arg0.paused, 201);
        let v0 = 0x2::tx_context::sender(arg3);
        assert!(0x2::vec_set::contains<address>(&arg0.authorized, &v0), 200);
        assert!(arg1 == arg0.account_obj_id, 204);
        assert!(arg2 == arg0.account_id, 205);
        assert!(0x1::option::is_some<0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::authority::ACCOUNT, 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::ASSISTANT>>(&arg0.cap), 202);
        0x1::option::borrow<0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::authority::ACCOUNT, 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::ASSISTANT>>(&arg0.cap)
    }

    public fun create_vault(arg0: &0x5adcb0f3498e7eeb70c58d8c4dd2ae5c7e080dca56b35cf7d9c111c91b0e1c05::seq_gate::AdminCap, arg1: 0x2::object::ID, arg2: u64, arg3: 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::authority::ACCOUNT, 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::ASSISTANT>, arg4: vector<address>, arg5: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::vec_set::empty<address>();
        let v1 = 0;
        while (v1 < 0x1::vector::length<address>(&arg4)) {
            let v2 = *0x1::vector::borrow<address>(&arg4, v1);
            if (!0x2::vec_set::contains<address>(&v0, &v2)) {
                0x2::vec_set::insert<address>(&mut v0, v2);
            };
            v1 = v1 + 1;
        };
        let v3 = AssistantVault{
            id             : 0x2::object::new(arg5),
            account_obj_id : arg1,
            account_id     : arg2,
            cap            : 0x1::option::some<0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::authority::ACCOUNT, 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::ASSISTANT>>(arg3),
            paused         : false,
            authorized     : v0,
        };
        let v4 = VaultCreatedEvent{
            vault_id       : 0x2::object::id<AssistantVault>(&v3),
            account_obj_id : arg1,
            account_id     : arg2,
        };
        0x2::event::emit<VaultCreatedEvent>(v4);
        0x2::transfer::share_object<AssistantVault>(v3);
    }

    public fun deposit_cap(arg0: &0x5adcb0f3498e7eeb70c58d8c4dd2ae5c7e080dca56b35cf7d9c111c91b0e1c05::seq_gate::AdminCap, arg1: &mut AssistantVault, arg2: 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::authority::ACCOUNT, 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::ASSISTANT>) {
        assert!(0x1::option::is_none<0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::authority::ACCOUNT, 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::ASSISTANT>>(&arg1.cap), 203);
        0x1::option::fill<0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::authority::ACCOUNT, 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::ASSISTANT>>(&mut arg1.cap, arg2);
    }

    public fun has_cap(arg0: &AssistantVault) : bool {
        0x1::option::is_some<0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::authority::ACCOUNT, 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::ASSISTANT>>(&arg0.cap)
    }

    public fun is_authorized(arg0: &AssistantVault, arg1: address) : bool {
        0x2::vec_set::contains<address>(&arg0.authorized, &arg1)
    }

    public fun is_paused(arg0: &AssistantVault) : bool {
        arg0.paused
    }

    public fun remove_signer(arg0: &0x5adcb0f3498e7eeb70c58d8c4dd2ae5c7e080dca56b35cf7d9c111c91b0e1c05::seq_gate::AdminCap, arg1: &mut AssistantVault, arg2: address) {
        if (0x2::vec_set::contains<address>(&arg1.authorized, &arg2)) {
            0x2::vec_set::remove<address>(&mut arg1.authorized, &arg2);
        };
    }

    public fun set_paused(arg0: &0x5adcb0f3498e7eeb70c58d8c4dd2ae5c7e080dca56b35cf7d9c111c91b0e1c05::seq_gate::AdminCap, arg1: &mut AssistantVault, arg2: bool) {
        arg1.paused = arg2;
        let v0 = VaultPausedEvent{
            vault_id : 0x2::object::id<AssistantVault>(arg1),
            paused   : arg2,
        };
        0x2::event::emit<VaultPausedEvent>(v0);
    }

    public fun withdraw_cap(arg0: &0x5adcb0f3498e7eeb70c58d8c4dd2ae5c7e080dca56b35cf7d9c111c91b0e1c05::seq_gate::AdminCap, arg1: &mut AssistantVault) : 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::authority::ACCOUNT, 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::ASSISTANT> {
        assert!(0x1::option::is_some<0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::authority::ACCOUNT, 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::ASSISTANT>>(&arg1.cap), 202);
        let v0 = CapWithdrawnEvent{
            vault_id   : 0x2::object::id<AssistantVault>(arg1),
            account_id : arg1.account_id,
        };
        0x2::event::emit<CapWithdrawnEvent>(v0);
        0x1::option::extract<0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::authority::ACCOUNT, 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::ASSISTANT>>(&mut arg1.cap)
    }

    // decompiled from Move bytecode v7
}

