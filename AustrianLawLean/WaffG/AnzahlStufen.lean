import AustrianLawLean.WaffG.Anzahl

/-!
# Anzahl der Schusswaffen der Kategorie B: stufenweise Erhöhung über mehrere Festsetzungen (§ 23 Abs 2 und 2b WaffG)

Fassung: wie `WaffG.Anzahl` (RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0; WaffG 1996 § 23, `NOR40271910`,
Gesetzesnummer 10006016). Dieses Modul zitiert keinen neuen Gesetzestext; der Wortlaut von § 23 Abs 2 und 2b steht im Kopf von
`WaffG.Anzahl`. Es ändert keine Definition dort, sondern verkettet `nachFuenfJahren` und `nachAbs2b` zu einem Verlauf mehrerer
Festsetzungen und beweist Aussagen für **alle** Verläufe.

Anlass: `WaffG.Anzahl` zeigt jede Erhöhung einzeln (`erhoehung_hoechstens_fuenf`, `abs2b_hoechstens_zehn`). Wie lange es insgesamt dauert,
bis jemand ohne besondere Rechtfertigung zehn Waffen besitzen darf, folgt aus diesen Einzelsätzen nicht von selbst.

## Rechtsprechung

VwGH Ra 2024/03/0112 (ECLI:AT:VWGH:2025:RA2024030112.L01 und .L02; im Kopf von `WaffG.Anzahl` näher wiedergegeben): Durch § 23 Abs 2b sei für
Sportschützen „ein Rechtsanspruch darauf geschaffen“ worden, „stufenweise […] eine höhere Anzahl […] bis zu einer Gesamtanzahl von höchstens
zehn“ zu erhalten. Das Modul formalisiert dieses „stufenweise“ als Folge von Schritten; die Entscheidung sagt nichts über die Gesamtdauer
(sie ist eine Folgerung des Modells, kein Rechtssatz).

## Befunde

* **Jeder Verlauf bleibt bei höchstens zehn (`verlauf_hoechstens_zehn`):** Ausgehend von höchstens zehn Waffen führt keine Folge von
  Erhöhungen nach Abs 2 Satz 2 und Abs 2b über zehn.
* **Mit jeder Festsetzung höchstens zwei mehr (`verlauf_schranke`, `verlauf_ab_grundzahl`):** Von der Grundzahl zwei aus sind nach `k` gültigen
  Schritten höchstens `2k + 3` Waffen erreichbar (der erste Schritt kann über Abs 2 Satz 2 auf fünf springen, danach kommen höchstens zwei je Schritt dazu).
* **Zehn Waffen ohne Rechtfertigung nach Abs 2 Satz 3 brauchen im Modell mindestens vier Festsetzungen und zwanzig Jahre
  (`zehn_braucht_vier_schritte`, `zehn_braucht_zwanzig_jahre`, Lesart Annahme 1):** Jeder gültige Schritt setzt mindestens fünf Jahre seit der vorangegangenen
  Festsetzung voraus (`gueltig_mindestens_fuenf_jahre`). Der schnellste Weg (zuerst auf fünf nach Abs 2, dann je zwei nach Abs 2b) und der Weg
  nur über Abs 2b (2, 4, 6, 8, 10) sind gleich lang (`schnellster_weg`, `nur_abs2b_weg`); nach drei Schritten sind höchstens neun möglich (Allsatz `verlauf_ab_grundzahl`, scharf durch
  `nach_drei_schritten_nur_neun`), unter zwanzig Jahren höchstens neun (`unter_zwanzig_jahren_hoechstens_neun`).

**Annahmen (Lesarten):** (1) Ein Verlauf ist eine Folge von Festsetzungen. `jahre` eines Schrittes nach Abs 2b sind die Jahre seit der
vorangegangenen Festsetzung (Z 2); ein Schritt nach Abs 2 Satz 2 steht nur am Anfang (seine fünf Jahre laufen ab der unbefristeten Bewilligung,
die vor allen Festsetzungen liegt; `alleGueltig` verlangt das). § 23 Abs 2 Satz 5 nennt die Erhöhung nach Satz 2 selbst eine „Festsetzung“; ob sie
die Frist des Abs 2b Z 2 **neu beginnen lässt**, sagt das Gesetz nicht. Das Modell nimmt an, dass sie sie neu beginnen lässt (die Folge zählt die
Jahre fortlaufend). Wäre es anders (Frist ab der ersten Festsetzung), könnte der Weg über Abs 2 schneller sein (nach dieser Lesart etwa fünfzehn statt zwanzig Jahre;
nicht ausgeführt); die Dauer von zwanzig Jahren gilt daher nur für die Lesart des Modells. Für Folgen ganz ohne Schritt nach Abs 2 Satz 2 ist die
Frage ohne Belang (`nur_abs2b_zehn_braucht_zwanzig_jahre`). (2) Nicht erfasst ist die Rechtfertigung nach Abs 2 Satz 3 und 4 (Jagd, Schießsport nach § 11b, Sammeln): Sie steht im Ermessen der Behörde
und kann eine größere Anzahl auch früher und über zehn erlauben (`WaffG.Anzahl.mitRechtfertigung`). Die Dauer von zwanzig Jahren gilt daher nur
für den Weg ohne sie. (3) Die Anzahl der Kategorie-A-Waffen und das Einrechnen (Abs 2 Satz 5) sind nicht Teil des Verlaufs. (4) Gerechnet wird
die geltende Fassung (ab 28. 4. 2026); nach der bis 27. 4. 2026 geltenden Fassung lief die Fünfjahresfrist des Abs 2 Satz 2 ab der erstmaligen
Festsetzung. (5) Abs 2b gilt nach seinem Eingangssatz nur, wenn
„liegt kein Grund vor, bereits gemäß Abs. 2 eine größere Anzahl zu bewilligen“, und nur für Inhaber einer Waffenbesitzkarte. Das Modell prüft das nicht
(`nachAbs2b` wie in `WaffG.Anzahl`, Parameter `Abs2b`); der Weg nur über Abs 2b (`nur_abs2b_weg`) ist daher eine Modellfolge, die das Gesetz nach
fünf Jahren mit unbefristeter Bewilligung wegen des Vorrangs von Abs 2 Satz 2 so nicht unbedingt zulässt. Für die Untergrenze von zwanzig Jahren
macht das keinen Unterschied (jede weitere Einschränkung verlängert nur). (6) `max` bei Abs 2 Satz 2: Die Erhöhung „auf höchstens fünf“ senkt eine
höhere Anzahl nie (Lesart).

## Nicht modelliert

Wie in `WaffG.Anzahl`; zusätzlich: der Antrag und das Verfahren der einzelnen Festsetzung, der Widerruf einer Waffenbesitzkarte und eine
Herabsetzung der Anzahl.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WaffG.AnzahlStufen

open AustrianLawLean.WaffG.Anzahl

/-- Ein Schritt im Verlauf der Festsetzungen (Lesart, Annahme 1). `erhoehungAbs2 j`: Antrag nach § 23 Abs 2 Satz 2 `j` Jahre seit der
    Ausstellung der unbefristeten Bewilligung; `abs2b v`: Antrag nach § 23 Abs 2b mit den Voraussetzungen `v`. -/
inductive Schritt where
  | erhoehungAbs2 (jahre : Nat)
  | abs2b (v : Abs2b)
  deriving DecidableEq, Repr

/-- Die Jahre seit der vorangegangenen Festsetzung (Lesart, Annahme 1). -/
def Schritt.jahre : Schritt → Nat
  | .erhoehungAbs2 j => j
  | .abs2b v => v.jahreSeitFestsetzung

/-- Greift der Schritt überhaupt? Abs 2 Satz 2 verlangt mindestens fünf Jahre; Abs 2b alle vier Voraussetzungen (die auch fünf Jahre
    nach Z 2 einschließen). Nur gültige Schritte sind Festsetzungen. -/
def Schritt.gueltig : Schritt → Bool
  | .erhoehungAbs2 j => decide (5 ≤ j)
  | .abs2b v => abs2bErfuellt v

/-- Die Anzahl nach dem Schritt: Abs 2 Satz 2 erhöht „auf höchstens fünf“ und senkt nie (Lesart: `max`); Abs 2b ist `nachAbs2b`. -/
def Schritt.anwenden (bisher : Nat) : Schritt → Nat
  | .erhoehungAbs2 j => max bisher (nachFuenfJahren j true)
  | .abs2b v => nachAbs2b bisher v

/-- Die Anzahl nach einer Folge von Schritten, beginnend bei `start`. -/
def verlauf (start : Nat) : List Schritt → Nat
  | [] => start
  | s :: rest => verlauf (s.anwenden start) rest

/-- Ein Schritt nach Abs 2 Satz 2? -/
def Schritt.istAbs2 : Schritt → Bool
  | .erhoehungAbs2 _ => true
  | .abs2b _ => false

/-- Alle Schritte der Folge sind gültig (jeder ist eine Festsetzung), und ein Schritt nach Abs 2 Satz 2 steht nur am Anfang (seine fünf Jahre
    laufen ab der unbefristeten Bewilligung, Annahme 1). -/
def alleGueltig (l : List Schritt) : Bool :=
  l.all Schritt.gueltig && (l.drop 1).all (fun s => !s.istAbs2)

/-- Die Jahre, die die Folge insgesamt dauert (Summe der Jahre seit der jeweils vorangegangenen Festsetzung). -/
def gesamtjahre (l : List Schritt) : Nat := (l.map Schritt.jahre).sum

/-- Jeder gültige Schritt setzt mindestens fünf Jahre seit der vorangegangenen Festsetzung voraus (§ 23 Abs 2 Satz 2, Abs 2b Z 2). -/
theorem gueltig_mindestens_fuenf_jahre (s : Schritt) (h : s.gueltig = true) : 5 ≤ s.jahre := by
  cases s with
  | erhoehungAbs2 j => simpa [Schritt.gueltig, Schritt.jahre] using h
  | abs2b v =>
    simp [Schritt.gueltig, abs2bErfuellt, Schritt.jahre] at h ⊢
    omega

/-- Hilfssatz: Eine Folge gültiger Schritte dauert mindestens fünf Jahre je Schritt. -/
private theorem gesamtjahre_mindestens_aux (l : List Schritt) (h : l.all Schritt.gueltig = true) :
    5 * l.length ≤ gesamtjahre l := by
  induction l with
  | nil => simp [gesamtjahre]
  | cons s rest ih =>
    simp only [List.all_cons, Bool.and_eq_true] at h
    have h1 := gueltig_mindestens_fuenf_jahre s h.1
    have h2 := ih h.2
    simp only [gesamtjahre, List.map_cons, List.sum_cons, List.length_cons] at h2 ⊢
    omega

/-- Eine Folge gültiger Schritte dauert mindestens fünf Jahre je Schritt. -/
theorem gesamtjahre_mindestens (l : List Schritt) (h : alleGueltig l = true) :
    5 * l.length ≤ gesamtjahre l := by
  simp only [alleGueltig, Bool.and_eq_true] at h
  exact gesamtjahre_mindestens_aux l h.1

/-- Ein Schritt erhöht die Anzahl um höchstens zwei, außer er springt nach Abs 2 Satz 2 auf fünf. -/
private theorem anwenden_schranke (b : Nat) (s : Schritt) : s.anwenden b ≤ max (b + 2) 5 := by
  cases s with
  | erhoehungAbs2 j =>
    simp only [Schritt.anwenden, nachFuenfJahren, grundzahl]
    split <;> omega
  | abs2b v =>
    simp only [Schritt.anwenden, nachAbs2b]
    split
    · split <;> omega
    · omega

/-- Ein Schritt führt von höchstens zehn nie über zehn. -/
private theorem anwenden_zehn (b : Nat) (s : Schritt) (h : b ≤ 10) : s.anwenden b ≤ 10 := by
  cases s with
  | erhoehungAbs2 j =>
    simp only [Schritt.anwenden, nachFuenfJahren, grundzahl]
    split <;> omega
  | abs2b v =>
    exact (abs2b_hoechstens_zehn b v h).1

/-- Befund: Ausgehend von höchstens zehn Waffen führt keine Folge von Schritten über zehn (für jede Folge, gültig oder nicht). -/
theorem verlauf_hoechstens_zehn (l : List Schritt) : ∀ b, b ≤ 10 → verlauf b l ≤ 10 := by
  induction l with
  | nil => intro b h; simpa [verlauf] using h
  | cons s rest ih =>
    intro b h
    exact ih _ (anwenden_zehn b s h)

/-- Befund (Schranke für jeden Verlauf): Nach `k` Schritten sind höchstens `max (b + 2k) (2k + 3)` Waffen erreichbar. -/
theorem verlauf_schranke (l : List Schritt) :
    ∀ b, verlauf b l ≤ max (b + 2 * l.length) (2 * l.length + 3) := by
  induction l with
  | nil => intro b; simp [verlauf]; omega
  | cons s rest ih =>
    intro b
    have h1 := anwenden_schranke b s
    have h2 := ih (s.anwenden b)
    simp only [verlauf, List.length_cons]
    omega

/-- Befund: Von der Grundzahl zwei aus sind nach `k` Schritten höchstens `2k + 3` Waffen erreichbar. -/
theorem verlauf_ab_grundzahl (l : List Schritt) : verlauf grundzahl l ≤ 2 * l.length + 3 := by
  have := verlauf_schranke l grundzahl
  simp only [grundzahl] at this ⊢
  omega

/-- Befund: Zehn Waffen ohne Rechtfertigung nach Abs 2 Satz 3 sind von der Grundzahl aus frühestens nach vier Festsetzungen erreichbar. -/
theorem zehn_braucht_vier_schritte (l : List Schritt) (h : verlauf grundzahl l = 10) : 4 ≤ l.length := by
  have := verlauf_ab_grundzahl l
  omega

/-- Befund: Gültige Schritte vorausgesetzt, dauert der Weg von der Grundzahl zu zehn Waffen mindestens zwanzig Jahre
    (Lesart und Grenzen: Annahmen 1 und 2 im Kopf; die Rechtfertigung nach Abs 2 Satz 3 ist ausgenommen). -/
theorem zehn_braucht_zwanzig_jahre (l : List Schritt) (hg : alleGueltig l = true) (h : verlauf grundzahl l = 10) :
    20 ≤ gesamtjahre l := by
  have h1 := zehn_braucht_vier_schritte l h
  have h2 := gesamtjahre_mindestens l hg
  omega

/-- Hilfssatz: Ohne Schritt nach Abs 2 Satz 2 kommen je Schritt höchstens zwei Waffen dazu. -/
private theorem verlauf_nur_abs2b (l : List Schritt) (h : l.all (fun s => !s.istAbs2) = true) :
    ∀ b, verlauf b l ≤ b + 2 * l.length := by
  induction l with
  | nil => intro b; simp [verlauf]
  | cons s rest ih =>
    intro b
    simp only [List.all_cons, Bool.and_eq_true] at h
    have h2 := ih h.2 (s.anwenden b)
    have h1 : s.anwenden b ≤ b + 2 := by
      cases s with
      | erhoehungAbs2 j => simp [Schritt.istAbs2] at h
      | abs2b v =>
        simp only [Schritt.anwenden, nachAbs2b]
        split
        · split <;> omega
        · omega
    simp only [verlauf, List.length_cons]
    omega

/-- Befund: Folgen nur aus Schritten nach Abs 2b: Von der Grundzahl zu zehn Waffen sind es mindestens vier Festsetzungen und zwanzig Jahre,
    unabhängig davon, ob eine Erhöhung nach Abs 2 Satz 2 die Frist des Abs 2b Z 2 neu beginnen lässt (Annahme 1). -/
theorem nur_abs2b_zehn_braucht_zwanzig_jahre (l : List Schritt) (hg : l.all Schritt.gueltig = true)
    (hn : l.all (fun s => !s.istAbs2) = true) (h : verlauf grundzahl l = 10) : 20 ≤ gesamtjahre l := by
  have h1 := verlauf_nur_abs2b l hn grundzahl
  have h2 := gesamtjahre_mindestens_aux l hg
  simp only [grundzahl] at h1 h
  omega

/-- Befund (Gegenseite der Zwanzig-Jahres-Grenze): Gültige Schritte vorausgesetzt, sind in höchstens 19 Jahren höchstens neun Waffen
    möglich (nach Annahme 1 und ohne Rechtfertigung nach Abs 2 Satz 3). -/
theorem unter_zwanzig_jahren_hoechstens_neun (l : List Schritt) (hg : alleGueltig l = true) (hj : gesamtjahre l ≤ 19) :
    verlauf grundzahl l ≤ 9 := by
  have h1 := gesamtjahre_mindestens l hg
  have h2 := verlauf_ab_grundzahl l
  have h3 : l.length ≤ 3 := by omega
  omega

/-- Ein gültiger Schritt nach Abs 2b (alle Voraussetzungen erfüllt, fünf Jahre). -/
def schrittAbs2b : Schritt := .abs2b ⟨true, 5, false, true⟩

/-- Beispiel (Nicht-Leerheit, scharf): Der schnellste Weg: nach fünf Jahren auf fünf (Abs 2), dann je fünf Jahre zwei mehr (Abs 2b):
    2, 5, 7, 9, 10 in vier Schritten und zwanzig Jahren; nach drei Schritten sind es nur neun. -/
theorem schnellster_weg :
    verlauf grundzahl [.erhoehungAbs2 5, schrittAbs2b, schrittAbs2b, schrittAbs2b] = 10 ∧
    gesamtjahre [.erhoehungAbs2 5, schrittAbs2b, schrittAbs2b, schrittAbs2b] = 20 ∧
    alleGueltig [.erhoehungAbs2 5, schrittAbs2b, schrittAbs2b, schrittAbs2b] = true := by
  decide

/-- Beispiel: Nur über Abs 2b: 2, 4, 6, 8, 10, ebenfalls vier Schritte und zwanzig Jahre. -/
theorem nur_abs2b_weg :
    verlauf grundzahl [schrittAbs2b, schrittAbs2b, schrittAbs2b, schrittAbs2b] = 10 ∧
    gesamtjahre [schrittAbs2b, schrittAbs2b, schrittAbs2b, schrittAbs2b] = 20 ∧
    alleGueltig [schrittAbs2b, schrittAbs2b, schrittAbs2b, schrittAbs2b] = true := by
  decide

/-- Beispiel (Gegenseite der Schranke): Nach drei gültigen Schritten sind höchstens neun möglich (`2 · 3 + 3`); der Weg über
    Abs 2 zuerst erreicht neun, die Schranke ist also scharf. Ein Schritt nach nur vier Jahren ist ungültig und ändert nichts. -/
theorem nach_drei_schritten_nur_neun :
    verlauf grundzahl [.erhoehungAbs2 5, schrittAbs2b, schrittAbs2b] = 9 ∧
    verlauf grundzahl [.erhoehungAbs2 4] = 2 ∧ Schritt.gueltig (.erhoehungAbs2 4) = false ∧
    verlauf 10 [schrittAbs2b] = 10 := by
  decide

/-- Beispiel (Fünfjahresgrenze nach Abs 2b beidseitig): Mit vier Jahren seit der vorangegangenen Festsetzung ist ein Schritt ungültig und
    ändert nichts; ein Abs-2-Schritt nach einem anderen Schritt macht die Folge ungültig (Annahme 1). -/
theorem abs2b_vier_jahre_ungueltig :
    Schritt.gueltig (.abs2b ⟨true, 4, false, true⟩) = false ∧
    verlauf grundzahl [.abs2b ⟨true, 4, false, true⟩] = 2 ∧
    Schritt.gueltig (.abs2b ⟨true, 5, false, true⟩) = true ∧
    alleGueltig [schrittAbs2b, .erhoehungAbs2 5] = false := by
  decide

end AustrianLawLean.WaffG.AnzahlStufen
