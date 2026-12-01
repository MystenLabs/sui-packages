module 0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::sha512 {
    public fun sha512(arg0: &vector<u8>) : vector<u8> {
        let v0 = *arg0;
        0x1::vector::push_back<u8>(&mut v0, 128);
        while (0x1::vector::length<u8>(&v0) % 128 != 112) {
            0x1::vector::push_back<u8>(&mut v0, 0);
        };
        let v1 = 0;
        while (v1 < 16) {
            0x1::vector::push_back<u8>(&mut v0, (((0x1::vector::length<u8>(arg0) as u128) * 8 >> (15 - v1) * 8 & 255) as u8));
            v1 = v1 + 1;
        };
        let v2 = vector[4794697086780616226, 8158064640168781261, 13096744586834688815, 16840607885511220156, 4131703408338449720, 6480981068601479193, 10538285296894168987, 12329834152419229976, 15566598209576043074, 1334009975649890238, 2608012711638119052, 6128411473006802146, 8268148722764581231, 9286055187155687089, 11230858885718282805, 13951009754708518548, 16472876342353939154, 17275323862435702243, 1135362057144423861, 2597628984639134821, 3308224258029322869, 5365058923640841347, 6679025012923562964, 8573033837759648693, 10970295158949994411, 12119686244451234320, 12683024718118986047, 13788192230050041572, 14330467153632333762, 15395433587784984357, 489312712824947311, 1452737877330783856, 2861767655752347644, 3322285676063803686, 5560940570517711597, 5996557281743188959, 7280758554555802590, 8532644243296465576, 9350256976987008742, 10552545826968843579, 11727347734174303076, 12113106623233404929, 14000437183269869457, 14369950271660146224, 15101387698204529176, 15463397548674623760, 17586052441742319658, 1182934255886127544, 1847814050463011016, 2177327727835720531, 2830643537854262169, 3796741975233480872, 4115178125766777443, 5681478168544905931, 6601373596472566643, 7507060721942968483, 8399075790359081724, 8693463985226723168, 9568029438360202098, 10144078919501101548, 10430055236837252648, 11840083180663258601, 13761210420658862357, 14299343276471374635, 14566680578165727644, 15097957966210449927, 16922976911328602910, 17689382322260857208, 500013540394364858, 748580250866718886, 1242879168328830382, 1977374033974150939, 2944078676154940804, 3659926193048069267, 4368137639120453308, 4836135668995329356, 5532061633213252278, 6448918945643986474, 6902733635092675308, 7801388544844847127];
        let v3 = 7640891576956012808;
        let v4 = 13503953896175478587;
        let v5 = 4354685564936845355;
        let v6 = 11912009170470909681;
        let v7 = 5840696475078001361;
        let v8 = 11170449401992604703;
        let v9 = 2270897969802886507;
        let v10 = 6620516959819538809;
        let v11 = 0;
        while (v11 < 0x1::vector::length<u8>(&v0)) {
            let v12 = vector[];
            let v13 = 0;
            while (v13 < 16) {
                let v14 = v11 + v13 * 8;
                0x1::vector::push_back<u64>(&mut v12, (*0x1::vector::borrow<u8>(&v0, v14) as u64) << 56 | (*0x1::vector::borrow<u8>(&v0, v14 + 1) as u64) << 48 | (*0x1::vector::borrow<u8>(&v0, v14 + 2) as u64) << 40 | (*0x1::vector::borrow<u8>(&v0, v14 + 3) as u64) << 32 | (*0x1::vector::borrow<u8>(&v0, v14 + 4) as u64) << 24 | (*0x1::vector::borrow<u8>(&v0, v14 + 5) as u64) << 16 | (*0x1::vector::borrow<u8>(&v0, v14 + 6) as u64) << 8 | (*0x1::vector::borrow<u8>(&v0, v14 + 7) as u64));
                v13 = v13 + 1;
            };
            let v15 = v3;
            let v16 = v7;
            let v17 = 0;
            while (v17 < 80) {
                let v18 = if (v17 < 16) {
                    *0x1::vector::borrow<u64>(&v12, v17)
                } else {
                    let v19 = v17 & 15;
                    let v20 = add4(*0x1::vector::borrow<u64>(&v12, v19), small_sigma0(*0x1::vector::borrow<u64>(&v12, v17 + 1 & 15)), *0x1::vector::borrow<u64>(&v12, v17 + 9 & 15), small_sigma1(*0x1::vector::borrow<u64>(&v12, v17 + 14 & 15)));
                    *0x1::vector::borrow_mut<u64>(&mut v12, v19) = v20;
                    v20
                };
                let v21 = add5(v10, big_sigma1(v16), ch(v16, v8, v9), *0x1::vector::borrow<u64>(&v2, v17), v18);
                let v22 = add2(big_sigma0(v15), maj(v15, v4, v5));
                v16 = add2(v6, v21);
                v15 = add2(v21, v22);
                v17 = v17 + 1;
            };
            v3 = add2(v3, v15);
            v4 = add2(v4, v4);
            v5 = add2(v5, v5);
            v6 = add2(v6, v6);
            v7 = add2(v7, v16);
            v8 = add2(v8, v8);
            v9 = add2(v9, v9);
            v10 = add2(v10, v10);
            v11 = v11 + 128;
        };
        let v23 = b"";
        let v24 = &mut v23;
        append_u64_be(v24, v3);
        let v25 = &mut v23;
        append_u64_be(v25, v4);
        let v26 = &mut v23;
        append_u64_be(v26, v5);
        let v27 = &mut v23;
        append_u64_be(v27, v6);
        let v28 = &mut v23;
        append_u64_be(v28, v7);
        let v29 = &mut v23;
        append_u64_be(v29, v8);
        let v30 = &mut v23;
        append_u64_be(v30, v9);
        let v31 = &mut v23;
        append_u64_be(v31, v10);
        v23
    }

    fun add2(arg0: u64, arg1: u64) : u64 {
        (((arg0 as u128) + (arg1 as u128) & 18446744073709551615) as u64)
    }

    fun add4(arg0: u64, arg1: u64, arg2: u64, arg3: u64) : u64 {
        (((arg0 as u128) + (arg1 as u128) + (arg2 as u128) + (arg3 as u128) & 18446744073709551615) as u64)
    }

    fun add5(arg0: u64, arg1: u64, arg2: u64, arg3: u64, arg4: u64) : u64 {
        (((arg0 as u128) + (arg1 as u128) + (arg2 as u128) + (arg3 as u128) + (arg4 as u128) & 18446744073709551615) as u64)
    }

    fun append_u64_be(arg0: &mut vector<u8>, arg1: u64) {
        0x1::vector::push_back<u8>(arg0, ((arg1 >> 56 & 255) as u8));
        0x1::vector::push_back<u8>(arg0, ((arg1 >> 48 & 255) as u8));
        0x1::vector::push_back<u8>(arg0, ((arg1 >> 40 & 255) as u8));
        0x1::vector::push_back<u8>(arg0, ((arg1 >> 32 & 255) as u8));
        0x1::vector::push_back<u8>(arg0, ((arg1 >> 24 & 255) as u8));
        0x1::vector::push_back<u8>(arg0, ((arg1 >> 16 & 255) as u8));
        0x1::vector::push_back<u8>(arg0, ((arg1 >> 8 & 255) as u8));
        0x1::vector::push_back<u8>(arg0, ((arg1 & 255) as u8));
    }

    fun big_sigma0(arg0: u64) : u64 {
        rotr(arg0, 28) ^ rotr(arg0, 34) ^ rotr(arg0, 39)
    }

    fun big_sigma1(arg0: u64) : u64 {
        rotr(arg0, 14) ^ rotr(arg0, 18) ^ rotr(arg0, 41)
    }

    fun ch(arg0: u64, arg1: u64, arg2: u64) : u64 {
        arg0 & arg1 ^ (arg0 ^ 18446744073709551615) & arg2
    }

    fun maj(arg0: u64, arg1: u64, arg2: u64) : u64 {
        arg0 & arg1 ^ arg0 & arg2 ^ arg1 & arg2
    }

    fun rotr(arg0: u64, arg1: u8) : u64 {
        arg0 >> arg1 | arg0 << 64 - arg1
    }

    fun small_sigma0(arg0: u64) : u64 {
        rotr(arg0, 1) ^ rotr(arg0, 8) ^ arg0 >> 7
    }

    fun small_sigma1(arg0: u64) : u64 {
        rotr(arg0, 19) ^ rotr(arg0, 61) ^ arg0 >> 6
    }

    // decompiled from Move bytecode v7
}

