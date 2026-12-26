import AustrianLawLean.GSVG.Beitragsgrundlage
import AustrianLawLean.GSVG.Beitrag
import AustrianLawLean.BSVG.Beitragsgrundlage
import AustrianLawLean.BSVG.Beitrag
import AustrianLawLean.AMPFG.Arbeitslosenversicherung
import AustrianLawLean.IESG.Zuschlag
import AustrianLawLean.WFBG.Wohnbaufoerderungsbeitrag
import AustrianLawLean.ASVG.Unfallversicherungsbeitrag

/-!
# Fall: Eine Tischlerei und der Hof des Bruders

**Der Fall ist erfunden.** Alle Namen und Zahlen sind für den Fall angenommen, es sind keine Daten von
Privatpersonen und keine Angaben eines Betriebs.

## Sachverhalt

Lena führt seit 2018 eine Tischlerei in Tirol als Einzelunternehmerin (Pflichtversicherung nach dem GSVG). Sie
beschäftigt eine Gesellin mit 2 400 Euro brutto im Monat. 2023 hatte Lena zwölf Beitragsmonate mit
Beitragsgrundlagen von zusammen 36 000 Euro. Für 2026 hat die Sozialversicherung deshalb eine vorläufige
Beitragsgrundlage vorgeschrieben. Lena hat sich auch für die Arbeitslosenversicherung entschieden (Hälfte der
Höchstbeitragsgrundlage). Der Gewinn 2026 (Einkünfte nach dem EStG 1988) ist 66 000 Euro; die im Jahr vorgeschriebenen
Beiträge zur Kranken-, Arbeitslosen- und Pensionsversicherung, die als Betriebsausgabe gelten, sind 13 614 Euro (zwölfmal
896,00 Euro Eigenleistung aus der vorläufigen Beitragsgrundlage und zwölfmal 238,50 Euro Arbeitslosenversicherung);
Lena war zwölf Monate tätig. Ihr Bruder Jonas
bewirtschaftet einen Hof (Einheitswert 10 000 Euro, pflichtversichert nach dem BSVG) und hat seine Alterspension
aufgeschoben.

Wie hoch ist Lenas vorläufige Beitragsgrundlage, was kommt bei der endgültigen heraus, und wie viel muss sie
nachzahlen? Was zahlt sie in der Arbeitslosenversicherung und in der Unfallversicherung? Was kostet die Gesellin
Lena an IESG-Zuschlag, Unfallversicherung und Wohnbauförderung? Und was zahlt Jonas 2026 und 2027 in der
Pensionsversicherung?

## Was der Fall zeigt

* **Vorläufig und endgültig:** Aus 36 000 Euro in zwölf Monaten 2023 folgt für 2026 die vorläufige Beitragsgrundlage
  3 541,56 Euro im Monat (`lena_vorlaeufig`). Endgültig sind es (66 000 + 13 614) / 12 = 6 634,50 Euro (§ 25 Abs 2 Z 2
  GSVG rechnet die vorgeschriebenen Beiträge zur Kranken-, Arbeitslosen- und Pensionsversicherung zu den Einkünften); die
  Eigenleistung steigt von 896,00 auf 1 678,52 Euro im Monat, Nachzahlung für zwölf Monate 9 390,24 Euro
  (`lena_nachzahlung`).
* **Arbeitslosenversicherung:** Mit der Hälfte der Höchstbeitragsgrundlage zahlt sie 238,50 Euro im Monat
  (`lena_alv`); die Grundlage ist eine Lesart, siehe `AMPFG/Arbeitslosenversicherung.lean`.
* **Unfallversicherung:** Als Selbständige zahlt sie 12,95 Euro im Monat (`lena_unfall`).
* **Die Gesellin:** IESG-Zuschlag 2026 2,40 Euro, 2027 4,44 Euro im Monat; Unfallversicherung des Dienstgebers 26,40 Euro;
  Wohnbauförderungsbeitrag in Tirol je Seite 12,00 Euro. Lena selbst zahlt keinen Wohnbauförderungsbeitrag, weil sie
  nicht Dienstnehmerin ist (`gesellin`).
* **Jonas:** Versicherungswert 2 739,13 Euro, so auch die Beitragsgrundlage. In der Pensionsversicherung zahlt er bei
  Aufschub 2026 232,83 Euro selbst (8,5 %), 2027 256,38 Euro (9,36 %); die Pensionsversicherung zahlt 232,83 und
  209,27 Euro. Die Gesamtsumme 2027 ist 465,65 Euro (17,00 %), aber 17,4 % wären 476,61 Euro (siehe
  `BSVG/Beitrag.lean`, Spannung zu § 24 Abs 6 BSVG) (`jonas_aufschub`).

## Verwendete Normen

RIS, geltende Fassung am 7. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: GSVG §§ 25,
25a, 27, BSVG §§ 23, 24, AMPFG §§ 2, 2a, IESG § 12, ASVG § 74 und § 51, WFBG 2018 samt Landesnormen.

## Nicht modelliert

* Die Kammerumlage, die Sonderzahlungen der Gesellin, der Gewinnfreibetrag und andere Abzüge, die Steuer.
* Dass die Beitragsgrundlage 2023 festgestellt ist, ist Annahme; ebenso die Rundungen (siehe Module).
* Die Aufwertungszahl 2027 (1,046) und die tägliche Höchstbeitragsgrundlage 2027 (247 Euro) sind seit BGBl. II
  Nr. 386/2026 kundgemacht, der Fall rechnet sie nicht nach; für den IESG-Zuschlag 2027 wird die Höchstbeitragsgrundlage 2026 verwendet, was bei 2 400 Euro im Monat
  ohne Folge ist. Für Jonas wird die Beitragsgrundlage 2026 (2 739,13 Euro) für 2027 fortgeschrieben, weil die
  Hundertsätze und Mindestbeträge 2027 (kundgemacht in BGBl. II Nr. 386/2026) nicht eingesetzt sind; der Unterschied 2026 zu 2027 ist hier nur der des
  Beitragssatzes.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall: Eine Tischlerei und der Hof des Bruders (vorläufige und endgültige Beitragsgrundlage, Nachbemessung, Arbeitslosen- und Unfallversicherung, IESG-Zuschlag und Wohnbauförderung für die Gesellin, Pensionsbeitrag bei Aufschub nach dem BSVG; erfundene Zahlen und Namen) | `lena_vorlaeufig`, `lena_nachzahlung`, `lena_alv`, `lena_unfall`, `gesellin`, `jonas_aufschub`

namespace AustrianLawLean.Faelle.Tischlerei

open GSVG.Beitragsgrundlage GSVG.Beitrag

/-- Teil 1: Aus den 2023 festgestellten 36 000 Euro in zwölf Monaten wird die vorläufige Beitragsgrundlage 2026
    von 3 541,56 Euro im Monat. -/
theorem lena_vorlaeufig :
    vorlaeufig mindest2026 hbgMonat2026 (some ⟨3600000, 12⟩) produkt2026 = 354156 := by
  decide

/-- Teil 2: Die vorgeschriebenen Beiträge sind zwölfmal Eigenleistung 896,00 Euro und Arbeitslosenversicherung 238,50 Euro, also
    13 614 Euro; die endgültige Beitragsgrundlage 2026 ist dann 6 634,50 Euro im Monat (Gewinn plus Beiträge, durch zwölf); die
    Eigenleistung steigt von 896,00 auf 1 678,52 Euro im Monat, in zwölf Monaten sind es 9 390,24 Euro mehr. -/
theorem lena_nachzahlung :
    12 * (selbst 354156 + AMPFG.Arbeitslosenversicherung.beitragSelbst .haelfte hbgMonat2026) = 1361400 ∧
    endgueltig mindest2026 hbgMonat2026 ⟨6600000, 12, 1361400, 0⟩ = 663450 ∧
    selbst 354156 = 89600 ∧ selbst 663450 = 167852 ∧ nachbemessung 354156 663450 12 = 939024 := by
  decide

/-- Teil 3: Arbeitslosenversicherung mit der Hälfte der Höchstbeitragsgrundlage: 238,50 Euro im Monat. -/
theorem lena_alv :
    AMPFG.Arbeitslosenversicherung.beitragSelbst .haelfte hbgMonat2026 = 23850 := by
  decide

/-- Teil 4: Unfallversicherung der Selbständigen: 12,95 Euro im Monat, 155,40 Euro im Jahr. -/
theorem lena_unfall :
    ASVG.Unfallversicherungsbeitrag.selbstaendig2026 = 1295 ∧
    ASVG.Unfallversicherungsbeitrag.selbstaendigJahr ASVG.Unfallversicherungsbeitrag.selbstaendig2026 12 = 15540 := by
  decide

/-- Teil 5: Die Gesellin (2 400 Euro im Monat): IESG-Zuschlag 2,40 Euro 2026 und 4,44 Euro 2027, Unfallversicherung des
    Dienstgebers 26,40 Euro, Wohnbauförderungsbeitrag in Tirol je Seite 12,00 Euro; Lena selbst ist nicht abgabepflichtig. -/
theorem gesellin :
    IESG.Zuschlag.zuschlag2026 false false false 240000 = 240 ∧
    IESG.Zuschlag.zuschlag2027 ASVG.Beitragsgrundlage.hbgTag2026 false false 240000 = 444 ∧
    ASVG.Unfallversicherungsbeitrag.dienstgeber 240000 = 2640 ∧
    WFBG.Wohnbaufoerderungsbeitrag.beitrag .tirol
      (WFBG.Wohnbaufoerderungsbeitrag.bemessung ASVG.Beitragsgrundlage.hbgTag2026 240000) = some 1200 ∧
    WFBG.Wohnbaufoerderungsbeitrag.abgabepflichtig { dienstnehmer := true } = true ∧
    WFBG.Wohnbaufoerderungsbeitrag.abgabepflichtig { dienstnehmer := false } = false := by
  decide

/-- Teil 6: Jonas: Einheitswert 10 000 Euro, Versicherungswert 2 739,13 Euro als Beitragsgrundlage. Bei Aufschub zahlt er
    2026 232,83 Euro selbst, 2027 256,38 Euro; zusammen mit den Mitteln der Pensionsversicherung 2027 465,65 Euro
    (9,36 plus 7,64 Prozent), 17,4 Prozent wären 476,61 Euro. -/
theorem jonas_aufschub :
    BSVG.Beitragsgrundlage.bgl BSVG.Beitragsgrundlage.hundertsaetze2026 10000
      BSVG.Beitragsgrundlage.mindestKvPv2026 hbgMonat2026 = 273913 ∧
    BSVG.Beitrag.pvPerson2026 true 273913 = ⟨23283, 23283⟩ ∧
    BSVG.Beitrag.pvPerson2027 true 273913 = ⟨25638, 20927⟩ ∧
    25638 + 20927 = 46565 ∧ BSVG.Beitrag.beitrag 273913 BSVG.Beitrag.pvSelbst2027 = 47661 := by
  decide

end AustrianLawLean.Faelle.Tischlerei
