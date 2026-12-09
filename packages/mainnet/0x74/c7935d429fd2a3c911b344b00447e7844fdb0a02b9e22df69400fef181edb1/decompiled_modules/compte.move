module 0x74c7935d429fd2a3c911b344b00447e7844fdb0a02b9e22df69400fef181edb1::compte {
    struct AdminCap has key {
        id: 0x2::object::UID,
    }

    struct COMPTE has drop {
        dummy_field: bool,
    }

    struct Config has key {
        id: 0x2::object::UID,
        version: u64,
        relais: address,
        tresorerie: address,
        octets_inclus: u64,
        octets_par_credit: u64,
        max_payload: u64,
        duree_vie_ms: u64,
        credits_par_enveloppe: u64,
        inactivite_salon_ms: u64,
        bonus_global: u64,
        comptes: 0x2::table::Table<address, 0x2::object::ID>,
        plafonds: Plafonds,
        compteur_global: CompteurRelais,
        inactivite_compte_ms: u64,
        admin_autorise: 0x2::object::ID,
    }

    struct Compte has key {
        id: 0x2::object::UID,
        proprietaire: address,
        credits: u64,
        bonus_vu: u64,
        cles: 0x2::vec_set::VecSet<address>,
        boite: 0x2::table::Table<u64, Lettre>,
        prochain: u64,
        salons: 0x2::vec_set::VecSet<0x2::object::ID>,
        nb_salons_admin: u64,
        jour_creations: u64,
        creations_jour: u64,
        cle_chiffrement: 0x1::option::Option<CleChiffrement>,
        invitations: 0x2::vec_set::VecSet<0x2::object::ID>,
        bloques: 0x2::vec_set::VecSet<address>,
        compteur_relais: CompteurRelais,
        derniere_activite_ms: u64,
    }

    struct Plafonds has drop, store {
        credit_compte_jour: u64,
        debit_compte_jour: u64,
        credit_global_jour: u64,
        debit_global_jour: u64,
    }

    struct CompteurRelais has drop, store {
        jour: u64,
        credite: u64,
        debite: u64,
    }

    struct CleChiffrement has drop, store {
        octets: vector<u8>,
        publiee_ms: u64,
    }

    struct Lettre has drop, store {
        expediteur: address,
        payload: vector<u8>,
        envoye_ms: u64,
        expire_ms: u64,
    }

    struct CompteCree has copy, drop {
        compte: 0x2::object::ID,
        proprietaire: address,
    }

    struct CleAjoutee has copy, drop {
        compte: 0x2::object::ID,
        cle: address,
    }

    struct CleRetiree has copy, drop {
        compte: 0x2::object::ID,
        cle: address,
    }

    struct CleChiffrementDefinie has copy, drop {
        compte: 0x2::object::ID,
        proprietaire: address,
    }

    struct CompteFerme has copy, drop {
        compte: 0x2::object::ID,
        proprietaire: address,
        credits_perdus: u64,
    }

    struct CompteFermeInactif has copy, drop {
        compte: 0x2::object::ID,
        proprietaire: address,
        credits_perdus: u64,
    }

    struct LettreDeposee has copy, drop {
        compte: 0x2::object::ID,
        destinataire: address,
        expediteur: address,
        numero: u64,
        octets: u64,
        credits: u64,
        expire_ms: u64,
    }

    struct LettreEffacee has copy, drop {
        compte: 0x2::object::ID,
        numero: u64,
    }

    struct Credite has copy, drop {
        compte: 0x2::object::ID,
        credits: u64,
        motif: u8,
    }

    struct Debite has copy, drop {
        compte: 0x2::object::ID,
        credits: u64,
        motif: u8,
    }

    struct BonusOffert has copy, drop {
        credits: u64,
        total: u64,
    }

    struct PlafondsModifies has copy, drop {
        credit_compte_jour: u64,
        debit_compte_jour: u64,
        credit_global_jour: u64,
        debit_global_jour: u64,
    }

    struct InactiviteCompteModifiee has copy, drop {
        duree_ms: u64,
    }

    struct AdminCapRemplacee has copy, drop {
        ancienne: 0x2::object::ID,
        nouvelle: 0x2::object::ID,
        destinataire: address,
    }

    struct ReglagesModifies has copy, drop {
        relais: address,
        tresorerie: address,
        octets_inclus: u64,
        octets_par_credit: u64,
        max_payload: u64,
        duree_vie_ms: u64,
        credits_par_enveloppe: u64,
        inactivite_salon_ms: u64,
    }

    public fun a_cle(arg0: &Compte, arg1: address) : bool {
        0x2::vec_set::contains<address>(&arg0.cles, &arg1)
    }

    public fun a_invitation(arg0: &Compte, arg1: 0x2::object::ID) : bool {
        0x2::vec_set::contains<0x2::object::ID>(&arg0.invitations, &arg1)
    }

    public fun a_lettre(arg0: &Compte, arg1: u64) : bool {
        0x2::table::contains<u64, Lettre>(&arg0.boite, arg1)
    }

    public fun admin_autorise(arg0: &Config) : 0x2::object::ID {
        arg0.admin_autorise
    }

    fun adresse_fermee(arg0: &Config, arg1: address) : bool {
        0x2::table::contains<address, 0x2::object::ID>(&arg0.comptes, arg1) && *0x2::table::borrow<address, 0x2::object::ID>(&arg0.comptes, arg1) == id_ferme()
    }

    public fun ajouter_cle(arg0: &Config, arg1: &mut Compte, arg2: address, arg3: &0x2::tx_context::TxContext) {
        assert!(version_ok(arg0.version), 0);
        assert!(0x2::tx_context::sender(arg3) == arg1.proprietaire, 1);
        noter_activite(arg1, arg3);
        if (!0x2::vec_set::contains<address>(&arg1.cles, &arg2)) {
            assert!(0x2::vec_set::length<address>(&arg1.cles) < 10, 8);
            0x2::vec_set::insert<address>(&mut arg1.cles, arg2);
            let v0 = CleAjoutee{
                compte : 0x2::object::id<Compte>(arg1),
                cle    : arg2,
            };
            0x2::event::emit<CleAjoutee>(v0);
        };
    }

    public(friend) fun ajouter_invitation(arg0: &mut Compte, arg1: 0x2::object::ID, arg2: address) {
        assert!(!est_bloque(arg0, arg2), 18);
        if (!0x2::vec_set::contains<0x2::object::ID>(&arg0.invitations, &arg1)) {
            assert!(0x2::vec_set::length<0x2::object::ID>(&arg0.invitations) < 20, 17);
            0x2::vec_set::insert<0x2::object::ID>(&mut arg0.invitations, arg1);
        };
    }

    public(friend) fun ajouter_salon(arg0: &mut Compte, arg1: 0x2::object::ID) {
        if (!0x2::vec_set::contains<0x2::object::ID>(&arg0.salons, &arg1)) {
            assert!(0x2::vec_set::length<0x2::object::ID>(&arg0.salons) < 100, 13);
            0x2::vec_set::insert<0x2::object::ID>(&mut arg0.salons, arg1);
        };
    }

    public(friend) fun autoriser(arg0: &Compte, arg1: &0x2::tx_context::TxContext) : address {
        let v0 = 0x2::tx_context::sender(arg1);
        assert!(v0 == arg0.proprietaire || 0x2::vec_set::contains<address>(&arg0.cles, &v0), 1);
        arg0.proprietaire
    }

    public fun bloquer(arg0: &Config, arg1: &mut Compte, arg2: address, arg3: &0x2::tx_context::TxContext) {
        assert!(version_ok(arg0.version), 0);
        autoriser(arg1, arg3);
        noter_activite(arg1, arg3);
        if (!0x2::vec_set::contains<address>(&arg1.bloques, &arg2)) {
            assert!(0x2::vec_set::length<address>(&arg1.bloques) < 100, 7);
            0x2::vec_set::insert<address>(&mut arg1.bloques, arg2);
        };
    }

    public fun cle_chiffrement(arg0: &Compte) : 0x1::option::Option<vector<u8>> {
        if (0x1::option::is_some<CleChiffrement>(&arg0.cle_chiffrement)) {
            0x1::option::some<vector<u8>>(0x1::option::borrow<CleChiffrement>(&arg0.cle_chiffrement).octets)
        } else {
            0x1::option::none<vector<u8>>()
        }
    }

    public fun compte_de(arg0: &Config, arg1: address) : 0x1::option::Option<0x2::object::ID> {
        if (0x2::table::contains<address, 0x2::object::ID>(&arg0.comptes, arg1) && *0x2::table::borrow<address, 0x2::object::ID>(&arg0.comptes, arg1) != id_ferme()) {
            0x1::option::some<0x2::object::ID>(*0x2::table::borrow<address, 0x2::object::ID>(&arg0.comptes, arg1))
        } else {
            0x1::option::none<0x2::object::ID>()
        }
    }

    public fun compte_ferme(arg0: &Config, arg1: address) : bool {
        adresse_fermee(arg0, arg1)
    }

    fun compteur(arg0: &mut Compte, arg1: &0x2::tx_context::TxContext) : &mut CompteurRelais {
        let v0 = 0x2::tx_context::epoch(arg1);
        let v1 = &mut arg0.compteur_relais;
        if (v1.jour != v0) {
            v1.jour = v0;
            v1.credite = 0;
            v1.debite = 0;
        };
        v1
    }

    public fun compteur_global_relais(arg0: &Config) : (u64, u64, u64) {
        (arg0.compteur_global.jour, arg0.compteur_global.credite, arg0.compteur_global.debite)
    }

    public fun cout(arg0: &Config, arg1: u64) : u64 {
        if (arg1 <= arg0.octets_inclus) {
            1
        } else {
            1 + (arg1 - arg0.octets_inclus + arg0.octets_par_credit - 1) / arg0.octets_par_credit
        }
    }

    public(friend) entry fun crediter(arg0: &mut Config, arg1: &mut Compte, arg2: u64, arg3: u8, arg4: &0x2::tx_context::TxContext) {
        assert!(version_ok(arg0.version), 0);
        assert!(0x2::tx_context::sender(arg4) == arg0.relais, 1);
        assert!(arg2 > 0 && arg2 <= 100000, 7);
        let (v0, _) = plafonds(arg0);
        let v2 = compteur(arg1, arg4);
        assert!(v2.credite + arg2 <= v0, 16);
        v2.credite = v2.credite + arg2;
        noter_global(arg0, arg2, 0, arg4);
        noter_activite(arg1, arg4);
        recuperer_bonus(arg0, arg1);
        arg1.credits = arg1.credits + arg2;
        let v3 = Credite{
            compte  : 0x2::object::id<Compte>(arg1),
            credits : arg2,
            motif   : arg3,
        };
        0x2::event::emit<Credite>(v3);
    }

    public fun credits_disponibles(arg0: &Config, arg1: &Compte) : u64 {
        if (arg0.bonus_global > arg1.bonus_vu) {
            arg1.credits + arg0.bonus_global - arg1.bonus_vu
        } else {
            arg1.credits
        }
    }

    public fun credits_par_enveloppe(arg0: &Config) : u64 {
        arg0.credits_par_enveloppe
    }

    public fun creer_compte_complet(arg0: &mut Config, arg1: 0x1::option::Option<address>, arg2: vector<u8>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        verifier_relais_paie(arg0, arg4);
        let v0 = nouveau_compte(arg0, arg1, arg4);
        let v1 = &mut v0;
        poser_cle_chiffrement(v1, arg2, arg3);
        0x2::transfer::share_object<Compte>(v0);
    }

    public(friend) fun debiter(arg0: &Config, arg1: &mut Compte, arg2: u64, arg3: u8) {
        recuperer_bonus(arg0, arg1);
        assert!(arg1.credits >= arg2, 3);
        arg1.credits = arg1.credits - arg2;
        let v0 = Debite{
            compte  : 0x2::object::id<Compte>(arg1),
            credits : arg2,
            motif   : arg3,
        };
        0x2::event::emit<Debite>(v0);
    }

    fun debiter_envoi(arg0: &Config, arg1: &mut Compte, arg2: u64, arg3: &0x2::tx_context::TxContext) : u64 {
        autoriser(arg1, arg3);
        noter_activite(arg1, arg3);
        recuperer_bonus(arg0, arg1);
        let v0 = cout(arg0, arg2);
        assert!(arg1.credits >= v0, 3);
        arg1.credits = arg1.credits - v0;
        v0
    }

    public(friend) entry fun debiter_par_relais(arg0: &mut Config, arg1: &mut Compte, arg2: u64, arg3: u8, arg4: &0x2::tx_context::TxContext) {
        assert!(version_ok(arg0.version), 0);
        assert!(0x2::tx_context::sender(arg4) == arg0.relais, 1);
        assert!(arg2 > 0 && arg2 <= 50, 7);
        let (_, v1) = plafonds(arg0);
        let v2 = compteur(arg1, arg4);
        assert!(v2.debite + arg2 <= v1, 16);
        v2.debite = v2.debite + arg2;
        noter_global(arg0, 0, arg2, arg4);
        debiter(arg0, arg1, arg2, arg3);
    }

    public fun debloquer(arg0: &Config, arg1: &mut Compte, arg2: address, arg3: &0x2::tx_context::TxContext) {
        assert!(version_ok(arg0.version), 0);
        autoriser(arg1, arg3);
        noter_activite(arg1, arg3);
        if (0x2::vec_set::contains<address>(&arg1.bloques, &arg2)) {
            0x2::vec_set::remove<address>(&mut arg1.bloques, &arg2);
        };
    }

    fun deposer(arg0: &mut Compte, arg1: address, arg2: vector<u8>, arg3: u64, arg4: u64, arg5: &0x2::clock::Clock) {
        let v0 = 0x2::clock::timestamp_ms(arg5);
        marquer_activite(arg0, v0);
        let v1 = v0 + arg4;
        let v2 = arg0.prochain;
        arg0.prochain = v2 + 1;
        let v3 = Lettre{
            expediteur : arg1,
            payload    : arg2,
            envoye_ms  : v0,
            expire_ms  : v1,
        };
        0x2::table::add<u64, Lettre>(&mut arg0.boite, v2, v3);
        let v4 = LettreDeposee{
            compte       : 0x2::object::id<Compte>(arg0),
            destinataire : arg0.proprietaire,
            expediteur   : arg1,
            numero       : v2,
            octets       : 0x1::vector::length<u8>(&arg2),
            credits      : arg3,
            expire_ms    : v1,
        };
        0x2::event::emit<LettreDeposee>(v4);
    }

    public fun derniere_activite_ms(arg0: &Compte) : u64 {
        arg0.derniere_activite_ms
    }

    public fun duree_vie_ms(arg0: &Config) : u64 {
        arg0.duree_vie_ms
    }

    public(friend) entry fun effacer(arg0: &Config, arg1: &mut Compte, arg2: u64, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        assert!(version_ok(arg0.version), 0);
        assert!(0x2::tx_context::sender(arg4) == arg0.relais, 1);
        assert!(0x2::table::contains<u64, Lettre>(&arg1.boite, arg2), 12);
        let v0 = 0x2::table::remove<u64, Lettre>(&mut arg1.boite, arg2);
        assert!(v0.expire_ms <= 0x2::clock::timestamp_ms(arg3), 6);
        let v1 = LettreEffacee{
            compte : 0x2::object::id<Compte>(arg1),
            numero : arg2,
        };
        0x2::event::emit<LettreEffacee>(v1);
    }

    public(friend) entry fun effacer_plusieurs(arg0: &Config, arg1: &mut Compte, arg2: vector<u64>, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        assert!(version_ok(arg0.version), 0);
        assert!(0x2::tx_context::sender(arg4) == arg0.relais, 1);
        while (!0x1::vector::is_empty<u64>(&arg2)) {
            let v0 = 0x1::vector::pop_back<u64>(&mut arg2);
            if (0x2::table::contains<u64, Lettre>(&arg1.boite, v0) && 0x2::table::borrow<u64, Lettre>(&arg1.boite, v0).expire_ms <= 0x2::clock::timestamp_ms(arg3)) {
                0x2::table::remove<u64, Lettre>(&mut arg1.boite, v0);
                let v1 = LettreEffacee{
                    compte : 0x2::object::id<Compte>(arg1),
                    numero : v0,
                };
                0x2::event::emit<LettreEffacee>(v1);
            };
        };
    }

    fun emettre_reglages(arg0: &Config) {
        let v0 = ReglagesModifies{
            relais                : arg0.relais,
            tresorerie            : arg0.tresorerie,
            octets_inclus         : arg0.octets_inclus,
            octets_par_credit     : arg0.octets_par_credit,
            max_payload           : arg0.max_payload,
            duree_vie_ms          : arg0.duree_vie_ms,
            credits_par_enveloppe : arg0.credits_par_enveloppe,
            inactivite_salon_ms   : arg0.inactivite_salon_ms,
        };
        0x2::event::emit<ReglagesModifies>(v0);
    }

    public fun envoyer(arg0: &Config, arg1: &mut Compte, arg2: &mut Compte, arg3: vector<u8>, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        assert!(version_ok(arg0.version), 0);
        verifier_payload(arg0, &arg3);
        let v0 = debiter_envoi(arg0, arg1, 0x1::vector::length<u8>(&arg3), arg5);
        deposer(arg2, arg1.proprietaire, arg3, v0, arg0.duree_vie_ms, arg4);
    }

    public fun envoyer_a_soi(arg0: &Config, arg1: &mut Compte, arg2: vector<u8>, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        assert!(version_ok(arg0.version), 0);
        verifier_payload(arg0, &arg2);
        let v0 = debiter_envoi(arg0, arg1, 0x1::vector::length<u8>(&arg2), arg4);
        let v1 = arg1.proprietaire;
        deposer(arg1, v1, arg2, v0, arg0.duree_vie_ms, arg3);
    }

    public fun envoyer_a_soi_duree(arg0: &Config, arg1: &mut Compte, arg2: vector<u8>, arg3: u64, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        assert!(version_ok(arg0.version), 0);
        verifier_duree(arg0, arg3);
        verifier_payload(arg0, &arg2);
        let v0 = debiter_envoi(arg0, arg1, 0x1::vector::length<u8>(&arg2), arg5);
        let v1 = arg1.proprietaire;
        deposer(arg1, v1, arg2, v0, arg3, arg4);
    }

    public fun envoyer_duree(arg0: &Config, arg1: &mut Compte, arg2: &mut Compte, arg3: vector<u8>, arg4: u64, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        assert!(version_ok(arg0.version), 0);
        verifier_duree(arg0, arg4);
        verifier_payload(arg0, &arg3);
        let v0 = debiter_envoi(arg0, arg1, 0x1::vector::length<u8>(&arg3), arg6);
        deposer(arg2, arg1.proprietaire, arg3, v0, arg4, arg5);
    }

    public fun est_bloque(arg0: &Compte, arg1: address) : bool {
        0x2::vec_set::contains<address>(&arg0.bloques, &arg1)
    }

    public fun fermer_compte(arg0: &mut Config, arg1: Compte, arg2: vector<u64>, arg3: &0x2::tx_context::TxContext) {
        assert!(version_ok(arg0.version), 0);
        assert!(0x2::tx_context::sender(arg3) == arg1.proprietaire, 1);
        verifier_relais_paie(arg0, arg3);
        assert!(0x2::vec_set::is_empty<0x2::object::ID>(&arg1.salons) && arg1.nb_salons_admin == 0, 20);
        assert!(0x2::vec_set::is_empty<0x2::object::ID>(&arg1.invitations), 20);
        while (!0x1::vector::is_empty<u64>(&arg2)) {
            let v0 = 0x1::vector::pop_back<u64>(&mut arg2);
            if (0x2::table::contains<u64, Lettre>(&arg1.boite, v0)) {
                0x2::table::remove<u64, Lettre>(&mut arg1.boite, v0);
                let v1 = LettreEffacee{
                    compte : 0x2::object::id<Compte>(&arg1),
                    numero : v0,
                };
                0x2::event::emit<LettreEffacee>(v1);
            };
        };
        assert!(0x2::table::is_empty<u64, Lettre>(&arg1.boite), 20);
        let Compte {
            id                   : v2,
            proprietaire         : v3,
            credits              : _,
            bonus_vu             : _,
            cles                 : _,
            boite                : v7,
            prochain             : _,
            salons               : _,
            nb_salons_admin      : _,
            jour_creations       : _,
            creations_jour       : _,
            cle_chiffrement      : _,
            invitations          : _,
            bloques              : _,
            compteur_relais      : _,
            derniere_activite_ms : _,
        } = arg1;
        let v18 = v2;
        0x2::table::destroy_empty<u64, Lettre>(v7);
        *0x2::table::borrow_mut<address, 0x2::object::ID>(&mut arg0.comptes, v3) = id_ferme();
        let v19 = CompteFerme{
            compte         : 0x2::object::uid_to_inner(&v18),
            proprietaire   : v3,
            credits_perdus : credits_disponibles(arg0, &arg1),
        };
        0x2::event::emit<CompteFerme>(v19);
        0x2::object::delete(v18);
    }

    public(friend) entry fun fermer_compte_inactif(arg0: &mut Config, arg1: Compte, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) {
        assert!(version_ok(arg0.version), 0);
        assert!(0x2::tx_context::sender(arg3) == arg0.relais, 1);
        assert!(0x2::clock::timestamp_ms(arg2) >= arg1.derniere_activite_ms + arg0.inactivite_compte_ms, 22);
        assert!(0x2::vec_set::is_empty<0x2::object::ID>(&arg1.salons) && arg1.nb_salons_admin == 0, 20);
        assert!(0x2::vec_set::is_empty<0x2::object::ID>(&arg1.invitations), 20);
        assert!(0x2::table::is_empty<u64, Lettre>(&arg1.boite), 20);
        let Compte {
            id                   : v0,
            proprietaire         : v1,
            credits              : _,
            bonus_vu             : _,
            cles                 : _,
            boite                : v5,
            prochain             : _,
            salons               : _,
            nb_salons_admin      : _,
            jour_creations       : _,
            creations_jour       : _,
            cle_chiffrement      : _,
            invitations          : _,
            bloques              : _,
            compteur_relais      : _,
            derniere_activite_ms : _,
        } = arg1;
        let v16 = v0;
        0x2::table::destroy_empty<u64, Lettre>(v5);
        0x2::table::remove<address, 0x2::object::ID>(&mut arg0.comptes, v1);
        let v17 = CompteFermeInactif{
            compte         : 0x2::object::uid_to_inner(&v16),
            proprietaire   : v1,
            credits_perdus : credits_disponibles(arg0, &arg1),
        };
        0x2::event::emit<CompteFermeInactif>(v17);
        0x2::object::delete(v16);
    }

    fun id_ferme() : 0x2::object::ID {
        0x2::object::id_from_address(@0x0)
    }

    public fun inactivite_compte_ms(arg0: &Config) : u64 {
        arg0.inactivite_compte_ms
    }

    public fun inactivite_salon_ms(arg0: &Config) : u64 {
        arg0.inactivite_salon_ms
    }

    fun init(arg0: COMPTE, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = AdminCap{id: 0x2::object::new(arg1)};
        let v1 = Plafonds{
            credit_compte_jour : 10000,
            debit_compte_jour  : 2000,
            credit_global_jour : 25000,
            debit_global_jour  : 25000,
        };
        let v2 = CompteurRelais{
            jour    : 0,
            credite : 0,
            debite  : 0,
        };
        let v3 = Config{
            id                    : 0x2::object::new(arg1),
            version               : 1,
            relais                : 0x2::tx_context::sender(arg1),
            tresorerie            : 0x2::tx_context::sender(arg1),
            octets_inclus         : 1800,
            octets_par_credit     : 600,
            max_payload           : 8192,
            duree_vie_ms          : 3 * 86400000,
            credits_par_enveloppe : 2,
            inactivite_salon_ms   : 3 * 86400000,
            bonus_global          : 0,
            comptes               : 0x2::table::new<address, 0x2::object::ID>(arg1),
            plafonds              : v1,
            compteur_global       : v2,
            inactivite_compte_ms  : 15552000000,
            admin_autorise        : 0x2::object::id<AdminCap>(&v0),
        };
        0x2::transfer::share_object<Config>(v3);
        0x2::transfer::transfer<AdminCap>(v0, 0x2::tx_context::sender(arg1));
        0x2::transfer::public_transfer<0x2::package::Publisher>(0x2::package::claim<COMPTE>(arg0, arg1), 0x2::tx_context::sender(arg1));
    }

    public fun invitations(arg0: &Compte) : vector<0x2::object::ID> {
        *0x2::vec_set::keys<0x2::object::ID>(&arg0.invitations)
    }

    public(friend) fun lacher_admin(arg0: &mut Compte) {
        if (arg0.nb_salons_admin > 0) {
            arg0.nb_salons_admin = arg0.nb_salons_admin - 1;
        };
    }

    fun marquer_activite(arg0: &mut Compte, arg1: u64) {
        if (arg1 > arg0.derniere_activite_ms) {
            arg0.derniere_activite_ms = arg1;
        };
    }

    public fun max_payload(arg0: &Config) : u64 {
        arg0.max_payload
    }

    public(friend) entry fun migrer(arg0: &AdminCap, arg1: &mut Config) {
        verifier_admincap(arg0, arg1);
        assert!(arg1.version < 1, 0);
        arg1.version = 1;
    }

    public fun nb_lettres(arg0: &Compte) : u64 {
        0x2::table::length<u64, Lettre>(&arg0.boite)
    }

    public fun nb_salons_admin(arg0: &Compte) : u64 {
        arg0.nb_salons_admin
    }

    public(friend) fun noter_activite(arg0: &mut Compte, arg1: &0x2::tx_context::TxContext) {
        marquer_activite(arg0, 0x2::tx_context::epoch_timestamp_ms(arg1));
    }

    public(friend) fun noter_creation_salon(arg0: &mut Compte, arg1: &0x2::clock::Clock) {
        let v0 = 0x2::clock::timestamp_ms(arg1) / 86400000;
        if (v0 != arg0.jour_creations) {
            arg0.jour_creations = v0;
            arg0.creations_jour = 0;
        };
        assert!(arg0.creations_jour < 3, 14);
        assert!(arg0.nb_salons_admin < 10, 13);
        arg0.creations_jour = arg0.creations_jour + 1;
        arg0.nb_salons_admin = arg0.nb_salons_admin + 1;
    }

    fun noter_global(arg0: &mut Config, arg1: u64, arg2: u64, arg3: &0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::epoch(arg3);
        let v1 = &mut arg0.compteur_global;
        if (v1.jour != v0) {
            v1.jour = v0;
            v1.credite = 0;
            v1.debite = 0;
        };
        assert!(v1.credite + arg1 <= arg0.plafonds.credit_global_jour, 21);
        assert!(v1.debite + arg2 <= arg0.plafonds.debit_global_jour, 21);
        v1.credite = v1.credite + arg1;
        v1.debite = v1.debite + arg2;
    }

    fun nouveau_compte(arg0: &mut Config, arg1: 0x1::option::Option<address>, arg2: &mut 0x2::tx_context::TxContext) : Compte {
        assert!(version_ok(arg0.version), 0);
        let v0 = 0x2::tx_context::sender(arg2);
        assert!(!adresse_fermee(arg0, v0), 19);
        assert!(!0x2::table::contains<address, 0x2::object::ID>(&arg0.comptes, v0), 2);
        let v1 = 0x2::vec_set::empty<address>();
        if (0x1::option::is_some<address>(&arg1)) {
            0x2::vec_set::insert<address>(&mut v1, *0x1::option::borrow<address>(&arg1));
        };
        let v2 = CompteurRelais{
            jour    : 0,
            credite : 0,
            debite  : 0,
        };
        let v3 = Compte{
            id                   : 0x2::object::new(arg2),
            proprietaire         : v0,
            credits              : 0,
            bonus_vu             : arg0.bonus_global,
            cles                 : v1,
            boite                : 0x2::table::new<u64, Lettre>(arg2),
            prochain             : 0,
            salons               : 0x2::vec_set::empty<0x2::object::ID>(),
            nb_salons_admin      : 0,
            jour_creations       : 0,
            creations_jour       : 0,
            cle_chiffrement      : 0x1::option::none<CleChiffrement>(),
            invitations          : 0x2::vec_set::empty<0x2::object::ID>(),
            bloques              : 0x2::vec_set::empty<address>(),
            compteur_relais      : v2,
            derniere_activite_ms : 0x2::tx_context::epoch_timestamp_ms(arg2),
        };
        let v4 = 0x2::object::id<Compte>(&v3);
        0x2::table::add<address, 0x2::object::ID>(&mut arg0.comptes, v0, v4);
        let v5 = CompteCree{
            compte       : v4,
            proprietaire : v0,
        };
        0x2::event::emit<CompteCree>(v5);
        v3
    }

    public(friend) entry fun offrir_a_tous(arg0: &AdminCap, arg1: &mut Config, arg2: u64) {
        verifier_admincap(arg0, arg1);
        assert!(version_ok(arg1.version), 0);
        assert!(arg2 > 0 && arg2 <= 10000, 7);
        arg1.bonus_global = arg1.bonus_global + arg2;
        let v0 = BonusOffert{
            credits : arg2,
            total   : arg1.bonus_global,
        };
        0x2::event::emit<BonusOffert>(v0);
    }

    fun plafonds(arg0: &Config) : (u64, u64) {
        (arg0.plafonds.credit_compte_jour, arg0.plafonds.debit_compte_jour)
    }

    public fun plafonds_globaux(arg0: &Config) : (u64, u64) {
        (arg0.plafonds.credit_global_jour, arg0.plafonds.debit_global_jour)
    }

    public fun plafonds_relais(arg0: &Config) : (u64, u64) {
        plafonds(arg0)
    }

    fun poser_cle_chiffrement(arg0: &mut Compte, arg1: vector<u8>, arg2: &0x2::clock::Clock) {
        assert!(0x1::vector::length<u8>(&arg1) == 1184, 15);
        let v0 = CleChiffrement{
            octets     : arg1,
            publiee_ms : 0x2::clock::timestamp_ms(arg2),
        };
        arg0.cle_chiffrement = 0x1::option::some<CleChiffrement>(v0);
        let v1 = CleChiffrementDefinie{
            compte       : 0x2::object::id<Compte>(arg0),
            proprietaire : arg0.proprietaire,
        };
        0x2::event::emit<CleChiffrementDefinie>(v1);
    }

    public(friend) fun prendre_admin(arg0: &mut Compte) {
        assert!(arg0.nb_salons_admin < 10, 13);
        arg0.nb_salons_admin = arg0.nb_salons_admin + 1;
    }

    public fun proprietaire(arg0: &Compte) : address {
        arg0.proprietaire
    }

    fun recuperer_bonus(arg0: &Config, arg1: &mut Compte) {
        if (arg0.bonus_global > arg1.bonus_vu) {
            arg1.credits = arg1.credits + arg0.bonus_global - arg1.bonus_vu;
            arg1.bonus_vu = arg0.bonus_global;
        };
    }

    public(friend) entry fun regler_duree_vie(arg0: &AdminCap, arg1: &mut Config, arg2: u64) {
        verifier_admincap(arg0, arg1);
        assert!(version_ok(arg1.version), 0);
        assert!(arg2 >= 86400000 && arg2 <= 2592000000, 7);
        arg1.duree_vie_ms = arg2;
        emettre_reglages(arg1);
    }

    public(friend) entry fun regler_inactivite_compte(arg0: &AdminCap, arg1: &mut Config, arg2: u64) {
        verifier_admincap(arg0, arg1);
        assert!(version_ok(arg1.version), 0);
        assert!(arg2 >= 7776000000 && arg2 <= 63072000000, 7);
        arg1.inactivite_compte_ms = arg2;
        let v0 = InactiviteCompteModifiee{duree_ms: arg2};
        0x2::event::emit<InactiviteCompteModifiee>(v0);
    }

    public(friend) entry fun regler_inactivite_salon(arg0: &AdminCap, arg1: &mut Config, arg2: u64) {
        verifier_admincap(arg0, arg1);
        assert!(version_ok(arg1.version), 0);
        assert!(arg2 >= 86400000 && arg2 <= 2592000000, 7);
        arg1.inactivite_salon_ms = arg2;
        emettre_reglages(arg1);
    }

    public(friend) entry fun regler_max_payload(arg0: &AdminCap, arg1: &mut Config, arg2: u64) {
        verifier_admincap(arg0, arg1);
        assert!(version_ok(arg1.version), 0);
        assert!(arg2 >= 2048 && arg2 <= 16384, 7);
        arg1.max_payload = arg2;
        emettre_reglages(arg1);
    }

    public(friend) entry fun regler_plafonds(arg0: &AdminCap, arg1: &mut Config, arg2: u64, arg3: u64, arg4: u64, arg5: u64) {
        verifier_admincap(arg0, arg1);
        assert!(version_ok(arg1.version), 0);
        assert!(arg2 >= 10000 / 10 && arg2 <= 1000000, 7);
        assert!(arg3 >= 2000 / 10 && arg3 <= 1000000, 7);
        assert!(arg4 >= 1000 && arg4 <= 10000000, 7);
        assert!(arg5 >= 1000 && arg5 <= 10000000, 7);
        let v0 = Plafonds{
            credit_compte_jour : arg2,
            debit_compte_jour  : arg3,
            credit_global_jour : arg4,
            debit_global_jour  : arg5,
        };
        arg1.plafonds = v0;
        let v1 = PlafondsModifies{
            credit_compte_jour : arg2,
            debit_compte_jour  : arg3,
            credit_global_jour : arg4,
            debit_global_jour  : arg5,
        };
        0x2::event::emit<PlafondsModifies>(v1);
    }

    public(friend) entry fun regler_prix_enveloppe(arg0: &AdminCap, arg1: &mut Config, arg2: u64) {
        verifier_admincap(arg0, arg1);
        assert!(version_ok(arg1.version), 0);
        assert!(arg2 >= 1 && arg2 <= 100, 7);
        arg1.credits_par_enveloppe = arg2;
        emettre_reglages(arg1);
    }

    public(friend) entry fun regler_relais(arg0: &AdminCap, arg1: &mut Config, arg2: address) {
        verifier_admincap(arg0, arg1);
        assert!(version_ok(arg1.version), 0);
        if (arg2 != arg1.relais) {
            let v0 = CompteurRelais{
                jour    : 0,
                credite : 0,
                debite  : 0,
            };
            arg1.compteur_global = v0;
        };
        arg1.relais = arg2;
        emettre_reglages(arg1);
    }

    public(friend) entry fun regler_tarif(arg0: &AdminCap, arg1: &mut Config, arg2: u64, arg3: u64) {
        verifier_admincap(arg0, arg1);
        assert!(version_ok(arg1.version), 0);
        assert!(arg2 >= 1100 && arg2 <= 16384, 7);
        assert!(arg3 >= 100 && arg3 <= 16384, 7);
        arg1.octets_inclus = arg2;
        arg1.octets_par_credit = arg3;
        emettre_reglages(arg1);
    }

    public(friend) entry fun regler_tresorerie(arg0: &AdminCap, arg1: &mut Config, arg2: address) {
        verifier_admincap(arg0, arg1);
        assert!(version_ok(arg1.version), 0);
        arg1.tresorerie = arg2;
        emettre_reglages(arg1);
    }

    public fun relais(arg0: &Config) : address {
        arg0.relais
    }

    public(friend) entry fun remplacer_admincap(arg0: &mut 0x2::package::Publisher, arg1: &mut Config, arg2: address, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(version_ok(arg1.version), 0);
        assert!(0x2::package::from_package<Config>(arg0), 1);
        assert!(arg2 != @0x0, 7);
        let v0 = AdminCap{id: 0x2::object::new(arg3)};
        let v1 = 0x2::object::id<AdminCap>(&v0);
        arg1.admin_autorise = v1;
        0x2::transfer::transfer<AdminCap>(v0, arg2);
        let v2 = AdminCapRemplacee{
            ancienne     : arg1.admin_autorise,
            nouvelle     : v1,
            destinataire : arg2,
        };
        0x2::event::emit<AdminCapRemplacee>(v2);
    }

    public fun retirer_cle(arg0: &Config, arg1: &mut Compte, arg2: address, arg3: &0x2::tx_context::TxContext) {
        assert!(version_ok(arg0.version), 0);
        assert!(0x2::tx_context::sender(arg3) == arg1.proprietaire, 1);
        noter_activite(arg1, arg3);
        if (0x2::vec_set::contains<address>(&arg1.cles, &arg2)) {
            0x2::vec_set::remove<address>(&mut arg1.cles, &arg2);
            let v0 = CleRetiree{
                compte : 0x2::object::id<Compte>(arg1),
                cle    : arg2,
            };
            0x2::event::emit<CleRetiree>(v0);
        };
    }

    public(friend) fun retirer_invitation(arg0: &mut Compte, arg1: 0x2::object::ID) : bool {
        if (0x2::vec_set::contains<0x2::object::ID>(&arg0.invitations, &arg1)) {
            0x2::vec_set::remove<0x2::object::ID>(&mut arg0.invitations, &arg1);
            true
        } else {
            false
        }
    }

    public(friend) fun retirer_salon(arg0: &mut Compte, arg1: 0x2::object::ID) {
        if (0x2::vec_set::contains<0x2::object::ID>(&arg0.salons, &arg1)) {
            0x2::vec_set::remove<0x2::object::ID>(&mut arg0.salons, &arg1);
        };
        retirer_invitation(arg0, arg1);
    }

    public fun salons(arg0: &Compte) : vector<0x2::object::ID> {
        *0x2::vec_set::keys<0x2::object::ID>(&arg0.salons)
    }

    public(friend) entry fun transferer_admincap(arg0: AdminCap, arg1: address) {
        assert!(arg1 != @0x0, 7);
        0x2::transfer::transfer<AdminCap>(arg0, arg1);
    }

    fun verifier_admincap(arg0: &AdminCap, arg1: &Config) {
        assert!(0x2::object::id<AdminCap>(arg0) == arg1.admin_autorise, 23);
    }

    fun verifier_duree(arg0: &Config, arg1: u64) {
        assert!(arg1 >= 900000 && arg1 <= arg0.duree_vie_ms, 7);
    }

    fun verifier_payload(arg0: &Config, arg1: &vector<u8>) {
        let v0 = 0x1::vector::length<u8>(arg1);
        assert!(v0 <= arg0.max_payload, 5);
        let v1 = if (v0 > 1098) {
            if (*0x1::vector::borrow<u8>(arg1, 0) == 4) {
                *0x1::vector::borrow<u8>(arg1, 1) <= 3
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 4);
    }

    public(friend) fun verifier_relais_paie(arg0: &Config, arg1: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sponsor(arg1) == 0x1::option::some<address>(arg0.relais), 24);
    }

    public(friend) fun verifier_version(arg0: &Config) {
        assert!(version_ok(arg0.version), 0);
    }

    fun version_ok(arg0: u64) : bool {
        arg0 == 1 || arg0 + 1 == 1
    }

    // decompiled from Move bytecode v7
}

