import AustrianLawLean.StmkGPVG.Wahl

/-!
# Steiermärkisches Gemeinde-Personalvertretungsgesetz 1994: Dienststellenversammlung und Personalvertretungsumlage

@nicht-modelliert p8/abs6: stimmberechtigt ist, wer am Tag der Versammlung Bediensteter der Dienststelle ist; die Zahl ist Eingabe
@nicht-modelliert p8/abs7/satz4: Protokoll
@nicht-modelliert p8/abs8/satz2: Hinweis in der Einberufung
@nicht-modelliert p7/abs1: wer die Versammlung bildet (Dienststellen, Teile von Dienststellen); die Zahl der Stimmberechtigten ist Eingabe
@nicht-modelliert p7/abs2: Wirkungsbereich
@nicht-modelliert p7/abs3: Aufgabenkatalog; unterschieden wird nur die Enthebung (Z 3) in `enthebungBeschlossen`
@nicht-modelliert p7/abs4: Aufgaben der Personalvertreterversammlung
@nicht-modelliert p8/abs1/satz3-6: Durchführung ohne Störung des Dienstbetriebes, Verständigung des Bürgermeisters, Einvernehmen
@nicht-modelliert p8/abs2: Form der Kundmachung
@nicht-modelliert p8/abs4: Einberufung durch den ältesten Bediensteten
@nicht-modelliert p8/abs5: Vorsitz
@nicht-modelliert p45/abs1/satz1: Recht, Einrichtungen zu errichten
@nicht-modelliert p45/abs2: Einbehalt und Abfuhr durch den Dienstgeber
Dass die Versammlung mindestens einmal jährlich einzuberufen ist (§ 8 Abs 1), ist nicht geprüft.

Keine Rechtsauskunft. Siehe README.

Fassung: § 7 (`LST40007177`, seit 18. 6. 1994), § 8 (`LST40007178`, seit 18. 6. 1994), § 45 (`LST40007215`, seit 18. 6. 1994), RIS,
Gesetzesnummer `20000442`, abgefragt am 31. Dezember 2026. CC BY 4.0. Die drei Paragraphen haben im Index keine frühere Fassung.

## Geltungsbeginn

Die §§ 7, 8 und 45 stehen seit 18. Juni 1994 unverändert im Index. Das Modul rechnet Kalendertage erst ab dem 1. Jänner 2000; frühere Ereignisse beantwortet es mit `offen`.

**Frühjahr 2020:** Die Fristen der §§ 8 und 45 sind Fristen der Organe der Personalvertretung, kein Verfahren vor einer Behörde oder einem
Gericht; eine Fristenunterbrechung 2020 (COVID-19-VwBG) wendet das Modell nicht an (Lesart).

## Zitate

* **§ 8 Abs 1:** „Die Dienststellenversammlung ist vom Vorsitzenden des Dienststellenausschusses (dem Dienststellenpersonalvertreter) im Bedarfsfalle, mindestens aber einmal jährlich, spätestens zwei Wochen vor der Sitzung unter Bekanntgabe der Beratungs- bzw. Beschlußgegenstände einzuberufen.“
  „Bei besonderer Dringlichkeit ist eine sofortige Einberufung zulässig.“
* **§ 8 Abs 3:** „wenn mindestens ein Drittel der stimmberechtigten Bediensteten oder der Mitglieder des Dienststellenausschusses die Einberufung unter Bekanntgabe eines Grundes verlangt.“
* **§ 8 Abs 7:** „Zur Beschlußfassung in der Dienststellenversammlung ist mindestens die Anwesenheit eines Drittels der Stimmberechtigten erforderlich.“
  „Im Falle des § 7 Abs.3 Z.3 bedarf der Beschluß der Zweidrittelmehrheit der abgegebenen Stimmen, mindestens jedoch der Hälfte der Stimmen der stimmberechtigten Bediensteten.“
* **§ 8 Abs 8:** „so wird sie eine halbe Stunde später ohne Rücksicht auf die Zahl der anwesenden Bediensteten beschlußfähig.“
  „so ist innerhalb einer Woche neuerlich eine Dienststellenversammlung mit diesem Tagesordnungspunkt einzuberufen; in diesem Fall ist dann die Dienststellenversammlung jedenfalls beschlußfähig“
* **§ 45 Abs 1:** „Sie beträgt monatlich 0,2 Prozent des jeweiligen Monatsgehaltes.“ „auf 0,5 Prozent angehoben werden. Hiezu bedarf es der Anwesenheit von drei Viertel der stimmberechtigten Mitglieder und der einfachen Mehrheit der abgegebenen Stimmen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Die Lesarten

* **Anhebung der Umlage und halbe Stunde (§ 45 Abs 1, § 8 Abs 8):** Für die Anhebung verlangt § 45 die Anwesenheit von drei Vierteln.
  Ob die allgemeine Beschlussfähigkeit „eine halbe Stunde später“ diese Sonderregel verdrängt, sagt der Text nicht ausdrücklich; unter drei
  Vierteln antwortet das Modell später `offen`, zum Beginn `nein`.
* **Zweite Versammlung zur Enthebung:** Sie ist „jedenfalls beschlußfähig“; die Mehrheit des § 8 Abs 7 (mindestens die Hälfte der Stimmen
  aller Stimmberechtigten) bleibt. Der „erste und zweite Satz gelten sinngemäß“ wird nicht anders ausgelegt.
* **Gleichlautende Beschlüsse:** Bestehen mehrere Dienststellenversammlungen, verlangt § 45 gleichlautende Beschlüsse; `anhebungBeschlossen`
  prüft eine Versammlung.

## Rechtsprechung

Die Suche beim VwGH nach ‚GdPVG Stmk 1994‘ (31. Dezember 2026) ergab fünf Rechtssätze; keiner betrifft die §§ 7, 8 oder 45.

## Nicht modelliert

* Zuständigkeit der Personalvertreterversammlung in Gemeinden mit über 2 000 Bediensteten für die Anhebung der Umlage (§ 45 Abs 1 letzter Satz)
  ist nur Text; die Anwesenheit dort richtet sich nach § 45, das Modell prüft die Dienststellenversammlung.
* Das Protokoll (§ 8 Abs 7) und der Hinweis in der Einberufung (§ 8 Abs 8 Satz 2).
-/

-- Modultabelle: §§ 8, 45 Gemeinde-Personalvertretungsgesetz 1994, Steiermark (Einberufung und Beschlüsse der Dienststellenversammlung, Umlage) | `stmkgpvg_enthebung_haelfte`, `stmkgpvg_umlage_beispiel`

namespace AustrianLawLean.StmkGPVG.Versammlung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.StmkGPVG.Wahl

/-- Ab diesem Tag rechnet das Modul Kalendertage (`Datum.toTag`; das Gesetz steht seit 1994 im Index). -/
def inkraft : Datum := ⟨2000, 1, 1⟩

/-- § 8 Abs 1: Einberufung spätestens zwei Wochen vor der Sitzung, bei besonderer Dringlichkeit sofort. Ein Einberufen nach dem Sitzungstag
    ist nie rechtzeitig. `dringlich` ist die Wertung ‚besondere Dringlichkeit‘; Fristende an einem Sonn- oder Feiertag wie in
    `Wahl.spaetestensVor`. Sitzungen vor dem 1. Jänner 2000: `offen`.
    @key p8/abs1/satz1 @key p8/abs1/satz2 -/
def einberufungRechtzeitig (sitzung einberufung : Datum) (dringlich : Wertung) : Wertung :=
  if Datum.lt sitzung inkraft then .offen
  else if Datum.lt sitzung einberufung then .nein
  else Wertung.oder dringlich (spaetestensVor sitzung einberufung 14)

/-- Ein Bruchteil `von` an `gesamt` erreicht: `v` sind mindestens `z/n`. `none`, wenn die Zahlen unmöglich sind. -/
def anteilErreicht (z n v gesamt : Nat) : Option Bool :=
  if gesamt = 0 ∨ gesamt < v then none else some (decide (z * gesamt ≤ n * v))

/-- § 8 Abs 3: Verlangt ein Drittel der stimmberechtigten Bediensteten (oder der Mitglieder des Dienststellenausschusses) die Einberufung
    unter Bekanntgabe eines Grundes, muss einberufen werden. `verlangende` und `gesamt` zählen die jeweilige Gruppe. Ohne Grund entsteht die
    Pflicht nicht. @key p8/abs3 -/
def verlangenGenuegt (verlangende gesamt : Nat) (grund : Wertung) : Option Wertung :=
  (anteilErreicht 1 3 verlangende gesamt).map fun genug => Wertung.und (Wertung.ofBool genug) grund

/-- § 8 Abs 3: „binnen drei Wochen“ einzuberufen (Lesart: die Einberufung, nicht die Sitzung). Fällt das Ende auf einen freien Tag, ist
    die Verschiebung offen. @key p8/abs3 -/
def einberufungNachVerlangen (verlangen einberufung : Datum) : Wertung :=
  if Datum.lt verlangen inkraft ∨ Datum.lt einberufung verlangen = true then .offen
  else rechtzeitigMitOderOhneVerschiebung (verlangen.plusTage 21) einberufung

/-- § 8 Abs 8 Satz 3: Ist eine Versammlung zur Enthebung nicht beschlussfähig, ist „innerhalb einer Woche neuerlich“ eine Versammlung
    einzuberufen (Lesart: die Einberufung, nicht die Sitzung). Eine Einberufung vor der Versammlung ist unmöglich (`offen`).
    @key p8/abs8/satz3 -/
def neuerlicheEinberufungRechtzeitig (versammlung einberufung : Datum) : Wertung :=
  if Datum.lt versammlung inkraft ∨ Datum.lt einberufung versammlung = true then .offen
  else rechtzeitigMitOderOhneVerschiebung (versammlung.plusTage 7) einberufung

/-- Zu welchem Zeitpunkt die Versammlung beschließt: zum festgesetzten Beginn, eine halbe Stunde später, oder in der nach § 8 Abs 8 Satz 3
    neu einberufenen Versammlung zur Enthebung. -/
inductive Zeitpunkt where
  /-- Zum festgesetzten Beginn. -/
  | zumBeginn
  /-- Eine halbe Stunde nach dem festgesetzten Beginn. -/
  | halbeStundeSpaeter
  /-- Die neuerlich einberufene Versammlung zur Enthebung. -/
  | neuerlich
  deriving DecidableEq, Repr

/-- § 8 Abs 7 und 8: Beschlussfähigkeit für gewöhnliche Beschlüsse (nicht Enthebung). Ein Drittel zum Beginn; eine halbe Stunde später ohne
    Rücksicht auf die Zahl. Die Zeitpunktform `neuerlich` gibt es nur für die Enthebung (`none`).
    @key p8/abs7/satz1 @key p8/abs8/satz1 -/
def beschlussfaehig (anwesend gesamt : Nat) : Zeitpunkt → Option Bool
  | .zumBeginn => anteilErreicht 1 3 anwesend gesamt
  | .halbeStundeSpaeter => if gesamt = 0 ∨ gesamt < anwesend then none else some true
  | .neuerlich => none

/-- § 8 Abs 7 Satz 2: einfache Mehrheit der abgegebenen Stimmen. `none`, wenn mehr Ja-Stimmen als abgegebene Stimmen. @key p8/abs7/satz2 -/
def einfacheMehrheit (ja abgegeben : Nat) : Option Bool :=
  if abgegeben < ja then none else some (decide (abgegeben < 2 * ja))

/-- § 8 Abs 7 und 8: Beschluss der Enthebung. Beschlussfähig: zum Beginn mit einem Drittel; eine halbe Stunde später **nicht**
    (dafür ist neu einzuberufen); in der neuerlich einberufenen Versammlung jedenfalls. Mehrheit: zwei Drittel der abgegebenen Stimmen und
    mindestens die Hälfte der Stimmen aller Stimmberechtigten. `none` bei unmöglichen Zahlen.
    @key p8/abs7/satz3 @key p8/abs8/satz3 -/
def enthebungBeschlossen (ja abgegeben anwesend gesamt : Nat) (zeitpunkt : Zeitpunkt) : Option Bool :=
  if gesamt = 0 ∨ gesamt < anwesend ∨ anwesend < abgegeben ∨ abgegeben < ja then none
  else
    let faehig := match zeitpunkt with
      | .neuerlich => true
      | _ => decide (gesamt ≤ 3 * anwesend)
    some (faehig && decide (2 * abgegeben ≤ 3 * ja) && decide (gesamt ≤ 2 * ja))

/-- § 45 Abs 1: die monatliche Umlage in Cent, 0,2 Prozent des Monatsgehalts, nach Anhebung 0,5 Prozent. Geht der Anteil nicht in ganzen Cent
    auf, ist der Betrag `none` (keine Rundungsregel). @key p45/abs1/satz2-4 -/
def umlageCent (gehaltCent : Nat) (angehoben : Bool) : Option Nat :=
  let teiler := if angehoben then 200 else 500
  if gehaltCent % teiler = 0 then some (gehaltCent / teiler) else none

/-- § 45 Abs 1: Beschluss der Anhebung in einer Dienststellenversammlung: Anwesenheit von drei Vierteln der stimmberechtigten Mitglieder und
    einfache Mehrheit der abgegebenen Stimmen. Unter drei Vierteln eine halbe Stunde später `offen` (Lesart, siehe Kopf). Mehrere
    Versammlungen brauchen gleichlautende Beschlüsse. In Gemeinden mit über 2 000 Bediensteten hat dieses Recht die
    Personalvertreterversammlung (`none`: nicht gerechnet); den Zeitpunkt `neuerlich` gibt es nur für die Enthebung (`none`). @key p45/abs1/satz5 @key p45/abs1/satz6 -/
def anhebungBeschlossen (bedienstete ja abgegeben anwesend gesamt : Nat) (zeitpunkt : Zeitpunkt) : Option Wertung :=
  if 2000 < bedienstete ∨ zeitpunkt = .neuerlich ∨ gesamt = 0 ∨ gesamt < anwesend ∨ anwesend < abgegeben ∨ abgegeben < ja then none
  else if abgegeben < 2 * ja then
    if 3 * gesamt ≤ 4 * anwesend then some .ja
    else match zeitpunkt with
      | .zumBeginn => some .nein
      | _ => some .offen
  else some .nein

/-- **Eine Enthebung braucht immer die Hälfte aller Stimmberechtigten**, auch in der neuerlich einberufenen, „jedenfalls“ beschlussfähigen
    Versammlung. -/
theorem stmkgpvg_enthebung_haelfte (ja abgegeben anwesend gesamt : Nat) (z : Zeitpunkt)
    (h : enthebungBeschlossen ja abgegeben anwesend gesamt z = some true) : gesamt ≤ 2 * ja ∧ gesamt ≤ 2 * anwesend := by
  unfold enthebungBeschlossen at h
  split at h
  · exact absurd h (by simp)
  · rename_i hm
    simp only [Option.some.injEq, Bool.and_eq_true, decide_eq_true_eq] at h
    exact ⟨h.2, by omega⟩

/-- Die Schwellen: 100 Stimmberechtigte; 50 Ja von 75 abgegebenen reichen (zwei Drittel und die Hälfte), 49 nicht; 33 Anwesende sind zum
    Beginn zu wenig, 34 genügen; eine halbe Stunde später ist zur Enthebung nichts gewonnen, neuerlich einberufen schon. -/
theorem stmkgpvg_enthebung_beispiele :
    enthebungBeschlossen 50 75 80 100 .zumBeginn = some true ∧ enthebungBeschlossen 49 60 80 100 .zumBeginn = some false ∧
    enthebungBeschlossen 50 76 80 100 .zumBeginn = some false ∧ enthebungBeschlossen 50 75 80 100 .halbeStundeSpaeter = some true ∧
    enthebungBeschlossen 20 30 33 100 .halbeStundeSpaeter = some false ∧ enthebungBeschlossen 101 101 100 100 .neuerlich = none := by
  decide

/-- Beschlussfähigkeit: 34 von 100 zum Beginn, 33 nicht; eine halbe Stunde später genügt einer. -/
theorem stmkgpvg_beschlussfaehig_drittel :
    beschlussfaehig 34 100 .zumBeginn = some true ∧ beschlussfaehig 33 100 .zumBeginn = some false ∧
    beschlussfaehig 1 100 .halbeStundeSpaeter = some true ∧ beschlussfaehig 101 100 .zumBeginn = none ∧
    einfacheMehrheit 6 10 = some true ∧ einfacheMehrheit 5 10 = some false := by
  decide

/-- Umlage von 3 000 € Monatsgehalt: 6 € bzw. 15 €; bei 3 000,01 € geht sie nicht in Cent auf. -/
theorem stmkgpvg_umlage_beispiel :
    umlageCent 300000 false = some 600 ∧ umlageCent 300000 true = some 1500 ∧ umlageCent 300001 false = none := by
  decide

/-- Anhebung: 75 von 100 Anwesende und Mehrheit: beschlossen; 74: zum Beginn `nein`, später `offen`; Stimmengleichheit: `nein`. -/
theorem stmkgpvg_anhebung_grenzen :
    anhebungBeschlossen 300 40 70 75 100 .zumBeginn = some .ja ∧ anhebungBeschlossen 300 40 70 74 100 .zumBeginn = some .nein ∧
    anhebungBeschlossen 300 40 70 74 100 .halbeStundeSpaeter = some .offen ∧
    anhebungBeschlossen 300 35 70 90 100 .zumBeginn = some .nein ∧
    anhebungBeschlossen 2001 40 70 75 100 .zumBeginn = none := by
  decide

set_option maxRecDepth 100000 in
/-- Versammlung am Dienstag, 25. Mai 2027: Einberufung am 11. Mai rechtzeitig, am 12. Mai nicht; bei Dringlichkeit ja; nach der Sitzung nie.
    Verlangen am 1. März 2027: Einberufung bis 22. März; ein Drittel heißt bei 30 Personen 10. -/
theorem stmkgpvg_einberufung_fristen :
    einberufungRechtzeitig ⟨2027, 5, 25⟩ ⟨2027, 5, 11⟩ .nein = .ja ∧
    einberufungRechtzeitig ⟨2027, 5, 25⟩ ⟨2027, 5, 12⟩ .nein = .nein ∧
    einberufungRechtzeitig ⟨2027, 5, 25⟩ ⟨2027, 5, 24⟩ .ja = .ja ∧
    einberufungRechtzeitig ⟨2027, 5, 25⟩ ⟨2027, 5, 26⟩ .ja = .nein ∧
    einberufungNachVerlangen ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ = .ja ∧ einberufungNachVerlangen ⟨2027, 3, 1⟩ ⟨2027, 3, 23⟩ = .nein ∧
    verlangenGenuegt 10 30 .ja = some .ja ∧ verlangenGenuegt 9 30 .ja = some .nein ∧ verlangenGenuegt 10 30 .nein = some .nein ∧
    einberufungRechtzeitig ⟨1994, 6, 17⟩ ⟨1994, 5, 1⟩ .nein = .offen := by
  decide

set_option maxRecDepth 100000 in
/-- Neuerliche Einberufung nach der Versammlung am Dienstag, 25. Mai 2027: bis 1. Juni rechtzeitig, am 2. nicht; vorher `offen`. -/
theorem stmkgpvg_neuerliche_einberufung :
    neuerlicheEinberufungRechtzeitig ⟨2027, 5, 25⟩ ⟨2027, 6, 1⟩ = .ja ∧
    neuerlicheEinberufungRechtzeitig ⟨2027, 5, 25⟩ ⟨2027, 6, 2⟩ = .nein ∧
    neuerlicheEinberufungRechtzeitig ⟨2027, 5, 25⟩ ⟨2027, 5, 24⟩ = .offen ∧
    neuerlicheEinberufungRechtzeitig ⟨1999, 5, 25⟩ ⟨1999, 5, 26⟩ = .offen := by
  decide

set_option maxRecDepth 100000 in
/-- Ab dem 1. Jänner 2000 gerechnet; Handeln am selben Tag ist möglich. -/
theorem stmkgpvg_versammlung_fristraender :
    einberufungNachVerlangen ⟨1999, 12, 31⟩ ⟨2000, 1, 1⟩ = .offen ∧
    einberufungNachVerlangen ⟨2000, 1, 1⟩ ⟨2000, 1, 1⟩ = .ja ∧
    neuerlicheEinberufungRechtzeitig ⟨1999, 12, 31⟩ ⟨2000, 1, 1⟩ = .offen ∧
    neuerlicheEinberufungRechtzeitig ⟨2000, 1, 1⟩ ⟨2000, 1, 1⟩ = .ja := by
  decide +kernel

end AustrianLawLean.StmkGPVG.Versammlung
