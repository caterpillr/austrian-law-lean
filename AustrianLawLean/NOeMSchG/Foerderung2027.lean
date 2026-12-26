import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.NOeMSchG.Foerderung

/-!
# NÖ Musikschulgesetz 2000: Förderung ab 1. Jänner 2027 und Übergang (§§ 12, 13 und 15 Abs 6 bis 9 NÖ MSchG 2000, LGBl. Nr. 16/2024)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht konsolidiert Niederösterreich (Gesetzesnummer `20000771`), Fassung vom 2. Jänner 2027: § 12 (`LNO40070542`),
§ 13 (`LNO40070543`), § 15 (`LNO40070545`; bis Ende 2026 gilt `LNO40073469` ohne die Abs 6 bis 9). § 16 Abs 3 lässt diese Fassung am
1. Jänner 2027 in Kraft treten. § 1 Abs 2 (`LNO40070531`, seit 1. September 2026) verlangt für eine Musikschule mindestens 300
Wochenstunden. Quelle: Rechtsinformationssystem des Bundes (RIS), abgerufen am 26. Dezember 2026, CC BY 4.0.

Zitate:
* **§ 12 Abs 2 NÖ MSchG 2000:** „Das Land Niederösterreich fördert Hauptfachunterricht ausschließlich von Kindern und Jugendlichen bis zum vollendeten 24. Lebensjahr (Stichtag 30. Oktober des jeweiligen Schuljahres), sowie Hauptfach- und Ergänzungsfachunterricht in Gruppen, wenn der überwiegende Teil der teilnehmenden Kinder und Jugendlichen zum Stichtag das 24. Lebensjahr noch nicht vollendet hat.“
* **§ 13 Abs 2 Z 2 Satz 1 NÖ MSchG 2000:** „Für die Berechnung der Förderung werden seitens des Fördergebers 30 % der errechneten Personalkosten der Lehrenden für die förderbaren Wochenstunden herangezogen.“
* **§ 13 Abs 2 Z 4 Satz 1 NÖ MSchG 2000:** „Zusätzlich zu den Fördermitteln gemäß Abs. 2 Z 2 wird seitens des Landes Niederösterreich ein variabler Förderanteil bei Erfüllung von Indikatoren durch die Musikschulerhalterin bzw. den Musikschulerhalter im Ausmaß von höchstens 15 % der errechneten Personalkosten vergeben.“
* **§ 12 Abs 3 Satz 1 NÖ MSchG 2000:** „Die sich aus § 13 ergebende Höhe der Förderung einer Musikschule verringert sich bis zu 25 %, wenn die von der Landesregierung festzusetzenden Maßnahmen bezüglich der strukturellen Vorgaben der Unterrichtsformen und Angebote, wie insbesondere der Anteil der Wochenstunden im Einzelunterricht, der Anteil der Ergänzungsfächer und der Anteil der Wochenstunden im Hauptfachunterricht in einem festzulegenden Fachbereich, nicht eingehalten werden.“
* **§ 13 Abs 2 Z 1 NÖ MSchG 2000:** „Gefördert wird maximal jene Anzahl der Wochenstunden, die gemäß NÖ Musikschulplan für die betreffende Musikschule einschließlich ihrer Außenstellen vorgesehen ist.“
* **§ 12 Abs 9 NÖ MSchG 2000 (Einleitung):** „Die Förderung setzt voraus, dass sich die Musikschulerhalterin bzw. der Musikschulerhalter bereit erklärt, folgende Schülerinnen und Schüler aufzunehmen:“
* **§ 13 Abs 3 NÖ MSchG 2000:** „Von den für die niederösterreichischen Musikschulen gemäß Abs. 1 zur Verfügung zu stellenden Gesamtmitteln ist ein Betrag von höchstens 10 % als Strukturförderung jeweils auf Vorschlag des Musikschulbeirates, insbesondere“ zu vergeben.
* **§ 15 Abs 6 NÖ MSchG 2000:** „Erfüllt eine Musikschule die Voraussetzungen nach dem III. Abschnitt, erhält sie eine Förderung nach dem III. Abschnitt.“ Die Förderung beträgt „in den Förderjahren 2027 und 2028 mindestens 100 % der im Förderjahr 2026 ausbezahlten Förderung“ und „in den Förderjahren 2029 und 2030 mindestens 90 % der im Förderjahr 2026 ausbezahlten Förderung.“
* **§ 15 Abs 7 NÖ MSchG 2000:** „Eine Musikschule, die am 30. Oktober des dem jeweiligen Förderjahr vorangehenden Jahres im NÖ Musikschulplan in der jeweils gültigen Fassung mit 100 bis zu 249,9 Wochenstunden angeführt ist, erhält“ 80 % (2027), 70 % (2028) und 60 % (2029 und 2030) „der im Förderjahr 2026 ausbezahlten Förderung, wenn Umfang und Qualität des Unterrichts am 30. Oktober des dem Förderjahr vorangehenden Jahres zumindest gleich groß sind, wie am 30. Oktober 2026.“
* **§ 15 Abs 8 NÖ MSchG 2000:** „Eine Musikschule, die am 30. Oktober des dem jeweiligen Förderjahr vorangehenden Jahres im NÖ Musikschulplan in der jeweils gültigen Fassung mit 250 bis zu 299,9 Wochenstunden angeführt ist, erhält“ 100 % (2027 und 2028) und 90 % (2029 und 2030), wiederum bei zumindest gleichem Umfang und gleicher Qualität.
* **§ 15 Abs 9 NÖ MSchG 2000:** „Für Musikschulerhalterinnen bzw. Musikschulerhalter, die im Sinne des § 1 Abs. 1 weder eine Gemeinde noch ein Gemeindeverband sind, gelten die Übergangsbestimmungen gemäß Abs. 7 und 8 sinngemäß, wenn Umfang und Qualität des Unterrichts am 30. Oktober des dem Förderjahr vorangehenden Jahres zumindest gleich groß sind, wie am 30. Oktober 2026.“

Lesarten (der Wortlaut entscheidet sie nicht):
* **Annahmen:** Die Musikschule entspricht dem Gesetz, steht im NÖ Musikschulplan (§ 12 Abs 1) und der Erhalter erklärt die Aufnahmebereitschaft
  (§ 12 Abs 9); diese Tatsachen sind nicht Eingaben der Funktionen.
* **Schuljahr:** Es beginnt am 1. September.
* **Geburtstag am Stichtag:** „bis zum vollendeten 24. Lebensjahr“: Fällt der 24. Geburtstag auf den 30. Oktober, gibt das Modell
  `offen` (§ 903 Satz 1 ABGB lässt das Jahr am Geburtstag vollendet sein, „bis zum“ kann den Stichtag noch einschließen).
* **Überwiegender Teil:** mehr als die Hälfte der Teilnehmenden; bei genau der Hälfte ist die Gruppe nicht gefördert.
* **Wer unter Abs 6 fällt:** Abs 6 und die Abs 7 und 8 stehen nebeneinander. Das Modell liest Abs 6 für Musikschulen mit mindestens
  300 Wochenstunden (die nach § 1 Abs 2 die Voraussetzungen des III. Abschnitts erfüllen können) und Abs 7 und 8 für die kleineren,
  die nach § 1 Abs 2 keine Musikschule dieses Gesetzes mehr sind.
* **„wenn Umfang und Qualität …“:** Der Halbsatz steht hinter der letzten Ziffer der Abs 7 und 8. Das Modell lässt offen, ob er auch
  für das Förderjahr 2028 gilt (`offen`, wenn sie dort fehlt); für 2027 ist sie durch den Vergleich des 30. Oktober 2026 mit sich selbst erfüllt.
* **Betrag bei fehlender Voraussetzung:** Fehlt sie, nennt der Text keinen Betrag (`nichtGeregelt`), nicht null.

Nicht modelliert: § 12 Abs 4 bis 8, die errechneten Personalkosten im Einzelnen (Gehaltsschema
des NÖ Gemeinde-Vertragsbedienstetengesetzes 1976 und des NÖ Gemeinde-Bedienstetengesetzes 2025), die Indikatoren des Musikschulplans,
die Verteilung der Strukturförderung, § 15 Abs 5 (nur als Eingabe, dann `offen`) und Abs 5a (Stichtag 2005 und Übergang der Verwendungsgruppen bis 2026).

## Geltungsbeginn

§§ 12 und 13 in dieser Fassung und § 15 Abs 6 bis 9 treten am 1. Jänner 2027 in Kraft (§ 16 Abs 3 Satz 2 nennt die §§ 12 Abs 2 bis 9, 13
und 15 Abs 4 und 6 bis 9). `hauptfachGefoerdert` antwortet vor 2027 `none`, `uebergang` für Förderjahre außerhalb 2027 bis 2030 `nichtGeregelt`. Gelesen: §§ 15 und 16 im
ganzen.

## Rechtsprechung

Abfrage im RIS am 23. Dezember 2026 (Justiz, Vwgh, Vfgh, Lvwg; Norm ‚NÖ Musikschulgesetz 2000‘): keine Treffer (Vermerk im Modul
`NOeMSchG/Schulgeld.lean`); zu der erst ab 2027 geltenden Fassung gibt es daher keine Lesart aus der Rechtsprechung.

## Befunde

* **Die Abs 7 und 8 geben Musikschulen unter 300 Wochenstunden nie mehr als 100 % der Förderung 2026 (`uebergang_kleine_hoechstens_2026`).** Nach dem
  seit 1. September 2026 geltenden § 1 Abs 2 sind diese keine Musikschulen im Sinn des Gesetzes mehr.
* **Die Höchstgrenzen der Förderanteile sind 30 % fest plus höchstens 15 % variabel, zusammen höchstens 45 % der errechneten
  Personalkosten (`foerderung_hoechstens_45`).**
-/

-- Modultabelle: §§ 12, 13 und 15 NÖ MSchG 2000 ab 2027 (Altersgrenze 24, Fördersätze 30 und 15 %, Übergang 2027 bis 2030) | `foerderung_hoechstens_45`, `uebergang_kleine_hoechstens_2026`

namespace AustrianLawLean.NOeMSchG.Foerderung2027

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.Wertung

/-! ## Altersgrenze (§ 12 Abs 2) -/

/-- Die neue Fassung gilt seit dem 1. Jänner 2027. -/
def neueFassungGilt (tag : Datum) : Bool := Datum.le ⟨2027, 1, 1⟩ tag

/-- Stichtag des Schuljahres, in das `tag` fällt: der 30. Oktober; das Schuljahr beginnt am 1. September (Lesart). -/
def stichtag (tag : Datum) : Datum := ⟨if 9 ≤ tag.monat then tag.jahr else tag.jahr - 1, 10, 30⟩

/-- § 12 Abs 2, Hauptfachunterricht am `tag`: gefördert ‚ja‘, solange das 24. Lebensjahr am Stichtag nicht vollendet ist, ‚nein‘ danach;
    am 24. Geburtstag selbst ‚offen‘ (Lesart). Vor dem 1. Jänner 2027 und bei einer Geburt nach dem `tag` `none`. Der Gruppenunterricht steht in `gruppeGefoerdert`. -/
def hauptfachGefoerdert (geburt tag : Datum) : Option Wertung :=
  if neueFassungGilt tag && Datum.le geburt tag then
    some (if vollendetAmAnfang geburt (stichtag tag) 24 = false then .ja
      else if vollendetNachAblauf geburt (stichtag tag) 24 then .nein
      else .offen)
  else none

/-- Wer am Stichtag das 24. Lebensjahr nicht vollendet hat, ist gefördert. -/
theorem hauptfach_ja (g t : Datum) (ht : neueFassungGilt t = true) (hg : Datum.le g t = true)
    (h : vollendetAmAnfang g (stichtag t) 24 = false) : hauptfachGefoerdert g t = some .ja := by
  unfold hauptfachGefoerdert
  simp [ht, hg, h]

/-- Stichtag 30. Oktober 2027: Geburt am 31. Oktober 2003 gefördert, am 29. Oktober 2003 nicht, am 30. Oktober 2003 offen. Unterricht im Frühjahr
    2027 zählt zum Stichtag 30. Oktober 2026. Vor 2027 keine Antwort. -/
example : hauptfachGefoerdert ⟨2003, 10, 31⟩ ⟨2027, 10, 1⟩ = some .ja ∧ hauptfachGefoerdert ⟨2003, 10, 29⟩ ⟨2027, 10, 1⟩ = some .nein
    ∧ hauptfachGefoerdert ⟨2003, 10, 30⟩ ⟨2027, 10, 1⟩ = some .offen ∧ hauptfachGefoerdert ⟨2002, 11, 1⟩ ⟨2027, 2, 1⟩ = some .ja
    ∧ hauptfachGefoerdert ⟨2002, 11, 1⟩ ⟨2027, 9, 1⟩ = some .nein ∧ hauptfachGefoerdert ⟨2010, 1, 1⟩ ⟨2026, 12, 31⟩ = none := by
  decide +kernel

/-- § 12 Abs 2, Gruppenunterricht am `tag`: gefördert, wenn der überwiegende Teil der Teilnehmenden das 24. Lebensjahr am Stichtag
    noch nicht vollendet hat (mehr als die Hälfte). `none` vor dem 1. Jänner 2027 und wenn mehr Personen unter 24 angegeben sind als
    teilnehmen. -/
def gruppeGefoerdert (tag : Datum) (teilnehmende unter24 : Nat) : Option Bool :=
  if !neueFassungGilt tag || teilnehmende < unter24 then none else some (teilnehmende < 2 * unter24)

theorem gruppe_haelfte_nicht (t : Datum) (ht : neueFassungGilt t = true) (n : Nat) : gruppeGefoerdert t (2 * n) n = some false := by
  have h : ¬ 2 * n < n := by omega
  simp [gruppeGefoerdert, ht, h]

example : gruppeGefoerdert ⟨2027, 1, 1⟩ 7 4 = some true ∧ gruppeGefoerdert ⟨2027, 1, 1⟩ 7 3 = some false
    ∧ gruppeGefoerdert ⟨2027, 1, 1⟩ 8 4 = some false ∧ gruppeGefoerdert ⟨2027, 1, 1⟩ 3 10 = none
    ∧ gruppeGefoerdert ⟨2026, 12, 31⟩ 7 4 = none := by decide +kernel

/-- § 12 Abs 9: Aufnahmereihenfolge, die die Förderung voraussetzt: Hauptwohnsitz im Gebiet der Musikschule vorrangig (Rang 0), die
    beiden anderen Gruppen nach ihr (Rang 1, untereinander ohne Reihenfolge). -/
inductive Wohnsitzlage where
  | imGebiet
  | niederoesterreichAusserhalbJederGefoerderten
  | niederoesterreichOhneDasHauptfach
  deriving DecidableEq, Repr

def aufnahmeRang : Wohnsitzlage → Nat
  | .imGebiet => 0
  | .niederoesterreichAusserhalbJederGefoerderten => 1
  | .niederoesterreichOhneDasHauptfach => 1

theorem gebiet_geht_vor (w : Wohnsitzlage) : aufnahmeRang .imGebiet ≤ aufnahmeRang w := by
  cases w <;> decide

example : aufnahmeRang .niederoesterreichOhneDasHauptfach = aufnahmeRang .niederoesterreichAusserhalbJederGefoerderten := rfl

/-! ## Fördersätze (§ 13) -/

/-- § 13 Abs 2 Z 2 und 4: die errechneten Personalkosten (vierzehnfaches Monatsentgelt, Lohnnebenkosten und Zulagen, in Cent) für die
    förderbaren Wochenstunden. Alle drei Eingaben gelten für die förderbaren Wochenstunden; `lohnnebenCent` und `zulagenCent` sind Jahresbeträge,
    das Monatsentgelt wird vierzehnfach gezählt. -/
def errechnetePersonalkostenCent (monatsentgeltCent lohnnebenCent zulagenCent : Nat) : Nat :=
  14 * monatsentgeltCent + lohnnebenCent + zulagenCent

/-- § 13 Abs 2 Z 2 und 4: 30 % fest plus der variable Anteil in Prozent, höchstens 15 %, in Hundertstelcent; ein höherer variabler Anteil ist
    nicht vorgesehen (`none`). `kostenCent` sind die errechneten Kosten der förderbaren Wochenstunden. -/
def foerderungHundertstelCent (kostenCent variabelProzent : Nat) : Option Nat :=
  if variabelProzent ≤ 15 then some (kostenCent * (30 + variabelProzent)) else none

/-- Mehr als 45 % der errechneten Personalkosten gibt es nach diesen beiden Ziffern nicht. -/
theorem foerderung_hoechstens_45 (k p b : Nat) (h : foerderungHundertstelCent k p = some b) : b ≤ k * 45 := by
  unfold foerderungHundertstelCent at h
  split at h
  · rename_i hp
    cases h
    exact Nat.mul_le_mul_left k (by omega)
  · exact absurd h (by simp)

/-- Beispiele: 10 000 Euro Kosten bei 0 % variabel 3 000 Euro, bei 15 % 4 500 Euro, 16 % nicht vorgesehen. -/
example : foerderungHundertstelCent 1000000 0 = some 30000000 ∧ foerderungHundertstelCent 1000000 15 = some 45000000
    ∧ foerderungHundertstelCent 1000000 16 = none := by decide

example : errechnetePersonalkostenCent 300000 50000 10000 = 4260000 := rfl

/-- § 13 Abs 3: höchstens 10 % der Gesamtmittel als Strukturförderung (bis 2026 waren es 5 %, `NOeMSchG/Foerderung.lean`). -/
def strukturZulaessig (strukturCent gesamtCent : Nat) : Bool := strukturCent * 10 ≤ gesamtCent

example : strukturZulaessig 1000 10000 = true ∧ strukturZulaessig 1001 10000 = false := by decide

/-! ## Kürzung und Musikschulplan (§ 12 Abs 3, § 13 Abs 2 Z 1) -/

/-- § 12 Abs 3 (neu) wiederholt § 12 Abs 2 (alt) wörtlich: Kürzung bis zu 25 % bei nicht eingehaltenen Strukturvorgaben. -/
def kuerzungRahmen (vorgabenEingehalten : Bool) (foerderungCent : Nat) : Rat × Rat :=
  AustrianLawLean.NOeMSchG.Foerderung.gekuerzteFoerderungRahmen vorgabenEingehalten foerderungCent

/-- § 13 Abs 2 Z 1: höchstens die im Musikschulplan vorgesehenen Wochenstunden (wie § 13 Abs 3 Z 1 der alten Fassung). -/
def foerderbareStundenZehntel (gehalten vorgesehen : Nat) : Nat :=
  AustrianLawLean.NOeMSchG.Foerderung.foerderbareStundenZehntel gehalten vorgesehen

example : kuerzungRahmen false 100000 = (75000, 100000) ∧ foerderbareStundenZehntel 4200 4000 = 4000 := by decide +kernel

/-! ## Übergang 2027 bis 2030 (§ 15 Abs 6 bis 9) -/

/-- Was § 15 über die Förderung eines Jahres sagt. -/
inductive Uebergang where
  /-- Abs 6: mindestens dieser Betrag (Cent). -/
  | mindestens (cent : Rat)
  /-- Abs 7 bis 9: dieser Betrag (Cent). -/
  | genau (cent : Rat)
  /-- Der Text nennt für diesen Fall keinen Betrag. -/
  | nichtGeregelt
  /-- Ob die Voraussetzung „Umfang und Qualität“ schon vor 2029 zählt, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 15 Abs 7: Prozentsatz für 100 bis 249,9 Wochenstunden. -/
def prozentAbs7 (jahr : Nat) : Option Nat :=
  match jahr with
  | 2027 => some 80
  | 2028 => some 70
  | 2029 => some 60
  | 2030 => some 60
  | _ => none

/-- § 15 Abs 8: Prozentsatz für 250 bis 299,9 Wochenstunden. -/
def prozentAbs8 (jahr : Nat) : Option Nat :=
  match jahr with
  | 2027 => some 100
  | 2028 => some 100
  | 2029 => some 90
  | 2030 => some 90
  | _ => none

/-- § 15 Abs 6: Mindestprozentsatz für Musikschulen nach dem III. Abschnitt. -/
def prozentAbs6 (jahr : Nat) : Option Nat := prozentAbs8 jahr

/-- Der Anteil bei zumindest gleichem Umfang und gleicher Qualität (`qualitaet`). Für 2027 vergleicht der Text den 30. Oktober 2026 mit sich
    selbst, die Voraussetzung ist also erfüllt. Fehlt sie später: in den Förderjahren 2029 und 2030 kein Betrag (`nichtGeregelt`), 2028 offen
    (Lesart). -/
def mitQualitaet (qualitaet : Bool) (jahr prozent foerderung2026Cent : Nat) : Uebergang :=
  if qualitaet || jahr == 2027 then .genau ((foerderung2026Cent : Rat) * prozent / 100)
  else if 2029 ≤ jahr then .nichtGeregelt
  else .offen

/-- § 15 Abs 6 bis 8 für Erhalter, die Gemeinde oder Gemeindeverband sind. `stundenZehntel`: Wochenstunden laut Musikschulplan am
    30. Oktober des Vorjahres, in Zehntelstunden; `erfuelltAbschnittIII`: die Voraussetzungen des III. Abschnitts; `gefuehrt2005`: am 30. Oktober
    2005 mit 80 bis 99,9 Wochenstunden angeführt (§ 15 Abs 5, der daneben gilt und hier nicht gerechnet wird: `offen`). -/
def uebergang (jahr stundenZehntel : Nat) (gefuehrt2005 erfuelltAbschnittIII qualitaet : Bool) (foerderung2026Cent : Nat) : Uebergang :=
  if gefuehrt2005 then .offen
  else if 3000 ≤ stundenZehntel then
    if erfuelltAbschnittIII then
      match prozentAbs6 jahr with
      | some p => .mindestens ((foerderung2026Cent : Rat) * p / 100)
      | none => .nichtGeregelt
    else .nichtGeregelt
  else if 2500 ≤ stundenZehntel then
    match prozentAbs8 jahr with
    | some p => mitQualitaet qualitaet jahr p foerderung2026Cent
    | none => .nichtGeregelt
  else if 1000 ≤ stundenZehntel then
    match prozentAbs7 jahr with
    | some p => mitQualitaet qualitaet jahr p foerderung2026Cent
    | none => .nichtGeregelt
  else .nichtGeregelt

/-- § 15 Abs 9: für Erhalter, die weder Gemeinde noch Gemeindeverband sind, die Abs 7 und 8 sinngemäß, aber nur bei gleichem Umfang und
    gleicher Qualität (ohne die Voraussetzung kein Betrag). -/
def uebergangAndererErhalter (jahr stundenZehntel : Nat) (gefuehrt2005 qualitaet : Bool) (foerderung2026Cent : Nat) : Uebergang :=
  if qualitaet = false ∧ jahr ≠ 2027 then .nichtGeregelt
  else if stundenZehntel < 3000 then uebergang jahr stundenZehntel gefuehrt2005 false true foerderung2026Cent
  else .nichtGeregelt

/-- Die Abs 7 und 8 geben Musikschulen unter 300 Wochenstunden höchstens die Förderung 2026 (Abs 5 nicht gerechnet). -/
theorem uebergang_kleine_hoechstens_2026 (jahr s : Nat) (a e q : Bool) (f : Nat) (b : Rat) (hs : s < 3000)
    (h : uebergang jahr s a e q f = .genau b) :
    ∃ p : Nat, p ≤ 100 ∧ b = (f : Rat) * p / 100 := by
  have hn : ¬ 3000 ≤ s := by omega
  cases a with
  | true => simp [uebergang] at h
  | false =>
  simp only [uebergang, Bool.false_eq_true, ↓reduceIte, ite_eq_right hn] at h
  have key : ∀ (p : Nat), mitQualitaet q jahr p f = .genau b → b = (f : Rat) * p / 100 := by
    intro p hp
    unfold mitQualitaet at hp
    split at hp
    · exact (Uebergang.genau.inj hp).symm
    · split at hp <;> exact absurd hp (by simp)
  split at h
  · split at h
    case h_1 p hp =>
      refine ⟨p, ?_, key p h⟩
      unfold prozentAbs8 at hp
      split at hp <;> first | (cases hp; omega) | exact absurd hp (by simp)
    case h_2 => exact absurd h (by simp)
  · split at h
    · split at h
      case h_1 p hp =>
        refine ⟨p, ?_, key p h⟩
        unfold prozentAbs7 at hp
        split at hp <;> first | (cases hp; omega) | exact absurd hp (by simp)
      case h_2 => exact absurd h (by simp)
    · exact absurd h (by simp)

/-- Beispiele zu den Stundenstufen (2027, Förderung 2026: 100 000 Euro): unter 100 Wochenstunden nicht geregelt, 249,9 bekommt 80 %,
    250 bekommt 100 %, 300 mit III. Abschnitt mindestens 100 %; wer 2005 mit 80 bis 99,9 geführt war, offen (Abs 5). -/
example : uebergang 2027 999 false false true 10000000 = .nichtGeregelt ∧ uebergang 2027 1000 false false true 10000000 = .genau 8000000
    ∧ uebergang 2027 2499 false false true 10000000 = .genau 8000000 ∧ uebergang 2027 2500 false false true 10000000 = .genau 10000000
    ∧ uebergang 2027 2999 false false true 10000000 = .genau 10000000 ∧ uebergang 2027 3000 false true true 10000000 = .mindestens 10000000
    ∧ uebergang 2027 3000 false false true 10000000 = .nichtGeregelt ∧ uebergang 2027 999 true true true 10000000 = .offen
    ∧ uebergang 2027 1000 false false false 10000000 = .genau 8000000 := by decide +kernel

/-- Beispiele zum Verlauf: 2028 70 %, 2029 60 %, 2030 90 %; 2031 nicht mehr. -/
example : uebergang 2028 1000 false false true 10000000 = .genau 7000000 ∧ uebergang 2029 1000 false false true 10000000 = .genau 6000000
    ∧ uebergang 2030 2500 false false true 10000000 = .genau 9000000 ∧ uebergang 2029 3000 false true false 10000000 = .mindestens 9000000
    ∧ uebergang 2031 1000 false false true 10000000 = .nichtGeregelt ∧ uebergang 2026 1000 false false true 10000000 = .nichtGeregelt := by
  decide +kernel

/-- Beispiele ohne gleichen Umfang: 2028 offen, 2029 kein Betrag; für andere Erhalter ab 2028 kein Betrag. -/
example : uebergang 2028 1000 false false false 10000000 = .offen ∧ uebergang 2029 1000 false false false 10000000 = .nichtGeregelt
    ∧ uebergangAndererErhalter 2028 1000 false false 10000000 = .nichtGeregelt
    ∧ uebergangAndererErhalter 2027 1000 false false 10000000 = .genau 8000000
    ∧ uebergangAndererErhalter 2027 900 true true 10000000 = .offen
    ∧ uebergangAndererErhalter 2027 3000 false true 10000000 = .nichtGeregelt := by decide +kernel

end AustrianLawLean.NOeMSchG.Foerderung2027
