import AustrianLawLean.EStG.Sonderzahlungen

/-!
# Pflichtveranlagung, Antragsveranlagung und Steuererklärung (§§ 41, 42 EStG 1988)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. EStG 1988 § 41 (`NOR40274881`), § 42
(`NOR40274892`); für 2027 Inflationsanpassungsverordnung 2027, BGBl. II Nr. 260/2026, § 3
(`NOR40280617`). Ab 1. Jänner 2027 gilt § 41 in der Fassung `NOR40280878` (BGBl. I Nr. 62/2026 und 88/2026): Der
Wortlaut der hier zitierten Stellen (Abs 1 Z 1 bis 12 mit den Buchstaben d, g, h, i, Abs 2, 2a, 4) ist gleich; geändert
sind nur Z 12 lit f (Telearbeitspauschale, aufgehoben) und ein neuer Buchstabe m (Aktivitätsfreibetrag nach § 105a,
nicht modelliert), siehe § 124b Z 497 und 500 (`NOR40280839`).

Zitate:
* **§ 41 Abs 1 EStG:** „Sind im Einkommen lohnsteuerpflichtige Einkünfte enthalten, so ist der
  Steuerpflichtige zu veranlagen, wenn 1. er andere Einkünfte bezogen hat, deren Gesamtbetrag 730 Euro
  übersteigt, 2. im Kalenderjahr zumindest zeitweise gleichzeitig zwei oder mehrere lohnsteuerpflichtige
  Einkünfte, die beim Lohnsteuerabzug gesondert versteuert wurden, bezogen worden sind, 3. er Einkünfte
  im Sinn des § 3 Abs. 1 Z 32 bezogen hat, 4. die Voraussetzungen für Zuschüsse oder sonstige Leistungen
  gemäß § 3 Abs. 1 Z 38 nicht vorlagen oder ein zu hoher Betrag unversteuert belassen wurde, 5. die
  Voraussetzungen gemäß § 3 Abs. 1 Z 42 nicht vorlagen, 6. er Einkünfte aus Kapitalvermögen im Sinne des
  § 27a Abs. 1 oder entsprechende betriebliche Einkünfte erzielt, die keinem Kapitalertragsteuerabzug
  unterliegen, 7. er Einkünfte aus privaten Grundstücksveräußerungen im Sinne des § 30 erzielt, für die
  keine Immobilienertragsteuer gemäß § 30c Abs. 2 entrichtet wurde, oder wenn keine Abgeltung gemäß
  § 30b Abs. 2 gegeben ist, 8. ein Freibetragsbescheid für das Kalenderjahr gemäß § 63 oder ein
  Freibetrag gemäß § 103 Abs. 1a bei der Lohnverrechnung berücksichtigt wurde, 9. ein geldwerter Vorteil
  aus einer Start-Up-Mitarbeiterbeteiligung (§ 67a) zugeflossen ist und kein oder ein zu geringer
  Steuerabzug vom Arbeitslohn erfolgt ist, 10. im Kalenderjahr Bezüge gemäß § 69 Abs. 2, 3, 5, 6, 7, 8
  oder 9 zugeflossen sind, 11. der Arbeitnehmer nach § 83 Abs. 2 Z 2 und Abs. 3 unmittelbar in Anspruch
  genommen wird, 12. einer der folgenden Tatbestände vom Arbeitgeber berücksichtigt wurde, aber die
  Voraussetzungen nicht vorlagen oder ein nicht zustehender Betrag berücksichtigt wurde: […] d) ein
  Pendlerpauschale gemäß § 16 Abs. 1 Z 6 […] g) ein Familienbonus Plus gemäß § 33 Abs. 3a h) der
  Alleinverdienerabsetzbetrag gemäß § 33 Abs. 4 Z 1 i) der Alleinerzieherabsetzbetrag gemäß § 33 Abs. 4
  Z 2 […]“.
* **§ 41 Abs 2 EStG:** „Liegen die Voraussetzungen des Abs. 1 nicht vor, hat das Finanzamt auf Antrag
  des Steuerpflichtigen eine Veranlagung vorzunehmen, wenn der Antrag innerhalb von fünf Jahren ab dem
  Ende des Veranlagungszeitraums gestellt wird (Antragsveranlagung).“
* **§ 41 Abs 2a EStG:** „Wurde bis Ende des Monats Juni keine Abgabenerklärung für das vorangegangene
  Veranlagungsjahr eingereicht, hat das Finanzamt von Amts wegen eine antragslose Veranlagung
  vorzunehmen, sofern der Abgabepflichtige nicht darauf verzichtet hat. Dabei gilt Folgendes: 1. Folgende
  Voraussetzungen müssen vorliegen: – Aufgrund der Aktenlage ist anzunehmen, dass der Gesamtbetrag der zu
  veranlagenden Einkünfte ausschließlich aus lohnsteuerpflichtigen Einkünften besteht. – Aus der
  Veranlagung resultiert eine Steuergutschrift von zumindest fünf Euro. – Aufgrund der Aktenlage ist
  nicht anzunehmen, dass die zustehende Steuergutschrift höher ist als jene, die sich aufgrund der
  übermittelten Daten gemäß § 18 Abs. 1 Z 10 und Abs. 8, § 35 Abs. 8 und § 84 ergeben würde. 2. Wurde
  bis zum Ablauf des dem Veranlagungszeitraum zweitfolgenden Kalenderjahres keine Abgabenerklärung für
  den betroffenen Veranlagungszeitraum abgegeben, ist jedenfalls eine antragslose Veranlagung
  durchzuführen, wenn sich nach der Aktenlage eine Steuergutschrift ergibt.“ Z 7: Z 1 bis Z 6 sind nicht
  anzuwenden bei Verdacht auf Scheinunternehmer, Zweifeln an der Identität oder „sonstige schwerwiegende
  Bedenken“.
* **§ 41 Abs 4 EStG:** „Die Steuer, die auf sonstige Bezüge innerhalb des Jahressechstels gemäß § 67
  Abs. 1 und 2 und auf Bezüge gemäß § 67 Abs. 5 zweiter Teilstrich, die gemäß § 67 Abs. 1 zu versteuern
  sind, entfällt, ist aber gemäß § 67 Abs. 1 und 2 neu zu berechnen, wenn diese sonstigen Bezüge
  2 615 Euro (Anm. 1) übersteigen. Die Bemessungsgrundlage sind die sonstigen Bezüge innerhalb des
  Jahressechstels gemäß § 67 Abs. 1 und 2 sowie die Bezüge gemäß § 67 Abs. 5 zweiter Teilstrich, die
  gemäß § 67 Abs. 1 zu versteuern sind, abzüglich der darauf entfallenden Beiträge gemäß § 62 Z 3, 4
  und 5. Bis zu einem Jahressechstel von 25 000 Euro beträgt die Steuer 6% der 620 Euro übersteigenden
  Bemessungsgrundlage, jedoch höchstens 30% der 2 490 Euro (Anm. 2) übersteigenden
  Bemessungsgrundlage.“ Anmerkungen: für 2027 2 675 Euro und 2 547 Euro.
* **§ 42 Abs 1 EStG** (Auszug): „Der unbeschränkt Steuerpflichtige hat eine Steuererklärung für das
  abgelaufene Kalenderjahr (Veranlagungszeitraum) abzugeben, wenn 1. er vom Finanzamt dazu aufgefordert
  wird oder 2. das Einkommen ganz oder teilweise aus Einkünften im Sinne des § 2 Abs. 3 Z 1 bis 3
  bestanden hat und der Gewinn auf Grund eines Betriebsvermögensvergleiches zu ermitteln war oder
  ermittelt worden ist oder 3. das Einkommen, in dem keine lohnsteuerpflichtigen Einkünfte enthalten
  sind, mehr als 13 539 Euro (Anm. 1) betragen hat; liegen die Voraussetzungen des § 41 Abs. 1 Z 1, 2, 4,
  5, 9 oder 12 vor, so besteht Erklärungspflicht dann, wenn das zu veranlagende Einkommen mehr als
  14 769 Euro (Anm. 2) betragen hat, oder 4. Einkünfte aus Kapitalvermögen im Sinne des § 27a Abs. 1 oder
  entsprechende betriebliche Einkünfte vorliegen, die keinem Kapitalertragsteuerabzug unterliegen, es
  sei denn, eine Regelbesteuerung gemäß § 27a Abs. 5 ergäbe keine Steuerpflicht, oder 5. Einkünfte aus
  privaten Grundstücksveräußerungen im Sinne des § 30 erzielt werden, für die keine
  Immobilienertragsteuer gemäß § 30c Abs. 2 entrichtet wurde, oder wenn keine Abgeltung gemäß § 30b
  Abs. 2 gegeben ist.“ Anmerkungen: für 2027 13 846 Euro und 15 104 Euro.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "EStG 1988 §41" --gericht Vwgh` (54 Treffer) und
`ris.py judikatur "EStG 1988 §41 Abs1 Z2" --gericht Vwgh`.
* VwGH 20.3.2024, Ro 2022/15/0024, ECLI:AT:VWGH:2024:RO2022150024.J03: „§ 41 Abs. 1 Z 2 EStG 1988
  dient dazu, den korrekten aus dem Gesamteinkommen abgeleiteten Progressionssteuersatz zur Anwendung zu
  bringen, weil die Anwendung des Tarifs auf die Gesamtbezüge in der Regel eine höhere
  Einkommensteuerbelastung zur Folge hat als bei getrenntem Lohnsteuerabzug. Voraussetzung ist, dass im
  Kalenderjahr gleichzeitig zwei oder mehrere gesondert versteuerte lohnsteuerpflichtige Einkünfte
  bezogen worden sind.“
* Derselbe Fall, ECLI:AT:VWGH:2024:RO2022150024.J02: „§ 41 Abs. 1 Z 2 EStG 1988 stellt auf das Faktum
  ab, dass eine gesonderte Versteuerung erfolgte, nicht darauf, ob eine gemeinsame Versteuerung zu
  Recht unterblieben ist.“ Das Modell hat dafür den Schalter `gleichzeitigGesondert` (die Tatsache der
  gesonderten Versteuerung, nicht die Rechtmäßigkeit).

## Befunde

* **Eine Pflichtveranlagung ist noch keine Erklärungspflicht (`pflicht_ohne_erklaerungspflicht`):** Wer
  2026 zwei Arbeitgeber gleichzeitig hatte (§ 41 Abs 1 Z 2), aber nur ein Einkommen von 14 000 Euro, wird
  veranlagt; zur Abgabe einer Steuererklärung ist er aber erst ab mehr als 14 769 Euro verpflichtet
  (§ 42 Abs 1 Z 3), außer das Finanzamt fordert ihn auf (Z 1).
* **Die Frist für den Antrag ist das Ende des fünften Jahres (`antrag_frist_beispiel`):** Der Antrag für
  das Veranlagungsjahr 2021 ist bis zum 31. Dezember 2026 zulässig, der für 2020 nicht mehr (Stand
  4. Dezember 2026). Der Antrag ist bis zum letzten Tag nicht verfristet (`frist_monoton`).
* **Antragslose Veranlagung (`antragslos_z1_mindestgutschrift`, `antragslos_z2_ohne_mindestgutschrift`):**
  Nach dem Juni des Folgejahres nur bei einer Gutschrift von mindestens fünf Euro (und weiteren
  Voraussetzungen); nach Ablauf des zweitfolgenden Jahres bei jeder Gutschrift.
* **Einschleifung bei der Neuberechnung (`einschleifung_beispiel`, `neuberechnung_hoechstens_fest`):**
  In der Veranlagung wird die Steuer auf die Sechstel-Bezüge mit 6 % der 620 Euro übersteigenden
  Bemessungsgrundlage neu gerechnet, jedoch höchstens 30 % des Teils über 2 490 Euro. Das Maximum greift
  bis etwa 2 957 Euro; die neu gerechnete Steuer ist nie höher als die feste Steuer nach § 67 Abs 1.
* **Keine Neuberechnung bis zur Freigrenze (`neuberechnung_nur_ueber_freigrenze`):** Bei sonstigen Bezügen bis zur
  Freigrenze (2 615 Euro, 2027 2 675 Euro) gibt es keine Neuberechnung; die Steuer „entfällt“ dann (Satz 1),
  in `Lohnsteuer.rechne` zählt sie null (`keineNeuberechnung`).

**Annahmen:** Zeitpunkte sind Kalenderjahre und -monate; „innerhalb von fünf Jahren ab dem Ende des
Veranlagungszeitraums“ heißt: Antragsjahr höchstens Veranlagungsjahr plus fünf (das Ende des
Veranlagungszeitraums ist der 31. Dezember). Die Tatbestände des § 41 Abs 1 sind Wahrheitswerte des
Aufrufers; wie die Voraussetzungen im Einzelnen aussehen (§ 3 Abs 1 Z 32, 38, 42, § 69 usw.), ist
nicht modelliert.

## Nicht modelliert

* Die Berechnung der Steuer in der Veranlagung (siehe `Lohnsteuer`), das Verfahren (Bescheid,
  Beschwerde, Aufhebung nach Abs 2a Z 3 bis 6), die Rechtskraft, § 41 Abs 3 (aufgehoben).
* § 41 Abs 4 Satz 1 und 5 (Siebentel der Bezüge nach § 69), Bemessungsgrundlagen über 25 000 Euro
  (die Neuberechnung kennt der Wortlaut dort nicht in Z 4; das Modell sagt `ausserhalbModell`).
* § 42 Abs 2 (beschränkt Steuerpflichtige) und die Abgabe der Erklärung (Übermittlung, § 134 BAO).
* Der Veranlagungszeitraum der Fristberechnung nach der BAO (Fristende am Wochenende u. a.).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EStG.Veranlagung

open Sonderzahlungen (Werte)

/-! ## Pflichtveranlagung (§ 41 Abs 1) -/

/-- Die Tatbestände des § 41 Abs 1 Z 1 bis 12 für einen Steuerpflichtigen mit lohnsteuerpflichtigen
    Einkünften. Die Wahrheitswerte stellt der Aufrufer fest. -/
structure Tatbestaende where
  /-- Z 1: Gesamtbetrag anderer Einkünfte in Cent (Pflicht erst über 730 Euro). -/
  andereEinkuenfteCent : Nat := 0
  /-- Z 2: im Kalenderjahr zumindest zeitweise gleichzeitig zwei oder mehr gesondert versteuerte
      lohnsteuerpflichtige Einkünfte (VwGH Ro 2022/15/0024: es zählt die gesonderte Versteuerung). -/
  gleichzeitigGesondert : Bool := false
  /-- Z 3: Einkünfte im Sinn des § 3 Abs 1 Z 32 (Zulagen und Zuschläge ohne Lohnausweis u. a.). -/
  z3 : Bool := false
  /-- Z 4: Voraussetzungen für Zuschüsse nach § 3 Abs 1 Z 38 lagen nicht vor. -/
  z4 : Bool := false
  /-- Z 5: Voraussetzungen nach § 3 Abs 1 Z 42 lagen nicht vor. -/
  z5 : Bool := false
  /-- Z 6: Kapitalerträge ohne Kapitalertragsteuerabzug. -/
  z6 : Bool := false
  /-- Z 7: private Grundstücksveräußerung ohne Immobilienertragsteuer. -/
  z7 : Bool := false
  /-- Z 8: Freibetragsbescheid (§ 63) oder Freibetrag (§ 103 Abs 1a) wurde berücksichtigt. -/
  z8 : Bool := false
  /-- Z 9: Start-up-Mitarbeiterbeteiligung ohne ausreichenden Steuerabzug. -/
  z9 : Bool := false
  /-- Z 10: Bezüge nach § 69 Abs 2, 3, 5 bis 9 (etwa Krankengeld, Arbeitslosengeld, Pensionsvorschüsse). -/
  z10 : Bool := false
  /-- Z 11: Arbeitnehmer wird nach § 83 Abs 2 Z 2 und Abs 3 unmittelbar in Anspruch genommen. -/
  z11 : Bool := false
  /-- Z 12: Pendlerpauschale, Familienbonus Plus, AVAB, AEAB, erhöhter VAB usw. wurden berücksichtigt,
      obwohl die Voraussetzungen nicht vorlagen. -/
  z12 : Bool := false
  deriving DecidableEq, Repr

/-- § 41 Abs 1 Z 1: andere Einkünfte „deren Gesamtbetrag 730 Euro übersteigt“ (nicht jährlich
    angepasst). -/
def z1 (t : Tatbestaende) : Bool := 73000 < t.andereEinkuenfteCent

/-- § 41 Abs 1: Der Steuerpflichtige ist zu veranlagen, wenn einer der zwölf Tatbestände vorliegt. -/
def pflichtveranlagung (t : Tatbestaende) : Bool :=
  z1 t || t.gleichzeitigGesondert || t.z3 || t.z4 || t.z5 || t.z6 || t.z7 || t.z8 || t.z9 || t.z10 ||
    t.z11 || t.z12

/-- Ohne jeden Tatbestand keine Pflichtveranlagung. -/
theorem leer_keine_pflicht : pflichtveranlagung {} = false := by decide

/-- Genau 730 Euro andere Einkünfte führen noch nicht zur Pflichtveranlagung, 730,01 Euro schon. -/
theorem z1_grenze :
    pflichtveranlagung { andereEinkuenfteCent := 73000 } = false ∧
    pflichtveranlagung { andereEinkuenfteCent := 73001 } = true := by
  decide

/-- Jeder einzelne Tatbestand genügt (Nicht-Leerheit der Verzweigungen). -/
theorem jeder_tatbestand_genuegt :
    pflichtveranlagung { gleichzeitigGesondert := true } = true ∧
    pflichtveranlagung { z3 := true } = true ∧ pflichtveranlagung { z4 := true } = true ∧
    pflichtveranlagung { z5 := true } = true ∧ pflichtveranlagung { z6 := true } = true ∧
    pflichtveranlagung { z7 := true } = true ∧ pflichtveranlagung { z8 := true } = true ∧
    pflichtveranlagung { z9 := true } = true ∧ pflichtveranlagung { z10 := true } = true ∧
    pflichtveranlagung { z11 := true } = true ∧ pflichtveranlagung { z12 := true } = true := by
  decide

/-- Ein weiterer Tatbestand (hier Z 12) führt in jedem Fall zur Pflichtveranlagung, was immer sonst
    vorliegt. -/
theorem z12_genuegt_immer (t : Tatbestaende) :
    pflichtveranlagung { t with z12 := true } = true := by
  simp [pflichtveranlagung]

/-! ## Antragsveranlagung und ihre Frist (§ 41 Abs 2) -/

/-- Die Art der Veranlagung. -/
inductive Art where
  /-- Pflichtveranlagung nach Abs 1. -/
  | pflicht
  /-- Antragsveranlagung nach Abs 2: Antrag rechtzeitig gestellt. -/
  | antrag
  /-- Antrag nach Ablauf der Fünf-Jahres-Frist gestellt: keine Antragsveranlagung. -/
  | verfristet
  /-- Keine Pflicht und (noch) kein Antrag: ohne Antrag keine Veranlagung (außer antragslos, Abs 2a). -/
  | keineOhneAntrag
  deriving DecidableEq, Repr

/-- § 41 Abs 2: Der Antrag wird „innerhalb von fünf Jahren ab dem Ende des Veranlagungszeitraums“
    gestellt, wenn das Antragsjahr höchstens fünf Jahre nach dem Veranlagungsjahr liegt (das Ende des
    Veranlagungszeitraums ist der 31. Dezember). -/
def antragRechtzeitig (veranlagungsjahr antragsjahr : Nat) : Bool := antragsjahr ≤ veranlagungsjahr + 5

/-- Wer rechtzeitig war, bleibt für ein früheres Antragsjahr rechtzeitig. -/
theorem frist_monoton {v a b : Nat} (h : a ≤ b) (hb : antragRechtzeitig v b = true) :
    antragRechtzeitig v a = true := by
  unfold antragRechtzeitig at *
  simp only [decide_eq_true_eq] at *
  omega

/-- § 41 Abs 1 und 2: Die Art der Veranlagung. -/
def art (t : Tatbestaende) (antragGestellt : Bool) (veranlagungsjahr antragsjahr : Nat) : Art :=
  if pflichtveranlagung t then .pflicht
  else if antragGestellt then
    (if antragRechtzeitig veranlagungsjahr antragsjahr then .antrag else .verfristet)
  else .keineOhneAntrag

/-- Beispiel für alle vier Ausgänge, Stand Dezember 2026: Veranlagungsjahr 2021 und Antrag im Jahr
    2026: rechtzeitig; Veranlagungsjahr 2020 und Antrag 2026: verfristet; Pflichtveranlagung bleibt
    Pflicht; ohne Antrag nichts. -/
theorem antrag_frist_beispiel :
    art {} true 2021 2026 = .antrag ∧ art {} true 2020 2026 = .verfristet ∧
    art { gleichzeitigGesondert := true } true 2020 2026 = .pflicht ∧
    art {} false 2021 2026 = .keineOhneAntrag := by
  decide

/-! ## Antragslose Veranlagung (§ 41 Abs 2a) -/

/-- Die Angaben zur antragslosen Veranlagung. -/
structure Antragslos where
  /-- Veranlagungsjahr. -/
  veranlagungsjahr : Nat
  /-- Der Stichtag der Prüfung als Kalenderjahr und -monat (1 bis 12). -/
  jahr : Nat
  monat : Nat
  /-- Eine Abgabenerklärung für das Veranlagungsjahr wurde eingereicht. -/
  erklaerungEingereicht : Bool
  /-- Nach der Aktenlage nur lohnsteuerpflichtige Einkünfte (Z 1 erster Strich). -/
  nurLohnsteuerpflichtig : Bool
  /-- Die Steuergutschrift in Cent (Z 1 zweiter Strich, Z 2). -/
  gutschriftCent : Nat
  /-- Nach der Aktenlage ist nicht anzunehmen, dass die Gutschrift höher ist (Z 1 dritter Strich). -/
  nichtHoehereGutschrift : Bool
  /-- Der Abgabepflichtige hat verzichtet (Abs 2a Satz 1). -/
  verzicht : Bool := false
  /-- Z 7: Verdacht auf Scheinunternehmer, Zweifel an Identität oder schwerwiegende Bedenken. -/
  bedenken : Bool := false

/-- § 41 Abs 2a Z 1: Nach Ende Juni des Folgejahres (also ab Juli) ohne Erklärung, mit
    Voraussetzungen und einer Gutschrift von mindestens fünf Euro. -/
def z1Antragslos (a : Antragslos) : Bool :=
  !a.erklaerungEingereicht &&
    (a.jahr > a.veranlagungsjahr + 1 || (a.jahr == a.veranlagungsjahr + 1 && 6 < a.monat)) &&
    a.nurLohnsteuerpflichtig && 500 ≤ a.gutschriftCent && a.nichtHoehereGutschrift

/-- § 41 Abs 2a Z 2: Nach Ablauf des zweitfolgenden Kalenderjahres ohne Erklärung: jedenfalls, wenn
    sich nach der Aktenlage eine Steuergutschrift ergibt (auch unter fünf Euro). -/
def z2Antragslos (a : Antragslos) : Bool :=
  !a.erklaerungEingereicht && a.jahr > a.veranlagungsjahr + 2 && 0 < a.gutschriftCent

/-- Die Finanzverwaltung veranlagt von Amts wegen, wenn niemand verzichtet hat, keine Bedenken
    bestehen (Z 7) und Z 1 oder Z 2 vorliegt. -/
def antragsloseVeranlagung (a : Antragslos) : Bool :=
  !a.verzicht && !a.bedenken && (z1Antragslos a || z2Antragslos a)

/-- Beispiele: Veranlagungsjahr 2024, im Juli 2025 ohne Erklärung, Gutschrift 300 Euro: ja; im Juni
    2025: nein (noch nicht nach Juni); Gutschrift 4,99 Euro im Juli 2025: nein (unter fünf Euro). -/
theorem antragslos_z1_mindestgutschrift :
    let a : Antragslos := { veranlagungsjahr := 2024, jahr := 2025, monat := 7, erklaerungEingereicht := false,
                            nurLohnsteuerpflichtig := true, gutschriftCent := 30000,
                            nichtHoehereGutschrift := true }
    antragsloseVeranlagung a = true ∧ antragsloseVeranlagung { a with monat := 6 } = false ∧
    antragsloseVeranlagung { a with gutschriftCent := 499 } = false ∧
    antragsloseVeranlagung { a with verzicht := true } = false ∧
    antragsloseVeranlagung { a with bedenken := true } = false ∧
    antragsloseVeranlagung { a with erklaerungEingereicht := true } = false := by
  decide

/-- Im dritten Jahr nach dem Veranlagungsjahr (Ablauf des zweitfolgenden Jahres) zählt auch eine
    Gutschrift von 4,99 Euro, auch bei gemischten Einkünften. -/
theorem antragslos_z2_ohne_mindestgutschrift :
    let a : Antragslos := { veranlagungsjahr := 2022, jahr := 2025, monat := 1, erklaerungEingereicht := false,
                            nurLohnsteuerpflichtig := false, gutschriftCent := 499,
                            nichtHoehereGutschrift := false }
    antragsloseVeranlagung a = true ∧ antragsloseVeranlagung { a with jahr := 2024 } = false := by
  decide

/-! ## Steuererklärungspflicht (§ 42 Abs 1) -/

/-- Die Grenzen des § 42 Abs 1 Z 3 für ein Kalenderjahr (in ganzen Euro). -/
structure Grenzen where
  jahr : Nat
  /-- Einkommen ohne lohnsteuerpflichtige Einkünfte: „13 539 Euro“. -/
  ohneLohn : Nat
  /-- Zu veranlagendes Einkommen bei Voraussetzungen des § 41 Abs 1 Z 1, 2, 4, 5, 9 oder 12:
      „14 769 Euro“. -/
  mitLohn : Nat

/-- Werte 2026 laut Gesetzestext. -/
def grenzen2026 : Grenzen := { jahr := 2026, ohneLohn := 13539, mitLohn := 14769 }

/-- Werte 2027 laut Inflationsanpassungsverordnung 2027, § 3 (13 846 und 15 104 Euro). -/
def grenzen2027 : Grenzen := { jahr := 2027, ohneLohn := 13846, mitLohn := 15104 }

/-- Die erste Grenze ist die steuerfreie Grenze des Tarifs (13 539 beziehungsweise 13 846 Euro). -/
theorem grenze_ohne_lohn_ist_tarifgrenze :
    grenzen2026.ohneLohn = Tarif.tarif2026.g1 ∧ grenzen2027.ohneLohn = Tarif.tarif2027.g1 := by
  decide

/-- Die zweite Grenze 2027 folgt aus der Rechenvorschrift der Verordnung (`Tarif.anheben2027`). -/
theorem grenze_mit_lohn_2027_nach_verordnung :
    grenzen2027.mitLohn = Tarif.anheben2027 grenzen2026.mitLohn := by
  decide

/-- Die Angaben zur Erklärungspflicht. -/
structure Erklaerung where
  /-- Z 1: Aufforderung durch das Finanzamt. -/
  aufgefordert : Bool := false
  /-- Z 2: Einkünfte aus Land- und Forstwirtschaft, Gewerbebetrieb oder selbständiger Arbeit mit
      Betriebsvermögensvergleich. -/
  bilanzierend : Bool := false
  /-- Das Einkommen enthält lohnsteuerpflichtige Einkünfte. -/
  hatLohnsteuerpflichtige : Bool := false
  /-- Eine der Voraussetzungen des § 41 Abs 1 Z 1, 2, 4, 5, 9 oder 12 liegt vor. -/
  z41Voraussetzung : Bool := false
  /-- Das (zu veranlagende) Einkommen in Cent. -/
  einkommenCent : Nat := 0
  /-- Z 4: Kapitalerträge ohne Kapitalertragsteuerabzug (ohne den Ausnahmefall der Regelbesteuerung). -/
  kapitalOhneKESt : Bool := false
  /-- Z 5: Grundstücksveräußerung ohne Immobilienertragsteuer. -/
  grundstueckOhneImmoESt : Bool := false

/-- § 42 Abs 1 Z 3: Die Erklärungspflicht wegen der Höhe des Einkommens: ohne lohnsteuerpflichtige
    Einkünfte über der ersten Grenze; mit lohnsteuerpflichtigen Einkünften und einer der genannten
    Voraussetzungen des § 41 über der zweiten. -/
def z3Einkommen (g : Grenzen) (e : Erklaerung) : Bool :=
  (!e.hatLohnsteuerpflichtige && 100 * g.ohneLohn < e.einkommenCent) ||
  (e.hatLohnsteuerpflichtige && e.z41Voraussetzung && 100 * g.mitLohn < e.einkommenCent)

/-- § 42 Abs 1: Der unbeschränkt Steuerpflichtige hat eine Steuererklärung abzugeben (Z 1 bis 5). -/
def erklaerungspflicht (g : Grenzen) (e : Erklaerung) : Bool :=
  e.aufgefordert || e.bilanzierend || z3Einkommen g e || e.kapitalOhneKESt || e.grundstueckOhneImmoESt

/-- Pflichtveranlagung ohne Erklärungspflicht: zwei Arbeitgeber gleichzeitig (Z 2), Einkommen
    14 000 Euro: veranlagt, aber (ohne Aufforderung) nicht erklärungspflichtig; ab 14 769,01 Euro
    erklärungspflichtig; ohne Lohn erst ab 13 539,01 Euro. -/
theorem pflicht_ohne_erklaerungspflicht :
    pflichtveranlagung { gleichzeitigGesondert := true } = true ∧
    erklaerungspflicht grenzen2026 { hatLohnsteuerpflichtige := true, z41Voraussetzung := true,
                                     einkommenCent := 1400000 } = false ∧
    erklaerungspflicht grenzen2026 { hatLohnsteuerpflichtige := true, z41Voraussetzung := true,
                                     einkommenCent := 1476900 } = false ∧
    erklaerungspflicht grenzen2026 { hatLohnsteuerpflichtige := true, z41Voraussetzung := true,
                                     einkommenCent := 1476901 } = true ∧
    erklaerungspflicht grenzen2026 { einkommenCent := 1353900 } = false ∧
    erklaerungspflicht grenzen2026 { einkommenCent := 1353901 } = true ∧
    erklaerungspflicht grenzen2026 { hatLohnsteuerpflichtige := true, z41Voraussetzung := true,
                                     einkommenCent := 1400000, aufgefordert := true } = true := by
  decide

/-- Wer nur lohnsteuerpflichtige Einkünfte hat und keine der Voraussetzungen des § 41 Abs 1, ist nie
    wegen des Einkommens erklärungspflichtig (die Grenze der Z 3 gilt dann nicht). -/
theorem nur_lohn_keine_einkommensgrenze (g : Grenzen) (e : Erklaerung)
    (h1 : e.hatLohnsteuerpflichtige = true) (h2 : e.z41Voraussetzung = false) :
    z3Einkommen g e = false := by
  unfold z3Einkommen
  simp [h1, h2]

/-! ## Neuberechnung der Steuer auf Sechstel-Bezüge (§ 41 Abs 4) -/

/-- Ergebnis der Neuberechnung nach § 41 Abs 4 Satz 1 bis 4. -/
inductive Sechstelsteuer where
  /-- Die sonstigen Bezüge übersteigen die Freigrenze nicht: keine Neuberechnung. -/
  | keineNeuberechnung
  /-- Neu berechnete Steuer in Cent. -/
  | neuberechnet (steuerCent : Nat)
  /-- Bemessungsgrundlage über 25 000 Euro. Satz 4 nennt als Bereich ein „Jahressechstel“ bis 25 000 Euro;
      das Modell prüft stattdessen die Bemessungsgrundlage (sie liegt nie über dem Jahressechstel, und
      bis 25 000 Euro gilt in beiden Fällen der Satz von 6 %). Darüber hilft der Wortlaut von Satz 4
      nicht weiter, das Modell weiß es nicht (`Lohnsteuer.rechne` nimmt dort die feste Steuer nach § 67
      Abs 1, auf die Satz 1 verweist). -/
  | ausserhalbModell
  deriving DecidableEq, Repr

/-- § 41 Abs 4 Satz 4: Die Steuer in Cent: 6 % der 620 Euro übersteigenden Bemessungsgrundlage,
    höchstens 30 % des Teils über der Grenze (2 490 Euro 2026, 2 547 Euro 2027), abgerundet. -/
def neuSteuerCent (w : Werte) (bemessungCent : Nat) : Nat :=
  min (600 * Tarif.teil bemessungCent 62000 2500000)
      (3000 * (bemessungCent - 100 * w.grenze30Euro)) / 10000

/-- § 41 Abs 4: Neuberechnung, wenn die sonstigen Bezüge die Freigrenze (2 615 Euro) übersteigen,
    sonst keine; für Bemessungsgrundlagen über 25 000 Euro `ausserhalbModell`. -/
def neuberechnung (w : Werte) (sonstigeCent bemessungCent : Nat) : Sechstelsteuer :=
  if sonstigeCent ≤ 100 * w.freigrenzeEuro then .keineNeuberechnung
  else if 2500000 < bemessungCent then .ausserhalbModell
  else .neuberechnet (neuSteuerCent w bemessungCent)

set_option maxRecDepth 100000 in
/-- Die neu berechnete Steuer ist nie höher als die feste Steuer nach § 67 Abs 1 auf dieselbe
    Bemessungsgrundlage (für Bemessungsgrundlagen bis 25 000 Euro). -/
theorem neuberechnung_hoechstens_fest (w : Werte) {x : Nat} (hx : x ≤ 2500000) :
    neuSteuerCent w x ≤ Sonderzahlungen.festSteuerCent x := by
  have h2 : Tarif.teil x 2500000 5000000 = 0 := Tarif.teil_null _ hx
  have h3 : Tarif.teil x 5000000 8333300 = 0 := Tarif.teil_null _ (by omega)
  unfold neuSteuerCent Sonderzahlungen.festSteuerCent Sonderzahlungen.festSteuerGenau
  simp only [Sonderzahlungen.stufe1, Sonderzahlungen.stufe2, Sonderzahlungen.stufe3,
    Sonderzahlungen.stufe4]
  apply Nat.div_le_div_right
  rw [h2, h3]
  have := Nat.min_le_left (600 * Tarif.teil x 62000 2500000) (3000 * (x - 100 * w.grenze30Euro))
  omega

/-- Es gibt nur dann eine Neuberechnung, wenn die sonstigen Bezüge die Freigrenze übersteigen. -/
theorem neuberechnung_nur_ueber_freigrenze (w : Werte) (s b : Nat) (h : s ≤ 100 * w.freigrenzeEuro) :
    neuberechnung w s b = .keineNeuberechnung := by
  unfold neuberechnung
  simp [h]

/-- Rechenbeispiele für alle drei Ausgänge: sonstige Bezüge 2 700 Euro, nach Abzug der SV-Beiträge
    Bemessungsgrundlage 2 600 Euro: 6 % von 1 980 Euro wären 118,80 Euro, aber die Grenze 30 % von
    110 Euro greift: 33 Euro. Bei Bezügen von 3 300 Euro und Bemessungsgrundlage 3 000 Euro: 6 % von
    2 380 Euro, 142,80 Euro, wie die feste Steuer. Sonstige Bezüge von genau 2 615 Euro: keine
    Neuberechnung. Bemessungsgrundlage 30 000 Euro: außerhalb des Modells. -/
theorem einschleifung_beispiel :
    neuberechnung Sonderzahlungen.werte2026 270000 260000 = .neuberechnet 3300 ∧
    neuberechnung Sonderzahlungen.werte2026 330000 300000 = .neuberechnet 14280 ∧
    Sonderzahlungen.festSteuerCent 300000 = 14280 ∧
    neuberechnung Sonderzahlungen.werte2026 261500 261500 = .keineNeuberechnung ∧
    neuberechnung Sonderzahlungen.werte2026 3200000 3000000 = .ausserhalbModell := by
  decide

/-- Dieselbe Bemessungsgrundlage 2027: die Freigrenze ist 2 675 Euro (Bezüge von 2 650 Euro sind 2027
    keine Neuberechnung wert, 2026 schon). -/
theorem freigrenze_2026_2027 :
    neuberechnung Sonderzahlungen.werte2026 265000 250000 ≠ .keineNeuberechnung ∧
    neuberechnung Sonderzahlungen.werte2027 265000 250000 = .keineNeuberechnung := by
  decide

end AustrianLawLean.EStG.Veranlagung
