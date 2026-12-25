module 0xaef81521bdbaf60d45d588a548e03b8d7c7c44a4449b34a4ea914f75a72d8173::atomic_arb {
    struct ArbReceipt<phantom T0> {
        start_balance: u64,
        min_profit: u64,
    }

    struct ArbAdminCap has store, key {
        id: 0x2::object::UID,
    }

    public fun begin_arb<T0>(arg0: &0x2::coin::Coin<T0>, arg1: u64) : ArbReceipt<T0> {
        assert!(arg1 > 0, 2);
        ArbReceipt<T0>{
            start_balance : 0x2::coin::value<T0>(arg0),
            min_profit    : arg1,
        }
    }

    public fun begin_arb_guarded<T0>(arg0: &ArbAdminCap, arg1: &0x2::coin::Coin<T0>, arg2: u64) : ArbReceipt<T0> {
        begin_arb<T0>(arg1, arg2)
    }

    public fun finish_arb<T0>(arg0: &0x2::coin::Coin<T0>, arg1: ArbReceipt<T0>) {
        let ArbReceipt {
            start_balance : v0,
            min_profit    : v1,
        } = arg1;
        let v2 = 0x2::coin::value<T0>(arg0);
        assert!(v2 >= v0 && v2 - v0 >= v1, 1);
    }

    public fun finish_arb_guarded<T0>(arg0: &ArbAdminCap, arg1: &0x2::coin::Coin<T0>, arg2: ArbReceipt<T0>) {
        finish_arb<T0>(arg1, arg2);
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = ArbAdminCap{id: 0x2::object::new(arg0)};
        0x2::transfer::transfer<ArbAdminCap>(v0, 0x2::tx_context::sender(arg0));
    }

    public fun receipt_min_profit<T0>(arg0: &ArbReceipt<T0>) : u64 {
        arg0.min_profit
    }

    // decompiled from Move bytecode v7
}

