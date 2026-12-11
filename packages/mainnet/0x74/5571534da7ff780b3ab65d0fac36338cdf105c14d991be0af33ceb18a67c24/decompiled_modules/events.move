module 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events {
    struct Event<T0: copy + drop> has copy, drop {
        pos0: T0,
    }

    struct CreateRegistryEventV1 has copy, drop {
        registry_id: 0x2::object::ID,
        exchange_id: 0x2::object::ID,
        config_id: 0x2::object::ID,
    }

    struct CreateGridEventV1 has copy, drop {
        registry_id: 0x2::object::ID,
        grid_id: 0x2::object::ID,
        feed_id: u32,
        slot_ms: u64,
        step_wad: u128,
    }

    struct RequestBetEventV1 has copy, drop {
        request_id: 0x2::object::ID,
        grid_id: 0x2::object::ID,
        account_id: 0x2::object::ID,
        owner: address,
        requester: address,
        via_delegate: bool,
        slot_start_ms: u64,
        band: u64,
        band_lo_wad: u128,
        band_hi_wad: u128,
        stake: u64,
        requested_ms: u64,
        accept_by_ms: u64,
        geometry_version: u64,
        policy_version: u64,
    }

    struct AcceptBetEventV1 has copy, drop {
        request_id: 0x2::object::ID,
        bet_id: u64,
        book_id: 0x2::object::ID,
        grid_id: 0x2::object::ID,
        account_id: 0x2::object::ID,
        owner: address,
        slot_start_ms: u64,
        band: u64,
        dir: u8,
        stake: u64,
        mult_bps: u64,
        sheet_mult_bps: u64,
        clamped: bool,
        payout: u64,
        net: u64,
        p_fill_ppm: u64,
        edge_ppm: u64,
        pricer_version: u64,
        sheet_epoch_ms: u64,
        t_fill_ms: u64,
        fill_price_wad: u128,
        tracked_part: u64,
        breaker_level: u8,
        b_tap: u64,
    }

    struct RefundRequestEventV1 has copy, drop {
        request_id: 0x2::object::ID,
        grid_id: 0x2::object::ID,
        account_id: 0x2::object::ID,
        stake: u64,
        reason: u8,
    }

    struct TouchCellEventV1 has copy, drop {
        book_id: 0x2::object::ID,
        grid_id: 0x2::object::ID,
        slot_start_ms: u64,
        band: u64,
        via: u8,
    }

    struct SealSlotEventV1 has copy, drop {
        book_id: 0x2::object::ID,
        grid_id: 0x2::object::ID,
        slot_start_ms: u64,
        hi_wad: u128,
        lo_wad: u128,
        hi_ts_ms: u64,
        lo_ts_ms: u64,
        n_updates: u64,
        archive_root: vector<u8>,
        sparse: bool,
        by_watcher: bool,
        reseal: bool,
        late: bool,
    }

    struct AttestSlotEventV1 has copy, drop {
        book_id: 0x2::object::ID,
        grid_id: 0x2::object::ID,
        slot_start_ms: u64,
        attester: address,
        seen_ticks: u64,
        by_guardian: bool,
    }

    struct DisputeSealEventV1 has copy, drop {
        book_id: 0x2::object::ID,
        grid_id: 0x2::object::ID,
        slot_start_ms: u64,
        old_hi_wad: u128,
        old_lo_wad: u128,
        new_hi_wad: u128,
        new_lo_wad: u128,
    }

    struct SettleBetEventV1 has copy, drop {
        book_id: 0x2::object::ID,
        grid_id: 0x2::object::ID,
        bet_id: u64,
        account_id: 0x2::object::ID,
        owner: address,
        outcome: u8,
        stake: u64,
        payout: u64,
        net: u64,
        edge: u64,
        reason: u8,
    }

    struct ExpireSlotEventV1 has copy, drop {
        book_id: 0x2::object::ID,
        grid_id: 0x2::object::ID,
        slot_start_ms: u64,
    }

    struct HoldSlotEventV1 has copy, drop {
        book_id: 0x2::object::ID,
        grid_id: 0x2::object::ID,
        slot_start_ms: u64,
    }

    struct RecoverSlotEventV1 has copy, drop {
        book_id: 0x2::object::ID,
        grid_id: 0x2::object::ID,
        slot_start_ms: u64,
    }

    struct VoidSlotEventV1 has copy, drop {
        book_id: 0x2::object::ID,
        grid_id: 0x2::object::ID,
        slot_start_ms: u64,
        reason: u8,
        voided_payout: u64,
    }

    struct CloseSlotEventV1 has copy, drop {
        book_id: 0x2::object::ID,
        grid_id: 0x2::object::ID,
        slot_start_ms: u64,
    }

    struct SetStepEventV1 has copy, drop {
        grid_id: 0x2::object::ID,
        step_wad: u128,
        prev_step_wad: u128,
        geometry_version: u64,
        effective_ms: u64,
    }

    struct CommitPricerEventV1 has copy, drop {
        grid_id: 0x2::object::ID,
        pricer_version: u64,
        tables_hash: vector<u8>,
        state_hash: vector<u8>,
        valid_from_ms: u64,
    }

    struct PostSheetRootEventV1 has copy, drop {
        grid_id: 0x2::object::ID,
        epoch_ms: u64,
        root: vector<u8>,
        n_leaves: u64,
        pricer_version: u64,
    }

    struct BreakerLevelEventV1 has copy, drop {
        registry_id: 0x2::object::ID,
        level: u8,
        loss_1h: u64,
        loss_24h: u64,
        ref_b: u64,
    }

    struct RouteTapEdgeEventV1 has copy, drop {
        registry_id: 0x2::object::ID,
        amount: u64,
        gas: u64,
        referrals: u64,
        hwm: u128,
    }

    struct ClaimXpEventV1 has copy, drop {
        account_id: 0x2::object::ID,
        owner: address,
        edge_basis: u64,
        xp: u64,
    }

    struct ClaimMintEventV1 has copy, drop {
        account_id: 0x2::object::ID,
        owner: address,
        basis: u64,
        amount: u64,
    }

    struct BeatGridEventV1 has copy, drop {
        grid_id: 0x2::object::ID,
        kind: u8,
        now_ms: u64,
        resumed: bool,
    }

    struct SetParamEventV1 has copy, drop {
        object_id: 0x2::object::ID,
        param: u8,
        value: u64,
        pending: bool,
        eta_ms: u64,
    }

    struct FundBetEventV1 has copy, drop {
        registry_id: 0x2::object::ID,
        bet_id: u64,
        book_id: 0x2::object::ID,
        account_id: 0x2::object::ID,
        decl_id: u64,
        net: u64,
        funded: u64,
        unfunded: u64,
        b_exposure: u64,
        funded_room: u64,
    }

    struct SplitWinEventV1 has copy, drop {
        registry_id: 0x2::object::ID,
        bet_id: u64,
        book_id: 0x2::object::ID,
        grid_id: 0x2::object::ID,
        account_id: 0x2::object::ID,
        owner: address,
        decl_id: u64,
        payout: u64,
        paid_now: u64,
        queued: u64,
    }

    struct ForceResumeEventV1 has copy, drop {
        registry_id: 0x2::object::ID,
        reason: u64,
        latched_before: bool,
        level_before: u8,
        loss_1h_before: u64,
        loss_24h_before: u64,
        ref_b_before: u64,
        ref_b_after: u64,
        admin_requests_before: bool,
        admin_accepts_before: bool,
        guardian_requests_before: bool,
        guardian_accepts_before: bool,
        dispute_before: bool,
        now_ms: u64,
    }

    struct ForcePauseEventV1 has copy, drop {
        registry_id: 0x2::object::ID,
        reason: u64,
        requests: bool,
        accepts: bool,
        requests_paused_after: bool,
        accepts_paused_after: bool,
    }

    struct SetValuesEventV1 has copy, drop {
        object_id: 0x2::object::ID,
        param: u8,
        values: vector<u64>,
    }

    struct RewardEdgeEventV1 has copy, drop {
        request_id: 0x2::object::ID,
        bet_id: u64,
        reward_edge_ppm: u64,
    }

    struct PartialAcceptEventV1 has copy, drop {
        request_id: 0x2::object::ID,
        account_id: 0x2::object::ID,
        requested: u64,
        accepted: u64,
        returned: u64,
    }

    struct SetAccountCapsEventV1 has copy, drop {
        registry_id: 0x2::object::ID,
        account_id: 0x2::object::ID,
        scale_bps: u64,
        max_payout: u64,
        removed: bool,
    }

    struct UseSheetOfferEventV1 has copy, drop {
        request_id: 0x2::object::ID,
        grid_id: 0x2::object::ID,
        epoch_ms: u64,
        pricer_version: u64,
        n_leaves: u64,
        root: vector<u8>,
        key_id: u64,
        slot_start_ms: u64,
        band: u64,
        sheet_mult_bps: u64,
    }

    struct SetOfferKeyEventV1 has copy, drop {
        registry_id: 0x2::object::ID,
        key_id: u64,
        public_key: vector<u8>,
        valid_from_ms: u64,
        valid_until_ms: u64,
        removed: bool,
    }

    struct SetOfferPolicyEventV1 has copy, drop {
        registry_id: 0x2::object::ID,
        required: bool,
        max_age_ms: u64,
        max_lead_ms: u64,
    }

    struct ReportEquivocationEventV1 has copy, drop {
        registry_id: 0x2::object::ID,
        grid_id: 0x2::object::ID,
        epoch_ms: u64,
        root_a: vector<u8>,
        root_b: vector<u8>,
        key_id_a: u64,
        key_id_b: u64,
        reporter: address,
    }

    fun emit<T0: copy + drop>(arg0: T0) {
        let v0 = Event<T0>{pos0: arg0};
        0x2::event::emit<Event<T0>>(v0);
    }

    public(friend) fun emit_accept_bet_event(arg0: 0x2::object::ID, arg1: u64, arg2: 0x2::object::ID, arg3: 0x2::object::ID, arg4: 0x2::object::ID, arg5: address, arg6: u64, arg7: u64, arg8: u8, arg9: u64, arg10: u64, arg11: u64, arg12: bool, arg13: u64, arg14: u64, arg15: u64, arg16: u64, arg17: u64, arg18: u64, arg19: u64, arg20: u128, arg21: u64, arg22: u8, arg23: u64) {
        let v0 = AcceptBetEventV1{
            request_id     : arg0,
            bet_id         : arg1,
            book_id        : arg2,
            grid_id        : arg3,
            account_id     : arg4,
            owner          : arg5,
            slot_start_ms  : arg6,
            band           : arg7,
            dir            : arg8,
            stake          : arg9,
            mult_bps       : arg10,
            sheet_mult_bps : arg11,
            clamped        : arg12,
            payout         : arg13,
            net            : arg14,
            p_fill_ppm     : arg15,
            edge_ppm       : arg16,
            pricer_version : arg17,
            sheet_epoch_ms : arg18,
            t_fill_ms      : arg19,
            fill_price_wad : arg20,
            tracked_part   : arg21,
            breaker_level  : arg22,
            b_tap          : arg23,
        };
        emit<AcceptBetEventV1>(v0);
    }

    public(friend) fun emit_attest_slot_event(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: u64, arg3: address, arg4: u64, arg5: bool) {
        let v0 = AttestSlotEventV1{
            book_id       : arg0,
            grid_id       : arg1,
            slot_start_ms : arg2,
            attester      : arg3,
            seen_ticks    : arg4,
            by_guardian   : arg5,
        };
        emit<AttestSlotEventV1>(v0);
    }

    public(friend) fun emit_beat_grid_event(arg0: 0x2::object::ID, arg1: u8, arg2: u64, arg3: bool) {
        let v0 = BeatGridEventV1{
            grid_id : arg0,
            kind    : arg1,
            now_ms  : arg2,
            resumed : arg3,
        };
        emit<BeatGridEventV1>(v0);
    }

    public(friend) fun emit_breaker_level_event(arg0: 0x2::object::ID, arg1: u8, arg2: u64, arg3: u64, arg4: u64) {
        let v0 = BreakerLevelEventV1{
            registry_id : arg0,
            level       : arg1,
            loss_1h     : arg2,
            loss_24h    : arg3,
            ref_b       : arg4,
        };
        emit<BreakerLevelEventV1>(v0);
    }

    public(friend) fun emit_claim_mint_event(arg0: 0x2::object::ID, arg1: address, arg2: u64, arg3: u64) {
        let v0 = ClaimMintEventV1{
            account_id : arg0,
            owner      : arg1,
            basis      : arg2,
            amount     : arg3,
        };
        emit<ClaimMintEventV1>(v0);
    }

    public(friend) fun emit_claim_xp_event(arg0: 0x2::object::ID, arg1: address, arg2: u64, arg3: u64) {
        let v0 = ClaimXpEventV1{
            account_id : arg0,
            owner      : arg1,
            edge_basis : arg2,
            xp         : arg3,
        };
        emit<ClaimXpEventV1>(v0);
    }

    public(friend) fun emit_close_slot_event(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: u64) {
        let v0 = CloseSlotEventV1{
            book_id       : arg0,
            grid_id       : arg1,
            slot_start_ms : arg2,
        };
        emit<CloseSlotEventV1>(v0);
    }

    public(friend) fun emit_commit_pricer_event(arg0: 0x2::object::ID, arg1: u64, arg2: vector<u8>, arg3: vector<u8>, arg4: u64) {
        let v0 = CommitPricerEventV1{
            grid_id        : arg0,
            pricer_version : arg1,
            tables_hash    : arg2,
            state_hash     : arg3,
            valid_from_ms  : arg4,
        };
        emit<CommitPricerEventV1>(v0);
    }

    public(friend) fun emit_create_grid_event(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: u32, arg3: u64, arg4: u128) {
        let v0 = CreateGridEventV1{
            registry_id : arg0,
            grid_id     : arg1,
            feed_id     : arg2,
            slot_ms     : arg3,
            step_wad    : arg4,
        };
        emit<CreateGridEventV1>(v0);
    }

    public(friend) fun emit_create_registry_event(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: 0x2::object::ID) {
        let v0 = CreateRegistryEventV1{
            registry_id : arg0,
            exchange_id : arg1,
            config_id   : arg2,
        };
        emit<CreateRegistryEventV1>(v0);
    }

    public(friend) fun emit_dispute_seal_event(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: u64, arg3: u128, arg4: u128, arg5: u128, arg6: u128) {
        let v0 = DisputeSealEventV1{
            book_id       : arg0,
            grid_id       : arg1,
            slot_start_ms : arg2,
            old_hi_wad    : arg3,
            old_lo_wad    : arg4,
            new_hi_wad    : arg5,
            new_lo_wad    : arg6,
        };
        emit<DisputeSealEventV1>(v0);
    }

    public(friend) fun emit_expire_slot_event(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: u64) {
        let v0 = ExpireSlotEventV1{
            book_id       : arg0,
            grid_id       : arg1,
            slot_start_ms : arg2,
        };
        emit<ExpireSlotEventV1>(v0);
    }

    public(friend) fun emit_force_pause_event(arg0: 0x2::object::ID, arg1: u64, arg2: bool, arg3: bool, arg4: bool, arg5: bool) {
        let v0 = ForcePauseEventV1{
            registry_id           : arg0,
            reason                : arg1,
            requests              : arg2,
            accepts               : arg3,
            requests_paused_after : arg4,
            accepts_paused_after  : arg5,
        };
        emit<ForcePauseEventV1>(v0);
    }

    public(friend) fun emit_force_resume_event(arg0: 0x2::object::ID, arg1: u64, arg2: bool, arg3: u8, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: bool, arg9: bool, arg10: bool, arg11: bool, arg12: bool, arg13: u64) {
        let v0 = ForceResumeEventV1{
            registry_id              : arg0,
            reason                   : arg1,
            latched_before           : arg2,
            level_before             : arg3,
            loss_1h_before           : arg4,
            loss_24h_before          : arg5,
            ref_b_before             : arg6,
            ref_b_after              : arg7,
            admin_requests_before    : arg8,
            admin_accepts_before     : arg9,
            guardian_requests_before : arg10,
            guardian_accepts_before  : arg11,
            dispute_before           : arg12,
            now_ms                   : arg13,
        };
        emit<ForceResumeEventV1>(v0);
    }

    public(friend) fun emit_fund_bet_event(arg0: 0x2::object::ID, arg1: u64, arg2: 0x2::object::ID, arg3: 0x2::object::ID, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: u64) {
        let v0 = FundBetEventV1{
            registry_id : arg0,
            bet_id      : arg1,
            book_id     : arg2,
            account_id  : arg3,
            decl_id     : arg4,
            net         : arg5,
            funded      : arg6,
            unfunded    : arg7,
            b_exposure  : arg8,
            funded_room : arg9,
        };
        emit<FundBetEventV1>(v0);
    }

    public(friend) fun emit_hold_slot_event(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: u64) {
        let v0 = HoldSlotEventV1{
            book_id       : arg0,
            grid_id       : arg1,
            slot_start_ms : arg2,
        };
        emit<HoldSlotEventV1>(v0);
    }

    public(friend) fun emit_partial_accept_event(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: u64, arg3: u64, arg4: u64) {
        let v0 = PartialAcceptEventV1{
            request_id : arg0,
            account_id : arg1,
            requested  : arg2,
            accepted   : arg3,
            returned   : arg4,
        };
        emit<PartialAcceptEventV1>(v0);
    }

    public(friend) fun emit_post_sheet_root_event(arg0: 0x2::object::ID, arg1: u64, arg2: vector<u8>, arg3: u64, arg4: u64) {
        let v0 = PostSheetRootEventV1{
            grid_id        : arg0,
            epoch_ms       : arg1,
            root           : arg2,
            n_leaves       : arg3,
            pricer_version : arg4,
        };
        emit<PostSheetRootEventV1>(v0);
    }

    public(friend) fun emit_recover_slot_event(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: u64) {
        let v0 = RecoverSlotEventV1{
            book_id       : arg0,
            grid_id       : arg1,
            slot_start_ms : arg2,
        };
        emit<RecoverSlotEventV1>(v0);
    }

    public(friend) fun emit_refund_request_event(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: 0x2::object::ID, arg3: u64, arg4: u8) {
        let v0 = RefundRequestEventV1{
            request_id : arg0,
            grid_id    : arg1,
            account_id : arg2,
            stake      : arg3,
            reason     : arg4,
        };
        emit<RefundRequestEventV1>(v0);
    }

    public(friend) fun emit_report_equivocation_event(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: u64, arg3: vector<u8>, arg4: vector<u8>, arg5: u64, arg6: u64, arg7: address) {
        let v0 = ReportEquivocationEventV1{
            registry_id : arg0,
            grid_id     : arg1,
            epoch_ms    : arg2,
            root_a      : arg3,
            root_b      : arg4,
            key_id_a    : arg5,
            key_id_b    : arg6,
            reporter    : arg7,
        };
        emit<ReportEquivocationEventV1>(v0);
    }

    public(friend) fun emit_request_bet_event(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: 0x2::object::ID, arg3: address, arg4: address, arg5: bool, arg6: u64, arg7: u64, arg8: u128, arg9: u128, arg10: u64, arg11: u64, arg12: u64, arg13: u64, arg14: u64) {
        let v0 = RequestBetEventV1{
            request_id       : arg0,
            grid_id          : arg1,
            account_id       : arg2,
            owner            : arg3,
            requester        : arg4,
            via_delegate     : arg5,
            slot_start_ms    : arg6,
            band             : arg7,
            band_lo_wad      : arg8,
            band_hi_wad      : arg9,
            stake            : arg10,
            requested_ms     : arg11,
            accept_by_ms     : arg12,
            geometry_version : arg13,
            policy_version   : arg14,
        };
        emit<RequestBetEventV1>(v0);
    }

    public(friend) fun emit_reward_edge_event(arg0: 0x2::object::ID, arg1: u64, arg2: u64) {
        let v0 = RewardEdgeEventV1{
            request_id      : arg0,
            bet_id          : arg1,
            reward_edge_ppm : arg2,
        };
        emit<RewardEdgeEventV1>(v0);
    }

    public(friend) fun emit_route_tap_edge_event(arg0: 0x2::object::ID, arg1: u64, arg2: u64, arg3: u64, arg4: u128) {
        let v0 = RouteTapEdgeEventV1{
            registry_id : arg0,
            amount      : arg1,
            gas         : arg2,
            referrals   : arg3,
            hwm         : arg4,
        };
        emit<RouteTapEdgeEventV1>(v0);
    }

    public(friend) fun emit_seal_slot_event(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: u64, arg3: u128, arg4: u128, arg5: u64, arg6: u64, arg7: u64, arg8: vector<u8>, arg9: bool, arg10: bool, arg11: bool, arg12: bool) {
        let v0 = SealSlotEventV1{
            book_id       : arg0,
            grid_id       : arg1,
            slot_start_ms : arg2,
            hi_wad        : arg3,
            lo_wad        : arg4,
            hi_ts_ms      : arg5,
            lo_ts_ms      : arg6,
            n_updates     : arg7,
            archive_root  : arg8,
            sparse        : arg9,
            by_watcher    : arg10,
            reseal        : arg11,
            late          : arg12,
        };
        emit<SealSlotEventV1>(v0);
    }

    public(friend) fun emit_set_account_caps_event(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: u64, arg3: u64, arg4: bool) {
        let v0 = SetAccountCapsEventV1{
            registry_id : arg0,
            account_id  : arg1,
            scale_bps   : arg2,
            max_payout  : arg3,
            removed     : arg4,
        };
        emit<SetAccountCapsEventV1>(v0);
    }

    public(friend) fun emit_set_offer_key_event(arg0: 0x2::object::ID, arg1: u64, arg2: vector<u8>, arg3: u64, arg4: u64, arg5: bool) {
        let v0 = SetOfferKeyEventV1{
            registry_id    : arg0,
            key_id         : arg1,
            public_key     : arg2,
            valid_from_ms  : arg3,
            valid_until_ms : arg4,
            removed        : arg5,
        };
        emit<SetOfferKeyEventV1>(v0);
    }

    public(friend) fun emit_set_offer_policy_event(arg0: 0x2::object::ID, arg1: bool, arg2: u64, arg3: u64) {
        let v0 = SetOfferPolicyEventV1{
            registry_id : arg0,
            required    : arg1,
            max_age_ms  : arg2,
            max_lead_ms : arg3,
        };
        emit<SetOfferPolicyEventV1>(v0);
    }

    public(friend) fun emit_set_param_event(arg0: 0x2::object::ID, arg1: u8, arg2: u64, arg3: bool, arg4: u64) {
        let v0 = SetParamEventV1{
            object_id : arg0,
            param     : arg1,
            value     : arg2,
            pending   : arg3,
            eta_ms    : arg4,
        };
        emit<SetParamEventV1>(v0);
    }

    public(friend) fun emit_set_step_event(arg0: 0x2::object::ID, arg1: u128, arg2: u128, arg3: u64, arg4: u64) {
        let v0 = SetStepEventV1{
            grid_id          : arg0,
            step_wad         : arg1,
            prev_step_wad    : arg2,
            geometry_version : arg3,
            effective_ms     : arg4,
        };
        emit<SetStepEventV1>(v0);
    }

    public(friend) fun emit_set_values_event(arg0: 0x2::object::ID, arg1: u8, arg2: vector<u64>) {
        let v0 = SetValuesEventV1{
            object_id : arg0,
            param     : arg1,
            values    : arg2,
        };
        emit<SetValuesEventV1>(v0);
    }

    public(friend) fun emit_settle_bet_event(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: u64, arg3: 0x2::object::ID, arg4: address, arg5: u8, arg6: u64, arg7: u64, arg8: u64, arg9: u64, arg10: u8) {
        let v0 = SettleBetEventV1{
            book_id    : arg0,
            grid_id    : arg1,
            bet_id     : arg2,
            account_id : arg3,
            owner      : arg4,
            outcome    : arg5,
            stake      : arg6,
            payout     : arg7,
            net        : arg8,
            edge       : arg9,
            reason     : arg10,
        };
        emit<SettleBetEventV1>(v0);
    }

    public(friend) fun emit_split_win_event(arg0: 0x2::object::ID, arg1: u64, arg2: 0x2::object::ID, arg3: 0x2::object::ID, arg4: 0x2::object::ID, arg5: address, arg6: u64, arg7: u64, arg8: u64, arg9: u64) {
        let v0 = SplitWinEventV1{
            registry_id : arg0,
            bet_id      : arg1,
            book_id     : arg2,
            grid_id     : arg3,
            account_id  : arg4,
            owner       : arg5,
            decl_id     : arg6,
            payout      : arg7,
            paid_now    : arg8,
            queued      : arg9,
        };
        emit<SplitWinEventV1>(v0);
    }

    public(friend) fun emit_touch_cell_event(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: u64, arg3: u64, arg4: u8) {
        let v0 = TouchCellEventV1{
            book_id       : arg0,
            grid_id       : arg1,
            slot_start_ms : arg2,
            band          : arg3,
            via           : arg4,
        };
        emit<TouchCellEventV1>(v0);
    }

    public(friend) fun emit_use_sheet_offer_event(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: u64, arg3: u64, arg4: u64, arg5: vector<u8>, arg6: u64, arg7: u64, arg8: u64, arg9: u64) {
        let v0 = UseSheetOfferEventV1{
            request_id     : arg0,
            grid_id        : arg1,
            epoch_ms       : arg2,
            pricer_version : arg3,
            n_leaves       : arg4,
            root           : arg5,
            key_id         : arg6,
            slot_start_ms  : arg7,
            band           : arg8,
            sheet_mult_bps : arg9,
        };
        emit<UseSheetOfferEventV1>(v0);
    }

    public(friend) fun emit_void_slot_event(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: u64, arg3: u8, arg4: u64) {
        let v0 = VoidSlotEventV1{
            book_id       : arg0,
            grid_id       : arg1,
            slot_start_ms : arg2,
            reason        : arg3,
            voided_payout : arg4,
        };
        emit<VoidSlotEventV1>(v0);
    }

    // decompiled from Move bytecode v7
}

