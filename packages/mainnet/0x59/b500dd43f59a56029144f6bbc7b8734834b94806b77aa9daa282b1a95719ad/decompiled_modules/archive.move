module 0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::archive {
    struct CountKey has copy, drop, store {
        dummy_field: bool,
    }

    struct PointerKey has copy, drop, store {
        index: u64,
    }

    struct ArchivePointer has copy, drop, store {
        blob_id: u256,
        patch: 0x1::string::String,
        first_order: u64,
        last_order: u64,
        records: u64,
        fan_nonce: u64,
        creator_nonce: u64,
        hash: vector<u8>,
    }

    struct ArchiveRecorded has copy, drop {
        dm: 0x2::object::ID,
        index: u64,
        blob_id: u256,
        patch: 0x1::string::String,
        first_order: u64,
        last_order: u64,
        records: u64,
        fan_nonce: u64,
        creator_nonce: u64,
        hash: vector<u8>,
    }

    struct ArchiveNotRecorded has copy, drop {
        dm: 0x2::object::ID,
        index: u64,
        outcome: u8,
    }

    public fun count(arg0: &0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::Dm) : u64 {
        let v0 = 0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::uid(arg0);
        let v1 = CountKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<CountKey>(v0, v1)) {
            return 0
        };
        let v2 = CountKey{dummy_field: false};
        *0x2::dynamic_field::borrow<CountKey, u64>(v0, v2)
    }

    fun is_valid(arg0: &0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::Dm, arg1: u64, arg2: u64, arg3: &ArchivePointer) : bool {
        let v0 = if (0x1::vector::length<u8>(&arg3.hash) == 32) {
            if (0x1::string::length(&arg3.patch) <= 128) {
                if (arg3.records > 0) {
                    if (arg3.first_order <= arg3.last_order) {
                        if (arg3.last_order - arg3.first_order == arg3.records - 1) {
                            if (arg3.fan_nonce <= 0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::fan_nonce(arg0)) {
                                arg3.creator_nonce <= 0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::creator_nonce(arg0)
                            } else {
                                false
                            }
                        } else {
                            false
                        }
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        if (!v0) {
            return false
        };
        if (arg2 == 0) {
            return arg3.first_order > 0
        };
        if (arg2 > arg1) {
            return true
        };
        let v1 = PointerKey{index: arg2 - 1};
        let v2 = 0x2::dynamic_field::borrow<PointerKey, ArchivePointer>(0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::uid(arg0), v1);
        if (arg3.first_order > v2.last_order) {
            if (arg3.fan_nonce >= v2.fan_nonce) {
                arg3.creator_nonce >= v2.creator_nonce
            } else {
                false
            }
        } else {
            false
        }
    }

    public fun outcome_accepted() : u8 {
        0
    }

    public fun outcome_already_stored() : u8 {
        1
    }

    public fun outcome_conflict() : u8 {
        2
    }

    public fun outcome_invalid() : u8 {
        3
    }

    fun outcome_of(arg0: &0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::Dm, arg1: u64, arg2: &ArchivePointer) : u8 {
        let v0 = count(arg0);
        if (!is_valid(arg0, v0, arg1, arg2)) {
            return 3
        };
        if (arg1 < v0) {
            let v1 = PointerKey{index: arg1};
            return if (0x2::dynamic_field::borrow<PointerKey, ArchivePointer>(0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::uid(arg0), v1) == arg2) {
                1
            } else {
                2
            }
        };
        if (arg1 > v0) {
            return 2
        };
        0
    }

    public fun pointer(arg0: &0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::Dm, arg1: u64) : ArchivePointer {
        assert!(arg1 < count(arg0), 2);
        let v0 = PointerKey{index: arg1};
        *0x2::dynamic_field::borrow<PointerKey, ArchivePointer>(0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::uid(arg0), v0)
    }

    public fun pointer_blob_id(arg0: &ArchivePointer) : u256 {
        arg0.blob_id
    }

    public fun pointer_creator_nonce(arg0: &ArchivePointer) : u64 {
        arg0.creator_nonce
    }

    public fun pointer_fan_nonce(arg0: &ArchivePointer) : u64 {
        arg0.fan_nonce
    }

    public fun pointer_first_order(arg0: &ArchivePointer) : u64 {
        arg0.first_order
    }

    public fun pointer_hash(arg0: &ArchivePointer) : vector<u8> {
        arg0.hash
    }

    public fun pointer_last_order(arg0: &ArchivePointer) : u64 {
        arg0.last_order
    }

    public fun pointer_patch(arg0: &ArchivePointer) : 0x1::string::String {
        arg0.patch
    }

    public fun pointer_records(arg0: &ArchivePointer) : u64 {
        arg0.records
    }

    public fun record(arg0: &mut 0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::Dm, arg1: &0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::Enrollment, arg2: u64, arg3: u256, arg4: 0x1::string::String, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: u64, arg10: vector<u8>, arg11: &mut 0x2::tx_context::TxContext) : u8 {
        assert!(0x2::tx_context::sender(arg11) == 0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::relay(arg1), 1);
        assert!(0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::version_current(arg1), 11);
        let v0 = ArchivePointer{
            blob_id       : arg3,
            patch         : arg4,
            first_order   : arg5,
            last_order    : arg6,
            records       : arg7,
            fan_nonce     : arg8,
            creator_nonce : arg9,
            hash          : arg10,
        };
        let v1 = outcome_of(arg0, arg2, &v0);
        if (v1 != 0) {
            let v2 = ArchiveNotRecorded{
                dm      : 0x2::object::id<0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::Dm>(arg0),
                index   : arg2,
                outcome : v1,
            };
            0x2::event::emit<ArchiveNotRecorded>(v2);
            return v1
        };
        let v3 = 0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::uid_mut(arg0);
        let v4 = PointerKey{index: arg2};
        0x2::dynamic_field::add<PointerKey, ArchivePointer>(v3, v4, v0);
        if (arg2 == 0) {
            let v5 = CountKey{dummy_field: false};
            0x2::dynamic_field::add<CountKey, u64>(v3, v5, 1);
        } else {
            let v6 = CountKey{dummy_field: false};
            *0x2::dynamic_field::borrow_mut<CountKey, u64>(v3, v6) = arg2 + 1;
        };
        let v7 = ArchiveRecorded{
            dm            : 0x2::object::id<0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::dm::Dm>(arg0),
            index         : arg2,
            blob_id       : v0.blob_id,
            patch         : v0.patch,
            first_order   : v0.first_order,
            last_order    : v0.last_order,
            records       : v0.records,
            fan_nonce     : v0.fan_nonce,
            creator_nonce : v0.creator_nonce,
            hash          : v0.hash,
        };
        0x2::event::emit<ArchiveRecorded>(v7);
        0
    }

    // decompiled from Move bytecode v7
}

