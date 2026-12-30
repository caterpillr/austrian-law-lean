import AustrianLawLean.Grundlagen.Datum

/-!
# Grunderwerbsteuer: Übergangs- und Inkrafttretensrecht (§ 18, Art 1, Art 5 § 1, Art 79)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0, Grunderwerbsteuergesetz 1987 (Gesetzesnummer `10004531`): § 18
(`NOR40282691`, seit 29. Dezember 2026), § 0 (`NOR30000020`, Kopfdokument), Art 1 (`NOR12160709`, BGBl. Nr. 682/1994), Art 5 § 1 (`NOR40144768`, BGBl. I Nr. 1/2013), Art 79 (`NOR40112944`,
BGBl. I Nr. 135/2009).

Zitate:
* **§ 18 Abs 1 Satz 1 GrEStG:** „Die Bestimmungen dieses Bundesgesetzes sind auf alle Erwerbsvorgänge anzuwenden, die nach dem 30. Juni 1987 verwirklicht werden.“
* **§ 18 Abs 2 Satz 1 GrEStG:** „Auf vor dem 1. Juli 1987 verwirklichte Erwerbsvorgänge sind die bis zum Inkrafttreten dieses Gesetzes in Geltung stehenden gesetzlichen Vorschriften anzuwenden.“
* **§ 18 Abs 2e Satz 2 GrEStG:** „Erwerbsvorgänge, für die die Steuerschuld im Jänner 2002 entsteht und für die von der Möglichkeit der Selbstberechnung Gebrauch gemacht wird, sind spätestens in die am 15. April 2002 vorzulegende Anmeldung aufzunehmen; wird von der Möglichkeit der Selbstberechnung nicht Gebrauch gemacht, so ist die Abgabenerklärung für diese Erwerbsvorgänge spätestens am 15. April 2002 elektronisch zu übermitteln.“
* **§ 18 Abs 2m Satz 1 GrEStG:** „§ 3 Abs. 1 Z 2, 7, 8 und 9, § 4 Abs. 1 und Abs. 2 Z 1, 3 und 4, §§ 6 und 7 und § 8 Abs. 4 jeweils in der Fassung des Bundesgesetzes BGBl. I Nr. 36/2014 sind auf alle Erwerbsvorgänge anzuwenden, die nach dem 31. Mai 2014 verwirklicht werden oder für die die Steuerschuld oder ein Erhebungsgrund für die Steuer nach dem 31. Mai 2014 entsteht.“
* **§ 18 Abs 2x GrEStG** (seit 29. Dezember 2026, BGBl. I Nr. 129/2026): „§ 7 Abs. 3, § 10, § 11 samt Überschrift, § 12, § 13, § 15, § 16 samt Titel, jeweils in der Fassung des Bundesgesetzes BGBl. I Nr. 97/2025, treten mit 1. Oktober 2027 in Kraft.“
* **§ 18 Abs 2x GrEStG** (davor, `NOR40273550`): ‚… treten mit 1. April 2026 in Kraft‘, mit der Ermächtigung, das Inkrafttreten durch Verordnung bis zum 1. Jänner 2027 zu verschieben (verschoben durch BGBl. II Nr. 75/2026 § 1).
* **§ 18 Abs 2y Satz 1 GrEStG:** „Mit 1. Oktober 2027 tritt § 13 Abs. 4 in der Fassung vor dem Bundesgesetz BGBl. I Nr. 97/2025 wieder in Kraft.“ (gerechnet in `GrEStG/Selbstberechnung.haftet`)
* **§ 18 Abs 2y Satz 2 GrEStG:** „§ 18 Abs. 2x in der Fassung des Abgabenänderungsgesetzes 2026, BGBl. I Nr. 129/2026, tritt mit dem der Kundmachung folgenden Tag in Kraft.“ (kundgemacht am 28. Dezember 2026)
* **§ 18 Abs 3 Satz 2 GrEStG:** „Soweit in diesem Bundesgesetz auf das Gerichtsgebührengesetz (GGG), BGBl. Nr. 501/1984, verwiesen wird, ist dieses in der jeweils geltenden Fassung anzuwenden.“
* **Art 1 Z 6 Satz 1 und 2 (BGBl. Nr. 682/1994):** „Art I Z 1, 2, 4 und 5 ist auf Erwerbsvorgänge anzuwenden, die nach dem 30. Juni 1995 verwirklicht worden sind.“ und „Art I Z 3 ist anzuwenden, wenn das Ereignis, das den Anspruch auf Nichtfestsetzung oder Abänderung der Steuer begründet, nach dem 31. Dezember 1993 eingetreten ist.“
* **Art 5 § 1 (BGBl. I Nr. 1/2013):** „Verordnungen zur Vollziehung dieses Bundesgesetzes können bereits von dem der Kundmachung dieses Bundesgesetzes folgenden Tag an erlassen werden.“ und „Die Verordnungen und Richtlinien dürfen jedoch nicht vor den durchzuführenden Gesetzesbestimmungen in Wirksamkeit gesetzt werden.“
* **Art 79 Abs 2 (BGBl. I Nr. 135/2009):** „Die durch dieses Bundesgesetz geänderten Strafbestimmungen sind in Strafsachen nicht anzuwenden, in denen vor ihrem Inkrafttreten das Urteil in erster Instanz gefällt worden ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026: VwGH-Rechtssätze zu „GrEStG 1987 §18“ (1 Treffer, gelesen), VfGH (0 Treffer); zu Art 5 § 1 und den Übergangsnovellen
VwGH mit den Suchworten BGBl. Nr. 682/1994, BGBl. I Nr. 1/2013 und BGBl. I Nr. 97/2025 (je 0 Treffer in den Rechtssätzen).
Der Treffer (2001/16/0230) betrifft § 18 Abs 3 Satz 1 (Verweise auf das GrEStG 1955) und die Verjährung; er trägt zu den hier gerechneten Stichtagen nichts bei.
VwGH 89/16/0061 (ECLI:AT:VWGH:1994:1989160061.X01, zu GrEStG 1955 und 1987): »der Erwerbsvorgang ist verwirklicht, sobald die Parteien in der Außenwelt ihren Willen, ein Rechtsgeschäft abzuschließen (zB durch Unterfertigung der Vertragsurkunde) gehörig kundtaten«;
die Verwirklichung ist damit von der Entstehung der Schuld zu unterscheiden.

VwGH 23. 6. 2021, Ra 2019/13/0111 (ECLI:AT:VWGH:2021:RA2019130111.L10, Rechtssatz mit weiteren Nachweisen): Im Abgabenrecht sind aufgrund der Zeitbezogenheit »die materiell-rechtlichen Bestimmungen anzuwenden«,
»die im Zeitpunkt der Entstehung des Abgabenanspruches in Kraft gestanden sind«, »während verfahrensrechtliche Bestimmungen (Normen des Verfahrensrechts) im Allgemeinen ab dem Zeitpunkt ihres Inkrafttretens auch auf Sachverhalte bzw. Rechtsvorgänge anzuwenden sind, die sich davor ereignet haben«.
Daraus folgt (Folgerung, nicht zu §§ 10 bis 16 GrEStG selbst entschieden): Ohne Anwendungsregel knüpfen die materiellen Regeln des § 3 Abs 1 Z 4 (Abs 2t Z 2) und § 9 Z 3 (Abs 2x Satz 2) an die Entstehung der Steuerschuld an,
die Verfahrensbestimmungen der §§ 10 bis 16 (Abs 2x Satz 3) an den Tag der Handlung.

## Spannungen

**Wortlautfragen:**
* **§ 7 Abs 3 im Fenster 1. April bis 28. Dezember 2026:** Die Aufhebung wirkte seit 1. April 2026 (die Verordnung BGBl. II Nr. 75/2026 verschob nur §§ 10 bis 13, 15
  und 16). Seit 29. Dezember 2026 nennt Abs 2x den 1. Oktober 2027, und das RIS führt § 7 wieder in der Fassung mit Abs 3 (`NOR40273538`). Eine Rückwirkung ordnet
  Abs 2y nicht an; ob Anträge aus dem Fenster, die erst danach erledigt werden, Jahresbeträge bekommen, ist offen. Das Modell knüpft am Tag der
  Erklärung an (`Regel.jahresbetraege2026`, `jahresbetraegeWieder`, `jahresbetraege2027`) und gibt für das Fenster `offen` (`GrEStG/Tarif.jahresbetrag`). Für §§ 10 bis 16 nennt Abs 2x nur ein Inkrafttreten, keine Anwendungsregel;
  `verfahrensfassung` folgt der Rechtsprechung zum Verfahrensrecht (Tag der Handlung).
* § 15 Abs 1 in der Fassung ab Oktober 2027 verweist weiter auf die Bestätigung »gemäß § 11 Abs. 3«; in der neuen Fassung steht die Bestätigung in § 11 Abs 4 (Befund in
  `GrEStG/Selbstberechnung`).

## Befunde

* **Eine Funktion für das Verfahren (`verfahrensfassung_alt_nur_vor_2027`):** Alte Fassung genau dann, wenn die Handlung vor dem 1. Oktober 2027 liegt, unabhängig vom Tag der Steuerschuld.
* **Befreiung und Schuldner nach der Entstehung (`inkrafttreten_materiell_nach_entstehung`):** Ein Erwerb von 2019, erklärt 2020, fällt nicht unter die neue Befreiung des § 3 Abs 1 Z 4.
* **Der Jänner 2002 hat eine eigene Frist (`jaenner_2002_frist`):** 15. April 2002 statt 15. März.
* **Die Novelle 1994 knüpft zweifach an (`art_eins_beide_anknuepfungen`).**
* **Übergabe nach dem 31. Juli 2008 verschiebt die Entstehung (`uebergabe2008_beispiele`).**
* **Altbestand an Anteilen: 95 Prozent 2015, 75 Prozent 2025 (`altbestand_beispiele`).**

**Annahmen:** Die Ereignistage sind gültige Kalendertage. Die materielle bzw. verfahrensrechtliche Einordnung der einzelnen Stellen ist eine Folgerung aus der Rechtsprechung. Ein Erhebungsgrund ist ein Ereignis, für das die Steuer nach dem Stichtag entsteht; er wird als
Ereignisart der Steuerschuld geführt.

## Mutationstest

`tools/mutiere.py`, `-j 1`, 23. Dezember 2026, die bei der Review-Behebung geänderten Definitionen (`anknuepfung`, `verfahrensfassung`, die zwei Funktionen zu Abs 2f, `wahlrecht2015`, `aenderungZaehlt`, `altbestandErfasst`, `neueStrafbestimmung`): 87 gültige Mutanten, 82 getötet, 5 überlebt, alle gleichwertig (Regeln mit demselben Stichtag, symmetrische Argumente).

## Nicht modelliert

* § 18 Abs 1 Satz 2 bis 4: Befreiungen anderer Gesetze, völkerrechtliche Begünstigungen und die §§ 2 und 10 des Strukturverbesserungsgesetzes.
* § 18 Abs 2p Satz 6 und 2w Satz 7 (Treuhandanteile vom 31. Dezember 2015) rechnet `GrEStG/Gesellschaftsgrundstueck`, 2w Satz 8 (alter
  Abs 2a) `GrEStG/Mehrfacherwerb`.
* Die Voraussetzungen der früheren Befreiung des § 3 Abs 1 Z 3 (gerechnet ist nur, ob sie noch anzuwenden ist, `nachlassteilungAlt`) und
  § 18 Abs 2t Z 1 (§ 18 Abs 2p vorletzter Satz ab 15. August 2018, Verweiskorrektur).
* § 18 Abs 2u Satz 2, 2x Satz 1: Inkrafttreten an Kundmachungstagen, die nicht im Text stehen. Der Tag des Abs 2r (15. August 2018) stammt aus dem
  Inkrafttretensdatum der RIS-Fassungen.
* § 18 Abs 3 und 4, Art 79 Abs 1, Art 5 § 1 Satz 2: Verweisungen, Vollziehung, Änderungen anderer Gesetze, Verwaltungsvorbereitung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 0, 18 GrEStG, Art 1, 5 § 1, 79 (Übergang und Inkrafttreten), VwGH Ra 2019/13/0111 | `verfahrensfassung_alt_nur_vor_2027`, `inkrafttreten_materiell_nach_entstehung`, `grestg_uebergang_grenztage`, `jaenner_2002_frist`, `art_eins_beide_anknuepfungen`

namespace AustrianLawLean.GrEStG.Uebergang

open AustrianLawLean.Grundlagen

/-- Woran eine Übergangsregel anknüpft. -/
inductive Anknuepfung where
  /-- Der Erwerbsvorgang ist verwirklicht. -/
  | verwirklichung
  /-- Die Steuerschuld entsteht oder würde entstehen. -/
  | steuerschuld
  /-- Verwirklichung oder Steuerschuld (»die … verwirklicht werden oder für die die Steuerschuld … entsteht«). -/
  | verwirklichungOderSteuerschuld
  /-- Verwirklichung oder Tod des Erblassers. -/
  | verwirklichungOderTod
  /-- Die Selbstberechnung erfolgt. -/
  | selbstberechnung
  /-- Der Erblasser stirbt. -/
  | tod
  /-- Keine Anwendungsregel und Verfahrensrecht: das Inkrafttreten, gemessen am Tag der Handlung (VwGH Ra 2019/13/0111). -/
  | inkrafttreten
  deriving DecidableEq, Repr

/-- Die Übergangsregeln des § 18 Abs 1 und 2 bis 2x, je Absatz (Auswahl der Regeln mit Stichtag im Text). -/
inductive Regel where
  /-- Abs 1 und 2: GrEStG 1987 statt der früheren Vorschriften. -/
  | stammfassung
  /-- Abs 2a: §§ 11 Abs 1, 13 Abs 1, 14 Abs 3 idF BGBl. I Nr. 28/1999. -/
  | selbstberechnung1999
  /-- Abs 2b: § 11 Abs 1 idF BGBl. I Nr. 106/1999. -/
  | selbstberechnungsbefugnis2000
  /-- Abs 2c: § 6 idF BGBl. I Nr. 142/2000. -/
  | grundstueckswert2001
  /-- Abs 2d: § 3 Abs 1 Z 1 idF BGBl. I Nr. 59/2001. -/
  | freigrenze2002
  /-- Abs 2e: §§ 10, 11, 13, 15 idF BGBl. I Nr. 144/2001. -/
  | verfahren2002
  /-- Abs 2f Satz 1: §§ 3, 4, 7, 8 Abs 3 idF BGBl. I Nr. 85/2008. -/
  | schenkungsmeldegesetz2008
  /-- Abs 2f Satz 3: § 4 Abs 2 Z 4 (Todestag). -/
  | erbschaft2008
  /-- Abs 2h: § 11 Abs 2 Satz 1 und § 15 Abs 2 idF Budgetbegleitgesetz 2011 (nur Inkrafttreten). -/
  | verfahrensaenderung2011
  /-- Abs 2i: § 3 Abs 1 Z 8 letztmalig davor; § 7 Abs 2 idF BGBl. I Nr. 112/2011. -/
  | stiftungen2012
  /-- Abs 2j und 2k: §§ 3, 6, 10 idF BGBl. I Nr. 22 und 112/2012. -/
  | erklaerung2013
  /-- Abs 2l: §§ 12, 13 idF BGBl. I Nr. 1/2013 (§ 16 alt für frühere Selbstberechnungen weiter). -/
  | selbstberechnungsverfahren2013
  /-- Abs 2m Satz 1: BGBl. I Nr. 36/2014 (auch § 8 Abs 4). -/
  | reform2014
  /-- Abs 2n Satz 1: § 4 Abs 2 Z 2 (land- und forstwirtschaftlich). -/
  | landwirtschaft2015
  /-- Abs 2o: §§ 12, 13, 16 idF BGBl. I Nr. 36/2014. -/
  | selbstberechnungsverfahren2015
  /-- Abs 2p Satz 1: BGBl. I Nr. 118/2015. -/
  | reform2016
  /-- Abs 2p Satz 2: § 3 Abs 1 Z 7a (Tod). -/
  | befreiungZ7a2016
  /-- Abs 2q: § 3 Abs 1 Z 3 idF Gemeinnützigkeitsgesetz 2015. -/
  | gemeinnuetzigkeit2016
  /-- Abs 2t Z 2: § 3 Abs 1 Z 4 idF BGBl. I Nr. 103/2019 (materiell, keine Anwendungsregel: Entstehung). -/
  | befreiungZ4ab2020
  /-- Abs 2r: §§ 1 Abs 2a, 3 und 5, 3 Abs 1 Z 7a und 7 Abs 2 idF BGBl. I Nr. 62/2018 (materiell, keine Anwendungsregel: Entstehung; Lesart,
      Gegenlesart Verwirklichung). Der Tag der Freigabe steht nicht im Text, das RIS führt die Fassungen ab 15. August 2018. -/
  | jahressteuergesetz2018
  /-- Abs 2s: Finanz-Organisationsreformgesetz (nur Inkrafttreten; für die Verfahrensstellen). -/
  | organisationsreform2020
  /-- Abs 2u Satz 1: § 9 Z 2a, § 10 Abs 1a, § 11 Abs 2 idF BGBl. I Nr. 110/2023. -/
  | abgabenaenderung2024
  /-- Abs 2w Satz 1: BGBl. I Nr. 25/2025. -/
  | budgetbegleitgesetz2025
  /-- Abs 2v: § 7 Abs 2 idF BGBl. I Nr. 20/2025. -/
  | stiftungen2026
  /-- Abs 2x Satz 2: § 9 Z 3 idF BGBl. I Nr. 97/2025 (materiell, keine Anwendungsregel: Entstehung). -/
  | schuldner2026
  /-- Abs 2x Satz 1: § 4 Abs 4 und § 7 Abs 2 idF BGBl. I Nr. 97/2025, „mit dem der Kundmachung folgenden Tag“; das Datum steht nicht im Text,
      sondern als Inkrafttreten am Dokument `NOR40273537` (§ 4) im RIS. -/
  | novelle2025
  /-- Abs 2x Satz 3 in der Fassung vor BGBl. I Nr. 129/2026: § 7 Abs 3 war ab 1. April 2026 aufgehoben. -/
  | jahresbetraege2026
  /-- Abs 2y Satz 2: seit 29. Dezember 2026 ist die Aufhebung auf den 1. Oktober 2027 verschoben, § 7 Abs 3 gilt wieder. -/
  | jahresbetraegeWieder
  /-- Abs 2x Satz 3 in der Fassung BGBl. I Nr. 129/2026: § 7 Abs 3 ist ab 1. Oktober 2027 aufgehoben. -/
  | jahresbetraege2027
  /-- Abs 2x Satz 3: §§ 10 bis 16 idF BGBl. I Nr. 97/2025, in Kraft ab 1. Oktober 2027 (nur Inkrafttreten). -/
  | verfahren2027
  deriving DecidableEq, Repr

/-- Stichtag: ab diesem Tag gilt die neue Regel (der Tag nach dem im Text genannten »nach dem …« oder der Tag des Inkrafttretens). -/
def stichtag : Regel → Datum
  | .stammfassung => ⟨1987, 7, 1⟩
  | .selbstberechnung1999 => ⟨1999, 7, 1⟩
  | .selbstberechnungsbefugnis2000 => ⟨2000, 1, 1⟩
  | .grundstueckswert2001 => ⟨2001, 1, 1⟩
  | .freigrenze2002 => ⟨2002, 1, 1⟩
  | .verfahren2002 => ⟨2002, 1, 1⟩
  | .schenkungsmeldegesetz2008 => ⟨2008, 8, 1⟩
  | .erbschaft2008 => ⟨2008, 8, 1⟩
  | .verfahrensaenderung2011 => ⟨2011, 1, 1⟩
  | .befreiungZ7a2016 => ⟨2016, 1, 1⟩
  | .jahressteuergesetz2018 => ⟨2018, 8, 15⟩
  | .befreiungZ4ab2020 => ⟨2020, 1, 1⟩
  | .organisationsreform2020 => ⟨2020, 7, 1⟩
  | .stiftungen2012 => ⟨2012, 1, 1⟩
  | .erklaerung2013 => ⟨2013, 1, 1⟩
  | .selbstberechnungsverfahren2013 => ⟨2013, 1, 1⟩
  | .reform2014 => ⟨2014, 6, 1⟩
  | .landwirtschaft2015 => ⟨2015, 1, 1⟩
  | .selbstberechnungsverfahren2015 => ⟨2015, 1, 1⟩
  | .reform2016 => ⟨2016, 1, 1⟩
  | .gemeinnuetzigkeit2016 => ⟨2016, 1, 1⟩
  | .abgabenaenderung2024 => ⟨2024, 1, 1⟩
  | .budgetbegleitgesetz2025 => ⟨2025, 7, 1⟩
  | .stiftungen2026 => ⟨2026, 1, 1⟩
  | .schuldner2026 => ⟨2026, 1, 1⟩
  | .novelle2025 => ⟨2025, 12, 24⟩
  | .jahresbetraege2026 => ⟨2026, 4, 1⟩
  | .jahresbetraegeWieder => ⟨2026, 12, 29⟩
  | .jahresbetraege2027 => ⟨2027, 10, 1⟩
  | .verfahren2027 => ⟨2027, 10, 1⟩

/-- Woran die Regel anknüpft. -/
def anknuepfung : Regel → Anknuepfung
  | .stammfassung | .selbstberechnungsbefugnis2000 | .grundstueckswert2001 | .freigrenze2002 => .verwirklichung
  | .selbstberechnung1999 | .selbstberechnungsverfahren2013 | .selbstberechnungsverfahren2015 => .selbstberechnung
  | .verfahren2002 | .schenkungsmeldegesetz2008 | .stiftungen2012 | .erklaerung2013 | .gemeinnuetzigkeit2016
  | .abgabenaenderung2024 | .budgetbegleitgesetz2025 | .stiftungen2026 | .befreiungZ4ab2020 | .schuldner2026 | .novelle2025 | .jahressteuergesetz2018 => .steuerschuld
  | .reform2014 | .landwirtschaft2015 => .verwirklichungOderSteuerschuld
  | .reform2016 => .verwirklichungOderTod
  | .erbschaft2008 | .befreiungZ7a2016 => .tod
  | .verfahrensaenderung2011 | .organisationsreform2020 | .jahresbetraege2026 | .jahresbetraegeWieder | .jahresbetraege2027
  | .verfahren2027 => .inkrafttreten

/-- Die Ereignistage eines Falls; `none`: nicht angegeben oder nicht eingetreten. -/
structure Fall where
  verwirklicht : Option Datum
  steuerschuld : Option Datum
  selbstberechnet : Option Datum
  todDesErblassers : Option Datum
  handlung : Option Datum
  deriving DecidableEq, Repr

private def ab (S : Datum) : Option Datum → Option Bool
  | some d => some (!Datum.lt d S)
  | none => none

private def oder (a b : Option Bool) : Option Bool :=
  if a = some true || b = some true then some true
  else if a = some false ∧ b = some false then some false
  else none

/-- Gilt die neue Regel für diesen Fall? `none`: der maßgebliche Tag fehlt. Die Übergangsregeln des § 18; weitere Stichtage
    stehen an ihrem Tatbestand (`Steuerschuld.entstehung`, `Erklaerung.erklaerungsFrist`, `Rueckabwicklung.nichtfestsetzung`). §§ 10 bis 16 über
    `verfahrensfassung`.
    @key 10004531/p18/abs1/satz1, 10004531/p18/abs2/satz1, 10004531/p18/abs2a, 10004531/p18/abs2b, 10004531/p18/abs2c, 10004531/p18/abs2d, 10004531/p18/abs2e/satz1, 10004531/p18/abs2f/satz1, 10004531/p18/abs2f/satz3, 10004531/p18/abs2h/satz1, 10004531/p18/abs2r, 10004531/p18/abs2i/satz1, 10004531/p18/abs2i/satz2, 10004531/p18/abs2l/satz2, 10004531/p18/abs2p/satz2, 10004531/p18/abs2s, 10004531/p18/abs2t/satz1, 10004531/p18/abs2t/z2, 10004531/p18/abs2j, 10004531/p18/abs2k, 10004531/p18/abs2l/satz1, 10004531/p18/abs2m/satz1, 10004531/p18/abs2n/satz1, 10004531/p18/abs2o, 10004531/p18/abs2p/satz1, 10004531/p18/abs2q, 10004531/p18/abs2u/satz1, 10004531/p18/abs2v, 10004531/p18/abs2w/satz1, 10004531/p18/abs2x/satz1, 10004531/p18/abs2x/satz2, 10004531/p18/abs2x/satz3, 10004531/p18/abs2y, 10004531/p18/abs2e/satz3, 10004531/p18/abs2f/satz2, 10004531/p18/abs2h/satz2, 10004531/p18/abs2w/satz2 -/
def neu (r : Regel) (f : Fall) : Option Bool :=
  match anknuepfung r with
  | .verwirklichung => ab (stichtag r) f.verwirklicht
  | .steuerschuld => ab (stichtag r) f.steuerschuld
  | .selbstberechnung => ab (stichtag r) f.selbstberechnet
  | .tod => ab (stichtag r) f.todDesErblassers
  | .verwirklichungOderSteuerschuld => oder (ab (stichtag r) f.verwirklicht) (ab (stichtag r) f.steuerschuld)
  | .verwirklichungOderTod => oder (ab (stichtag r) f.verwirklicht) (ab (stichtag r) f.todDesErblassers)
  | .inkrafttreten => ab (stichtag r) f.handlung

/-! ## Verfahren nach §§ 10 bis 16 -/

/-- Die zwei Fassungen der §§ 10 bis 16. -/
inductive Fassung where
  /-- Fassungen vor BGBl. I Nr. 97/2025 (bis 30. September 2027). -/
  | alt
  /-- Fassungen nach BGBl. I Nr. 97/2025 (ab 1. Oktober 2027). -/
  | neuAb2027
  deriving DecidableEq, Repr

/-- § 18 Abs 2x: die Fassung der §§ 10 bis 16 nach dem Tag der Handlung (Folgerung aus VwGH Ra 2019/13/0111: Verfahrensrecht gilt ab
    seinem Inkrafttreten auch für frühere Vorgänge). Entschieden über `neu .verfahren2027`; der Tag der Steuerschuld spielt keine Rolle. -/
def verfahrensfassung (handlung : Datum) : Fassung :=
  if neu .verfahren2027 ⟨none, none, none, none, some handlung⟩ = some true then .neuAb2027 else .alt

/-- Befund: Die alte Fassung gilt genau dann, wenn die Handlung vor dem 1. Oktober 2027 liegt. -/
theorem verfahrensfassung_alt_nur_vor_2027 (h : Datum) :
    verfahrensfassung h = .alt ↔ Datum.lt h (stichtag .verfahren2027) = true := by
  cases hh : Datum.lt h (stichtag .verfahren2027) <;> simp [verfahrensfassung, neu, anknuepfung, ab, hh]

/-- Nicht-Leerheit zum Verfahren: beide Grenztage. -/
theorem verfahrensfassung_beispiele :
    verfahrensfassung ⟨2027, 9, 30⟩ = .alt ∧ verfahrensfassung ⟨2027, 10, 1⟩ = .neuAb2027 := by
  decide

private def nurVerwirklicht (d : Datum) : Fall := ⟨some d, none, none, none, none⟩
private def nurSchuld (d : Datum) : Fall := ⟨none, some d, none, none, none⟩

/-- Nicht-Leerheit mit beiden Grenztagen je Anknüpfung: Stammfassung (30. 6. / 1. 7. 1987), Selbstberechnung 1999, Steuerschuld 2002 und 2025,
    Verwirklichung oder Steuerschuld 2014, Tod 2008, Inkrafttreten 2027 und der fehlende Tag. -/
theorem grestg_uebergang_grenztage :
    neu .stammfassung (nurVerwirklicht ⟨1987, 6, 30⟩) = some false ∧
    neu .stammfassung (nurVerwirklicht ⟨1987, 7, 1⟩) = some true ∧
    neu .selbstberechnung1999 ⟨none, none, some ⟨1999, 6, 30⟩, none, none⟩ = some false ∧
    neu .selbstberechnung1999 ⟨none, none, some ⟨1999, 7, 1⟩, none, none⟩ = some true ∧
    neu .verfahren2002 (nurSchuld ⟨2001, 12, 31⟩) = some false ∧
    neu .verfahren2002 (nurSchuld ⟨2002, 1, 1⟩) = some true ∧
    neu .budgetbegleitgesetz2025 (nurSchuld ⟨2025, 6, 30⟩) = some false ∧
    neu .budgetbegleitgesetz2025 (nurSchuld ⟨2025, 7, 1⟩) = some true ∧
    neu .erbschaft2008 ⟨none, none, none, some ⟨2008, 7, 31⟩, none⟩ = some false ∧
    neu .erbschaft2008 ⟨none, none, none, some ⟨2008, 8, 1⟩, none⟩ = some true ∧
    neu .reform2014 (nurVerwirklicht ⟨2014, 5, 31⟩) = none ∧
    neu .reform2014 ⟨some ⟨2014, 5, 31⟩, some ⟨2014, 6, 1⟩, none, none, none⟩ = some true ∧
    neu .reform2014 ⟨some ⟨2014, 5, 31⟩, some ⟨2014, 5, 31⟩, none, none, none⟩ = some false ∧
    neu .reform2016 ⟨some ⟨2015, 12, 31⟩, none, none, some ⟨2016, 1, 1⟩, none⟩ = some true ∧
    neu .verfahren2027 ⟨none, none, none, none, some ⟨2027, 9, 30⟩⟩ = some false ∧
    neu .verfahren2027 ⟨none, none, none, none, some ⟨2027, 10, 1⟩⟩ = some true ∧
    neu .novelle2025 (nurSchuld ⟨2025, 12, 23⟩) = some false ∧ neu .novelle2025 (nurSchuld ⟨2025, 12, 24⟩) = some true ∧
    neu .jahresbetraege2026 ⟨none, none, none, none, some ⟨2026, 3, 31⟩⟩ = some false ∧
    neu .jahresbetraege2026 ⟨none, none, none, none, some ⟨2026, 4, 1⟩⟩ = some true ∧
    neu .stammfassung (nurSchuld ⟨2026, 1, 1⟩) = none := by
  decide

/-- Befund (Abs 2t Z 2, Abs 2x Satz 2): Ohne Anwendungsregel zählt für Befreiung und Schuldner der Tag der Entstehung, nicht der der Erklärung. -/
theorem inkrafttreten_materiell_nach_entstehung :
    neu .befreiungZ4ab2020 ⟨none, some ⟨2019, 12, 31⟩, none, none, some ⟨2020, 3, 1⟩⟩ = some false ∧
    neu .befreiungZ4ab2020 (nurSchuld ⟨2020, 1, 1⟩) = some true ∧
    neu .schuldner2026 ⟨none, some ⟨2025, 12, 31⟩, none, none, some ⟨2026, 3, 1⟩⟩ = some false ∧
    neu .schuldner2026 (nurSchuld ⟨2026, 1, 1⟩) = some true := by
  decide

/-- § 18 Abs 2e Satz 2: Steuerschuld im Jänner 2002: Anmeldung oder Abgabenerklärung bis 15. April 2002; sonst keine Sonderfrist.
    @key 10004531/p18/abs2e/satz2 -/
def jaenner2002Frist (steuerschuld : Datum) : Option Datum :=
  if steuerschuld.jahr = 2002 ∧ steuerschuld.monat = 1 then some ⟨2002, 4, 15⟩ else none

/-- Befund: Die Sonderfrist gilt für den ganzen Jänner 2002 und nur für ihn. -/
theorem jaenner_2002_frist :
    jaenner2002Frist ⟨2002, 1, 1⟩ = some ⟨2002, 4, 15⟩ ∧ jaenner2002Frist ⟨2002, 1, 31⟩ = some ⟨2002, 4, 15⟩ ∧
    jaenner2002Frist ⟨2002, 2, 1⟩ = none ∧ jaenner2002Frist ⟨2001, 12, 31⟩ = none := by
  decide

/-- § 18 Abs 2m Satz 2: Der Steuerschuldner kann die alte Bemessung wählen, wenn der Vorgang vor dem 1. Juni 2014 verwirklicht wurde oder der
    Erblasser davor starb; ein fehlender Tag zählt nicht als Vorfall.
    @key 10004531/p18/abs2m/satz2 -/
def wahlrecht2014 (verwirklicht tod : Option Datum) : Bool :=
  (verwirklicht.any (Datum.lt · (stichtag .reform2014))) || (tod.any (Datum.lt · (stichtag .reform2014)))

/-- Nicht-Leerheit: Vorfall vor und am 1. Juni 2014. -/
theorem wahlrecht_2014_beispiele :
    wahlrecht2014 (some ⟨2014, 5, 31⟩) none = true ∧ wahlrecht2014 (some ⟨2014, 6, 1⟩) none = false ∧
    wahlrecht2014 none (some ⟨2014, 5, 31⟩) = true ∧ wahlrecht2014 none none = false := by
  decide

/-- § 18 Abs 2p Satz 3: Entsteht die Steuerschuld nach dem 31. Dezember 2015, wurde aber vorher verwirklicht oder ist der Erblasser vorher
    gestorben, kann die Besteuerung nach der Fassung BGBl. I Nr. 118/2015 gewählt werden.
    @key 10004531/p18/abs2p/satz3 -/
def wahlrecht2016 (steuerschuld : Datum) (verwirklicht tod : Option Datum) : Bool :=
  !Datum.lt steuerschuld (stichtag .reform2016) &&
    ((verwirklicht.any (Datum.lt · (stichtag .reform2016))) || (tod.any (Datum.lt · (stichtag .reform2016))))

/-- Nicht-Leerheit: Schuld 2016 bei Vorfall 2015 ja, Schuld 2015 nein, ohne alten Vorfall nein. -/
theorem wahlrecht_2016_beispiele :
    wahlrecht2016 ⟨2016, 1, 1⟩ (some ⟨2015, 12, 31⟩) none = true ∧ wahlrecht2016 ⟨2016, 1, 1⟩ none (some ⟨2015, 12, 31⟩) = true ∧
    wahlrecht2016 ⟨2015, 12, 31⟩ (some ⟨2015, 1, 1⟩) none = false ∧ wahlrecht2016 ⟨2016, 1, 1⟩ (some ⟨2016, 1, 1⟩) none = false := by
  decide

/-- § 18 Abs 2g: § 3 Abs 1 Z 3 (alte Fassung, Teilung des Nachlasses unter Miterben) ist letztmalig auf Erwerbsvorgänge eines zum Nachlass
    gehörigen Grundstückes durch Miterben zur Teilung des Nachlasses anzuwenden, wenn der Erblasser vor dem 1. August 2008 verstorben ist.
    `false` heißt nur: die alte Befreiung ist nicht mehr anzuwenden (auch wenn der Tag fehlt: dann `none`). Was die alte Befreiung selbst
    verlangte, wird nicht gerechnet.
    @key 10004531/p18/abs2g -/
def nachlassteilungAlt (durchMiterbenZurTeilungDesNachlasses : Bool) (todDesErblassers : Option Datum) : Option Bool :=
  if !durchMiterbenZurTeilungDesNachlasses then some false
  else todDesErblassers.map fun t => Datum.lt t (stichtag .erbschaft2008)

/-- Befund: Tod am 31. Juli 2008 ja, am 1. August 2008 nein; ohne Teilung unter Miterben nie, ohne Todestag offen. -/
theorem grest_nachlassteilung_grenze :
    nachlassteilungAlt true (some ⟨2008, 7, 31⟩) = some true ∧ nachlassteilungAlt true (some ⟨2008, 8, 1⟩) = some false ∧
    nachlassteilungAlt false (some ⟨2008, 7, 31⟩) = some false ∧ nachlassteilungAlt true none = none := by
  decide

/-! ## Entstehung bei Übergaben um den 1. August 2008 (Abs 2f Satz 4 bis 6) -/

/-- Das Rechtsgeschäft, nach dem Abs 2f Satz 4 und 5 unterscheiden. -/
inductive Geschaeft2008 where
  /-- Schenkung (Satz 4). -/
  | schenkung
  /-- Unter Lebenden, teils entgeltlich und teils unentgeltlich (Satz 5). -/
  | gemischt
  /-- Anderes, etwa ein Kauf: die Sätze gelten nicht. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 18 Abs 2f Satz 4 und 5: Bei Schenkung oder gemischtem Geschäft mit Anspruch vor dem 1. August 2008 und Übergabe danach entsteht die Schuld (bei
    gemischten Geschäften für den unentgeltlichen Teil) bei der Übergabe; `none`: die Sätze greifen nicht.
    @key 10004531/p18/abs2f/satz4, 10004531/p18/abs2f/satz5 -/
def steuerschuldBeiUebergabe2008 (g : Geschaeft2008) (anspruch uebergabe : Datum) : Option Datum :=
  if g != .anderes && Datum.lt anspruch (stichtag .schenkungsmeldegesetz2008) && !Datum.lt uebergabe (stichtag .schenkungsmeldegesetz2008) then
    some uebergabe else none

/-- Befund: Anspruch am 31. Juli und Übergabe am 1. August 2008 verschieben bei Schenkung und gemischtem Geschäft; Übergabe noch im Juli, Anspruch erst
    im August oder ein Kauf nicht. -/
theorem uebergabe2008_beispiele :
    steuerschuldBeiUebergabe2008 .schenkung ⟨2008, 7, 31⟩ ⟨2008, 8, 1⟩ = some ⟨2008, 8, 1⟩ ∧
    steuerschuldBeiUebergabe2008 .gemischt ⟨2008, 7, 31⟩ ⟨2008, 8, 1⟩ = some ⟨2008, 8, 1⟩ ∧
    steuerschuldBeiUebergabe2008 .anderes ⟨2008, 7, 31⟩ ⟨2008, 8, 1⟩ = none ∧
    steuerschuldBeiUebergabe2008 .schenkung ⟨2008, 7, 1⟩ ⟨2008, 7, 31⟩ = none ∧
    steuerschuldBeiUebergabe2008 .schenkung ⟨2008, 8, 1⟩ ⟨2008, 9, 1⟩ = none := by
  decide

/-- § 18 Abs 2f Satz 6: Gemischter Schenkungsvertrag auf den Todesfall, Schuld für den entgeltlichen Teil vor dem 1. August 2008: die Schuld für den
    unentgeltlichen Teil entsteht beim Tod; `none`: der Satz greift nicht.
    @key 10004531/p18/abs2f/satz6 -/
def steuerschuldUnentgeltlichBeimTod2008 (gemischteSchenkungAufDenTodesfall : Bool) (schuldEntgeltlich tod : Datum) : Option Datum :=
  if gemischteSchenkungAufDenTodesfall && Datum.lt schuldEntgeltlich (stichtag .schenkungsmeldegesetz2008) then some tod else none

/-- Befund: nur beim gemischten Schenkungsvertrag auf den Todesfall und nur bei Schuld des entgeltlichen Teils vor dem 1. August 2008. -/
theorem todesfall2008_beispiele :
    steuerschuldUnentgeltlichBeimTod2008 true ⟨2008, 7, 31⟩ ⟨2020, 1, 1⟩ = some ⟨2020, 1, 1⟩ ∧
    steuerschuldUnentgeltlichBeimTod2008 true ⟨2008, 8, 1⟩ ⟨2020, 1, 1⟩ = none ∧
    steuerschuldUnentgeltlichBeimTod2008 false ⟨2008, 7, 31⟩ ⟨2020, 1, 1⟩ = none := by
  decide

/-! ## Wahl der alten Bemessung bei land- und forstwirtschaftlichen Grundstücken (Abs 2n) -/

/-- Die nach Abs 2n wählbaren Bemessungen. -/
inductive Wahl2015 where
  /-- § 4 Abs 2 Z 1 idF BGBl. I Nr. 36/2014 (Satz 2). -/
  | ziffer1
  /-- § 4 Abs 2 und §§ 6 und 7 vor BGBl. I Nr. 36/2014 (Satz 3). -/
  | vorReform2014
  deriving DecidableEq, Repr

/-- § 18 Abs 2n Satz 2 und 3: Was der Steuerschuldner beim Erwerb eines land- und forstwirtschaftlichen Grundstücks schriftlich wählen kann (der ganze
    Absatz betrifft nur solche; für andere gilt Abs 2m, `wahlrecht2014`); ein fehlender Tag zählt nicht als Vorfall.
    @key 10004531/p18/abs2n/satz2, 10004531/p18/abs2n/satz3 -/
def wahlrecht2015 (landUndForstwirtschaftlich : Bool) (verwirklicht tod : Option Datum) : List Wahl2015 :=
  let zwischen (d : Datum) := !Datum.lt d (stichtag .reform2014) && Datum.lt d (stichtag .landwirtschaft2015)
  if !landUndForstwirtschaftlich then []
  else (if verwirklicht.any zwischen || tod.any zwischen then [.ziffer1] else []) ++
    (if wahlrecht2014 verwirklicht tod then [.vorReform2014] else [])

/-- Befund: Grenztage 31. Mai / 1. Juni 2014 und 31. Dezember 2014 / 1. Jänner 2015. -/
theorem wahlrecht_2015_beispiele :
    wahlrecht2015 true (some ⟨2014, 5, 31⟩) none = [.vorReform2014] ∧ wahlrecht2015 true (some ⟨2014, 6, 1⟩) none = [.ziffer1] ∧
    wahlrecht2015 true none (some ⟨2014, 12, 31⟩) = [.ziffer1] ∧ wahlrecht2015 true (some ⟨2015, 1, 1⟩) none = [] ∧
    wahlrecht2015 false (some ⟨2014, 6, 1⟩) none = [] := by
  decide

/-! ## Altbestand an Anteilen (Abs 2p und 2w) -/

/-- Gesellschaftsform, nach der § 18 Abs 2w Satz 5 und 6 unterscheiden. -/
inductive Gesellschaftsform where
  | personengesellschaft
  | kapitalgesellschaft
  deriving DecidableEq, Repr

/-- Wie eine Änderung des Gesellschafterbestandes zählt. -/
inductive Zaehlung where
  /-- Sie ist nicht zu berücksichtigen. -/
  | nicht
  /-- Sie zählt nach der neuen Fassung. -/
  | zaehlt
  /-- Für sie ist der Fünfjahreszeitraum des § 1 Abs 2a in der Fassung BGBl. I Nr. 110/2023 weiter anzuwenden. -/
  | mitFuenfjahreszeitraum
  deriving DecidableEq, Repr

/-- § 18 Abs 2p Satz 5: „Änderungen des Gesellschafterbestandes, die vor dem 1. Jänner 2016 erfolgen, sind für die Verwirklichung des Tatbestandes des
    § 1 Abs. 2a nicht zu berücksichtigen.“ (§ 1 Abs 2a alt: Personengesellschaften). Abs 2w Satz 5 (Personengesellschaft): „Für Änderungen des
    Gesellschafterbestandes einer grundstücksbesitzenden Personengesellschaften vor dem 1. Juli 2025 ist der Fünfjahreszeitraum gemäß § 1 Abs. 2a, in der
    Fassung BGBl. I Nr. 110/2023 weiter anzuwenden.“ Satz 6 (Kapitalgesellschaft): „Änderungen des Gesellschafterbestandes einer grundstücksbesitzenden
    Kapitalgesellschaft, die vor dem 1. Juli 2025 erfolgten, sind bei Vorgängen im Sinne des § 1 Abs. 3 Z 1 nicht zu berücksichtigen.“ `none`: für die
    Regel und Form nicht geregelt. Ob der Zeitraum selbst gewahrt ist, ist nicht gerechnet.
    @key 10004531/p18/abs2p/satz5, 10004531/p18/abs2w/satz5, 10004531/p18/abs2w/satz6 -/
def aenderungZaehlt (r : Regel) (g : Gesellschaftsform) (aenderung : Datum) : Option Zaehlung :=
  let neuOder (alt : Zaehlung) : Zaehlung := if Datum.lt aenderung (stichtag r) then alt else .zaehlt
  match r, g with
  | .reform2016, .personengesellschaft => some (neuOder .nicht)
  | .budgetbegleitgesetz2025, .kapitalgesellschaft => some (neuOder .nicht)
  | .budgetbegleitgesetz2025, .personengesellschaft => some (neuOder .mitFuenfjahreszeitraum)
  | _, _ => none

/-- § 18 Abs 2p Satz 7 (95 Prozent am 31. Dezember 2015) und Abs 2w Satz 4 (75 Prozent am 30. Juni 2025): Erfasst die neue Fassung des § 1 Abs 3 einen
    Vorgang, „sofern dadurch das Beteiligungsausmaß verändert wird, aber nicht unter 75% sinkt“ (2015: der Prozentsatz, 95)? „Dadurch“ meint den
    Vorgang: verglichen wird mit dem Ausmaß unmittelbar vor ihm (`vorher`), nicht mit dem am Stichtag; 80 auf 90 und zurück auf 80 Prozent verändert also
    beide Male. `none`: für die Regel nicht geregelt oder die Schwelle am Stichtag nicht erreicht.
    @key 10004531/p18/abs2p/satz7, 10004531/p18/abs2w/satz4 -/
def altbestandErfasst (r : Regel) (amStichtag vorher nachher : Nat) (vorgang : Datum) (bereitsErfuellt : Bool) : Option Bool :=
  let schwelle : Option Nat := match r with
    | .reform2016 => some 950
    | .budgetbegleitgesetz2025 => some 750
    | _ => none
  match schwelle with
  | none => none
  | some s =>
    if amStichtag < s then none
    else some (!Datum.lt vorgang (stichtag r) && nachher != vorher && decide (s ≤ nachher) && !bereitsErfuellt)

/-- Befund: Schwellen 95 und 75 Prozent; unter die Schwelle zu sinken oder ohne Veränderung greift nicht, der Rückgang 90 auf 80 Prozent nach einem
    Anstieg schon; Gesellschaftsform und Stichtage bei den Änderungen vor dem Stichtag. -/
theorem altbestand_beispiele :
    altbestandErfasst .budgetbegleitgesetz2025 800 800 750 ⟨2025, 7, 1⟩ false = some true ∧
    altbestandErfasst .budgetbegleitgesetz2025 800 800 749 ⟨2025, 7, 1⟩ false = some false ∧
    altbestandErfasst .budgetbegleitgesetz2025 800 800 800 ⟨2025, 7, 1⟩ false = some false ∧
    altbestandErfasst .budgetbegleitgesetz2025 800 900 800 ⟨2025, 7, 1⟩ false = some true ∧
    altbestandErfasst .budgetbegleitgesetz2025 800 800 900 ⟨2025, 6, 30⟩ false = some false ∧
    altbestandErfasst .budgetbegleitgesetz2025 800 800 900 ⟨2025, 7, 1⟩ true = some false ∧
    altbestandErfasst .budgetbegleitgesetz2025 749 749 900 ⟨2025, 7, 1⟩ false = none ∧
    altbestandErfasst .reform2016 950 950 990 ⟨2016, 1, 1⟩ false = some true ∧
    altbestandErfasst .reform2016 949 949 990 ⟨2016, 1, 1⟩ false = none ∧
    aenderungZaehlt .reform2016 .personengesellschaft ⟨2015, 12, 31⟩ = some .nicht ∧
    aenderungZaehlt .reform2016 .personengesellschaft ⟨2016, 1, 1⟩ = some .zaehlt ∧
    aenderungZaehlt .reform2016 .kapitalgesellschaft ⟨2016, 1, 1⟩ = none ∧
    aenderungZaehlt .budgetbegleitgesetz2025 .kapitalgesellschaft ⟨2025, 6, 30⟩ = some .nicht ∧
    aenderungZaehlt .budgetbegleitgesetz2025 .kapitalgesellschaft ⟨2025, 7, 1⟩ = some .zaehlt ∧
    aenderungZaehlt .budgetbegleitgesetz2025 .personengesellschaft ⟨2025, 6, 30⟩ = some .mitFuenfjahreszeitraum ∧
    aenderungZaehlt .budgetbegleitgesetz2025 .personengesellschaft ⟨2025, 7, 1⟩ = some .zaehlt ∧
    aenderungZaehlt .reform2014 .kapitalgesellschaft ⟨2025, 7, 1⟩ = none := by
  decide

/-- Die Stichtage, wie sie aus dem Wortlaut folgen (»nach dem 31. Dezember …« heißt ab dem 1. Jänner). -/
theorem stichtage_laut_text :
    stichtag .selbstberechnungsbefugnis2000 = ⟨2000, 1, 1⟩ ∧ stichtag .grundstueckswert2001 = ⟨2001, 1, 1⟩ ∧
    stichtag .freigrenze2002 = ⟨2002, 1, 1⟩ ∧ stichtag .verfahrensaenderung2011 = ⟨2011, 1, 1⟩ ∧
    stichtag .stiftungen2012 = ⟨2012, 1, 1⟩ ∧ stichtag .erklaerung2013 = ⟨2013, 1, 1⟩ ∧
    stichtag .selbstberechnungsverfahren2013 = ⟨2013, 1, 1⟩ ∧ stichtag .reform2014 = ⟨2014, 6, 1⟩ ∧
    stichtag .landwirtschaft2015 = ⟨2015, 1, 1⟩ ∧ stichtag .selbstberechnungsverfahren2015 = ⟨2015, 1, 1⟩ ∧
    stichtag .reform2016 = ⟨2016, 1, 1⟩ ∧ stichtag .befreiungZ7a2016 = ⟨2016, 1, 1⟩ ∧ stichtag .gemeinnuetzigkeit2016 = ⟨2016, 1, 1⟩ ∧
    stichtag .befreiungZ4ab2020 = ⟨2020, 1, 1⟩ ∧ stichtag .jahressteuergesetz2018 = ⟨2018, 8, 15⟩ ∧ stichtag .organisationsreform2020 = ⟨2020, 7, 1⟩ ∧
    stichtag .abgabenaenderung2024 = ⟨2024, 1, 1⟩ ∧ stichtag .stiftungen2026 = ⟨2026, 1, 1⟩ ∧ stichtag .schuldner2026 = ⟨2026, 1, 1⟩ ∧
    stichtag .novelle2025 = ⟨2025, 12, 24⟩ ∧ stichtag .jahresbetraege2026 = ⟨2026, 4, 1⟩ ∧ stichtag .verfahren2027 = ⟨2027, 10, 1⟩ := by
  decide

/-- Grenzen der Wahlrechte und des offenen Falls: ein fehlender Tag entscheidet nicht, der Stichtag selbst ist kein alter Vorfall. -/
theorem wahlrecht_grenzen :
    neu .reform2014 (nurSchuld ⟨2014, 5, 31⟩) = none ∧
    wahlrecht2014 none (some ⟨2014, 6, 1⟩) = false ∧ wahlrecht2016 ⟨2016, 1, 1⟩ none (some ⟨2016, 1, 1⟩) = false ∧
    altbestandErfasst .reform2014 990 990 990 ⟨2026, 1, 1⟩ false = none := by
  decide

/-! ## Artikel der Novellen -/

/-- Die Ziffern des Art I BGBl. Nr. 682/1994. -/
inductive Ziffer1994 where
  | eins | zwei | drei | vier | fuenf
  deriving DecidableEq, Repr

/-- Art 1 Z 6: Die Ziffern 1, 2, 4, 5 knüpfen an die Verwirklichung nach dem 30. Juni 1995, die Ziffer 3 an das Ereignis (Nichtfestsetzung oder
    Abänderung) nach dem 31. Dezember 1993; `none`: der Tag fehlt.
    @key 10004531/art1/z6/satz1, 10004531/art1/z6/satz2 -/
def anzuwenden1994 (z : Ziffer1994) (verwirklicht ereignis : Option Datum) : Option Bool :=
  match z with
  | .drei => ab ⟨1994, 1, 1⟩ ereignis
  | _ => ab ⟨1995, 7, 1⟩ verwirklicht

/-- Befund: Die Ziffer 3 und die anderen Ziffern haben verschiedene Anknüpfungen und Stichtage. -/
theorem art_eins_beide_anknuepfungen :
    anzuwenden1994 .drei (some ⟨1990, 1, 1⟩) (some ⟨1993, 12, 31⟩) = some false ∧
    anzuwenden1994 .drei none (some ⟨1994, 1, 1⟩) = some true ∧
    anzuwenden1994 .eins (some ⟨1995, 6, 30⟩) (some ⟨2000, 1, 1⟩) = some false ∧
    anzuwenden1994 .fuenf (some ⟨1995, 7, 1⟩) none = some true ∧ anzuwenden1994 .zwei none (some ⟨2000, 1, 1⟩) = none := by
  decide

/-- Art 5 § 1 (BGBl. I Nr. 1/2013): Eine Verordnung darf erst nach dem Tag der Kundmachung erlassen und nicht vor den durchzuführenden
    Bestimmungen in Wirksamkeit gesetzt werden.
    @key 10004531/art5p1/t1/satz1, 10004531/art5p1/t1/satz3 -/
def verordnungZulaessig (kundmachung erlassen wirksam gesetzInKraft : Datum) : Bool :=
  Datum.lt kundmachung erlassen && Datum.le gesetzInKraft wirksam

/-- Nicht-Leerheit: am Tag der Kundmachung nicht, am Folgetag schon; Wirksamkeit am Tag des Inkrafttretens geht, davor nicht. -/
theorem grestg_verordnung_beispiele :
    verordnungZulaessig ⟨2013, 1, 10⟩ ⟨2013, 1, 10⟩ ⟨2013, 1, 11⟩ ⟨2013, 1, 11⟩ = false ∧
    verordnungZulaessig ⟨2013, 1, 10⟩ ⟨2013, 1, 11⟩ ⟨2013, 1, 11⟩ ⟨2013, 1, 11⟩ = true ∧
    verordnungZulaessig ⟨2013, 1, 10⟩ ⟨2013, 1, 11⟩ ⟨2013, 1, 10⟩ ⟨2013, 1, 11⟩ = false := by
  decide

/-- Was Art 79 Abs 2 über die geänderten Strafbestimmungen sagt. -/
inductive Strafrecht2009 where
  /-- Satz 1: nicht anzuwenden. -/
  | ausgeschlossen
  /-- Satz 1 schließt sie nicht aus; ob sie nach §§ 1, 61 StGB auf die Tat passen, hängt an der Tatzeit und ist nicht gerechnet. -/
  | nichtDurchAbs2Ausgeschlossen
  /-- Satz 2: Nach Aufhebung des Urteils ist nach §§ 1 und 61 StGB vorzugehen (nicht gerechnet). -/
  | nachStGB
  deriving DecidableEq, Repr

/-- Art 79 Abs 2 (BGBl. I Nr. 135/2009): Die geänderten Strafbestimmungen sind nicht anzuwenden, wenn das Urteil erster Instanz vor ihrem
    Inkrafttreten (1. Jänner 2010, Abs 1) gefällt wurde.
    @key 10004531/art79/abs2/satz1, 10004531/art79/abs2/satz2 -/
def neueStrafbestimmung (urteilErsterInstanz : Option Datum) (urteilAufgehoben : Bool) : Strafrecht2009 :=
  match urteilErsterInstanz with
  | none => .nichtDurchAbs2Ausgeschlossen
  | some u =>
    if Datum.lt u ⟨2010, 1, 1⟩ then (if urteilAufgehoben then .nachStGB else .ausgeschlossen)
    else .nichtDurchAbs2Ausgeschlossen

/-- Nicht-Leerheit: Urteil am 31. 12. 2009 (ausgeschlossen), am 1. 1. 2010 oder keines (durch Abs 2 nicht), aufgehoben (§§ 1, 61 StGB). -/
theorem strafbestimmung_beispiele :
    neueStrafbestimmung (some ⟨2009, 12, 31⟩) false = .ausgeschlossen ∧
    neueStrafbestimmung (some ⟨2010, 1, 1⟩) false = .nichtDurchAbs2Ausgeschlossen ∧
    neueStrafbestimmung (some ⟨2009, 12, 31⟩) true = .nachStGB ∧
    neueStrafbestimmung none false = .nichtDurchAbs2Ausgeschlossen := by
  decide

/-! @nicht-modelliert 10004531/p18/abs1/satz2: Befreiungen anderer Gesetze; Befreiungsrecht (Paket 2).
    @nicht-modelliert 10004531/p18/abs1/satz3: Völkerrechtliche Begünstigungen; Befreiungsrecht.
    @nicht-modelliert 10004531/p18/abs1/satz4: §§ 2 und 10 Strukturverbesserungsgesetz (Bilanzstichtag); Befreiungsrecht.
    @nicht-modelliert 10004531/p18/abs2/satz2: Beispiele zum alten Recht (GrEStG 1955), das nicht gelesen wurde.
    @nicht-modelliert 10004531/p18/abs2p/satz4: Klarstellung: das Inkrafttreten verwirklicht keinen Erwerbsvorgang.
    @nicht-modelliert 10004531/p18/abs2t/z1: Verweiskorrektur ohne sachliche Änderung; gerechnet in `Gesellschaftsgrundstueck.treuhandZurechnungAnzuwenden`.
    @nicht-modelliert 10004531/p18/abs2u/satz2: Inkrafttreten am Tag nach der Kundmachung, der im Text nicht steht.
    @nicht-modelliert 10004531/p18/abs2w/satz3: Klarstellung: das Inkrafttreten verwirklicht keinen Erwerbsvorgang.
    @nicht-modelliert 10004531/p18/abs2w/satz9: Ende der Fundstellenangabe des Satzes davor.
    @nicht-modelliert 10004531/p18/abs2x/satz4: Verordnungen dürfen ab der Kundmachung erlassen werden; Verordnungsrecht.
    @nicht-modelliert 10004531/p18/abs2x/satz5: Frühester Anwendungstag der Verordnungen; Verordnungsrecht.
    @nicht-modelliert 10004531/p18/abs3: Verweisungen anderer Gesetze auf das GrEStG 1955 und dynamische Verweisung auf das GGG.
    @nicht-modelliert 10004531/p18/abs4: Vollziehung und Anmerkung zur Verschiebung (überholt durch Abs 2x in der Fassung BGBl. I Nr. 129/2026).
    @nicht-modelliert 10004531/p0: Kopfdokument ohne Rechtsfolge (Titel, Fundstellen, Vermerke). -/

/-! @nicht-modelliert 10004531/art1/t1: Änderungsanordnung des Art I BGBl. Nr. 682/1994; gerechnet ist die Anwendungsregel in Z 6.
    @nicht-modelliert 10004531/art1/t1/satz1: Änderungsanordnung ohne eigene Rechtsfolge.
    @nicht-modelliert 10004531/art5p1/t1/satz2: Organisatorische und technische Maßnahmen der Verwaltung; keine Rechtsfolge für Steuerpflichtige.
    @nicht-modelliert 10004531/art79/abs1: Inkrafttreten der Änderungen anderer Gesetze (ABGB, Ehegesetz u. a.), nicht des GrEStG. -/

end AustrianLawLean.GrEStG.Uebergang
