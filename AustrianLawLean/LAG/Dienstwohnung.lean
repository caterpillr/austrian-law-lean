import AustrianLawLean.Grundlagen.Datum

/-!
# Landarbeitsgesetz 2021: Dienstwohnung, Räumung und Vereinbarungsschutz (§§ 20, 21, 55 LAG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 20 (`NOR40232639`), § 21 (`NOR40232640`), § 55 (`NOR40232674`). Alle drei lauten in der
Fassung vom 1. Jänner 2027 gleich; eine kundgemachte künftige Fassung gibt es nicht. Das LAG ist kein Grundsatzgesetz (Begründung im Dateikopf von `LAG.Arbeitszeit`); es gibt keine
Landes-Ausführungsgesetze zu modellieren. Die Verfahren vor der Bezirksverwaltungsbehörde (§ 20 Abs 4) und dem Exekutionsgericht liegen in der Vollziehung der Länder und der Gerichte und sind nicht modelliert.

Zitate:
* **§ 20 Abs 1 LAG:** „Wird als Teil der Naturalentlohnung auch eine Wohnung zur Verfügung gestellt, so muss die bereitgestellte Wohnung den Forderungen der Gesundheit und der Integrität und
  Würde sowie den baupolizeilichen Vorschriften entsprechen. In Kellerräumen oder Ställen dürfen keine Wohnungen errichtet werden.“
* **§ 21 Abs 1 LAG:** „Arbeitnehmerinnen und Arbeitnehmer, die keinen eigenen Haushalt führen, haben ihre Dienstwohnung binnen einem Monat nach Beendigung des Arbeitsverhältnisses zu räumen.“
* **§ 21 Abs 2 LAG:** „Arbeitnehmerinnen und Arbeitnehmer mit eigenem Haushalt haben ihre Dienstwohnung binnen drei Monaten nach Beendigung des Arbeitsverhältnisses zu räumen. Stirbt die
  Arbeitnehmerin bzw. der Arbeitnehmer, so haben die hinterbliebenen Familienangehörigen, die im gemeinsamen Haushalt lebten, die Wohnung binnen drei Monaten zu räumen.“
* **§ 21 Abs 3 LAG:** „Das Exekutionsgericht hat den Verpflichteten einen Aufschub der zwangsweisen Räumung von höchstens drei Monaten zu bewilligen, wenn diese sonst der Gefahr der
  Obdachlosigkeit ausgesetzt wären.“
* **§ 21 Abs 5 LAG:** „Kranke Arbeitnehmerinnen und Arbeitnehmer sowie Arbeitnehmerinnen während der Schutzfrist (§§ 170 Abs. 1 und 172 Abs. 1) dürfen bei Beendigung des Arbeitsverhältnisses erst dann
  durch Zwangsvollstreckung zur Räumung der Wohnung verhalten werden, wenn sie die Wohnung laut ärztlichem Zeugnis ohne Gefährdung ihrer Gesundheit oder der Gesundheit des Kindes verlassen können.“
* **§ 55 LAG:** „Vereinbarungen über den Anspruch der Arbeitnehmerin bzw. des Arbeitnehmers auf eine beigestellte Dienstwohnung oder sonstige Unterkunft können während der Dauer des Kündigungs- und
  Entlassungsschutzes gemäß den §§ 40 und 50 nur vor Gericht nach vorangegangener Rechtsbelehrung der Arbeitnehmerin bzw. des Arbeitnehmers getroffen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "LAG 2021 §20"` (Justiz): 0 Treffer; ebenso zu § 21 und § 55 über die Abfrage `"LAG"` (20 Treffer, keiner zur Dienstwohnung). Keine Rechtsprechung im Modell.

## Befunde

* **Ein Monat oder drei Monate (`raeumung_grenzen`):** Ohne eigenen Haushalt ein Monat, mit eigenem Haushalt drei Monate nach Beendigung des Arbeitsverhältnisses; die Frist endet am Tag gleicher Benennung (Lesart,
  Annahme 1). Wer am 31. 1. 2027 endet, muss bis zum 28. 2. 2027 geräumt haben (Klemmregel); am 1. 3. 2027 ist die Frist abgelaufen.
* **Tod ohne gemeinsamen Haushalt ist nicht geregelt (`raeumung_tod`):** § 21 Abs 2 Satz 2 nennt nur Hinterbliebene, die im gemeinsamen Haushalt lebten. Für andere Hinterbliebene sagt das
  Gesetz in diesem Satz nichts; das Modell liefert dann `nichtGeregelt` und nicht „keine Frist“.
* **Ein Aufschub von höchstens drei Monaten, nur bei Gefahr der Obdachlosigkeit (`aufschub_grenzen`):** Der Wortlaut „höchstens“ ist die Obergrenze; § 21 Abs 3 sagt, das Exekutionsgericht „hat“ den Aufschub „zu bewilligen“, wenn die
  Gefahr der Obdachlosigkeit besteht (kein „kann“). Wie lange (bis zur Obergrenze) und ob die Gefahr vorliegt, ist nicht modelliert; nur die Grenze wird geprüft. Das „kann“ steht in Abs 4 (weiterer Aufschub für Hinterbliebene).
* **Kranke und Frauen in der Schutzfrist (`zwangsraeumung_grenzen`):** Zwangsvollstreckung erst mit ärztlichem Zeugnis, dass sie die Wohnung ohne Gefährdung verlassen können.
* **Vereinbarungen im Schutzzeitraum nur vor Gericht (`vereinbarung_55_grenzen`):** § 55 verlangt vor Gericht und nach Rechtsbelehrung; für Vereinbarungen außerhalb des Schutzzeitraums sagt § 55 nichts.
* **Keller und Ställe (`ort_grenzen`):** § 20 Abs 1 verbietet dort Wohnungen; ein anderer Ort ist damit nicht schon erlaubt, es gelten Gesundheit, Würde und baupolizeiliche Vorschriften.

## Annahmen und Lesarten

1. **Fristende:** „binnen einem Monat“ und „binnen drei Monaten nach Beendigung“ werden nach der Lesart des § 902 Abs 2 ABGB gerechnet (Tag gleicher Benennung, `Datum.plusMonate` mit Klemmregel); das LAG
   ordnet keine Fristberechnung an.
2. **Ob ein Haushalt „eigen“ ist** und ob Hinterbliebene „im gemeinsamen Haushalt lebten“, sind Eingaben.
3. **Schutzzeitraum nach § 55** (Dauer des Kündigungs- und Entlassungsschutzes nach den §§ 40 und 50) ist Eingabe; die §§ 40 und 50 sind nicht gelesen.

## Nicht modelliert

* Die Anforderungen an die Wohnung im Einzelnen (§ 20 Abs 1 Satz 1 und 3 bis Abs 3: Gesundheit, Würde, Einrichtung, Beleuchtung und Beheizung, Familienwohnungen), das Verfahren nach § 20 Abs 4 (Land- und Forstwirtschaftsinspektion,
  Bezirksverwaltungsbehörde), weiterer Aufschub für Hinterbliebene tödlich Verunglückter (§ 21 Abs 4, dort „kann“), Wirtschaftsgebäude (§ 21 Abs 6), Mietrecht und die Anwendung des Mietrechtsgesetzes, die Verrechnung der Wohnung
  als Naturalentlohnung und die Rechtsfolge einer Vereinbarung außerhalb von § 55 im Einzelnen.

* `@nicht-modelliert 20011524/p20/abs1/satz1: Wohnung muss den baulichen und gesundheitlichen Anforderungen genügen, Wertung ohne Rechengröße`
* `@nicht-modelliert 20011524/p20/abs1/satz3: Vorsorge für sanitäre Anlagen, ohne Rechtsfolge hier`
* `@nicht-modelliert 20011524/p20/abs1/satz4: getrennte Unterbringung nach Geschlechtern, Verhaltenspflicht ohne Rechengröße`
* `@nicht-modelliert 20011524/p20/abs2: Einrichtung, Beleuchtung und Beheizung; Pflichten ohne Rechengröße`
* `@nicht-modelliert 20011524/p20/abs3: geeignete Familienwohnungen für Verheiratete, Verpartnerte und Lebensgefährten, ausreichend nach Kinderzahl; Pflicht ohne Rechengröße`
* `@nicht-modelliert 20011524/p20/abs4: Eingreifen der Land- und Forstwirtschaftsinspektion, Behördenhandeln`
* `@nicht-modelliert 20011524/p21/abs4: weiterer Räumungsaufschub für Hinterbliebene tödlich Verunglückter kann bewilligt werden, ohne Höchstdauer`
* `@nicht-modelliert 20011524/p21/abs6: der Aufschub nach Abs 1 bis 5 gilt auch für benutzte Wirtschaftsgebäude; dieselbe Rechnung`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 20, 21, 55 LAG (Dienstwohnung, Räumungsfristen, Vereinbarungen im Schutzzeitraum) | `raeumung_grenzen`, `raeumung_tod`, `aufschub_grenzen`, `vereinbarung_55_grenzen`

namespace AustrianLawLean.LAG.Dienstwohnung

open AustrianLawLean.Grundlagen

/-! ### § 20: Ort der Wohnung -/

/-- Ort einer als Dienstwohnung bereitgestellten Räumlichkeit. -/
inductive Ort where
  | wohngebaeude | keller | stall
  deriving DecidableEq, Repr

/-- Ergebnis der Frage nach dem Ort (§ 20 Abs 1 Satz 2). -/
inductive Eignung where
  /-- Ausgeschlossen: Keller und Ställe. -/
  | ausgeschlossen
  /-- Nicht schon durch Satz 2 ausgeschlossen; die übrigen Anforderungen des § 20 (Gesundheit, Würde, Bauvorschriften) sind nicht geprüft. -/
  | nichtAusgeschlossen
  deriving DecidableEq, Repr

/-- § 20 Abs 1 Satz 2 LAG: In Kellerräumen oder Ställen dürfen keine Wohnungen errichtet werden.
    @key 20011524/p20/abs1/satz2 -/
def eignung (o : Ort) : Eignung := match o with
  | .keller | .stall => .ausgeschlossen
  | .wohngebaeude => .nichtAusgeschlossen

/-- Befund (§ 20 Abs 1, beide Ausgänge): Keller und Stall sind ausgeschlossen, ein Wohngebäude ist nur „nicht ausgeschlossen“ (nicht „erlaubt“). -/
theorem ort_grenzen :
    eignung .keller = .ausgeschlossen ∧ eignung .stall = .ausgeschlossen ∧ eignung .wohngebaeude = .nichtAusgeschlossen := by decide

/-! ### § 21: Räumung -/

/-- Ergebnis der Frage nach der Räumungsfrist. -/
inductive Raeumung where
  /-- Zu räumen binnen so vielen Monaten nach Beendigung des Arbeitsverhältnisses. -/
  | binnenMonaten (n : Nat)
  /-- Die Bestimmung sagt für diesen Fall nichts (Tod, Hinterbliebene außerhalb des gemeinsamen Haushalts). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 21 Abs 1 und 2 LAG: Räumungsfrist in Monaten. Bei Tod nur für Familienangehörige im gemeinsamen Haushalt (drei Monate), sonst nichts geregelt.
    @key 20011524/p21/abs1
    @key 20011524/p21/abs2/satz1
    @key 20011524/p21/abs2/satz2 -/
def raeumungsfrist (tod : Bool) (eigenerHaushalt hinterbliebeneImGemeinsamenHaushalt : Bool) : Raeumung :=
  if tod then (if hinterbliebeneImGemeinsamenHaushalt then .binnenMonaten 3 else .nichtGeregelt)
  else if eigenerHaushalt then .binnenMonaten 3 else .binnenMonaten 1

/-- Befund (§ 21 Abs 1, 2, alle Ausgänge): ohne eigenen Haushalt ein Monat, mit drei, Tod mit gemeinsamem Haushalt der Hinterbliebenen drei, sonst nicht geregelt. -/
theorem raeumung_tod :
    raeumungsfrist false false false = .binnenMonaten 1 ∧ raeumungsfrist false true false = .binnenMonaten 3 ∧
    raeumungsfrist true false true = .binnenMonaten 3 ∧ raeumungsfrist true false false = .nichtGeregelt := by decide

/-- Letzter Tag der Räumungsfrist nach der Lesart des § 902 Abs 2 ABGB (Annahme 1); `nichtGeregelt` hat kein Ende. -/
def raeumungEnde (beendigung : Datum) (r : Raeumung) : Option Datum :=
  match r with
  | .binnenMonaten n => some (beendigung.plusMonate n)
  | .nichtGeregelt => none

/-- Ist die Räumungsfrist am `stichtag` abgelaufen? Bei `nichtGeregelt` liefert das Modell `none`, nicht `false`. -/
def raeumungFristAbgelaufen (beendigung stichtag : Datum) (r : Raeumung) : Option Bool :=
  (raeumungEnde beendigung r).map (fun e => Datum.lt e stichtag)

/-- Befund (§ 21 Abs 1, 2, beidseitig am Fristende): Beendigung 31. 1. 2027, ein Monat: Frist bis 28. 2. 2027 (Klemmregel), am 1. 3. 2027 abgelaufen; drei Monate: bis 30. 4. 2027 noch nicht, am 1. 5. 2027 abgelaufen;
    ohne Regelung `none`. -/
theorem raeumung_grenzen :
    raeumungFristAbgelaufen ⟨2027, 1, 31⟩ ⟨2027, 2, 28⟩ (.binnenMonaten 1) = some false ∧
    raeumungFristAbgelaufen ⟨2027, 1, 31⟩ ⟨2027, 3, 1⟩ (.binnenMonaten 1) = some true ∧
    raeumungFristAbgelaufen ⟨2027, 1, 31⟩ ⟨2027, 4, 30⟩ (.binnenMonaten 3) = some false ∧
    raeumungFristAbgelaufen ⟨2027, 1, 31⟩ ⟨2027, 5, 1⟩ (.binnenMonaten 3) = some true ∧
    raeumungFristAbgelaufen ⟨2027, 1, 31⟩ ⟨2027, 5, 1⟩ .nichtGeregelt = none := by decide +kernel

/-- Befund (§ 21 Abs 1, 2): Die Frist mit eigenem Haushalt ist nie kürzer als ohne (Monate: 3 gegen 1), außer bei Tod, wo dies nicht verglichen wird. -/
theorem eigener_haushalt_nie_kuerzer :
    ∀ n m, raeumungsfrist false false false = .binnenMonaten n → raeumungsfrist false true false = .binnenMonaten m → n ≤ m := by
  intro n m h1 h2
  simp [raeumungsfrist] at h1 h2
  omega

/-- § 21 Abs 3 LAG: Kann das Exekutionsgericht einen Aufschub der zwangsweisen Räumung von `monate` Monaten bewilligen? Nur bei Gefahr der Obdachlosigkeit, höchstens drei Monate. Bei Gefahr der
    Obdachlosigkeit „hat“ das Gericht nach dem Wortlaut „zu bewilligen“ (zwingend, die Dauer bis zur Obergrenze ist nicht modelliert); das Ergebnis sagt nur, ob die Grenze eingehalten ist.
    @key 20011524/p21/abs3 -/
def aufschubInnerhalbDerGrenze (gefahrObdachlosigkeit : Bool) (monate : Nat) : Bool := gefahrObdachlosigkeit && decide (monate ≤ 3)

/-- Befund (§ 21 Abs 3, beidseitig): drei Monate bei Gefahr innerhalb der Grenze, vier nicht, ohne Gefahr kein Aufschub nach dieser Bestimmung. -/
theorem aufschub_grenzen :
    aufschubInnerhalbDerGrenze true 3 = true ∧ aufschubInnerhalbDerGrenze true 4 = false ∧ aufschubInnerhalbDerGrenze false 1 = false := by decide

/-- § 21 Abs 5 LAG: Darf zwangsweise geräumt werden? Kranke und Arbeitnehmerinnen in der Schutzfrist erst, wenn laut ärztlichem Zeugnis das Verlassen ohne Gefährdung möglich ist. Für alle anderen sagt
    Abs 5 nichts; das Ergebnis `true` heißt nur: nicht durch Abs 5 gesperrt.
    @key 20011524/p21/abs5 -/
def nichtDurchAbs5Gesperrt (krankOderSchutzfrist zeugnisOhneGefaehrdung : Bool) : Bool := !krankOderSchutzfrist || zeugnisOhneGefaehrdung

/-- Befund (§ 21 Abs 5, alle Fälle): Kranke ohne Zeugnis gesperrt, mit Zeugnis nicht gesperrt; Gesunde nicht gesperrt. -/
theorem zwangsraeumung_grenzen :
    nichtDurchAbs5Gesperrt true false = false ∧ nichtDurchAbs5Gesperrt true true = true ∧ nichtDurchAbs5Gesperrt false false = true := by decide

/-! ### § 55: Vereinbarungen über die Dienstwohnung -/

/-- Ergebnis der Frage nach einer Vereinbarung über Dienstwohnung oder Unterkunft. -/
inductive Vereinbarung where
  /-- Nicht von § 55 erfasst (außerhalb des Schutzzeitraums); andere Bestimmungen können sie regeln. -/
  | nichtVonParagraph55Erfasst
  /-- Im Schutzzeitraum: Voraussetzungen des § 55 erfüllt (vor Gericht, nach Rechtsbelehrung). -/
  | nachParagraph55Moeglich
  /-- Im Schutzzeitraum, aber nicht vor Gericht oder ohne Rechtsbelehrung: nach § 55 nicht möglich (die Rechtsfolge im Einzelnen nicht modelliert). -/
  | nachParagraph55NichtMoeglich
  deriving DecidableEq, Repr

/-- § 55 LAG: Vereinbarungen über Dienstwohnung oder Unterkunft während des Kündigungs- und Entlassungsschutzes (`imSchutzzeitraum`, Annahme 3) nur vor Gericht nach Rechtsbelehrung.
    @key 20011524/p55/t1 -/
def vereinbarung (imSchutzzeitraum vorGericht rechtsbelehrung : Bool) : Vereinbarung :=
  if !imSchutzzeitraum then .nichtVonParagraph55Erfasst
  else if vorGericht && rechtsbelehrung then .nachParagraph55Moeglich else .nachParagraph55NichtMoeglich

/-- Befund (§ 55, alle Ausgänge): Außerhalb des Schutzzeitraums nicht erfasst; innerhalb nur mit Gericht und Rechtsbelehrung; fehlt eines von beiden, nicht möglich. -/
theorem vereinbarung_55_grenzen :
    vereinbarung false false false = .nichtVonParagraph55Erfasst ∧ vereinbarung true true true = .nachParagraph55Moeglich ∧
    vereinbarung true true false = .nachParagraph55NichtMoeglich ∧ vereinbarung true false true = .nachParagraph55NichtMoeglich := by decide

/-- Befund (§ 55): Im Schutzzeitraum ist eine Vereinbarung nach § 55 nur möglich, wenn beides vorliegt. -/
theorem vereinbarung_nur_mit_gericht_und_belehrung (g r : Bool) :
    vereinbarung true g r = .nachParagraph55Moeglich ↔ (g = true ∧ r = true) := by
  cases g <;> cases r <;> simp [vereinbarung]

end AustrianLawLean.LAG.Dienstwohnung
