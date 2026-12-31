import AustrianLawLean.Grundlagen.Datum

/-!
# Erneuerbaren-Förderpauschale: Berechnung, Befreiung und Deckelung für Haushalte (§§ 72, 72a, 73 EAG)

Fassung: RIS, Stand 30. Dezember 2026, CC BY 4.0. Erneuerbaren-Ausbau-Gesetz (EAG, BGBl. I Nr. 150/2021, zuletzt geändert
durch BGBl. I Nr. 112/2026, Gesetzesnummer 20011619): § 72 (`NOR40259306`, bis 31. Dezember 2026; ab 1. Jänner 2027 `NOR40283131`), § 72a (`NOR40259307`, seit
1. Jänner 2026), § 73 (`NOR40259295`, bis 31. Dezember 2026; ab 1. Jänner 2027 `NOR40283132`). Die Novelle ändert am Geltenden für die Rechnung nur § 73 Abs 1 (keine Pauschale für 2027), die übrigen Änderungen sind Verweise (ElWG). Erneuerbaren-Förderpauschale-Verordnung 2025 (BGBl. II Nr. 416/2024,
Gesetzesnummer 20012807): § 1 (`NOR40267586`, in Kraft seit 1. Jänner 2025, für die Kalenderjahre 2025 bis 2027). Elektrizitätswirtschaftsgesetz (ElWG, BGBl. I Nr. 91/2025, Gesetzesnummer 20013066; Verweisungen, siehe „Nicht modelliert“): § 106 (`NOR40274022`), § 188 (`NOR40281513`), § 189 (`NOR40274105`), alle in der Fassung vom 7. Dezember 2026; für § 189 liefert eine Abfrage mit `--datum 2027-01-01` dieselbe Dokumentnummer. Für diese
Bestimmungen ist im RIS keine spätere Fassung kundgemacht (Abfrage der Liste mit `--datum 2027-01-01` und `--datum 2030-01-01`:
dieselben Dokumentnummern); für 2027 gibt es nach dem Gesetz keine Pauschale, für die Zeit ab 2028 ist sie noch nicht festgesetzt.

Zitate:
* **§ 72 Abs 1 EAG:** „Für den Hauptwohnsitz einer Person, die gemäß § 5 des ORF-Beitrags-Gesetzes 2024, BGBl. I Nr. 112/2023, zum
  anspruchsberechtigten Personenkreis gehört, sind die Erneuerbaren-Förderpauschale, der Erneuerbaren-Förderbeitrag und der
  Grüngas-Förderbeitrag nicht zu entrichten.“
* **§ 72a Abs 1 EAG:** „Für den Hauptwohnsitz einer Person, deren Haushalts-Nettoeinkommen den gemäß § 5 Abs. 2 des ORF-Beitrags-Gesetzes
  2024 festgesetzten Befreiungsrichtsatz nicht überschreitet, dürfen die Gesamtkosten für die Erneuerbaren-Förderpauschale und den
  Erneuerbaren-Förderbeitrag einen Betrag von 75 Euro jährlich nicht übersteigen.“
* **§ 72a Abs 4 EAG (Auszug):** „Kosten gemäß Abs. 1, die den Betrag von 75 Euro übersteigen, sind bis zu einem Betrag von 100 Euro auf die
  übrigen Endverbraucher, die an die Netzebene gemäß § 63 Z 7 ElWOG 2010 angeschlossen und Verbraucher im Sinne des § 1 Abs. 1 Z 2 des
  Konsumentenschutzgesetzes (KSchG), BGBl. Nr. 140/1979, sind, zu verteilen. [...] Kosten gemäß Abs. 1, die den Betrag von 100 Euro
  übersteigen, sind auf alle an das öffentliche Netz angeschlossenen Endverbraucher zu verteilen.“
* **§ 73 Abs 1 Satz 1 EAG:** „Von allen an das öffentliche Elektrizitätsnetz angeschlossenen Endverbrauchern ist ab dem Kalenderjahr 2025
  eine Erneuerbaren-Förderpauschale in Euro pro Zählpunkt zu leisten, die von den Netzbetreibern in Rechnung zu stellen und gemeinsam mit
  dem jeweiligen Netznutzungsentgelt von den an ihren Netzen angeschlossenen Endverbrauchern einzuheben ist.“
* **§ 73 Abs 1 Satz 4 EAG** (ab 1. Jänner 2027): „Für das Kalenderjahr 2027 ist keine Erneuerbaren-Förderpauschale zu entrichten.“
* **§ 73 Abs 2 EAG:** „Als Berechnungsbasis für die Festsetzung der Erneuerbaren-Förderpauschale mit Verordnung gemäß Abs. 7 ist von
  folgenden Beträgen auszugehen: 1. für die an den Netzebenen 1 bis 3 angeschlossenen Netznutzer 114 438,65 Euro; 2. für die an den
  Netzebenen 4 angeschlossenen Netznutzer 114 438,65 Euro; 3. für die an die Netzebene 5 angeschlossenen Netznutzer 17 002,31 Euro; 4.
  für die an der Netzebene 6 angeschlossenen Netznutzer 1 046,30 Euro; 5. für die an der Netzebene 7 angeschlossenen Netznutzer 35,97
  Euro.“
* **§ 73 Abs 3 EAG:** „Divergieren Einspeise- und Bezugsleistung an einem Zählpunkt in dem Maße, dass bei alleiniger Betrachtung der
  Bezugsleistung der Anschluss an eine andere Netzebene als an die tatsächlich angeschlossene Netzebene erfolgen würde, ist für die Höhe
  der Erneuerbaren-Förderpauschale die fiktive Netzebene der Bezugsleistung ausschlaggebend.“
* **§ 73 Abs 4 EAG:** „Bei einer Nutzung des Netzes von weniger als einem Kalenderjahr ist pro angefangenem Kalendermonat ein Zwölftel
  der jeweiligen Erneuerbaren-Förderpauschale gemäß Abs. 2 und 3 zu entrichten.“
* **§ 73 Abs 5 EAG (Auszug):** „Reduziert sich bei Endverbrauchern, die auf der Netzebene 5 oder 6 angeschlossen sind, die bezogene
  Strommenge für zumindest drei aufeinanderfolgende Monate eines Kalenderjahres um mehr als 80% der in den vergangenen sechs Monaten vor
  Beginn des reduzierten Bezugszeitraums durchschnittlich bezogenen Strommenge, ist der die Monate des reduzierten Strombezugs, maximal
  jedoch neun Monate betreffende Anteil der Erneuerbaren-Förderpauschale auf Antrag in einem Ausmaß von 80% rückzuvergüten. Der Anspruch
  auf Rückvergütung besteht nur, wenn die Anlage ferngesteuert regelbar ist und mit einem Lastprofilzähler oder unterhalb der Grenze des §
  17 Abs. 2 ElWOG 2010 mit einem intelligenten Messgerät gemäß § 6 Abs. 1 Z 73 ElWG ausgestattet ist. Der Antrag auf
  Rückvergütung ist nach Ablauf des betreffenden Kalenderjahres bis zum 31. März des Folgejahres beim Netzbetreiber einzubringen
  [...]“
* **§ 73 Abs 7 Satz 1 und 3 EAG** (ab 1. Jänner 2027): „Der Bundesminister für Wirtschaft, Energie und Tourismus hat die für die einzelnen
  Netzebenen geltenden Erneuerbaren-Förderpauschalen alle drei Jahre mit Verordnung neu festzusetzen. […] Der Bundesminister für
  Wirtschaft, Energie und Tourismus kann mit Verordnung die Einhebung der Erneuerbaren-Förderpauschale für das jeweils folgende
  Kalenderjahr anpassen, sofern sich dies anhand einer Finanzierungsprognose begründen lässt.“
* **§ 1 Erneuerbaren-Förderpauschale-Verordnung 2025:** „Die von allen an das öffentliche Netz angeschlossenen Endverbrauchern gemäß § 73
  Abs. 1 des Erneuerbaren-Ausbau-Gesetzes (EAG), BGBl. I Nr. 150/2021, in der Fassung des Bundesgesetzes BGBl. I Nr. 123/2024, zu
  entrichtende Erneuerbaren-Förderpauschale beträgt für die Kalenderjahre 2025 bis einschließlich 2027: 1. für die an den Netzebenen 1
  bis 3 angeschlossenen Netznutzer 60 524,03 Euro; 2. für die an der Netzebene 4 angeschlossenen Netznutzer 60 524,03 Euro; 3. für die
  an der Netzebene 5 angeschlossenen Netznutzer 8 992,14 Euro; 4. für die an der Netzebene 6 angeschlossenen Netznutzer 553,36 Euro; 5.
  für die an der Netzebene 7 angeschlossenen Netznutzer 19,02 Euro.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "EAG §73"` (Justiz, Verwaltungsgerichtshof): kein Treffer. Keine Rechtsprechung zur Erneuerbaren-Förderpauschale;
alles folgt dem Wortlaut.

## Befunde

* **Die Beträge im Gesetz sind nicht die Pauschale (`pauschale_unter_basis`):** § 73 Abs 2 nennt nur die „Berechnungsbasis“ für die
  Festsetzung; die Verordnung setzt für die Jahre 2025 und 2026 niedrigere Beträge fest (Netzebene 7: 19,02 Euro je Zählpunkt und Jahr
  statt 35,97 Euro), auf allen fünf Stufen. Für 2027 hebt das Gesetz die Pauschale ganz auf (`keine_pauschale_2027`). Für das Jahr 2028 gibt es noch keine Verordnung (`pauschale_ab_2028_offen`): Das Modell gibt dann `none`
  aus und rechnet nicht mit der Berechnungsbasis weiter.
* **Befreiung geht vor Deckelung (`befreit_zahlt_nichts`, `deckel_hoechstens_75_euro`):** Wer zum Kreis des § 5 ORF-Beitrags-Gesetzes 2024
  gehört, zahlt für den Hauptwohnsitz nichts (§ 72); wer unter dem Befreiungsrichtsatz liegt, aber nicht befreit ist, zahlt für
  Förderpauschale und Förderbeitrag zusammen höchstens 75 Euro im Jahr (§ 72a).
* **Der Mehrbetrag über 75 Euro wird gestaffelt verteilt (`verteilung_summe`, `verteilung_gedeckelt_zahlt_hoechstens_75`):** Der Teil bis 100
  Euro geht auf die übrigen Verbraucher an der Netzebene 7, was über 100 Euro hinausgeht, auf alle Endverbraucher am öffentlichen Netz; der
  Haushalt, die Netzebene-7-Verbraucher und alle Endverbraucher zusammen decken die ganzen Kosten (`verteilung_summe`).
* **Ein Teiljahr zahlt ein Zwölftel je angefangenem Monat (`teiljahr_zwoelftel`):** Wer das Netz nur kurz nutzt, zahlt höchstens die ganze
  Jahrespauschale, ein Zwölftel je angefangenem Kalendermonat; bei zwölf und mehr Monaten ist es die Jahrespauschale
  (`teiljahr_hoechstens_jahr`).
* **Die Rückvergütung für Netzebene 5 und 6 beträgt höchstens 60 Prozent der Jahrespauschale (`rueckverguetung_hoechstens_60_prozent`):** 80
  Prozent für höchstens neun von zwölf Monaten, also nie mehr als 9/12 × 80 % = 60 % der Jahrespauschale.

**Annahmen:** (1) Beträge in Cent, abgerundet (das Gesetz nennt keine Rundung des Zwölftels). (2) Die Verordnung gilt für die Kalenderjahre 2025
bis 2027; für 2027 geht § 73 Abs 1 Satz 4 EAG als Gesetz vor (keine Pauschale, 0 Euro); `pauschaleCent` gibt für Jahre vor 2025 und ab 2028 `none`. (3) „Um mehr als 80 %“ reduziert heißt: der
Strombezug eines Monats ist kleiner als 20 Prozent des Durchschnitts der letzten sechs Monate; ob jeder der drei Monate einzeln unter dieser
Grenze liegen muss oder die Summe, sagt das Gesetz nicht (Modell: jeder Monat; das ist ein Parameter reduzierteMonate). (4) Die
Staffelung des § 72a Abs 4: Das Modell liest „Kosten gemäß Abs. 1, die den Betrag von 75 Euro übersteigen, sind bis zu einem Betrag von 100 Euro auf die
übrigen Endverbraucher … zu verteilen“ als Staffelung der Gesamtkosten (75 bis 100 Euro an die Verbraucher an der Netzebene 7, darüber an alle);
der Wortlaut stützt das durch den folgenden Satz „Kosten gemäß Abs. 1, die den Betrag von 100 Euro übersteigen“. (5) Die Förderbeiträge
(Erneuerbaren-Förderbeitrag, Grüngas-Förderbeitrag) stehen in den §§ 74 bis 76 EAG und in Verordnungen und sind Parameter: Das Modell
rechnet nur die Pauschale selbst und die Deckelung der Summe.

## Nicht modelliert

* Die Anpassung der Einhebung durch Verordnung für das Folgejahr (§ 73 Abs 7 Satz 3); im RIS-Text von § 73 steht zudem die Anmerkung, dass eine Novellierungsanordnung zu Abs 5 (Verweis auf § 7 Abs 2 ElWOG 2010) nicht durchgeführt werden konnte.

* Der Erneuerbaren-Förderbeitrag und der Grüngas-Förderbeitrag (§§ 75, 76 EAG, Verordnungen; keine Zahl gelesen), die Aufbringung der
  Fördermittel (§ 71), die Einhebung (§ 74, mit Strafe nach § 98) und das Fördermittelkonto (§ 77).
* Das Verfahren der Befreiung und Deckelung und die Rolle der ORF-Beitrags Service GmbH (§ 72 Abs 2 bis 7, § 72a Abs 2, 3), der Befreiungsrichtsatz
  und der anspruchsberechtigte Personenkreis des ORF-Beitrags-Gesetzes 2024 (§ 5; hier ein Wahrheitswert, siehe `ORFBeitrG`).
* Die Ausnahmen für Netzreserve und Pumpspeicherkraftwerke (§ 73 Abs 1), die Ausnahmen und Ermäßigungen für Wasserstoffanlagen
  (Abs 1a), die Schließungen nach dem Epidemiegesetz (Abs 6) und die Festsetzung der Pauschale (Abs 7, 8).
* Der Verweis auf die Netzebene und den Begriff „Zählpunkt“ im ElWOG 2010 (§ 63 Z 7 ElWOG 2010): Das ElWOG 2010 ist nach dem RIS nur noch
  für wenige Bestimmungen bis 30. Dezember 2026 gültig (Abfrage `ris.py gesetz` am 9. 12. 2026, § 188 Abs 1 ElWG; § 63 gehört nicht dazu), das EAG verweist aber weiter darauf. Die Verweisung ist im ElWG geregelt: § 189 Abs 11 ElWG (BGBl. I Nr. 91/2025):
  „Wird in anderen Bundesgesetzen auf das ElWOG 2010 oder auf eine spezifische Bestimmung des ElWOG 2010, an deren Stelle mit dem Inkrafttreten dieses Bundesgesetzes eine neue Bestimmung wirksam wird, verwiesen, so ist dieser Verweis als ein Verweis auf dieses Bundesgesetz bzw. auf die entsprechende neue Bestimmung zu verstehen.“ Das trifft die Verweise des EAG (§ 72a Abs 4, § 73, § 82 Abs 2) ohne Änderung des EAG. Für die Netzebene ist die neue Bestimmung § 106 Abs 1 ElWG: „7. Netzebene 7: Niederspannung (1 kV und darunter).“, wie bisher in § 63 Z 7 ElWOG 2010; die Netzebenen 1 bis 7 des EAG
  sind also die des § 106 ElWG (Wortlaut der Ebenen 3 und 4 leicht geändert, für das Modell ohne Folge). Lesart (keine Entscheidung): Das Modell rechnet mit den Netzebenen 1 bis 7 als gegeben und prüft nicht, ob jede einzelne Verweisung im EAG eine „an deren Stelle … eine neue Bestimmung“ im Sinn des Abs 11 hat.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 72, 72a, 73 EAG und Förderpauschale-Verordnung 2025 (Befreiung, Deckelung, Pauschale, Rückvergütung) | `pauschale_unter_basis`, `keine_pauschale_2027`, `pauschale_ab_2028_offen`, `deckel_hoechstens_75_euro`, `verteilung_summe`, `rueckverguetung_hoechstens_60_prozent`, `teiljahr_hoechstens_jahr`

namespace AustrianLawLean.EAG.Foerdermittel

open AustrianLawLean.Grundlagen

/-! ## Die Pauschale je Netzebene (§ 73 Abs 2, Verordnung) -/

/-- Die Netzebenen, die § 73 Abs 2 unterscheidet. -/
inductive Netzebene where
  /-- Netzebenen 1 bis 3 (Z 1). -/
  | ne1bis3
  /-- Netzebene 4 (Z 2). -/
  | ne4
  /-- Netzebene 5 (Z 3). -/
  | ne5
  /-- Netzebene 6 (Z 4). -/
  | ne6
  /-- Netzebene 7 (Z 5). -/
  | ne7
  deriving DecidableEq, Repr

/-- § 73 Abs 2: Berechnungsbasis für die Festsetzung der Pauschale in Cent (nicht die zu zahlende Pauschale). -/
def berechnungsbasisCent : Netzebene → Nat
  | .ne1bis3 => 11443865
  | .ne4 => 11443865
  | .ne5 => 1700231
  | .ne6 => 104630
  | .ne7 => 3597

/-- Erneuerbaren-Förderpauschale-Verordnung 2025, § 1: Die Pauschale je Zählpunkt und Kalenderjahr in Cent für die Kalenderjahre 2025
    bis 2027. -/
def verordnungCent : Netzebene → Nat
  | .ne1bis3 => 6052403
  | .ne4 => 6052403
  | .ne5 => 899214
  | .ne6 => 55336
  | .ne7 => 1902

/-- Die Pauschale je Zählpunkt in Cent für ein Kalenderjahr: nach der Verordnung für 2025 und 2026; für 2027 nach § 73 Abs 1 Satz 4 keine (0); sonst `none` (keine Festsetzung). -/
def pauschaleCent (jahr : Nat) (ne : Netzebene) : Option Nat :=
  if jahr = 2027 then some 0
  else if 2025 ≤ jahr ∧ jahr ≤ 2026 then some (verordnungCent ne) else none

/-- Die Pauschale der Verordnung liegt für jede Netzebene unter der Berechnungsbasis des Gesetzes. -/
theorem pauschale_unter_basis (ne : Netzebene) : verordnungCent ne < berechnungsbasisCent ne := by
  cases ne <;> decide

/-- Befund: Für 2027 ist keine Pauschale zu entrichten (§ 73 Abs 1 Satz 4), auf keiner Netzebene. -/
theorem keine_pauschale_2027 (ne : Netzebene) : pauschaleCent 2027 ne = some 0 := by
  simp [pauschaleCent]

/-- Für 2028 und später (und vor 2025) gibt es keine Pauschale nach der Verordnung. (ausgewiesen: entfaltet die Definition) -/
theorem pauschale_ab_2028_offen (ne : Netzebene) : pauschaleCent 2028 ne = none ∧ pauschaleCent 2024 ne = none := by
  simp [pauschaleCent]

/-- § 73 Abs 3: Für die Höhe ist die fiktive Netzebene der Bezugsleistung maßgeblich, wenn Einspeise- und Bezugsleistung so
    divergieren, dass die Bezugsleistung allein einer anderen Netzebene entspräche (`bezugsebene`); sonst die tatsächliche. -/
def massgeblicheEbene (tatsaechlich : Netzebene) (bezugsebene : Option Netzebene) : Netzebene :=
  match bezugsebene with
  | some e => e
  | none => tatsaechlich

/-- § 73 Abs 4: Bei Nutzung des Netzes von weniger als einem Kalenderjahr ein Zwölftel der Jahrespauschale je angefangenem Kalendermonat
    (abgerundet; zwölf und mehr Monate: die ganze Jahrespauschale). -/
def teiljahrCent (jahrespauschaleCent angefangeneMonate : Nat) : Nat := jahrespauschaleCent * min angefangeneMonate 12 / 12

/-- Ein Teiljahr kostet nie mehr als die Jahrespauschale. -/
theorem teiljahr_hoechstens_jahr (p m : Nat) : teiljahrCent p m ≤ p := by
  unfold teiljahrCent
  exact Nat.div_le_of_le_mul (by
    have := Nat.mul_le_mul_left p (Nat.min_le_right m 12)
    omega)

/-- Zwölf Monate entsprechen der Jahrespauschale; ein Monat einem Zwölftel (abgerundet). -/
theorem teiljahr_zwoelftel :
    teiljahrCent 1902 12 = 1902 ∧ teiljahrCent 1902 1 = 158 ∧ teiljahrCent 1902 6 = 951 ∧ teiljahrCent 1902 15 = 1902 := by
  decide

/-! ## Befreiung und Deckelung (§§ 72, 72a) -/

/-- Wie viel von Pauschale und Förderbeitrag der Haushalt (Hauptwohnsitz) zahlt: Wer nach § 5 ORF-Beitrags-Gesetz 2024 zum
    anspruchsberechtigten Personenkreis gehört (`befreit`), nichts (§ 72 Abs 1); sonst bei einem Haushalts-Nettoeinkommen bis zum
    Befreiungsrichtsatz (`gedeckelt`) höchstens 75 Euro (7 500 Cent) im Jahr (§ 72a Abs 1); sonst die ganzen Kosten. -/
def zuEntrichtenCent (befreit gedeckelt : Bool) (kostenCent : Nat) : Nat :=
  if befreit then 0 else if gedeckelt then min kostenCent 7500 else kostenCent

/-- Wer befreit ist, zahlt nichts. (ausgewiesen: entfaltet die Definition) -/
theorem befreit_zahlt_nichts (g : Bool) (k : Nat) : zuEntrichtenCent true g k = 0 := by
  simp [zuEntrichtenCent]

/-- Wer unter dem Befreiungsrichtsatz liegt, zahlt nie mehr als 75 Euro. -/
theorem deckel_hoechstens_75_euro (b : Bool) (k : Nat) : zuEntrichtenCent b true k ≤ 7500 := by
  unfold zuEntrichtenCent
  split <;> simp <;> omega

/-- Die Deckelung macht die Zahlung nie größer. -/
theorem deckel_nie_mehr (b : Bool) (k : Nat) : zuEntrichtenCent b true k ≤ zuEntrichtenCent false false k := by
  unfold zuEntrichtenCent
  split <;> simp <;> omega

/-- Die Verteilung der Kosten nach § 72a Abs 1 und 4. -/
structure Verteilung where
  /-- Der Haushalt zahlt höchstens 75 Euro. -/
  haushalt : Nat
  /-- Der Teil der Kosten zwischen 75 und 100 Euro: die übrigen Verbraucher an der Netzebene 7. -/
  verbraucherNetzebene7 : Nat
  /-- Der Teil über 100 Euro: alle Endverbraucher am öffentlichen Netz. -/
  alleEndverbraucher : Nat
  deriving DecidableEq, Repr

/-- § 72a Abs 1 und 4: Aufteilung der Gesamtkosten (Cent) bei einem gedeckelten Haushalt. -/
def verteilung (kostenCent : Nat) : Verteilung :=
  { haushalt := min kostenCent 7500, verbraucherNetzebene7 := min (kostenCent - 7500) 2500,
    alleEndverbraucher := kostenCent - 10000 }

/-- Die drei Anteile ergeben die ganzen Kosten (ausgewiesen: Zerlegung). -/
theorem verteilung_summe (k : Nat) :
    (verteilung k).haushalt + (verteilung k).verbraucherNetzebene7 + (verteilung k).alleEndverbraucher = k := by
  simp only [verteilung]
  omega

/-- Der Haushalt zahlt im gedeckelten Fall genau seinen Anteil der Verteilung. (ausgewiesen: entfaltet die Definition) -/
theorem verteilung_gedeckelt_zahlt_hoechstens_75 (k : Nat) : zuEntrichtenCent false true k = (verteilung k).haushalt := by
  simp [zuEntrichtenCent, verteilung]

/-! ## Rückvergütung bei reduziertem Strombezug (§ 73 Abs 5) -/

/-- Der Grund, aus dem keine Rückvergütung gebührt. -/
inductive KeinGrund where
  /-- Der Endverbraucher ist nicht an Netzebene 5 oder 6 angeschlossen. -/
  | andereNetzebene
  /-- Der Bezug war weniger als drei aufeinanderfolgende Monate reduziert. -/
  | zuKurz
  /-- Die Anlage ist nicht ferngesteuert regelbar oder nicht mit dem Zähler ausgestattet. -/
  | nichtAusgestattet
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung der Rückvergütung. -/
inductive Rueckverguetung where
  /-- Keine Rückvergütung, mit Grund. -/
  | keine (grund : KeinGrund)
  /-- Rückvergütung in Cent. -/
  | betrag (cent : Nat)
  deriving DecidableEq, Repr

/-- Ist der Bezug eines Monats um mehr als 80 Prozent gegenüber dem Durchschnitt der vorangegangenen sechs Monate reduziert?
    (Bezug kleiner als 20 Prozent des Durchschnitts, durch Kreuzmultiplikation.) -/
def reduziert (durchschnittKWh bezogenKWh : Nat) : Bool := decide (5 * bezogenKWh < durchschnittKWh)

/-- § 73 Abs 5: Rückvergütung in Cent für Endverbraucher an Netzebene 5 oder 6: 80 Prozent des Anteils der Jahrespauschale, der auf die
    Monate des reduzierten Bezugs entfällt, höchstens neun Monate, wenn der Bezug mindestens drei aufeinanderfolgende Monate reduziert
    war und die Anlage ferngesteuert regelbar und entsprechend ausgestattet ist. -/
def rueckverguetungCent (ne : Netzebene) (jahrespauschaleCent reduzierteMonate : Nat) (ausgestattet : Bool) : Rueckverguetung :=
  if ne ≠ .ne5 && ne ≠ .ne6 then .keine .andereNetzebene
  else if reduzierteMonate < 3 then .keine .zuKurz
  else if !ausgestattet then .keine .nichtAusgestattet
  else .betrag (80 * (jahrespauschaleCent * min reduzierteMonate 9 / 12) / 100)

/-- Der Rückvergütungsbetrag in Cent (0, wenn keine). -/
def Rueckverguetung.cent : Rueckverguetung → Nat
  | .keine _ => 0
  | .betrag c => c

/-- Die Rückvergütung beträgt nie mehr als 60 Prozent der Jahrespauschale (80 Prozent für höchstens neun von zwölf Monaten). -/
theorem rueckverguetung_hoechstens_60_prozent (ne : Netzebene) (p m : Nat) (a : Bool) :
    5 * (rueckverguetungCent ne p m a).cent ≤ 3 * p := by
  unfold rueckverguetungCent
  split <;> try (simp [Rueckverguetung.cent]; done)
  split <;> try (simp [Rueckverguetung.cent]; done)
  split <;> try (simp [Rueckverguetung.cent]; done)
  simp only [Rueckverguetung.cent]
  have h1 : p * min m 9 / 12 ≤ p * 9 / 12 := Nat.div_le_div_right (Nat.mul_le_mul_left p (Nat.min_le_right m 9))
  have h2 : 80 * (p * min m 9 / 12) / 100 ≤ 80 * (p * 9 / 12) / 100 :=
    Nat.div_le_div_right (Nat.mul_le_mul_left 80 h1)
  omega

/-- § 73 Abs 5: Der Antrag auf Rückvergütung ist nach Ablauf des Kalenderjahres bis zum 31. März des Folgejahres einzubringen. -/
def antragRechtzeitig (kalenderjahr : Nat) (eingang : Datum) : Bool :=
  Datum.le ⟨kalenderjahr + 1, 1, 1⟩ eingang && Datum.le eingang ⟨kalenderjahr + 1, 3, 31⟩

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Die Verordnung: Haushalt an Netzebene 7 zahlt 19,02 Euro je Zählpunkt und Jahr (2025 und 2026), für 2027 nichts, im Jahr 2028 steht noch nichts fest; ein
    Betrieb an Netzebene 6 zahlt 2026 553,36 Euro. Die Berechnungsbasis ist größer. -/
theorem beispiel_pauschale :
    pauschaleCent 2026 .ne7 = some 1902 ∧ pauschaleCent 2026 .ne6 = some 55336 ∧ pauschaleCent 2027 .ne6 = some 0 ∧
    pauschaleCent 2028 .ne7 = none ∧
    berechnungsbasisCent .ne7 = 3597 := by
  decide

/-- Fiktives Beispiel (Förderbeitrag angenommen 60 Euro, Pauschale 19,02 Euro, zusammen 79,02 Euro): Befreiter zahlt nichts; Haushalt mit
    Deckelung 75 Euro; ohne Deckelung 79,02 Euro. Die Mehrkosten 4,02 Euro tragen die übrigen Verbraucher an Netzebene 7. -/
theorem beispiel_haushalt :
    zuEntrichtenCent true true 7902 = 0 ∧ zuEntrichtenCent false true 7902 = 7500 ∧ zuEntrichtenCent false false 7902 = 7902 ∧
    verteilung 7902 = ⟨7500, 402, 0⟩ ∧ verteilung 12000 = ⟨7500, 2500, 2000⟩ ∧ verteilung 5000 = ⟨5000, 0, 0⟩ := by
  decide

/-- Fiktives Beispiel zur Rückvergütung: Betrieb an Netzebene 6 mit der Pauschale der Verordnung (55 336 Cent), Bezug vier Monate reduziert:
    80 Prozent von vier Zwölfteln: 14 756 Cent (abgerundet); zehn Monate: höchstens neun Monate zählen: 33 201 Cent; zwei Monate, Netzebene 7,
    fehlende Ausstattung: keine. -/
theorem beispiel_rueckverguetung :
    rueckverguetungCent .ne6 55336 4 true = .betrag 14756 ∧ rueckverguetungCent .ne6 55336 10 true = .betrag 33201 ∧
    rueckverguetungCent .ne6 55336 2 true = .keine .zuKurz ∧
    rueckverguetungCent .ne7 55336 4 true = .keine .andereNetzebene ∧
    rueckverguetungCent .ne5 55336 4 false = .keine .nichtAusgestattet := by
  decide

/-- Bezug: Durchschnitt 10 000 kWh, jetzt 1 999 kWh: reduziert; 2 000 kWh: nicht (genau 80 Prozent reduziert ist nicht „mehr als 80 Prozent“). -/
example : reduziert 10000 1999 = true ∧ reduziert 10000 2000 = false := by decide

/-- Die Netzebene: bei Divergenz zählt die fiktive Ebene der Bezugsleistung. -/
example : massgeblicheEbene .ne6 (some .ne7) = .ne7 ∧ massgeblicheEbene .ne6 none = .ne6 := by decide

/-- Antrag für 2026: 20. März 2027 rechtzeitig, 1. April 2027 verspätet, 31. Dezember 2026 zu früh. -/
example : antragRechtzeitig 2026 ⟨2027, 3, 20⟩ = true ∧ antragRechtzeitig 2026 ⟨2027, 4, 1⟩ = false ∧
    antragRechtzeitig 2026 ⟨2026, 12, 31⟩ = false := by decide

/-- § 73: Die Beträge der Verordnung gelten in diesem Modell genau für 2025 und 2026; 2027 ist die Pauschale null. -/
theorem pauschale_jahre (ne : Netzebene) :
    pauschaleCent 2024 ne = none ∧ pauschaleCent 2025 ne = some (verordnungCent ne) ∧
    pauschaleCent 2026 ne = some (verordnungCent ne) ∧ pauschaleCent 2027 ne = some 0 := by
  simp [pauschaleCent]

end AustrianLawLean.EAG.Foerdermittel
