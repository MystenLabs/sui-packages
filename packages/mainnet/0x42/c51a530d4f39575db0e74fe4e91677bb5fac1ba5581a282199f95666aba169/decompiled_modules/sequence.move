module 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::sequence {
    struct SequenceKey has copy, drop, store {
        pos0: address,
    }

    struct Sequence has key {
        id: 0x2::object::UID,
        config_id: 0x2::object::ID,
        owner: address,
        next: u64,
    }

    public(friend) fun consume(arg0: &mut Sequence, arg1: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg2: u64, arg3: &0x2::tx_context::TxContext) {
        assert!(arg0.config_id == 0x2::object::id<0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config>(arg1), 13835058257145626625);
        assert!(arg0.owner == 0x2::tx_context::sender(arg3), 13835339736417435651);
        assert!(arg0.next == arg2, 13835621215689244677);
        arg0.next = arg2 + 1;
    }

    public fun create(arg0: &mut 0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg1: &0x2::tx_context::TxContext) {
        0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::assert_version(arg0);
        let v0 = 0x2::tx_context::sender(arg1);
        let v1 = SequenceKey{pos0: v0};
        let v2 = Sequence{
            id        : 0x2::derived_object::claim<SequenceKey>(0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::uid_mut(arg0), v1),
            config_id : 0x2::object::id<0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config>(arg0),
            owner     : v0,
            next      : 0,
        };
        0x2::transfer::transfer<Sequence>(v2, v0);
    }

    public fun id_of(arg0: &0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config, arg1: address) : address {
        let v0 = SequenceKey{pos0: arg1};
        0x2::derived_object::derive_address<SequenceKey>(0x2::object::id<0x42c51a530d4f39575db0e74fe4e91677bb5fac1ba5581a282199f95666aba169::config::Config>(arg0), v0)
    }

    public fun next(arg0: &Sequence) : u64 {
        arg0.next
    }

    public fun owner(arg0: &Sequence) : address {
        arg0.owner
    }

    public fun skip_to(arg0: &mut Sequence, arg1: u64, arg2: &0x2::tx_context::TxContext) {
        assert!(arg0.owner == 0x2::tx_context::sender(arg2), 13835339702057697283);
        assert!(arg1 > arg0.next, 13835902656306348039);
        arg0.next = arg1;
    }

    // decompiled from Move bytecode v7
}

