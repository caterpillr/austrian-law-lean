import AustrianLawLean.BVG.VolksanwaltschaftOrganisation
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Fristende

/-!
# Volksanwaltschaft: kollegiale Beschlussfassung und Empfehlungsfrist (§§ 1, 6 VAG)

Fassung: RIS, geltende Fassungen am 13. Dezember 2026 (Volksanwaltschaftsgesetz 1982, Kurzbezeichnung VAG, BGBl. Nr. 433/1982,
Gesetzesnummer 10000732). Quelle aller Zitate: Rechtsinformationssystem des
Bundes (RIS), CC BY 4.0. Das Verzeichnis heißt `VolksAG`, weil `VAG` das Versicherungsaufsichtsgesetz belegt.

**Geltungsbeginn** (`regime`): Die Kommissionen und der Menschenrechtsbeirat (§§ 12 bis 16) und der Katalog der Angelegenheiten in § 1 Abs 2 (Z 6: Bestellung
und Abberufung von Kommissionsmitgliedern) bestehen seit 1. 7. 2012 (`NOR40135045`; davor `NOR12016260` ohne Z 6); die Möglichkeit, für Angelegenheiten
Einstimmigkeit vorzusehen, steht erst seit 12. 6. 2026 in § 1 Abs 2 (`NOR40278023`, BGBl. I Nr. 41/2026; die Fassung davor nennt nur den Vorbehalt weiterer
Angelegenheiten). Vor dem 1. 7. 2012 gibt das Modell keine Antwort. § 6 (acht Wochen) gilt seit 1982 unverändert (`NOR12010195`).

Die Regeln des B-VG zu den Mitgliedern (Art 148g: Zahl, Funktionsperiode, Wiederwahl, Vorschlagsrecht, Vorsitz, Eignung) stehen in
`BVG.VolksanwaltschaftOrganisation`, die Empfehlungen und die Reaktionspflicht (Art 148c) in `BVG.Volksanwaltschaft`. Dieses Modul ergänzt
das Volksanwaltschaftsgesetz.

**§ 1 Abs 1 VAG** (`NOR40278023`, ab 12. 6. 2026): „Zur kollegialen Beschlußfassung der Volksanwaltschaft ist die Anwesenheit aller Mitglieder
erforderlich. Regelungen in der Geschäftsordnung über die Vertretung eines Mitgliedes der Volksanwaltschaft in Angelegenheiten, die der
kollegialen Beschlußfassung bedürfen, sind zulässig. Die Beschlüsse werden, soweit verfassungsgesetzlich nicht anderes bestimmt ist, mit
Stimmenmehrheit gefaßt; Stimmenthaltung ist nicht zulässig.“

**§ 1 Abs 2 letzter Satz VAG** (`NOR40278023`): „In der Geschäftsordnung oder in der Geschäftsverteilung kann vorgesehen werden, dass die
Beschlüsse in bestimmten der kollegialen Beschlussfassung unterliegenden Angelegenheiten der Einstimmigkeit bedürfen oder dass bestimmte
Angelegenheiten der kollegialen Beschlussfassung vorbehalten werden.“

**§ 6 VAG** (`NOR12010195`, ab 4. 9. 1982): „Die mit den obersten Verwaltungsgeschäften des Bundes betrauten Organe sind verpflichtet,
innerhalb einer Frist von acht Wochen den an sie gerichteten Empfehlungen der Volksanwaltschaft zu entsprechen und dies der
Volksanwaltschaft mitzuteilen oder schriftlich zu begründen, warum der Empfehlung nicht entsprochen wurde. Auf begründetes Ersuchen kann
die Volksanwaltschaft diese Frist verlängern. Der Beschwerdeführer ist von der Mitteilung in Kenntnis zu setzen.“

**§ 5 Abs 1 VAG** (`NOR40278017`) erklärt unter anderem die §§ 32 und 33 AVG für das „Verfahren vor der Volksanwaltschaft“ sinngemäß
anwendbar.

## Rechtsprechung

Abgefragt am 13. 12. 2026: `ris.py judikatur "VolksanwaltschaftsG §1"` beim VwGH (4 Treffer) und beim VfGH (1 Treffer), `"VAG §12"` ohne Treffer, `"VolksanwaltschaftsG 1982 §6"` beim VfGH ohne Treffer.

* **VwGH Ro 2018/03/0009, 26. 6. 2019** (`ECLI:AT:VWGH:2019:RO2018030009.J02`): »Bei der Volksanwaltschaft handelt es sich um ein
  Hilfsorgan des Nationalrates zur Kontrolle der Verwaltung (VfGH 11.3.1998, G 152/96, VfSlg. 15.127/1998). Ihre Tätigkeit wird somit der
  gesetzgebenden Staatsfunktion zugeordnet.« Das erklärt, warum die Volksanwaltschaft ein vom Nationalrat gewähltes Kollegium ist; das
  Modell rechnet damit nichts. Quelle für die Einordnung, kein Rechtsprechungssatz des Modells.
* **VwGH Ro 2018/03/0009, 26. 6. 2019** (`ECLI:AT:VWGH:2019:RO2018030009.J22`) zur kollegialen Beschlussfassung: siehe
  `VolksAG/Kommissionen.lean` (Abberufung eines Kommissionsmitgliedes).
* Zu § 6 VAG (Frist von acht Wochen) fand die Abfrage keine Entscheidung; die Fristberechnung ist eine Lesart (unten).

## Befunde

* Bei drei Mitgliedern und Anwesenheit aller gibt es nie Stimmengleichheit; zwei Stimmen genügen
  (`drei_mitglieder_zwei_genuegen`, `kein_patt_bei_drei`). Verlangt die Geschäftsordnung Einstimmigkeit (§ 1 Abs 2 letzter Satz, seit 12. 6. 2026), ist
  das strenger (`einstimmig_strenger`).
* Die Frist von acht Wochen (§ 6 VAG) ist bis zum 56. Tag nach Zugang gewahrt; ob § 33 Abs 2 AVG sie an freien Tagen verlängert, ist offen
  (`empfehlungsfrist_beispiel`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Fristberechnung des § 6 VAG:** „innerhalb einer Frist von acht Wochen“ (`NOR12010195`); § 5 Abs 1 VAG erklärt die §§ 32 und 33 AVG „auf das Verfahren vor der
  Volksanwaltschaft“ für sinngemäß anwendbar (`NOR40278017`). Die Frist läuft für das angesprochene Organ, nicht im Verfahren vor der Volksanwaltschaft im
  engeren Sinn; ob § 5 Abs 1 VAG sie erfasst, ist nicht belegt. Das Modell rechnet beide Enden und gibt dazwischen `offen`.

## Nicht modelliert

* Die Mehrheits- und Einstimmigkeitsvorgaben im Einzelnen, die verfassungsgesetzlich anders bestimmt sind (§ 1 Abs 1 „soweit
  verfassungsgesetzlich nicht anderes bestimmt ist“), die Zuordnung der Angelegenheiten zur kollegialen Beschlussfassung (§ 1 Abs 2
  Z 1 bis 8), die Vertretungsregeln der Geschäftsordnung (§ 1 Abs 1 Satz 2, Abs 3) und die Geschäftsverteilung (Art 148h Abs 5 B-VG).
  Das Modell zählt Stimmen der anwesenden Mitglieder oder ihrer nach der Geschäftsordnung zulässigen Vertreter.
* § 2 VAG (unverzügliche Anzeige des vorzeitigen Ausscheidens an den Präsidenten des Nationalrates).
* § 6 Satz 2 VAG (Fristverlängerung auf begründetes Ersuchen) und Satz 3 (Mitteilung an den Beschwerdeführer); Art 148c B-VG
  (Empfehlungen, Fristsetzungsanträge) im Übrigen; die Jahresberichte (§ 3).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 und 6 VAG | `drei_mitglieder_zwei_genuegen`, `einstimmig_strenger`, `empfehlung_bis_rechnerisch`

namespace AustrianLawLean.VolksAG.Kollegium

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Fristende

/-! ## Kollegiale Beschlussfassung (§ 1 Abs 1 VAG) -/

/-- § 1 Abs 1 Satz 3 VAG: Jedes Mitglied (oder sein nach der Geschäftsordnung zulässiger Vertreter) stimmt mit Ja oder Nein;
    „Stimmenthaltung ist nicht zulässig“, der Typ hat deshalb keinen dritten Wert. -/
inductive Stimme where
  | ja
  | nein
  deriving DecidableEq, Repr

/-- Ausgang einer kollegialen Beschlussfassung. `nichtBeschlussfaehig` ist weder „angenommen“ noch „abgelehnt“ (§ 1 Abs 1 Satz 1:
    Anwesenheit aller Mitglieder erforderlich). -/
inductive Ausgang where
  | angenommen
  | abgelehnt
  | nichtBeschlussfaehig
  deriving DecidableEq, Repr

/-- Zahl der Mitglieder der Volksanwaltschaft (Art 148g Abs 1 Satz 2 B-VG). -/
def mitgliederzahl : Nat := BVG.VolksanwaltschaftOrganisation.sollMitglieder

/-- Die Regeln des Volksanwaltschaftsgesetzes, die an einem Tag gelten. -/
structure Regime where
  /-- § 1 Abs 2 letzter Satz in der Fassung seit 12. 6. 2026: Die Geschäftsordnung kann Einstimmigkeit vorsehen. -/
  einstimmigkeitMoeglich : Bool
  deriving DecidableEq, Repr

/-- **Welche Regeln gelten am Tag `t`?** `none` vor dem 1. 7. 2012 (keine Antwort des Modells), danach ohne und ab 12. 6. 2026 mit der Möglichkeit der Einstimmigkeit. -/
def regime (t : Tag) : Option Regime :=
  if t < tagNr 2012 7 1 then none
  else some ⟨decide (tagNr 2026 6 12 ≤ t)⟩

/-- Grenztage beidseitig. -/
theorem volksag_regime_grenzen :
    regime (tagNr 2012 6 30) = none ∧ regime (tagNr 2012 7 1) = some ⟨false⟩ ∧
    regime (tagNr 2026 6 11) = some ⟨false⟩ ∧ regime (tagNr 2026 6 12) = some ⟨true⟩ := by
  decide

/-- § 1 Abs 1 VAG: Beschluss der Volksanwaltschaft am Tag `t`. Es müssen alle `mitgliederzahl` Mitglieder (oder ihre zulässigen Vertreter)
    stimmen, sonst `nichtBeschlussfaehig`. Ohne Einstimmigkeitsvorgabe entscheidet die Stimmenmehrheit (Satz 3: mehr Ja als Nein);
    verlangt die Geschäftsordnung für die Angelegenheit Einstimmigkeit (§ 1 Abs 2 letzter Satz, seit 12. 6. 2026), ist der Beschluss angenommen nur,
    wenn keine Nein-Stimme vorliegt (Lesart: Einstimmigkeit heißt, dass alle mit Ja stimmen; eine Stimmenthaltung gibt es nicht). `none` vor dem
    1. 7. 2012 und bei einer Einstimmigkeitsvorgabe vor dem 12. 6. 2026 (das Gesetz sah sie nicht vor; was sie bewirkte, sagt das Modell nicht). -/
def beschluss (t : Tag) (stimmen : List Stimme) (einstimmig : Bool) : Option Ausgang :=
  match regime t with
  | none => none
  | some r =>
    if einstimmig && !r.einstimmigkeitMoeglich then none
    else some (if stimmen.length ≠ mitgliederzahl then .nichtBeschlussfaehig
      else if einstimmig then (if stimmen.count .nein = 0 then .angenommen else .abgelehnt)
      else if stimmen.count .nein < stimmen.count .ja then .angenommen else .abgelehnt)

/-- Jede Stimme ist Ja oder Nein: Die Zahlen ergeben die Zahl der Stimmen (Hilfssatz, weil es keine Stimmenthaltung gibt). -/
theorem ja_plus_nein (s : List Stimme) : s.count .ja + s.count .nein = s.length := by
  induction s with
  | nil => rfl
  | cons a t ih => cases a <;> simp <;> omega

/-- Bei Anwesenheit aller drei Mitglieder rechnet `beschluss` ab dem 12. 6. 2026 wie die beiden Zweige (Hilfssatz zum Auflösen der Bedingungen). -/
theorem beschluss_voll (s : List Stimme) (h : s.length = 3) (e : Bool) :
    beschluss (tagNr 2026 12 1) s e = some (if e = true then (if s.count .nein = 0 then .angenommen else .abgelehnt)
      else (if s.count .nein < s.count .ja then .angenommen else .abgelehnt)) := by
  have hr : regime (tagNr 2026 12 1) = some ⟨true⟩ := by decide
  simp [beschluss, hr, mitgliederzahl, BVG.VolksanwaltschaftOrganisation.sollMitglieder, h]

/-- § 1 Abs 1 VAG bei drei Mitgliedern: Bei Anwesenheit aller ist ein Beschluss ohne Einstimmigkeitsvorgabe angenommen genau dann,
    wenn mindestens zwei Ja-Stimmen vorliegen. Gilt für alle Stimmenlisten der Länge drei (Stand 1. 12. 2026). -/
theorem drei_mitglieder_zwei_genuegen (s : List Stimme) (h : s.length = 3) :
    beschluss (tagNr 2026 12 1) s false = some .angenommen ↔ 2 ≤ s.count .ja := by
  have := ja_plus_nein s
  rw [beschluss_voll s h]
  by_cases hc : s.count .nein < s.count .ja <;> simp [hc] <;> omega

/-- Bei Anwesenheit aller drei Mitglieder gibt es nie Stimmengleichheit (Ja und Nein sind verschieden häufig). -/
theorem kein_patt_bei_drei (s : List Stimme) (h : s.length = 3) : s.count .ja ≠ s.count .nein := by
  have := ja_plus_nein s
  omega

/-- § 1 Abs 2 letzter Satz VAG: Was einstimmig angenommen ist, ist auch mit einfacher Mehrheit angenommen (bei Anwesenheit aller);
    die Einstimmigkeitsvorgabe ist nie milder. -/
theorem einstimmig_strenger (s : List Stimme) (h : s.length = 3)
    (h1 : beschluss (tagNr 2026 12 1) s true = some .angenommen) : beschluss (tagNr 2026 12 1) s false = some .angenommen := by
  have := ja_plus_nein s
  rw [beschluss_voll s h] at h1 ⊢
  by_cases hn : s.count .nein = 0
  · have : s.count .nein < s.count .ja := by omega
    simp [this]
  · simp [hn] at h1

/-- Beispiele: zwei Ja und ein Nein genügen; ein Ja und zwei Nein nicht; eine fehlende Stimme ergibt keinen Beschluss; bei
    Einstimmigkeitsvorgabe genügen zwei Ja nicht; vor dem 12. 6. 2026 gibt es zur Einstimmigkeit, vor dem 1. 7. 2012 zu keiner Frage eine Antwort. -/
theorem beschluss_beispiele_volksag :
    beschluss (tagNr 2026 12 1) [.ja, .ja, .nein] false = some .angenommen ∧
    beschluss (tagNr 2026 12 1) [.ja, .nein, .nein] false = some .abgelehnt ∧
    beschluss (tagNr 2026 12 1) [.ja, .ja] false = some .nichtBeschlussfaehig ∧
    beschluss (tagNr 2026 12 1) [.ja, .ja, .nein] true = some .abgelehnt ∧
    beschluss (tagNr 2026 12 1) [.ja, .ja, .ja] true = some .angenommen ∧
    beschluss (tagNr 2026 6 12) [.ja, .ja, .ja] true = some .angenommen ∧
    beschluss (tagNr 2026 6 11) [.ja, .ja, .ja] true = none ∧
    beschluss (tagNr 2026 6 11) [.ja, .ja, .nein] false = some .angenommen ∧
    beschluss (tagNr 2012 6 30) [.ja, .ja, .nein] false = none := by
  decide

/-! ## Empfehlungsfrist (§ 6 VAG) -/

/-- § 6 Satz 1 VAG: Das angesprochene Organ muss „innerhalb einer Frist von acht Wochen“ entsprechen und mitteilen oder begründen. Rechnerisches
    Ende am Tag `zugang + 56` (Lesart: die Frist beginnt mit dem Zugang der Empfehlung, der Tag des Zugangs zählt nicht mit, gleicher
    Wochentag). Ob § 33 Abs 2 AVG über § 5 Abs 1 VAG ein Ende an einem freien Tag verschiebt, ist offen: Das Ende liegt zwischen dem
    rechnerischen und dem verschobenen Tag. -/
def empfehlungsfristEnde (k : Fristkalender) (zugang : Tag) : Ende :=
  Ende.aus (zugang + 7 * 8) (Regel.avg33.ende k (zugang + 7 * 8)).spaet

/-- Ist die Mitteilung oder Begründung rechtzeitig (§ 6 VAG), aufgegeben am Tag `aufgegeben`, eingelangt am Tag `eingelangt`? Rechtzeitig
    eingelangt: `ja`. Nur rechtzeitig zur Post gegeben: offen, weil ungeklärt ist, ob § 33 Abs 3 AVG (Postlauf) über § 5 Abs 1 VAG gilt. Die
    Verlängerung nach Satz 2 ist nicht modelliert. -/
def empfehlungRechtzeitig (k : Fristkalender) (zugang aufgegeben eingelangt : Tag) : Wertung :=
  Wertung.oder ((empfehlungsfristEnde k zugang).rechtzeitig eingelangt)
    (Wertung.und ((empfehlungsfristEnde k zugang).rechtzeitig aufgegeben) .offen)

/-- Bis zum rechnerischen Ende eingelangt ist die Mitteilung immer rechtzeitig. -/
theorem empfehlung_bis_rechnerisch (k : Fristkalender) (zugang aufgegeben eingelangt : Tag) (h : eingelangt ≤ zugang + 7 * 8) :
    empfehlungRechtzeitig k zugang aufgegeben eingelangt = .ja := by
  have h1 : (empfehlungsfristEnde k zugang).rechtzeitig eingelangt = .ja := by
    unfold empfehlungsfristEnde Ende.aus
    split <;> simp [Ende.rechtzeitig, Wertung.ofBool, h]
  unfold empfehlungRechtzeitig
  rw [h1]
  cases Wertung.und ((empfehlungsfristEnde k zugang).rechtzeitig aufgegeben) .offen <;> rfl

/-- Beispiel (Kalender 2026): Zugang am Dienstag, 13. Oktober 2026: Der 56. Tag ist der 8. Dezember (Feiertag). Am 8. eingelangt rechtzeitig, am 9.
    offen (AVG-Verschiebung), am 10. verspätet, außer die Sendung wurde bis zum 8. zur Post gegeben (dann offen). Zugang am 14. Oktober: Ende am
    Mittwoch, 9. Dezember, kein freier Tag. -/
theorem empfehlungsfrist_beispiel :
    empfehlungRechtzeitig kalender2026 (tagNr 2026 10 13) (tagNr 2026 12 8) (tagNr 2026 12 8) = .ja ∧
    empfehlungRechtzeitig kalender2026 (tagNr 2026 10 13) (tagNr 2026 12 9) (tagNr 2026 12 9) = .offen ∧
    empfehlungRechtzeitig kalender2026 (tagNr 2026 10 13) (tagNr 2026 12 10) (tagNr 2026 12 10) = .nein ∧
    empfehlungRechtzeitig kalender2026 (tagNr 2026 10 13) (tagNr 2026 12 8) (tagNr 2026 12 11) = .offen ∧
    empfehlungsfristEnde kalender2026 (tagNr 2026 10 14) = .am (tagNr 2026 12 9) := by
  decide

end AustrianLawLean.VolksAG.Kollegium
