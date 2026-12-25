/-!
# Kartellgesetz 2005: Kartellverbot, Bagatellkartell und Freistellung (§§ 1, 2 KartG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Kartellgesetz 2005 (KartG 2005) § 1 (`NOR40065786`) und § 2
(`NOR40236029`). Eine Abfrage mit `--datum 2028-01-01` liefert für beide Paragraphen dieselben Dokumentnummern; eine
kundgemachte künftige Fassung gibt es nicht.

Zitate:
* **§ 1 Abs 1 KartG:** „Verboten sind alle Vereinbarungen zwischen Unternehmern, Beschlüsse von Unternehmervereinigungen und
  aufeinander abgestimmte Verhaltensweisen, die eine Verhinderung, Einschränkung oder Verfälschung des Wettbewerbs bezwecken oder
  bewirken (Kartelle).“
* **§ 1 Abs 2 KartG:** „Nach Abs. 1 sind insbesondere verboten 1. die unmittelbare oder mittelbare Festsetzung der An- oder
  Verkaufspreise oder sonstiger Geschäftsbedingungen; 2. die Einschränkung oder Kontrolle der Erzeugung, des Absatzes, der
  technischen Entwicklung oder der Investitionen; 3. die Aufteilung der Märkte oder Versorgungsquellen; […]“
* **§ 1 Abs 3 KartG:** „Die nach Abs. 1 verbotenen Vereinbarungen und Beschlüsse sind nichtig.“
* **§ 1 Abs 4 KartG:** „Einem Kartell im Sinn des Abs. 1 stehen Empfehlungen zur Einhaltung bestimmter Preise, Preisgrenzen,
  Kalkulationsrichtlinien, Handelsspannen oder Rabatte gleich, durch die eine Beschränkung des Wettbewerbs bezweckt oder bewirkt
  wird (Empfehlungskartelle). Ausgenommen sind Empfehlungen, in denen ausdrücklich auf ihre Unverbindlichkeit hingewiesen wird und
  zu deren Durchsetzung wirtschaftlicher oder gesellschaftlicher Druck weder ausgeübt werden soll noch ausgeübt wird.“
* **§ 2 Abs 1 KartG:** „Vom Verbot nach § 1 sind Kartelle ausgenommen, die unter angemessener Beteiligung der Verbraucher an dem
  entstehenden Gewinn zur Verbesserung der Warenerzeugung oder -verteilung oder zur Förderung des technischen oder
  wirtschaftlichen Fortschritts beitragen, ohne dass den beteiligten Unternehmern a) Beschränkungen auferlegt werden, die für die
  Verwirklichung dieser Ziele nicht unerlässlich sind, oder b) Möglichkeiten eröffnet werden, für einen wesentlichen Teil der
  betreffenden Waren den Wettbewerb auszuschalten.“
* **§ 2 Abs 2 Z 1 KartG:** „Jedenfalls vom Verbot nach § 1 ausgenommen sind die folgenden Kartelle: 1. Kartelle, an denen
  Unternehmer beteiligt sind, die zueinander im Wettbewerb stehen und gemeinsam am relevanten Markt einen Anteil von nicht mehr als
  10 % haben, oder Kartelle, an denen Unternehmer beteiligt sind, die nicht miteinander im Wettbewerb stehen und die jeweils am
  relevanten Markt einen Anteil von nicht mehr als 15 % haben, sofern sie in beiden Fällen weder die Festsetzung der
  Verkaufspreise, die Einschränkung der Erzeugung oder des Absatzes noch die Aufteilung der Märkte bezwecken
  (Bagatellkartelle); […]“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "KartG 2005 §2" --gericht Justiz --text` (sechs Rechtssätze). Wörtlich:
* **OGH RS0120914** (zu § 2 Abs 2 Z 1 KartG 2005): »Die in § 2 Abs 2 Z 1 KartG 2005 normierten Marktanteilsschwellen dürfen
  während der gesamten Dauer des Bestands des Kartells nicht überschritten werden.« Das Modell bildet das mit `bagatellDauer` ab:
  alle Messpunkte des Verlaufs müssen unter der Schwelle liegen.
* **OGH RS0120921:** »Die in § 2 Abs 1 KartG 2005 normierte Ausnahme vom Kartellverbot erfasst grundsätzlich alle
  wettbewerbsbeschränkenden Vereinbarungen, Beschlüsse oder abgestimmte Verhaltensweisen, wenn die vier Ausnahmevoraussetzungen
  (kumulativ) erfüllt sind, unterscheidet doch die Bestimmung nicht zwischen bezweckter oder bloß bewirkter Wettbewerbsbeschränkung.«
  Das Modell verlangt deshalb alle vier Voraussetzungen zugleich (`Freistellung.alle`).
* **OGH RS0106875:** »Die Wettbewerbsbeschränkung und die Handelsbeeinträchtigung müssen, um vom Kartellverbot erfasst zu sein, aber
  auch spürbar sein.« Die Spürbarkeit ist im Modell Teil des Eingangsparameters `beschraenkung` (Entscheidung des Aufrufers).

## Modellannahmen

* Marktanteile stehen in Promille (10 % sind 100 Promille, 15 % sind 150 Promille). Welcher Markt der „relevante Markt“ ist und
  wie die Anteile ermittelt werden, ist Sache des Aufrufers.
* Ob eine Vereinbarung den Wettbewerb „bezweckt oder bewirkt“ zu beschränken (und das spürbar), ist ein Parameter
  (`Vereinbarung.beschraenkung`). Das Modell rechnet nur, was das Gesetz an Schwellen und Voraussetzungen nennt.
* § 2 Abs 2 Z 1 nennt zwei Fälle: Stehen die Unternehmer im Wettbewerb, zählen ihre Anteile **zusammen** höchstens 10 %; stehen sie
  nicht im Wettbewerb, darf **jeder** höchstens 15 % haben. Gemischte Fälle (Unternehmer teils im Wettbewerb, teils nicht) regelt
  der Wortlaut nicht; das Modell lässt nur eines von beiden zu (`Beziehung`).
* `Vereinbarung.anteile` muss alle beteiligten Unternehmer enthalten (ein Kartell hat mindestens zwei). Das Modell prüft das nicht: Eine leere Liste ergibt
  `bagatellAnteile = true` (die Summe 0 und „jeder“ über der leeren Menge sind trivial erfüllt) und damit `ausgenommen`; fehlende Angaben dürfen nicht als Bagatellkartell gelesen werden.
* Die Kernbeschränkungen, die das Bagatellkartell ausschließen (Verkaufspreise, Erzeugung oder Absatz, Marktaufteilung), sind drei
  Schalter. Nach dem Wortlaut müssen sie „bezweckt“ sein; eine bloß bewirkte Beschränkung dieser Art schließt das Bagatellkartell
  nicht aus.
* Die übrigen Ausnahmen des § 2 Abs 2 (Z 2 Preisbindung bei Büchern, Zeitungen und Pressegrosso, Z 3 Genossenschaften, Z 5
  Landwirtschaft) sind ein einziger Schalter (`Vereinbarung.sonstigeAusnahme`).
* Die Rechtsfolge „nichtig“ (§ 1 Abs 3) gilt nach dem Wortlaut für Vereinbarungen und Beschlüsse, nicht für abgestimmte
  Verhaltensweisen (`Form`).

## Befunde

* Das Bagatellkartell hat zwei verschiedene Schwellen: gemeinsam 10 % bei Wettbewerbern, jeweils 15 % bei
  Nicht-Wettbewerbern (`bagatell_grenzen`). Jeder weitere Wettbewerber im Kartell verbraucht Spielraum
  (`bagatell_horizontal_weniger_teilnehmer`).
* Eine Preisabsprache ist nie ein Bagatellkartell, auch bei 1 Promille Marktanteil (`kernbeschraenkung_nie_bagatell`).
* Das Bagatellkartell geht der Freistellung vor: Wer die Schwelle einhält, braucht die vier Voraussetzungen des § 2 Abs 1 nicht
  (`bagatell_geht_vor`).
* Nichtig sind verbotene Vereinbarungen und Beschlüsse, aber nicht abgestimmte Verhaltensweisen (`nichtig_nur_vereinbarung_beschluss`).
* **Ausgewiesen:** `kernbeschraenkung_nie_bagatell`, `bagatell_geht_vor`, `nichtig_nur_vereinbarung_beschluss`, `verboten_vereinbarung_nichtig` und `freistellung_braucht_alle` entfalten die Reihenfolge der Prüfung in `beurteile` und `nichtig` und die Definition von `Freistellung.alle`; sie sind keine Aussagen über das Gesetz, die der Wortlaut nicht schon macht. Inhalt haben die Grenzen (`bagatell_grenzen`) und die Monotonie in den Teilnehmern.

## Nicht modelliert

* @nicht-modelliert 20004174/p1/abs2: Beispiele verbotener Kartelle. Ob der Wettbewerb beschränkt ist, ist Eingabe (`beschraenkung`).
* @nicht-modelliert 20004174/p2/abs2/z2, 20004174/p2/abs2/z3, 20004174/p2/abs2/z5, 20004174/p2/abs2/s1: Ausnahmen für Buch- und Zeitschriftenhandel, Genossenschaften und Landwirtschaft; ob eine vorliegt, ist Eingabe (`sonstigeAusnahme`).
* Spürbarkeit, relevanter Markt, Marktanteilsberechnung, Handelsbeeinträchtigung (Unionsrecht, Art 101 AEUV), Zurechnung der Anteile
  verbundener Unternehmen, die Beispielliste des § 1 Abs 2 Z 4 und 5 (andere Bedingungen, Kopplung) als eigene Tatbestände,
  die Ausnahmen des § 2 Abs 2 Z 2, 3 und 5 im Einzelnen, die Beweislast, die Rechtsfolgen (Abstellung, Geldbuße: siehe
  `KartG.Geldbusse`), Verbandsklagen und Schadenersatz.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2 KartG, OGH RS0120914, RS0120921, RS0106875 | `bagatell_grenzen`, `bagatell_horizontal_weniger_teilnehmer`, `kernbeschraenkung_nie_bagatell`, `bagatell_geht_vor`, `nichtig_nur_vereinbarung_beschluss`, `verboten_vereinbarung_nichtig`, `freistellung_braucht_alle`

namespace AustrianLawLean.KartG.Kartellverbot

/-- § 2 Abs 2 Z 1 KartG: Stehen die beteiligten Unternehmer zueinander im Wettbewerb (horizontal) oder nicht (vertikal)? -/
inductive Beziehung where
  /-- Die Unternehmer stehen zueinander im Wettbewerb: ihre Anteile zählen zusammen (höchstens 10 %). -/
  | horizontal
  /-- Die Unternehmer stehen nicht zueinander im Wettbewerb: jeder darf höchstens 15 % haben. -/
  | vertikal
  deriving DecidableEq, Repr

/-- § 1 Abs 1 und 3 KartG: Die drei Formen eines Kartells. Nichtig sind nur Vereinbarungen und Beschlüsse.
    * @key 20004174/p1/abs1 -/inductive Form where
  /-- Vereinbarung zwischen Unternehmern. -/
  | vereinbarung
  /-- Beschluss einer Unternehmervereinigung. -/
  | beschluss
  /-- Aufeinander abgestimmte Verhaltensweise (keine Vereinbarung). -/
  | abgestimmt
  deriving DecidableEq, Repr

/-- § 2 Abs 2 Z 1 KartG (am Ende): Die Kernbeschränkungen, die ein Bagatellkartell ausschließen, wenn sie bezweckt sind. -/
structure Kernbeschraenkung where
  /-- Festsetzung der Verkaufspreise wird bezweckt. -/
  verkaufspreise : Bool := false
  /-- Einschränkung der Erzeugung oder des Absatzes wird bezweckt. -/
  erzeugungOderAbsatz : Bool := false
  /-- Aufteilung der Märkte wird bezweckt. -/
  marktaufteilung : Bool := false
  deriving DecidableEq, Repr

/-- Ob mindestens eine Kernbeschränkung bezweckt ist.
    * @key 20004174/p2/abs2/z1 -/def Kernbeschraenkung.irgendeine (k : Kernbeschraenkung) : Bool :=
  k.verkaufspreise || k.erzeugungOderAbsatz || k.marktaufteilung

/-- § 2 Abs 1 KartG: Die vier Voraussetzungen der Freistellung (kumulativ, OGH RS0120921). -/
structure Freistellung where
  /-- Beitrag zur Verbesserung der Warenerzeugung oder -verteilung oder zur Förderung des technischen oder wirtschaftlichen
      Fortschritts. -/
  beitrag : Bool
  /-- Die Verbraucher sind an dem entstehenden Gewinn angemessen beteiligt. -/
  verbraucherBeteiligt : Bool
  /-- Alle auferlegten Beschränkungen sind für die Ziele unerlässlich (Abs 1 lit a). -/
  unerlaesslich : Bool
  /-- Es wird nicht die Möglichkeit eröffnet, für einen wesentlichen Teil der Waren den Wettbewerb auszuschalten (Abs 1 lit b). -/
  keinAusschluss : Bool
  deriving DecidableEq, Repr

/-- Alle vier Voraussetzungen des § 2 Abs 1 KartG liegen vor.
    * @key 20004174/p2/abs1 -/def Freistellung.alle (f : Freistellung) : Bool :=
  f.beitrag && f.verbraucherBeteiligt && f.unerlaesslich && f.keinAusschluss

/-- Ein Sachverhalt für das Kartellverbot (§§ 1, 2 KartG). Anteile in Promille. -/
structure Vereinbarung where
  /-- Form des Kartells (§ 1 Abs 1). -/
  form : Form
  /-- Der Wettbewerb wird bezweckt oder bewirkt (spürbar) beschränkt (§ 1 Abs 1; Entscheidung des Aufrufers). -/
  beschraenkung : Bool
  /-- Wettbewerber oder nicht (§ 2 Abs 2 Z 1). -/
  beziehung : Beziehung
  /-- Marktanteile der beteiligten Unternehmer am relevanten Markt in Promille, einer je Unternehmer; alle Beteiligten, mindestens zwei (eine leere Liste ist
      nicht „kein Anteil“, sondern fehlende Eingabe, und ergäbe fälschlich ein Bagatellkartell). -/
  anteile : List Nat
  /-- Bezweckte Kernbeschränkungen (§ 2 Abs 2 Z 1 am Ende). -/
  kern : Kernbeschraenkung := {}
  /-- Eine der Ausnahmen des § 2 Abs 2 Z 2, 3 oder 5 liegt vor (Schalter, nicht geprüft). -/
  sonstigeAusnahme : Bool := false
  /-- Die vier Voraussetzungen des § 2 Abs 1. -/
  freistellung : Freistellung

/-- § 2 Abs 2 Z 1 KartG: Bagatellschwelle nach Marktanteilen, ohne die Kernbeschränkungen. Wettbewerber: Summe der Anteile höchstens
    10 % (100 Promille). Nicht-Wettbewerber: jeder Anteil höchstens 15 % (150 Promille).
    * @key 20004174/p2/abs2/z1 -/def bagatellAnteile (b : Beziehung) (anteile : List Nat) : Bool :=
  match b with
  | .horizontal => decide (anteile.sum ≤ 100)
  | .vertikal => anteile.all (fun a => decide (a ≤ 150))

/-- § 2 Abs 2 Z 1 KartG: Bagatellkartell. Die Schwelle wird eingehalten, und keine der drei Kernbeschränkungen wird bezweckt.
    * @key 20004174/p2/abs2/z1 -/def bagatell (v : Vereinbarung) : Bool :=
  bagatellAnteile v.beziehung v.anteile && !v.kern.irgendeine

/-- OGH RS0120914 (§ 2 Abs 2 Z 1 KartG 2005): Die Schwellen dürfen während der gesamten Dauer des Bestands des Kartells nicht
    überschritten werden. `verlauf` sind die Anteilslisten zu den Messpunkten; alle müssen die Schwelle einhalten. -/
def bagatellDauer (b : Beziehung) (verlauf : List (List Nat)) : Bool :=
  verlauf.all (bagatellAnteile b)

/-- Die Beurteilung nach §§ 1 und 2 KartG (die Rechtsfolge ist ein Typ, kein Bool). -/
inductive Beurteilung where
  /-- Kein Kartell im Sinn des § 1 Abs 1 (keine Beschränkung des Wettbewerbs). -/
  | keinKartell
  /-- Vom Verbot ausgenommen: Bagatellkartell (§ 2 Abs 2 Z 1) oder eine sonstige Ausnahme des § 2 Abs 2. -/
  | ausgenommen
  /-- Vom Verbot ausgenommen, weil die vier Voraussetzungen des § 2 Abs 1 vorliegen (Freistellung). -/
  | freigestellt
  /-- Verboten nach § 1 Abs 1. -/
  | verboten
  deriving DecidableEq, Repr

/-- §§ 1 und 2 KartG: Beurteilung. Keine Beschränkung: kein Kartell. Sonst: eine „jedenfalls“ geltende Ausnahme des § 2 Abs 2
    (Bagatellkartell oder sonstige Ausnahme) nimmt aus; sonst die Freistellung nach Abs 1; sonst ist das Kartell verboten.
    * @key 20004174/p1/abs1, 20004174/p2/abs1, 20004174/p2/abs2/satz1 -/def beurteile (v : Vereinbarung) : Beurteilung :=
  if !v.beschraenkung then .keinKartell
  else if bagatell v || v.sonstigeAusnahme then .ausgenommen
  else if v.freistellung.alle then .freigestellt
  else .verboten

/-- § 1 Abs 3 KartG: Nichtig sind die nach Abs 1 verbotenen Vereinbarungen und Beschlüsse (nicht die abgestimmten
    Verhaltensweisen).
    * @key 20004174/p1/abs3 -/def nichtig (v : Vereinbarung) : Bool :=
  decide (beurteile v = .verboten) && (decide (v.form = .vereinbarung) || decide (v.form = .beschluss))

/-- § 1 Abs 4 KartG: Eine Preisempfehlung steht einem Kartell gleich, wenn sie den Wettbewerb beschränkt (bezweckt oder bewirkt); das gilt nicht, wenn
    ausdrücklich auf die Unverbindlichkeit hingewiesen wird und Druck weder ausgeübt werden soll noch ausgeübt wird.
    * @key 20004174/p1/abs4/satz1, 20004174/p1/abs4/satz2 -/def empfehlungskartell (beschraenkung unverbindlichHingewiesen druckBeabsichtigt druckAusgeuebt : Bool) : Bool :=
  beschraenkung && !(unverbindlichHingewiesen && !druckBeabsichtigt && !druckAusgeuebt)

/-- Die Bagatellgrenzen: Wettbewerber mit zusammen 10 % (100 Promille) sind ein Bagatellkartell, mit 10,1 % nicht; Nicht-Wettbewerber mit je
    15 % ja, mit 15,1 % nein. Die zwei Fälle sind nicht austauschbar: dieselben Anteile 60 und 60 Promille ergeben horizontal (zusammen 120)
    kein Bagatellkartell, vertikal schon. -/
theorem bagatell_grenzen :
    bagatellAnteile .horizontal [50, 50] = true ∧ bagatellAnteile .horizontal [50, 51] = false ∧
    bagatellAnteile .vertikal [150, 150] = true ∧ bagatellAnteile .vertikal [150, 151] = false ∧
    bagatellAnteile .horizontal [60, 60] = false ∧ bagatellAnteile .vertikal [60, 60] = true := by
  decide

/-- Bei Wettbewerbern gilt die Schwelle für die Summe: Ein Bagatellkartell mit einem weiteren Beteiligten ist auch ohne ihn eines (jeder
    zusätzliche Wettbewerber verbraucht Spielraum, er schafft nie welchen). -/
theorem bagatell_horizontal_weniger_teilnehmer (a : Nat) (rest : List Nat)
    (h : bagatellAnteile .horizontal (a :: rest) = true) : bagatellAnteile .horizontal rest = true := by
  unfold bagatellAnteile at h ⊢
  have h' : (a :: rest).sum ≤ 100 := of_decide_eq_true h
  have hs : (a :: rest).sum = a + rest.sum := List.sum_cons
  exact decide_eq_true (by omega)

/-- Bei Nicht-Wettbewerbern gilt die Schwelle je Unternehmer: Ein Bagatellkartell bleibt eines, wenn ein Beteiligter ausscheidet. -/
theorem bagatell_vertikal_weniger_teilnehmer (a : Nat) (rest : List Nat)
    (h : bagatellAnteile .vertikal (a :: rest) = true) : bagatellAnteile .vertikal rest = true := by
  simp only [bagatellAnteile, List.all_cons, Bool.and_eq_true] at h ⊢
  exact h.2

/-- § 2 Abs 2 Z 1 am Ende: Wird eine Kernbeschränkung bezweckt (Verkaufspreise, Erzeugung oder Absatz, Marktaufteilung), ist es nie ein
    Bagatellkartell, auch nicht bei einem Marktanteil von 1 Promille. -/
theorem kernbeschraenkung_nie_bagatell (v : Vereinbarung) (h : v.kern.irgendeine = true) : bagatell v = false := by
  simp [bagatell, h]

/-- Das Bagatellkartell geht der Freistellung vor: Wer ein Bagatellkartell betreibt, ist ausgenommen, auch wenn keine der vier Voraussetzungen des § 2 Abs 1
    vorliegt (sofern der Wettbewerb beschränkt wird; sonst gibt es kein Kartell). -/
theorem bagatell_geht_vor (v : Vereinbarung) (hb : v.beschraenkung = true) (h : bagatell v = true) :
    beurteile v = .ausgenommen := by
  simp [beurteile, hb, h]

/-- Nichtig sind nur Vereinbarungen und Beschlüsse (§ 1 Abs 3): Eine abgestimmte Verhaltensweise ist nie nichtig, auch wenn sie verboten ist. -/
theorem nichtig_nur_vereinbarung_beschluss (v : Vereinbarung) (h : v.form = .abgestimmt) : nichtig v = false := by
  simp [nichtig, h]

/-- Ein verbotenes Kartell in Form einer Vereinbarung oder eines Beschlusses ist nichtig. -/
theorem verboten_vereinbarung_nichtig (v : Vereinbarung) (h : beurteile v = .verboten) (hf : v.form ≠ .abgestimmt) :
    nichtig v = true := by
  cases hform : v.form <;> simp_all [nichtig]

/-- Alle vier Voraussetzungen des § 2 Abs 1 sind nötig: fehlt eine, gilt die Freistellung nicht (`Freistellung.alle` ist `false`). -/
theorem freistellung_braucht_alle (f : Freistellung) (h : f.beitrag = false ∨ f.verbraucherBeteiligt = false ∨ f.unerlaesslich = false ∨ f.keinAusschluss = false) :
    f.alle = false := by
  rcases h with h | h | h | h <;> simp [Freistellung.alle, h]

/-- Die Voraussetzungen sind vollständig freigestellt (Beispiel). -/
def freistellungVoll : Freistellung := ⟨true, true, true, true⟩

/-- Beispiel: keine Voraussetzung der Freistellung erfüllt. -/
def freistellungKeine : Freistellung := ⟨false, false, false, false⟩

/-- Beispielvereinbarung: Zwei Wettbewerber, zusammen 18 % (180 Promille), sie sprechen Verkaufspreise ab (bezweckt), keine Freistellung. -/
def preisabsprache : Vereinbarung :=
  { form := .vereinbarung, beschraenkung := true, beziehung := .horizontal, anteile := [90, 90],
    kern := { verkaufspreise := true }, freistellung := freistellungKeine }

/-- Beispiel: Zwei Wettbewerber, zusammen 8 % (80 Promille), tauschen Informationen aus, die den Wettbewerb bewirkt beschränken, ohne Kernbeschränkung. -/
def kleinesKartell : Vereinbarung :=
  { form := .abgestimmt, beschraenkung := true, beziehung := .horizontal, anteile := [40, 40], freistellung := freistellungKeine }

/-- Beispiel: Forschungskooperation, die alle vier Voraussetzungen des § 2 Abs 1 erfüllt, zwei Wettbewerber mit zusammen 30 %. -/
def forschungskooperation : Vereinbarung :=
  { form := .vereinbarung, beschraenkung := true, beziehung := .horizontal, anteile := [150, 150], freistellung := freistellungVoll }

/-- Beispiel: Vereinbarung ohne Beschränkung des Wettbewerbs. -/
def harmlos : Vereinbarung :=
  { form := .vereinbarung, beschraenkung := false, beziehung := .horizontal, anteile := [500, 400], freistellung := freistellungKeine }

/-- Nicht-Leerheit: Jeder Ausgang der Beurteilung kommt vor (verboten und nichtig, ausgenommen als Bagatellkartell, freigestellt, kein Kartell);
    die Preisabsprache ist nichtig, die abgestimmte Verhaltensweise nicht, wenn sie verboten wäre. -/
theorem beurteile_beispiele :
    beurteile preisabsprache = .verboten ∧ nichtig preisabsprache = true ∧
    beurteile kleinesKartell = .ausgenommen ∧ bagatell kleinesKartell = true ∧
    beurteile forschungskooperation = .freigestellt ∧
    beurteile harmlos = .keinKartell ∧ nichtig harmlos = false ∧
    beurteile { kleinesKartell with anteile := [60, 60] } = .verboten ∧
    nichtig { kleinesKartell with anteile := [60, 60] } = false := by
  decide

/-- Beispiele zum Verlauf (RS0120914): Ein Kartell, das zwei Jahre lang 80 Promille und im dritten Jahr 130 Promille Marktanteil erreicht,
    ist über die Dauer kein Bagatellkartell; bleibt es bei 80 und 100, ist es eines. -/
theorem bagatell_dauer_beispiele :
    bagatellDauer .horizontal [[40, 40], [40, 40], [70, 60]] = false ∧
    bagatellDauer .horizontal [[40, 40], [50, 50]] = true := by
  decide

/-- Beispiele zur Empfehlung (§ 1 Abs 4): Unverbindliche Preisempfehlung ohne Druck ist ausgenommen; mit Druck oder ohne Hinweis steht sie dem
    Kartell gleich; ohne Beschränkung des Wettbewerbs gibt es gar keinen Empfehlungskartell. -/
theorem empfehlung_beispiele :
    empfehlungskartell true true false false = false ∧
    empfehlungskartell true true false true = true ∧
    empfehlungskartell true false false false = true ∧
    empfehlungskartell false false true true = false := by
  decide

end AustrianLawLean.KartG.Kartellverbot
