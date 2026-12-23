module 0xb1e0242df1d0f762feeed0e54a9c694fa7517babf3e9ab02547a9bac941330d7::redeem {
    public fun execute_vaa_v1<T0>(arg0: &0xb1e0242df1d0f762feeed0e54a9c694fa7517babf3e9ab02547a9bac941330d7::state::State, arg1: 0x26efee2b51c911237888e5dc6702868abca3c7ac12c53f76ef8eba0697695e3d::complete_transfer_with_payload::RedeemerReceipt<T0>) {
        let (v0, v1, _) = 0x26efee2b51c911237888e5dc6702868abca3c7ac12c53f76ef8eba0697695e3d::complete_transfer_with_payload::redeem_coin<T0>(0xb1e0242df1d0f762feeed0e54a9c694fa7517babf3e9ab02547a9bac941330d7::state::emitter_cap(arg0), arg1);
        let v3 = v1;
        let v4 = 0xb1e0242df1d0f762feeed0e54a9c694fa7517babf3e9ab02547a9bac941330d7::message::deserialize(0x26efee2b51c911237888e5dc6702868abca3c7ac12c53f76ef8eba0697695e3d::transfer_with_payload::payload(&v3));
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(v0, 0x5306f64e312b581766351c07af79c72fcb1cd25147157fdc2f8ad76de9a3fb6a::external_address::to_address(0xb1e0242df1d0f762feeed0e54a9c694fa7517babf3e9ab02547a9bac941330d7::message::recipient(&v4)));
    }

    // decompiled from Move bytecode v7
}

