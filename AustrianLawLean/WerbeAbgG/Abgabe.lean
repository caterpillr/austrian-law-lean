/-!
# Werbeabgabe: Steuergegenstand, Bemessung, Höhe und Freigrenze (§§ 1 bis 4 WerbeAbgG 2000)

Fassung: RIS, geltende Fassung vom 8. Dezember 2026 (Stichtag des Pakets 7. Dezember 2026), CC BY 4.0.
Werbeabgabegesetz 2000 § 1 (`NOR40273625`), § 2 (`NOR40007900`), § 3 (`NOR40007901`), § 4 (`NOR40218376`);
Bundesabgabenordnung § 204 (`NOR40246305`). Eine künftige Fassung ist nicht kundgemacht: Die Abfrage mit
`--datum 2027-06-01` und `--datum 2028-06-01` liefert für §§ 1, 2 und 4 dieselben Dokumente.

Zitate:
* **§ 1 Abs 1 WerbeAbgG:** „Der Werbeabgabe unterliegen Werbeleistungen, soweit sie im Inland gegen Entgelt erbracht
  werden. Wird eine zum Empfang in Österreich bestimmte Werbeleistung in Hörfunk und Fernsehen vom Ausland aus
  verbreitet, dann gilt sie als im Inland erbracht.“
* **§ 1 Abs 2 WerbeAbgG:** „Als Werbeleistung gilt: 1. Die Veröffentlichung von Werbeeinschaltungen in Druckwerken im
  Sinne des Mediengesetzes. 2. Die Veröffentlichung von Werbeeinschaltungen in Hörfunk und Fernsehen. 3. Die Duldung
  der Benützung von Flächen und Räumen zur Verbreitung von Werbebotschaften.“
* **§ 1 Abs 2a WerbeAbgG:** „Tritt – zeitgleich oder in zeitlichem Zusammenhang – neben eine Verbreitung von
  Werbebotschaften gemäß Abs. 2 Z 3 eine Veröffentlichung derselben Werbebotschaft als Werbeeinschaltung in
  Fernsehen oder Hörfunk, und ist auf Grund der Zahl der potentiellen Werbeadressaten davon auszugehen, dass diese
  Werbeleistung weitaus überwiegend im Ausland verbreitet wird, dann gilt sie nicht als im Inland gegen Entgelt
  erbracht.“
* **§ 1 Abs 3 WerbeAbgG:** „Nicht als Werbeleistung gilt die mediale Unterstützung gemäß § 17 Abs. 7 des
  Glückspielgesetzes.“
* **§ 2 WerbeAbgG:** „(1) Bemessungsgrundlage der Werbeabgabe ist das Entgelt im Sinne des § 4 UStG 1994, das der
  Übernehmer des Auftrages dem Auftraggeber in Rechnung stellt, wobei die Werbeabgabe nicht Teil der
  Bemessungsgrundlage ist. (2) Die Abgabe beträgt 5% der Bemessungsgrundlage.“
* **§ 3 Abs 1 WerbeAbgG:** „Abgabenschuldner ist derjenige, der Anspruch auf ein Entgelt für die Durchführung einer
  Werbeleistung im Sinne des § 1 hat. Ist der Auftragnehmer ein Unternehmer, der weder Sitz, Geschäftsleitung noch
  eine Betriebsstätte im Inland hat, so haftet der inländische Auftraggeber für die Abfuhr der Abgabe. Ist auch kein
  inländischer Auftraggeber vorhanden, so haftet derjenige, in dessen Interesse der Auftrag durchgeführt wird, für die
  Abfuhr der Abgabe.“
* **§ 4 Abs 1 WerbeAbgG:** „Der Abgabenschuldner hat die Abgabe selbst zu berechnen und bis zum 15. des zweitfolgenden
  Monats nach Entstehen des Abgabenanspruches zu entrichten, sobald die Summe der abgabepflichtigen Entgelte im
  Veranlagungszeitraum 10 000 Euro erreicht.“
* **§ 4 Abs 4 WerbeAbgG:** „Solange in einem Veranlagungszeitraum die Summe der abgabepflichtigen Entgelte für
  Werbeleistungen 10 000 Euro nicht erreicht, sind diese Werbeleistungen von der Werbeabgabe befreit. Wenn die Summe
  der abgabepflichtigen Entgelte in einem Veranlagungszeitraum 10 000 Euro nicht erreicht, entfällt die Verpflichtung
  zur Einreichung einer Jahresabgabenerklärung.“
* **§ 204 Abs 1 und 2 BAO:** „Der festgesetzte Abgabenbetrag oder die Summe der in einem Bescheid festgesetzten
  Abgabenbeträge ist auf volle Cent abzurunden oder aufzurunden. Hiebei sind Beträge unter 0,5 Cent abzurunden,
  Beträge ab 0,5 Cent aufzurunden.“ „Für die Selbstberechnung von Abgaben (§ 201) gilt Abs. 1 sinngemäß.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "WerbeabgabeG 2000 §1" --gericht Vwgh` (15 Treffer, zehn gelesen), `"WerbeabgabeG 2000 §2"`
(5 Treffer), `"WerbeabgabeG 2000 §3"` (2 Treffer), `"WerbeabgabeG 2000 §4"` (kein Treffer), ferner beim VfGH und OGH die
Suchworte „Werbeabgabe“ (Rechtssätze des VfGH zur Verfassungsmäßigkeit, des OGH zum Mediengesetz). Das RIS führt das
Gesetz in der Normenkette als „WerbeabgabeG 2000“.
* VwGH 2005/17/0053 vom 22. 2. 2006, `ECLI:AT:VWGH:2006:2005170053.X03`: „Das Gesetz will somit nur Werbeleistungen, die
  im Austausch gegen andere Leistungen erfolgen, der Werbeabgabe unterwerfen. Ein derartiger Leistungsaustausch liegt
  aber gerade bei der „Eigenwerbung“ nicht vor.“ Das Modell übernimmt das: Wer die Werbebotschaft ohne Entgelt für sich
  selbst verbreitet, löst keine Abgabe aus (`unentgeltlich_nicht_steuerbar`).
* VwGH 2010/17/0104 vom 28. 6. 2011, `ECLI:AT:VWGH:2011:2010170104.X01`, und VwGH 2013/17/0093 vom 26. 3. 2015
  (`ECLI:AT:VWGH:2015:2013170093.X02` und `.X03`): Bemessungsgrundlage ist bei § 1 Abs 2 Z 1 das „für die Veröffentlichung
  dem Werbeinteressenten (Auftraggeber) in Rechnung gestellte Entgelt“, „nicht aber sonstige mit der Erstellung
  aufgelaufene und in Rechnung gestellte Kosten“. Ebenso VwGH 2003/17/0090 vom 25. 11. 2003 (`ECLI:AT:VWGH:2003:2003170090.X01`),
  nach dem unter „Entgelt“ nicht das für „die Produktion des Werbespots“ verlangte fällt. Das Modell trennt deshalb
  `Rechnung.veroeffentlichung` von `Rechnung.herstellung` (`herstellung_aendert_nichts`).
* VwGH 2013/17/0076 vom 26. 3. 2015, `ECLI:AT:VWGH:2015:2013170076.X01`: Die umsatzsteuerliche Organschaft gilt für
  das Werbeabgabegesetz nicht; auch Leistungen zwischen Organgesellschaften sind daher abgabepflichtig. Im Modell ist
  das eine Eingabe (die Leistung ist entgeltlich oder nicht), keine eigene Rechenregel.

## Befunde

* **Eigenwerbung und Herstellungskosten sind nicht in der Abgabe (`unentgeltlich_nicht_steuerbar`,
  `herstellung_aendert_nichts`):** Die Abgabe fällt nur auf entgeltliche Werbeleistungen im Inland an, und die
  Bemessungsgrundlage ist nur das Entgelt für die Veröffentlichung, nicht das für die Herstellung des Werbemittels.
* **Die Grenze von 10 000 Euro liest das Modell als Freigrenze, nicht als Freibetrag (Lesart, `sprung_an_der_grenze`):**
  Bei 9 999,99 Euro abgabepflichtigem Entgelt im Jahr sind es 0 Euro Abgabe, bei 10 000,00 Euro 500,00 Euro. Das Modell
  liest § 4 Abs 4 so, dass die Summe des Veranlagungszeitraums entscheidet („Wenn die Summe […] 10 000 Euro nicht
  erreicht“; ebenso Satz 2 zur Jahresabgabenerklärung) und bei Erreichen die gesamte Summe belastet wird. Der Wortlaut entscheidet das nicht: Satz 1
  („Solange […] nicht erreicht, sind diese Werbeleistungen […] befreit“) und § 4 Abs 1 („sobald die Summe […] erreicht“) lassen auch die Lesart
  zu, dass nur die Leistungen ab Erreichen der Grenze belastet werden (zweite Lesart, nicht modelliert). Rechtsprechung dazu fand
  sich nicht (VwGH-Abfrage zu § 4 ohne Treffer); die Websites von WKO und USP geben den Wortlaut wieder und entscheiden es auch nicht (Wegweiser,
  kein Beleg). Die Abgabe ist in der gewählten Lesart trotz Sprung monoton im Entgelt (`abgabeJahr_monoton`).
* **Abgrenzung zur Digitalsteuer:** Die Werbeeinschaltung auf einer digitalen Schnittstelle ist in § 1 Abs 2 nicht genannt; was als
  Onlinewerbeleistung der Digitalsteuer unterliegt, grenzt § 1 Abs 2 Satz 2 DiStG 2020 ab: Was der Werbeabgabe unterliegt, ist keine
  Onlinewerbeleistung (siehe `DigiStG.Steuer`). Ob einzelne Online-Einschaltungen (etwa in einem Fernsehprogramm, das auch im Netz verbreitet wird)
  dennoch unter § 1 Abs 2 Z 2 fallen, prüft das Modell nicht; es ist die Eingabe `Leistung.art`.

**Annahmen:** Beträge in Cent, ohne Umsatzsteuer; die Abgabe wird nach § 204 Abs 2 BAO auf volle Cent kaufmännisch
gerundet (die Summe, nicht jede Leistung). Das Modell kennt nur die Abgabe eines Veranlagungszeitraums (Kalenderjahr).
Ob „Werbeeinschaltungen in Druckwerken im Sinne des Mediengesetzes“ (§ 1 Abs 2 Z 1) vorliegen, wird nicht geprüft;
das ist eine Eingabe (`Werbeleistung.druckwerk`).

## Nicht modelliert

* Entstehen des Abgabenanspruchs (§ 3 Abs 2: Ablauf des Monats der Leistung) und Berichtigung bei nachträglicher
  Entgeltänderung (Abs 3), Berechnung nach vereinnahmten Entgelten (Abs 4), Fälligkeit (§ 4 Abs 1: 15. des zweitfolgenden
  Monats, nur nach Erreichen der Grenze), Jahresabgabenerklärung (§ 4 Abs 3), Zuständigkeit (§ 4 Abs 5), Aufzeichnungspflichten
  (§ 5), die Haftung des inländischen Auftraggebers (§ 3 Abs 1 Sätze 2 und 3).
* Ob eine Einschaltung ein Druckwerk im Sinne des Mediengesetzes ist, ob „zum Empfang in Österreich bestimmt“ vorliegt und
  was „weitaus überwiegend“ (Abs 2a) heißt, sind Eingaben.
* Ob die Befreiung des § 4 Abs 4 bei Erreichen der Grenze rückwirkend alle früheren Leistungen des Jahres erfasst (so rechnet das Modell) oder nur
  die Leistung, mit der die Grenze erreicht wird, und alle späteren (zweite Lesart, nicht gerechnet): offen (Issue-Kandidat, siehe das Review zu AP 123).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WerbeAbgG.Abgabe

/-- § 204 Abs 1 und 2 BAO: Ein Bruch `z / n` auf ganze Einheiten kaufmännisch gerundet (unter 0,5 ab-, ab 0,5
    aufrunden): `(2 z + n) / (2 n)`. Das Gesetz nennt keine Rundung der Werbeabgabe selbst, die Rundung folgt aus
    der Selbstberechnung nach § 204 Abs 2 BAO. -/
def rundeKaufm (z n : Nat) : Nat := (2 * z + n) / (2 * n)

/-- Die Werbeleistungen des § 1 Abs 2 und alles, was dort nicht genannt ist. -/
inductive Werbeleistung where
  /-- § 1 Abs 2 Z 1: Veröffentlichung von Werbeeinschaltungen in Druckwerken im Sinne des Mediengesetzes. -/
  | druckwerk
  /-- § 1 Abs 2 Z 2: Veröffentlichung von Werbeeinschaltungen in Hörfunk und Fernsehen. -/
  | hoerfunkFernsehen
  /-- § 1 Abs 2 Z 3: Duldung der Benützung von Flächen und Räumen zur Verbreitung von Werbebotschaften. -/
  | flaechenUndRaeume
  /-- Eine Leistung, die in § 1 Abs 2 nicht genannt ist (etwa Werbung auf einer Website, die der Digitalsteuer
      unterliegt): keine Werbeleistung im Sinne des Gesetzes. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Die Angaben zu einer Leistung, soweit sie für die Steuerbarkeit nach § 1 wesentlich sind. Alle Felder sind
    Eingaben; es gibt keine Voreinstellungen. -/
structure Leistung where
  /-- Art der Leistung nach § 1 Abs 2. -/
  art : Werbeleistung
  /-- § 1 Abs 1: Die Leistung wird gegen Entgelt erbracht (Leistungsaustausch; bei Eigenwerbung ohne Entgelt `false`). -/
  entgeltlich : Bool
  /-- § 1 Abs 1 Satz 1: Die Leistung wird im Inland erbracht. -/
  imInland : Bool
  /-- § 1 Abs 1 Satz 2: Eine zum Empfang in Österreich bestimmte Werbeleistung in Hörfunk und Fernsehen wird vom
      Ausland aus verbreitet. -/
  rundfunkAusAuslandFuerOesterreich : Bool
  /-- § 1 Abs 2a: Neben der Flächenwerbung (Abs 2 Z 3) wird dieselbe Werbebotschaft zeitgleich oder in zeitlichem
      Zusammenhang in Fernsehen oder Hörfunk veröffentlicht. -/
  gleicheBotschaftInRundfunk : Bool
  /-- § 1 Abs 2a: Auf Grund der Zahl der potentiellen Werbeadressaten ist davon auszugehen, dass die Werbeleistung
      weitaus überwiegend im Ausland verbreitet wird. -/
  weitausUeberwiegendAusland : Bool
  /-- § 1 Abs 3: mediale Unterstützung nach § 17 Abs 7 Glücksspielgesetz. -/
  gluecksspielUnterstuetzung : Bool
  deriving DecidableEq, Repr

/-- Warum eine Leistung nicht der Werbeabgabe unterliegt (nicht steuerbar, nicht „befreit“). -/
inductive NichtSteuerbar where
  /-- § 1 Abs 3: mediale Unterstützung nach dem Glücksspielgesetz gilt nicht als Werbeleistung. -/
  | gluecksspielUnterstuetzung
  /-- Keine Werbeleistung im Sinne des § 1 Abs 2. -/
  | keineWerbeleistung
  /-- § 1 Abs 2a: gilt nicht als im Inland erbracht. -/
  | ueberwiegendAusland
  /-- § 1 Abs 1: nicht gegen Entgelt (Eigenwerbung, VwGH 2005/17/0053). -/
  | unentgeltlich
  /-- § 1 Abs 1: nicht im Inland erbracht und auch kein Rundfunk aus dem Ausland für Österreich. -/
  | nichtImInland
  deriving DecidableEq, Repr

/-- Ausgang der Prüfung des Steuergegenstands (§ 1). -/
inductive Ergebnis where
  /-- Die Leistung unterliegt der Werbeabgabe. -/
  | steuerbar
  /-- Die Leistung unterliegt nicht der Werbeabgabe, aus dem genannten Grund. -/
  | nichtSteuerbar (grund : NichtSteuerbar)
  deriving DecidableEq, Repr

/-- § 1 Abs 2a: Flächenwerbung mit derselben Botschaft in Fernsehen oder Hörfunk, weitaus überwiegend im
    Ausland verbreitet. -/
def abs2a (l : Leistung) : Bool :=
  decide (l.art = .flaechenUndRaeume) && l.gleicheBotschaftInRundfunk && l.weitausUeberwiegendAusland

/-- § 1 Abs 1 und Abs 2a: gilt als im Inland erbracht. Abs 2a hat Vorrang („gilt sie nicht als im Inland gegen Entgelt
    erbracht“); sonst genügt Erbringung im Inland oder (nur bei Hörfunk und Fernsehen) die Verbreitung vom Ausland
    aus, die zum Empfang in Österreich bestimmt ist. -/
def alsImInlandErbracht (l : Leistung) : Bool :=
  !abs2a l && (l.imInland || (decide (l.art = .hoerfunkFernsehen) && l.rundfunkAusAuslandFuerOesterreich))

/-- § 1: Steuergegenstand. Die Prüfung folgt dem Gesetz: zuerst Abs 3 (mediale Unterstützung), dann Abs 2
    (Werbeleistung), dann Abs 2a, Abs 1 (Entgelt, Inland). -/
def ergebnis (l : Leistung) : Ergebnis :=
  if l.gluecksspielUnterstuetzung then .nichtSteuerbar .gluecksspielUnterstuetzung
  else if l.art = .sonstige then .nichtSteuerbar .keineWerbeleistung
  else if abs2a l then .nichtSteuerbar .ueberwiegendAusland
  else if !l.entgeltlich then .nichtSteuerbar .unentgeltlich
  else if !alsImInlandErbracht l then .nichtSteuerbar .nichtImInland
  else .steuerbar

/-- Die Leistung unterliegt der Werbeabgabe (§ 1). -/
def steuerbar (l : Leistung) : Bool := decide (ergebnis l = .steuerbar)

/-- Was der Auftragnehmer dem Auftraggeber in Rechnung stellt, in Cent, ohne Umsatzsteuer und ohne Werbeabgabe. -/
structure Rechnung where
  /-- Entgelt für die Veröffentlichung, Verbreitung oder Duldung der Benützung (§ 1 Abs 2). -/
  veroeffentlichung : Nat
  /-- Entgelt für die Herstellung des Werbemittels (etwa die Produktion des Werbespots). -/
  herstellung : Nat
  deriving DecidableEq, Repr

/-- § 2 Abs 1: Bemessungsgrundlage ist das Entgelt, das für die Werbeleistung in Rechnung gestellt wird; nach der
    Rechtsprechung (VwGH 2010/17/0104, 2013/17/0093) bei Z 1 nur das Entgelt für die Veröffentlichung, nicht für die
    Herstellung. -/
def bemessungsgrundlage (r : Rechnung) : Nat := r.veroeffentlichung

/-- Die Summe der abgabepflichtigen Entgelte (§ 4 Abs 1 und 4) einer Liste von Leistungen mit ihren Rechnungen:
    nur steuerbare Leistungen zählen. -/
def abgabepflichtigesEntgelt : List (Leistung × Rechnung) → Nat
  | [] => 0
  | (l, r) :: rest => (if steuerbar l then bemessungsgrundlage r else 0) + abgabepflichtigesEntgelt rest

/-- § 4 Abs 1 und 4: 10 000 Euro, in Cent. -/
def freigrenze : Nat := 1000000

/-- § 2 Abs 2 mit § 204 Abs 2 BAO: 5 % der Bemessungsgrundlage, auf volle Cent kaufmännisch gerundet. -/
def abgabe (grundlage : Nat) : Nat := rundeKaufm (5 * grundlage) 100

/-- § 4 Abs 4 in der **Lesart der Freigrenze**: Erreicht die Summe der abgabepflichtigen Entgelte im Veranlagungszeitraum
    nicht 10 000 Euro, sind die Werbeleistungen befreit (Abgabe null); sonst unterliegt die ganze Summe der Abgabe. -/
def abgabeJahr (summe : Nat) : Nat := if summe < freigrenze then 0 else abgabe summe

/-- Die Werbeabgabe des Jahres für eine Liste von Leistungen. -/
def abgabeFuer (ls : List (Leistung × Rechnung)) : Nat := abgabeJahr (abgabepflichtigesEntgelt ls)

/-! ## Beispiele (jeder Ausgang) -/

/-- Eine entgeltliche Anzeige in einer inländischen Zeitung ist steuerbar. -/
def anzeige : Leistung :=
  ⟨.druckwerk, true, true, false, false, false, false⟩

/-- Alle fünf Gründe der Nichtsteuerbarkeit und der steuerbare Fall. -/
example :
    ergebnis anzeige = .steuerbar ∧
    ergebnis { anzeige with gluecksspielUnterstuetzung := true } = .nichtSteuerbar .gluecksspielUnterstuetzung ∧
    ergebnis { anzeige with art := .sonstige } = .nichtSteuerbar .keineWerbeleistung ∧
    ergebnis { anzeige with art := .flaechenUndRaeume, gleicheBotschaftInRundfunk := true,
                            weitausUeberwiegendAusland := true } = .nichtSteuerbar .ueberwiegendAusland ∧
    ergebnis { anzeige with entgeltlich := false } = .nichtSteuerbar .unentgeltlich ∧
    ergebnis { anzeige with imInland := false } = .nichtSteuerbar .nichtImInland := by
  decide

/-- Rundfunkwerbung, die vom Ausland aus für Österreich verbreitet wird, gilt als im Inland erbracht (§ 1 Abs 1
    Satz 2); eine Druckwerk-Einschaltung im Ausland nicht, auch nicht mit diesem Merkmal. -/
example :
    ergebnis ⟨.hoerfunkFernsehen, true, false, true, false, false, false⟩ = .steuerbar ∧
    ergebnis ⟨.druckwerk, true, false, true, false, false, false⟩ = .nichtSteuerbar .nichtImInland := by
  decide

/-- Flächenwerbung mit gleicher Botschaft im Fernsehen, die nicht überwiegend im Ausland verbreitet wird, bleibt
    steuerbar (§ 1 Abs 2a greift nur bei weitaus überwiegender Auslandsverbreitung). -/
example :
    ergebnis ⟨.flaechenUndRaeume, true, true, false, true, false, false⟩ = .steuerbar := by decide

/-- 9 999,99 Euro: nichts; 10 000,00 Euro: 500,00 Euro; 20 000 Euro: 1 000 Euro. -/
example : abgabeJahr 999999 = 0 ∧ abgabeJahr 1000000 = 50000 ∧ abgabeJahr 2000000 = 100000 := by decide

/-- Aus der Rechnung zählt nur die Veröffentlichung: 8 000 Euro Veröffentlichung und 4 000 Euro Herstellung
    sind 8 000 Euro Entgelt (unter der Grenze, Abgabe null), mit 12 000 Euro Veröffentlichung 600 Euro Abgabe. -/
example :
    abgabeFuer [(anzeige, ⟨800000, 400000⟩)] = 0 ∧ abgabeFuer [(anzeige, ⟨1200000, 400000⟩)] = 60000 := by
  decide

/-! ## Sätze -/

/-- Befund: Wer ohne Entgelt für sich selbst wirbt (Eigenwerbung), löst keine Werbeabgabe aus; das gilt für jede
    Art der Leistung, die in § 1 Abs 2 genannt ist (VwGH 2005/17/0053, `.X03`). (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem unentgeltlich_nicht_steuerbar (l : Leistung) (h : l.entgeltlich = false) :
    ergebnis l ≠ .steuerbar := by
  unfold ergebnis
  by_cases c1 : l.gluecksspielUnterstuetzung = true <;>
  by_cases c2 : l.art = .sonstige <;>
  by_cases c3 : abs2a l = true <;>
  simp [c1, c2, c3, h]

/-- Befund: Das Entgelt für die Herstellung des Werbemittels ändert die Bemessungsgrundlage nicht (VwGH 2010/17/0104,
    2013/17/0093): Gleiche Veröffentlichung, gleiche Bemessungsgrundlage, gleich hohe Herstellungskosten oder nicht. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem herstellung_aendert_nichts (r : Rechnung) (h : Nat) :
    bemessungsgrundlage { r with herstellung := h } = bemessungsgrundlage r := rfl

/-- Befund: Steuerbar ist nur, was eine Werbeleistung nach § 1 Abs 2 ist, gegen Entgelt erbracht wird, nicht unter
    § 1 Abs 3 fällt und im Inland erbracht gilt. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem steuerbar_nur_wenn (l : Leistung) (h : ergebnis l = .steuerbar) :
    l.entgeltlich = true ∧ l.gluecksspielUnterstuetzung = false ∧ l.art ≠ .sonstige ∧
    alsImInlandErbracht l = true := by
  unfold ergebnis at h
  by_cases c1 : l.gluecksspielUnterstuetzung = true
  · simp [c1] at h
  by_cases c2 : l.art = .sonstige
  · simp [c1, c2] at h
  by_cases c3 : abs2a l = true
  · simp [c1, c2, c3] at h
  by_cases c4 : l.entgeltlich = true
  · by_cases c5 : alsImInlandErbracht l = true
    · simp at c1
      exact ⟨c4, c1, c2, c5⟩
    · simp [c1, c2, c3, c4, c5] at h
  · simp at c4
    simp [c1, c2, c3, c4] at h

/-- Befund: Unter der Freigrenze von 10 000 Euro Entgelt im Veranlagungszeitraum fällt (in der Lesart der
    Freigrenze) keine Werbeabgabe an. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem unter_freigrenze_nichts (summe : Nat) (h : summe < freigrenze) : abgabeJahr summe = 0 := by
  simp [abgabeJahr, h]

/-- Befund: Die Freigrenze wirkt als Sprung: Bei 9 999,99 Euro fällt nichts an, bei 10 000,00 Euro 500,00 Euro
    (in der Lesart der Freigrenze, siehe Dateikopf). (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem sprung_an_der_grenze : abgabeJahr (freigrenze - 1) = 0 ∧ abgabeJahr freigrenze = 50000 := by
  decide

/-- Hilfssatz: Die kaufmännische Rundung ist monoton im Zähler. -/
theorem rundeKaufm_monoton {z1 z2 : Nat} (n : Nat) (h : z1 ≤ z2) : rundeKaufm z1 n ≤ rundeKaufm z2 n := by
  unfold rundeKaufm
  exact Nat.div_le_div_right (by omega)

/-- Befund: Trotz Sprung ist die Abgabe nie niedriger, wenn das Entgelt höher ist (monoton im
    Jahresentgelt). -/
theorem abgabeJahr_monoton {a b : Nat} (h : a ≤ b) : abgabeJahr a ≤ abgabeJahr b := by
  unfold abgabeJahr abgabe
  by_cases ha : a < freigrenze
  · simp [ha]
  · have hb : ¬ b < freigrenze := by omega
    simp only [ha, hb, ite_false]
    exact rundeKaufm_monoton 100 (by omega)

/-- Befund: Ab der Freigrenze beträgt die Abgabe mindestens 500 Euro (50 000 Cent); eine Leistung knapp über der
    Grenze löst also nie weniger aus. -/
theorem ab_freigrenze_mindestens_500 (summe : Nat) (h : freigrenze ≤ summe) : 50000 ≤ abgabeJahr summe := by
  have hs : ¬ summe < freigrenze := by omega
  have := rundeKaufm_monoton (z1 := 5 * freigrenze) (z2 := 5 * summe) 100 (by omega)
  simp only [abgabeJahr, abgabe, hs, ite_false]
  have h0 : rundeKaufm (5 * freigrenze) 100 = 50000 := by decide
  omega

/-- Befund: § 1 Abs 2a kann nur bei Flächenwerbung eingreifen; bei Druckwerken oder Rundfunk allein bleibt die
    Leistung steuerbar, wenn sie im Inland erbracht wird und entgeltlich ist. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem abs2a_nur_bei_flaechen (l : Leistung) (h : l.art ≠ .flaechenUndRaeume) : abs2a l = false := by
  simp [abs2a, h]

end AustrianLawLean.WerbeAbgG.Abgabe
