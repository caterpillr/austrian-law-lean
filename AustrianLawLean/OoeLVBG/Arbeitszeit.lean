import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. LVBG: Dienstzeit, Pausen, Ruhezeiten, Nachtarbeit (§§ 23 Abs 2 bis 4, 23a bis 23f)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Oö. Landes-Vertragsbedienstetengesetz, Gesetzesnummer `10000420`, abgerufen am
26. Dezember 2026. Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. § 23 (`LOO40022560`), § 23a
(`LOO40000919`), § 23b (`LOO40000920`), § 23c (`LOO40000921`), § 23d (`LOO40000922`), § 23e (`LOO40000923`), § 23f (`LOO40011652`,
seit 1. Dezember 2011).

Zitate:
* **§ 23a Abs 1**: „Die Tagesdienstzeit darf 13 Stunden nicht überschreiten.“
* **§ 23a Abs 2**: „wenn die Ruhezeit des betroffenen Vertragsbediensteten innerhalb der nächsten 14 Kalendertage verlängert wird. Die
  Ruhezeit ist um das Ausmaß zu verlängern, um das der verlängerte Dienst 13 Stunden überstiegen hat.“
* **§ 23a Abs 3**: „Die Wochendienstzeit darf innerhalb eines Durchrechnungszeitraums von 17 Wochen im Durchschnitt 48 Stunden nicht
  überschreiten.“
* **§ 23a Abs 4**: „Über die Höchstgrenze gemäß Abs. 3 hinaus sind längere Dienstzeiten nur mit Zustimmung des Vertragsbediensteten
  zulässig.“
* **§ 23b Abs 1**: „Beträgt die Gesamtdauer der Tagesdienstzeit mehr als sechs Stunden, ist eine Ruhepause von einer halben Stunde
  außerhalb der Dienstzeit einzuräumen.“
* **§ 23c**: „eine ununterbrochene Ruhezeit von mindestens elf Stunden“
* **§ 23d Abs 1**: „eine ununterbrochene wöchentliche Ruhezeit (Wochenruhezeit) von mindestens 36 Stunden einschließlich der täglichen
  Ruhezeit“
* **§ 23d Abs 2**: „ist sie in der nächstfolgenden Kalenderwoche um jenes Ausmaß zu verlängern, um das sie unterschritten wurde.“
* **§ 23e Abs 1**: „darf je 24-Stunden-Zeitraum im Durchschnitt von 14 Kalendertagen acht Stunden nicht überschreiten.“
* **§ 23e Abs 2**: „darf in einem 24-Stunden-Zeitraum, während dessen sie Nachtarbeit verrichten, acht Stunden nicht überschreiten.“
* **§ 23f Abs 4**: „Für Vertragsbedienstete, die in Betrieben im Sinn des Art. 21 Abs. 2 B-VG beschäftigt sind, gelten die §§ 22a und
  23a bis 23e Abs. 1 und 2 nicht.“

## Geltungsbeginn

Jede Funktion nimmt den Tag des Dienstes (`stichtag`) und gibt vor dem Beginn `none`. §§ 23a bis 23e: Die Fassungen am 1. Jänner 2002
tragen dieselben Dokumentnummern wie die geltenden (LGBl. Nr. 23/2001); das Modell antwortet ab dem 1. Jänner 2002, für die Zeit
davor nicht. § 23f: ab der geltenden Fassung, dem 1. Dezember 2011.

## Rechtsprechung

Abgefragt am 26. 12. 2026 (‚Oö. LVBG §23a‘ bei Justiz, VwGH und LVwG; Suchworte ‚Oö. LVBG‘): kein Rechtssatz gefunden.

## Befunde

* **Leitende mit Pauschale und Betriebe sind ganz ausgenommen**, Kernaufgaben nur, soweit die Besonderheit zwingend entgegensteht
  (`ooe_ausnahmen_dienstzeit`).
* **Wer bei den Tätigkeiten des § 23a Abs 2 länger als 13 Stunden arbeitet, holt die Ruhe nach** (`ruhe_verlaengerung`).

## Lesarten

* „im Durchschnitt 48 Stunden“: die Summe der 17 Wochen höchstens 17 mal 48 Stunden; abwesende Wochen bleiben außer Betracht
  (§ 23a Abs 3 Satz 2), das Modell nimmt die zählenden Wochen als Eingabe.

## Nicht modelliert

* § 2 (Anwendungsbereich): Das Gesetz gilt für privatrechtlich Bedienstete des Landes, aber etwa nicht für
  Landesvertragslehrpersonen, Land- und Forstarbeiter, Bedienstete mit vereinbartem Kollektivvertrag, Lehrlinge, Ferialkräfte
  und Praktikum (Abs 2 und 3); Beamtinnen und Beamte fallen nicht darunter. Die Funktionen setzen voraus, dass es gilt.
* Verlängerter Dienstplan (§ 23 Abs 6), flexible Dienstzeit (§ 23 Abs 3), Schicht- und Wechseldienstplan (§ 23 Abs 4).
* § 23a Abs 5 (außergewöhnliche Ereignisse), § 23b Abs 1 Satz 2 (Teilung der Pause), Abs 2 (günstigere Regeln).
* § 23e Abs 3 (Wechsel auf Tagesarbeit), § 22a (§ 23f Abs 4), § 24 (Überstunden), § 25 (Bereitschaft).

Zuordnung der übrigen Stellen:

* @nicht-modelliert 10000420/p23a/abs5: abweichende Anordnungen bei außergewöhnlichen Ereignissen; unbestimmte Voraussetzungen.
* @nicht-modelliert 10000420/p23b/abs1/satz2: Teilung der Ruhepause im Interesse der Bediensteten: Wertung.
* @nicht-modelliert 10000420/p23b/abs2: günstigere Festlegungen in Dienstplänen.
* @nicht-modelliert 10000420/p23d/abs1/satz2: Lage der Wochenruhe am Sonntag: Wertung der wichtigen dienstlichen Gründe.
* @nicht-modelliert 10000420/p23e/abs2/satz2: Verordnungsermächtigung.
* @nicht-modelliert 10000420/p23e/abs3: Wechsel auf einen Arbeitsplatz ohne Nachtarbeit: Wertungen ohne Zahl.
* @nicht-modelliert 10000420/p23f/abs3: Pflicht zu größtmöglichem Schutz ohne bestimmbaren Inhalt.

-/

-- Modultabelle: §§ 23a bis 23f Oö. LVBG (Höchstdienstzeit, Pausen, Ruhezeiten, Nachtarbeit, Ausnahmen) | `tagesgrenze`, `ruhe_verlaengerung`, `ooe_ausnahmen_dienstzeit`

namespace AustrianLawLean.OoeLVBG.Arbeitszeit

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Ab diesem Tag antworten die Funktionen zu den §§ 23a bis 23e. -/
def geltungsbeginn : Datum := ⟨2002, 1, 1⟩

/-- Geltungsbeginn der gelesenen Fassung des § 23f. -/
def geltungsbeginn23f : Datum := ⟨2011, 12, 1⟩

/-- Der Wert `x`, wenn der Tag des Dienstes nicht vor dem `beginn` liegt, sonst `none`. -/
def ab {α : Type} (beginn stichtag : Datum) (x : α) : Option α := if Datum.lt stichtag beginn then none else some x

/-- Welche der §§ 23a bis 23e gelten (§ 23f). -/
structure Person where
  /-- Leitende Funktion, deren Mehrleistungen als abgegolten gelten (Abs 1): durch eine pauschalierte Nebengebühr (lit a) oder, wo
  das Oö. GG 2001 nicht anzuwenden ist, auch durch eine Zulage (lit b). -/
  leitendPauschaliert : Bool
  /-- In einem Betrieb im Sinn des Art 21 Abs 2 B-VG beschäftigt (Abs 4). -/
  betrieb : Bool
  /-- Spezifische staatliche Tätigkeit nach Abs 2 Z 1 bis 4. -/
  kernaufgabe : Bool
  /-- Steht die Besonderheit der Tätigkeit der Anwendung zwingend entgegen (Abs 2)? -/
  zwingendEntgegen : Wertung

/-- § 23f: Gelten die Schutzbestimmungen der §§ 23a bis 23d und 23e Abs 1 und 2?
@key 10000420/p23f/abs1
@key 10000420/p23f/abs2
@key 10000420/p23f/abs4 -/
def schutzGilt (stichtag : Datum) (p : Person) : Option Wertung :=
  ab geltungsbeginn23f stichtag
    (if p.leitendPauschaliert || p.betrieb then .nein
     else if p.kernaufgabe then Wertung.nicht p.zwingendEntgegen
     else .ja)

/-- Tag der Beispiele. -/
def tagBeispiel : Datum := ⟨2026, 3, 2⟩

/-- Muster ohne Ausnahme. -/
def musterPerson : Person :=
  { leitendPauschaliert := false, betrieb := false, kernaufgabe := false, zwingendEntgegen := .offen }

/-- Ohne Ausnahme gelten die Grenzen; Leitende mit Pauschale und Betriebe nicht; Kernaufgaben je nach Entgegenstehen. -/
theorem ooe_ausnahmen_dienstzeit :
    schutzGilt tagBeispiel musterPerson = some .ja ∧
    schutzGilt tagBeispiel { musterPerson with leitendPauschaliert := true } = some .nein ∧
    schutzGilt tagBeispiel { musterPerson with betrieb := true } = some .nein ∧
    schutzGilt tagBeispiel { musterPerson with kernaufgabe := true } = some .offen ∧
    schutzGilt tagBeispiel { musterPerson with kernaufgabe := true, zwingendEntgegen := .nein } = some .ja ∧
    schutzGilt tagBeispiel { musterPerson with kernaufgabe := true, zwingendEntgegen := .ja } = some .nein := by decide

/-- § 23a Abs 1 und 2: Ist die Tagesdienstzeit (in Minuten) zulässig? Über 13 Stunden nur bei einer Tätigkeit des Abs 2 mit
Verlängerung der Ruhezeit.
@key 10000420/p23a/abs1
@key 10000420/p23a/abs2 -/
def tagZulaessig (stichtag : Datum) (minuten : Nat) (ausnahmeTaetigkeit ruheWirdVerlaengert : Bool) : Option Bool :=
  ab geltungsbeginn stichtag (decide (minuten ≤ 780) || (ausnahmeTaetigkeit && ruheWirdVerlaengert))

/-- 13 Stunden sind erlaubt, eine Minute mehr nur mit Ausnahme und Ausgleich. -/
theorem tagesgrenze :
    tagZulaessig tagBeispiel 780 false false = some true ∧ tagZulaessig tagBeispiel 781 false false = some false ∧
    tagZulaessig tagBeispiel 781 true false = some false ∧ tagZulaessig tagBeispiel 781 false true = some false ∧
    tagZulaessig tagBeispiel 900 true true = some true := by decide

/-- § 23a Abs 2 letzter Satz: die Verlängerung der Ruhezeit in Minuten (innerhalb der nächsten 14 Kalendertage). -/
def ruheZusatz (stichtag : Datum) (minuten : Nat) : Option Nat := ab geltungsbeginn stichtag (minuten - 780)

/-- Bei 15 Stunden sind zwei Stunden Ruhe nachzuholen, bis 13 Stunden keine (ausgewiesen: entfaltet die Definition). -/
theorem ruhe_verlaengerung : ruheZusatz tagBeispiel 900 = some 120 ∧ ruheZusatz tagBeispiel 780 = some 0 ∧
    ruheZusatz tagBeispiel 700 = some 0 := by decide

/-- § 23a Abs 3 und 4: zulässige Summe der zählenden Wochen (in Minuten) im Durchschnitt von 48 Stunden, darüber nur mit
Zustimmung. `wochen` ist die Zahl der zählenden Wochen; mehr als die 17 des Durchrechnungszeitraums ergibt `none`.
@key 10000420/p23a/abs3
@key 10000420/p23a/abs4 -/
def wochenDurchschnittZulaessig (stichtag : Datum) (summeMinuten wochen : Nat) (zustimmung : Bool) : Option Bool :=
  if 17 < wochen then none else ab geltungsbeginn stichtag (zustimmung || decide (summeMinuten ≤ wochen * 2880))

/-- 17 Wochen: 816 Stunden sind die Grenze. -/
theorem wochengrenze :
    wochenDurchschnittZulaessig tagBeispiel 48960 17 false = some true ∧
    wochenDurchschnittZulaessig tagBeispiel 48961 17 false = some false ∧
    wochenDurchschnittZulaessig tagBeispiel 48961 17 true = some true ∧
    wochenDurchschnittZulaessig tagBeispiel 0 18 false = none := by decide

/-- § 23b Abs 1: Mindestpause in Minuten: eine halbe Stunde, wenn die Tagesdienstzeit mehr als sechs Stunden beträgt.
@key 10000420/p23b/abs1/satz1 -/
def pause (stichtag : Datum) (minuten : Nat) : Option Nat := ab geltungsbeginn stichtag (if 360 < minuten then 30 else 0)

/-- Sechs Stunden ohne, darüber mit halbstündiger Pause. -/
theorem ooe_pause_grenze : pause tagBeispiel 360 = some 0 ∧ pause tagBeispiel 361 = some 30 := by decide

/-- § 23c: tägliche Ruhezeit von mindestens elf Stunden.
@key 10000420/p23c -/
def tagesruheGenuegt (stichtag : Datum) (minuten : Nat) : Option Bool := ab geltungsbeginn stichtag (decide (660 ≤ minuten))

/-- § 23d: wöchentliche Ruhezeit von mindestens 36 Stunden. Ergebnis: um wie viele Minuten die nächstfolgende Woche zu verlängern ist.
@key 10000420/p23d/abs1/satz1
@key 10000420/p23d/abs2 -/
def wochenruheFehlt (stichtag : Datum) (minuten : Nat) : Option Nat := ab geltungsbeginn stichtag (2160 - minuten)

/-- 11 und 36 Stunden. -/
theorem ruhezeiten_grenzen :
    tagesruheGenuegt tagBeispiel 660 = some true ∧ tagesruheGenuegt tagBeispiel 659 = some false ∧
    wochenruheFehlt tagBeispiel 2160 = some 0 ∧ wochenruheFehlt tagBeispiel 1800 = some 360 := by
  decide

/-- § 23e Abs 1: Nachtarbeit ist regelmäßiger Dienst von mindestens drei Stunden zwischen 22 und 6 Uhr. -/
def istNachtarbeiter (stichtag : Datum) (regelmaessig : Bool) (minutenNachts : Nat) : Option Bool :=
  ab geltungsbeginn stichtag (regelmaessig && decide (180 ≤ minutenNachts))

/-- § 23e Abs 1 und 2: Ist die Dienstzeit eines Nachtarbeiters zulässig? Immer zählt der Durchschnitt von 14 Kalendertagen
(`summe14Tage`, Abs 1); bei Nachtschwerarbeit darf zusätzlich kein 24-Stunden-Zeitraum mit Nachtarbeit (`hoechsterMinuten`) acht
Stunden überschreiten (Abs 2).
@key 10000420/p23e/abs1
@key 10000420/p23e/abs2/satz1 -/
def nachtZulaessig (stichtag : Datum) (nachtschwer : Bool) (hoechsterMinuten summe14Tage : Nat) : Option Bool :=
  ab geltungsbeginn stichtag (decide (summe14Tage ≤ 14 * 480) && (!nachtschwer || decide (hoechsterMinuten ≤ 480)))

/-- Nachtarbeit erst ab drei Stunden; bei Schwerarbeit gelten Durchschnitt und Einzelgrenze nebeneinander. -/
theorem nacht_grenzen :
    istNachtarbeiter tagBeispiel true 180 = some true ∧ istNachtarbeiter tagBeispiel true 179 = some false ∧
    istNachtarbeiter tagBeispiel false 480 = some false ∧
    nachtZulaessig tagBeispiel true 481 6000 = some false ∧ nachtZulaessig tagBeispiel true 480 6720 = some true ∧
    nachtZulaessig tagBeispiel true 480 7000 = some false ∧
    nachtZulaessig tagBeispiel false 720 6720 = some true ∧ nachtZulaessig tagBeispiel false 480 6721 = some false := by decide

/-- Am Vortag des Beginns antwortet das Modell nicht, am Beginn schon. -/
theorem ooe_beginn_grenze :
    tagZulaessig ⟨2001, 12, 31⟩ 780 false false = none ∧ tagZulaessig ⟨2002, 1, 1⟩ 780 false false = some true ∧
    schutzGilt ⟨2011, 11, 30⟩ musterPerson = none ∧ schutzGilt ⟨2011, 12, 1⟩ musterPerson = some .ja := by decide

end AustrianLawLean.OoeLVBG.Arbeitszeit
