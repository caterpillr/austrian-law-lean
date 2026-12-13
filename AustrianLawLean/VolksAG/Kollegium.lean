import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.AVG.Fristen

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

* **VwGH Ro 2018/03/0009, 26. 6. 2019** (`ECLI:AT:VWGH:2019:RO2018030009.J02`): „Bei der Volksanwaltschaft handelt es sich um ein
  Hilfsorgan des Nationalrates zur Kontrolle der Verwaltung (VfGH 11.3.1998, G 152/96, VfSlg. 15.127/1998). Ihre Tätigkeit wird somit der
  gesetzgebenden Staatsfunktion zugeordnet.“ Das erklärt, warum die Volksanwaltschaft ein vom Nationalrat gewähltes Kollegium ist; das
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
* Ein feststehender Ausschluss (Mandat im Landtag, Regierungsamt, anderer Beruf) macht die Eignung zu „nein“, auch wenn die Kenntnisse
  offen sind (`ausschluss_schlaegt_offen`); sind alle Ausschlüsse ausgeräumt, hängt das Ergebnis allein an den Kenntnissen
  (`eignung_haengt_an_kenntnissen`), und der Offen-Ausgang ist exakt (`eignung_exakt`).
* Die Frist von acht Wochen endet nach § 32 Abs 2 AVG am gleichen Wochentag; fällt das Ende auf einen freien Tag, verschiebt sie
  § 33 Abs 2 AVG (`empfehlungsfrist_avg_verschiebt`; sie verkürzt nie: `empfehlungsfrist_avg_nie_frueher`). Ob das AVG hier gilt, ist eine
  Lesart (`empfehlungsfrist_beispiel`).

## Spannungen

### Fristberechnung der Empfehlungsfrist des § 6 VAG: Rohfrist oder AVG
**Art:** Ergänzung

**Wortlaut:** § 6 VAG „innerhalb einer Frist von acht Wochen“ (`NOR12010195`); § 5 Abs 1 VAG erklärt die §§ 32 und 33 AVG „auf das
Verfahren vor der Volksanwaltschaft“ für sinngemäß anwendbar (`NOR40278017`).

**Rechtsprechung:** Keine Entscheidung gefunden (Abfrage siehe oben).

**Modell:** Beide Lesarten sind gerechnet, `empfehlungsfristEnde` ohne und `empfehlungsfristEndeAvg` mit § 33 Abs 2 AVG; sie fallen
auseinander, wenn der achtwöchige Endtag frei ist (`empfehlungsfrist_beispiel`). Die Frist läuft für das angesprochene Organ und nicht
im „Verfahren vor der Volksanwaltschaft“ im engeren Sinn; ob § 5 Abs 1 VAG sie erfasst, ist nicht belegt.

## Nicht modelliert

* Die Mehrheits- und Einstimmigkeitsvorgaben im Einzelnen, die verfassungsgesetzlich anders bestimmt sind (§ 1 Abs 1 „soweit
  verfassungsgesetzlich nicht anderes bestimmt ist“), die Zuordnung der Angelegenheiten zur kollegialen Beschlussfassung (§ 1 Abs 2
  Z 1 bis 8), die Vertretungsregeln der Geschäftsordnung (§ 1 Abs 1 Satz 2, Abs 3) und die Geschäftsverteilung (Art 148h Abs 5 B-VG).
  Das Modell zählt Stimmen der anwesenden Mitglieder oder ihrer nach der Geschäftsordnung zulässigen Vertreter.
* Die Wählbarkeit zum Nationalrat (§ 41 NRWO) ist ein Feld; die „Kenntnisse“ sind eine Wertung (`Wertung`, Voreinstellung `offen`).
* Die Angelobung vor dem Bundespräsidenten, der Gesamtvorschlag selbst (Zahl der Hauptausschussmitglieder, Wahl durch den Nationalrat),
  Art 148g Abs 4 (vorzeitiges Ausscheiden, Neuwahl für den Rest der Funktionsperiode) und Abs 6 (Verantwortlichkeit nach Art 142);
  § 2 VAG (unverzügliche Anzeige des vorzeitigen Ausscheidens an den Präsidenten des Nationalrates).
* Gleiche Mandats- und Stimmenzahl zweier Parteien: Das Gesetz regelt es nicht; im Modell haben dann beide das Recht
  (`hatVorschlagsrecht`), das Modell entscheidet nicht, wer „stärker“ ist.
* Ob die Wiederwahl nur die unmittelbar folgende Funktionsperiode meint oder alle späteren auch (Art 148g Abs 1 Satz 4): Das Modell
  zählt alle Wiederwahlen (Lesart, `wiederwahlZulaessig`).
* § 6 Satz 2 VAG (Fristverlängerung auf begründetes Ersuchen) und Satz 3 (Mitteilung an den Beschwerdeführer); Art 148c B-VG
  (Empfehlungen, Fristsetzungsanträge) im Übrigen; die Jahresberichte (§ 3).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.VolksAG.Kollegium

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.AVG.Fristen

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

/-- Art 148g Abs 1 Satz 4 B-VG: „Eine mehr als einmalige Wiederwahl […] ist unzulässig.“ Lesart: Wer schon einmal wiedergewählt
    wurde, kann nicht noch einmal wiedergewählt werden; gezählt werden alle Wiederwahlen. -/
def wiederwahlZulaessig (bisherigeWiederwahlen : Nat) : Bool := decide (bisherigeWiederwahlen < 1)

/-- Mit höchstens einer Wiederwahl dauert das Amt höchstens zwei Funktionsperioden, also zwölf Jahre (Lesart wie oben). -/
theorem hoechstens_zwoelf_jahre (wiederwahlen : Nat) (h : wiederwahlen ≤ 1) :
    (wiederwahlen + 1) * funktionsperiodeJahre ≤ 12 := by
  unfold funktionsperiodeJahre; omega

/-- Beispiele: Erstmals gewählte können einmal wiedergewählt werden, danach nicht mehr. -/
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

/-- Art 148g Abs 2 Satz 2 B-VG: `p` gehört zu den „drei mandatsstärksten Parteien“ der Liste `alle`, wenn weniger als drei Parteien
    stärker sind. Bei völligem Gleichstand in Mandaten und Stimmen haben beide das Recht (das Gesetz regelt es nicht). -/
def hatVorschlagsrecht (p : Partei) (alle : List Partei) : Bool :=
  decide ((alle.filter (fun q => staerker q p)).length < 3)

/-- Keine Partei ist stärker als sie selbst. -/
theorem staerker_irreflexiv (p : Partei) : staerker p p = false := by
  unfold staerker; simp

/-- Bei höchstens drei Parteien im Nationalrat hat jede Partei das Vorschlagsrecht (für alle Listen). -/
theorem vorschlagsrecht_bei_hoechstens_drei_parteien (p : Partei) (alle : List Partei)
    (hp : p ∈ alle) (h3 : alle.length ≤ 3) : hatVorschlagsrecht p alle = true := by
  unfold hatVorschlagsrecht
  have hlt : (alle.filter (fun q => staerker q p)).length < alle.length := by
    rw [List.length_filter_lt_length_iff_exists]
    exact ⟨p, hp, by simp [staerker_irreflexiv]⟩
  exact decide_eq_true (by omega)

/-- Bei Mandatsgleichheit gibt die Stimmenzahl den Ausschlag (Art 148g Abs 2 Satz 3 B-VG): Mit gleich vielen Mandaten ist die Partei
    mit mehr Stimmen stärker, nie umgekehrt. -/
theorem mandatsgleichheit_stimmen_entscheiden (p q : Partei) (hm : p.mandate = q.mandate) (hs : q.stimmen < p.stimmen) :
    staerker p q = true ∧ staerker q p = false := by
  unfold staerker; simp [hm]; omega

/-- Beispiel: Vier Parteien mit 50, 40, 30 und 30 Mandaten; die beiden mit 30 Mandaten stehen an dritter Stelle, die Stimmen
    entscheiden (die Partei mit 700 000 Stimmen bekommt das Vorschlagsrecht, die mit 650 000 nicht). -/
theorem vorschlagsrecht_beispiel :
    let a : Partei := ⟨50, 1000000⟩
    let b : Partei := ⟨40, 900000⟩
    let c : Partei := ⟨30, 700000⟩
    let d : Partei := ⟨30, 650000⟩
    hatVorschlagsrecht a [a, b, c, d] = true ∧ hatVorschlagsrecht b [a, b, c, d] = true ∧
    hatVorschlagsrecht c [a, b, c, d] = true ∧ hatVorschlagsrecht d [a, b, c, d] = false := by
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
  /-- Kenntnisse der Organisation und Funktionsweise der Verwaltung und auf dem Gebiet der Menschenrechte (Satz 1): unbestimmter
      Rechtsbegriff, Wertung; Voreinstellung `offen`. -/
  kenntnisse : Wertung := .offen
  deriving Repr

/-- Feststehender Ausschluss aus den Tatsachen: nicht wählbar oder eine der Unvereinbarkeiten des Satzes 2 (Lesart: Die
    Unvereinbarkeiten müssen bis zum Amtsantritt ausgeräumt sein, denn Satz 2 spricht von der „Amtstätigkeit“). -/
def ausgeschlossen (k : Kandidat) : Bool :=
  !k.waehlbarZumNationalrat || k.gehoertVertretungskoerperOderEP || k.mitgliedRegierung || k.uebtAnderenBerufAus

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

/-- Beispiele: Wer wählbar ist, kein Mandat, kein Regierungsamt und keinen Beruf hat, ist bei bejahten Kenntnissen geeignet, bei offenen
    offen, bei verneinten nicht; wer weiterhin Landtagsabgeordneter ist, ist nicht geeignet, auch bei offenen Kenntnissen. -/
theorem eignung_beispiele :
    eignung ⟨true, false, false, false, .ja⟩ = .ja ∧
    eignung ⟨true, false, false, false, .offen⟩ = .offen ∧
    eignung ⟨true, false, false, false, .nein⟩ = .nein ∧
    eignung ⟨true, true, false, false, .offen⟩ = .nein := by
  decide

/-! ## Empfehlungsfrist (§ 6 VAG) -/

/-- § 6 Satz 1 VAG: Das angesprochene Organ muss „innerhalb einer Frist von acht Wochen“ entsprechen und mitteilen oder begründen.
    Rohfrist: Ende am Tag `zugang + 56` (Lesart: Fristbeginn ist der Zugang der Empfehlung, der Tag des Zugangs zählt nicht mit, die
    Frist endet am gleichen Wochentag, ohne Verschiebung). -/
def empfehlungsfristEnde (zugang : Tag) : Tag := zugang + 7 * 8

/-- Wie `empfehlungsfristEnde`, aber mit § 33 Abs 2 AVG über § 5 Abs 1 VAG (Lesart, siehe `## Spannungen`): Fällt das Ende auf einen freien
    Tag des Kalenders, endet die Frist am nächsten Tag, der keiner der genannten Tage ist. -/
def empfehlungsfristEndeAvg (k : Kalender) (zugang : Tag) : Tag := fristEndeWochen k zugang 8

/-- Die AVG-Lesart verkürzt die Frist nie gegenüber der Rohfrist (sie kann sie verlängern, siehe `empfehlungsfrist_avg_verschiebt`). -/
theorem empfehlungsfrist_avg_nie_frueher (k : Kalender) (zugang : Tag) :
    empfehlungsfristEnde zugang ≤ empfehlungsfristEndeAvg k zugang := by
  unfold empfehlungsfristEnde empfehlungsfristEndeAvg fristEndeWochen
  exact verschiebe_nie_frueher k maxVerschiebung (zugang + 7 * 8)

/-- Fällt der achtwöchige Endtag auf einen freien Tag des Kalenders, endet die Frist nach der AVG-Lesart später als die Rohfrist. -/
theorem empfehlungsfrist_avg_verschiebt (k : Kalender) (zugang : Tag) (h : frei k (zugang + 7 * 8) = true) :
    empfehlungsfristEnde zugang < empfehlungsfristEndeAvg k zugang := by
  unfold empfehlungsfristEnde empfehlungsfristEndeAvg fristEndeWochen
  have h14 : verschiebe k maxVerschiebung (zugang + 7 * 8) = verschiebe k 13 (zugang + 7 * 8 + 1) := by
    show verschiebe k (13 + 1) (zugang + 7 * 8) = _
    simp [verschiebe, h]
  rw [h14]
  exact Nat.lt_of_lt_of_le (Nat.lt_succ_self _) (verschiebe_nie_frueher k 13 (zugang + 7 * 8 + 1))

/-- Ist der achtwöchige Endtag kein freier Tag, fallen beide Lesarten zusammen. -/
theorem empfehlungsfrist_gleich_bei_werktag (k : Kalender) (zugang : Tag) (h : frei k (zugang + 7 * 8) = false) :
    empfehlungsfristEndeAvg k zugang = empfehlungsfristEnde zugang := by
  unfold empfehlungsfristEndeAvg empfehlungsfristEnde fristEndeWochen
  unfold maxVerschiebung
  simp [verschiebe, h]

/-- Beispiel (Kalender 2026): Zugang am Dienstag, dem 13. Oktober 2026; acht Wochen später ist der 8. Dezember 2026 (Feiertag), die
    Rohfrist endet am 8., die Frist mit § 33 Abs 2 AVG am Mittwoch, dem 9. Dezember 2026. Zugang am 14. Oktober (Mittwoch): beide
    Lesarten enden am 9. Dezember. -/
theorem empfehlungsfrist_beispiel :
    empfehlungsfristEnde (tagNr 2026 10 13) = tagNr 2026 12 8 ∧
    empfehlungsfristEndeAvg kalender2026 (tagNr 2026 10 13) = tagNr 2026 12 9 ∧
    empfehlungsfristEnde (tagNr 2026 10 14) = tagNr 2026 12 9 ∧
    empfehlungsfristEndeAvg kalender2026 (tagNr 2026 10 14) = tagNr 2026 12 9 := by
  decide

end AustrianLawLean.VolksAG.Kollegium
