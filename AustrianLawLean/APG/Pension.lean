import AustrianLawLean.ASVG.Pflichtversicherung

/-!
# Alterspension: Regelpension, Korridorpension, Schwerarbeitspension (§ 4, § 16 Abs 6 APG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. APG § 4 (`NOR40269794`), § 16
(`NOR40274909`); ASVG § 253 (`NOR40043193`).

Zitate:
* **§ 4 Abs 1 APG:** „Anspruch auf Alterspension hat die versicherte Person nach Vollendung des 65.
  Lebensjahres (Regelpensionsalter), wenn bis zum Stichtag (§ 223 Abs. 2 ASVG) mindestens 180
  Versicherungsmonate nach diesem oder einem anderen Bundesgesetz vorliegen, von denen mindestens 84 auf
  Grund einer Erwerbstätigkeit erworben wurden (Mindestversicherungszeit).“
* **§ 4 Abs 2 APG:** „Abweichend von Abs. 1 kann die Alterspension bereits nach Vollendung des 63.
  Lebensjahres beansprucht werden (Korridorpension), wenn die versicherte Person 1. mindestens 504 für
  die Leistung zu berücksichtigende Versicherungsmonate nach diesem oder einem anderen Bundesgesetz
  erworben hat und 2. am Stichtag (§ 223 Abs. 2 ASVG) weder einer Pflichtversicherung in der
  Pensionsversicherung auf Grund einer Erwerbstätigkeit unterliegt noch ein Erwerbseinkommen bezieht,
  welches das nach § 5 Abs. 2 ASVG jeweils in Betracht kommende Monatseinkommen übersteigt.“
* **§ 4 Abs 3 APG:** „Abweichend von Abs. 1 kann bei Vorliegen von Schwerarbeitszeiten die Alterspension
  bereits nach Vollendung des 60. Lebensjahres beansprucht werden (Schwerarbeitspension), wenn die
  versicherte Person 1. mindestens 540 Versicherungsmonate nach diesem oder einem anderen Bundesgesetz
  erworben hat, von denen mindestens 120 Schwerarbeitsmonate (Abs. 4) sind, die innerhalb der letzten
  240 Kalendermonate vor dem Stichtag (§ 223 Abs. 2 ASVG) liegen, und 2. am Stichtag (§ 223 Abs. 2 ASVG)
  weder einer Pflichtversicherung in der Pensionsversicherung auf Grund einer Erwerbstätigkeit
  unterliegt noch ein Erwerbseinkommen bezieht, welches das nach § 5 Abs. 2 ASVG jeweils in Betracht
  kommende Monatseinkommen übersteigt.“
* **§ 16 Abs 6 APG:** „Abweichend von § 4 Abs. 1 bestimmt sich das Anfallsalter für weibliche
  Versicherte, die das 60. Lebensjahr vor dem 1. Jänner 2024 vollenden, nach § 253 Abs. 1 ASVG (§ 130
  Abs. 1 GSVG, § 121 Abs. 1 BSVG); für weibliche Versicherte, die das 60. Lebensjahr am oder nach dem
  1. Jänner 2024 vollenden, bestimmt sich das Anfallsalter nach § 3 des Bundesverfassungsgesetzes über
  unterschiedliche Altersgrenzen von männlichen und weiblichen Sozialversicherten, BGBl. Nr. 832/1992.
  Es ist das in der rechten Spalte genannte vollendete Lebensjahr, wenn die Versicherte in dem in der
  linken Spalte genannten Zeitraum geboren ist: 1. Jänner 1964 bis 30. Juni 1964 60,5. Lebensjahr 1.
  Juli 1964 bis 31. Dezember 1964 61. Lebensjahr 1. Jänner 1965 bis 30. Juni 1965 61,5. Lebensjahr 1.
  Juli 1965 bis 31. Dezember 1965 62. Lebensjahr 1. Jänner 1966 bis 30. Juni 1966 62,5. Lebensjahr 1.
  Juli 1966 bis 31. Dezember 1966 63. Lebensjahr 1. Jänner 1967 bis 30. Juni 1967 63,5. Lebensjahr 1.
  Juli 1967 bis 31. Dezember 1967 64. Lebensjahr 1. Jänner 1968 bis 30. Juni 1968 64,5. Lebensjahr nach
  dem 30. Juni 1968 65. Lebensjahr“
* **§ 253 Abs 1 ASVG:** „Anspruch auf Alterspension hat der Versicherte nach Vollendung des 65.
  Lebensjahres (Regelpensionsalter), die Versicherte nach Vollendung des 60. Lebensjahres
  (Regelpensionsalter), wenn die Wartezeit (§ 236) erfüllt ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH, Abfrage `ris.py judikatur "APG §4" --gericht Justiz` (7 Treffer); VwGH: keine Treffer zu APG § 4
(Abfragen `"APG §4"` und `"APG 2005 §4"`). Der Rechtssatz **RS0135506** (OGH, 10 ObS 68/25k) sagt
wörtlich: „Der Erhöhungsbetrag nach § 34 Abs 1 Z 3 APG steht auch einem Versicherten zu, dessen
Dienstverhältnis vor Eintritt der Anspruchsberechtigung für eine Korridorpension nach § 4 Abs 2 APG
einvernehmlich beendet wurde und der zwei Monate vor Pensionsantritt Arbeitslosengeld bezog.“ Er betrifft
den Erhöhungsbetrag (§ 34 APG, nicht modelliert), nicht die Anspruchsvoraussetzungen. **RS0132842**
(OGH, 10 ObS 36/19w u. a., zu § 4 Abs 4 APG): „Der Gesetzgeber verfolgt die Absicht, nicht jede Art von
schwerer Arbeit schlechthin, mag sie auch psychisch belastend sein, sondern nur bestimmte Formen von
besonders belastender Schwerarbeit zu berücksichtigen.“ (Schwerarbeitsmonate sind im Modell eine Eingabe.) **RS0129869** (OGH, 10 ObS 44/14i u. a.; Normen
unter anderem APG § 16 Abs 6, § 4 Abs 2, § 5 Abs 2): „§ 130 Abs 1 GSVG verstößt nicht gegen die in Art 20,
Art 21 Abs 1 und Art 23 Abs 1 GRC verankerten Grundsätze der Gleichbehandlung und der
Nichtdiskriminierung“. Der Rechtssatz sagt das ausdrücklich zu § 130 Abs 1 GSVG; dass dasselbe für das
unterschiedliche Anfallsalter nach § 16 Abs 6 APG gilt, ist **Analogie** (die Norm steht als Quelle im
Rechtssatz, die Aussage selbst ist zu § 130 GSVG getroffen).

## Befunde

* **Die Angleichung des Frauen-Pensionsalters (`regelalter_frau_monoton`):** Je später eine Frau geboren
  ist, desto später (nie früher) ist ihr Regelpensionsalter; für Geburten nach dem 30. Juni 1968 beträgt
  es 65 Jahre wie bei Männern (`ab_juli_1968_gleich`); keine Frau hat ein höheres Alter als ein Mann
  (`frau_nie_spaeter_als_mann`).
* **Geboren 1965 (`geboren_1965`):** Eine im März 1965 geborene Frau erreicht mit 61,5 Jahren im
  September 2026 das Regelpensionsalter (bei erfüllter Mindestversicherungszeit; im Modell zum
  Monatsersten, bei Geburt am Monatsersten); eine im Oktober 1965 geborene mit 62 Jahren im Oktober
  2027; ein im März 1965 geborener Mann mit 65 Jahren im März 2030.
* **Korridorpension und Schwerarbeitspension (`korridor_nie_vor_63`, `schwerarbeit_nie_vor_60`):** Kein
  Anspruch vor Vollendung des 63. bzw. 60. Lebensjahres, und wer am Stichtag erwerbstätig
  pflichtversichert ist, hat keinen Anspruch auf Korridor- oder Schwerarbeitspension
  (`korridor_braucht_erwerbsende`); die Mindestzeiten zeigt das Beispiel am Ende.
* **Der Korridor lohnt nur bei Regelpensionsalter über 63 (`korridor_nur_vorteil_fuer_hohes_regelalter`):**
  Wer ein Regelpensionsalter von höchstens 63 Jahren hat (Frauen, die bis zum 31. Dezember 1966 geboren
  sind), kommt mit der Korridorpension nie früher in Pension als mit der Regelpension. Frauen ab Jahrgang
  1967 und alle Männer können früher, mit Abschlag (siehe `APG.Pensionskonto`).

**Annahmen:** (1) Zeitpunkte als Monate seit Jahr 0 (`datum`). Das Modell rechnet, als wäre jede
Person am Monatsersten ihres Geburtsmonats geboren, und der Anspruch gilt zum Monatsersten des Monats, in
dem das Alter erreicht ist. Wer später im Monat geboren ist, erreicht das Alter erst später im Monat; ob
die Pension dann zum Ersten des Folgemonats anfällt (Stichtag, § 223 Abs 2 ASVG, nicht abgefragt), ist
nicht modelliert. (2) Die
Korridorpension verlangt neben Z 1 und 2 nicht zusätzlich die 84 Erwerbsmonate des Abs 1 (der Wortlaut
nennt nur Z 1 und 2). (3) Geburten von Frauen vor 1964 haben nach § 253 Abs 1 ASVG das Alter 60.
(4) **Die Korridorpension steht im RIS-Text mit 63 Jahren und 504 Versicherungsmonaten (Fassung ab
1. 1. 2026); eine Übergangsregelung für die Anhebung wurde in den abgefragten Bestimmungen (APG § 4, § 16,
§ 40, ASVG § 669) nicht gefunden und ist nicht modelliert.** (5) Das Erwerbseinkommen am Stichtag ist
ein Monatsbetrag in Cent; die Grenze ist ein Parameter (§ 5 Abs 2 ASVG, im Modell 2026 aus
`ASVG.Pflichtversicherung.grenze2026`).

## Nicht modelliert

* Stichtag (§ 223 Abs 2 ASVG), Antragstellung, Wartezeiten nach § 236 ASVG und die Günstigkeitsregel
  des § 16 Abs 3 APG (ASVG-Voraussetzungen, wenn günstiger; für nach 1954 Geborene mit Versicherungsmonat
  vor 2005), die Übergangsregeln für Geborene vor 1955 (§ 16 Abs 4, 4a, 5).
* Die Schwerarbeitsverordnung (Abs 4), die als Versicherungsmonate geltenden Zeiten (§ 4 Abs 5) und
  die Ausnahmen des Abs 6 (Hausbesorger, BSVG usw.), die Wahrung des Anspruchs (Abs 7).
* Teilpension (§ 4a), Invaliditäts- und Berufsunfähigkeitspension (§ 6), Hinterbliebenenpensionen (§ 7),
  der Erhöhungsbetrag (§ 34), Ausgleichszulage und Pensionsanpassung.
* Die Bewertung der Versicherungsmonate (Beitragsmonate, Ersatzmonate): Der Aufrufer gibt die Zahlen
  ein.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.APG.Pension

/-- Geschlecht der versicherten Person (maßgeblich für das Anfallsalter nach § 16 Abs 6 APG). -/
inductive Geschlecht where
  | maennlich | weiblich
  deriving DecidableEq, Repr

/-- Die Art der Alterspension (§ 4 Abs 1, 2, 3 APG). -/
inductive Pensionsart where
  /-- Regelpension (§ 4 Abs 1). -/
  | regel
  /-- Korridorpension (§ 4 Abs 2). -/
  | korridor
  /-- Schwerarbeitspension (§ 4 Abs 3). -/
  | schwerarbeit
  deriving DecidableEq, Repr

/-- Ein Monat als fortlaufende Zahl: `datum jahr monat = jahr * 12 + (monat - 1)`. -/
def datum (jahr monat : Nat) : Nat := jahr * 12 + (monat - 1)

/-- Geburtsjahr und Geburtsmonat (1 bis 12). -/
structure Geburt where
  jahr : Nat
  monat : Nat
  deriving DecidableEq, Repr

/-- Der Geburtsmonat als fortlaufende Zahl. -/
def Geburt.idx (g : Geburt) : Nat := datum g.jahr g.monat

/-- Das Regelpensionsalter in Monaten (§ 4 Abs 1 und § 16 Abs 6 APG, § 253 Abs 1 ASVG). Männer: 65
    Jahre (780 Monate). Frauen, die das 60. Lebensjahr vor dem 1. 1. 2024 vollenden (geboren vor 1964):
    60 Jahre; danach nach der Tabelle des § 16 Abs 6: alle sechs Monate Geburtsdatum ein halbes Jahr
    mehr, ab Geburt nach dem 30. Juni 1968 65 Jahre. -/
def regelalter (g : Geschlecht) (b : Geburt) : Nat :=
  match g with
  | .maennlich => 780
  | .weiblich =>
    if b.jahr < 1964 then 720
    else min 780 (726 + 12 * (b.jahr - 1964) + (if b.monat ≤ 6 then 0 else 6))

/-- Das Mindestalter in Monaten für die Pensionsart (§ 4 Abs 1 bis 3 APG): Regelpensionsalter, 63
    Jahre (Korridor), 60 Jahre (Schwerarbeit). -/
def mindestalter (a : Pensionsart) (g : Geschlecht) (b : Geburt) : Nat :=
  match a with
  | .regel => regelalter g b
  | .korridor => 63 * 12
  | .schwerarbeit => 60 * 12

/-- Versicherungszeiten der Person (Eingabe, in Monaten). -/
structure Zeiten where
  /-- Versicherungsmonate nach APG oder einem anderen Bundesgesetz bis zum Stichtag. -/
  versicherungsmonate : Nat
  /-- Davon auf Grund einer Erwerbstätigkeit erworben (§ 4 Abs 1). -/
  erwerbsmonate : Nat
  /-- Schwerarbeitsmonate innerhalb der letzten 240 Kalendermonate (§ 4 Abs 3 Z 1). -/
  schwerarbeitsmonate : Nat := 0
  deriving DecidableEq, Repr

/-- Die Lage am Stichtag (§ 4 Abs 2 Z 2, Abs 3 Z 2). -/
structure Stichtagslage where
  /-- Pflichtversicherung in der Pensionsversicherung auf Grund einer Erwerbstätigkeit. -/
  erwerbstaetigPflichtversichert : Bool := false
  /-- Monatliches Erwerbseinkommen in Cent. -/
  erwerbseinkommen : Nat := 0
  deriving DecidableEq, Repr

/-- Die Voraussetzungen der Pensionsart bis auf das Alter: Mindestversicherungszeit (Abs 1), 504
    Versicherungsmonate und Ausscheiden aus der Erwerbstätigkeit (Abs 2), 540 Versicherungsmonate mit
    120 Schwerarbeitsmonaten und Ausscheiden (Abs 3). `grenze` ist das nach § 5 Abs 2 ASVG in Betracht
    kommende Monatseinkommen in Cent. -/
def zeitenErfuellt (a : Pensionsart) (grenze : Nat) (z : Zeiten) (l : Stichtagslage) : Bool :=
  match a with
  | .regel => decide (180 ≤ z.versicherungsmonate) && decide (84 ≤ z.erwerbsmonate)
  | .korridor => decide (504 ≤ z.versicherungsmonate) && !l.erwerbstaetigPflichtversichert &&
      decide (l.erwerbseinkommen ≤ grenze)
  | .schwerarbeit => decide (540 ≤ z.versicherungsmonate) && decide (120 ≤ z.schwerarbeitsmonate) &&
      !l.erwerbstaetigPflichtversichert && decide (l.erwerbseinkommen ≤ grenze)

/-- Anspruch auf die Alterspension der Art `a` im Monat `stichtag` (fortlaufende Zahl): Das Alter ist
    erreicht und die übrigen Voraussetzungen sind erfüllt. -/
def anspruch (a : Pensionsart) (g : Geschlecht) (b : Geburt) (grenze : Nat) (z : Zeiten)
    (l : Stichtagslage) (stichtag : Nat) : Bool :=
  decide (b.idx + mindestalter a g b ≤ stichtag) && zeitenErfuellt a grenze z l

/-- Der früheste Monat, in dem das Alter für die Pensionsart erreicht ist. -/
def fruehesterMonat (a : Pensionsart) (g : Geschlecht) (b : Geburt) : Nat :=
  b.idx + mindestalter a g b

/-- Befund: Je später eine Frau geboren ist, desto später (nie früher) beginnt ihr Regelpensionsalter.
    „Später geboren“ heißt: späteres Jahr, oder dasselbe Jahr und späterer Monat. -/
theorem regelalter_frau_monoton (b b' : Geburt)
    (h : b.jahr < b'.jahr ∨ (b.jahr = b'.jahr ∧ b.monat ≤ b'.monat)) :
    regelalter .weiblich b ≤ regelalter .weiblich b' := by
  unfold regelalter
  repeat' split
  all_goals omega

/-- Befund: Keine Frau hat ein höheres Regelpensionsalter als ein Mann. -/
theorem frau_nie_spaeter_als_mann (b : Geburt) :
    regelalter .weiblich b ≤ regelalter .maennlich b := by
  unfold regelalter
  repeat' split
  all_goals omega

/-- Befund: Wer nach dem 30. Juni 1968 geboren ist, hat das Regelpensionsalter 65 Jahre, wie Männer. -/
theorem ab_juli_1968_gleich (b : Geburt) (h : 1968 < b.jahr ∨ (b.jahr = 1968 ∧ 6 < b.monat)) :
    regelalter .weiblich b = regelalter .maennlich b := by
  unfold regelalter
  repeat' split
  all_goals omega

/-- Befund: Die Korridorpension gibt es nie vor Vollendung des 63., die Schwerarbeitspension nie vor
    Vollendung des 60. Lebensjahres. -/
theorem korridor_nie_vor_63 (g : Geschlecht) (b : Geburt) (grenze : Nat) (z : Zeiten)
    (l : Stichtagslage) (st : Nat) (h : anspruch .korridor g b grenze z l st = true) :
    b.idx + 63 * 12 ≤ st := by
  simp only [anspruch, mindestalter, Bool.and_eq_true] at h
  exact of_decide_eq_true h.1

theorem schwerarbeit_nie_vor_60 (g : Geschlecht) (b : Geburt) (grenze : Nat) (z : Zeiten)
    (l : Stichtagslage) (st : Nat) (h : anspruch .schwerarbeit g b grenze z l st = true) :
    b.idx + 60 * 12 ≤ st := by
  simp only [anspruch, mindestalter, Bool.and_eq_true] at h
  exact of_decide_eq_true h.1

/-- Befund: Wer am Stichtag erwerbstätig pflichtversichert ist, hat keinen Anspruch auf Korridorpension
    (und auf Schwerarbeitspension), auch bei genügend Versicherungsmonaten und Alter. -/
theorem korridor_braucht_erwerbsende (g : Geschlecht) (b : Geburt) (grenze : Nat) (z : Zeiten)
    (l : Stichtagslage) (st : Nat) (h : l.erwerbstaetigPflichtversichert = true) :
    anspruch .korridor g b grenze z l st = false ∧ anspruch .schwerarbeit g b grenze z l st = false := by
  simp [anspruch, zeitenErfuellt, h]

/-- Befund: Die Korridorpension bringt nur dann einen früheren Termin als die Regelpension, wenn das
    Regelpensionsalter über 63 Jahren liegt. Bei einem Regelpensionsalter von höchstens 63 Jahren (Frauen,
    die bis Ende 1966 geboren sind) ist der Korridor nie früher. -/
theorem korridor_nur_vorteil_fuer_hohes_regelalter (g : Geschlecht) (b : Geburt)
    (h : regelalter g b ≤ 63 * 12) :
    fruehesterMonat .regel g b ≤ fruehesterMonat .korridor g b := by
  simp only [fruehesterMonat, mindestalter]
  omega

/-- Befund (Frage „Wann kann ich in Pension gehen, wenn ich 1965 geboren bin?“): Im Modell erreicht
    eine im März 1965 geborene Frau das Regelpensionsalter (61,5 Jahre) im September 2026, nicht im
    August 2026; eine im Oktober 1965 geborene Frau mit 62 Jahren im Oktober 2027; ein im März 1965
    geborener Mann (65 Jahre) im März 2030. -/
theorem geboren_1965 :
    regelalter .weiblich ⟨1965, 3⟩ = 738 ∧
    fruehesterMonat .regel .weiblich ⟨1965, 3⟩ = datum 2026 9 ∧
    regelalter .weiblich ⟨1965, 10⟩ = 744 ∧
    fruehesterMonat .regel .weiblich ⟨1965, 10⟩ = datum 2027 10 ∧
    fruehesterMonat .regel .maennlich ⟨1965, 3⟩ = datum 2030 3 := by
  decide

/-- Beispiele (Nicht-Leerheit): Anspruch und Nicht-Anspruch bei jeder Pensionsart. Die Grenze ist die
    Geringfügigkeitsgrenze 2026 (59 133 Cent). -/
example :
    -- Frau, März 1965: Regelpension im September 2026 ja, im August 2026 nein
    anspruch .regel .weiblich ⟨1965, 3⟩ 55110 ⟨200, 150, 0⟩ {} (datum 2026 9) = true ∧
    anspruch .regel .weiblich ⟨1965, 3⟩ 55110 ⟨200, 150, 0⟩ {} (datum 2026 8) = false ∧
    -- ohne Mindestversicherungszeit nein
    anspruch .regel .weiblich ⟨1965, 3⟩ 55110 ⟨170, 150, 0⟩ {} (datum 2026 9) = false ∧
    -- Mann, März 1965: Korridor mit 63 (März 2028) mit 504 Monaten ja, mit 503 nein
    anspruch .korridor .maennlich ⟨1965, 3⟩ 55110 ⟨504, 504, 0⟩ {} (datum 2028 3) = true ∧
    anspruch .korridor .maennlich ⟨1965, 3⟩ 55110 ⟨503, 503, 0⟩ {} (datum 2028 3) = false ∧
    -- Korridor mit geringfügigem Einkommen ja, mit mehr nein
    anspruch .korridor .maennlich ⟨1965, 3⟩ 55110 ⟨504, 504, 0⟩ { erwerbseinkommen := 55110 }
      (datum 2028 3) = true ∧
    anspruch .korridor .maennlich ⟨1965, 3⟩ 55110 ⟨504, 504, 0⟩ { erwerbseinkommen := 55111 }
      (datum 2028 3) = false ∧
    -- Schwerarbeit mit 60 (März 2025) mit 540 Monaten und 120 Schwerarbeitsmonaten ja
    anspruch .schwerarbeit .maennlich ⟨1965, 3⟩ 55110 ⟨540, 540, 120⟩ {} (datum 2025 3) = true ∧
    anspruch .schwerarbeit .maennlich ⟨1965, 3⟩ 55110 ⟨540, 540, 119⟩ {} (datum 2025 3) = false := by
  decide

end AustrianLawLean.APG.Pension
