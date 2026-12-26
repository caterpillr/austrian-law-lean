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
* **§ 23a Abs 5**: „vom Abs. 1 abweichende Anordnungen soweit zulässig“ (bei außergewöhnlichen Ereignissen oder nicht
  vorhersehbaren Umständen, soweit es zur Abwehr der genannten Gefahren geboten scheint).
* **§ 23f Abs 4**: „Für Vertragsbedienstete, die in Betrieben im Sinn des Art. 21 Abs. 2 B-VG beschäftigt sind, gelten die §§ 22a und
  23a bis 23e Abs. 1 und 2 nicht.“

## Geltungsbeginn

Jede Funktion nimmt den Tag des Dienstes (`stichtag`) und gibt vor dem Beginn `none`. §§ 23a bis 23e: Die Fassungen am 1. Jänner 2002
tragen dieselben Dokumentnummern wie die geltenden (LGBl. Nr. 23/2001); das Modell antwortet ab dem 1. Jänner 2002, für die Zeit
davor nicht. § 23f: ab der geltenden Fassung, dem 1. Dezember 2011. Ob eine Grenze überschritten werden durfte, hängt an
§ 23f: Liegt ein Überschreiten vor dem 1. Dezember 2011, gibt das Modell `none`.

## Rechtsprechung

Abgefragt am 26. 12. 2026 (‚Oö. LVBG §23a‘ bei Justiz, VwGH und LVwG; Suchworte ‚Oö. LVBG‘): kein Rechtssatz gefunden. Auch die Suche in den Entscheidungstexten (‚Oö. LVBG‘) ergab zu den §§ 23a bis 23f nichts.

## Befunde

* **Leitende mit Pauschale und Betriebe sind ganz ausgenommen**, Kernaufgaben nur, soweit die Besonderheit zwingend entgegensteht
  (`ooe_ausnahmen_dienstzeit`).
* **Wer bei den Tätigkeiten des § 23a Abs 2 länger als 13 Stunden arbeitet, holt die Ruhe nach** (`ruhe_verlaengerung`).

## Lesarten

* „im Durchschnitt 48 Stunden“: die Summe der zählenden Wochen höchstens so viele Male 48 Stunden. § 23a Abs 3 Satz 2 lässt
  ‚Zeiten‘ der Abwesenheit außer Betracht; das Modell nimmt nur ganze zählende Wochen als Eingabe (einzelne Tage: Nicht modelliert).
* Gilt ein Schutz nach § 23f nicht, gibt das Modell bei Überschreiten `.offen` und nicht `.ja`: § 23f Abs 3 verlangt dann einen
  größtmöglichen Schutz ohne Zahl, für Betriebe gilt anderes Recht. Ebenso `.offen` bei einem Überschreiten der Tagesgrenze im
  außergewöhnlichen Fall (§ 23a Abs 5).

## Nicht modelliert

* Die COVID-19-Sondergesetze vom Frühjahr 2020 (Fristen) sind nicht berücksichtigt.
* § 2 (Anwendungsbereich): Das Gesetz gilt für privatrechtlich Bedienstete des Landes, aber etwa nicht für
  Landesvertragslehrpersonen, Land- und Forstarbeiter, Bedienstete mit vereinbartem Kollektivvertrag, Lehrlinge, Ferialkräfte
  und Praktikum (Abs 2 und 3); Beamtinnen und Beamte fallen nicht darunter. Die Funktionen setzen voraus, dass es gilt.
* Verlängerter Dienstplan (§ 23 Abs 6), flexible Dienstzeit (§ 23 Abs 3), Schicht- und Wechseldienstplan (§ 23 Abs 4).
* Abwesenheit einzelner Tage im Durchrechnungszeitraum (§ 23a Abs 3 Satz 2).
* Umfang und Gebotenheit einer Anordnung nach § 23a Abs 5 (Eingabe nur, ob der Fall vorliegt), § 23b Abs 1 Satz 2 (Teilung der Pause), Abs 2 (günstigere Regeln).
* § 23e Abs 3 (Wechsel auf Tagesarbeit), § 22a (§ 23f Abs 4), § 24 (Überstunden), § 25 (Bereitschaft).

Zuordnung der übrigen Stellen:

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

/-- Was beim Überschreiten einer Grenze gilt: Verletzung, wenn der Schutz nach § 23f gilt, sonst offen (§ 23f Abs 3 und 4). -/
def beiUeberschreiten (stichtag : Datum) (p : Person) : Option Wertung :=
  (schutzGilt stichtag p).map fun
    | .ja => .nein
    | .nein => .offen
    | .offen => .offen

/-- § 23a Abs 1, 2 und 5: Wahrt die Tagesdienstzeit (in Minuten) die Höchstgrenze? Über 13 Stunden bei einer Tätigkeit des Abs 2 mit
Verlängerung der Ruhezeit; im außergewöhnlichen Fall (`aussergewoehnlich`, Abs 5) offen, weil die Abweichung nur so weit zulässig
ist, wie sie geboten ist; sonst Verletzung, wenn der Schutz gilt. `none` vor 2002 und bei mehr als 24 Stunden.
@key 10000420/p23a/abs1
@key 10000420/p23a/abs2
@key 10000420/p23a/abs5 -/
def tagZulaessig (stichtag : Datum) (minuten : Nat) (ausnahmeTaetigkeit ruheWirdVerlaengert aussergewoehnlich : Bool)
    (p : Person) : Option Wertung :=
  if Datum.lt stichtag geltungsbeginn || decide (1440 < minuten) then none
  else if decide (minuten ≤ 780) || (ausnahmeTaetigkeit && ruheWirdVerlaengert) then some .ja
  else if aussergewoehnlich then some .offen
  else beiUeberschreiten stichtag p

/-- 13 Stunden sind erlaubt, eine Minute mehr nur mit Ausnahme und Ausgleich; im außergewöhnlichen Fall und ohne Schutz offen. -/
theorem tagesgrenze :
    tagZulaessig tagBeispiel 780 false false false musterPerson = some .ja ∧
    tagZulaessig tagBeispiel 781 false false false musterPerson = some .nein ∧
    tagZulaessig tagBeispiel 781 true false false musterPerson = some .nein ∧
    tagZulaessig tagBeispiel 781 false true false musterPerson = some .nein ∧
    tagZulaessig tagBeispiel 900 true true false musterPerson = some .ja ∧
    tagZulaessig tagBeispiel 781 false false true musterPerson = some .offen ∧
    tagZulaessig tagBeispiel 781 false false false { musterPerson with betrieb := true } = some .offen ∧
    tagZulaessig tagBeispiel 781 false false false { musterPerson with kernaufgabe := true } = some .offen ∧
    tagZulaessig tagBeispiel 1440 false false false musterPerson = some .nein ∧
    tagZulaessig tagBeispiel 1441 true true false musterPerson = none := by decide

/-- § 23a Abs 2 letzter Satz: die Verlängerung der Ruhezeit in Minuten (innerhalb der nächsten 14 Kalendertage). `none`, wenn der
Schutz nicht feststeht oder nicht gilt und die Grenze überschritten ist, und bei mehr als 24 Stunden.
@key 10000420/p23a/abs2 -/
def ruheZusatz (stichtag : Datum) (minuten : Nat) (p : Person) : Option Nat :=
  if Datum.lt stichtag geltungsbeginn || decide (1440 < minuten) then none
  else if minuten ≤ 780 then some 0
  else if schutzGilt stichtag p = some .ja then some (minuten - 780)
  else none

/-- Bei 15 Stunden sind zwei Stunden Ruhe nachzuholen, bis 13 Stunden keine. -/
theorem ruhe_verlaengerung :
    ruheZusatz tagBeispiel 900 musterPerson = some 120 ∧ ruheZusatz tagBeispiel 780 musterPerson = some 0 ∧
    ruheZusatz tagBeispiel 700 musterPerson = some 0 ∧ ruheZusatz tagBeispiel 900 { musterPerson with betrieb := true } = none ∧
    ruheZusatz tagBeispiel 1441 musterPerson = none ∧ ruheZusatz ⟨2001, 12, 31⟩ 700 musterPerson = none := by decide

/-- § 23a Abs 3 und 4: Wahrt die Summe der zählenden Wochen (in Minuten) den Durchschnitt von 48 Stunden? Darüber nur mit
Zustimmung. `wochen` ist die Zahl der zählenden Wochen; `none` bei keiner oder mehr als 17 Wochen, bei mehr als allen Minuten
dieser Wochen und vor 2002.
@key 10000420/p23a/abs3
@key 10000420/p23a/abs4 -/
def wochenDurchschnittZulaessig (stichtag : Datum) (summeMinuten wochen : Nat) (zustimmung : Bool) (p : Person) : Option Wertung :=
  if Datum.lt stichtag geltungsbeginn || decide (wochen = 0 ∨ 17 < wochen ∨ wochen * 10080 < summeMinuten) then none
  else if zustimmung || decide (summeMinuten ≤ wochen * 2880) then some .ja
  else beiUeberschreiten stichtag p

/-- 17 Wochen: 816 Stunden sind die Grenze. -/
theorem wochengrenze :
    wochenDurchschnittZulaessig tagBeispiel 48960 17 false musterPerson = some .ja ∧
    wochenDurchschnittZulaessig tagBeispiel 48961 17 false musterPerson = some .nein ∧
    wochenDurchschnittZulaessig tagBeispiel 48961 17 true musterPerson = some .ja ∧
    wochenDurchschnittZulaessig tagBeispiel 48961 17 false { musterPerson with betrieb := true } = some .offen ∧
    wochenDurchschnittZulaessig tagBeispiel 0 18 false musterPerson = none ∧
    wochenDurchschnittZulaessig tagBeispiel 0 0 false musterPerson = none ∧
    wochenDurchschnittZulaessig tagBeispiel 10081 1 true musterPerson = none ∧
    wochenDurchschnittZulaessig tagBeispiel 10080 1 true musterPerson = some .ja := by decide

/-- § 23b Abs 1: Mindestpause in Minuten: eine halbe Stunde, wenn die Tagesdienstzeit mehr als sechs Stunden beträgt. `none` vor
2002, bei mehr als 24 Stunden und wenn bei mehr als sechs Stunden der Schutz nicht feststeht.
@key 10000420/p23b/abs1/satz1 -/
def pause (stichtag : Datum) (minuten : Nat) (p : Person) : Option Nat :=
  if Datum.lt stichtag geltungsbeginn || decide (1440 < minuten) then none
  else if minuten ≤ 360 then some 0
  else if schutzGilt stichtag p = some .ja then some 30
  else none

/-- Sechs Stunden ohne, darüber mit halbstündiger Pause. -/
theorem ooe_pause_grenze :
    pause tagBeispiel 360 musterPerson = some 0 ∧ pause tagBeispiel 361 musterPerson = some 30 ∧
    pause tagBeispiel 361 { musterPerson with betrieb := true } = none ∧ pause tagBeispiel 1441 musterPerson = none := by decide

/-- § 23c: Ist die tägliche Ruhezeit von mindestens elf Stunden eingehalten? `none` vor 2002.
@key 10000420/p23c -/
def tagesruheGenuegt (stichtag : Datum) (minuten : Nat) (p : Person) : Option Wertung :=
  if Datum.lt stichtag geltungsbeginn then none
  else if 660 ≤ minuten then some .ja
  else beiUeberschreiten stichtag p

/-- § 23d: wöchentliche Ruhezeit von mindestens 36 Stunden. Ergebnis: um wie viele Minuten die nächstfolgende Woche zu verlängern ist.
`none` vor 2002, bei mehr als einer Woche und wenn bei weniger als 36 Stunden der Schutz nicht feststeht.
@key 10000420/p23d/abs1/satz1
@key 10000420/p23d/abs2 -/
def wochenruheFehlt (stichtag : Datum) (minuten : Nat) (p : Person) : Option Nat :=
  if Datum.lt stichtag geltungsbeginn || decide (10080 < minuten) then none
  else if 2160 ≤ minuten then some 0
  else if schutzGilt stichtag p = some .ja then some (2160 - minuten)
  else none

/-- 11 und 36 Stunden. -/
theorem ruhezeiten_grenzen :
    tagesruheGenuegt tagBeispiel 660 musterPerson = some .ja ∧ tagesruheGenuegt tagBeispiel 659 musterPerson = some .nein ∧
    tagesruheGenuegt tagBeispiel 659 { musterPerson with betrieb := true } = some .offen ∧
    wochenruheFehlt tagBeispiel 2160 musterPerson = some 0 ∧ wochenruheFehlt tagBeispiel 1800 musterPerson = some 360 ∧
    wochenruheFehlt tagBeispiel 1800 { musterPerson with betrieb := true } = none ∧
    wochenruheFehlt tagBeispiel 10081 musterPerson = none := by
  decide

/-- § 23e Abs 1: Nachtarbeit ist regelmäßiger Dienst von mindestens drei Stunden zwischen 22 und 6 Uhr. `none` bei mehr als acht
Stunden in diesem Fenster.
@key 10000420/p23e/abs1 -/
def istNachtarbeiter (stichtag : Datum) (regelmaessig : Bool) (minutenNachts : Nat) : Option Bool :=
  if 480 < minutenNachts then none
  else ab geltungsbeginn stichtag (regelmaessig && decide (180 ≤ minutenNachts))

/-- § 23e Abs 1 und 2: Wahrt die Dienstzeit eines Nachtarbeiters die Grenzen? Immer zählt der Durchschnitt von 14 Kalendertagen
(`summe14Tage`, Abs 1); bei Nachtschwerarbeit darf zusätzlich kein 24-Stunden-Zeitraum mit Nachtarbeit (`hoechsterMinuten`) acht
Stunden überschreiten (Abs 2). `none` vor 2002 und bei unmöglichen Zeiten.
@key 10000420/p23e/abs1
@key 10000420/p23e/abs2/satz1 -/
def nachtZulaessig (stichtag : Datum) (nachtschwer : Bool) (hoechsterMinuten summe14Tage : Nat) (p : Person) : Option Wertung :=
  if Datum.lt stichtag geltungsbeginn ||
    decide (1440 < hoechsterMinuten ∨ 14 * 1440 < summe14Tage ∨ summe14Tage < hoechsterMinuten) then none
  else if decide (summe14Tage ≤ 14 * 480) && (!nachtschwer || decide (hoechsterMinuten ≤ 480)) then some .ja
  else beiUeberschreiten stichtag p

/-- Nachtarbeit erst ab drei Stunden; bei Schwerarbeit gelten Durchschnitt und Einzelgrenze nebeneinander. -/
theorem nacht_grenzen :
    istNachtarbeiter tagBeispiel true 180 = some true ∧ istNachtarbeiter tagBeispiel true 179 = some false ∧
    istNachtarbeiter tagBeispiel false 480 = some false ∧ istNachtarbeiter tagBeispiel true 481 = none ∧
    nachtZulaessig tagBeispiel true 481 6000 musterPerson = some .nein ∧
    nachtZulaessig tagBeispiel true 480 6720 musterPerson = some .ja ∧
    nachtZulaessig tagBeispiel true 480 7000 musterPerson = some .nein ∧
    nachtZulaessig tagBeispiel false 720 6720 musterPerson = some .ja ∧
    nachtZulaessig tagBeispiel false 480 6721 musterPerson = some .nein ∧
    nachtZulaessig tagBeispiel false 480 6721 { musterPerson with betrieb := true } = some .offen ∧
    nachtZulaessig tagBeispiel false 1441 6000 musterPerson = none ∧
    nachtZulaessig tagBeispiel false 480 20161 musterPerson = none ∧
    nachtZulaessig tagBeispiel false 480 479 musterPerson = none := by decide

/-- Am Vortag des Beginns antwortet das Modell nicht, am Beginn schon; ein Überschreiten vor Dezember 2011 bleibt ohne Antwort. -/
theorem ooe_beginn_grenze :
    tagZulaessig ⟨2001, 12, 31⟩ 780 false false false musterPerson = none ∧
    tagZulaessig ⟨2002, 1, 1⟩ 780 false false false musterPerson = some .ja ∧
    tagZulaessig ⟨2011, 11, 30⟩ 781 false false false musterPerson = none ∧
    tagZulaessig ⟨2011, 12, 1⟩ 781 false false false musterPerson = some .nein ∧
    tagesruheGenuegt ⟨2001, 12, 31⟩ 660 musterPerson = none ∧
    schutzGilt ⟨2011, 11, 30⟩ musterPerson = none ∧ schutzGilt ⟨2011, 12, 1⟩ musterPerson = some .ja := by decide

-- Geltungsbeginn der Grenzen und der Wert von 36 Stunden Wochenruhe
example : wochenruheFehlt geltungsbeginn 2160 musterPerson = some 0 ∧
    wochenruheFehlt ⟨2026, 3, 2⟩ 2159 musterPerson = some 1 ∧
    wochenruheFehlt ⟨2026, 3, 2⟩ 10080 musterPerson = some 0 ∧
    wochenruheFehlt ⟨2026, 3, 2⟩ 10081 musterPerson = none ∧
    (pause geltungsbeginn 360 musterPerson).isSome ∧ (tagesruheGenuegt geltungsbeginn 660 musterPerson).isSome := by decide +kernel
-- 13 Stunden ohne zusätzliche Ruhezeit, eine Minute mehr verlängert sie um eine Minute
example : ruheZusatz ⟨2026, 3, 2⟩ 780 musterPerson = some 0 ∧ ruheZusatz ⟨2026, 3, 2⟩ 781 musterPerson = some 1 := by
  decide +kernel

end AustrianLawLean.OoeLVBG.Arbeitszeit
