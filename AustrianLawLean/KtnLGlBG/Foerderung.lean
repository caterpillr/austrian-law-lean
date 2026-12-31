import AustrianLawLean.KtnLGlBG.Entschaedigung

/-!
# Kärntner Landes-Gleichbehandlungsgesetz 2022: Gleichstellungsprogramm, Vorrang in Gemeinden und bei der Ausbildung (§§ 40 bis 42)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Fassung vom 29. Dezember 2026 (Gesetzesnummer 20000387). Quellen (RIS, Landesnormen, CC BY 4.0): § 40
(`LKT40015913`), § 41 (`LKT40019514`, seit 1. 5. 2024; vorher `LKT40015914`), § 42 (`LKT40019516`, seit 1. 5. 2024; vorher
`LKT40015915`), § 79 (`LKT40015952`).

## Geltungsbeginn

Das Gesetz gilt seit 1. 1. 2022. Nach § 79 Abs 15 ist § 41 nicht auf Aufnahmen in eine Gemeinde oder einen Gemeindeverband
anzuwenden, für die bei Inkrafttreten bereits eine Ausschreibung erfolgt ist (dann gilt § 26 K-LGBG, nicht modelliert). Am
1. 5. 2024 wurde § 41 neu gefasst: Verglichen mit der Fassung davor (LKT40015914) sind die Namen der Modellfunktionen in
Abs 3 geändert, die Gehaltsklassen der Bereiche und die Vorrangregeln gleich; die Namen sind nicht modelliert. Die Funktion zu
§ 42 gibt für Entscheidungen vor dem 1. 5. 2024 `none`; die Fassung davor weicht in Abs 2 ab und ist nicht modelliert.

## Anwendungsbereich (Annahme)

Nach § 6 Abs 1 und 3 zählen Landarbeiterinnen und Landeslehrpersonen weder zu den Dienstverhältnissen noch zu den
Dienstnehmerinnen dieses Gesetzes (§ 2 Abs 2 und 3 schließen für sie außerdem das Diskriminierungsverbot mit Ausnahmen aus). Das
Modell wendet die §§ 40 bis 42 deshalb nicht auf sie an (**Lesart**).

## Befunde

* **Genau die Hälfte ist nicht unterrepräsentiert.** „weniger als 50 vH“ (§ 41 Abs 1 und 2, § 42 Abs 2): Bei 10 von 20
  Beschäftigten eines Geschlechts gibt es keinen Vorrang.
* **Der Vorrang gilt für Frauen und Männer**, anders als im Burgenland (§ 18 Bgld. GADG: Frauen).
* **Die Gehaltsklasse teilt den Bereich.** Der Anteil wird je Bereich gezählt, also je Ziffer (die mehrere Modellfunktionen
  zusammenfasst) und in den meisten Gruppen je Gehaltsklassenband (§ 41 Abs 3): technisch bis 5, 6 bis 8, ab 9; pädagogisch und pflegerisch bis 7, ab 8; Verwaltung bis 5, 6 bis 9,
  ab 10; Aufsicht und Bestattung ohne Teilung.

* **Verweis auf einen Absatz, den es nicht gibt.** § 42 Abs 1 gilt „unbeschadet des § 8 Abs. 4“; § 8 der geltenden Fassung hat
  keine Absätze, sondern sieben Ziffern, deren vierte die Aus- und Weiterbildung nennt (Lesart: gemeint ist wohl § 8 Z 4). So steht es schon im Landesgesetzblatt
  (LGBl. Nr. 70/2021); siehe `site/fehler`.

## Rechtsprechung

Zu §§ 40 bis 42 ist keine Entscheidung gefunden. Abfragen am 31. 12. 2026 (Rechtssätze und Texte): VwGH, Suchworte
‚Förderungsgebot Kärnten Landes-Gleichbehandlungsgesetz bevorzugt aufzunehmen‘, und Justiz, Suchworte
‚Frauenförderungsgebot Gemeinde Burgenland Kärnten bevorzugt‘, je keine Treffer. Entscheidungen zu den Förderungsgeboten
anderer Gesetze sind hier nicht ausgewertet. Die Funktionen sagen, was die Gemeinde zu beachten hat, nicht, dass eine Person
Anspruch auf die Stelle hat.

## Nicht modelliert

* § 40 Abs 1, 3 bis 5: Inhalt, Anhörung und Veröffentlichung des Gleichstellungsprogramms.
* Die Gemeinde-Einstellung nach § 41 Abs 4: welche Bediensteten nach Maßgabe des Stellenplanes mitzählen (Zahlen sind Eingaben).
* Ob die Funktionen nach § 41 Abs 2 gesondert nach Gehaltsklasse gezählt werden: Die Anteile sind Eingaben.
* Die §§ 43 bis 44 (Gremien: anzustreben und Bedacht zu nehmen) und § 41 Abs 3 im Wortlaut der Modellfunktionen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 40 bis 42 Kärntner Landes-Gleichbehandlungsgesetz 2022 (Gleichstellungsprogramm, Vorrang in Gemeinden und bei der Ausbildung) | `haelfte_nicht_unterrepraesentiert`, `vorrangKtn_nie_ohne_unterrepraesentation`

set_option autoImplicit false

namespace AustrianLawLean.KtnLGlBG

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- § 41 Abs 3: die sechs Gruppen von Modellfunktionen. -/
inductive Modellgruppe where
  | aufsicht
  | bestattung
  | technisch
  | paedagogisch
  | pflegerisch
  | verwaltung
  deriving DecidableEq, Repr

/-- § 41 Abs 3: Nummer des Gehaltsklassenbandes einer Gruppe, gezählt ab 1 (Aufsicht und Bestattung haben nur eines). Zwei
Bedienstete gehören zum selben Bereich, wenn Gruppe und Band gleich sind. Gehaltsklassen beginnen bei 1; `0` ergibt `none`.
@key 20000387/p41@LKT40019514/abs3 -/
def bereichsband : Modellgruppe → Nat → Option Nat
  | _, 0 => none
  | .aufsicht, _ => some 1
  | .bestattung, _ => some 1
  | .technisch, k => some (if k ≤ 5 then 1 else if k ≤ 8 then 2 else 3)
  | .paedagogisch, k => some (if k ≤ 7 then 1 else 2)
  | .pflegerisch, k => some (if k ≤ 7 then 1 else 2)
  | .verwaltung, k => some (if k ≤ 5 then 1 else if k ≤ 9 then 2 else 3)

example : bereichsband .technisch 5 = some 1 ∧ bereichsband .technisch 6 = some 2 ∧ bereichsband .technisch 8 = some 2 ∧
    bereichsband .technisch 9 = some 3 := by decide
example : bereichsband .paedagogisch 7 = some 1 ∧ bereichsband .paedagogisch 8 = some 2 ∧ bereichsband .pflegerisch 7 = some 1 ∧
    bereichsband .pflegerisch 8 = some 2 := by decide
example : bereichsband .verwaltung 5 = some 1 ∧ bereichsband .verwaltung 6 = some 2 ∧ bereichsband .verwaltung 9 = some 2 ∧
    bereichsband .verwaltung 10 = some 3 := by decide
example : bereichsband .aufsicht 1 = some 1 ∧ bereichsband .bestattung 12 = some 1 ∧ bereichsband .verwaltung 0 = none := by decide

/-- § 41 Abs 1 und 2 und § 42 Abs 2: Ein Geschlecht ist unterrepräsentiert, wenn sein Anteil weniger als 50 vH beträgt. `eigene`
ist die Zahl der Beschäftigten (oder Funktionen) des Geschlechts, `gesamt` die Gesamtzahl; unmögliche Eingaben ergeben `none`.
@key 20000387/p42@LKT40019516/abs2 -/
def unterrepraesentiertKtn (eigene gesamt : Nat) : Option Bool :=
  if gesamt = 0 || gesamt < eigene then none else some (decide (2 * eigene < gesamt))

example : unterrepraesentiertKtn 9 20 = some true := by decide
example : unterrepraesentiertKtn 10 20 = some false := by decide
example : unterrepraesentiertKtn 0 1 = some true := by decide
example : unterrepraesentiertKtn 21 20 = none ∧ unterrepraesentiertKtn 0 0 = none := by decide

/-- **Satz:** Bei genau der Hälfte ist das Geschlecht für keine Größe des Bereichs unterrepräsentiert. -/
theorem haelfte_nicht_unterrepraesentiert (n : Nat) (h : 0 < n) : unterrepraesentiertKtn n (2 * n) = some false := by
  unfold unterrepraesentiertKtn
  have h1 : (decide (2 * n = 0) || decide (2 * n < n)) = false := by
    simp only [Bool.or_eq_false_iff, decide_eq_false_iff_not]
    omega
  rw [h1]
  simp

example : unterrepraesentiertKtn 7 14 = some false := haelfte_nicht_unterrepraesentiert 7 (by decide)

/-- Der Sachverhalt einer Aufnahme oder Bestellung in einer Gemeinde. -/
structure AuswahlKtn where
  /-- Beschäftigte (Abs 1) oder Funktionen (Abs 2) des Geschlechts der Bewerberin oder des Bewerbers im Bereich. -/
  eigene : Nat
  /-- Gesamtzahl im Bereich. -/
  gesamt : Nat
  /-- Gleich geeignet wie die bestgeeignete Mitbewerberin oder der bestgeeignete Mitbewerber des anderen Geschlechts? -/
  gleichGeeignet : Wertung
  /-- Überwiegen in der Person dieser Mitbewerberin oder dieses Mitbewerbers liegende Gründe? -/
  gruendeUeberwiegen : Wertung
  /-- Haben die Gründe eine unmittelbar oder mittelbar diskriminierende Wirkung (Abs 5)? -/
  gruendeDiskriminierend : Wertung

/-- § 41 Abs 1, 2 und 5: Ist die Person vorrangig aufzunehmen oder zu bestellen? `none` bei unmöglichen Zahlen und wenn die
Ausschreibung vor dem 1. 1. 2022 erfolgt ist: Für Aufnahmen gilt § 41 dann nach § 79 Abs 15 nicht; Bestellungen nach Abs 2
nennt Abs 15 nicht, sie sind für diesen Fall nicht modelliert.
@key 20000387/p41@LKT40019514/abs1
@key 20000387/p41@LKT40019514/abs2
@key 20000387/p41@LKT40019514/abs5
@key 20000387/p79/abs15 -/
def vorrangKtn (ausschreibung : Datum) (a : AuswahlKtn) : Option Wertung :=
  if Datum.lt ausschreibung geltungsbeginn then none
  else match unterrepraesentiertKtn a.eigene a.gesamt with
    | none => none
    | some u => some ((Wertung.ofBool u).und
        (a.gleichGeeignet.und (a.gruendeUeberwiegen.und a.gruendeDiskriminierend.nicht).nicht))

/-- Muster: 4 von 10, gleich geeignet, keine Gegengründe. -/
def musterAuswahlKtn : AuswahlKtn := ⟨4, 10, .ja, .nein, .nein⟩

example : vorrangKtn ⟨2022, 1, 1⟩ musterAuswahlKtn = some .ja := by decide +kernel
example : vorrangKtn ⟨2021, 12, 31⟩ musterAuswahlKtn = none := by decide +kernel
example : vorrangKtn ⟨2027, 1, 15⟩ { musterAuswahlKtn with eigene := 5 } = some .nein := by decide +kernel
example : vorrangKtn ⟨2027, 1, 15⟩ { musterAuswahlKtn with eigene := 11 } = none := by decide +kernel
example : vorrangKtn ⟨2027, 1, 15⟩ { musterAuswahlKtn with gleichGeeignet := .nein } = some .nein := by decide +kernel
example : vorrangKtn ⟨2027, 1, 15⟩ { musterAuswahlKtn with gruendeUeberwiegen := .ja } = some .nein := by decide +kernel
example : vorrangKtn ⟨2027, 1, 15⟩ { musterAuswahlKtn with gruendeUeberwiegen := .ja, gruendeDiskriminierend := .ja } = some .ja := by
  decide +kernel
example : vorrangKtn ⟨2027, 1, 15⟩ { musterAuswahlKtn with gruendeUeberwiegen := .offen } = some .offen := by decide +kernel

/-- **Satz:** Ohne Unterrepräsentation gibt es keinen Vorrang, wie gut die Person auch geeignet ist. -/
theorem vorrangKtn_nie_ohne_unterrepraesentation (t : Datum) (a : AuswahlKtn)
    (h : unterrepraesentiertKtn a.eigene a.gesamt = some false) : vorrangKtn t a ≠ some .ja := by
  unfold vorrangKtn
  split
  · simp
  · rw [h]
    simp [Wertung.und, Wertung.ofBool]

example : vorrangKtn ⟨2027, 1, 15⟩ ⟨10, 20, .ja, .nein, .nein⟩ ≠ some .ja :=
  vorrangKtn_nie_ohne_unterrepraesentation _ _ (by decide)

/-- Erster Tag der Fassung des § 42 seit dem 1. 5. 2024. -/
def ausbildungGeltungKtn : Datum := ⟨2024, 5, 1⟩

/-- § 42: Bevorzugte Zulassung zu Aus- und Weiterbildungsmaßnahmen, die zur Übernahme höherwertiger Verwendungen qualifizieren.
Gründe in der Person anderer nennt der Text nicht. Das Diskriminierungsverbot bei der Aus- und Weiterbildung bleibt unberührt
(Verweis „§ 8 Abs. 4“, siehe Kopf); die Funktion prüft es nicht.
@key 20000387/p42@LKT40019516/abs1 -/
def ausbildungVorrangKtn (entscheidung : Datum) (eigene gesamt : Nat) (qualifiziert : Wertung) : Option Wertung :=
  if Datum.lt entscheidung ausbildungGeltungKtn then none
  else (unterrepraesentiertKtn eigene gesamt).map fun u => (Wertung.ofBool u).und qualifiziert

example : ausbildungVorrangKtn ⟨2024, 5, 1⟩ 4 10 .ja = some .ja := by decide +kernel
example : ausbildungVorrangKtn ⟨2024, 4, 30⟩ 4 10 .ja = none := by decide +kernel
example : ausbildungVorrangKtn ⟨2027, 1, 15⟩ 5 10 .ja = some .nein := by decide +kernel
example : ausbildungVorrangKtn ⟨2027, 1, 15⟩ 4 10 .nein = some .nein := by decide +kernel
example : ausbildungVorrangKtn ⟨2027, 1, 15⟩ 4 10 .offen = some .offen := by decide +kernel
example : ausbildungVorrangKtn ⟨2027, 1, 15⟩ 4 0 .ja = none := by decide +kernel

/-- § 40 Abs 2: Zum 31. Jänner jedes zweiten Jahres ist die Beschäftigtenstruktur zu ermitteln. `erstesJahr` ist ein solches Jahr;
vor ihm und für Reihen vor 2022 sagt die Funktion nichts.
@key 20000387/p40@LKT40015913/abs2 -/
def programmjahrKtn (erstesJahr jahr : Nat) : Option Bool :=
  if erstesJahr < 2022 || jahr < erstesJahr then none else some ((jahr - erstesJahr) % 2 == 0)

example : programmjahrKtn 2022 2022 = some true ∧ programmjahrKtn 2022 2023 = some false ∧ programmjahrKtn 2022 2024 = some true ∧
    programmjahrKtn 2022 2021 = none ∧ programmjahrKtn 2021 2023 = none := by decide

/-!
@nicht-modelliert 20000387/p40@LKT40015913/abs1: Pflicht der Landesregierung, das Programm zu erstellen; ohne Frist.
@nicht-modelliert 20000387/p40@LKT40015913/abs3: Inhalt des Programms.
@nicht-modelliert 20000387/p40@LKT40015913/abs4: Veröffentlichung.
@nicht-modelliert 20000387/p40@LKT40015913/abs5: Sollbestimmung für Gemeinden.
@nicht-modelliert 20000387/p41@LKT40019514/abs4: Zählweise nach dem Stellenplan; die Zahlen sind Eingaben.
-/

end AustrianLawLean.KtnLGlBG
