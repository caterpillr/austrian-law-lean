
/-!
# Bewährungshelfer: Eignung, Entschädigung, Betreuungsschlüssel und Wechsel (§§ 2, 12, 17, 22 BewHG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Bewährungshilfegesetz (BewHG) § 2 (`NOR12028127`), § 12 (`NOR40202587`), § 17 (`NOR40145202`), § 22 (`NOR12039016`).
Eine Abfrage mit `--datum 2030-01-01` liefert für alle vier Paragraphen dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht. Die Anordnung der
Bewährungshilfe und die Berichte stehen in `AustrianLawLean.BewHG.Anordnung`.

Zitate:
* **§ 2 Abs 1 BewHG:** „Für jede Dienststelle für Bewährungshilfe (§ 3) sind als hauptamtlich tätige Bewährungshelfer geeignete Beamte der Verwendungsgruppen A und B oder Vertragsbedienstete des Bundes der
  Entlohnungsgruppen a und b zu bestellen, die das 24. Lebensjahr, wenn sie aber ausnahmsweise aus besonderen Gründen schon vorher zur Ausübung der Tätigkeit eines Bewährungshelfers geeignet erscheinen,
  doch mindestens das 21. Lebensjahr vollendet haben.“
* **§ 12 Abs 2 BewHG:** „Als ehrenamtlich tätiger Bewährungshelfer darf nur aufgenommen werden, wer das 24. Lebensjahr, wenn er aber ausnahmsweise aus besonderen Gründen schon vorher zur Ausübung der
  Tätigkeit eines Bewährungshelfers geeignet erscheint, doch mindestens das 21. Lebensjahr vollendet hat; im übrigen muß er fähig sein, das Amt eines Geschworenen oder Schöffen auszuüben, wobei jedoch
  vom Erfordernis der österreichischen Staatsbürgerschaft abgesehen werden kann, wenn dies aus besonderen Gründen geboten erscheint, um anfallende Betreuungsaufgaben erfüllen zu können. Personen, die zu
  Aufgaben der Sicherheits- oder Kriminalpolizei verwendet werden, dürfen nicht als Bewährungshelfer aufgenommen werden.“
* **§ 12 Abs 4 BewHG:** „Den ehrenamtlich tätigen Bewährungshelfern gebührt für den mit ihrer Tätigkeit verbundenen Aufwand eine steuerfreie Entschädigung sowie der Ersatz der diese Entschädigung übersteigenden
  Barauslagen, soweit sie für ihre Tätigkeit erforderlich sind. Die Höhe der ohne Nachweis der Barauslagen zu leistenden Entschädigung beträgt je Schützling monatlich 64 Euro; sie erhöht sich jedoch um ein
  Drittel, wenn nach der Erklärung des Dienststellenleiters die Barauslagen diesen Betrag im Durchschnitt um wenigstens ein Drittel übersteigen.“
* **§ 17 Abs 3 BewHG:** „Für die Betreuung von durchschnittlich 35 Schützlingen neben den für Äußerungen nach § 15 erforderlichen Erhebungen soll ein Vollzeitäquivalent Sozialarbeit zur Verfügung stehen.
  Ein ehrenamtlicher Bewährungshelfer soll in der Regel nicht mehr als fünf Schützlinge betreuen. Hierauf ist bei der Auswahl Bedacht zu nehmen.“
* **§ 22 Abs 1 BewHG:** „Der Dienststellenleiter hat den einem Rechtsbrecher bestellten Bewährungshelfer zu entheben und an seiner Stelle einen anderen Bewährungshelfer zu bestimmen, 1. wenn der
  hauptamtlich tätige Bewährungshelfer aus dem Dienststand ausscheidet oder für eine andere Dienststelle bestellt wird oder der ehrenamtlich tätige Bewährungshelfer aus dem Verzeichnis (§ 12 Abs. 1)
  ausgeschieden wird, oder 2. wenn der Bewährungshelfer wegen seines Gesundheitszustandes oder aus anderen Gründen voraussichtlich für einen sechs Wochen übersteigenden Zeitraum verhindert ist, dem
  Schützling weiterhin Bewährungshilfe zu leisten, oder wenn der Bewährungshelfer hiezu nicht geeignet ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "BewHG"`, `"BewHG §2"`, `"BewHG §12"`, `"BewHG §17"` und `"BewHG §22"` (Justiz; zu §§ 17 und 22 keine Treffer). Für das Modell kommt nichts darauf an; erwähnt:
* **RS0052912 (OGH 16Os41/89, 24.11.1989, zu §§ 2, 12 BewHG):** „Sowohl die hauptamtlich tätigen (§ 2 BewHG) als auch die ehrenamtlich tätigen (§ 12 BewHG) Bewährungshelfer sind in Ausübung ihres Amtes
  Beamte im Sinne des § 74 Z 4 zweite Alternative StGB.“

## Befunde

* **Alter 24, ausnahmsweise 21 (`alter_unter_21_nie`, `ab_24_nie_ausnahme`):** Hauptamtliche und ehrenamtliche Bewährungshelfer müssen 24 Jahre alt sein; wer 21 bis 23 Jahre alt ist, darf nur ausnahmsweise
  aus besonderen Gründen bestellt oder aufgenommen werden; unter 21 Jahren nie. Das Alter ist die Zahl der vollendeten Lebensjahre. Beispiel (`alter_beispiele`).
* **Ehrenamt (`aufnahme`, `polizei_nie`):** Zusätzlich muss der ehrenamtliche Bewährungshelfer fähig sein, das Amt eines Geschworenen oder Schöffen auszuüben; von der Staatsbürgerschaft kann aus besonderen
  Gründen abgesehen werden. Wer zu Aufgaben der Sicherheits- oder Kriminalpolizei verwendet wird, darf nie aufgenommen werden. Das Gesetz sagt „darf nur aufgenommen werden, wer …“: Die Voraussetzungen sind
  notwendig, nicht hinreichend; die Eignung stellt der Dienststellenleiter fest (§ 12 Abs 3, nicht modelliert), das Ergebnis `Aufnahme.moeglich` ist also nur „nicht ausgeschlossen“.
* **Entschädigung (`entschaedigung_hoechstens_ein_drittel_mehr`):** 64 Euro je Schützling und Monat, bei im Durchschnitt um mindestens ein Drittel höheren Barauslagen um ein Drittel mehr, das sind (abgerundet) 85,33 Euro
  (8 533 Cent). Beispiel (`entschaedigung_beispiele`): drei Schützlinge ergeben 192 Euro, bei der Erhöhung 255,99 Euro.
* **Betreuungsschlüssel (`betreuung_beispiele`):** Je 35 Schützlinge soll ein Vollzeitäquivalent zur Verfügung stehen, ein Ehrenamtlicher soll in der Regel nicht mehr als fünf betreuen. Beides sind
  Sollvorschriften; das Modell nennt das Ergebnis `Betreuung.ueberSollwert`, nicht „unzulässig“.
* **Wechsel (`wechsel_noetig_nur_ueber_sechs_wochen`):** Der Dienststellenleiter muss einen anderen Bewährungshelfer bestimmen, wenn der bestellte voraussichtlich länger als sechs Wochen verhindert ist. Sechs Wochen sind im Modell 42 Tage
  (Lesart; das Gesetz sagt nicht, wie die Wochen zu zählen sind): bei genau 42 Tagen Verhinderung ist kein Wechsel nötig (`wechsel_beispiele`).

## Annahmen (Lesart)

* **Rundung:** Der um ein Drittel erhöhte Betrag ist 6 400 + 6 400 / 3 Cent; das Gesetz sagt nichts zur Rundung auf den Cent, das Modell rundet ab (Lesart).
* **Erklärung des Dienststellenleiters:** Dass die Barauslagen im Durchschnitt um mindestens ein Drittel höher sind, setzt das Gesetz „nach der Erklärung des Dienststellenleiters“ voraus; das Modell
  prüft nur die Rechnung (`erhoehungVoraussetzung`) und nimmt die Erklärung als gegeben (`entschaedigungCent` mit Parameter `erhoeht`).
* **Schöffenfähigkeit:** Ob jemand fähig ist, das Amt eines Geschworenen oder Schöffen auszuüben, ist Parameter (die Voraussetzungen stehen im Geschworenen- und Schöffengesetz 1990, hier nicht modelliert).
* **Ausgewiesene Sätze:** Sätze, die nur die Definition entfalten, sind in den Docstrings als „ausgewiesen“ gekennzeichnet; mehr als die Definition zeigen `erhoehung_mono` und die Beispiele.
* **Voraussichtliche Verhinderung:** Die Prognose („voraussichtlich“) ist Parameter in Tagen.

## Nicht modelliert

* Die Bestellung der Dienststellenleiter, Dienststellen (§§ 3 bis 11), das Verzeichnis ehrenamtlicher Bewährungshelfer (§ 12 Abs 1 und 3), Auswahl nach Eignung (§ 17 Abs 2), Bestimmung des Bewährungshelfers nach
  Zustellung der Entscheidung (§ 16), Wechsel beim Umzug des Schützlings (§ 22 Abs 2), Ende mit Ablauf der Probezeit und Mitteilung bei vorzeitiger Aufhebung (§ 22 Abs 3), Betreuer im elektronisch überwachten
  Hausarrest (§ 29c).
* Die Pflichten des Bewährungshelfers im Übrigen (§§ 20 bis 21: Schonung der Ehre, Tagebuch, Verschwiegenheit).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BewHG.Bewaehrungshelfer

/-- Die Altersstufe nach § 2 Abs 1 und § 12 Abs 2 BewHG, gemessen in vollendeten Lebensjahren. -/
inductive Altersstufe where
  /-- Unter 21 Jahren: nie. -/
  | zuJung
  /-- 21 bis 23 Jahre: nur ausnahmsweise aus besonderen Gründen, wenn die Eignung vorher erscheint. -/
  | nurAusnahmsweise
  /-- 24 Jahre oder mehr: Regelalter erreicht. -/
  | regelalter
  deriving DecidableEq, Repr

/-- § 2 Abs 1 und § 12 Abs 2 BewHG: Die Altersstufe nach den vollendeten Lebensjahren. -/
def altersstufe (jahre : Nat) : Altersstufe :=
  if jahre < 21 then .zuJung else if jahre < 24 then .nurAusnahmsweise else .regelalter

/-- Die Zulässigkeit der Bestellung nach dem Alter (§ 2 Abs 1 BewHG, § 12 Abs 2 BewHG). `besondereGruende` ist die Feststellung, dass die Eignung aus besonderen Gründen schon früher erscheint. -/
def altersZulaessig (jahre : Nat) (besondereGruende : Bool) : Bool :=
  match altersstufe jahre with
  | .zuJung => false
  | .nurAusnahmsweise => besondereGruende
  | .regelalter => true

/-- Gründe, aus denen eine Aufnahme als ehrenamtlicher Bewährungshelfer ausgeschlossen ist (§ 12 Abs 2 BewHG). -/
inductive Grund where
  /-- Zu jung (unter 21 Jahren, oder 21 bis 23 ohne besondere Gründe). -/
  | alter
  /-- Zu Aufgaben der Sicherheits- oder Kriminalpolizei verwendet. -/
  | polizei
  /-- Nicht fähig, das Amt eines Geschworenen oder Schöffen auszuüben (einschließlich fehlender Staatsbürgerschaft ohne Absehen). -/
  | nichtSchoeffenfaehig
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung der Voraussetzungen für die Aufnahme. -/
inductive Aufnahme where
  /-- Keine der gesetzlichen Voraussetzungen fehlt; die Eignung stellt der Dienststellenleiter fest. -/
  | moeglich
  /-- Aus diesem Grund ausgeschlossen. -/
  | ausgeschlossen (grund : Grund)
  deriving DecidableEq, Repr

/-- § 12 Abs 2 BewHG: Die Voraussetzungen der Aufnahme eines ehrenamtlichen Bewährungshelfers. `faehigOhneStaatsbuergerschaft`: fähig, das Amt eines Geschworenen oder Schöffen auszuüben, ausgenommen
    das Erfordernis der österreichischen Staatsbürgerschaft; `oesterreicher`: besitzt sie; `staatsbuergerschaftAbgesehen`: von diesem Erfordernis wird aus besonderen Gründen abgesehen.
    Geprüft in der Reihenfolge Alter, Polizeiverwendung, Schöffenfähigkeit (die Reihenfolge der Gründe ist Lesart). -/
def aufnahme (jahre : Nat) (besondereGruende polizei faehigOhneStaatsbuergerschaft oesterreicher staatsbuergerschaftAbgesehen : Bool) : Aufnahme :=
  if !altersZulaessig jahre besondereGruende then .ausgeschlossen .alter
  else if polizei then .ausgeschlossen .polizei
  else if !(faehigOhneStaatsbuergerschaft && (oesterreicher || staatsbuergerschaftAbgesehen)) then .ausgeschlossen .nichtSchoeffenfaehig
  else .moeglich

/-- § 12 Abs 4 BewHG: Die Entschädigung ohne Nachweis je Schützling und Monat in Cent (64 Euro). -/
def entschaedigungGrundCent : Nat := 6400

/-- § 12 Abs 4 BewHG: Die Entschädigung je Schützling und Monat in Cent; um ein Drittel erhöht (abgerundet; Lesart), wenn die Erhöhung voraussteht. -/
def entschaedigungJeSchuetzlingCent (erhoeht : Bool) : Nat :=
  if erhoeht then entschaedigungGrundCent + entschaedigungGrundCent / 3 else entschaedigungGrundCent

/-- § 12 Abs 4 BewHG: Die Entschädigung für `schuetzlinge` Schützlinge in einem Monat in Cent. -/
def entschaedigungCent (schuetzlinge : Nat) (erhoeht : Bool) : Nat := schuetzlinge * entschaedigungJeSchuetzlingCent erhoeht

/-- § 12 Abs 4 BewHG: Die Rechnung hinter der Erhöhung: Die durchschnittlichen Barauslagen je Schützling und Monat in Cent übersteigen die 64 Euro um wenigstens ein Drittel (4 · 6 400 ≤ 3 · Barauslagen).
    Die Erklärung des Dienststellenleiters ist damit nicht ersetzt (siehe Annahmen). -/
def erhoehungVoraussetzung (barauslagenDurchschnittCent : Nat) : Bool := decide (4 * entschaedigungGrundCent ≤ 3 * barauslagenDurchschnittCent)

/-- Das Ergebnis der Prüfung des Betreuungsschlüssels. -/
inductive Betreuung where
  /-- Der Sollwert ist eingehalten. -/
  | imRahmen
  /-- Der Sollwert ist überschritten; das Gesetz verwendet „soll“, ein Verstoß ist nicht ausdrücklich folgenreich. -/
  | ueberSollwert
  deriving DecidableEq, Repr

/-- § 17 Abs 3 Satz 1 BewHG: Der Sollwert für hauptamtliche Sozialarbeit: durchschnittlich 35 Schützlinge je Vollzeitäquivalent. -/
def betreuungHauptamtlich (schuetzlinge vollzeitaequivalente : Nat) : Betreuung :=
  if schuetzlinge ≤ 35 * vollzeitaequivalente then .imRahmen else .ueberSollwert

/-- § 17 Abs 3 Satz 2 BewHG: Ein ehrenamtlicher Bewährungshelfer soll in der Regel nicht mehr als fünf Schützlinge betreuen. -/
def betreuungEhrenamtlich (schuetzlinge : Nat) : Betreuung :=
  if schuetzlinge ≤ 5 then .imRahmen else .ueberSollwert

/-- Sechs Wochen in Tagen (Lesart: sieben Tage je Woche). -/
def sechsWochenTage : Nat := 42

/-- § 22 Abs 1 Z 2 BewHG: Ein Wechsel ist nötig, wenn die voraussichtliche Verhinderung sechs Wochen übersteigt (`verhindertTage`: voraussichtliche Dauer in Tagen). -/
def wechselNoetig (verhindertTage : Nat) : Bool := decide (sechsWochenTage < verhindertTage)

/-- Unter 21 Jahren ist niemand zulässig, auch nicht aus besonderen Gründen. (ausgewiesen: entfaltet die Definition) -/
theorem alter_unter_21_nie (j : Nat) (h : j < 21) (b : Bool) : altersZulaessig j b = false := by
  unfold altersZulaessig altersstufe
  simp [h]

/-- Ab 24 Jahren braucht es keine besonderen Gründe. (ausgewiesen: entfaltet die Definition) -/
theorem ab_24_nie_ausnahme (j : Nat) (h : 24 ≤ j) (b : Bool) : altersZulaessig j b = true := by
  unfold altersZulaessig altersstufe
  have h1 : ¬ j < 21 := by omega
  have h2 : ¬ j < 24 := by omega
  simp [h1, h2]

/-- Zwischen 21 und 23 Jahren entscheiden allein die besonderen Gründe. (ausgewiesen: entfaltet die Definition) -/
theorem alter_21_bis_23_nur_mit_gruenden (j : Nat) (h1 : 21 ≤ j) (h2 : j < 24) (b : Bool) : altersZulaessig j b = b := by
  unfold altersZulaessig altersstufe
  have h3 : ¬ j < 21 := by omega
  simp [h3, h2]

/-- Wer zu Aufgaben der Sicherheits- oder Kriminalpolizei verwendet wird, wird nie aufgenommen, wenn das Alter stimmt. (ausgewiesen: entfaltet die Definition) -/
theorem polizei_nie (j : Nat) (b f o a : Bool) (h : altersZulaessig j b = true) : aufnahme j b true f o a = .ausgeschlossen .polizei := by
  unfold aufnahme
  simp [h]

/-- Wer zu jung ist, wird nie aufgenommen, was immer sonst zutrifft. (ausgewiesen: entfaltet die Definition) -/
theorem zu_jung_nie_aufgenommen (j : Nat) (b p f o a : Bool) (h : altersZulaessig j b = false) : aufnahme j b p f o a = .ausgeschlossen .alter := by
  unfold aufnahme
  simp [h]

/-- „Möglich“ gilt nur, wenn alle Voraussetzungen vorliegen. (ausgewiesen: entfaltet die Definition) -/
theorem moeglich_nur_bei_allen_voraussetzungen (j : Nat) (b p f o a : Bool) (h : aufnahme j b p f o a = .moeglich) :
    altersZulaessig j b = true ∧ p = false ∧ f = true ∧ (o = true ∨ a = true) := by
  unfold aufnahme at h
  generalize altersZulaessig j b = z at h ⊢
  cases z <;> cases p <;> cases f <;> cases o <;> cases a <;> simp at h ⊢

/-- Die Entschädigung wächst nie mit weniger Schützlingen. (ausgewiesen: entfaltet die Definition) -/
theorem entschaedigung_mono (n m : Nat) (h : n ≤ m) (e : Bool) : entschaedigungCent n e ≤ entschaedigungCent m e := by
  unfold entschaedigungCent
  exact Nat.mul_le_mul_right _ h

/-- Die Erhöhung beträgt höchstens ein Drittel der Grundentschädigung. (ausgewiesen: entfaltet die Definition) -/
theorem entschaedigung_hoechstens_ein_drittel_mehr :
    entschaedigungJeSchuetzlingCent true ≤ entschaedigungJeSchuetzlingCent false + entschaedigungJeSchuetzlingCent false / 3 := by
  decide

/-- Die Erhöhung ist nie niedriger als die Grundentschädigung. (ausgewiesen: entfaltet die Definition) -/
theorem entschaedigung_erhoeht_nie_weniger (n : Nat) : entschaedigungCent n false ≤ entschaedigungCent n true := by
  unfold entschaedigungCent entschaedigungJeSchuetzlingCent
  simp only [Bool.false_eq_true, ↓reduceIte]
  exact Nat.mul_le_mul_left _ (Nat.le_add_right _ _)

/-- Die Voraussetzung der Erhöhung bleibt bei steigenden Barauslagen erfüllt. -/
theorem erhoehung_mono (a b : Nat) (h : a ≤ b) (ha : erhoehungVoraussetzung a = true) : erhoehungVoraussetzung b = true := by
  unfold erhoehungVoraussetzung at *
  simp at *
  omega

/-- Hauptamtlicher Sollwert: bei mehr Schützlingen nie leichter eingehalten. (ausgewiesen: entfaltet die Definition) -/
theorem betreuung_hauptamtlich_nur_bei_ueberschreitung (s v : Nat) (h : betreuungHauptamtlich s v = .ueberSollwert) : 35 * v < s := by
  unfold betreuungHauptamtlich at h
  split at h
  · simp at h
  · omega

/-- Wechsel nur bei Verhinderung über sechs Wochen. (ausgewiesen: entfaltet die Definition) -/
theorem wechsel_noetig_nur_ueber_sechs_wochen (t : Nat) (h : wechselNoetig t = true) : 42 < t := by
  unfold wechselNoetig sechsWochenTage at h
  simpa using h

/-- Beispiele zum Alter: 20 nie, 21 nur mit Gründen, 23 nur mit Gründen, 24 immer. -/
theorem alter_beispiele :
    altersZulaessig 20 true = false ∧ altersZulaessig 21 true = true ∧ altersZulaessig 21 false = false ∧
    altersZulaessig 23 false = false ∧ altersZulaessig 24 false = true := by
  decide

/-- Beispiele zur Aufnahme: ein 30-jähriger Ausländer mit Schöffenfähigkeit und Absehen von der Staatsbürgerschaft ist möglich; ohne Absehen ausgeschlossen; Polizeiverwendung schließt aus; 22 Jahre ohne
    besondere Gründe sind zu jung. -/
theorem aufnahme_beispiele :
    aufnahme 30 false false true false true = .moeglich ∧
    aufnahme 30 false false true false false = .ausgeschlossen .nichtSchoeffenfaehig ∧
    aufnahme 30 false true true true false = .ausgeschlossen .polizei ∧
    aufnahme 22 false false true true false = .ausgeschlossen .alter ∧
    aufnahme 22 true false true true false = .moeglich := by
  decide

/-- Beispiele zur Entschädigung: 64 Euro je Schützling; drei Schützlinge 192 Euro; erhöht (8 533 Cent je Schützling) 25 599 Cent; Barauslagen von 85,34 Euro (8 534 Cent) erfüllen die Voraussetzung der Erhöhung,
    85,33 Euro nicht (3 · 8 533 = 25 599 < 25 600). -/
theorem entschaedigung_beispiele :
    entschaedigungCent 1 false = 6400 ∧ entschaedigungCent 3 false = 19200 ∧ entschaedigungCent 3 true = 25599 ∧
    erhoehungVoraussetzung 8534 = true ∧ erhoehungVoraussetzung 8533 = false := by
  decide

/-- Beispiele zum Betreuungsschlüssel: 70 Schützlinge auf zwei Vollzeitäquivalente im Rahmen, 71 darüber; ein Ehrenamtlicher mit fünf im Rahmen, mit sechs darüber. -/
theorem betreuung_beispiele :
    betreuungHauptamtlich 70 2 = .imRahmen ∧ betreuungHauptamtlich 71 2 = .ueberSollwert ∧
    betreuungEhrenamtlich 5 = .imRahmen ∧ betreuungEhrenamtlich 6 = .ueberSollwert := by
  decide

/-- Beispiele zum Wechsel: 42 Tage Verhinderung genügen nicht, 43 Tage schon. -/
theorem wechsel_beispiele : wechselNoetig 42 = false ∧ wechselNoetig 43 = true := by
  decide

end AustrianLawLean.BewHG.Bewaehrungshelfer
