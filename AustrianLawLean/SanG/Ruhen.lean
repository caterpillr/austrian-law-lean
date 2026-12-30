import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Sanitätergesetz: Voraussetzungen, Entziehung, Ruhen, Erlöschen, Fortbildung (§§ 16, 25, 26, 50, 51)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Bundesrecht, Sanitätergesetz (SanG), Gesetzesnummer `20001744`, Fassung vom 30. Dezember 2026
(Abruf 30. 12. 2026): § 16 (`NOR40204912`), § 25 (`NOR40204913`), § 26 (`NOR40221520`), § 50 (`NOR40150029`),
§ 51 (`NOR40027492`), § 64 (`NOR40253491`). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

* **§ 16 Abs 1**: „Zur Ausübung von Tätigkeiten des Sanitäters sind Personen berechtigt, die 1. handlungsfähig in allen Belangen im Hinblick
  auf die Berufsausübung sind, 2. die für die Erfüllung der Pflichten des Sanitäters erforderliche gesundheitliche Eignung und
  Vertrauenswürdigkeit besitzen, 3. über die erforderlichen Sprachkenntnisse verfügen, 4. einen Qualifikationsnachweis (§§ 17 bis 21)
  erbringen, 5. Fortbildungen gemäß § 50 absolvieren und 6. Rezertifizierungen gemäß § 51 erfolgreich absolvieren.“
* **§ 16 Abs 2**: „Nicht vertrauenswürdig ist, wer wegen einer oder mehrerer mit Vorsatz begangener strafbarer Handlungen zu einer
  Freiheitsstrafe verurteilt wurde, solange die Verurteilung nicht getilgt ist und wenn nach der Eigenart der strafbaren Handlung und nach
  der Persönlichkeit des Verurteilten die Begehung der gleichen oder einer ähnlichen strafbaren Handlung bei Ausübung des Berufs bzw. der
  Tätigkeit zu befürchten ist.“
* **§ 25 Abs 1** (Entziehung durch die Bezirksverwaltungsbehörde): „wenn die Vertrauenswürdigkeit gemäß § 16 bereits anfänglich nicht gegeben
  war oder weggefallen ist.“
* **§ 26 Abs 1**: „Die Berechtigung zur Ausübung des Berufs und von Tätigkeiten des Sanitäters ruht, wenn 1. der Verpflichtung zur
  Fortbildung (§ 50) nicht nachgekommen wird, 2. eine rechtzeitige Rezertifizierung (§ 51 Abs. 1) nicht erfolgt ist oder 3. die
  arbeitsplatzbezogene gesundheitliche Eignung nicht mehr gegeben ist.“
* **§ 26 Abs 2**: „Die Berechtigung lebt wieder auf, wenn 1. der Verpflichtung zur Fortbildung (§ 50) im fehlenden Ausmaß nachträglich
  nachweislich nachgekommen wird und hierüber eine Erfolgskontrolle durch die Einrichtung gemäß § 23 Abs. 1 durchgeführt wurde, 2. eine
  Rezertifizierung (§ 51 Abs. 1) erfolgreich bestanden wurde und 3. die arbeitsplatzbezogene gesundheitliche Eignung wieder gegeben ist.“
* **§ 26 Abs 3**: „Die Berechtigung zur Ausübung des Berufs bzw. von Tätigkeiten des Sanitäters erlischt, wenn das Gesamtausmaß der
  nachzuholenden Fortbildungsstunden gemäß Abs. 1 Z 1 die Dauer von 100 Stunden übersteigt.“
* **§ 26 Abs 4**: „Abs. 1 Z 1 und 2 und Abs. 3 gelten nicht für den Einsatz von Sanitätern bei einer Pandemie.“
* **§ 50 Abs 1**: „innerhalb von jeweils zwei Jahren Fortbildungen in der Dauer von mindestens 16 Stunden zu besuchen.“
* **§ 51 Abs 1**: „Sanitäter sind verpflichtet, die Kenntnisse und Fertigkeiten im Bereich der Herz-Lungen-Wiederbelebung einschließlich der
  Defibrillation mit halbautomatischen Geräten binnen jeweils zwei Jahren durch einen qualifizierten Arzt überprüfen zu lassen.“
* **§ 51 Abs 5**: „Die Berechtigung zur Durchführung der besonderen Notfallkompetenz Intubation gemäß Abs. 3 ruht, wenn 1. eine rechtzeitige
  Überprüfung nicht erfolgt ist oder 2. eine Überprüfung nicht erfolgreich bestanden wurde.“
* **§ 64 Abs 9 Satz 1 und 2**: „§ 26 Abs. 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 16/2020 gilt nur im Rahmen der Bekämpfung der
  Ausbreitung des Erregers SARS-CoV-2 (COVID-19). Berechtigungen auf Grund dieser Bestimmung bestehen noch weiter, längstens bis zum Ablauf
  des 31. März 2021.“

## Geltungsbeginn

§ 16 lautet seit dem 1. Juli 2018 so (vorher „eigenberechtigt“, `NOR40078484`); `voraussetzungen` und `entziehung` geben vorher `none`.
§ 26 Abs 1 bis 3 standen schon am 1. Juli 2002 im Gesetz (`NOR40027467`, dort „körperliche oder geistige Eignung“, sonst gleich);
§ 26 Abs 4 seit dem 22. März 2020. § 50 Abs 1 und § 51 seit dem 1. Juli 2002 mit denselben Zahlen.

## Lesarten

* **§ 16 Abs 2 ist nicht abschließend:** Der Absatz nennt einen Fall der fehlenden Vertrauenswürdigkeit. Liegt er nicht vor, ist damit nicht
  gesagt, dass jemand vertrauenswürdig ist (`abs2NichtErfuellt`).
* **Nachzuholende Stunden (§ 26 Abs 3):** Je Zweijahreszeitraum die zu 16 fehlenden Stunden, über die Zeiträume summiert. Der Text sagt
  nicht, wie das Gesamtausmaß gebildet wird; ob eine Ausbildung nach § 55 Abs 2 mitzählt, ist nicht gerechnet.
* **Wiederaufleben (§ 26 Abs 2):** Die drei Ziffern sind mit „und“ verbunden; das Modell verlangt alle drei, auch wenn nur ein Grund zum Ruhen
  geführt hat (wo nichts nachzuholen ist, ist Z 1 erfüllt).
* **Pandemie (§ 26 Abs 4):** Nur COVID-19 und längstens bis zum 31. März 2021 (§ 64 Abs 9).

## Rechtsprechung

* **VwGH 25. 2. 2026, Ra 2024/11/0199** (ECLI:AT:VWGH:2026:RA2024110199.L01, zu § 16 Abs 1 Z 2 und Abs 2, § 25 Abs 1 SanG): »Der Tatbestand der "Vertrauenswürdigkeit" in § 16 Abs. 1 Z 2 und Abs. 2 SanG gleicht im Wesentlichen den genannten berufsrechtlichen Bestimmungen über die Vertrauenswürdigkeit«.
* **LVwG Niederösterreich 18. 11. 2024, LVwG-AV-1141/001-2024** (ECLI:AT:LVWGNI:2024:LVwG.AV.1141.001.2024, zu §§ 16 und 25 SanG): »Es sind demnach insbesondere strafbare Handlungen bei der Ausübung des Berufes, aber auch sonstige Straftaten geeignet, die Vertrauenswürdigkeit zu erschüttern, sofern sich darin ein Charakter manifestiert, der die Begehung strafbarer Handlungen bei der Ausübung des Berufes auch in Zukunft befürchten lässt«.
* Abfragen am 30. 12. 2026 unter ‚SanG‘ (VwGH 3 Rechtssätze, LVwG 12 Treffer, davon 10 gezeigt, Justiz 0): nichts zu § 26, § 50 und § 51.

## Spannungen

### Vertrauenswürdigkeit nach dem Gesetzeswortlaut und nach der Rechtsprechung
**Art:** Ergänzung

**Wortlaut:** § 16 Abs 2 SanG (`NOR40204912`) nennt die Verurteilung zu einer Freiheitsstrafe wegen Vorsatztaten, die nicht getilgt ist, wenn die
Wiederholung bei der Tätigkeit zu befürchten ist.

**Rechtsprechung:** LVwG Niederösterreich 18. 11. 2024, LVwG-AV-1141/001-2024: »Nach der stRsp des VwGH bedeutet Vertrauenswürdigkeit«, dass sich
die Patienten auf die Erfüllung der Berufspflichten verlassen können; auch sonstige Straftaten können sie erschüttern, wenn sich darin ein Charakter
zeigt, der solche Handlungen bei der Berufsausübung befürchten lässt.

**Modell:** `vertrauenAbs2` prüft nur den Fall des Abs 2 und nennt sein Fehlen nicht „vertrauenswürdig“; die Gesamtbeurteilung ist eine
Wertung (`entziehung`).

## Befunde

* **Vor dem siebten versäumten Zeitraum kann die Berechtigung wegen Fortbildungsstunden nicht erlöschen** (`erloschen_erst_ab_sieben`):
  Sechs ganz versäumte Zeiträume ergeben 96 Stunden, erst 112 übersteigen 100. Das gilt in der Lesart, dass je Zeitraum die zu
  16 fehlenden Stunden summiert werden.

## Nicht modelliert

* **§ 25 Abs 2 bis 7** (Ausweis, Wiedererteilung auf Antrag, Verständigungen, IMI).
* **§ 50 Abs 2 und 3, § 51 Abs 2, 4 und 6** (Bestätigung im Fortbildungspass, Ermöglichung der Überprüfung); **§ 51 Abs 3** ist die
  Überprüfung, auf die `intubationRuht` abstellt.
* **Die Zeiträume selbst** (wann ein Zweijahreszeitraum beginnt und endet): siehe `SanG.Berufsberechtigung`.

Zuordnung der übrigen Stellen:

* @nicht-modelliert p25/abs1/satz1: Örtliche Zuständigkeit der Bezirksverwaltungsbehörde.
* @nicht-modelliert p25/abs1/z1: Örtliche Zuständigkeit der Bezirksverwaltungsbehörde.
* @nicht-modelliert p25/abs1/z2: Örtliche Zuständigkeit der Bezirksverwaltungsbehörde.
* @nicht-modelliert p25/abs1/z3: Örtliche Zuständigkeit der Bezirksverwaltungsbehörde.
* @nicht-modelliert p25/abs1/z4: Örtliche Zuständigkeit der Bezirksverwaltungsbehörde.
* @nicht-modelliert p25/abs2: Einziehung des Ausweises bei der Entziehung: Folgepflicht ohne Frist oder Betrag.
* @nicht-modelliert p25/abs3: Wiedererteilung, wenn die Voraussetzungen wieder vorliegen: in diesem Paket nicht aufgenommen.
* @nicht-modelliert p25/abs4: Verständigungen zwischen Behörden und Gerichten.
* @nicht-modelliert p25/abs5: Verständigungen zwischen Behörden und Gerichten.
* @nicht-modelliert p25/abs6: Verständigungen zwischen Behörden und Gerichten.
* @nicht-modelliert p25/abs7: Verständigungen zwischen Behörden und Gerichten.
* @nicht-modelliert p50/abs2: Bestätigung der Fortbildung im Pass und Bescheid bei Verweigerung: Verfahren.
* @nicht-modelliert p50/abs3: Bestätigung der Fortbildung im Pass und Bescheid bei Verweigerung: Verfahren.
* @nicht-modelliert p51/abs1: Pflicht zur Rezertifizierung: ihr Versäumnis ist Eingabe (`rezertifizierungNichtRechtzeitig`).
* @nicht-modelliert p51/abs2: Eintragung der erfolgreichen Überprüfung im Fortbildungspass.
* @nicht-modelliert p51/abs4: Eintragung der erfolgreichen Überprüfung im Fortbildungspass.
* @nicht-modelliert p51/abs3: Überprüfung der Intubation: ihr Ergebnis ist Eingabe von `intubationRuht`.
* @nicht-modelliert p51/abs6: Pflicht des Dienstgebers, die Überprüfung zu ermöglichen: ohne Frist oder Betrag.
* @nicht-modelliert p64/abs2: Vorabverordnungen ab Kundmachung: betrifft nur den Verordnungsgeber.
* @nicht-modelliert p64/abs3: Inkrafttreten anderer Novellenbestimmungen; die Funktionen dieses Moduls hängen nicht daran.
* @nicht-modelliert p64/abs4: Inkrafttreten anderer Novellenbestimmungen; die Funktionen dieses Moduls hängen nicht daran.
* @nicht-modelliert p64/abs5: Inkrafttreten anderer Novellenbestimmungen; die Funktionen dieses Moduls hängen nicht daran.
* @nicht-modelliert p64/abs6: Inkrafttreten anderer Novellenbestimmungen; die Funktionen dieses Moduls hängen nicht daran.
* @nicht-modelliert p64/abs7: Inkrafttreten anderer Novellenbestimmungen; die Funktionen dieses Moduls hängen nicht daran.
* @nicht-modelliert p64/abs10: Inkrafttreten anderer Novellenbestimmungen; die Funktionen dieses Moduls hängen nicht daran.
* @nicht-modelliert p64/abs11: Inkrafttreten anderer Novellenbestimmungen; die Funktionen dieses Moduls hängen nicht daran.
* @nicht-modelliert p64/abs12: Inkrafttreten anderer Novellenbestimmungen; die Funktionen dieses Moduls hängen nicht daran.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 16, 25, 26, 50, 51 SanG (Ruhen, Entziehung, Fortbildung) | `erloschen_erst_ab_sieben`, `ruht_nie_ohne_grund`

namespace AustrianLawLean.SanG.Ruhen

open AustrianLawLean.Grundlagen

/-- Ergebnis des § 16 Abs 2. -/
inductive Vertrauen where
  | nichtVertrauenswuerdig
  | abs2NichtErfuellt
  | offen
  deriving DecidableEq, Repr

/-- § 16 Abs 2: Vorsatztat mit Freiheitsstrafe, nicht getilgt, Wiederholung bei der Tätigkeit zu befürchten.

@key p16/abs2 -/
def vertrauenAbs2 (vorsatzFreiheitsstrafe getilgt : Bool) (befuerchtung : Wertung.Wertung) : Vertrauen :=
  if !vorsatzFreiheitsstrafe || getilgt || befuerchtung = .nein then .abs2NichtErfuellt
  else if befuerchtung = .ja then .nichtVertrauenswuerdig
  else .offen

/-- § 16 Abs 1: die Voraussetzungen. -/
structure Voraussetzungen where
  handlungsfaehig : Wertung.Wertung
  gesundheit : Wertung.Wertung
  vertrauen : Wertung.Wertung
  sprache : Wertung.Wertung
  qualifikationsnachweis : Bool
  fortbildungen : Bool
  rezertifizierungen : Bool

/-- § 16 Abs 1: alle sechs Voraussetzungen (Fassung seit 1. Juli 2018).

@key p16/abs1
@key p64/abs8 -/
def voraussetzungen (stichtag : Datum) (v : Voraussetzungen) : Option Wertung.Wertung :=
  if Datum.lt stichtag ⟨2018, 7, 1⟩ then none
  else some <| Wertung.Wertung.und (Wertung.Wertung.und (Wertung.Wertung.und v.handlungsfaehig v.gesundheit) (Wertung.Wertung.und v.vertrauen v.sprache))
    (Wertung.Wertung.ofBool (v.qualifikationsnachweis && v.fortbildungen && v.rezertifizierungen))

/-- Folge des § 25. -/
inductive Entzug where
  /-- § 25 Abs 1: Die Behörde hat zu entziehen. -/
  | zuEntziehen
  | keinEntzugsgrund
  | offen
  deriving DecidableEq, Repr

/-- § 25 Abs 1: fehlt die Vertrauenswürdigkeit anfänglich oder ist sie weggefallen?

@key p25/abs1/s1 -/
def entziehung (stichtag : Datum) (vertrauenGegeben : Wertung.Wertung) : Option Entzug :=
  if Datum.lt stichtag ⟨2018, 7, 1⟩ then none
  else some <| match vertrauenGegeben with
    | .ja => .keinEntzugsgrund
    | .nein => .zuEntziehen
    | .offen => .offen

/-- Die drei Gründe des § 26 Abs 1. -/
structure Ruhensgruende where
  fortbildungVersaeumt : Bool
  rezertifizierungNichtRechtzeitig : Bool
  eignungWeggefallen : Wertung.Wertung

/-- § 26 Abs 4 und § 64 Abs 9: Einsatz bei der COVID-19-Pandemie bis 31. März 2021.

@key p26/abs4
@key p64/abs9 -/
def pandemieAusnahme (stichtag : Datum) (einsatzBeiPandemie : Bool) : Bool :=
  einsatzBeiPandemie && Datum.le ⟨2020, 3, 22⟩ stichtag && Datum.le stichtag ⟨2021, 3, 31⟩

/-- § 26 Abs 1 und 4: Ruht die Berechtigung am Tag `stichtag` für den Einsatz? Vor dem 1. Juli 2002 `none`.

@key p26/abs1
@key p64/abs1 -/
def ruht (stichtag : Datum) (einsatzBeiPandemie : Bool) (g : Ruhensgruende) : Option Wertung.Wertung :=
  if Datum.lt stichtag ⟨2002, 7, 1⟩ then none
  else
    let aus := pandemieAusnahme stichtag einsatzBeiPandemie
    some <| Wertung.Wertung.oder
      (Wertung.Wertung.ofBool (!aus && (g.fortbildungVersaeumt || g.rezertifizierungNichtRechtzeitig)))
      g.eignungWeggefallen

/-- § 26 Abs 2 und 3: Lebt die ruhende Berechtigung wieder auf? Bei mehr als 100 nachzuholenden Stunden ist sie
erloschen (Abs 3) und lebt nicht auf; die Ausnahme des Abs 4 betrifft nur den Pandemie-Einsatz bis 31. März 2021 und ist
hier nicht berücksichtigt. `nachgeholt` = im fehlenden Ausmaß nachgekommen (oder nichts
nachzuholen), `erfolgskontrolle` = durch die Einrichtung durchgeführt (nur nötig, wenn nachzuholen war).

@key p26/abs2 -/
def lebtWiederAuf (nachzuholen : Nat) (nachgeholtStunden : Nat) (erfolgskontrolle rezertifiziert : Bool)
    (eignungGegeben : Wertung.Wertung) : Wertung.Wertung :=
  Wertung.Wertung.und
    (Wertung.Wertung.ofBool (decide (nachzuholen ≤ 100) &&
      (nachzuholen = 0 || (decide (nachzuholen ≤ nachgeholtStunden) && erfolgskontrolle)) && rezertifiziert))
    eignungGegeben

/-- § 50 Abs 1: in einem Zweijahreszeitraum fehlende Stunden. -/
def fehlendeStunden (besucht : Nat) : Nat := 16 - besucht

/-- § 50 Abs 1: Fortbildungspflicht in einem Zeitraum erfüllt.

@key p50/abs1 -/
def fortbildungErfuellt (besucht : Nat) : Bool := decide (16 ≤ besucht)

/-- Gesamtausmaß der nachzuholenden Stunden über mehrere Zeiträume (Lesart: Summe der Fehlstunden). -/
def nachzuholen (besuchtJeZeitraum : List Nat) : Nat := (besuchtJeZeitraum.map fehlendeStunden).sum

/-- § 26 Abs 3 und 4: Erlischt die Berechtigung? Mehr als 100 nachzuholende Stunden. Der Pandemie-Einsatz (Abs 4) ist
als Parameter berücksichtigt.

@key p26/abs3 -/
def erloschen (stichtag : Datum) (einsatzBeiPandemie : Bool) (stunden : Nat) : Option Bool :=
  if Datum.lt stichtag ⟨2002, 7, 1⟩ then none
  else some (!pandemieAusnahme stichtag einsatzBeiPandemie && decide (100 < stunden))

/-- § 51 Abs 5: Ruht die Berechtigung zur Intubation? `ueberprueft` ist rechtzeitig überprüft, `bestanden` bestanden.

@key p51/abs5 -/
def intubationRuht (rechtzeitigUeberprueft bestanden : Bool) : Bool := !rechtzeitigUeberprueft || !bestanden

/-! ## Beispiele an beiden Seiten der Grenzen -/

example : vertrauenAbs2 true false .ja = .nichtVertrauenswuerdig := by decide
example : vertrauenAbs2 true true .ja = .abs2NichtErfuellt := by decide
example : vertrauenAbs2 false false .ja = .abs2NichtErfuellt := by decide
example : vertrauenAbs2 true false .nein = .abs2NichtErfuellt := by decide
example : vertrauenAbs2 true false .offen = .offen := by decide

def beispielVoraussetzungen : Voraussetzungen := ⟨.ja, .ja, .ja, .ja, true, true, true⟩

example : voraussetzungen ⟨2027, 1, 1⟩ beispielVoraussetzungen = some .ja := by decide
example : voraussetzungen ⟨2027, 1, 1⟩ { beispielVoraussetzungen with sprache := .offen } = some .offen := by decide
example : voraussetzungen ⟨2027, 1, 1⟩ { beispielVoraussetzungen with fortbildungen := false, sprache := .offen } = some .nein := by decide
example : voraussetzungen ⟨2018, 6, 30⟩ beispielVoraussetzungen = none := by decide
example : voraussetzungen ⟨2018, 7, 1⟩ beispielVoraussetzungen = some .ja := by decide
example : entziehung ⟨2027, 1, 1⟩ .nein = some .zuEntziehen := by decide
example : entziehung ⟨2027, 1, 1⟩ .ja = some .keinEntzugsgrund := by decide
example : entziehung ⟨2027, 1, 1⟩ .offen = some .offen := by decide
example : entziehung ⟨2018, 6, 30⟩ .nein = none := by decide

example : ruht ⟨2027, 1, 1⟩ false ⟨true, false, .nein⟩ = some .ja := by decide
example : ruht ⟨2027, 1, 1⟩ false ⟨false, true, .nein⟩ = some .ja := by decide
example : ruht ⟨2027, 1, 1⟩ false ⟨false, false, .ja⟩ = some .ja := by decide
example : ruht ⟨2027, 1, 1⟩ false ⟨false, false, .nein⟩ = some .nein := by decide
example : ruht ⟨2027, 1, 1⟩ false ⟨false, false, .offen⟩ = some .offen := by decide
example : ruht ⟨2002, 6, 30⟩ false ⟨true, true, .ja⟩ = none := by decide
/-- COVID: am 31. März 2021 ruht wegen versäumter Fortbildung nichts, am 1. April 2021 wieder. -/
example : ruht ⟨2021, 3, 31⟩ true ⟨true, true, .nein⟩ = some .nein := by decide
example : ruht ⟨2021, 4, 1⟩ true ⟨true, true, .nein⟩ = some .ja := by decide
example : ruht ⟨2020, 3, 21⟩ true ⟨true, true, .nein⟩ = some .ja := by decide
example : ruht ⟨2021, 3, 31⟩ true ⟨true, true, .ja⟩ = some .ja := by decide

example : lebtWiederAuf 16 16 true true .ja = .ja := by decide
example : lebtWiederAuf 100 100 true true .ja = .ja := by decide
example : lebtWiederAuf 101 101 true true .ja = .nein := by decide
example : lebtWiederAuf 16 15 true true .ja = .nein := by decide
example : lebtWiederAuf 16 16 false true .ja = .nein := by decide
example : lebtWiederAuf 16 16 true false .ja = .nein := by decide
example : lebtWiederAuf 0 0 false true .ja = .ja := by decide
example : lebtWiederAuf 0 0 false true .offen = .offen := by decide
example : lebtWiederAuf 0 0 false true .nein = .nein := by decide

example : fortbildungErfuellt 16 = true := by decide
example : fortbildungErfuellt 15 = false := by decide
example : nachzuholen [0, 16, 6] = 26 := by decide
example : erloschen ⟨2027, 1, 1⟩ false 100 = some false := by decide
example : erloschen ⟨2027, 1, 1⟩ false 101 = some true := by decide
example : erloschen ⟨2021, 1, 1⟩ true 101 = some false := by decide
example : erloschen ⟨2002, 6, 30⟩ false 101 = none := by decide
example : intubationRuht true true = false := by decide
example : intubationRuht false true = true := by decide
example : intubationRuht true false = true := by decide

/-! ## Sätze -/

/-- § 26 Abs 3: Wer höchstens sechs Zeiträume hat, hat höchstens 96 nachzuholende Stunden; wegen Fortbildung erlischt
die Berechtigung dann nicht. -/
theorem erloschen_erst_ab_sieben (stichtag : Datum) (h : Datum.lt stichtag ⟨2002, 7, 1⟩ = false) (p : Bool) (l : List Nat)
    (hl : l.length ≤ 6) : erloschen stichtag p (nachzuholen l) = some false := by
  have key : ∀ m : List Nat, nachzuholen m ≤ 16 * m.length := by
    intro m
    induction m with
    | nil => simp [nachzuholen]
    | cons a r ih =>
      simp only [nachzuholen, List.map_cons, List.sum_cons, List.length_cons, fehlendeStunden] at ih ⊢
      omega
  have hk := key l
  have : ¬ 100 < nachzuholen l := by omega
  simp [erloschen, h, this]

example : erloschen ⟨2027, 1, 1⟩ false (nachzuholen [0, 0, 0, 0, 0, 0]) = some false :=
  erloschen_erst_ab_sieben ⟨2027, 1, 1⟩ (by decide) false [0, 0, 0, 0, 0, 0] (by decide)

/-- Sieben ganz versäumte Zeiträume (112 Stunden) übersteigen 100. -/
example : erloschen ⟨2027, 1, 1⟩ false (nachzuholen [0, 0, 0, 0, 0, 0, 0]) = some true := by decide

/-- § 26 Abs 1: Ohne Versäumnis und mit erhaltener Eignung ruht nichts, an keinem Tag seit dem 1. Juli 2002. -/
theorem ruht_nie_ohne_grund (stichtag : Datum) (h : Datum.lt stichtag ⟨2002, 7, 1⟩ = false) (p : Bool) :
    ruht stichtag p ⟨false, false, .nein⟩ = some .nein := by
  simp [ruht, h, Wertung.Wertung.ofBool, Wertung.Wertung.oder]

example : ruht ⟨2030, 1, 1⟩ true ⟨false, false, .nein⟩ = some .nein := ruht_nie_ohne_grund ⟨2030, 1, 1⟩ (by decide) true

end AustrianLawLean.SanG.Ruhen
