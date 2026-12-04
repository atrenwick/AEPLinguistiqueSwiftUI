//
//  FlashcardData.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 24 on 03/12/2026.
//

import Foundation

// Fonction qui crée les synonymes et les antonymes utilisés comme indices.
// Seuls le mot et sa nature grammaticale sont nécessaires.
// La définition reste vide car elle ne sera pas affichée.

private func indiceMot(_ mot: String, _ nature: PartieDiscoursEnum) -> MotClass {
    return MotClass(
        formeDico: mot,
        partieDiscours: nature,
        definitions: []
    )
}

// Jeu de données : 40 mots de niveau FLE B1-B2,
// répartis en 5 thèmes.

let flashcardData: [MotClass] = [

    // MARK: - Nature et environnement

    MotClass(
        formeDico: "éphémère",
        partieDiscours: .adjectif,
        definitions: ["Qui ne dure que très peu de temps."],
        synonymes: [indiceMot("passager", .adjectif)],
        antonymes: [indiceMot("durable", .adjectif)],
        exemples: ["La beauté d'une sculpture de glace est éphémère."]
    ),

    MotClass(
        formeDico: "luxuriant",
        partieDiscours: .adjectif,
        definitions: ["Qui pousse en abondance et avec vigueur."],
        synonymes: [indiceMot("abondant", .adjectif)],
        antonymes: [indiceMot("clairsemé", .adjectif)],
        exemples: ["Une végétation luxuriante entoure la cascade."]
    ),

    MotClass(
        formeDico: "aride",
        partieDiscours: .adjectif,
        definitions: ["Qui manque d'eau et où peu de plantes poussent."],
        synonymes: [indiceMot("sec", .adjectif)],
        antonymes: [indiceMot("humide", .adjectif)],
        exemples: ["Les voyageurs traversent une région aride."]
    ),

    MotClass(
        formeDico: "préserver",
        partieDiscours: .verbe,
        definitions: ["Protéger quelque chose pour le maintenir en bon état."],
        synonymes: [indiceMot("protéger", .verbe)],
        antonymes: [indiceMot("détruire", .verbe)],
        exemples: ["Nous devons préserver les océans."]
    ),

    MotClass(
        formeDico: "abondance",
        partieDiscours: .nom,
        definitions: ["Présence de quelque chose en très grande quantité."],
        synonymes: [indiceMot("profusion", .nom)],
        antonymes: [indiceMot("pénurie", .nom)],
        exemples: ["Les fruits poussent en abondance dans ce jardin."]
    ),

    MotClass(
        formeDico: "limpide",
        partieDiscours: .adjectif,
        definitions: ["Qui est parfaitement clair et transparent."],
        synonymes: [indiceMot("transparent", .adjectif)],
        antonymes: [indiceMot("trouble", .adjectif)],
        exemples: ["On aperçoit les poissons dans cette eau limpide."]
    ),

    MotClass(
        formeDico: "s'épanouir",
        partieDiscours: .verbe,
        definitions: ["Se développer pleinement dans de bonnes conditions."],
        synonymes: [indiceMot("fleurir", .verbe)],
        antonymes: [indiceMot("se faner", .verbe)],
        exemples: ["Les roses s'épanouissent au soleil."]
    ),

    MotClass(
        formeDico: "paisible",
        partieDiscours: .adjectif,
        definitions: ["Qui est calme et sans agitation."],
        synonymes: [indiceMot("tranquille", .adjectif)],
        antonymes: [indiceMot("agité", .adjectif)],
        exemples: ["Le village est paisible au lever du soleil."]
    ),


    // MARK: - Art, culture et patrimoine

    MotClass(
        formeDico: "incontournable",
        partieDiscours: .adjectif,
        definitions: ["Que l'on ne peut pas ignorer tant il est important."],
        synonymes: [indiceMot("indispensable", .adjectif)],
        antonymes: [indiceMot("facultatif", .adjectif)],
        exemples: ["Ce musée est une étape incontournable du voyage."]
    ),

    MotClass(
        formeDico: "majestueux",
        partieDiscours: .adjectif,
        definitions: ["Qui impressionne par sa grandeur et sa beauté."],
        synonymes: [indiceMot("grandiose", .adjectif)],
        antonymes: [indiceMot("modeste", .adjectif)],
        exemples: ["Un château majestueux domine la vallée."]
    ),

    MotClass(
        formeDico: "inachevé",
        partieDiscours: .adjectif,
        definitions: ["Qui n'a pas encore été entièrement terminé."],
        synonymes: [indiceMot("incomplet", .adjectif)],
        antonymes: [indiceMot("achevé", .adjectif)],
        exemples: ["Le peintre expose un tableau inachevé."]
    ),

    MotClass(
        formeDico: "habilement",
        partieDiscours: .adverbe,
        definitions: ["Avec adresse et maîtrise dans ses gestes."],
        synonymes: [indiceMot("adroitement", .adverbe)],
        antonymes: [indiceMot("maladroitement", .adverbe)],
        exemples: ["L'artisan façonne habilement un vase."]
    ),

    MotClass(
        formeDico: "orner",
        partieDiscours: .verbe,
        definitions: ["Décorer quelque chose pour le rendre plus beau."],
        synonymes: [indiceMot("décorer", .verbe)],
        antonymes: [indiceMot("dépouiller", .verbe)],
        exemples: ["Des mosaïques ornent les murs du palais."]
    ),

    MotClass(
        formeDico: "somptueux",
        partieDiscours: .adjectif,
        definitions: ["Qui est très beau, riche et luxueux."],
        synonymes: [indiceMot("luxueux", .adjectif)],
        antonymes: [indiceMot("simple", .adjectif)],
        exemples: ["La danseuse porte une robe somptueuse."]
    ),

    MotClass(
        formeDico: "restaurer",
        partieDiscours: .verbe,
        definitions: ["Remettre en bon état un objet ancien ou abîmé."],
        synonymes: [indiceMot("rénover", .verbe)],
        antonymes: [indiceMot("détériorer", .verbe)],
        exemples: ["L'artisan restaure un tableau ancien."]
    ),

    MotClass(
        formeDico: "splendeur",
        partieDiscours: .nom,
        definitions: ["Beauté remarquable qui suscite l'admiration."],
        synonymes: [indiceMot("magnificence", .nom)],
        antonymes: [indiceMot("laideur", .nom)],
        exemples: ["Les visiteurs admirent la splendeur du palais."]
    ),


    // MARK: - Émotions et relations humaines

    MotClass(
        formeDico: "soulagement",
        partieDiscours: .nom,
        definitions: ["Sentiment ressenti lorsqu'une inquiétude disparaît."],
        synonymes: [indiceMot("apaisement", .nom)],
        antonymes: [indiceMot("inquiétude", .nom)],
        exemples: ["Elle découvre ses résultats avec soulagement."]
    ),

    MotClass(
        formeDico: "enthousiaste",
        partieDiscours: .adjectif,
        definitions: ["Qui montre beaucoup de joie et d'intérêt."],
        synonymes: [indiceMot("emballé", .adjectif)],
        antonymes: [indiceMot("indifférent", .adjectif)],
        exemples: ["Les enfants sont enthousiastes à l'idée de partir."]
    ),

    MotClass(
        formeDico: "réticent",
        partieDiscours: .adjectif,
        definitions: ["Qui hésite à accepter ou à faire quelque chose."],
        synonymes: [indiceMot("hésitant", .adjectif)],
        antonymes: [indiceMot("disposé", .adjectif)],
        exemples: ["Il est réticent à l'idée de monter à cheval."]
    ),

    MotClass(
        formeDico: "bienveillance",
        partieDiscours: .nom,
        definitions: ["Attitude qui consiste à vouloir le bien des autres."],
        synonymes: [indiceMot("bonté", .nom)],
        antonymes: [indiceMot("malveillance", .nom)],
        exemples: ["Elle accueille le nouvel élève avec bienveillance."]
    ),

    MotClass(
        formeDico: "réconforter",
        partieDiscours: .verbe,
        definitions: ["Aider quelqu'un à retrouver le sourire ou le calme."],
        synonymes: [indiceMot("consoler", .verbe)],
        antonymes: [indiceMot("affliger", .verbe)],
        exemples: ["Elle réconforte son amie qui pleure."]
    ),

    MotClass(
        formeDico: "complicité",
        partieDiscours: .nom,
        definitions: ["Entente profonde entre des personnes proches."],
        synonymes: [indiceMot("connivence", .nom)],
        antonymes: [indiceMot("mésentente", .nom)],
        exemples: ["Les deux sœurs partagent une grande complicité."]
    ),

    MotClass(
        formeDico: "serein",
        partieDiscours: .adjectif,
        definitions: ["Qui reste calme et sans inquiétude."],
        synonymes: [indiceMot("apaisé", .adjectif)],
        antonymes: [indiceMot("anxieux", .adjectif)],
        exemples: ["Il médite face à la mer, serein."]
    ),

    MotClass(
        formeDico: "rassembler",
        partieDiscours: .verbe,
        definitions: ["Faire venir plusieurs personnes dans un même lieu."],
        synonymes: [indiceMot("réunir", .verbe)],
        antonymes: [indiceMot("disperser", .verbe)],
        exemples: ["La fête rassemble toute la famille."]
    ),


    // MARK: - Vie quotidienne et alimentation

    MotClass(
        formeDico: "savoureux",
        partieDiscours: .adjectif,
        definitions: ["Qui possède un goût particulièrement agréable."],
        synonymes: [indiceMot("délicieux", .adjectif)],
        antonymes: [indiceMot("fade", .adjectif)],
        exemples: ["Le chef prépare un plat savoureux."]
    ),

    MotClass(
        formeDico: "copieux",
        partieDiscours: .adjectif,
        definitions: ["Qui contient une grande quantité de nourriture."],
        synonymes: [indiceMot("abondant", .adjectif)],
        antonymes: [indiceMot("léger", .adjectif)],
        exemples: ["Ils partagent un petit-déjeuner copieux."]
    ),

    MotClass(
        formeDico: "dissimuler",
        partieDiscours: .verbe,
        definitions: ["Cacher quelque chose pour empêcher qu'on le voie."],
        synonymes: [indiceMot("cacher", .verbe)],
        antonymes: [indiceMot("dévoiler", .verbe)],
        exemples: ["L'enfant dissimule un cadeau derrière son dos."]
    ),

    MotClass(
        formeDico: "délicatement",
        partieDiscours: .adverbe,
        definitions: ["Avec douceur et précision dans ses gestes."],
        synonymes: [indiceMot("doucement", .adverbe)],
        antonymes: [indiceMot("rudement", .adverbe)],
        exemples: ["Elle dépose délicatement la tasse sur la table."]
    ),

    MotClass(
        formeDico: "impeccable",
        partieDiscours: .adjectif,
        definitions: ["Qui est parfaitement propre ou sans défaut."],
        synonymes: [indiceMot("irréprochable", .adjectif)],
        antonymes: [indiceMot("négligé", .adjectif)],
        exemples: ["Sa cuisine est impeccable."]
    ),

    MotClass(
        formeDico: "astucieux",
        partieDiscours: .adjectif,
        definitions: ["Qui montre de l'intelligence et de l'inventivité."],
        synonymes: [indiceMot("ingénieux", .adjectif)],
        antonymes: [indiceMot("mal conçu", .adjectif)],
        exemples: ["Il crée un rangement astucieux sous l'escalier."]
    ),

    MotClass(
        formeDico: "mûr",
        partieDiscours: .adjectif,
        definitions: ["Qui a atteint le stade où il peut être consommé."],
        synonymes: [indiceMot("à point", .adjectif)],
        antonymes: [indiceMot("vert", .adjectif)],
        exemples: ["Elle cueille une pêche bien mûre."]
    ),

    MotClass(
        formeDico: "déployer",
        partieDiscours: .verbe,
        definitions: ["Ouvrir ou étendre quelque chose qui était replié."],
        synonymes: [indiceMot("déplier", .verbe)],
        antonymes: [indiceMot("replier", .verbe)],
        exemples: ["Il déploie son parasol sur la plage."]
    ),


    // MARK: - Voyage, découverte et activités

    MotClass(
        formeDico: "audacieux",
        partieDiscours: .adjectif,
        definitions: ["Qui ose faire des choses nouvelles ou difficiles."],
        synonymes: [indiceMot("intrépide", .adjectif)],
        antonymes: [indiceMot("timoré", .adjectif)],
        exemples: ["L'alpiniste entreprend une ascension audacieuse."]
    ),

    MotClass(
        formeDico: "spacieux",
        partieDiscours: .adjectif,
        definitions: ["Qui offre beaucoup de place à l'intérieur."],
        synonymes: [indiceMot("vaste", .adjectif)],
        antonymes: [indiceMot("exigu", .adjectif)],
        exemples: ["Les voyageurs découvrent une chambre spacieuse."]
    ),

    MotClass(
        formeDico: "insolite",
        partieDiscours: .adjectif,
        definitions: ["Qui surprend parce qu'il sort de l'ordinaire."],
        synonymes: [indiceMot("inhabituel", .adjectif)],
        antonymes: [indiceMot("ordinaire", .adjectif)],
        exemples: ["Ils passent la nuit dans un hôtel insolite."]
    ),

    MotClass(
        formeDico: "fréquenté",
        partieDiscours: .adjectif,
        definitions: ["Où de nombreuses personnes se rendent régulièrement."],
        synonymes: [indiceMot("populaire", .adjectif)],
        antonymes: [indiceMot("désert", .adjectif)],
        exemples: ["Cette plage est très fréquentée en été."]
    ),

    MotClass(
        formeDico: "escarpé",
        partieDiscours: .adjectif,
        definitions: ["Qui présente une pente forte et difficile à monter."],
        synonymes: [indiceMot("abrupt", .adjectif)],
        antonymes: [indiceMot("plat", .adjectif)],
        exemples: ["Les randonneurs suivent un sentier escarpé."]
    ),

    MotClass(
        formeDico: "éblouissant",
        partieDiscours: .adjectif,
        definitions: ["Qui brille très fortement ou impressionne beaucoup."],
        synonymes: [indiceMot("brillant", .adjectif)],
        antonymes: [indiceMot("terne", .adjectif)],
        exemples: ["Le soleil offre un spectacle éblouissant."]
    ),

    MotClass(
        formeDico: "s'aventurer",
        partieDiscours: .verbe,
        definitions: ["Aller dans un endroit inconnu ou peu familier."],
        synonymes: [indiceMot("s'engager", .verbe)],
        antonymes: [indiceMot("se retirer", .verbe)],
        exemples: ["Les explorateurs s'aventurent dans la forêt."]
    ),

    MotClass(
        formeDico: "accessible",
        partieDiscours: .adjectif,
        definitions: ["Que l'on peut atteindre ou rejoindre facilement."],
        synonymes: [indiceMot("atteignable", .adjectif)],
        antonymes: [indiceMot("inaccessible", .adjectif)],
        exemples: ["Le refuge est accessible par un petit chemin."]
    ),
]
