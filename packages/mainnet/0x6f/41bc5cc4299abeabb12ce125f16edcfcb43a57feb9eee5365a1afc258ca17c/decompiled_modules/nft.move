module 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft {
    struct BoomboxBot has store, key {
        id: 0x2::object::UID,
        slot: u64,
        edition: u8,
        bg: u8,
        body: u8,
        head: u8,
        eyes: u8,
        rig: u8,
        crt: u8,
        ticker: u8,
        tribute: u8,
        svg: 0x1::string::String,
        stake_meter_on: bool,
        total_staked_mist: u64,
        earned_yield_mist: u64,
        compounded_yield_mist: u64,
        principal_mist: u64,
        staked_epoch: u64,
        mood: u8,
        equipped_module: u8,
        mixtape: 0x1::string::String,
        stake: 0x1::option::Option<0x3::staking_pool::StakedSui>,
    }

    struct CreatorBot has key {
        id: 0x2::object::UID,
        svg: 0x1::string::String,
    }

    struct ChromeCassette has store, key {
        id: 0x2::object::UID,
        slot: u64,
        svg: 0x1::string::String,
    }

    struct NeonMixtape has store, key {
        id: 0x2::object::UID,
        serial: u64,
        svg: 0x1::string::String,
    }

    struct MoodChip has store, key {
        id: 0x2::object::UID,
        serial: u64,
        mood: u8,
        svg: 0x1::string::String,
    }

    struct FrequencyCracker has store, key {
        id: 0x2::object::UID,
        svg: 0x1::string::String,
    }

    struct EggKey has copy, drop, store {
        dummy_field: bool,
    }

    struct ChromeSlot has copy, drop, store {
        dummy_field: bool,
    }

    struct NeonSlot has copy, drop, store {
        dummy_field: bool,
    }

    struct MoodSlot has copy, drop, store {
        dummy_field: bool,
    }

    struct CrackerSlot has copy, drop, store {
        dummy_field: bool,
    }

    public fun bg(arg0: &BoomboxBot) : u8 {
        arg0.bg
    }

    public fun body(arg0: &BoomboxBot) : u8 {
        arg0.body
    }

    public(friend) fun borrow_mood_chip_mut(arg0: &mut BoomboxBot) : &mut MoodChip {
        0x2::dynamic_object_field::borrow_mut<MoodSlot, MoodChip>(&mut arg0.id, mood_key())
    }

    public(friend) fun chrome_key() : ChromeSlot {
        ChromeSlot{dummy_field: false}
    }

    public fun chrome_slot(arg0: &ChromeCassette) : u64 {
        arg0.slot
    }

    public fun chrome_svg(arg0: &ChromeCassette) : &0x1::string::String {
        &arg0.svg
    }

    public fun compounded_yield_mist(arg0: &BoomboxBot) : u64 {
        arg0.compounded_yield_mist
    }

    public(friend) fun cracker_key() : CrackerSlot {
        CrackerSlot{dummy_field: false}
    }

    public fun cracker_svg(arg0: &FrequencyCracker) : &0x1::string::String {
        &arg0.svg
    }

    public fun creator_svg(arg0: &CreatorBot) : &0x1::string::String {
        &arg0.svg
    }

    public fun crt(arg0: &BoomboxBot) : u8 {
        arg0.crt
    }

    public(friend) fun destroy_bot(arg0: BoomboxBot) {
        let v0 = EggKey{dummy_field: false};
        if (0x2::dynamic_field::exists_<EggKey>(&arg0.id, v0)) {
            let v1 = EggKey{dummy_field: false};
            0x2::dynamic_field::remove<EggKey, u8>(&mut arg0.id, v1);
        };
        let BoomboxBot {
            id                    : v2,
            slot                  : _,
            edition               : _,
            bg                    : _,
            body                  : _,
            head                  : _,
            eyes                  : _,
            rig                   : _,
            crt                   : _,
            ticker                : _,
            tribute               : _,
            svg                   : _,
            stake_meter_on        : _,
            total_staked_mist     : _,
            earned_yield_mist     : _,
            compounded_yield_mist : _,
            principal_mist        : _,
            staked_epoch          : _,
            mood                  : _,
            equipped_module       : _,
            mixtape               : _,
            stake                 : v23,
        } = arg0;
        0x1::option::destroy_none<0x3::staking_pool::StakedSui>(v23);
        0x2::object::delete(v2);
    }

    public(friend) fun destroy_chrome(arg0: ChromeCassette) {
        let ChromeCassette {
            id   : v0,
            slot : _,
            svg  : _,
        } = arg0;
        0x2::object::delete(v0);
    }

    public fun earned_yield_mist(arg0: &BoomboxBot) : u64 {
        arg0.earned_yield_mist
    }

    public fun edition(arg0: &BoomboxBot) : u8 {
        arg0.edition
    }

    public fun edition_creator() : u8 {
        3
    }

    public fun edition_mythic() : u8 {
        1
    }

    public fun edition_normal() : u8 {
        0
    }

    public fun edition_one() : u8 {
        2
    }

    public fun egg(arg0: &BoomboxBot) : u8 {
        let v0 = EggKey{dummy_field: false};
        if (0x2::dynamic_field::exists_<EggKey>(&arg0.id, v0)) {
            let v2 = EggKey{dummy_field: false};
            *0x2::dynamic_field::borrow<EggKey, u8>(&arg0.id, v2)
        } else {
            0
        }
    }

    public fun egg_matrix() : u8 {
        2
    }

    public fun egg_morse() : u8 {
        1
    }

    public fun egg_none() : u8 {
        0
    }

    public fun equipped_module(arg0: &BoomboxBot) : u8 {
        arg0.equipped_module
    }

    public fun eyes(arg0: &BoomboxBot) : u8 {
        arg0.eyes
    }

    public fun has_any_module(arg0: &BoomboxBot) : bool {
        if (has_mood_chip(arg0)) {
            true
        } else if (has_chrome_cassette(arg0)) {
            true
        } else if (has_neon_mixtape(arg0)) {
            true
        } else {
            has_cracker_cassette(arg0)
        }
    }

    public fun has_chrome_cassette(arg0: &BoomboxBot) : bool {
        0x2::dynamic_object_field::exists_with_type<ChromeSlot, ChromeCassette>(&arg0.id, chrome_key())
    }

    public fun has_cracker_cassette(arg0: &BoomboxBot) : bool {
        0x2::dynamic_object_field::exists_with_type<CrackerSlot, FrequencyCracker>(&arg0.id, cracker_key())
    }

    public fun has_mood_chip(arg0: &BoomboxBot) : bool {
        0x2::dynamic_object_field::exists_with_type<MoodSlot, MoodChip>(&arg0.id, mood_key())
    }

    public fun has_neon_mixtape(arg0: &BoomboxBot) : bool {
        0x2::dynamic_object_field::exists_with_type<NeonSlot, NeonMixtape>(&arg0.id, neon_key())
    }

    public fun has_stake(arg0: &BoomboxBot) : bool {
        0x1::option::is_some<0x3::staking_pool::StakedSui>(&arg0.stake)
    }

    public fun head(arg0: &BoomboxBot) : u8 {
        arg0.head
    }

    public(friend) fun mint_bot(arg0: u64, arg1: u8, arg2: u8, arg3: u8, arg4: u8, arg5: u8, arg6: u8, arg7: u8, arg8: u8, arg9: u8, arg10: 0x1::string::String, arg11: u64, arg12: u64, arg13: 0x3::staking_pool::StakedSui, arg14: &mut 0x2::tx_context::TxContext) : BoomboxBot {
        BoomboxBot{
            id                    : 0x2::object::new(arg14),
            slot                  : arg0,
            edition               : arg1,
            bg                    : arg2,
            body                  : arg3,
            head                  : arg4,
            eyes                  : arg5,
            rig                   : arg6,
            crt                   : arg7,
            ticker                : arg8,
            tribute               : arg9,
            svg                   : arg10,
            stake_meter_on        : true,
            total_staked_mist     : arg11,
            earned_yield_mist     : 0,
            compounded_yield_mist : 0,
            principal_mist        : arg11,
            staked_epoch          : arg12,
            mood                  : 0,
            equipped_module       : 0,
            mixtape               : 0x1::string::utf8(b""),
            stake                 : 0x1::option::some<0x3::staking_pool::StakedSui>(arg13),
        }
    }

    public(friend) fun mint_chrome(arg0: u64, arg1: 0x1::string::String, arg2: &mut 0x2::tx_context::TxContext) : ChromeCassette {
        ChromeCassette{
            id   : 0x2::object::new(arg2),
            slot : arg0,
            svg  : arg1,
        }
    }

    public(friend) fun mint_cracker(arg0: 0x1::string::String, arg1: &mut 0x2::tx_context::TxContext) : FrequencyCracker {
        FrequencyCracker{
            id  : 0x2::object::new(arg1),
            svg : arg0,
        }
    }

    public(friend) fun mint_creator(arg0: 0x1::string::String, arg1: &mut 0x2::tx_context::TxContext) : CreatorBot {
        CreatorBot{
            id  : 0x2::object::new(arg1),
            svg : arg0,
        }
    }

    public(friend) fun mint_mood_chip(arg0: u64, arg1: 0x1::string::String, arg2: &mut 0x2::tx_context::TxContext) : MoodChip {
        MoodChip{
            id     : 0x2::object::new(arg2),
            serial : arg0,
            mood   : 0,
            svg    : arg1,
        }
    }

    public(friend) fun mint_neon(arg0: u64, arg1: 0x1::string::String, arg2: &mut 0x2::tx_context::TxContext) : NeonMixtape {
        NeonMixtape{
            id     : 0x2::object::new(arg2),
            serial : arg0,
            svg    : arg1,
        }
    }

    public fun mixtape(arg0: &BoomboxBot) : &0x1::string::String {
        &arg0.mixtape
    }

    public fun module_chrome() : u8 {
        1
    }

    public fun module_cracker() : u8 {
        3
    }

    public fun module_neon() : u8 {
        2
    }

    public fun module_none() : u8 {
        0
    }

    public fun mood(arg0: &BoomboxBot) : u8 {
        arg0.mood
    }

    public fun mood_chip_mood(arg0: &MoodChip) : u8 {
        arg0.mood
    }

    public(friend) fun mood_key() : MoodSlot {
        MoodSlot{dummy_field: false}
    }

    public fun mood_svg(arg0: &MoodChip) : &0x1::string::String {
        &arg0.svg
    }

    public(friend) fun neon_key() : NeonSlot {
        NeonSlot{dummy_field: false}
    }

    public fun neon_svg(arg0: &NeonMixtape) : &0x1::string::String {
        &arg0.svg
    }

    public fun placeholder_svg(arg0: vector<u8>) : 0x1::string::String {
        let v0 = 0x1::string::utf8(b"<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 512 512\"><text x=\"24\" y=\"48\">");
        0x1::string::append(&mut v0, 0x1::string::utf8(arg0));
        0x1::string::append(&mut v0, 0x1::string::utf8(b"</text></svg>"));
        v0
    }

    public fun principal_mist(arg0: &BoomboxBot) : u64 {
        arg0.principal_mist
    }

    public(friend) fun put_stake(arg0: &mut BoomboxBot, arg1: 0x3::staking_pool::StakedSui, arg2: u64) {
        let v0 = 0x3::staking_pool::staked_sui_amount(&arg1);
        arg0.principal_mist = v0;
        arg0.total_staked_mist = v0;
        arg0.earned_yield_mist = 0;
        arg0.compounded_yield_mist = 0;
        arg0.staked_epoch = arg2;
        0x1::option::fill<0x3::staking_pool::StakedSui>(&mut arg0.stake, arg1);
    }

    public(friend) fun put_stake_preserving_epoch(arg0: &mut BoomboxBot, arg1: 0x3::staking_pool::StakedSui, arg2: u64) {
        let v0 = 0x3::staking_pool::staked_sui_amount(&arg1);
        arg0.principal_mist = v0;
        arg0.total_staked_mist = v0;
        arg0.compounded_yield_mist = arg2;
        arg0.earned_yield_mist = arg2;
        0x1::option::fill<0x3::staking_pool::StakedSui>(&mut arg0.stake, arg1);
    }

    public(friend) fun refresh_meter(arg0: &mut BoomboxBot) {
        if (0x1::option::is_some<0x3::staking_pool::StakedSui>(&arg0.stake)) {
            arg0.total_staked_mist = 0x3::staking_pool::staked_sui_amount(0x1::option::borrow<0x3::staking_pool::StakedSui>(&arg0.stake));
            arg0.earned_yield_mist = arg0.compounded_yield_mist;
        } else {
            arg0.total_staked_mist = 0;
            arg0.earned_yield_mist = 0;
        };
    }

    public fun rig(arg0: &BoomboxBot) : u8 {
        arg0.rig
    }

    public(friend) fun set_creator_svg(arg0: &mut CreatorBot, arg1: 0x1::string::String) {
        arg0.svg = arg1;
    }

    public(friend) fun set_egg(arg0: &mut BoomboxBot, arg1: u8) {
        if (arg1 != 0) {
            let v0 = EggKey{dummy_field: false};
            0x2::dynamic_field::add<EggKey, u8>(&mut arg0.id, v0, arg1);
        };
    }

    public(friend) fun set_equipped(arg0: &mut BoomboxBot, arg1: u8) {
        arg0.equipped_module = arg1;
    }

    public(friend) fun set_mixtape(arg0: &mut BoomboxBot, arg1: 0x1::string::String) {
        arg0.mixtape = arg1;
    }

    public(friend) fun set_mood(arg0: &mut BoomboxBot, arg1: u8) {
        arg0.mood = arg1;
    }

    public(friend) fun set_mood_chip(arg0: &mut MoodChip, arg1: u8, arg2: 0x1::string::String) {
        arg0.mood = arg1;
        arg0.svg = arg2;
    }

    public(friend) fun set_svg(arg0: &mut BoomboxBot, arg1: 0x1::string::String) {
        arg0.svg = arg1;
    }

    public(friend) fun set_traits(arg0: &mut BoomboxBot, arg1: u8, arg2: u8, arg3: u8, arg4: u8, arg5: u8, arg6: u8, arg7: u8, arg8: u8) {
        arg0.bg = arg1;
        arg0.body = arg2;
        arg0.head = arg3;
        arg0.eyes = arg4;
        arg0.rig = arg5;
        arg0.crt = arg6;
        arg0.ticker = arg7;
        arg0.tribute = arg8;
    }

    public fun slot(arg0: &BoomboxBot) : u64 {
        arg0.slot
    }

    public fun stake_meter_on(arg0: &BoomboxBot) : bool {
        arg0.stake_meter_on
    }

    public fun staked_epoch(arg0: &BoomboxBot) : u64 {
        arg0.staked_epoch
    }

    public fun svg(arg0: &BoomboxBot) : &0x1::string::String {
        &arg0.svg
    }

    public(friend) fun take_stake(arg0: &mut BoomboxBot) : 0x3::staking_pool::StakedSui {
        0x1::option::extract<0x3::staking_pool::StakedSui>(&mut arg0.stake)
    }

    public fun ticker(arg0: &BoomboxBot) : u8 {
        arg0.ticker
    }

    public fun total_staked_mist(arg0: &BoomboxBot) : u64 {
        arg0.total_staked_mist
    }

    public(friend) fun transfer_creator(arg0: CreatorBot, arg1: address) {
        0x2::transfer::transfer<CreatorBot>(arg0, arg1);
    }

    public fun tribute(arg0: &BoomboxBot) : u8 {
        arg0.tribute
    }

    public fun uid(arg0: &BoomboxBot) : &0x2::object::UID {
        &arg0.id
    }

    public(friend) fun uid_mut(arg0: &mut BoomboxBot) : &mut 0x2::object::UID {
        &mut arg0.id
    }

    // decompiled from Move bytecode v7
}

