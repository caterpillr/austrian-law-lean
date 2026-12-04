import AustrianLawLean.ABGB.TestamentForm

/-!
# Vermächtnis (§§ 647 bis 651, 653 ABGB)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. ABGB § 647 (`NOR40172883`), § 648
(`NOR40172884`), § 649 (`NOR40172885`), § 650 (`NOR40172886`), § 651 (`NOR40172887`), § 653
(`NOR40172889`).

Zitate:
* **§ 647 Abs 1 ABGB:** „Ein Vermächtnis (§ 535) gründet sich auf einen Erb- oder Vermächtnisvertrag,
  auf den gültig erklärten Willen des Verstorbenen oder auf das Gesetz.“
* **§ 648 Abs 1 ABGB:** „Einem Erben kann auch ein Vermächtnis zugedacht werden. Insoweit wird der Erbe
  als Vermächtnisnehmer behandelt. Im Zweifel ist ein solches Vermächtnis nicht auf den Anteil des
  begünstigten Erben anzurechnen und belastet alle Erben nach ihrer Erbquote (Vorausvermächtnis).“
* **§ 648 Abs 2 ABGB:** „Wenn die Anrechnung des Vermächtnisses auf den Erbteil ausdrücklich angeordnet
  wurde oder sich aus der Auslegung des letzten Willens ergibt (Hineinvermächtnis), liegt darin im
  Zweifel eine Teilungsanordnung.“
* **§ 648 Abs 3 ABGB:** „Übersteigt der Wert des Hineinvermächtnisses den letztwillig zugedachten
  Erbteil, so erhöht sich im Zweifel der Erbteil dieses Erben entsprechend. Im selben Ausmaß
  vermindern sich die Erbteile der übrigen eingesetzten Erben verhältnismäßig. Im Zweifel kommt es auf
  den Wert des Hineinvermächtnisses im Zeitpunkt der Errichtung der letztwilligen Verfügung an.“
* **§ 649 Abs 1 ABGB:** „Aufgrund des Vermächtnisses erwirbt der Vermächtnisnehmer eine Forderung
  gegen die Verlassenschaft und nach der Einantwortung gegen die Erben.“
* **§ 649 Abs 2 ABGB:** „Im Zweifel haften die Erben zur ungeteilten Hand. Sie haben im Zweifel
  untereinander im Verhältnis ihrer Erbteile zur Leistung des Vermächtnisses beizutragen, selbst wenn
  die Sache eines Miterben vermacht worden ist. Die Leistung des Vermächtnisses kann aber auch einem
  Miterben allein oder einem Vermächtnisnehmer aufgetragen werden.“
* **§ 650 ABGB:** „Ein Vermächtnisnehmer kann sich von der vollständigen Erfüllung des ihm
  aufgetragenen weiteren Vermächtnisses nicht mit der Begründung befreien, dass es den Wert des ihm
  zugedachten Vermächtnisses übersteigt. Nimmt er das Vermächtnis nicht an, so muss derjenige, dem es
  zufällt, das Untervermächtnis erfüllen oder das ihm zugefallene Vermächtnis dem darauf gewiesenen
  Untervermächtnisnehmer herausgeben.“
* **§ 651 ABGB:** „Wer ein Vermächtnis einer gewissen Personengruppe, etwa seinen Verwandten, seinen
  Dienstnehmern oder bedürftigen Menschen, zukommen lassen will, kann die Verteilung, welchen Personen
  was zukommen soll, dem Erben oder einem Dritten überlassen. Ist dazu nichts bestimmt, so kann der
  Erbe die Verteilung vornehmen.“
* **§ 653 ABGB:** „(1) Jede Sache, die im Verkehr steht, vererblich ist und den Inhalt einer
  selbstständigen Forderung bilden kann, kann Gegenstand eines Vermächtnisses sein. (2) Ist die
  vermachte Sache verpfändet oder sonst wie belastet, so hat der Vermächtnisnehmer auch die darauf
  haftenden Lasten zu übernehmen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "ABGB §648" --gericht Justiz` am 4. Dezember 2026.
* **OGH RS0012583** (`ECLI:AT:OGH0002:1982:RS0012583`): „Ein Vorausvermächtnis zugunsten des Alleinerben
  ist möglich.“
* **OGH RS0107755** (`ECLI:AT:OGH0002:1997:RS0107755`): „Die Aussetzung eines Vermächtnisses an den
  Alleinerben wird von Lehre und Rechtsprechung unter Hinweis auf § 648 ABGB als zulässig erachtet und
  hat zur Folge, dass der bedachte Erbe hinsichtlich des Vermächtnisgegenstandes in seinen
  Rechtsverhältnissen zu anderen Personen wie ein Legatar zu behandeln ist.“

## Befunde

* **Voraus gegen Hinein (`voraus_nie_weniger_als_hinein`):** Mit gleichem Erbteil und gleichem
  Vermächtnis erhält der begünstigte Erbe als Vorausvermächtnisnehmer nie weniger als als
  Hineinvermächtnisnehmer. Beim Hineinvermächtnis bekommt er genau den größeren Wert aus Erbteil
  und Vermächtnis (`hineinvermaechtnis_ist_maximum`); beim Vorausvermächtnis kommt das Vermächtnis
  zum Erbteil dazu, zu dem er selbst mit seiner Quote beiträgt (`voraus_beispiel`).
* **Rundung gegen den Vermächtnisnehmer (`beitraege_summe_hoechstens_leistung`):** Verteilt man eine
  Vermächtnisleistung nach Erbteilen in ganzen Cent, ist die Summe der Beiträge nie größer als die
  Leistung; ein Rest bleibt bei der ungeteilten Hand der Erben (§ 649 Abs 2).
* **Untervermächtnis trotz Übermaß (`untervermaechtnis_wert_unerheblich`):** Der Wert des
  Untervermächtnisses ändert nichts an der Pflicht; bei Nichtannahme geht sie auf den über, dem das
  Vermächtnis zufällt (`untervermaechtnis_verpflichteter`).

**Annahmen:** Erbquoten sind Brüche `zaehler / nenner` (ganzzahlig), Beträge in Cent; das Vermächtnis
ist höchstens so groß wie der Nachlass. „Im Zweifel“ ist als Regelfall modelliert, nicht als
Beweisregel.

## Nicht modelliert

* Alle anderen Vermächtnisarten und Bestimmungen: Nachvermächtnis, Wahlvermächtnis, Gattungsvermächtnis,
  §§ 652, 654 bis 693 (Wegfall, Kürzung, Fälligkeit, Verjährung).
* § 647 Abs 2 (Erbfähigkeit und Ausschlagung des Vermächtnisnehmers: §§ 803 ff).
* § 648 Abs 3 Satz 3 (maßgeblicher Zeitpunkt für den Wert) und Auslegung, ob Voraus- oder
  Hineinvermächtnis gewollt war.
* Die Reihenfolge bei Überschuldung und die Kürzung von Vermächtnissen (Pflichtteil, § 691 und
  folgende).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ABGB.TestamentVermaechtnis

/-! ## Voraus- und Hineinvermächtnis (§ 648) -/

/-- § 648: Wirkung eines Vermächtnisses an einen Miterben. -/
inductive Art where
  /-- Vorausvermächtnis (Abs 1): im Zweifel nicht anzurechnen, belastet alle Erben nach Erbquote. -/
  | voraus
  /-- Hineinvermächtnis (Abs 2, 3): Anrechnung auf den Erbteil angeordnet. -/
  | hinein
  deriving DecidableEq, Repr

/-- Was der begünstigte Erbe aus Nachlass und Vermächtnis insgesamt erhält, in Cent. Der Erbe hat die
    Quote `zaehler / nenner`; `vermaechtnis` ist höchstens `nachlass`.
    Voraus: das Vermächtnis vorweg, vom Rest die Quote (er trägt als Erbe seinen Teil der Last mit,
    § 648 Abs 1). Hinein: das Maximum aus Quotenanteil am Nachlass und Vermächtniswert (Abs 2: Anrechnung
    auf den Erbteil, Abs 3: Erhöhung, wenn das Vermächtnis den Erbteil übersteigt). -/
def gesamt (art : Art) (nachlass vermaechtnis zaehler nenner : Nat) : Nat :=
  match art with
  | .voraus => zaehler * (nachlass - vermaechtnis) / nenner + vermaechtnis
  | .hinein => max (zaehler * nachlass / nenner) vermaechtnis

/-- Beitrag eines Erben zu einer Leistung nach seinem Erbteil (§ 649 Abs 2 Satz 2): `zs` sind die
    Erbteile als Zähler über dem gemeinsamen Nenner `n`. -/
def anteile (leistung n : Nat) (zs : List Nat) : List Nat :=
  zs.map fun z => leistung * z / n

/-! ## Untervermächtnis und Verteilungsvermächtnis (§§ 650, 651) -/

/-- Wer das aufgetragene weitere Vermächtnis (Untervermächtnis) erfüllen muss. -/
inductive Verpflichteter where
  /-- Der Vermächtnisnehmer, dem es aufgetragen ist (§ 650 Satz 1). -/
  | hauptnehmer
  /-- Derjenige, dem das Vermächtnis bei Nichtannahme zufällt (§ 650 Satz 2). -/
  | nachfolgenderErwerber
  deriving DecidableEq, Repr

/-- § 650 ABGB: Wer muss das Untervermächtnis erfüllen? Der Wertvergleich zwischen Haupt- und
    Untervermächtnis spielt keine Rolle (Satz 1). -/
def untervermaechtnisVerpflichteter (_wertHaupt _wertUnter : Nat) (hauptnehmerNimmtAn : Bool) :
    Verpflichteter :=
  if hauptnehmerNimmtAn then .hauptnehmer else .nachfolgenderErwerber

/-- Wer verteilt ein Verteilungsvermächtnis (§ 651)? -/
inductive Verteiler where
  | erbe
  | dritter
  deriving DecidableEq, Repr

/-- § 651 ABGB: Bestimmt das Testament einen Dritten, verteilt dieser; sonst der Erbe. -/
def verteiler (bestimmt : Option Verteiler) : Verteiler :=
  match bestimmt with
  | some v => v
  | none => .erbe

/-! ## Gegenstand (§ 653) -/

/-- § 653 Abs 1 ABGB: Kann die Sache Gegenstand eines Vermächtnisses sein? -/
def kannGegenstandSein (imVerkehr vererblich selbststaendigeForderung : Bool) : Bool :=
  imVerkehr && vererblich && selbststaendigeForderung

/-- § 653 Abs 2 ABGB: Wert des Vermächtnisses nach Übernahme der Lasten (Pfandschuld), in Cent,
    kann negativ sein (die Last übersteigt den Wert; ob das Vermächtnis dann ausgeschlagen wird, ist
    eine Entscheidung des Vermächtnisnehmers, § 647 Abs 2). -/
def wertNachLasten (wert last : Nat) : Int := (wert : Int) - (last : Int)

/-! ## Sätze -/

/-- Hilfssatz: Summe der abgerundeten Beiträge mal Nenner ist höchstens Leistung mal Summe der Zähler. -/
theorem summe_anteile_mul_le (leistung n : Nat) (zs : List Nat) :
    (anteile leistung n zs).sum * n ≤ leistung * zs.sum := by
  induction zs with
  | nil => simp [anteile]
  | cons z rest ih =>
    simp only [anteile, List.map_cons, List.sum_cons] at ih ⊢
    have h1 : leistung * z / n * n ≤ leistung * z := Nat.div_mul_le_self _ _
    rw [Nat.add_mul, Nat.mul_add]
    omega

/-- § 649 Abs 2: Teilen die Erben eine Vermächtnisleistung nach ihren Erbteilen (Summe der Zähler
    höchstens der Nenner), ist die Summe der Beiträge nie größer als die Leistung. -/
theorem beitraege_summe_hoechstens_leistung (leistung n : Nat) (zs : List Nat) (hn : 0 < n)
    (hs : zs.sum ≤ n) : (anteile leistung n zs).sum ≤ leistung := by
  have h := summe_anteile_mul_le leistung n zs
  have h2 : leistung * zs.sum ≤ leistung * n := Nat.mul_le_mul_left _ hs
  have h3 : (anteile leistung n zs).sum * n ≤ leistung * n := Nat.le_trans h h2
  exact Nat.le_of_mul_le_mul_right h3 hn

/-- § 648: Hineinvermächtnis ist das Maximum aus Erbteil (Quote vom Nachlass) und Vermächtniswert. -/
theorem hineinvermaechtnis_ist_maximum (nachlass v z n : Nat) :
    gesamt .hinein nachlass v z n = max (z * nachlass / n) v := rfl

/-- § 648 Abs 1 und 2: Mit gleicher Quote und gleichem Vermächtnis erhält der Erbe als
    Vorausvermächtnisnehmer nie weniger als als Hineinvermächtnisnehmer (Quote höchstens ganz,
    Vermächtnis höchstens der Nachlass). -/
theorem voraus_nie_weniger_als_hinein (nachlass v z n : Nat) (hn : 0 < n) (hz : z ≤ n)
    (hv : v ≤ nachlass) : gesamt .hinein nachlass v z n ≤ gesamt .voraus nachlass v z n := by
  simp only [gesamt]
  have h1 : z * nachlass / n ≤ z * (nachlass - v) / n + v := by
    have e : z * nachlass = z * (nachlass - v) + z * v := by
      rw [← Nat.mul_add]; congr 1; omega
    have h2 : z * v ≤ n * v := Nat.mul_le_mul_right _ hz
    have h3 : z * nachlass / n ≤ (z * (nachlass - v) + n * v) / n := by
      apply Nat.div_le_div_right; omega
    have h4 : (z * (nachlass - v) + n * v) / n = z * (nachlass - v) / n + v := by
      rw [Nat.mul_comm n v, Nat.add_mul_div_right _ _ hn]
    omega
  exact Nat.max_le.2 ⟨h1, Nat.le_add_left _ _⟩

/-- Beispiel: Nachlass 300 000 Euro, Vermächtnis 60 000 Euro an eine von drei gleichen Erben
    (Quote 1/3), in Cent. Voraus: 60 000 + (240 000 / 3) = 140 000 Euro; hinein: das Maximum aus
    100 000 und 60 000, also 100 000 Euro (Vermächtnis ist im Erbteil enthalten). Übersteigt das
    Vermächtnis den Erbteil (150 000 Euro), erhält er hinein 150 000 Euro (§ 648 Abs 3). -/
theorem voraus_beispiel :
    gesamt .voraus 30000000 6000000 1 3 = 14000000 ∧
    gesamt .hinein 30000000 6000000 1 3 = 10000000 ∧
    gesamt .hinein 30000000 15000000 1 3 = 15000000 := by
  decide

/-- § 650: Die Wertrelation spielt keine Rolle; nur die Annahme entscheidet, wer erfüllt. -/
theorem untervermaechtnis_wert_unerheblich (h u u' : Nat) (b : Bool) :
    untervermaechtnisVerpflichteter h u b = untervermaechtnisVerpflichteter h u' b := rfl

/-- § 650 Satz 2: Nimmt der Hauptnehmer nicht an, erfüllt der, dem es zufällt. -/
theorem untervermaechtnis_verpflichteter :
    untervermaechtnisVerpflichteter 100 500 true = .hauptnehmer ∧
    untervermaechtnisVerpflichteter 100 500 false = .nachfolgenderErwerber := by
  decide

/-- § 651: Ein bestimmter Dritter verteilt; ohne Bestimmung der Erbe. -/
theorem verteilungsvermaechtnis_verteiler :
    verteiler (some .dritter) = .dritter ∧ verteiler (some .erbe) = .erbe ∧
    verteiler none = .erbe := by
  decide

/-- § 653: Eine Sache außer Verkehr kann nicht vermacht werden (alle drei Voraussetzungen nötig). -/
theorem gegenstand_braucht_alle_drei :
    kannGegenstandSein true true true = true ∧ kannGegenstandSein false true true = false ∧
    kannGegenstandSein true false true = false ∧ kannGegenstandSein true true false = false := by
  decide

/-- § 653 Abs 2: Eine verpfändete Wohnung im Wert von 200 000 Euro mit 50 000 Euro Pfandschuld ist
    150 000 Euro wert; übersteigt die Last den Wert, wird der Wert negativ. -/
theorem wert_nach_lasten_beispiel :
    wertNachLasten 20000000 5000000 = 15000000 ∧ wertNachLasten 1000000 5000000 = -4000000 := by
  decide

end AustrianLawLean.ABGB.TestamentVermaechtnis
