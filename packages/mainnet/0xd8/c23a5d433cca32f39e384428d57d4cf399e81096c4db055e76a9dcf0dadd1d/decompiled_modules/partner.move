module 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::partner {
    struct Partners has key {
        id: 0x2::object::UID,
        partners: 0x2::vec_map::VecMap<0x1::string::String, 0x2::object::ID>,
    }

    struct PartnerCap has store, key {
        id: 0x2::object::UID,
        name: 0x1::string::String,
        partner_id: 0x2::object::ID,
    }

    struct Partner has key {
        id: 0x2::object::UID,
        cap_id: 0x2::object::ID,
        name: 0x1::string::String,
        ref_fee_rate: u64,
        start_time: u64,
        end_time: u64,
        balances: 0x2::bag::Bag,
    }

    struct InitPartnerEvent has copy, drop {
        partners_id: 0x2::object::ID,
    }

    struct CreatePartnerEvent has copy, drop {
        recipient: address,
        partner_id: 0x2::object::ID,
        partner_cap_id: 0x2::object::ID,
        ref_fee_rate: u64,
        name: 0x1::string::String,
        start_time: u64,
        end_time: u64,
    }

    struct ReissuePartnerCapEvent has copy, drop {
        partner_id: 0x2::object::ID,
        old_cap_id: 0x2::object::ID,
        new_cap_id: 0x2::object::ID,
        recipient: address,
    }

    struct UpdateRefFeeRateEvent has copy, drop {
        partner_id: 0x2::object::ID,
        old_fee_rate: u64,
        new_fee_rate: u64,
    }

    struct UpdateTimeRangeEvent has copy, drop {
        partner_id: 0x2::object::ID,
        start_time: u64,
        end_time: u64,
    }

    struct ReceiveRefFeeEvent has copy, drop {
        partner_id: 0x2::object::ID,
        amount: u64,
        type_name: 0x1::type_name::TypeName,
    }

    struct ClaimRefFeeEvent has copy, drop {
        partner_id: 0x2::object::ID,
        amount: u64,
        type_name: 0x1::type_name::TypeName,
    }

    public fun is_empty(arg0: &Partners) : bool {
        0x2::vec_map::is_empty<0x1::string::String, 0x2::object::ID>(&arg0.partners)
    }

    public fun balances(arg0: &Partner) : &0x2::bag::Bag {
        &arg0.balances
    }

    public fun claim_ref_fee<T0>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut PartnerCap, arg2: &mut Partner) : 0x2::balance::Balance<T0> {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::checked_package_version(arg0);
        assert!(arg1.partner_id == 0x2::object::id<Partner>(arg2), 938695837296234096);
        assert!(0x2::object::id<PartnerCap>(arg1) == arg2.cap_id, 936032463406320640);
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        assert!(0x2::bag::contains<0x1::type_name::TypeName>(&arg2.balances, v0), 932486326023046346);
        let v1 = 0x2::bag::remove<0x1::type_name::TypeName, 0x2::balance::Balance<T0>>(&mut arg2.balances, v0);
        let v2 = ClaimRefFeeEvent{
            partner_id : 0x2::object::id<Partner>(arg2),
            amount     : 0x2::balance::value<T0>(&v1),
            type_name  : v0,
        };
        0x2::event::emit<ClaimRefFeeEvent>(v2);
        v1
    }

    public fun create_partner(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut Partners, arg2: 0x1::string::String, arg3: u64, arg4: u64, arg5: u64, arg6: address, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        assert!(arg5 > arg4, 934628203496823095);
        assert!(arg4 >= 0x2::clock::timestamp_ms(arg7) / 1000, 936032463406320639);
        assert!(arg5 < 100000000000, 934628203496823095);
        assert!(arg3 < max_ref_fee_rate(), 930926203952059348);
        assert!(!0x1::string::is_empty(&arg2), 923846720603245329);
        assert!(arg6 != @0x0, 936032463406320641);
        assert!(!0x2::vec_map::contains<0x1::string::String, 0x2::object::ID>(&arg1.partners, &arg2), 923846720603245329);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::checked_package_version(arg0);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::check_partner_manager_role(arg0, 0x2::tx_context::sender(arg8));
        let v0 = 0x2::object::new(arg8);
        let v1 = 0x2::object::uid_to_inner(&v0);
        let v2 = PartnerCap{
            id         : 0x2::object::new(arg8),
            name       : arg2,
            partner_id : v1,
        };
        let v3 = Partner{
            id           : v0,
            cap_id       : 0x2::object::id<PartnerCap>(&v2),
            name         : arg2,
            ref_fee_rate : arg3,
            start_time   : arg4,
            end_time     : arg5,
            balances     : 0x2::bag::new(arg8),
        };
        0x2::vec_map::insert<0x1::string::String, 0x2::object::ID>(&mut arg1.partners, arg2, v1);
        0x2::transfer::share_object<Partner>(v3);
        0x2::transfer::transfer<PartnerCap>(v2, arg6);
        let v4 = CreatePartnerEvent{
            recipient      : arg6,
            partner_id     : v1,
            partner_cap_id : 0x2::object::id<PartnerCap>(&v2),
            ref_fee_rate   : arg3,
            name           : arg2,
            start_time     : arg4,
            end_time       : arg5,
        };
        0x2::event::emit<CreatePartnerEvent>(v4);
    }

    public fun current_ref_fee_rate(arg0: &Partner, arg1: u64) : u64 {
        if (arg0.start_time > arg1 || arg0.end_time <= arg1) {
            return 0
        };
        arg0.ref_fee_rate
    }

    public fun destroy_partner_cap(arg0: &Partner, arg1: PartnerCap) {
        assert!(arg1.partner_id == 0x2::object::id<Partner>(arg0), 938695837296234096);
        assert!(0x2::object::id<PartnerCap>(&arg1) != arg0.cap_id, 936032463406320642);
        let PartnerCap {
            id         : v0,
            name       : _,
            partner_id : _,
        } = arg1;
        0x2::object::delete(v0);
    }

    public fun end_time(arg0: &Partner) : u64 {
        arg0.end_time
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = Partners{
            id       : 0x2::object::new(arg0),
            partners : 0x2::vec_map::empty<0x1::string::String, 0x2::object::ID>(),
        };
        0x2::transfer::share_object<Partners>(v0);
        let v1 = InitPartnerEvent{partners_id: 0x2::object::id<Partners>(&v0)};
        0x2::event::emit<InitPartnerEvent>(v1);
    }

    public fun is_partner_cap_valid(arg0: &Partner, arg1: &PartnerCap) : bool {
        arg1.partner_id == 0x2::object::id<Partner>(arg0) && 0x2::object::id<PartnerCap>(arg1) == arg0.cap_id
    }

    public fun max_ref_fee_rate() : u64 {
        80 * 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::protocol_fee_rate_denom() / 100
    }

    public fun name(arg0: &Partner) : 0x1::string::String {
        arg0.name
    }

    public fun partner_id(arg0: &Partners, arg1: &0x1::string::String) : 0x1::option::Option<0x2::object::ID> {
        if (0x2::vec_map::contains<0x1::string::String, 0x2::object::ID>(&arg0.partners, arg1)) {
            0x1::option::some<0x2::object::ID>(*0x2::vec_map::get<0x1::string::String, 0x2::object::ID>(&arg0.partners, arg1))
        } else {
            0x1::option::none<0x2::object::ID>()
        }
    }

    public(friend) fun receive_ref_fee<T0>(arg0: &mut Partner, arg1: 0x2::balance::Balance<T0>) {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        if (0x2::bag::contains<0x1::type_name::TypeName>(&arg0.balances, v0)) {
            0x2::balance::join<T0>(0x2::bag::borrow_mut<0x1::type_name::TypeName, 0x2::balance::Balance<T0>>(&mut arg0.balances, v0), arg1);
        } else {
            0x2::bag::add<0x1::type_name::TypeName, 0x2::balance::Balance<T0>>(&mut arg0.balances, v0, arg1);
        };
        let v1 = ReceiveRefFeeEvent{
            partner_id : 0x2::object::id<Partner>(arg0),
            amount     : 0x2::balance::value<T0>(&arg1),
            type_name  : v0,
        };
        0x2::event::emit<ReceiveRefFeeEvent>(v1);
    }

    public fun ref_fee_rate(arg0: &Partner) : u64 {
        arg0.ref_fee_rate
    }

    public fun reissue_partner_cap(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut Partner, arg2: address, arg3: &mut 0x2::tx_context::TxContext) {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::checked_package_version(arg0);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::check_partner_manager_role(arg0, 0x2::tx_context::sender(arg3));
        assert!(arg2 != @0x0, 936032463406320641);
        let v0 = 0x2::object::id<Partner>(arg1);
        let v1 = PartnerCap{
            id         : 0x2::object::new(arg3),
            name       : arg1.name,
            partner_id : v0,
        };
        let v2 = 0x2::object::id<PartnerCap>(&v1);
        arg1.cap_id = v2;
        0x2::transfer::transfer<PartnerCap>(v1, arg2);
        let v3 = ReissuePartnerCapEvent{
            partner_id : v0,
            old_cap_id : arg1.cap_id,
            new_cap_id : v2,
            recipient  : arg2,
        };
        0x2::event::emit<ReissuePartnerCapEvent>(v3);
    }

    public fun start_time(arg0: &Partner) : u64 {
        arg0.start_time
    }

    public fun update_ref_fee_rate(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut Partner, arg2: u64, arg3: &0x2::tx_context::TxContext) {
        assert!(arg2 < max_ref_fee_rate(), 930926203952059348);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::checked_package_version(arg0);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::check_partner_manager_role(arg0, 0x2::tx_context::sender(arg3));
        let v0 = arg1.ref_fee_rate;
        assert!(arg2 != v0, 930926203952059348);
        arg1.ref_fee_rate = arg2;
        let v1 = UpdateRefFeeRateEvent{
            partner_id   : 0x2::object::id<Partner>(arg1),
            old_fee_rate : v0,
            new_fee_rate : arg2,
        };
        0x2::event::emit<UpdateRefFeeRateEvent>(v1);
    }

    public fun update_time_range(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut Partner, arg2: u64, arg3: u64, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        assert!(arg3 > arg2, 934628203496823095);
        assert!(arg3 > 0x2::clock::timestamp_ms(arg4) / 1000, 934628203496823095);
        assert!(arg3 < 100000000000, 934628203496823095);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::checked_package_version(arg0);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::check_partner_manager_role(arg0, 0x2::tx_context::sender(arg5));
        assert!(arg2 != arg1.start_time || arg3 != arg1.end_time, 934628203496823095);
        arg1.start_time = arg2;
        arg1.end_time = arg3;
        let v0 = UpdateTimeRangeEvent{
            partner_id : 0x2::object::id<Partner>(arg1),
            start_time : arg2,
            end_time   : arg3,
        };
        0x2::event::emit<UpdateTimeRangeEvent>(v0);
    }

    // decompiled from Move bytecode v7
}

