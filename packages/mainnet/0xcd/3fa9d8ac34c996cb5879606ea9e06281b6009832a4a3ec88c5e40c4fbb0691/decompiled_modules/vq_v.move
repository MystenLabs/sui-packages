module 0xcd3fa9d8ac34c996cb5879606ea9e06281b6009832a4a3ec88c5e40c4fbb0691::vq_v {
    public fun v<T0, T1>(arg0: &mut 0xcd3fa9d8ac34c996cb5879606ea9e06281b6009832a4a3ec88c5e40c4fbb0691::hz::Ht, arg1: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg2: bool) {
        let v0 = if (arg2) {
            4295048017
        } else {
            79226673515401279992447579054
        };
        let v1 = 0;
        while (v1 < 0xcd3fa9d8ac34c996cb5879606ea9e06281b6009832a4a3ec88c5e40c4fbb0691::hz::cn(arg0)) {
            let v2 = 0xcd3fa9d8ac34c996cb5879606ea9e06281b6009832a4a3ec88c5e40c4fbb0691::hz::ra(arg0, v1);
            if (v2 > 0) {
                let v3 = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::compute_swap_result<T0, T1>(arg1, arg2, true, v0, v2);
                0xcd3fa9d8ac34c996cb5879606ea9e06281b6009832a4a3ec88c5e40c4fbb0691::hz::sr(arg0, v1, 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::get_state_amount_calculated(&v3));
            };
            v1 = v1 + 1;
        };
        0xcd3fa9d8ac34c996cb5879606ea9e06281b6009832a4a3ec88c5e40c4fbb0691::hz::np(arg0, 0x2::object::id<0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>>(arg1), arg2);
    }

    // decompiled from Move bytecode v7
}

