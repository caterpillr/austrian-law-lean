import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.AerzteG.Facharztausbildung
import AustrianLawLean.AerzteG.Kammerzugehoerigkeit

/-!
# Ärztegesetz 1998: Welches Ausbildungsrecht gilt für wen (§§ 235, 248 Abs 4, 261)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 235 (`NOR40260714`), § 248 (`NOR40250647`), § 261 (`NOR40260723`).

Wer eine Ausbildung zum Arzt für Allgemeinmedizin, zum Facharzt oder in einem Additivfach begonnen hat, schließt sie je nach
dem Tag des Beginns nach altem oder neuem Recht ab. `anwendbaresRecht` ordnet zu; die neuere Übergangsregel der §§ 256, 257
und 260 steht in `Facharztausbildung` und wird von hier aufgerufen.

Zitate:
* **§ 235 Abs 3** (Auszug): „die bis längstens 31. Mai 2015 eine Ausbildung zum Arzt für Allgemeinmedizin, Facharzt oder in
  einem Additivfach begonnen haben und in die Ärzteliste eingetragen worden sind“ […] „Ausbildungsordnung 2006 sind
  bis längstens 30. Juni 2030 abzuschließen.“
* **§ 235 Abs 5** (Auszug): „kann erst ab 1. Juni 2015 begonnen werden.“
* **§ 235 Abs 7** (Auszug): „sieben Jahre nach Inkrafttreten des Abs. 5 im Umfang von zumindest neun Monaten“ […] „nach fünf
  weiteren Jahren im Umfang von zumindest zwölf Monaten“ […] „auf 45 Monate sowie nach weiteren fünf Jahren auf 48 Monate.“
* **§ 261 Abs 3** (Auszug): „gelten bis längstens 31. Mai 2029 als für die Ausbildung zur Fachärztin/zum Facharzt für
  Allgemeinmedizin und Familienmedizin anerkannte Ausbildungsstätten“ […] „sofern bis längstens 31. Mai 2027 eine Anerkennung“
  […] „beantragt worden ist.“

## Rechtsprechung

RIS am 2. Jänner 2027 (Rechtssätze, Normsuche „ÄrzteG §N“ und „ÄrzteG 1998 §N“): Justiz, VwGH und VfGH zu §§ 235, 248 und
261 je kein Treffer.

## Spannungen

### Ab wann zählen die sieben Jahre des § 235 Abs 7

**Art:** Wortlaut. **Wortlaut:** § 235 Abs 7 zählt ab dem „Inkrafttreten des Abs. 5“ sieben und weitere fünf Jahre. Abs 5 trat
mit dem Gesetz am 1. Jänner 2015 in Kraft (Abs 1), erlaubt den Beginn der Ausbildung aber erst ab 1. Juni 2015. Das Gesetz sagt
auch nicht, ob der Tag den Beginn der Ausbildung oder den Zeitpunkt ihrer Absolvierung meint. **Modell:** Zwischen den beiden
Lesarten (1. Jänner und 1. Juni) ist das Ergebnis offen; der Tag ist Eingabe (`lehrpraxisMonate`, `gesamtMonate`).

## Annahmen

* § 235 Abs 3: Der „Beginn“ der Ausbildung und der Eintrag in die Ärzteliste sind Eingaben. Das Ende zum 30. Juni 2030 (ein
  Sonntag) wird nicht auf den nächsten Werktag verschoben: Es ist keine Frist für eine Eingabe bei einer Behörde.
* § 235 Abs 3 Satz 2 nennt Ausbildungen „gemäß § 8 Abs. 5 in Verbindung mit § 10 Abs. 12 und 11 Abs. 9“ der alten Fassung;
  worum es sich handelt, wird nicht ausgelegt, sie sind eine eigene Art der Eingabe.
* § 235 Abs 4 Satz 3 und 4: Die Meldung von Umstrukturierung und Standortverlegung steht bei den Übergangsregeln zur Novelle
  2014; ob sie auch für neu anerkannte Einrichtungen gilt, sagt die Stelle nicht ausdrücklich. Entschieden wird das nicht.
* § 261 Abs 3: Eine Anerkennung nach dem Recht ab 1. Juni 2026 selbst ist nicht Gegenstand.

## Nicht modelliert

* `@nicht-modelliert 10011138/p235/abs1: Inkrafttreten der Novelle BGBl. I Nr. 82/2014`
* `@nicht-modelliert 10011138/p235/abs6: Erlassung und Inkrafttreten von Verordnungen`
* `@nicht-modelliert 10011138/p235/abs8: Bericht des Gesundheitsministers an den Nationalrat, sieben Jahre nach Abs 5`
* `@nicht-modelliert 10011138/p235/abs9: Inkrafttreten und Außerkrafttreten einzelner Bestimmungen 2015`
* `@nicht-modelliert 10011138/p235/abs13: Bestandsklausel ohne eigene Voraussetzung: Die alte Bewilligung bleibt, wie sie war`
* `@nicht-modelliert 10011138/p235/abs14/satz2: Anmerkung des RIS zur Aufhebung des Abs 15`
* `@nicht-modelliert 10011138/p248/abs1: Überleitung der Ausbildungskommission in den Beirat nach § 6b, Organisation`
* `@nicht-modelliert 10011138/p248/abs2: Weitergeltung eines Handbuchs bis zu einer Verordnung`
* `@nicht-modelliert 10011138/p248/abs3: Erlassung und Inkrafttreten von Verordnungen`
* `@nicht-modelliert 10011138/p248/abs5: Zuständigkeit für 2022 anhängige Verfahren, erledigt`
* `@nicht-modelliert 10011138/p248/abs6: Einstellung 2022 anhängiger Verfahren nach § 13a Abs 1, erledigt`
* `@nicht-modelliert 10011138/p248/abs7: neues Verfahrensrecht für 2022 anhängige Verfahren, erledigt`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 235, 248 Abs 4, 261 ÄrzteG (altes oder neues Ausbildungsrecht, Lehrpraxis, Anerkennungen) | `aerzteg_altes_recht_bis_mai_2015`, `aerzteg_ao2006_bis_juni_2030`, `aerzteg_lehrpraxis_neun_zwoelf_monate`, `aerzteg_alte_einrichtung_bis_2029`

set_option autoImplicit false

namespace AustrianLawLean.AerzteG.UebergangAusbildung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Welches Recht (§ 235 Abs 3 und 5, §§ 256, 260) -/

/-- Die Art der Ausbildung. -/
inductive Ausbildung where
  /-- Zum Arzt für Allgemeinmedizin (ab 1. Juni 2026: Facharzt für Allgemeinmedizin und Familienmedizin). -/
  | allgemeinmedizin
  /-- Zum Facharzt eines anderen Sonderfaches. -/
  | facharzt
  /-- In einem Additivfach (alte Ausbildung). -/
  | additivfach
  /-- Ausbildung nach § 8 Abs 5 mit § 10 Abs 12 und § 11 Abs 9 in der Fassung BGBl. I Nr. 46/2014. -/
  | paragraph8Abs5Alt
  deriving DecidableEq, Repr

/-- Angaben zu einer begonnenen Ausbildung. -/
structure Beginn where
  /-- Art der Ausbildung. -/
  art : Ausbildung
  /-- Tag des Beginns. -/
  beginn : Datum
  /-- In die Ärzteliste eingetragen worden. -/
  eingetragen : Bool
  /-- Beginn mit der Basisausbildung nach § 6a. -/
  mitBasisausbildung : Bool
  deriving DecidableEq, Repr

/-- Welches Ausbildungsrecht gilt. -/
inductive Recht where
  /-- Fassung BGBl. I Nr. 46/2014 (§ 235 Abs 3). -/
  | fassung46aus2014
  /-- Wahl nach § 260: altes Recht (Fassung BGBl. I Nr. 17/2023) oder Übertritt. -/
  | paragraph260
  /-- Neue Ausbildung zum Facharzt für Allgemeinmedizin und Familienmedizin (§ 256). -/
  | neueAllgemeinmedizin
  /-- Keine besondere Übergangsregel dieser Bestimmungen: Es gilt das jeweils geltende Recht. -/
  | ohneSonderregel
  /-- Nicht bestimmt. -/
  | offen
  deriving DecidableEq, Repr

/-- @key 10011138/p235/abs3/satz1, 10011138/p235/abs3/satz2, 10011138/p235/abs5
    § 235 Abs 3 und 5 mit §§ 256 und 260: Welches Recht gilt für die begonnene Ausbildung? Beginn und Eintragung in die Ärzteliste müssen
    zusammen vorliegen. -/
def anwendbaresRecht (a : Beginn) : Recht :=
  if Datum.le a.beginn ⟨2015, 5, 31⟩ then
    (if a.eingetragen then .fassung46aus2014 else .offen)
  else match a.art with
    | .allgemeinmedizin =>
      if Basisausbildung.neueAllgemeinmedizinBeginnZulaessig a.beginn then
        (if a.mitBasisausbildung then .neueAllgemeinmedizin else .offen)
      else if a.eingetragen && a.mitBasisausbildung then .paragraph260 else .offen
    | .facharzt => .ohneSonderregel
    | .additivfach | .paragraph8Abs5Alt => .offen

/-- @key 10011138/p235/abs5
    § 235 Abs 5: Die Ausbildung nach BGBl. I Nr. 82/2014 (Basisausbildung, Allgemeinmedizin, Facharzt, Spezialisierung) kann
    erst ab 1. Juni 2015 begonnen werden. -/
def beginnNachNovelle2014Zulaessig (beginn : Datum) : Bool := Datum.le ⟨2015, 6, 1⟩ beginn

/-- @key 10011138/p235/abs3/satz3, 10011138/p235/abs3/satz1
    § 235 Abs 3 und § 260: Darf die begonnene Ausbildung so noch abgeschlossen werden? `ao2006`: sie läuft nach der
    Ausbildungsordnung 2006; `weg` und `abschluss` wie in `Facharztausbildung.darfAbschliessen` (bei einem Übertritt der Tag
    des Übertritts; vor dem 1. Juni 2026 ist noch keiner möglich, dann offen). Die Grenze des 30. Juni 2030 gilt nach dem
    Wortlaut für „sämtliche“ Ausbildungen nach der Ausbildungsordnung 2006. Den Übertritt sieht § 260 nur für Ausbildungen
    vor, die mit der Basisausbildung begonnen haben, nicht für solche nach § 235 Abs 3. Ohne passende Übergangsregel offen. -/
def darfNachAltemRechtAbschliessen (a : Beginn) (ao2006 : Bool) (weg : Facharztausbildung.Weg260) (abschluss : Datum) :
    Wertung :=
  if ao2006 && weg == .bisherigesRecht && Datum.lt ⟨2030, 6, 30⟩ abschluss then .nein
  else match anwendbaresRecht a with
    | .fassung46aus2014 => if weg == .bisherigesRecht then .ja else .offen
    | .paragraph260 =>
      if weg == .uebertritt && Datum.lt abschluss ⟨2026, 6, 1⟩ then .offen
      else .ofBool (Facharztausbildung.darfAbschliessen a.beginn a.eingetragen weg abschluss)
    | .neueAllgemeinmedizin | .ohneSonderregel | .offen => .offen

/-! ## Approbierte Ärzte, Lehrpraxis, Gesamtdauer (§ 235 Abs 2 und 7) -/

/-- @key 10011138/p235/abs2
    § 235 Abs 2: Ist ein Antrag auf Eintragung als approbierter Arzt noch zulässig? Ab 1. Jänner 2015 nicht mehr. -/
def antragApprobierterArztZulaessig (antrag : Datum) : Wertung :=
  if Datum.le ⟨2015, 1, 1⟩ antrag then .nein else .offen

/-- @key 10011138/p235/abs7/satz1, 10011138/p235/abs7/z1, 10011138/p235/abs7/z2, 10011138/p235/abs7/s1/satz1
    § 235 Abs 7: Mindestmonate des Fachgebiets Allgemeinmedizin in Lehrpraxen, Lehrgruppenpraxen oder Lehrambulatorien am
    maßgeblichen Tag. `none`: die Stelle bestimmt nichts oder die Lesarten gehen auseinander. -/
def lehrpraxisMonate (tag : Datum) : Option Nat :=
  if Datum.lt tag ⟨2022, 6, 1⟩ then none
  else if Datum.le tag ⟨2026, 12, 31⟩ then some 9
  else if Datum.lt tag ⟨2027, 6, 1⟩ then none
  else some 12

/-- @key 10011138/p235/abs7/s1/satz2
    § 235 Abs 7: Gesamtdauer der Ausbildung zum Arzt für Allgemeinmedizin in Monaten, `none` wie oben. -/
def gesamtMonate (tag : Datum) : Option Nat :=
  if Datum.lt tag ⟨2022, 6, 1⟩ then none
  else if Datum.le tag ⟨2026, 12, 31⟩ then some 45
  else if Datum.lt tag ⟨2027, 6, 1⟩ then none
  else some 48

/-- @key 10011138/p235/abs7/s1/satz3
    § 235 Abs 7: Kann ein Teil der über sechs Monate hinausgehenden Zeit auch in anderen Einrichtungen der medizinischen
    Erstversorgung absolviert werden? Das Ausmaß bestimmt die Verordnung. -/
def erstversorgungsAnteilMoeglich (tag : Datum) : Wertung :=
  if Datum.lt tag ⟨2022, 6, 1⟩ then .offen else .ja

/-! ## Alte Ausbildungseinrichtungen (§ 235 Abs 4, 11, 14) -/

/-- @key 10011138/p235/abs4/satz1, 10011138/p235/abs4/satz2
    § 235 Abs 4: Gilt die nach der Fassung BGBl. I Nr. 46/2014 anerkannte Einrichtung (samt Stellenzahl) für Personen nach
    Abs 3 auch nach dem 31. Mai 2015 weiter, und sind die alten Bestimmungen anzuwenden? -/
def alteEinrichtungGiltFuerAbs3 (anerkannt2014 : Bool) (a : Beginn) : Wertung :=
  if anerkannt2014 && anwendbaresRecht a == .fassung46aus2014 then .ja else .offen

/-- Änderungen, die § 235 Abs 4 nennt. -/
inductive Aenderung where
  /-- Umstrukturierung einer Ausbildungsstätte (Meldung durch den Träger). -/
  | umstrukturierung
  /-- Standortverlegung einer Lehrpraxis oder Lehrgruppenpraxis (Inhaber oder Gesellschafter). -/
  | standortverlegung
  /-- Eine andere Änderung. -/
  | andere
  deriving DecidableEq, Repr

/-- @key 10011138/p235/abs4/satz3, 10011138/p235/abs4/satz4
    § 235 Abs 4: Ist die Änderung der Österreichischen Ärztekammer unverzüglich schriftlich bekanntzugeben? -/
def aenderungBekanntzugeben : Aenderung → Wertung
  | .umstrukturierung | .standortverlegung => .ja
  | .andere => .offen

/-- @key 10011138/p235/abs4/satz3, 10011138/p235/abs4/satz4
    § 235 Abs 4: Die Anerkennung bleibt, sofern die Voraussetzungen weiter erfüllt sind. Fehlen sie, sagt die Stelle nicht,
    was mit der Anerkennung geschieht (§ 13a und die Rücknahmegründe sind nicht mitgemeint). -/
def anerkennungBleibt (a : Aenderung) (voraussetzungenErfuellt : Wertung) : Wertung :=
  if a == .andere || voraussetzungenErfuellt != .ja then .offen else .ja

/-- @key 10011138/p235/abs11
    § 235 Abs 11: Turnusärzte der alten Facharzt- oder Additivfachausbildung zählen bei den neu festgesetzten Stellen mit, sodass
    sich die Stellen nicht vermehren: Darf noch eine Stelle besetzt werden? -/
def weitereStelleBesetzbar (festgesetzt alte neu : Nat) : Bool := decide (alte + neu < festgesetzt)

/-- @key 10011138/p235/abs14/satz1
    § 235 Abs 14: Eine Bewilligung als Lehr- oder Lehrgruppenpraxis (§§ 12, 12a) gilt auch für Personen nach Abs 3. -/
def lehrpraxisAuchFuerAbs3 (bewilligt : Bool) (a : Beginn) : Wertung :=
  if bewilligt && anwendbaresRecht a == .fassung46aus2014 then .ja else .offen

/-- @key 10011138/p235/abs12
    § 235 Abs 12: Ist ein Verfahren nach der Fassung BGBl. I Nr. 46/2014 zu führen? Für Verfahren, die bis 31. Mai 2015 begonnen
    wurden. Für später begonnene sagt die Stelle nichts. -/
def verfahrenNachAltemRecht (beginn : Datum) : Wertung :=
  if Datum.le beginn ⟨2015, 5, 31⟩ then .ja else .offen

/-- @key 10011138/p235/abs10
    § 235 Abs 10: Wer nach § 35 Abs 3 mit Abs 8 in der alten Fassung eingetragen wurde, bleibt ordentlich kammerangehörig, sofern
    er den Beruf im Bereich der Kammer ausübt. Rechnet `Kammerzugehoerigkeit.ordentlich`. -/
def alteEintragungOrdentlich (uebtImBereich : Bool) : Bool :=
  Kammerzugehoerigkeit.ordentlich
    { Kammerzugehoerigkeit.muster with eingetragen4 := false, eingetragen35Alt := true, uebtImBereich := uebtImBereich }

/-! ## Unbefristete Anerkennungen (§ 248 Abs 4) -/

/-- Bescheide mit siebenjähriger Dauer, die § 248 Abs 4 nennt. -/
inductive Siebenjahresbescheid where
  /-- § 9 Abs 4 (Ausbildungsstätte Allgemeinmedizin). -/
  | par9Abs4
  /-- § 10 Abs 7 (Ausbildungsstätte Sonderfach). -/
  | par10Abs7
  /-- § 12 Abs 3 (Lehrpraxis). -/
  | par12Abs3
  /-- § 12a Abs 3 (Lehrgruppenpraxis). -/
  | par12aAbs3
  /-- § 13 Abs 3 (Lehrambulatorium). -/
  | par13Abs3
  /-- § 13a Abs 2 (nach dem Wortlaut des § 248 Abs 4). -/
  | par13aAbs2
  /-- § 12 Abs 4 der Verordnung über Spezialisierungen, erlassen bis 31. Dezember 2022. -/
  | spezV (erlassen : Datum)
  deriving DecidableEq, Repr

/-- @key 10011138/p248/abs4/satz1, 10011138/p248/abs4/satz2
    § 248 Abs 4: Gilt der Bescheid als unbefristet weiter? `letzterTag` ist der letzte Tag der sieben Jahre. § 248 gilt ab
    1. Jänner 2023 (§ 249 Abs 2). „Weiter“ gelten kann nur, was da noch galt; endete der Bescheid spätestens mit dem
    31. Dezember 2022, ist das Ergebnis offen. -/
def giltUnbefristetWeiter (b : Siebenjahresbescheid) (letzterTag : Datum) : Wertung :=
  let erlassen := match b with
    | .spezV e => Datum.le e ⟨2022, 12, 31⟩
    | _ => true
  if erlassen && Datum.lt ⟨2022, 12, 31⟩ letzterTag then .ja else .offen

/-! ## Alte Ausbildungseinrichtungen ab 1. Juni 2026 (§ 261) -/

/-- @key 10011138/p261/abs1/satz1, 10011138/p261/abs1/z1-4, 10011138/p261/abs1/s1
    § 261 Abs 1: Gilt die am 31. Mai 2026 für die Allgemeinmedizin anerkannte Stätte, Lehrpraxis, Lehrgruppenpraxis oder das
    Lehrambulatorium weiter? -/
def weiterFuerAllgemeinmedizin (anerkanntAllgemeinmedizin : Bool) (tag : Datum) : Wertung :=
  if anerkanntAllgemeinmedizin && Datum.lt ⟨2026, 5, 31⟩ tag then .ja else .offen

/-- @key 10011138/p261/abs2
    § 261 Abs 2: Ist für die Angelegenheit dieser Einrichtungen die Fassung BGBl. I Nr. 17/2023 anzuwenden? Ausgenommen § 13a. -/
def altesRechtFuerEinrichtung (angelegenheitNachPar13a : Bool) : Bool := !angelegenheitNachPar13a

/-- @key 10011138/p261/abs3
    § 261 Abs 3: Ist der Antrag auf Anerkennung nach §§ 9, 12, 12a oder 13 in der neuen Fassung rechtzeitig (bis 31. Mai 2027,
    ein Montag)? Diese Fassung gilt seit 1. Juni 2026 (§ 263 Abs 3); ein früherer Antrag ergibt offen. -/
def antragNeueAnerkennungRechtzeitig (antrag : Datum) : Wertung :=
  if Datum.lt antrag ⟨2026, 6, 1⟩ then .offen else .ofBool (Datum.le antrag ⟨2027, 5, 31⟩)

/-- @key 10011138/p261/abs3
    § 261 Abs 3: Gilt die alte Einrichtung als anerkannt für Allgemeinmedizin und Familienmedizin? Bis 31. Mai 2029, sofern der
    Antrag bis 31. Mai 2027 gestellt wurde. Ein Antrag, der am gefragten Tag noch nicht gestellt ist, zählt nicht: Ob die
    Einrichtung vorher schon als anerkannt gilt, sagt die Stelle nicht. Der 1. Juni 2026 folgt damit aus dem Antragstag. `.offen` heißt: § 261 Abs 3 trägt nicht (eine neue Anerkennung selbst kann). -/
def alsNeueEinrichtungAnerkannt (anerkanntAllgemeinmedizin : Bool) (antrag : Option Datum) (tag : Datum) : Wertung :=
  if anerkanntAllgemeinmedizin && Datum.le tag ⟨2029, 5, 31⟩ &&
      (match antrag with | some a => antragNeueAnerkennungRechtzeitig a == .ja && Datum.le a tag | none => false) then .ja
  else .offen

/-! ## Sätze -/

/-- Eine eingetragene Ausbildung mit Basisausbildung, Beginn am gegebenen Tag. -/
def muster (art : Ausbildung) (beginn : Datum) : Beginn :=
  { art := art, beginn := beginn, eingetragen := true, mitBasisausbildung := true }

/-- Bis 31. Mai 2015 altes Recht, danach entscheiden Fach und Beginn. -/
theorem aerzteg_altes_recht_bis_mai_2015 :
    anwendbaresRecht (muster .allgemeinmedizin ⟨2015, 5, 31⟩) = .fassung46aus2014 ∧
    anwendbaresRecht (muster .allgemeinmedizin ⟨2015, 6, 1⟩) = .paragraph260 ∧
    anwendbaresRecht (muster .allgemeinmedizin ⟨2026, 5, 31⟩) = .paragraph260 ∧
    anwendbaresRecht (muster .allgemeinmedizin ⟨2026, 6, 1⟩) = .neueAllgemeinmedizin ∧
    anwendbaresRecht { muster .allgemeinmedizin ⟨2026, 6, 1⟩ with mitBasisausbildung := false } = .offen ∧
    anwendbaresRecht { muster .allgemeinmedizin ⟨2020, 1, 1⟩ with mitBasisausbildung := false } = .offen ∧
    anwendbaresRecht { muster .allgemeinmedizin ⟨2020, 1, 1⟩ with eingetragen := false } = .offen ∧
    anwendbaresRecht { muster .facharzt ⟨2015, 5, 31⟩ with eingetragen := false } = .offen ∧
    anwendbaresRecht (muster .facharzt ⟨2015, 5, 31⟩) = .fassung46aus2014 ∧
    anwendbaresRecht (muster .facharzt ⟨2015, 6, 1⟩) = .ohneSonderregel ∧
    anwendbaresRecht (muster .additivfach ⟨2015, 5, 31⟩) = .fassung46aus2014 ∧
    anwendbaresRecht (muster .additivfach ⟨2015, 6, 1⟩) = .offen ∧
    anwendbaresRecht (muster .paragraph8Abs5Alt ⟨2015, 5, 31⟩) = .fassung46aus2014 := by
  decide

/-- Die Ausbildungsordnung 2006 läuft am 30. Juni 2030 aus; der Weg nach § 260 am 31. Mai 2032. -/
theorem aerzteg_ao2006_bis_juni_2030 :
    darfNachAltemRechtAbschliessen (muster .facharzt ⟨2014, 1, 1⟩) true .bisherigesRecht ⟨2030, 6, 30⟩ = .ja ∧
    darfNachAltemRechtAbschliessen (muster .facharzt ⟨2014, 1, 1⟩) true .bisherigesRecht ⟨2030, 7, 1⟩ = .nein ∧
    darfNachAltemRechtAbschliessen (muster .facharzt ⟨2014, 1, 1⟩) false .bisherigesRecht ⟨2031, 1, 1⟩ = .ja ∧
    darfNachAltemRechtAbschliessen (muster .allgemeinmedizin ⟨2014, 1, 1⟩) true .uebertritt ⟨2026, 6, 1⟩ = .offen ∧
    darfNachAltemRechtAbschliessen (muster .allgemeinmedizin ⟨2014, 1, 1⟩) true .uebertritt ⟨2030, 7, 1⟩ = .offen ∧
    darfNachAltemRechtAbschliessen (muster .allgemeinmedizin ⟨2025, 1, 1⟩) false .bisherigesRecht ⟨2032, 5, 31⟩ = .ja ∧
    darfNachAltemRechtAbschliessen (muster .allgemeinmedizin ⟨2025, 1, 1⟩) false .bisherigesRecht ⟨2032, 6, 1⟩ = .nein ∧
    darfNachAltemRechtAbschliessen (muster .allgemeinmedizin ⟨2025, 1, 1⟩) false .uebertritt ⟨2026, 6, 1⟩ = .ja ∧
    darfNachAltemRechtAbschliessen (muster .allgemeinmedizin ⟨2025, 1, 1⟩) false .uebertritt ⟨2026, 5, 31⟩ = .offen ∧
    darfNachAltemRechtAbschliessen (muster .facharzt ⟨2020, 1, 1⟩) true .bisherigesRecht ⟨2030, 7, 1⟩ = .nein ∧
    darfNachAltemRechtAbschliessen (muster .facharzt ⟨2020, 1, 1⟩) false .bisherigesRecht ⟨2027, 1, 1⟩ = .offen ∧
    darfNachAltemRechtAbschliessen (muster .allgemeinmedizin ⟨2027, 1, 1⟩) false .uebertritt ⟨2027, 1, 1⟩ = .offen := by
  decide

/-- Neun Monate Lehrpraxis und 45 Monate Gesamtdauer, dann zwölf und 48; dazwischen streiten die Lesarten. -/
theorem aerzteg_lehrpraxis_neun_zwoelf_monate :
    lehrpraxisMonate ⟨2022, 5, 31⟩ = none ∧ lehrpraxisMonate ⟨2022, 6, 1⟩ = some 9 ∧
    lehrpraxisMonate ⟨2026, 12, 31⟩ = some 9 ∧ lehrpraxisMonate ⟨2027, 1, 1⟩ = none ∧
    lehrpraxisMonate ⟨2027, 5, 31⟩ = none ∧ lehrpraxisMonate ⟨2027, 6, 1⟩ = some 12 ∧
    gesamtMonate ⟨2022, 5, 31⟩ = none ∧ gesamtMonate ⟨2022, 6, 1⟩ = some 45 ∧
    gesamtMonate ⟨2026, 12, 31⟩ = some 45 ∧ gesamtMonate ⟨2027, 1, 1⟩ = none ∧ gesamtMonate ⟨2027, 5, 31⟩ = none ∧ gesamtMonate ⟨2027, 6, 1⟩ = some 48 ∧
    erstversorgungsAnteilMoeglich ⟨2022, 5, 31⟩ = .offen ∧ erstversorgungsAnteilMoeglich ⟨2022, 6, 1⟩ = .ja := by
  decide

/-- Alte Einrichtungen gelten für die neue Ausbildung bis 31. Mai 2029, nur mit Antrag bis 31. Mai 2027. -/
theorem aerzteg_alte_einrichtung_bis_2029 :
    alsNeueEinrichtungAnerkannt true (some ⟨2027, 5, 31⟩) ⟨2029, 5, 31⟩ = .ja ∧
    alsNeueEinrichtungAnerkannt true (some ⟨2027, 6, 1⟩) ⟨2028, 1, 1⟩ = .offen ∧
    alsNeueEinrichtungAnerkannt true (some ⟨2027, 5, 31⟩) ⟨2029, 6, 1⟩ = .offen ∧
    alsNeueEinrichtungAnerkannt true (some ⟨2026, 6, 1⟩) ⟨2026, 6, 1⟩ = .ja ∧
    alsNeueEinrichtungAnerkannt true (some ⟨2026, 6, 1⟩) ⟨2026, 5, 31⟩ = .offen ∧
    alsNeueEinrichtungAnerkannt true (some ⟨2027, 5, 31⟩) ⟨2027, 5, 31⟩ = .ja ∧
    alsNeueEinrichtungAnerkannt true (some ⟨2027, 5, 31⟩) ⟨2027, 5, 30⟩ = .offen ∧
    alsNeueEinrichtungAnerkannt true none ⟨2028, 1, 1⟩ = .offen ∧
    alsNeueEinrichtungAnerkannt false (some ⟨2027, 5, 31⟩) ⟨2028, 1, 1⟩ = .offen ∧
    antragNeueAnerkennungRechtzeitig ⟨2026, 5, 31⟩ = .offen ∧ antragNeueAnerkennungRechtzeitig ⟨2027, 5, 31⟩ = .ja ∧
    antragNeueAnerkennungRechtzeitig ⟨2027, 6, 1⟩ = .nein ∧
    alsNeueEinrichtungAnerkannt true (some ⟨2026, 5, 31⟩) ⟨2028, 1, 1⟩ = .offen ∧
    weiterFuerAllgemeinmedizin true ⟨2026, 6, 1⟩ = .ja ∧ weiterFuerAllgemeinmedizin true ⟨2026, 5, 31⟩ = .offen ∧
    weiterFuerAllgemeinmedizin false ⟨2030, 1, 1⟩ = .offen ∧ altesRechtFuerEinrichtung false = true ∧
    altesRechtFuerEinrichtung true = false := by
  decide

example :
    beginnNachNovelle2014Zulaessig ⟨2015, 5, 31⟩ = false ∧ beginnNachNovelle2014Zulaessig ⟨2015, 6, 1⟩ = true ∧
    antragApprobierterArztZulaessig ⟨2014, 12, 31⟩ = .offen ∧ antragApprobierterArztZulaessig ⟨2015, 1, 1⟩ = .nein ∧
    alteEinrichtungGiltFuerAbs3 true (muster .facharzt ⟨2015, 5, 31⟩) = .ja ∧
    alteEinrichtungGiltFuerAbs3 true (muster .facharzt ⟨2015, 6, 1⟩) = .offen ∧
    alteEinrichtungGiltFuerAbs3 false (muster .facharzt ⟨2015, 5, 31⟩) = .offen ∧
    aenderungBekanntzugeben .umstrukturierung = .ja ∧ aenderungBekanntzugeben .standortverlegung = .ja ∧
    aenderungBekanntzugeben .andere = .offen ∧ anerkennungBleibt .umstrukturierung .ja = .ja ∧
    anerkennungBleibt .standortverlegung .ja = .ja ∧ anerkennungBleibt .standortverlegung .nein = .offen ∧
    anerkennungBleibt .andere .ja = .offen ∧ weitereStelleBesetzbar 4 2 1 = true ∧
    weitereStelleBesetzbar 4 3 1 = false ∧ weitereStelleBesetzbar 4 2 2 = false ∧
    lehrpraxisAuchFuerAbs3 true (muster .allgemeinmedizin ⟨2015, 5, 31⟩) = .ja ∧
    lehrpraxisAuchFuerAbs3 true (muster .allgemeinmedizin ⟨2015, 6, 1⟩) = .offen ∧
    lehrpraxisAuchFuerAbs3 false (muster .allgemeinmedizin ⟨2015, 5, 31⟩) = .offen ∧
    verfahrenNachAltemRecht ⟨2015, 5, 31⟩ = .ja ∧ verfahrenNachAltemRecht ⟨2015, 6, 1⟩ = .offen ∧
    alteEintragungOrdentlich true = true ∧ alteEintragungOrdentlich false = false ∧
    giltUnbefristetWeiter .par9Abs4 ⟨2023, 1, 1⟩ = .ja ∧ giltUnbefristetWeiter .par9Abs4 ⟨2022, 12, 31⟩ = .offen ∧
    giltUnbefristetWeiter (.spezV ⟨2022, 12, 31⟩) ⟨2025, 1, 1⟩ = .ja ∧
    giltUnbefristetWeiter (.spezV ⟨2023, 1, 1⟩) ⟨2029, 12, 31⟩ = .offen := by
  decide

end AustrianLawLean.AerzteG.UebergangAusbildung
