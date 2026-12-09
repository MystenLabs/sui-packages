module 0x89aea622e7bb3bdd598bde87dde40ee31c9eed4971b9546e23ec83de3c48bbba::pricing_config {
    struct PricingConfig has store {
        use_pyth_spot_for_forward: bool,
        pyth_spot_freshness_ms: u64,
        block_scholes_price_freshness_ms: u64,
        block_scholes_svi_freshness_ms: u64,
    }

    public(friend) fun bs_age(arg0: &PricingConfig) : u64 {
        arg0.block_scholes_price_freshness_ms
    }

    public(friend) fun new() : PricingConfig {
        PricingConfig{
            use_pyth_spot_for_forward        : true,
            pyth_spot_freshness_ms           : 2000,
            block_scholes_price_freshness_ms : 2000,
            block_scholes_svi_freshness_ms   : 60000,
        }
    }

    public(friend) fun py_age(arg0: &PricingConfig) : u64 {
        arg0.pyth_spot_freshness_ms
    }

    public(friend) fun py_fwd(arg0: &PricingConfig) : bool {
        arg0.use_pyth_spot_for_forward
    }

    public(friend) fun st_bpf(arg0: &mut PricingConfig, arg1: u64) {
        0x89aea622e7bb3bdd598bde87dde40ee31c9eed4971b9546e23ec83de3c48bbba::config_constants::ck_bsa(arg1);
        arg0.block_scholes_price_freshness_ms = arg1;
    }

    public(friend) fun st_bsf(arg0: &mut PricingConfig, arg1: u64) {
        0x89aea622e7bb3bdd598bde87dde40ee31c9eed4971b9546e23ec83de3c48bbba::config_constants::ck_svi(arg1);
        arg0.block_scholes_svi_freshness_ms = arg1;
    }

    public(friend) fun st_psf(arg0: &mut PricingConfig, arg1: u64) {
        0x89aea622e7bb3bdd598bde87dde40ee31c9eed4971b9546e23ec83de3c48bbba::config_constants::ck_pya(arg1);
        arg0.pyth_spot_freshness_ms = arg1;
    }

    public(friend) fun st_upf(arg0: &mut PricingConfig, arg1: bool) {
        arg0.use_pyth_spot_for_forward = arg1;
    }

    public(friend) fun sv_age(arg0: &PricingConfig) : u64 {
        arg0.block_scholes_svi_freshness_ms
    }

    // decompiled from Move bytecode v7
}

