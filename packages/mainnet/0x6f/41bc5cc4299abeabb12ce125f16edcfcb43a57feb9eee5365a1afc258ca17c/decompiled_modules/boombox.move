module 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox {
    struct CollectionState has key {
        id: 0x2::object::UID,
        mint_price: u64,
        mood_chip_price: u64,
        neon_forge_fee: u64,
        record_mixtape_fee: u64,
        mint_open: bool,
        prices_locked: bool,
        unwrap_unlocked: bool,
        cracker_unlocked: bool,
        total_minted: u64,
        next_slot: u64,
        remaining_normal: u64,
        remaining_mythic: u64,
        remaining_one: u64,
        tributes_left: vector<u8>,
        default_validator: address,
        validator_set: bool,
        payout_address: address,
        fees: 0x2::balance::Balance<0x2::sui::SUI>,
        chrome_claimed: 0x2::table::Table<u64, bool>,
        chrome_minted: u64,
        mood_minted: u64,
        neon_minted: u64,
        rare_in_queue: u64,
        queue: 0x2::table::Table<u64, RemintSlot>,
        creator_minted: bool,
        registry_frozen: bool,
        mint_open_epoch: u64,
        wallet_mints: 0x2::table::Table<address, u64>,
        mood_claimed: 0x2::table::Table<u64, bool>,
        version: u64,
    }

    struct MintVoucher has key {
        id: 0x2::object::UID,
        bot: 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot,
    }

    struct VoucherIssued has copy, drop {
        voucher_id: 0x2::object::ID,
        bot_id: 0x2::object::ID,
        slot: u64,
        recipient: address,
    }

    struct VoucherClaimed has copy, drop {
        voucher_id: 0x2::object::ID,
        bot_id: 0x2::object::ID,
        kiosk_id: 0x2::object::ID,
        claimer: address,
    }

    struct MintTicket has key {
        id: 0x2::object::UID,
        slot: u64,
        edition: u8,
        tribute: u8,
        seed: u64,
        stake_mist: u64,
        fee_mist: u64,
        staked_epoch: u64,
        stake: 0x3::staking_pool::StakedSui,
    }

    struct MintTicketIssued has copy, drop {
        ticket_id: 0x2::object::ID,
        slot: u64,
        edition: u8,
        stake_mist: u64,
        fee_mist: u64,
        recipient: address,
    }

    struct MintTicketClaimed has copy, drop {
        ticket_id: 0x2::object::ID,
        bot_id: 0x2::object::ID,
        kiosk_id: 0x2::object::ID,
        claimer: address,
    }

    struct MintPaused has copy, drop {
        dummy_field: bool,
    }

    struct UnwrapFallbackUnlocked has copy, drop {
        mint_open_epoch: u64,
        unlocked_at_epoch: u64,
    }

    struct RemintSlot has drop, store {
        edition: u8,
        tribute: u8,
        u_mist: u64,
        queued_at_ms: u64,
        occupied: bool,
    }

    struct ModulesOverrideKey has copy, drop, store {
        dummy_field: bool,
    }

    struct MythicPoolKey has copy, drop, store {
        dummy_field: bool,
    }

    struct UsedLook has copy, drop, store {
        look: u64,
    }

    struct MorseTaken has copy, drop, store {
        dummy_field: bool,
    }

    struct MatrixSlot has copy, drop, store {
        dummy_field: bool,
    }

    struct ModulesOverrideUpdated has copy, drop {
        unlocked: bool,
    }

    struct EscrowKey has copy, drop, store {
        slot: u64,
    }

    struct Minted has copy, drop {
        bot_id: 0x2::object::ID,
        slot: u64,
        edition: u8,
        stake_mist: u64,
        fee_mist: u64,
    }

    struct Unwrapped has copy, drop {
        slot: u64,
        edition: u8,
        withdrawn_mist: u64,
        fee_mist: u64,
        holder_mist: u64,
    }

    struct Reminted has copy, drop {
        slot: u64,
        edition: u8,
        price_mist: u64,
        stake_mist: u64,
        fee_mist: u64,
    }

    struct ProtocolPolicyKey<phantom T0> has copy, drop, store {
        dummy_field: bool,
    }

    struct ProtocolPolicyCapKey<phantom T0> has copy, drop, store {
        dummy_field: bool,
    }

    struct Compounded has copy, drop {
        slot: u64,
        restaked_mist: u64,
        validator: address,
    }

    struct StakeToppedUp has copy, drop {
        bot_id: 0x2::object::ID,
        added_mist: u64,
        new_staked_principal_mist: u64,
        validator: address,
        epoch: u64,
    }

    entry fun mint(arg0: &mut CollectionState, arg1: &mut 0x3::sui_system::SuiSystemState, arg2: &0x2::random::Random, arg3: 0x2::coin::Coin<0x2::sui::SUI>, arg4: &mut 0x2::tx_context::TxContext) {
        assert_version(arg0);
        assert!(arg0.mint_open, 10);
        assert!(arg0.total_minted < 2222, 12);
        assert!(arg0.registry_frozen, 21);
        bump_wallet_mint(arg0, 0x2::tx_context::sender(arg4));
        let (v0, _, v2) = take_payment(arg0, arg3, arg4);
        let v3 = 0x2::random::new_generator(arg2, arg4);
        let (v4, v5) = pick_edition(arg0, 0x2::random::generate_u64(&mut v3));
        let v6 = arg0.next_slot;
        arg0.next_slot = v6 + 1;
        let v7 = 0x3::sui_system::request_add_stake_non_entry(arg1, v0, arg0.default_validator, arg4);
        let v8 = 0x3::staking_pool::staked_sui_amount(&v7);
        arg0.total_minted = arg0.total_minted + 1;
        if (arg0.total_minted == 2222) {
            arg0.mint_open = false;
            arg0.unwrap_unlocked = true;
            arg0.cracker_unlocked = true;
        };
        let v9 = MintTicket{
            id           : 0x2::object::new(arg4),
            slot         : v6,
            edition      : v4,
            tribute      : v5,
            seed         : 0x2::random::generate_u64(&mut v3),
            stake_mist   : v8,
            fee_mist     : v2,
            staked_epoch : 0x2::tx_context::epoch(arg4),
            stake        : v7,
        };
        let v10 = MintTicketIssued{
            ticket_id  : 0x2::object::id<MintTicket>(&v9),
            slot       : v6,
            edition    : v4,
            stake_mist : v8,
            fee_mist   : v2,
            recipient  : 0x2::tx_context::sender(arg4),
        };
        0x2::event::emit<MintTicketIssued>(v10);
        0x2::transfer::transfer<MintTicket>(v9, 0x2::tx_context::sender(arg4));
    }

    public fun admin_append_repair_layer(arg0: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::admin::AdminCap, arg1: &CollectionState, arg2: &mut 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg3: 0x1::string::String, arg4: 0x1::string::String) {
        assert_repairable(arg1);
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::append_repair(arg2, arg3, arg4);
    }

    public fun admin_begin_repair_layer(arg0: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::admin::AdminCap, arg1: &CollectionState, arg2: &mut 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg3: 0x1::string::String, arg4: 0x1::string::String) {
        assert_repairable(arg1);
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::begin_repair(arg2, arg3, arg4);
    }

    public fun admin_commit_repair_layer(arg0: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::admin::AdminCap, arg1: &CollectionState, arg2: &mut 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg3: 0x1::string::String) {
        assert_repairable(arg1);
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::commit_repair(arg2, arg3);
    }

    public fun admin_refresh_creator_0000_svg(arg0: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::admin::AdminCap, arg1: &CollectionState, arg2: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg3: &mut 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::CreatorBot) {
        assert_repairable(arg1);
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::assert_frozen(arg2);
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::set_creator_svg(arg3, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::layer(arg2, 0x1::string::utf8(b"creator:0000")));
    }

    public entry fun admin_transfer_creator_0000(arg0: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::admin::AdminCap, arg1: 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::CreatorBot, arg2: address) {
        reject_zero(arg2);
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::transfer_creator(arg1, arg2);
    }

    fun assert_repairable(arg0: &CollectionState) {
        assert_version(arg0);
        assert!(!arg0.mint_open, 11);
        assert!(arg0.total_minted == 0 && arg0.mint_open_epoch == 0, 35);
    }

    public(friend) fun assert_version(arg0: &CollectionState) {
        assert!(arg0.version == 3, 34);
    }

    fun build_bot_from_stake(arg0: &mut CollectionState, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg2: u64, arg3: u8, arg4: u8, arg5: u64, arg6: u64, arg7: u64, arg8: 0x3::staking_pool::StakedSui, arg9: &mut 0x2::tx_context::TxContext) : 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot {
        let (v0, v1, v2, v3, v4, v5, v6, v7) = reserve_traits(arg0, arg2, arg3, arg4, arg5);
        let v8 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::mint_bot(arg2, arg3, v0, v1, v2, v3, v4, v5, v6, arg4, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::placeholder_svg(b"BOOMBOX"), arg6, arg7, arg8, arg9);
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::set_egg(&mut v8, v7);
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::set_svg(&mut v8, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::render::assemble_bot(arg1, &v8, 0x2::tx_context::epoch(arg9)));
        v8
    }

    public(friend) fun bump_chrome(arg0: &mut CollectionState, arg1: u64) {
        0x2::table::add<u64, bool>(&mut arg0.chrome_claimed, arg1, true);
        arg0.chrome_minted = arg0.chrome_minted + 1;
    }

    public(friend) fun bump_mood(arg0: &mut CollectionState, arg1: u64) {
        assert!(!0x2::table::contains<u64, bool>(&arg0.mood_claimed, arg1), 33);
        0x2::table::add<u64, bool>(&mut arg0.mood_claimed, arg1, true);
        arg0.mood_minted = arg0.mood_minted + 1;
    }

    public(friend) fun bump_neon(arg0: &mut CollectionState) {
        arg0.neon_minted = arg0.neon_minted + 1;
    }

    fun bump_wallet_mint(arg0: &mut CollectionState, arg1: address) {
        if (0x2::table::contains<address, u64>(&arg0.wallet_mints, arg1)) {
            let v0 = 0x2::table::borrow_mut<address, u64>(&mut arg0.wallet_mints, arg1);
            assert!(*v0 < 3, 32);
            *v0 = *v0 + 1;
        } else {
            0x2::table::add<address, u64>(&mut arg0.wallet_mints, arg1, 1);
        };
    }

    public fun chrome_claimed(arg0: &CollectionState, arg1: u64) : bool {
        0x2::table::contains<u64, bool>(&arg0.chrome_claimed, arg1)
    }

    public fun chrome_minted(arg0: &CollectionState) : u64 {
        arg0.chrome_minted
    }

    public entry fun claim_ticket(arg0: MintTicket, arg1: &mut CollectionState, arg2: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg3: &mut 0x2::kiosk::Kiosk, arg4: &0x2::kiosk::KioskOwnerCap, arg5: &0x2::transfer_policy::TransferPolicy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot>, arg6: &mut 0x2::tx_context::TxContext) {
        assert_version(arg1);
        let MintTicket {
            id           : v0,
            slot         : v1,
            edition      : v2,
            tribute      : v3,
            seed         : v4,
            stake_mist   : v5,
            fee_mist     : v6,
            staked_epoch : v7,
            stake        : v8,
        } = arg0;
        let v9 = v0;
        0x2::object::delete(v9);
        let v10 = build_bot_from_stake(arg1, arg2, v1, v2, v3, v4, v5, v7, v8, arg6);
        let v11 = 0x2::object::id<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot>(&v10);
        let v12 = Minted{
            bot_id     : v11,
            slot       : v1,
            edition    : v2,
            stake_mist : v5,
            fee_mist   : v6,
        };
        0x2::event::emit<Minted>(v12);
        let v13 = MintTicketClaimed{
            ticket_id : 0x2::object::uid_to_inner(&v9),
            bot_id    : v11,
            kiosk_id  : 0x2::object::id<0x2::kiosk::Kiosk>(arg3),
            claimer   : 0x2::tx_context::sender(arg6),
        };
        0x2::event::emit<MintTicketClaimed>(v13);
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::kiosk_ops::lock_item<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot>(arg3, arg4, arg5, v10);
    }

    public entry fun claim_ticket_personal(arg0: MintTicket, arg1: &mut CollectionState, arg2: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg3: &mut 0x2::kiosk::Kiosk, arg4: &0x434b5bd8f6a7b05fede0ff46c6e511d71ea326ed38056e3bcd681d2d7c2a7879::personal_kiosk::PersonalKioskCap, arg5: &0x2::transfer_policy::TransferPolicy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot>, arg6: &mut 0x2::tx_context::TxContext) {
        claim_ticket(arg0, arg1, arg2, arg3, 0x434b5bd8f6a7b05fede0ff46c6e511d71ea326ed38056e3bcd681d2d7c2a7879::personal_kiosk::borrow(arg4), arg5, arg6);
    }

    public entry fun claim_voucher(arg0: MintVoucher, arg1: &mut 0x2::kiosk::Kiosk, arg2: &0x2::kiosk::KioskOwnerCap, arg3: &0x2::transfer_policy::TransferPolicy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot>, arg4: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = unpack_voucher(arg0);
        let v2 = v0;
        let v3 = VoucherClaimed{
            voucher_id : v1,
            bot_id     : 0x2::object::id<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot>(&v2),
            kiosk_id   : 0x2::object::id<0x2::kiosk::Kiosk>(arg1),
            claimer    : 0x2::tx_context::sender(arg4),
        };
        0x2::event::emit<VoucherClaimed>(v3);
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::kiosk_ops::lock_item<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot>(arg1, arg2, arg3, v2);
    }

    public entry fun claim_voucher_personal(arg0: MintVoucher, arg1: &mut 0x2::kiosk::Kiosk, arg2: &0x434b5bd8f6a7b05fede0ff46c6e511d71ea326ed38056e3bcd681d2d7c2a7879::personal_kiosk::PersonalKioskCap, arg3: &0x2::transfer_policy::TransferPolicy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot>, arg4: &mut 0x2::tx_context::TxContext) {
        claim_voucher(arg0, arg1, 0x434b5bd8f6a7b05fede0ff46c6e511d71ea326ed38056e3bcd681d2d7c2a7879::personal_kiosk::borrow(arg2), arg3, arg4);
    }

    fun clear_pause(arg0: &mut CollectionState) : bool {
        let v0 = 0x2::dynamic_field::remove_if_exists<vector<u8>, bool>(&mut arg0.id, b"mint_paused");
        0x1::option::is_some<bool>(&v0)
    }

    entry fun close_mint_and_unlock_unwrap(arg0: &mut CollectionState, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::admin::AdminCap) {
        assert_version(arg0);
        assert!(arg0.prices_locked, 36);
        clear_pause(arg0);
        arg0.mint_open = false;
        arg0.unwrap_unlocked = true;
        arg0.cracker_unlocked = true;
    }

    public entry fun compound_and_stamp(arg0: &CollectionState, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg2: &mut 0x3::sui_system::SuiSystemState, arg3: &mut 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot, arg4: address, arg5: &mut 0x2::tx_context::TxContext) {
        assert_version(arg0);
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::assert_frozen(arg1);
        assert!(0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::has_stake(arg3), 17);
        let v0 = if (arg4 == @0x0) {
            arg0.default_validator
        } else {
            arg4
        };
        let v1 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::principal_mist(arg3);
        let v2 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::compounded_yield_mist(arg3);
        let v3 = v2;
        let (v4, v5) = restake_all(arg2, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::take_stake(arg3), v0, arg5);
        if (v5 > v1) {
            v3 = v2 + v5 - v1;
        };
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::put_stake_preserving_epoch(arg3, v4, v3);
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::refresh_meter(arg3);
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::set_svg(arg3, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::render::assemble_bot(arg1, arg3, 0x2::tx_context::epoch(arg5)));
        let v6 = Compounded{
            slot          : 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::slot(arg3),
            restaked_mist : v5,
            validator     : v0,
        };
        0x2::event::emit<Compounded>(v6);
    }

    public fun cracker_unlocked(arg0: &CollectionState) : bool {
        arg0.cracker_unlocked
    }

    public(friend) fun create_state(arg0: &0x2::package::Publisher, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = b"";
        let v1 = 0;
        while (v1 < 21) {
            0x1::vector::push_back<u8>(&mut v0, (v1 as u8));
            v1 = v1 + 1;
        };
        let v2 = CollectionState{
            id                 : 0x2::object::new(arg1),
            mint_price         : 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::fees::default_mint_price(),
            mood_chip_price    : 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::fees::default_mood_chip_price(),
            neon_forge_fee     : 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::fees::default_neon_forge_fee(),
            record_mixtape_fee : 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::fees::default_record_mixtape_fee(),
            mint_open          : false,
            prices_locked      : false,
            unwrap_unlocked    : false,
            cracker_unlocked   : false,
            total_minted       : 0,
            next_slot          : 1,
            remaining_normal   : 2179,
            remaining_mythic   : 22,
            remaining_one      : 21,
            tributes_left      : v0,
            default_validator  : 0x2::tx_context::sender(arg1),
            validator_set      : false,
            payout_address     : 0x2::tx_context::sender(arg1),
            fees               : 0x2::balance::zero<0x2::sui::SUI>(),
            chrome_claimed     : 0x2::table::new<u64, bool>(arg1),
            chrome_minted      : 0,
            mood_minted        : 0,
            neon_minted        : 0,
            rare_in_queue      : 0,
            queue              : 0x2::table::new<u64, RemintSlot>(arg1),
            creator_minted     : false,
            registry_frozen    : false,
            mint_open_epoch    : 0,
            wallet_mints       : 0x2::table::new<address, u64>(arg1),
            mood_claimed       : 0x2::table::new<u64, bool>(arg1),
            version            : 3,
        };
        share_policy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot>(arg0, arg1);
        share_policy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeCassette>(arg0, arg1);
        share_policy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::NeonMixtape>(arg0, arg1);
        share_policy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::MoodChip>(arg0, arg1);
        share_policy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::FrequencyCracker>(arg0, arg1);
        let v3 = MythicPoolKey{dummy_field: false};
        0x2::dynamic_field::add<MythicPoolKey, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::pools::MythicPool>(&mut v2.id, v3, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::pools::new());
        let v4 = MatrixSlot{dummy_field: false};
        0x2::dynamic_field::add<MatrixSlot, u64>(&mut v2.id, v4, 0);
        let v5 = &mut v2;
        store_protocol_policy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot>(arg0, v5, arg1);
        let v6 = &mut v2;
        store_protocol_policy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ChromeCassette>(arg0, v6, arg1);
        let v7 = &mut v2;
        store_protocol_policy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::NeonMixtape>(arg0, v7, arg1);
        let v8 = &mut v2;
        store_protocol_policy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::MoodChip>(arg0, v8, arg1);
        let v9 = &mut v2;
        store_protocol_policy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::FrequencyCracker>(arg0, v9, arg1);
        0x2::transfer::share_object<CollectionState>(v2);
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::share(0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::create(arg1));
    }

    public(friend) fun credit_fee(arg0: &mut CollectionState, arg1: 0x2::coin::Coin<0x2::sui::SUI>) {
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.fees, 0x2::coin::into_balance<0x2::sui::SUI>(arg1));
    }

    public fun default_validator(arg0: &CollectionState) : address {
        arg0.default_validator
    }

    public fun fee_balance(arg0: &CollectionState) : u64 {
        0x2::balance::value<0x2::sui::SUI>(&arg0.fees)
    }

    fun finish_mint_voucher(arg0: &mut CollectionState, arg1: 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) {
        record_mint(arg0, &arg1, arg2);
        issue_voucher(arg1, arg3);
    }

    fun issue_voucher(arg0: 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = MintVoucher{
            id  : 0x2::object::new(arg1),
            bot : arg0,
        };
        let v1 = VoucherIssued{
            voucher_id : 0x2::object::id<MintVoucher>(&v0),
            bot_id     : 0x2::object::id<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot>(&arg0),
            slot       : 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::slot(&arg0),
            recipient  : 0x2::tx_context::sender(arg1),
        };
        0x2::event::emit<VoucherIssued>(v1);
        0x2::transfer::transfer<MintVoucher>(v0, 0x2::tx_context::sender(arg1));
    }

    fun look_of(arg0: u8, arg1: u8, arg2: u8, arg3: u8, arg4: u8, arg5: u8, arg6: u8) : UsedLook {
        UsedLook{look: (arg0 as u64) << 48 | (arg1 as u64) << 40 | (arg2 as u64) << 32 | (arg3 as u64) << 24 | (arg4 as u64) << 16 | (arg5 as u64) << 8 | (arg6 as u64)}
    }

    entry fun mark_registry_frozen(arg0: &mut CollectionState, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg2: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::admin::AdminCap) {
        assert_version(arg0);
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::assert_frozen(arg1);
        arg0.registry_frozen = true;
    }

    public fun max_bots_per_wallet() : u64 {
        3
    }

    public entry fun migrate_version(arg0: &mut CollectionState, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::admin::AdminCap) {
        assert!(arg0.version < 3, 34);
        arg0.version = 3;
        let v0 = MythicPoolKey{dummy_field: false};
        if (!0x2::dynamic_field::exists_<MythicPoolKey>(&arg0.id, v0)) {
            assert!(arg0.total_minted == 0, 35);
            let v1 = MythicPoolKey{dummy_field: false};
            0x2::dynamic_field::add<MythicPoolKey, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::pools::MythicPool>(&mut arg0.id, v1, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::pools::new());
            let v2 = MatrixSlot{dummy_field: false};
            0x2::dynamic_field::add<MatrixSlot, u64>(&mut arg0.id, v2, 0);
        };
    }

    public(friend) fun mint_admin(arg0: &mut 0x2::tx_context::TxContext) : 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::admin::AdminCap {
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::admin::mint(arg0)
    }

    entry fun mint_creator_0000(arg0: &mut CollectionState, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg2: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::admin::AdminCap, arg3: &mut 0x2::tx_context::TxContext) {
        assert_version(arg0);
        assert!(!arg0.creator_minted, 22);
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::assert_frozen(arg1);
        arg0.creator_minted = true;
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::transfer_creator(0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::mint_creator(0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::render::standalone(arg1, b"creator:0000", b"CREATOR 0000"), arg3), 0x2::tx_context::sender(arg3));
    }

    fun mint_into_slot(arg0: &mut CollectionState, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg2: &mut 0x3::sui_system::SuiSystemState, arg3: 0x2::coin::Coin<0x2::sui::SUI>, arg4: u64, arg5: u8, arg6: u8, arg7: u64, arg8: &mut 0x2::tx_context::TxContext) : 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot {
        let v0 = 0x3::sui_system::request_add_stake_non_entry(arg2, arg3, arg0.default_validator, arg8);
        let v1 = 0x2::tx_context::epoch(arg8);
        build_bot_from_stake(arg0, arg1, arg4, arg5, arg6, arg7, 0x3::staking_pool::staked_sui_amount(&v0), v1, v0, arg8)
    }

    public fun mint_open(arg0: &CollectionState) : bool {
        arg0.mint_open
    }

    public fun mint_open_epoch(arg0: &CollectionState) : u64 {
        arg0.mint_open_epoch
    }

    public fun mint_price(arg0: &CollectionState) : u64 {
        arg0.mint_price
    }

    public fun modules_unlocked_override(arg0: &CollectionState) : bool {
        let v0 = ModulesOverrideKey{dummy_field: false};
        if (0x2::dynamic_field::exists_<ModulesOverrideKey>(&arg0.id, v0)) {
            let v2 = ModulesOverrideKey{dummy_field: false};
            *0x2::dynamic_field::borrow<ModulesOverrideKey, bool>(&arg0.id, v2)
        } else {
            false
        }
    }

    public fun mood_chip_price(arg0: &CollectionState) : u64 {
        arg0.mood_chip_price
    }

    public fun mood_claimed(arg0: &CollectionState, arg1: u64) : bool {
        0x2::table::contains<u64, bool>(&arg0.mood_claimed, arg1)
    }

    public fun mood_minted(arg0: &CollectionState) : u64 {
        arg0.mood_minted
    }

    fun mythic_pool_mut(arg0: &mut CollectionState) : &mut 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::pools::MythicPool {
        let v0 = MythicPoolKey{dummy_field: false};
        0x2::dynamic_field::borrow_mut<MythicPoolKey, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::pools::MythicPool>(&mut arg0.id, v0)
    }

    public fun neon_forge_fee(arg0: &CollectionState) : u64 {
        arg0.neon_forge_fee
    }

    public fun neon_minted(arg0: &CollectionState) : u64 {
        arg0.neon_minted
    }

    entry fun open_mint(arg0: &mut CollectionState, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg2: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::admin::AdminCap, arg3: &0x2::tx_context::TxContext) {
        assert_version(arg0);
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::assert_frozen(arg1);
        assert!(arg0.registry_frozen, 21);
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::assert_v3_layers(arg1);
        assert!(arg0.validator_set, 28);
        assert!((clear_pause(arg0) || !arg0.unwrap_unlocked) && arg0.total_minted < 2222, 29);
        assert!(0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::fees::stake_portion(arg0.mint_price) >= 1000000000, 27);
        arg0.mint_open = true;
        arg0.prices_locked = true;
        if (arg0.mint_open_epoch == 0) {
            arg0.mint_open_epoch = 0x2::tx_context::epoch(arg3);
        };
    }

    public fun package_version(arg0: &CollectionState) : u64 {
        arg0.version
    }

    entry fun pause_mint(arg0: &mut CollectionState, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::admin::AdminCap) {
        assert_version(arg0);
        assert!(arg0.mint_open, 10);
        arg0.mint_open = false;
        0x2::dynamic_field::add<vector<u8>, bool>(&mut arg0.id, b"mint_paused", true);
        let v0 = MintPaused{dummy_field: false};
        0x2::event::emit<MintPaused>(v0);
    }

    public fun payout_address(arg0: &CollectionState) : address {
        arg0.payout_address
    }

    fun payout_holder(arg0: 0x2::coin::Coin<0x2::sui::SUI>, arg1: &0x2::tx_context::TxContext) {
        if (0x2::coin::value<0x2::sui::SUI>(&arg0) == 0) {
            0x2::coin::destroy_zero<0x2::sui::SUI>(arg0);
        } else {
            0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(arg0, 0x2::tx_context::sender(arg1));
        };
    }

    fun pick_edition(arg0: &mut CollectionState, arg1: u64) : (u8, u8) {
        let v0 = arg0.remaining_normal + arg0.remaining_mythic + arg0.remaining_one;
        assert!(v0 > 0, 12);
        let v1 = arg1 % v0;
        if (v1 < arg0.remaining_normal) {
            arg0.remaining_normal = arg0.remaining_normal - 1;
            (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::edition_normal(), 255)
        } else if (v1 < arg0.remaining_normal + arg0.remaining_mythic) {
            arg0.remaining_mythic = arg0.remaining_mythic - 1;
            (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::edition_mythic(), 255)
        } else {
            let v4 = arg0.remaining_one;
            let v5 = (arg1 >> 8) % v4;
            0x1::vector::swap<u8>(&mut arg0.tributes_left, v5, v4 - 1);
            arg0.remaining_one = v4 - 1;
            (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::edition_one(), *0x1::vector::borrow<u8>(&arg0.tributes_left, v5))
        }
    }

    public fun prices_locked(arg0: &CollectionState) : bool {
        arg0.prices_locked
    }

    public(friend) fun protocol_policy<T0: store + key>(arg0: &CollectionState) : &0x2::transfer_policy::TransferPolicy<T0> {
        let v0 = ProtocolPolicyKey<T0>{dummy_field: false};
        0x2::dynamic_object_field::borrow<ProtocolPolicyKey<T0>, 0x2::transfer_policy::TransferPolicy<T0>>(&arg0.id, v0)
    }

    public fun queue_price(arg0: &CollectionState, arg1: u64, arg2: u64) : u64 {
        assert!(0x2::table::contains<u64, RemintSlot>(&arg0.queue, arg1), 19);
        let v0 = 0x2::table::borrow<u64, RemintSlot>(&arg0.queue, arg1);
        assert!(v0.occupied, 19);
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::fees::dutch_price_with_floor(v0.u_mist, arg0.mint_price, v0.edition, v0.queued_at_ms, arg2)
    }

    public fun rare_in_queue(arg0: &CollectionState) : u64 {
        arg0.rare_in_queue
    }

    fun record_mint(arg0: &mut CollectionState, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot, arg2: u64) {
        let v0 = Minted{
            bot_id     : 0x2::object::id<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot>(arg1),
            slot       : 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::slot(arg1),
            edition    : 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::edition(arg1),
            stake_mist : 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::principal_mist(arg1),
            fee_mist   : arg2,
        };
        0x2::event::emit<Minted>(v0);
        arg0.total_minted = arg0.total_minted + 1;
        if (arg0.total_minted == 2222) {
            arg0.mint_open = false;
            arg0.unwrap_unlocked = true;
            arg0.cracker_unlocked = true;
        };
    }

    public fun record_mixtape_fee(arg0: &CollectionState) : u64 {
        arg0.record_mixtape_fee
    }

    public fun refresh_creator(arg0: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg1: &mut 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::CreatorBot) {
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::set_creator_svg(arg1, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::render::standalone(arg0, b"creator:0000", b"CREATOR 0000"));
    }

    public fun refresh_svg(arg0: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg1: &mut 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot, arg2: &0x2::tx_context::TxContext) {
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::refresh_meter(arg1);
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::set_svg(arg1, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::render::assemble_bot(arg0, arg1, 0x2::tx_context::epoch(arg2)));
    }

    fun reject_zero(arg0: address) {
        assert!(arg0 != @0x0, 15);
    }

    fun release_traits(arg0: &mut CollectionState, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot) {
        if (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::edition(arg1) == 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::edition_mythic()) {
            let v0 = mythic_pool_mut(arg0);
            let v1 = 0x1::vector::empty<u8>();
            let v2 = &mut v1;
            0x1::vector::push_back<u8>(v2, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::bg(arg1));
            0x1::vector::push_back<u8>(v2, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::body(arg1));
            0x1::vector::push_back<u8>(v2, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::head(arg1));
            0x1::vector::push_back<u8>(v2, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::eyes(arg1));
            0x1::vector::push_back<u8>(v2, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::rig(arg1));
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::pools::put_back(v0, v1);
        } else {
            0x2::dynamic_field::remove_if_exists<UsedLook, bool>(&mut arg0.id, look_of(0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::bg(arg1), 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::body(arg1), 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::head(arg1), 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::eyes(arg1), 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::rig(arg1), 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::crt(arg1), 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::ticker(arg1)));
        };
        if (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::egg(arg1) == 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::egg_morse()) {
            let v3 = MorseTaken{dummy_field: false};
            0x2::dynamic_field::remove<MorseTaken, bool>(&mut arg0.id, v3);
        };
    }

    entry fun remint_from_queue(arg0: &mut CollectionState, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg2: &mut 0x3::sui_system::SuiSystemState, arg3: &0x2::random::Random, arg4: 0x2::coin::Coin<0x2::sui::SUI>, arg5: u64, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        assert_version(arg0);
        assert!(arg0.unwrap_unlocked, 16);
        assert!(arg5 >= 1 && arg5 <= 2222, 18);
        assert!(0x2::table::contains<u64, RemintSlot>(&arg0.queue, arg5), 19);
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::assert_frozen(arg1);
        let v0 = 0x2::random::new_generator(arg3, arg7);
        remint_inner(arg0, arg1, arg2, arg4, arg5, 0x2::random::generate_u64(&mut v0), arg6, arg7);
    }

    fun remint_inner(arg0: &mut CollectionState, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg2: &mut 0x3::sui_system::SuiSystemState, arg3: 0x2::coin::Coin<0x2::sui::SUI>, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::table::borrow<u64, RemintSlot>(&arg0.queue, arg4);
        assert!(v0.occupied, 19);
        let v1 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::fees::dutch_price_with_floor(v0.u_mist, arg0.mint_price, v0.edition, v0.queued_at_ms, 0x2::clock::timestamp_ms(arg6));
        let v2 = 0x2::coin::value<0x2::sui::SUI>(&arg3);
        assert!(v2 >= v1, 14);
        if (v2 > v1) {
            0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::split<0x2::sui::SUI>(&mut arg3, v2 - v1, arg7), 0x2::tx_context::sender(arg7));
        };
        let v3 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::fees::stake_portion(v1);
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.fees, 0x2::coin::into_balance<0x2::sui::SUI>(arg3));
        let v4 = 0x3::sui_system::request_add_stake_non_entry(arg2, 0x2::coin::split<0x2::sui::SUI>(&mut arg3, v3, arg7), arg0.default_validator, arg7);
        let v5 = 0x2::table::borrow_mut<u64, RemintSlot>(&mut arg0.queue, arg4);
        let v6 = v5.edition;
        let v7 = v5.tribute;
        v5.occupied = false;
        if (v6 != 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::edition_normal()) {
            arg0.rare_in_queue = arg0.rare_in_queue - 1;
        };
        if (v6 == 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::edition_one()) {
            let v8 = EscrowKey{slot: arg4};
            let v9 = 0x2::dynamic_object_field::remove<EscrowKey, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot>(&mut arg0.id, v8);
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::put_stake(&mut v9, v4, 0x2::tx_context::epoch(arg7));
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::set_svg(&mut v9, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::render::assemble_bot(arg1, &v9, 0x2::tx_context::epoch(arg7)));
            issue_voucher(v9, arg7);
        } else {
            let (v10, v11, v12, v13, v14, v15, v16, v17) = reserve_traits(arg0, arg4, v6, v7, arg5);
            let v18 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::mint_bot(arg4, v6, v10, v11, v12, v13, v14, v15, v16, v7, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::placeholder_svg(b"BOOMBOX"), v3, 0x2::tx_context::epoch(arg7), v4, arg7);
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::set_egg(&mut v18, v17);
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::set_svg(&mut v18, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::render::assemble_bot(arg1, &v18, 0x2::tx_context::epoch(arg7)));
            issue_voucher(v18, arg7);
        };
        let v19 = Reminted{
            slot       : arg4,
            edition    : v6,
            price_mist : v1,
            stake_mist : v3,
            fee_mist   : 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::fees::creator_portion(v1),
        };
        0x2::event::emit<Reminted>(v19);
    }

    fun reserve_traits(arg0: &mut CollectionState, arg1: u64, arg2: u8, arg3: u8, arg4: u64) : (u8, u8, u8, u8, u8, u8, u8, u8) {
        let (v0, v1, v2, v3, v4, v5, v6) = roll_traits(arg0, arg2, arg3, arg4);
        let v7 = v6;
        let v8 = v5;
        let v9 = v4;
        let v10 = v3;
        let v11 = v2;
        let v12 = v1;
        let v13 = v0;
        let v14 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::egg_none();
        if (arg2 == 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::edition_normal()) {
            let v15 = MatrixSlot{dummy_field: false};
            let v16 = *0x2::dynamic_field::borrow<MatrixSlot, u64>(&arg0.id, v15);
            let v17 = v16 == arg1;
            if (v17) {
                v13 = 8;
            };
            let v18 = look_of(v13, v1, v2, v3, v4, v5, v6);
            let v19 = v18;
            let v20 = 0x2::dynamic_field::exists_<UsedLook>(&arg0.id, v18);
            let v21 = 1;
            while (v20 && v21 < 10) {
                let (v22, v23, v24, v25, v26, v27, v28) = roll_traits(arg0, arg2, arg3, arg4 ^ v21);
                v7 = v28;
                v8 = v27;
                v9 = v26;
                v10 = v25;
                v11 = v24;
                v12 = v23;
                v13 = v22;
                if (v17) {
                    v13 = 8;
                };
                let v29 = look_of(v13, v23, v24, v25, v26, v27, v28);
                v19 = v29;
                v20 = 0x2::dynamic_field::exists_<UsedLook>(&arg0.id, v29);
                v21 = v21 + 1;
            };
            if (!v20) {
                0x2::dynamic_field::add<UsedLook, bool>(&mut arg0.id, v19, true);
            };
            if (v17) {
                v14 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::egg_matrix();
            } else if (v13 == 8 && v16 == 0) {
                let v30 = MatrixSlot{dummy_field: false};
                *0x2::dynamic_field::borrow_mut<MatrixSlot, u64>(&mut arg0.id, v30) = arg1;
                v14 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::egg_matrix();
            };
        } else {
            let v31 = if (arg2 == 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::edition_mythic()) {
                if (v1 == 1) {
                    let v32 = MorseTaken{dummy_field: false};
                    !0x2::dynamic_field::exists_<MorseTaken>(&arg0.id, v32)
                } else {
                    false
                }
            } else {
                false
            };
            if (v31) {
                let v33 = MorseTaken{dummy_field: false};
                0x2::dynamic_field::add<MorseTaken, bool>(&mut arg0.id, v33, true);
                v14 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::egg_morse();
            };
        };
        (v13, v12, v11, v10, v9, v8, v7, v14)
    }

    fun restake_all(arg0: &mut 0x3::sui_system::SuiSystemState, arg1: 0x3::staking_pool::StakedSui, arg2: address, arg3: &mut 0x2::tx_context::TxContext) : (0x3::staking_pool::StakedSui, u64) {
        let v0 = 0x3::sui_system::request_withdraw_stake_non_entry(arg0, arg1, arg3);
        (0x3::sui_system::request_add_stake_non_entry(arg0, 0x2::coin::from_balance<0x2::sui::SUI>(v0, arg3), arg2, arg3), 0x2::balance::value<0x2::sui::SUI>(&v0))
    }

    fun roll_traits(arg0: &mut CollectionState, arg1: u8, arg2: u8, arg3: u64) : (u8, u8, u8, u8, u8, u8, u8) {
        let v0 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::trait_tables::normal_weights();
        let v1 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::trait_tables::normal_totals();
        let v2 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::pools::random_words(arg3);
        let v3 = if (arg1 == 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::edition_one()) {
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::trait_tables::one_of_one(arg2)
        } else if (arg1 == 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::edition_mythic()) {
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::pools::draw(mythic_pool_mut(arg0), arg3)
        } else {
            let v4 = b"";
            let v5 = 0;
            while (v5 < 5) {
                0x1::vector::push_back<u8>(&mut v4, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::pools::pick(0x1::vector::borrow<vector<u64>>(&v0, v5), *0x1::vector::borrow<u64>(&v1, v5), *0x1::vector::borrow<u64>(&v2, v5)));
                v5 = v5 + 1;
            };
            v4
        };
        let v6 = v3;
        let v7 = *0x1::vector::borrow<u8>(&v6, 1);
        let v8 = *0x1::vector::borrow<u8>(&v6, 4);
        let v9 = arg1 == 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::edition_one();
        let v10 = if (v9 || !0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::render::is_crt_body(v7)) {
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::render::crt_none()
        } else if (arg1 == 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::edition_mythic()) {
            0
        } else {
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::pools::pick(0x1::vector::borrow<vector<u64>>(&v0, 5), *0x1::vector::borrow<u64>(&v1, 5), *0x1::vector::borrow<u64>(&v2, 5))
        };
        let v11 = if (v9 || 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::render::ticker_blocked_rig(v8)) {
            0
        } else {
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::pools::pick(0x1::vector::borrow<vector<u64>>(&v0, 6), *0x1::vector::borrow<u64>(&v1, 6), *0x1::vector::borrow<u64>(&v2, 6))
        };
        (*0x1::vector::borrow<u8>(&v6, 0), v7, *0x1::vector::borrow<u8>(&v6, 2), *0x1::vector::borrow<u8>(&v6, 3), v8, v10, v11)
    }

    entry fun set_default_validator(arg0: &mut CollectionState, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::admin::AdminCap, arg2: address) {
        assert_version(arg0);
        reject_zero(arg2);
        arg0.default_validator = arg2;
        arg0.validator_set = true;
    }

    entry fun set_mint_price(arg0: &mut CollectionState, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::admin::AdminCap, arg2: u64) {
        assert_version(arg0);
        assert!(!arg0.prices_locked && !arg0.mint_open, 13);
        assert!(0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::fees::stake_portion(arg2) >= 1000000000, 27);
        arg0.mint_price = arg2;
    }

    entry fun set_mood_chip_price(arg0: &mut CollectionState, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::admin::AdminCap, arg2: u64) {
        assert_version(arg0);
        assert!(!arg0.prices_locked && !arg0.mint_open, 13);
        arg0.mood_chip_price = arg2;
    }

    entry fun set_neon_forge_fee(arg0: &mut CollectionState, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::admin::AdminCap, arg2: u64) {
        assert_version(arg0);
        assert!(!arg0.prices_locked && !arg0.mint_open, 13);
        arg0.neon_forge_fee = arg2;
    }

    entry fun set_payout_address(arg0: &mut CollectionState, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::admin::AdminCap, arg2: address) {
        assert_version(arg0);
        reject_zero(arg2);
        arg0.payout_address = arg2;
    }

    entry fun set_record_mixtape_fee(arg0: &mut CollectionState, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::admin::AdminCap, arg2: u64) {
        assert_version(arg0);
        assert!(!arg0.prices_locked && !arg0.mint_open, 13);
        arg0.record_mixtape_fee = arg2;
    }

    fun share_policy<T0: store + key>(arg0: &0x2::package::Publisher, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::transfer_policy::new<T0>(arg0, arg1);
        let v2 = v1;
        let v3 = v0;
        0x434b5bd8f6a7b05fede0ff46c6e511d71ea326ed38056e3bcd681d2d7c2a7879::kiosk_lock_rule::add<T0>(&mut v3, &v2);
        0x434b5bd8f6a7b05fede0ff46c6e511d71ea326ed38056e3bcd681d2d7c2a7879::personal_kiosk_rule::add<T0>(&mut v3, &v2);
        0x434b5bd8f6a7b05fede0ff46c6e511d71ea326ed38056e3bcd681d2d7c2a7879::royalty_rule::add<T0>(&mut v3, &v2, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::fees::royalty_bps(), 0);
        0x2::transfer::public_share_object<0x2::transfer_policy::TransferPolicy<T0>>(v3);
        0x2::transfer::public_transfer<0x2::transfer_policy::TransferPolicyCap<T0>>(v2, 0x2::tx_context::sender(arg1));
    }

    public(friend) fun state_id_mut(arg0: &mut CollectionState) : &mut 0x2::object::UID {
        &mut arg0.id
    }

    fun store_protocol_policy<T0: store + key>(arg0: &0x2::package::Publisher, arg1: &mut CollectionState, arg2: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x2::transfer_policy::new<T0>(arg0, arg2);
        let v2 = ProtocolPolicyKey<T0>{dummy_field: false};
        0x2::dynamic_object_field::add<ProtocolPolicyKey<T0>, 0x2::transfer_policy::TransferPolicy<T0>>(&mut arg1.id, v2, v0);
        let v3 = ProtocolPolicyCapKey<T0>{dummy_field: false};
        0x2::dynamic_object_field::add<ProtocolPolicyCapKey<T0>, 0x2::transfer_policy::TransferPolicyCap<T0>>(&mut arg1.id, v3, v1);
    }

    public fun supply() : u64 {
        2222
    }

    public(friend) fun take_fee_payment(arg0: &mut CollectionState, arg1: 0x2::coin::Coin<0x2::sui::SUI>, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0x2::sui::SUI> {
        let v0 = 0x2::coin::value<0x2::sui::SUI>(&arg1);
        assert!(v0 >= arg2, 14);
        if (v0 > arg2) {
            0x2::balance::join<0x2::sui::SUI>(&mut arg0.fees, 0x2::coin::into_balance<0x2::sui::SUI>(arg1));
            0x2::coin::split<0x2::sui::SUI>(&mut arg1, v0 - arg2, arg3)
        } else {
            0x2::balance::join<0x2::sui::SUI>(&mut arg0.fees, 0x2::coin::into_balance<0x2::sui::SUI>(arg1));
            0x2::coin::zero<0x2::sui::SUI>(arg3)
        }
    }

    fun take_payment(arg0: &mut CollectionState, arg1: 0x2::coin::Coin<0x2::sui::SUI>, arg2: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<0x2::sui::SUI>, u64, u64) {
        let v0 = arg0.mint_price;
        let v1 = 0x2::coin::value<0x2::sui::SUI>(&arg1);
        assert!(v1 >= v0, 14);
        if (v1 > v0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::split<0x2::sui::SUI>(&mut arg1, v1 - v0, arg2), 0x2::tx_context::sender(arg2));
        };
        let v2 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::fees::stake_portion(v0);
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.fees, 0x2::coin::into_balance<0x2::sui::SUI>(arg1));
        (0x2::coin::split<0x2::sui::SUI>(&mut arg1, v2, arg2), v2, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::fees::creator_portion(v0))
    }

    public entry fun top_up_creator_stake(arg0: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::CreatorBot, arg1: 0x2::coin::Coin<0x2::sui::SUI>) {
        abort 26
    }

    public entry fun top_up_stake(arg0: &CollectionState, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg2: &mut 0x3::sui_system::SuiSystemState, arg3: &mut 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot, arg4: 0x2::coin::Coin<0x2::sui::SUI>, arg5: address, arg6: &mut 0x2::tx_context::TxContext) {
        assert_version(arg0);
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::assert_frozen(arg1);
        let v0 = 0x2::coin::value<0x2::sui::SUI>(&arg4);
        assert!(v0 >= 1000000000, 25);
        assert!(0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::has_stake(arg3), 17);
        let v1 = if (arg5 == @0x0) {
            arg0.default_validator
        } else {
            arg5
        };
        let v2 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::principal_mist(arg3);
        let v3 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::compounded_yield_mist(arg3);
        let v4 = v3;
        let v5 = 0x3::sui_system::request_withdraw_stake_non_entry(arg2, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::take_stake(arg3), arg6);
        let v6 = 0x2::balance::value<0x2::sui::SUI>(&v5);
        if (v6 > v2) {
            v4 = v3 + v6 - v2;
        };
        let v7 = 0x2::coin::from_balance<0x2::sui::SUI>(v5, arg6);
        0x2::coin::join<0x2::sui::SUI>(&mut v7, arg4);
        let v8 = 0x3::sui_system::request_add_stake_non_entry(arg2, v7, v1, arg6);
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::put_stake_preserving_epoch(arg3, v8, v4);
        refresh_svg(arg1, arg3, arg6);
        let v9 = StakeToppedUp{
            bot_id                    : 0x2::object::id<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot>(arg3),
            added_mist                : v0,
            new_staked_principal_mist : 0x3::staking_pool::staked_sui_amount(&v8),
            validator                 : v1,
            epoch                     : 0x2::tx_context::epoch(arg6),
        };
        0x2::event::emit<StakeToppedUp>(v9);
    }

    public fun total_minted(arg0: &CollectionState) : u64 {
        arg0.total_minted
    }

    entry fun unlock_cracker_early(arg0: &mut CollectionState, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::admin::AdminCap) {
        assert_version(arg0);
        arg0.cracker_unlocked = true;
    }

    public entry fun unlock_unwrap_expired(arg0: &mut CollectionState, arg1: &0x2::tx_context::TxContext) {
        assert_version(arg0);
        assert!(arg0.mint_open_epoch > 0 && 0x2::tx_context::epoch(arg1) >= arg0.mint_open_epoch + 365, 30);
        arg0.unwrap_unlocked = true;
        arg0.cracker_unlocked = true;
        let v0 = UnwrapFallbackUnlocked{
            mint_open_epoch   : arg0.mint_open_epoch,
            unlocked_at_epoch : 0x2::tx_context::epoch(arg1),
        };
        0x2::event::emit<UnwrapFallbackUnlocked>(v0);
    }

    fun unpack_voucher(arg0: MintVoucher) : (0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot, 0x2::object::ID) {
        let MintVoucher {
            id  : v0,
            bot : v1,
        } = arg0;
        let v2 = v0;
        0x2::object::delete(v2);
        (v1, 0x2::object::uid_to_inner(&v2))
    }

    public entry fun unwrap_bot(arg0: &mut CollectionState, arg1: &mut 0x3::sui_system::SuiSystemState, arg2: 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        assert_version(arg0);
        unwrap_inner(arg0, arg1, arg2, arg3, arg4);
    }

    public fun unwrap_fallback_epoch(arg0: &CollectionState) : u64 {
        if (arg0.mint_open_epoch == 0) {
            0
        } else {
            arg0.mint_open_epoch + 365
        }
    }

    public fun unwrap_fallback_epochs() : u64 {
        365
    }

    public entry fun unwrap_from_kiosk(arg0: &mut CollectionState, arg1: &mut 0x3::sui_system::SuiSystemState, arg2: &mut 0x2::kiosk::Kiosk, arg3: &0x2::kiosk::KioskOwnerCap, arg4: 0x2::object::ID, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        assert_version(arg0);
        let v0 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::kiosk_ops::take_item<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot>(arg2, arg3, arg4, protocol_policy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot>(arg0), arg6);
        unwrap_inner(arg0, arg1, v0, arg5, arg6);
    }

    fun unwrap_inner(arg0: &mut CollectionState, arg1: &mut 0x3::sui_system::SuiSystemState, arg2: 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.unwrap_unlocked, 16);
        assert!(0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::equipped_module(&arg2) == 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::module_none(), 23);
        assert!(!0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::has_any_module(&arg2), 23);
        assert!(0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::has_stake(&arg2), 17);
        let v0 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::slot(&arg2);
        let v1 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::edition(&arg2);
        let v2 = 0x3::sui_system::request_withdraw_stake_non_entry(arg1, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::take_stake(&mut arg2), arg4);
        let v3 = 0x2::balance::value<0x2::sui::SUI>(&v2);
        let (v4, v5) = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::fees::unwrap_split(v3, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::staked_epoch(&arg2), 0x2::tx_context::epoch(arg4));
        let v6 = 0x2::coin::from_balance<0x2::sui::SUI>(v2, arg4);
        if (v4 > 0) {
            0x2::balance::join<0x2::sui::SUI>(&mut arg0.fees, 0x2::coin::into_balance<0x2::sui::SUI>(0x2::coin::split<0x2::sui::SUI>(&mut v6, v4, arg4)));
        };
        payout_holder(v6, arg4);
        let v7 = RemintSlot{
            edition      : v1,
            tribute      : 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::tribute(&arg2),
            u_mist       : v3,
            queued_at_ms : 0x2::clock::timestamp_ms(arg3),
            occupied     : true,
        };
        if (0x2::table::contains<u64, RemintSlot>(&arg0.queue, v0)) {
            *0x2::table::borrow_mut<u64, RemintSlot>(&mut arg0.queue, v0) = v7;
        } else {
            0x2::table::add<u64, RemintSlot>(&mut arg0.queue, v0, v7);
        };
        if (v1 != 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::edition_normal()) {
            arg0.rare_in_queue = arg0.rare_in_queue + 1;
        };
        if (v1 == 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::edition_one()) {
            let v8 = EscrowKey{slot: v0};
            0x2::dynamic_object_field::add<EscrowKey, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot>(&mut arg0.id, v8, arg2);
        } else {
            release_traits(arg0, &arg2);
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::destroy_bot(arg2);
        };
        let v9 = Unwrapped{
            slot           : v0,
            edition        : v1,
            withdrawn_mist : v3,
            fee_mist       : v4,
            holder_mist    : v5,
        };
        0x2::event::emit<Unwrapped>(v9);
    }

    public fun unwrap_unlocked(arg0: &CollectionState) : bool {
        arg0.unwrap_unlocked
    }

    public fun validator_set(arg0: &CollectionState) : bool {
        arg0.validator_set
    }

    public fun wallet_mints(arg0: &CollectionState, arg1: address) : u64 {
        if (0x2::table::contains<address, u64>(&arg0.wallet_mints, arg1)) {
            *0x2::table::borrow<address, u64>(&arg0.wallet_mints, arg1)
        } else {
            0
        }
    }

    entry fun withdraw_fees(arg0: &mut CollectionState, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::admin::AdminCap, arg2: &mut 0x2::tx_context::TxContext) {
        assert_version(arg0);
        let v0 = 0x2::balance::value<0x2::sui::SUI>(&arg0.fees);
        if (v0 == 0) {
            return
        };
        0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg0.fees, v0), arg2), arg0.payout_address);
    }

    entry fun withdraw_fees_to(arg0: &mut CollectionState, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::admin::AdminCap, arg2: address, arg3: &mut 0x2::tx_context::TxContext) {
        assert_version(arg0);
        reject_zero(arg2);
        let v0 = 0x2::balance::value<0x2::sui::SUI>(&arg0.fees);
        if (v0 == 0) {
            return
        };
        0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg0.fees, v0), arg3), arg2);
    }

    // decompiled from Move bytecode v7
}

