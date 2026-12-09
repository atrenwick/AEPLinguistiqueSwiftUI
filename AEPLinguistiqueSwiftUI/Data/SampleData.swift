//
//  SampleData.swift
//  AEPLinguistiqueSwiftUI
//
//  Created by Apprenant 26 on 01/12/2026.
//

import Foundation

struct SampleData {

    // MARK: - Helper interne pour synonymes / antonymes légers

    private static func indiceMot(_ mot: String, _ nature: PartieDiscoursEnum)
        -> MotClass
    {
        MotClass(
            formeDico: mot,
            partieDiscours: nature,
            definitions: []
        )
    }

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

    static let racineServ = RacineMorphClass(
        core: "serv",
        origine: "latin"
    )

    static let racineFort = RacineMorphClass(
        core: "fort",
        origine: "latin"
    )

    static let racineSplend = RacineMorphClass(
        core: "splend",
        origine: "latin"
    )

    static let racineSimul = RacineMorphClass(
        core: "simul",
        origine: "latin"
    )

    static let racinePlic = RacineMorphClass(
        core: "plic",
        origine: "latin"
    )

    static let racineChron = RacineMorphClass(
        core: "chron",
        origine: "grec"
    )

    static let racineGraph = RacineMorphClass(
        core: "graph",
        origine: "grec"
    )

    static let racineSpect = RacineMorphClass(
        core: "spect",
        origine: "latin"
    )

    static let racinePort = RacineMorphClass(
        core: "port",
        origine: "latin"
    )

    static let racineVid = RacineMorphClass(
        core: "vid",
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

    static let prefixePre = AffixeClass(
        core: "pré",
        variations: ["pré", "pre"],
        type: .prefixe,
        sens: ["Indique l'antériorité dans le temps ou l'espace"],
        origine: "latin"
    )

    static let prefixeDis = AffixeClass(
        core: "dis",
        variations: ["dis", "dif", "di"],
        type: .prefixe,
        sens: ["Exprime la séparation, la dispersion ou la négation"],
        origine: "latin"
    )

    static let prefixeCom = AffixeClass(
        core: "com",
        variations: ["com", "con", "co", "col"],
        type: .prefixe,
        sens: ["Exprime la réunion, l'association ou l'achèvement"],
        origine: "latin"
    )

    static let prefixeA = AffixeClass(
        core: "a",
        variations: ["a", "ac", "af", "ap", "at"],
        type: .prefixe,
        sens: [
            "Indique la direction, le rapprochement ou le passage à un état"
        ],
        origine: "latin"
    )

    static let prefixeSyn = AffixeClass(
        core: "syn",
        variations: ["syn", "sym"],
        type: .prefixe,
        sens: ["Avec, ensemble, simultanément"],
        origine: "grec"
    )

    static let prefixeAna = AffixeClass(
        core: "ana",
        variations: ["ana", "an"],
        type: .prefixe,
        sens: ["À rebours, en remontant, à l'encontre"],
        origine: "grec"
    )

    static let prefixeTrans = AffixeClass(
        core: "trans",
        variations: ["trans", "tra"],
        type: .prefixe,
        sens: ["Au-delà, à travers, changement"],
        origine: "latin"
    )

    static let prefixeEx = AffixeClass(
        core: "ex",
        variations: ["ex", "é"],
        type: .prefixe,
        sens: ["Hors de, vers l'extérieur"],
        origine: "latin"
    )

    static let prefixeRetro = AffixeClass(
        core: "rétro",
        variations: ["rétro"],
        type: .prefixe,
        sens: ["En arrière, vers le passé"],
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
        sens: ["Action, état, résultat ou manière"],
        origine: "latin"
    )

    static let suffixeIble = AffixeClass(
        core: "ible",
        variations: ["ible", "able"],
        type: .suffixe,
        sens: ["Qui peut subir ou produire l'action exprimée par la base"],
        origine: "latin"
    )

    static let suffixeIte = AffixeClass(
        core: "ité",
        variations: ["ité", "té"],
        type: .suffixe,
        sens: ["Désigne une qualité ou un état abstrait"],
        origine: "latin"
    )

    static let suffixeAnce = AffixeClass(
        core: "ance",
        variations: ["ance", "ence"],
        type: .suffixe,
        sens: ["Action, état ou qualité résultant d'un verbe ou d'un adjectif"],
        origine: "latin"
    )

    static let suffixeEur = AffixeClass(
        core: "eur",
        variations: ["eur"],
        type: .suffixe,
        sens: ["Qualité abstraite ou état intense"],
        origine: "latin"
    )

    static let suffixeAnt = AffixeClass(
        core: "ant",
        variations: ["ant", "ent"],
        type: .suffixe,
        sens: ["Qui accomplit l'action ou présente la qualité"],
        origine: "latin"
    )

    static let suffixeIque = AffixeClass(
        core: "ique",
        variations: ["ique"],
        type: .suffixe,
        sens: ["Relatif à, qui est propre à"],
        origine: "grec"
    )

    static let suffixeLogie = AffixeClass(
        core: "logie",
        variations: ["logie"],
        type: .suffixe,
        sens: ["Science, étude ou discours"],
        origine: "grec"
    )

    static let suffixeGraphie = AffixeClass(
        core: "graphie",
        variations: ["graphie"],
        type: .suffixe,
        sens: ["Écriture, description ou représentation"],
        origine: "grec"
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
        synonymes: [
            indiceMot("teinter", .verbe), indiceMot("nuancer", .verbe),
        ],
        motsApparentesWO: [
            "Color [EN]", "Colorear [ES]", "Colorare [IT]", "Colorir [PT]",
        ],
        note: "Dérivé directement du radical latin color-.",
        exemples: [
            "Les premiers rayons du soleil colorent les nuages."
        ],
        isStudying: true,
        groupe: .g1,
        phonetique: "/kɔ.lɔ.ʁe/",
        categorie: "Art, culture et patrimoine",
        niveau: .easy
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
        synonymes: [
            indiceMot("peindre", .verbe), indiceMot("enluminer", .verbe),
        ],
        motsApparentesWO: [
            "Color [EN]", "Colorear [ES]", "Colorare [IT]", "Colorir [PT]",
        ],
        note: "Dérivé de colorer avec une valeur fréquentative.",
        exemples: [
            "Il aime colorier des cartes géographiques."
        ],
        isStudying: true,
        groupe: .g1,
        phonetique: "/kɔ.lɔ.ʁje/",
        categorie: "Art, culture et patrimoine",
        niveau: .easy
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
        synonymes: [
            indiceMot("blanchir", .verbe), indiceMot("ternir", .verbe),
        ],
        antonymes: [colorer],
        motsApparentesWO: [
            "Decolor [EN]", "Decolorar [ES]", "Decolorare [IT]",
            "Descolorir [PT]",
        ],
        note: "Le préfixe dé- inverse le sens de colorer.",
        exemples: [
            "Le soleil a fini par décolorer les rideaux du salon."
        ],
        groupe: .g1,
        phonetique: "/de.kɔ.lɔ.ʁe/",
        categorie: "Art, culture et patrimoine",
        niveau: .easy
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
        groupe: .g1,
        phonetique: "/ʁə.de.kɔ.lɔ.ʁe/",
        categorie: "Vie quotidienne",
        niveau: .hard,
        isWotdEligible: true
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
        groupe: .g1,
        phonetique: "/kɔ.lɔ.ʁi.ze/",
        categorie: "Art, culture et patrimoine",
        niveau: .hard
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
        formePlu: "colorisations",
        phonetique: "/kɔ.lɔ.ʁi.za.sjɔ̃/",
        categorie: "Art, culture et patrimoine",
        niveau: .hard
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
        synonymes: [indiceMot("teinte", .nom), indiceMot("nuance", .nom)],
        motsApparentesWO: [
            "Color [EN]", "Color [ES]", "Colore [IT]", "Cor [PT]",
        ],
        note: "Nom féminin issu du latin colorem.",
        exemples: [
            "Quelle est ta couleur préférée ?"
        ],
        genre: .feminin,
        formePlu: "couleurs",
        phonetique: "/ku.lœʁ/",
        categorie: "Art, culture et patrimoine",
        niveau: .easy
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
        formePlu: "coloriages",
        phonetique: "/kɔ.lɔ.ʁjaʒ/",
        categorie: "Art, culture et patrimoine",
        niveau: .easy
    )

    // MARK: - Mots (Série 2 : content & merveille)

    static let content = AdjectifClass(
        formeDico: "content",
        radical: "content",
        racineMorph: racineContent,
        definitions: [
            "Qui éprouve de la satisfaction, de la joie."
        ],
        synonymes: [
            indiceMot("satisfait", .adjectif), indiceMot("ravi", .adjectif),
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
        formeFemPlu: "contentes",
        phonetique: "/kɔ̃.tɑ̃/",
        categorie: "Émotions et relations",
        niveau: .easy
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
        synonymes: [
            indiceMot("insatisfait", .adjectif),
            indiceMot("contrarié", .adjectif),
        ],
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
        formeFemPlu: "mécontentes",
        phonetique: "/me.kɔ̃.tɑ̃/",
        categorie: "Émotions et relations",
        niveau: .easy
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
        synonymes: [
            indiceMot("insatisfaction", .nom), indiceMot("irritation", .nom),
        ],
        antonymes: [indiceMot("satisfaction", .nom)],
        motsApparentesWO: [
            "Discontentment [EN]", "Descontentamiento [ES]",
            "Scontentamento [IT]", "Descontentamento [PT]",
        ],
        note: "Nominalisation de mécontent grâce au suffixe -ement.",
        exemples: [
            "Une vague de mécontentement s'est fait sentir après l'annonce."
        ],
        genre: .masculin,
        formePlu: "mécontentements",
        phonetique: "/me.kɔ̃.tɑ̃t.mɑ̃/",
        categorie: "Émotions et relations",
        niveau: .easy,
        isWotdEligible: true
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
        synonymes: [
            indiceMot("extraordinaire", .adjectif),
            indiceMot("prodigieux", .adjectif),
        ],
        antonymes: [indiceMot("banal", .adjectif)],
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
        formeFemPlu: "merveilleuses",
        phonetique: "/mɛʁ.vɛ.jø/",
        categorie: "Émotions et relations",
        niveau: .easy
    )

    static let emerveille = AdjectifClass(
        formeDico: "émerveillé",
        radical: "merveill",
        racineMorph: racineMerveille,
        racineMot: merveilleux,
        prefixes: [prefixeE],
        definitions: [
            "Qui ressent une vive admiration ou un vif étonnement."
        ],
        motsApparentesFR: [merveilleux],
        synonymes: [
            indiceMot("ébloui", .adjectif), indiceMot("fasciné", .adjectif),
        ],
        antonymes: [indiceMot("blasé", .adjectif)],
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
        formeFemPlu: "émerveillées",
        phonetique: "/e.mɛʁ.vɛ.je/",
        categorie: "Émotions et relations",
        niveau: .easy
    )

    // MARK: - Mots (Série 3 : écrire, clarifier & lumineux)

    static let ecrire = VerbeClass(
        formeDico: "écrire",
        radical: "écri",
        racineMorph: racineScript,
        definitions: [
            "Tracer des signes graphiques représentant des mots ou des idées."
        ],
        synonymes: [indiceMot("rédiger", .verbe), indiceMot("noter", .verbe)],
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
        groupe: .g3,
        phonetique: "/e.kʁiʁ/",
        categorie: "Art, culture et patrimoine",
        niveau: .easy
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
        synonymes: [
            indiceMot("remaniement", .nom), indiceMot("refonte", .nom),
        ],
        motsApparentesWO: [
            "Reescritura [ES]", "Riscrittura [IT]", "Reescrita [PT]",
        ],
        note: "Combine le préfixe itératif ré- et le suffixe nominal -ure.",
        exemples: [
            "La réécriture du deuxième chapitre a pris trois jours."
        ],
        isStudying: true,
        genre: .feminin,
        formePlu: "réécritures",
        phonetique: "/ʁe.e.kʁi.tyʁ/",
        categorie: "Art, culture et patrimoine",
        niveau: .hard,
        isWotdEligible: true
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
        synonymes: [
            indiceMot("ineffable", .adjectif),
            indiceMot("indicible", .adjectif),
        ],
        antonymes: [indiceMot("descriptible", .adjectif)],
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
        formeFemPlu: "indescriptibles",
        phonetique: "/ɛ̃.dɛs.kʁip.tibl/",
        categorie: "Émotions et relations",
        niveau: .hard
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
        synonymes: [
            indiceMot("éclaircir", .verbe), indiceMot("expliciter", .verbe),
        ],
        antonymes: [indiceMot("embrouiller", .verbe)],
        motsApparentesWO: [
            "Clarify [EN]", "Clarificar [ES]", "Chiarificare [IT]",
            "Clarificar [PT]",
        ],
        note:
            "Employé aussi bien au sens propre (liquide) qu'au sens figuré (idée, situation).",
        exemples: [
            "Il a pris cinq minutes pour clarifier les règles du jeu."
        ],
        groupe: .g1,
        phonetique: "/kla.ʁi.fje/",
        categorie: "Vie quotidienne",
        niveau: .easy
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
        synonymes: [
            indiceMot("éclaircissement", .nom), indiceMot("explication", .nom),
        ],
        antonymes: [indiceMot("confusion", .nom)],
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
        formePlu: "clarifications",
        phonetique: "/kla.ʁi.fi.ka.sjɔ̃/",
        categorie: "Vie quotidienne",
        niveau: .hard,
        isWotdEligible: true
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
        synonymes: [
            indiceMot("éclatant", .adjectif), indiceMot("radieux", .adjectif),
        ],
        antonymes: [
            indiceMot("sombre", .adjectif), indiceMot("obscur", .adjectif),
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
        formeFemPlu: "lumineuses",
        phonetique: "/ly.mi.nø/",
        categorie: "Nature et environnement",
        niveau: .easy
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
        synonymes: [indiceMot("clarté", .nom), indiceMot("éclat", .nom)],
        antonymes: [indiceMot("obscurité", .nom)],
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
        formePlu: "luminosités",
        phonetique: "/ly.mi.nɔ.zi.te/",
        categorie: "Nature et environnement",
        niveau: .easy
    )

    // MARK: - Mots (Série 4 : Flashcards — Nature et environnement)

    static let ephemere = AdjectifClass(
        formeDico: "éphémère",
        radical: "éphémèr",
        definitions: [
            "Qui ne dure que très peu de temps."
        ],
        synonymes: [
            indiceMot("passager", .adjectif), indiceMot("fugace", .adjectif),
        ],
        antonymes: [
            indiceMot("durable", .adjectif), indiceMot("éternel", .adjectif),
        ],
        motsApparentesWO: [
            "Ephemeral [EN]", "Efímero [ES]", "Effimero [IT]", "Efémero [PT]",
        ],
        note: "Issu du grec ephêmeros (« qui ne dure qu'un jour »).",
        exemples: [
            "La beauté d'une sculpture de glace est éphémère."
        ],
        formePlu: "éphémères",
        formeFem: "éphémère",
        formeFemPlu: "éphémères",
        phonetique: "/e.fe.mɛʁ/",
        categorie: "Nature et environnement",
        niveau: .hard
    )

    static let luxuriant = AdjectifClass(
        formeDico: "luxuriant",
        radical: "luxuri",
        suffixes: [suffixeAnt],
        definitions: [
            "Qui pousse en abondance et avec vigueur."
        ],
        synonymes: [
            indiceMot("abondant", .adjectif), indiceMot("touffu", .adjectif),
        ],
        antonymes: [indiceMot("clairsemé", .adjectif)],
        motsApparentesWO: [
            "Luxuriant [EN]", "Lujuriante [ES]", "Lussureggiante [IT]",
            "Luxuriante [PT]",
        ],
        exemples: [
            "Une végétation luxuriante entoure la cascade."
        ],
        formePlu: "luxuriants",
        formeFem: "luxuriante",
        formeFemPlu: "luxuriantes",
        phonetique: "/lyk.sy.ʁjɑ̃/",
        categorie: "Nature et environnement",
        niveau: .hard
    )

    static let aride = AdjectifClass(
        formeDico: "aride",
        radical: "arid",
        definitions: [
            "Qui manque d'eau et où peu de plantes poussent."
        ],
        synonymes: [
            indiceMot("sec", .adjectif), indiceMot("désertique", .adjectif),
        ],
        antonymes: [
            indiceMot("humide", .adjectif), indiceMot("fertile", .adjectif),
        ],
        motsApparentesWO: [
            "Arid [EN]", "Árido [ES]", "Arido [IT]", "Árido [PT]",
        ],
        exemples: [
            "Les voyageurs traversent une région aride."
        ],
        formePlu: "arides",
        formeFem: "aride",
        formeFemPlu: "arides",
        phonetique: "/a.ʁid/",
        categorie: "Nature et environnement",
        niveau: .easy
    )

    static let preserver = VerbeClass(
        formeDico: "préserver",
        radical: "serv",
        racineMorph: racineServ,
        prefixes: [prefixePre],
        suffixes: [suffixeEr],
        definitions: [
            "Protéger quelque chose pour le maintenir en bon état."
        ],
        synonymes: [
            indiceMot("protéger", .verbe), indiceMot("sauvegarder", .verbe),
        ],
        antonymes: [indiceMot("détruire", .verbe)],
        motsApparentesWO: [
            "Preserve [EN]", "Preservar [ES]", "Preservare [IT]",
            "Preservar [PT]",
        ],
        note:
            "Formé sur le radical latin servare (« garder, veiller sur ») avec le préfixe pré-.",
        exemples: [
            "Nous devons préserver les océans."
        ],
        groupe: .g1,
        phonetique: "/pʁe.zɛʁ.ve/",
        categorie: "Nature et environnement",
        niveau: .easy
    )

    static let abondance = NomClass(
        formeDico: "abondance",
        radical: "abond",
        suffixes: [suffixeAnce],
        definitions: [
            "Présence de quelque chose en très grande quantité."
        ],
        synonymes: [
            indiceMot("profusion", .nom), indiceMot("foisonnement", .nom),
        ],
        antonymes: [indiceMot("pénurie", .nom), indiceMot("rareté", .nom)],
        motsApparentesWO: [
            "Abundance [EN]", "Abundancia [ES]", "Abbondanza [IT]",
            "Abundância [PT]",
        ],
        exemples: [
            "Les fruits poussent en abondance dans ce jardin."
        ],
        genre: .feminin,
        formePlu: "abondances",
        phonetique: "/a.bɔ̃.dɑ̃s/",
        categorie: "Nature et environnement",
        niveau: .easy
    )

    static let limpide = AdjectifClass(
        formeDico: "limpide",
        radical: "limpid",
        definitions: [
            "Qui est parfaitement clair et transparent."
        ],
        synonymes: [
            indiceMot("transparent", .adjectif),
            indiceMot("cristallin", .adjectif),
        ],
        antonymes: [
            indiceMot("trouble", .adjectif), indiceMot("opaque", .adjectif),
        ],
        motsApparentesWO: [
            "Limpid [EN]", "Límpido [ES]", "Limpido [IT]", "Límpido [PT]",
        ],
        exemples: [
            "On aperçoit les poissons dans cette eau limpide."
        ],
        formePlu: "limpides",
        formeFem: "limpide",
        formeFemPlu: "limpides",
        phonetique: "/lɛ̃.pid/",
        categorie: "Nature et environnement",
        niveau: .easy
    )

    static let sepanouir = VerbeClass(
        formeDico: "s'épanouir",
        radical: "épanoui",
        prefixes: [prefixeE],
        definitions: [
            "Se développer pleinement dans de bonnes conditions."
        ],
        synonymes: [
            indiceMot("fleurir", .verbe), indiceMot("s'éveiller", .verbe),
        ],
        antonymes: [indiceMot("se faner", .verbe)],
        exemples: [
            "Les roses s'épanouissent au soleil."
        ],
        groupe: .g3,
        phonetique: "/se.pa.nwiʁ/",
        categorie: "Nature et environnement",
        niveau: .easy
    )

    static let paisible = AdjectifClass(
        formeDico: "paisible",
        radical: "pais",
        suffixes: [suffixeIble],
        definitions: [
            "Qui est calme et sans agitation."
        ],
        synonymes: [
            indiceMot("tranquille", .adjectif), indiceMot("calme", .adjectif),
        ],
        antonymes: [
            indiceMot("agité", .adjectif), indiceMot("tumultueux", .adjectif),
        ],
        motsApparentesWO: [
            "Peaceful [EN]", "Apacible [ES]", "Placido [IT]", "Aprazível [PT]",
        ],
        exemples: [
            "Le village est paisible au lever du soleil."
        ],
        formePlu: "paisibles",
        formeFem: "paisible",
        formeFemPlu: "paisibles",
        phonetique: "/pɛ.zibl/",
        categorie: "Nature et environnement",
        niveau: .easy
    )

    // MARK: - Mots (Série 5 : Flashcards — Art, culture et patrimoine)

    static let incontournable = AdjectifClass(
        formeDico: "incontournable",
        radical: "contour",
        prefixes: [prefixeIn, prefixeCom],
        suffixes: [suffixeIble],
        definitions: [
            "Que l'on ne peut pas ignorer tant il est important."
        ],
        synonymes: [
            indiceMot("indispensable", .adjectif),
            indiceMot("essentiel", .adjectif),
        ],
        antonymes: [indiceMot("facultatif", .adjectif)],
        exemples: [
            "Ce musée est une étape incontournable du voyage."
        ],
        formePlu: "incontournables",
        formeFem: "incontournable",
        formeFemPlu: "incontournables",
        phonetique: "/ɛ̃.kɔ̃.tuʁ.nabl/",
        categorie: "Art, culture et patrimoine",
        niveau: .easy,
        isWotdEligible: true
    )

    static let majestueux = AdjectifClass(
        formeDico: "majestueux",
        radical: "majest",
        suffixes: [suffixeEux],
        definitions: [
            "Qui impressionne par sa grandeur et sa beauté."
        ],
        synonymes: [
            indiceMot("grandiose", .adjectif), indiceMot("imposant", .adjectif),
        ],
        antonymes: [indiceMot("modeste", .adjectif)],
        motsApparentesWO: [
            "Majestic [EN]", "Majestuoso [ES]", "Maestoso [IT]",
            "Majestoso [PT]",
        ],
        exemples: [
            "Un château majestueux domine la vallée."
        ],
        formePlu: "majestueux",
        formeFem: "majestueuse",
        formeFemPlu: "majestueuses",
        phonetique: "/ma.ʒɛs.tɥø/",
        categorie: "Art, culture et patrimoine",
        niveau: .easy
    )

    static let inacheve = AdjectifClass(
        formeDico: "inachevé",
        radical: "achev",
        prefixes: [prefixeIn, prefixeA],
        definitions: [
            "Qui n'a pas encore été entièrement terminé."
        ],
        synonymes: [
            indiceMot("incomplet", .adjectif), indiceMot("ébauché", .adjectif),
        ],
        antonymes: [
            indiceMot("achevé", .adjectif), indiceMot("terminé", .adjectif),
        ],
        exemples: [
            "Le peintre expose un tableau inachevé."
        ],
        formePlu: "inachevés",
        formeFem: "inachevée",
        formeFemPlu: "inachevées",
        phonetique: "/i.naʃ.ve/",
        categorie: "Art, culture et patrimoine",
        niveau: .easy
    )

    static let habilement = MotClass(
        formeDico: "habilement",
        radical: "habile",
        suffixes: [suffixeMent],
        partieDiscours: .adverbe,
        definitions: [
            "Avec adresse et maîtrise dans ses gestes."
        ],
        synonymes: [
            indiceMot("adroitement", .adverbe), indiceMot("finement", .adverbe),
        ],
        antonymes: [indiceMot("maladroitement", .adverbe)],
        exemples: [
            "L'artisan façonne habilement un vase."
        ],
        phonetique: "/a.bil.mɑ̃/",
        categorie: "Art, culture et patrimoine",
        niveau: .easy
    )

    static let orner = VerbeClass(
        formeDico: "orner",
        radical: "orn",
        suffixes: [suffixeEr],
        definitions: [
            "Décorer quelque chose pour le rendre plus beau."
        ],
        synonymes: [
            indiceMot("décorer", .verbe), indiceMot("embellir", .verbe),
        ],
        antonymes: [indiceMot("dépouiller", .verbe)],
        motsApparentesWO: [
            "Adorn [EN]", "Adornar [ES]", "Ornamentare [IT]", "Ornar [PT]",
        ],
        exemples: [
            "Des mosaïques ornent les murs du palais."
        ],
        groupe: .g1,
        phonetique: "/ɔʁ.ne/",
        categorie: "Art, culture et patrimoine",
        niveau: .easy
    )

    static let somptueux = AdjectifClass(
        formeDico: "somptueux",
        radical: "somptu",
        suffixes: [suffixeEux],
        definitions: [
            "Qui est très beau, riche et luxueux."
        ],
        synonymes: [
            indiceMot("luxueux", .adjectif), indiceMot("fastueux", .adjectif),
        ],
        antonymes: [
            indiceMot("simple", .adjectif), indiceMot("sobre", .adjectif),
        ],
        motsApparentesWO: [
            "Sumptuous [EN]", "Suntuoso [ES]", "Sontuoso [IT]", "Suntuoso [PT]",
        ],
        exemples: [
            "La danseuse porte une robe somptueuse."
        ],
        formePlu: "somptueux",
        formeFem: "somptueuse",
        formeFemPlu: "somptueuses",
        phonetique: "/sɔ̃p.tɥø/",
        categorie: "Art, culture et patrimoine",
        niveau: .hard
    )

    static let restaurer = VerbeClass(
        formeDico: "restaurer",
        radical: "staur",
        prefixes: [prefixeRe],
        suffixes: [suffixeEr],
        definitions: [
            "Remettre en bon état un objet ancien ou abîmé."
        ],
        synonymes: [
            indiceMot("rénover", .verbe), indiceMot("réhabiliter", .verbe),
        ],
        antonymes: [indiceMot("détériorer", .verbe)],
        motsApparentesWO: [
            "Restore [EN]", "Restaurar [ES]", "Restaurare [IT]",
            "Restaurar [PT]",
        ],
        exemples: [
            "L'artisan restaure un tableau ancien."
        ],
        groupe: .g1,
        phonetique: "/ʁɛs.to.ʁe/",
        categorie: "Art, culture et patrimoine",
        niveau: .easy
    )

    static let splendeur = NomClass(
        formeDico: "splendeur",
        radical: "splend",
        racineMorph: racineSplend,
        suffixes: [suffixeEur],
        definitions: [
            "Beauté remarquable qui suscite l'admiration."
        ],
        synonymes: [indiceMot("magnificence", .nom), indiceMot("éclat", .nom)],
        antonymes: [indiceMot("laideur", .nom)],
        motsApparentesWO: [
            "Splendor [EN]", "Esplendor [ES]", "Splendore [IT]",
            "Esplendor [PT]",
        ],
        exemples: [
            "Les visiteurs admirent la splendeur du palais."
        ],
        genre: .feminin,
        formePlu: "splendeurs",
        phonetique: "/splɑ̃.dœʁ/",
        categorie: "Art, culture et patrimoine",
        niveau: .easy
    )

    // MARK: - Mots (Série 6 : Flashcards — Émotions et relations)

    static let soulagement = NomClass(
        formeDico: "soulagement",
        radical: "soulage",
        suffixes: [suffixeMent],
        definitions: [
            "Sentiment ressenti lorsqu'une inquiétude disparaît."
        ],
        synonymes: [
            indiceMot("apaisement", .nom), indiceMot("réconfort", .nom),
        ],
        antonymes: [
            indiceMot("inquiétude", .nom), indiceMot("angoisse", .nom),
        ],
        exemples: [
            "Elle découvre ses résultats avec soulagement."
        ],
        genre: .masculin,
        formePlu: "soulagements",
        phonetique: "/su.laʒ.mɑ̃/",
        categorie: "Émotions et relations",
        niveau: .easy
    )

    static let enthousiaste = AdjectifClass(
        formeDico: "enthousiaste",
        radical: "enthousiast",
        definitions: [
            "Qui montre beaucoup de joie et d'intérêt."
        ],
        synonymes: [
            indiceMot("emballé", .adjectif), indiceMot("passionné", .adjectif),
        ],
        antonymes: [indiceMot("indifférent", .adjectif)],
        motsApparentesWO: [
            "Enthusiastic [EN]", "Entusiasta [ES]", "Entusiasta [IT]",
            "Entusiasta [PT]",
        ],
        exemples: [
            "Les enfants sont enthousiastes à l'idée de partir."
        ],
        formePlu: "enthousiastes",
        formeFem: "enthousiaste",
        formeFemPlu: "enthousiastes",
        phonetique: "/ɑ̃.tu.zjast/",
        categorie: "Émotions et relations",
        niveau: .easy
    )

    static let reticent = AdjectifClass(
        formeDico: "réticent",
        radical: "rétic",
        suffixes: [suffixeAnt],
        definitions: [
            "Qui hésite à accepter ou à faire quelque chose."
        ],
        synonymes: [
            indiceMot("hésitant", .adjectif), indiceMot("réservé", .adjectif),
        ],
        antonymes: [
            indiceMot("disposé", .adjectif),
            indiceMot("enthousiaste", .adjectif),
        ],
        motsApparentesWO: [
            "Reticent [EN]", "Reticente [ES]", "Reticente [IT]",
            "Reticente [PT]",
        ],
        exemples: [
            "Il est réticent à l'idée de monter à cheval."
        ],
        formePlu: "réticents",
        formeFem: "réticente",
        formeFemPlu: "réticentes",
        phonetique: "/ʁe.ti.sɑ̃/",
        categorie: "Émotions et relations",
        niveau: .hard
    )

    static let bienveillance = NomClass(
        formeDico: "bienveillance",
        radical: "veill",
        suffixes: [suffixeAnce],
        definitions: [
            "Attitude qui consiste à vouloir le bien des autres."
        ],
        synonymes: [indiceMot("bonté", .nom), indiceMot("empathie", .nom)],
        antonymes: [indiceMot("malveillance", .nom)],
        motsApparentesWO: [
            "Benevolence [EN]", "Benevolencia [ES]", "Benevolenza [IT]",
            "Benevolência [PT]",
        ],
        exemples: [
            "Elle accueille le nouvel élève avec bienveillance."
        ],
        genre: .feminin,
        formePlu: "bienveillances",
        phonetique: "/bjɛ̃.vɛ.jɑ̃s/",
        categorie: "Émotions et relations",
        niveau: .easy
    )

    static let reconforter = VerbeClass(
        formeDico: "réconforter",
        radical: "fort",
        racineMorph: racineFort,
        prefixes: [prefixeRe, prefixeCom],
        suffixes: [suffixeEr],
        definitions: [
            "Aider quelqu'un à retrouver le sourire ou le calme."
        ],
        synonymes: [
            indiceMot("consoler", .verbe), indiceMot("apaiser", .verbe),
        ],
        antonymes: [indiceMot("affliger", .verbe)],
        motsApparentesWO: [
            "Comfort [EN]", "Reconfortar [ES]", "Riconfortare [IT]",
            "Reconfortar [PT]",
        ],
        note: "Littéralement « rendre fort de nouveau » (re- + con- + fortis).",
        exemples: [
            "Elle réconforte son amie qui pleure."
        ],
        groupe: .g1,
        phonetique: "/ʁe.kɔ̃.fɔʁ.te/",
        categorie: "Émotions et relations",
        niveau: .easy
    )

    static let complicite = NomClass(
        formeDico: "complicité",
        radical: "plic",
        racineMorph: racinePlic,
        prefixes: [prefixeCom],
        suffixes: [suffixeIte],
        definitions: [
            "Entente profonde entre des personnes proches."
        ],
        synonymes: [
            indiceMot("connivence", .nom), indiceMot("harmonie", .nom),
        ],
        antonymes: [indiceMot("mésentente", .nom)],
        motsApparentesWO: [
            "Complicity [EN]", "Complicidad [ES]", "Complicità [IT]",
            "Cumplicidade [PT]",
        ],
        note: "Du latin complicare (« plier ensemble, entrelacer »).",
        exemples: [
            "Les deux sœurs partagent une grande complicité."
        ],
        genre: .feminin,
        formePlu: "complicités",
        phonetique: "/kɔ̃.pli.si.te/",
        categorie: "Émotions et relations",
        niveau: .easy
    )

    static let serein = AdjectifClass(
        formeDico: "serein",
        radical: "serein",
        definitions: [
            "Qui reste calme et sans inquiétude."
        ],
        synonymes: [
            indiceMot("apaisé", .adjectif), indiceMot("tranquille", .adjectif),
        ],
        antonymes: [
            indiceMot("anxieux", .adjectif), indiceMot("inquiet", .adjectif),
        ],
        motsApparentesWO: [
            "Serene [EN]", "Sereno [ES]", "Sereno [IT]", "Sereno [PT]",
        ],
        exemples: [
            "Il médite face à la mer, serein."
        ],
        formePlu: "sereins",
        formeFem: "sereine",
        formeFemPlu: "sereines",
        phonetique: "/sə.ʁɛ̃/",
        categorie: "Émotions et relations",
        niveau: .easy
    )

    static let rassembler = VerbeClass(
        formeDico: "rassembler",
        radical: "sembl",
        prefixes: [prefixeRe, prefixeA],
        suffixes: [suffixeEr],
        definitions: [
            "Faire venir plusieurs personnes dans un même lieu."
        ],
        synonymes: [
            indiceMot("réunir", .verbe), indiceMot("regrouper", .verbe),
        ],
        antonymes: [indiceMot("disperser", .verbe)],
        motsApparentesWO: [
            "Assemble [EN]", "Reunir [ES]", "Radunare [IT]", "Reunir [PT]",
        ],
        exemples: [
            "La fête rassemble toute la famille."
        ],
        groupe: .g1,
        phonetique: "/ʁa.sɑ̃.ble/",
        categorie: "Émotions et relations",
        niveau: .easy
    )

    // MARK: - Mots (Série 7 : Flashcards — Vie quotidienne)

    static let savoureux = AdjectifClass(
        formeDico: "savoureux",
        radical: "savour",
        suffixes: [suffixeEux],
        definitions: [
            "Qui possède un goût particulièrement agréable."
        ],
        synonymes: [
            indiceMot("délicieux", .adjectif), indiceMot("goûteux", .adjectif),
        ],
        antonymes: [
            indiceMot("fade", .adjectif), indiceMot("insipide", .adjectif),
        ],
        motsApparentesWO: [
            "Savory [EN]", "Sabroso [ES]", "Saporito [IT]", "Saboroso [PT]",
        ],
        exemples: [
            "Le chef prépare un plat savoureux."
        ],
        formePlu: "savoureux",
        formeFem: "savoureuse",
        formeFemPlu: "savoureuses",
        phonetique: "/sa.vu.ʁø/",
        categorie: "Vie quotidienne",
        niveau: .easy
    )

    static let copieux = AdjectifClass(
        formeDico: "copieux",
        radical: "copi",
        suffixes: [suffixeEux],
        definitions: [
            "Qui contient une grande quantité de nourriture."
        ],
        synonymes: [
            indiceMot("abondant", .adjectif), indiceMot("généreux", .adjectif),
        ],
        antonymes: [
            indiceMot("léger", .adjectif), indiceMot("frugal", .adjectif),
        ],
        motsApparentesWO: [
            "Copious [EN]", "Copioso [ES]", "Copioso [IT]", "Copioso [PT]",
        ],
        exemples: [
            "Ils partagent un petit-déjeuner copieux."
        ],
        formePlu: "copieux",
        formeFem: "copieuse",
        formeFemPlu: "copieuses",
        phonetique: "/kɔ.pjø/",
        categorie: "Vie quotidienne",
        niveau: .easy
    )

    static let dissimuler = VerbeClass(
        formeDico: "dissimuler",
        radical: "simul",
        racineMorph: racineSimul,
        prefixes: [prefixeDis],
        suffixes: [suffixeEr],
        definitions: [
            "Cacher quelque chose pour empêcher qu'on le voie."
        ],
        synonymes: [indiceMot("cacher", .verbe), indiceMot("masquer", .verbe)],
        antonymes: [
            indiceMot("dévoiler", .verbe), indiceMot("révéler", .verbe),
        ],
        motsApparentesWO: [
            "Dissimulate [EN]", "Disimular [ES]", "Dissimulare [IT]",
            "Dissimular [PT]",
        ],
        exemples: [
            "L'enfant dissimule un cadeau derrière son dos."
        ],
        groupe: .g1,
        phonetique: "/di.si.my.le/",
        categorie: "Vie quotidienne",
        niveau: .easy
    )

    static let delicatement = MotClass(
        formeDico: "délicatement",
        radical: "délicate",
        suffixes: [suffixeMent],
        partieDiscours: .adverbe,
        definitions: [
            "Avec douceur et précision dans ses gestes."
        ],
        synonymes: [
            indiceMot("doucement", .adverbe), indiceMot("finement", .adverbe),
        ],
        antonymes: [
            indiceMot("rudement", .adverbe), indiceMot("brusquement", .adverbe),
        ],
        motsApparentesWO: [
            "Delicately [EN]", "Delicadamente [ES]", "Delicatamente [IT]",
            "Delicadamente [PT]",
        ],
        exemples: [
            "Elle dépose délicatement la tasse sur la table."
        ],
        phonetique: "/de.li.kat.mɑ̃/",
        categorie: "Vie quotidienne",
        niveau: .easy
    )

    static let impeccable = AdjectifClass(
        formeDico: "impeccable",
        radical: "pecc",
        prefixes: [prefixeIn],
        suffixes: [suffixeIble],
        definitions: [
            "Qui est parfaitement propre ou sans défaut."
        ],
        synonymes: [
            indiceMot("irréprochable", .adjectif),
            indiceMot("soigné", .adjectif),
        ],
        antonymes: [indiceMot("négligé", .adjectif)],
        motsApparentesWO: [
            "Impeccable [EN]", "Impecable [ES]", "Impeccabile [IT]",
            "Impecável [PT]",
        ],
        exemples: [
            "Sa cuisine est impeccable."
        ],
        formePlu: "impeccables",
        formeFem: "impeccable",
        formeFemPlu: "impeccables",
        phonetique: "/ɛ̃.pɛ.kabl/",
        categorie: "Vie quotidienne",
        niveau: .easy
    )

    static let astucieux = AdjectifClass(
        formeDico: "astucieux",
        radical: "astuci",
        suffixes: [suffixeEux],
        definitions: [
            "Qui montre de l'intelligence et de l'inventivité."
        ],
        synonymes: [
            indiceMot("ingénieux", .adjectif), indiceMot("malin", .adjectif),
        ],
        antonymes: [indiceMot("mal conçu", .adjectif)],
        motsApparentesWO: [
            "Astute [EN]", "Astuto [ES]", "Astuto [IT]", "Astuto [PT]",
        ],
        exemples: [
            "Il crée un rangement astucieux sous l'escalier."
        ],
        formePlu: "astucieux",
        formeFem: "astucieuse",
        formeFemPlu: "astucieuses",
        phonetique: "/as.ty.sjø/",
        categorie: "Vie quotidienne",
        niveau: .easy
    )

    static let mur = AdjectifClass(
        formeDico: "mûr",
        radical: "mûr",
        definitions: [
            "Qui a atteint le stade où il peut être consommé."
        ],
        synonymes: [indiceMot("à point", .adjectif)],
        antonymes: [indiceMot("vert", .adjectif)],
        motsApparentesWO: [
            "Mature [EN]", "Maduro [ES]", "Maturo [IT]", "Maduro [PT]",
        ],
        exemples: [
            "Elle cueille une pêche bien mûre."
        ],
        formePlu: "mûrs",
        formeFem: "mûre",
        formeFemPlu: "mûres",
        phonetique: "/myʁ/",
        categorie: "Vie quotidienne",
        niveau: .easy
    )

    static let deployer = VerbeClass(
        formeDico: "déployer",
        radical: "ploy",
        racineMorph: racinePlic,
        prefixes: [prefixeDe],
        suffixes: [suffixeEr],
        definitions: [
            "Ouvrir ou étendre quelque chose qui était replié."
        ],
        synonymes: [
            indiceMot("déplier", .verbe), indiceMot("étendre", .verbe),
        ],
        antonymes: [indiceMot("replier", .verbe)],
        motsApparentesWO: [
            "Deploy [EN]", "Desplegar [ES]", "Dispiegare [IT]",
            "Desdobrar [PT]",
        ],
        exemples: [
            "Il déploie son parasol sur la plage."
        ],
        groupe: .g1,
        phonetique: "/de.plwa.je/",
        categorie: "Vie quotidienne",
        niveau: .easy
    )

    // MARK: - Mots (Série 8 : Flashcards — Voyage et découverte)

    static let audacieux = AdjectifClass(
        formeDico: "audacieux",
        radical: "audaci",
        suffixes: [suffixeEux],
        definitions: [
            "Qui ose faire des choses nouvelles ou difficiles."
        ],
        synonymes: [
            indiceMot("intrépide", .adjectif), indiceMot("hardi", .adjectif),
        ],
        antonymes: [
            indiceMot("timoré", .adjectif), indiceMot("prudent", .adjectif),
        ],
        motsApparentesWO: [
            "Audacious [EN]", "Audaz [ES]", "Audace [IT]", "Audaz [PT]",
        ],
        exemples: [
            "L'alpiniste entreprend une ascension audacieuse."
        ],
        formePlu: "audacieux",
        formeFem: "audacieuse",
        formeFemPlu: "audacieuses",
        phonetique: "/o.da.sjø/",
        categorie: "Voyage et découverte",
        niveau: .easy
    )

    static let spacieux = AdjectifClass(
        formeDico: "spacieux",
        radical: "spaci",
        suffixes: [suffixeEux],
        definitions: [
            "Qui offre beaucoup de place à l'intérieur."
        ],
        synonymes: [
            indiceMot("vaste", .adjectif), indiceMot("ample", .adjectif),
        ],
        antonymes: [
            indiceMot("exigu", .adjectif), indiceMot("étroit", .adjectif),
        ],
        motsApparentesWO: [
            "Spacious [EN]", "Espacioso [ES]", "Spazioso [IT]", "Espaçoso [PT]",
        ],
        exemples: [
            "Les voyageurs découvrent une chambre spacieuse."
        ],
        formePlu: "spacieux",
        formeFem: "spacieuse",
        formeFemPlu: "spacieuses",
        phonetique: "/spa.sjø/",
        categorie: "Voyage et découverte",
        niveau: .easy
    )

    static let insolite = AdjectifClass(
        formeDico: "insolite",
        radical: "solit",
        prefixes: [prefixeIn],
        definitions: [
            "Qui surprend parce qu'il sort de l'ordinaire."
        ],
        synonymes: [
            indiceMot("inhabituel", .adjectif),
            indiceMot("singulier", .adjectif),
        ],
        antonymes: [
            indiceMot("ordinaire", .adjectif), indiceMot("banal", .adjectif),
        ],
        motsApparentesWO: [
            "Insolite [EN]", "Insólito [ES]", "Insolito [IT]", "Insólito [PT]",
        ],
        exemples: [
            "Ils passent la nuit dans un hôtel insolite."
        ],
        formePlu: "insolites",
        formeFem: "insolite",
        formeFemPlu: "insolites",
        phonetique: "/ɛ̃.sɔ.lit/",
        categorie: "Voyage et découverte",
        niveau: .hard
    )

    static let frequente = AdjectifClass(
        formeDico: "fréquenté",
        radical: "fréquent",
        definitions: [
            "Où de nombreuses personnes se rendent régulièrement."
        ],
        synonymes: [
            indiceMot("populaire", .adjectif), indiceMot("animé", .adjectif),
        ],
        antonymes: [
            indiceMot("désert", .adjectif), indiceMot("isolé", .adjectif),
        ],
        exemples: [
            "Cette plage est très fréquentée en été."
        ],
        formePlu: "fréquentés",
        formeFem: "fréquentée",
        formeFemPlu: "fréquentées",
        phonetique: "/fʁe.kɑ̃.te/",
        categorie: "Voyage et découverte",
        niveau: .easy
    )

    static let escarpe = AdjectifClass(
        formeDico: "escarpé",
        radical: "escarp",
        definitions: [
            "Qui présente une pente forte et difficile à monter."
        ],
        synonymes: [
            indiceMot("abrupt", .adjectif), indiceMot("raide", .adjectif),
        ],
        antonymes: [indiceMot("plat", .adjectif)],
        motsApparentesWO: ["Escarpado [ES]", "Scosceso [IT]", "Íngreme [PT]"],
        exemples: [
            "Les randonneurs suivent un sentier escarpé."
        ],
        formePlu: "escarpés",
        formeFem: "escarpée",
        formeFemPlu: "escarpées",
        phonetique: "/ɛs.kaʁ.pe/",
        categorie: "Voyage et découverte",
        niveau: .hard
    )

    static let eblouissant = AdjectifClass(
        formeDico: "éblouissant",
        radical: "éblouiss",
        prefixes: [prefixeE],
        suffixes: [suffixeAnt],
        definitions: [
            "Qui brille très fortement ou impressionne beaucoup."
        ],
        synonymes: [
            indiceMot("brillant", .adjectif),
            indiceMot("resplendissant", .adjectif),
        ],
        antonymes: [indiceMot("terne", .adjectif)],
        exemples: [
            "Le soleil offre un spectacle éblouissant."
        ],
        formePlu: "éblouissants",
        formeFem: "éblouissante",
        formeFemPlu: "éblouissantes",
        phonetique: "/e.blwi.sɑ̃/",
        categorie: "Voyage et découverte",
        niveau: .easy
    )

    static let saventurer = VerbeClass(
        formeDico: "s'aventurer",
        radical: "aventur",
        suffixes: [suffixeEr],
        definitions: [
            "Aller dans un endroit inconnu ou peu familier."
        ],
        synonymes: [
            indiceMot("s'engager", .verbe), indiceMot("se risquer", .verbe),
        ],
        antonymes: [indiceMot("se retirer", .verbe)],
        motsApparentesWO: [
            "Venture [EN]", "Aventurarse [ES]", "Avventurarsi [IT]",
            "Aventurar-se [PT]",
        ],
        exemples: [
            "Les explorateurs s'aventurent dans la forêt."
        ],
        groupe: .g1,
        phonetique: "/sa.vɑ̃.ty.ʁe/",
        categorie: "Voyage et découverte",
        niveau: .easy
    )

    static let accessible = AdjectifClass(
        formeDico: "accessible",
        radical: "cess",
        prefixes: [prefixeA],
        suffixes: [suffixeIble],
        definitions: [
            "Que l'on peut atteindre ou rejoindre facilement."
        ],
        synonymes: [
            indiceMot("atteignable", .adjectif),
            indiceMot("abordable", .adjectif),
        ],
        antonymes: [indiceMot("inaccessible", .adjectif)],
        motsApparentesWO: [
            "Accessible [EN]", "Accesible [ES]", "Accessibile [IT]",
            "Acessível [PT]",
        ],
        exemples: [
            "Le refuge est accessible par un petit chemin."
        ],
        formePlu: "accessibles",
        formeFem: "accessible",
        formeFemPlu: "accessibles",
        phonetique: "/ak.sɛ.sibl/",
        categorie: "Voyage et découverte",
        niveau: .easy
    )

    // MARK: - Mots (Série 9 : Jeu de synonymes — Vocabulaire soutenu & catégories)

    static let evanescent = AdjectifClass(
        formeDico: "évanescent",
        radical: "évanesc",
        prefixes: [prefixeE],
        suffixes: [suffixeAnt],
        definitions: [
            "Qui s'efface ou disparaît progressivement comme une brume."
        ],
        synonymes: [
            ephemere, indiceMot("fugace", .adjectif),
            indiceMot("éthéré", .adjectif),
        ],
        antonymes: [indiceMot("persistant", .adjectif)],
        motsApparentesWO: [
            "Evanescent [EN]", "Evanescente [ES]", "Evanescente [IT]",
            "Evanescente [PT]",
        ],
        exemples: [
            "Un parfum évanescent flottait encore dans la pièce."
        ],
        formePlu: "évanescents",
        formeFem: "évanescente",
        formeFemPlu: "évanescentes",
        phonetique: "/e.va.nɛ.sɑ̃/",
        categorie: "Évanescent",
        niveau: .hard
    )

    static let fugace = AdjectifClass(
        formeDico: "fugace",
        radical: "fug",
        definitions: [
            "Qui passe très vite et ne laisse qu'une impression brève."
        ],
        synonymes: [ephemere, evanescent, indiceMot("éthéré", .adjectif)],
        antonymes: [indiceMot("durable", .adjectif)],
        motsApparentesWO: [
            "Fugacious [EN]", "Fugaz [ES]", "Fugace [IT]", "Fugaz [PT]",
        ],
        exemples: [
            "Elle lui adressa un sourire fugace avant de disparaître."
        ],
        formePlu: "fugaces",
        formeFem: "fugace",
        formeFemPlu: "fugaces",
        phonetique: "/fy.gas/",
        categorie: "Évanescent",
        niveau: .hard
    )

    static let recalcitrant = AdjectifClass(
        formeDico: "récalcitrant",
        radical: "calcitr",
        prefixes: [prefixeRe],
        suffixes: [suffixeAnt],
        definitions: [
            "Qui résiste avec obstination à l'autorité ou à ce qu'on lui demande."
        ],
        synonymes: [
            indiceMot("réfractaire", .adjectif),
            indiceMot("obstiné", .adjectif),
        ],
        antonymes: [indiceMot("docile", .adjectif)],
        motsApparentesWO: [
            "Recalcitrant [EN]", "Recalcitrante [ES]", "Recalcitrante [IT]",
            "Recalcitrante [PT]",
        ],
        exemples: [
            "Il a fallu convaincre les membres les plus récalcitrants."
        ],
        formePlu: "récalcitrants",
        formeFem: "récalcitrante",
        formeFemPlu: "récalcitrantes",
        phonetique: "/ʁe.kal.si.tʁɑ̃/",
        categorie: "Récalcitrant",
        niveau: .hard
    )

    static let esoterique = AdjectifClass(
        formeDico: "ésotérique",
        radical: "ésotér",
        suffixes: [suffixeIque],
        definitions: [
            "Qui n'est compréhensible que par un petit nombre d'initiés."
        ],
        synonymes: [
            indiceMot("abstruse", .adjectif), indiceMot("récondite", .adjectif),
        ],
        antonymes: [
            indiceMot("accessible", .adjectif), indiceMot("limpide", .adjectif),
        ],
        motsApparentesWO: [
            "Esoteric [EN]", "Esotérico [ES]", "Esoterico [IT]",
            "Esotérico [PT]",
        ],
        exemples: [
            "Ce manuscrit renferme des symboles ésotériques."
        ],
        formePlu: "ésotériques",
        formeFem: "ésotérique",
        formeFemPlu: "ésotériques",
        phonetique: "/e.zɔ.te.ʁik/",
        categorie: "Récondite",
        niveau: .hard
    )

    static let implicitement = MotClass(
        formeDico: "implicitement",
        radical: "plic",
        racineMorph: racinePlic,
        prefixes: [prefixeIn],
        suffixes: [suffixeMent],
        partieDiscours: .adverbe,
        definitions: [
            "D'une manière sous-entendue, sans être exprimé ouvertement."
        ],
        motsApparentesFR: [complicite, deployer],
        synonymes: [
            indiceMot("tacitement", .adverbe),
            indiceMot("sous-jacemment", .adverbe),
        ],
        antonymes: [indiceMot("explicitement", .adverbe)],
        motsApparentesWO: [
            "Implicitly [EN]", "Implícitamente [ES]", "Implicitamente [IT]",
            "Implicitamente [PT]",
        ],
        exemples: [
            "En signant, il a implicitement accepté toutes les conditions."
        ],
        phonetique: "/ɛ̃.pli.sit.mɑ̃/",
        categorie: "Implicitement",
        niveau: .hard
    )

    static let maison = NomClass(
        formeDico: "maison",
        radical: "maison",
        definitions: [
            "Bâtiment construit pour servir d'habitation."
        ],
        synonymes: [indiceMot("demeure", .nom), indiceMot("logis", .nom)],
        motsApparentesWO: [
            "Mansion [EN]", "Mansión [ES]", "Magione [IT]", "Mansão [PT]",
        ],
        exemples: [
            "Ils ont restauré une vieille maison en pierre."
        ],
        genre: .feminin,
        formePlu: "maisons",
        phonetique: "/mɛ.zɔ̃/",
        categorie: "Maison",
        niveau: .easy
    )

    static let appartement = NomClass(
        formeDico: "appartement",
        radical: "appart",
        suffixes: [suffixeMent],
        definitions: [
            "Logement composé de plusieurs pièces dans un immeuble."
        ],
        motsApparentesFR: [maison],
        motsApparentesWO: [
            "Apartment [EN]", "Apartamento [ES]", "Appartamento [IT]",
            "Apartamento [PT]",
        ],
        exemples: [
            "Son appartement donne sur une cour paisible."
        ],
        genre: .masculin,
        formePlu: "appartements",
        phonetique: "/a.paʁ.tə.mɑ̃/",
        categorie: "Maison",
        niveau: .easy
    )

    static let hotel = NomClass(
        formeDico: "hôtel",
        radical: "hôtel",
        definitions: [
            "Établissement commercial qui loue des chambres meublées aux voyageurs."
        ],
        motsApparentesWO: [
            "Hotel [EN]", "Hotel [ES]", "Hotel [IT]", "Hotel [PT]",
        ],
        exemples: [
            "Nous avons réservé un petit hôtel près de la gare."
        ],
        genre: .masculin,
        formePlu: "hôtels",
        phonetique: "/o.tɛl/",
        categorie: "Maison",
        niveau: .easy
    )

    // MARK: - Mots (Série 10 : Familles morphologiques grecques et latines)

    static let chronique = AdjectifClass(
        formeDico: "chronique",
        radical: "chron",
        racineMorph: racineChron,
        suffixes: [suffixeIque],
        definitions: [
            "Qui dure longtemps ou revient régulièrement."
        ],
        synonymes: [
            indiceMot("persistant", .adjectif),
            indiceMot("récurrent", .adjectif),
        ],
        antonymes: [ephemere, indiceMot("aigu", .adjectif)],
        motsApparentesWO: [
            "Chronic [EN]", "Crónico [ES]", "Cronico [IT]", "Crónico [PT]",
        ],
        note: "Formé sur la racine grecque khronos (« temps »).",
        exemples: [
            "Il souffre d'une fatigue chronique depuis l'hiver."
        ],
        formePlu: "chroniques",
        formeFem: "chronique",
        formeFemPlu: "chroniques",
        phonetique: "/kʁɔ.nik/",
        categorie: "Vie quotidienne",
        niveau: .easy
    )

    static let chronologie = NomClass(
        formeDico: "chronologie",
        radical: "chron",
        racineMorph: racineChron,
        suffixes: [suffixeLogie],
        definitions: [
            "Succession des événements dans le temps.",
            "Science qui étudie les dates historiques.",
        ],
        motsApparentesFR: [chronique],
        motsApparentesWO: [
            "Chronology [EN]", "Cronología [ES]", "Cronologia [IT]",
            "Cronologia [PT]",
        ],
        exemples: [
            "L'historien a rétabli la chronologie exacte des faits."
        ],
        genre: .feminin,
        formePlu: "chronologies",
        phonetique: "/kʁɔ.nɔ.lɔ.ʒi/",
        categorie: "Art, culture et patrimoine",
        niveau: .easy
    )

    static let synchroniser = VerbeClass(
        formeDico: "synchroniser",
        radical: "chron",
        racineMorph: racineChron,
        prefixes: [prefixeSyn],
        suffixes: [suffixeIs, suffixeEr],
        definitions: [
            "Faire se produire plusieurs actions exactement en même temps."
        ],
        motsApparentesFR: [chronique, chronologie],
        synonymes: [
            indiceMot("coordonner", .verbe), indiceMot("accorder", .verbe),
        ],
        motsApparentesWO: [
            "Synchronize [EN]", "Sincronizar [ES]", "Sincronizzare [IT]",
            "Sincronizar [PT]",
        ],
        note:
            "Combine le préfixe grec syn- (« ensemble ») et la racine chron- (« temps »).",
        exemples: [
            "Les danseurs doivent synchroniser leurs mouvements."
        ],
        groupe: .g1,
        phonetique: "/sɛ̃.kʁɔ.ni.ze/",
        categorie: "Vie quotidienne",
        niveau: .hard
    )

    static let anachronisme = NomClass(
        formeDico: "anachronisme",
        radical: "chron",
        racineMorph: racineChron,
        prefixes: [prefixeAna],
        definitions: [
            "Erreur qui consiste à placer un fait ou un objet à une époque qui n'est pas la sienne."
        ],
        motsApparentesFR: [chronique, chronologie, synchroniser],
        motsApparentesWO: [
            "Anachronism [EN]", "Anacronismo [ES]", "Anacronismo [IT]",
            "Anacronismo [PT]",
        ],
        note: "Littéralement « à contre-temps » (ana- + chron-).",
        exemples: [
            "Une montre-bracelet dans un film médiéval est un anachronisme."
        ],
        genre: .masculin,
        formePlu: "anachronismes",
        phonetique: "/a.na.kʁɔ.nism/",
        categorie: "Art, culture et patrimoine",
        niveau: .hard
    )

    static let biographie = NomClass(
        formeDico: "biographie",
        radical: "graph",
        racineMorph: racineGraph,
        suffixes: [suffixeGraphie],
        definitions: [
            "Récit écrit de la vie d'une personne."
        ],
        motsApparentesWO: [
            "Biography [EN]", "Biografía [ES]", "Biografia [IT]",
            "Biografia [PT]",
        ],
        exemples: [
            "Je lis une biographie passionnante sur cette compositrice."
        ],
        genre: .feminin,
        formePlu: "biographies",
        phonetique: "/bjɔ.gʁa.fi/",
        categorie: "Art, culture et patrimoine",
        niveau: .easy
    )

    static let calligraphie = NomClass(
        formeDico: "calligraphie",
        radical: "graph",
        racineMorph: racineGraph,
        suffixes: [suffixeGraphie],
        definitions: [
            "Art de bien former les caractères d'écriture manuscrite."
        ],
        motsApparentesFR: [biographie],
        motsApparentesWO: [
            "Calligraphy [EN]", "Caligrafía [ES]", "Calligrafia [IT]",
            "Caligrafia [PT]",
        ],
        note: "Du grec kallos (« beauté ») et graphein (« écrire »).",
        exemples: [
            "Elle pratique la calligraphie à la plume."
        ],
        genre: .feminin,
        formePlu: "calligraphies",
        phonetique: "/ka.li.gʁa.fi/",
        categorie: "Art, culture et patrimoine",
        niveau: .hard
    )

    static let inspecter = VerbeClass(
        formeDico: "inspecter",
        radical: "spect",
        racineMorph: racineSpect,
        prefixes: [prefixeIn],
        suffixes: [suffixeEr],
        definitions: [
            "Examiner avec soin et attention."
        ],
        synonymes: [
            indiceMot("examiner", .verbe), indiceMot("contrôler", .verbe),
        ],
        motsApparentesWO: [
            "Inspect [EN]", "Inspeccionar [ES]", "Ispezionare [IT]",
            "Inspecionar [PT]",
        ],
        note: "Du latin inspicere (« regarder dans, observer »).",
        exemples: [
            "L'ingénieur vient inspecter la structure du pont."
        ],
        groupe: .g1,
        phonetique: "/ɛ̃s.pɛk.te/",
        categorie: "Vie quotidienne",
        niveau: .easy
    )

    static let retrospective = NomClass(
        formeDico: "rétrospective",
        radical: "spect",
        racineMorph: racineSpect,
        prefixes: [prefixeRetro],
        definitions: [
            "Exposition ou regard d'ensemble qui retrace l'œuvre passée d'un artiste."
        ],
        motsApparentesFR: [inspecter],
        motsApparentesWO: [
            "Retrospective [EN]", "Retrospectiva [ES]", "Retrospettiva [IT]",
            "Retrospetiva [PT]",
        ],
        note: "Littéralement « qui regarde en arrière » (rétro- + spect-).",
        exemples: [
            "Le musée consacre une rétrospective à ce photographe."
        ],
        genre: .feminin,
        formePlu: "rétrospectives",
        phonetique: "/ʁe.tʁɔs.pɛk.tiv/",
        categorie: "Art, culture et patrimoine",
        niveau: .hard
    )

    static let transporter = VerbeClass(
        formeDico: "transporter",
        radical: "port",
        racineMorph: racinePort,
        prefixes: [prefixeTrans],
        suffixes: [suffixeEr],
        definitions: [
            "Porter ou déplacer d'un lieu à un autre."
        ],
        synonymes: [
            indiceMot("acheminer", .verbe), indiceMot("convoyer", .verbe),
        ],
        motsApparentesWO: [
            "Transport [EN]", "Transportar [ES]", "Trasportare [IT]",
            "Transportar [PT]",
        ],
        exemples: [
            "Ce train transporte des voyageurs entre Paris et Meaux."
        ],
        groupe: .g1,
        phonetique: "/tʁɑ̃s.pɔʁ.te/",
        categorie: "Voyage et découverte",
        niveau: .easy
    )

    static let exporter = VerbeClass(
        formeDico: "exporter",
        radical: "port",
        racineMorph: racinePort,
        prefixes: [prefixeEx],
        suffixes: [suffixeEr],
        definitions: [
            "Vendre ou envoyer des produits hors de son pays."
        ],
        motsApparentesFR: [transporter],
        antonymes: [indiceMot("importer", .verbe)],
        motsApparentesWO: [
            "Export [EN]", "Exportar [ES]", "Esportare [IT]", "Exportar [PT]",
        ],
        exemples: [
            "La région exporte ses fromages dans toute l'Europe."
        ],
        groupe: .g1,
        phonetique: "/ɛks.pɔʁ.te/",
        categorie: "Vie quotidienne",
        niveau: .easy
    )

    static let insupportable = AdjectifClass(
        formeDico: "insupportable",
        radical: "port",
        racineMorph: racinePort,
        prefixes: [prefixeIn],
        suffixes: [suffixeIble],
        definitions: [
            "Qu'on ne peut pas tolérer ou endurer."
        ],
        motsApparentesFR: [transporter, exporter],
        synonymes: [
            indiceMot("intolérable", .adjectif),
            indiceMot("inacceptable", .adjectif),
        ],
        antonymes: [indiceMot("supportable", .adjectif)],
        motsApparentesWO: [
            "Insupportable [EN]", "Insoportable [ES]", "Insopportabile [IT]",
            "Insuportável [PT]",
        ],
        exemples: [
            "Ce bruit continu devenait insupportable."
        ],
        formePlu: "insupportables",
        formeFem: "insupportable",
        formeFemPlu: "insupportables",
        phonetique: "/ɛ̃.sy.pɔʁ.tabl/",
        categorie: "Émotions et relations",
        niveau: .easy,
        isWotdEligible: true
    )

    static let visible = AdjectifClass(
        formeDico: "visible",
        radical: "vis",
        racineMorph: racineVid,
        suffixes: [suffixeIble],
        definitions: [
            "Qui peut être vu par les yeux."
        ],
        synonymes: [
            indiceMot("perceptible", .adjectif),
            indiceMot("apparent", .adjectif),
        ],
        motsApparentesWO: [
            "Visible [EN]", "Visible [ES]", "Visibile [IT]", "Visível [PT]",
        ],
        note: "Du supin latin visum (« vu »), issu du verbe videre (« voir »).",
        exemples: [
            "La tour est visible depuis l'autre rive."
        ],
        formePlu: "visibles",
        formeFem: "visible",
        formeFemPlu: "visibles",
        phonetique: "/vi.zibl/",
        categorie: "Nature et environnement",
        niveau: .easy
    )

    static let invisible = AdjectifClass(
        formeDico: "invisible",
        radical: "vis",
        racineMorph: racineVid,
        racineMot: visible,
        prefixes: [prefixeIn],
        suffixes: [suffixeIble],
        definitions: [
            "Qui échappe à la vue, qu'on ne peut pas voir."
        ],
        motsApparentesFR: [visible],
        synonymes: [
            indiceMot("imperceptible", .adjectif),
            indiceMot("caché", .adjectif),
        ],
        antonymes: [visible],
        motsApparentesWO: [
            "Invisible [EN]", "Invisible [ES]", "Invisibile [IT]",
            "Invisível [PT]",
        ],
        exemples: [
            "Les micro-organismes sont invisibles à l'œil nu."
        ],
        formePlu: "invisibles",
        formeFem: "invisible",
        formeFemPlu: "invisibles",
        phonetique: "/ɛ̃.vi.zibl/",
        categorie: "Nature et environnement",
        niveau: .easy
    )

    static let evidence = NomClass(
        formeDico: "évidence",
        radical: "vid",
        racineMorph: racineVid,
        prefixes: [prefixeE],
        suffixes: [suffixeAnce],
        definitions: [
            "Caractère de ce qui s'impose à l'esprit avec une clarté indiscutable."
        ],
        motsApparentesFR: [visible, invisible],
        synonymes: [indiceMot("certitude", .nom), indiceMot("clarté", .nom)],
        motsApparentesWO: [
            "Evidence [EN]", "Evidencia [ES]", "Evidenza [IT]",
            "Evidência [PT]",
        ],
        note:
            "Du latin evidentia (« visibilité, clarté »), formé sur videre (« voir »).",
        exemples: [
            "Cette solution s'est imposée comme une évidence."
        ],
        genre: .feminin,
        formePlu: "évidences",
        phonetique: "/e.vi.dɑ̃s/",
        categorie: "Émotions et relations",
        niveau: .easy
    )

    // MARK: - Listes globales

    static let allMots: [MotClass] = [
        // Série 1 : couleur
        coloriage,
        colorier,
        colorer,
        decolorer,
        redecolorer,
        coloriser,
        colorisation,
        couleur,
        // Série 2 : content & merveille
        content,
        mecontent,
        mecontentement,
        merveilleux,
        emerveille,
        // Série 3 : écrire, clarifier & lumineux
        ecrire,
        reecriture,
        indescriptible,
        clarifier,
        clarification,
        lumineux,
        luminosite,
        // Série 4 : Nature et environnement
        ephemere,
        luxuriant,
        aride,
        preserver,
        abondance,
        limpide,
        sepanouir,
        paisible,
        // Série 5 : Art, culture et patrimoine
        incontournable,
        majestueux,
        inacheve,
        habilement,
        orner,
        somptueux,
        restaurer,
        splendeur,
        // Série 6 : Émotions et relations
        soulagement,
        enthousiaste,
        reticent,
        bienveillance,
        reconforter,
        complicite,
        serein,
        rassembler,
        // Série 7 : Vie quotidienne
        savoureux,
        copieux,
        dissimuler,
        delicatement,
        impeccable,
        astucieux,
        mur,
        deployer,
        // Série 8 : Voyage et découverte
        audacieux,
        spacieux,
        insolite,
        frequente,
        escarpe,
        eblouissant,
        saventurer,
        accessible,
        // Série 9 : Jeu de synonymes
        evanescent,
        fugace,
        recalcitrant,
        esoterique,
        implicitement,
        maison,
        appartement,
        hotel,
        // Série 10 : Familles morphologiques grecques et latines
        chronique,
        chronologie,
        synchroniser,
        anachronisme,
        biographie,
        calligraphie,
        inspecter,
        retrospective,
        transporter,
        exporter,
        insupportable,
        visible,
        invisible,
        evidence,
    ]

    static let allRacines: [RacineMorphClass] = [
        racineColor,
        racineClar,
        racineLumen,
        racineScript,
        racineContent,
        racineMerveille,
        racineServ,
        racineFort,
        racineSplend,
        racineSimul,
        racinePlic,
        racineChron,
        racineGraph,
        racineSpect,
        racinePort,
        racineVid,
    ]
}
