import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.FHG.Anerkennung

/-!
# Anerkennung von Prüfungen, Tätigkeiten, Kompetenzen und Arbeiten (§§ 78, 85 UG)

Fassung: RIS, Universitätsgesetz 2002 (Gesetzesnummer `20002128`), geltende Fassung am 31. Dezember 2026. § 78
(`NOR40269711`), § 85 (`NOR40196486`). Vergleichsfassung § 78 am 1. Jänner 2024 (`NOR40232369`, historisch).

Zitate:
* **§ 78 Abs 1 Z 1 UG:** „keine wesentlichen Unterschiede hinsichtlich der erworbenen Kompetenzen (Lernergebnisse)
  bestehen und“
* **§ 78 Abs 4 Z 4 Satz 2 UG:** „Über Anerkennungsanträge ist abweichend von § 73 AVG spätestens zwei Monate nach
  Einlangen des Antrages zu entscheiden.“
* **§ 78 Abs 4 Z 5 UG:** „Die Anerkennung von Prüfungen und anderen Studienleistungen, die entgegen der Bestimmung des
  § 63 Abs. 8 und 9 an einer anderen Universität oder Pädagogischen Hochschule abgelegt wurden, ist ausgeschlossen.“
* **§ 78 Abs 4 Z 6 UG:** „Die Universität kann absolvierte Prüfungen gemäß Abs. 1 Z 2 lit. b und c bis zu einem
  Höchstausmaß von 60 ECTS-Anrechnungspunkten sowie berufliche oder außerberufliche Kompetenzen bis zu einem
  Höchstausmaß von 60 ECTS-Anrechnungspunkten anerkennen. Diese Anerkennungen sind bis zu einem Höchstausmaß von
  insgesamt 90 ECTS-Anrechnungspunkten zulässig.“
* **§ 78 Abs 4 Z 2 UG (Fassung vor BGBl. I Nr. 50/2024, `NOR40232369`, historisch):** „Die Anerkennung für bereits vor
  der Zulassung absolvierte Prüfungen, andere Studienleistungen, Tätigkeiten und Qualifikationen gemäß Abs. 1 bis 3 ist
  bis spätestens Ende des zweiten Semesters zu beantragen.“
* **§ 85 Abs 1 UG:** „Die Anerkennung von wissenschaftlichen und künstlerischen Arbeiten ist unbeschadet von Abs. 2
  unzulässig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltung

Die studienrechtlichen Bestimmungen in der Fassung BGBl. I Nr. 93/2021 gelten ab dem Studienjahr 2022/23 (§ 143 Abs 76).
Die Änderungen des § 78 durch BGBl. I Nr. 50/2024 traten mit Ablauf des Tages der Kundmachung in Kraft (§ 143 Abs 95),
das RIS führt die Fassung ab 1. Mai 2024. § 78 Abs 1 Z 2 lit d (Konservatorium) stammt aus BGBl. I Nr. 28/2025
(§ 143 Abs 104 Z 1); das RIS führt diese Fassung ab 2. Juli 2025. `tag` ist der Tag der **Entscheidung** über den
Antrag: Anzuwenden ist die Sach- und Rechtslage in diesem Zeitpunkt (BVwG W227 2254841-1, mit Hinweis auf VwGH
25. Juni 2019, Ra 2019/10/0012). Vor dem 1. Mai 2024 sagt das Modell nie `ja`, weil die alte Fassung (Antragsfrist,
Abs 6 für Prüfungen aus außerordentlichem Studium) nicht gerechnet ist, und `nein` nur, wo alte und neue Fassung es
gleich tragen (kein Antrag, nicht positiv beurteilt).

## Rechtsprechung

Die gefundenen Entscheidungen des VwGH zu § 78 Abs 1 legen die frühere Fassung aus, die „Gleichwertigkeit“ verlangte;
die heutige verlangt, dass „keine wesentlichen Unterschiede hinsichtlich der erworbenen Kompetenzen“ bestehen. Sie
werden deshalb nicht auf die Wertung übertragen:

* VwGH 20. März 2018, Ra 2016/10/0132 (ECLI:AT:VWGH:2018:RA2016100132.L03): Wer unzulässig gleichzeitig für dasselbe
  Studium an zwei Universitäten zugelassen ist, bekommt an der Universität der Erstzulassung keine Anerkennung
  (entspricht dem heutigen Abs 4 Z 5).
* VwGH 21. Jänner 2015, Ro 2014/10/0020 (ECLI:AT:VWGH:2015:RO2014100020.J01): Zur Gleichwertigkeit kam es darauf an,
  »welcher Stoff in welchem Schwierigkeitsgrad und in welchem Umfang« vermittelt wird (frühere Fassung).

## Spannungen

* **Pflicht oder Ermessen bei Schulprüfungen.** **Art:** Ergänzung. **Wortlaut:** Abs 1 sagt „sind anzuerkennen“,
  Abs 4 Z 6 sagt für Prüfungen nach Abs 1 Z 2 lit b und c „kann“. Bis Mai 2024 lautete Abs 1 „sind bis zu dem in
  Abs. 4 Z 6 festgelegten Höchstausmaß anzuerkennen“; die Worte vom Höchstausmaß sind entfallen. Die Erläuterungen
  (ErlRV 2504 BlgNR 27. GP zu Z 65, 68, 70) begründen das damit, dass die Grenze nur für nicht-hochschulische Leistungen
  gilt und erst in Abs 4 Z 6 geregelt ist; zur Frage Pflicht oder Ermessen innerhalb der Grenze sagen sie nichts.
  **Rechtsprechung:** nicht gefunden. **Modell:** Für Prüfungen an höheren Schulen innerhalb des Höchstausmaßes bleibt
  die Pflicht `offen`; darüber ist die Anerkennung ausgeschlossen. Konservatorien (lit d) nennt Z 6 nicht.
* **Antragsfrist.** Die Frist „bis spätestens Ende des zweiten Semesters“ steht seit BGBl. I Nr. 50/2024 nicht mehr im
  Gesetz. Weil die Rechtsprechung die Rechtslage im Entscheidungszeitpunkt anwendet, spricht bei einer Entscheidung ab
  1. Mai 2024 viel für „keine Frist“. Ob eine vorher versäumte Frist wieder auflebt, sagt das Gesetz nicht und die
  gelesene Rechtsprechung entscheidet es nicht; das Modell antwortet dann `offen`.

## Befunde

* **Höchstens 60, 60 und zusammen 90 (`schulpruefung_ueber_60_ausgeschlossen`).**
* **Ohne Antrag keine Anerkennung (`ug_ohne_antrag_keine_anerkennung`).**
* **Wissenschaftliche Arbeiten werden nur ausnahmsweise anerkannt (`arbeit_nur_wenn_studium_nicht_abschliessbar`).**

## Annahmen

* Die Höchstausmaße rechnet `AustrianLawLean.FHG.Anerkennung.zulaessig`: § 12 Abs 3 FHG und § 78 Abs 4 Z 6 UG nennen
  dieselben Zahlen für dieselben beiden Arten.
* Die bisher anerkannten ECTS gibt der Aufrufer an.
* Abs 3 nennt „andere“ Kompetenzen und verweist auf das Höchstausmaß, Abs 2 nicht. Tätigkeiten nach Abs 2 rechnet das
  Modell daher ohne Höchstausmaß.
* „Wesentliche Unterschiede“ ist eine Wertung.

## Nicht modelliert

* @nicht-modelliert 20002128/p78/abs3/satz2: Regelungen zum Validierungsverfahren in der Satzung.
* @nicht-modelliert 20002128/p78/abs4/satz1: Einleitung der Liste.
* @nicht-modelliert 20002128/p78/abs4/z1/satz2: Anmerkung zur Aufhebung der Z 2, kein Normtext.
* @nicht-modelliert 20002128/p78/abs4/z3/satz1: Beilage der Unterlagen, Formerfordernis ohne eigene Folge im Gesetz.
* @nicht-modelliert 20002128/p78/abs4/z3/satz2: Sinngemäße Geltung des § 60 Abs 3a zu den Unterlagen, Verfahrensregel.
* @nicht-modelliert 20002128/p78/abs4/z4/satz1: Form durch Bescheid und zuständiges Organ.
* @nicht-modelliert 20002128/p78/abs4/z4/satz3: Verweis auf § 46 Abs 2, gehört zum Beschwerdeverfahren (Paket 4).
* @nicht-modelliert 20002128/p78/abs4/z8: Ausweisung im Zeugnis.
* @nicht-modelliert 20002128/p78/abs4/z9: Ermächtigung zur Anerkennung durch Verordnung.
* @nicht-modelliert 20002128/p78/abs5/satz2: Anmerkung zur Aufhebung des Abs 6, kein Normtext.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 78, 85 UG | `schulpruefung_ueber_60_ausgeschlossen`, `ug_ohne_antrag_keine_anerkennung`, `arbeit_nur_wenn_studium_nicht_abschliessbar`

namespace AustrianLawLean.UG.Anerkennung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.FHG.Anerkennung (zulaessig)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- Kundmachung von BGBl. I Nr. 50/2024 (RIS führt die neuen Fassungen ab 1. Mai 2024). -/
def neueFassung : Datum := ⟨2024, 5, 1⟩

/-- Beginn der Fassung mit Konservatorium (RIS). -/
def fassungKonservatorium : Datum := ⟨2025, 7, 2⟩

/-- Studienjahr 2022/23, ab dem die Fassung BGBl. I Nr. 93/2021 gilt. -/
def studienjahr2022 : Datum := ⟨2022, 10, 1⟩

/-! ## Prüfungen und andere Studienleistungen (Abs 1, Abs 4) -/

/-- Wo die Leistung erbracht wurde (§ 78 Abs 1 Z 2). -/
inductive Einrichtung where
  /-- lit a: anerkannte postsekundäre Bildungseinrichtung. -/
  | postsekundaer
  /-- lit b: berufsbildende höhere Schule in berufsqualifizierenden Fächern. -/
  | bhs
  /-- lit c: allgemeinbildende höhere Schule, musische oder sportliche Ausbildung, in passenden Fächern. -/
  | ahsMusischSportlich
  /-- lit d: österreichisches Konservatorium mit Öffentlichkeitsrecht. -/
  | konservatorium
  /-- Eine andere Einrichtung. -/
  | andere
  deriving DecidableEq, Repr

/-- Höchstausmaß der ECTS nach Abs 4 Z 6, mit den schon anerkannten: `neuSchul` sind Prüfungen nach lit b und c,
    `neuKompetenz` berufliche oder außerberufliche Kompetenzen.
    * @key 20002128/p78/abs4/z6/satz1
    * @key 20002128/p78/abs4/z6/satz2 -/
def imHoechstausmass (bisherSchul bisherKompetenz neuSchul neuKompetenz : Nat) : Bool :=
  zulaessig (bisherSchul + neuSchul) (bisherKompetenz + neuKompetenz)

/-- § 78 Abs 1 und Abs 4 Z 1, 5 und 6: Ist eine positiv beurteilte Leistung anzuerkennen? `tag` ist der Tag der
    Entscheidung. `entgegen638` : die Leistung wurde entgegen § 63 Abs 8 oder 9 an einer anderen Universität oder
    Pädagogischen Hochschule abgelegt (Z 5). `ects`: Umfang dieser Leistung.
    * @key 20002128/p78/abs1/satz1
    * @key 20002128/p78/abs1/z1
    * @key 20002128/p78/abs1/z2/satz1
    * @key 20002128/p78/abs1/z2/lita
    * @key 20002128/p78/abs1/z2/litb
    * @key 20002128/p78/abs1/z2/litc
    * @key 20002128/p78/abs1/z2/litd
    * @key 20002128/p78/abs4/z1/satz1
    * @key 20002128/p78/abs4/z5 -/
def anerkennungPruefung (tag : Datum) (antrag positiv entgegen638 : Bool) (wo : Einrichtung)
    (wesentlicheUnterschiede : Wertung) (ects bisherSchul bisherKompetenz : Nat) : Wertung :=
  if Datum.lt tag studienjahr2022 then .offen
  else if !antrag || !positiv then .nein
  else if Datum.lt tag neueFassung then .offen
  else if entgegen638 then .nein
  else match wo with
    | .andere => if Datum.lt tag fassungKonservatorium then .offen else .nein
    | .postsekundaer => Wertung.nicht wesentlicheUnterschiede
    | .konservatorium =>
        if Datum.lt tag fassungKonservatorium then .offen else Wertung.nicht wesentlicheUnterschiede
    | .bhs | .ahsMusischSportlich =>
        if !imHoechstausmass bisherSchul bisherKompetenz ects 0 then .nein
        else Wertung.und (Wertung.nicht wesentlicheUnterschiede) .offen

/-! ## Tätigkeiten (Abs 2) -/

/-- Art der Tätigkeit nach Abs 2. -/
inductive Taetigkeit where
  /-- Z 1: wissenschaftliche Tätigkeit oder Praktikum außerhalb der Universität. -/
  | wissenschaftlich
  /-- Z 2: künstlerische Tätigkeit oder Praktikum außerhalb der Universität. -/
  | kuenstlerisch
  /-- Z 3: einschlägige berufliche Tätigkeit mit pädagogischen Anteilen. -/
  | paedagogischeBeruflich
  deriving DecidableEq, Repr

/-- § 78 Abs 2: Anerkennungspflicht für Tätigkeiten. `ausserhalbUniversitaet`: die Tätigkeit oder das Praktikum lag
    außerhalb der Universität (bei gemeinsam eingerichteten Studien außerhalb der beteiligten Einrichtungen), Z 1 und 2.
    `vorbildungMoeglich`: sie kann die wissenschaftliche oder künstlerische Berufsvorbildung vermitteln (Z 1 und 2).
    `nein` heißt: keine Pflicht nach Abs 2. `paedagogischesStudium`: Lehramts-, instrumental-
    (gesangs-), religions- oder wirtschaftspädagogisches Studium (Z 3).
    * @key 20002128/p78/abs2/satz1
    * @key 20002128/p78/abs2/z1
    * @key 20002128/p78/abs2/z2
    * @key 20002128/p78/abs2/z3 -/
def anerkennungTaetigkeit (antrag paedagogischesStudium ausserhalbUniversitaet : Bool) (art : Taetigkeit)
    (vorbildungMoeglich wesentlicheUnterschiede : Wertung) : Wertung :=
  if !antrag then .nein
  else match art with
    | .wissenschaftlich | .kuenstlerisch =>
        if !ausserhalbUniversitaet then .nein
        else Wertung.und vorbildungMoeglich (Wertung.nicht wesentlicheUnterschiede)
    | .paedagogischeBeruflich =>
        if !paedagogischesStudium then .nein else Wertung.nicht wesentlicheUnterschiede

/-! ## Kompetenzen (Abs 3) -/

/-- § 78 Abs 3 Satz 1 mit Abs 4 Z 6: Anerkennung anderer beruflicher oder außerberuflicher Kompetenzen. Sie ist
    erlaubt, nicht geschuldet: Ohne Validierung oder über dem Höchstausmaß `nein`, sonst `offen`.
    * @key 20002128/p78/abs3/satz1 -/
def anerkennungKompetenz (antrag validiert : Bool) (ects bisherSchul bisherKompetenz : Nat) : Wertung :=
  if !antrag || !validiert || !imHoechstausmass bisherSchul bisherKompetenz 0 ects then .nein else .offen

/-! ## Wirkung, Frist und Vorausbescheid -/

/-- § 78 Abs 4 Z 7: Eine als Prüfung anerkannte Leistung zählt als Antritt und als positive Beurteilung.
    Ergebnis: die Zahl der Antritte nach der Anerkennung.
    * @key 20002128/p78/abs4/z7 -/
def antritteNachAnerkennung (antritte : Nat) : Nat := antritte + 1

/-- § 78 Abs 4 Z 4 Satz 2: Ist die Frist von zwei Monaten ab Einlangen abgelaufen? Bis zum Monatstag `nein`, an einem
    freien Ende danach `offen` (ob § 33 Abs 2 AVG verschiebt), dann `ja`. Vor dem Einlangen `offen`.
    * @key 20002128/p78/abs4/z4/satz2 -/
def entscheidungsfristAbgelaufen (einlangen tag : Datum) : Wertung :=
  if Datum.lt tag einlangen then .offen
  else Wertung.nicht (rechtzeitigMitOderOhneVerschiebung (einlangen.plusMonate 2) tag)

/-- § 78 Abs 5 Satz 1: Auf Antrag ordentlicher Studierender, die Teile im Ausland durchführen wollen, ist im Voraus
    mit Bescheid festzustellen, was anerkannt wird.
    * @key 20002128/p78/abs5/satz1 -/
def vorausbescheid (ordentlich auslandsteile antrag : Bool) : Wertung :=
  if ordentlich && auslandsteile && antrag then .ja else .nein

/-- Gesetzliche Antragsfrist für Leistungen aus der Zeit vor der Zulassung. -/
inductive Antragsfrist where
  /-- Das Gesetz nennt keine Frist. -/
  | keineImGesetz
  /-- Frühere Fassung: bis Ende des zweiten Semesters. -/
  | bisEndeZweitesSemester
  /-- Nicht geklärt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 78 Abs 4 Z 2 in der Fassung vor und nach BGBl. I Nr. 50/2024. `entscheidung`: Tag der Entscheidung über den
    Antrag; `fensterEnde`: Ende des zweiten Semesters nach der Zulassung. War es vor dem 1. Mai 2024 abgelaufen und wird
    erst danach entschieden, ist es offen. -/
def antragsfristVorZulassung (entscheidung fensterEnde : Datum) : Antragsfrist :=
  if Datum.lt entscheidung studienjahr2022 then .offen
  else if Datum.lt entscheidung neueFassung then .bisEndeZweitesSemester
  else if Datum.lt fensterEnde neueFassung then .offen
  else .keineImGesetz

/-! ## Wissenschaftliche Arbeiten (§ 85) -/

/-- § 85 Abs 1 und 2: Anerkennung einer wissenschaftlichen oder künstlerischen Arbeit. Nur eine positiv beurteilte
    Arbeit aus einem Studium, das aus rechtlichen Gründen nicht mehr erfolgreich abgeschlossen werden kann, auf Antrag,
    wenn sie den Anforderungen des neuen Studiums entspricht, und nur für ein Studium.
    * @key 20002128/p85/abs1
    * @key 20002128/p85/abs2/satz1
    * @key 20002128/p85/abs2/satz2 -/
def anerkennungArbeit (antrag positiv nichtMehrAbschliessbar schonAnderswoAnerkannt : Bool) (entsprichtAnforderungen : Wertung) :
    Wertung :=
  if !antrag || !positiv || !nichtMehrAbschliessbar || schonAnderswoAnerkannt then .nein
  else entsprichtAnforderungen

/-! ## Sätze und Beispiele -/

/-- Befund: Ohne Antrag wird keine Prüfung anerkannt. -/
theorem ug_ohne_antrag_keine_anerkennung (p e : Bool) (wo : Einrichtung) (w : Wertung) (a b c : Nat) :
    anerkennungPruefung ⟨2027, 1, 1⟩ false p e wo w a b c = .nein := by
  have h : Datum.lt ⟨2027, 1, 1⟩ studienjahr2022 = false := by decide
  simp [anerkennungPruefung, h]

/-- Befund: Mehr als 60 ECTS aus höheren Schulen sind nicht anzuerkennen. -/
theorem schulpruefung_ueber_60_ausgeschlossen :
    anerkennungPruefung ⟨2027, 1, 1⟩ true true false .bhs .nein 61 0 0 = .nein ∧
    anerkennungPruefung ⟨2027, 1, 1⟩ true true false .bhs .nein 60 0 0 = .offen := by
  decide

/-- Befund: Ohne die rechtliche Unabschließbarkeit des alten Studiums keine Anerkennung der Arbeit. -/
theorem arbeit_nur_wenn_studium_nicht_abschliessbar (a p s : Bool) (w : Wertung) :
    anerkennungArbeit a p false s w = .nein := by
  simp [anerkennungArbeit]

/-- Beispiele zu den Höchstausmaßen: 60 und 60 ergeben nicht 120, die Summe ist auf 90 begrenzt. -/
example :
    imHoechstausmass 30 30 30 0 = true ∧ imHoechstausmass 30 30 31 0 = false ∧ imHoechstausmass 30 30 0 30 = true ∧
    imHoechstausmass 30 30 0 31 = false ∧ imHoechstausmass 45 30 15 0 = true ∧ imHoechstausmass 45 30 15 1 = false ∧
    imHoechstausmass 0 0 60 30 = true := by
  decide

/-- Beispiele zu Prüfungen: Universität oder Konservatorium (ab der neuen Fassung) bei fehlenden Unterschieden,
    Ausschluss nach Z 5, Unterschiede, andere Einrichtung, Übergang. -/
example :
    anerkennungPruefung ⟨2027, 1, 1⟩ true true false .postsekundaer .nein 6 0 0 = .ja ∧
    anerkennungPruefung ⟨2027, 1, 1⟩ true true false .postsekundaer .ja 6 0 0 = .nein ∧
    anerkennungPruefung ⟨2027, 1, 1⟩ true true false .postsekundaer .offen 6 0 0 = .offen ∧
    anerkennungPruefung ⟨2027, 1, 1⟩ true false false .postsekundaer .nein 6 0 0 = .nein ∧
    anerkennungPruefung ⟨2027, 1, 1⟩ true true true .postsekundaer .nein 6 0 0 = .nein ∧
    anerkennungPruefung ⟨2027, 1, 1⟩ true true false .konservatorium .nein 6 0 0 = .ja ∧
    anerkennungPruefung ⟨2025, 7, 1⟩ true true false .konservatorium .nein 6 0 0 = .offen ∧
    anerkennungPruefung ⟨2025, 7, 2⟩ true true false .konservatorium .nein 6 0 0 = .ja ∧
    anerkennungPruefung ⟨2027, 1, 1⟩ true true false .andere .nein 6 0 0 = .nein ∧
    anerkennungPruefung ⟨2025, 7, 1⟩ true true false .andere .nein 6 0 0 = .offen ∧
    anerkennungPruefung ⟨2022, 9, 30⟩ false true false .postsekundaer .nein 6 0 0 = .offen ∧
    anerkennungPruefung ⟨2022, 10, 1⟩ false true false .postsekundaer .nein 6 0 0 = .nein ∧
    anerkennungPruefung ⟨2022, 10, 1⟩ true true false .postsekundaer .nein 6 0 0 = .offen ∧
    anerkennungPruefung ⟨2024, 4, 30⟩ true true true .postsekundaer .nein 6 0 0 = .offen ∧
    anerkennungPruefung ⟨2024, 4, 30⟩ true false false .postsekundaer .nein 6 0 0 = .nein ∧
    anerkennungPruefung ⟨2024, 4, 30⟩ true true false .postsekundaer .nein 6 0 0 = .offen ∧
    anerkennungPruefung ⟨2024, 5, 1⟩ true true false .postsekundaer .nein 6 0 0 = .ja ∧
    anerkennungPruefung ⟨2024, 5, 1⟩ true true true .postsekundaer .nein 6 0 0 = .nein ∧
    anerkennungPruefung ⟨2024, 4, 30⟩ true true false .bhs .nein 6 0 0 = .offen ∧
    anerkennungPruefung ⟨2024, 5, 1⟩ true true false .bhs .ja 6 0 0 = .nein ∧
    anerkennungPruefung ⟨2027, 1, 1⟩ true true false .ahsMusischSportlich .nein 1 60 0 = .nein := by
  decide

/-- Beispiele zu Tätigkeiten und Kompetenzen. -/
example :
    anerkennungTaetigkeit true false true .wissenschaftlich .ja .nein = .ja ∧
    anerkennungTaetigkeit true false true .kuenstlerisch .nein .nein = .nein ∧
    anerkennungTaetigkeit true false true .wissenschaftlich .ja .ja = .nein ∧
    anerkennungTaetigkeit true false false .wissenschaftlich .ja .nein = .nein ∧
    anerkennungTaetigkeit true false false .kuenstlerisch .ja .nein = .nein ∧
    anerkennungTaetigkeit true true false .paedagogischeBeruflich .nein .nein = .ja ∧
    anerkennungTaetigkeit true false true .paedagogischeBeruflich .ja .nein = .nein ∧
    anerkennungTaetigkeit false true true .wissenschaftlich .ja .nein = .nein ∧
    anerkennungKompetenz true true 60 0 0 = .offen ∧ anerkennungKompetenz true true 61 0 0 = .nein ∧
    anerkennungKompetenz true false 6 0 0 = .nein ∧ anerkennungKompetenz false true 6 0 0 = .nein ∧
    anerkennungKompetenz true true 31 60 0 = .nein ∧ anerkennungKompetenz true true 30 60 0 = .offen := by
  decide

/-- Beispiele zu Frist, Vorausbescheid, Antritt und Antragsfrist. -/
example :
    antritteNachAnerkennung 0 = 1 ∧ antritteNachAnerkennung 2 = 3 ∧
    entscheidungsfristAbgelaufen ⟨2027, 1, 15⟩ ⟨2027, 3, 15⟩ = .nein ∧
    entscheidungsfristAbgelaufen ⟨2027, 1, 15⟩ ⟨2027, 3, 16⟩ = .ja ∧
    entscheidungsfristAbgelaufen ⟨2027, 1, 13⟩ ⟨2027, 3, 13⟩ = .nein ∧
    entscheidungsfristAbgelaufen ⟨2027, 1, 13⟩ ⟨2027, 3, 15⟩ = .offen ∧
    entscheidungsfristAbgelaufen ⟨2027, 1, 13⟩ ⟨2027, 3, 16⟩ = .ja ∧
    entscheidungsfristAbgelaufen ⟨2027, 1, 15⟩ ⟨2027, 1, 14⟩ = .offen ∧
    vorausbescheid true true true = .ja ∧ vorausbescheid false true true = .nein ∧ vorausbescheid true false true = .nein ∧
    vorausbescheid true true false = .nein ∧
    antragsfristVorZulassung ⟨2027, 1, 1⟩ ⟨2027, 2, 28⟩ = .keineImGesetz ∧
    antragsfristVorZulassung ⟨2027, 1, 1⟩ ⟨2024, 4, 30⟩ = .offen ∧
    antragsfristVorZulassung ⟨2027, 1, 1⟩ ⟨2024, 5, 1⟩ = .keineImGesetz ∧
    antragsfristVorZulassung ⟨2024, 4, 30⟩ ⟨2024, 2, 29⟩ = .bisEndeZweitesSemester ∧
    antragsfristVorZulassung ⟨2024, 5, 1⟩ ⟨2025, 2, 28⟩ = .keineImGesetz ∧
    antragsfristVorZulassung ⟨2022, 9, 30⟩ ⟨2023, 2, 28⟩ = .offen ∧
    antragsfristVorZulassung ⟨2022, 10, 1⟩ ⟨2023, 2, 28⟩ = .bisEndeZweitesSemester := by
  decide

/-- Beispiele zur Anerkennung von Arbeiten. -/
example :
    anerkennungArbeit true true true false .ja = .ja ∧ anerkennungArbeit true true true false .offen = .offen ∧
    anerkennungArbeit true true true true .ja = .nein ∧ anerkennungArbeit false true true false .ja = .nein ∧
    anerkennungArbeit true false true false .ja = .nein ∧ anerkennungArbeit true true true false .nein = .nein := by
  decide

/-- Randbeispiele: am ersten Tag der Fassung mit Konservatorium, an der Höchstgrenze der Kompetenzen und am Tag des
    Einlangens. -/
example :
    anerkennungPruefung fassungKonservatorium true true false .andere .nein 5 0 0 = .nein ∧
    anerkennungPruefung ⟨2027, 1, 1⟩ true true false .bhs .nein 10 0 60 = .offen ∧
    entscheidungsfristAbgelaufen ⟨2027, 1, 11⟩ ⟨2027, 1, 11⟩ = .nein := by
  decide +kernel

end AustrianLawLean.UG.Anerkennung
