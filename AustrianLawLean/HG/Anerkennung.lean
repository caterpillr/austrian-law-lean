import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.AVG.Fristen

/-!
# Hochschulgesetz 2005: Anerkennung von Prüfungen und Kompetenzen, Höchstausmaße (§ 56, § 52 Abs 8 HG)

Fassung: RIS, geltende Fassung vom 13. Dezember 2026, Hochschulgesetz 2005 (Gesetzesnummer `20004626`,
BGBl. I Nr. 30/2006). § 56 (`NOR40282029`, in Kraft seit 3. 12. 2026), § 52 (`NOR40261651`, seit 1. 5. 2024).

Zitate:
* **§ 56 Abs 3a HG (Auszug):** „Zusätzlich zu den Anerkennungen gemäß Abs. 1 bis 3 können in folgenden
  Lehramtsstudien und Hochschullehrgängen fachlich geeignete berufliche Tätigkeiten in folgendem Ausmaß pauschal für
  berufsfachliche Grundlagen anerkannt werden: 1. im Bachelorstudium für den Fachbereich der dualen
  Berufsausbildung sowie Technik und Gewerbe, für den Fachbereich Erziehung, Bildungs- und Entwicklungsbegleitung
  sowie für den Fachbereich Soziales, bis zu 90 ECTS-Anrechnungspunkte für eine mindestens dreijährige
  facheinschlägige Berufspraxis; falls die facheinschlägige Berufspraxis weniger als drei Jahre beträgt, können
  höchstens 60 ECTS-Anrechnungspunkte anerkannt werden; 2. im Hochschullehrgang für die Sekundarstufe
  (Allgemeinbildung) bis zu 60 ECTS-Anrechnungspunkte; 3. im Hochschullehrgang für die Sekundarstufe (Berufsbildung)
  bis zu 60 ECTS-Anrechnungspunkte; 4. im Hochschullehrgang für den Religionsunterricht bis zu 60
  ECTS-Anrechnungspunkte.“
* **§ 56 Abs 4 Z 4 HG (Auszug):** „Über Anerkennungsanträge ist abweichend von § 73 AVG spätestens zwei Monate nach
  Einlangen des Antrages zu entscheiden.“
* **§ 56 Abs 4 Z 5 HG:** „Die Anerkennung von Prüfungen und anderen Studienleistungen, die entgegen der
  Bestimmung des § 52 Abs. 7 und 8 an einer anderen Pädagogischen Hochschule oder Universität abgelegt wurden, ist
  ausgeschlossen.“
* **§ 56 Abs 4 Z 6 HG:** „Die Pädagogische Hochschule kann absolvierte Prüfungen gemäß Abs. 1 Z 2 lit. b und c bis
  zu einem Höchstausmaß von 60 ECTS-Anrechnungspunkten sowie berufliche oder außerberufliche Kompetenzen bis zu einem
  Höchstausmaß von 60 ECTS-Anrechnungspunkten anerkennen. Diese Anerkennungen sind bis zu einem Höchstausmaß von
  insgesamt 90 ECTS-Anrechnungspunkten zulässig.“
* **§ 52 Abs 8 HG:** „Die Ablegung von Prüfungen und anderen Studienleistungen für ein Studium an einer anderen
  österreichischen Pädagogischen Hochschule oder Universität als jener der Zulassung ist nur zulässig, wenn 1. das
  Curriculum oder das Curriculum eines gemeinsam mit einer anderen Pädagogischen Hochschule oder Universität
  eingerichteten Studiums dies vorsieht, oder 2. das für die studienrechtlichen Angelegenheiten zuständige Organ die
  Ablegung der Prüfung oder anderen Studienleistung an der anderen Pädagogischen Hochschule oder Universität im
  Voraus genehmigt, weil die Ablegung der betreffenden Prüfung oder anderen Studienleistung an der Pädagogischen
  Hochschule oder bei gemeinsam eingerichteten Studien an den beteiligten Pädagogischen Hochschulen und
  Universitäten nicht möglich ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (`ris.py judikatur`, 13. 12. 2026): „HG 2005 §56“ und „HG 2005 §52“ beim Verwaltungsgerichtshof: jeweils
0 Treffer. Das Modell setzt nur den Wortlaut um.

## Befunde

* **Die Höchstausmaße des Abs 4 Z 6 sind zusammen schärfer als einzeln (`hoechstausmass_zusammen`):** Für sich
  dürfen 60 ECTS aus BHS/AHS-Prüfungen und 60 ECTS aus Kompetenzen anerkannt werden, zusammen nur 90; 60 und 60 sind
  also nicht zulässig, 60 und 30 sowie 30 und 60 schon (`beispiel_hoechstausmass`).
* **Die pauschale Anerkennung des Abs 3a kommt zusätzlich (`beispiel_pauschal_zusaetzlich`):** Sie wird nicht auf das
  Höchstausmaß von 90 ECTS des Abs 4 Z 6 angerechnet; wer eine mindestens dreijährige facheinschlägige Berufspraxis
  hat, kann im Bachelorstudium bis zu 90 ECTS pauschal und daneben bis zu 90 ECTS nach Abs 4 Z 6 anerkannt
  bekommen (Lesart wegen „Zusätzlich zu den Anerkennungen gemäß Abs. 1 bis 3“, siehe unten).
* **Grenze der Berufspraxis (`pauschalHoechstmass`):** 36 Monate Berufspraxis bringen bis zu 90, 35 Monate bis zu 60
  ECTS im Bachelorstudium.
* **Anerkennung nach unzulässiger Prüfung (`ausgeschlossenNachAbs8`):** Wer eine Prüfung an einer anderen
  Hochschule ablegt, ohne dass das Curriculum es vorsieht und ohne vorherige Genehmigung wegen Nichtmöglichkeit an der eigenen Hochschule, kann sie sich nicht
  anerkennen lassen.
* **Die Entscheidungsfrist endet nie vor dem rechnerischen Ende der zwei Monate (`entscheidungsfrist_nicht_frueher`):**
  Zwei Monate sind 59 bis 62 Tage (Beispiele `beispiel_zwei_monate`, allgemein folgt es aus den 28 bis 31 Tagen je Monat,
  `Grundlagen/Datum.lean`).

## Lesarten

* **Pauschale Anerkennung (Abs 3a) neben Abs 4 Z 6:** Das Gesetz sagt „zusätzlich zu den Anerkennungen gemäß Abs. 1
  bis 3“; dass die Höchstausmaße des Abs 4 Z 6 (nur Abs 1 Z 2 lit b und c sowie Abs 3) davon unberührt bleiben, ist
  eine Lesart des Wortlauts. Die Gegenlesart (ein gemeinsamer Deckel von 90 ECTS, `gegenlesartEingehalten`) geht bei
  90 pauschalen und 90 weiteren ECTS anders aus (`beispiel_pauschal_zusaetzlich`).
* **Frist von zwei Monaten (Abs 4 Z 4):** Die Frist wird nach der Regel des § 32 Abs 2 AVG gerechnet (Anwendung) und
  nach § 33 Abs 2 AVG verschoben, wenn der Endtag frei ist (§ 25 Abs 1 HG, `NOR40237271`, ordnet für Verfahren der
  Organe das AVG an).
* **Kompetenzen:** Die Anerkennung nach Abs 2 (wissenschaftliche, künstlerische und berufliche Tätigkeiten) wird vom
  Höchstausmaß des Abs 4 Z 6 nicht erfasst, weil Z 6 nur „berufliche oder außerberufliche Kompetenzen“ (Abs 3) und
  Prüfungen nach Abs 1 Z 2 lit b und c nennt.

## Nicht modelliert

* Die Voraussetzung der Anerkennung (keine wesentlichen Unterschiede der Lernergebnisse, Validierung), das Verfahren,
  die Beschwerde und die Anerkennung im Ausland (Abs 5).
* Ob die berufliche Tätigkeit „fachlich geeignet“ bzw. die Berufspraxis „facheinschlägig“ ist (Abs 3a): `pauschalHoechstmass`
  rechnet nur mit der Dauer. Abs 7 des § 52 (gleichzeitige Zulassung) im Ausschluss nach Abs 4 Z 5.
* Die Anrechnung der Anerkennung auf Prüfungsantritte (Abs 4 Z 7) und deren Bezeichnung (Z 8).
* Hochschullehrgänge außer dem Höchstausmaß in Abs 3a Z 2 bis 4.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 52 Abs 8, 56 HG | `hoechstausmass_zusammen`, `hoechstausmass_monoton`, `pauschalHoechstmass_monoton`, `entscheidungsfrist_nicht_frueher`

namespace AustrianLawLean.HG.Anerkennung

open AustrianLawLean.Grundlagen
open AustrianLawLean.AVG.Fristen (Kalender Tag fristEndeMonate kalender2026)

/-! ## Höchstausmaße (§ 56 Abs 4 Z 6) -/

/-- Beantragte Anerkennungen in ECTS-Anrechnungspunkten. Pflichtfelder. -/
structure Antrag where
  /-- Prüfungen nach § 56 Abs 1 Z 2 lit b und c (berufsbildende höhere Schule, allgemeinbildende höhere
      Schule mit musischem oder sportlichem Schwerpunkt). -/
  pruefungenBhsAhs : Nat
  /-- Berufliche oder außerberufliche Kompetenzen nach Abs 3. -/
  kompetenzen : Nat
  deriving DecidableEq, Repr

/-- § 56 Abs 4 Z 6 HG: Die Anerkennungen sind zulässig, wenn die Prüfungen höchstens 60 ECTS, die Kompetenzen
    höchstens 60 ECTS und beide zusammen höchstens 90 ECTS umfassen. -/
def hoechstausmassEingehalten (a : Antrag) : Bool :=
  decide (a.pruefungenBhsAhs ≤ 60 ∧ a.kompetenzen ≤ 60 ∧ a.pruefungenBhsAhs + a.kompetenzen ≤ 90)

/-- **Satz (ausgewiesen; Allaussage):** Das Gesamtausmaß ist nie mehr als 90 ECTS, und keine der beiden Arten allein ist mehr
    als 60. -/
theorem hoechstausmass_zusammen (a : Antrag) (h : hoechstausmassEingehalten a = true) :
    a.pruefungenBhsAhs + a.kompetenzen ≤ 90 ∧ a.pruefungenBhsAhs ≤ 60 ∧ a.kompetenzen ≤ 60 := by
  simp only [hoechstausmassEingehalten, decide_eq_true_eq] at h
  omega

/-- **Satz (Monotonie):** Wer weniger beantragt, bleibt im Höchstausmaß. -/
theorem hoechstausmass_monoton (a a' : Antrag) (h1 : a.pruefungenBhsAhs ≤ a'.pruefungenBhsAhs)
    (h2 : a.kompetenzen ≤ a'.kompetenzen) (h : hoechstausmassEingehalten a' = true) :
    hoechstausmassEingehalten a = true := by
  simp only [hoechstausmassEingehalten, decide_eq_true_eq] at h ⊢
  omega

/-- Beispiele (beidseitig): 60 und 30 sowie 30 und 60 sind zulässig (insgesamt 90), 60 und 31 nicht (91), 61 und 0
    nicht (über 60), 60 und 60 nicht (über 90). -/
theorem beispiel_hoechstausmass :
    hoechstausmassEingehalten ⟨60, 30⟩ = true ∧ hoechstausmassEingehalten ⟨30, 60⟩ = true ∧
    hoechstausmassEingehalten ⟨60, 31⟩ = false ∧ hoechstausmassEingehalten ⟨61, 0⟩ = false ∧
    hoechstausmassEingehalten ⟨0, 61⟩ = false ∧ hoechstausmassEingehalten ⟨60, 60⟩ = false := by
  decide

/-! ## Pauschale Anerkennung beruflicher Tätigkeiten (§ 56 Abs 3a) -/

/-- Studien und Lehrgänge, für die § 56 Abs 3a HG ein Höchstausmaß nennt. -/
inductive Studium where
  /-- Z 1: Bachelorstudium für die Fachbereiche der dualen Berufsausbildung sowie Technik und Gewerbe,
      Erziehung, Bildungs- und Entwicklungsbegleitung oder Soziales. -/
  | bachelorBerufsbildung
  /-- Z 2: Hochschullehrgang für die Sekundarstufe (Allgemeinbildung). -/
  | lehrgangAllgemeinbildung
  /-- Z 3: Hochschullehrgang für die Sekundarstufe (Berufsbildung). -/
  | lehrgangBerufsbildung
  /-- Z 4: Hochschullehrgang für den Religionsunterricht. -/
  | lehrgangReligion
  deriving DecidableEq, Repr

/-- § 56 Abs 3a HG: Höchstausmaß der pauschalen Anerkennung in ECTS-Anrechnungspunkten, wenn die
    facheinschlägige Berufspraxis `monate` Monate dauert. Im Bachelorstudium (Z 1) bis zu 90 bei mindestens
    dreijähriger Praxis (36 Monate), sonst höchstens 60; in den Hochschullehrgängen bis zu 60. -/
def pauschalHoechstmass (s : Studium) (monate : Nat) : Nat :=
  match s with
  | .bachelorBerufsbildung => if 36 ≤ monate then 90 else 60
  | _ => 60

/-- **Satz (Monotonie):** Mehr Berufspraxis bringt nie ein niedrigeres Höchstausmaß. -/
theorem pauschalHoechstmass_monoton (s : Studium) (m m' : Nat) (h : m ≤ m') :
    pauschalHoechstmass s m ≤ pauschalHoechstmass s m' := by
  cases s <;> simp only [pauschalHoechstmass] <;> (try split) <;> (try split) <;> omega

/-- **Satz (ausgewiesen):** Nur im Bachelorstudium hängt das Höchstausmaß von der Dauer der Berufspraxis ab; in den
    Hochschullehrgängen sind es immer 60. -/
theorem lehrgang_immer_60 (s : Studium) (m : Nat) (h : s ≠ .bachelorBerufsbildung) :
    pauschalHoechstmass s m = 60 := by
  cases s <;> simp_all [pauschalHoechstmass]

/-- Beispiele (beidseitig): 36 Monate Praxis bringen 90, 35 Monate 60; in einem Hochschullehrgang sind es auch bei
    zehn Jahren Praxis höchstens 60. -/
theorem beispiel_pauschal :
    pauschalHoechstmass .bachelorBerufsbildung 36 = 90 ∧ pauschalHoechstmass .bachelorBerufsbildung 35 = 60 ∧
    pauschalHoechstmass .lehrgangReligion 120 = 60 := by
  decide

/-- Gegenlesart zu „zusätzlich“: Die pauschale Anerkennung zählte in denselben Deckel von 90 ECTS wie Abs 4 Z 6. -/
def gegenlesartEingehalten (pauschal : Nat) (a : Antrag) : Bool :=
  hoechstausmassEingehalten a && decide (pauschal + a.pruefungenBhsAhs + a.kompetenzen ≤ 90)

/-- **Beispiel (Lesart: „zusätzlich“):** 90 ECTS pauschal und daneben 60 + 30 ECTS nach Abs 4 Z 6 sind nach der Lesart des
    Modells je für sich zulässig; nach der Gegenlesart eines gemeinsamen Deckels nicht. -/
theorem beispiel_pauschal_zusaetzlich :
    pauschalHoechstmass .bachelorBerufsbildung 36 = 90 ∧ hoechstausmassEingehalten ⟨60, 30⟩ = true ∧
    gegenlesartEingehalten 90 ⟨60, 30⟩ = false := by
  decide

/-! ## Prüfungen an einer anderen Hochschule (§ 52 Abs 8, § 56 Abs 4 Z 5) -/

/-- § 52 Abs 8 HG: Ist eine der beiden notwendigen Bedingungen erfüllt („nur zulässig, wenn“)? Das Curriculum sieht die
    Ablegung an der anderen Hochschule vor (Z 1), oder das zuständige Organ hat sie im Voraus genehmigt, weil die Ablegung an
    der Hochschule der Zulassung nicht möglich ist (Z 2). `true` heißt nicht schon, dass die Ablegung zulässig ist. -/
def abs8BedingungErfuellt (curriculumSiehtVor genehmigtWeilNichtMoeglich : Bool) : Bool :=
  curriculumSiehtVor || genehmigtWeilNichtMoeglich

/-- § 56 Abs 4 Z 5 HG, soweit er auf § 52 Abs 8 verweist: Ist die Anerkennung wegen Abs 8 ausgeschlossen?
    `anAndererAbgelegt`: Die Prüfung wurde an einer anderen Pädagogischen Hochschule oder Universität als jener der
    Zulassung abgelegt. `false` heißt nur: nicht wegen Abs 8; der Ausschluss wegen Abs 7 ist nicht gerechnet. -/
def ausgeschlossenNachAbs8 (anAndererAbgelegt curriculumSiehtVor genehmigtWeilNichtMoeglich : Bool) : Bool :=
  anAndererAbgelegt && !abs8BedingungErfuellt curriculumSiehtVor genehmigtWeilNichtMoeglich

/-- **Satz (ausgewiesen):** Eine Prüfung an der eigenen Hochschule ist nie wegen Abs 8 ausgeschlossen. -/
theorem eigene_hochschule_nie_nach_abs8 (c g : Bool) : ausgeschlossenNachAbs8 false c g = false := by
  simp [ausgeschlossenNachAbs8]

/-- **Satz (ausgewiesen):** An einer anderen Hochschule ist die Anerkennung genau dann wegen Abs 8 ausgeschlossen, wenn keine
    der beiden Bedingungen erfüllt ist. -/
theorem andere_hochschule_nach_abs8_gdw (c g : Bool) :
    ausgeschlossenNachAbs8 true c g = true ↔ (c = false ∧ g = false) := by
  cases c <;> cases g <;> simp [ausgeschlossenNachAbs8, abs8BedingungErfuellt]

/-- Beispiele: jeder Ausgang. -/
theorem beispiel_ausgeschlossen :
    ausgeschlossenNachAbs8 true false false = true ∧ ausgeschlossenNachAbs8 true true false = false ∧
    ausgeschlossenNachAbs8 true false true = false ∧ ausgeschlossenNachAbs8 false false false = false := by
  decide

/-! ## Entscheidungsfrist (§ 56 Abs 4 Z 4) -/

/-- § 56 Abs 4 Z 4 HG (Anwendung des AVG): Ende der Frist von zwei Monaten ab dem Einlangen des Antrags,
    verschoben nach § 33 Abs 2 AVG. -/
def entscheidungsfristEnde (k : Kalender) (einlangen : Datum) : Tag :=
  fristEndeMonate k einlangen 2

/-- **Satz (Allaussage):** Die Entscheidungsfrist endet nie vor dem rechnerischen Ende der zwei Monate
    (`plusMonate einlangen 2`). -/
theorem entscheidungsfrist_nicht_frueher (k : Kalender) (d : Datum) :
    Datum.toTag (Datum.plusMonate d 2) ≤ entscheidungsfristEnde k d := by
  unfold entscheidungsfristEnde fristEndeMonate
  exact AVG.Fristen.verschiebe_nie_frueher k _ _

/-- Beispiele für die Länge von zwei Monaten (ohne Verschiebung): vom 1. Jänner 2027 bis 1. März 2027 sind es 59
    Tage, vom 1. Jänner 2028 (Schaltjahr) 60 Tage, vom 1. Juli 2026 bis 1. September 2026 62 Tage; vom 31. Dezember
    2026 bis 28. Februar 2027 (Klemmregel) 59 Tage. Mit der Verschiebung: Geht der Antrag am 1. Oktober 2026 ein
    (Donnerstag), endet die Frist am 1. Dezember 2026 (Dienstag); geht er am 25. Oktober 2026 ein, fällt das rechnerische Ende
    auf den 25. Dezember (Feiertag), und die Frist endet erst am Montag, 28. Dezember. -/
theorem beispiel_zwei_monate :
    Datum.toTag (Datum.plusMonate ⟨2027, 1, 1⟩ 2) = Datum.toTag ⟨2027, 1, 1⟩ + 59 ∧
    Datum.toTag (Datum.plusMonate ⟨2028, 1, 1⟩ 2) = Datum.toTag ⟨2028, 1, 1⟩ + 60 ∧
    Datum.toTag (Datum.plusMonate ⟨2026, 7, 1⟩ 2) = Datum.toTag ⟨2026, 7, 1⟩ + 62 ∧
    Datum.toTag (Datum.plusMonate ⟨2026, 12, 31⟩ 2) = Datum.toTag ⟨2026, 12, 31⟩ + 59 ∧
    entscheidungsfristEnde kalender2026 ⟨2026, 10, 1⟩ = Datum.toTag ⟨2026, 12, 1⟩ ∧
    entscheidungsfristEnde kalender2026 ⟨2026, 10, 25⟩ = Datum.toTag ⟨2026, 12, 28⟩ := by
  decide

end AustrianLawLean.HG.Anerkennung
