module 0x6171f25a4edef8f0a9124c3a4af9b2fc7d83c9e72ab920a2dd7d40c69690d4d6::site_archive {
    struct SiteArchive has key {
        id: 0x2::object::UID,
        version: vector<u8>,
        file_count: u64,
        total_bytes: u64,
        content_sha256: vector<u8>,
    }

    struct ManifestKey has copy, drop, store {
        dummy_field: bool,
    }

    struct ChunkKey has copy, drop, store {
        path: vector<u8>,
        index: u64,
    }

    public fun content_sha256(arg0: &SiteArchive) : vector<u8> {
        arg0.content_sha256
    }

    public fun create_archive(arg0: vector<u8>, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = new_archive(arg0, arg1);
        0x2::transfer::transfer<SiteArchive>(v0, 0x2::tx_context::sender(arg1));
    }

    public fun file_count(arg0: &SiteArchive) : u64 {
        arg0.file_count
    }

    public fun freeze_archive(arg0: SiteArchive) {
        let v0 = ManifestKey{dummy_field: false};
        assert!(0x2::dynamic_field::exists<ManifestKey>(&arg0.id, v0), 4);
        0x2::transfer::freeze_object<SiteArchive>(arg0);
    }

    public fun has_chunk(arg0: &SiteArchive, arg1: vector<u8>, arg2: u64) : bool {
        let v0 = ChunkKey{
            path  : arg1,
            index : arg2,
        };
        0x2::dynamic_field::exists<ChunkKey>(&arg0.id, v0)
    }

    public fun has_manifest(arg0: &SiteArchive) : bool {
        let v0 = ManifestKey{dummy_field: false};
        0x2::dynamic_field::exists<ManifestKey>(&arg0.id, v0)
    }

    public fun new_archive(arg0: vector<u8>, arg1: &mut 0x2::tx_context::TxContext) : SiteArchive {
        SiteArchive{
            id             : 0x2::object::new(arg1),
            version        : arg0,
            file_count     : 0,
            total_bytes    : 0,
            content_sha256 : b"",
        }
    }

    public fun set_manifest(arg0: &mut SiteArchive, arg1: vector<u8>, arg2: u64, arg3: u64, arg4: vector<u8>) {
        let v0 = ManifestKey{dummy_field: false};
        if (0x2::dynamic_field::exists<ManifestKey>(&arg0.id, v0)) {
            *0x2::dynamic_field::borrow_mut<ManifestKey, vector<u8>>(&mut arg0.id, v0) = arg1;
        } else {
            0x2::dynamic_field::add<ManifestKey, vector<u8>>(&mut arg0.id, v0, arg1);
        };
        arg0.file_count = arg2;
        arg0.total_bytes = arg3;
        arg0.content_sha256 = arg4;
    }

    public fun total_bytes(arg0: &SiteArchive) : u64 {
        arg0.total_bytes
    }

    public fun upload_chunk(arg0: &mut SiteArchive, arg1: vector<u8>, arg2: u64, arg3: vector<u8>) {
        assert!(!0x1::vector::is_empty<u8>(&arg1), 5);
        assert!(!0x1::vector::is_empty<u8>(&arg3), 1);
        assert!(0x1::vector::length<u8>(&arg3) <= 14336, 2);
        let v0 = ChunkKey{
            path  : arg1,
            index : arg2,
        };
        assert!(!0x2::dynamic_field::exists<ChunkKey>(&arg0.id, v0), 3);
        0x2::dynamic_field::add<ChunkKey, vector<u8>>(&mut arg0.id, v0, arg3);
    }

    public fun version(arg0: &SiteArchive) : vector<u8> {
        arg0.version
    }

    // decompiled from Move bytecode v7
}

