import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Fristende

/-!
# Volksanwaltschaft: Kollegium, Vorsitz, Wahl und Empfehlungsfrist (Art 148g B-VG, §§ 1, 6 VAG)

Fassung: RIS, geltende Fassungen am 13. Dezember 2026 (Volksanwaltschaftsgesetz 1982, Kurzbezeichnung VAG, BGBl. Nr. 433/1982,
Gesetzesnummer 10000732; Bundes-Verfassungsgesetz, Gesetzesnummer 10000138). Quelle aller Zitate: Rechtsinformationssystem des
Bundes (RIS), CC BY 4.0. Das Verzeichnis heißt `VolksAG`, weil `VAG` das Versicherungsaufsichtsgesetz belegt.

**Art 148g Abs 1 B-VG** (`NOR40180903`, ab 1. 1. 2017): „Die Volksanwaltschaft hat ihren Sitz in Wien. Sie besteht aus drei
Mitgliedern, von denen jeweils eines den Vorsitz ausübt. Die Funktionsperiode beträgt sechs Jahre. Eine mehr als einmalige Wiederwahl der
Mitglieder der Volksanwaltschaft ist unzulässig.“

**Art 148g Abs 2 B-VG** (`NOR40180903`): „Die Mitglieder der Volksanwaltschaft werden vom Nationalrat auf Grund eines Gesamtvorschlages des
Hauptausschusses gewählt. Der Hauptausschuss erstellt seinen Gesamtvorschlag bei Anwesenheit von mindestens der Hälfte seiner Mitglieder,
wobei die drei mandatsstärksten Parteien des Nationalrates das Recht haben, je ein Mitglied für diesen Gesamtvorschlag namhaft zu machen.
Bei Mandatsgleichheit gibt die Zahl der bei der letzten Nationalratswahl abgegebenen Stimmen den Ausschlag. Die Mitglieder der
Volksanwaltschaft leisten vor Antritt ihres Amtes dem Bundespräsidenten die Angelobung.“

**Art 148g Abs 3 B-VG** (`NOR40180903`): „Der Vorsitz in der Volksanwaltschaft wechselt jährlich zwischen den Mitgliedern in der Reihenfolge
der Mandatsstärke, bei Mandatsgleichheit der Stimmenstärke, der die Mitglieder namhaft machenden Parteien. Diese Reihenfolge wird während
der Funktionsperiode der Volksanwaltschaft unverändert beibehalten.“

**Art 148g Abs 5 B-VG** (`NOR40180903`): „Die Mitglieder der Volksanwaltschaft müssen zum Nationalrat wählbar sein und über Kenntnisse der
Organisation und Funktionsweise der Verwaltung und Kenntnisse auf dem Gebiet der Menschenrechte verfügen. Sie dürfen während ihrer
Amtstätigkeit weder einem allgemeinen Vertretungskörper noch dem Europäischen Parlament angehören, nicht Mitglied der Bundesregierung oder
einer Landesregierung sein und keinen anderen Beruf ausüben.“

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

Abgefragt am 13. 12. 2026: `ris.py judikatur "VolksanwaltschaftsG §1"` beim VwGH (4 Treffer) und beim VfGH (1 Treffer), `"B-VG Art148g"` beim
VfGH (1 Treffer) und VwGH (1 Treffer), `"VAG §12"` ohne Treffer, `"VolksanwaltschaftsG 1982 §6"` beim VfGH ohne Treffer.

* **VwGH Ro 2018/03/0009, 26. 6. 2019** (`ECLI:AT:VWGH:2019:RO2018030009.J02`): »Bei der Volksanwaltschaft handelt es sich um ein
  Hilfsorgan des Nationalrates zur Kontrolle der Verwaltung (VfGH 11.3.1998, G 152/96, VfSlg. 15.127/1998). Ihre Tätigkeit wird somit der
  gesetzgebenden Staatsfunktion zugeordnet.« Das erklärt, warum die Volksanwaltschaft ein vom Nationalrat gewähltes Kollegium ist; das
  Modell rechnet damit nichts. Quelle für die Einordnung, kein Rechtsprechungssatz des Modells.
* **VwGH Ro 2018/03/0009, 26. 6. 2019** (`ECLI:AT:VWGH:2019:RO2018030009.J22`) zur kollegialen Beschlussfassung: siehe
  `VolksAG/Kommissionen.lean` (Abberufung eines Kommissionsmitgliedes).
* Zu § 6 VAG (Frist von acht Wochen) fand die Abfrage keine Entscheidung; die Fristberechnung ist eine Lesart (unten).

## Befunde

* Bei drei Mitgliedern und Anwesenheit aller gibt es nie Stimmengleichheit; zwei Stimmen genügen
  (`drei_mitglieder_zwei_genuegen`, `kein_patt_bei_drei`). Verlangt die Geschäftsordnung Einstimmigkeit (§ 1 Abs 2 letzter Satz), ist
  das strenger (`einstimmig_strenger`).
* Der jährlich wechselnde Vorsitz führt in der sechsjährigen Funktionsperiode dazu, dass jedes Mitglied genau zweimal den Vorsitz hat
  (`jedes_mitglied_zweimal_vorsitz`; Lesart: der Wechsel beginnt mit dem Beginn der Funktionsperiode und zählt in Jahren; die
  Reihenfolge legt Art 148g Abs 3 fest (Mandatsstärke), wer im ersten Jahr den Vorsitz führt, sagt der Wortlaut nicht). Zwei aufeinanderfolgende Jahre haben nie dasselbe Mitglied im Vorsitz
  (`vorsitz_wechselt_jaehrlich`).
* Das Vorschlagsrecht der „drei mandatsstärksten Parteien“ hat bei weniger als vier Parteien jede Partei
  (`vorschlagsrecht_bei_hoechstens_drei_parteien`); bei gleicher Mandatszahl gibt die Stimmenzahl den Ausschlag
  (`mandatsgleichheit_stimmen_entscheiden`).
* Wer nicht zum Nationalrat wählbar ist oder während der Amtstätigkeit eine Unvereinbarkeit hat (Mandat, Regierungsamt, anderer Beruf), ist nicht geeignet, auch
  wenn die Kenntnisse offen sind (`ausschluss_schlaegt_offen`); vor Amtsantritt hindert ein Mandat die Eignung nicht (Satz 2 spricht von der Amtstätigkeit);
  sonst hängt das Ergebnis allein an den Kenntnissen (`eignung_haengt_an_kenntnissen`), der Offen-Ausgang ist exakt (`eignung_exakt`).
* „Eine mehr als einmalige Wiederwahl“ ist unzulässig, auch wenn die Wiederwahlen nicht unmittelbar aufeinander folgen (`wiederwahlZulaessig`;
  der Wortlaut unterscheidet nicht), also höchstens zwölf Jahre (`wiederwahl_hoechstens_zwoelf`).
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
* Die Wählbarkeit zum Nationalrat (§ 41 NRWO) ist ein Feld; die „Kenntnisse“ sind eine Wertung (`Wertung`, Voreinstellung `offen`).
* Die Angelobung vor dem Bundespräsidenten, der Gesamtvorschlag selbst (Zahl der Hauptausschussmitglieder, Wahl durch den Nationalrat),
  Art 148g Abs 4 (vorzeitiges Ausscheiden, Neuwahl für den Rest der Funktionsperiode) und Abs 6 (Verantwortlichkeit nach Art 142);
  § 2 VAG (unverzügliche Anzeige des vorzeitigen Ausscheidens an den Präsidenten des Nationalrates).
* Gleiche Mandats- und Stimmenzahl zweier Parteien: Das Gesetz regelt es nicht; liegen sie an der Grenze zum dritten Platz, ist das Vorschlagsrecht
  offen (`hatVorschlagsrecht`).
* § 6 Satz 2 VAG (Fristverlängerung auf begründetes Ersuchen) und Satz 3 (Mitteilung an den Beschwerdeführer); Art 148c B-VG
  (Empfehlungen, Fristsetzungsanträge) im Übrigen; die Jahresberichte (§ 3).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 148g B-VG, §§ 1 und 6 VAG | `drei_mitglieder_zwei_genuegen`, `jedes_mitglied_zweimal_vorsitz`, `ausschluss_schlaegt_offen`, `wiederwahl_hoechstens_zwoelf`

namespace AustrianLawLean.VolksAG.Kollegium

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle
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
def mitgliederzahl : Nat := 3

/-- § 1 Abs 1 VAG: Beschluss der Volksanwaltschaft. Es müssen alle `mitgliederzahl` Mitglieder (oder ihre zulässigen Vertreter)
    stimmen, sonst `nichtBeschlussfaehig`. Ohne Einstimmigkeitsvorgabe entscheidet die Stimmenmehrheit (Satz 3: mehr Ja als Nein);
    verlangt die Geschäftsordnung für die Angelegenheit Einstimmigkeit (§ 1 Abs 2 letzter Satz), ist der Beschluss angenommen nur,
    wenn keine Nein-Stimme vorliegt (Lesart: Einstimmigkeit heißt, dass alle mit Ja stimmen; eine Stimmenthaltung gibt es nicht). -/
def beschluss (stimmen : List Stimme) (einstimmig : Bool) : Ausgang :=
  if stimmen.length ≠ mitgliederzahl then .nichtBeschlussfaehig
  else if einstimmig then (if stimmen.count .nein = 0 then .angenommen else .abgelehnt)
  else if stimmen.count .nein < stimmen.count .ja then .angenommen else .abgelehnt

/-- Jede Stimme ist Ja oder Nein: Die Zahlen ergeben die Zahl der Stimmen (Hilfssatz, weil es keine Stimmenthaltung gibt). -/
theorem ja_plus_nein (s : List Stimme) : s.count .ja + s.count .nein = s.length := by
  induction s with
  | nil => rfl
  | cons a t ih => cases a <;> simp <;> omega

/-- Bei Anwesenheit aller drei Mitglieder rechnet `beschluss` wie die beiden Zweige (Hilfssatz zum Auflösen der Bedingungen). -/
theorem beschluss_voll (s : List Stimme) (h : s.length = 3) (e : Bool) :
    beschluss s e = if e = true then (if s.count .nein = 0 then .angenommen else .abgelehnt)
      else (if s.count .nein < s.count .ja then .angenommen else .abgelehnt) := by
  simp [beschluss, mitgliederzahl, h]

/-- § 1 Abs 1 VAG bei drei Mitgliedern: Bei Anwesenheit aller ist ein Beschluss ohne Einstimmigkeitsvorgabe angenommen genau dann,
    wenn mindestens zwei Ja-Stimmen vorliegen. Gilt für alle Stimmenlisten der Länge drei. -/
theorem drei_mitglieder_zwei_genuegen (s : List Stimme) (h : s.length = 3) :
    beschluss s false = .angenommen ↔ 2 ≤ s.count .ja := by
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
    (h1 : beschluss s true = .angenommen) : beschluss s false = .angenommen := by
  have := ja_plus_nein s
  rw [beschluss_voll s h] at h1 ⊢
  by_cases hn : s.count .nein = 0
  · have : s.count .nein < s.count .ja := by omega
    simp [this]
  · simp [hn] at h1

/-- Beispiele: zwei Ja und ein Nein genügen; ein Ja und zwei Nein nicht; eine fehlende Stimme ergibt keinen Beschluss; bei
    Einstimmigkeitsvorgabe genügen zwei Ja nicht. -/
theorem beschluss_beispiele :
    beschluss [.ja, .ja, .nein] false = .angenommen ∧
    beschluss [.ja, .nein, .nein] false = .abgelehnt ∧
    beschluss [.ja, .ja] false = .nichtBeschlussfaehig ∧
    beschluss [.ja, .ja, .nein] true = .abgelehnt ∧
    beschluss [.ja, .ja, .ja] true = .angenommen := by
  decide

/-! ## Vorsitz und Funktionsperiode (Art 148g Abs 1 und 3 B-VG) -/

/-- Art 148g Abs 1 Satz 3 B-VG: Die Funktionsperiode beträgt sechs Jahre. -/
def funktionsperiodeJahre : Nat := 6

/-- Art 148g Abs 3 B-VG: Das Mitglied (0, 1 oder 2 in der Reihenfolge der Mandatsstärke der namhaft machenden Parteien), das im
    `jahr`-ten Jahr der Funktionsperiode (0 für das erste) den Vorsitz hat; `start` ist das Mitglied des ersten Jahres. Lesart: Der
    Wechsel beginnt mit dem Beginn der Funktionsperiode; die Reihenfolge legt der Wortlaut fest (Mandatsstärke, 0 die stärkste Partei), wer
    im ersten Jahr beginnt, sagt er nicht. -/
def vorsitz (start jahr : Nat) : Nat := (start + jahr) % mitgliederzahl

/-- Art 148g Abs 3 Satz 1 B-VG: Der Vorsitz wechselt jährlich; kein Mitglied hat ihn in zwei aufeinanderfolgenden Jahren. -/
theorem vorsitz_wechselt_jaehrlich (start jahr : Nat) : vorsitz start jahr ≠ vorsitz start (jahr + 1) := by
  unfold vorsitz mitgliederzahl; omega

/-- Art 148g Abs 3 Satz 2 B-VG: Die Reihenfolge bleibt unverändert, die Rotation wiederholt sich alle drei Jahre. -/
theorem vorsitz_wiederholt_sich (start jahr : Nat) : vorsitz start (jahr + mitgliederzahl) = vorsitz start jahr := by
  unfold vorsitz mitgliederzahl; omega

/-- Art 148g Abs 1 und 3 B-VG: In der Funktionsperiode von sechs Jahren hat jedes der drei Mitglieder genau zweimal den Vorsitz
    (Lesart wie bei `vorsitz`), für jedes Anfangsmitglied. -/
theorem jedes_mitglied_zweimal_vorsitz :
    ∀ start < mitgliederzahl, ∀ m < mitgliederzahl,
      ((List.range funktionsperiodeJahre).filter (fun j => vorsitz start j == m)).length = 2 := by
  decide

/-- Beispiel: Beginnt das mandatsstärkste Mitglied (0), haben die Mitglieder in den sechs Jahren den Vorsitz in der Reihenfolge
    0, 1, 2, 0, 1, 2. -/
theorem vorsitz_beispiel :
    (List.range funktionsperiodeJahre).map (vorsitz 0) = [0, 1, 2, 0, 1, 2] := by decide

/-- Art 148g Abs 1 Satz 4 B-VG: „Eine mehr als einmalige Wiederwahl […] ist unzulässig.“ Wer schon einmal wiedergewählt wurde, kann nicht noch
    einmal wiedergewählt werden; der Wortlaut unterscheidet nicht, ob die Wiederwahlen unmittelbar aufeinander folgen. -/
def wiederwahlZulaessig (bisherigeWiederwahlen : Nat) : Bool := decide (bisherigeWiederwahlen < 1)

/-- Ist eine Wiederwahl zulässig, führt sie höchstens zum zweiten Amt, also zu zwölf Jahren. -/
theorem wiederwahl_hoechstens_zwoelf (g : Nat) (h : wiederwahlZulaessig g = true) :
    (g + 2) * funktionsperiodeJahre ≤ 12 := by
  have : g = 0 := by simpa [wiederwahlZulaessig] using h
  subst this; decide

/-- Beispiele: erstmals Gewählte ja, nach einer Wiederwahl nein. -/
theorem wiederwahl_grenze : wiederwahlZulaessig 0 = true ∧ wiederwahlZulaessig 1 = false := by decide

/-! ## Gesamtvorschlag des Hauptausschusses (Art 148g Abs 2 B-VG) -/

/-- Art 148g Abs 2 Satz 2 B-VG: Der Hauptausschuss erstellt seinen Gesamtvorschlag „bei Anwesenheit von mindestens der Hälfte
    seiner Mitglieder“: Die Hälfte genügt (`mitglieder ≤ 2 * anwesend`, ohne Rundung). -/
def gesamtvorschlagMoeglich (mitglieder anwesend : Nat) : Bool := decide (mitglieder ≤ 2 * anwesend)

/-- Beide Seiten der Grenze: bei vier Mitgliedern genügen zwei, eine reicht nicht; bei fünf (ungerade) genügen drei, zwei nicht. -/
theorem gesamtvorschlag_grenze :
    gesamtvorschlagMoeglich 4 2 = true ∧ gesamtvorschlagMoeglich 4 1 = false ∧
    gesamtvorschlagMoeglich 5 3 = true ∧ gesamtvorschlagMoeglich 5 2 = false := by decide

/-- Eine Partei mit Mandaten und bei der letzten Nationalratswahl abgegebenen Stimmen (Art 148g Abs 2 Satz 3 B-VG). -/
structure Partei where
  /-- Zahl der Mandate im Nationalrat. -/
  mandate : Nat
  /-- Bei der letzten Nationalratswahl abgegebene Stimmen. -/
  stimmen : Nat
  deriving DecidableEq, Repr

/-- Art 148g Abs 2 Satz 2 und 3 B-VG: `q` ist stärker als `p`: mehr Mandate, bei Mandatsgleichheit mehr Stimmen. -/
def staerker (q p : Partei) : Bool :=
  decide (p.mandate < q.mandate ∨ (p.mandate = q.mandate ∧ p.stimmen < q.stimmen))

/-- Art 148g Abs 2 Satz 2 B-VG: Gehört `p` (ein Eintrag der Liste `alle`) zu den „drei mandatsstärksten Parteien“? `nein`, wenn drei oder mehr
    Parteien stärker sind; `ja`, wenn höchstens drei Parteien (mit `p`) nicht schwächer sind; sonst, bei Gleichstand in Mandaten und Stimmen an
    der Grenze, `offen` (das Gesetz regelt ihn nicht). -/
def hatVorschlagsrecht (p : Partei) (alle : List Partei) : Wertung :=
  if 3 ≤ (alle.filter (fun q => staerker q p)).length then .nein
  else if (alle.filter (fun q => !staerker p q)).length ≤ 3 then .ja
  else .offen

/-- Keine Partei ist stärker als sie selbst. -/
theorem staerker_irreflexiv (p : Partei) : staerker p p = false := by
  unfold staerker; simp

/-- Bei höchstens drei Parteien im Nationalrat hat jede Partei das Vorschlagsrecht (für alle Listen). -/
theorem vorschlagsrecht_bei_hoechstens_drei_parteien (p : Partei) (alle : List Partei)
    (hp : p ∈ alle) (h3 : alle.length ≤ 3) : hatVorschlagsrecht p alle = .ja := by
  unfold hatVorschlagsrecht
  have hlt : (alle.filter (fun q => staerker q p)).length < alle.length := by
    rw [List.length_filter_lt_length_iff_exists]
    exact ⟨p, hp, by simp [staerker_irreflexiv]⟩
  have hle : (alle.filter (fun q => !staerker p q)).length ≤ alle.length := List.length_filter_le _ _
  rw [ite_eq_right (by omega), ite_eq_left (by omega)]

/-- Bei Mandatsgleichheit gibt die Stimmenzahl den Ausschlag (Art 148g Abs 2 Satz 3 B-VG): Mit gleich vielen Mandaten ist die Partei
    mit mehr Stimmen stärker, nie umgekehrt. -/
theorem mandatsgleichheit_stimmen_entscheiden (p q : Partei) (hm : p.mandate = q.mandate) (hs : q.stimmen < p.stimmen) :
    staerker p q = true ∧ staerker q p = false := by
  unfold staerker; simp [hm]; omega

/-- Beispiel: Vier Parteien mit 50, 40, 30 und 30 Mandaten; die Stimmen entscheiden zwischen den beiden mit 30 Mandaten (700 000 gegen
    650 000). Haben sie auch gleich viele Stimmen, ist ihr Vorschlagsrecht offen. -/
theorem vorschlagsrecht_beispiel :
    let a : Partei := ⟨50, 1000000⟩
    let b : Partei := ⟨40, 900000⟩
    let c : Partei := ⟨30, 700000⟩
    let d : Partei := ⟨30, 650000⟩
    hatVorschlagsrecht a [a, b, c, d] = .ja ∧ hatVorschlagsrecht b [a, b, c, d] = .ja ∧
    hatVorschlagsrecht c [a, b, c, d] = .ja ∧ hatVorschlagsrecht d [a, b, c, d] = .nein ∧
    hatVorschlagsrecht c [a, b, c, c] = .offen ∧ hatVorschlagsrecht a [a, b, c, c] = .ja := by
  decide

/-! ## Eignung der Mitglieder (Art 148g Abs 5 B-VG) -/

/-- Tatsachen und Wertung zur Eignung eines Mitglieds (Art 148g Abs 5 B-VG). -/
structure Kandidat where
  /-- Wählbar zum Nationalrat (Satz 1; Tatsache, § 41 NRWO nicht modelliert). -/
  waehlbarZumNationalrat : Bool
  /-- Gehört einem allgemeinen Vertretungskörper oder dem Europäischen Parlament an (Satz 2). -/
  gehoertVertretungskoerperOderEP : Bool
  /-- Ist Mitglied der Bundesregierung oder einer Landesregierung (Satz 2). -/
  mitgliedRegierung : Bool
  /-- Übt einen anderen Beruf aus (Satz 2). -/
  uebtAnderenBerufAus : Bool
  /-- Wird die Frage für die Zeit der Amtstätigkeit gestellt (nur dort gilt Satz 2) oder vor dem Amtsantritt? -/
  waehrendAmtstaetigkeit : Bool
  /-- Kenntnisse der Organisation und Funktionsweise der Verwaltung und auf dem Gebiet der Menschenrechte (Satz 1): unbestimmter
      Rechtsbegriff, Wertung; Voreinstellung `offen`. -/
  kenntnisse : Wertung := .offen
  deriving Repr

/-- Feststehender Ausschluss aus den Tatsachen: nicht zum Nationalrat wählbar (Satz 1), oder während der Amtstätigkeit eine der
    Unvereinbarkeiten des Satzes 2. -/
def ausgeschlossen (k : Kandidat) : Bool :=
  !k.waehlbarZumNationalrat ||
    (k.waehrendAmtstaetigkeit && (k.gehoertVertretungskoerperOderEP || k.mitgliedRegierung || k.uebtAnderenBerufAus))

/-- Art 148g Abs 5 B-VG: Eignung für das Amt. Ein feststehender Ausschluss ergibt `nein`, sonst entscheidet die Wertung der Kenntnisse
    (`ja`, `nein` oder `offen`). -/
def eignung (k : Kandidat) : Wertung :=
  Wertung.und (Wertung.ofBool !ausgeschlossen k) k.kenntnisse

/-- Feststehend schlägt offen: Ist ein Ausschluss feststehend, ist die Eignung `nein`, gleich was die Kenntnisse sind. -/
theorem ausschluss_schlaegt_offen (k : Kandidat) (h : ausgeschlossen k = true) : eignung k = .nein := by
  unfold eignung
  rw [h]; cases k.kenntnisse <;> rfl

/-- Ohne Ausschluss hängt die Eignung allein an den Kenntnissen. -/
theorem eignung_haengt_an_kenntnissen (k : Kandidat) (h : ausgeschlossen k = false) : eignung k = k.kenntnisse := by
  unfold eignung
  rw [h]; cases k.kenntnisse <;> rfl

/-- Der Offen-Ausgang der Eignung als Funktion der Wertung der Kenntnisse bei fester Tatsachenlage. -/
def eignungBei (k : Kandidat) (w : Wertung) : Wertung := eignung { k with kenntnisse := w }

/-- Monotonie: Wird die Wertung der Kenntnisse entschieden, entscheidet sich das Ergebnis nur im Sinn der Verfeinerung. -/
theorem eignung_monoton (k : Kandidat) : Monoton (eignungBei k) := by
  intro a a' h
  unfold eignungBei eignung
  exact Wertung.und_mono (Wertung.verfeinert_refl _) h

/-- Exaktheit: Ist die Eignung offen, gibt es zwei Entscheidungen der Kenntnisse mit verschiedenen Ergebnissen; offen bedeutet hier
    wirklich, dass die Kenntnisse den Ausschlag geben. -/
theorem eignung_exakt (k : Kandidat) : Exakt (eignungBei k) := by
  have h : eignungBei k = fun w => Wertung.und (Wertung.ofBool !ausgeschlossen k) w := rfl
  rw [h]
  exact Exakt.ofBool_und _ exakt_wertung

/-- Beispiele: ohne Unvereinbarkeit bei bejahten Kenntnissen geeignet, bei offenen offen, bei verneinten nicht; ein Landtagsmandat schließt in
    der Amtstätigkeit aus, vor dem Amtsantritt nicht. -/
theorem eignung_beispiele :
    eignung ⟨true, false, false, false, true, .ja⟩ = .ja ∧
    eignung ⟨true, false, false, false, true, .offen⟩ = .offen ∧
    eignung ⟨true, false, false, false, true, .nein⟩ = .nein ∧
    eignung ⟨true, true, false, false, true, .offen⟩ = .nein ∧
    eignung ⟨true, true, false, false, false, .ja⟩ = .ja ∧
    eignung ⟨false, false, false, false, false, .ja⟩ = .nein := by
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
