module 0xd5ed43b13e7eddce7e154a9c1fe9e17f5db74ae1b0e0ff3bb6af924aefde242a::bridge {
    struct OperatorCap<phantom T0> has store, key {
        id: 0x2::object::UID,
        operator: address,
    }

    struct Bridge<phantom T0> has key {
        id: 0x2::object::UID,
        balance: 0x2::balance::Balance<T0>,
        nonce: u64,
        processed_burns: 0x2::table::Table<vector<u8>, bool>,
    }

    struct LockEvent<phantom T0> has copy, drop {
        nonce: u64,
        amount: u64,
        bsc_recipient: vector<u8>,
        sui_tx_digest: vector<u8>,
    }

    struct UnlockEvent<phantom T0> has copy, drop {
        amount: u64,
        sui_recipient: address,
        bsc_burn_tx_hash: vector<u8>,
    }

    public fun create_bridge<T0>(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg0);
        let v1 = OperatorCap<T0>{
            id       : 0x2::object::new(arg0),
            operator : v0,
        };
        0x2::transfer::transfer<OperatorCap<T0>>(v1, v0);
        let v2 = Bridge<T0>{
            id              : 0x2::object::new(arg0),
            balance         : 0x2::balance::zero<T0>(),
            nonce           : 0,
            processed_burns : 0x2::table::new<vector<u8>, bool>(arg0),
        };
        0x2::transfer::share_object<Bridge<T0>>(v2);
    }

    public fun lock<T0>(arg0: &mut Bridge<T0>, arg1: 0x2::coin::Coin<T0>, arg2: vector<u8>, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(0x1::vector::length<u8>(&arg2) == 20, 0);
        let v0 = arg0.nonce;
        arg0.nonce = v0 + 1;
        0x2::balance::join<T0>(&mut arg0.balance, 0x2::coin::into_balance<T0>(arg1));
        let v1 = LockEvent<T0>{
            nonce         : v0,
            amount        : 0x2::coin::value<T0>(&arg1),
            bsc_recipient : arg2,
            sui_tx_digest : *0x2::tx_context::digest(arg3),
        };
        0x2::event::emit<LockEvent<T0>>(v1);
    }

    public fun set_operator<T0>(arg0: &mut OperatorCap<T0>, arg1: address, arg2: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg2) == arg0.operator, 3);
        arg0.operator = arg1;
    }

    public fun unlock<T0>(arg0: &mut Bridge<T0>, arg1: &OperatorCap<T0>, arg2: u64, arg3: address, arg4: vector<u8>, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg5) == arg1.operator, 3);
        assert!(0x1::vector::length<u8>(&arg4) == 32, 1);
        assert!(!0x2::table::contains<vector<u8>, bool>(&arg0.processed_burns, arg4), 2);
        0x2::table::add<vector<u8>, bool>(&mut arg0.processed_burns, arg4, true);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg0.balance, arg2), arg5), arg3);
        let v0 = UnlockEvent<T0>{
            amount           : arg2,
            sui_recipient    : arg3,
            bsc_burn_tx_hash : arg4,
        };
        0x2::event::emit<UnlockEvent<T0>>(v0);
    }

    // decompiled from Move bytecode v7
}

