module 0xf68bc2118aca2f19f4598b0933f19b3058f4a5b496c250ad02d9d17a56aebfa8::probe {
    struct Spot has copy, drop {
        pool: address,
        dex_package: address,
        inverted: bool,
        sqrt_price_x64: u128,
        fee_ppm: u64,
        active_liquidity: u128,
        quote_per_base_x96: u256,
    }

    struct Edge has copy, drop {
        buy: u8,
        sell: u8,
        spot_negative: bool,
        spot_magnitude_ppm: u256,
        negative: bool,
        magnitude_ppm: u256,
    }

    struct Batch<phantom T0, phantom T1> {
        spots: vector<Spot>,
    }

    struct Spread<phantom T0, phantom T1> has copy, drop {
        timestamp_ms: u64,
        spots: vector<Spot>,
        edges: vector<Edge>,
    }

    public fun add<T0, T1, T2: key>(arg0: &mut Batch<T0, T1>, arg1: &T2, arg2: bool, arg3: u128, arg4: u64, arg5: u128) {
        append<T0, T1>(arg0, 0x2::object::id_address<T2>(arg1), 0x1::type_name::original_id<T2>(), arg2, arg3, arg4, arg5);
    }

    fun append<T0, T1>(arg0: &mut Batch<T0, T1>, arg1: address, arg2: address, arg3: bool, arg4: u128, arg5: u64, arg6: u128) {
        assert!(0x1::vector::length<Spot>(&arg0.spots) < 3 && (arg5 as u256) < 1000000, 1);
        let v0 = 0;
        while (v0 < 0x1::vector::length<Spot>(&arg0.spots)) {
            assert!(0x1::vector::borrow<Spot>(&arg0.spots, v0).pool != arg1, 2);
            v0 = v0 + 1;
        };
        let v1 = (arg4 as u256);
        assert!(v1 >= 4294967296 && v1 <= 79228162514264337593543950336, 3);
        let v2 = if (arg3) {
            340282366920938463463374607431768211456 / v1
        } else {
            v1
        };
        let v3 = Spot{
            pool               : arg1,
            dex_package        : arg2,
            inverted           : arg3,
            sqrt_price_x64     : arg4,
            fee_ppm            : arg5,
            active_liquidity   : arg6,
            quote_per_base_x96 : v2 * v2 >> 32,
        };
        0x1::vector::push_back<Spot>(&mut arg0.spots, v3);
    }

    fun compare(arg0: &Spot, arg1: &Spot, arg2: u8, arg3: u8) : Edge {
        let v0 = arg1.quote_per_base_x96 * (1000000 - (arg1.fee_ppm as u256)) * (1000000 - (arg0.fee_ppm as u256));
        let v1 = arg0.quote_per_base_x96 * 1000000 * 1000000;
        let v2 = v0 < v1;
        let v3 = if (v2) {
            v1 - v0
        } else {
            v0 - v1
        };
        let v4 = arg1.quote_per_base_x96 < arg0.quote_per_base_x96;
        let v5 = if (v4) {
            arg0.quote_per_base_x96 - arg1.quote_per_base_x96
        } else {
            arg1.quote_per_base_x96 - arg0.quote_per_base_x96
        };
        Edge{
            buy                : arg2,
            sell               : arg3,
            spot_negative      : v4,
            spot_magnitude_ppm : v5 * 1000000 / arg0.quote_per_base_x96,
            negative           : v2,
            magnitude_ppm      : v3 / arg0.quote_per_base_x96 * 1000000,
        }
    }

    public fun finish<T0, T1>(arg0: Batch<T0, T1>, arg1: &0x2::clock::Clock) {
        let Batch { spots: v0 } = arg0;
        let v1 = 0x1::vector::length<Spot>(&v0);
        assert!(v1 == 2 || v1 == 3, 4);
        let v2 = 0x1::vector::empty<Edge>();
        let v3 = 0;
        while (v3 < v1) {
            let v4 = 0;
            while (v4 < v1) {
                if (v3 != v4) {
                    0x1::vector::push_back<Edge>(&mut v2, compare(0x1::vector::borrow<Spot>(&v0, v3), 0x1::vector::borrow<Spot>(&v0, v4), (v3 as u8), (v4 as u8)));
                };
                v4 = v4 + 1;
            };
            v3 = v3 + 1;
        };
        let v5 = Spread<T0, T1>{
            timestamp_ms : 0x2::clock::timestamp_ms(arg1),
            spots        : v0,
            edges        : v2,
        };
        0x2::event::emit<Spread<T0, T1>>(v5);
    }

    public fun start<T0, T1>() : Batch<T0, T1> {
        Batch<T0, T1>{spots: 0x1::vector::empty<Spot>()}
    }

    // decompiled from Move bytecode v7
}

