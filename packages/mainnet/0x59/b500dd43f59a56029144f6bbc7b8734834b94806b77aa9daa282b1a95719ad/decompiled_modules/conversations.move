module 0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::conversations {
    struct Conversations has key {
        id: 0x2::object::UID,
    }

    struct ConversationsKey has copy, drop, store {
        dummy_field: bool,
    }

    struct CountKey has copy, drop, store {
        vault: 0x2::object::ID,
    }

    struct EntryKey has copy, drop, store {
        vault: 0x2::object::ID,
        index: u64,
    }

    struct RegisteredKey has copy, drop, store {
        dm: 0x2::object::ID,
    }

    struct ConversationRegistered has copy, drop {
        dm: 0x2::object::ID,
        first: 0x2::object::ID,
        second: 0x2::object::ID,
    }

    fun append(arg0: &mut Conversations, arg1: 0x2::object::ID, arg2: 0x2::object::ID) {
        let v0 = count(arg0, arg1);
        let v1 = EntryKey{
            vault : arg1,
            index : v0,
        };
        0x2::dynamic_field::add<EntryKey, 0x2::object::ID>(&mut arg0.id, v1, arg2);
        if (v0 == 0) {
            let v2 = CountKey{vault: arg1};
            0x2::dynamic_field::add<CountKey, u64>(&mut arg0.id, v2, 1);
        } else {
            let v3 = CountKey{vault: arg1};
            *0x2::dynamic_field::borrow_mut<CountKey, u64>(&mut arg0.id, v3) = v0 + 1;
        };
    }

    public fun conversation_at(arg0: &Conversations, arg1: 0x2::object::ID, arg2: u64) : 0x2::object::ID {
        assert!(arg2 < count(arg0, arg1), 1);
        let v0 = EntryKey{
            vault : arg1,
            index : arg2,
        };
        *0x2::dynamic_field::borrow<EntryKey, 0x2::object::ID>(&arg0.id, v0)
    }

    public fun conversations_address(arg0: 0x2::object::ID) : address {
        let v0 = ConversationsKey{dummy_field: false};
        0x2::derived_object::derive_address<ConversationsKey>(arg0, v0)
    }

    public fun count(arg0: &Conversations, arg1: 0x2::object::ID) : u64 {
        let v0 = CountKey{vault: arg1};
        if (!0x2::dynamic_field::exists<CountKey>(&arg0.id, v0)) {
            return 0
        };
        let v1 = CountKey{vault: arg1};
        *0x2::dynamic_field::borrow<CountKey, u64>(&arg0.id, v1)
    }

    public fun create(arg0: &mut 0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::Enrollment, arg1: &0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::AdminCap) {
        assert!(0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::version_current(arg0), 11);
        let v0 = ConversationsKey{dummy_field: false};
        let v1 = Conversations{id: 0x2::derived_object::claim<ConversationsKey>(0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::enrollment_uid_mut(arg0, arg1), v0)};
        0x2::transfer::share_object<Conversations>(v1);
    }

    public fun is_registered(arg0: &Conversations, arg1: 0x2::object::ID) : bool {
        let v0 = RegisteredKey{dm: arg1};
        0x2::dynamic_field::exists<RegisteredKey>(&arg0.id, v0)
    }

    public fun register(arg0: &mut Conversations, arg1: &0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::Enrollment, arg2: &0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::Dm) {
        assert!(0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::version_current(arg1), 11);
        let v0 = 0x2::object::id<0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::Dm>(arg2);
        let v1 = RegisteredKey{dm: v0};
        if (0x2::dynamic_field::exists<RegisteredKey>(&arg0.id, v1)) {
            return
        };
        let v2 = RegisteredKey{dm: v0};
        0x2::dynamic_field::add<RegisteredKey, bool>(&mut arg0.id, v2, true);
        let v3 = 0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::first(arg2);
        let v4 = 0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::second(arg2);
        append(arg0, v3, v0);
        append(arg0, v4, v0);
        let v5 = ConversationRegistered{
            dm     : v0,
            first  : v3,
            second : v4,
        };
        0x2::event::emit<ConversationRegistered>(v5);
    }

    // decompiled from Move bytecode v7
}

