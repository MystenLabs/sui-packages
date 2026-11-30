module 0x3eec857cdad5345932bc4a3f7f50729a4e4a77ccc155260de78d4b27fea1e972::share {
    struct Share has store {
        issuance_id: 0x2::object::ID,
        value: u64,
    }

    public fun destroy_zero(arg0: Share) {
        let Share {
            issuance_id : _,
            value       : v1,
        } = arg0;
        assert!(v1 == 0, 2);
    }

    public fun issuance_id(arg0: &Share) : 0x2::object::ID {
        arg0.issuance_id
    }

    public fun join(arg0: &mut Share, arg1: Share) : u64 {
        let Share {
            issuance_id : v0,
            value       : v1,
        } = arg1;
        assert!(arg0.issuance_id == v0, 1);
        arg0.value = arg0.value + v1;
        arg0.value
    }

    public(friend) fun new(arg0: 0x2::object::ID, arg1: u64) : Share {
        Share{
            issuance_id : arg0,
            value       : arg1,
        }
    }

    public fun split(arg0: &mut Share, arg1: u64) : Share {
        assert!(arg0.value >= arg1, 0);
        arg0.value = arg0.value - arg1;
        Share{
            issuance_id : arg0.issuance_id,
            value       : arg1,
        }
    }

    public fun value(arg0: &Share) : u64 {
        arg0.value
    }

    public fun zero(arg0: 0x2::object::ID) : Share {
        Share{
            issuance_id : arg0,
            value       : 0,
        }
    }

    // decompiled from Move bytecode v7
}

