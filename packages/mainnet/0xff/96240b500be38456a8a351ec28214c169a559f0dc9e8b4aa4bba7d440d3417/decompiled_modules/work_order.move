module 0xff96240b500be38456a8a351ec28214c169a559f0dc9e8b4aa4bba7d440d3417::work_order {
    struct WorkCap has store, key {
        id: 0x2::object::UID,
    }

    struct WorkBook has key {
        id: 0x2::object::UID,
        orders: 0x2::table::Table<vector<u8>, Order>,
        total: u64,
        active: u64,
    }

    struct Order has copy, drop, store {
        listing: vector<u8>,
        listing_version: u64,
        scope_hash: vector<u8>,
        payer_hash: vector<u8>,
        payment_digest: 0x1::option::Option<vector<u8>>,
        state: u8,
        opened_ms: u64,
        deadline_ms: u64,
        delivered_ms: u64,
        closed_ms: u64,
        outcome_hash: 0x1::option::Option<vector<u8>>,
        deliverable_ref: 0x1::option::Option<vector<u8>>,
        receipt_ref: 0x1::option::Option<vector<u8>>,
    }

    struct OrderOpened has copy, drop {
        task_hash: vector<u8>,
        listing: vector<u8>,
        listing_version: u64,
    }

    struct OrderDelivered has copy, drop {
        task_hash: vector<u8>,
        outcome_hash: vector<u8>,
    }

    struct OrderDisputed has copy, drop {
        task_hash: vector<u8>,
    }

    struct OrderClosed has copy, drop {
        task_hash: vector<u8>,
        state: u8,
    }

    struct ReceiptLinked has copy, drop {
        task_hash: vector<u8>,
    }

    public fun accept(arg0: &WorkCap, arg1: &mut WorkBook, arg2: vector<u8>, arg3: &0x2::clock::Clock) {
        close(arg1, arg2, 3, arg3);
    }

    public fun active(arg0: &WorkBook) : u64 {
        arg0.active
    }

    fun assert_not_before(arg0: &Order, arg1: u64) {
        assert!(arg1 >= arg0.opened_ms && arg1 >= arg0.delivered_ms, 13837311547314012177);
    }

    public fun cancel(arg0: &WorkCap, arg1: &mut WorkBook, arg2: vector<u8>, arg3: &0x2::clock::Clock) {
        close(arg1, arg2, 6, arg3);
    }

    fun close(arg0: &mut WorkBook, arg1: vector<u8>, arg2: u8, arg3: &0x2::clock::Clock) {
        let v0 = 0x2::clock::timestamp_ms(arg3);
        let v1 = row_mut(arg0, arg1);
        assert!(may_close(v1.state, arg2), 13836748498576080909);
        assert_not_before(v1, v0);
        v1.state = arg2;
        v1.closed_ms = v0;
        arg0.active = arg0.active - 1;
        let v2 = OrderClosed{
            task_hash : arg1,
            state     : arg2,
        };
        0x2::event::emit<OrderClosed>(v2);
    }

    public fun closed_ms(arg0: &Order) : u64 {
        arg0.closed_ms
    }

    public fun deadline_ms(arg0: &Order) : u64 {
        arg0.deadline_ms
    }

    public fun deliver(arg0: &WorkCap, arg1: &mut WorkBook, arg2: vector<u8>, arg3: vector<u8>, arg4: 0x1::option::Option<vector<u8>>, arg5: &0x2::clock::Clock) {
        assert!(0x1::vector::length<u8>(&arg3) == 32, 13835340496626647043);
        assert!(valid_ref(&arg4), 13835621975898456069);
        let v0 = 0x2::clock::timestamp_ms(arg5);
        let v1 = row_mut(arg1, arg2);
        assert!(v1.state == 0, 13836747888690724877);
        assert_not_before(v1, v0);
        v1.state = 1;
        v1.delivered_ms = v0;
        v1.outcome_hash = 0x1::option::some<vector<u8>>(arg3);
        v1.deliverable_ref = arg4;
        let v2 = OrderDelivered{
            task_hash    : arg2,
            outcome_hash : arg3,
        };
        0x2::event::emit<OrderDelivered>(v2);
    }

    public fun deliverable_ref(arg0: &Order) : &0x1::option::Option<vector<u8>> {
        &arg0.deliverable_ref
    }

    public fun delivered_ms(arg0: &Order) : u64 {
        arg0.delivered_ms
    }

    public fun dispute(arg0: &WorkCap, arg1: &mut WorkBook, arg2: vector<u8>, arg3: &0x2::clock::Clock) {
        let v0 = row_mut(arg1, arg2);
        assert!(v0.state == 1, 13836748000359874573);
        assert_not_before(v0, 0x2::clock::timestamp_ms(arg3));
        v0.state = 2;
        let v1 = OrderDisputed{task_hash: arg2};
        0x2::event::emit<OrderDisputed>(v1);
    }

    public fun exists(arg0: &WorkBook, arg1: vector<u8>) : bool {
        0x2::table::contains<vector<u8>, Order>(&arg0.orders, arg1)
    }

    public fun fail(arg0: &WorkCap, arg1: &mut WorkBook, arg2: vector<u8>, arg3: &0x2::clock::Clock) {
        close(arg1, arg2, 5, arg3);
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = WorkCap{id: 0x2::object::new(arg0)};
        0x2::transfer::public_transfer<WorkCap>(v0, 0x2::tx_context::sender(arg0));
        let v1 = WorkBook{
            id     : 0x2::object::new(arg0),
            orders : 0x2::table::new<vector<u8>, Order>(arg0),
            total  : 0,
            active : 0,
        };
        0x2::transfer::share_object<WorkBook>(v1);
    }

    public fun link_receipt(arg0: &WorkCap, arg1: &mut WorkBook, arg2: vector<u8>, arg3: vector<u8>) {
        assert!(0x1::vector::length<u8>(&arg3) == 32, 13835903699983400967);
        let v0 = row_mut(arg1, arg2);
        assert!(v0.state != 0, 13836748133503860749);
        assert!(0x1::option::is_none<vector<u8>>(&v0.receipt_ref), 13837029612775669775);
        v0.receipt_ref = 0x1::option::some<vector<u8>>(arg3);
        let v1 = ReceiptLinked{task_hash: arg2};
        0x2::event::emit<ReceiptLinked>(v1);
    }

    public fun listing(arg0: &Order) : &vector<u8> {
        &arg0.listing
    }

    public fun listing_version(arg0: &Order) : u64 {
        arg0.listing_version
    }

    fun may_close(arg0: u8, arg1: u8) : bool {
        (arg1 == 5 || arg1 == 6) && arg0 == 0 || arg0 == 1 || arg0 == 2
    }

    public fun open(arg0: &WorkCap, arg1: &mut WorkBook, arg2: vector<u8>, arg3: u64, arg4: vector<u8>, arg5: vector<u8>, arg6: vector<u8>, arg7: 0x1::option::Option<vector<u8>>, arg8: u64, arg9: &0x2::clock::Clock) {
        assert!(0x1::vector::length<u8>(&arg2) >= 1 && 0x1::vector::length<u8>(&arg2) <= 64, 13835058836966211585);
        assert!(0x1::vector::length<u8>(&arg4) == 32, 13835340316238020611);
        assert!(0x1::vector::length<u8>(&arg5) == 32, 13835340320532987907);
        assert!(0x1::vector::length<u8>(&arg6) == 32, 13835340324827955203);
        assert!(valid_ref(&arg7), 13835621804099764229);
        assert!(!0x2::table::contains<vector<u8>, Order>(&arg1.orders, arg4), 13836184758348414985);
        let v0 = Order{
            listing         : arg2,
            listing_version : arg3,
            scope_hash      : arg5,
            payer_hash      : arg6,
            payment_digest  : arg7,
            state           : 0,
            opened_ms       : 0x2::clock::timestamp_ms(arg9),
            deadline_ms     : arg8,
            delivered_ms    : 0,
            closed_ms       : 0,
            outcome_hash    : 0x1::option::none<vector<u8>>(),
            deliverable_ref : 0x1::option::none<vector<u8>>(),
            receipt_ref     : 0x1::option::none<vector<u8>>(),
        };
        0x2::table::add<vector<u8>, Order>(&mut arg1.orders, arg4, v0);
        arg1.total = arg1.total + 1;
        arg1.active = arg1.active + 1;
        let v1 = OrderOpened{
            task_hash       : arg4,
            listing         : arg2,
            listing_version : arg3,
        };
        0x2::event::emit<OrderOpened>(v1);
    }

    public fun opened_ms(arg0: &Order) : u64 {
        arg0.opened_ms
    }

    public fun order(arg0: &WorkBook, arg1: vector<u8>) : &Order {
        assert!(0x2::table::contains<vector<u8>, Order>(&arg0.orders, arg1), 13836466748721332235);
        0x2::table::borrow<vector<u8>, Order>(&arg0.orders, arg1)
    }

    public fun outcome_hash(arg0: &Order) : &0x1::option::Option<vector<u8>> {
        &arg0.outcome_hash
    }

    public fun payer_hash(arg0: &Order) : &vector<u8> {
        &arg0.payer_hash
    }

    public fun payment_digest(arg0: &Order) : &0x1::option::Option<vector<u8>> {
        &arg0.payment_digest
    }

    public fun receipt_ref(arg0: &Order) : &0x1::option::Option<vector<u8>> {
        &arg0.receipt_ref
    }

    public fun refund(arg0: &WorkCap, arg1: &mut WorkBook, arg2: vector<u8>, arg3: &0x2::clock::Clock) {
        close(arg1, arg2, 4, arg3);
    }

    fun row_mut(arg0: &mut WorkBook, arg1: vector<u8>) : &mut Order {
        assert!(0x2::table::contains<vector<u8>, Order>(&arg0.orders, arg1), 13836466980649566219);
        0x2::table::borrow_mut<vector<u8>, Order>(&mut arg0.orders, arg1)
    }

    public fun scope_hash(arg0: &Order) : &vector<u8> {
        &arg0.scope_hash
    }

    public fun state(arg0: &Order) : u8 {
        arg0.state
    }

    public fun state_accepted() : u8 {
        3
    }

    public fun state_canceled() : u8 {
        6
    }

    public fun state_delivered() : u8 {
        1
    }

    public fun state_disputed() : u8 {
        2
    }

    public fun state_failed() : u8 {
        5
    }

    public fun state_of(arg0: &WorkBook, arg1: vector<u8>) : u8 {
        order(arg0, arg1).state
    }

    public fun state_open() : u8 {
        0
    }

    public fun state_refunded() : u8 {
        4
    }

    public fun total(arg0: &WorkBook) : u64 {
        arg0.total
    }

    fun valid_ref(arg0: &0x1::option::Option<vector<u8>>) : bool {
        if (0x1::option::is_none<vector<u8>>(arg0)) {
            true
        } else {
            let v1 = 0x1::vector::length<u8>(0x1::option::borrow<vector<u8>>(arg0));
            v1 >= 1 && v1 <= 64
        }
    }

    // decompiled from Move bytecode v7
}

