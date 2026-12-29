module 0x8714d3f04af9d083a818a3adad36309d2fe97d9dffd37954b112ef96e783b203::init {
    struct INIT has drop {
        dummy_field: bool,
    }

    fun init(arg0: INIT, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x8714d3f04af9d083a818a3adad36309d2fe97d9dffd37954b112ef96e783b203::config::new<INIT>(&arg0, arg1);
        0x8714d3f04af9d083a818a3adad36309d2fe97d9dffd37954b112ef96e783b203::authority::create_package_admin_cap_and_keep<INIT>(&arg0, 0x8714d3f04af9d083a818a3adad36309d2fe97d9dffd37954b112ef96e783b203::config::borrow_mut_id(&mut v0), arg1);
        0x8714d3f04af9d083a818a3adad36309d2fe97d9dffd37954b112ef96e783b203::vault::create_vault_and_share<INIT>(&arg0, 0x8714d3f04af9d083a818a3adad36309d2fe97d9dffd37954b112ef96e783b203::config::borrow_mut_id(&mut v0), arg1);
        0x2::transfer::public_share_object<0x8714d3f04af9d083a818a3adad36309d2fe97d9dffd37954b112ef96e783b203::config::Config>(v0);
        0x2::package::claim_and_keep<INIT>(arg0, arg1);
    }

    // decompiled from Move bytecode v7
}

