module 0xa884766ed31cd35c29b4ac56892aafa18446272748fd4c434217864d30cf4ef6::volta {
    struct Perna has copy, drop, store {
        lugar: u8,
        tipo: u8,
        a: u256,
        b: u256,
        c: u256,
        teto: u256,
        lote: u256,
        minimo: u256,
        preco: u256,
        taxa: u256,
    }

    struct Placar {
        alvos: vector<vector<u64>>,
        moedas: u64,
        pernas: vector<Perna>,
        saidas: vector<u256>,
    }

    struct Tiro {
        rota: vector<u8>,
        lugares: vector<u8>,
        perna: u64,
        entrada: u64,
        previsto: u64,
        minimo: u64,
        emprestimo: 0x1::option::Option<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::vault::FlashLoan>,
        cofre: 0x2::bag::Bag,
    }

    struct Escolha has copy, drop {
        rota: u64,
        lugares: vector<u8>,
        entrada: u256,
        previsto: u256,
        pontos: u256,
    }

    struct Trio has copy, drop {
        a: u256,
        b: u256,
        c: u256,
    }

    struct Uso has copy, drop {
        quem: address,
        rota: vector<u8>,
        lugares: vector<u8>,
        entrada: u64,
        lucro: u64,
        do_dono: u64,
    }

    fun anota(arg0: &Tiro, arg1: u64, arg2: address) {
        let v0 = if (arg2 == @0x6350692ecf1186689c91fa72a6e1fd5e9e46e4c9319294f72941e5cb7155ad6f) {
            arg1
        } else {
            parte_do_dono(arg1)
        };
        let v1 = Uso{
            quem    : arg2,
            rota    : arg0.rota,
            lugares : arg0.lugares,
            entrada : arg0.entrada,
            lucro   : arg1,
            do_dono : v0,
        };
        0x2::event::emit<Uso>(v1);
    }

    fun avalia(arg0: &Placar, arg1: u64, arg2: &vector<u8>, arg3: u64, arg4: &vector<u64>, arg5: &vector<u64>, arg6: &mut Escolha) {
        let v0 = 0x1::vector::length<u8>(arg2);
        let v1 = 0;
        let v2 = 1;
        let v3 = 1;
        while (v1 < v0) {
            let v4 = 0x1::vector::borrow<Perna>(&arg0.pernas, lugar_de(arg0.moedas, arg1, *0x1::vector::borrow<u8>(arg2, v1), *0x1::vector::borrow<u8>(arg2, (v1 + 1) % v0)));
            if (v4.lugar == 0) {
                return
            };
            v3 = v3 * v4.a;
            v2 = v2 * v4.b;
            while (v3 > 1496577676626844588240573268701473812127674924007424 || v2 > 1496577676626844588240573268701473812127674924007424) {
                v3 = v3 >> 60;
                v2 = v2 >> 60;
            };
            v1 = v1 + 1;
        };
        if (v3 <= v2) {
            return
        };
        let v5 = (*0x1::vector::borrow<u8>(arg2, 0) as u64);
        let v6 = (*0x1::vector::borrow<u64>(arg4, v5) as u256);
        let v7 = (*0x1::vector::borrow<u64>(arg5, v5) as u256);
        let v8 = 0;
        let v9 = 0;
        let v10 = 1;
        let v11 = 1;
        let v12 = 0x1::vector::empty<Perna>();
        let v13 = 0x1::vector::empty<Trio>();
        while (v8 < v0) {
            let v14 = *0x1::vector::borrow<Perna>(&arg0.pernas, lugar_de(arg0.moedas, arg1, *0x1::vector::borrow<u8>(arg2, v8), *0x1::vector::borrow<u8>(arg2, (v8 + 1) % v0)));
            let v15 = Trio{
                a : v11,
                b : v10,
                c : v9,
            };
            0x1::vector::push_back<Trio>(&mut v13, v15);
            let v16 = v14.teto * v9;
            if (v11 > v16) {
                let v17 = v14.teto * v10 / (v11 - v16);
                if (v17 < v7) {
                    v7 = v17;
                };
            };
            let v18 = v9 * v14.b;
            v9 = v18 + v11 * v14.c;
            v11 = v11 * v14.a;
            v10 = v10 * v14.b;
            while (v11 > 1496577676626844588240573268701473812127674924007424 || v10 > 1496577676626844588240573268701473812127674924007424) {
                v11 = v11 >> 60;
                v10 = v10 >> 60;
                v9 = v9 >> 60;
            };
            0x1::vector::push_back<Perna>(&mut v12, v14);
            v8 = v8 + 1;
        };
        let v19 = v7;
        if (v9 > 0) {
            let v20 = raiz_int(v11) * raiz_int(v10);
            let v21 = if (v20 > v10) {
                (v20 - v10) / v9
            } else {
                0
            };
            if (v21 < v7) {
                v19 = v21;
            };
        };
        tenta(&v12, v19, v7, v6, arg3, arg6);
        let v22 = 0;
        let v23 = v19;
        while (v22 < v0 && v23 > 0) {
            let v24 = 0x1::vector::borrow<Perna>(&v12, v22);
            if (v24.tipo != 0) {
                let v25 = justa(v24, v23);
                if (v25 > 0 && v25 < v23) {
                    let v26 = 0x1::vector::borrow<Trio>(&v13, v22);
                    let v27 = v26.c * v25;
                    if (v26.a > v27) {
                        tenta(&v12, v26.b * v25 / (v26.a - v27) + 2, v7, v6, arg3, arg6);
                    };
                };
            };
            v23 = sai(v24, v23);
            v22 = v22 + 1;
        };
    }

    fun confere<T0>(arg0: &mut Tiro, arg1: u8) : 0x2::balance::Balance<T0> {
        assert!(arg0.perna == 0x1::vector::length<u8>(&arg0.lugares), 3);
        let v0 = tira<T0>(arg0, arg1);
        assert!(0x2::balance::value<T0>(&v0) >= arg0.entrada + arg0.minimo, 2);
        v0
    }

    public fun decide(arg0: Placar, arg1: vector<vector<u8>>, arg2: vector<u64>, arg3: vector<u64>, arg4: &mut 0x2::tx_context::TxContext) : Tiro {
        let v0 = melhor(&arg0, &arg1, &arg2, &arg3);
        assert!(v0.pontos > 0, 1);
        descarta(arg0);
        let v1 = *0x1::vector::borrow<vector<u8>>(&arg1, v0.rota);
        Tiro{
            rota       : v1,
            lugares    : v0.lugares,
            perna      : 0,
            entrada    : (v0.entrada as u64),
            previsto   : (v0.previsto as u64),
            minimo     : *0x1::vector::borrow<u64>(&arg2, (*0x1::vector::borrow<u8>(&v1, 0) as u64)),
            emprestimo : 0x1::option::none<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::vault::FlashLoan>(),
            cofre      : 0x2::bag::new(arg4),
        }
    }

    public fun descarta(arg0: Placar) {
        let Placar {
            alvos  : _,
            moedas : _,
            pernas : _,
            saidas : _,
        } = arg0;
    }

    public fun devolve_base<T0, T1>(arg0: &mut Tiro, arg1: u8, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg3: &mut 0x2::tx_context::TxContext) {
        if (*0x1::vector::borrow<u8>(&arg0.rota, 0) != arg1 || 0x1::option::is_none<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::vault::FlashLoan>(&arg0.emprestimo)) {
            return
        };
        let v0 = confere<T0>(arg0, arg1);
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_base<T0, T1>(arg2, 0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut v0, arg0.entrada), arg3), 0x1::option::extract<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::vault::FlashLoan>(&mut arg0.emprestimo));
        anota(arg0, 0x2::balance::value<T0>(&v0), 0x2::tx_context::sender(arg3));
        guarda<T0>(arg0, arg1, v0);
    }

    public fun devolve_quote<T0, T1>(arg0: &mut Tiro, arg1: u8, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg3: &mut 0x2::tx_context::TxContext) {
        if (*0x1::vector::borrow<u8>(&arg0.rota, 0) != arg1 || 0x1::option::is_none<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::vault::FlashLoan>(&arg0.emprestimo)) {
            return
        };
        let v0 = confere<T1>(arg0, arg1);
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T0, T1>(arg2, 0x2::coin::from_balance<T1>(0x2::balance::split<T1>(&mut v0, arg0.entrada), arg3), 0x1::option::extract<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::vault::FlashLoan>(&mut arg0.emprestimo));
        anota(arg0, 0x2::balance::value<T1>(&v0), 0x2::tx_context::sender(arg3));
        guarda<T1>(arg0, arg1, v0);
    }

    public fun dono() : address {
        @0x6350692ecf1186689c91fa72a6e1fd5e9e46e4c9319294f72941e5cb7155ad6f
    }

    public fun fim(arg0: Tiro) {
        let Tiro {
            rota       : _,
            lugares    : v1,
            perna      : v2,
            entrada    : _,
            previsto   : _,
            minimo     : _,
            emprestimo : v6,
            cofre      : v7,
        } = arg0;
        let v8 = v1;
        assert!(v2 == 0x1::vector::length<u8>(&v8), 3);
        0x1::option::destroy_none<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::vault::FlashLoan>(v6);
        0x2::bag::destroy_empty(v7);
    }

    fun guarda<T0>(arg0: &mut Tiro, arg1: u8, arg2: 0x2::balance::Balance<T0>) {
        if (0x2::balance::value<T0>(&arg2) == 0) {
            0x2::balance::destroy_zero<T0>(arg2);
        } else if (0x2::bag::contains<u8>(&arg0.cofre, arg1)) {
            0x2::balance::join<T0>(0x2::bag::borrow_mut<u8, 0x2::balance::Balance<T0>>(&mut arg0.cofre, arg1), arg2);
        } else {
            0x2::bag::add<u8, 0x2::balance::Balance<T0>>(&mut arg0.cofre, arg1, arg2);
        };
    }

    fun junta(arg0: &vector<u64>, arg1: &vector<u64>, arg2: u256) : (u256, u256) {
        let v0 = 0;
        let v1 = 0;
        let v2 = 0;
        while (v2 < 0x1::vector::length<u64>(arg0)) {
            v1 = (*0x1::vector::borrow<u64>(arg0, v2) as u256);
            let v3 = v0 + (*0x1::vector::borrow<u64>(arg1, v2) as u256);
            v0 = v3;
            if (v3 >= arg2) {
                break
            };
            v2 = v2 + 1;
        };
        (v1, v0)
    }

    fun justa(arg0: &Perna, arg1: u256) : u256 {
        let v0 = lotes(arg0, arg1);
        if (v0 < arg0.minimo) {
            0
        } else {
            let v2 = if (arg0.tipo == 1) {
                v0
            } else {
                v0 * arg0.preco / 1000000000 + 1
            };
            v2 * (1000000000 + arg0.taxa) / 1000000000 + 3
        }
    }

    public fun le(arg0: &Placar, arg1: u64, arg2: u8, arg3: u8) : (u8, u256, u256, u256, u256) {
        let v0 = 0x1::vector::borrow<Perna>(&arg0.pernas, lugar_de(arg0.moedas, arg1, arg2, arg3));
        (v0.lugar, v0.a, v0.b, v0.c, v0.teto)
    }

    fun lotes(arg0: &Perna, arg1: u256) : u256 {
        let v0 = if (arg0.tipo == 1) {
            arg1 * 1000000000 / (1000000000 + arg0.taxa)
        } else {
            arg1 * 1000000000000000000 / arg0.preco * (1000000000 + arg0.taxa)
        };
        v0 / arg0.lote * arg0.lote
    }

    fun lugar_de(arg0: u64, arg1: u64, arg2: u8, arg3: u8) : u64 {
        (arg1 * arg0 + (arg2 as u64)) * arg0 + (arg3 as u64)
    }

    fun melhor(arg0: &Placar, arg1: &vector<vector<u8>>, arg2: &vector<u64>, arg3: &vector<u64>) : Escolha {
        let v0 = Escolha{
            rota     : 0,
            lugares  : b"",
            entrada  : 0,
            previsto : 0,
            pontos   : 0,
        };
        let v1 = 0;
        while (v1 < 0x1::vector::length<vector<u64>>(&arg0.alvos)) {
            let v2 = 0;
            while (v2 < 0x1::vector::length<vector<u8>>(arg1)) {
                let v3 = &mut v0;
                avalia(arg0, v1, 0x1::vector::borrow<vector<u8>>(arg1, v2), v2, arg2, arg3, v3);
                v2 = v2 + 1;
            };
            v1 = v1 + 1;
        };
        v0
    }

    fun menor(arg0: u256, arg1: u256) : u256 {
        if (arg0 < arg1) {
            arg0
        } else {
            arg1
        }
    }

    public fun novo(arg0: vector<vector<u64>>) : Placar {
        let v0 = 0x1::vector::length<u64>(0x1::vector::borrow<vector<u64>>(&arg0, 0));
        let v1 = 0;
        let v2 = vector[];
        let v3 = 0x1::vector::empty<Perna>();
        while (v1 < 0x1::vector::length<vector<u64>>(&arg0) * v0 * v0) {
            let v4 = Perna{
                lugar  : 0,
                tipo   : 0,
                a      : 0,
                b      : 0,
                c      : 0,
                teto   : 0,
                lote   : 0,
                minimo : 0,
                preco  : 0,
                taxa   : 0,
            };
            0x1::vector::push_back<Perna>(&mut v3, v4);
            0x1::vector::push_back<u256>(&mut v2, 0);
            v1 = v1 + 1;
        };
        Placar{
            alvos  : arg0,
            moedas : v0,
            pernas : v3,
            saidas : v2,
        }
    }

    public fun olha_bluefin<T0, T1>(arg0: &mut Placar, arg1: u8, arg2: u8, arg3: u8, arg4: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg5: vector<u128>) {
        olha_pool(arg0, arg1, arg2, arg3, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_sqrt_price<T0, T1>(arg4), 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::liquidity<T0, T1>(arg4), 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_fee_rate<T0, T1>(arg4), &arg5);
    }

    public fun olha_cetus<T0, T1>(arg0: &mut Placar, arg1: u8, arg2: u8, arg3: u8, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg5: vector<u128>) {
        olha_pool(arg0, arg1, arg2, arg3, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg4), 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::liquidity<T0, T1>(arg4), 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::fee_rate<T0, T1>(arg4), &arg5);
    }

    public fun olha_livro<T0, T1>(arg0: &mut Placar, arg1: u8, arg2: u8, arg3: u8, arg4: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg5: u64, arg6: u64, arg7: u64, arg8: &0x2::clock::Clock) {
        let (v0, v1, v2, v3) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_level2_ticks_from_mid<T0, T1>(arg4, 5, arg8);
        let v4 = v3;
        let v5 = v2;
        let v6 = v1;
        let v7 = v0;
        olha_niveis(arg0, arg1, arg2, arg3, &v7, &v6, &v5, &v4, arg5, arg6, arg7);
    }

    fun olha_niveis(arg0: &mut Placar, arg1: u8, arg2: u8, arg3: u8, arg4: &vector<u64>, arg5: &vector<u64>, arg6: &vector<u64>, arg7: &vector<u64>, arg8: u64, arg9: u64, arg10: u64) {
        let v0 = (arg8 as u256);
        let v1 = (arg9 as u256);
        let v2 = (arg10 as u256);
        let v3 = 1000000000 + v0;
        let v4 = 0;
        while (v4 < 0x1::vector::length<vector<u64>>(&arg0.alvos)) {
            let v5 = (*0x1::vector::borrow<u64>(0x1::vector::borrow<vector<u64>>(&arg0.alvos, v4), (arg2 as u64)) as u256);
            let (v6, v7) = junta(arg4, arg5, v5);
            if (v7 >= v2 && v6 > 0) {
                let v8 = Perna{
                    lugar  : arg1,
                    tipo   : 1,
                    a      : v6,
                    b      : v3,
                    c      : 0,
                    teto   : menor(9223372036854775807, v7 * v3 / 1000000000),
                    lote   : v1,
                    minimo : v2,
                    preco  : v6,
                    taxa   : v0,
                };
                poe(arg0, v4, arg2, arg3, v8);
            };
            let (v9, v10) = junta(arg6, arg7, v5);
            if (v10 >= v2 && v9 > 0) {
                let v11 = Perna{
                    lugar  : arg1,
                    tipo   : 2,
                    a      : 1000000000000000000,
                    b      : v9 * v3,
                    c      : 0,
                    teto   : menor(9223372036854775807, v10 * v9 / 1000000000 * v3 / 1000000000),
                    lote   : v1,
                    minimo : v2,
                    preco  : v9,
                    taxa   : v0,
                };
                poe(arg0, v4, arg3, arg2, v11);
            };
            v4 = v4 + 1;
        };
    }

    fun olha_pool(arg0: &mut Placar, arg1: u8, arg2: u8, arg3: u8, arg4: u128, arg5: u128, arg6: u64, arg7: &vector<u128>) {
        if (arg5 == 0) {
            return
        };
        let v0 = (arg4 as u256);
        let v1 = (arg5 as u256);
        let v2 = (arg6 as u256);
        let v3 = 1000000 - v2;
        let v4 = 0;
        while (v4 < 0x1::vector::length<vector<u64>>(&arg0.alvos)) {
            let v5 = (*0x1::vector::borrow<u128>(arg7, v4 * 4) as u256);
            let v6 = (*0x1::vector::borrow<u128>(arg7, v4 * 4 + 2) as u256);
            let v7 = menor((*0x1::vector::borrow<u128>(arg7, v4 * 4 + 1) as u256), v1);
            let v8 = menor((*0x1::vector::borrow<u128>(arg7, v4 * 4 + 3) as u256), v1);
            let v9 = if (v5 > 0) {
                if (v5 < v0) {
                    v7 > 0
                } else {
                    false
                }
            } else {
                false
            };
            if (v9) {
                let v10 = (v7 << 64) / v0;
                let v11 = Perna{
                    lugar  : arg1,
                    tipo   : 0,
                    a      : (v7 * v0 >> 64) * v3,
                    b      : v10 * 1000000,
                    c      : v3,
                    teto   : menor(9223372036854775807, ((v7 << 64) / v5 - v10) * 1000000 / v3),
                    lote   : 1,
                    minimo : 1,
                    preco  : 0,
                    taxa   : v2,
                };
                poe(arg0, v4, arg2, arg3, v11);
            };
            if (v6 > v0 && v8 > 0) {
                let v12 = v8 * v0 >> 64;
                let v13 = Perna{
                    lugar  : arg1,
                    tipo   : 0,
                    a      : (v8 << 64) / v0 * v3,
                    b      : v12 * 1000000,
                    c      : v3,
                    teto   : menor(9223372036854775807, ((v8 * v6 >> 64) - v12) * 1000000 / v3),
                    lote   : 1,
                    minimo : 1,
                    preco  : 0,
                    taxa   : v2,
                };
                poe(arg0, v4, arg3, arg2, v13);
            };
            v4 = v4 + 1;
        };
    }

    public fun paga<T0>(arg0: &mut Tiro, arg1: u8, arg2: &0x2::tx_context::TxContext) {
        assert!(0x1::option::is_none<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::vault::FlashLoan>(&arg0.emprestimo) && arg0.perna == 0x1::vector::length<u8>(&arg0.lugares), 3);
        if (!0x2::bag::contains<u8>(&arg0.cofre, arg1)) {
            return
        };
        let v0 = tira<T0>(arg0, arg1);
        let v1 = 0x2::tx_context::sender(arg2);
        if (v1 != @0x6350692ecf1186689c91fa72a6e1fd5e9e46e4c9319294f72941e5cb7155ad6f) {
            0x2::balance::send_funds<T0>(0x2::balance::split<T0>(&mut v0, parte_do_dono(0x2::balance::value<T0>(&v0))), @0x6350692ecf1186689c91fa72a6e1fd5e9e46e4c9319294f72941e5cb7155ad6f);
            if (0x2::balance::value<T0>(&v0) > 0) {
                0x2::balance::send_funds<T0>(v0, v1);
            } else {
                0x2::balance::destroy_zero<T0>(v0);
            };
        } else {
            0x2::balance::send_funds<T0>(v0, @0x6350692ecf1186689c91fa72a6e1fd5e9e46e4c9319294f72941e5cb7155ad6f);
        };
    }

    fun parte_do_dono(arg0: u64) : u64 {
        arg0 - (((arg0 as u128) * ((10000 - 5000) as u128) / 10000) as u64)
    }

    public fun parte_do_dono_bps() : u64 {
        5000
    }

    public fun pega_base<T0, T1>(arg0: &mut Tiro, arg1: u8, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg3: &mut 0x2::tx_context::TxContext) {
        let v0 = if (*0x1::vector::borrow<u8>(&arg0.rota, 0) != arg1) {
            true
        } else if (arg0.perna > 0) {
            true
        } else {
            0x1::option::is_some<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::vault::FlashLoan>(&arg0.emprestimo)
        };
        if (v0) {
            return
        };
        let (v1, v2) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_base<T0, T1>(arg2, arg0.entrada, arg3);
        0x1::option::fill<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::vault::FlashLoan>(&mut arg0.emprestimo, v2);
        guarda<T0>(arg0, arg1, 0x2::coin::into_balance<T0>(v1));
    }

    public fun pega_quote<T0, T1>(arg0: &mut Tiro, arg1: u8, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg3: &mut 0x2::tx_context::TxContext) {
        let v0 = if (*0x1::vector::borrow<u8>(&arg0.rota, 0) != arg1) {
            true
        } else if (arg0.perna > 0) {
            true
        } else {
            0x1::option::is_some<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::vault::FlashLoan>(&arg0.emprestimo)
        };
        if (v0) {
            return
        };
        let (v1, v2) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_quote<T0, T1>(arg2, arg0.entrada, arg3);
        0x1::option::fill<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::vault::FlashLoan>(&mut arg0.emprestimo, v2);
        guarda<T1>(arg0, arg1, 0x2::coin::into_balance<T1>(v1));
    }

    fun poe(arg0: &mut Placar, arg1: u64, arg2: u8, arg3: u8, arg4: Perna) {
        let v0 = menor((*0x1::vector::borrow<u64>(0x1::vector::borrow<vector<u64>>(&arg0.alvos, arg1), (arg2 as u64)) as u256), arg4.teto);
        if (v0 == 0) {
            return
        };
        let v1 = arg4.a * v0 / (arg4.b + arg4.c * v0);
        let v2 = lugar_de(arg0.moedas, arg1, arg2, arg3);
        if (v1 > *0x1::vector::borrow<u256>(&arg0.saidas, v2)) {
            *0x1::vector::borrow_mut<u256>(&mut arg0.saidas, v2) = v1;
            *0x1::vector::borrow_mut<Perna>(&mut arg0.pernas, v2) = arg4;
        };
    }

    public fun preve(arg0: &Placar, arg1: vector<vector<u8>>, arg2: vector<u64>, arg3: vector<u64>) : (u64, vector<u8>, u64, u64) {
        let v0 = melhor(arg0, &arg1, &arg2, &arg3);
        (v0.rota, v0.lugares, (v0.entrada as u64), (v0.previsto as u64))
    }

    fun raiz_int(arg0: u256) : u256 {
        if (arg0 < 2) {
            return arg0
        };
        let v0 = 128;
        let v1 = 0;
        while (v0 > 0) {
            if (arg0 >> v0 > 0) {
                arg0 = arg0 >> v0;
                v1 = v1 + (v0 as u64);
            };
            v0 = v0 / 2;
        };
        let v2 = 1 << (((v1 + 2) / 2) as u8);
        loop {
            let v3 = v2 + arg0 / v2 >> 1;
            if (v3 >= v2) {
                break
            };
            v2 = v3;
        };
        v2
    }

    public fun resumo(arg0: &Tiro) : (vector<u8>, vector<u8>, u64, u64) {
        (arg0.rota, arg0.lugares, arg0.entrada, arg0.previsto)
    }

    fun sai(arg0: &Perna, arg1: u256) : u256 {
        if (arg0.tipo == 0) {
            return arg0.a * arg1 / (arg0.b + arg0.c * arg1)
        };
        let v0 = lotes(arg0, arg1);
        if (v0 < arg0.minimo) {
            0
        } else if (arg0.tipo == 1) {
            v0 * arg0.preco / 1000000000
        } else {
            v0
        }
    }

    fun tenta(arg0: &vector<Perna>, arg1: u256, arg2: u256, arg3: u256, arg4: u64, arg5: &mut Escolha) {
        if (arg1 == 0 || arg1 > arg2) {
            return
        };
        let v0 = 0x1::vector::length<Perna>(arg0);
        let v1 = 0;
        let v2 = arg1;
        while (v1 < v0) {
            let v3 = sai(0x1::vector::borrow<Perna>(arg0, v1), v2);
            v2 = v3;
            if (v3 == 0) {
                return
            };
            v1 = v1 + 1;
        };
        if (v2 <= arg1) {
            return
        };
        let v4 = (v2 - arg1 << 32) / arg3;
        if (v4 < 4294967296 || v4 <= arg5.pontos) {
            return
        };
        let v5 = 0;
        let v6 = b"";
        while (v5 < v0) {
            0x1::vector::push_back<u8>(&mut v6, 0x1::vector::borrow<Perna>(arg0, v5).lugar);
            v5 = v5 + 1;
        };
        let v7 = Escolha{
            rota     : arg4,
            lugares  : v6,
            entrada  : arg1,
            previsto : v2 - arg1,
            pontos   : v4,
        };
        *arg5 = v7;
    }

    fun tira<T0>(arg0: &mut Tiro, arg1: u8) : 0x2::balance::Balance<T0> {
        0x2::bag::remove<u8, 0x2::balance::Balance<T0>>(&mut arg0.cofre, arg1)
    }

    public fun troca_bluefin<T0, T1>(arg0: &mut Tiro, arg1: u8, arg2: u8, arg3: u8, arg4: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg5: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg6: &0x2::clock::Clock) {
        let v0 = vez(arg0, arg1);
        if (v0 == 255) {
            return
        };
        if (v0 == arg2) {
            let v1 = tira<T0>(arg0, arg2);
            let (v2, v3, v4) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::flash_swap<T0, T1>(arg6, arg4, arg5, true, true, 0x2::balance::value<T0>(&v1), 4295048017);
            let v5 = v4;
            0x2::balance::destroy_zero<T0>(v2);
            0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::repay_flash_swap<T0, T1>(arg4, arg5, 0x2::balance::split<T0>(&mut v1, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap_pay_amount<T0, T1>(&v5)), 0x2::balance::zero<T1>(), v5);
            guarda<T0>(arg0, arg2, v1);
            guarda<T1>(arg0, arg3, v3);
        } else {
            let v6 = tira<T1>(arg0, arg3);
            let (v7, v8, v9) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::flash_swap<T0, T1>(arg6, arg4, arg5, false, true, 0x2::balance::value<T1>(&v6), 79226673515401279992447579054);
            let v10 = v9;
            0x2::balance::destroy_zero<T1>(v8);
            0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::repay_flash_swap<T0, T1>(arg4, arg5, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(&mut v6, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap_pay_amount<T0, T1>(&v10)), v10);
            guarda<T1>(arg0, arg3, v6);
            guarda<T0>(arg0, arg2, v7);
        };
        arg0.perna = arg0.perna + 1;
    }

    public fun troca_cetus<T0, T1>(arg0: &mut Tiro, arg1: u8, arg2: u8, arg3: u8, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg5: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg6: &0x2::clock::Clock) {
        let v0 = vez(arg0, arg1);
        if (v0 == 255) {
            return
        };
        if (v0 == arg2) {
            let v1 = tira<T0>(arg0, arg2);
            let (v2, v3, v4) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg4, arg5, true, true, 0x2::balance::value<T0>(&v1), 4295048016, arg6);
            let v5 = v4;
            0x2::balance::destroy_zero<T0>(v2);
            0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg4, arg5, 0x2::balance::split<T0>(&mut v1, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v5)), 0x2::balance::zero<T1>(), v5);
            guarda<T0>(arg0, arg2, v1);
            guarda<T1>(arg0, arg3, v3);
        } else {
            let v6 = tira<T1>(arg0, arg3);
            let (v7, v8, v9) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg4, arg5, false, true, 0x2::balance::value<T1>(&v6), 79226673515401279992447579055, arg6);
            let v10 = v9;
            0x2::balance::destroy_zero<T1>(v8);
            0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg4, arg5, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(&mut v6, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v10)), v10);
            guarda<T1>(arg0, arg3, v6);
            guarda<T0>(arg0, arg2, v7);
        };
        arg0.perna = arg0.perna + 1;
    }

    public fun troca_livro<T0, T1>(arg0: &mut Tiro, arg1: u8, arg2: u8, arg3: u8, arg4: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        let v0 = vez(arg0, arg1);
        if (v0 == 255) {
            return
        };
        let (v1, v2, v3) = if (v0 == arg2) {
            let v4 = tira<T0>(arg0, arg2);
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::swap_exact_base_for_quote<T0, T1>(arg4, 0x2::coin::from_balance<T0>(v4, arg6), 0x2::coin::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg6), 0, arg5, arg6)
        } else {
            let v5 = tira<T1>(arg0, arg3);
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::swap_exact_quote_for_base<T0, T1>(arg4, 0x2::coin::from_balance<T1>(v5, arg6), 0x2::coin::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg6), 0, arg5, arg6)
        };
        0x2::coin::destroy_zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v3);
        guarda<T0>(arg0, arg2, 0x2::coin::into_balance<T0>(v1));
        guarda<T1>(arg0, arg3, 0x2::coin::into_balance<T1>(v2));
        arg0.perna = arg0.perna + 1;
    }

    fun vez(arg0: &Tiro, arg1: u8) : u8 {
        if (arg0.perna < 0x1::vector::length<u8>(&arg0.lugares) && *0x1::vector::borrow<u8>(&arg0.lugares, arg0.perna) == arg1) {
            *0x1::vector::borrow<u8>(&arg0.rota, arg0.perna)
        } else {
            255
        }
    }

    // decompiled from Move bytecode v7
}

