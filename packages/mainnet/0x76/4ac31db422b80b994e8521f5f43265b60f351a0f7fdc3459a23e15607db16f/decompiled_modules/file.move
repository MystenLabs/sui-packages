module 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file {
    struct File has copy, drop, store {
        blob: u256,
        hash: vector<u8>,
        until: u32,
    }

    public fun blob(arg0: &File) : u256 {
        arg0.blob
    }

    public fun hash(arg0: &File) : vector<u8> {
        arg0.hash
    }

    public fun is_none(arg0: &File) : bool {
        arg0.blob == 0
    }

    public fun new(arg0: u256, arg1: vector<u8>, arg2: u32) : File {
        assert!(0x1::vector::length<u8>(&arg1) == 32, 13906834260242726913);
        assert!(arg0 != 0, 13906834264537825283);
        File{
            blob  : arg0,
            hash  : arg1,
            until : arg2,
        }
    }

    public fun none() : File {
        File{
            blob  : 0,
            hash  : b"",
            until : 0,
        }
    }

    public(friend) fun renew(arg0: &mut File, arg1: u32) {
        if (arg1 > arg0.until) {
            arg0.until = arg1;
        };
    }

    public fun same(arg0: &File, arg1: &File) : bool {
        arg0.hash == arg1.hash && arg0.blob == arg1.blob
    }

    public fun until(arg0: &File) : u32 {
        arg0.until
    }

    // decompiled from Move bytecode v7
}

