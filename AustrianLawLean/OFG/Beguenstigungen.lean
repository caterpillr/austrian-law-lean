import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Begünstigungen: §§ 5a, 6 Z 1 und 6 und 7 OFG 1947

Fassung: RIS, geltende Fassung am 27. Dezember 2026. Opferfürsorgegesetz (OFG), BGBl. Nr. 183/1947, Gesetzesnummer 10008113:
§ 5a (`NOR40274866`, seit 1. 1. 2026), § 6 (`NOR40019734`), § 7 (`NOR40067004`, seit 1. 7. 2005). Quelle aller Zitate:
Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate:
* **§ 5a Abs 2 OFG** (Auszug): „haben auf Antrag und unter den sonstigen Voraussetzungen des BPGG Anspruch auf eine
  monatliche Leistung in der jeweiligen Höhe eines Pflegegeldes der Stufen 1 bis 7, wenn sich ihr gewöhnlicher Aufenthalt auf
  Grund dieser Auswanderung im Ausland befindet.“
* **§ 5a Abs 3 OFG:** „Abs. 2 gilt entsprechend auch für Personen, welche die in § 502 Abs. 5 ASVG angeführten Kriterien
  einer Auswanderung erfüllen.“
* **§ 6 Z 1 OFG** (Auszug): „Auf Grund einer Amtsbescheinigung oder eines Opferausweises kann nur einmal eine gewerbliche
  Begünstigung beansprucht werden.“ und „eine mindestens 50prozentige Gewinnbeteiligung zusteht.“
* **§ 6 Z 6 OFG** (Auszug): „in doppeltem Ausmaß anzurechnen. Für die Bemessung des Ruhegenusses erfolgt diese doppelte
  Anrechnung nicht, wenn nach besonderen Bestimmungen wegen einer durch die Haft verursachten Dienstunfähigkeit oder wegen
  des durch die Haft verursachten Todes eine höhere Anrechnung stattfindet.“
* **§ 7 Abs 1 OFG:** „Von den jeweils zu vergebenden Geschäftsstellen der Klassenlotterie und Lottokollekturen ist ein
  Viertel an Bewerber mit einer Amtsbescheinigung zu vergeben, soweit zu berücksichtigende Anbote von geeigneten Bewerbern
  aus diesem Personenkreis vorliegen.“

## Geltungsbeginn

§ 19 Abs 7 OFG setzt § 5a Abs 2 erster Satz in der Fassung BGBl. I Nr. 12/2001 mit 1. März 2002 in Kraft, § 19 Abs 20 § 5a
Abs 3 mit 1. Jänner 2026. `pflegeleistung` gibt vor dem 1. März 2002 und, für Personen, die nur die Kriterien des § 502 Abs 5
ASVG erfüllen, vor dem 1. Jänner 2026 `none` (frühere Fassungen nicht gelesen). § 6 verweist auf die Gewerbeordnung und
§ 23 Abs 5 GewO in einer früheren Fassung; das Modell rechnet nur die Regeln des § 6 selbst.

## Rechtsprechung

Abfragen vom 27. Dezember 2026, Rechtssätze: VwGH `OFG §5a` und `§7` je kein Treffer, `OFG §6` 21 Treffer (10 gelesen, ein
Teil zu Z 4 und 5); Justiz `OFG §5a` 16 Treffer (10 gelesen), `§6` 10, `§7` 2.
* **RS0089222** (OGH 10 ObS 204/95 u. a.): zur früheren Fassung des § 5a Abs 2; die Voraussetzungen richteten sich nach
  § 105a ASVG, nicht nach dem BPGG. Der geltende Wortlaut nennt das BPGG.
* **RS0038108** (OGH 1 Ob 424/54, 15. 9. 1954): »Nichtigkeit eines Gesellschaftsvertrages, in welchem dem Inhaber eines
  Opferausweises weder Zeichnungsbefugnis noch Vertretungsbefugnis eingeräumt und ein unter 50 Prozent liegender
  Gewinnanteil zugesagt wurde« (`gesellschaftZulaessig`).
* **RS0071009** (OGH 4 Ob 78/65, 21. 9. 1965, zu § 6 Z 6): »Die Begünstigung dieser Gesetzesstelle kommt nur denjenigen
  Beamten zugute, denen die Haftzeit schon nach den geltenden Vorschriften« angerechnet werden kann (Eingabe `erfasst`).
* **RS0071002** (OGH 4 Ob 108/51, 18. 10. 1951, ergangen zu § 6 Z 4, Kündigungsschutz vor 1949): Die Begünstigung steht nur
  Inhabern zu, nicht schon ab dem Antrag. Der allgemein gefasste Satz wird hier für Z 1 und Z 6 entsprechend benützt
  (Eingabe `ausweis` in `gewerbeBeguenstigung` und `haftAnrechnung`).

## Befunde

* **§ 5a Abs 3 wirkt erst ab 1. Jänner 2026 (`pflege_502_5_stichtag`).**
* **Die Begünstigung der Gewerbeberechtigung verlangt bei Gesellschaften sowohl gleiche Vertretung als auch mindestens 50 %
  Gewinn (`gesellschaft_grenze`).**
* **Doppelte Haftzeit fällt für den Ruhegenuss weg, wenn eine höhere Anrechnung besteht; für die Vorrückung nicht
  (`haft_doppelt_nur_fuer_vorrueckung`).**
* **Das Viertel des § 7 Abs 1 ist offen, wenn die Zahl nicht durch vier teilbar ist und mehr Anbote vorliegen als ganze
  Viertel (`viertel_nicht_teilbar`).**

**Annahmen:** (1) Die Personengruppen des § 3 Abs 1 Z 1 bis 6 BPGG, die Auswanderung nach § 500 ASVG und die Unwürdigkeit
sind Eingaben. (2) „doppeltes Ausmaß“ zählt die Haftmonate zweimal, auch bei angefangenen Monaten (Zählweise Eingabe).

## Nicht modelliert

* §§ 5, 8, 9 Abs 1 und 3, 10, 13 und 13e: Verweise auf andere Gesetze oder Bevorzugungen ohne Zahl.
* § 6 Z 2 bis 4 (Vorrang und Vermittlung), § 6 Z 5 (Fondsbetrag: `OFG.Anpassung`), § 7 Abs 2 (Trafiken nach § 29 TabMG).
* § 6 Z 1 Satz 3 (Lokalbedarfsprüfung nur, wenn im Bezirk schon ein Inhaber einer Amtsbescheinigung eine gleiche
  Berechtigung hat) und die Vermerke auf dem Gewerbeschein.
* § 9 Abs 2 (der besondere Freibetrag nur einmal) und dessen Höhe (EStG).

## Stellen ohne Modell

@nicht-modelliert 10008113/p5a/abs1: Verweis: die Ansprüche auf Pflegegeld richten sich nach dem BPGG
@nicht-modelliert 10008113/p6/t1: Einleitung der Maßnahmen ohne eigene Rechtsfolge
@nicht-modelliert 10008113/p6/z1/satz2: Die Rücksichtswürdigkeit gilt als gegeben; die Dispensregeln der Gewerbeordnung, für die sie zählt, sind nicht im Modell
@nicht-modelliert 10008113/p6/z1/satz3: Lokalbedarfsprüfung nach einer früheren Fassung der Gewerbeordnung; ohne sie wäre ein Modell nur die Weitergabe einer Eingabe
@nicht-modelliert 10008113/p6/z1/satz5: Dauerpflicht mit den Rechtsfolgen des § 15, der nicht in diesem Modul steht
@nicht-modelliert 10008113/p6/z1/satz6: Vermerk auf der Amtsbescheinigung; keine Rechtsfolge für den Anspruch
@nicht-modelliert 10008113/p6/z1/satz7: Wortlaut des Vermerks auf dem Gewerbeschein
@nicht-modelliert 10008113/p6/z1/satz10: Verbot der bedingten Zurücklegung; die Zurücklegung von Gewerbeberechtigungen ist nicht im Modell
@nicht-modelliert 10008113/p6/z2: Vorrang bei Vergaben ohne Rechenregel; Auswahlverfahren nicht im Modell
@nicht-modelliert 10008113/p6/z3: Vorrang bei Dienstposten; Auswahlverfahren nicht im Modell
@nicht-modelliert 10008113/p6/z4: Bevorzugte Vermittlung und Verweis auf das Behinderteneinstellungsgesetz, das hier nicht modelliert ist
@nicht-modelliert 10008113/p6/z5/satz3: Anhörung der Kommission vor einer Ermessensleistung
@nicht-modelliert 10008113/p7/abs2: Bevorzugung nach § 29 Tabakmonopolgesetz ohne Zahl

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5a, 6 Z 1 und 6, 7 Abs 1 OFG | `pflege_502_5_stichtag`, `gesellschaft_grenze`, `haft_doppelt_nur_fuer_vorrueckung`

namespace AustrianLawLean.OFG.Beguenstigungen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Eingaben zu § 5a Abs 2 und 3. -/
structure Pflegefall where
  /-- Person im Sinne der Z 1 bis 6 des § 3 Abs 1 BPGG. -/
  bpggPerson : Bool
  /-- Auswanderung in der Zeit und aus den Gründen des § 500 ASVG. -/
  auswanderung500 : Bool
  /-- Kriterien des § 502 Abs 5 ASVG erfüllt. -/
  kriterien502Abs5 : Bool
  /-- Gewöhnlicher Aufenthalt auf Grund der Auswanderung im Ausland. -/
  aufenthaltAusland : Bool
  /-- Antrag gestellt. -/
  antrag : Bool
  /-- Sonstige Voraussetzungen des BPGG. -/
  bpggVoraussetzungen : Wertung := .offen
  deriving Repr

/-- § 5a Abs 2 und 3 OFG: Anspruch auf die monatliche Leistung in Höhe eines Pflegegeldes am `stichtag`. `none`: nur das
Kriterium des § 502 Abs 5 ASVG, vor dem 1. 1. 2026, oder `stichtag` vor dem 1. 3. 2002. @key 10008113/p5a/abs2
@key 10008113/p5a/abs3 -/
def pflegeleistung (stichtag : Datum) (f : Pflegefall) : Option Wertung :=
  let grund := f.bpggPerson && f.aufenthaltAusland && f.antrag
  if Datum.lt stichtag ⟨2002, 3, 1⟩ then none
  else if f.auswanderung500 then some (Wertung.und (Wertung.ofBool grund) f.bpggVoraussetzungen)
  else if !f.kriterien502Abs5 then some .nein
  else if Datum.lt stichtag ⟨2026, 1, 1⟩ then none
  else some (Wertung.und (Wertung.ofBool grund) f.bpggVoraussetzungen)

def auswanderin : Pflegefall :=
  { bpggPerson := true, auswanderung500 := false, kriterien502Abs5 := true, aufenthaltAusland := true, antrag := true,
    bpggVoraussetzungen := .ja }

theorem pflege_502_5_stichtag :
    pflegeleistung ⟨2025, 12, 31⟩ auswanderin = none ∧ pflegeleistung ⟨2026, 1, 1⟩ auswanderin = some .ja ∧
    pflegeleistung ⟨2025, 12, 31⟩ { auswanderin with auswanderung500 := true } = some .ja ∧
    pflegeleistung ⟨2002, 2, 28⟩ { auswanderin with auswanderung500 := true } = none ∧
    pflegeleistung ⟨2002, 3, 1⟩ { auswanderin with auswanderung500 := true } = some .ja := by decide

theorem pflege_ohne_antrag_oder_inland :
    pflegeleistung ⟨2026, 5, 1⟩ { auswanderin with antrag := false } = some .nein ∧
    pflegeleistung ⟨2026, 5, 1⟩ { auswanderin with aufenthaltAusland := false } = some .nein ∧
    pflegeleistung ⟨2026, 5, 1⟩ { auswanderin with bpggVoraussetzungen := .offen } = some .offen := by decide

/-- § 6 Z 1 OFG: Gewerbeschein auf Grund der Amtsbescheinigung oder des Opferausweises für eine Gesellschaft: gleiche
Zeichnungs- und Vertretungsbefugnis und mindestens 50 % Gewinnbeteiligung (`gewinnProzent`).
@key 10008113/p6/z1/satz4 -/
def gesellschaftZulaessig (gleicheVertretung : Bool) (gewinnProzent : Nat) : Bool :=
  gleicheVertretung && decide (50 ≤ gewinnProzent)

theorem gesellschaft_grenze :
    gesellschaftZulaessig true 50 = true ∧ gesellschaftZulaessig true 49 = false ∧ gesellschaftZulaessig false 100 = false := by
  decide

/-- § 6 Z 1 OFG: gewerbliche Begünstigung: nur einmal; nicht, wenn der Lebensunterhalt in anderer Weise ausreichend gesichert
erscheint (`gesichert`) oder zwingende gesetzliche Bestimmungen oder das öffentliche Interesse die Nachsicht ausschließen
(`ausgeschlossen`). `ausweis`: Amtsbescheinigung oder Opferausweis.
@key 10008113/p6/z1/satz1
@key 10008113/p6/z1/satz8
@key 10008113/p6/z1/satz9 -/
def gewerbeBeguenstigung (ausweis schonBeansprucht : Bool) (gesichert ausgeschlossen : Wertung) : Wertung :=
  if !ausweis || schonBeansprucht then .nein else Wertung.und gesichert.nicht ausgeschlossen.nicht

theorem gewerbebeguenstigung_nur_einmal (g a : Wertung) : gewerbeBeguenstigung true true g a = .nein := rfl

example : gewerbeBeguenstigung true false .nein .nein = .ja ∧ gewerbeBeguenstigung false false .nein .nein = .nein ∧
    gewerbeBeguenstigung true false .offen .nein = .offen ∧ gewerbeBeguenstigung true false .nein .ja = .nein ∧
    gewerbeBeguenstigung true false .nein .offen = .offen := by decide

/-- Zweck einer Anrechnung nach § 6 Z 6. -/
inductive Zweck where
  | vorrueckung
  | ruhegenuss
  deriving DecidableEq, Repr

/-- § 6 Z 6 OFG: Haftmonate, die angerechnet werden. `anrechenbar`: die Zeit ist nach den geltenden Vorschriften
anrechenbar (RS0071009; sonst `none`, Z 6 ordnet dafür nichts an); `ausweis`: Inhaber einer Amtsbescheinigung oder eines Opferausweises; `oeffentlicherDienst`: die Zeit hat
ein Beamter oder Vertragsbediensteter des öffentlichen Dienstes zugebracht (ohne eines von beiden `none`); `erfasst`: Haft aus den in Z 6 genannten Gründen in 1933 bis
1938 oder 1938 bis 1945 (nicht NSDAP, nicht Heimatschutz Kammerhofer) durch Gericht oder Polizei; `unwuerdig`: die Haft
geht auf Handlungen zurück, die den Betroffenen der Begünstigung unwürdig erscheinen lassen; `hoehere`: höhere Anrechnung wegen
Dienstunfähigkeit oder Tod durch die Haft. `none`: Unwürdigkeit nicht entschieden.
@key 10008113/p6/z6/satz1
@key 10008113/p6/z6/satz2 -/
def haftAnrechnung (zweck : Zweck) (ausweis oeffentlicherDienst anrechenbar erfasst : Bool) (unwuerdig : Wertung)
    (hoehere : Bool) (monate : Nat) : Option Nat :=
  if !ausweis || !oeffentlicherDienst || !anrechenbar then none
  else if !erfasst then some monate
  else match unwuerdig with
    | .ja => some monate
    | .nein => some (if zweck = .ruhegenuss ∧ hoehere = true then monate else 2 * monate)
    | .offen => if zweck = .ruhegenuss ∧ hoehere = true then some monate else none

/-- Die höhere Anrechnung schaltet nur die doppelte Anrechnung für den Ruhegenuss aus. -/
theorem haft_doppelt_nur_fuer_vorrueckung (m : Nat) :
    haftAnrechnung .vorrueckung true true true true .nein true m = some (2 * m) ∧
    haftAnrechnung .ruhegenuss true true true true .nein true m = some m ∧
    haftAnrechnung .ruhegenuss true true true true .nein false m = some (2 * m) := ⟨rfl, rfl, rfl⟩

example : haftAnrechnung .vorrueckung true true true true .offen false 12 = none ∧
    haftAnrechnung .vorrueckung true true true false .nein false 12 = some 12 ∧
    haftAnrechnung .vorrueckung true true true true .ja false 12 = some 12 ∧
    haftAnrechnung .vorrueckung true true false true .nein false 12 = none ∧
    haftAnrechnung .vorrueckung false true true true .nein false 12 = none ∧
    haftAnrechnung .vorrueckung true false true true .nein false 12 = none := by decide

/-- § 7 Abs 1 OFG: Zahl der an Bewerber mit Amtsbescheinigung zu vergebenden Geschäftsstellen: ein Viertel, höchstens die Zahl
der zu berücksichtigenden Anbote geeigneter Bewerber. `none`, wenn die Zahl nicht durch vier teilbar ist und die Anbote über die
ganze Zahl der Viertel hinausgehen (Rundung nicht geregelt).
@key 10008113/p7/abs1 -/
def viertel (stellen anbote : Nat) : Option Nat :=
  if anbote ≤ stellen / 4 then some anbote
  else if stellen % 4 = 0 then some (stellen / 4)
  else none

/-- Vorhandene Anbote begrenzen nach unten, das Viertel nach oben. -/
theorem viertel_nie_mehr_als_anbote (s a n : Nat) (h : viertel s a = some n) : n ≤ a ∧ 4 * n ≤ s := by
  unfold viertel at h
  split at h
  · injection h with h; omega
  · split at h
    · injection h with h; omega
    · simp at h

theorem viertel_nicht_teilbar :
    viertel 8 5 = some 2 ∧ viertel 8 1 = some 1 ∧ viertel 10 2 = some 2 ∧ viertel 10 3 = none ∧ viertel 3 1 = none := by
  decide

end AustrianLawLean.OFG.Beguenstigungen
