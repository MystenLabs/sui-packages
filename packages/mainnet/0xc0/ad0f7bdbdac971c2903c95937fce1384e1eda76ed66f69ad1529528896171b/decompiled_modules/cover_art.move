module 0xc0ad0f7bdbdac971c2903c95937fce1384e1eda76ed66f69ad1529528896171b::cover_art {
    struct CoverArt has copy, drop, store {
        still_blob_id: u256,
        animated_blob_id: 0x1::option::Option<u256>,
    }

    public fun animated_blob_id(arg0: &CoverArt) : 0x1::option::Option<u256> {
        arg0.animated_blob_id
    }

    public fun new(arg0: u256, arg1: 0x1::option::Option<u256>) : CoverArt {
        CoverArt{
            still_blob_id    : arg0,
            animated_blob_id : arg1,
        }
    }

    public fun still_blob_id(arg0: &CoverArt) : u256 {
        arg0.still_blob_id
    }

    // decompiled from Move bytecode v7
}

