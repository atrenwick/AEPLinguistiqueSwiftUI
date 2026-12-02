//
//  SampleData.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 01/12/2026.
//

import Foundation

struct SampleData {
    // MARK: - Racines morphologiques
    static let racineColor = RacineMorphClass(
        core: "color-",
        origine: "Latin (color, coloris)"
    )

    static let racineContent = RacineMorphClass(
        core: "content-",
        origine: "Latin (contentus, participe passé de continere)"
    )

    static let racineMerveille = RacineMorphClass(
        core: "mirabil-",
        origine: "Latin (mirabilia : choses admirables)"
    )

    static let racineScript = RacineMorphClass(
        core: "script-",
        origine: "Latin (scribere, scriptum : écrire)"
    )

    static let racineClar = RacineMorphClass(
        core: "clar-",
        origine: "Latin (clarus : clair, brillant)"
    )

    static let racineLumen = RacineMorphClass(
        core: "lumin-",
        origine: "Latin (lumen, luminis : lumière)"
    )

    // MARK: - Affixes
    static let suffixeAge = AffixeClass(
        core: "-age",
        variations: ["-age"],
        type: .suffixe,
        sens: ["Action ou résultat de l'action exprimée par le verbe"],
        origine: "Latin (-aticus)"
    )

    static let suffixeEr = AffixeClass(
        core: "-er",
        variations: ["-er", "-ier"],
        type: .suffixe,
        sens: ["Forme un verbe du 1er groupe"],
        origine: "Latin (-are)"
    )

    static let prefixeMe = AffixeClass(
        core: "mé-",
        variations: ["mé-", "més-"],
        type: .prefixe,
        sens: ["Exprime la négation, le contraire ou une valeur péjorative"],
        origine: "Francique (*missi-)"
    )

    static let prefixeE = AffixeClass(
        core: "é-",
        variations: ["é-", "ex-", "es-"],
        type: .prefixe,
        sens: ["Mouvement vers l'extérieur, achèvement"],
        origine: "Latin (ex-)"
    )

    static let prefixeRe = AffixeClass(
        core: "re-",
        variations: ["re-", "ré-", "r-"],
        type: .prefixe,
        sens: ["Répétition ou action en retour"],
        origine: "Latin (re-)"
    )

    static let suffixeIon = AffixeClass(
        core: "-ion",
        variations: ["-ion", "-ation", "-ition"],
        type: .suffixe,
        sens: ["Action ou résultat d'une action"],
        origine: "Latin (-ionem)"
    )

    static let suffixeEux = AffixeClass(
        core: "-eux",
        variations: ["-eux", "-euse"],
        type: .suffixe,
        sens: [
            "Qui possède la qualité ou l'abondance de ce que désigne la base"
        ],
        origine: "Latin (-osus)"
    )

    // MARK: - Mots (Série 1 : couleur & dérivés)
    static let colorer = MotClass(
        formeDico: "colorer",
        racineMorph: racineColor,
        suffixes: [suffixeEr],
        partieDiscours: .verbe,
        definitions: [
            "Revêtir d'une couleur, donner de la couleur à quelque chose."
        ],
        motsApparantesWO: ["Color [EN]", "Colorear [ES]", "Colorare [IT]"],
        note: "Verbe du 1er groupe.",
        exemples: [
            "Les premiers rayons du soleil colorent les nuages."
        ]
    )

    static let colorier = MotClass(
        formeDico: "colorier",
        racineMorph: racineColor,
        racineMot: colorer,
        suffixes: [suffixeEr],
        partieDiscours: .verbe,
        definitions: ["Appliquer de la couleur sur un dessin, une gravure."],
        motsApparantesFR: [colorer],
        motsApparantesWO: ["Color [EN]", "Colorear [ES]"],
        note: "Dérivé de colorer avec valeur fréquentative.",
        exemples: [
            "Il aime colorier des cartes géographiques."
        ]
    )

    static let couleur = NomClass(
        formeDico: "couleur",
        racineMorph: racineColor,
        definitions: [
            "Impression produite sur l'œil par la lumière réfléchie par un objet."
        ],
        motsApparantesFR: [colorer, colorier],
        motsApparantesWO: ["Color [EN]", "Colore [IT]", "Cor [PT]"],
        note: "Nom féminin issu du latin colorem.",
        exemples: [
            "Quelle est ta couleur préférée ?"
        ],
        genre: .feminin,
        formePluriel: "couleurs"
    )

    static let coloriage = NomClass(
        formeDico: "coloriage",
        racineMorph: racineColor,
        racineMot: colorier,
        suffixes: [suffixeAge],
        definitions: [
            "Action de colorier.",
            "Résultat de cette action.",
            "Dessin destiné à être colorié.",
        ],
        motsApparantesFR: [couleur, colorer, colorier],
        motsApparantesWO: ["Coloring [EN]"],
        note: "Nom masculin formé par suffixation en -age.",
        exemples: [
            "Mon petit frère aime faire des coloriages."
        ],
        isLearned: true,
        genre: .masculin,
        formePluriel: "coloriages"
    )

    // MARK: - Mots (Série 1 : content / mécontent / émerveillé)
    static let content = AdjectifClass(
        formeDico: "content",
        racineMorph: racineContent,
        definitions: ["Qui éprouve de la satisfaction, de la joie."],
        motsApparantesWO: ["Content [EN]", "Contento [ES/IT]"],
        note: "La préfixation ne change pas la catégorie grammaticale.",
        exemples: [
            "Elle est très contente du résultat."
        ],
        formePlu: "contents",
        formeFem: "contente",
        formeFemPlu: "contentes"
    )

    static let mecontent = AdjectifClass(
        formeDico: "mécontent",
        racineMorph: racineContent,
        racineMot: content,
        prefixes: [prefixeMe],
        definitions: ["Qui n'est pas satisfait, qui éprouve du déplaisir."],
        motsApparantesFR: [content],
        antonymes: [content],
        motsApparantesWO: ["Discontent [EN]"],
        note: "Antonyme formé par préfixation avec mé-.",
        exemples: [
            "Les clients étaient mécontents du retard."
        ],
        formePlu: "mécontents",
        formeFem: "mécontente",
        formeFemPlu: "mécontentes"
    )

    static let emerveille = AdjectifClass(
        formeDico: "émerveillé",
        racineMorph: racineMerveille,
        prefixes: [prefixeE],
        definitions: ["Qui ressent une vive admiration ou un vif étonnement."],
        motsApparantesWO: ["Amazed [EN]", "Maravillado [ES]"],
        note: "Participe passé employé comme adjectif.",
        exemples: [
            "Les enfants regardaient le spectacle, émerveillés."
        ],
        formePlu: "émerveillés",
        formeFem: "émerveillée",
        formeFemPlu: "émerveillées"
    )

    // MARK: - Mots (Série 2 : écrire / réécriture / clarifier / lumineux)
    static let ecrire = MotClass(
        formeDico: "écrire",
        racineMorph: racineScript,
        suffixes: [suffixeEr],
        partieDiscours: .verbe,
        definitions: [
            "Tracer des signes graphiques représentant des mots ou des idées."
        ],
        motsApparantesWO: ["Write [EN]", "Escribir [ES]", "Scrivere [IT]"],
        note:
            "Verbe irrégulier du 3e groupe malgré la proximité morphologique avec script-.",
        exemples: [
            "Elle aime écrire des nouvelles le matin.",
            "Peux-tu écrire ton prénom ici ?",
        ]
    )

    static let reecriture = NomClass(
        formeDico: "réécriture",
        racineMorph: racineScript,
        racineMot: ecrire,
        prefixes: [prefixeRe],
        suffixes: [suffixeIon],
        definitions: [
            "Action de réécrire un texte.",
            "Version remaniée d'une œuvre.",
        ],
        motsApparantesFR: [ecrire],
        motsApparantesWO: ["Rewrite [EN]", "Reescritura [ES]"],
        note: "Nom féminin formé par préfixation en ré- et suffixation.",
        exemples: [
            "La réécriture du deuxième chapitre a pris trois jours."
        ],
        isLearned: true,
        genre: .feminin,
        formePluriel: "réécritures"
    )

    static let clarifier = MotClass(
        formeDico: "clarifier",
        racineMorph: racineClar,
        suffixes: [suffixeEr],
        partieDiscours: .verbe,
        definitions: ["Rendre plus clair, plus compréhensible."],
        motsApparantesWO: ["Clarify [EN]", "Clarificar [ES]"],
        note:
            "Employé aussi bien au sens propre (liquide) qu'au sens figuré (idée, situation).",
        exemples: [
            "Il a pris cinq minutes pour clarifier les règles du jeu."
        ]
    )

    static let lumineux = AdjectifClass(
        formeDico: "lumineux",
        racineMorph: racineLumen,
        suffixes: [suffixeEux],
        definitions: [
            "Qui émet de la lumière ou qui est baigné de lumière.",
            "Très clair, limpide ou brillant (sens figuré).",
        ],
        motsApparantesWO: ["Luminous [EN]", "Luminoso [ES/PT]"],
        note: "Alternance -eux / -euse au féminin.",
        exemples: [
            "L'atelier est très lumineux grâce aux grandes fenêtres.",
            "C'était une idée lumineuse.",
        ],
        formePlu: "lumineux",
        formeFem: "lumineuse",
        formeFemPlu: "lumineuses"
    )

    // MARK: - Liste globale
    static let allMots: [MotClass] = [
        coloriage,
        colorier,
        colorer,
        couleur,
        content,
        mecontent,
        emerveille,
        ecrire,
        reecriture,
        clarifier,
        lumineux,
    ]

    static let allRacines: [RacineMorphClass] = [
        racineColor,
        racineClar,
        racineLumen,
        racineScript,
        racineContent,
        racineMerveille,
    ]
}
