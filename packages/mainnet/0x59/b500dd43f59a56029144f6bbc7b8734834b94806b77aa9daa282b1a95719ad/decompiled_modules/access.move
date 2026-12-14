module 0x59b500dd43f59a56029144f6bbc7b8734834b94806b77aa9daa282b1a95719ad::access {
    struct Access has drop {
        fan: 0x2::object::ID,
        creator: 0x2::object::ID,
        related: bool,
        tier: 0x1::option::Option<0x2::object::ID>,
    }

    public fun none(arg0: 0x2::object::ID, arg1: 0x2::object::ID) : Access {
        Access{
            fan     : arg0,
            creator : arg1,
            related : false,
            tier    : 0x1::option::none<0x2::object::ID>(),
        }
    }

    public fun buyer(arg0: &0xc65d0197af771b408332c4acd9c4283e0a220de80767ab9f986c3892126deb68::content::Content, arg1: 0x2::object::ID, arg2: &0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault) : Access {
        Access{
            fan     : 0x2::object::id<0x377bc54538b72e3b59a367c2231f7dd352f5b98e3dc0c61cf11c40c723b1e8ba::spend_vault::Vault>(arg2),
            creator : 0xc65d0197af771b408332c4acd9c4283e0a220de80767ab9f986c3892126deb68::content::content_creator_vault_id(arg0),
            related : 0xc65d0197af771b408332c4acd9c4283e0a220de80767ab9f986c3892126deb68::content::has_content_revision_pass(arg2, 0x2::object::id<0xc65d0197af771b408332c4acd9c4283e0a220de80767ab9f986c3892126deb68::content::Content>(arg0), arg1),
            tier    : 0x1::option::none<0x2::object::ID>(),
        }
    }

    public fun creator(arg0: &Access) : 0x2::object::ID {
        arg0.creator
    }

    public fun fan(arg0: &Access) : 0x2::object::ID {
        arg0.fan
    }

    public fun is_related(arg0: &Access) : bool {
        arg0.related
    }

    public fun subscriber(arg0: &0xc65d0197af771b408332c4acd9c4283e0a220de80767ab9f986c3892126deb68::content::SubscriptionTier, arg1: 0x2::object::ID, arg2: &0x2::clock::Clock) : Access {
        let v0 = 0xc65d0197af771b408332c4acd9c4283e0a220de80767ab9f986c3892126deb68::content::tier_paid_through_ms(arg0, arg1) > 0x2::clock::timestamp_ms(arg2) || 0xc65d0197af771b408332c4acd9c4283e0a220de80767ab9f986c3892126deb68::content::has_free_access(arg0, arg1);
        let v1 = if (v0) {
            0x1::option::some<0x2::object::ID>(0x2::object::id<0xc65d0197af771b408332c4acd9c4283e0a220de80767ab9f986c3892126deb68::content::SubscriptionTier>(arg0))
        } else {
            0x1::option::none<0x2::object::ID>()
        };
        Access{
            fan     : arg1,
            creator : 0xc65d0197af771b408332c4acd9c4283e0a220de80767ab9f986c3892126deb68::content::tier_creator_vault_id(arg0),
            related : v0,
            tier    : v1,
        }
    }

    public fun tier(arg0: &Access) : 0x1::option::Option<0x2::object::ID> {
        arg0.tier
    }

    // decompiled from Move bytecode v7
}

