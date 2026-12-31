import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. Energieeffizienzgesetz: Einsparpflicht, Renovierungsquote, Geltung und Strafrahmen öffentlicher Einrichtungen

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Oö. Energieeffizienzgesetz (Oö. EEffG), Gesetzesnummer 20001385, Fassung vom
31. Dezember 2026, abgerufen am 31. Dezember 2026 über das RIS (Volltext der Gesamtfassung). Die gerechneten Bestimmungen haben
folgende Dokumentnummern (RIS): § 5 (`LOO40026762`), § 6 (`LOO40026763`), § 17 (`LOO40026774`), § 19 (`LOO40026776`).
Art. IV (Inkrafttreten, StF LGBl. Nr. 29/2026): mit dem auf die Kundmachung folgenden Monatsersten; das RIS nennt
den 1. April 2026 als Beginn der Fassung. Das Kundmachungsdatum selbst steht nicht im Text (der 1. April 2026 ist der Monatserste nach der Kundmachung).

Zitate (Wortlaut der Gesamtfassung):
* **§ 5 Abs 1:** „Das Land Oberösterreich, die oö. Gemeinden und deren sonstige öffentliche Einrichtungen haben ihren gesamten
  Endenergieverbrauch gegenüber dem Jahr 2021 durch eine Verbesserung der Energieeffizienz in Summe um mindestens 1,9 % pro
  Kalenderjahr zu senken.“
* **§ 6 Abs 2 Z 1:** „Gebäude mit einer Gesamtnutzfläche von 250 m² oder weniger und Gebäude, die am 1. Jänner 2024 bereits
  Niedrigstenergiegebäude waren“
* **§ 6 Abs 5:** „Die zu erreichende Renovierungsquote beträgt pro Kalenderjahr mindestens 3 % der sich nach den Abs. 1 und 2
  zum 1. Jänner 2024 errechnenden Gesamtfläche (Standardansatz). Werden in einem Jahr bis zum 31. Dezember 2026 mehr als 3 %
  der Gesamtnutzfläche der Gebäude renoviert, darf der Überschuss auf die jährliche Renovierungsquote der drei folgenden
  Kalenderjahre angerechnet werden. Werden ab dem 1. Jänner 2027 mehr als 3 % der Gesamtnutzfläche der Gebäude renoviert, darf
  der Überschuss auf die jährliche Renovierungsquote der folgenden zwei Kalenderjahre angerechnet werden.“
* **§ 17 Abs 1 (Schlussteil):** „begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde, je nachdem
  welcher Betrag höher ist, mit einer Geldstrafe bis zu 10.000 Euro oder bis zu dem Zweifachen des aus dem Verstoß gezogenen
  Vorteils, soweit sich dieser beziffern lässt, zu bestrafen.“
* **§ 19 Abs 1 Z 1:** „ab dem 11. Oktober 2025 für das Land Oberösterreich, für oö. Gemeinden mit mehr als 50.000
  Einwohnerinnen und Einwohnern und deren sonstige öffentliche Einrichtungen, wobei im Zeitraum vom 11. Oktober 2025 bis
  31. Dezember 2025 die Energieeinsparungsverpflichtung nach § 5 Abs. 1 anteilsmäßig 0,42 % beträgt;“
* **§ 19 Abs 1 Z 2:** „ab dem 1. Jänner 2027 auch für oö. Gemeinden mit mehr als 5.000 und bis zu 50.000 Einwohnerinnen und
  Einwohnern und deren sonstige öffentliche Einrichtungen;“
* **§ 19 Abs 1 Z 3:** „ab dem 1. Jänner 2030 auch für alle anderen oö. Gemeinden und deren sonstige öffentliche Einrichtungen.“
* **§ 19 Abs 2:** „Für den Zeitraum vom 11. Oktober 2025 bis zum 31. Dezember 2025 beträgt die Renovierungsquote nach § 6 Abs. 5
  und 7 anteilsmäßig 0,7 %.“
* **Art. IV** (`LOO40026777`): „Dieses Landesgesetz tritt mit dem seiner Kundmachung im Landesgesetzblatt für Oberösterreich folgenden Monatsersten in Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Lesarten:**
* § 6 Abs 5 Satz 1 misst die Fläche „nach den Abs. 1 und 2“. Abs 2 Z 1 wird im Modell abgezogen; Abs 2 Z 2 (Wohnbauförderung) muss der Aufrufer
  abziehen. Gebäude nach Abs 3 und 4 werden nach dem Wortlaut der Quote nicht abgezogen. Gebäude gelten als Ganzes (nicht Gebäudeteile).
  `quoteErfuellt` prüft nur die Jahresquote gegen diese Fläche; Übertrag des Überschusses, Abs 6, der alternative Ansatz nach Abs 7
  und der anteilige Satz 2025 (§ 19 Abs 2) sind nicht geprüft. Ob ein Überschuss in m² genau zu zählen ist, sagt der Text nicht.
* § 19 Abs 1 Z 1 gilt ab dem 11. Oktober 2025, also vor dem Inkrafttreten (Monatserster nach der Kundmachung). Der Text ordnet
  die rückwirkende Geltung an. Die alte Rechtslage kannte diese Pflicht nicht, alte und neue Fassung antworten für die Tage vor
  der Kundmachung also verschieden; das Modell gibt dort `offen` (`sparpflichtGilt`). Das ist eine Lesart; der Wortlaut allein
  würde `ja` sagen.
* Die Anteile 0,42 % (§ 19 Abs 1 Z 1) und 0,7 % (§ 19 Abs 2) sind Festwerte des Textes. Ihr Rechengang ist nicht angegeben:
  1,9 % · 82/365 ergibt 0,4268 % (0,42 % nur bei Abrundung), 3 % · 82/365 ergibt 0,674 % (0,7 % nur bei Rundung auf eine Stelle).
  Keine einheitliche Rundungsregel passt zu beiden Werten. Das Modell rechnet nicht nach und übernimmt die Festwerte
  nicht in eine Rechnung.
* § 17 Abs 1: Die Strafbarkeit gilt für die Tatbestände der Z 1 bis 10 (Rechenzentren, Fernwärme, Fernkälte, Bewilligungen des § 12, darunter Stromerzeugungs-, Industrie- und Versorgungsanlagen). Die Pflichten
  der §§ 5 und 6 sind dort nicht genannt; ob eine andere Norm eine Strafe vorsieht, steht nicht im Text (siehe Befunde).

## Geltungsbeginn

Der Modelltext gilt für die Fassung vom 31. Dezember 2026 (Inkrafttreten nach RIS am 1. April 2026). Vor dem 11. Oktober 2025
gibt `sparpflichtGilt` für das Land und die Großgemeinden `nein`; zwischen dem 11. Oktober 2025 und dem 31. März 2026 `offen`.
Die Gruppen der Gemeinden ab 1. Jänner 2027 und 1. Jänner 2030 gelten nur für Tage ab diesen Daten.
Gelesen: § 19 (Übergangsbestimmungen) vollständig; Art. IV.

## Befunde

* **Rückwirkende Pflicht vor der Kundmachung (§ 19 Abs 1 Z 1).** Der Text setzt die Einsparpflicht des Landes und der
  Großgemeinden auf den 11. Oktober 2025 an, das Gesetz tritt aber erst im April 2026 in Kraft. Das Modell hält die Tage
  dazwischen auf `offen` (siehe `sparpflichtGilt`, Beispiele unten).
* **Keine Strafe für §§ 5 und 6 im Text.** § 17 Abs 1 nennt nur §§ 11, 12, 14 und 15 (Rechenzentren, Fernwärme und Fernkälte).
  Das Modell gibt deshalb für die Pflichten des § 5 und des § 6 keine Strafobergrenze aus. Ob ein anderes Gesetz eine Folge
  knüpft, ist `offen`.
* **Anteile ohne ausgewiesenen Rechengang** (§ 19 Abs 1 Z 1 und Abs 2): siehe Lesarten. Die Festwerte sind übernommen,
  nicht nachgerechnet.
* **Obergrenze der Strafe.** § 17 Abs 1 setzt die Obergrenze auf den höheren Betrag von 10 000 Euro und dem Zweifachen des
  beziffert gezogenen Vorteils (`strafobergrenzeCent`); ist der Vorteil nicht zu beziffern, bleibt es bei 10 000 Euro. Das Modell
  sagt nichts über eine Mindeststrafe.

## Annahmen

* „Öffentliche Einrichtung“ (§ 2 Abs 1 Z 40) ist Vorbedingung: neben Land und Gemeinden nur juristische Personen, die zu mehr
  als der Hälfte von ihnen finanziert und verwaltet werden und nicht gewerblicher oder kommerzieller Art sind. Das Modell prüft
  das nicht.
* Gesamtnutzfläche zählt nur konditionierte Flächen (§ 2 Abs 1 Z 26).
* Die Einwohnerzahl ist die der letzten Volkszählung (§ 19 Abs 1 Schlussteil); sie ist Eingabe, kein fester Wert.
* Das Kundmachungsdatum liegt im März 2026 (Monatserster 1. April 2026); es ist nicht geprüft.
* Gebäude sind Eingaben: Nutzfläche in m² und Niedrigstenergie-Status am 1. Jänner 2024 (Pflichtfelder, keine Vorgabe).

## Nicht modelliert

Jede Bestimmung, die nicht gerechnet wird, steht hier mit Grund.

§ 0 (Langtitel, ohne Normtext im RIS): ohne Rechtsfolge.
§ 6 Abs 1 (nicht geprüft): beheizte oder gekühlte Gebäude im Eigentum der öffentlichen Einrichtung; Eingabe fehlt.
§ 5 Abs 1 „in Summe“: ob jede Einrichtung für sich oder alle zusammen; das Modell rechnet keine Summe.
@nicht-modelliert 20001385/p19/abs1/s1/satz3: Herkunft der Einwohnerzahl (Volkszählung nach dem Registerzählungsgesetz); die Zahl ist Eingabe.
§ 1: Ziele und Zuständigkeit (Abs 1 bis 4), keine Rechnung; Auslegung nach Unionsrecht offen.
§ 2: Begriffsbestimmungen; Z 26 und Z 40 sind Vorbedingungen (Annahmen), die übrigen nur Begriffe.
§ 3: Planung und Politik, keine Rechtsfolge für Einzelne.
§ 4: Gebäudeerwerb und -nutzung, keine Rechnung.
@nicht-modelliert 20001385/p5/abs2: öffentlicher Verkehr und Anrechnung; Mengen und Zuordnung sind Tatsachen, die dieses Modul nicht erhält.
@nicht-modelliert 20001385/p5/abs3: Ausgangswert 2021 und Meldefristen 30. September 2026, 11. Oktober 2027; Meldung ohne Rechtsfolge im Gesetz, Fristende an freien Tagen offen.
@nicht-modelliert 20001385/p5/abs4: Berichtspflicht an den Bund, keine Rechnung.
@nicht-modelliert 20001385/p5/abs5: Meldung nach drei Sektoren, Form und Frist; Frist wie in Abs 3.
@nicht-modelliert 20001385/p5/abs6: Planungsinstrumente und Anhörung, Wertung.
@nicht-modelliert 20001385/p6/abs1: Renovierungspflicht zu Niedrigstenergiegebäuden; Kosteneffizienz und technische Durchführbarkeit sind Wertungen, kein Ergebnis dieses Moduls.
@nicht-modelliert 20001385/p6/abs2/z2: Wohnbauförderung, Kostenneutralität und Mieterhöhung sind Tatsachen-Wertungen; sie müssen als Fläche vorab abgezogen werden (Aufrufer).
@nicht-modelliert 20001385/p6/abs3: Denkmalschutz, Gottesdienst; Wertung über unannehmbare Veränderung, Schlussteil ebenfalls.
@nicht-modelliert 20001385/p6/abs4: Begründungspflicht für Ausnahmen; Dokumentation, keine Rechnung.
@nicht-modelliert 20001385/p6/abs6: Ersatzbauten und Anrechnung, Prüfergebnis zu dokumentieren.
@nicht-modelliert 20001385/p6/abs7: alternativer Ansatz und Renovierungspässe, Wahl der Gemeinde und Standardwerte.
@nicht-modelliert 20001385/p6/abs8: Meldung der Einsparungen in MWh, Frist 30. September.
@nicht-modelliert 20001385/p6/abs9: Prüfpflicht für Energieleistungsverträge, Wertung.
@nicht-modelliert 20001385/p6/abs10: Verhandlungen mit Eigentümern, keine Rechnung.
§ 7: Gebäudeinventar, keine Rechtsfolge für diese Rechnung.
§ 8: Energieaudits, Pflichten Dritter.
§ 9: Anlaufstelle, Auskunft.
§ 10: Wärmeplanung, Planungsinstrument.
§ 11: Rechenzentren, andere Betreiber.
§ 12: Kosten-Nutzen-Analyse und Bewilligung, andere Betreiber.
§ 13: Fernwärme-Kriterien und Schwellen, andere Betreiber.
§ 14: Vorgaben Fernwärme, andere Betreiber.
§ 15: Behörden und Befugnisse, Verfahren.
§ 16: Melde- und Berichtspflichten nach Unionsrecht, keine Rechnung.
§ 18: Verweise, ohne Rechtsfolge.
@nicht-modelliert 20001385/p19/abs2: Festwert 0,7 % übernommen, nicht gerechnet (Befund oben).
@nicht-modelliert 20001385/p19/abs3: Verfahrensübergang für bereits eingereichte Kosten-Nutzen-Analysen, Verfahrensfrage.

## Rechtsprechung

Abgefragt am 31. Dezember 2026 (RIS, Judikatur): ‚Oö. Energieeffizienzgesetz‘ in den Rechtssätzen der Justiz 0 Treffer;
„EEffG“ beim LVwG: 5 Treffer, alle zum Bundes-EEffG 2014 (§§ 9, 31), nicht zu diesem Landesgesetz. Kein Rechtssatz eingetragen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 5, 6, 17, 19 Oö. EEffG (Einsparpflicht, Renovierungsquote, Geltung, Strafrahmen), keine Entscheidung | `sparpflichtGilt`, `quoteErfuellt`, `strafobergrenzeCent`

namespace AustrianLawLean.OoeEEffG

open AustrianLawLean.Grundlagen

/-- Verpflichtete der Einsparpflicht nach § 19 Abs 1: das Land, Gemeinden nach ihrer Einwohnerzahl und deren
sonstige öffentliche Einrichtungen. -/
inductive Verpflichteter where
  | land
  | gemeindeGross
  | gemeindeMittel
  | gemeindeUebrige
  deriving DecidableEq, Repr

/-- @key 20001385/p19/abs1/z1 @key 20001385/p19/abs1/z2 @key 20001385/p19/abs1/z3

Zuordnung einer Gemeinde nach § 19 Abs 1: Z 1 „mehr als 50.000 Einwohnerinnen und Einwohnern“, Z 2 „mehr als 5.000 und
bis zu 50.000“, Z 3 „alle anderen“. Eingabe ist die Einwohnerzahl der letzten Volkszählung (§ 19 Abs 1 Schlussteil). -/
def gemeindeGruppe (einwohner : Nat) : Verpflichteter :=
  if 50000 < einwohner then .gemeindeGross
  else if 5000 < einwohner then .gemeindeMittel
  else .gemeindeUebrige

/-- Zuordnung einer öffentlichen Einrichtung, die mehreren Gemeinden zuzurechnen ist: nach der durchschnittlichen Einwohnerzahl
dieser Gemeinden (§ 19 Abs 1 Schlussteil). `none` bei leerer Liste. Der Durchschnitt wird ohne Rundung verglichen.
@key 20001385/p19/abs1/s1/satz1 @key 20001385/p19/abs1/s1/satz2 -/
def gemeindeGruppeMehrere (einwohner : List Nat) : Option Verpflichteter :=
  let summe := einwohner.foldl (· + ·) 0
  let n := einwohner.length
  if n = 0 then none
  else some (if 50000 * n < summe then .gemeindeGross else if 5000 * n < summe then .gemeindeMittel else .gemeindeUebrige)

/-- Beginn der Pflicht nach § 19 Abs 1: Land und Großgemeinden ab 11. Oktober 2025 (Z 1), mittlere Gemeinden ab
1. Jänner 2027 (Z 2), übrige ab 1. Jänner 2030 (Z 3). -/
def beginn : Verpflichteter → Datum
  | .land => ⟨2025, 10, 11⟩
  | .gemeindeGross => ⟨2025, 10, 11⟩
  | .gemeindeMittel => ⟨2027, 1, 1⟩
  | .gemeindeUebrige => ⟨2030, 1, 1⟩

/-- Beginn der Fassung nach RIS: Monatserster nach der Kundmachung (Art. IV); das Kundmachungsdatum steht nicht im Text. -/
def inkrafttreten : Datum := ⟨2026, 4, 1⟩

/-- Gilt die Einsparpflicht des § 5 Abs 1 für den Verpflichteten am Tag `d`? Vor dem Beginn nach § 19 Abs 1 `nein`;
zwischen Beginn und Inkrafttreten (rückwirkende Pflicht, Kundmachung im März 2026) `offen`; danach `ja`.
@key 20001385/p5/abs1 @key 20001385/p19/abs1/satz1 @key 20001385/p19/abs1/z1 @key 20001385/p19/abs1/z2 @key 20001385/p19/abs1/z3 -/
def sparpflichtGilt (v : Verpflichteter) (d : Datum) : Wertung.Wertung :=
  if Datum.lt d (beginn v) then .nein
  else if Datum.lt d inkrafttreten then .offen
  else .ja

/-- Gebäude für die Renovierungsquote. Die Tatsachen sind Pflichtfelder ohne Vorgabe. -/
structure Gebaeude where
  /-- Gesamtnutzfläche in Quadratmetern (nur konditionierte Flächen, § 2 Abs 1 Z 26), Stand 1. Jänner 2024 (§ 6 Abs 5 Satz 1).
  Vorbedingung: beheiztes oder gekühltes Gebäude im Eigentum der Einrichtung (§ 6 Abs 1). -/
  nutzflaecheM2 : Nat
  /-- War das Gebäude am 1. Jänner 2024 bereits Niedrigstenergiegebäude (§ 6 Abs 2 Z 1 zweiter Halbsatz)? -/
  niedrigstenergieAm2024 : Bool
  deriving Repr

/-- Ausnahme nach § 6 Abs 2 Z 1: Gesamtnutzfläche 250 m² oder weniger, oder schon am 1. Jänner 2024 Niedrigstenergiegebäude.
@key 20001385/p6/abs2/satz1 @key 20001385/p6/abs2/z1 -/
def ausgenommenZ1 (g : Gebaeude) : Bool :=
  decide (g.nutzflaecheM2 ≤ 250) || g.niedrigstenergieAm2024

/-- Vorbedingung: Die Liste enthält nur beheizte oder gekühlte Gebäude im Eigentum der Einrichtung (§ 6 Abs 1).
Pflichtfläche: Summe der nicht nach § 6 Abs 2 Z 1 ausgenommenen Gebäude. Abs 2 Z 2 (Wohnbauförderung) muss der Aufrufer
abziehen; Abs 3 und 4 nicht, denn der Wortlaut bezieht die Quote auf die Fläche „nach den Abs. 1 und 2“. @key 20001385/p6/abs5 -/
def pflichtflaecheZ1 (gebaeude : List Gebaeude) : Nat :=
  (gebaeude.filter (fun g => !ausgenommenZ1 g)).foldl (fun s g => s + g.nutzflaecheM2) 0

/-- Jahresquote nach § 6 Abs 5 Satz 1 gegen die Pflichtfläche: mindestens 3 % renoviert, als Kreuzmultiplikation
`3 · Pflicht ≤ 100 · renoviert`. Nicht geprüft: Übertrag des Überschusses (Abs 5 Satz 2 und 3), Abs 6, alternativer Ansatz (Abs 7),
Satz 2025 (§ 19 Abs 2). Die Funktion sagt deshalb nicht, dass eine Pflicht erfüllt ist, nur dass die Jahresquote hält; `false` heißt auch nicht, dass
sie verletzt ist (Übertrag, Abs 6, Abs 7, 2025 nur 0,7 %). @key 20001385/p6/abs5 -/
def quoteErfuellt (pflicht renoviert : Nat) : Bool :=
  decide (3 * pflicht ≤ 100 * renoviert)

/-- Anzahl der Folgejahre, auf die ein Überschuss der Renovierungen eines Jahres angerechnet werden darf (§ 6 Abs 5
Satz 2 und 3): bis einschließlich 2026 drei, ab 2027 zwei. @key 20001385/p6/abs5 -/
def anrechnungsjahre (jahr : Nat) : Nat :=
  if jahr ≤ 2026 then 3 else 2

/-- Strafobergrenze nach § 17 Abs 1 Schlussteil in Cent: der höhere Betrag von 10 000 Euro und dem Zweifachen des beziffert
gezogenen Vorteils. `none`: der Vorteil ist nicht zu beziffern, es bleibt bei 10 000 Euro. @key 20001385/p17/abs1 -/
def strafobergrenzeCent (vorteilCent : Option Nat) : Nat :=
  match vorteilCent with
  | none => 1000000
  | some v => max 1000000 (2 * v)

-- § 17 Abs 1 Z 1 bis 10 betreffen Rechenzentren, Fernwärme, Fernkälte und Bewilligungen des § 12, nicht die Pflichten der §§ 5 und 6.

/-- Die Obergrenze erreicht mindestens das Zweifache des beziffert gezogenen Vorteils.
@nicht-modelliert 20001385/p17/abs1/z1-10: nur Strafrahmen modelliert; die Tatbestände betreffen andere Betreiber. -/
theorem strafeObergrenze_ab_zweifach_vorteil (v : Nat) : 2 * v ≤ strafobergrenzeCent (some v) := by
  unfold strafobergrenzeCent
  exact Nat.le_max_right _ _

theorem strafeObergrenze_ab_10000_euro (v : Option Nat) : 1000000 ≤ strafobergrenzeCent v := by
  cases v with
  | none => unfold strafobergrenzeCent; exact Nat.le_refl _
  | some w => unfold strafobergrenzeCent; exact Nat.le_max_left _ _

theorem quoteErfuellt_monoton (p r s : Nat) (hrs : r ≤ s) (h : quoteErfuellt p r = true) : quoteErfuellt p s = true := by
  unfold quoteErfuellt at *
  simp only [decide_eq_true_eq] at *
  omega

/-! Beispiele: Grenzen auf beiden Seiten. -/

example : gemeindeGruppe 5000 = .gemeindeUebrige := by decide
example : gemeindeGruppe 5001 = .gemeindeMittel := by decide
example : gemeindeGruppe 50000 = .gemeindeMittel := by decide
example : gemeindeGruppe 50001 = .gemeindeGross := by decide

example : sparpflichtGilt .land ⟨2025, 10, 10⟩ = .nein := by decide
example : sparpflichtGilt .land ⟨2025, 10, 11⟩ = .offen := by decide
example : sparpflichtGilt .land ⟨2026, 3, 31⟩ = .offen := by decide
example : sparpflichtGilt .land ⟨2026, 4, 1⟩ = .ja := by decide
example : sparpflichtGilt .gemeindeMittel ⟨2026, 12, 31⟩ = .nein := by decide
example : sparpflichtGilt .gemeindeMittel ⟨2027, 1, 1⟩ = .ja := by decide
example : sparpflichtGilt .gemeindeUebrige ⟨2029, 12, 31⟩ = .nein := by decide
example : sparpflichtGilt .gemeindeUebrige ⟨2030, 1, 1⟩ = .ja := by decide
example : sparpflichtGilt .gemeindeGross ⟨2025, 10, 10⟩ = .nein ∧ sparpflichtGilt .gemeindeGross ⟨2025, 10, 11⟩ = .offen := by decide

example : pflichtflaecheZ1 [⟨250, false⟩, ⟨251, false⟩] = 251 := by decide
example : pflichtflaecheZ1 [⟨1000, true⟩, ⟨300, false⟩] = 300 := by decide

example : quoteErfuellt 1000 30 = true := by decide
example : quoteErfuellt 1000 29 = false := by decide

example : anrechnungsjahre 2026 = 3 ∧ anrechnungsjahre 2027 = 2 := by decide

example : strafobergrenzeCent none = 1000000 := by decide
example : strafobergrenzeCent (some 400000) = 1000000 := by decide
example : strafobergrenzeCent (some 600000) = 1200000 := by decide

/-- Zwei Gemeinden mit zusammen genau 100 000 Einwohnern liegen im Durchschnitt bei 50 000 (nicht „mehr als“), mit einem
Einwohner mehr darüber; der Grenzfall 5 000 ebenso; ohne Gemeinde gibt es keine Zuordnung. -/
theorem mehrere_gemeinden_durchschnitt :
    gemeindeGruppeMehrere [60000, 40000] = some .gemeindeMittel ∧ gemeindeGruppeMehrere [60000, 40001] = some .gemeindeGross ∧
      gemeindeGruppeMehrere [6000, 4000] = some .gemeindeUebrige ∧ gemeindeGruppeMehrere [6000, 4001] = some .gemeindeMittel ∧
      gemeindeGruppeMehrere [] = none := by decide

end AustrianLawLean.OoeEEffG

