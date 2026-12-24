import AustrianLawLean.FinStrG.Geldstrafenvollzug
import AustrianLawLean.StVG.Arbeitsverguetung

/-!
# Kosten des Finanzstrafverfahrens und des Vollzugs (§ 185 FinStrG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 185 `NOR40246354`. Früher: `NOR40123259` (seit 1. Jänner 2011), `NOR40024972` (2002 bis 2010), `NOR40166773` (2014 bis 2022).

* **§ 185 Abs 1 lit a:** Pauschalkostenbeitrag „mit 10 v. H. der verhängten Geldstrafe“; „bei Freiheitsstrafen ist der Beitrag für einen Tag Freiheitsstrafe mit 5 Euro zu bemessen; der Pauschalbetrag darf 500 Euro nicht übersteigen“.
* **§ 185 Abs 1 lit b und c:** Barauslagen „für Beweisaufnahmen und andere Verfahrensmaßnahmen, soweit sie nicht gemäß § 105 einem säumigen Zeugen aufzuerlegen sind“; „bei einer Mehrheit von Bestraften sind diese Barauslagen nach dem Verhältnis der verhängten Geldstrafen aufzuteilen“; Barauslagen für beschlagnahmte Sachen, für die Bewachung von Personen und die Haft.
* **§ 185 Abs 1, Schlussteil:** „Die in lit. b und c bezeichneten Kosten sind nur insoweit zu ersetzen, als sie den Pauschalkostenbeitrag übersteigen.“ Ein notwendiger Dolmetscher ist „nicht zu berücksichtigen“.
* **§ 185 Abs 2:** Nebenbeteiligte, die von Feststellungen nach „§ 138 Abs. 2 lit. f bis h“ betroffen sind, ersetzen „durch sie veranlaßte Kosten“.
* **§ 185 Abs 3:** Festsetzung „wenn möglich, in der Strafentscheidung“, sonst „in einem gesonderten Bescheid“; dann „kann nur die ziffernmäßige Höhe des auferlegten Kostenersatzes angefochten werden“.
* **§ 185 Abs 4:** Fällig „mit Ablauf eines Monats nach Rechtskraft der Entscheidung, mit der die Kosten festgesetzt wurden“; „§ 171 Abs. 1 Satz 2 gilt entsprechend“.
* **§ 185 Abs 6:** Beitrag zum Vollzug „für jeden Tag“ „in der im § 32 Abs. 2 zweiter Fall des Strafvollzugsgesetzes bestimmten Höhe“, „für Stunden den entsprechenden Teil“; er „entfällt, soweit“ den Bestraften an der fehlenden Arbeit „weder ein vorsätzliches noch ein grob fahrlässiges Verschulden trifft“, und wenn die Behörde mitteilt, dass er „offenbar nicht in der Lage ist“ zu zahlen, oder das Gericht ihn „für uneinbringlich erklärt“.

## Rechtsprechung

Abfragen am 24. Dezember 2026 nach Norm (VwGH/Justiz/VfGH): § 185 (10/1/0). Die Zahlen zählen Rechtssätze und Entscheidungstexte zusammen; gelesen sind die Rechtssätze. Das Bundesfinanzgericht ist nicht durchsucht.

* **VwGH 85/16/0097** (X01): Gegen den gesonderten Kostenbescheid hilft nur der Einwand gegen die Höhe, »nicht jedoch die grundsätzliche Kostenersatzpflicht«; diese ist mit dem Straferkenntnis zu bekämpfen.
* **VwGH 93/15/0221** (X01), **93/13/0182** (X01): Zeugen und Auskunftspersonen, auch Banken, bekommen ihre notwendigen Barauslagen ersetzt.
* **VwGH 2012/16/0174** (X01): Erwartete freiwillige Zahlungen der Familie sichern den Kostenersatz nicht.

**Materialien** (Auslegungshilfe): ErläutRV 874 BlgNR XXIV. GP, Zu Z 50: Die Höchstsätze wurden 2011 ‚geglättet und valorisiert‘.

## Befunde

* **Ab 5 000 Euro Geldstrafe steigt der Pauschalbeitrag nicht mehr** (`pauschale_ab_5000`).
* **Barauslagen treffen den Bestraften nur mit dem Teil über der Pauschale** (`gesamt_ist_maximum`): Er zahlt zusammen den höheren der beiden Beträge, nie die Summe.
* **Wer nicht bestraft wird, zahlt keine Kosten nach Abs 1:** Die Bestimmung nennt nur Kosten, die der Bestrafte zu ersetzen hat. Bei der vereinfachten Strafverfügung fallen keine an (§ 146 Abs 1, `Strafverfuegung`).

## Auslegung

* **Geldstrafe und Freiheitsstrafe nebeneinander:** Beide Beiträge werden zusammengezählt, die Grenze von 500 Euro gilt für die Summe („der Pauschalbetrag“). Gegenlesart: Die Grenze gilt für jede Strafe gesondert.
* **Vergleich mit der Pauschale:** Lit b und c werden zusammengezählt und einmal mit der Pauschale verglichen. Gegenlesart: Jede Gruppe wird für sich verglichen; dann zahlt der Bestrafte weniger.
* **Wertersatz und Ersatzfreiheitsstrafe** erhöhen die Pauschale nicht: Lit a nennt nur die Geldstrafe und die Freiheitsstrafe.
* **Mehrere Bestrafte ohne Geldstrafe:** Der Schlüssel des Abs 1 lit b versagt, wenn bei „einer Mehrheit von Bestraften“ niemand eine Geldstrafe bekam; `none`. Ein einziger Bestrafter trägt die Auslagen immer ganz, auch bei einer reinen Freiheitsstrafe.
* **Ohne Verschulden an der fehlenden Arbeit:** Eingabe sind die Stunden, für die ihn ein grobes oder vorsätzliches Verschulden trifft.
* **Cent-Beträge** werden abgerundet; das Gesetz sagt dazu nichts.

## Zeitlicher Bereich

* Die Beträge des § 185 Abs 1 lit a gelten seit 1. Jänner 2011; von 2002 bis 2010 waren es 3,63 Euro je Tag und höchstens 363 Euro. Davor `none`.
* Barauslagen des Bundesfinanzgerichts sind seit 30. Dezember 2014 genannt.
* Der Beitrag zum Vollzug rechnet mit dem Stundensatz in `StVG.Arbeitsverguetung` (dort auch zu den Beträgen der Anpassungsverordnung).

## Nicht modelliert

* Kosten bei Jugendlichen (Abs 7: §§ 45 und 60 JGG) und nach einem erfolglosen Antrag auf Wiederaufnahme (Abs 8, sinngemäß Abs 1 bis 5 und 7).
* Einbringung der Kosten (Abs 5; es gilt § 172), das Verfahren des Vollzugsgerichts (Abs 6 Satz 3), der Abzug von der Arbeitsvergütung (§ 175 Abs 1 lit b).
* Ob ein Dolmetscher notwendig war und ob den Bestraften ein Verschulden trifft (Eingaben).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 185 FinStrG (Pauschalkostenbeitrag, Barauslagen, Aufteilung, Anfechtung, Fälligkeit, Beitrag zum Vollzug), VwGH 85/16/0097, 93/15/0221 | `pauschale_ab_5000`, `gesamt_ist_maximum`, `finanz_pauschalkosten_beispiele`

namespace AustrianLawLean.FinStrG.Kosten

open AustrianLawLean.Grundlagen (Datum)
open Geltung (seit)

/-! ## Pauschalkostenbeitrag (Abs 1 lit a) -/

/-- § 185 Abs 1 lit a: Pauschalkostenbeitrag in Cent. `tag`: Tag der Strafentscheidung; `freiheitsstrafeTage` ohne die Ersatzfreiheitsstrafe. `none`: vor 2002. -/
def pauschale (tag : Datum) (geldstrafeCent freiheitsstrafeTage : Nat) : Option Nat :=
  if seit .novelle2011 tag then some (min 50000 (geldstrafeCent / 10 + 500 * freiheitsstrafeTage))
  else if seit .euro2002 tag then some (min 36300 (geldstrafeCent / 10 + 363 * freiheitsstrafeTage))
  else none

/-- Beispiele und Grenztage. -/
theorem finanz_pauschalkosten_beispiele :
    let t : Datum := ⟨2026, 12, 24⟩
    pauschale t 300000 0 = some 30000 ∧ pauschale t 500000 0 = some 50000 ∧ pauschale t 500010 0 = some 50000 ∧ pauschale t 499990 0 = some 49999 ∧ pauschale t 0 30 = some 15000 ∧ pauschale t 0 101 = some 50000 ∧ pauschale t 400000 30 = some 50000 ∧ pauschale t 300000 30 = some 45000 ∧
    pauschale ⟨2011, 1, 1⟩ 0 1 = some 500 ∧ pauschale ⟨2010, 12, 31⟩ 0 1 = some 363 ∧ pauschale ⟨2010, 12, 31⟩ 0 2 = some 726 ∧ pauschale ⟨2010, 12, 31⟩ 500000 0 = some 36300 ∧ pauschale ⟨2002, 1, 1⟩ 100000 0 = some 10000 ∧ pauschale ⟨2001, 12, 31⟩ 100000 0 = none := by
  decide

/-- **Befund:** Ab 5 000 Euro Geldstrafe beträgt der Pauschalbeitrag immer 500 Euro. -/
theorem pauschale_ab_5000 (tag : Datum) (g t : Nat) (h : seit .novelle2011 tag = true) (hg : 500000 ≤ g) : pauschale tag g t = some 50000 := by
  simp only [pauschale, h, ite_true, Option.some.injEq]
  omega

/-! ## Barauslagen (Abs 1 lit b und c, Abs 2) -/

/-- Eine Barauslage der Behörde oder des Bundesfinanzgerichts. -/
inductive Auslage where
  /-- Beweisaufnahme oder andere Verfahrensmaßnahme (lit b). `saeumigerZeuge`: nach § 105 einem säumigen Zeugen aufzuerlegen. -/
  | verfahren (cent : Nat) (saeumigerZeuge : Bool)
  /-- Dolmetscher. `notwendig`: weil der Beschuldigte die Sprache nicht hinreichend beherrschte, gehörlos oder hochgradig hörbehindert war. -/
  | dolmetscher (cent : Nat) (notwendig : Bool)
  /-- Beförderung und Aufbewahrung beschlagnahmter Gegenstände (lit c). -/
  | beschlagnahme (cent : Nat)
  /-- Beförderung und Bewachung von Personen, Verwahrung und Untersuchungshaft (lit c). -/
  | haft (cent : Nat)
  deriving DecidableEq, Repr

/-- Betrag, den der Bestrafte überhaupt ersetzen könnte (Abs 1 lit b und c mit Schlussteil). -/
def Auslage.ersatzfaehig : Auslage → Nat
  | .verfahren c z => if z then 0 else c
  | .dolmetscher c n => if n then 0 else c
  | .beschlagnahme c | .haft c => c

/-- Betrag, den ein betroffener Nebenbeteiligter ersetzt, wenn er die Kosten veranlasst hat (Abs 2): keine Kosten von Personenbewachung und Haft. -/
def Auslage.vomNebenbeteiligten : Auslage → Nat
  | .haft _ => 0
  | a => a.ersatzfaehig

/-- Aufgeteilt nach dem Verhältnis der Geldstrafen werden nur die Barauslagen nach lit b. -/
def Auslage.aufzuteilen : Auslage → Bool
  | .verfahren _ _ | .dolmetscher _ _ => true
  | .beschlagnahme _ | .haft _ => false

/-- § 185 Abs 1 lit b: Anteil eines Bestraften. `andere`: Geldstrafen der übrigen Bestraften in Cent, 0 für einen ohne Geldstrafe; leer: Er ist der einzige und trägt alles. `none`: mehrere Bestrafte, aber niemand mit einer Geldstrafe. -/
def anteil (cent eigeneGeldstrafe : Nat) (andere : List Nat) : Option Nat :=
  if andere.isEmpty then some cent
  else if eigeneGeldstrafe + andere.sum = 0 then none
  else some (cent * eigeneGeldstrafe / (eigeneGeldstrafe + andere.sum))

/-- Barauslagen, die auf einen Bestraften entfallen: sein Anteil an lit b und seine eigenen Kosten nach lit c. -/
def eigeneAuslagen (auslagen : List Auslage) (eigeneGeldstrafe : Nat) (andere : List Nat) : Option Nat :=
  (anteil ((auslagen.filter Auslage.aufzuteilen).map Auslage.ersatzfaehig).sum eigeneGeldstrafe andere).map (· + ((auslagen.filter (!·.aufzuteilen)).map Auslage.ersatzfaehig).sum)

/-- § 185 Abs 1, Schlussteil: Barauslagen sind nur zu ersetzen, soweit sie die Pauschale übersteigen. -/
def zuErsetzendeAuslagen (auslagenCent pauschaleCent : Nat) : Nat := auslagenCent - pauschaleCent

/-- **Befund:** Pauschale und Barauslagen zusammen ergeben den höheren der beiden Beträge. -/
theorem gesamt_ist_maximum (auslagen pausch : Nat) : pausch + zuErsetzendeAuslagen auslagen pausch = max pausch auslagen := by
  unfold zuErsetzendeAuslagen
  omega

/-- Beispiel: 900 Euro Gutachten, 200 Euro notwendiger Dolmetscher, 100 Euro Lagerung. Von zwei Bestraften mit 2 000 und 1 000 Euro Geldstrafe trägt der erste 600 Euro vom Gutachten und die Lagerung seiner Ware; über seiner Pauschale von 200 Euro liegen 500 Euro. -/
theorem finanz_barauslagen_beispiele :
    let a : List Auslage := [.verfahren 90000 false, .verfahren 5000 true, .dolmetscher 20000 true, .beschlagnahme 10000]
    eigeneAuslagen a 200000 [100000] = some 70000 ∧ zuErsetzendeAuslagen 70000 20000 = 50000 ∧ zuErsetzendeAuslagen 10000 20000 = 0 ∧ eigeneAuslagen a 200000 [] = some 100000 ∧ eigeneAuslagen a 0 [] = some 100000 ∧ eigeneAuslagen a 200000 [0] = some 100000 ∧ eigeneAuslagen a 0 [200000] = some 10000 ∧ eigeneAuslagen a 0 [0] = none ∧ Auslage.ersatzfaehig (.dolmetscher 20000 false) = 20000 ∧ Auslage.aufzuteilen (.dolmetscher 1 false) = true ∧
    Auslage.ersatzfaehig (.haft 7000) = 7000 ∧ Auslage.aufzuteilen (.haft 7000) = false ∧ Auslage.vomNebenbeteiligten (.haft 7000) = 0 ∧ Auslage.vomNebenbeteiligten (.beschlagnahme 10000) = 10000 ∧ Auslage.vomNebenbeteiligten (.verfahren 5000 true) = 0 ∧ Auslage.vomNebenbeteiligten (.dolmetscher 5000 true) = 0 := by
  decide

/-! ## Festsetzung und Fälligkeit (Abs 3 und 4) -/

/-- Wo die Kosten festgesetzt wurden. -/
inductive Festsetzung where
  | strafentscheidung
  /-- Gesonderter Bescheid, weil die Kosten bei der Strafentscheidung noch nicht feststanden. -/
  | gesonderterBescheid
  deriving DecidableEq, Repr

/-- § 185 Abs 3: Kann mit einer Beschwerde gegen diese Entscheidung auch eingewendet werden, dass man dem Grunde nach nichts schuldet? Gegen den gesonderten Bescheid nur die Höhe. -/
def pflichtBekaempfbar : Festsetzung → Bool
  | .strafentscheidung => true
  | .gesonderterBescheid => false

/-- Die Kosten des Verfahrens und die des Vollzugs. -/
inductive Kostenart where
  | verfahren
  | vollzug
  deriving DecidableEq, Repr

/-- § 185 Abs 4: Fälligkeitstag, gerechnet ab der Rechtskraft der Entscheidung über die Kosten; `none` für Kosten des Vollzugs, die das Vollzugsgericht bestimmt. -/
def faellig (k : AVG.Fristen.Kalender) (a : Kostenart) (rechtskraft : Datum) : Option Datum :=
  match a with
  | .verfahren => some (Geldstrafenvollzug.faelligAm k rechtskraft)
  | .vollzug => none

/-- Beispiele. -/
theorem kosten_festsetzung_beispiele :
    pflichtBekaempfbar .strafentscheidung = true ∧ pflichtBekaempfbar .gesonderterBescheid = false ∧ faellig AVG.Fristen.kalender2026 .verfahren ⟨2026, 11, 24⟩ = some ⟨2026, 12, 28⟩ ∧ faellig AVG.Fristen.kalender2026 .vollzug ⟨2026, 11, 24⟩ = none := by
  decide +kernel

/-! ## Beitrag zu den Kosten des Vollzugs (Abs 6) -/

/-- Umstände für den Beitrag zu den Kosten des Vollzugs. -/
structure Haftkosten where
  /-- Stunden Haft, in denen er keine Arbeitsvergütung bezog und ihn daran ein vorsätzliches oder grob fahrlässiges Verschulden trifft. -/
  verschuldeteStunden : Nat
  /-- Die Finanzstrafbehörde teilt mit, dass er offenbar nicht zahlen kann. -/
  offenbarUnfaehig : Bool
  /-- Das Gericht erklärt den Beitrag für uneinbringlich. -/
  uneinbringlich : Bool
  deriving DecidableEq, Repr

/-- § 185 Abs 6: Beitrag in Cent, nach dem Tagessatz des § 32 Abs 2 zweiter Fall StVG. -/
def vollzugsbeitrag (h : Haftkosten) : Nat := if h.offenbarUnfaehig || h.uneinbringlich then 0 else StVG.Arbeitsverguetung.kostenbeitragOhneArbeitJeTagCent * h.verschuldeteStunden / 24

/-- Beispiele: zehn verschuldete Tage, ein halber Tag, kein Verschulden, keine Mittel. -/
theorem vollzugsbeitrag_beispiele :
    vollzugsbeitrag ⟨240, false, false⟩ = 46720 ∧ vollzugsbeitrag ⟨12, false, false⟩ = 2336 ∧ vollzugsbeitrag ⟨0, false, false⟩ = 0 ∧ vollzugsbeitrag ⟨240, true, false⟩ = 0 ∧ vollzugsbeitrag ⟨240, false, true⟩ = 0 := by
  decide

end AustrianLawLean.FinStrG.Kosten
