module 0x519cfe1b86e646b1221ed5750503129c426095b2d7c69c065b436ef2b18f9f1f::machines {
    struct Machines has key {
        id: 0x2::object::UID,
        price_cap: u64,
        machines: 0x2::table_vec::TableVec<Machine>,
        by_instance: 0x2::table::Table<vector<u8>, u64>,
        counts: 0x2::table::Table<address, u64>,
        version: 0x519cfe1b86e646b1221ed5750503129c426095b2d7c69c065b436ef2b18f9f1f::gate::Min,
    }

    struct Machine has copy, drop, store {
        operator: address,
        instance_hash: vector<u8>,
        slots: u8,
        price: u64,
        launcher_url: 0x1::string::String,
        region: 0x1::string::String,
        banned: bool,
        ban_reason: 0x1::string::String,
        retired: bool,
        created_ms: u64,
        proof_image: 0x1::option::Option<u64>,
        proven_ms: u64,
        proof_expires_ms: u64,
        earnings_purse: 0x2::object::ID,
    }

    struct MachineRegistered has copy, drop {
        machine: u64,
        operator: address,
        slots: u8,
        price: u64,
        earnings_purse: 0x2::object::ID,
    }

    struct MachineUpdated has copy, drop {
        machine: u64,
        slots: u8,
        price: u64,
        launcher_url: 0x1::string::String,
        region: 0x1::string::String,
    }

    struct MachineProven has copy, drop {
        machine: u64,
        image: 0x1::option::Option<u64>,
        expires_ms: u64,
    }

    struct MachineRetired has copy, drop {
        machine: u64,
    }

    struct MachineBanSet has copy, drop {
        machine: u64,
        banned: bool,
        reason: 0x1::string::String,
        by: address,
    }

    struct MachinePriceCapSet has copy, drop {
        cap: u64,
    }

    fun new(arg0: &mut 0x2::tx_context::TxContext) : Machines {
        Machines{
            id          : 0x2::object::new(arg0),
            price_cap   : 0,
            machines    : 0x2::table_vec::empty<Machine>(arg0),
            by_instance : 0x2::table::new<vector<u8>, u64>(arg0),
            counts      : 0x2::table::new<address, u64>(arg0),
            version     : 0x519cfe1b86e646b1221ed5750503129c426095b2d7c69c065b436ef2b18f9f1f::gate::new(),
        }
    }

    public(friend) fun assert_current(arg0: &Machines) {
        0x519cfe1b86e646b1221ed5750503129c426095b2d7c69c065b436ef2b18f9f1f::gate::check(&arg0.version);
    }

    fun assert_hash(arg0: &vector<u8>) {
        assert!(0x1::vector::length<u8>(arg0) == 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::pcr_len(), 9);
        let v0 = 0;
        let v1;
        while (v0 < 0x1::vector::length<u8>(arg0)) {
            if (*0x1::vector::borrow<u8>(arg0, v0) != 0) {
                v1 = true;
                /* label 9 */
                assert!(v1, 9);
                return
            };
            v0 = v0 + 1;
        };
        v1 = false;
        /* goto 9 */
    }

    fun assert_machine_operator(arg0: &Machines, arg1: u64, arg2: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        assert_version(arg0);
        assert!(arg1 < 0x2::table_vec::length<Machine>(&arg0.machines), 4);
        assert!(0x2::table_vec::borrow<Machine>(&arg0.machines, arg1).operator == 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::actor(arg2, arg3, arg4), 5);
    }

    fun assert_payout(arg0: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg1: address, arg2: u64) {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::assert_current(arg0);
        let v0 = if (arg2 == 0) {
            true
        } else {
            let v1 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::operator(arg0, arg1);
            0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::operator_payout(&v1) != @0x0
        };
        assert!(v0, 20);
    }

    fun assert_provable(arg0: &Machines, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg2: u64) : vector<u8> {
        assert_version(arg0);
        assert!(arg2 < 0x2::table_vec::length<Machine>(&arg0.machines), 4);
        let v0 = 0x2::table_vec::borrow<Machine>(&arg0.machines, arg2);
        assert!(!v0.retired, 6);
        assert!(!v0.banned, 3);
        let v1 = if (0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::has_operator(arg1, v0.operator)) {
            let v2 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::operator(arg1, v0.operator);
            !0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::operator_banned(&v2)
        } else {
            false
        };
        assert!(v1, 3);
        v0.instance_hash
    }

    fun assert_terms(arg0: &Machines, arg1: u8, arg2: u64, arg3: &0x1::string::String, arg4: &0x1::string::String) {
        assert!(arg1 >= 1 && arg1 <= 4, 7);
        assert!(arg0.price_cap == 0 || arg2 <= arg0.price_cap, 8);
        assert!(0x1::string::length(arg3) <= 256 && 0x1::string::length(arg4) <= 32, 10);
    }

    fun assert_version(arg0: &Machines) {
        0x519cfe1b86e646b1221ed5750503129c426095b2d7c69c065b436ef2b18f9f1f::gate::check(&arg0.version);
    }

    public fun ban_reason(arg0: &Machine) : &0x1::string::String {
        &arg0.ban_reason
    }

    public fun banned(arg0: &Machine) : bool {
        arg0.banned
    }

    public fun created_ms(arg0: &Machine) : u64 {
        arg0.created_ms
    }

    public fun earnings_purse(arg0: &Machine) : 0x2::object::ID {
        arg0.earnings_purse
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        0x2::transfer::share_object<Machines>(new(arg0));
    }

    public fun instance_hash(arg0: &Machine) : &vector<u8> {
        &arg0.instance_hash
    }

    public fun is_attested(arg0: &Machines, arg1: u64) : bool {
        arg1 < 0x2::table_vec::length<Machine>(&arg0.machines) && 0x1::option::is_some<u64>(&0x2::table_vec::borrow<Machine>(&arg0.machines, arg1).proof_image)
    }

    public fun is_usable(arg0: &Machines, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg2: u64, arg3: &0x2::clock::Clock) : bool {
        if (!0x519cfe1b86e646b1221ed5750503129c426095b2d7c69c065b436ef2b18f9f1f::gate::allows(&arg0.version)) {
            return false
        };
        if (arg2 >= 0x2::table_vec::length<Machine>(&arg0.machines)) {
            return false
        };
        let v0 = 0x2::table_vec::borrow<Machine>(&arg0.machines, arg2);
        if (v0.retired || v0.banned) {
            return false
        };
        if (v0.proven_ms == 0 || 0x2::clock::timestamp_ms(arg3) >= v0.proof_expires_ms) {
            return false
        };
        let v1 = if (!0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::has_operator(arg1, v0.operator)) {
            true
        } else {
            let v2 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::operator(arg1, v0.operator);
            0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::operator_banned(&v2)
        };
        if (v1) {
            return false
        };
        if (0x1::option::is_none<u64>(&v0.proof_image)) {
            return 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::dev_mode(arg1)
        };
        let v3 = *0x1::option::borrow<u64>(&v0.proof_image);
        if (v3 < 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::image_count(arg1)) {
            let v5 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::image(arg1, v3);
            !0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::image_revoked(&v5)
        } else {
            false
        }
    }

    public fun launcher_url(arg0: &Machine) : &0x1::string::String {
        &arg0.launcher_url
    }

    public fun machine(arg0: &Machines, arg1: u64) : Machine {
        *0x2::table_vec::borrow<Machine>(&arg0.machines, arg1)
    }

    public fun machine_binding(arg0: &Machines, arg1: u64) : vector<u8> {
        assert!(arg1 < 0x2::table_vec::length<Machine>(&arg0.machines), 4);
        let v0 = b"reef-machine:v1";
        let v1 = 0x2::object::id<Machines>(arg0);
        0x1::vector::append<u8>(&mut v0, 0x2::object::id_to_bytes(&v1));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<u64>(&arg1));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<address>(&0x2::table_vec::borrow<Machine>(&arg0.machines, arg1).operator));
        0x2::hash::blake2b256(&v0)
    }

    public fun machine_count(arg0: &Machines) : u64 {
        0x2::table_vec::length<Machine>(&arg0.machines)
    }

    public fun machine_of_instance(arg0: &Machines, arg1: vector<u8>) : 0x1::option::Option<u64> {
        if (0x2::table::contains<vector<u8>, u64>(&arg0.by_instance, arg1)) {
            0x1::option::some<u64>(*0x2::table::borrow<vector<u8>, u64>(&arg0.by_instance, arg1))
        } else {
            0x1::option::none<u64>()
        }
    }

    public(friend) fun mark<T0: copy + drop + store>(arg0: &mut Machines, arg1: T0) : bool {
        if (0x2::dynamic_field::exists<T0>(&arg0.id, arg1)) {
            return false
        };
        0x2::dynamic_field::add<T0, bool>(&mut arg0.id, arg1, true);
        true
    }

    public fun max_slots() : u8 {
        4
    }

    public fun min_version(arg0: &Machines) : u64 {
        0x519cfe1b86e646b1221ed5750503129c426095b2d7c69c065b436ef2b18f9f1f::gate::value(&arg0.version)
    }

    public fun minute_price(arg0: &Machines, arg1: u64) : u64 {
        assert!(arg1 < 0x2::table_vec::length<Machine>(&arg0.machines), 4);
        let v0 = 0x2::table_vec::borrow<Machine>(&arg0.machines, arg1).price;
        if (arg0.price_cap != 0 && v0 > arg0.price_cap) {
            arg0.price_cap
        } else {
            v0
        }
    }

    public fun operator(arg0: &Machine) : address {
        arg0.operator
    }

    public fun operator_machine_count(arg0: &Machines, arg1: address) : u64 {
        if (0x2::table::contains<address, u64>(&arg0.counts, arg1)) {
            *0x2::table::borrow<address, u64>(&arg0.counts, arg1)
        } else {
            0
        }
    }

    public fun price(arg0: &Machine) : u64 {
        arg0.price
    }

    public fun price_cap(arg0: &Machines) : u64 {
        arg0.price_cap
    }

    public fun proof_expires_ms(arg0: &Machine) : u64 {
        arg0.proof_expires_ms
    }

    public fun proof_image(arg0: &Machine) : 0x1::option::Option<u64> {
        arg0.proof_image
    }

    public fun proof_ttl_ms() : u64 {
        2592000000
    }

    public fun prove(arg0: &mut Machines, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg2: u64, arg3: 0x2::nitro_attestation::NitroAttestationDocument, arg4: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        assert_machine_operator(arg0, arg2, arg4, arg5, arg6);
        prove_internal(arg0, arg1, arg2, arg3, true, arg5);
    }

    public(friend) entry fun prove_dev(arg0: &mut Machines, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg2: u64, arg3: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        assert!(0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::dev_mode(arg1), 19);
        assert_machine_operator(arg0, arg2, arg3, arg4, arg5);
        let v0 = assert_provable(arg0, arg1, arg2);
        record_proof(arg0, arg1, arg2, v0, 0x1::option::none<u64>(), 0x2::clock::timestamp_ms(arg4));
    }

    fun prove_internal(arg0: &mut Machines, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg2: u64, arg3: 0x2::nitro_attestation::NitroAttestationDocument, arg4: bool, arg5: &0x2::clock::Clock) {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::assert_current(arg1);
        let v0 = assert_provable(arg0, arg1, arg2);
        let v1 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::approved_image(arg1, 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::kind_workbench(), &arg3);
        assert!(0x1::option::is_some<u64>(&v1), 12);
        let v2 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::document_measurement(&arg3, 4);
        assert!(0x1::option::is_some<vector<u8>>(&v2) && *0x1::option::borrow<vector<u8>>(&v2) == v0, 13);
        let v3 = 0x2::clock::timestamp_ms(arg5);
        let v4 = *0x2::nitro_attestation::timestamp(&arg3);
        assert!(v4 <= v3 + 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::max_clock_skew_ms() && v3 <= v4 + 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::max_document_age_ms(), 15);
        if (arg4) {
            let v5 = machine_binding(arg0, arg2);
            assert!(0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::binding_matches(0x2::nitro_attestation::user_data(&arg3), &v5), 14);
        };
        record_proof(arg0, arg1, arg2, v0, 0x1::option::some<u64>(0x1::option::destroy_some<u64>(v1)), v3);
    }

    public fun proven_ms(arg0: &Machine) : u64 {
        arg0.proven_ms
    }

    fun record_proof(arg0: &mut Machines, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg2: u64, arg3: vector<u8>, arg4: 0x1::option::Option<u64>, arg5: u64) {
        if (0x2::table::contains<vector<u8>, u64>(&arg0.by_instance, arg3)) {
            let v0 = *0x2::table::borrow<vector<u8>, u64>(&arg0.by_instance, arg3);
            if (v0 != arg2) {
                let v1 = 0x2::table_vec::borrow<Machine>(&arg0.machines, v0);
                let v2 = if (v1.retired || arg5 >= v1.proof_expires_ms) {
                    if (!v1.banned) {
                        if (0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::has_operator(arg1, v1.operator)) {
                            let v3 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::operator(arg1, v1.operator);
                            !0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::operator_banned(&v3)
                        } else {
                            false
                        }
                    } else {
                        false
                    }
                } else {
                    false
                };
                assert!(v2, 16);
                *0x2::table::borrow_mut<vector<u8>, u64>(&mut arg0.by_instance, arg3) = arg2;
            };
        } else {
            0x2::table::add<vector<u8>, u64>(&mut arg0.by_instance, arg3, arg2);
        };
        let v4 = 0x2::table_vec::borrow_mut<Machine>(&mut arg0.machines, arg2);
        v4.proof_image = arg4;
        v4.proven_ms = arg5;
        v4.proof_expires_ms = arg5 + 2592000000;
        let v5 = MachineProven{
            machine    : arg2,
            image      : arg4,
            expires_ms : v4.proof_expires_ms,
        };
        0x2::event::emit_authenticated<MachineProven>(v5);
    }

    public fun region(arg0: &Machine) : &0x1::string::String {
        &arg0.region
    }

    public(friend) entry fun register(arg0: &mut Machines, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg2: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::ReefRegistry, arg3: vector<u8>, arg4: u8, arg5: u64, arg6: 0x1::string::String, arg7: 0x1::string::String, arg8: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) : u64 {
        assert_version(arg0);
        let v0 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::actor(arg8, arg9, arg10);
        assert!(0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::has_operator(arg1, v0), 2);
        let v1 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::operator(arg1, v0);
        assert!(!0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::operator_banned(&v1), 3);
        assert_hash(&arg3);
        assert_terms(arg0, arg4, arg5, &arg6, &arg7);
        assert_payout(arg1, v0, arg5);
        if (!0x2::table::contains<address, u64>(&arg0.counts, v0)) {
            0x2::table::add<address, u64>(&mut arg0.counts, v0, 0);
        };
        let v2 = 0x2::table::borrow_mut<address, u64>(&mut arg0.counts, v0);
        assert!(*v2 < 256, 11);
        *v2 = *v2 + 1;
        let v3 = 0x2::table_vec::length<Machine>(&arg0.machines);
        let v4 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::earnings_purse::new_for<0x519cfe1b86e646b1221ed5750503129c426095b2d7c69c065b436ef2b18f9f1f::witness::WorkbenchWitness>(0x519cfe1b86e646b1221ed5750503129c426095b2d7c69c065b436ef2b18f9f1f::witness::w(), arg2, v0, 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::earnings_purse::kind_machine(), v3, arg10);
        let v5 = Machine{
            operator         : v0,
            instance_hash    : arg3,
            slots            : arg4,
            price            : arg5,
            launcher_url     : arg6,
            region           : arg7,
            banned           : false,
            ban_reason       : 0x1::string::utf8(b""),
            retired          : false,
            created_ms       : 0x2::clock::timestamp_ms(arg9),
            proof_image      : 0x1::option::none<u64>(),
            proven_ms        : 0,
            proof_expires_ms : 0,
            earnings_purse   : v4,
        };
        0x2::table_vec::push_back<Machine>(&mut arg0.machines, v5);
        let v6 = MachineRegistered{
            machine        : v3,
            operator       : v0,
            slots          : arg4,
            price          : arg5,
            earnings_purse : v4,
        };
        0x2::event::emit_authenticated<MachineRegistered>(v6);
        v3
    }

    public(friend) entry fun retire(arg0: &mut Machines, arg1: u64, arg2: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        assert_machine_operator(arg0, arg1, arg2, arg3, arg4);
        let v0 = 0x2::table_vec::borrow_mut<Machine>(&mut arg0.machines, arg1);
        if (v0.retired) {
            return
        };
        v0.retired = true;
        let v1 = 0x2::table::borrow_mut<address, u64>(&mut arg0.counts, v0.operator);
        if (*v1 > 0) {
            *v1 = *v1 - 1;
        };
        let v2 = MachineRetired{machine: arg1};
        0x2::event::emit_authenticated<MachineRetired>(v2);
    }

    public fun retired(arg0: &Machine) : bool {
        arg0.retired
    }

    public(friend) entry fun set_ban(arg0: &mut Machines, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::ReefRegistry, arg2: u64, arg3: bool, arg4: 0x1::string::String, arg5: &0x2::tx_context::TxContext) {
        assert_version(arg0);
        assert!(0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::is_moderator(arg1, 0x2::tx_context::sender(arg5)), 17);
        assert!(arg2 < 0x2::table_vec::length<Machine>(&arg0.machines), 4);
        assert!(0x1::string::length(&arg4) <= 500, 10);
        let v0 = 0x2::table_vec::borrow_mut<Machine>(&mut arg0.machines, arg2);
        v0.banned = arg3;
        v0.ban_reason = arg4;
        let v1 = MachineBanSet{
            machine : arg2,
            banned  : arg3,
            reason  : arg4,
            by      : 0x2::tx_context::sender(arg5),
        };
        0x2::event::emit_authenticated<MachineBanSet>(v1);
    }

    public fun set_min_version(arg0: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::AdminCap, arg1: &mut Machines, arg2: u64) {
        0x519cfe1b86e646b1221ed5750503129c426095b2d7c69c065b436ef2b18f9f1f::gate::raise(0x2::object::id<Machines>(arg1), &mut arg1.version, arg2);
    }

    public(friend) entry fun set_price_cap(arg0: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::AdminCap, arg1: &mut Machines, arg2: u64) {
        assert_version(arg1);
        arg1.price_cap = arg2;
        let v0 = MachinePriceCapSet{cap: arg2};
        0x2::event::emit<MachinePriceCapSet>(v0);
    }

    public fun slots(arg0: &Machine) : u8 {
        arg0.slots
    }

    public fun tag() : vector<u8> {
        b"reef-machine:v1"
    }

    public(friend) entry fun update(arg0: &mut Machines, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg2: u64, arg3: u8, arg4: u64, arg5: 0x1::string::String, arg6: 0x1::string::String, arg7: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) {
        assert_machine_operator(arg0, arg2, arg7, arg8, arg9);
        let v0 = if (arg4 <= 0x2::table_vec::borrow<Machine>(&arg0.machines, arg2).price) {
            0
        } else {
            arg4
        };
        assert_terms(arg0, arg3, v0, &arg5, &arg6);
        assert_payout(arg1, 0x2::table_vec::borrow<Machine>(&arg0.machines, arg2).operator, arg4);
        let v1 = 0x2::table_vec::borrow_mut<Machine>(&mut arg0.machines, arg2);
        assert!(!v1.retired, 6);
        v1.slots = arg3;
        v1.price = arg4;
        v1.launcher_url = arg5;
        v1.region = arg6;
        let v2 = MachineUpdated{
            machine      : arg2,
            slots        : arg3,
            price        : arg4,
            launcher_url : arg5,
            region       : arg6,
        };
        0x2::event::emit_authenticated<MachineUpdated>(v2);
    }

    // decompiled from Move bytecode v7
}

