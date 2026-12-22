import AustrianLawLean.Grundlagen.Wertung

/-!
# Anmerkung des Zuschlags bei der Zwangsversteigerung und weitere Anmerkungen (GBG §§ 72, 73)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0, Allgemeines Grundbuchsgesetz 1955 (GBG 1955, BGBl. Nr. 39/1955, Gesetzesnummer `10001941`): § 72 (`NOR12025587`), § 73 (`NOR12025588`).

Zitate:
* **§ 72 GBG:**
  * § 72 Abs 1: „Jenes Gericht, bei dem die Zwangsversteigerung einer Liegenschaft vollzogen worden ist, hat die Anmerkung dieses Vollzuges von Amts wegen im Grundbuch zu verfügen.“
  * § 72 Abs 2: „Diese Anmerkung hat die Folge, daß weitere Eintragungen gegen den bisherigen Eigentümer nur für den Fall ein Recht bewirken, als die Versteigerung für unwirksam erklärt wird.“
  * § 72 Abs 3: „Ist eine Anfechtung der Versteigerung entweder nicht erfolgt oder endgültig abgewiesen worden, so findet auf Ansuchen der Beteiligten die Löschung aller nach der Anmerkung der Erteilung des Zuschlages gegen den bisherigen Eigentümer erwirkten Eintragungen und der etwa in bezug auf diese weiter vorgenommenen Eintragungen statt.“
* **§ 73 GBG:**
  * § 73: „Inwieweit das Grundbuchsgericht oder ein anderes Gericht in anderen Fällen eine Anmerkung anzuordnen hat, wird teils in diesem Bundesgesetz teils im Liegenschaftsteilungsgesetz, BGBl. Nr. 3/1930, teils in anderen Gesetzen bestimmt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz): § 72 sechs Treffer, § 73 keiner.

* § 72, OGH **RS0003162** (`ECLI:AT:OGH0002:1953:RS0003162`): Zu § 72 Abs 2: kein Rekursrecht des Erstehers gegen spätere Pfandrechte, nur zitiert. »Derjenige, zu dessen Gunsten der Zuschlag angemerkt wurde, hat kein Rekursrecht gegen die nach der Zuschlagerteilung erfolgte Bewilligung der zwangsweisen Pfandrechtsbegründung gegen den grundbücherlichen Eigentümer. Die Anmerkung des Zuschlages hat allerdings die Folge, dass weitere Eintragungen gegen den bisherigen Eigentümer nur für den Fall ein Recht bewirken, als die Versteigerung für unwirksam erklärt wird.«
* § 72, OGH **RS0117693** (`ECLI:AT:OGH0002:2003:RS0117693`): Eintragungen gegen den Verpflichteten bis zur Einverleibung des Erstehers möglich, nur zitiert. »Das unbeschränkte Eigentum erwirbt der Ersteher erst mit Rechtskraft des Zuschlags und nach vollständiger Erfüllung der Versteigerungsbedingungen. Jedenfalls bis zu diesem Zeitpunkt bleiben grundbücherliche Eintragungen gegen den Verpflichteten möglich, genauer gesagt sogar bis Einverleibung des Eigentumsrechts des Erstehers im Grundbuch, da ja bis zu diesem Grundbuchsakt nach wie vor der Verpflichtete im Sinne des § 21 GBG als Eigentümer der Liegenschaft erscheint. Nach § 72 GBG steht nicht einmal die Anmerkung des Zuschlags weiteren Eintragungen gegen den bisherigen Eigentümer der versteigerten Liegenschaft entgegen. Demnach kann der Ersteher eine gegen den noch im Grundbuch als Eigentümer einverleibten Verpflichteten erwirkte grundbücherliche Eintragung nicht erfolgreich mit dem Argument bekämpfen, er sei schon durch die Erteilung des Zuschlags Eigentümer geworden. Nach Rechtskraft des Zuschlags kann er lediglich die Löschung der gegen den bisherigen Eigentümer erwirkten Eintragungen verlangen (hier: Klagsanmerkung nach § 13c Abs 4 WEG 1975 nach Anmerkung des Zuschlages).«
* § 72, OGH **RS0002731** (`ECLI:AT:OGH0002:1932:RS0002731`): Zur Rangordnung nach Einleitung des Versteigerungsverfahrens, nur zitiert. »Die Anmerkung der Einleitung des Versteigerungsverfahrens steht der späteren Anmerkung der Rangordnung für ein aufzunehmendes Darlehen nicht im Wege. Der Gläubiger kann die Anmerkung der Rangordnung bis zum Schlusse der Meistbotsverteilungsverhandlung durch Einverleibung des Pfandrechtes ausnutzen.«

Nicht übernommen: RS0002685, RS0003243, RS0060341.

**VwGH und VfGH:** abgefragt am 22. Dezember 2026: nur VwGH AW 93/07/0049 (`ECLI:AT:VWGH:1994:AW1993070049.A01`) zu § 73, zu einer aufschiebenden Wirkung; nicht übernommen.

## Spannungen

Keine.

## Befunde

* **Nach dem Zuschlag nur bedingt (`nach_zuschlag_nur_bedingt`):** Eintragungen gegen den bisherigen Eigentümer wirken nur, wenn die Versteigerung für unwirksam
  erklärt wird.

## Annahmen

* Der Ausgang der Anfechtung ist eine Eingabe; ebenso, ob eine Eintragung gegen den bisherigen Eigentümer geht.

## Mutationstest

Nach den Review-Befunden mit `tools/mutiere.py -j 1`, nur die geänderten Definitionen (`anmerkungVonAmtsWegen72`, `eintragungNachAnmerkung72`, `loeschung72`): 19 Mutanten, 19 gültig,
19 getötet, 0 überlebt, 0 ungültig.

## Nicht modelliert

§ 73 ist ein Verweis. Die Vorschriften der EO über die Versteigerung (Module unter EO/).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 72 GBG (§ 73 nur zitiert), OGH RS0117693 | `nach_zuschlag_nur_bedingt`, `loeschung_nach_versteigerung`

/-! @nicht-modelliert 10001941/p73/t1: Verweis auf andere Gesetze ohne eigene Rechtsfolge. -/

namespace AustrianLawLean.GBG.Zuschlagsanmerkung

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 72 Abs 1: Ist die Anmerkung des Vollzugs der Zwangsversteigerung von Amts wegen zu verfügen? Vom Gericht, bei dem die Versteigerung vollzogen worden
    ist; für andere Gerichte und vor dem Vollzug sagt Abs 1 nichts.
    @key 10001941/p72/abs1 -/
def anmerkungVonAmtsWegen72 (versteigerungVollzogen beiDiesemGericht : Bool) : Wertung := if versteigerungVollzogen && beiDiesemGericht then .ja else .offen

/-- § 72 Abs 2: Bewirkt eine weitere Eintragung gegen den bisherigen Eigentümer nach der Anmerkung ein Recht? Nur wenn die Versteigerung für unwirksam erklärt
    wird (`none`: noch nicht entschieden); zu früheren und zu Eintragungen, die nicht gegen den bisherigen Eigentümer gehen (etwa gegen den Ersteher), sagt Abs 2
    nichts.
    @key 10001941/p72/abs2 -/
def eintragungNachAnmerkung72 (gegenBisherigenEigentuemer nachDerAnmerkung : Bool) (versteigerungUnwirksam : Option Bool) : Wertung :=
  if !gegenBisherigenEigentuemer || !nachDerAnmerkung then .offen
  else match versteigerungUnwirksam with
    | some b => .ofBool b
    | none => .offen

/-- Wie die Anfechtung der Versteigerung ausging. -/
inductive Anfechtung72 where
  | nichtErfolgt
  | endgueltigAbgewiesen
  | haengtOderErfolgreich
  deriving DecidableEq, Repr

/-- § 72 Abs 3: Werden auf Ansuchen der Beteiligten die nach der Anmerkung gegen den bisherigen Eigentümer erwirkten Eintragungen (und die auf sie bezogenen)
    gelöscht? Wenn die Anfechtung nicht erfolgt oder endgültig abgewiesen ist.
    @key 10001941/p72/abs3 -/
def loeschung72 (anfechtung : Anfechtung72) (ansuchen gegenBisherigenEigentuemer nachDerAnmerkung : Bool) : Bool :=
  ansuchen && gegenBisherigenEigentuemer && nachDerAnmerkung && anfechtung != .haengtOderErfolgreich

/-- § 72 Abs 2. -/
theorem nach_zuschlag_nur_bedingt :
    eintragungNachAnmerkung72 true true (some true) = .ja ∧ eintragungNachAnmerkung72 true true (some false) = .nein ∧
      eintragungNachAnmerkung72 true true none = .offen ∧ eintragungNachAnmerkung72 true false (some false) = .offen ∧
      eintragungNachAnmerkung72 false true (some false) = .offen ∧ anmerkungVonAmtsWegen72 true true = .ja ∧
      anmerkungVonAmtsWegen72 true false = .offen ∧ anmerkungVonAmtsWegen72 false true = .offen := by decide

/-- § 72 Abs 3. -/
theorem loeschung_nach_versteigerung :
    loeschung72 .nichtErfolgt true true true = true ∧ loeschung72 .endgueltigAbgewiesen true true true = true ∧
      loeschung72 .haengtOderErfolgreich true true true = false ∧ loeschung72 .nichtErfolgt false true true = false ∧
      loeschung72 .nichtErfolgt true true false = false ∧ loeschung72 .nichtErfolgt true false true = false := by decide

end AustrianLawLean.GBG.Zuschlagsanmerkung
