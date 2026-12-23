module 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::kiosk_ops {
    public fun lock_item<T0: store + key>(arg0: &mut 0x2::kiosk::Kiosk, arg1: &0x2::kiosk::KioskOwnerCap, arg2: &0x2::transfer_policy::TransferPolicy<T0>, arg3: T0) {
        assert!(0x434b5bd8f6a7b05fede0ff46c6e511d71ea326ed38056e3bcd681d2d7c2a7879::personal_kiosk::is_personal(arg0), 9001);
        0x2::kiosk::lock<T0>(arg0, arg1, arg2, arg3);
    }

    public fun lock_item_personal<T0: store + key>(arg0: &mut 0x2::kiosk::Kiosk, arg1: &0x434b5bd8f6a7b05fede0ff46c6e511d71ea326ed38056e3bcd681d2d7c2a7879::personal_kiosk::PersonalKioskCap, arg2: &0x2::transfer_policy::TransferPolicy<T0>, arg3: T0) {
        0x2::kiosk::lock<T0>(arg0, 0x434b5bd8f6a7b05fede0ff46c6e511d71ea326ed38056e3bcd681d2d7c2a7879::personal_kiosk::borrow(arg1), arg2, arg3);
    }

    public(friend) fun take_item<T0: store + key>(arg0: &mut 0x2::kiosk::Kiosk, arg1: &0x2::kiosk::KioskOwnerCap, arg2: 0x2::object::ID, arg3: &0x2::transfer_policy::TransferPolicy<T0>, arg4: &mut 0x2::tx_context::TxContext) : T0 {
        if (!0x2::kiosk::is_locked(arg0, arg2)) {
            0x2::kiosk::take<T0>(arg0, arg1, arg2)
        } else {
            let (v1, v2) = 0x2::kiosk::purchase_with_cap<T0>(arg0, 0x2::kiosk::list_with_purchase_cap<T0>(arg0, arg1, arg2, 0, arg4), 0x2::coin::zero<0x2::sui::SUI>(arg4));
            let (_, _, _) = 0x2::transfer_policy::confirm_request<T0>(arg3, v2);
            v1
        }
    }

    public fun take_item_personal<T0: store + key>(arg0: &mut 0x2::kiosk::Kiosk, arg1: &0x434b5bd8f6a7b05fede0ff46c6e511d71ea326ed38056e3bcd681d2d7c2a7879::personal_kiosk::PersonalKioskCap, arg2: 0x2::object::ID, arg3: &0x2::transfer_policy::TransferPolicy<T0>, arg4: &mut 0x2::tx_context::TxContext) : T0 {
        take_item<T0>(arg0, 0x434b5bd8f6a7b05fede0ff46c6e511d71ea326ed38056e3bcd681d2d7c2a7879::personal_kiosk::borrow(arg1), arg2, arg3, arg4)
    }

    // decompiled from Move bytecode v7
}

