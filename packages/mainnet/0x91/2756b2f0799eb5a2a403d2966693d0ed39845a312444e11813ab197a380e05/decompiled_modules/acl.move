module 0x912756b2f0799eb5a2a403d2966693d0ed39845a312444e11813ab197a380e05::acl {
    struct ACL has store {
        permissions: 0xf7d7d3acdd10c471cf647e5741a378ed6cdaa7fe124eb1fddffb4bd7db6157d::linked_table::LinkedTable<address, u128>,
    }

    struct Member has copy, drop, store {
        address: address,
        permission: u128,
    }

    public(friend) fun new(arg0: &mut 0x2::tx_context::TxContext) : ACL {
        ACL{permissions: 0xf7d7d3acdd10c471cf647e5741a378ed6cdaa7fe124eb1fddffb4bd7db6157d::linked_table::new<address, u128>(arg0)}
    }

    public(friend) fun add_role(arg0: &mut ACL, arg1: address, arg2: u8) : bool {
        assert!(arg2 <= 7, 973452362306456);
        assert!(arg1 != @0x0, 973452362306457);
        if (0xf7d7d3acdd10c471cf647e5741a378ed6cdaa7fe124eb1fddffb4bd7db6157d::linked_table::contains<address, u128>(&arg0.permissions, arg1)) {
            let v1 = 0xf7d7d3acdd10c471cf647e5741a378ed6cdaa7fe124eb1fddffb4bd7db6157d::linked_table::borrow_mut<address, u128>(&mut arg0.permissions, arg1);
            let v2 = *v1;
            *v1 = v2 | 1 << arg2;
            *v1 != v2
        } else {
            0xf7d7d3acdd10c471cf647e5741a378ed6cdaa7fe124eb1fddffb4bd7db6157d::linked_table::push_back<address, u128>(&mut arg0.permissions, arg1, 1 << arg2);
            true
        }
    }

    public fun all_roles() : u128 {
        255
    }

    public fun emergency_pause_role() : u8 {
        5
    }

    public fun emergency_unpause_role() : u8 {
        6
    }

    public fun fee_rate_manager_role() : u8 {
        7
    }

    public fun fee_tier_manager_role() : u8 {
        1
    }

    public fun get_members(arg0: &ACL) : vector<Member> {
        let v0 = 0x1::vector::empty<Member>();
        let v1 = 0xf7d7d3acdd10c471cf647e5741a378ed6cdaa7fe124eb1fddffb4bd7db6157d::linked_table::head<address, u128>(&arg0.permissions);
        while (0x1::option::is_some<address>(&v1)) {
            let v2 = *0x1::option::borrow<address>(&v1);
            let v3 = 0xf7d7d3acdd10c471cf647e5741a378ed6cdaa7fe124eb1fddffb4bd7db6157d::linked_table::borrow_node<address, u128>(&arg0.permissions, v2);
            let v4 = Member{
                address    : v2,
                permission : *0xf7d7d3acdd10c471cf647e5741a378ed6cdaa7fe124eb1fddffb4bd7db6157d::linked_table::borrow_value<address, u128>(v3),
            };
            0x1::vector::push_back<Member>(&mut v0, v4);
            v1 = 0xf7d7d3acdd10c471cf647e5741a378ed6cdaa7fe124eb1fddffb4bd7db6157d::linked_table::next<address, u128>(v3);
        };
        v0
    }

    public fun get_permission(arg0: &ACL, arg1: address) : u128 {
        if (!0xf7d7d3acdd10c471cf647e5741a378ed6cdaa7fe124eb1fddffb4bd7db6157d::linked_table::contains<address, u128>(&arg0.permissions, arg1)) {
            0
        } else {
            *0xf7d7d3acdd10c471cf647e5741a378ed6cdaa7fe124eb1fddffb4bd7db6157d::linked_table::borrow<address, u128>(&arg0.permissions, arg1)
        }
    }

    public fun has_role(arg0: &ACL, arg1: address, arg2: u8) : bool {
        assert!(arg2 <= 7, 973452362306456);
        0xf7d7d3acdd10c471cf647e5741a378ed6cdaa7fe124eb1fddffb4bd7db6157d::linked_table::contains<address, u128>(&arg0.permissions, arg1) && *0xf7d7d3acdd10c471cf647e5741a378ed6cdaa7fe124eb1fddffb4bd7db6157d::linked_table::borrow<address, u128>(&arg0.permissions, arg1) & 1 << arg2 > 0
    }

    public fun member_address(arg0: &Member) : address {
        arg0.address
    }

    public fun member_permission(arg0: &Member) : u128 {
        arg0.permission
    }

    public fun partner_manager_role() : u8 {
        3
    }

    public fun pool_manager_role() : u8 {
        0
    }

    public fun protocol_fee_claim_role() : u8 {
        2
    }

    public(friend) fun remove_member(arg0: &mut ACL, arg1: address) : bool {
        if (0xf7d7d3acdd10c471cf647e5741a378ed6cdaa7fe124eb1fddffb4bd7db6157d::linked_table::contains<address, u128>(&arg0.permissions, arg1)) {
            0xf7d7d3acdd10c471cf647e5741a378ed6cdaa7fe124eb1fddffb4bd7db6157d::linked_table::remove<address, u128>(&mut arg0.permissions, arg1);
            true
        } else {
            false
        }
    }

    public(friend) fun remove_role(arg0: &mut ACL, arg1: address, arg2: u8) : bool {
        assert!(arg2 <= 7, 973452362306456);
        if (!0xf7d7d3acdd10c471cf647e5741a378ed6cdaa7fe124eb1fddffb4bd7db6157d::linked_table::contains<address, u128>(&arg0.permissions, arg1)) {
            return false
        };
        let v0 = 0xf7d7d3acdd10c471cf647e5741a378ed6cdaa7fe124eb1fddffb4bd7db6157d::linked_table::borrow_mut<address, u128>(&mut arg0.permissions, arg1);
        if (*v0 & 1 << arg2 == 0) {
            return false
        };
        *v0 = *v0 - (1 << arg2);
        if (*v0 == 0) {
            0xf7d7d3acdd10c471cf647e5741a378ed6cdaa7fe124eb1fddffb4bd7db6157d::linked_table::remove<address, u128>(&mut arg0.permissions, arg1);
        };
        true
    }

    public fun rewarder_manager_role() : u8 {
        4
    }

    public fun role_holder_count(arg0: &ACL, arg1: u8) : u64 {
        assert!(arg1 <= 7, 973452362306456);
        let v0 = 0;
        let v1 = 0xf7d7d3acdd10c471cf647e5741a378ed6cdaa7fe124eb1fddffb4bd7db6157d::linked_table::head<address, u128>(&arg0.permissions);
        while (0x1::option::is_some<address>(&v1)) {
            let v2 = 0xf7d7d3acdd10c471cf647e5741a378ed6cdaa7fe124eb1fddffb4bd7db6157d::linked_table::borrow_node<address, u128>(&arg0.permissions, *0x1::option::borrow<address>(&v1));
            if (*0xf7d7d3acdd10c471cf647e5741a378ed6cdaa7fe124eb1fddffb4bd7db6157d::linked_table::borrow_value<address, u128>(v2) & 1 << arg1 > 0) {
                v0 = v0 + 1;
            };
            v1 = 0xf7d7d3acdd10c471cf647e5741a378ed6cdaa7fe124eb1fddffb4bd7db6157d::linked_table::next<address, u128>(v2);
        };
        v0
    }

    public(friend) fun set_roles(arg0: &mut ACL, arg1: address, arg2: u128) : bool {
        assert!(arg2 & (255 ^ 340282366920938463463374607431768211455) == 0, 973452362306456);
        assert!(arg1 != @0x0, 973452362306457);
        if (0xf7d7d3acdd10c471cf647e5741a378ed6cdaa7fe124eb1fddffb4bd7db6157d::linked_table::contains<address, u128>(&arg0.permissions, arg1)) {
            if (arg2 == 0) {
                0xf7d7d3acdd10c471cf647e5741a378ed6cdaa7fe124eb1fddffb4bd7db6157d::linked_table::remove<address, u128>(&mut arg0.permissions, arg1);
                return true
            };
            let v1 = 0xf7d7d3acdd10c471cf647e5741a378ed6cdaa7fe124eb1fddffb4bd7db6157d::linked_table::borrow_mut<address, u128>(&mut arg0.permissions, arg1);
            *v1 = arg2;
            *v1 != arg2
        } else if (arg2 == 0) {
            false
        } else {
            0xf7d7d3acdd10c471cf647e5741a378ed6cdaa7fe124eb1fddffb4bd7db6157d::linked_table::push_back<address, u128>(&mut arg0.permissions, arg1, arg2);
            true
        }
    }

    // decompiled from Move bytecode v7
}

