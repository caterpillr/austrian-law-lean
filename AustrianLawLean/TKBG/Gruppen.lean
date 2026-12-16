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

Abgefragt am 16.12.2026 (Reader, Suchworte „Kinderbildungs- und Kinderbetreuungsgesetz“, LVwG und VwGH): kein Rechtssatz zu § 10 gefunden. Eine Entscheidung wegen überschrittener Kinderhöchstzahl (LVwG Tirol, Geschäftszahl LVwG-2024/32/2621-3, 09.12.2024) liegt als Entscheidungstext vor; ihr Spruch ist nicht ausgewertet, sie ist keine Quelle für den Wortlaut.

## Lesart

Die Ausnahmen der lit a (Obergrenze 6 bzw. 10 für Kinderkrippengruppen) setzen nach dem Wortlaut nur die
**Obergrenze** außer Kraft; die Untergrenze „mindestens acht“ bleibt bestehen, weil der Wortlaut sie nicht
ausdrücklich ersetzt. Ist das richtig, ist eine Krippengruppe mit höchstens sechs Kindern nach dem Wortlaut nie
zulässig (siehe `krippe_ausnahme_unter_untergrenze`). Ob der Gesetzgeber die Untergrenze mit senken wollte, sagt
der Wortlaut nicht; das Modell folgt dem Wortlaut und markiert die Lesart.

Die Reihenfolge der beiden Ausnahmen (zuerst sechs, dann zehn) ist ebenfalls eine Lesart: Trifft beides zu, gilt die
strengere Grenze 6 (`krippeObergrenze`).

Die andere Lesart von „abweichend davon“ betrifft die ganze Spanne „mindestens acht und höchstens zwölf“: Dann wäre
eine Krippengruppe mit sechs Kindern zulässig. Das Modell folgt der Wortlaut-Lesart oben; die Frage in
`Fragen/Kinderbildung` weist die Gegenlesart aus.

Die Teilgrenze „darunter höchstens drei Kinder mit erhöhtem Förderbedarf“ (lit c und d) zählt Kinder in der Gruppe;
das Modell verlangt sie als Zahl `f` (`integrationZulaessig`). Für Krippen-, Kindergarten- und Hortgruppen ohne
Integration gibt es diese Teilgrenze nicht; dort ist nur die Grundregel geprüft.

## Befunde

* **Grundregel mit Rand.** `grundregelZulaessig` ist für jede Gruppenart der lit a bis d (fünf Konstruktoren, lit b mit Kindergarten und Hort) beidseitig geprüft:
  `krippe_grenzen`, `kindergarten_grenzen`, `hort_grenzen`, `integration_krippe_grenzen`,
  `integration_kindergarten_hort_grenzen`.
* **Ausnahme-Untergrenze.** Die Ausnahme auf höchstens sechs Kinder ist mit der Untergrenze acht nicht zugleich
  erfüllbar (`krippe_ausnahme_unter_untergrenze`). Das ist eine Lesart, kein gesicherter Befund; Modell und Wortlaut
  stehen oben.
* **Nicht-Abnahme.** Mehr Kinder unter neun Monaten machen die Obergrenze nie größer
  (`krippe_obergrenze_fallend`).
* **Teilgrenze bei Integration.** Eine Integrationsgruppe mit vier Kindern mit Förderbedarf ist unzulässig, auch wenn
  die Gesamtzahl in der Spanne liegt (`integration_teilgrenze`).

## Nicht modelliert

* Abs 2: Teilung von Kinderbetreuungsplätzen (Kindergarten nur nach 11.30 Uhr, hort höchstens 40 angemeldete Kinder).
* Abs 3: gleich große Gruppen (keine Zahlenregel).
* Abs 4 bis 6: vorübergehende Überschreitung um ein bis zwei Kinder, Anzeige und Genehmigung mit Fristen.
* Abs 7 ff.: Kleinkinderkrippengruppen mit fünf bis sieben Kindern, weitere Sonderformen.
* §§ 18 ff.: Einzelheiten der Integration und der flexiblen Organisationsformen.

Keine Rechtsauskunft. Siehe README.
-/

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
Jahren ohne Stützstunden höchstens 10, sonst die Grundgrenze 12. Ist beides zutreffend, gilt die strengere 6. -/
def krippeObergrenze (unterNeunMonaten unterEineinhalbJahren : Nat) (stuetzstunden : Bool) : Nat :=
  if 3 ≤ unterNeunMonaten then 6
  else if 2 ≤ unterEineinhalbJahren ∧ stuetzstunden = false then 10
  else 12

/-! ## Grenzen der Grundregel (beidseitig, § 10 Abs 1) -/

/-- § 10 Abs 1 lit a: Krippengruppe, letzter zulässiger Wert 8 und 12, erster unzulässiger 7 und 13. -/
theorem krippe_grenzen :
    grundregelZulaessig .krippe 7 = false ∧ grundregelZulaessig .krippe 8 = true ∧
      grundregelZulaessig .krippe 12 = true ∧ grundregelZulaessig .krippe 13 = false := by
  decide

/-- § 10 Abs 1 lit b: Kindergartengruppe, 10 und 20 zulässig, 9 und 21 nicht.
Beispiel: eine Gruppe mit 21 Kindern ist nach der Grundregel unzulässig (Ausnahme Abs 4 nicht modelliert). -/
theorem kindergarten_grenzen :
    grundregelZulaessig .kindergarten 9 = false ∧ grundregelZulaessig .kindergarten 10 = true ∧
      grundregelZulaessig .kindergarten 20 = true ∧ grundregelZulaessig .kindergarten 21 = false := by
  decide

/-- § 10 Abs 1 lit b: Hortgruppe, dieselben Grenzen 10 und 20 wie die Kindergartengruppe. -/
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
ohne Stützstunden auf 10. Zwei Kinder unter neun Monaten reichen nicht (Grenze 12); mit Stützstunden gilt die 10
nicht. -/
theorem krippe_ausnahme_grenzen :
    krippeObergrenze 2 0 false = 12 ∧ krippeObergrenze 3 0 false = 6 ∧
      krippeObergrenze 0 2 false = 10 ∧ krippeObergrenze 0 2 true = 12 ∧ krippeObergrenze 0 1 false = 12 := by
  decide

/-- Beispiel: 3 Kinder unter neun Monaten und 2 unter eineinhalb Jahren ohne Stützstunden. Beide Ausnahmen treffen zu;
nach der Lesart gilt die strengere Grenze 6. -/
example : krippeObergrenze 3 2 false = 6 := by decide

/-- Konsequenz der Lesart (siehe Kopf): Eine Krippengruppe mit höchstens sechs Kindern erfüllt die Untergrenze 8 nicht;
die Ausnahme auf 6 ist danach leer. Ob der Gesetzgeber die Untergrenze mit senken wollte, sagt der Wortlaut nicht. -/
theorem krippe_ausnahme_unter_untergrenze : ∀ n : Nat, n ≤ 6 → ¬ (untergrenze .krippe ≤ n) := by
  intro n h hu
  simp only [untergrenze] at hu
  omega

/-- Monotonie der Krippen-Obergrenze: Mehr Kinder unter neun Monaten machen die Grenze nie größer.
Beispiel: von 2 auf 3 Kinder unter neun Monaten sinkt die Grenze von 12 auf 6. -/
theorem krippe_obergrenze_fallend (a b c : Nat) (s : Bool) (h : a ≤ b) :
    krippeObergrenze b c s ≤ krippeObergrenze a c s := by
  unfold krippeObergrenze
  repeat' split
  all_goals first | omega | simp_all

example : krippeObergrenze 3 0 false ≤ krippeObergrenze 2 0 false := by decide

end AustrianLawLean.TKBG.Gruppen
