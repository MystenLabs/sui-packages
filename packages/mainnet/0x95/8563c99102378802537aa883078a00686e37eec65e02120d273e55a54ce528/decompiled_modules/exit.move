module 0xb10e2b3a89243649f812d681331565ba6715042b935b6d68d3bbdfacd3060977::exit {
    public(friend) fun cut(arg0: u128, arg1: u128, arg2: u128) : u128 {
        (((arg0 as u256) * (arg1 as u256) / (arg2 as u256)) as u128)
    }

    public(friend) fun leave_enough(arg0: u128, arg1: u128) : u128 {
        let v0 = arg0 - arg1;
        if (v0 == 0 || v0 > 100000000) {
            arg1
        } else if (arg0 > 100000000) {
            arg0 - 100000000 - 1
        } else {
            0
        }
    }

    public(friend) fun take_share<T0, T1>(arg0: &mut 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::Pool<T0, T1>, arg1: &mut 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::position::Position, arg2: u128, arg3: u128, arg4: &0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::config::GlobalConfig, arg5: &0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::versioned::Versioned, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        if (arg2 == arg3) {
            return 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::remove_full_range_liquidity_by_percent<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7)
        };
        let v0 = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::position::liquidity_shares(arg1);
        let v1 = vector[];
        let v2 = vector[];
        let v3 = 0;
        while (v3 < 0x1::vector::length<u128>(&v0)) {
            let v4 = leave_enough(*0x1::vector::borrow<u128>(&v0, v3), cut(*0x1::vector::borrow<u128>(&v0, v3), arg2, arg3));
            if (v4 > 0) {
                let v5 = 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::add(0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::position::lower_bin_id(arg1), 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::from((v3 as u32)));
                let (v6, v7) = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::calculate_out_amount(0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::borrow_bin<T0, T1>(arg0, v5), v4);
                if (v6 > 0 || v7 > 0) {
                    0x1::vector::push_back<u32>(&mut v2, 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::as_u32(v5));
                    0x1::vector::push_back<u128>(&mut v1, v4);
                };
            };
            v3 = v3 + 1;
        };
        if (0x1::vector::is_empty<u32>(&v2)) {
            (0x2::balance::zero<T0>(), 0x2::balance::zero<T1>())
        } else {
            0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::remove_liquidity<T0, T1>(arg0, arg1, v2, v1, arg4, arg5, arg6, arg7)
        }
    }

    // decompiled from Move bytecode v7
}

