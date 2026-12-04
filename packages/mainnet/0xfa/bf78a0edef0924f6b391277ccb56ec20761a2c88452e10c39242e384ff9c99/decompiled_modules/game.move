module 0xfabf78a0edef0924f6b391277ccb56ec20761a2c88452e10c39242e384ff9c99::game {
    entry fun play<T0>(arg0: &mut 0xfabf78a0edef0924f6b391277ccb56ec20761a2c88452e10c39242e384ff9c99::house::House<T0>, arg1: bool, arg2: &mut 0x2::coin::Coin<T0>, arg3: u64, arg4: u64, arg5: &0x2::random::Random, arg6: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::random::new_generator(arg5, arg6);
        let (_, _, _) = 0xfabf78a0edef0924f6b391277ccb56ec20761a2c88452e10c39242e384ff9c99::house::settle<T0>(arg0, arg2, arg3, arg4, arg1, 0x2::random::generate_bool(&mut v0), arg6);
    }

    // decompiled from Move bytecode v6
}

