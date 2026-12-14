module 0x8bead89ccfcc62b5d80764f329cd040e16005d6e5b8fccffa40d952116561c1::sale {
    struct RecordSale<phantom T0> has copy, drop, store {
        price: u64,
        starts_at_ms: u64,
    }

    struct RecordSaleKey has copy, drop, store {
        dummy_field: bool,
    }

    struct SaleAuthorizedEvent<phantom T0> has copy, drop {
        pressing_id: 0x2::object::ID,
        price: u64,
        starts_at_ms: u64,
    }

    struct SaleUpdatedEvent<phantom T0> has copy, drop {
        pressing_id: 0x2::object::ID,
        price: u64,
        starts_at_ms: u64,
    }

    struct RecordSoldEvent<phantom T0> has copy, drop {
        record_id: 0x2::object::ID,
        pressing_id: 0x2::object::ID,
        price: u64,
    }

    public fun authorize<T0>(arg0: &mut 0x2182822572dd76f40703c7d374ac1f70d8519b2d506b88363067b7d2a4851b82::pressing::Pressing, arg1: &0x2182822572dd76f40703c7d374ac1f70d8519b2d506b88363067b7d2a4851b82::pressing::PressingAdminCap, arg2: &0xb94ee2f2c52203c1f9d80efe5273d23b3fc41574054e97c5dc9ac24f85807c0d::release_license::ReleaseLicense, arg3: u64, arg4: u64) {
        0x2182822572dd76f40703c7d374ac1f70d8519b2d506b88363067b7d2a4851b82::pressing::authorize_distributor<0x8bead89ccfcc62b5d80764f329cd040e16005d6e5b8fccffa40d952116561c1::witness::Witness>(arg0, arg1, arg2);
        let v0 = 0x2182822572dd76f40703c7d374ac1f70d8519b2d506b88363067b7d2a4851b82::pressing::uid_mut(arg0, arg1);
        let v1 = RecordSaleKey{dummy_field: false};
        assert!(!0x2::dynamic_field::exists<RecordSaleKey>(v0, v1), 5);
        let v2 = RecordSaleKey{dummy_field: false};
        let v3 = RecordSale<T0>{
            price        : arg3,
            starts_at_ms : arg4,
        };
        0x2::dynamic_field::add<RecordSaleKey, RecordSale<T0>>(v0, v2, v3);
        let v4 = SaleAuthorizedEvent<T0>{
            pressing_id  : 0x2::object::uid_to_inner(v0),
            price        : arg3,
            starts_at_ms : arg4,
        };
        0x2::event::emit<SaleAuthorizedEvent<T0>>(v4);
    }

    fun borrow_sale<T0>(arg0: &0x2182822572dd76f40703c7d374ac1f70d8519b2d506b88363067b7d2a4851b82::pressing::Pressing) : &RecordSale<T0> {
        let v0 = 0x2182822572dd76f40703c7d374ac1f70d8519b2d506b88363067b7d2a4851b82::pressing::uid(arg0);
        let v1 = RecordSaleKey{dummy_field: false};
        assert!(0x2::dynamic_field::exists<RecordSaleKey>(v0, v1), 4);
        let v2 = RecordSaleKey{dummy_field: false};
        assert!(0x2::dynamic_field::exists_with_type<RecordSaleKey, RecordSale<T0>>(v0, v2), 6);
        let v3 = RecordSaleKey{dummy_field: false};
        0x2::dynamic_field::borrow<RecordSaleKey, RecordSale<T0>>(v0, v3)
    }

    public fun has_sale(arg0: &0x2182822572dd76f40703c7d374ac1f70d8519b2d506b88363067b7d2a4851b82::pressing::Pressing) : bool {
        let v0 = RecordSaleKey{dummy_field: false};
        0x2::dynamic_field::exists<RecordSaleKey>(0x2182822572dd76f40703c7d374ac1f70d8519b2d506b88363067b7d2a4851b82::pressing::uid(arg0), v0)
    }

    public fun is_currency<T0>(arg0: &0x2182822572dd76f40703c7d374ac1f70d8519b2d506b88363067b7d2a4851b82::pressing::Pressing) : bool {
        let v0 = RecordSaleKey{dummy_field: false};
        0x2::dynamic_field::exists_with_type<RecordSaleKey, RecordSale<T0>>(0x2182822572dd76f40703c7d374ac1f70d8519b2d506b88363067b7d2a4851b82::pressing::uid(arg0), v0)
    }

    public fun is_started<T0>(arg0: &0x2182822572dd76f40703c7d374ac1f70d8519b2d506b88363067b7d2a4851b82::pressing::Pressing) : bool {
        0x2::clock::timestamp_ms(0x2::clock::borrow()) >= borrow_sale<T0>(arg0).starts_at_ms
    }

    public fun price<T0>(arg0: &0x2182822572dd76f40703c7d374ac1f70d8519b2d506b88363067b7d2a4851b82::pressing::Pressing) : u64 {
        borrow_sale<T0>(arg0).price
    }

    public fun purchase<T0>(arg0: &mut 0x2182822572dd76f40703c7d374ac1f70d8519b2d506b88363067b7d2a4851b82::pressing::Pressing, arg1: &0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::release::Release, arg2: &0xb94ee2f2c52203c1f9d80efe5273d23b3fc41574054e97c5dc9ac24f85807c0d::release_license::ReleaseLicense, arg3: 0x2::balance::Balance<T0>) : 0x2182822572dd76f40703c7d374ac1f70d8519b2d506b88363067b7d2a4851b82::record::Record {
        let v0 = 0x2::object::id<0x83f86f6ac6d5fddaf88a74e4abe5655d05bbb1d169e7957e5daa0da32f324330::release::Release>(arg1);
        assert!(v0 == 0x2182822572dd76f40703c7d374ac1f70d8519b2d506b88363067b7d2a4851b82::pressing::release_id(arg0), 0);
        assert!(0xb94ee2f2c52203c1f9d80efe5273d23b3fc41574054e97c5dc9ac24f85807c0d::release_license::release_id(arg2) == v0, 0);
        assert!(0xb94ee2f2c52203c1f9d80efe5273d23b3fc41574054e97c5dc9ac24f85807c0d::release_license::is_authorized(arg2), 3);
        let v1 = *borrow_sale<T0>(arg0);
        assert!(0x2::clock::timestamp_ms(0x2::clock::borrow()) >= v1.starts_at_ms, 7);
        assert!(0x2::balance::value<T0>(&arg3) == v1.price, 1);
        let v2 = 0x2182822572dd76f40703c7d374ac1f70d8519b2d506b88363067b7d2a4851b82::record::new<0x8bead89ccfcc62b5d80764f329cd040e16005d6e5b8fccffa40d952116561c1::witness::Witness>(arg0, 0x8bead89ccfcc62b5d80764f329cd040e16005d6e5b8fccffa40d952116561c1::witness::new());
        let v3 = RecordSoldEvent<T0>{
            record_id   : 0x2::object::id<0x2182822572dd76f40703c7d374ac1f70d8519b2d506b88363067b7d2a4851b82::record::Record>(&v2),
            pressing_id : 0x2::object::id<0x2182822572dd76f40703c7d374ac1f70d8519b2d506b88363067b7d2a4851b82::pressing::Pressing>(arg0),
            price       : v1.price,
        };
        0x2::event::emit<RecordSoldEvent<T0>>(v3);
        0xb94ee2f2c52203c1f9d80efe5273d23b3fc41574054e97c5dc9ac24f85807c0d::release_license::forward<T0>(arg2, arg1, arg3);
        v2
    }

    public fun starts_at_ms<T0>(arg0: &0x2182822572dd76f40703c7d374ac1f70d8519b2d506b88363067b7d2a4851b82::pressing::Pressing) : u64 {
        borrow_sale<T0>(arg0).starts_at_ms
    }

    public fun update<T0>(arg0: &mut 0x2182822572dd76f40703c7d374ac1f70d8519b2d506b88363067b7d2a4851b82::pressing::Pressing, arg1: &0x2182822572dd76f40703c7d374ac1f70d8519b2d506b88363067b7d2a4851b82::pressing::PressingAdminCap, arg2: u64, arg3: u64) {
        let v0 = 0x2182822572dd76f40703c7d374ac1f70d8519b2d506b88363067b7d2a4851b82::pressing::uid_mut(arg0, arg1);
        let v1 = RecordSaleKey{dummy_field: false};
        assert!(0x2::dynamic_field::exists<RecordSaleKey>(v0, v1), 4);
        let v2 = RecordSaleKey{dummy_field: false};
        assert!(0x2::dynamic_field::exists_with_type<RecordSaleKey, RecordSale<T0>>(v0, v2), 6);
        let v3 = RecordSaleKey{dummy_field: false};
        let v4 = 0x2::dynamic_field::borrow_mut<RecordSaleKey, RecordSale<T0>>(v0, v3);
        assert!(0x2::clock::timestamp_ms(0x2::clock::borrow()) < v4.starts_at_ms, 8);
        if (v4.price == arg2 && v4.starts_at_ms == arg3) {
            return
        };
        v4.price = arg2;
        v4.starts_at_ms = arg3;
        let v5 = SaleUpdatedEvent<T0>{
            pressing_id  : 0x2::object::uid_to_inner(v0),
            price        : arg2,
            starts_at_ms : arg3,
        };
        0x2::event::emit<SaleUpdatedEvent<T0>>(v5);
    }

    // decompiled from Move bytecode v7
}

