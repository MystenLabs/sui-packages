module 0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::salon {
    struct Salon has key {
        id: 0x2::object::UID,
        admin: address,
        membres: 0x2::vec_set::VecSet<address>,
        epoque: u64,
        prochain: u64,
        nom: vector<u8>,
        derniere_activite_ms: u64,
        ferme: bool,
        nb_champs: u64,
        expire_max_epoque: u64,
    }

    struct CleMembre has copy, drop, store {
        membre: address,
        epoque: u64,
    }

    struct CleArrivee has copy, drop, store {
        membre: address,
    }

    struct CleBillet has copy, drop, store {
        numero: u64,
    }

    struct CleFinEpoque has copy, drop, store {
        epoque: u64,
    }

    struct ClePhoto has copy, drop, store {
        v: u8,
    }

    struct CleDeparts has copy, drop, store {
        dummy_field: bool,
    }

    struct Billet has drop, store {
        auteur: address,
        epoque: u64,
        horodatage_ms: u64,
        expire_ms: u64,
        payload: vector<u8>,
    }

    struct SalonCree has copy, drop {
        salon: 0x2::object::ID,
        admin: address,
    }

    struct MembreAjoute has copy, drop {
        salon: 0x2::object::ID,
        membre: address,
        epoque: u64,
    }

    struct MembreRetire has copy, drop {
        salon: 0x2::object::ID,
        membre: address,
        depart_volontaire: bool,
    }

    struct EnveloppeDeposee has copy, drop {
        salon: 0x2::object::ID,
        membre: address,
        epoque: u64,
    }

    struct EnveloppeEffacee has copy, drop {
        salon: 0x2::object::ID,
        membre: address,
        epoque: u64,
    }

    struct NouvelleEpoque has copy, drop {
        salon: 0x2::object::ID,
        epoque: u64,
    }

    struct BilletPublie has copy, drop {
        salon: 0x2::object::ID,
        numero: u64,
        auteur: address,
        octets: u64,
        credits: u64,
        expire_ms: u64,
    }

    struct BilletEfface has copy, drop {
        salon: 0x2::object::ID,
        numero: u64,
    }

    struct PhotoChangee has copy, drop {
        salon: 0x2::object::ID,
        presente: bool,
    }

    struct SalonFerme has copy, drop {
        salon: 0x2::object::ID,
        inactif: bool,
    }

    struct SalonDetruit has copy, drop {
        salon: 0x2::object::ID,
    }

    public fun a_billet(arg0: &Salon, arg1: u64) : bool {
        let v0 = CleBillet{numero: arg1};
        0x2::dynamic_field::exists<CleBillet>(&arg0.id, v0)
    }

    public fun a_enveloppe(arg0: &Salon, arg1: address, arg2: u64) : bool {
        let v0 = CleMembre{
            membre : arg1,
            epoque : arg2,
        };
        0x2::dynamic_field::exists<CleMembre>(&arg0.id, v0)
    }

    public fun a_photo(arg0: &Salon) : bool {
        let v0 = ClePhoto{v: 0};
        0x2::dynamic_field::exists<ClePhoto>(&arg0.id, v0)
    }

    public fun accepter(arg0: &mut Salon, arg1: &0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::Config, arg2: &mut 0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::Compte, arg3: &0x2::tx_context::TxContext) {
        0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::verifier_version(arg1);
        let v0 = 0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::autoriser(arg2, arg3);
        assert!(!arg0.ferme, 113);
        assert!(0x2::vec_set::contains<address>(&arg0.membres, &v0), 101);
        assert!(0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::retirer_invitation(arg2, 0x2::object::id<Salon>(arg0)), 119);
        0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::ajouter_salon(arg2, 0x2::object::id<Salon>(arg0));
        0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::noter_activite(arg2, arg3);
    }

    public fun admin(arg0: &Salon) : address {
        arg0.admin
    }

    fun ajouter_champ<T0: copy + drop + store, T1: store>(arg0: &mut Salon, arg1: T0, arg2: T1) {
        0x2::dynamic_field::add<T0, T1>(&mut arg0.id, arg1, arg2);
        arg0.nb_champs = arg0.nb_champs + 1;
    }

    public fun arrivee(arg0: &Salon, arg1: address) : u64 {
        let v0 = CleArrivee{membre: arg1};
        *0x2::dynamic_field::borrow<CleArrivee, u64>(&arg0.id, v0)
    }

    public fun cle_a_changer(arg0: &Salon) : bool {
        let v0 = CleDeparts{dummy_field: false};
        0x2::dynamic_field::exists<CleDeparts>(&arg0.id, v0)
    }

    public fun definir_photo(arg0: &mut Salon, arg1: &0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::Config, arg2: &mut 0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::Compte, arg3: vector<u8>, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::verifier_version(arg1);
        verifier_admin(arg0, arg2, arg5);
        verifier_ouvert(arg0, arg1, arg4);
        let v0 = 0x1::vector::length<u8>(&arg3);
        assert!(v0 > 0 && v0 <= 12000, 112);
        let v1 = ClePhoto{v: 0};
        if (0x2::dynamic_field::exists<ClePhoto>(&arg0.id, v1)) {
            0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::verifier_relais_paie(arg1, arg5);
            retirer_champ<ClePhoto, vector<u8>>(arg0, v1);
        };
        ajouter_champ<ClePhoto, vector<u8>>(arg0, v1, arg3);
        0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::debiter(arg1, arg2, 0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::cout(arg1, v0), 4);
        0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::noter_activite(arg2, arg5);
        let v2 = PhotoChangee{
            salon    : 0x2::object::id<Salon>(arg0),
            presente : true,
        };
        0x2::event::emit<PhotoChangee>(v2);
    }

    public fun deposer_cle_epoque(arg0: &mut Salon, arg1: &0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::Config, arg2: &mut 0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::Compte, arg3: address, arg4: u64, arg5: vector<u8>, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::verifier_version(arg1);
        assert!(arg4 == arg0.epoque, 107);
        verifier_admin(arg0, arg2, arg7);
        verifier_ouvert(arg0, arg1, arg6);
        assert!(0x2::vec_set::contains<address>(&arg0.membres, &arg3), 101);
        poser_enveloppe(arg0, arg1, arg2, arg3, arg5, arg7);
        0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::noter_activite(arg2, arg7);
    }

    public fun derniere_activite_ms(arg0: &Salon) : u64 {
        arg0.derniere_activite_ms
    }

    public(friend) entry fun detruire(arg0: Salon, arg1: &0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::Config, arg2: &0x2::tx_context::TxContext) {
        0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::verifier_version(arg1);
        verifier_relais(arg1, arg2);
        assert!(arg0.ferme, 116);
        let v0 = ClePhoto{v: 0};
        if (0x2::dynamic_field::exists<ClePhoto>(&arg0.id, v0)) {
            let v1 = &mut arg0;
            retirer_champ<ClePhoto, vector<u8>>(v1, v0);
        };
        let v2 = CleDeparts{dummy_field: false};
        if (0x2::dynamic_field::exists<CleDeparts>(&arg0.id, v2)) {
            let v3 = CleDeparts{dummy_field: false};
            0x2::dynamic_field::remove<CleDeparts, u64>(&mut arg0.id, v3);
        };
        assert!(0x2::vec_set::length<address>(&arg0.membres) == 0 && arg0.nb_champs == 0, 117);
        let Salon {
            id                   : v4,
            admin                : _,
            membres              : _,
            epoque               : _,
            prochain             : _,
            nom                  : _,
            derniere_activite_ms : _,
            ferme                : _,
            nb_champs            : _,
            expire_max_epoque    : _,
        } = arg0;
        let v14 = v4;
        let v15 = SalonDetruit{salon: 0x2::object::uid_to_inner(&v14)};
        0x2::event::emit<SalonDetruit>(v15);
        0x2::object::delete(v14);
    }

    public(friend) entry fun effacer_billets(arg0: &mut Salon, arg1: &0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::Config, arg2: vector<u64>, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::verifier_version(arg1);
        verifier_relais(arg1, arg4);
        while (!0x1::vector::is_empty<u64>(&arg2)) {
            let v0 = 0x1::vector::pop_back<u64>(&mut arg2);
            let v1 = CleBillet{numero: v0};
            if (0x2::dynamic_field::exists<CleBillet>(&arg0.id, v1)) {
                let v2 = 0x2::dynamic_field::borrow<CleBillet, Billet>(&arg0.id, v1);
                if (arg0.ferme || v2.expire_ms <= 0x2::clock::timestamp_ms(arg3)) {
                    retirer_champ<CleBillet, Billet>(arg0, v1);
                    let v3 = BilletEfface{
                        salon  : 0x2::object::id<Salon>(arg0),
                        numero : v0,
                    };
                    0x2::event::emit<BilletEfface>(v3);
                };
            };
        };
    }

    public(friend) entry fun effacer_enveloppes(arg0: &mut Salon, arg1: &0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::Config, arg2: vector<address>, arg3: vector<u64>, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::verifier_version(arg1);
        verifier_relais(arg1, arg5);
        assert!(0x1::vector::length<address>(&arg2) == 0x1::vector::length<u64>(&arg3), 118);
        while (!0x1::vector::is_empty<address>(&arg2)) {
            let v0 = 0x1::vector::pop_back<address>(&mut arg2);
            let v1 = 0x1::vector::pop_back<u64>(&mut arg3);
            let v2 = CleMembre{
                membre : v0,
                epoque : v1,
            };
            let v3 = if (0x2::dynamic_field::exists<CleMembre>(&arg0.id, v2)) {
                if (arg0.ferme) {
                    true
                } else if (v1 < arg0.epoque && epoque_perimee(arg0, v1, 0x2::clock::timestamp_ms(arg4))) {
                    true
                } else {
                    v1 == arg0.epoque && !0x2::vec_set::contains<address>(&arg0.membres, &v0)
                }
            } else {
                false
            };
            if (v3) {
                retirer_champ<CleMembre, vector<u8>>(arg0, v2);
                let v4 = EnveloppeEffacee{
                    salon  : 0x2::object::id<Salon>(arg0),
                    membre : v0,
                    epoque : v1,
                };
                0x2::event::emit<EnveloppeEffacee>(v4);
            };
        };
    }

    public(friend) entry fun effacer_fins_epoque(arg0: &mut Salon, arg1: &0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::Config, arg2: vector<u64>, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::verifier_version(arg1);
        verifier_relais(arg1, arg4);
        while (!0x1::vector::is_empty<u64>(&arg2)) {
            let v0 = 0x1::vector::pop_back<u64>(&mut arg2);
            let v1 = CleFinEpoque{epoque: v0};
            if (0x2::dynamic_field::exists<CleFinEpoque>(&arg0.id, v1) && (arg0.ferme || epoque_perimee(arg0, v0, 0x2::clock::timestamp_ms(arg3)))) {
                retirer_champ<CleFinEpoque, u64>(arg0, v1);
            };
        };
    }

    fun enlever(arg0: &mut Salon, arg1: address, arg2: bool) {
        assert!(0x2::vec_set::contains<address>(&arg0.membres, &arg1), 101);
        0x2::vec_set::remove<address>(&mut arg0.membres, &arg1);
        let v0 = CleMembre{
            membre : arg1,
            epoque : arg0.epoque,
        };
        if (0x2::dynamic_field::exists<CleMembre>(&arg0.id, v0)) {
            let v1 = CleDeparts{dummy_field: false};
            if (0x2::dynamic_field::exists<CleDeparts>(&arg0.id, v1)) {
                let v2 = CleDeparts{dummy_field: false};
                let v3 = 0x2::dynamic_field::borrow_mut<CleDeparts, u64>(&mut arg0.id, v2);
                *v3 = *v3 + 1;
            } else {
                let v4 = CleDeparts{dummy_field: false};
                0x2::dynamic_field::add<CleDeparts, u64>(&mut arg0.id, v4, 1);
            };
        };
        let v5 = CleArrivee{membre: arg1};
        if (0x2::dynamic_field::exists<CleArrivee>(&arg0.id, v5)) {
            retirer_champ<CleArrivee, u64>(arg0, v5);
        };
        let v6 = MembreRetire{
            salon             : 0x2::object::id<Salon>(arg0),
            membre            : arg1,
            depart_volontaire : arg2,
        };
        0x2::event::emit<MembreRetire>(v6);
    }

    public fun epoque(arg0: &Salon) : u64 {
        arg0.epoque
    }

    fun epoque_du_payload(arg0: &vector<u8>) : u64 {
        (*0x1::vector::borrow<u8>(arg0, 2) as u64) << 24 | (*0x1::vector::borrow<u8>(arg0, 3) as u64) << 16 | (*0x1::vector::borrow<u8>(arg0, 4) as u64) << 8 | (*0x1::vector::borrow<u8>(arg0, 5) as u64)
    }

    fun epoque_perimee(arg0: &Salon, arg1: u64, arg2: u64) : bool {
        let v0 = CleFinEpoque{epoque: arg1};
        0x2::dynamic_field::exists<CleFinEpoque>(&arg0.id, v0) && *0x2::dynamic_field::borrow<CleFinEpoque, u64>(&arg0.id, v0) <= arg2
    }

    public fun est_ferme(arg0: &Salon) : bool {
        arg0.ferme
    }

    public fun est_membre(arg0: &Salon, arg1: address) : bool {
        0x2::vec_set::contains<address>(&arg0.membres, &arg1)
    }

    public fun expire_max_epoque(arg0: &Salon) : u64 {
        arg0.expire_max_epoque
    }

    public fun fermer(arg0: &mut Salon, arg1: &0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::Config, arg2: &0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::Compte, arg3: &0x2::tx_context::TxContext) {
        0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::verifier_version(arg1);
        verifier_admin(arg0, arg2, arg3);
        assert!(!arg0.ferme, 113);
        arg0.ferme = true;
        let v0 = SalonFerme{
            salon   : 0x2::object::id<Salon>(arg0),
            inactif : false,
        };
        0x2::event::emit<SalonFerme>(v0);
    }

    public(friend) entry fun fermer_inactif(arg0: &mut Salon, arg1: &0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::Config, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) {
        0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::verifier_version(arg1);
        verifier_relais(arg1, arg3);
        assert!(!arg0.ferme, 113);
        assert!(0x2::clock::timestamp_ms(arg2) >= arg0.derniere_activite_ms + 0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::inactivite_salon_ms(arg1), 115);
        arg0.ferme = true;
        let v0 = SalonFerme{
            salon   : 0x2::object::id<Salon>(arg0),
            inactif : true,
        };
        0x2::event::emit<SalonFerme>(v0);
    }

    fun inscrire(arg0: &mut Salon, arg1: address) {
        assert!(!0x2::vec_set::contains<address>(&arg0.membres, &arg1), 102);
        assert!(0x2::vec_set::length<address>(&arg0.membres) < 50, 103);
        0x2::vec_set::insert<address>(&mut arg0.membres, arg1);
        let v0 = CleArrivee{membre: arg1};
        if (0x2::dynamic_field::exists<CleArrivee>(&arg0.id, v0)) {
            retirer_champ<CleArrivee, u64>(arg0, v0);
        };
        let v1 = arg0.prochain;
        ajouter_champ<CleArrivee, u64>(arg0, v0, v1);
        let v2 = MembreAjoute{
            salon  : 0x2::object::id<Salon>(arg0),
            membre : arg1,
            epoque : arg0.epoque,
        };
        0x2::event::emit<MembreAjoute>(v2);
    }

    public fun inviter_epoque(arg0: &mut Salon, arg1: &0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::Config, arg2: &mut 0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::Compte, arg3: &mut 0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::Compte, arg4: u64, arg5: vector<u8>, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::verifier_version(arg1);
        assert!(arg4 == arg0.epoque, 107);
        verifier_admin(arg0, arg2, arg7);
        verifier_ouvert(arg0, arg1, arg6);
        let v0 = 0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::proprietaire(arg3);
        inscrire(arg0, v0);
        poser_enveloppe(arg0, arg1, arg2, v0, arg5, arg7);
        0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::ajouter_invitation(arg3, 0x2::object::id<Salon>(arg0), arg0.admin);
        0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::noter_activite(arg2, arg7);
        0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::noter_activite(arg3, arg7);
    }

    public(friend) entry fun liberer_absent(arg0: &mut Salon, arg1: &0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::Config, arg2: address, arg3: &0x2::tx_context::TxContext) {
        0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::verifier_version(arg1);
        verifier_relais(arg1, arg3);
        assert!(arg0.ferme, 116);
        let v0 = if (arg2 != arg0.admin) {
            if (0x2::vec_set::contains<address>(&arg0.membres, &arg2)) {
                let v1 = 0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::compte_de(arg1, arg2);
                0x1::option::is_none<0x2::object::ID>(&v1)
            } else {
                false
            }
        } else {
            false
        };
        if (v0) {
            enlever(arg0, arg2, false);
        };
    }

    public(friend) entry fun liberer_membre(arg0: &mut Salon, arg1: &0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::Config, arg2: &mut 0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::Compte, arg3: &0x2::tx_context::TxContext) {
        0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::verifier_version(arg1);
        verifier_relais(arg1, arg3);
        assert!(arg0.ferme, 116);
        let v0 = 0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::proprietaire(arg2);
        if (0x2::vec_set::contains<address>(&arg0.membres, &v0)) {
            enlever(arg0, v0, false);
            if (v0 == arg0.admin) {
                0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::lacher_admin(arg2);
            };
        };
        0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::retirer_salon(arg2, 0x2::object::id<Salon>(arg0));
    }

    public fun membres(arg0: &Salon) : vector<address> {
        *0x2::vec_set::keys<address>(&arg0.membres)
    }

    public fun nb_champs(arg0: &Salon) : u64 {
        arg0.nb_champs
    }

    public fun nom(arg0: &Salon) : vector<u8> {
        arg0.nom
    }

    public fun nouveau(arg0: &0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::Config, arg1: &mut 0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::Compte, arg2: vector<u8>, arg3: vector<u8>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : Salon {
        0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::verifier_version(arg0);
        let v0 = 0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::autoriser(arg1, arg5);
        assert!(0x1::vector::length<u8>(&arg2) <= 256, 111);
        0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::noter_creation_salon(arg1, arg4);
        0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::noter_activite(arg1, arg5);
        let v1 = Salon{
            id                   : 0x2::object::new(arg5),
            admin                : v0,
            membres              : 0x2::vec_set::empty<address>(),
            epoque               : 0,
            prochain             : 0,
            nom                  : arg2,
            derniere_activite_ms : 0x2::clock::timestamp_ms(arg4),
            ferme                : false,
            nb_champs            : 0,
            expire_max_epoque    : 0,
        };
        let v2 = 0x2::object::id<Salon>(&v1);
        let v3 = SalonCree{
            salon : v2,
            admin : v0,
        };
        0x2::event::emit<SalonCree>(v3);
        let v4 = &mut v1;
        inscrire(v4, v0);
        let v5 = &mut v1;
        poser_enveloppe(v5, arg0, arg1, v0, arg3, arg5);
        0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::ajouter_salon(arg1, v2);
        v1
    }

    public fun nouvelle_epoque(arg0: &mut Salon, arg1: &0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::Config, arg2: &0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::Compte, arg3: vector<u8>, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::verifier_version(arg1);
        verifier_admin(arg0, arg2, arg5);
        verifier_ouvert(arg0, arg1, arg4);
        assert!(0x1::vector::length<u8>(&arg3) <= 256, 111);
        assert!(arg0.epoque < 4294967295, 107);
        let v0 = 0x2::clock::timestamp_ms(arg4);
        let v1 = if (arg0.expire_max_epoque > v0) {
            arg0.expire_max_epoque
        } else {
            v0
        };
        let v2 = CleFinEpoque{epoque: arg0.epoque};
        ajouter_champ<CleFinEpoque, u64>(arg0, v2, v1);
        arg0.expire_max_epoque = 0;
        arg0.epoque = arg0.epoque + 1;
        arg0.nom = arg3;
        let v3 = CleDeparts{dummy_field: false};
        if (0x2::dynamic_field::exists<CleDeparts>(&arg0.id, v3)) {
            let v4 = CleDeparts{dummy_field: false};
            0x2::dynamic_field::remove<CleDeparts, u64>(&mut arg0.id, v4);
        };
        let v5 = NouvelleEpoque{
            salon  : 0x2::object::id<Salon>(arg0),
            epoque : arg0.epoque,
        };
        0x2::event::emit<NouvelleEpoque>(v5);
    }

    public fun partager(arg0: Salon, arg1: &0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::Config) {
        0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::verifier_version(arg1);
        0x2::transfer::share_object<Salon>(arg0);
    }

    fun poser_enveloppe(arg0: &mut Salon, arg1: &0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::Config, arg2: &mut 0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::Compte, arg3: address, arg4: vector<u8>, arg5: &0x2::tx_context::TxContext) {
        let v0 = 0x1::vector::length<u8>(&arg4);
        assert!(v0 > 0 && v0 <= 1200, 104);
        let v1 = CleMembre{
            membre : arg3,
            epoque : arg0.epoque,
        };
        if (0x2::dynamic_field::exists<CleMembre>(&arg0.id, v1)) {
            0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::verifier_relais_paie(arg1, arg5);
            retirer_champ<CleMembre, vector<u8>>(arg0, v1);
        };
        ajouter_champ<CleMembre, vector<u8>>(arg0, v1, arg4);
        0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::debiter(arg1, arg2, 0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::credits_par_enveloppe(arg1), 2);
        let v2 = EnveloppeDeposee{
            salon  : 0x2::object::id<Salon>(arg0),
            membre : arg3,
            epoque : arg0.epoque,
        };
        0x2::event::emit<EnveloppeDeposee>(v2);
    }

    public fun prochain(arg0: &Salon) : u64 {
        arg0.prochain
    }

    public fun publier(arg0: &mut Salon, arg1: &0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::Config, arg2: &mut 0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::Compte, arg3: vector<u8>, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::verifier_version(arg1);
        let v0 = 0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::autoriser(arg2, arg5);
        verifier_ouvert(arg0, arg1, arg4);
        assert!(0x2::vec_set::contains<address>(&arg0.membres, &v0), 101);
        assert!(!0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::a_invitation(arg2, 0x2::object::id<Salon>(arg0)), 119);
        let v1 = 0x1::vector::length<u8>(&arg3);
        assert!(v1 + 1084 <= 0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::max_payload(arg1), 106);
        let v2 = if (v1 > 14) {
            if (*0x1::vector::borrow<u8>(&arg3, 0) == 5) {
                *0x1::vector::borrow<u8>(&arg3, 1) <= 3
            } else {
                false
            }
        } else {
            false
        };
        assert!(v2, 105);
        assert!(epoque_du_payload(&arg3) == arg0.epoque, 107);
        let v3 = 0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::cout(arg1, v1 + 1084);
        0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::debiter(arg1, arg2, v3, 3);
        0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::noter_activite(arg2, arg5);
        let v4 = 0x2::clock::timestamp_ms(arg4);
        let v5 = v4 + 0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::duree_vie_ms(arg1);
        let v6 = arg0.prochain;
        let v7 = CleBillet{numero: v6};
        let v8 = Billet{
            auteur        : v0,
            epoque        : arg0.epoque,
            horodatage_ms : v4,
            expire_ms     : v5,
            payload       : arg3,
        };
        ajouter_champ<CleBillet, Billet>(arg0, v7, v8);
        arg0.prochain = v6 + 1;
        arg0.derniere_activite_ms = v4;
        if (v5 > arg0.expire_max_epoque) {
            arg0.expire_max_epoque = v5;
        };
        let v9 = BilletPublie{
            salon     : 0x2::object::id<Salon>(arg0),
            numero    : v6,
            auteur    : v0,
            octets    : v1,
            credits   : v3,
            expire_ms : v5,
        };
        0x2::event::emit<BilletPublie>(v9);
    }

    public fun quitter(arg0: &mut Salon, arg1: &0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::Config, arg2: &mut 0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::Compte, arg3: &0x2::tx_context::TxContext) {
        0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::verifier_version(arg1);
        let v0 = 0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::autoriser(arg2, arg3);
        assert!(v0 != arg0.admin, 108);
        enlever(arg0, v0, true);
        0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::retirer_salon(arg2, 0x2::object::id<Salon>(arg0));
        0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::noter_activite(arg2, arg3);
    }

    public fun refuser(arg0: &mut Salon, arg1: &0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::Config, arg2: &mut 0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::Compte, arg3: &0x2::tx_context::TxContext) {
        0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::verifier_version(arg1);
        let v0 = 0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::autoriser(arg2, arg3);
        assert!(0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::retirer_invitation(arg2, 0x2::object::id<Salon>(arg0)), 119);
        if (v0 != arg0.admin && 0x2::vec_set::contains<address>(&arg0.membres, &v0)) {
            enlever(arg0, v0, true);
        };
        0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::noter_activite(arg2, arg3);
    }

    public fun renommer(arg0: &mut Salon, arg1: &0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::Config, arg2: &0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::Compte, arg3: vector<u8>, arg4: &0x2::tx_context::TxContext) {
        0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::verifier_version(arg1);
        verifier_admin(arg0, arg2, arg4);
        assert!(!arg0.ferme, 113);
        assert!(0x1::vector::length<u8>(&arg3) <= 256, 111);
        arg0.nom = arg3;
    }

    public fun retirer(arg0: &mut Salon, arg1: &0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::Config, arg2: &0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::Compte, arg3: &mut 0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::Compte, arg4: &0x2::tx_context::TxContext) {
        0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::verifier_version(arg1);
        verifier_admin(arg0, arg2, arg4);
        assert!(!arg0.ferme, 113);
        let v0 = 0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::proprietaire(arg3);
        assert!(v0 != arg0.admin, 108);
        enlever(arg0, v0, false);
        0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::retirer_salon(arg3, 0x2::object::id<Salon>(arg0));
    }

    fun retirer_champ<T0: copy + drop + store, T1: store>(arg0: &mut Salon, arg1: T0) : T1 {
        arg0.nb_champs = arg0.nb_champs - 1;
        0x2::dynamic_field::remove<T0, T1>(&mut arg0.id, arg1)
    }

    public fun retirer_photo(arg0: &mut Salon, arg1: &0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::Config, arg2: &0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::Compte, arg3: &0x2::tx_context::TxContext) {
        0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::verifier_version(arg1);
        verifier_admin(arg0, arg2, arg3);
        0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::verifier_relais_paie(arg1, arg3);
        let v0 = ClePhoto{v: 0};
        if (0x2::dynamic_field::exists<ClePhoto>(&arg0.id, v0)) {
            retirer_champ<ClePhoto, vector<u8>>(arg0, v0);
            let v1 = PhotoChangee{
                salon    : 0x2::object::id<Salon>(arg0),
                presente : false,
            };
            0x2::event::emit<PhotoChangee>(v1);
        };
    }

    fun verifier_admin(arg0: &Salon, arg1: &0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::Compte, arg2: &0x2::tx_context::TxContext) {
        assert!(0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::autoriser(arg1, arg2) == arg0.admin, 100);
    }

    fun verifier_ouvert(arg0: &Salon, arg1: &0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::Config, arg2: &0x2::clock::Clock) {
        assert!(!arg0.ferme, 113);
        assert!(0x2::clock::timestamp_ms(arg2) < arg0.derniere_activite_ms + 0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::inactivite_salon_ms(arg1), 114);
    }

    fun verifier_relais(arg0: &0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::Config, arg1: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg1) == 0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte::relais(arg0), 110);
    }

    // decompiled from Move bytecode v7
}

