module 0x8b740c1cf1ed12ac1beced0ae600a2df151696545e40af16993aaaab9fe3d0::poker_draft {
    public fun three_card_gross_return_bps(arg0: u8) : u64 {
        if (arg0 == 1) {
            190
        } else {
            0
        }
    }

    public fun video_poker_gross_return_bps(arg0: u8) : u64 {
        if (arg0 == 1) {
            125
        } else if (arg0 == 2) {
            200
        } else if (arg0 == 3) {
            263
        } else if (arg0 == 4 || arg0 == 5) {
            281
        } else if (arg0 == 6) {
            300
        } else {
            let v1 = if (arg0 == 7) {
                true
            } else if (arg0 == 8) {
                true
            } else {
                arg0 == 9
            };
            if (v1) {
                313
            } else {
                0
            }
        }
    }

    // decompiled from Move bytecode v7
}

