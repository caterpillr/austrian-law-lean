/-!
# Kartellgesetz 2005: Marktbeherrschung und Missbrauchsverbot (§§ 4, 4a, 5 KartG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Kartellgesetz 2005 (KartG 2005) § 4 (`NOR40236030`), § 4a
(`NOR40236053`) und § 5 (`NOR40146402`). Eine Abfrage mit `--datum 2028-01-01` liefert für alle drei Paragraphen dieselben
Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht.

Zitate:
* **§ 4 Abs 1 KartG (Anfang):** „Marktbeherrschend im Sinn dieses Bundesgesetzes ist ein Unternehmer, der als Anbieter oder
  Nachfrager 1. keinem oder nur unwesentlichem Wettbewerb ausgesetzt ist oder 2. eine im Verhältnis zu den anderen Wettbewerbern
  überragende Marktstellung hat; […]“
* **§ 4 Abs 2 KartG:** „Wenn ein Unternehmer als Anbieter oder Nachfrager am relevanten Markt 1. einen Anteil von mindestens 30%
  hat oder 2. einen Anteil von mehr als 5% hat und dem Wettbewerb von höchstens zwei Unternehmern ausgesetzt ist oder 3. einen
  Anteil von mehr als 5% hat und zu den vier größten Unternehmern auf diesem Markt gehört, die zusammen einen Anteil von
  mindestens 80% haben, dann trifft ihn die Beweislast, dass die Voraussetzungen nach Abs. 1 nicht vorliegen.“
* **§ 4 Abs 2a KartG:** „Wenn eine Gesamtheit von Unternehmern als Anbieter oder Nachfrager am relevanten Markt zusammen 1. einen
  Anteil von mindestens 50 % hat und aus drei oder weniger Unternehmern besteht oder 2. einen Anteil von mindestens zwei Dritteln
  hat und aus fünf oder weniger Unternehmern besteht, dann trifft die beteiligten Unternehmer die Beweislast, dass die
  Voraussetzungen nach Abs. 1a nicht bestehen.“
* **§ 4a KartG:** „Als marktbeherrschend gilt auch ein Unternehmer, der eine im Verhältnis zu seinen Abnehmern oder Lieferanten
  überragende Marktstellung hat; eine solche liegt insbesondere vor, wenn diese zur Vermeidung schwerwiegender betriebswirtschaftlicher
  Nachteile auf die Aufrechterhaltung der Geschäftsbeziehung angewiesen sind. Ein Unternehmer, der als Vermittler auf einem
  mehrseitigen digitalen Markt tätig ist, gilt auch als marktbeherrschend, wenn die Nachfrager seiner Vermittlungsleistungen auf die
  Begründung einer Geschäftsbeziehung zur Vermeidung schwerwiegender betriebswirtschaftlicher Nachteile angewiesen sind.“
* **§ 5 Abs 1 KartG:** „Der Missbrauch einer marktbeherrschenden Stellung ist verboten. Dieser Missbrauch kann insbesondere in
  Folgendem bestehen: 1. der Forderung nach Einkaufs- oder Verkaufspreisen oder nach sonstigen Geschäftsbedingungen, die von
  denjenigen abweichen, die sich bei wirksamem Wettbewerb mit hoher Wahrscheinlichkeit ergeben würden, […] 2. der Einschränkung der
  Erzeugung, des Absatzes oder der technischen Entwicklung zum Schaden der Verbraucher, 3. der Benachteiligung von Vertragspartnern
  im Wettbewerb durch Anwendung unterschiedlicher Bedingungen bei gleichwertigen Leistungen, 4. der an die Vertragsschließung
  geknüpften Bedingung, dass die Vertragspartner zusätzliche Leistungen annehmen, die weder sachlich noch nach Handelsbrauch in
  Beziehung zum Vertragsgegenstand stehen, 5. dem sachlich nicht gerechtfertigten Verkauf von Waren unter dem Einstandspreis.“
* **§ 5 Abs 2 KartG:** „Im Fall des Abs. 1 Z 5 trifft den marktbeherrschenden Unternehmer die Beweislast für die Widerlegung des
  Anscheins eines Verkaufs unter dem Einstandspreis sowie für die sachliche Rechtfertigung eines solchen Verkaufs.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "KartG 2005 §4" --gericht Justiz --text` (zehn Rechtssätze) und `ris.py judikatur "KartG 2005 §5" --gericht Justiz
--text` (zehn von 37).
* **OGH RS0110205** (zu § 4 KartG 2005): »Marktbeherrschung liegt vor, wenn ein Unternehmen in der Lage ist, die Aufrechterhaltung
  eines wirksamen Wettbewerbs auf dem relevanten Markt zu verhindern, indem es die Möglichkeit hat, sich seinen Wettbewerbern, seinen
  Abnehmern und letztlich den Verbrauchern gegenüber in einem nennenswerten Umfang unabhängig zu verhalten.« Das Modell rechnet die
  Vermutung der Marktanteile; die Frage, ob Marktbeherrschung nach Abs 1 vorliegt, ist ein Beweisergebnis (`Beweislage`).
* **OGH RS0063539:** »Der relevante Markt ist nach örtlichen, zeitlichen und sachlichen Kriterien zu bestimmen.« Die Abgrenzung des
  relevanten Marktes ist Sache des Aufrufers; das Modell nimmt die Anteile als gegeben.
* **OGH RS0123263** (zu § 5 Abs 1 KartG 2005 und UWG): »Sowohl marktmissbräuchliches als auch lauterkeitswidriges Verhalten ist am
  selben Maßstab, nämlich jenem des sachgerechten Leistungswettbewerbs, zu beurteilen.« (Anschluss an `UWG.Geschaeftspraktik`; das Modell
  prüft das nicht.)

## Modellannahmen

* Anteile stehen in Promille (5 % sind 50 Promille, 30 % sind 300, 80 % sind 800). „Zwei Drittel“ ist als `3 * Anteil ≥ 2000`
  gerechnet.
* Die Vermutung nach Abs 2 und Abs 2a ist eine **Umkehr der Beweislast**, keine Fiktion. Das Modell trennt deshalb die Vermutung
  (`vermutung`) vom Ergebnis (`beurteile`): Ist Marktbeherrschung erwiesen oder widerlegt, entscheidet das; bleibt sie unklar, trägt der
  Unternehmer die Beweislast (`beweislast_nicht_erwiesen`).
* Abs 2 Z 2 („dem Wettbewerb von höchstens zwei Unternehmern ausgesetzt“) ist als Zahl der Wettbewerber des Unternehmers gelesen.
  Abs 2 Z 3 braucht, dass der Unternehmer zu den vier größten gehört und diese vier zusammen mindestens 80 % haben.
* § 4a gilt „auch“: Wer die relative Marktmacht hat, gilt als marktbeherrschend; die Frage, ob der Abnehmer „angewiesen“ ist,
  entscheidet der Aufrufer (`Marktmacht.relativ`). Satz 2 erfasst Vermittler auf mehrseitigen digitalen Märkten; er gilt seit 10. September 2021.
* § 5 Abs 1 zählt Beispiele „insbesondere“ auf; ein Missbrauch außerhalb der Liste ist möglich (Eingabe sonstigerMissbrauch). Die Beispiele
  Z 1 bis Z 4 prüft das Modell nicht im Inhalt (Preisvergleich, Bedingungen), sie sind Eingaben des Aufrufers. Z 5 ist gerechnet: Verkaufspreis
  unter Einstandspreis (in Cent).

## Befunde

* Schon 30 % Marktanteil verschieben die Beweislast; 29,9 % tun es allein nicht (`vermutung_30_prozent`). Wer mehr als 5 % hat
  und nur zwei Wettbewerber, trägt sie auch ohne 30 % (`vermutung_beispiele`).
* Die Vermutung kehrt nur die Beweislast um: Bei erwiesenem Gegenteil bleibt es dabei, dass keine Marktbeherrschung vorliegt
  (`gegenbeweis_widerlegt`).
* Beim Verkauf unter Einstandspreis trägt der Marktbeherrscher die Beweislast für Widerlegung und Rechtfertigung (§ 5 Abs 2); er verliert,
  wenn er beides schuldig bleibt (`unter_einstand_beweislast`).
* Ohne Marktbeherrschung gibt es nie ein Missbrauchsverbot nach § 5 (`ohne_beherrschung_kein_missbrauch`), aber § 4a erweitert den
  Kreis auf Unternehmer mit relativer Marktmacht.
* **Ausgewiesen:** `keine_vermutung_nicht_erwiesen`, `beweislast_nicht_erwiesen`, `gegenbeweis_widerlegt`, `relative_marktmacht_genuegt` und `ohne_beherrschung_kein_missbrauch` entfalten die Fallunterscheidung in `beurteile`
  und `missbrauchVerboten`; `unter_einstand_beweislast` und `missbrauch_beispiele` sind Rechenbeispiele. Inhalt haben die Schwellen (`vermutung_30_prozent`, `vermutung_beispiele`, `vermutung_gesamtheit_beispiele`).
  `vermutungGesamtheit n summe` setzt voraus, dass `n` die Zahl der Unternehmer der Gesamtheit ist (mindestens zwei); mit `n = 0` ist sie trivial wahr.

## Nicht modelliert

* @nicht-modelliert 20004174/p4/abs1a: Wann mehrere Unternehmer gemeinsam marktbeherrschend sind, hängt vom Wettbewerb zwischen ihnen ab; gerechnet ist nur die Vermutung des Abs 2a.
* Abgrenzung des relevanten Marktes, Marktanteilsberechnung, die Kriterien des § 4 Abs 1 im Einzelnen (Finanzkraft, Zugang zu
  Daten, Netzwerkeffekte), kollektive Marktbeherrschung (Abs 1a) im Inhalt, Abs 3 (aufgehoben), die Inhalte der Beispiele § 5 Abs 1
  Z 1 bis 4, die sachliche Rechtfertigung im Einzelnen, Rechtsfolgen (siehe `KartG.Geldbusse` und `KartG.Abstellung`, dort auch § 6).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 4a, 5 KartG, OGH RS0110205, RS0063539, RS0123263 | `vermutung_30_prozent`, `beweislast_nicht_erwiesen`, `gegenbeweis_widerlegt`, `relative_marktmacht_genuegt`, `kartg_relative_marktmacht`, `unter_einstand_beweislast`, `ohne_beherrschung_kein_missbrauch`

namespace AustrianLawLean.KartG.Marktbeherrschung

/-- § 4 Abs 2 KartG: Angaben zum Unternehmer und zum relevanten Markt für die Vermutung. Anteile in Promille. -/
structure Stellung where
  /-- Marktanteil des Unternehmers am relevanten Markt in Promille. -/
  anteil : Nat
  /-- Zahl der Unternehmer, deren Wettbewerb er ausgesetzt ist (Abs 2 Z 2). -/
  wettbewerber : Nat
  /-- Er gehört zu den vier größten Unternehmern auf dem Markt (Abs 2 Z 3). -/
  gehoertZuVierGroessten : Bool
  /-- Die vier größten Unternehmer haben zusammen so viele Promille (Abs 2 Z 3). -/
  anteilVierGroesste : Nat
  deriving DecidableEq, Repr

/-- Der Grund einer Vermutung nach § 4 Abs 2 KartG. -/
inductive Vermutungsgrund where
  /-- Abs 2 Z 1: Anteil von mindestens 30 %. -/
  | z1
  /-- Abs 2 Z 2: Anteil von mehr als 5 % und höchstens zwei Wettbewerber. -/
  | z2
  /-- Abs 2 Z 3: Anteil von mehr als 5 % und unter den vier größten mit zusammen mindestens 80 %. -/
  | z3
  deriving DecidableEq, Repr

/-- § 4 Abs 2 KartG: Die Gründe, aus denen den Unternehmer die Beweislast trifft, dass keine Marktbeherrschung vorliegt.
    * @key 20004174/p4/abs2 -/def vermutung (s : Stellung) : List Vermutungsgrund :=
  (if 300 ≤ s.anteil then [Vermutungsgrund.z1] else []) ++
  (if 50 < s.anteil ∧ s.wettbewerber ≤ 2 then [Vermutungsgrund.z2] else []) ++
  (if 50 < s.anteil ∧ s.gehoertZuVierGroessten = true ∧ 800 ≤ s.anteilVierGroesste then [Vermutungsgrund.z3] else [])

/-- § 4 Abs 2a KartG: Eine Gesamtheit von Unternehmern (Zahl `n`, zusammen `summe` Promille): mindestens 50 % bei höchstens drei oder
    mindestens zwei Drittel bei höchstens fünf Unternehmern. Dann trifft die Beteiligten die Beweislast, dass die Voraussetzungen des Abs 1a
    nicht bestehen.
    * @key 20004174/p4/abs2a -/def vermutungGesamtheit (n summe : Nat) : Bool :=
  (decide (500 ≤ summe) && decide (n ≤ 3)) || (decide (2000 ≤ 3 * summe) && decide (n ≤ 5))

/-- Das Ergebnis der Beweiswürdigung zur Marktbeherrschung nach § 4 Abs 1 KartG. -/
inductive Beweislage where
  /-- Die Voraussetzungen des Abs 1 sind erwiesen. -/
  | erwiesen
  /-- Das Gegenteil ist erwiesen: Der Unternehmer ist Wettbewerbsdruck ausgesetzt und hat keine überragende Marktstellung. -/
  | widerlegt
  /-- Weder das eine noch das andere ist erwiesen. -/
  | nichtErwiesen
  deriving DecidableEq, Repr

/-- Die Marktstellung als Ergebnis. -/
inductive Marktstellung where
  /-- Der Unternehmer ist marktbeherrschend (§ 4 Abs 1 oder § 4a). -/
  | marktbeherrschend
  /-- Der Unternehmer ist nicht marktbeherrschend. -/
  | nichtMarktbeherrschend
  deriving DecidableEq, Repr

/-- § 4a KartG: Woraus sich die Marktmacht im Verhältnis zu bestimmten Partnern ergeben soll. -/
inductive Marktmacht where
  /-- Satz 1: im Verhältnis zu Abnehmern oder Lieferanten. `ueberragend`: Die Marktstellung ihnen gegenüber ist überragend, insbesondere weil sie auf die Geschäftsbeziehung angewiesen sind. -/
  | gegenueberPartnern (ueberragend : Bool)
  /-- Satz 2: Vermittler auf einem digitalen Markt. `mehrseitigDigital`: Der Markt ist mehrseitig und digital. `nachfragerAngewiesen`: Die Nachfrager der Vermittlung müssen mit ihm ins Geschäft kommen, um schwerwiegende betriebswirtschaftliche Nachteile zu vermeiden. -/
  | vermittler (mehrseitigDigital nachfragerAngewiesen : Bool)
  deriving DecidableEq, Repr

/-- § 4a KartG: Gilt der Unternehmer deshalb als marktbeherrschend? Satz 2 verlangt keine schon bestehende Geschäftsbeziehung.
    * @key 20004174/p4a/t1/satz1, 20004174/p4a/t1/satz2 -/
def Marktmacht.relativ : Marktmacht → Bool
  | .gegenueberPartnern ueberragend => ueberragend
  | .vermittler digital angewiesen => digital && angewiesen

/-- § 4 Abs 1, 2 und § 4a KartG: Marktstellung. Erwiesen: marktbeherrschend; widerlegt: nicht; unklar: die Vermutung entscheidet (Beweislast
    beim Unternehmer). Relative Marktmacht nach § 4a gilt zusätzlich als Marktbeherrschung (`relativ`, siehe `Marktmacht.relativ`).
    * @key 20004174/p4/abs1 -/def beurteile (s : Stellung) (relativ : Bool) (b : Beweislage) : Marktstellung :=
  if relativ then .marktbeherrschend
  else match b with
    | .erwiesen => .marktbeherrschend
    | .widerlegt => .nichtMarktbeherrschend
    | .nichtErwiesen => if (vermutung s).isEmpty then .nichtMarktbeherrschend else .marktbeherrschend

/-- § 5 Abs 1 Z 1 bis 5 KartG: Beispiele missbräuchlichen Verhaltens. -/
inductive Beispiel where
  /-- Z 1: Preise oder Geschäftsbedingungen, die von den Bedingungen wirksamen Wettbewerbs abweichen. -/
  | preisabweichung
  /-- Z 2: Einschränkung von Erzeugung, Absatz oder technischer Entwicklung zum Schaden der Verbraucher. -/
  | einschraenkung
  /-- Z 3: Benachteiligung von Vertragspartnern durch unterschiedliche Bedingungen. -/
  | diskriminierung
  /-- Z 4: Kopplung mit sachlich nicht zusammenhängenden Zusatzleistungen. -/
  | kopplung
  /-- Z 5: Verkauf unter dem Einstandspreis ohne sachliche Rechtfertigung. -/
  | unterEinstand
  deriving DecidableEq, Repr

/-- § 5 Abs 2 KartG: Nur bei Z 5 trifft den Marktbeherrscher die Beweislast (für die Widerlegung des Anscheins und die Rechtfertigung).
    * @key 20004174/p5/abs2 -/def beweislastMarktbeherrscher : Beispiel → Bool
  | .unterEinstand => true
  | _ => false

/-- § 5 Abs 1 Z 5 KartG: Der Anschein eines Verkaufs unter dem Einstandspreis: Verkaufspreis kleiner als Einstandspreis (Cent).
    * @key 20004174/p5/abs1/z5 -/def unterEinstandspreis (verkaufspreisCent einstandspreisCent : Nat) : Bool :=
  decide (verkaufspreisCent < einstandspreisCent)

/-- § 5 Abs 1 Z 5 und Abs 2 KartG: Der Verkauf unter Einstandspreis ist verboten, wenn der Verkäufer marktbeherrschend ist, der Anschein
    besteht, er den Anschein nicht widerlegt und den Verkauf nicht sachlich rechtfertigt. Widerlegung und Rechtfertigung liegen in der
    Beweislast des Marktbeherrschers.
    * @key 20004174/p5/abs1/z5, 20004174/p5/abs2 -/def unterEinstandVerboten (m : Marktstellung) (verkaufspreisCent einstandspreisCent : Nat)
    (anscheinWiderlegt sachlichGerechtfertigt : Bool) : Bool :=
  decide (m = .marktbeherrschend) && unterEinstandspreis verkaufspreisCent einstandspreisCent &&
    !anscheinWiderlegt && !sachlichGerechtfertigt

/-- § 5 Abs 1 KartG: Der Missbrauch einer marktbeherrschenden Stellung ist verboten. beispielErfuellt sagt, ob ein Beispiel der Z 1 bis 4 nach dem
    Urteil des Aufrufers erfüllt ist, sonstigerMissbrauch, ob ein anderer Missbrauch vorliegt (die Aufzählung ist nicht abschließend).
    * @key 20004174/p5/abs1 -/def missbrauchVerboten (m : Marktstellung) (beispielErfuellt sonstigerMissbrauch : Bool) : Bool :=
  decide (m = .marktbeherrschend) && (beispielErfuellt || sonstigerMissbrauch)

/-- 30 % genügen für die Vermutung, 29,9 % allein nicht (ohne die Ziffern 2 und 3 bei zehn Wettbewerbern und ohne Zugehörigkeit zu den
    großen Vier). -/
theorem vermutung_30_prozent :
    vermutung ⟨300, 10, false, 0⟩ = [.z1] ∧ vermutung ⟨299, 10, false, 0⟩ = [] := by
  decide

/-- Beispiele zu Z 2 und Z 3: 6 % und zwei Wettbewerber (Z 2); 6 % bei den vier größten mit zusammen 80 % (Z 3); 5 % genau reichen nicht
    („mehr als 5 %“). -/
theorem vermutung_beispiele :
    vermutung ⟨60, 2, false, 0⟩ = [.z2] ∧
    vermutung ⟨60, 8, true, 800⟩ = [.z3] ∧
    vermutung ⟨50, 2, true, 900⟩ = [] ∧
    vermutung ⟨300, 2, true, 900⟩ = [.z1, .z2, .z3] := by
  decide

/-- Die Vermutung nach Abs 2a: drei Unternehmer mit zusammen 50 % oder fünf Unternehmer mit zusammen zwei Dritteln (Promille 667). Vier Unternehmer mit 55 % sind
    nicht erfasst, wohl aber fünf mit 667 Promille. -/
theorem vermutung_gesamtheit_beispiele :
    vermutungGesamtheit 3 500 = true ∧ vermutungGesamtheit 3 499 = false ∧
    vermutungGesamtheit 4 550 = false ∧ vermutungGesamtheit 5 667 = true ∧
    vermutungGesamtheit 5 666 = false ∧ vermutungGesamtheit 6 900 = false := by
  decide

/-- Wer ohne Vermutung dasteht und dessen Marktbeherrschung nicht erwiesen ist, ist nicht marktbeherrschend (wenn auch keine relative Marktmacht
    besteht). -/
theorem keine_vermutung_nicht_erwiesen (s : Stellung) (h : vermutung s = []) :
    beurteile s false .nichtErwiesen = .nichtMarktbeherrschend := by
  simp [beurteile, h]

/-- Die Beweislastumkehr: Besteht die Vermutung und ist weder das eine noch das andere erwiesen, gilt der Unternehmer als marktbeherrschend. -/
theorem beweislast_nicht_erwiesen (s : Stellung) (h : vermutung s ≠ []) :
    beurteile s false .nichtErwiesen = .marktbeherrschend := by
  have : (vermutung s).isEmpty = false := by
    cases hv : vermutung s with
    | nil => exact absurd hv h
    | cons _ _ => rfl
  simp [beurteile, this]

/-- Ist das Gegenteil erwiesen, hilft die Vermutung nicht: Der Gegenbeweis bleibt möglich (ohne relative Marktmacht). -/
theorem gegenbeweis_widerlegt (s : Stellung) : beurteile s false .widerlegt = .nichtMarktbeherrschend := by
  simp [beurteile]

/-- § 4a KartG: Relative Marktmacht begründet Marktbeherrschung auch bei erwiesenem Gegenteil nach Abs 1 (denn § 4a gilt „auch“). -/
theorem relative_marktmacht_genuegt (s : Stellung) (b : Beweislage) : beurteile s true b = .marktbeherrschend := by
  simp [beurteile]

/-- Eine Buchungsplattform mit 12 % Marktanteil gilt als marktbeherrschend, wenn Hotels auf sie angewiesen sind, auch wenn sie dort noch nicht vertreten sind. Ist niemand auf sie angewiesen oder ist der Markt nicht mehrseitig und digital, gilt das nicht. -/
theorem kartg_relative_marktmacht :
    beurteile ⟨120, 6, false, 600⟩ (Marktmacht.vermittler true true).relativ .nichtErwiesen = .marktbeherrschend ∧ beurteile ⟨120, 6, false, 600⟩ (Marktmacht.vermittler true false).relativ .nichtErwiesen = .nichtMarktbeherrschend ∧ (Marktmacht.vermittler false true).relativ = false ∧
    (Marktmacht.gegenueberPartnern true).relativ = true ∧ (Marktmacht.gegenueberPartnern false).relativ = false := by
  decide

/-- Nicht-Leerheit der Ausgänge: Ein Verkauf zu 8,90 Euro bei einem Einstandspreis von 9,40 Euro (Cent 890 gegen 940) ist unter Einstandspreis; verboten,
    wenn der Verkäufer marktbeherrschend ist und weder den Anschein widerlegt noch rechtfertigt, nicht verboten bei sachlicher Rechtfertigung, bei erwiesener Widerlegung
    des Anscheins oder wenn der Verkäufer nicht marktbeherrschend ist. -/
theorem unter_einstand_beweislast :
    unterEinstandspreis 890 940 = true ∧ unterEinstandspreis 940 940 = false ∧
    unterEinstandVerboten .marktbeherrschend 890 940 false false = true ∧
    unterEinstandVerboten .marktbeherrschend 890 940 false true = false ∧
    unterEinstandVerboten .marktbeherrschend 890 940 true false = false ∧
    unterEinstandVerboten .nichtMarktbeherrschend 890 940 false false = false ∧
    beweislastMarktbeherrscher .unterEinstand = true ∧ beweislastMarktbeherrscher .kopplung = false := by
  decide

/-- Ohne Marktbeherrschung gibt es nie ein Missbrauchsverbot nach § 5 (egal, was der Unternehmer tut). -/
theorem ohne_beherrschung_kein_missbrauch (b s : Bool) : missbrauchVerboten .nichtMarktbeherrschend b s = false := by
  simp [missbrauchVerboten]

/-- Ein Marktbeherrscher, der kein Beispiel erfüllt und auch sonst nichts Missbräuchliches tut, verstößt nicht gegen § 5; mit einem erfüllten Beispiel
    schon. Beide Ausgänge kommen vor. -/
theorem missbrauch_beispiele :
    missbrauchVerboten .marktbeherrschend false false = false ∧
    missbrauchVerboten .marktbeherrschend true false = true ∧
    missbrauchVerboten .marktbeherrschend false true = true := by
  decide

/-- Beispielkette: Ein Unternehmer mit 35 % Marktanteil, ohne Beweisergebnis, gilt als marktbeherrschend; mit erwiesenem Gegenteil nicht; ein Unternehmer mit 12 %
    gilt es nur bei relativer Marktmacht (§ 4a). -/
theorem beurteile_beispiele :
    beurteile ⟨350, 6, false, 600⟩ false .nichtErwiesen = .marktbeherrschend ∧
    beurteile ⟨350, 6, false, 600⟩ false .widerlegt = .nichtMarktbeherrschend ∧
    beurteile ⟨120, 6, false, 600⟩ false .nichtErwiesen = .nichtMarktbeherrschend ∧
    beurteile ⟨120, 6, false, 600⟩ true .nichtErwiesen = .marktbeherrschend := by
  decide

end AustrianLawLean.KartG.Marktbeherrschung
