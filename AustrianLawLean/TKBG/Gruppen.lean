/-!
# Tiroler Kinderbildungs- und Kinderbetreuungsgesetz: Gruppengröße (§ 10)

Wortlaut aus dem RIS, Fassung vom 14. Dezember 2026, Dokumentnummer des § 10: LTI40047727
(Gesetzesnummer 20000439), CC BY 4.0. Zitiert ist § 10 Abs 1 mit
gekürzten Stellen „[…]“:

„Die zulässige Zahl der Kinder beträgt, soweit in den Abs. 2 bis 5 nichts anderes bestimmt ist, a) in
Kinderkrippengruppen mindestens acht und höchstens zwölf, abweichend davon jedoch höchstens sechs, wenn
mindestens drei Kinder unter neun Monaten und höchstens zehn, wenn mindestens zwei Kinder unter
eineinhalb Jahren ohne den Einsatz von Stützstunden zu betreuen sind, b) in Kindergarten- und Hortgruppen
mindestens zehn und höchstens 20, c) in Integrationskinderkrippengruppen mindestens sechs und höchstens zehn,
darunter höchstens drei Kinder mit erhöhtem Förderbedarf oder Kinder, denen Leistungen nach dem Tiroler
Teilhabegesetz gewährt werden, d) in Integrationskindergarten- und Integrationshortgruppen mindestens acht und
höchstens 15, darunter höchstens drei Kinder mit erhöhtem Förderbedarf oder Kinder, denen Leistungen nach dem
Tiroler Teilhabegesetz gewährt werden. […]“

## Rechtsprechung

Abgefragt am 16.12.2026 (Reader, Suchworte ‚Kinderbildungs- und Kinderbetreuungsgesetz‘, LVwG und VwGH): kein Rechtssatz zu § 10 gefunden. Ein Straferkenntnis wegen überschrittener Kinderhöchstzahl (§ 48 Abs 1 lit b Z 1) war Gegenstand von LVwG Tirol, LVwG-2024/32/2621-3, 09.12.2024 (ECLI:AT:LVWGTI:2024:LVwG.2024.32.2621.3); das Gericht hob es auf, weil der Bestrafte nicht für den Erhalter nach außen vertretungsbefugt war (§ 9 Abs 1 VStG). Zur Auslegung von § 10 Abs 1 sagt die Entscheidung nichts.

## Lesart

Die Ausnahmen der lit a (Obergrenze 6 bzw. 10 für Kinderkrippengruppen) setzen nach dem Wortlaut nur die
**Obergrenze** außer Kraft; die Untergrenze „mindestens acht“ bleibt bestehen, weil der Wortlaut sie nicht
ausdrücklich ersetzt. Ist das richtig, ist eine Krippengruppe mit höchstens sechs Kindern nach dem Wortlaut des Abs 1 lit a (ohne die Genehmigung nach Abs 7) nie
zulässig (siehe `krippe_ausnahme_unter_untergrenze`). Ob der Gesetzgeber die Untergrenze mit senken wollte, sagt
der Wortlaut nicht; das Modell folgt dem Wortlaut und markiert die Lesart.

Auch der Bezug von „ohne den Einsatz von Stützstunden“ ist eine Lesart: Das Modell bezieht es nur auf die Ausnahme „höchstens zehn“ (zwei Kinder unter eineinhalb Jahren), nicht auf die Ausnahme „höchstens sechs“. Der Satzbau lässt das offen: Der erste „wenn“-Satz hat kein eigenes Verb und teilt „zu betreuen sind“ mit dem zweiten; nimmt er auch „ohne den Einsatz von Stützstunden“ mit, gälte die Grenze 6 ebenfalls nur ohne Stützstunden (mit Stützstunden wäre die Grenze dann 12 statt 6). Eine Entscheidung dazu ist nicht gefunden.

**Zählweise der Altersgruppen.** Ein Kind unter neun Monaten ist zugleich ein Kind unter eineinhalb Jahren. Das Modell
zählt deshalb in `unterEineinhalbJahren` alle Kinder unter eineinhalb Jahren, die unter neun Monaten eingeschlossen;
die Eingabe verlangt `unterNeunMonaten ≤ unterEineinhalbJahren`. Zwei Kinder unter neun Monaten sind also zwei Kinder
unter eineinhalb Jahren (Grenze 10 ohne Stützstunden); erst drei Kinder unter neun Monaten bringen die Grenze 6.

Die Reihenfolge der beiden Ausnahmen (zuerst sechs, dann zehn) ist ebenfalls eine Lesart: Trifft beides zu, gilt die
strengere Grenze 6 (`krippeObergrenze`).

Die andere Lesart von „abweichend davon“ betrifft die ganze Spanne „mindestens acht und höchstens zwölf“: Dann wäre
eine Krippengruppe mit sechs Kindern zulässig. Das Modell führt beide Lesarten als Parameter (`UntergrenzenLesart`,
`krippeZulaessig`); der Satz `krippe_sechs_kinder_lesarten` beweist beide Ausgänge, die Frage in `Fragen/Kinderbildung`
weist sie aus. Eine Entscheidung zur Frage ist nicht gefunden.

Die Teilgrenze „darunter höchstens drei Kinder mit erhöhtem Förderbedarf“ (lit c und d) zählt Kinder in der Gruppe;
das Modell verlangt sie als Zahl `f` (`integrationZulaessig`). Für Krippen-, Kindergarten- und Hortgruppen ohne
Integration gibt es diese Teilgrenze nicht; dort ist nur die Grundregel geprüft.

## Befunde

* **Grundregel mit Rand (nach der Grundregel; Ausnahmen der Abs 2 bis 7 bleiben vorbehalten).** `grundregelZulaessig` ist für jede Gruppenart der lit a bis d (fünf Konstruktoren, lit b mit Kindergarten und Hort) beidseitig geprüft:
  `krippe_grenzen`, `kindergarten_grenzen`, `hort_grenzen`, `integration_krippe_grenzen`,
  `integration_kindergarten_hort_grenzen`.
* **Ausnahme-Untergrenze.** Die Ausnahme auf höchstens sechs Kinder ist mit der Untergrenze acht nicht zugleich
  erfüllbar (`krippe_ausnahme_unter_untergrenze`). Das ist eine Lesart, kein gesicherter Befund; Modell und Wortlaut
  stehen oben.
* **Lesarten der Krippen-Ausnahme.** Eine Krippengruppe mit sechs Kindern, darunter drei unter neun Monaten, ist bei
  Lesart „nur die Obergrenze“ nicht, bei Lesart „ganze Spanne ersetzt“ zulässig (`krippe_sechs_kinder_lesarten`);
  der Wortlaut entscheidet nicht.
* **Monotonie.** Mehr Kinder unter neun Monaten machen die Obergrenze nie größer
  (`krippe_obergrenze_fallend`).
* **Teilgrenze bei Integration.** Eine Integrationsgruppe mit vier Kindern mit Förderbedarf ist unzulässig, auch wenn
  die Gesamtzahl in der Spanne liegt (`integration_teilgrenze`).

## Nicht modelliert

* Waldkindergartengruppen haben eigene Höchstzahlen (§ 21a Abs 4: 16, mit dritter Betreuungsperson 20); die Grenzen dieses
  Moduls gelten für sie nicht.
* Abs 2 und Abs 4 bis 7 (Teilung von Plätzen, Überschreitung mit Anzeige und Fiktion, Kleingruppen): in
  `TKBG.GruppenAusnahmen`.
* Abs 3: gleich große Gruppen (keine Zahlenregel).
* §§ 18 ff.: Einzelheiten der Integration (Stützstunden), nicht untersucht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 10 TKBG (Tirol): Gruppengrößen, Integrations-Teilgrenze, Krippen-Ausnahme (zwei Lesarten) | `grundregelZulaessig`, `integrationZulaessig`, `krippeZulaessig`, `krippe_sechs_kinder_lesarten`

namespace AustrianLawLean.TKBG.Gruppen

/-- Die Gruppenarten, für die § 10 Abs 1 eine zulässige Kinderzahl nennt (lit a bis d). -/
inductive Gruppenart where
  | krippe
  | kindergarten
  | hort
  | integrationKrippe
  | integrationKindergartenHort
  deriving DecidableEq, Repr

/-- § 10 Abs 1: die Untergrenze („mindestens …“) der zulässigen Kinderzahl. -/
def untergrenze : Gruppenart → Nat
  | .krippe => 8
  | .kindergarten => 10
  | .hort => 10
  | .integrationKrippe => 6
  | .integrationKindergartenHort => 8

/-- § 10 Abs 1: die Obergrenze („höchstens …“) der zulässigen Kinderzahl. -/
def obergrenze : Gruppenart → Nat
  | .krippe => 12
  | .kindergarten => 20
  | .hort => 20
  | .integrationKrippe => 10
  | .integrationKindergartenHort => 15

/-- § 10 Abs 1 als Prüfung: Liegt die Kinderzahl `n` in der Grundregel der Gruppenart `g`?
Ausnahmen (Abs 2 bis 5 und die Ausnahmen der lit a) sind hier nicht berücksichtigt. -/
def grundregelZulaessig (g : Gruppenart) (n : Nat) : Bool :=
  decide (untergrenze g ≤ n ∧ n ≤ obergrenze g)

/-- § 10 Abs 1 lit a, Obergrenze einer Kinderkrippengruppe mit den Ausnahmen. Lesart, siehe Kopf:
mindestens drei Kinder unter neun Monaten ergeben höchstens 6, sonst mindestens zwei Kinder unter eineinhalb
Jahren ohne Stützstunden höchstens 10, sonst die Grundgrenze 12. Ist beides zutreffend, gilt die strengere 6.
`unterEineinhalbJahren` zählt **alle** Kinder unter eineinhalb Jahren, auch die unter neun Monaten; sinnvolle Eingaben
erfüllen `unterNeunMonaten ≤ unterEineinhalbJahren` (siehe Kopf). -/
def krippeObergrenze (unterNeunMonaten unterEineinhalbJahren : Nat) (stuetzstunden : Bool) : Nat :=
  if 3 ≤ unterNeunMonaten then 6
  else if 2 ≤ unterEineinhalbJahren ∧ stuetzstunden = false then 10
  else 12

/-! ## Grenzen der Grundregel (beidseitig, § 10 Abs 1) -/

/-- § 10 Abs 1 lit a: Krippengruppe, erster zulässiger Wert 8, letzter zulässiger 12, letzter nach der Grundregel nicht
zulässiger Wert 7, erster nicht zulässiger 13. Abs 7 erlaubt mit Genehmigung Kleinkinderkrippengruppen mit fünf bis sieben
Kindern; ob 7 zulässig ist, hängt davon ab (`TKBG.GruppenAusnahmen`). -/
theorem krippe_grenzen :
    grundregelZulaessig .krippe 7 = false ∧ grundregelZulaessig .krippe 8 = true ∧
      grundregelZulaessig .krippe 12 = true ∧ grundregelZulaessig .krippe 13 = false := by
  decide

/-- § 10 Abs 1 lit b: Kindergartengruppe, 10 und 20 zulässig, 9 und 21 nach der Grundregel nicht. Beispiel: eine Gruppe mit
21 Kindern ist nach der Grundregel nicht zulässig; Abs 4 bis 6 (vorübergehende Überschreitung, Anzeige) und für 9 Kinder
Abs 7 (Kleinkindergartengruppen mit fünf bis neun Kindern auf Genehmigung) können das ändern (`TKBG.GruppenAusnahmen`). -/
theorem kindergarten_grenzen :
    grundregelZulaessig .kindergarten 9 = false ∧ grundregelZulaessig .kindergarten 10 = true ∧
      grundregelZulaessig .kindergarten 20 = true ∧ grundregelZulaessig .kindergarten 21 = false := by
  decide

/-- § 10 Abs 1 lit b: Hortgruppe, dieselben Grenzen 10 und 20 wie die Kindergartengruppe (nach der Grundregel; Ausnahmen
nach Abs 4 bis 7 stehen in `TKBG.GruppenAusnahmen`). -/
theorem hort_grenzen :
    grundregelZulaessig .hort 9 = false ∧ grundregelZulaessig .hort 10 = true ∧
      grundregelZulaessig .hort 20 = true ∧ grundregelZulaessig .hort 21 = false := by
  decide

/-- § 10 Abs 1 lit c: Integrationskinderkrippengruppe, 6 und 10 zulässig, 5 und 11 nicht. -/
theorem integration_krippe_grenzen :
    grundregelZulaessig .integrationKrippe 5 = false ∧ grundregelZulaessig .integrationKrippe 6 = true ∧
      grundregelZulaessig .integrationKrippe 10 = true ∧ grundregelZulaessig .integrationKrippe 11 = false := by
  decide

/-- § 10 Abs 1 lit d: Integrationskindergarten- und Integrationshortgruppe, 8 und 15 zulässig, 7 und 16 nicht. -/
theorem integration_kindergarten_hort_grenzen :
    grundregelZulaessig .integrationKindergartenHort 7 = false ∧
      grundregelZulaessig .integrationKindergartenHort 8 = true ∧
      grundregelZulaessig .integrationKindergartenHort 15 = true ∧
      grundregelZulaessig .integrationKindergartenHort 16 = false := by
  decide

/-- § 10 Abs 1 lit c und d: In einer Integrationsgruppe sind höchstens drei Kinder mit erhöhtem Förderbedarf oder mit
Leistungen nach dem Tiroler Teilhabegesetz. `f` zählt diese Kinder. Die Teilgrenze gibt es nur für Integrationsgruppen;
für die übrigen Arten fügt sie nichts zur Grundregel hinzu. -/
def integrationZulaessig (g : Gruppenart) (n f : Nat) : Bool :=
  match g with
  | .integrationKrippe => grundregelZulaessig g n && decide (f ≤ 3)
  | .integrationKindergartenHort => grundregelZulaessig g n && decide (f ≤ 3)
  | _ => grundregelZulaessig g n

/-- § 10 Abs 1 lit c und d, Teilgrenze: Eine Integrationskrippengruppe mit sechs Kindern, drei davon mit Förderbedarf,
ist zulässig; mit vier solchen Kindern nicht. Eine Integrationskindergartengruppe mit acht Kindern und drei
Förderkindern ist zulässig, mit vier nicht. -/
theorem integration_teilgrenze :
    integrationZulaessig .integrationKrippe 6 3 = true ∧ integrationZulaessig .integrationKrippe 6 4 = false ∧
      integrationZulaessig .integrationKindergartenHort 8 3 = true ∧
      integrationZulaessig .integrationKindergartenHort 8 4 = false := by
  decide

/-! ## Krippen-Ausnahmen (Lesart) -/

/-- § 10 Abs 1 lit a, Grenze 6: drei Kinder unter neun Monaten gehen auf 6, zwei Kinder unter eineinhalb Jahren
ohne Stützstunden auf 10. Zwei Kinder unter neun Monaten zählen zugleich als zwei Kinder unter eineinhalb Jahren
(Grenze 10 ohne Stützstunden, 12 mit); erst drei bringen die Grenze 6. Mit Stützstunden gilt die 10 nicht. Alle Eingaben
erfüllen `unterNeunMonaten ≤ unterEineinhalbJahren` (die Voraussetzung ist in jeder Zeile ablesbar). -/
theorem krippe_ausnahme_grenzen :
    krippeObergrenze 2 2 false = 10 ∧ krippeObergrenze 2 2 true = 12 ∧ krippeObergrenze 3 3 false = 6 ∧
      krippeObergrenze 3 3 true = 6 ∧ krippeObergrenze 0 2 false = 10 ∧ krippeObergrenze 0 2 true = 12 ∧
      krippeObergrenze 0 1 false = 12 ∧ krippeObergrenze 1 1 false = 12 := by
  decide

/-- Beispiel: 3 Kinder unter neun Monaten (sie sind zugleich 3 unter eineinhalb Jahren) ohne Stützstunden. Beide Ausnahmen
treffen zu; nach der Lesart gilt die strengere Grenze 6. -/
example : krippeObergrenze 3 3 false = 6 := by decide

/-- Konsequenz der Lesart (siehe Kopf): Eine Krippengruppe mit höchstens sechs Kindern erfüllt die Untergrenze 8 nicht;
die Ausnahme auf 6 ist danach leer. Ob der Gesetzgeber die Untergrenze mit senken wollte, sagt der Wortlaut nicht. -/
theorem krippe_ausnahme_unter_untergrenze : ∀ n : Nat, n ≤ 6 → ¬ (untergrenze .krippe ≤ n) := by
  intro n h hu
  simp only [untergrenze] at hu
  omega

/-- Monotonie der Krippen-Obergrenze: Mehr Kinder unter neun Monaten machen die Grenze nie größer. Der Satz gilt für
jede Eingabe, also auch für die sinnvollen mit `b ≤ c` (die Kinder unter neun Monaten sind in den Kindern unter
eineinhalb Jahren enthalten); die Voraussetzung wird nicht gebraucht.
Beispiel: von 2 auf 3 Kinder unter neun Monaten (bei 3 Kindern unter eineinhalb Jahren) sinkt die Grenze von 10 auf 6. -/
theorem krippe_obergrenze_fallend (a b c : Nat) (s : Bool) (h : a ≤ b) :
    krippeObergrenze b c s ≤ krippeObergrenze a c s := by
  unfold krippeObergrenze
  repeat' split
  all_goals first | omega | simp_all

example : krippeObergrenze 3 3 false ≤ krippeObergrenze 2 3 false := by decide

/-! ## Lesarten der Untergrenze bei der Krippen-Ausnahme -/

/-- Die zwei Lesarten von „abweichend davon jedoch höchstens sechs“ (und „höchstens zehn“) in § 10 Abs 1 lit a:
`nurObergrenze` ersetzt nur die Obergrenze 12 und lässt die Untergrenze „mindestens acht“ stehen (Wortlaut-Lesart des
Moduls); `ganzeSpanne` ersetzt die ganze Spanne „mindestens acht und höchstens zwölf“, die Untergrenze entfällt dann
(die Bestimmung nennt dazu keine neue Mindestzahl). Eine Entscheidung dazu ist nicht gefunden. -/
inductive UntergrenzenLesart where
  | nurObergrenze
  | ganzeSpanne
  deriving DecidableEq, Repr

/-- § 10 Abs 1 lit a: Ist eine Krippengruppe mit `n` Kindern zulässig, nach der gewählten Lesart? Greift keine Ausnahme
(Obergrenze 12), gilt in beiden Lesarten die Grundregel 8 bis 12. Greift eine Ausnahme (Obergrenze 6 oder 10), prüft
`nurObergrenze` weiter die Untergrenze 8 und die Ausnahme-Obergrenze, `ganzeSpanne` nur die Ausnahme-Obergrenze.
Ausnahmen nach Abs 2 bis 7 sind nicht berücksichtigt. -/
def krippeZulaessig (l : UntergrenzenLesart) (unterNeunMonaten unterEineinhalbJahren : Nat) (stuetzstunden : Bool)
    (n : Nat) : Bool :=
  let o := krippeObergrenze unterNeunMonaten unterEineinhalbJahren stuetzstunden
  match l with
  | .nurObergrenze => decide (untergrenze .krippe ≤ n ∧ n ≤ o)
  | .ganzeSpanne => if o < obergrenze .krippe then decide (n ≤ o) else decide (untergrenze .krippe ≤ n ∧ n ≤ o)

/-- § 10 Abs 1 lit a: Eine Krippengruppe mit sechs Kindern, darunter drei unter neun Monaten (also auch drei unter
eineinhalb Jahren), ist nach der Lesart „nur die Obergrenze“ nicht zulässig (Untergrenze 8 bleibt), nach der Lesart
„ganze Spanne ersetzt“ zulässig. Beide Ausgänge sind bewiesen: Der Wortlaut entscheidet die Lesart nicht, die Frage ist
offen. -/
theorem krippe_sechs_kinder_lesarten :
    krippeZulaessig .nurObergrenze 3 3 false 6 = false ∧ krippeZulaessig .ganzeSpanne 3 3 false 6 = true := by
  decide

/-- § 10 Abs 1 lit a, Ausnahme „höchstens zehn“ (zwei Kinder unter eineinhalb Jahren, ohne Stützstunden) in beiden Lesarten:
„nur die Obergrenze“: zehn Kinder zulässig, elf und sieben nicht (Untergrenze acht bleibt). „Ganze Spanne“: sieben bis
zehn Kinder zulässig, elf nicht. Mit Stützstunden gilt die Ausnahme nicht, dann ist die Grundregel 8 bis 12 maßgebend:
elf Kinder sind zulässig, sieben nicht (beide Lesarten). -/
theorem krippe_zehn_ausnahme_lesarten :
    krippeZulaessig .nurObergrenze 0 2 false 10 = true ∧ krippeZulaessig .nurObergrenze 0 2 false 11 = false ∧
      krippeZulaessig .nurObergrenze 0 2 false 7 = false ∧
      krippeZulaessig .ganzeSpanne 0 2 false 7 = true ∧ krippeZulaessig .ganzeSpanne 0 2 false 10 = true ∧
      krippeZulaessig .ganzeSpanne 0 2 false 11 = false ∧
      krippeZulaessig .nurObergrenze 0 2 true 11 = true ∧ krippeZulaessig .ganzeSpanne 0 2 true 11 = true ∧
      krippeZulaessig .nurObergrenze 0 2 true 7 = false ∧ krippeZulaessig .ganzeSpanne 0 2 true 7 = false := by
  decide

/-- Ohne Ausnahme (keine Kinder unter eineinhalb Jahren) stimmen beide Lesarten mit der Grundregel überein: acht bis
zwölf Kinder zulässig, sieben und dreizehn nach der Grundregel nicht. -/
theorem krippe_ohne_ausnahme_lesarten_gleich :
    krippeZulaessig .nurObergrenze 0 0 false 7 = false ∧ krippeZulaessig .ganzeSpanne 0 0 false 7 = false ∧
      krippeZulaessig .nurObergrenze 0 0 false 8 = true ∧ krippeZulaessig .ganzeSpanne 0 0 false 8 = true ∧
      krippeZulaessig .nurObergrenze 0 0 false 12 = true ∧ krippeZulaessig .ganzeSpanne 0 0 false 12 = true ∧
      krippeZulaessig .nurObergrenze 0 0 false 13 = false ∧ krippeZulaessig .ganzeSpanne 0 0 false 13 = false := by
  decide

end AustrianLawLean.TKBG.Gruppen
