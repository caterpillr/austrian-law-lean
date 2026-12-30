import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Sanitätergesetz: Aufnahme zur Ausbildung und Ausschluss (§§ 27, 28, 36, 38, 41)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Bundesrecht, Sanitätergesetz (SanG), Gesetzesnummer `20001744`, Fassung vom 30. Dezember 2026
(Abruf 30. 12. 2026): § 27 (`NOR40078487`), § 28 (`NOR40078488`), § 36 (`NOR40027477`), § 38 (`NOR40027479`),
§ 41 (`NOR40027482`). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

* **§ 27 Abs 1**: „Personen, die sich um eine Ausbildung als Sanitäter bewerben, haben nachzuweisen: 1. ein Lebensalter von
  mindestens 17 Jahren, 2. die zur Erfüllung der Berufs- und Tätigkeitspflichten notwendige gesundheitliche Eignung, 3. die zur Erfüllung der
  Berufs- und Tätigkeitspflichten erforderliche Vertrauenswürdigkeit (§ 16) und 4. die erfolgreiche Absolvierung der allgemeinen Schulpflicht.“
* **§ 27 Abs 2**: „Vom Erfordernis des Abs. 1 Z 4 kann in Einzelfällen abgesehen werden, wenn die Person, die sich um die Aufnahme bewirbt,
  ein solches Maß an Allgemeinbildung nachweist, das erwarten lässt, dass sie der theoretischen und praktischen Ausbildung zu folgen
  vermag.“
* **§ 28 Abs 1**: „Ein Teilnehmer kann vom weiteren Besuch der Ausbildung ausgeschlossen werden, wenn er sich aus einem der folgenden
  Gründe während der Ausbildung als untauglich erweist: 1. mangelnde Vertrauenswürdigkeit oder 2. mangelnde gesundheitliche Eignung oder
  3. schwer wiegende Pflichtverletzung im Rahmen der theoretischen oder praktischen Ausbildung.“
* **§ 28 Abs 3**: „Vor Entscheidung über den Ausschluss ist dem Betroffenen Gelegenheit zur Rechtfertigung zu geben.“
* **§ 28 Abs 4**: „Ein Nichterreichen des Ausbildungszieles nach Ausschöpfen der Wiederholungsmöglichkeiten bewirkt ein automatisches
  Ausscheiden und bedarf keiner Entscheidung des Rechtsträgers gemäß Abs. 2.“
* **§ 36 Abs 1**: „Personen, die sich um die Aufnahme zur Ausbildung zum Notfallsanitäter bewerben, haben nachzuweisen: 1. eine
  Berufs- bzw. Tätigkeitsberechtigung zum Rettungssanitäter, 2. einen Nachweis von mindestens 160 Stunden Einsatz im Rettungs- und
  Krankentransportsystem, mit welchem die Eignung für die Ausbildung zum Notfallsanitäter bestätigt wird, und 3. die erfolgreiche
  Absolvierung eines Eingangstests.“
* **§ 38 Abs 2**: „Zugangsvoraussetzung zur Ausbildung in den allgemeinen Notfallkompetenzen gemäß Abs. 1 Z 2 ist zusätzlich zu dem
  Erfordernis gemäß Abs. 1 die Berechtigung zur Ausübung der allgemeinen Notfallkompetenz Arzneimittellehre.“
* **§ 41 Abs 2**: „Zugangsvoraussetzung zur Ausbildung in den besonderen Notfallkompetenzen ist 1. die Berechtigung zur Durchführung der
  allgemeinen Notfallkompetenzen und 2. der Nachweis von 500 Stunden Einsatz im Notarztsystem.“

## Geltungsbeginn

Das Gesetz trat am 1. Juli 2002 in Kraft (§ 64 Abs 1); vorher geben `aufnahme`, `nfsNachweise` und `ausschluss` `none` (`zugang` und
`alterErreicht` kennen keinen Tag). §§ 27 und 28 lauteten bis 23. Juni 2006
`NOR40027468`, `NOR40027469`: Dort hieß es „körperliche und geistige Eignung“ statt gesundheitlicher Eignung, die Voraussetzungen und das
Mindestalter waren sonst dieselben (verglichen am 30. 12. 2026). Die Eignung ist eine Wertung, das Ergebnis ist in beiden Fassungen gleich.

## Lesarten

* **Tag des Alters (§ 27 Abs 1 Z 1):** Der Wortlaut nennt keinen Tag, an dem die 17 Jahre erreicht sein müssen. Das Modell nimmt den Tag des
  Nachweises als Eingabe `tag` (mit Beginn des 17. Geburtstags, § 902 Abs 2 ABGB).
* **Nachsicht (§ 27 Abs 2)** ist „kann“: Wer die Schulpflicht nicht erfüllt, aber die Allgemeinbildung nachweist, erhält `nachsichtMoeglich`,
  nie `erfuellt`.
* **Aufnahme:** Auch wer alle Voraussetzungen erfüllt, ist nicht aufgenommen; darüber entscheidet die Modulleitung nach Auswahl (§ 27
  Abs 3 und 4). `erfuellt` heißt nur, dass die Nachweise des Abs 1 vorliegen.
* **Anhörung (§ 28 Abs 3):** Der Wortlaut nennt keine Folge, wenn sie unterbleibt; der Ausschluss ist dann `offen`.

## Rechtsprechung

Abgefragt am 30. 12. 2026 unter ‚SanG‘ (VwGH 3 Rechtssätze, LVwG 12 Treffer, davon 10 gezeigt, Justiz 0): keine Entscheidung zu den Aufnahme- und
Ausschlussvoraussetzungen der §§ 27, 28, 36, 38 und 41.

## Befunde

* **Zur Ausbildung in Venenzugang und Infusion wird nur zugelassen, wer die Berechtigung zur Arzneimittellehre hat**
  (§ 38 Abs 2; `venenzugang_nur_mit_arzneimittel`), umgekehrt nicht. Das betrifft den Zugang zur Ausbildung, nicht die
  Ausübung.

## Nicht modelliert

* **§ 27 Abs 3 und 4 (wer entscheidet, Auswahlkriterien), § 36 Abs 2 (Auswahl), § 28 Abs 2 (wer über den Ausschluss entscheidet).**
* **§ 34 (verkürzte Ausbildung)** steht in `SanG.Umfang`.

Zuordnung der übrigen Stellen:

* @nicht-modelliert p27/abs3: Wer über die Aufnahme entscheidet: Zuständigkeit.
* @nicht-modelliert p27/abs4: Auswahl der Bewerber: Ermessen.
* @nicht-modelliert p36/abs2: Auswahl der Bewerber: Ermessen.
* @nicht-modelliert p28/abs2: Wer über den Ausschluss entscheidet: Zuständigkeit.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 27, 28, 36, 38, 41 SanG (Aufnahme und Ausschluss) | `venenzugang_nur_mit_arzneimittel`

namespace AustrianLawLean.SanG.Zulassung

open AustrianLawLean.Grundlagen

/-- § 64 Abs 1: Inkrafttreten. -/
def inKraft : Datum := ⟨2002, 7, 1⟩

/-- Nachweise nach § 27 Abs 1 und 2. `tag` ist der Tag, an dem das Alter geprüft wird (Lesart). -/
structure Bewerbung where
  geburt : Datum
  tag : Datum
  gesundheit : Wertung.Wertung
  vertrauen : Wertung.Wertung
  schulpflichtErfuellt : Bool
  allgemeinbildung : Wertung.Wertung

/-- Ergebnis der Aufnahmevoraussetzungen. `erfuellt` ist keine Aufnahme (§ 27 Abs 3). -/
inductive Ergebnis where
  | fehlt
  | nachsichtMoeglich
  | erfuellt
  | offen
  deriving DecidableEq, Repr

/-- § 27 Abs 1 Z 1: mindestens 17 Jahre alt.

@key p27/abs1 -/
def alterErreicht (b : Bewerbung) : Bool := Datum.vollendetAmAnfang b.geburt b.tag 17

/-- § 27 Abs 1 und 2: Nachweise für die Ausbildung als Sanitäter. Feststehende Mängel gehen offenen Wertungen vor.

@key p27/abs2 -/
def aufnahme (b : Bewerbung) : Option Ergebnis :=
  if Datum.lt b.tag inKraft then none
  else some <|
    if !alterErreicht b || b.gesundheit = .nein || b.vertrauen = .nein ||
        (!b.schulpflichtErfuellt && b.allgemeinbildung = .nein) then .fehlt
    else if b.gesundheit = .offen || b.vertrauen = .offen ||
        (!b.schulpflichtErfuellt && b.allgemeinbildung = .offen) then .offen
    else if b.schulpflichtErfuellt then .erfuellt
    else .nachsichtMoeglich

/-- § 36 Abs 1: Aufnahme zur Ausbildung zum Notfallsanitäter. -/
structure NfsBewerbung where
  tag : Datum
  rettungssanitaeterBerechtigt : Bool
  einsatzStunden : Nat
  eingangstestBestanden : Bool

/-- § 36 Abs 1: alle drei Nachweise.

@key p36/abs1 -/
def nfsNachweise (b : NfsBewerbung) : Option Bool :=
  if Datum.lt b.tag inKraft then none
  else some (b.rettungssanitaeterBerechtigt && decide (160 ≤ b.einsatzStunden) && b.eingangstestBestanden)

/-- Die Ausbildungen in Notfallkompetenzen (§§ 38 bis 42). -/
inductive Modul where
  | arzneimittellehre
  | venenzugang
  | beatmungIntubation
  deriving DecidableEq, Repr

/-- Stand einer Person vor einem Notfallkompetenz-Modul. -/
structure Vorbildung where
  modul2Absolviert : Bool
  /-- Berechtigung zur allgemeinen Notfallkompetenz Arzneimittellehre. -/
  nka : Bool
  /-- Berechtigung zur allgemeinen Notfallkompetenz Venenzugang und Infusion. -/
  nkv : Bool
  notarztStunden : Nat

/-- § 38 Abs 1 und 2, § 41: Zugang zur Ausbildung in einem Notfallkompetenz-Modul.

@key p38/abs1
@key p38/abs2
@key p41/abs1
@key p41/abs2 -/
def zugang : Modul → Vorbildung → Bool
  | .arzneimittellehre, v => v.modul2Absolviert
  | .venenzugang, v => v.modul2Absolviert && v.nka
  | .beatmungIntubation, v => v.modul2Absolviert && v.nka && v.nkv && decide (500 ≤ v.notarztStunden)

/-- Die Ausschlussgründe des § 28 Abs 1. -/
structure Untauglichkeit where
  vertrauenFehlt : Wertung.Wertung
  eignungFehlt : Wertung.Wertung
  schwerePflichtverletzung : Wertung.Wertung

/-- Folge für die Teilnahme an der Ausbildung. -/
inductive Ausschluss where
  /-- § 28 Abs 4: automatisches Ausscheiden, ohne Entscheidung. -/
  | ausgeschieden
  /-- § 28 Abs 1: Ausschluss durch den Rechtsträger ist möglich (Ermessen). -/
  | ausschlussMoeglich
  | keinGrund
  | offen
  deriving DecidableEq, Repr

/-- § 28 Abs 1, 3 und 4.

@key p28/abs1
@key p28/abs3
@key p28/abs4 -/
def ausschluss (tag : Datum) (wiederholungenErschoepft zielErreicht : Bool) (u : Untauglichkeit) (angehoert : Bool) :
    Option Ausschluss :=
  if Datum.lt tag inKraft then none
  else some <|
    if wiederholungenErschoepft && !zielErreicht then .ausgeschieden
    else if u.vertrauenFehlt = .ja || u.eignungFehlt = .ja || u.schwerePflichtverletzung = .ja then
      if angehoert then .ausschlussMoeglich else .offen
    else if u.vertrauenFehlt = .nein && u.eignungFehlt = .nein && u.schwerePflichtverletzung = .nein then .keinGrund
    else .offen

/-! ## Beispiele an beiden Seiten der Grenzen -/

/-- Muster: geboren 1. März 2010, Prüfung des Alters am 1. März 2027 (17. Geburtstag). -/
def beispielBewerbung : Bewerbung := ⟨⟨2010, 3, 1⟩, ⟨2027, 3, 1⟩, .ja, .ja, true, .offen⟩

/-- Am 17. Geburtstag erfüllt, am Tag davor nicht. -/
example : aufnahme beispielBewerbung = some .erfuellt := by decide
example : aufnahme { beispielBewerbung with tag := ⟨2027, 2, 28⟩ } = some .fehlt := by decide
/-- Geboren am 29. Februar 2008: 2025 fällt der 17. Geburtstag auf den 28. Februar (§ 902 Abs 2 ABGB, Monatsletzter). -/
example : aufnahme { beispielBewerbung with geburt := ⟨2008, 2, 29⟩, tag := ⟨2025, 2, 28⟩ } = some .erfuellt := by decide
example : aufnahme { beispielBewerbung with geburt := ⟨2008, 2, 29⟩, tag := ⟨2025, 2, 27⟩ } = some .fehlt := by decide

/-- Ohne Schulpflicht, mit Allgemeinbildung: nur Nachsicht möglich; ohne sie fehlt die Voraussetzung. -/
example : aufnahme { beispielBewerbung with schulpflichtErfuellt := false, allgemeinbildung := .ja } = some .nachsichtMoeglich := by decide
example : aufnahme { beispielBewerbung with schulpflichtErfuellt := false, allgemeinbildung := .nein } = some .fehlt := by decide
example : aufnahme { beispielBewerbung with schulpflichtErfuellt := false } = some .offen := by decide
/-- Ein feststehender Mangel geht der offenen Wertung vor. -/
example : aufnahme { beispielBewerbung with tag := ⟨2027, 2, 1⟩, gesundheit := .offen } = some .fehlt := by decide
example : aufnahme { beispielBewerbung with gesundheit := .offen } = some .offen := by decide
example : aufnahme { beispielBewerbung with vertrauen := .nein } = some .fehlt := by decide
/-- Vor dem 1. Juli 2002 keine Antwort, am Tag selbst schon. -/
example : aufnahme { beispielBewerbung with geburt := ⟨1980, 1, 1⟩, tag := ⟨2002, 6, 30⟩ } = none := by decide
example : aufnahme { beispielBewerbung with geburt := ⟨1980, 1, 1⟩, tag := ⟨2002, 7, 1⟩ } = some .erfuellt := by decide

/-- 160 Stunden genügen, 159 nicht. -/
example : nfsNachweise ⟨⟨2027, 1, 1⟩, true, 160, true⟩ = some true := by decide
example : nfsNachweise ⟨⟨2027, 1, 1⟩, true, 159, true⟩ = some false := by decide
example : nfsNachweise ⟨⟨2027, 1, 1⟩, false, 500, true⟩ = some false := by decide
example : nfsNachweise ⟨⟨2027, 1, 1⟩, true, 500, false⟩ = some false := by decide
example : nfsNachweise ⟨⟨2002, 6, 30⟩, true, 500, true⟩ = none := by decide

/-- 500 Notarztstunden genügen, 499 nicht. -/
example : zugang .beatmungIntubation ⟨true, true, true, 500⟩ = true := by decide
example : zugang .beatmungIntubation ⟨true, true, true, 499⟩ = false := by decide
example : zugang .beatmungIntubation ⟨true, true, false, 900⟩ = false := by decide
example : zugang .arzneimittellehre ⟨true, false, false, 0⟩ = true := by decide
example : zugang .arzneimittellehre ⟨false, false, false, 0⟩ = false := by decide

example : ausschluss ⟨2027, 1, 1⟩ false false ⟨.nein, .ja, .nein⟩ true = some .ausschlussMoeglich := by decide
example : ausschluss ⟨2027, 1, 1⟩ false false ⟨.nein, .ja, .nein⟩ false = some .offen := by decide
example : ausschluss ⟨2027, 1, 1⟩ false false ⟨.nein, .nein, .nein⟩ true = some .keinGrund := by decide
example : ausschluss ⟨2027, 1, 1⟩ false false ⟨.nein, .nein, .offen⟩ true = some .offen := by decide
example : ausschluss ⟨2027, 1, 1⟩ true false ⟨.nein, .nein, .nein⟩ false = some .ausgeschieden := by decide
/-- Ziel mit der letzten Wiederholung erreicht: kein Ausscheiden. -/
example : ausschluss ⟨2027, 1, 1⟩ true true ⟨.nein, .nein, .nein⟩ false = some .keinGrund := by decide
example : ausschluss ⟨2002, 6, 30⟩ true false ⟨.ja, .ja, .ja⟩ true = none := by decide

/-! ## Sätze -/

/-- Ohne die Berechtigung zur Arzneimittellehre gibt es keinen Zugang zum Modul Venenzugang und Infusion, und
ebenso keinen zum Modul Beatmung und Intubation. -/
theorem venenzugang_nur_mit_arzneimittel (v : Vorbildung) (h : v.nka = false) :
    zugang .venenzugang v = false ∧ zugang .beatmungIntubation v = false := by
  simp [zugang, h]

example : zugang .venenzugang ⟨true, false, true, 900⟩ = false :=
  (venenzugang_nur_mit_arzneimittel ⟨true, false, true, 900⟩ rfl).1

/-- § 28 Abs 4: Ist das Ausbildungsziel nach Ausschöpfen der Wiederholungen nicht erreicht, braucht es weder einen Grund noch eine Anhörung. -/
theorem ausgeschieden_ohne_entscheidung (tag : Datum) (h : Datum.lt tag inKraft = false) (u : Untauglichkeit) (a : Bool) :
    ausschluss tag true false u a = some .ausgeschieden := by
  simp [ausschluss, h]

example : ausschluss ⟨2030, 5, 5⟩ true false ⟨.offen, .offen, .offen⟩ false = some .ausgeschieden :=
  ausgeschieden_ohne_entscheidung ⟨2030, 5, 5⟩ (by decide) _ _

end AustrianLawLean.SanG.Zulassung
