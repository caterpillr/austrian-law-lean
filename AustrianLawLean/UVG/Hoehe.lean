import AustrianLawLean.UVG.Voraussetzungen
import AustrianLawLean.ABGB.Unterhalt

/-!
# Unterhaltsvorschuss: Höhe, Dauer und Rückzahlung (§§ 5 bis 8, 18, 22, 24, 26 bis 29 UVG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Unterhaltsvorschußgesetz 1985 (UVG):
§ 5 (`NOR40047135`), § 6 (`NOR40108913`), § 7 (`NOR40108914`), § 8 (`NOR40108915`), § 18
(`NOR40108921`), § 22 (`NOR40108924`), § 24 (`NOR40177070`), § 26 (`NOR40108926`), § 27
(`NOR40108927`), § 28 (`NOR40108928`), § 29 (`NOR40013434`). Allgemeines Sozialversicherungsgesetz
(ASVG) § 293 (`NOR40270820`).

Zitate:
* **§ 5 Abs 1 UVG:** „Die Vorschüsse sind, sofern im folgenden nicht anderes bestimmt ist, jeweils in
  der beantragten Höhe bis zu dem im Exekutionstitel festgesetzten Unterhaltsbeitrag zu gewähren.“
* **§ 5 Abs 4 UVG:** „Im Fall des § 4 Z 4 sind die Vorschüsse höchstens in der im Antrag auf
  Unterhaltsfestsetzung begehrten oder in der im Unterhaltsvergleich vereinbarten Höhe zu gewähren.“
* **§ 6 Abs 1 UVG:** „Die Vorschüsse dürfen monatlich den Richtsatz für pensionsberechtigte Halbwaisen
  nach § 293 Abs. 1 Buchstabe c bb erster Fall ASVG, vervielfacht mit dem jeweiligen Anpassungsfaktor
  (§ 108f ASVG), nicht übersteigen.“
* **§ 6 Abs 2 UVG:** „In den Fällen des § 4 Z 2, 3 und 4 sind, vorbehaltlich der § 5 Abs. 4 und § 7,
  einem Kind monatlich 1. bis zum Ende des vor Vollendung des 6. Lebensjahrs liegenden Monats
  fünfunddreißig Prozent, 2. ab diesem Zeitpunkt bis zum Ende des vor Vollendung des 14. Lebensjahrs
  liegenden Monats die Hälfte und 3. ab diesem Zeitpunkt fünfundsechzig Prozent des im Abs. 1
  festgesetzten Höchstbetrags, jeweils aufgerundet auf volle Eurobeträge, zu gewähren.“
* **§ 7 Abs 1 UVG:** „Das Gericht hat die Vorschüsse ganz oder teilweise zu versagen, soweit 1. in den
  Fällen der §§ 3 und 4 Z 1 sich aus der Aktenlage ergibt, dass die im Exekutionstitel festgesetzte
  Unterhaltspflicht nicht (mehr) besteht oder, der gesetzlichen Unterhaltspflicht nicht entsprechend, zu
  hoch festgesetzt ist; 2. in den Fällen des § 4 Z 2 bis 4 das Kind eigene Einkünfte hat oder unter
  Berücksichtigung seiner Lebensverhältnisse selbsterhaltungsfähig ist.“
* **§ 8 Satz 1 UVG:** „Die Vorschüsse sind vom Beginn des Monats, in dem das Kind dies beantragt, für die
  Dauer des voraussichtlichen Vorliegens der Voraussetzungen, jedoch jeweils längstens für f ünf Jahre
  zu gewähren.“
* **§ 18 UVG:** „(1) Das Gericht hat die Vorschüsse für längstens jeweils fünf weitere Jahre zu
  gewähren, wenn 1. dies das Kind spätestens innerhalb von drei Monaten nach Ablauf des Monats, für den
  der letzte Vorschuß gezahlt wird, beantragt und 2. keine Bedenken dagegen bestehen, daß die
  Voraussetzungen der Gewährung der Vorschüsse, ausgenommen die des § 3 Z 2, weiter gegeben sind. (2) Die
  Weitergewährung der Vorschüsse ist zu versagen, wenn es wahrscheinlich ist, daß die laufenden
  Unterhaltsbeiträge künftig im Weg freiwilliger Zahlungen oder der Exekution vom Unterhaltsschuldner
  voll eingehen werden.“
* **§ 22 Abs 1 und 4 UVG:** „Für Vorschüsse, die aufgrund eines im Rechtsmittelverfahren geänderten oder
  aufgehobenen Beschlusses oder entgegen einer Herabsetzung oder Einstellung der Vorschüsse zu Unrecht
  gezahlt und nicht nach § 19 Abs. 1 letzter Halbsatz einbehalten worden sind, haften der gesetzliche
  Vertreter des Kindes und diejenige Person, in deren Pflege und Erziehung sich das Kind befindet, der
  Zahlungsempfänger sowie der Unterhaltsschuldner zur ungeteilten Hand, jedoch nur derjenige, der die
  Gewährung der Vorschüsse durch unrichtige Angaben in der Erklärung (§ 11 Abs. 2) oder durch Verletzung
  der Mitteilungspflicht (§ 21) vorsätzlich oder grob fahrlässig veranlasst oder die Vorschüsse
  vorsätzlich oder grob fahrlässig für den Unterhalt des Kindes verbraucht hat. […] (4) Die Ersatzpflicht
  erlischt drei Jahre nach Auszahlung der Vorschüsse.“
* **§ 24 Satz 1 UVG:** „Für Entscheidungen über die Gewährung oder Weitergewährung von Vorschüssen hat der
  Unterhaltsschuldner eine Pauschalgebühr in Höhe des gewährten (weitergewährten) monatlichen
  Vorschussbetrags, für das Verfahren über die Erhöhung der Vorschüsse eine Pauschalgebühr in Höhe des
  rechtskräftig gewährten monatlichen Erhöhungsbetrags zu entrichten, […]“
* **§ 26 Abs 1 UVG:** „Vorschüsse nach den §§ 3 und 4 Z 1 und 4 hat das Kind insoweit zurückzuzahlen, als
  diese Beträge vom Unterhaltsschuldner hereingebracht werden.“
* **§ 27 Abs 1 UVG:** „Aus den hereingebrachten Unterhaltsbeiträgen hat der Jugendwohlfahrtsträger
  zunächst die Forderung des Kindes auf laufende Unterhaltsbeiträge, soweit auf sie keine Vorschüsse
  gewährt werden, dann die Forderung des Bundes auf Rückzahlung der Vorschüsse und schließlich die
  Forderung des Kindes auf rückständige Unterhaltsbeiträge zu befriedigen.“
* **§ 28 Abs 1 UVG:** „Vorschüsse nach § 4 Z 2 hat der Unterhaltsschuldner unmittelbar dem Bund zu Handen
  des Präsidenten des Oberlandesgerichts zurückzuzahlen, soweit er nicht nachweist, daß er nach seinen
  Lebensverhältnissen außerstande gewesen ist, dem Kind Unterhaltsbeiträge bis zur Höhe der jeweils
  gewährten Vorschüsse zu leisten.“
* **§ 29 Abs 1 UVG:** „Vorschüsse nach § 4 Z 3 hat der Unterhaltsschuldner unmittelbar dem Bund zu Handen
  des Präsidenten des Oberlandesgerichts zurückzuzahlen, soweit dies nach den Einkommens- und
  Vermögensverhältnissen des Unterhaltsschuldners unter Berücksichtigung seiner Sorgepflichten und unter
  Beachtung der Zwecke des Strafvollzugs (§ 20 Abs. 1 StVG) aus Gründen der Billigkeit geboten scheint
  und seine wirtschaftliche Fähigkeit zur Schadensgutmachung nicht beeinträchtigt.“
* **Höchstbetrag, ASVG § 293 Abs 1 lit c** (mit Anmerkung 5): „c) für Pensionsberechtigte auf
  Waisenpension: aa) bis zur Vollendung des 24. Lebensjahres 408,36 € (Anm. 3) , falls beide Elternteile
  verstorben sind 613,16 € (Anm. 4) , bb) nach Vollendung des 24. Lebensjahres 725,67 € (Anm. 5) , falls
  beide Elternteile verstorben sind 1 110,26 € (Anm. 2)“; „Anm. 5: für 2024: 796,06 € für 2025: 832,68 €
  für 2026: 855,16 €“. „Buchstabe c bb erster Fall“ in § 6 Abs 1 UVG ist damit der Richtsatz für Halbwaisen
  nach Vollendung des 24. Lebensjahres („erster Fall“ vor „falls beide Elternteile verstorben sind“); der
  BMJ-Erlass vom 25. November 2025 (Erlass, bindet die Gerichte nicht) nennt als monatlichen Höchstbetrag
  nach § 6 Abs 1 UVG ab 1. Jänner 2026 „EUR 855,16“ und als feste Beträge nach § 6 Abs 2 Z 1 bis 3 UVG
  „EUR 300,“, „EUR 428,“ und „EUR 556.“. Nach § 293 Abs 2 ASVG treten ab 1. Jänner jeden
  Jahres die mit dem Anpassungsfaktor vervielfachten Beträge an die Stelle der Richtsätze; die
  Anmerkung nennt diese Beträge (Kundmachungen BGBl. II Nr. 407/2023, 417/2024, 263/2025).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "UVG §7"` (Justiz, mit Text), dazu die bei §§ 3 und 4 gefundenen Rechtssätze
(siehe `UVG/Voraussetzungen.lean`). Im Wortlaut:
* **RS0042675** (ECLI:AT:OGH0002:1991:RS0042675): „Die Prüfung ob die im Titel festgesetzte
  Unterhaltspflicht noch besteht oder, der gesetzlichen Unterhaltspflicht nicht entsprechend, zu hoch
  festgesetzt ist, hat nach den Umständen des Einzelfalles vom materiellen Unterhaltsanspruch des Kindes
  gegen den Unterhaltspflichtigen auszugehen.“ Im Modell ist der „gesetzliche“ Betrag ein Parameter
  (`gesetzlich`).
* **RS0076314** (ECLI:AT:OGH0002:1992:RS0076314): Hat das Kind eigene Einkünfte, ist nach § 7 Abs 1 Z 1 zu
  prüfen, ob der Titel herabzusetzen wäre, und die Vorschüsse sind „teilweise zu versagen bzw gemäß § 19
  Abs 1 UVG entsprechend herabzusetzen“; „Gänzlich zu versagen“ nur bei Selbsterhaltungsfähigkeit.
* **RS0076023** (ECLI:AT:OGH0002:1992:RS0076023): Das Gesetz biete „keine Handhabe, die zu bevorschussende
  Unterhaltsschuld bei Eigeneinkommen des Unterhaltsberechtigten bloß für Zwecke der Anwendung des UVG
  anders zu berechnen“.
* **RS0142721** (ECLI:AT:OGH0002:2025:RS0142721): Ziel des UVG sei es, „den Unterhalt von Kindern im
  ausreichenden Maß zu sichern“ (Bedarfsdeckung, „Regelbedarf“).

## Befunde

* **Staffel nach Alter (`staffel_monoton_im_alter`, `beispiel_staffel`):** Die Vorschüsse nach § 4 Z 2
  bis 4 sinken mit dem Alter nie (sie steigen stufenweise): 35 Prozent, 50 Prozent und 65 Prozent des
  Höchstbetrags, jeweils auf volle Euro aufgerundet. Beim Höchstbetrag 2026 von 855,16 Euro sind das 300, 428 und 556 Euro
  (BGBl. II Nr. 263/2025, Anmerkung 5 zu § 293 ASVG; übereinstimmend der BMJ-Erlass vom 25. November 2025).
  Auch der Höchstbetrag des Jahres 2025 (832,68 Euro) und 2024 (796,06 Euro) stehen in dieser Anmerkung.
* **Nie über dem Höchstbetrag (`vorschuss_le_hoechstbetrag`):** Bei einem Höchstbetrag von mindestens
  3 Euro (jeder echte Betrag) übersteigt kein Vorschuss, gleich nach welchem Grund, den Höchstbetrag;
  der Titelvorschuss ist außerdem nie höher als der Titel und nie höher als der gesetzliche Unterhalt
  (`titelvorschuss_hoechstens_titel`, `titelvorschuss_hoechstens_gesetzlich`).
* **Titel über dem Höchstbetrag (`titel_ueber_hoechstbetrag`):** Ein Titel von 900 Euro ergibt 2026 nur
  855,16 Euro Vorschuss; die Differenz bleibt Unterhaltsforderung gegen den Schuldner.
* **Eigene Einkünfte (`eigene_einkuenfte_senken_sondervorschuss`):** Bei den Gründen § 4 Z 2 bis 4
  steigt der Vorschuss mit steigenden eigenen Einkünften des Kindes nie; bei
  Selbsterhaltungsfähigkeit ist er null (§ 7 Abs 1 Z 2, Anschluss an `ABGB.Unterhalt`).
* **Wer zahlt zurück (`rueckzahler`, `verteile27_vorrang_laufender`):** Beim Titelvorschuss zahlt das Kind
  nur, soweit der Schuldner zahlt; bei § 4 Z 2 und Z 3 zahlt der Schuldner unmittelbar an den Bund.
  Hereingebrachte Beträge gehen zuerst an den laufenden Unterhalt ohne Vorschuss, dann an den Bund, dann
  an Rückstände (`verteile27_vorrang_bund_vor_rueckstand`).

**Annahmen:** (1) Der Höchstbetrag ist Parameter; 2026 gilt der in Anmerkung 5 zu § 293 ASVG genannte Betrag
(855,16 Euro, Richtsatz „bb) nach Vollendung des 24. Lebensjahres“, mit Anpassungsfaktor; nicht der höhere
Betrag für den Fall, dass beide Elternteile verstorben sind). Das entspricht dem Verweis „Buchstabe c bb
erster Fall“ in § 6 Abs 1 UVG und dem BMJ-Erlass vom 25. November 2025 (Issue 33; früher war hier irrig
der Betrag nach lit c aa mit 481,23 Euro eingesetzt). (2) „Alter“ ist die Zahl der Kalendermonate seit dem Geburtsmonat
(Geburtsmonat = 0); im Monat der Vollendung des sechsten Lebensjahrs (Monat 72) gilt die zweite Stufe,
weil der Monat davor der letzte der ersten Stufe ist. (3) Das Alter 18 beendet den Anspruch
(§ 2 Abs 1 und § 20 Abs 1 Z 4 lit a mit Abs 2: Ablauf des Monats der Volljährigkeit); das ist eine
**Anwendung** der drei Bestimmungen, im Gesetz steht „längstens für fünf Jahre“ und die Einstellung nach
Wegfall. (4) Eigene Einkünfte werden nach § 231 Abs 3 ABGB (Modul `ABGB.Unterhalt`) angerechnet; der
Geldanteil ist Parameter, 1000 Promille ist volle Anrechnung. Wie das Gericht die teilweise Versagung
im Einzelnen bemisst, ist nicht entschieden.

## Nicht modelliert

* Der Höchstsatzcharakter der Staffel (OGH RS0076263: die Quoten des § 6 Abs 2 sind Höchstsätze, in den
  Fällen des § 4 Z 2 letzter Halbsatz keine absoluten Beträge): Das Modell gibt die Staffel als Betrag aus.
  Bei § 4 Z 2 mit altem Titel (Erhöhung) und bei § 4 Z 3 mit Titel ignoriert `sondervorschuss` den
  Titelbetrag (Wahl des Kindes nach RS0076036).
* Fremdwährung (§ 5 Abs 2), Bruchteil der Bezüge als Titel (§ 5 Abs 3), Herabsetzung und Erhöhung nach § 19
  (Beginn mit dem Monatsersten), Zuständigkeit, Verfahren und Zustellung (§§ 9 bis 17).
* § 22 Abs 2 und 3 (hilfsweise Haftung des Kindes, Gefährdung des laufenden Unterhalts), § 23, §§ 31 bis
  33 (Eintreibung durch den Bund, Zahlungserleichterungen, Verzicht), § 24 weiter als Satz 1 (Rechtsmittel
  und Gebühren in zweiter und dritter Instanz).
* Wer „Jugendwohlfahrtsträger“ ist (heute Kinder- und Jugendhilfeträger), und die Vertretung des Kindes
  nach § 9.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.UVG.Hoehe

open AustrianLawLean.UVG.Voraussetzungen

/-- Höchstbetrag 2026 in Cent: Richtsatz für Halbwaisen nach Vollendung des 24. Lebensjahres mit Anpassungsfaktor, Anmerkung 5 zu
    § 293 ASVG, BGBl. II Nr. 263/2025: 855,16 Euro (§ 6 Abs 1 UVG). Wird jedes Jahr angepasst
    (Parameter). -/
def hoechstbetrag2026 : Nat := 85516

/-- Höchstbetrag 2025 (BGBl. II Nr. 417/2024): 832,68 Euro. -/
def hoechstbetrag2025 : Nat := 83268

/-- Höchstbetrag 2024 (BGBl. II Nr. 407/2023): 796,06 Euro. -/
def hoechstbetrag2024 : Nat := 79606

/-- Stufe nach § 6 Abs 2 UVG in Prozent des Höchstbetrags. `m` ist das Alter in Kalendermonaten seit
    dem Geburtsmonat: bis Monat 71 (Ende des Monats vor Vollendung des 6. Lebensjahrs) 35, bis Monat 167
    (Ende des Monats vor Vollendung des 14.) 50, danach 65. -/
def staffelProzent (m : Nat) : Nat := if m < 72 then 35 else if m < 168 then 50 else 65

/-- § 6 Abs 2 UVG: Betrag der Stufe in Cent, aufgerundet auf volle Euro. `h` ist der Höchstbetrag in
    Cent: `h * p / 100` Cent, aufgerundet auf Vielfache von 100. -/
def staffelbetrag (h m : Nat) : Nat := (h * staffelProzent m + 9999) / 10000 * 100

/-- Eingaben für die Höhe: alle Beträge in Cent. -/
structure Bemessung where
  /-- Höchstbetrag nach § 6 Abs 1 (Parameter, zum Beispiel `hoechstbetrag2026`). -/
  hoechst : Nat
  /-- Alter des Kindes in Kalendermonaten seit dem Geburtsmonat (§ 6 Abs 2). -/
  alterMonate : Nat
  /-- § 5 Abs 1: beantragte monatliche Höhe. -/
  beantragt : Nat
  /-- § 5 Abs 1: im Exekutionstitel festgesetzter monatlicher Unterhaltsbeitrag. -/
  titelbetrag : Nat
  /-- § 7 Abs 1 Z 1: der der gesetzlichen Unterhaltspflicht entsprechende Betrag (RS0042675:
      materieller Unterhaltsanspruch), nicht über dem Titel. -/
  gesetzlich : Nat
  /-- § 7 Abs 1 Z 2: eigene Einkünfte des Kindes monatlich. -/
  eigene : Nat := 0
  /-- Anrechnungsanteil der eigenen Einkünfte in Promille (1000 = voll); Parameter wie in
      `ABGB.Unterhalt.anspruchNachEigenemEinkommen`. -/
  geldAnteil : Nat := 1000
  /-- § 7 Abs 1 Z 2: selbsterhaltungsfähig. -/
  selbsterhaltungsfaehig : Bool := false
  /-- § 5 Abs 4: im Antrag auf Unterhaltsfestsetzung begehrte oder im Vergleich vereinbarte Höhe
      (für § 4 Z 4). -/
  begehrt : Option Nat := none
  deriving DecidableEq, Repr

/-- § 3 und § 4 Z 1: Titelvorschuss in Cent: beantragt, höchstens der Titel (§ 5 Abs 1), höchstens der
    gesetzliche Unterhalt (§ 7 Abs 1 Z 1, teilweise Versagung) und höchstens der Höchstbetrag
    (§ 6 Abs 1). -/
def titelvorschuss (b : Bemessung) : Nat :=
  min (min b.beantragt (min b.titelbetrag b.gesetzlich)) b.hoechst

/-- § 4 Z 2 bis 4: Vorschuss nach der Staffel des § 6 Abs 2, bei Z 4 höchstens der begehrte oder
    vereinbarte Betrag (§ 5 Abs 4, `begrenzt`), dann nach § 7 Abs 1 Z 2 gemindert um eigene Einkünfte;
    bei Selbsterhaltungsfähigkeit null. -/
def sondervorschuss (b : Bemessung) (begrenzt : Bool) : Nat :=
  let basis := staffelbetrag b.hoechst b.alterMonate
  let bis := if begrenzt then (match b.begehrt with | some x => min basis x | none => basis) else basis
  if b.selbsterhaltungsfaehig then 0
  else ABGB.Unterhalt.anspruchNachEigenemEinkommen bis b.eigene b.geldAnteil

/-- Monatlicher Vorschuss nach dem Grund (§ 3, § 4 Z 1 bis 4 UVG). -/
def vorschuss (g : Grund) (b : Bemessung) : Nat :=
  match g with
  | .titel => titelvorschuss b
  | .aussichtslos => titelvorschuss b
  | .festsetzung => sondervorschuss b false
  | .haft => sondervorschuss b false
  | .abstammung => sondervorschuss b true

/-- § 8 und § 20 Abs 1 Z 4 lit a mit Abs 2 (Anwendung): Zahl der Monate der Gewährung ab dem
    Antragsmonat `m` (Alter in Kalendermonaten seit dem Geburtsmonat): die voraussichtliche Dauer,
    höchstens 60 Monate (fünf Jahre), höchstens bis zum Ablauf des Monats der Volljährigkeit (Monat 216,
    also `217 - m` Monate). -/
def gewaehrungsmonate (m voraussichtlich : Nat) : Nat :=
  min (min voraussichtlich 60) (217 - m)

/-- § 18 UVG: Voraussetzungen der Weitergewährung: Antrag spätestens drei Monate nach Ablauf des
    Monats des letzten Vorschusses, keine Bedenken gegen das Weiterbestehen der Voraussetzungen und
    nicht wahrscheinlich, dass der laufende Unterhalt künftig voll eingeht (Abs 2). -/
def weitergewaehrung (monateNachLetztem : Nat) (bedenken wahrscheinlichVoll : Bool) : Bool :=
  decide (monateNachLetztem ≤ 3) && !bedenken && !wahrscheinlichVoll

/-- § 24 Satz 1 UVG: Pauschalgebühr des Unterhaltsschuldners in Höhe des gewährten monatlichen
    Vorschussbetrags (Cent). -/
def pauschalgebuehr (monatlicherVorschuss : Nat) : Nat := monatlicherVorschuss

/-- Wer den Vorschuss zurückzahlt (§§ 26 bis 29 UVG). -/
inductive Rueckzahler where
  /-- § 26 Abs 1: das Kind, soweit der Schuldner zahlt (Vorschüsse nach § 3, § 4 Z 1 und Z 4). -/
  | kindSoweitHereingebracht
  /-- § 28 Abs 1: der Schuldner unmittelbar dem Bund, außer er weist Unvermögen nach (§ 4 Z 2). -/
  | schuldnerAnBund
  /-- § 29 Abs 1: der Schuldner unmittelbar dem Bund, soweit die Billigkeit es gebietet (§ 4 Z 3). -/
  | schuldnerNachBilligkeit
  deriving DecidableEq, Repr

/-- Wer nach dem Grund zurückzahlt (§ 26 Abs 1, § 28 Abs 1, § 29 Abs 1 UVG). -/
def rueckzahler : Grund → Rueckzahler
  | .titel => .kindSoweitHereingebracht
  | .aussichtslos => .kindSoweitHereingebracht
  | .abstammung => .kindSoweitHereingebracht
  | .festsetzung => .schuldnerAnBund
  | .haft => .schuldnerNachBilligkeit

/-- § 28 Abs 1 (Anwendung): Der Schuldner zahlt so viel zurück, wie er nach seinen Lebensverhältnissen
    hätte leisten können (`leistungsfaehig`, von ihm nachzuweisen; ohne Nachweis die volle
    Vorschusshöhe), höchstens die Vorschüsse. -/
def rueckzahlungZ2 (vorschuss leistungsfaehig : Nat) : Nat := min vorschuss leistungsfaehig

/-- § 26 Abs 1: Das Kind zahlt von den gewährten Vorschüssen so viel zurück, wie vom Schuldner
    hereingebracht wird (höchstens die Vorschüsse). -/
def kindZahltZurueck (hereingebracht vorschuss : Nat) : Nat := min hereingebracht vorschuss

/-- § 22 Abs 1: Wer haftet für zu Unrecht gezahlte Vorschüsse (nur der, der sie durch unrichtige
    Angaben oder Verletzung der Mitteilungspflicht vorsätzlich oder grob fahrlässig veranlasst oder
    vorsätzlich oder grob fahrlässig für den Unterhalt des Kindes verbraucht hat). -/
def haftetFuerUnrecht (veranlasst verbraucht qualifiziertesVerschulden : Bool) : Bool :=
  (veranlasst || verbraucht) && qualifiziertesVerschulden

/-- § 22 Abs 4: Die Ersatzpflicht erlischt drei Jahre nach Auszahlung (im Modell: 36 Monate). -/
def ersatzErloschen (monateSeitAuszahlung : Nat) : Bool := decide (36 ≤ monateSeitAuszahlung)

/-- Verteilung der hereingebrachten Unterhaltsbeiträge nach § 27 Abs 1. -/
structure Verteilung27 where
  /-- Laufender Unterhalt, soweit keine Vorschüsse gewährt werden. -/
  laufend : Nat
  /-- Rückzahlung der Vorschüsse an den Bund. -/
  bund : Nat
  /-- Rückständiger Unterhalt des Kindes. -/
  rueckstand : Nat
  deriving DecidableEq, Repr

/-- § 27 Abs 1: aus dem hereingebrachten Betrag `h` zuerst `lauf`, dann `vor` (Vorschüsse), dann `rueck`
    (Rückstände), jeweils höchstens die Forderung. -/
def verteile27 (h lauf vor rueck : Nat) : Verteilung27 :=
  { laufend := min h lauf
    bund := min (h - min h lauf) vor
    rueckstand := min (h - min h lauf - min (h - min h lauf) vor) rueck }

/-- Die Staffel wächst mit dem Alter nie (§ 6 Abs 2): Ein älteres Kind bekommt nie weniger. -/
theorem staffel_monoton_im_alter (h m1 m2 : Nat) (hm : m1 ≤ m2) :
    staffelbetrag h m1 ≤ staffelbetrag h m2 := by
  unfold staffelbetrag staffelProzent
  by_cases a1 : m1 < 72 <;> by_cases a2 : m1 < 168 <;> by_cases b1 : m2 < 72 <;> by_cases b2 : m2 < 168 <;>
    simp only [a1, a2, b1, b2, ite_true, ite_false] <;> omega

/-- Der Betrag der Staffel überschreitet den Höchstbetrag nicht, wenn dieser mindestens 3 Euro beträgt
    (darunter könnte das Aufrunden auf volle Euro ihn überschreiten). -/
theorem staffelbetrag_le_hoechst (h m : Nat) (hh : 300 ≤ h) : staffelbetrag h m ≤ h := by
  unfold staffelbetrag staffelProzent
  by_cases a1 : m < 72 <;> by_cases a2 : m < 168 <;> simp only [a1, a2, ite_true, ite_false] <;> omega

/-- Der Titelvorschuss ist nie höher als der Titel. -/
theorem titelvorschuss_hoechstens_titel (b : Bemessung) : titelvorschuss b ≤ b.titelbetrag := by
  unfold titelvorschuss; omega

/-- Der Titelvorschuss ist nie höher als der gesetzliche Unterhalt (§ 7 Abs 1 Z 1: soweit der Titel zu
    hoch ist, wird die Vorschussgewährung teilweise versagt). -/
theorem titelvorschuss_hoechstens_gesetzlich (b : Bemessung) : titelvorschuss b ≤ b.gesetzlich := by
  unfold titelvorschuss; omega

/-- Der Titelvorschuss ist nie höher als beantragt (§ 5 Abs 1: „in der beantragten Höhe“). -/
theorem titelvorschuss_hoechstens_beantragt (b : Bemessung) : titelvorschuss b ≤ b.beantragt := by
  unfold titelvorschuss; omega

/-- Der Vorschuss ist bei keinem Grund höher als der Höchstbetrag (§ 6 Abs 1), wenn dieser mindestens
    3 Euro beträgt. -/
theorem vorschuss_le_hoechstbetrag (g : Grund) (b : Bemessung) (hh : 300 ≤ b.hoechst) :
    vorschuss g b ≤ b.hoechst := by
  have hs := staffelbetrag_le_hoechst b.hoechst b.alterMonate hh
  have ht : titelvorschuss b ≤ b.hoechst := by unfold titelvorschuss; omega
  have hk : ∀ bis, bis ≤ b.hoechst → (if b.selbsterhaltungsfaehig then 0
      else ABGB.Unterhalt.anspruchNachEigenemEinkommen bis b.eigene b.geldAnteil) ≤ b.hoechst := by
    intro bis hb
    split
    · omega
    · unfold ABGB.Unterhalt.anspruchNachEigenemEinkommen; omega
  have hsv : ∀ bg, sondervorschuss b bg ≤ b.hoechst := by
    intro bg
    unfold sondervorschuss
    simp only []
    apply hk
    split
    · split <;> omega
    · omega
  cases g <;> first | exact ht | exact hsv _

/-- Befund (§ 7 Abs 1 Z 2): Mehr eigene Einkünfte des Kindes lassen den Vorschuss nach § 4 Z 2 bis 4
    nie steigen. -/
theorem eigene_einkuenfte_senken_sondervorschuss (b : Bemessung) (e : Nat) (begrenzt : Bool)
    (he : b.eigene ≤ e) :
    sondervorschuss { b with eigene := e } begrenzt ≤ sondervorschuss b begrenzt := by
  unfold sondervorschuss
  simp only []
  split
  · omega
  · exact ABGB.Unterhalt.eigene_einkuenfte_mindern _ _ _ _ he

/-- Befund (§ 7 Abs 1 Z 2): Selbsterhaltungsfähige bekommen nach § 4 Z 2 bis 4 nichts. -/
theorem selbsterhaltungsfaehig_nichts (g : Grund) (b : Bemessung) (hg : g ≠ .titel ∧ g ≠ .aussichtslos)
    (h : b.selbsterhaltungsfaehig = true) : vorschuss g b = 0 := by
  obtain ⟨h1, h2⟩ := hg
  cases g <;> simp_all [vorschuss, sondervorschuss]

/-- Befund (§ 27 Abs 1): Reicht der hereingebrachte Betrag nicht für den laufenden Unterhalt ohne
    Vorschuss, bekommen weder der Bund noch die Rückstände etwas. -/
theorem verteile27_vorrang_laufender (h lauf vor rueck : Nat) (hh : h ≤ lauf) :
    (verteile27 h lauf vor rueck).laufend = h ∧ (verteile27 h lauf vor rueck).bund = 0 ∧
      (verteile27 h lauf vor rueck).rueckstand = 0 := by
  unfold verteile27
  simp only []
  refine ⟨?_, ?_, ?_⟩ <;> omega

/-- Befund (§ 27 Abs 1): Rückstände werden erst bedient, wenn der Bund seine Vorschüsse voll
    zurückhat. -/
theorem verteile27_vorrang_bund_vor_rueckstand (h lauf vor rueck : Nat)
    (hr : 0 < (verteile27 h lauf vor rueck).rueckstand) : (verteile27 h lauf vor rueck).bund = vor := by
  unfold verteile27 at *
  simp only [] at *
  omega

/-- Befund: Es wird nie mehr verteilt als hereingebracht wurde. -/
theorem verteile27_summe_le (h lauf vor rueck : Nat) :
    (verteile27 h lauf vor rueck).laufend + (verteile27 h lauf vor rueck).bund +
      (verteile27 h lauf vor rueck).rueckstand ≤ h := by
  unfold verteile27
  simp only []
  omega

/-- Die Stufen 2026 (Beispiel, Nicht-Leerheit der Sätze zur Staffel): 300, 428 und 556 Euro; im Monat
    71 noch die erste, im Monat 72 (Vollendung des 6. Lebensjahrs) die zweite Stufe, im Monat 168
    (14. Lebensjahr) die dritte. Auch der Höchstbetrag selbst steht in einem Beispiel unten. -/
theorem beispiel_staffel :
    staffelbetrag hoechstbetrag2026 0 = 30000 ∧ staffelbetrag hoechstbetrag2026 71 = 30000 ∧
    staffelbetrag hoechstbetrag2026 72 = 42800 ∧ staffelbetrag hoechstbetrag2026 167 = 42800 ∧
    staffelbetrag hoechstbetrag2026 168 = 55600 ∧ staffelbetrag hoechstbetrag2026 215 = 55600 ∧
    staffelbetrag hoechstbetrag2025 100 = 41700 := by
  decide

/-- Titel über dem Höchstbetrag: 900 Euro Titel, 2026 nur 855,16 Euro Vorschuss; bei 400 Euro Titel der
    volle Titel; ist der Titel zu hoch (gesetzlich nur 300 Euro), nur 300 Euro. -/
theorem titel_ueber_hoechstbetrag :
    titelvorschuss { hoechst := hoechstbetrag2026, alterMonate := 63, beantragt := 90000,
                     titelbetrag := 90000, gesetzlich := 90000 } = 85516 ∧
    titelvorschuss { hoechst := hoechstbetrag2026, alterMonate := 63, beantragt := 40000,
                     titelbetrag := 40000, gesetzlich := 40000 } = 40000 ∧
    titelvorschuss { hoechst := hoechstbetrag2026, alterMonate := 63, beantragt := 40000,
                     titelbetrag := 40000, gesetzlich := 30000 } = 30000 := by
  decide

/-- Beispiele für die übrigen Gründe: Haft (35 Prozent, 300 Euro), Abstammung mit begehrtem Betrag unter
    der Staffel (150 Euro), eigene Einkünfte von 100 Euro (voll angerechnet), selbsterhaltungsfähig. -/
theorem beispiel_sondervorschuss :
    let b : Bemessung := { hoechst := hoechstbetrag2026, alterMonate := 63, beantragt := 0,
                           titelbetrag := 0, gesetzlich := 0 }
    vorschuss .haft b = 30000 ∧
    vorschuss .festsetzung { b with alterMonate := 100 } = 42800 ∧
    vorschuss .abstammung { b with begehrt := some 15000 } = 15000 ∧
    vorschuss .abstammung b = 30000 ∧
    vorschuss .haft { b with eigene := 10000 } = 20000 ∧
    vorschuss .haft { b with selbsterhaltungsfaehig := true } = 0 := by
  decide

/-- Beispiele zur Dauer, Weitergewährung, Rückzahlung und Verteilung. -/
theorem beispiel_dauer_rueckzahlung :
    gewaehrungsmonate 63 100 = 60 ∧ gewaehrungsmonate 63 24 = 24 ∧ gewaehrungsmonate 200 100 = 17 ∧
    weitergewaehrung 2 false false = true ∧ weitergewaehrung 4 false false = false ∧
    weitergewaehrung 2 true false = false ∧ weitergewaehrung 2 false true = false ∧
    rueckzahler .titel = .kindSoweitHereingebracht ∧ rueckzahler .festsetzung = .schuldnerAnBund ∧
    rueckzahler .haft = .schuldnerNachBilligkeit ∧
    rueckzahlungZ2 16900 5000 = 5000 ∧ kindZahltZurueck 20000 40000 = 20000 ∧
    haftetFuerUnrecht true false true = true ∧ haftetFuerUnrecht true false false = false ∧
    ersatzErloschen 35 = false ∧ ersatzErloschen 36 = true ∧ pauschalgebuehr 40000 = 40000 ∧
    verteile27 50000 40000 30000 20000 = { laufend := 40000, bund := 10000, rueckstand := 0 } ∧
    verteile27 90000 40000 30000 20000 = { laufend := 40000, bund := 30000, rueckstand := 20000 } := by
  decide

end AustrianLawLean.UVG.Hoehe
