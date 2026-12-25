import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Fachhochschulgesetz: Umfang und Aufbau der Studiengänge (§ 3 Abs 2 Z 2, 2a, 3 und 10 FHG)

Fassung: RIS, Fachhochschulgesetz (Gesetzesnummer `10009895`), § 3 (`NOR40278442`, gültig ab 2. Juli 2026), gelesen am 25. Dezember 2026.
Frühere Fassungen, gelesen am 25. Dezember 2026: `NOR40196351` (Fassung am 31. Dezember 2020), `NOR40225380` (am 30. September 2021),
`NOR40237273` (am 30. Juni 2024), `NOR40261604` (am 1. Juli 2026), `NOR40129964` (ab 1. März 2012).

* **§ 3 Abs 2 Z 2 FHG:** „Der Arbeitsaufwand für Fachhochschul-Bachelorstudiengänge hat 180 ECTS-Anrechnungspunkte und für
  Fachhochschul-Masterstudiengänge 60, 90 oder 120 ECTS-Anrechnungspunkte zu betragen, wobei dem Arbeitsaufwand eines Studienjahres 60
  Anrechnungspunkte und dem Arbeitsaufwand eines Semesters 30 Anrechnungspunkte zugeteilt werden.“ Weiter: „Für berufsbegleitende
  Fachhochschul-Studiengänge kann die Zuteilung der ECTS-Anrechnungspunkte auf das Studienjahr auch unterschritten werden. Wird der Zugang
  zu einem Fachhochschul-Studiengang gemäß § 4 Abs. 4 vierter Satz beschränkt, so kann die Anzahl der Anrechnungspunkte um bis zu 60
  ECTS-Anrechnungspunkte reduziert werden.“
* **§ 3 Abs 2 Z 2a FHG:** „Fachhochschul-Bachelorstudiengänge dürfen nur in Verbindung mit Fachhochschul-Masterstudiengängen derselben
  Fachhochschule eingerichtet werden.“
* **§ 3 Abs 2 Z 3 FHG:** „Im Rahmen von Fachhochschul-Bachelorstudiengängen ist den Studierenden ein Berufspraktikum vorzuschreiben, das
  einen ausbildungsrelevanten Teil des Studiums darstellt.“
* **§ 3 Abs 2 Z 10 FHG** (Ende eines gemeinsamen Studienprogramms oder gemeinsam eingerichteten Studiums): „[…] innerhalb einer
  angemessenen Frist, die jedenfalls die Studiendauer zuzüglich von zwei Semestern zu umfassen hat, möglich ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Das Modell rechnet ab dem 1. Jänner 2021 (§ 3 in der Fassung BGBl. I Nr. 77/2020, § 26 Abs 11 FHG); für frühere Stichtage antwortet es
`none` (damals auch Fachhochschul-Diplomstudiengänge). Zwei Unterschiede zwischen den Fassungen sind abgebildet: Bis 30. September 2021
erlaubte der Text die Unterschreitung nur berufsbegleitenden **Bachelor**studiengängen (BGBl. I Nr. 177/2021 ab 1. Oktober 2021, § 26 Abs 13);
den Satz über 60 Punkte je Studienjahr enthält das FHG selbst erst ab dem 2. Juli 2026 (BGBl. I Nr. 48/2026, § 26 Abs 17), davor verwies es
auf § 54 Abs 2 UG, der hier nicht gelesen ist. Fachhochschul-Diplomstudiengänge waren bis 31. Dezember 2021 abzuschließen (§ 27 Abs 17 FHG)
und kommen nicht vor. `einstellungsfrist` hat einen eigenen Stichtag: Der Satz mit ‚Studiendauer zuzüglich von zwei Semestern‘ steht
seit 1. Oktober 2017 im Gesetz (BGBl. I Nr. 129/2017, `NOR40196351`); die Fassung ab 1. März 2012 (`NOR40129964`) enthält in § 3 Abs 2
Z 10 keine Frist, davor antwortet die Funktion mit `none`. `curriculumPraktikum` hat keinen Stichtag: Für das Praktikum im
Bachelorstudiengang lautet der Text am 31. Dezember 2020 gleich.

## Rechtsprechung

Abgefragt am 25. 12. 2026: `ris.py judikatur "FHG §3"` bei VwGH (1 Treffer), Justiz, VfGH und LVwG (je 0). Der Treffer, VwGH 27. 5. 2025,
Ra 2024/08/0048 (`ECLI:AT:VWGH:2025:RA2024080048.L07`), betrifft die Dauer einer Ausbildung nach § 12 Abs 4 AlVG, nicht die Regeln dieses
Moduls.

## Befunde

* **Studienumfang (`ectsZulaessig`):** Ohne Zugangsbeschränkung genau 180 (Bachelor) oder 60, 90, 120 (Master). Ist der Zugang auf eine
  Zielgruppe mit Berufserfahrung beschränkt, liegt ein Bachelor zwischen 120 und 180 (`reduktion_bachelor`); beim Master deckt die Reduktion
  „um bis zu 60“ jede Zahl von 1 bis 120 (`reduktion_master`), weil die drei Ausgangszahlen um höchstens 60 auseinanderliegen. Ob ein Master
  mit 0 Punkten (60 minus 60) zulässig wäre, lässt das Modell offen (**Lesart**).
* **Die Reduktion erlaubt nur mehr (`reduktion_nie_enger`):** Was ohne Beschränkung zulässig ist, bleibt es mit ihr.
* **Berufsbegleitend vor Oktober 2021 (`master_berufsbegleitend_fassungen`):** Bis 30. September 2021 nennt der Satz nur
  Bachelorstudiengänge; für einen berufsbegleitenden Master antwortet das Modell dort `offen`, seit 1. Oktober 2021 `ja`.
* **Auslaufende Studienprogramme (`einstellungsfrist`):** Studiendauer plus zwei Semester ist nur die Untergrenze; darüber entscheidet
  „angemessen“.

## Nicht modelliert

* Die Ziele nach Abs 1, die Freiheit der Lehre, Integrität, das Curriculum (Z 5), Lehrveranstaltungsgestaltung und -bewertung (Z 8, 9),
  die jährliche Bestätigung (Z 7): Grundsätze und Inhaltsvorgaben ohne berechenbare Rechtsfolge.
* Das Semester („30 Anrechnungspunkte“) und ein letztes, halbes Studienjahr: `jahresEctsZulaessig` meint ein volles Studienjahr.
* Die Berechnung der Punkte nach dem UG-Verweis, die Arten gemeinsamer Studien (Z 10) und ihre Urkunden.
* Ob die Zielgruppenbeschränkung nach § 4 Abs 4 vierter Satz selbst zulässig ist; `zielgruppeBeschraenkt` ist Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 3 Abs 2 Z 2, 2a, 3, 10 FHG: ECTS-Umfang, Reduktion, Berufspraktikum, Auslaufen von Studienprogrammen | `reduktion_bachelor`, `reduktion_master`, `reduktion_nie_enger`, `einstellungsfrist_monoton`

namespace AustrianLawLean.FHG.Studium

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Monoton)

/-- Art des Studiengangs. -/
inductive Studienart where
  | bachelor
  | master
  deriving DecidableEq, Repr

/-- Beginn der modellierten Fassung (BGBl. I Nr. 77/2020). -/
def abJaenner2021 : Datum := ⟨2021, 1, 1⟩

/-- Ab diesem Tag dürfen alle berufsbegleitenden Studiengänge unterschreiten (BGBl. I Nr. 177/2021). -/
def abOktober2021 : Datum := ⟨2021, 10, 1⟩

/-- Ab diesem Tag steht die Zuteilung von 60 Punkten je Studienjahr im FHG selbst (BGBl. I Nr. 48/2026). -/
def abJuli2026 : Datum := ⟨2026, 7, 2⟩

/-- § 3 Abs 2 Z 2 FHG: Ist ein Gesamtumfang von `n` ECTS-Anrechnungspunkten zulässig? `zielgruppeBeschraenkt`: Der Zugang ist nach § 4 Abs 4
    vierter Satz beschränkt (dann darf um bis zu 60 reduziert werden). `none`: Stichtag vor der modellierten Fassung. -/
def ectsZulaessig (art : Studienart) (n : Nat) (zielgruppeBeschraenkt : Bool) (stichtag : Datum) : Option Wertung :=
  if stichtag.lt abJaenner2021 then none
  else some <|
    match art, zielgruppeBeschraenkt with
    | .bachelor, false => .ofBool (n == 180)
    | .bachelor, true => .ofBool (decide (120 ≤ n ∧ n ≤ 180))
    | .master, false => .ofBool (n == 60 || n == 90 || n == 120)
    | .master, true => if n = 0 then .offen else .ofBool (decide (n ≤ 120))

/-- Ohne Beschränkung: genau 180 für den Bachelor, 60, 90 oder 120 für den Master; an jeder Grenze beidseitig. -/
theorem umfang_grenzen :
    ectsZulaessig .bachelor 180 false ⟨2026, 9, 1⟩ = some .ja ∧ ectsZulaessig .bachelor 179 false ⟨2026, 9, 1⟩ = some .nein ∧
    ectsZulaessig .bachelor 181 false ⟨2026, 9, 1⟩ = some .nein ∧ ectsZulaessig .master 90 false ⟨2026, 9, 1⟩ = some .ja ∧
    ectsZulaessig .master 89 false ⟨2026, 9, 1⟩ = some .nein ∧ ectsZulaessig .master 121 false ⟨2026, 9, 1⟩ = some .nein := by decide

/-- Stichtag: am 31. Dezember 2020 nicht modelliert, am 1. Jänner 2021 schon. -/
theorem umfang_stichtag :
    ectsZulaessig .bachelor 180 false ⟨2020, 12, 31⟩ = none ∧ ectsZulaessig .bachelor 180 false ⟨2021, 1, 1⟩ = some .ja := by decide

/-- § 3 Abs 2 Z 2 letzter Satz: Ein beschränkter Bachelor liegt zwischen 120 und 180 Punkten. -/
theorem reduktion_bachelor (n : Nat) (t : Datum) (ht : t.lt abJaenner2021 = false) :
    ectsZulaessig .bachelor n true t = some .ja ↔ 120 ≤ n ∧ n ≤ 180 := by
  by_cases h : 120 ≤ n ∧ n ≤ 180 <;> simp [ectsZulaessig, ht, Wertung.ofBool, h]

example : ectsZulaessig .bachelor 120 true ⟨2026, 9, 1⟩ = some .ja := (reduktion_bachelor 120 _ (by decide)).2 (by decide)

/-- Ein beschränkter Master kann jede Zahl von 1 bis 120 haben. -/
theorem reduktion_master (n : Nat) (t : Datum) (ht : t.lt abJaenner2021 = false) :
    ectsZulaessig .master n true t = some .ja ↔ 1 ≤ n ∧ n ≤ 120 := by
  by_cases h0 : n = 0
  · simp [ectsZulaessig, ht, h0]
  · by_cases h : n ≤ 120 <;> simp [ectsZulaessig, ht, h0, Wertung.ofBool, h] <;> omega

example : ectsZulaessig .master 30 true ⟨2026, 9, 1⟩ = some .ja := (reduktion_master 30 _ (by decide)).2 (by decide)

/-- Die Beschränkung engt nie ein: Was ohne sie zulässig ist, ist es mit ihr. -/
theorem reduktion_nie_enger (art : Studienart) (n : Nat) (t : Datum) (h : ectsZulaessig art n false t = some .ja) :
    ectsZulaessig art n true t = some .ja := by
  cases ht : t.lt abJaenner2021
  · cases art
    · have hn : n = 180 := by
        by_cases e : n = 180
        · exact e
        · have f : (n == 180) = false := by simp [e]
          simp [ectsZulaessig, ht, f, Wertung.ofBool] at h
      rw [reduktion_bachelor n t ht]; omega
    · have hn : n = 60 ∨ n = 90 ∨ n = 120 := by
        by_cases e : n = 60 ∨ n = 90 ∨ n = 120
        · exact e
        · simp only [not_or] at e
          have f : (n == 60 || n == 90 || n == 120) = false := by simp [e.1, e.2.1, e.2.2]
          simp [ectsZulaessig, ht, f, Wertung.ofBool] at h
      rw [reduktion_master n t ht]; omega
  · simp [ectsZulaessig, ht] at h

example : ectsZulaessig .master 120 true ⟨2026, 9, 1⟩ = some .ja := reduktion_nie_enger _ _ _ (by decide)

/-- § 3 Abs 2 Z 2 FHG: Darf einem **vollen** Studienjahr die Zahl `n` an Anrechnungspunkten zugeteilt werden? 60 stets. Weniger: nur
    berufsbegleitend (bis 30. September 2021 nur Bachelor). Bei beschränktem Zugang (`zielgruppeBeschraenkt`) darf der Gesamtumfang
    reduziert werden; wie sich das auf die Studienjahre verteilt, sagt der Text nicht (`offen`). Wo der Text sonst nichts sagt, `offen`; ab 2. Juli 2026 steht die Zahl 60 im Gesetz,
    Abweichungen ohne Erlaubnis sind dann `nein`. -/
def jahresEctsZulaessig (art : Studienart) (berufsbegleitend zielgruppeBeschraenkt : Bool) (n : Nat) (stichtag : Datum) : Option Wertung :=
  if stichtag.lt abJaenner2021 then none
  else some <|
    let sonst : Wertung := if stichtag.lt abJuli2026 then .offen else .nein
    if n = 60 then .ja
    else if n < 60 && berufsbegleitend then
      if art == .bachelor || abOktober2021.le stichtag then .ja else .offen
    else if n < 60 && zielgruppeBeschraenkt then .offen
    else sonst

/-- Seit 1. Oktober 2021 darf auch ein berufsbegleitender Master unterschreiten; davor sagt der Text es nur für den Bachelor. -/
theorem master_berufsbegleitend_fassungen :
    jahresEctsZulaessig .master true false 45 ⟨2021, 9, 30⟩ = some .offen ∧
    jahresEctsZulaessig .master true false 45 ⟨2021, 10, 1⟩ = some .ja ∧
    jahresEctsZulaessig .bachelor true false 45 ⟨2021, 9, 30⟩ = some .ja := by decide

/-- Überschreiten und Unterschreiten ohne Erlaubnis: bis 1. Juli 2026 offen, ab 2. Juli 2026 nein. -/
theorem jahr_abweichung :
    jahresEctsZulaessig .bachelor false false 59 ⟨2026, 7, 1⟩ = some .offen ∧
    jahresEctsZulaessig .bachelor false false 59 ⟨2026, 7, 2⟩ = some .nein ∧
    jahresEctsZulaessig .bachelor false true 50 ⟨2026, 7, 2⟩ = some .offen ∧
    jahresEctsZulaessig .bachelor false true 61 ⟨2026, 7, 2⟩ = some .nein ∧
    jahresEctsZulaessig .bachelor true false 61 ⟨2026, 7, 2⟩ = some .nein ∧
    jahresEctsZulaessig .bachelor false false 60 ⟨2026, 7, 2⟩ = some .ja ∧
    jahresEctsZulaessig .bachelor false false 60 ⟨2020, 12, 31⟩ = none := by decide

/-- § 3 Abs 2 Z 2a FHG: Darf ein Bachelorstudiengang eingerichtet werden? „nur in Verbindung“ ist eine notwendige Bedingung: ohne
    Masterstudiengang derselben Fachhochschule nein; mit ihm entscheidet der übrige Akkreditierungsweg (offen). -/
def bachelorEinrichtbar (masterDerselbenFH : Bool) (stichtag : Datum) : Wertung :=
  if stichtag.lt abJaenner2021 then .offen else if masterDerselbenFH then .offen else .nein

/-- Beide Ausgänge und der Stichtag: Vor 2021 genügte auch ein Diplomstudiengang desselben Erhalters. -/
theorem bachelor_einrichtbar :
    bachelorEinrichtbar false ⟨2026, 1, 1⟩ = .nein ∧ bachelorEinrichtbar true ⟨2026, 1, 1⟩ = .offen ∧
    bachelorEinrichtbar false ⟨2020, 12, 31⟩ = .offen := by decide

/-- § 3 Abs 2 Z 3 FHG: Genügt ein Curriculum hinsichtlich des Berufspraktikums? Bachelor ohne vorgeschriebenes Praktikum: nein; sonst
    hängt die Akkreditierung an weiterem (offen). Für den Master schreibt Z 3 kein Praktikum vor. -/
def curriculumPraktikum (art : Studienart) (praktikumVorgeschrieben : Bool) : Wertung :=
  if art == .bachelor && !praktikumVorgeschrieben then .nein else .offen

/-- Nur der Bachelor braucht das Praktikum. -/
theorem praktikum_beispiele :
    curriculumPraktikum .bachelor false = .nein ∧ curriculumPraktikum .bachelor true = .offen ∧
    curriculumPraktikum .master false = .offen := by decide

/-- Seit wann § 3 Abs 2 Z 10 FHG die Frist für auslaufende gemeinsame Studien nennt (BGBl. I Nr. 129/2017). -/
def abOktober2017 : Datum := ⟨2017, 10, 1⟩

/-- § 3 Abs 2 Z 10 letzter Satz FHG: Ist die Frist für den Abschluss eines auslaufenden gemeinsamen Studiums ausreichend? Unter
    Studiendauer plus zwei Semester: nein; sonst entscheidet, ob sie angemessen ist. `dauer` und `frist` in Semestern. `none`:
    Stichtag vor dem 1. Oktober 2017, damals nannte das Gesetz diese Frist nicht. -/
def einstellungsfrist (dauer frist : Nat) (angemessen : Wertung) (stichtag : Datum) : Option Wertung :=
  if stichtag.lt abOktober2017 then none else some (if frist < dauer + 2 then .nein else angemessen)

/-- Grenze beidseitig bei sechs Semestern Studiendauer: sieben genügen nie, acht nur, wenn angemessen; der Stichtag ebenso. -/
theorem einstellungsfrist_grenze :
    einstellungsfrist 6 7 .ja ⟨2026, 1, 1⟩ = some .nein ∧ einstellungsfrist 6 8 .ja ⟨2026, 1, 1⟩ = some .ja ∧
    einstellungsfrist 6 8 .offen ⟨2026, 1, 1⟩ = some .offen ∧ einstellungsfrist 6 8 .nein ⟨2026, 1, 1⟩ = some .nein ∧
    einstellungsfrist 6 8 .ja ⟨2017, 9, 30⟩ = none ∧ einstellungsfrist 6 8 .ja ⟨2017, 10, 1⟩ = some .ja := by decide

/-- Eine längere Frist schadet nie. -/
theorem einstellungsfrist_monoton (d f f' : Nat) (w : Wertung) (t : Datum) (h : f ≤ f') (hj : einstellungsfrist d f w t = some .ja) :
    einstellungsfrist d f' w t = some .ja := by
  unfold einstellungsfrist at *
  cases ht : t.lt abOktober2017
  · by_cases h1 : f < d + 2
    · simp [ht, h1] at hj
    · have h2 : ¬ f' < d + 2 := by omega
      simpa [ht, h1, h2] using hj
  · simp [ht] at hj

example : einstellungsfrist 6 12 .ja ⟨2026, 1, 1⟩ = some .ja :=
  einstellungsfrist_monoton 6 8 12 .ja _ (by decide) (by decide)

/-- Wird die Wertung „angemessen“ entschieden, verfeinert sich das Ergebnis. -/
theorem einstellungsfrist_wertung_monoton (d f : Nat) (t : Datum) :
    Monoton (fun w => (einstellungsfrist d f w t).getD .offen) := by
  intro a a' h
  unfold einstellungsfrist
  cases ht : t.lt abOktober2017
  · by_cases h1 : f < d + 2
    · simp [h1]; exact Or.inr rfl
    · simpa [h1] using h
  · simp; exact Or.inl rfl

end AustrianLawLean.FHG.Studium
