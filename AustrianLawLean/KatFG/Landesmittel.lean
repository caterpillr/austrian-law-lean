import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.KatFG.Verteilung

/-!
# Katastrophenfonds: Landesstraßen (§ 5a), Rücklage (§ 5 Abs 1) und Feuerwehr-Zuschuss nach Volkszahl (§ 5b KatFG 1996)

Fassung: RIS, geltende Fassung vom 13. Dezember 2026. Katastrophenfondsgesetz 1996 (Gesetzesnummer 10005030): § 3 (`NOR40263050`), § 5 (`NOR40263051`), § 5a (`NOR40094194`), § 5b (`NOR40245806`).

Zitate:
* **§ 3 Z 1 letzter Satz KatFG:** „Fondsmittel für die Behebung von Schäden an Straßen, die mit Wirkung vom 1. April 2002 oder zu einem späteren Zeitpunkt vom Bund an die Länder übertragen wurden, werden ausschließlich gemäß § 5a gewährt.“
* **§ 5 Abs 1 KatFG:** „Nicht durch Zahlungen in Anspruch genommene Mittel des Katastrophenfonds sind jährlich einer Rücklage zuzuführen. Die Rücklage wird gebildet aus vorhandenen Rücklagemitteln des Vorjahres und den sich jährlich
  bildenden Reserven. Die Höhe der Rücklage ist mit insgesamt 30 Millionen Euro begrenzt. Darüber hinaus vorhandene Mittel sind gemäß § 48 Abs. 1 des Bundeshaushaltsgesetzes 2013, BGBl. I Nr. 139/2009, zu verwenden.“
* **§ 5a Abs 1 bis 4 KatFG:** „(1) Ab dem Jahr 2008 sind 10 Millionen Euro jährlich für die zusätzliche Finanzierung von Maßnahmen zur Beseitigung von außergewöhnlichen Schäden an Straßen, die mit Wirkung vom 1. April 2002
  oder zu einem späteren Zeitpunkt vom Bund an die Länder übertragen wurden, zu verwenden. Anzuerkennen sind nur Schäden, die ab dem 1. Jänner 2005 entstanden sind. (2) Die Fondsmittel betragen 50 vH der Bemessungsgrundlagen.
  (3) Bemessungsgrundlagen sind die Ausgaben der Länder für die Beseitigung der Schäden, soweit sie den Sockelbetrag des Landes übersteigen. Der Sockelbetrag beträgt 12 Millionen Euro jährlich, wovon auf die Länder folgende
  Anteile entfallen: Burgenland 3,4 vH Kärnten 15,2 vH Niederösterreich 17,0 vH Oberösterreich 6,0 vH Salzburg 6,0 vH Steiermark 21,0 vH Tirol 30,1 vH Vorarlberg 1,3 vH Wien 0,0 vH Der Sockelbetrag bezieht sich auf die Ausgaben
  eines Landes für die Beseitigung der Schäden eines Jahres, unabhängig davon, in welchen Jahren die Ausgaben getätigt werden. (4) Wenn die vorhandenen Mittel nicht für einen Ersatz in dieser Höhe ausreichen, sind die Ersätze
  gleichmäßig zu kürzen und die nicht berücksichtigten Bemessungsgrundlagen auf den nächsten Zahlungstermin vorzutragen.“
* **§ 5b Abs 1 und 2 KatFG:** „(1) Ab dem Jahr 2022 erhalten die Länder jährlich einen Zuschuss in Höhe von 20 Millionen Euro für die Finanzierung von Investitionen der Feuerwehren, wobei diese Mittel vor allem für den
  Ankauf von Einsatzfahrzeugen zu verwenden sind. (2) Die Mittel sind den einzelnen Ländern nach der Volkszahl zur Verfügung zu stellen.“
* **§ 5b Abs 3 KatFG (Voraussetzung, nur vergröbert modelliert):** „Voraussetzung für die Gewährung des Zuschusses ist ein Nachweis des Landes, dass die Erträge aus der Feuerschutzsteuer vorwiegend für Zwecke der Feuerwehren verwendet werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen wie im Modul `KatFG.Verteilung` (`ris.py judikatur "KatFG 1996"`: `Vwgh` 5 Treffer gesichtet, darunter keiner zu §§ 5, 5a, 5b; `Justiz` 0 Treffer). Es gibt keine Entscheidung zu § 5a, zur Rücklage oder zu § 5b.
Der Rechtssatz VwGH 2006/17/0381 (`ECLI:AT:VWGH:2007:2006170381.X01`), das KatFG regle »nur die Bereitstellung von Finanzmitteln durch den Bund«, passt zum Zuschnitt: § 5a regelt die Mittel zwischen Bund und Ländern, nicht den Anspruch eines Geschädigten.

## Modellannahmen

* Beträge in Cent; „12 Millionen Euro“ sind 1 200 000 000 Cent, „10 Millionen Euro“ 1 000 000 000 Cent, „30 Millionen Euro“ 3 000 000 000 Cent.
* Die Sockelanteile stehen in Promille (3,4 vH sind 34 Promille). Sie ergeben 1 000 Promille (`sockel_anteile_summe`), und jeder Sockelbetrag ist ganzzahlig in Cent.

## Lesarten

* **Lesart 1 (Hälfte):** Die Fondsmittel betragen „50 vH der Bemessungsgrundlagen“. Das Modell rundet die Hälfte auf volle Cent ab (`ersatz`).
* **Lesart 2 (gleichmäßige Kürzung):** „Gleichmäßig zu kürzen“ lese das Modell als gleichen Prozentsatz für alle Länder (Ersatz mal Mittel durch Summe der Ersätze, abgerundet). Der Wortlaut nennt den Maßstab nicht (`gekuerzt`).
* **Lesart 3 (Rücklage):** Die Zuführung ist die Summe aus dem Vorjahresstand und der Reserve des Jahres, der übersteigende Betrag ist nach § 48 Abs 1 BHG 2013 zu verwenden (Inhalt dort nicht gelesen), er bleibt nicht in der Rücklage (`ruecklageNach`, `ueberschuss`). Die gesondert geführte Rücklage nach § 5a Abs 5 ist nicht modelliert.
* **Lesart 4 (Sockel pro Schadensjahr):** Der Sockelbetrag bezieht sich nach dem Wortlaut auf die Ausgaben für die Schäden „eines Jahres“; das Modell rechnet pro Land und Schadensjahr getrennt (Eingabe `ausgaben`).

## Befunde

* **Wien hat keinen Sockelbetrag, alle seine Ausgaben sind Bemessungsgrundlage (`wien_ohne_sockel`):** 0,0 vH Sockelanteil. Die Sockelbeträge der neun Länder ergeben genau 12 Millionen Euro (`sockel_summe`).
* **Für Straßen, die seit dem 1. April 2002 an ein Land übertragen wurden, kommen Fondsmittel nach § 3 Z 1 nie in Betracht (`uebertragene_strasse_nie_z1`):** § 3 Z 1 letzter Satz sagt, die Fondsmittel für solche Straßen würden „ausschließlich gemäß § 5a“ gewährt, und § 5a Abs 1 Satz 2 erkennt nur Schäden ab dem 1. Jänner 2005 an. Entstand der Schaden vor dem 1. Jänner 2005, ergibt das Zusammenlesen
  weder eine Quelle nach § 5a noch nach § 3 Z 1 (`keineMittelNach5aOderZ1`; Lesart: der Wortlaut „ausschließlich gemäß § 5a“ schließt Z 1 aus). Der Satz beweist nur den Ausschluss von Z 1, nicht, dass das Land aus anderen Quellen nichts bekommt.
* **Kürzung hält die Mittel ein (`gekuerzt_summe_le`):** Reichen die 10 Millionen Euro nicht, ist die Summe der gekürzten Ersätze nie höher als die Mittel; ein Land mit größerem Ersatz bekommt nie weniger als ein Land mit kleinerem (`gekuerzt_mono`).
* **Die Rücklage ist nie über 30 Millionen Euro und verliert nichts (`ruecklage_summe`; nur die Grundregel des § 5 Abs 1 Satz 3, ohne die Erhöhung der Grenze für 2004 nach § 5 Abs 2a und ohne die gesondert geführte Rücklage nach § 5a Abs 5):** Rücklage und Überschuss ergeben zusammen genau Vorjahresrücklage plus Reserve.
* **Der Feuerwehr-Zuschuss nach Volkszahl gibt nie mehr aus als die 20 Millionen Euro (`volkszahl_summe_le`).**

## Nicht modelliert

* Der Zeitbezug: Nach § 7 Abs 2g treten der Einleitungssatz des § 3, § 3 Z 1 letzter Satz und § 5a erst am 1. Jänner 2008 in Kraft, § 5a Abs 1 sagt „Ab dem Jahr 2008“, § 5b „Ab dem Jahr 2022“; `fondsquelle` und `zuschussVolkszahl` haben kein Jahr als Eingabe und gelten für die Fassung ab 2022. Ebenso § 5 Abs 2a (Erhöhung der Rücklagengrenze für 2004).
* Die Vorschüsse (§ 4), die Rücklage nach § 5a Abs 5 und der Vortrag der nicht berücksichtigten Bemessungsgrundlagen auf den nächsten Zahlungstermin (§ 5a Abs 4): Das Modell gibt den gekürzten Ersatz und sonst nichts aus.
* Was ein „außergewöhnlicher Schaden“ an einer Straße ist, wann eine Straße „vom Bund an die Länder übertragen“ ist und die Abwicklung durch den Bundesminister für Finanzen (Anmeldefristen, Zahlungstermine).
* Die Voraussetzung des § 5b Abs 3 nur vergröbert (Nachweis, dass die Erträge aus der Feuerschutzsteuer „vorwiegend für Zwecke der Feuerwehren“ verwendet werden; zitiert in `NOR40245806`, abgekürzt, `zuschussMitNachweis` ist deshalb eine Vereinfachung, kein Abbild des Absatzes): Der Parameter `nachweis` fasst Tatfrage (Nachweis erbracht) und Wertung („vorwiegend“) in einer `Wertung` zusammen; `nein` kann beides bedeuten.
* Die Verwendung der Rücklage nach § 5 Abs 2 bis 4. Die Erhöhung nach § 5 Abs 2b ab 2024 steht in
  `KatFG.Feuerwehr2024`.
* § 6 (Ermächtigung, Ende 1995 bestehende Rücklagen aufzulösen): eine einmalige Übergangsregel, ohne Einfluss auf die Rücklage nach § 5 Abs 1.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3 Z 1, 5, 5a, 5b KatFG 1996 | `sockel_summe`, `gekuerzt_summe_le`, `uebertragene_strasse_nie_z1`, `ruecklage_summe`

namespace AustrianLawLean.KatFG.Landesmittel

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Sockelbetrag und Bemessungsgrundlage (§ 5a Abs 2 und 3) -/

/-- Die neun Länder. -/
inductive Land where
  | burgenland | kaernten | niederoesterreich | oberoesterreich | salzburg | steiermark | tirol | vorarlberg | wien
  deriving DecidableEq, Repr

/-- Alle neun Länder. -/
def alleLaender : List Land :=
  [.burgenland, .kaernten, .niederoesterreich, .oberoesterreich, .salzburg, .steiermark, .tirol, .vorarlberg, .wien]

/-- Der Sockelanteil eines Landes in Promille, **§ 5a Abs 3 KatFG**: Burgenland 3,4 vH, Kärnten 15,2 vH, Niederösterreich 17,0 vH, Oberösterreich 6,0 vH, Salzburg 6,0 vH, Steiermark 21,0 vH, Tirol 30,1 vH, Vorarlberg 1,3 vH, Wien 0,0 vH. -/
def sockelPromille : Land → Nat
  | .burgenland => 34 | .kaernten => 152 | .niederoesterreich => 170 | .oberoesterreich => 60 | .salzburg => 60
  | .steiermark => 210 | .tirol => 301 | .vorarlberg => 13 | .wien => 0

/-- **Satz (Sockelanteile ergeben 100 vH):** Die neun Anteile ergeben 1 000 Promille. Eigenschaft der Zahlen, nicht Satz des Gesetzes. -/
theorem sockel_anteile_summe : (alleLaender.map sockelPromille).sum = 1000 := by decide

/-- Der Sockelbetrag eines Landes in Cent: „Der Sockelbetrag beträgt 12 Millionen Euro jährlich, wovon auf die Länder folgende Anteile entfallen“ (**§ 5a Abs 3 KatFG**), 1 200 000 000 Cent mal Promille durch 1 000. -/
def sockelCent (l : Land) : Nat := 1200000000 * sockelPromille l / 1000

/-- **Satz (Sockelbeträge ergeben genau 12 Millionen Euro):** Die Summe der neun Sockelbeträge ist 1 200 000 000 Cent; jeder Betrag ist ohne Rest berechnet. -/
theorem sockel_summe : (alleLaender.map sockelCent).sum = 1200000000 ∧
    ∀ l, l ∈ alleLaender → 1200000000 * sockelPromille l % 1000 = 0 := by
  refine ⟨by decide, ?_⟩
  intro l hl
  cases l <;> decide

/-- Die Bemessungsgrundlage in Cent: die Ausgaben eines Landes für die Beseitigung der Schäden eines Jahres, „soweit sie den Sockelbetrag des Landes übersteigen“ (**§ 5a Abs 3 KatFG**). -/
def bemessung (l : Land) (ausgaben : Nat) : Nat := ausgaben - sockelCent l

/-- Die Fondsmittel für ein Land in Cent: „50 vH der Bemessungsgrundlagen“ (**§ 5a Abs 2 KatFG**), Lesart 1: abgerundet. -/
def ersatz (l : Land) (ausgaben : Nat) : Nat := bemessung l ausgaben / 2

/-- **Satz (Sockel scharf):** Bei Ausgaben bis zum Sockelbetrag ist die Bemessungsgrundlage 0, jeder Cent darüber zählt. Beispiel Burgenland: Sockel 3,4 vH von 12 Millionen Euro, also 408 000 Euro (40 800 000 Cent). -/
theorem sockel_grenze_burgenland :
    sockelCent .burgenland = 40800000 ∧ bemessung .burgenland 40800000 = 0 ∧ bemessung .burgenland 40800001 = 1 ∧
    ersatz .burgenland 40800002 = 1 ∧ ersatz .burgenland 40800001 = 0 := by decide

/-- **Satz (Wien ohne Sockel):** Wien hat den Sockelbetrag 0; seine Ausgaben sind voll Bemessungsgrundlage, der Ersatz ist die Hälfte (abgerundet). -/
theorem wien_ohne_sockel (a : Nat) : sockelCent .wien = 0 ∧ bemessung .wien a = a ∧ 2 * ersatz .wien a ≤ a ∧ a ≤ 2 * ersatz .wien a + 1 := by
  have h0 : sockelCent .wien = 0 := by decide
  refine ⟨h0, ?_, ?_, ?_⟩ <;> simp only [bemessung, ersatz, h0] <;> omega

/-- **Satz (Ersatz ist die Hälfte, abgerundet):** `2 * ersatz ≤ Bemessungsgrundlage ≤ 2 * ersatz + 1` für jedes Land. -/
theorem ersatz_haelfte (l : Land) (a : Nat) : 2 * ersatz l a ≤ bemessung l a ∧ bemessung l a ≤ 2 * ersatz l a + 1 := by
  unfold ersatz
  omega

/-- **Satz (Monotonie):** Mehr Ausgaben ergeben nie weniger Ersatz. -/
theorem ersatz_mono (l : Land) {a b : Nat} (h : a ≤ b) : ersatz l a ≤ ersatz l b := by
  unfold ersatz bemessung
  omega

/-! ## Kürzung bei zu geringen Mitteln (§ 5a Abs 4) -/

/-- Der gekürzte Ersatz in Cent, **§ 5a Abs 4 KatFG**: „Wenn die vorhandenen Mittel nicht für einen Ersatz in dieser Höhe ausreichen, sind die Ersätze gleichmäßig zu kürzen“. `summe` ist die Summe der Ersätze aller Länder,
    `mittel` die vorhandenen Mittel. Lesart 2: gleicher Satz für alle. -/
def gekuerzt (e summe mittel : Nat) : Nat :=
  if summe ≤ mittel then e else e * mittel / summe

/-- Hilfssatz: Abgerundete Anteile einer Zerlegung von `s` geben zusammen nicht mehr als das Ganze `t`. -/
theorem summe_anteile_le (t s : Nat) (vs : List Nat) (hs : 0 < s) (hsum : vs.sum = s) :
    (vs.map fun v => t * v / s).sum ≤ t := by
  have key : ∀ l : List Nat, ((l.map fun v => t * v / s).sum) * s ≤ t * l.sum := by
    intro l
    induction l with
    | nil => simp
    | cons a r ih =>
      simp only [List.map_cons, List.sum_cons]
      have h1 : (t * a / s) * s ≤ t * a := Nat.div_mul_le_self _ _
      rw [Nat.add_mul, Nat.mul_add]
      exact Nat.add_le_add h1 ih
  have := key vs
  rw [hsum] at this
  exact Nat.le_of_mul_le_mul_right this hs

/-- **Satz (Kürzung hält die Mittel ein):** Sind die Ersätze der Länder `es` mit positiver Summe, ist die Summe der gekürzten Ersätze nie höher als die Mittel; reichen die Mittel für alle Ersätze, bleibt jeder Ersatz gleich. -/
theorem gekuerzt_summe_le (es : List Nat) (mittel : Nat) (hpos : 0 < es.sum) :
    (es.map fun e => gekuerzt e es.sum mittel).sum ≤ mittel ∧
    (es.sum ≤ mittel → (es.map fun e => gekuerzt e es.sum mittel) = es) := by
  by_cases h : es.sum ≤ mittel
  · have hm : (es.map fun e => gekuerzt e es.sum mittel) = es := by simp [gekuerzt, h]
    exact ⟨by rw [hm]; exact h, fun _ => hm⟩
  · refine ⟨?_, fun h' => absurd h' h⟩
    have := summe_anteile_le mittel es.sum es hpos rfl
    simpa [gekuerzt, h] using (by simpa [Nat.mul_comm] using this)

/-- **Satz (Monotonie der Kürzung):** Ein größerer Ersatz wird nie auf weniger gekürzt als ein kleinerer (gleiche Summe und Mittel). -/
theorem gekuerzt_mono {e e' : Nat} (summe mittel : Nat) (h : e ≤ e') : gekuerzt e summe mittel ≤ gekuerzt e' summe mittel := by
  unfold gekuerzt
  by_cases h1 : summe ≤ mittel
  · simp [h1, h]
  · simp only [h1, ite_false]
    exact Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-- **Beispiel (Rechnung):** Ersätze von 6 Millionen und 6 Millionen Euro (zusammen 12 Millionen) bei 10 Millionen Euro Mitteln werden auf je 5 Millionen Euro gekürzt (600 000 000 Cent auf 500 000 000 Cent); reichen die Mittel genau (Summe gleich Mittel), bleibt der Ersatz ungekürzt. -/
theorem beispiel_kuerzung :
    gekuerzt 600000000 1200000000 1000000000 = 500000000 ∧ gekuerzt 600000000 1000000000 1000000000 = 600000000 := by decide

/-! ## Straßenschäden: nur nach § 5a und nur ab 2005 -/

/-- Woher Fondsmittel für den Schaden an einer Landesstraße kommen können. -/
inductive Fondsquelle where
  /-- Die Straße wurde seit 1. April 2002 an das Land übertragen und der Schaden ist ab 1. Jänner 2005 entstanden: nur nach § 5a. -/
  | nurParagraph5a
  /-- Die Straße wurde seit 1. April 2002 übertragen, der Schaden ist vor 2005 entstanden: § 5a erkennt ihn nicht an (Abs 1 Satz 2) und § 3 Z 1 ist ausgeschlossen (letzter Satz); das ist
      alles, was der Name sagt. Ob das Land aus einer anderen Quelle etwas bekommt, sagt das Modell nicht (Fassung ab 2008, siehe „Nicht modelliert“). -/
  | keineMittelNach5aOderZ1
  /-- Die Straße wurde nicht seit 1. April 2002 übertragen: § 5a gilt nicht; § 3 Z 1 gilt nach seinen Voraussetzungen. -/
  | nachZ1
  deriving DecidableEq, Repr

/-- Die Quelle der Fondsmittel für einen Straßenschaden, **§ 3 Z 1 letzter Satz und § 5a Abs 1 KatFG**. `uebertragung` ist das Datum der Übertragung vom Bund an das Land (Wirkung), `schaden` der Tag der Entstehung des Schadens. -/
def fondsquelle (uebertragung schaden : Datum) : Fondsquelle :=
  if Datum.le ⟨2002, 4, 1⟩ uebertragung then
    (if Datum.le ⟨2005, 1, 1⟩ schaden then .nurParagraph5a else .keineMittelNach5aOderZ1)
  else .nachZ1

/-- **Satz (übertragene Straße nie nach Z 1):** Wurde die Straße mit Wirkung vom 1. April 2002 oder später übertragen, ist die Quelle nie `nachZ1`, das heißt, Z 1 greift nicht. -/
theorem uebertragene_strasse_nie_z1 (u s : Datum) (h : Datum.le ⟨2002, 4, 1⟩ u = true) : fondsquelle u s ≠ .nachZ1 := by
  simp [fondsquelle, h]
  split <;> simp

/-- **Satz (Grenzen beidseitig):** Übertragung am 1. April 2002 gilt, am 31. März 2002 nicht; Schaden am 1. Jänner 2005 wird anerkannt, am 31. Dezember 2004 nicht. -/
theorem fondsquelle_grenzen :
    fondsquelle ⟨2002, 4, 1⟩ ⟨2005, 1, 1⟩ = .nurParagraph5a ∧
    fondsquelle ⟨2002, 3, 31⟩ ⟨2005, 1, 1⟩ = .nachZ1 ∧
    fondsquelle ⟨2002, 4, 1⟩ ⟨2004, 12, 31⟩ = .keineMittelNach5aOderZ1 ∧
    fondsquelle ⟨2002, 3, 31⟩ ⟨2004, 12, 31⟩ = .nachZ1 := by decide

/-! ## Rücklage (§ 5 Abs 1) -/

/-- Die Obergrenze der Rücklage in Cent: „Die Höhe der Rücklage ist mit insgesamt 30 Millionen Euro begrenzt.“ (**§ 5 Abs 1 KatFG**) -/
def ruecklageGrenze : Nat := 3000000000

/-- Die Rücklage nach der Zuführung in Cent (Lesart 3): Vorjahresrücklage plus Reserve des Jahres, höchstens 30 Millionen Euro (**§ 5 Abs 1 Satz 2 und 3 KatFG**). -/
def ruecklageNach (vorjahr reserve : Nat) : Nat := min (vorjahr + reserve) ruecklageGrenze

/-- Der Betrag über der Grenze, der „gemäß § 48 Abs. 1 des Bundeshaushaltsgesetzes 2013 … zu verwenden“ ist (**§ 5 Abs 1 Satz 4 KatFG**, Lesart 3). -/
def ueberschuss (vorjahr reserve : Nat) : Nat := (vorjahr + reserve) - ruecklageGrenze

/-- **Satz (Rücklage nie über der Grenze und verlustfrei):** Die Rücklage übersteigt 30 Millionen Euro nie, und Rücklage plus Überschuss ergeben genau Vorjahresrücklage plus Reserve. -/
theorem ruecklage_summe (vorjahr reserve : Nat) :
    ruecklageNach vorjahr reserve ≤ ruecklageGrenze ∧
    ruecklageNach vorjahr reserve + ueberschuss vorjahr reserve = vorjahr + reserve := by
  unfold ruecklageNach ueberschuss ruecklageGrenze
  omega

/-- **Satz (Grenze beidseitig):** Bei genau 30 Millionen Euro bleibt alles in der Rücklage, ein Cent mehr ist Überschuss. -/
theorem ruecklage_grenze_scharf :
    ruecklageNach 2000000000 1000000000 = 3000000000 ∧ ueberschuss 2000000000 1000000000 = 0 ∧
    ruecklageNach 2000000000 1000000001 = 3000000000 ∧ ueberschuss 2000000000 1000000001 = 1 := by decide

/-! ## Zuschuss für Investitionen der Feuerwehren nach Volkszahl (§ 5b) -/

/-- Der Zuschuss eines Landes in Cent: „Zuschuss in Höhe von 20 Millionen Euro“, den Ländern „nach der Volkszahl“ zur Verfügung zu stellen (**§ 5b Abs 1 und 2 KatFG**), also 2 000 000 000 Cent mal Volkszahl des Landes durch Summe
    der Volkszahlen (abgerundet). Die Voraussetzung nach § 5b Abs 3 („vorwiegend für Zwecke der Feuerwehren“) ist eine Wertung und gesondert (`zuschussMitNachweis`). -/
def zuschussVolkszahl (volkszahl summe : Nat) : Nat := 2000000000 * volkszahl / summe
-- Bei `summe = 0` liefert die Nat-Division 0; das ist kein gesetzlicher Fall (Summe der Volkszahlen ist positiv).

/-- Das Ergebnis mit der Voraussetzung des § 5b Abs 3: Fehlt der Nachweis feststehend, gibt es nichts; ist er offen, nichts Festes (`none`). -/
def zuschussMitNachweis (nachweis : Wertung) (volkszahl summe : Nat) : Option Nat :=
  match nachweis with
  | .ja => some (zuschussVolkszahl volkszahl summe)
  | .nein => some 0
  | .offen => none

/-- **Satz (nie mehr als 20 Millionen Euro):** Die abgerundeten Zuschüsse aller Länder zusammen übersteigen 20 Millionen Euro nie. -/
theorem volkszahl_summe_le (vs : List Nat) (hpos : 0 < vs.sum) :
    (vs.map fun v => zuschussVolkszahl v vs.sum).sum ≤ 2000000000 :=
  summe_anteile_le 2000000000 vs.sum vs hpos rfl

/-- **Beispiel (Rechnung):** Bei Volkszahlen 3, 1 und 6 (Summe 10) erhalten die Länder 600 000 000, 200 000 000 und 1 200 000 000 Cent. -/
theorem beispiel_volkszahl :
    ([3, 1, 6].map fun v => zuschussVolkszahl v 10) = [600000000, 200000000, 1200000000] := by decide

/-- **Beispiel (Nachweis):** Mit Nachweis gibt es den Zuschuss, bei feststehend fehlendem Nachweis 0, bei offenem Nachweis kein festes Ergebnis. -/
theorem beispiel_nachweis :
    zuschussMitNachweis .ja 3 10 = some 600000000 ∧ zuschussMitNachweis .nein 3 10 = some 0 ∧
    zuschussMitNachweis .offen 3 10 = none := by decide

end AustrianLawLean.KatFG.Landesmittel
