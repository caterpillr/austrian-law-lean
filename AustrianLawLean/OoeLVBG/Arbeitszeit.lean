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

Die Funktionen rechnen die am 26. Dezember 2026 geltende Fassung (§ 23f seit 1. Dezember 2011, die übrigen seit 2001 bzw. 2021);
sie nehmen kein Datum, und für frühere Zeiträume sagt das Modell nichts.

## Rechtsprechung

Abgefragt am 26. 12. 2026 (‚Oö. LVBG §23a‘ bei Justiz, VwGH und LVwG; Suchworte ‚Oö. LVBG‘): kein Rechtssatz gefunden.

## Befunde

* **Leitende mit Pauschale und Betriebe sind ganz ausgenommen**, Kernaufgaben nur, soweit die Besonderheit zwingend entgegensteht
  (`ausnahmen`).
* **Jede Überschreitung der 13 Stunden ist auszugleichen** (`ruhe_verlaengerung`).

## Lesarten

* „im Durchschnitt 48 Stunden“: die Summe der 17 Wochen höchstens 17 mal 48 Stunden; abwesende Wochen bleiben außer Betracht
  (§ 23a Abs 3 Satz 2), das Modell nimmt die zählenden Wochen als Eingabe.

## Nicht modelliert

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

-- Modultabelle: §§ 23a bis 23f Oö. LVBG (Höchstdienstzeit, Pausen, Ruhezeiten, Nachtarbeit, Ausnahmen) | `tagesgrenze`, `ruhe_verlaengerung`, `ausnahmen`

namespace AustrianLawLean.OoeLVBG.Arbeitszeit

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Welche der §§ 23a bis 23e gelten (§ 23f). -/
structure Person where
  /-- Leitende Funktion mit pauschaliert abgegoltenen Mehrleistungen (Abs 1). -/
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
def schutzGilt (p : Person) : Wertung :=
  if p.leitendPauschaliert || p.betrieb then .nein
  else if p.kernaufgabe then Wertung.nicht p.zwingendEntgegen
  else .ja

/-- Muster ohne Ausnahme. -/
def musterPerson : Person :=
  { leitendPauschaliert := false, betrieb := false, kernaufgabe := false, zwingendEntgegen := .offen }

/-- Ohne Ausnahme gelten die Grenzen; Leitende mit Pauschale und Betriebe nicht; Kernaufgaben je nach Entgegenstehen. -/
theorem ausnahmen :
    schutzGilt musterPerson = .ja ∧ schutzGilt { musterPerson with leitendPauschaliert := true } = .nein ∧
    schutzGilt { musterPerson with betrieb := true } = .nein ∧
    schutzGilt { musterPerson with kernaufgabe := true } = .offen ∧
    schutzGilt { musterPerson with kernaufgabe := true, zwingendEntgegen := .nein } = .ja ∧
    schutzGilt { musterPerson with kernaufgabe := true, zwingendEntgegen := .ja } = .nein := by decide

/-- § 23a Abs 1 und 2: Ist die Tagesdienstzeit (in Minuten) zulässig? Über 13 Stunden nur bei einer Tätigkeit des Abs 2 mit
Verlängerung der Ruhezeit.
@key 10000420/p23a/abs1
@key 10000420/p23a/abs2 -/
def tagZulaessig (minuten : Nat) (ausnahmeTaetigkeit ruheWirdVerlaengert : Bool) : Bool :=
  decide (minuten ≤ 780) || (ausnahmeTaetigkeit && ruheWirdVerlaengert)

/-- 13 Stunden sind erlaubt, eine Minute mehr nur mit Ausnahme und Ausgleich. -/
theorem tagesgrenze :
    tagZulaessig 780 false false = true ∧ tagZulaessig 781 false false = false ∧
    tagZulaessig 781 true false = false ∧ tagZulaessig 781 false true = false ∧ tagZulaessig 900 true true = true := by decide

/-- § 23a Abs 2 letzter Satz: die Verlängerung der Ruhezeit in Minuten (innerhalb der nächsten 14 Kalendertage). -/
def ruheZusatz (minuten : Nat) : Nat := minuten - 780

/-- Bei 15 Stunden sind zwei Stunden Ruhe nachzuholen, bis 13 Stunden keine. -/
theorem ruhe_verlaengerung : ruheZusatz 900 = 120 ∧ ruheZusatz 780 = 0 ∧ ruheZusatz 700 = 0 := by decide

/-- § 23a Abs 3 und 4: zulässige Summe der zählenden Wochen (in Minuten) im Durchschnitt von 48 Stunden, darüber nur mit
Zustimmung. `wochen` ist die Zahl der zählenden Wochen.
@key 10000420/p23a/abs3
@key 10000420/p23a/abs4 -/
def wochenDurchschnittZulaessig (summeMinuten wochen : Nat) (zustimmung : Bool) : Bool :=
  zustimmung || decide (summeMinuten ≤ wochen * 2880)

/-- 17 Wochen: 816 Stunden sind die Grenze. -/
theorem wochengrenze :
    wochenDurchschnittZulaessig 48960 17 false = true ∧ wochenDurchschnittZulaessig 48961 17 false = false ∧
    wochenDurchschnittZulaessig 48961 17 true = true := by decide

/-- § 23b Abs 1: Mindestpause in Minuten: eine halbe Stunde, wenn die Tagesdienstzeit mehr als sechs Stunden beträgt.
@key 10000420/p23b/abs1/satz1 -/
def pause (minuten : Nat) : Nat := if 360 < minuten then 30 else 0

/-- Sechs Stunden ohne, darüber mit halbstündiger Pause. -/
theorem pause_grenze : pause 360 = 0 ∧ pause 361 = 30 := by decide

/-- § 23c: tägliche Ruhezeit von mindestens elf Stunden.
@key 10000420/p23c -/
def tagesruheGenuegt (minuten : Nat) : Bool := decide (660 ≤ minuten)

/-- § 23d: wöchentliche Ruhezeit von mindestens 36 Stunden. Ergebnis: um wie viele Minuten die nächstfolgende Woche zu verlängern ist.
@key 10000420/p23d/abs1/satz1
@key 10000420/p23d/abs2 -/
def wochenruheFehlt (minuten : Nat) : Nat := 2160 - minuten

/-- 11 und 36 Stunden. -/
theorem ruhezeiten_grenzen :
    tagesruheGenuegt 660 = true ∧ tagesruheGenuegt 659 = false ∧ wochenruheFehlt 2160 = 0 ∧ wochenruheFehlt 1800 = 360 := by
  decide

/-- § 23e Abs 1: Nachtarbeit ist regelmäßiger Dienst von mindestens drei Stunden zwischen 22 und 6 Uhr. -/
def istNachtarbeiter (regelmaessig : Bool) (minutenNachts : Nat) : Bool := regelmaessig && decide (180 ≤ minutenNachts)

/-- § 23e Abs 1 und 2: Ist die Dienstzeit eines Nachtarbeiters zulässig? Immer zählt der Durchschnitt von 14 Kalendertagen
(`summe14Tage`, Abs 1); bei Nachtschwerarbeit darf zusätzlich kein 24-Stunden-Zeitraum mit Nachtarbeit (`hoechsterMinuten`) acht
Stunden überschreiten (Abs 2).
@key 10000420/p23e/abs1
@key 10000420/p23e/abs2/satz1 -/
def nachtZulaessig (nachtschwer : Bool) (hoechsterMinuten summe14Tage : Nat) : Bool :=
  decide (summe14Tage ≤ 14 * 480) && (!nachtschwer || decide (hoechsterMinuten ≤ 480))

/-- Nachtarbeit erst ab drei Stunden; bei Schwerarbeit gelten Durchschnitt und Einzelgrenze nebeneinander. -/
theorem nacht_grenzen :
    istNachtarbeiter true 180 = true ∧ istNachtarbeiter true 179 = false ∧ istNachtarbeiter false 480 = false ∧
    nachtZulaessig true 481 6000 = false ∧ nachtZulaessig true 480 6720 = true ∧ nachtZulaessig true 480 7000 = false ∧
    nachtZulaessig false 720 6720 = true ∧ nachtZulaessig false 480 6721 = false := by decide

end AustrianLawLean.OoeLVBG.Arbeitszeit
