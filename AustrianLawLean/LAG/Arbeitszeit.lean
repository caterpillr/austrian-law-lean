/-!
# Landarbeitsgesetz 2021: Normalarbeitszeit, Überstunden und Höchstgrenzen (§§ 153, 155, 159, 160 LAG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 153 (`NOR40232772`),
§ 155 (`NOR40232774`), § 159 (`NOR40232778`), § 160 (`NOR40232779`). Alle vier lauten in der Fassung vom 1. Jänner 2027
gleich; eine kundgemachte künftige Fassung gibt es nicht (abgefragt mit `--datum 2027-01-01`).

## Rechtsnatur des LAG: kein Grundsatzgesetz

Das LAG 2021 (BGBl. I Nr. 78/2021) ist ein Bundesgesetz, dessen Bestimmungen unmittelbar anwendbar sind; es enthält
keine Grundsatzbestimmungen, und für die hier modellierten Paragraphen gibt es keine Landes-Ausführungsgesetze, die zu modellieren wären.
Das heißt nicht, dass das LAG nirgends auf Landesrecht verweist (Volltextsuche über alle 437 Bestimmungen am 9. 12. 2026, Suchbegriffe „Grundsatz“, „Ausführungsgesetz“, „Ausführungsbestimmung“, „Landesgesetz“):
„Grundsatz“ steht nur in § 141 (anderer Zusammenhang); die Ausführungsgesetze zum Landarbeitsgesetz 1984 nennt § 163 Abs 8 Satz 2 (sonstige Feiertage bleiben im jeweiligen Bundesland aufrecht), die Ausführungsbestimmung zu § 31
des Landarbeitsgesetzes 1984 nennt § 111 Abs 1 (Abfertigung alt) und § 147 Abs 2 verpflichtet „die Landesgesetzgebung“ zu einer Auskunftspflicht gegenüber der Gleichbehandlungsanwaltschaft. Belege im RIS:
* **Art 11 Abs 1 Z 9 B-VG** (`NOR40261486`): „Bundessache ist die Gesetzgebung, Landessache die Vollziehung in folgenden
  Angelegenheiten: […] 9. Arbeiterrecht sowie Arbeiter- und Angestelltenschutz, soweit es sich um land- und forstwirtschaftliche
  Arbeiter und Angestellte handelt.“
* **Art 12 B-VG** (`NOR40211944`) kennt als Grundsatz- und Ausführungsmaterien nur noch „1. Armenwesen; Heil- und Pflegeanstalten;
  2. Elektrizitätswesen, soweit es nicht unter Art. 10 fällt.“ Und Abs 2: „Grundsatzgesetze und Grundsatzbestimmungen in Bundesgesetzen
  sind als solche ausdrücklich zu bezeichnen.“ In den gelesenen Paragraphen des LAG (§§ 20 bis 26, 55, 95, 98 bis 111, 153 bis 166)
  steht keine solche Bezeichnung.
* **§ 430 Abs 3 LAG** (`NOR40280861`): „Mit Ablauf des 30. Juni 2021 treten, soweit § 428 nicht anderes bestimmt, die Bestimmungen
  folgender Rechtsvorschriften außer Kraft, soweit sie seit 1. Jänner 2020 als Bundesrecht weitergelten: 1. Burgenländische
  Landarbeitsordnung 1977 […]“ (alle neun Landarbeitsordnungen). § 429 LAG (`NOR40233048`): „[…] 2. soweit sie dem Land zukommt, die Landesregierung.“
* **Art 151 Abs 63 Z 4 B-VG** (`NOR40277967`, Fassung BGBl. I Nr. 14/2019): „In den Angelegenheiten des bisherigen Art. 12 erlassene Grundsatzgesetze treten außer Kraft; in
  diesen Angelegenheiten erlassene Landesgesetze werden, je nachdem, ob die Gesetzgebung in diesen Angelegenheiten auf Grund der Bestimmungen dieses Bundesverfassungsgesetzes
  Bundessache oder Landessache ist, entweder für das Land, in dem sie erlassen worden sind, Bundesgesetze oder bleiben weiter Landesgesetze.“ Die Landarbeitsordnungen (Ausführungsgesetze
  zum LAG 1984) galten daher ab 1. 1. 2020 als Bundesrecht (je Land), und § 430 Abs 3 LAG hat sie mit Ablauf des 30. 6. 2021 aufgehoben. **Issue #180 gelöst:** Landesrecht im Sinn eigener
  Landesgesetze zum LAG 2021 gibt es nicht; fort gilt aus den Landarbeitsordnungen, was das LAG selbst aufrecht hält, nämlich die „sonstigen Feiertage“ (§ 163 Abs 8 Satz 3), Ansprüche
  aus der Zeit bis 30. 6. 2021 (§ 428 Abs 1) und bis zur Neuerlassung die auf Grund der Landarbeitsordnungen erlassenen Verordnungen (§ 430 Abs 4 Satz 3: „Bis zur Erlassung neuer Verordnungen
  gelten die bisherigen, in Ausführung der in Abs. 3 genannten Rechtsvorschriften erlassenen Verordnungen.“). Die sonstigen Feiertage je Land sind in `LAG.Ruhezeit` modelliert
  (`LAG.Ruhezeit.sonstigerFeiertag`, Abschnitt Sonstige Feiertage der Länder); die Verordnungen und Ansprüche nach § 428 und § 430 Abs 4 sind nicht modelliert. Vollziehung: Landesregierung (§ 429 Z 2).
* Vor dem 1. Jänner 2020 lag die Gesetzgebung nach Art 12 Abs 1 Z 6 B-VG alter Fassung beim Bund nur in den Grundsätzen; OGH
  RS0133121 (siehe unten) bezieht sich auf Art 12 Abs 1 Z 6 B-VG (in der damaligen Fassung).

Was bleibt, sind an den Rändern die „sonstigen Feiertage“ der Ausführungsgesetze zum LAG 1984 nach § 163 Abs 8 (modelliert in `LAG.Ruhezeit`), die Fortgeltung bisheriger Verordnungen
(§ 430 Abs 4) und die Vollziehung durch die Landesregierung (nicht modelliert, siehe „Nicht modelliert“).

## Zitate

* **§ 153 Abs 2 LAG:** „Die wöchentliche Normalarbeitszeit darf 40 Stunden nicht überschreiten, soweit im Folgenden nicht anderes
  bestimmt wird.“
* **§ 153 Abs 3 LAG:** „Die tägliche Normalarbeitszeit darf neun Stunden nicht überschreiten. Der Kollektivvertrag kann eine tägliche
  Normalarbeitszeit von bis zu zehn Stunden zulassen. Darüber hinaus gehende Verlängerungsmöglichkeiten bleiben unberührt.“
* **§ 153 Abs 4 LAG** (Auszug): „Die tägliche Normalarbeitszeit darf bei einem Einarbeitungszeitraum von bis zu 13 Wochen zehn
  Stunden nicht überschreiten.“
* **§ 153 Abs 5 LAG** (Auszug): „Die Betriebsvereinbarung kann eine tägliche Normalarbeitszeit von bis zu zehn Stunden zulassen, wenn
  die gesamte Wochenarbeitszeit regelmäßig auf vier Tage verteilt wird.“
* **§ 153 Abs 6 LAG:** „Wenn in die Arbeitszeit regelmäßig und in erheblichem Umfang Arbeitsbereitschaft fällt, kann durch
  Kollektivvertrag eine wöchentliche Normalarbeitszeit von bis zu 60 Stunden und eine tägliche Normalarbeitszeit von bis zu zwölf
  Stunden zugelassen werden. § 159 ist nicht anzuwenden.“
* **§ 155 Abs 1 LAG:** „Während der Arbeitsspitzen darf die wöchentliche Normalarbeitszeit um drei Stunden verlängert werden. Sie ist in
  der arbeitsschwachen Zeit so zu verkürzen, dass die im § 153 Abs. 2 festgelegte wöchentliche Normalarbeitszeit im Jahresdurchschnitt
  nicht überschritten wird.“
* **§ 159 Abs 1 LAG:** „Überstundenarbeit liegt vor, wenn 1. die Grenzen der nach den §§ 153 bis 158 zulässigen wöchentlichen
  Normalarbeitszeit oder 2. die tägliche Normalarbeitszeit überschritten wird, die sich aus der Verteilung dieser wöchentlichen
  Normalarbeitszeit gemäß den §§ 153 bis 158 ergibt.“
* **§ 160 Abs 1 LAG:** „Die Tagesarbeitszeit darf einschließlich Überstunden elf Stunden, während der Arbeitsspitzen sowie bei
  Gleitzeitvereinbarungen nach § 156 Abs. 4 zweiter Satz zwölf Stunden nicht überschreiten.“
* **§ 160 Abs 2 LAG:** „Die Wochenarbeitszeit darf einschließlich Überstunden 52 Stunden, während der Arbeitsspitzen sowie bei
  Gleitzeitvereinbarungen nach § 156 Abs. 4 zweiter Satz 60 Stunden nicht überschreiten.“
* **§ 160 Abs 3 LAG:** „Die Wochenarbeitszeit darf einschließlich Überstunden in einem Zeitraum von vier Monaten im Durchschnitt 48
  Stunden nicht überschreiten.“
* **§ 160 Abs 4 LAG** (Auszug): „Abweichend von Abs. 1 bis 3 darf bei Verlängerung der Arbeitszeit bei Arbeitsbereitschaft gemäß § 153
  Abs. 6 die Tagesarbeitszeit zwölf Stunden und die Wochenarbeitszeit 60 Stunden […] nicht überschreiten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "LAG" --gericht Justiz --text` (20 Treffer, alle zum LAG 1984 oder zu den früheren Landarbeitsordnungen; zum
LAG 2021 selbst gibt es im RIS am 9. 12. 2026 unter `LAG 2021 §…` keinen Treffer).
* **OGH RS0133121** (`ECLI:AT:OGH0002:2020:RS0133121`, 9ObA115/19f): »Die Arbeitszeit- und Überstundenregelungen des LAG 1984 bzw der
  LAO 2000 für das Land Tirol sind unter den Kompetenztatbestand des „Angestelltenschutzes“ nach Art 12 Abs 1 Z 6 B-VG
  subsumierbar.« Das betrifft die Fassung vor der B-VG-Novelle BGBl I 2019/14 (1. 1. 2020); es erklärt, warum diese Regeln früher
  Ausführungsgesetzen überlassen waren, und sagt nichts über die Auslegung der §§ 153 ff LAG 2021.
Abgefragt beim VwGH: `ris.py judikatur "LAG 2021" --gericht Vwgh` (7 Treffer am 9. 12. 2026): alle betreffen den Geltungsbereich (§ 4 Abs 1, einmal auch
§ 276 LAG 2021) im Zusammenhang mit der Sozialversicherung nach dem BSVG, keiner die Arbeitszeit; nicht modelliert.

## Befunde

* **Gleiche Grenzen wie im AZG, aber eigene Ausnahmen (`grenzen_regel`, `grenzen_kollektivvertrag`):** Die Normalarbeitszeit beträgt
  wie im AZG 40 Wochenstunden, täglich aber grundsätzlich neun (AZG: acht, mit anderer Verteilung zehn).
* **Überstunden sind das Größere aus Wochen- und Tagesüberschreitung (`ueberstunden_ist_maximum`, `keine_ueberstunden_in_den_grenzen`):**
  Wer täglich höchstens die Tagesgrenze und wöchentlich höchstens die Wochengrenze arbeitet, leistet keine Überstunden.
* **Arbeitsbereitschaft nach § 153 Abs 6 (`arbeitsbereitschaft_keine_ueberstunden`):** Der Wortlaut „§ 159 ist nicht anzuwenden“
  nimmt diese Arbeitszeit aus der Überstundenarbeit heraus; sie bleibt an die Höchstgrenzen des § 160 Abs 4 gebunden
  (`hoechstgrenzen_grenzen`).
* **Höchstgrenzen (`hoechstgrenzen_grenzen`):** 11 Stunden täglich und 52 wöchentlich; in Arbeitsspitzen und bei Arbeitsbereitschaft
  12 und 60. Der Vierteljahresdurchschnitt von 48 Stunden fällt an der Grenze von 48 Stunden je Woche (`durchschnitt48_grenze`).

## Annahmen

1. Stunden sind ganze Stunden; eine Woche ist die Liste der Tagesstunden von Montag bis Sonntag (§ 153 Abs 1: Wochenarbeitszeit ist
   die Arbeitszeit von Montag bis Sonntag). Die Tagesarbeitszeit des § 153 Abs 1 (24 Stunden ab Arbeitsbeginn) wird als der Kalendertag
   gelesen, auf den die Stunden gebucht sind (**Lesart**, wie im Modul `AZG.Arbeitszeit`).
2. Die Überstunden einer Woche sind das **Maximum** aus Wochen- und Tagesüberschreitung, nicht ihre Summe (**Lesart** wie in
   `AZG.Arbeitszeit`; § 159 Abs 1 sagt nicht, wie die beiden Tatbestände zusammentreffen; Rechtsprechung dazu im RIS nicht
   gefunden).
3. Die Voraussetzungen der Grundlagen der Verlängerung (Kollektivvertrag, Betriebsvereinbarung oder schriftliche Vereinbarung,
   „regelmäßig und in erheblichem Umfang Arbeitsbereitschaft“, Einarbeitungszeitraum) prüft das Modell nicht; sie gehen als gewählte
   `Grundlage` ein.

## Nicht modelliert

* `@nicht-modelliert 20011524/p153/abs3/satz3: Vorbehalt weiterer Verlängerungsmöglichkeiten ohne eigenen Tatbestand.`
* `@nicht-modelliert 20011524/p153/abs4/satz1: Die Voraussetzungen des Einarbeitens (Ausfalltage, höchstens 13 Wochen) werden nicht geprüft.`
* `@nicht-modelliert 20011524/p153/abs4/satz2: Verlängerung des Einarbeitungszeitraums durch Kollektivvertrag.`
* `@nicht-modelliert 20011524/p153/abs5/satz2: Schriftliche Vereinbarung der Viertagewoche ohne Betriebsrat.`

* Durchrechnung, Gleitzeit, Nebenarbeiten, Schichtarbeit, Überstundenpflicht und die Absätze 4 bis 6 des § 160 stehen in
  `LAG.ArbeitszeitModelle`, die Arbeitszeitaufzeichnungen (§ 168) in `LAG.FreizeitUndAufzeichnungen`, die Arbeitszeit der
  Jugendlichen (§ 182) in `LAG.JugendArbeitszeit`. Nicht modelliert ist die Mehrarbeit bei Teilzeit (§ 30).
* Landesrecht: Ausführungsgesetze gibt es nicht (siehe oben). Die „sonstigen Feiertage“ der Länder (§ 163 Abs 8) sind in `LAG.Ruhezeit` modelliert; die Vollziehung
  durch die Landesregierung (§ 429 Z 2) und die fortgeltenden Verordnungen (§ 430 Abs 4) sind nicht modelliert.
* Der Vierteljahreszeitraum „vier Monate“ des § 160 Abs 3 ist nicht kalendarisch gerechnet: der Aufrufer liefert die Wochen des Zeitraums.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 153, 155, 159, 160 LAG (Normalarbeitszeit, Überstunden, Höchstgrenzen), Rechtsnatur des LAG (Art 11 und 12 B-VG, § 430 LAG, OGH RS0133121) | `grenzen_regel`, `ueberstunden_ist_maximum`, `keine_ueberstunden_in_den_grenzen`, `hoechstgrenzen_grenzen`, `regel_verstoss_hat_ursache`

namespace AustrianLawLean.LAG.Arbeitszeit

/-- Eine Arbeitswoche: Arbeitsstunden je Tag, Montag bis Sonntag (§ 153 Abs 1 LAG).
    @key 20011524/p153/abs1 -/
abbrev Woche := List Nat

/-- Summe einer Liste natürlicher Zahlen (Stunden einer Woche oder Wochenstunden mehrerer Wochen). -/
def stundenSumme : List Nat → Nat
  | [] => 0
  | x :: xs => x + stundenSumme xs

/-- Auf welcher Grundlage die Normalarbeitszeit verteilt ist: die Regel des § 153 Abs 2 und 3 Satz 1, der Kollektivvertrag
    nach Abs 3 Satz 2, der Einarbeitungszeitraum nach Abs 4, die Viertagewoche nach Abs 5 oder die Arbeitsbereitschaft nach Abs 6. -/
inductive Grundlage where
  | regel
  | kollektivvertragZehn
  | einarbeitung
  | viertagewoche
  | arbeitsbereitschaft
  deriving DecidableEq, Repr

/-- § 153 Abs 3 bis 6: höchste tägliche Normalarbeitszeit je Grundlage: neun Stunden (Satz 1), sonst zehn (Abs 3 Satz 2, Abs 4,
    Abs 5) oder zwölf bei Arbeitsbereitschaft (Abs 6).
    @key 20011524/p153/abs3/satz1, 20011524/p153/abs3/satz2, 20011524/p153/abs4/satz3, 20011524/p153/abs5/satz1, 20011524/p153/abs6/satz1 -/
def tagesGrenze : Grundlage → Nat
  | .regel => 9
  | .kollektivvertragZehn => 10
  | .einarbeitung => 10
  | .viertagewoche => 10
  | .arbeitsbereitschaft => 12

/-- § 153 Abs 2 und 6: höchste wöchentliche Normalarbeitszeit: 40 Stunden, bei Arbeitsbereitschaft bis zu 60.
    @key 20011524/p153/abs2 -/
def wochenGrenze : Grundlage → Nat
  | .arbeitsbereitschaft => 60
  | _ => 40

/-- § 153 Abs 2 bis 6 LAG: Ist die vereinbarte Normalarbeitszeit (`tn` Stunden täglich, `wn` Stunden wöchentlich) auf dieser
    `Grundlage` zulässig? Die Voraussetzungen der Grundlage selbst (Kollektivvertrag, Betriebsvereinbarung, Arbeitsbereitschaft)
    sind nicht geprüft. -/
def normalarbeitszeitZulaessig (g : Grundlage) (tn wn : Nat) : Bool :=
  decide (tn ≤ tagesGrenze g) && decide (wn ≤ wochenGrenze g)

/-- Beispiele: die Regel (neun Stunden, 40 Stunden), der Kollektivvertrag (zehn Stunden) und die Arbeitsbereitschaft (zwölf Stunden,
    60 Stunden). -/
example : normalarbeitszeitZulaessig .regel 9 40 = true ∧ normalarbeitszeitZulaessig .kollektivvertragZehn 10 40 = true ∧
    normalarbeitszeitZulaessig .arbeitsbereitschaft 12 60 = true := by decide

/-- Befund (§ 153 Abs 2 und 3, beidseitig): Auf der Regel ist neun Stunden täglich und 40 wöchentlich der letzte zulässige Wert,
    zehn Stunden täglich oder 41 wöchentlich sind es nicht mehr. -/
theorem grenzen_regel :
    normalarbeitszeitZulaessig .regel 9 40 = true ∧ normalarbeitszeitZulaessig .regel 10 40 = false ∧
    normalarbeitszeitZulaessig .regel 9 41 = false := by decide

/-- Befund (§ 153 Abs 3 Satz 2, Abs 4, Abs 5, beidseitig): Auf diesen Grundlagen sind zehn Stunden täglich zulässig, elf nicht; die
    Wochengrenze bleibt 40 (41 ist nicht mehr zulässig). -/
theorem grenzen_kollektivvertrag :
    normalarbeitszeitZulaessig .kollektivvertragZehn 10 40 = true ∧ normalarbeitszeitZulaessig .kollektivvertragZehn 11 40 = false ∧
    normalarbeitszeitZulaessig .kollektivvertragZehn 10 41 = false ∧
    normalarbeitszeitZulaessig .einarbeitung 10 40 = true ∧ normalarbeitszeitZulaessig .einarbeitung 11 40 = false ∧
    normalarbeitszeitZulaessig .viertagewoche 10 40 = true ∧ normalarbeitszeitZulaessig .viertagewoche 11 40 = false := by decide

/-- Befund (§ 153 Abs 6, beidseitig): Bei Arbeitsbereitschaft sind zwölf Stunden täglich und 60 wöchentlich zulässig, 13 und 61 nicht. -/
theorem grenzen_arbeitsbereitschaft :
    normalarbeitszeitZulaessig .arbeitsbereitschaft 12 60 = true ∧ normalarbeitszeitZulaessig .arbeitsbereitschaft 13 60 = false ∧
    normalarbeitszeitZulaessig .arbeitsbereitschaft 12 61 = false := by decide

/-- Stunden über der täglichen Normalarbeitszeit `tn`, über die Woche summiert (§ 159 Abs 1 Z 2). -/
def tagesUeberstunden (tn : Nat) : Woche → Nat
  | [] => 0
  | h :: t => (h - tn) + tagesUeberstunden tn t

/-- § 159 Abs 1 LAG: Überstunden einer Woche bei täglicher Normalarbeitszeit `tn` und wöchentlicher `wn`: das Größere aus den Stunden
    über der Tagesnormalarbeitszeit (Z 2) und den Stunden über der Wochengrenze (Z 1), damit keine Stunde doppelt zählt (Lesart,
    Annahme 2). Bei Arbeitsbereitschaft nach § 153 Abs 6 gibt es keine Überstunden: „§ 159 ist nicht anzuwenden“.
    @key 20011524/p153/abs6/satz2, 20011524/p159/abs1/satz1, 20011524/p159/abs1/z1, 20011524/p159/abs1/z2 -/
def ueberstunden (g : Grundlage) (tn wn : Nat) (w : Woche) : Nat :=
  match g with
  | .arbeitsbereitschaft => 0
  | _ => max (tagesUeberstunden tn w) (stundenSumme w - wn)

/-- Beispiele: 45 Stunden (fünf Tage zu neun) bei neun und 40 Stunden: fünf Überstunden (wöchentlich); bei acht Stunden Tagesgrenze
    ebenfalls fünf (täglich, fünf Tage mit je einer Stunde darüber); mit Tagen zu 10, 9, 9, 9, 8 gibt es einen Tag mit einer Stunde über
    neun und fünf Stunden über 40, also fünf (das Maximum, nicht sechs). -/
example : ueberstunden .regel 9 40 [9, 9, 9, 9, 9, 0, 0] = 5 ∧ ueberstunden .regel 8 40 [9, 9, 9, 9, 9, 0, 0] = 5 ∧
    ueberstunden .regel 9 40 [10, 9, 9, 9, 8, 0, 0] = 5 := by decide

/-- Befund (§ 159 Abs 1): Überstunden sind das Größere aus Tages- und Wochenüberschreitung (Definitionsgleichung, kein eigener Befund). -/
theorem ueberstunden_ist_maximum (g : Grundlage) (tn wn : Nat) (w : Woche) (h : g ≠ .arbeitsbereitschaft) :
    ueberstunden g tn wn w = max (tagesUeberstunden tn w) (stundenSumme w - wn) := by
  cases g <;> simp_all [ueberstunden]

/-- Hilfssatz: Tagesüberstunden sind höchstens die gearbeiteten Stunden. -/
theorem tagesUeberstunden_le_summe (tn : Nat) (w : Woche) : tagesUeberstunden tn w ≤ stundenSumme w := by
  induction w with
  | nil => simp [tagesUeberstunden, stundenSumme]
  | cons h t ih => simp only [tagesUeberstunden, stundenSumme]; omega

/-- Befund (§ 159 Abs 1): Es gibt nie mehr Überstunden als gearbeitete Stunden. -/
theorem ueberstunden_hoechstens_arbeitszeit (g : Grundlage) (tn wn : Nat) (w : Woche) :
    ueberstunden g tn wn w ≤ stundenSumme w := by
  have := tagesUeberstunden_le_summe tn w
  cases g <;> simp [ueberstunden] <;> omega

/-- Befund (§ 159 Abs 1): Wer jeden Tag höchstens `tn` und in der Woche höchstens `wn` Stunden arbeitet, leistet keine Überstunden. -/
theorem keine_ueberstunden_in_den_grenzen (g : Grundlage) (tn wn : Nat) (w : Woche) (hw : stundenSumme w ≤ wn)
    (ht : ∀ h ∈ w, h ≤ tn) : ueberstunden g tn wn w = 0 := by
  have h0 : tagesUeberstunden tn w = 0 := by
    induction w with
    | nil => simp [tagesUeberstunden]
    | cons h t ih =>
      have h1 : h - tn = 0 := by have := ht h (List.mem_cons_self ..); omega
      have h2 := ih (by simp only [stundenSumme] at hw; omega) (fun x hx => ht x (List.mem_cons_of_mem _ hx))
      simp only [tagesUeberstunden, h1, h2]
  cases g <;> simp [ueberstunden, h0] <;> omega

/-- Befund (§ 153 Abs 6 Satz 2): Bei Arbeitsbereitschaft nach Kollektivvertrag gibt es nach dem Wortlaut („§ 159 ist nicht
    anzuwenden“) keine Überstunden, auch nicht mit 60 Stunden in der Woche (Lesart des Wortlauts: kein Überstundenbegriff statt nur keine Überstunden nach den Grenzen des § 159; Definitionsgleichung, kein eigener
    Befund). Die Höchstgrenzen des § 160 gelten weiter (`hoechstgrenzenVerstoesse`). -/
theorem arbeitsbereitschaft_keine_ueberstunden (tn wn : Nat) (w : Woche) :
    ueberstunden .arbeitsbereitschaft tn wn w = 0 := rfl

/-! ## Arbeitsspitzen und Höchstgrenzen (§§ 155, 160 LAG) -/

/-- § 155 Abs 1 Satz 1: In Arbeitsspitzen darf die wöchentliche Normalarbeitszeit um drei Stunden, also auf 43 Stunden, verlängert
    werden.
    @key 20011524/p155/abs1/satz1 -/
def spitzeWochenNormalarbeitszeitZulaessig (wn : Nat) : Bool := decide (wn ≤ 43)

/-- § 155 Abs 1 Satz 2: Im Jahresdurchschnitt darf die wöchentliche Normalarbeitszeit von 40 Stunden nicht überschritten werden;
    `wochen` sind die wöchentlichen Normalarbeitszeiten des Jahres.
    @key 20011524/p155/abs1/satz2 -/
def jahresdurchschnittEingehalten (wochen : List Nat) : Bool := decide (stundenSumme wochen ≤ 40 * wochen.length)

/-- Befund (§ 155 Abs 1, beidseitig): 43 Stunden sind in der Arbeitsspitze zulässig, 44 nicht; im Jahresdurchschnitt (ein Jahr gelesen als 52 Wochen, Lesart): 26 Wochen zu
    43 Stunden und 26 Wochen zu 37 Stunden halten ihn genau ein (2 080 Stunden, Durchschnitt 40); eine Stunde mehr in einer einzigen
    Woche (2 081 Stunden) hält ihn nicht mehr ein. -/
theorem arbeitsspitzen_grenzen :
    spitzeWochenNormalarbeitszeitZulaessig 43 = true ∧ spitzeWochenNormalarbeitszeitZulaessig 44 = false ∧
    jahresdurchschnittEingehalten (List.replicate 26 43 ++ List.replicate 26 37) = true ∧
    jahresdurchschnittEingehalten (List.replicate 26 43 ++ List.replicate 25 37 ++ [38]) = false := by decide

/-- Welche Höchstgrenze nach § 160 gilt: die Regel (11 und 52 Stunden), die Arbeitsspitze oder Gleitzeit nach § 156 Abs 4 Satz 2
    (12 und 60, Abs 1 und 2) oder die Arbeitsbereitschaft nach § 153 Abs 6 (12 und 60, Abs 4). -/
inductive Hoechstgrenze where
  | regel
  | spitzeOderGleitzeit
  | arbeitsbereitschaft
  deriving DecidableEq, Repr

/-- § 160 Abs 1 und 4: höchste Tagesarbeitszeit einschließlich Überstunden.
    @key 20011524/p160/abs1 -/
def tagesHoechst : Hoechstgrenze → Nat
  | .regel => 11
  | _ => 12

/-- § 160 Abs 2 und 4: höchste Wochenarbeitszeit einschließlich Überstunden.
    @key 20011524/p160/abs2 -/
def wochenHoechst : Hoechstgrenze → Nat
  | .regel => 52
  | _ => 60

/-- Welche Höchstgrenze verletzt ist. -/
inductive Verstoss where
  | tag
  | woche
  deriving DecidableEq, Repr

/-- § 160 Abs 1 und 2 LAG: die verletzten Höchstgrenzen einer Woche (jeder Tag und die Woche einschließlich Überstunden). -/
def hoechstgrenzenVerstoesse (h : Hoechstgrenze) (w : Woche) : List Verstoss :=
  (if w.any (fun x => decide (tagesHoechst h < x)) then [Verstoss.tag] else []) ++
  (if wochenHoechst h < stundenSumme w then [Verstoss.woche] else [])

/-- § 160 Abs 3 LAG: Die Wochenarbeitszeit darf einschließlich Überstunden in einem Zeitraum von vier Monaten im Durchschnitt 48
    Stunden nicht überschreiten; `wochen` sind die Wochenarbeitszeiten des Zeitraums.
    @key 20011524/p160/abs3 -/
def durchschnitt48Eingehalten (wochen : List Nat) : Bool := decide (stundenSumme wochen ≤ 48 * wochen.length)

/-- Befund (§ 160 Abs 1 und 2, beidseitig): 11 Stunden täglich und 52 wöchentlich sind der letzte zulässige Wert, 12 und 53 sind es nicht
    mehr; in der Arbeitsspitze und bei Arbeitsbereitschaft sind es 12 und 60, ein Tag zu 13 Stunden verletzt beide Fälle. -/
theorem hoechstgrenzen_grenzen :
    hoechstgrenzenVerstoesse .regel [11, 11, 10, 10, 10, 0, 0] = [] ∧
    hoechstgrenzenVerstoesse .regel [12, 8, 8, 8, 8, 0, 0] = [Verstoss.tag] ∧
    hoechstgrenzenVerstoesse .regel [10, 10, 10, 10, 10, 3, 0] = [Verstoss.woche] ∧
    hoechstgrenzenVerstoesse .regel [10, 10, 10, 10, 10, 2, 0] = [] ∧
    hoechstgrenzenVerstoesse .spitzeOderGleitzeit [12, 12, 12, 12, 12, 0, 0] = [] ∧
    hoechstgrenzenVerstoesse .spitzeOderGleitzeit [13, 12, 12, 12, 12, 0, 0] = [Verstoss.tag, Verstoss.woche] ∧
    hoechstgrenzenVerstoesse .arbeitsbereitschaft [12, 12, 12, 12, 12, 0, 0] = [] ∧
    hoechstgrenzenVerstoesse .arbeitsbereitschaft [12, 12, 12, 12, 12, 1, 0] = [Verstoss.woche] := by decide

/-- Befund (§ 160 Abs 3, beidseitig): Im Viermonatszeitraum sind 48 Stunden je Woche im Durchschnitt zulässig, eine Stunde mehr in
    einer einzigen Woche nicht mehr; Wochen zu 52 und zu 44 Stunden gleichen sich aus. -/
theorem durchschnitt48_grenze :
    durchschnitt48Eingehalten (List.replicate 17 48) = true ∧
    durchschnitt48Eingehalten (List.replicate 16 48 ++ [49]) = false ∧
    durchschnitt48Eingehalten (List.replicate 8 52 ++ List.replicate 9 44) = true := by decide

/-- Befund (§ 160 Abs 1 und 2): Jeder gemeldete Verstoß gegen die Regelgrenze hat seine Ursache: ein Tag über elf Stunden (`tag`)
    oder eine Woche über 52 Stunden (`woche`); das Modell meldet nichts, was nicht überschritten ist. -/
theorem regel_verstoss_hat_ursache (w : Woche) (v : Verstoss) (h : v ∈ hoechstgrenzenVerstoesse .regel w) :
    (v = Verstoss.tag ∧ ∃ x ∈ w, 11 < x) ∨ (v = Verstoss.woche ∧ 52 < stundenSumme w) := by
  unfold hoechstgrenzenVerstoesse at h
  simp only [tagesHoechst, wochenHoechst, List.mem_append] at h
  rcases h with h | h
  · simp at h
    obtain ⟨⟨x, hx, hx2⟩, rfl⟩ := h
    exact Or.inl ⟨rfl, x, hx, of_decide_eq_true hx2⟩
  · by_cases hs : 52 < stundenSumme w
    · simp [hs] at h
      subst h
      exact Or.inr ⟨rfl, hs⟩
    · simp [hs] at h

end AustrianLawLean.LAG.Arbeitszeit
