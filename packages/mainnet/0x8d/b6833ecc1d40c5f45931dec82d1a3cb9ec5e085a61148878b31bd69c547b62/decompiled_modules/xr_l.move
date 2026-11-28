module 0x8db6833ecc1d40c5f45931dec82d1a3cb9ec5e085a61148878b31bd69c547b62::xr_l {
    public fun las0<T0: drop>(arg0: &mut 0x8db6833ecc1d40c5f45931dec82d1a3cb9ec5e085a61148878b31bd69c547b62::hz::Ht, arg1: &mut 0xc35ee7fee75782806890cf8ed8536b52b4ba0ace0fb46b944f1155cc5945baa3::liquid_staking::LiquidStakingInfo<T0>, arg2: &mut 0x3::sui_system::SuiSystemState, arg3: 0x2::balance::Balance<0x2::sui::SUI>, arg4: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        0x8db6833ecc1d40c5f45931dec82d1a3cb9ec5e085a61148878b31bd69c547b62::hz::bl(arg0, 0x2::object::id<0xc35ee7fee75782806890cf8ed8536b52b4ba0ace0fb46b944f1155cc5945baa3::liquid_staking::LiquidStakingInfo<T0>>(arg1), true);
        if (!0x8db6833ecc1d40c5f45931dec82d1a3cb9ec5e085a61148878b31bd69c547b62::hz::ia(arg0)) {
            0x2::balance::destroy_zero<0x2::sui::SUI>(arg3);
            return 0x2::balance::zero<T0>()
        };
        0x2::coin::into_balance<T0>(0xc35ee7fee75782806890cf8ed8536b52b4ba0ace0fb46b944f1155cc5945baa3::liquid_staking::mint<T0>(arg1, arg2, 0x2::coin::from_balance<0x2::sui::SUI>(arg3, arg4), arg4))
    }

    public fun las1<T0: drop>(arg0: &mut 0x8db6833ecc1d40c5f45931dec82d1a3cb9ec5e085a61148878b31bd69c547b62::hz::Ht, arg1: &mut 0xc35ee7fee75782806890cf8ed8536b52b4ba0ace0fb46b944f1155cc5945baa3::liquid_staking::LiquidStakingInfo<T0>, arg2: &mut 0x3::sui_system::SuiSystemState, arg3: 0x2::balance::Balance<T0>, arg4: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<0x2::sui::SUI> {
        0x8db6833ecc1d40c5f45931dec82d1a3cb9ec5e085a61148878b31bd69c547b62::hz::bl(arg0, 0x2::object::id<0xc35ee7fee75782806890cf8ed8536b52b4ba0ace0fb46b944f1155cc5945baa3::liquid_staking::LiquidStakingInfo<T0>>(arg1), false);
        if (!0x8db6833ecc1d40c5f45931dec82d1a3cb9ec5e085a61148878b31bd69c547b62::hz::ia(arg0)) {
            0x2::balance::destroy_zero<T0>(arg3);
            return 0x2::balance::zero<0x2::sui::SUI>()
        };
        0x2::coin::into_balance<0x2::sui::SUI>(0xc35ee7fee75782806890cf8ed8536b52b4ba0ace0fb46b944f1155cc5945baa3::liquid_staking::redeem<T0>(arg1, 0x2::coin::from_balance<T0>(arg3, arg4), arg2, arg4))
    }

    public fun lss0<T0: drop>(arg0: &mut 0x8db6833ecc1d40c5f45931dec82d1a3cb9ec5e085a61148878b31bd69c547b62::hz::Ht, arg1: &mut 0xb0575765166030556a6eafd3b1b970eba8183ff748860680245b9edd41c716e7::liquid_staking::LiquidStakingInfo<T0>, arg2: &mut 0x3::sui_system::SuiSystemState, arg3: 0x2::balance::Balance<0x2::sui::SUI>, arg4: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        0x8db6833ecc1d40c5f45931dec82d1a3cb9ec5e085a61148878b31bd69c547b62::hz::bl(arg0, 0x2::object::id<0xb0575765166030556a6eafd3b1b970eba8183ff748860680245b9edd41c716e7::liquid_staking::LiquidStakingInfo<T0>>(arg1), true);
        if (!0x8db6833ecc1d40c5f45931dec82d1a3cb9ec5e085a61148878b31bd69c547b62::hz::ia(arg0)) {
            0x2::balance::destroy_zero<0x2::sui::SUI>(arg3);
            return 0x2::balance::zero<T0>()
        };
        0x2::coin::into_balance<T0>(0xb0575765166030556a6eafd3b1b970eba8183ff748860680245b9edd41c716e7::liquid_staking::mint<T0>(arg1, arg2, 0x2::coin::from_balance<0x2::sui::SUI>(arg3, arg4), arg4))
    }

    public fun lss1<T0: drop>(arg0: &mut 0x8db6833ecc1d40c5f45931dec82d1a3cb9ec5e085a61148878b31bd69c547b62::hz::Ht, arg1: &mut 0xb0575765166030556a6eafd3b1b970eba8183ff748860680245b9edd41c716e7::liquid_staking::LiquidStakingInfo<T0>, arg2: &mut 0x3::sui_system::SuiSystemState, arg3: 0x2::balance::Balance<T0>, arg4: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<0x2::sui::SUI> {
        0x8db6833ecc1d40c5f45931dec82d1a3cb9ec5e085a61148878b31bd69c547b62::hz::bl(arg0, 0x2::object::id<0xb0575765166030556a6eafd3b1b970eba8183ff748860680245b9edd41c716e7::liquid_staking::LiquidStakingInfo<T0>>(arg1), false);
        if (!0x8db6833ecc1d40c5f45931dec82d1a3cb9ec5e085a61148878b31bd69c547b62::hz::ia(arg0)) {
            0x2::balance::destroy_zero<T0>(arg3);
            return 0x2::balance::zero<0x2::sui::SUI>()
        };
        0x2::coin::into_balance<0x2::sui::SUI>(0xb0575765166030556a6eafd3b1b970eba8183ff748860680245b9edd41c716e7::liquid_staking::redeem<T0>(arg1, 0x2::coin::from_balance<T0>(arg3, arg4), arg2, arg4))
    }

    // decompiled from Move bytecode v7
}

