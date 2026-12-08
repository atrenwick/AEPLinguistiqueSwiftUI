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
        core: "color",
        origine: "latin"
    )

    static let racineContent = RacineMorphClass(
        core: "content",
        origine: "latin"
    )

    static let racineMerveille = RacineMorphClass(
        core: "mirabil",
        origine: "latin"
    )

    static let racineScript = RacineMorphClass(
        core: "script",
        origine: "latin"
    )

    static let racineClar = RacineMorphClass(
        core: "clar",
        origine: "latin"
    )

    static let racineLumen = RacineMorphClass(
        core: "lumin",
        origine: "latin"
    )

    // MARK: - Préfixes
    static let prefixeMe = AffixeClass(
        core: "mé",
        variations: ["mé", "més"],
        type: .prefixe,
        sens: ["Exprime la négation, le contraire ou une valeur péjorative"],
        origine: "francique"
    )

    static let prefixeE = AffixeClass(
        core: "é",
        variations: ["é", "ex", "es"],
        type: .prefixe,
        sens: ["Mouvement vers l'extérieur, achèvement"],
        origine: "latin"
    )

    static let prefixeRe = AffixeClass(
        core: "re",
        variations: ["re", "ré", "r"],
        type: .prefixe,
        sens: ["Répétition ou action en retour"],
        origine: "latin"
    )

    static let prefixeDe = AffixeClass(
        core: "dé",
        variations: ["dé", "dés", "de"],
        type: .prefixe,
        sens: ["Exprime la séparation, l'éloignement ou l'action inverse"],
        origine: "latin"
    )

    static let prefixeIn = AffixeClass(
        core: "in",
        variations: ["in", "im", "il", "ir"],
        type: .prefixe,
        sens: ["Exprime la négation ou le contraire"],
        origine: "latin"
    )

    // MARK: - Suffixes
    static let suffixeAge = AffixeClass(
        core: "age",
        variations: ["age"],
        type: .suffixe,
        sens: ["Action ou résultat de l'action exprimée par le verbe"],
        origine: "latin"
    )

    static let suffixeEr = AffixeClass(
        core: "er",
        variations: ["er", "ier"],
        type: .suffixe,
        sens: ["Forme un verbe du 1er groupe"],
        origine: "latin"
    )

    static let suffixeIon = AffixeClass(
        core: "ion",
        variations: ["ion", "ation", "ition"],
        type: .suffixe,
        sens: ["Action ou résultat d'une action"],
        origine: "latin"
    )

    static let suffixeEux = AffixeClass(
        core: "eux",
        variations: ["eux", "euse", "os"],
        type: .suffixe,
        sens: [
            "Qui possède la qualité ou l'abondance de ce que désigne la base"
        ],
        origine: "latin"
    )

    static let suffixeIs = AffixeClass(
        core: "is",
        variations: ["is"],
        type: .suffixe,
        sens: ["Indique une transformation ou une mise en état"],
        origine: "grec"
    )

    static let suffixeIfi = AffixeClass(
        core: "ifi",
        variations: ["ifi", "ific"],
        type: .suffixe,
        sens: ["Exprime l'idée de rendre ou de faire devenir"],
        origine: "latin"
    )

    static let suffixeUre = AffixeClass(
        core: "ure",
        variations: ["ure", "ture"],
        type: .suffixe,
        sens: ["Résultat ou produit d'une action"],
        origine: "latin"
    )

    static let suffixeMent = AffixeClass(
        core: "ment",
        variations: ["ment", "ement"],
        type: .suffixe,
        sens: ["Action, état ou résultat d'une action"],
        origine: "latin"
    )

    static let suffixeIble = AffixeClass(
        core: "ible",
        variations: ["ible", "able"],
        type: .suffixe,
        sens: ["Qui peut subir l'action exprimée par la base"],
        origine: "latin"
    )

    static let suffixeIte = AffixeClass(
        core: "ité",
        variations: ["ité", "té"],
        type: .suffixe,
        sens: ["Désigne une qualité ou un état abstrait"],
        origine: "latin"
    )

    // MARK: - Mots (Série 1 : couleur & dérivés)
    static let colorer = VerbeClass(
        formeDico: "colorer",
        radical: "color",
        racineMorph: racineColor,
        suffixes: [suffixeEr],
        definitions: [
            "Revêtir d'une couleur, donner de la couleur à quelque chose."
        ],
        motsApparentesWO: [
            "Color [EN]", "Colorear [ES]", "Colorare [IT]", "Colorir [PT]",
        ],
        note: "Dérivé directement du radical latin color-.",
        exemples: [
            "Les premiers rayons du soleil colorent les nuages."
        ],
        isStudying: true,
        groupe: .g1
    )

    static let colorier = VerbeClass(
        formeDico: "colorier",
        radical: "colori",
        racineMorph: racineColor,
        racineMot: colorer,
        suffixes: [suffixeEr],
        definitions: [
            "Appliquer de la couleur sur un dessin, une gravure."
        ],
        motsApparentesFR: [colorer],
        motsApparentesWO: [
            "Color [EN]", "Colorear [ES]", "Colorare [IT]", "Colorir [PT]",
        ],
        note: "Dérivé de colorer avec une valeur fréquentative.",
        exemples: [
            "Il aime colorier des cartes géographiques."
        ],
        isStudying: true,
        groupe: .g1
    )

    static let decolorer = VerbeClass(
        formeDico: "décolorer",
        radical: "color",
        racineMorph: racineColor,
        racineMot: colorer,
        prefixes: [prefixeDe],
        suffixes: [suffixeEr],
        definitions: [
            "Faire perdre sa couleur naturelle ou artificielle à quelque chose."
        ],
        motsApparentesFR: [colorer, colorier],
        antonymes: [colorer],
        motsApparentesWO: [
            "Decolor [EN]", "Decolorar [ES]", "Decolorare [IT]",
            "Descolorir [PT]",
        ],
        note: "Le préfixe dé- inverse le sens de colorer.",
        exemples: [
            "Le soleil a fini par décolorer les rideaux du salon."
        ],
        groupe: .g1
    )

    static let redecolorer = VerbeClass(
        formeDico: "redécolorer",
        radical: "color",
        racineMorph: racineColor,
        racineMot: decolorer,
        prefixes: [prefixeRe, prefixeDe],
        suffixes: [suffixeEr],
        definitions: [
            "Décolorer de nouveau."
        ],
        motsApparentesFR: [colorer, decolorer, colorier],
        motsApparentesWO: ["Redecolor [EN]", "Redecolorar [ES]"],
        note:
            "Combine deux préfixes (re- + dé-) pour exprimer la répétition d'une action inverse.",
        exemples: [
            "Elle a dû redécolorer ses racines avant d'appliquer la nouvelle teinte."
        ],
        groupe: .g1
    )

    static let coloriser = VerbeClass(
        formeDico: "coloriser",
        radical: "color",
        racineMorph: racineColor,
        racineMot: colorer,
        suffixes: [suffixeIs, suffixeEr],
        definitions: [
            "Ajouter de la couleur à une image ou un film en noir et blanc."
        ],
        motsApparentesFR: [colorer, colorier, decolorer],
        motsApparentesWO: [
            "Colorize [EN]", "Colorear [ES]", "Colorizzare [IT]",
            "Colorizar [PT]",
        ],
        note: "Emploi technique fréquent dans le cinéma et la photographie.",
        exemples: [
            "Des archivistes ont réussi à coloriser des films de 1900."
        ],
        groupe: .g1
    )

    static let colorisation = NomClass(
        formeDico: "colorisation",
        radical: "color",
        racineMorph: racineColor,
        racineMot: coloriser,
        suffixes: [suffixeIs, suffixeIon],
        definitions: [
            "Action de coloriser une image ou une œuvre audiovisuelle.",
            "Résultat de cette opération.",
        ],
        motsApparentesFR: [colorer, colorier, coloriser, decolorer],
        motsApparentesWO: [
            "Colorization [EN]", "Colorización [ES]", "Colorizzazione [IT]",
            "Colorização [PT]",
        ],
        note: "Accumule deux suffixes successifs (-is- + -ation).",
        exemples: [
            "La colorisation de cette bande dessinée a pris plusieurs semaines."
        ],
        genre: .feminin,
        formePlu: "colorisations"
    )

    static let couleur = NomClass(
        formeDico: "couleur",
        radical: "couleur",
        racineMorph: racineColor,
        definitions: [
            "Impression produite sur l'œil par la lumière réfléchie par un objet."
        ],
        motsApparentesFR: [
            colorer, colorier, decolorer, coloriser, colorisation,
        ],
        motsApparentesWO: [
            "Color [EN]", "Color [ES]", "Colore [IT]", "Cor [PT]",
        ],
        note: "Nom féminin issu du latin colorem.",
        exemples: [
            "Quelle est ta couleur préférée ?"
        ],
        genre: .feminin,
        formePlu: "couleurs"
    )

    static let coloriage = NomClass(
        formeDico: "coloriage",
        radical: "colori",
        racineMorph: racineColor,
        racineMot: colorier,
        suffixes: [suffixeAge],
        definitions: [
            "Action de colorier.",
            "Résultat de cette action.",
            "Dessin destiné à être colorié.",
        ],
        motsApparentesFR: [
            couleur, colorer, colorier, decolorer, coloriser, colorisation,
        ],
        motsApparentesWO: [
            "Coloring [EN]", "Coloreado [ES]", "Colorazione [IT]",
        ],
        note: "Formé sur le radical de colorier avec le suffixe -age.",
        exemples: [
            "Mon petit frère aime faire des coloriages."
        ],
        isStudying: true,
        genre: .masculin,
        formePlu: "coloriages"
    )

    // MARK: - Mots (Série 2 : content & merveille)
    static let content = AdjectifClass(
        formeDico: "content",
        radical: "content",
        racineMorph: racineContent,
        definitions: [
            "Qui éprouve de la satisfaction, de la joie."
        ],
        motsApparentesWO: [
            "Content [EN]", "Contento [ES]", "Contento [IT]", "Contente [PT]",
        ],
        note:
            "Issu du participe passé latin contentus (« qui se contient, satisfait »).",
        exemples: [
            "Elle est très contente du résultat."
        ],
        formePlu: "contents",
        formeFem: "contente",
        formeFemPlu: "contentes"
    )

    static let mecontent = AdjectifClass(
        formeDico: "mécontent",
        radical: "content",
        racineMorph: racineContent,
        racineMot: content,
        prefixes: [prefixeMe],
        definitions: [
            "Qui n'est pas satisfait, qui éprouve du déplaisir."
        ],
        motsApparentesFR: [content],
        antonymes: [content],
        motsApparentesWO: [
            "Discontent [EN]", "Descontento [ES]", "Scontento [IT]",
            "Descontente [PT]",
        ],
        note:
            "La préfixation en mé- crée un antonyme sans changer de catégorie grammaticale.",
        exemples: [
            "Les clients étaient mécontents du retard."
        ],
        formePlu: "mécontents",
        formeFem: "mécontente",
        formeFemPlu: "mécontentes"
    )

    static let mecontentement = NomClass(
        formeDico: "mécontentement",
        radical: "content",
        racineMorph: racineContent,
        racineMot: mecontent,
        prefixes: [prefixeMe],
        suffixes: [suffixeMent],
        definitions: [
            "Sentiment d'insatisfaction, d'irritation ou de déplaisir."
        ],
        motsApparentesFR: [content, mecontent],
        motsApparentesWO: [
            "Discontentment [EN]", "Descontentamiento [ES]",
            "Scontentamento [IT]", "Descontentamento [PT]",
        ],
        note: "Nominalisation de mécontent grâce au suffixe -ement.",
        exemples: [
            "Une vague de mécontentement s'est fait sentir après l'annonce."
        ],
        genre: .masculin,
        formePlu: "mécontentements"
    )

    static let merveilleux = AdjectifClass(
        formeDico: "merveilleux",
        radical: "merveill",
        racineMorph: racineMerveille,
        suffixes: [suffixeEux],
        definitions: [
            "Qui étonne par son caractère extraordinaire ou surnaturel.",
            "Admirable, remarquable.",
        ],
        motsApparentesWO: [
            "Marvelous [EN]", "Maravilloso [ES]", "Meraviglioso [IT]",
            "Maravilhoso [PT]",
        ],
        note: "Issu du latin mirabilia (« choses dignes d'admiration »).",
        exemples: [
            "Nous avons passé une soirée merveilleuse."
        ],
        formePlu: "merveilleux",
        formeFem: "merveilleuse",
        formeFemPlu: "merveilleuses"
    )

    static let emerveille = AdjectifClass(
        formeDico: "émerveillé",
        radical: "merveillé",
        racineMorph: racineMerveille,
        prefixes: [prefixeE],
        definitions: [
            "Qui ressent une vive admiration ou un vif étonnement."
        ],
        motsApparentesFR: [merveilleux],
        motsApparentesWO: [
            "Marveled [EN]", "Maravillado [ES]", "Meravigliato [IT]",
            "Maravilhado [PT]",
        ],
        note: "Participe passé du verbe émerveiller employé comme adjectif.",
        exemples: [
            "Les enfants regardaient le spectacle, émerveillés."
        ],
        formePlu: "émerveillés",
        formeFem: "émerveillée",
        formeFemPlu: "émerveillées"
    )

    // MARK: - Mots (Série 3 : écrire, clarifier & lumineux)
    static let ecrire = VerbeClass(
        formeDico: "écrire",
        radical: "écrire",
        racineMorph: racineScript,
        definitions: [
            "Tracer des signes graphiques représentant des mots ou des idées."
        ],
        motsApparentesWO: [
            "Scribe [EN]", "Escribir [ES]", "Scrivere [IT]", "Escrever [PT]",
        ],
        note:
            "Issu du latin scribere ; le radical savant script- réapparaît dans ses dérivés.",
        exemples: [
            "Elle aime écrire des nouvelles le matin.",
            "Peux-tu écrire ton prénom ici ?",
        ],
        isStudying: true,
        groupe: .g3
    )

    static let reecriture = NomClass(
        formeDico: "réécriture",
        radical: "écrit",
        racineMorph: racineScript,
        racineMot: ecrire,
        prefixes: [prefixeRe],
        suffixes: [suffixeUre],
        definitions: [
            "Action de réécrire un texte.",
            "Version remaniée d'une œuvre.",
        ],
        motsApparentesFR: [ecrire],
        motsApparentesWO: [
            "Reescritura [ES]", "Riscrittura [IT]", "Reescrita [PT]",
        ],
        note: "Combine le préfixe itératif ré- et le suffixe nominal -ure.",
        exemples: [
            "La réécriture du deuxième chapitre a pris trois jours."
        ],
        isStudying: true,
        genre: .feminin,
        formePlu: "réécritures"
    )

    static let indescriptible = AdjectifClass(
        formeDico: "indescriptible",
        radical: "script",
        racineMorph: racineScript,
        racineMot: ecrire,
        prefixes: [prefixeIn, prefixeDe],
        suffixes: [suffixeIble],
        definitions: [
            "Qu'on ne peut pas décrire par des mots, tant c'est intense ou étrange."
        ],
        motsApparentesFR: [ecrire, reecriture],
        motsApparentesWO: [
            "Indescribable [EN]", "Indescriptible [ES]", "Indescrivibile [IT]",
            "Indescritível [PT]",
        ],
        note:
            "Construit sur le radical savant script- avec deux préfixes (in- + de-) et le suffixe -ible.",
        exemples: [
            "Un calme indescriptible régnait sur la vallée au lever du jour."
        ],
        formePlu: "indescriptibles",
        formeFem: "indescriptible",
        formeFemPlu: "indescriptibles"
    )

    static let clarifier = VerbeClass(
        formeDico: "clarifier",
        radical: "clar",
        racineMorph: racineClar,
        suffixes: [suffixeIfi, suffixeEr],
        definitions: [
            "Rendre plus clair, plus compréhensible.",
            "Rendre un liquide limpide en éliminant ses impuretés.",
        ],
        motsApparentesWO: [
            "Clarify [EN]", "Clarificar [ES]", "Chiarificare [IT]",
            "Clarificar [PT]",
        ],
        note:
            "Employé aussi bien au sens propre (liquide) qu'au sens figuré (idée, situation).",
        exemples: [
            "Il a pris cinq minutes pour clarifier les règles du jeu."
        ],
        groupe: .g1
    )

    static let clarification = NomClass(
        formeDico: "clarification",
        radical: "clar",
        racineMorph: racineClar,
        racineMot: clarifier,
        suffixes: [suffixeIfi, suffixeIon],
        definitions: [
            "Action de clarifier, explication qui lève une ambiguïté.",
            "Opération qui consiste à rendre un liquide limpide.",
        ],
        motsApparentesFR: [clarifier],
        motsApparentesWO: [
            "Clarification [EN]", "Clarificación [ES]", "Chiarificazione [IT]",
            "Clarificação [PT]",
        ],
        note:
            "Formé sur le même radical savant que clarifier avec les suffixes -ific- et -ation.",
        exemples: [
            "Merci pour cette clarification, tout est beaucoup plus limpide."
        ],
        genre: .feminin,
        formePlu: "clarifications"
    )

    static let lumineux = AdjectifClass(
        formeDico: "lumineux",
        radical: "lumin",
        racineMorph: racineLumen,
        suffixes: [suffixeEux],
        definitions: [
            "Qui émet de la lumière ou qui est baigné de lumière.",
            "Très clair, limpide ou brillant (sens figuré).",
        ],
        motsApparentesWO: [
            "Luminous [EN]", "Luminoso [ES]", "Luminoso [IT]", "Luminoso [PT]",
        ],
        note: "Alternance -eux / -euse au féminin.",
        exemples: [
            "L'atelier est très lumineux grâce aux grandes fenêtres.",
            "C'était une idée lumineuse.",
        ],
        formePlu: "lumineux",
        formeFem: "lumineuse",
        formeFemPlu: "lumineuses"
    )

    static let luminosite = NomClass(
        formeDico: "luminosité",
        radical: "lumin",
        racineMorph: racineLumen,
        racineMot: lumineux,
        suffixes: [suffixeEux, suffixeIte],
        definitions: [
            "Qualité de ce qui est lumineux, intensité de la lumière."
        ],
        motsApparentesFR: [lumineux],
        motsApparentesWO: [
            "Luminosity [EN]", "Luminosidad [ES]", "Luminosità [IT]",
            "Luminosidade [PT]",
        ],
        note:
            "Conserve la variante savante -os- du suffixe -eux avant le suffixe -ité.",
        exemples: [
            "J'ai baissé la luminosité de mon écran pour lire le soir."
        ],
        genre: .feminin,
        formePlu: "luminosités"
    )

    // MARK: - Liste globale
    static let allMots: [MotClass] = [
        coloriage,
        colorier,
        colorer,
        decolorer,
        redecolorer,
        coloriser,
        colorisation,
        couleur,
        content,
        mecontent,
        mecontentement,
        merveilleux,
        emerveille,
        ecrire,
        reecriture,
        indescriptible,
        clarifier,
        clarification,
        lumineux,
        luminosite,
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
