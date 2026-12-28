import AustrianLawLean.NRWO.Auszaehlung

/-!
# Nationalratswahl: vorläufiges und endgültiges Ergebnis, Niederschriften, Verlautbarung, Wahlschein
(§§ 92 bis 96, 99, 103 bis 105 und 113 NRWO 1992)

Fassung: RIS, geltende Fassungen am 28. Dezember 2026 (Gesetzesnummer `10001199`): § 92 (`NOR40177082`), § 93
(`NOR40129364`), § 94 (`NOR40177083`), § 95 (`NOR40188350`), § 96 (`NOR40250866`), § 99 (`NOR40177087`), § 103
(`NOR40177090`), § 104 (`NOR40088072`), § 105 (`NOR40177091`), § 113 (`NOR12014010`). Quelle aller Zitate:
Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 93 Abs 1: „Die von Wahlkartenwählern, die in einer Gemeinde des Landeswahlkreises als wahlberechtigt eingetragen
sind, außerhalb des eigenen Regionalwahlkreises abgegebenen Stimmen sind hierbei nicht zu berücksichtigen.“

§ 94 Abs 3: „dass diese spätestens am dritten Tag nach dem Wahltag, 12.00 Uhr, einlangen.“

§ 96 Abs 2: „Am vierten Tag nach dem Wahltag, 9.00 Uhr, prüft die Landeswahlbehörde“.

§ 113: „Jeder Abgeordnete erhält nach seiner Wahl oder nach seiner gemäß § 111 erfolgten Berufung vom Bundeswahlleiter
den Wahlschein, der ihn zum Eintritt in den Nationalrat berechtigt.“

Die §§ 96 Abs 1 und 2 sind durch das Wahlrechtsänderungsgesetz 2023 geändert (seit 1. Jänner 2024); die Funktionen
geben die geltende Fassung wieder. Die Mandatszuteilung steht in `NRWO.Mandatsverteilung`, die Vorzugsstimmen in
`NRWO.Vorzugsstimmen`.

## Rechtsprechung

Die VfGH-Rechtssätze zu diesen Paragraphen nicht abgefragt.

## Nicht modelliert

* @nicht-modelliert 10001199/p92: Feststellung und Sofortmeldung der Zahlen durch die Landeswahlbehörde.
* @nicht-modelliert 10001199/p93/abs1/satz1: Ermittlung des vorläufigen Ergebnisses im Landeswahlkreis.
* @nicht-modelliert 10001199/p93/abs2: Meldung an die Bundeswahlbehörde (Summen wie in `NRWO.Auszaehlung`).
* @nicht-modelliert 10001199/p93/abs3: Zusammenfassen mit der Briefwahl und Meldung.
* @nicht-modelliert 10001199/p93/abs4: Zusammenstellung für Wahlbeobachter.
* @nicht-modelliert 10001199/p94/abs1/satz1: Feststellung der Zahl der Kuverts und Wahlkarten.
* @nicht-modelliert 10001199/p94/abs1/satz2: Aussondern des eigenen Landeswahlkreises.
* @nicht-modelliert 10001199/p94/abs2: Meldung.
* @nicht-modelliert 10001199/p94/abs3/satz1: Ordnen nach Landeswahlkreisen und Niederschrift.
* @nicht-modelliert 10001199/p94/abs3/satz3: Durchschrift.
* @nicht-modelliert 10001199/p95/abs1: Vorläufige Feststellungen der Bundeswahlbehörde (Summen).
* @nicht-modelliert 10001199/p95/abs2: Vorläufige Mandate nach den Regeln der §§ 96 Abs 7, 97, 100, 101 und 107
  (`NRWO.Mandatsverteilung`).
* @nicht-modelliert 10001199/p95/abs3: Zusammenstellung für Wahlbeobachter.
* @nicht-modelliert 10001199/p96/abs1/satz1: Erfassen der weitergeleiteten Wahlkarten.
* @nicht-modelliert 10001199/p96/abs1/satz2: Verwahrung bis zur Auszählung.
* @nicht-modelliert 10001199/p96/abs2/satz4: Öffnen der Wahlkarten.
* @nicht-modelliert 10001199/p96/abs2/satz6: Beifügen unter Verschluss.
* @nicht-modelliert 10001199/p96/abs2/satz7: Gründe in der Niederschrift.
* @nicht-modelliert 10001199/p96/abs2/satz8: Einlegen in das Behältnis.
* @nicht-modelliert 10001199/p96/abs3: Hinzufügen der Kuverts aus anderen Wahlkreisen.
* @nicht-modelliert 10001199/p96/abs5/satz1: Zusammenfassen und Bekanntgeben.
* @nicht-modelliert 10001199/p96/abs5/satz2: Vorzugsstimmen der Bundesparteiliste (Protokoll).
* @nicht-modelliert 10001199/p96/abs6: Prüfung, Richtigstellung und endgültige Ermittlung, Veröffentlichung in Wien.
* @nicht-modelliert 10001199/p96/abs7/satz3: Stimmenprotokoll.
* @nicht-modelliert 10001199/p99/abs1: Niederschrift über das erste Ermittlungsverfahren.
* @nicht-modelliert 10001199/p99/abs2: Mindestinhalt (Liste).
* @nicht-modelliert 10001199/p99/abs3: Beilagen.
* @nicht-modelliert 10001199/p99/abs5: Zusammenstellung für Wahlbeobachter.
* @nicht-modelliert 10001199/p103/abs1: Niederschrift über das zweite Ermittlungsverfahren.
* @nicht-modelliert 10001199/p103/abs2: Mindestinhalt (Liste).
* @nicht-modelliert 10001199/p103/abs3: Beilagen.
* @nicht-modelliert 10001199/p103/abs5: Zusammenstellung für Wahlbeobachter.
* @nicht-modelliert 10001199/p104: Sofortmeldung der endgültigen Ergebnisse.
* @nicht-modelliert 10001199/p105/abs2: Übermittlung der Wahlakten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 92 bis 96, 99, 103 bis 105 und 113 NRWO 1992 | `frist_dritter_tag`, `auszaehlung_vierter_tag`, `verlautbarung_faelle`

namespace AustrianLawLean.NRWO.Ermittlung

open AustrianLawLean.NRWO.Auszaehlung (Summen summen Pruefstelle geprueft)

/-- § 93 Abs 1 Satz 2: Stimmen von Wahlkartenwählern des eigenen Landeswahlkreises, außerhalb ihres Regionalwahlkreises
    abgegeben, zählen beim vorläufigen Ergebnis nicht.
    @key 10001199/p93/abs1/satz2 -/
def vorlaeufigZaehlt (eingetragenImLandeswahlkreis ausserhalbEigenemRegionalwahlkreis : Bool) : Bool :=
  !(eingetragenImLandeswahlkreis && ausserhalbEigenemRegionalwahlkreis)

/-- § 94 Abs 3 Satz 2: Die Niederschriften samt Kuverts und Wahlkarten müssen spätestens am dritten Tag nach dem
    Wahltag, 12.00 Uhr, bei den zuständigen Landeswahlbehörden einlangen.
    @key 10001199/p94/abs3/satz2 -/
def weiterleitungRechtzeitig (wahltag tag minute : Nat) : Bool :=
  decide (tag < wahltag + 3) || (tag == wahltag + 3 && decide (minute ≤ 12 * 60))

theorem frist_dritter_tag (w : Nat) :
    weiterleitungRechtzeitig w (w + 3) (12 * 60) = true ∧ weiterleitungRechtzeitig w (w + 3) (12 * 60 + 1) = false ∧
    weiterleitungRechtzeitig w (w + 2) (23 * 60) = true ∧ weiterleitungRechtzeitig w (w + 4) 0 = false := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [weiterleitungRechtzeitig] <;> omega

/-- § 96 Abs 2 Satz 1: Ab dem vierten Tag nach dem Wahltag, 9.00 Uhr, prüft die Landeswahlbehörde die von anderen
    Ländern weitergeleiteten Wahlkarten.
    @key 10001199/p96/abs2/satz1 -/
def landesAuszaehlbar (wahltag tag minute : Nat) : Bool :=
  decide (wahltag + 4 < tag) || (tag == wahltag + 4 && decide (9 * 60 ≤ minute))

theorem auszaehlung_vierter_tag (w : Nat) :
    landesAuszaehlbar w (w + 4) (9 * 60) = true ∧ landesAuszaehlbar w (w + 4) (9 * 60 - 1) = false ∧
    landesAuszaehlbar w (w + 1) (23 * 60) = false := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [landesAuszaehlbar] <;> omega

/-- § 96 Abs 2 Satz 2, 3 und 5: Die Landeswahlbehörde prüft § 60 Abs 3 Z 1 bis 5 und 6 bis 9, wie die
    Bezirkswahlbehörde.
    @key 10001199/p96/abs2/satz2
    @key 10001199/p96/abs2/satz3
    @key 10001199/p96/abs2/satz5 -/
def landesPruefung (ziffer : Nat) : Bool := geprueft .bezirk ziffer

theorem landes_wie_bezirk : landesPruefung 5 = true ∧ landesPruefung 9 = true ∧ landesPruefung 10 = false := by decide

/-- § 96 Abs 4 Z 1 bis 5: Summen wie in § 84 Abs 5; dazu die ungültigen und nicht zuordenbaren Stimmen aus Kuverts ohne
    amtlichen Stimmzettel.
    @key 10001199/p96/abs4/satz1
    @key 10001199/p96/abs4/z1
    @key 10001199/p96/abs4/z2
    @key 10001199/p96/abs4/z3
    @key 10001199/p96/abs4/z4
    @key 10001199/p96/abs4/z5 -/
def landesSummen (ungueltig ohneAmtlichenStimmzettel : Nat) (parteien : List Nat) : Summen × Nat :=
  (summen ungueltig parteien, ohneAmtlichenStimmzettel)

theorem landessummen_faelle : (landesSummen 3 2 [10, 5]).1 = ⟨18, 3, 15⟩ ∧ (landesSummen 3 2 [10, 5]).2 = 2 := by decide

/-- § 105 Abs 1: Die Landeswahlbehörde verlautbart Ergebnisse, gewählte und nicht gewählte Bewerber und die nicht
    zugewiesenen Mandate, an der Amtstafel und im Internet mit dem Zeitpunkt des Anschlags.
    @key 10001199/p105/abs1/satz1
    @key 10001199/p105/abs1/satz2
    @key 10001199/p105/abs1/satz3 -/
def verlautbarungVollstaendig (amtstafel internet zeitpunktAngegeben : Bool) : Bool :=
  amtstafel && internet && zeitpunktAngegeben

theorem verlautbarung_faelle :
    verlautbarungVollstaendig true true true = true ∧ verlautbarungVollstaendig true false true = false ∧
    verlautbarungVollstaendig true true false = false ∧ vorlaeufigZaehlt true true = false ∧ vorlaeufigZaehlt false true = true := by
  decide

/-- § 113: Den Wahlschein, der zum Eintritt in den Nationalrat berechtigt, erhält jeder gewählte oder nach § 111
    berufene Abgeordnete.
    @key 10001199/p113 -/
def wahlschein (gewaehlt berufenNach111 : Bool) : Option Bool := if gewaehlt || berufenNach111 then some true else none

theorem wahlschein_faelle :
    wahlschein true false = some true ∧ wahlschein false true = some true ∧ wahlschein false false = none := by decide

theorem nrwo_vierter_tag_danach (w : Nat) : landesAuszaehlbar w (w + 5) 0 = true := by
  simp [landesAuszaehlbar]

end AustrianLawLean.NRWO.Ermittlung
