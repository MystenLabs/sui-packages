module 0xfa4de29833be04afc13d4d29c7c1d319d4dd989cf33a29eb36a496975b2ea17b::vault {
    struct DeployCap has key {
        id: 0x2::object::UID,
    }

    struct TreasuryReturn has drop {
        dummy_field: bool,
    }

    struct Signer has copy, drop, store {
        status: u8,
        per_fill_cap: u64,
        credit_limit: u64,
        outstanding: u64,
    }

    struct SellKey has copy, drop, store {
        seller: address,
        slot: u256,
    }

    struct Settlement has copy, drop, store {
        tx_digest: vector<u8>,
        amount_in: u64,
        amount_out: u64,
    }

    struct ReturnRecord has copy, drop, store {
        tx_digest: vector<u8>,
        amount: u64,
        max_fee: u64,
        min_finality_threshold: u32,
        by: address,
    }

    struct Vault<phantom T0> has key {
        id: 0x2::object::UID,
        environment: u8,
        admin: address,
        pending_admin: 0x1::option::Option<address>,
        guardian: address,
        treasury: address,
        return_recipient: address,
        paused: bool,
        settling: bool,
        stable: 0x2::balance::Balance<T0>,
        submitters: 0x2::vec_map::VecMap<address, u8>,
        signers: 0x2::vec_map::VecMap<vector<u8>, Signer>,
        fills: 0x2::table::Table<u256, Settlement>,
        sells: 0x2::table::Table<SellKey, Settlement>,
        returns: 0x2::table::Table<u64, ReturnRecord>,
        returned_total: u64,
        unnetted_sell_inflow: u64,
    }

    struct FillReceipt<phantom T0, phantom T1> {
        slot: u256,
        signer: vector<u8>,
        recipient: address,
        min_out: u64,
        amount_in: u64,
        calls_hash: u256,
    }

    struct SellReceipt<phantom T0, phantom T1> {
        key: SellKey,
        amount_in: u64,
        min_stable_out: u64,
    }

    struct Filled has copy, drop {
        slot: u256,
        signer: vector<u8>,
        recipient: address,
        out_token: 0x1::type_name::TypeName,
        amount_in: u64,
        delivered: u64,
        calls_hash: u256,
    }

    struct SellSettled has copy, drop {
        slot: u256,
        seller: address,
        token: 0x1::type_name::TypeName,
        token_in: u64,
        stable_received: u64,
    }

    struct CreditRepaid has copy, drop {
        signer: vector<u8>,
        payer: address,
        amount: u64,
        credited: u64,
    }

    struct CreditNetted has copy, drop {
        signer: vector<u8>,
        amount: u64,
    }

    struct CreditWrittenOff has copy, drop {
        signer: vector<u8>,
        amount: u64,
    }

    struct Funded has copy, drop {
        by: address,
        amount: u64,
    }

    struct ReturnedToTreasury has copy, drop {
        index: u64,
        amount: u64,
        max_fee: u64,
        min_finality_threshold: u32,
        recipient: address,
        by: address,
    }

    struct VaultCreated has copy, drop {
        vault: 0x2::object::ID,
        environment: u8,
    }

    struct SignerSet has copy, drop {
        signer: vector<u8>,
        status: u8,
        per_fill_cap: u64,
        credit_limit: u64,
    }

    struct SubmitterSet has copy, drop {
        submitter: address,
        status: u8,
    }

    struct AdminProposed has copy, drop {
        pending_admin: address,
    }

    struct AdminAccepted has copy, drop {
        admin: address,
    }

    struct GuardianSet has copy, drop {
        guardian: address,
    }

    struct TreasurySet has copy, drop {
        treasury: address,
    }

    struct ReturnRecipientSet has copy, drop {
        return_recipient: address,
    }

    struct PausedSet has copy, drop {
        paused: bool,
        by: address,
    }

    struct Withdrawn has copy, drop {
        to: address,
        amount: u64,
    }

    struct Evacuated has copy, drop {
        to: address,
        amount: u64,
        by: address,
    }

    struct Rescued has copy, drop {
        token: 0x1::type_name::TypeName,
        to: address,
        amount: u64,
        by: address,
    }

    public fun accept_admin<T0>(arg0: &mut Vault<T0>, arg1: &0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg1);
        assert!(0x1::option::contains<address>(&arg0.pending_admin, &v0), 5);
        arg0.admin = v0;
        arg0.pending_admin = 0x1::option::none<address>();
        let v1 = AdminAccepted{admin: v0};
        0x2::event::emit<AdminAccepted>(v1);
    }

    fun active_signer_mut<T0>(arg0: &mut Vault<T0>, arg1: &vector<u8>) : &mut Signer {
        assert!(0x2::vec_map::contains<vector<u8>, Signer>(&arg0.signers, arg1), 12);
        let v0 = 0x2::vec_map::get_mut<vector<u8>, Signer>(&mut arg0.signers, arg1);
        assert!(v0.status == 1, 12);
        v0
    }

    fun assert_admin<T0>(arg0: &Vault<T0>, arg1: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg1) == arg0.admin, 3);
    }

    public fun assert_before(arg0: u64, arg1: &0x2::clock::Clock) {
        assert!(0x2::clock::timestamp_ms(arg1) / 1000 <= arg0, 7);
    }

    fun assert_guardian_or_admin<T0>(arg0: &Vault<T0>, arg1: &0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg1);
        assert!(v0 == arg0.guardian || v0 == arg0.admin, 4);
    }

    fun assert_not_settling<T0>(arg0: &Vault<T0>) {
        assert!(!arg0.settling, 6);
    }

    fun assert_open_for_trades<T0>(arg0: &Vault<T0>) {
        assert!(!arg0.paused, 1);
        assert_not_settling<T0>(arg0);
    }

    fun assert_submitter<T0>(arg0: &Vault<T0>, arg1: &0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg1);
        assert!(0x2::vec_map::contains<address, u8>(&arg0.submitters, &v0) && *0x2::vec_map::get<address, u8>(&arg0.submitters, &v0) == 1, 2);
    }

    public fun begin_fill<T0, T1>(arg0: &mut Vault<T0>, arg1: u256, arg2: address, arg3: u64, arg4: u64, arg5: u256, arg6: u64, arg7: vector<u8>, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, FillReceipt<T0, T1>) {
        assert_open_for_trades<T0>(arg0);
        assert_submitter<T0>(arg0, arg9);
        assert_before(arg6, arg8);
        assert!(arg4 > 0, 8);
        let v0 = 0x2::object::uid_to_address(&arg0.id);
        assert!(arg2 != @0x0 && arg2 != v0, 9);
        assert!(0x1::type_name::with_defining_ids<T1>() != 0x1::type_name::with_defining_ids<T0>(), 10);
        assert!(!0x2::table::contains<u256, Settlement>(&arg0.fills, arg1), 11);
        assert!(0x2::balance::value<T0>(&arg0.stable) >= arg4, 15);
        let v1 = 0xfa4de29833be04afc13d4d29c7c1d319d4dd989cf33a29eb36a496975b2ea17b::fill_digest::message(v0, arg1, arg2, 0xfa4de29833be04afc13d4d29c7c1d319d4dd989cf33a29eb36a496975b2ea17b::fill_digest::coin_type_word<T1>(), arg3, arg4, arg5, arg6);
        let v2 = 0xfa4de29833be04afc13d4d29c7c1d319d4dd989cf33a29eb36a496975b2ea17b::fill_digest::recover_signer(&arg7, &v1);
        let v3 = active_signer_mut<T0>(arg0, &v2);
        assert!(arg4 <= v3.per_fill_cap, 13);
        assert!(v3.outstanding <= v3.credit_limit, 14);
        assert!(arg4 <= v3.credit_limit - v3.outstanding, 14);
        v3.outstanding = v3.outstanding + arg4;
        arg0.settling = true;
        let v4 = FillReceipt<T0, T1>{
            slot       : arg1,
            signer     : v2,
            recipient  : arg2,
            min_out    : 0x1::u64::max(arg3, 1),
            amount_in  : arg4,
            calls_hash : arg5,
        };
        (0x2::coin::take<T0>(&mut arg0.stable, arg4, arg9), v4)
    }

    public fun begin_sell<T0, T1>(arg0: &mut Vault<T0>, arg1: u256, arg2: 0x2::coin::Coin<T1>, arg3: u64, arg4: u64, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) : (0x2::coin::Coin<T1>, SellReceipt<T0, T1>) {
        assert_open_for_trades<T0>(arg0);
        assert_before(arg4, arg5);
        let v0 = 0x2::coin::value<T1>(&arg2);
        assert!(v0 > 0 && arg3 > 0, 8);
        let v1 = SellKey{
            seller : 0x2::tx_context::sender(arg6),
            slot   : arg1,
        };
        assert!(!0x2::table::contains<SellKey, Settlement>(&arg0.sells, v1), 11);
        arg0.settling = true;
        let v2 = SellReceipt<T0, T1>{
            key            : v1,
            amount_in      : v0,
            min_stable_out : arg3,
        };
        (arg2, v2)
    }

    public fun create_vault<T0: drop>(arg0: DeployCap, arg1: 0x2::package::UpgradeCap, arg2: u8, arg3: address, arg4: address, arg5: address, arg6: address, arg7: vector<address>, arg8: vector<u8>, arg9: u64, arg10: u64, arg11: &mut 0x2::tx_context::TxContext) {
        let DeployCap { id: v0 } = arg0;
        0x2::object::delete(v0);
        let v1 = 0x2::package::upgrade_package(&arg1);
        assert!(0x2::object::id_to_address(&v1) == 0x1::type_name::original_id<DeployCap>(), 23);
        0x2::package::make_immutable(arg1);
        assert!(arg2 == 1 || arg2 == 2, 24);
        let v2 = if (arg3 != @0x0) {
            if (arg4 != @0x0) {
                if (arg5 != @0x0) {
                    arg6 != @0x0
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v2, 24);
        assert!(0x1::vector::length<u8>(&arg8) == 20, 24);
        let v3 = 0x2::vec_map::empty<address, u8>();
        0x1::vector::reverse<address>(&mut arg7);
        let v4 = 0;
        while (v4 < 0x1::vector::length<address>(&arg7)) {
            0x2::vec_map::insert<address, u8>(&mut v3, 0x1::vector::pop_back<address>(&mut arg7), 1);
            v4 = v4 + 1;
        };
        0x1::vector::destroy_empty<address>(arg7);
        let v5 = 0x2::vec_map::empty<vector<u8>, Signer>();
        let v6 = Signer{
            status       : 1,
            per_fill_cap : arg9,
            credit_limit : arg10,
            outstanding  : 0,
        };
        0x2::vec_map::insert<vector<u8>, Signer>(&mut v5, arg8, v6);
        let v7 = Vault<T0>{
            id                   : 0x2::object::new(arg11),
            environment          : arg2,
            admin                : arg3,
            pending_admin        : 0x1::option::none<address>(),
            guardian             : arg4,
            treasury             : arg5,
            return_recipient     : arg6,
            paused               : false,
            settling             : false,
            stable               : 0x2::balance::zero<T0>(),
            submitters           : v3,
            signers              : v5,
            fills                : 0x2::table::new<u256, Settlement>(arg11),
            sells                : 0x2::table::new<SellKey, Settlement>(arg11),
            returns              : 0x2::table::new<u64, ReturnRecord>(arg11),
            returned_total       : 0,
            unnetted_sell_inflow : 0,
        };
        let v8 = VaultCreated{
            vault       : 0x2::object::id<Vault<T0>>(&v7),
            environment : arg2,
        };
        0x2::event::emit<VaultCreated>(v8);
        0x2::transfer::share_object<Vault<T0>>(v7);
    }

    fun credit<T0>(arg0: &mut Vault<T0>, arg1: vector<u8>, arg2: 0x2::balance::Balance<T0>, arg3: &0x2::tx_context::TxContext) {
        assert_not_settling<T0>(arg0);
        let v0 = 0x2::balance::value<T0>(&arg2);
        assert!(v0 > 0, 8);
        assert!(0x2::vec_map::contains<vector<u8>, Signer>(&arg0.signers, &arg1), 18);
        let v1 = 0x2::vec_map::get_mut<vector<u8>, Signer>(&mut arg0.signers, &arg1);
        let v2 = 0x1::u64::min(v0, v1.outstanding);
        v1.outstanding = v1.outstanding - v2;
        0x2::balance::join<T0>(&mut arg0.stable, arg2);
        let v3 = CreditRepaid{
            signer   : arg1,
            payer    : 0x2::tx_context::sender(arg3),
            amount   : v0,
            credited : v2,
        };
        0x2::event::emit<CreditRepaid>(v3);
    }

    public fun evacuate<T0>(arg0: &mut Vault<T0>, arg1: &mut 0x2::tx_context::TxContext) {
        assert_guardian_or_admin<T0>(arg0, arg1);
        let v0 = 0x2::balance::value<T0>(&arg0.stable);
        let v1 = arg0.treasury;
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(take_stable<T0>(arg0, v0), arg1), v1);
        let v2 = Evacuated{
            to     : v1,
            amount : v0,
            by     : 0x2::tx_context::sender(arg1),
        };
        0x2::event::emit<Evacuated>(v2);
    }

    public fun finish_fill<T0, T1>(arg0: &mut Vault<T0>, arg1: FillReceipt<T0, T1>, arg2: 0x2::coin::Coin<T1>, arg3: 0x2::coin::Coin<T0>, arg4: &0x2::tx_context::TxContext) {
        let FillReceipt {
            slot       : v0,
            signer     : v1,
            recipient  : v2,
            min_out    : v3,
            amount_in  : v4,
            calls_hash : v5,
        } = arg1;
        let v6 = v1;
        let v7 = 0x2::coin::value<T1>(&arg2);
        assert!(v7 >= v3, 16);
        let v8 = 0x2::coin::value<T0>(&arg3);
        assert!(v8 < v4, 17);
        let v9 = v4 - v8;
        let v10 = 0x2::vec_map::get_mut<vector<u8>, Signer>(&mut arg0.signers, &v6);
        v10.outstanding = v10.outstanding - v8;
        0x2::balance::join<T0>(&mut arg0.stable, 0x2::coin::into_balance<T0>(arg3));
        let v11 = Settlement{
            tx_digest  : *0x2::tx_context::digest(arg4),
            amount_in  : v9,
            amount_out : v7,
        };
        0x2::table::add<u256, Settlement>(&mut arg0.fills, v0, v11);
        arg0.settling = false;
        0x2::balance::send_funds<T1>(0x2::coin::into_balance<T1>(arg2), v2);
        let v12 = Filled{
            slot       : v0,
            signer     : v6,
            recipient  : v2,
            out_token  : 0x1::type_name::with_defining_ids<T1>(),
            amount_in  : v9,
            delivered  : v7,
            calls_hash : v5,
        };
        0x2::event::emit<Filled>(v12);
    }

    public fun finish_sell<T0, T1>(arg0: &mut Vault<T0>, arg1: SellReceipt<T0, T1>, arg2: 0x2::coin::Coin<T0>, arg3: 0x2::coin::Coin<T1>, arg4: &0x2::tx_context::TxContext) {
        let SellReceipt {
            key            : v0,
            amount_in      : v1,
            min_stable_out : v2,
        } = arg1;
        let v3 = v0;
        let v4 = 0x2::coin::value<T0>(&arg2);
        assert!(v4 >= v2, 16);
        let v5 = 0x2::coin::value<T1>(&arg3);
        assert!(v5 < v1, 17);
        let v6 = v1 - v5;
        0x2::balance::join<T0>(&mut arg0.stable, 0x2::coin::into_balance<T0>(arg2));
        arg0.unnetted_sell_inflow = arg0.unnetted_sell_inflow + v4;
        let v7 = Settlement{
            tx_digest  : *0x2::tx_context::digest(arg4),
            amount_in  : v6,
            amount_out : v4,
        };
        0x2::table::add<SellKey, Settlement>(&mut arg0.sells, v3, v7);
        arg0.settling = false;
        if (v5 == 0) {
            0x2::coin::destroy_zero<T1>(arg3);
        } else {
            0x2::balance::send_funds<T1>(0x2::coin::into_balance<T1>(arg3), v3.seller);
        };
        let v8 = SellSettled{
            slot            : v3.slot,
            seller          : v3.seller,
            token           : 0x1::type_name::with_defining_ids<T1>(),
            token_in        : v6,
            stable_received : v4,
        };
        0x2::event::emit<SellSettled>(v8);
    }

    public fun fund<T0>(arg0: &mut Vault<T0>, arg1: 0x2::coin::Coin<T0>, arg2: &0x2::tx_context::TxContext) {
        assert_not_settling<T0>(arg0);
        let v0 = 0x2::coin::value<T0>(&arg1);
        assert!(v0 > 0, 8);
        0x2::balance::join<T0>(&mut arg0.stable, 0x2::coin::into_balance<T0>(arg1));
        let v1 = Funded{
            by     : 0x2::tx_context::sender(arg2),
            amount : v0,
        };
        0x2::event::emit<Funded>(v1);
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = DeployCap{id: 0x2::object::new(arg0)};
        0x2::transfer::transfer<DeployCap>(v0, 0x2::tx_context::sender(arg0));
    }

    public fun net_signer_credit<T0>(arg0: &mut Vault<T0>, arg1: vector<u8>, arg2: u64, arg3: &0x2::tx_context::TxContext) {
        assert_submitter<T0>(arg0, arg3);
        assert_not_settling<T0>(arg0);
        let v0 = arg0.unnetted_sell_inflow;
        let v1 = active_signer_mut<T0>(arg0, &arg1);
        let v2 = 0x1::u64::min(0x1::u64::min(arg2, v0), v1.outstanding);
        assert!(v2 > 0, 20);
        v1.outstanding = v1.outstanding - v2;
        arg0.unnetted_sell_inflow = v0 - v2;
        let v3 = CreditNetted{
            signer : arg1,
            amount : v2,
        };
        0x2::event::emit<CreditNetted>(v3);
    }

    public fun pause<T0>(arg0: &mut Vault<T0>, arg1: &0x2::tx_context::TxContext) {
        assert_guardian_or_admin<T0>(arg0, arg1);
        arg0.paused = true;
        let v0 = PausedSet{
            paused : true,
            by     : 0x2::tx_context::sender(arg1),
        };
        0x2::event::emit<PausedSet>(v0);
    }

    public fun propose_admin<T0>(arg0: &mut Vault<T0>, arg1: address, arg2: &0x2::tx_context::TxContext) {
        assert_admin<T0>(arg0, arg2);
        arg0.pending_admin = 0x1::option::some<address>(arg1);
        let v0 = AdminProposed{pending_admin: arg1};
        0x2::event::emit<AdminProposed>(v0);
    }

    public fun repay_from_funds<T0>(arg0: &mut Vault<T0>, arg1: vector<u8>, arg2: u64, arg3: &0x2::tx_context::TxContext) {
        assert_submitter<T0>(arg0, arg3);
        let v0 = 0x2::balance::redeem_funds<T0>(0x2::balance::withdraw_funds_from_object<T0>(&mut arg0.id, arg2));
        credit<T0>(arg0, arg1, v0, arg3);
    }

    public fun repay_from_received<T0>(arg0: &mut Vault<T0>, arg1: vector<u8>, arg2: 0x2::transfer::Receiving<0x2::coin::Coin<T0>>, arg3: &0x2::tx_context::TxContext) {
        assert_submitter<T0>(arg0, arg3);
        let v0 = 0x2::coin::into_balance<T0>(0x2::transfer::public_receive<0x2::coin::Coin<T0>>(&mut arg0.id, arg2));
        credit<T0>(arg0, arg1, v0, arg3);
    }

    public fun repay_signer_credit<T0>(arg0: &mut Vault<T0>, arg1: vector<u8>, arg2: 0x2::coin::Coin<T0>, arg3: &0x2::tx_context::TxContext) {
        credit<T0>(arg0, arg1, 0x2::coin::into_balance<T0>(arg2), arg3);
    }

    public fun rescue<T0, T1>(arg0: &mut Vault<T0>, arg1: 0x2::transfer::Receiving<0x2::coin::Coin<T1>>, arg2: &0x2::tx_context::TxContext) {
        assert_guardian_or_admin<T0>(arg0, arg2);
        let v0 = 0x2::transfer::public_receive<0x2::coin::Coin<T1>>(&mut arg0.id, arg1);
        let v1 = arg0.treasury;
        let v2 = Rescued{
            token  : 0x1::type_name::with_defining_ids<T1>(),
            to     : v1,
            amount : 0x2::coin::value<T1>(&v0),
            by     : 0x2::tx_context::sender(arg2),
        };
        0x2::event::emit<Rescued>(v2);
        0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(v0, v1);
    }

    public fun rescue_funds<T0, T1>(arg0: &mut Vault<T0>, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) {
        assert_guardian_or_admin<T0>(arg0, arg2);
        let v0 = arg0.treasury;
        let v1 = Rescued{
            token  : 0x1::type_name::with_defining_ids<T1>(),
            to     : v0,
            amount : arg1,
            by     : 0x2::tx_context::sender(arg2),
        };
        0x2::event::emit<Rescued>(v1);
        0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(0x2::coin::from_balance<T1>(0x2::balance::redeem_funds<T1>(0x2::balance::withdraw_funds_from_object<T1>(&mut arg0.id, arg1)), arg2), v0);
    }

    public fun return_to_treasury<T0: drop>(arg0: &mut Vault<T0>, arg1: u64, arg2: u64, arg3: u32, arg4: &mut 0x2::tx_context::TxContext) : 0xeb14978abfe93a37c5d5bf86a0623b923553a5f0e794daac7724f1e2fdbfb830::deposit_for_burn::DepositForBurnWithPackageAuthTicket<T0, TreasuryReturn> {
        assert_open_for_trades<T0>(arg0);
        assert_submitter<T0>(arg0, arg4);
        assert!(arg3 == 1000 || arg3 == 2000, 21);
        assert!(arg2 <= 0x1::u64::mul_div(arg1, 50, 10000), 22);
        let v0 = take_stable<T0>(arg0, arg1);
        let v1 = 0x2::table::length<u64, ReturnRecord>(&arg0.returns);
        let v2 = 0x2::tx_context::sender(arg4);
        let v3 = arg0.return_recipient;
        let v4 = ReturnRecord{
            tx_digest              : *0x2::tx_context::digest(arg4),
            amount                 : arg1,
            max_fee                : arg2,
            min_finality_threshold : arg3,
            by                     : v2,
        };
        0x2::table::add<u64, ReturnRecord>(&mut arg0.returns, v1, v4);
        arg0.returned_total = arg0.returned_total + arg1;
        let v5 = ReturnedToTreasury{
            index                  : v1,
            amount                 : arg1,
            max_fee                : arg2,
            min_finality_threshold : arg3,
            recipient              : v3,
            by                     : v2,
        };
        0x2::event::emit<ReturnedToTreasury>(v5);
        let v6 = TreasuryReturn{dummy_field: false};
        0xeb14978abfe93a37c5d5bf86a0623b923553a5f0e794daac7724f1e2fdbfb830::deposit_for_burn::create_deposit_for_burn_with_package_auth_ticket<T0, TreasuryReturn>(0x2::coin::from_balance<T0>(v0, arg4), 5, v3, @0x0, (arg2 as u256), arg3, b"", v6)
    }

    public fun revoke_signer<T0>(arg0: &mut Vault<T0>, arg1: vector<u8>, arg2: &0x2::tx_context::TxContext) {
        assert_guardian_or_admin<T0>(arg0, arg2);
        assert!(0x2::vec_map::contains<vector<u8>, Signer>(&arg0.signers, &arg1), 18);
        let v0 = 0x2::vec_map::get_mut<vector<u8>, Signer>(&mut arg0.signers, &arg1);
        v0.status = 3;
        v0.per_fill_cap = 0;
        v0.credit_limit = 0;
        let v1 = SignerSet{
            signer       : arg1,
            status       : 3,
            per_fill_cap : 0,
            credit_limit : 0,
        };
        0x2::event::emit<SignerSet>(v1);
    }

    public fun revoke_submitter<T0>(arg0: &mut Vault<T0>, arg1: address, arg2: &0x2::tx_context::TxContext) {
        assert_guardian_or_admin<T0>(arg0, arg2);
        set_submitter_status<T0>(arg0, arg1, 3);
    }

    public fun set_guardian<T0>(arg0: &mut Vault<T0>, arg1: address, arg2: &0x2::tx_context::TxContext) {
        assert_admin<T0>(arg0, arg2);
        assert!(arg1 != @0x0, 24);
        arg0.guardian = arg1;
        let v0 = GuardianSet{guardian: arg1};
        0x2::event::emit<GuardianSet>(v0);
    }

    public fun set_return_recipient<T0>(arg0: &mut Vault<T0>, arg1: address, arg2: &0x2::tx_context::TxContext) {
        assert_admin<T0>(arg0, arg2);
        assert!(arg1 != @0x0, 24);
        arg0.return_recipient = arg1;
        let v0 = ReturnRecipientSet{return_recipient: arg1};
        0x2::event::emit<ReturnRecipientSet>(v0);
    }

    public fun set_signer<T0>(arg0: &mut Vault<T0>, arg1: vector<u8>, arg2: bool, arg3: u64, arg4: u64, arg5: &0x2::tx_context::TxContext) {
        assert_admin<T0>(arg0, arg5);
        assert!(0x1::vector::length<u8>(&arg1) == 20, 24);
        let v0 = if (arg2) {
            1
        } else {
            2
        };
        if (0x2::vec_map::contains<vector<u8>, Signer>(&arg0.signers, &arg1)) {
            let v1 = 0x2::vec_map::get_mut<vector<u8>, Signer>(&mut arg0.signers, &arg1);
            assert!(v1.status != 3, 19);
            v1.status = v0;
            v1.per_fill_cap = arg3;
            v1.credit_limit = arg4;
        } else {
            let v2 = Signer{
                status       : v0,
                per_fill_cap : arg3,
                credit_limit : arg4,
                outstanding  : 0,
            };
            0x2::vec_map::insert<vector<u8>, Signer>(&mut arg0.signers, arg1, v2);
        };
        let v3 = SignerSet{
            signer       : arg1,
            status       : v0,
            per_fill_cap : arg3,
            credit_limit : arg4,
        };
        0x2::event::emit<SignerSet>(v3);
    }

    public fun set_submitter<T0>(arg0: &mut Vault<T0>, arg1: address, arg2: bool, arg3: &0x2::tx_context::TxContext) {
        assert_admin<T0>(arg0, arg3);
        let v0 = 0x2::vec_map::contains<address, u8>(&arg0.submitters, &arg1) && *0x2::vec_map::get<address, u8>(&arg0.submitters, &arg1) == 3;
        assert!(!v0, 19);
        let v1 = if (arg2) {
            1
        } else {
            2
        };
        set_submitter_status<T0>(arg0, arg1, v1);
    }

    fun set_submitter_status<T0>(arg0: &mut Vault<T0>, arg1: address, arg2: u8) {
        if (0x2::vec_map::contains<address, u8>(&arg0.submitters, &arg1)) {
            *0x2::vec_map::get_mut<address, u8>(&mut arg0.submitters, &arg1) = arg2;
        } else {
            0x2::vec_map::insert<address, u8>(&mut arg0.submitters, arg1, arg2);
        };
        let v0 = SubmitterSet{
            submitter : arg1,
            status    : arg2,
        };
        0x2::event::emit<SubmitterSet>(v0);
    }

    public fun set_treasury<T0>(arg0: &mut Vault<T0>, arg1: address, arg2: &0x2::tx_context::TxContext) {
        assert_admin<T0>(arg0, arg2);
        assert!(arg1 != @0x0 && arg1 != 0x2::object::uid_to_address(&arg0.id), 24);
        arg0.treasury = arg1;
        let v0 = TreasurySet{treasury: arg1};
        0x2::event::emit<TreasurySet>(v0);
    }

    fun take_stable<T0>(arg0: &mut Vault<T0>, arg1: u64) : 0x2::balance::Balance<T0> {
        assert_not_settling<T0>(arg0);
        assert!(arg1 > 0, 8);
        assert!(0x2::balance::value<T0>(&arg0.stable) >= arg1, 15);
        arg0.unnetted_sell_inflow = 0x1::u64::saturating_sub(arg0.unnetted_sell_inflow, arg1);
        0x2::balance::split<T0>(&mut arg0.stable, arg1)
    }

    public fun unpause<T0>(arg0: &mut Vault<T0>, arg1: &0x2::tx_context::TxContext) {
        assert_admin<T0>(arg0, arg1);
        arg0.paused = false;
        let v0 = PausedSet{
            paused : false,
            by     : 0x2::tx_context::sender(arg1),
        };
        0x2::event::emit<PausedSet>(v0);
    }

    public fun withdraw<T0>(arg0: &mut Vault<T0>, arg1: u64, arg2: address, arg3: &mut 0x2::tx_context::TxContext) {
        assert_admin<T0>(arg0, arg3);
        assert!(arg2 != @0x0, 9);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(take_stable<T0>(arg0, arg1), arg3), arg2);
        let v0 = Withdrawn{
            to     : arg2,
            amount : arg1,
        };
        0x2::event::emit<Withdrawn>(v0);
    }

    public fun write_off_credit<T0>(arg0: &mut Vault<T0>, arg1: vector<u8>, arg2: u64, arg3: &0x2::tx_context::TxContext) {
        assert_admin<T0>(arg0, arg3);
        assert_not_settling<T0>(arg0);
        assert!(0x2::vec_map::contains<vector<u8>, Signer>(&arg0.signers, &arg1), 18);
        let v0 = 0x2::vec_map::get_mut<vector<u8>, Signer>(&mut arg0.signers, &arg1);
        let v1 = 0x1::u64::min(arg2, v0.outstanding);
        v0.outstanding = v0.outstanding - v1;
        let v2 = CreditWrittenOff{
            signer : arg1,
            amount : v1,
        };
        0x2::event::emit<CreditWrittenOff>(v2);
    }

    // decompiled from Move bytecode v7
}

