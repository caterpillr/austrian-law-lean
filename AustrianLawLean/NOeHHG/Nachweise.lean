import AustrianLawLean.NOeHHG.Fuehren
import AustrianLawLean.NOeHHG.Gefaehrlichkeit
import AustrianLawLean.Grundlagen.Fristende

/-!
# NÖ Hundehaltegesetz: Fristen für auffällige Hunde, Sachkunde bei weiteren Hunden, Versicherungsform
(§§ 3, 4, 7, 13 NÖ Hundehaltegesetz; §§ 5, 6, 8, 9 NÖ Hundehalte-Sachkundeverordnung 2023)

Fassung: RIS, geltende Fassung am 23. Dezember 2026 (Landesrecht Niederösterreich). NÖ Hundehaltegesetz
(Gesetzesnummer 20000995): § 3 (`LNO40062822`), § 4 (`LNO40062823`), § 7 (`LNO40062826`), § 13 (`LNO40062836`). NÖ
Hundehalte-Sachkundeverordnung 2023 (Gesetzesnummer 20001372, in Kraft seit 1. Juni 2023): § 5
(`LNO40067185`), § 6 (`LNO40067186`), § 8 (`LNO40067188`), § 9 (`LNO40067189`). Quelle: Rechtsinformationssystem des
Bundes (RIS), CC BY 4.0.

Zitate:
* **§ 3 Abs 2 Satz 2:** „Ab dem Zeitpunkt der Rechtskraft der Entscheidung hat der Hundehalter oder die
  Hundehalterin binnen sechs Monaten die Beschreibung gemäß § 4 Abs. 1 Z 4 und den Nachweis gemäß § 4
  Abs. 1 Z 5 lit. b vorzulegen.“
* **§ 3 Abs 3:** „Werden der Gemeinde, in der der Hund gehalten wird, erneut Tatsachen im Sinne des
  Abs. 1 Z 1 bekannt, hat die Gemeinde dies mit Bescheid festzustellen. Ab dem Zeitpunkt der Rechtskraft
  der Entscheidung hat der Hundehalter oder die Hundehalterin mit dem betreffenden Hund nochmals innerhalb
  einer Frist von drei Monaten den Nachweis gemäß § 4 Abs. 1 Z 5 lit. b zu erbringen und der Gemeinde
  vorzulegen“.
* **§ 4 Abs 2:** „Der Erwerb der allgemeinen Sachkunde (Abs. 1 Z 5 lit. a) gilt auch als Nachweis der
  allgemeinen Sachkunde für weitere Hundehaltungen.“
* **§ 7** (Auszug): „Die Bestimmungen der §§ 2 bis 6 finden keine Anwendung:“ […] „auf das Halten von Hunden im
  Rahmen des Sicherheits-, Feuerwehr- und Rettungsdienstes“ […] „die als Assistenz-, Therapiebegleit- und
  Jagdhunde ausgebildet werden bzw. ausgebildet wurden und in diesem Zusammenhang verwendet werden“.
* **§ 13 Abs 5:** „Hunde, ausgenommen jene gemäß § 2 und § 3, die von einem Hundehalter oder einer Hundehalterin
  bereits vor dem 1. Juni 2023 gehalten wurden, sind bei der Gemeinde nicht zu melden (§ 4).“
* **§ 5 Abs 2 der Verordnung:** „Der Nachweis der allgemeinen Sachkunde liegt auch dann vor, wenn die
  Hundehalterin oder der Hundehalter eine absolvierte Ausbildung oder Prüfung nach vergleichbaren,
  gleichwertigen Vorschriften nachweisen kann.“
* **§ 4 Abs 8 Satz 2:** „Durch den Abschluss einer eigenen Hundehaftpflichtversicherung oder als
  Einschluss im Rahmen einer Haushaltsversicherung oder in einer anderen gleichartigen Versicherung kann
  der Versicherungsverpflichtung entsprochen werden.“
* **§ 13 Abs 6:** „Für Hunde, ausgenommen jene gemäß § 2 und § 3, die von einem Hundehalter oder einer
  Hundehalterin bereits vor dem 1. Juni 2023 gehalten wurden, ist der Nachweis der Haftpflichtversicherung
  gemäß den Bestimmungen des § 4 Abs. 8 bis zum 1. Juni 2025 der Gemeinde zu melden.“
* **§ 13 Abs 7:** „Für Hunde gemäß § 2 und § 3, die von einem Hundehalter oder einer Hundehalterin bereits
  vor dem 1. Juni 2023 gehalten wurden, ist weiterhin eine ausreichende Haftpflichtversicherung gemäß § 4
  Abs. 5 in der Fassung vor LGBl. Nr. 56/2022 erforderlich. Diese ist bis 1. Juni 2025 an die Bestimmungen
  des § 4 Abs. 8 anzupassen.“
* **§ 13 Abs 8:** „Die Bestätigung über die positive Absolvierung der Ausbildung entsprechend der Anlage zu
  § 4 Abs. 6 der NÖ Hundehalte-Sachkundeverordnung, LGBl. 4001/1-0, gilt als Nachweis der allgemeinen
  Sachkunde (§ 4 Abs. 1 Z 5 lit. a) und als Nachweis der erweiterten Sachkunde (§ 4 Abs. 1 Z 5 lit. b).“
* **§ 13 Abs 10:** „Für Hunde, ausgenommen jene gemäß § 2 und § 3, die von einem Hundehalter oder einer
  Hundehalterin bereits vor dem 1. Juni 2023 gehalten wurden und nach dem 1. Juni 2023 mittels Bescheid als
  auffällige Hunde festgestellt werden, müssen zusätzlich zu dem in § 3 Abs. 2 angeführten Nachweis und der
  angeführten Beschreibung auch noch die Meldungen gemäß § 4 Abs. 1 Z 2 und Z 3 und der Nachweis gemäß § 4
  Abs. 1 Z 6 binnen sechs Monaten ab dem Zeitpunkt der Rechtskraft der Entscheidung vorgelegt werden.“
* **§ 8 Abs 2 der Verordnung:** „Die Erbringung des theoretischen oder des praktischen Teiles der
  erweiterten Sachkunde kann bei Hunden mit erhöhtem Gefährdungspotential entfallen, wenn die
  Hundehalterin oder der Hundehalter der speziell geschulten Person gegenüber die Absolvierung einer
  vergleichbaren Ausbildung mit diesem Hund nachweisen kann, die den Anforderungen nach § 6 entspricht.“
* **§ 8 Abs 3 der Verordnung:** „Die Erbringung des theoretischen Teiles der erweiterten Sachkunde kann
  bei Hunden mit erhöhtem Gefährdungspotential entfallen, wenn die Hundehalterin oder der Hundehalter der
  speziell geschulten Person gegenüber die Absolvierung dieser Ausbildung bereits mit einem anderen
  derartigen Hund nachweisen kann.“
* **§ 9 der Verordnung:** „Die Absolvierung der Ausbildung nach § 6 ist bei einem Hund mit erhöhtem
  Gefährdungspotential dann nicht erforderlich, wenn die Hundehalterin oder der Hundehalter eine
  absolvierte Ausbildung mit diesem Hund nach vergleichbaren, gleichwertigen Vorschriften nachweisen kann.“

## Geltungsbeginn

§§ 3 und 4 in der hier modellierten Fassung traten am 1. Juni 2023 in Kraft (§ 13 Abs 4, LGBl. Nr. 56/2022),
ebenso die Verordnung (§ 11). Für frühere Tage geben die Funktionen `none`; die Vorfassungen sind nicht
modelliert. Übergang: § 13 Abs 7 (alte Listenhunde: Versicherung nach altem Recht, Anpassung bis 1. Juni
2025), Abs 8 (alte Bestätigung zählt für beide Sachkundenachweise), Abs 10 (alte Hunde, die nach dem
1. Juni 2023 als auffällig festgestellt werden).

## Rechtsprechung

LVwG Niederösterreich 13. 8. 2026, LVwG-S-1455/001-2026, ECLI:AT:LVWGNI:2026:LVwG.S.1455.001.2026: »Aus
§ 10 Abs 1 Z 7 und § 4 Abs 8 NÖ HundehalteG ist nicht ableitbar, dass darunter auch ein Verstoß gegen eine
Meldepflicht gegenüber der zuständigen Gemeinde fällt.« (`ohneVersicherungZ7`,
`meldung_unerheblich`). Zweiter Rechtssatz derselben Entscheidung: »Ein Verstoß gegen § 13 Abs 6 NÖ HundehalteG ist
nicht unter § 10 Abs 1 Z 7 NÖ HundehalteG zu subsumieren und es scheidet auch eine Subsumtion unter einen anderen
Tatbestand des § 10 Abs 1 NÖ HundehalteG aus.« (`meldungAbs6`).

Abgefragt (23. 12. 2026): `ris.py judikatur "NÖ HundehalteG §4" --gericht Lvwg` (8 Treffer), `… §3 --gericht Lvwg
--anzahl 50` (alle 23 Treffer geholt: die neun Rechtssätze gelesen, in den 14 Entscheidungstexten die Stellen zu
Frist, Monaten und Sachkunde), `… §3` und `… §4 --gericht Vwgh` (1 und 0 Treffer: VwGH Ra 2025/02/0162 betrifft den
Tatbestand des § 3 Abs 1 Z 1, nicht die Fristen). Zum alten Recht: LVwG Niederösterreich 12. 8. 2021,
LVwG-S-1065/001-2021, wendet die Sechsmonatsfrist für die Sachkunde bei einem neuen Halter eines schon als auffällig
festgestellten Hundes ab dessen Anzeige der Haltung an und rechnet sie nach der Unterbrechung durch das
COVID-19-Gesetz mit § 32 AVG (»bis Ende Oktober 2020«). Zur Verschiebung eines freien letzten Tags nach § 3 in der
geltenden Fassung und zu §§ 5, 8 und 9 der Verordnung wurde darin nichts gefunden.

## Befunde

* **Sechs Monate, beim zweiten Mal drei (`monate_wie_nachweisfrist`):** Nach der ersten Feststellung sind
  Beschreibung und erweiterte Sachkunde binnen sechs Monaten ab Rechtskraft vorzulegen, nach einer erneuten
  Feststellung wegen eines Bisses nur die erweiterte Sachkunde, mit demselben Hund, binnen drei Monaten.
  (`erneut_biss_nur_sachkunde`). Für erneute Tatsachen nach § 3 Abs 1 Z 2 (Zucht, Abrichtung) sagt Abs 3 nichts (`erneut_zucht_nicht_geregelt`).
* **Allgemeine Sachkunde nur einmal (`allgemeine_nur_einmal`, `erweiterte_je_hund`):** Wer sie erworben hat,
  braucht für weitere Hunde keine allgemeine Sachkunde; § 4 Abs 2 befreit nicht von den zehn Stunden mit dem
  Hund (andere Gründe: § 7 des Gesetzes, § 13 Abs 8, §§ 8 und 9 der Verordnung).
* **Erleichterungen nur bei Hunden mit erhöhtem Gefährdungspotential (`ohne_gefaehrdung_keine_erleichterung`):**
  Die §§ 8 und 9 der Verordnung nennen nur diese, nicht die bloß auffälligen Hunde.
* **Diensthunde und Jagdhunde (`ausnahme_keine_pflichten`):** Liegt eine Ausnahme des § 7 vor, verlangen
  §§ 2 bis 6 nichts.

* **Die versäumte Meldung nach § 13 Abs 6 ist nicht strafbar (`meldung_abs6_nie_strafbar`,
  LVwG-S-1455/001-2026).**

**Lesarten:** (1) Das Ende der Fristen des § 3 und des § 13 Abs 10 ist der gleich bezeichnete Tag nach sechs
bzw. drei Monaten (`Datum.plusMonate`); ob es bei einem freien Tag nach § 33 Abs 2 AVG oder Art 5 EuFrÜb
rückt, ist nicht entschieden, beide Regeln werden gerechnet (`Grundlagen.Fristende.endeAvgOderArt5`).
(2) „nach dem 1. Juni 2023 mittels Bescheid … festgestellt“ (§ 13 Abs 10) kann den Tag des Bescheids oder
den der Rechtskraft meinen; liegen beide auf verschiedenen Seiten, ist das Ergebnis `offen`
(`zusatz_offen_dazwischen`).
(3) § 13 Abs 7 „bis 1. Juni 2025“: Der 1. Juni 2025 ist ein Sonntag; für alte Listenhunde gibt das Modell
bis einschließlich 2. Juni 2025 `none`.
(4) § 13 Abs 6: Für alte Hunde ohne Liste ist der Versicherungsnachweis bis 1. Juni 2025 zu melden; ob die
Versicherung selbst schon vorher nötig war, sagt der Text nicht ausdrücklich. Fehlt sie bis einschließlich
2. Juni 2025, ist das Ergebnis `offen`.
(5) § 13 Abs 8: Dass die alte Bestätigung als erweiterte Sachkunde nur für den Hund zählt, für den sie
ausgestellt wurde, ist eine Lesart (der Satz nennt den Hund nicht). Wer sie für einen anderen Hund vorlegt,
gibt `erworben := true` für die allgemeine Sachkunde an.
(6) Liegt der Bescheid vor dem 1. Juni 2023 und die Rechtskraft ab dem 1. Juni 2023, wendet das Modell § 3 in der neuen Fassung an.
(7) Wird ein alter Hund ohne Liste erst später als auffällig festgestellt, zählt § 13 Abs 10 auf, was vorzulegen ist; die
allgemeine Sachkunde (§ 4 Abs 1 Z 5 lit. a) ist nicht darunter, während § 4 Abs 1 sie bei der Meldung für alle Hunde
verlangt. Ob sie nachzuholen ist, lässt das Modell offen (`stunden`: `none` bei der allgemeinen Sachkunde).

## Nicht modelliert

* Die Vorfassungen vor dem 1. Juni 2023, § 13 Abs 1 bis 3 und 9.
* Der Wechsel des Halters eines schon als auffällig festgestellten Hundes (LVwG-S-1065/001-2021, siehe oben).
* Ob eine Ausnahme nach § 7 vorliegt (Eingabe); ob der alte Hund nach § 13 Abs 5 ohne Meldung dennoch einen
  Sachkundenachweis braucht (`none`).
* Die Strafen nach § 10 Abs 1 Z 2, 3, 18 und 19.
* Die Inhalte der Ausbildung (§§ 2 und 6 der Verordnung, Katalog), fachkundige und speziell geschulte
  Personen (§§ 3 und 7 der Verordnung), die Bestätigungen (§ 4, Anlagen), § 10 der Verordnung. Die Ausbildungen
  und Prüfungen des § 5 Abs 1 (Katalog) sind eine Eingabe.
* Ob die Erleichterungen der §§ 8 und 9 der Verordnung auch für den nochmaligen Nachweis nach § 3 Abs 3
  gelten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 4, 13 NÖ Hundehaltegesetz und §§ 8, 9 NÖ Hundehalte-Sachkundeverordnung 2023 (Fristen für auffällige Hunde, Sachkunde für weitere Hunde, Form der Haftpflichtversicherung) | `monate_wie_nachweisfrist`, `allgemeine_nur_einmal`, `ohne_gefaehrdung_keine_erleichterung`, `ausnahme_keine_pflichten`, `meldung_abs6_nie_strafbar`

namespace AustrianLawLean.NOeHHG.Nachweise

open Grundlagen Grundlagen.Wertung Grundlagen.Fristende

/-- 1. Juni 2023: Inkrafttreten der §§ 3 und 4 (§ 13 Abs 4) und der Verordnung (§ 11). -/
def inkraft : Datum := ⟨2023, 6, 1⟩

/-- Gilt am `tag` die modellierte Fassung? -/
def giltAm (tag : Datum) : Bool := Datum.le inkraft tag

/-! ## § 3 Abs 2 und 3, § 13 Abs 10: Pflichten nach der Feststellung der Auffälligkeit -/

/-- Welcher Bescheid ist rechtskräftig geworden? -/
inductive Feststellung where
  /-- § 3 Abs 2: Feststellung nach Tatsachen des Abs 1 (Z 1 oder Z 2). -/
  | erste
  /-- § 3 Abs 3: erneut Tatsachen nach Abs 1 Z 1 (schwerer Biss). -/
  | erneutBiss
  /-- Erneut nur Tatsachen nach Abs 1 Z 2 (Zucht, Abrichtung): Abs 3 nennt sie nicht. -/
  | erneutNurZucht
  deriving DecidableEq, Repr

/-- Was binnen der Frist vorzulegen ist. -/
structure Pflichten where
  /-- Frist in Monaten ab Rechtskraft. -/
  monate : Nat
  /-- Beschreibung der Liegenschaft nach § 4 Abs 1 Z 4. -/
  beschreibung : Bool
  /-- Nachweis der erweiterten Sachkunde nach § 4 Abs 1 Z 5 lit b. -/
  erweiterteSachkunde : Bool
  /-- § 13 Abs 10: zusätzlich die Angaben nach § 4 Abs 1 Z 2 und 3 und der Versicherungsnachweis (Z 6). -/
  angabenUndVersicherung : Wertung
  deriving DecidableEq, Repr

/-- § 13 Abs 10 „nach dem 1. Juni 2023 mittels Bescheid … festgestellt“, nach beiden Lesarten (Tag des
    Bescheids, Tag der Rechtskraft). -/
def nachInkraft (bescheid rechtskraft : Datum) : Wertung :=
  if Datum.lt inkraft bescheid then .ja else if Datum.lt inkraft rechtskraft then .offen else .nein

/-- § 3 Abs 2 und 3, § 7, § 13 Abs 10: Pflichten ab der Rechtskraft am Tag `rechtskraft` eines am Tag
    `bescheid` erlassenen Bescheids. `altOhneListe`: Der Hund wurde schon vor dem 1. Juni 2023 gehalten und war
    weder nach § 2 noch nach § 3 erfasst. `ausgenommen`: Ausnahme nach § 7. `none`: keine Pflicht nach §§ 2
    bis 6 (§ 7), Rechtskraft vor dem 1. Juni 2023 oder im Gesetz nicht geregelt. -/
def pflichten (bescheid rechtskraft : Datum) (f : Feststellung) (altOhneListe ausgenommen : Bool) : Option Pflichten :=
  if giltAm rechtskraft && !ausgenommen then
    match f with
    | .erste => some ⟨6, true, true, Wertung.und (Wertung.ofBool altOhneListe) (nachInkraft bescheid rechtskraft)⟩
    | .erneutBiss => some ⟨3, false, true, .nein⟩
    | .erneutNurZucht => none
  else none

/-- Letzter Tag der Frist (Lesart 1): der rechnerische Tag, mit beiden Regeln zur Verschiebung. -/
def fristEnde (rechtskraft : Datum) (p : Pflichten) : Ende :=
  endeAvgOderArt5 (Datum.plusMonate rechtskraft p.monate)

/-- Ist die Vorlage am Tag `tag` rechtzeitig? `none`: keine geregelte Frist. Eine Vorlage vor der Rechtskraft ist
    rechtzeitig; so werden auch Tage vor 2000, für die `Datum.toTag` nicht zählt, richtig beurteilt. -/
def rechtzeitig (bescheid rechtskraft : Datum) (f : Feststellung) (altOhneListe ausgenommen : Bool)
    (tag : Datum) : Option Wertung :=
  (pflichten bescheid rechtskraft f altOhneListe ausgenommen).map fun p =>
    if Datum.lt tag rechtskraft then .ja else (fristEnde rechtskraft p).rechtzeitig tag.toTag

/-- Die Monate des § 3 sind die des Moduls `Gefaehrlichkeit` (sechs, erneut drei), für jede Rechtskraft ab dem
    1. Juni 2023 und ohne Ausnahme nach § 7. -/
theorem monate_wie_nachweisfrist (b r : Datum) (h : giltAm r = true) (a : Bool) :
    (pflichten b r .erste a false).map (·.monate) = some (Gefaehrlichkeit.nachweisfrist false) ∧
    (pflichten b r .erneutBiss a false).map (·.monate) = some (Gefaehrlichkeit.nachweisfrist true) := by
  simp [pflichten, h, Gefaehrlichkeit.nachweisfrist]

/-- Nach der erneuten Feststellung wegen eines Bisses ist keine neue Beschreibung verlangt, auch nicht bei
    einem alten Hund. -/
theorem erneut_biss_nur_sachkunde (b r : Datum) (h : giltAm r = true) (a : Bool) :
    pflichten b r .erneutBiss a false = some ⟨3, false, true, .nein⟩ := by
  simp [pflichten, h]

/-- Erneute Tatsachen nur nach Abs 1 Z 2: nicht geregelt. -/
theorem erneut_zucht_nicht_geregelt (b r : Datum) (a x : Bool) : pflichten b r .erneutNurZucht a x = none := by
  unfold pflichten
  split <;> rfl

/-- § 13 Abs 10: Liegt der Bescheid nicht nach dem 1. Juni 2023, wohl aber die Rechtskraft, sind die
    zusätzlichen Angaben beim alten Hund offen. -/
theorem zusatz_offen_dazwischen (b r : Datum) (h : giltAm r = true) (hb : Datum.lt inkraft b = false)
    (hr : Datum.lt inkraft r = true) :
    (pflichten b r .erste true false).map (·.angabenUndVersicherung) = some .offen := by
  simp [pflichten, h, nachInkraft, hb, hr, Wertung.und, Wertung.ofBool]

/-- Beide Seiten der Grenzen: Rechtskraft am 31. Mai 2023 (vor dem Inkrafttreten) und am 1. Juni 2023 (noch
    kein Zusatz nach § 13 Abs 10); Bescheid am 2. Juni 2023 (Zusatz); Bescheid am 30. Mai, Rechtskraft am
    27. Juni 2023 (offen); Rechtskraft am 31. August 2026 mit drei Monaten (Ende am 30. November 2026, ein
    Montag); Rechtskraft am 24. Juni 2026 mit sechs Monaten: Der 24. Dezember 2026 rückt nach § 33 Abs 2 AVG
    (auf Montag, den 28. Dezember), nach Art 5 EuFrÜb nicht, dazwischen offen. -/
example :
    pflichten ⟨2023, 5, 2⟩ ⟨2023, 5, 31⟩ .erste true false = none ∧
    pflichten ⟨2023, 5, 3⟩ ⟨2023, 6, 1⟩ .erste true false = some ⟨6, true, true, .nein⟩ ∧
    pflichten ⟨2023, 6, 2⟩ ⟨2023, 6, 30⟩ .erste true false = some ⟨6, true, true, .ja⟩ ∧
    pflichten ⟨2023, 5, 30⟩ ⟨2023, 6, 27⟩ .erste true false = some ⟨6, true, true, .offen⟩ ∧
    pflichten ⟨2023, 5, 30⟩ ⟨2023, 6, 27⟩ .erste false false = some ⟨6, true, true, .nein⟩ ∧
    pflichten ⟨2026, 8, 1⟩ ⟨2026, 8, 31⟩ .erneutBiss false false = some ⟨3, false, true, .nein⟩ ∧
    pflichten ⟨2026, 8, 1⟩ ⟨2026, 8, 31⟩ .erneutBiss false true = none ∧
    pflichten ⟨2026, 8, 1⟩ ⟨2026, 8, 31⟩ .erneutNurZucht false false = none ∧
    rechtzeitig ⟨2026, 8, 1⟩ ⟨2026, 8, 31⟩ .erneutBiss false false ⟨1999, 1, 1⟩ = some .ja ∧
    rechtzeitig ⟨2026, 8, 1⟩ ⟨2026, 8, 31⟩ .erneutBiss false false ⟨2026, 11, 30⟩ = some .ja ∧
    rechtzeitig ⟨2026, 8, 1⟩ ⟨2026, 8, 31⟩ .erneutBiss false false ⟨2026, 12, 1⟩ = some .nein ∧
    rechtzeitig ⟨2026, 5, 25⟩ ⟨2026, 6, 24⟩ .erste false false ⟨2026, 12, 24⟩ = some .ja ∧
    rechtzeitig ⟨2026, 5, 25⟩ ⟨2026, 6, 24⟩ .erste false false ⟨2026, 12, 28⟩ = some .offen ∧
    rechtzeitig ⟨2026, 5, 25⟩ ⟨2026, 6, 24⟩ .erste false false ⟨2026, 12, 29⟩ = some .nein := by
  decide +kernel

/-! ## § 4 Abs 2, § 7, § 13 Abs 5 und 8, § 5 der Verordnung: Sachkunde für einen weiteren Hund -/

/-- Womit die Sachkunde schon nachgewiesen ist. -/
structure Nachweislage where
  /-- § 4 Abs 2: allgemeine Sachkunde schon einmal erworben. -/
  erworben : Bool
  /-- § 13 Abs 8: Bestätigung nach der alten Verordnung; zählt für die erweiterte Sachkunde nur, wenn sie zu
      diesem Hund gehört. -/
  alteBestaetigung : Bool
  /-- § 5 Abs 1 der Verordnung: eine der genannten Ausbildungen oder Prüfungen (etwa BH-Prüfung,
      Jagdhundeprüfung, Studium der Veterinärmedizin). -/
  anerkannt : Bool
  /-- § 5 Abs 2 der Verordnung: Ausbildung oder Prüfung nach vergleichbaren, gleichwertigen Vorschriften. -/
  gleichwertig : Wertung := .offen
  deriving DecidableEq, Repr

/-- Ist die allgemeine Sachkunde nachgewiesen? -/
def Nachweislage.allgemein (n : Nachweislage) : Wertung :=
  Wertung.oder (Wertung.ofBool (n.erworben || n.alteBestaetigung || n.anerkannt)) n.gleichwertig

/-- Erforderliche Stunden für die Meldung eines Hundes. -/
structure Stunden where
  /-- Allgemeine Sachkunde (§ 4 Abs 4); `none`, wenn die Gleichwertigkeit offen ist oder (alter Hund, der erst
      später als auffällig festgestellt wurde) der Text nicht sagt, ob sie nötig ist (Lesart 7). -/
  allgemein : Option Nat
  /-- Erweiterte Sachkunde mit diesem Hund (§ 4 Abs 6), ohne Erleichterungen der §§ 8 und 9 der Verordnung. -/
  erweitert : Nat
  deriving DecidableEq, Repr

/-- § 4 Abs 1 Z 5 und Abs 2, §§ 7, 13 Abs 5 und 8, § 5 der Verordnung: Stunden, die am `tag` für die Meldung
    noch zu absolvieren sind. `listenOderAuffaellig`: Hund nach § 2 oder § 3. `altOhneListe`: schon vor dem
    1. Juni 2023 gehalten und damals weder nach § 2 noch nach § 3 erfasst; zusammen mit `listenOderAuffaellig` der
    alte Hund, der erst danach als auffällig festgestellt wurde (§ 13 Abs 10, Lesart 7). `ausgenommen`: Ausnahme nach § 7. `none`: vor dem 1. Juni 2023, oder der
    Hund ist nach § 13 Abs 5 nicht zu melden. -/
def stunden (tag : Datum) (listenOderAuffaellig altOhneListe ausgenommen : Bool) (n : Nachweislage) :
    Option Stunden :=
  if !giltAm tag then none
  else if ausgenommen then some ⟨some 0, 0⟩
  else if altOhneListe && !listenOderAuffaellig then none
  else some
    ⟨match n.allgemein with
      | .ja => some 0
      | .nein => if altOhneListe then none else some Fuehren.allgemeineSachkundeStunden
      | .offen => none,
     if listenOderAuffaellig && !n.alteBestaetigung then Fuehren.erweiterteSachkundeStunden else 0⟩

/-- § 7: Liegt eine Ausnahme vor, verlangen §§ 2 bis 6 weder Sachkunde noch Versicherungsnachweis, und § 3
    löst keine Fristen aus. -/
theorem ausnahme_keine_pflichten (t b : Datum) (l a : Bool) (n : Nachweislage) (f : Feststellung)
    (h : giltAm t = true) :
    stunden t l a true n = some ⟨some 0, 0⟩ ∧ pflichten b t f a true = none := by
  simp [stunden, pflichten, h]

/-- § 4 Abs 2: Wer die allgemeine Sachkunde erworben hat, braucht sie für keinen weiteren Hund. -/
theorem allgemeine_nur_einmal (t : Datum) (l : Bool) (n : Nachweislage) (h : giltAm t = true)
    (he : n.erworben = true) : (stunden t l false false n).map (·.allgemein) = some (some 0) := by
  obtain ⟨e, a, k, g⟩ := n
  cases he
  cases g <;> simp [stunden, h, Nachweislage.allgemein, Wertung.oder, Wertung.ofBool]

/-- § 4 Abs 2 nennt nur lit a: Die erweiterte Sachkunde hängt nicht davon ab, ob die allgemeine schon
    erworben ist. -/
theorem erweiterte_je_hund (t : Datum) (l a x : Bool) (n : Nachweislage) :
    (stunden t l a x { n with erworben := true }).map (·.erweitert) =
      (stunden t l a x { n with erworben := false }).map (·.erweitert) := by
  unfold stunden
  split
  · rfl
  · split
    · rfl
    · split <;> rfl

/-- Weiterer gewöhnlicher Hund: nichts; weiterer Listenhund: zehn Stunden; BH-Prüfung; alte Bestätigung; offene
    Gleichwertigkeit; alter gewöhnlicher Hund, alter Hund, der erst später auffällig wurde (allgemeine Sachkunde nicht
    entschieden, außer sie ist schon erworben), Ausnahme und die Zeit vor dem 1. Juni 2023. -/
example :
    let neu : Nachweislage := ⟨false, false, false, .nein⟩
    stunden ⟨2026, 12, 23⟩ false false false { neu with erworben := true } = some ⟨some 0, 0⟩ ∧
    stunden ⟨2026, 12, 23⟩ true false false { neu with erworben := true } = some ⟨some 0, 10⟩ ∧
    stunden ⟨2026, 12, 23⟩ true false false neu = some ⟨some 3, 10⟩ ∧
    stunden ⟨2026, 12, 23⟩ false false false { neu with anerkannt := true } = some ⟨some 0, 0⟩ ∧
    stunden ⟨2026, 12, 23⟩ true false false { neu with alteBestaetigung := true } = some ⟨some 0, 0⟩ ∧
    stunden ⟨2026, 12, 23⟩ false false false { neu with gleichwertig := .offen } = some ⟨none, 0⟩ ∧
    stunden ⟨2026, 12, 23⟩ false true false neu = none ∧
    stunden ⟨2026, 12, 23⟩ true true false neu = some ⟨none, 10⟩ ∧
    stunden ⟨2026, 12, 23⟩ true true false { neu with erworben := true } = some ⟨some 0, 10⟩ ∧
    stunden ⟨2026, 12, 23⟩ true true true neu = some ⟨some 0, 0⟩ ∧
    stunden ⟨2023, 6, 1⟩ false false false neu = some ⟨some 3, 0⟩ ∧
    stunden ⟨2023, 5, 31⟩ false false false neu = none := by
  decide

/-! ## §§ 8 und 9 der Verordnung: Erleichterungen bei der erweiterten Sachkunde -/

/-- Was der speziell geschulten Person bzw. der Behörde nachgewiesen wird. -/
structure Vorbildung where
  /-- Hund mit erhöhtem Gefährdungspotential (§ 2 NÖ Hundehaltegesetz). -/
  gefaehrdungspotential : Bool
  /-- § 8 Abs 2: vergleichbare Ausbildung mit diesem Hund, die den Anforderungen nach § 6 entspricht. -/
  vergleichbar : Wertung := .offen
  /-- § 8 Abs 3: die Ausbildung nach § 6 bereits mit einem anderen derartigen Hund absolviert. -/
  mitAnderemHund : Bool
  /-- § 9: Ausbildung mit diesem Hund nach vergleichbaren, gleichwertigen Vorschriften. -/
  gleichwertig : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 9: Die Ausbildung nach § 6 ist gar nicht erforderlich. -/
def entbehrlich (v : Vorbildung) : Wertung := Wertung.und (Wertung.ofBool v.gefaehrdungspotential) v.gleichwertig

/-- § 8 Abs 2 und 3, § 9: Der theoretische Teil (zumindest vier Stunden) kann entfallen; wo die Ausbildung nach
    § 9 gar nicht erforderlich ist, entfällt er jedenfalls. -/
def theorieKannEntfallen (v : Vorbildung) : Wertung :=
  Wertung.oder (entbehrlich v)
    (Wertung.und (Wertung.ofBool v.gefaehrdungspotential) (Wertung.oder v.vergleichbar (Wertung.ofBool v.mitAnderemHund)))

/-- § 8 Abs 2, § 9: Der praktische Teil (zumindest sechs Stunden) kann entfallen; Abs 2 sagt „theoretischen
    oder des praktischen“, also nicht notwendig beide (Lesart: je Teil beurteilt). -/
def praxisKannEntfallen (v : Vorbildung) : Wertung :=
  Wertung.oder (entbehrlich v) (Wertung.und (Wertung.ofBool v.gefaehrdungspotential) v.vergleichbar)

/-- Die §§ 8 und 9 gelten nur bei erhöhtem Gefährdungspotential. -/
theorem ohne_gefaehrdung_keine_erleichterung (v : Vorbildung) (h : v.gefaehrdungspotential = false) :
    entbehrlich v = .nein ∧ theorieKannEntfallen v = .nein ∧ praxisKannEntfallen v = .nein := by
  obtain ⟨g, a, b, c⟩ := v
  cases h
  cases a <;> cases b <;> cases c <;> decide

/-- Eine Ausbildung mit einem anderen Hund allein (keine mit diesem) erlässt höchstens die Theorie. -/
theorem anderer_hund_nur_theorie (v : Vorbildung) (hg : v.gefaehrdungspotential = true)
    (hm : v.mitAnderemHund = true) (hv : v.vergleichbar = .nein) (hw : v.gleichwertig = .nein) :
    theorieKannEntfallen v = .ja ∧ praxisKannEntfallen v = .nein ∧ entbehrlich v = .nein := by
  obtain ⟨g, a, b, c⟩ := v
  cases hg; cases hm; cases hv; cases hw; decide

example :
    let v : Vorbildung := { gefaehrdungspotential := true, vergleichbar := .nein, mitAnderemHund := true, gleichwertig := .nein }
    theorieKannEntfallen v = .ja ∧ praxisKannEntfallen v = .nein ∧ entbehrlich v = .nein ∧
    theorieKannEntfallen { v with gefaehrdungspotential := false } = .nein ∧
    theorieKannEntfallen { v with mitAnderemHund := false } = .nein ∧
    theorieKannEntfallen { v with mitAnderemHund := false, vergleichbar := .offen } = .offen ∧
    praxisKannEntfallen { v with mitAnderemHund := false, gleichwertig := .ja } = .ja ∧
    entbehrlich { v with gleichwertig := .ja } = .ja := by
  decide

/-! ## § 4 Abs 8: Form der Haftpflichtversicherung -/

/-- § 4 Abs 8 Satz 2: Formen, mit denen der Pflicht entsprochen werden kann. -/
inductive Form where
  /-- Eigene Hundehaftpflichtversicherung. -/
  | hundehaftpflicht
  /-- Einschluss im Rahmen einer Haushaltsversicherung. -/
  | haushalt
  /-- Andere Versicherung; ob sie gleichartig ist, ist eine Wertung. -/
  | andere (gleichartig : Wertung)
  deriving DecidableEq, Repr

/-- § 4 Abs 8 Satz 2. -/
def Form.zulaessig : Form → Wertung
  | .hundehaftpflicht => .ja
  | .haushalt => .ja
  | .andere g => g

/-- Die Versicherung eines Hundes. -/
structure Versicherung where
  /-- Form nach Satz 2. -/
  form : Form
  /-- Versicherungssumme pro Hund in Cent, für Personen- und Sachschäden. -/
  summeCent : Nat
  /-- Lautet auf den Namen des Hundehalters oder der Hundehalterin. -/
  aufEigenenNamen : Bool
  /-- Abgeschlossen und aufrecht. -/
  aufrecht : Bool
  deriving DecidableEq, Repr

/-- § 4 Abs 8 Satz 1 und 2: Genügt die Versicherung am `tag`? `altListenhund`: Hund nach § 2 oder § 3, schon
    vor dem 1. Juni 2023 gehalten (§ 13 Abs 7). `altOhneListe`: anderer Hund,
    schon vor dem 1. Juni 2023 gehalten (§ 13 Abs 6). `ausgenommen`: Ausnahme nach § 7. `none`: keine Pflicht nach § 4
    (§ 7) oder früheres bzw. altes Recht, nicht modelliert. -/
def versicherungGenuegt (tag : Datum) (altListenhund altOhneListe ausgenommen : Bool) (v : Versicherung) :
    Option Wertung :=
  if giltAm tag && !ausgenommen && !(altListenhund && Datum.le tag ⟨2025, 6, 2⟩) then
    let w := Wertung.und (Wertung.ofBool (Fuehren.haftpflichtGenuegt v.summeCent && v.aufEigenenNamen && v.aufrecht))
      v.form.zulaessig
    some (if altOhneListe && Datum.le tag ⟨2025, 6, 2⟩ then Wertung.oder w .offen else w)
  else none

/-- Fehlt die Summe, der eigene Name oder der aufrechte Bestand, ist die Antwort nein, auch wenn die
    Gleichartigkeit offen ist (nicht für alte Hunde im Übergang nach § 13 Abs 6). -/
theorem versicherung_mangel_schlaegt_offen (t : Datum) (a x : Bool) (v : Versicherung) (w : Wertung)
    (h : versicherungGenuegt t a false x v = some w)
    (m : v.summeCent < Fuehren.mindestsumme ∨ v.aufEigenenNamen = false ∨ v.aufrecht = false) : w = .nein := by
  have hb : (Fuehren.haftpflichtGenuegt v.summeCent && v.aufEigenenNamen && v.aufrecht) = false := by
    rcases m with m | m | m
    · have : Fuehren.haftpflichtGenuegt v.summeCent = false := by
        simp [Fuehren.haftpflichtGenuegt]; omega
      simp [this]
    · simp [m]
    · simp [m]
  unfold versicherungGenuegt at h
  split at h
  · injection h with h
    rw [← h, hb]
    simp only [Bool.false_and, Bool.false_eq_true, ite_false]
    cases v.form.zulaessig <;> rfl
  · exact absurd h (by simp)

/-- Alle Voraussetzungen erfüllt und eine der genannten Formen oder gleichartig. -/
example :
    let v : Versicherung := ⟨.haushalt, 72500000, true, true⟩
    versicherungGenuegt ⟨2026, 12, 23⟩ false false false v = some .ja ∧
    versicherungGenuegt ⟨2026, 12, 23⟩ false false false { v with summeCent := 72499999 } = some .nein ∧
    versicherungGenuegt ⟨2026, 12, 23⟩ false false false { v with aufEigenenNamen := false } = some .nein ∧
    versicherungGenuegt ⟨2026, 12, 23⟩ false false false { v with form := .andere .offen } = some .offen ∧
    versicherungGenuegt ⟨2026, 12, 23⟩ false false false { v with form := .andere .offen, aufrecht := false } = some .nein ∧
    versicherungGenuegt ⟨2025, 6, 2⟩ true false false v = none ∧
    versicherungGenuegt ⟨2025, 6, 3⟩ true false false v = some .ja ∧
    versicherungGenuegt ⟨2023, 5, 31⟩ false false false v = none ∧
    versicherungGenuegt ⟨2026, 12, 23⟩ false false true v = none ∧
    versicherungGenuegt ⟨2025, 6, 2⟩ false true false v = some .ja ∧
    versicherungGenuegt ⟨2025, 6, 2⟩ false true false { v with summeCent := 0 } = some .offen ∧
    versicherungGenuegt ⟨2025, 6, 3⟩ false true false { v with summeCent := 0 } = some .nein := by
  decide

/-! ## § 13 Abs 6: Meldung des Versicherungsnachweises für alte Hunde ohne Liste -/

/-- Stand einer Meldung nach § 13 Abs 6. -/
structure Meldung where
  /-- Wahrt die Meldung an diesem Tag die Frist? -/
  rechtzeitig : Wertung
  /-- Ist ein Verstoß gegen die Meldepflicht nach § 10 Abs 1 strafbar? -/
  strafbar : Wertung
  deriving DecidableEq, Repr

/-- § 13 Abs 6 „bis zum 1. Juni 2025“: Der Nachweis wird der Gemeinde am Tag `gemeldetAm` gemeldet. Der 1. Juni 2025
    ist ein Sonntag; ob die Frist deshalb auf den 2. Juni rückt, sagt der Text nicht (wie Lesart 3 zu Abs 7), darum
    ist der 2. Juni `offen`. Ein Verstoß ist nach LVwG-S-1455/001-2026 nach keinem Tatbestand des § 10 Abs 1
    strafbar. `none`: keine Meldepflicht nach Abs 6 (Hund nicht alt und ohne Liste, oder Ausnahme nach § 7). -/
def meldungAbs6 (altOhneListe ausgenommen : Bool) (gemeldetAm : Datum) : Option Meldung :=
  if altOhneListe && !ausgenommen then
    some ⟨if Datum.le gemeldetAm ⟨2025, 6, 1⟩ then .ja else if Datum.le gemeldetAm ⟨2025, 6, 2⟩ then .offen else .nein,
      .nein⟩
  else none

/-- Die versäumte Meldung bleibt eine Pflichtverletzung ohne Strafe: An keinem Tag ist sie strafbar. -/
theorem meldung_abs6_nie_strafbar (a x : Bool) (t : Datum) (m : Meldung) (h : meldungAbs6 a x t = some m) :
    m.strafbar = .nein := by
  unfold meldungAbs6 at h
  split at h
  · cases h; rfl
  · cases h

/-- Beide Seiten des 1. Juni 2025 (Sonntag), und ohne Pflicht. -/
example :
    meldungAbs6 true false ⟨2025, 5, 31⟩ = some ⟨.ja, .nein⟩ ∧
    meldungAbs6 true false ⟨2025, 6, 1⟩ = some ⟨.ja, .nein⟩ ∧
    meldungAbs6 true false ⟨2025, 6, 2⟩ = some ⟨.offen, .nein⟩ ∧
    meldungAbs6 true false ⟨2025, 6, 3⟩ = some ⟨.nein, .nein⟩ ∧
    meldungAbs6 false false ⟨2025, 6, 1⟩ = none ∧
    meldungAbs6 true true ⟨2025, 6, 1⟩ = none := by
  decide

/-! ## § 10 Abs 1 Z 7: Meldung und Versicherung (LVwG-S-1455/001-2026) -/

/-- § 10 Abs 1 Z 7 mit § 4 Abs 8: Tatbestandsmäßig ist das Halten ohne ausreichende Versicherung; ob sie der
    Gemeinde gemeldet wurde (`_gemeldet`), ändert nichts (LVwG-S-1455/001-2026). `none` wie bei
    `versicherungGenuegt`: Für alte Listenhunde galt bis 2025 altes Recht (§ 13 Abs 7, § 10 Abs 1 Z 18). -/
def ohneVersicherungZ7 (tag : Datum) (altListenhund altOhneListe ausgenommen : Bool) (v : Versicherung)
    (_gemeldet : Bool) : Option Wertung :=
  (versicherungGenuegt tag altListenhund altOhneListe ausgenommen v).map Wertung.nicht

/-- Ausgewiesen (folgt aus der Definition): Die Meldung an die Gemeinde ist für Z 7 unerheblich, wie es
    ECLI:AT:LVWGNI:2026:LVwG.S.1455.001.2026 sagt. -/
theorem meldung_unerheblich (t : Datum) (a o x : Bool) (v : Versicherung) :
    ohneVersicherungZ7 t a o x v true = ohneVersicherungZ7 t a o x v false := rfl

/-- Der Sachverhalt der Entscheidung: alter gewöhnlicher Hund, ausreichend versichert, nicht gemeldet, hier mit
    Tatzeit 3. Juni 2025: nicht tatbestandsmäßig nach Z 7. Ohne ausreichende Summe wäre er es; bis 2. Juni 2025
    ist das offen (§ 13 Abs 6). -/
example :
    let v : Versicherung := ⟨.hundehaftpflicht, 150000000, true, true⟩
    ohneVersicherungZ7 ⟨2025, 6, 3⟩ false true false v false = some .nein ∧
    ohneVersicherungZ7 ⟨2025, 6, 3⟩ false true false { v with summeCent := 0 } true = some .ja ∧
    ohneVersicherungZ7 ⟨2025, 6, 2⟩ false true false { v with summeCent := 0 } true = some .offen := by
  decide

end AustrianLawLean.NOeHHG.Nachweise
