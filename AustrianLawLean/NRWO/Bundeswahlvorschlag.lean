/-!
# Nationalratswahl: Bundeswahlvorschlag, Doppelwahl und Einspruch (§§ 106, 109 und 110 NRWO 1992)

Fassung: RIS, geltende Fassungen am 28. Dezember 2026 (Gesetzesnummer `10001199`): § 106 (`NOR40250867`), § 109
(`NOR12014006`), § 110 (`NOR40177093`). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Wer am
dritten Ermittlungsverfahren teilnimmt (§ 106 Abs 1), rechnet `NRWO.DrittesVerfahren`.

§ 106 Abs 2 NRWO 1992: „Der Bundeswahlvorschlag ist spätestens am achtundvierzigsten Tag vor dem Wahltag bei der
Bundeswahlbehörde einzubringen; er muss dieselbe Parteibezeichnung aufweisen, wie sämtliche ihm im dritten
Ermittlungsverfahren zuzurechnenden Landeswahlvorschläge und muss von wenigstens einem Zustellungsbevollmächtigten eines
zuzurechnenden Landeswahlvorschlags mitunterschrieben sein.“

§ 106 Abs 4 NRWO 1992, Satz 2: „Es darf höchstens die dreifache Anzahl an Bewerbern angeführt werden, wie auf den
Landeswahlvorschlägen der jeweiligen Partei insgesamt aufscheint.“

§ 109 NRWO 1992: „Ist ein Bewerber auf mehreren Wahlvorschlägen (Landeswahlvorschläge, Bundeswahlvorschlag) gewählt, so
hat er sich binnen 48 Stunden nach der letzten Verlautbarung des Wahlergebnisses (§§ 105 Abs. 1 und 108 Abs. 4), aus der
sich seine Doppelwahl ergibt, bei der Bundeswahlbehörde schriftlich zu erklären, für welchen Wahlvorschlag er sich
entscheidet.“

§ 110 Abs 1 NRWO 1992: „Dem zustellungsbevollmächtigten Vertreter einer Partei steht es frei, gegen die ziffernmäßigen
Ermittlungen einer Landeswahlbehörde innerhalb von drei Tagen nach der gemäß § 105 Abs. 1 erfolgten Verlautbarung, gegen
die ziffernmäßigen Ermittlungen der Bundeswahlbehörde innerhalb von drei Tagen nach der gemäß § 108 Abs. 6 erfolgten
Verlautbarung bei der Bundeswahlbehörde schriftlich Einspruch zu erheben.“

## Geltungsbeginn

Gerechnet sind die oben genannten geltenden Fassungen; frühere Fassungen sind nicht verglichen.

## Lesarten

* Die Fristen sind Tageszahlen ohne Verschiebung an freien Tagen (§ 123 Abs 1). Die 48 Stunden werden in Stunden gerechnet.

## Rechtsprechung

Nicht abgefragt.

## Befunde

* Ein fehlender Grund eines Einspruchs führt nur dazu, dass er ohne Prüfung abgewiesen werden ‚kann‘ (`einspruch_ohne_begruendung`).

## Nicht modelliert

* @nicht-modelliert 10001199/p106/abs3/satz1: Einleitungssatz; die Z 1 bis 3 sind Inhaltsangaben.
* @nicht-modelliert 10001199/p106/abs3/z1: Parteibezeichnung im Vorschlag.
* @nicht-modelliert 10001199/p106/abs3/z2: Die Bundesparteiliste.
* @nicht-modelliert 10001199/p106/abs3/z3: Angaben zum Vertreter.
* @nicht-modelliert 10001199/p106/abs4/satz1: Angaben zu den Bewerbern.
* @nicht-modelliert 10001199/p106/abs4/satz3: Bewerber der Landeswahlvorschläge dürfen aufgenommen werden (keine Grenze).
* @nicht-modelliert 10001199/p106/abs4/satz4: Zusatzangabe über die Parteilisten.
* @nicht-modelliert 10001199/p106/abs5/satz1: Prüfpflicht der Behörde.
* @nicht-modelliert 10001199/p106/abs5/satz2: Sinngemäße Anwendung des § 42 Abs 1 auf das Vorgehen des Wahlleiters.
* @nicht-modelliert 10001199/p106/abs5/satz4: Datenerfassung und Strafregisterauskunft.
* @nicht-modelliert 10001199/p106/abs6/satz2: Elektronische Kenntnisgabe an die Landeswahlbehörden.
* @nicht-modelliert 10001199/p106/abs6/satz3: Akademische Grade.
* @nicht-modelliert 10001199/p109/t1/satz3: Verständigung der Wahlbehörden.
* @nicht-modelliert 10001199/p110/abs3/satz1: Die Bundeswahlbehörde prüft; die Folgen rechnet `entscheidung`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 106, 109, 110 NRWO 1992: Bundeswahlvorschlag und Einspruch | `bundeswahlvorschlag_grenzen`, `einspruch_ohne_begruendung`

namespace AustrianLawLean.NRWO.Bundeswahlvorschlag

/-- § 106 Abs 2: rechtzeitig, mit derselben Parteibezeichnung wie alle zuzurechnenden Landeswahlvorschläge und von
    wenigstens einem Zustellungsbevollmächtigten eines solchen mitunterschrieben.
    @key 10001199/p106/abs2 -/
def eingebracht (wahltag tag : Nat) (gleicheBezeichnung mitunterschrieben : Bool) : Bool :=
  decide (tag + 48 ≤ wahltag) && gleicheBezeichnung && mitunterschrieben

/-- § 106 Abs 5 Satz 3: Vorschläge, die Abs 2 und 3 nicht entsprechen, gelten als nicht eingebracht.
    @key 10001199/p106/abs5/satz3 -/
def giltAlsEingebracht (wahltag tag : Nat) (gleicheBezeichnung mitunterschrieben inhaltVollstaendig : Bool) : Bool :=
  eingebracht wahltag tag gleicheBezeichnung mitunterschrieben && inhaltVollstaendig

/-- § 106 Abs 4 Satz 2: höchstens das Dreifache der Bewerber aller Landeswahlvorschläge der Partei.
    @key 10001199/p106/abs4/satz2 -/
def bewerberzahlZulaessig (aufLandeswahlvorschlaegen aufBundesliste : Nat) : Bool :=
  decide (aufBundesliste ≤ 3 * aufLandeswahlvorschlaegen)

/-- § 106 Abs 4 Satz 5 und 6: ein Bewerber, der auf keinem Landeswahlvorschlag steht, braucht seine schriftliche
    Zustimmung; ohne sie oder ohne Wählbarkeit wird er gestrichen.
    @key 10001199/p106/abs4/satz5
    @key 10001199/p106/abs4/satz6 -/
def streichen (waehlbar aufLandeswahlvorschlag zustimmung : Bool) : Bool :=
  !waehlbar || (!aufLandeswahlvorschlag && !zustimmung)

/-- § 106 Abs 4 Satz 7: Steht der Name auf dem Landeswahlvorschlag einer anderen Partei, wird er gestrichen.
    @key 10001199/p106/abs4/satz7 -/
def streichenFremdeListe (aufLandeswahlvorschlagAndererPartei : Bool) : Bool := aufLandeswahlvorschlagAndererPartei

/-- § 106 Abs 4 Satz 8 und 9: Steht jemand, der auf keinem Landeswahlvorschlag aufscheint, auf mehreren
    Bundeswahlvorschlägen, bleibt er auf dem gewählten (`erklaert`), sonst auf dem zuerst eingelangten. `eingelangt`:
    Eingangszeiten; `none`, wenn keine Vorschläge oder gleich früh.
    @key 10001199/p106/abs4/satz8
    @key 10001199/p106/abs4/satz9 -/
def verbleibt (erklaert : Option Nat) (eingelangt : List Nat) : Option Nat :=
  match erklaert with
  | some i => some i
  | none => match eingelangt.min? with
    | none => none
    | some m => if eingelangt.count m = 1 then some (eingelangt.idxOf m) else none

/-- § 106 Abs 6 Satz 1: Spätestens am 44. Tag vor dem Wahltag abzuschließen und zu verlautbaren.
    @key 10001199/p106/abs6/satz1 -/
def verlautbarungRechtzeitig (wahltag tag : Nat) : Bool := decide (tag + 44 ≤ wahltag)

/-- § 106 Abs 7: Aufstellungen an die Wahlkartenbehörden spätestens am 30. Tag, Großbuchstaben mindestens 2,8 mm
    (in Zehntelmillimetern).
    @key 10001199/p106/abs7/satz1
    @key 10001199/p106/abs7/satz2 -/
def aufstellungZulaessig (wahltag tag schriftZehntelmm : Nat) : Bool :=
  decide (tag + 30 ≤ wahltag) && decide (28 ≤ schriftZehntelmm)

/-- § 106 Abs 8: Der Vertreter darf jederzeit ersetzt werden; unterschreibt der letzte Vertreter nicht, braucht es mehr
    als die Hälfte der Bewerber.
    @key 10001199/p106/abs8/satz1
    @key 10001199/p106/abs8/satz2
    @key 10001199/p106/abs8/satz3 -/
def vertreterErsetzt (letzterUnterschreibt : Bool) (bewerber unterschriften : Nat) : Bool :=
  letzterUnterschreibt || decide (bewerber < 2 * unterschriften)

/-- § 109 Satz 1 und 2: Erklärt sich der Doppeltgewählte binnen 48 Stunden, gilt seine Wahl; sonst entscheidet die
    Bundeswahlbehörde (`none`). Stunden ab der letzten Verlautbarung.
    @key 10001199/p109/t1/satz1
    @key 10001199/p109/t1/satz2 -/
def doppelwahl (verlautbart : Nat) (erklaerung : Option (Nat × Nat)) : Option Nat :=
  match erklaerung with
  | some (stunde, wahlvorschlag) => if stunde ≤ verlautbart + 48 then some wahlvorschlag else none
  | none => none

/-- § 110 Abs 1: Einspruch binnen drei Tagen nach der Verlautbarung, schriftlich, durch den zustellungsbevollmächtigten
    Vertreter.
    @key 10001199/p110/abs1 -/
def einspruchRechtzeitig (verlautbart tag : Nat) (schriftlich vertreter : Bool) : Bool :=
  decide (tag ≤ verlautbart + 3) && schriftlich && vertreter

/-- Was die Bundeswahlbehörde mit einem Einspruch tut. -/
inductive Folge where
  /-- Ohne Begründung: Abweisung ohne Überprüfung zulässig. -/
  | abweisbarOhnePruefung
  | richtigstellen
  | abweisen
  deriving DecidableEq, Repr

/-- § 110 Abs 2 bis 4.
    @key 10001199/p110/abs2/satz1
    @key 10001199/p110/abs2/satz2
    @key 10001199/p110/abs3/satz2
    @key 10001199/p110/abs4 -/
def entscheidung (begruendet unrichtig : Bool) : Folge :=
  if !begruendet then .abweisbarOhnePruefung else if unrichtig then .richtigstellen else .abweisen

/-- Die Fristen am 48., 44. und 30. Tag, die Dreifachgrenze und die Schrift, jeweils beidseits. -/
theorem bundeswahlvorschlag_grenzen :
    eingebracht 100 52 true true = true ∧ eingebracht 100 53 true true = false ∧ eingebracht 100 52 false true = false ∧
    eingebracht 100 52 true false = false ∧ giltAlsEingebracht 100 52 true true false = false ∧
    bewerberzahlZulaessig 10 30 = true ∧ bewerberzahlZulaessig 10 31 = false ∧
    streichen true false false = true ∧ streichen true true false = false ∧ streichen false true true = true ∧
    streichenFremdeListe true = true ∧ verbleibt none [30, 10] = some 1 ∧ verbleibt (some 0) [30, 10] = some 0 ∧
    verbleibt none [10, 10] = none ∧
    verlautbarungRechtzeitig 100 56 = true ∧ verlautbarungRechtzeitig 100 57 = false ∧
    aufstellungZulaessig 100 70 28 = true ∧ aufstellungZulaessig 100 71 28 = false ∧ aufstellungZulaessig 100 70 27 = false ∧
    vertreterErsetzt false 10 5 = false ∧ vertreterErsetzt false 10 6 = true ∧ vertreterErsetzt true 10 0 = true := by decide

/-- Doppelwahl und Einspruch an den Fristgrenzen; ohne Begründung genügt das bloße Kann. -/
theorem einspruch_ohne_begruendung :
    doppelwahl 100 (some (148, 1)) = some 1 ∧ doppelwahl 100 (some (149, 1)) = none ∧ doppelwahl 100 none = none ∧
    einspruchRechtzeitig 10 13 true true = true ∧ einspruchRechtzeitig 10 14 true true = false ∧
    einspruchRechtzeitig 10 13 false true = false ∧ einspruchRechtzeitig 10 13 true false = false ∧
    entscheidung false true = .abweisbarOhnePruefung ∧ entscheidung true true = .richtigstellen ∧
    entscheidung true false = .abweisen := by decide

/-- § 106 Abs 5 Satz 3: Als eingebracht gilt nur, was rechtzeitig, mit gleicher Bezeichnung, mitunterschrieben und vollständig ist. -/
theorem gilt_als_eingebracht_faelle :
    giltAlsEingebracht 100 52 true true true = true ∧ giltAlsEingebracht 100 52 false true true = false ∧
    giltAlsEingebracht 100 52 true false true = false ∧ giltAlsEingebracht 100 53 true true true = false := by decide

end AustrianLawLean.NRWO.Bundeswahlvorschlag
