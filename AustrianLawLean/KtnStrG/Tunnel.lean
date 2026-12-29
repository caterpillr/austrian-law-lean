import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Straßengesetz 2017: Videoüberwachung in Tunneln und Galerien (§ 63a)

Fassung: RIS, Landesrecht Kärnten, Stichtag 28. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000303. § 63a `LKT40018170` (ab 1. 7. 2023).
Zitate (RIS, Landesrecht Kärnten):
* **§ 63a Abs 1:** „Der Straßenerhalter einer Landesstraße ist berechtigt, Tunnels und Galerien mittels bildverarbeitenden technischen Einrichtungen nach Maßgabe der Abs. 2 bis 8 zu überwachen (Videoüberwachung), wenn dies zur Erkennung, Beurteilung und Beseitigung von allfälligen Gefahrensituationen im Tunnel oder in der Galerie erforderlich ist.“
* **§ 63a Abs 3:** „Werden die erhobenen personenbezogenen Daten aufgezeichnet, so sind sie spätestens nach Ablauf von 72 Stunden, gerechnet vom Zeitpunkt der erstmaligen Aufzeichnung, zu löschen oder es sind die betroffenen Personen und das Fahrzeugkennzeichen unerkennbar zu machen. Der Abs. 6 bleibt unberührt.“
* **§ 63a Abs 4:** „Der Straßenerhalter darf die erhobenen personenbezogenen Daten jederzeit zur Echtzeitüberwachung verarbeiten. Die aufgezeichneten personenbezogenen Daten darf er nur verarbeiten, wenn anzunehmen ist, dass eine Gefahrensituation im Tunnel oder in der Galerie besteht.“
* **§ 63a Abs 5:** „Besteht im Tunnel oder in der Galerie eine Gefahrensituation, so dürfen die erhobenen personenbezogenen Daten in Echtzeit sowie die aufgezeichneten personenbezogenen Daten den Einsatzdiensten, insbesondere der Feuerwehr und der Rettung, in geeigneter Weise übermittelt werden.“
* **§ 63a Abs 6:** „Werden aufgezeichnete personenbezogene Daten verarbeitet (Abs. 4 und 5), so dürfen sie, gerechnet vom Zeitpunkt der erstmaligen Aufzeichnung, so lange aufbewahrt werden, als dies zur Erfüllung des im Abs. 1 genannten Zwecks erforderlich ist. Anschließend sind die aufgezeichneten personenbezogenen Daten unverzüglich zu löschen.“

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

VwGH-Rechtssätze, RIS-Normsuche vom 28. 12. 2026: `LStG Krnt 2017` § 63a 0 Treffer; OGH und VfGH nicht je Paragraph abgefragt.

## Geltungsbeginn

§ 63a steht seit 1. 7. 2023 im Gesetz (LGBl. Nr. 44/2023); für frühere Tage sagen die Funktionen `none`.

## Befunde

* **Ohne Verarbeitung im Gefahrenfall müssen Aufzeichnungen nach spätestens 72 Stunden gelöscht oder unkenntlich gemacht werden
  (`nach_72_stunden_weg`).**
* **Wurde eine Aufzeichnung verarbeitet, ist ihre Aufbewahrung nicht mehr erforderlich und sind 72 Stunden noch nicht um, sagt der
  Wortlaut nicht klar, ob sofort zu löschen ist (Abs 3 Satz 2, Abs 6 Satz 2); das Modell sagt `offen`.**

## Nicht modelliert

* § 63a Abs 7 (Sicherung und Protokoll), Abs 8 (Erkennbarmachung), Abs 9 (Übertragung an Dritte).
* Datenschutzrecht außerhalb des § 63a (DSGVO, DSG).

Zuordnung der übrigen Stellen:
* @nicht-modelliert 20000303/p63a/abs7: Sicherungs- und Protokollpflicht ohne Zahl
* @nicht-modelliert 20000303/p63a/abs8: Erkennbarmachung durch geeignete Maßnahmen
* @nicht-modelliert 20000303/p63a/abs9: Übertragung an Dritte mit Gewährleistungspflichten
-/

-- Modultabelle: § 63a Kärntner Straßengesetz 2017 (Tunnelvideo: Zulässigkeit, 72-Stunden-Löschung, Übermittlung an Einsatzdienste) | `nach_72_stunden_weg`

namespace AustrianLawLean.KtnStrG.Tunnel

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Inkrafttreten des § 63a (LGBl. Nr. 44/2023). -/
def abJuli2023 : Datum := ⟨2023, 7, 1⟩

/-- 72 Stunden in Minuten. -/
def fristMinuten : Nat := 72 * 60

/-- **§ 63a Abs 1:** Darf der Erhalter dieser Straße den Tunnel überwachen? Nur für Landesstraßen geregelt (`landesstrasse = false`:
    `offen`, das Gesetz nennt dort nichts) und nur, wenn die Überwachung zum Erkennen, Beurteilen und Beseitigen von Gefahren
    erforderlich ist.
    @key 20000303/p63a/abs1 -/
def ueberwachenErlaubt (stichtag : Datum) (landesstrasse : Bool) (erforderlich : Wertung) : Option Wertung :=
  if Datum.lt stichtag abJuli2023 then none
  else some (if landesstrasse then erforderlich else .offen)

/-- Was mit einer Aufzeichnung zu geschehen ist. -/
inductive Speicherung where
  /-- Sie darf (noch) aufbewahrt werden. -/
  | erlaubt
  /-- Sie ist zu löschen, oder Personen und Kennzeichen sind unkenntlich zu machen (Abs 3). -/
  | loeschenOderUnkenntlich
  /-- Sie ist unverzüglich zu löschen (Abs 6 Satz 2; dort ist kein Unkenntlichmachen genannt). -/
  | loeschen
  /-- Der Wortlaut entscheidet nicht. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 63a Abs 3 und 6:** Darf die Aufzeichnung `minuten` nach der erstmaligen Aufzeichnung noch in erkennbarer Form vorhanden sein?
    `verarbeitet` heißt: nach Abs 4 oder 5 wegen einer Gefahrensituation verarbeitet.
    @key 20000303/p63a/abs3
    @key 20000303/p63a/abs6 -/
def speicherung (stichtag : Datum) (minuten : Nat) (verarbeitet : Bool) (nochErforderlich : Wertung) : Option Speicherung :=
  if Datum.lt stichtag abJuli2023 then none
  else some (
    if !verarbeitet then (if minuten ≤ fristMinuten then .erlaubt else .loeschenOderUnkenntlich)
    else match nochErforderlich with
      | .ja => .erlaubt
      | .nein => if minuten ≤ fristMinuten then .offen else .loeschen
      | .offen => .offen)

/-- **§ 63a Abs 2 und 4 Satz 2:** Darf der Erhalter die Aufzeichnung ansehen oder sonst verarbeiten? Nur, wenn anzunehmen ist, dass
    eine Gefahrensituation besteht, die Überwachung nach Abs 1 erlaubt ist (`ueberwachenErlaubt`) und die Verarbeitung dem Zweck des
    Abs 1 dient.
    @key 20000303/p63a/abs2
    @key 20000303/p63a/abs4 -/
def aufzeichnungVerarbeiten (stichtag : Datum) (landesstrasse : Bool) (erforderlich gefahrAnzunehmen zweckDesAbs1 : Wertung) :
    Option Wertung :=
  (ueberwachenErlaubt stichtag landesstrasse erforderlich).map fun erlaubt => und erlaubt (und gefahrAnzunehmen zweckDesAbs1)

/-- **§ 63a Abs 4 Satz 1:** Die Echtzeitüberwachung ist jederzeit erlaubt, soweit die Überwachung nach Abs 1 erlaubt ist. -/
def echtzeit (stichtag : Datum) (landesstrasse : Bool) (erforderlich : Wertung) : Option Wertung :=
  ueberwachenErlaubt stichtag landesstrasse erforderlich

/-- **§ 63a Abs 5:** Dürfen die Daten den Einsatzdiensten übermittelt werden? Abs 5 erlaubt es, wenn im Tunnel eine
    Gefahrensituation besteht und die Überwachung nach Abs 1 erlaubt ist; ohne Gefahrensituation sagt Abs 5 nichts (`offen`).
    @key 20000303/p63a/abs5 -/
def anEinsatzdienste (stichtag : Datum) (landesstrasse : Bool) (erforderlich gefahrBesteht : Wertung) : Option Wertung :=
  (ueberwachenErlaubt stichtag landesstrasse erforderlich).map fun erlaubt =>
    und erlaubt (if gefahrBesteht = .ja then .ja else .offen)

/-! ## Sätze -/

/-- Am Stichtag des Satzes, für jede Aufzeichnung ohne Verarbeitung im Gefahrenfall: nach Ablauf der 72 Stunden ist sie zu löschen oder unkenntlich zu
    machen. -/
theorem nach_72_stunden_weg (m : Nat) (w : Wertung) (h : 72 * 60 < m) :
    speicherung ⟨2026, 6, 1⟩ m false w = some .loeschenOderUnkenntlich := by
  have ht : Datum.lt ⟨2026, 6, 1⟩ abJuli2023 = false := by decide
  have hn : ¬ m ≤ fristMinuten := by unfold fristMinuten; omega
  simp [speicherung, ht, hn]

/-- Am Stichtag des Satzes darf sie bis zur Grenze in erkennbarer Form bleiben. -/
theorem bis_72_stunden_erlaubt (m : Nat) (w : Wertung) (h : m ≤ 72 * 60) :
    speicherung ⟨2026, 6, 1⟩ m false w = some .erlaubt := by
  have ht : Datum.lt ⟨2026, 6, 1⟩ abJuli2023 = false := by decide
  have hn : m ≤ fristMinuten := h
  simp [speicherung, ht, hn]

example : speicherung ⟨2026, 6, 1⟩ (72 * 60 + 1) false .ja = some .loeschenOderUnkenntlich :=
  nach_72_stunden_weg _ _ (by decide)
example : speicherung ⟨2026, 6, 1⟩ (72 * 60) false .nein = some .erlaubt := bis_72_stunden_erlaubt _ _ (by decide)

example : ueberwachenErlaubt ⟨2026, 6, 1⟩ true .ja = some .ja := by decide
example : ueberwachenErlaubt ⟨2026, 6, 1⟩ true .nein = some .nein := by decide
example : ueberwachenErlaubt ⟨2026, 6, 1⟩ false .ja = some .offen := by decide
example : ueberwachenErlaubt ⟨2023, 6, 30⟩ true .ja = none := by decide
example : speicherung ⟨2026, 6, 1⟩ 100000 true .ja = some .erlaubt := by decide
example : speicherung ⟨2026, 6, 1⟩ 100000 true .nein = some .loeschen := by decide
example : speicherung ⟨2026, 6, 1⟩ 60 true .nein = some .offen := by decide
example : speicherung ⟨2026, 6, 1⟩ (72 * 60) true .nein = some .offen := by decide
example : speicherung ⟨2026, 6, 1⟩ (72 * 60 + 1) true .nein = some .loeschen := by decide
example : speicherung ⟨2026, 6, 1⟩ 60 true .offen = some .offen := by decide
example : speicherung ⟨2026, 6, 1⟩ 100000 true .offen = some .offen := by decide
example : speicherung ⟨2023, 6, 30⟩ 0 false .ja = none := by decide
example : aufzeichnungVerarbeiten ⟨2026, 6, 1⟩ true .ja .ja .ja = some .ja := by decide
example : aufzeichnungVerarbeiten ⟨2026, 6, 1⟩ true .ja .nein .ja = some .nein := by decide
example : aufzeichnungVerarbeiten ⟨2026, 6, 1⟩ true .ja .ja .nein = some .nein := by decide
example : aufzeichnungVerarbeiten ⟨2026, 6, 1⟩ true .nein .ja .ja = some .nein := by decide
example : aufzeichnungVerarbeiten ⟨2026, 6, 1⟩ false .ja .ja .ja = some .offen := by decide
example : aufzeichnungVerarbeiten ⟨2023, 6, 30⟩ true .ja .ja .ja = none := by decide
example : echtzeit ⟨2026, 6, 1⟩ true .ja = some .ja := by decide
example : anEinsatzdienste ⟨2026, 6, 1⟩ true .ja .ja = some .ja := by decide
example : anEinsatzdienste ⟨2026, 6, 1⟩ true .ja .nein = some .offen := by decide
example : anEinsatzdienste ⟨2026, 6, 1⟩ true .nein .ja = some .nein := by decide
example : anEinsatzdienste ⟨2023, 6, 30⟩ true .ja .ja = none := by decide

end AustrianLawLean.KtnStrG.Tunnel
