import AustrianLawLean.UVG.Voraussetzungen
import AustrianLawLean.ABGB.Unterhalt
import AustrianLawLean.Grundlagen.MaterielleFrist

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
  erlischt drei Jahre nach Auszahlung der Vorschüsse.“ Bis zum 31. Dezember 2009 stand derselbe Satz in Abs 3
  (`NOR12033666`); § 22 in der geltenden Fassung gilt seit 1. Jänner 2010 (§ 37 Abs 1 UVG, `NOR40279833`)
  und ist nach § 37 Abs 11 „auf Handlungen und Unterlassungen anzuwenden, die nach dem 31. Dezember 2009 vorgenommen
  worden sind“. Am Satz über die drei Jahre ändert das nichts.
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
(siehe `UVG/Voraussetzungen.lean`); am 22. Dezember 2026 in den Entscheidungstexten `'§ 22 Abs 3 UVG'` (12 Treffer, die
Stellen zur Frist gelesen) und `'§ 22 Abs 4 UVG'` (1 Treffer, nichts zur Frist). Im Wortlaut:
* **RS0042675** (ECLI:AT:OGH0002:1991:RS0042675): »Die Prüfung ob die im Titel festgesetzte
  Unterhaltspflicht noch besteht oder, der gesetzlichen Unterhaltspflicht nicht entsprechend, zu hoch
  festgesetzt ist, hat nach den Umständen des Einzelfalles vom materiellen Unterhaltsanspruch des Kindes
  gegen den Unterhaltspflichtigen auszugehen.« Im Modell ist der „gesetzliche“ Betrag ein Parameter
  (`gesetzlich`).
* **RS0076314** (ECLI:AT:OGH0002:1992:RS0076314): Hat das Kind eigene Einkünfte, ist nach § 7 Abs 1 Z 1 zu prüfen, ob der Titel herabzusetzen wäre, und die Vorschüsse sind »teilweise zu versagen bzw gemäß § 19 Abs 1 UVG entsprechend herabzusetzen«; »Gänzlich zu versagen« nur bei Selbsterhaltungsfähigkeit.
* **RS0076023** (ECLI:AT:OGH0002:1992:RS0076023): Das Gesetz biete »keine Handhabe, die zu bevorschussende
  Unterhaltsschuld bei Eigeneinkommen des Unterhaltsberechtigten bloß für Zwecke der Anwendung des UVG
  anders zu berechnen«.
* **RS0142721** (ECLI:AT:OGH0002:2025:RS0142721): Ziel des UVG sei es, »den Unterhalt von Kindern im
  ausreichenden Maß zu sichern« (Bedarfsdeckung, „Regelbedarf“).

* **§ 22 Abs 4 (bis 2009 Abs 3), OGH 3 Ob 584/85, 13. November 1985** (`JJT_19851113_OGH0002_0030OB00584_8500000_000`): Die Frist sei
  »keine Verjährungsfrist sondern eine Präklusivfrist«; aus dem Zweck sei zu schließen, »daß innerhalb der Dreijahresfrist
  des § 22 Abs 3 UVG der Antrag auf Verpflichtung zum Rückersatz dem Ersatzpflichtigen zugekommen sein muß«.
  Der Tag der Entscheidung ist nicht maßgeblich. Welche Regeln über die Verjährung sonst gelten, ist dort nicht entschieden.
* **OGH 2 Ob 577/92, 30. September 1992** (`JJT_19920930_OGH0002_0020OB00577_9200000_000`), ebenso. Der Antrag war bis zum
  1. Oktober 1991 zugestellt; die ab 1. Oktober 1988 ausbezahlten Vorschüsse waren noch zu ersetzen. Wann der Präsident des
  Oberlandesgerichts den Antrag erstmals stellen konnte, ist »ohne Bedeutung«.
* **OGH 2 Ob 602/90, 10. Oktober 1990** (`JJT_19901010_OGH0002_0020OB00602_9000000_000`): Die Frist gilt nur für zu Unrecht
  gewährte Vorschüsse, nicht für die Rückzahlung nach § 29.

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
* **Fehlende Obergrenze (`vorschuss_none_gdw`):** Bei § 4 Z 4 ohne begehrte oder vereinbarte Höhe liefert `vorschuss`
  `none`, sonst immer `some`; die Aussage „nie über dem Höchstbetrag“ gilt für jeden bestimmten Vorschuss.
* **Titel über dem Höchstbetrag (`titel_ueber_hoechstbetrag`):** Ein Titel von 900 Euro ergibt 2026 nur
  855,16 Euro Vorschuss; die Differenz bleibt Unterhaltsforderung gegen den Schuldner.
* **Eigene Einkünfte (`eigene_einkuenfte_senken_sondervorschuss`):** Bei den Gründen § 4 Z 2 bis 4
  steigt der Vorschuss mit steigenden eigenen Einkünften des Kindes nie; bei
  Selbsterhaltungsfähigkeit ist er null (§ 7 Abs 1 Z 2, Anschluss an `ABGB.Unterhalt`).
* **Wer zahlt zurück (`rueckzahler`, `verteile27_vorrang_laufender`):** Beim Titelvorschuss zahlt das Kind
  nur, soweit der Schuldner zahlt; bei § 4 Z 2 und Z 3 zahlt der Schuldner unmittelbar an den Bund.
  Hereingebrachte Beträge gehen zuerst an den laufenden Unterhalt ohne Vorschuss, dann an den Bund, dann
  an Rückstände (`verteile27_vorrang_bund_vor_rueckstand`).
* **Erlöschen der Ersatzpflicht (`ersatz_bis_zum_letzten_tag`, `beispiele_ersatz_erloschen`):** Für jeden Vorschuss laufen drei Jahre ab
  seiner Auszahlung. Kommt der Ersatzantrag dem Ersatzpflichtigen am letzten Tag zu, ist die Ersatzpflicht nicht erloschen, am Tag danach schon.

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
im Einzelnen bemisst, ist nicht entschieden. (5) § 22 Abs 4: Ob ein letzter Tag am Samstag, Sonntag oder
Feiertag auf den nächsten Werktag rückt, ist nicht entschieden. Dafür spricht § 903 Satz 3 ABGB (`NOR12018627`), der auch
für gesetzliche Fristen gilt (OGH 6 Ob 575/94, siehe `Grundlagen.MaterielleFrist`), und Art 5 des Europäischen Übereinkommens über die
Berechnung von Fristen (`NOR12010626`), der jede Frist verlängert, „vor deren Ablauf eine Handlung vorzunehmen ist“ (RS0060996). Das reicht
nicht für `ja`: § 22 Abs 4 nennt keine Handlung, die Ersatzpflicht „erlischt drei Jahre nach Auszahlung“. Dass der Antrag in der Frist zugekommen
sein muss, folgert erst der OGH aus dem Zweck; ob damit auch Art 5 gilt, hat er dort nicht gesagt. Dagegen spricht der Zweck, dass der
Ersatzpflichtige höchstens drei Jahre im Ungewissen sein soll (3 Ob 584/85). Das Modell gibt an diesen Tagen `offen`.
Ist eine Hemmung oder Unterbrechung behauptet, ist das Ergebnis nach dem Ende ebenfalls `offen`.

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

-- Modultabelle: §§ 5 bis 8, 18, 22, 24, 26 bis 29 UVG, § 293 ASVG, OGH RS0042675, RS0076314 | `staffel_monoton_im_alter`, `vorschuss_le_hoechstbetrag`, `vorschuss_none_gdw`, `verteile27_vorrang_laufender`

namespace AustrianLawLean.UVG.Hoehe

open AustrianLawLean.UVG.Voraussetzungen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristVerschiebungOffen neinWirdOffen)

/-- Höchstbetrag 2026 in Cent: Richtsatz für Halbwaisen nach Vollendung des 24. Lebensjahres mit Anpassungsfaktor, Anmerkung 5 zu
    § 293 ASVG, BGBl. II Nr. 263/2025: 855,16 Euro (§ 6 Abs 1 UVG). Wird jedes Jahr angepasst
    (Parameter). -/
def hoechstbetrag2026 : Nat := 85516

/-- Höchstbetrag 2027 in Cent: der Richtsatz 2027 (BGBl. II Nr. 386/2026): 883,38 Euro; so auch
    `ASVG.Richtsatz293` (Aufwertung von 855,16 Euro). -/
def hoechstbetrag2027 : Nat := 88338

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

/-- **Satz:** Die Stufenbeträge sind immer volle Euro (§ 6 Abs 2: aufgerundet). -/
theorem staffelbetrag_volle_euro (h m : Nat) : staffelbetrag h m % 100 = 0 := by
  unfold staffelbetrag
  omega

/-- **Satz:** Der Höchstbetrag 2027 ist 883,38 Euro, die Stufen 310, 442 und 575 Euro (2026: 300, 428 und 556 Euro). -/
theorem staffel_2027 :
    hoechstbetrag2027 = 88338 ∧ staffelbetrag hoechstbetrag2027 0 = 31000 ∧ staffelbetrag hoechstbetrag2027 72 = 44200 ∧
    staffelbetrag hoechstbetrag2027 168 = 57500 := by decide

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
      (für § 4 Z 4). Pflichtfeld; `none` bei anderen Gründen. Bei `vorschuss .abstammung` und
      `begehrt = none` fehlt die gesetzliche Obergrenze des § 5 Abs 4, weshalb `vorschuss` `none`
      liefert (nie ungedeckelt den vollen Staffelbetrag). -/
  begehrt : Option Nat
  deriving DecidableEq, Repr

/-- § 3 und § 4 Z 1: Titelvorschuss in Cent: beantragt, höchstens der Titel (§ 5 Abs 1), höchstens der
    gesetzliche Unterhalt (§ 7 Abs 1 Z 1, teilweise Versagung) und höchstens der Höchstbetrag
    (§ 6 Abs 1). -/
def titelvorschuss (b : Bemessung) : Nat :=
  min (min b.beantragt (min b.titelbetrag b.gesetzlich)) b.hoechst

/-- § 4 Z 2 bis 4: Vorschuss nach der Staffel des § 6 Abs 2, bei Z 4 (`begrenzt = true`) höchstens der
    begehrte oder vereinbarte Betrag (§ 5 Abs 4; fehlt `b.begehrt`, liefert die Funktion `none`), dann
    nach § 7 Abs 1 Z 2 gemindert um eigene Einkünfte; bei Selbsterhaltungsfähigkeit null. -/
def sondervorschuss (b : Bemessung) (begrenzt : Bool) : Option Nat :=
  let basis := staffelbetrag b.hoechst b.alterMonate
  let bis? : Option Nat :=
    if begrenzt then b.begehrt.map (min basis) else some basis
  bis?.map fun bis =>
    if b.selbsterhaltungsfaehig then 0
    else ABGB.Unterhalt.anspruchNachEigenemEinkommen bis b.eigene b.geldAnteil

/-- Monatlicher Vorschuss nach dem Grund (§ 3, § 4 Z 1 bis 4 UVG). Liefert `none` genau dann, wenn
    `g = .abstammung` (§ 4 Z 4) und `b.begehrt = none` (§ 5 Abs 4 verlangt die begehrte oder vereinbarte
    Höhe als Obergrenze); für alle anderen Gründe immer `some`. -/
def vorschuss (g : Grund) (b : Bemessung) : Option Nat :=
  match g with
  | .titel => some (titelvorschuss b)
  | .aussichtslos => some (titelvorschuss b)
  | .festsetzung => sondervorschuss b false
  | .haft => sondervorschuss b false
  | .abstammung => sondervorschuss b true

/-- § 8 und § 20 Abs 1 Z 4 lit a mit Abs 2 (Anwendung): Zahl der Monate der Gewährung ab dem
    Antragsmonat `m` (Alter in Kalendermonaten seit dem Geburtsmonat): die voraussichtliche Dauer,
    höchstens 60 Monate (fünf Jahre), höchstens bis zum Ablauf des Monats der Volljährigkeit (Monat 216,
    also `217 - m` Monate). -/
def gewaehrungsmonate (m voraussichtlich : Nat) : Nat :=
  min (min voraussichtlich 60) (217 - m)

/-- § 18 UVG: Voraussetzungen der Weitergewährung: Antrag spätestens innerhalb von drei Monaten nach Ablauf des
    Monats, für den der letzte Vorschuss gezahlt wird, keine Bedenken gegen das Weiterbestehen der Voraussetzungen und
    nicht wahrscheinlich, dass der laufende Unterhalt künftig voll eingeht (Abs 2). `letzterVorschuss` ist ein Tag
    dieses Monats, `antrag` der Antragstag. Ist der letzte Tag der Frist frei, ist bis zum nächsten Werktag offen
    (`none`), ob die Frist rückt. -/
def weitergewaehrung (letzterVorschuss antrag : Grundlagen.Datum) (bedenken wahrscheinlichVoll : Bool) : Option Bool :=
  if bedenken || wahrscheinlichVoll then some false
  else
    let ende := Grundlagen.Datum.vortag
      (Grundlagen.Datum.plusMonate ⟨letzterVorschuss.jahr, letzterVorschuss.monat, 1⟩ 4)
    match AustrianLawLean.Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung ende antrag with
    | .ja => some true
    | .nein => some false
    | .offen => none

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

/-- § 22 Abs 4: Ist die Ersatzpflicht für einen am Tag `auszahlung` ausbezahlten Vorschuss erloschen, wenn der Ersatzantrag dem
    Ersatzpflichtigen am Tag `zugekommen` zukommt (OGH 3 Ob 584/85, 2 Ob 577/92)? Am letzten Tag der drei Jahre `nein`,
    danach `ja`; fällt der letzte Tag auf einen freien Tag, bis zum nächsten Werktag `offen` (Annahme 5). Ein
    Zukommen vor der Auszahlung passt nicht zu den übrigen Eingaben: `offen`. -/
def ersatzErloschen (k : Fristkalender) (auszahlung zugekommen : Grundlagen.Datum) (hemmungBehauptet : Bool) : Wertung :=
  if Grundlagen.Datum.lt zugekommen auszahlung then .offen
  else (neinWirdOffen (inFristVerschiebungOffen k (auszahlung.plusJahre 3) zugekommen) hemmungBehauptet).nicht

/-- Befund (§ 22 Abs 4): Kommt der Antrag bis zum letzten Tag der drei Jahre zu, ist die Ersatzpflicht nicht erloschen. -/
theorem ersatz_bis_zum_letzten_tag (k : Fristkalender) (auszahlung zugekommen : Grundlagen.Datum) (h : Bool)
    (hn : Grundlagen.Datum.lt zugekommen auszahlung = false)
    (hz : Grundlagen.Datum.le zugekommen (auszahlung.plusJahre 3) = true) :
    ersatzErloschen k auszahlung zugekommen h = .nein := by
  simp [ersatzErloschen, inFristVerschiebungOffen, neinWirdOffen, hn, hz, Wertung.nicht]

/-- Beispiele zu § 22 Abs 4. Dem Fall 2 Ob 577/92 nachgebildet (Zustell- und Auszahlungstag stehen dort nicht fest): Antrag
    zugestellt am 1. 10. 1991, Auszahlung am 1. 10. 1988 nicht erloschen, am 1. 9. 1988 erloschen. Auszahlung am 10. 6. 2024: Zugang am Donnerstag, 10. 6. 2027, nicht erloschen, am 11. 6. erloschen, bei behaupteter
    Hemmung `offen`. Auszahlung am 14. 7. 2026, Ende am Samstag, 14. 7. 2029: am Samstag nicht erloschen, am Montag, 16. 7., `offen`, am
    17. 7. erloschen. Auszahlung am 26. 3. 2024, Ende am Karfreitag, 26. 3. 2027: an diesem Tag nicht erloschen, am Dienstag nach Ostern
    `offen`, am 31. 3. erloschen. Auszahlung am 29. 2. 2024, Ende am Sonntag, 28. 2. 2027: am 1. 3. `offen`, am 2. 3. erloschen. Zugang am Tag
    vor der Auszahlung `offen`, am selben Tag nicht erloschen. -/
theorem beispiele_ersatz_erloschen :
    ersatzErloschen (argKalender .offen) ⟨1988, 10, 1⟩ ⟨1991, 10, 1⟩ false = .nein ∧
    ersatzErloschen (argKalender .offen) ⟨1988, 9, 1⟩ ⟨1991, 10, 1⟩ false = .ja ∧
    ersatzErloschen (argKalender .offen) ⟨2024, 6, 10⟩ ⟨2027, 6, 10⟩ false = .nein ∧
    ersatzErloschen (argKalender .offen) ⟨2024, 6, 10⟩ ⟨2027, 6, 11⟩ false = .ja ∧
    ersatzErloschen (argKalender .offen) ⟨2024, 6, 10⟩ ⟨2027, 6, 11⟩ true = .offen ∧
    ersatzErloschen (argKalender .offen) ⟨2026, 7, 14⟩ ⟨2029, 7, 14⟩ false = .nein ∧
    ersatzErloschen (argKalender .offen) ⟨2026, 7, 14⟩ ⟨2029, 7, 16⟩ false = .offen ∧
    ersatzErloschen (argKalender .offen) ⟨2026, 7, 14⟩ ⟨2029, 7, 17⟩ false = .ja ∧
    ersatzErloschen (argKalender .offen) ⟨2024, 3, 26⟩ ⟨2027, 3, 26⟩ false = .nein ∧
    ersatzErloschen (argKalender .offen) ⟨2024, 3, 26⟩ ⟨2027, 3, 30⟩ false = .offen ∧
    ersatzErloschen (argKalender .offen) ⟨2024, 3, 26⟩ ⟨2027, 3, 31⟩ false = .ja ∧
    ersatzErloschen (argKalender .offen) ⟨2024, 2, 29⟩ ⟨2027, 3, 1⟩ false = .offen ∧
    ersatzErloschen (argKalender .offen) ⟨2024, 2, 29⟩ ⟨2027, 3, 2⟩ false = .ja ∧
    ersatzErloschen (argKalender .offen) ⟨2024, 6, 10⟩ ⟨2024, 6, 9⟩ false = .offen ∧
    ersatzErloschen (argKalender .offen) ⟨2024, 6, 10⟩ ⟨2024, 6, 10⟩ false = .nein := by
  decide +kernel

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

/-- Befund (§ 5 Abs 4 iVm § 4 Z 4): `vorschuss` ist genau dann `none`, wenn der Grund `.abstammung` ist
    und `b.begehrt` fehlt; alle anderen Gründe liefern immer `some`. -/
theorem vorschuss_none_gdw (g : Grund) (b : Bemessung) :
    vorschuss g b = none ↔ g = .abstammung ∧ b.begehrt = none := by
  cases g <;> cases h : b.begehrt <;> simp [vorschuss, sondervorschuss, h]

/-- Der Vorschuss ist bei keinem Grund höher als der Höchstbetrag (§ 6 Abs 1), wenn dieser mindestens
    3 Euro beträgt. -/
theorem vorschuss_le_hoechstbetrag (g : Grund) (b : Bemessung) (v : Nat) (hh : 300 ≤ b.hoechst)
    (hv : vorschuss g b = some v) : v ≤ b.hoechst := by
  have hs := staffelbetrag_le_hoechst b.hoechst b.alterMonate hh
  have ht : titelvorschuss b ≤ b.hoechst := by unfold titelvorschuss; omega
  have hk : ∀ bis, bis ≤ b.hoechst → (if b.selbsterhaltungsfaehig then 0
      else ABGB.Unterhalt.anspruchNachEigenemEinkommen bis b.eigene b.geldAnteil) ≤ b.hoechst := by
    intro bis hb
    split
    · omega
    · unfold ABGB.Unterhalt.anspruchNachEigenemEinkommen; omega
  have hsv : ∀ bg, sondervorschuss b bg = some v → v ≤ b.hoechst := by
    intro bg hbg
    unfold sondervorschuss at hbg
    cases bg with
    | false =>
        simp only [Bool.false_eq_true, ↓reduceIte, Option.map_some, Option.some.injEq] at hbg
        rw [← hbg]
        exact hk _ hs
    | true =>
        cases hbeg : b.begehrt with
        | none => simp [hbeg] at hbg
        | some x =>
            simp only [↓reduceIte, hbeg, Option.map_some, Option.some.injEq] at hbg
            rw [← hbg]
            apply hk
            omega
  cases g with
  | titel => simp [vorschuss] at hv; rw [← hv]; exact ht
  | aussichtslos => simp [vorschuss] at hv; rw [← hv]; exact ht
  | festsetzung => exact hsv false hv
  | haft => exact hsv false hv
  | abstammung => exact hsv true hv

/-- Befund (§ 7 Abs 1 Z 2): Mehr eigene Einkünfte des Kindes lassen den Vorschuss nach § 4 Z 2 bis 4
    nie steigen. -/
theorem eigene_einkuenfte_senken_sondervorschuss (b : Bemessung) (e v1 v2 : Nat) (begrenzt : Bool)
    (he : b.eigene ≤ e)
    (h1 : sondervorschuss { b with eigene := e } begrenzt = some v1)
    (h2 : sondervorschuss b begrenzt = some v2) :
    v1 ≤ v2 := by
  unfold sondervorschuss at h1 h2
  cases begrenzt with
  | false =>
      simp only [Bool.false_eq_true, ↓reduceIte, Option.map_some, Option.some.injEq] at h1 h2
      rw [← h1, ← h2]
      split
      · omega
      · exact ABGB.Unterhalt.eigene_einkuenfte_mindern _ _ _ _ he
  | true =>
      cases hbeg : b.begehrt with
      | none => simp [hbeg] at h2
      | some x =>
          simp only [↓reduceIte, hbeg, Option.map_some, Option.some.injEq] at h1 h2
          rw [← h1, ← h2]
          split
          · omega
          · exact ABGB.Unterhalt.eigene_einkuenfte_mindern _ _ _ _ he

/-- Befund (§ 7 Abs 1 Z 2): Selbsterhaltungsfähige bekommen nach § 4 Z 2 bis 4 nichts (sofern der
    Vorschuss bestimmt ist). -/
theorem selbsterhaltungsfaehig_nichts (g : Grund) (b : Bemessung) (v : Nat)
    (hg : g ≠ .titel ∧ g ≠ .aussichtslos) (h : b.selbsterhaltungsfaehig = true)
    (hv : vorschuss g b = some v) : v = 0 := by
  obtain ⟨h1, h2⟩ := hg
  cases g with
  | titel => exact absurd rfl h1
  | aussichtslos => exact absurd rfl h2
  | festsetzung => simp [vorschuss, sondervorschuss, h] at hv; exact hv.symm
  | haft => simp [vorschuss, sondervorschuss, h] at hv; exact hv.symm
  | abstammung =>
      cases hbeg : b.begehrt with
      | none => simp [vorschuss, sondervorschuss, hbeg] at hv
      | some x => simp [vorschuss, sondervorschuss, hbeg, h] at hv; exact hv.symm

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
                     titelbetrag := 90000, gesetzlich := 90000, begehrt := none } = 85516 ∧
    titelvorschuss { hoechst := hoechstbetrag2026, alterMonate := 63, beantragt := 40000,
                     titelbetrag := 40000, gesetzlich := 40000, begehrt := none } = 40000 ∧
    titelvorschuss { hoechst := hoechstbetrag2026, alterMonate := 63, beantragt := 40000,
                     titelbetrag := 40000, gesetzlich := 30000, begehrt := none } = 30000 := by
  decide

/-- Beispiele für die übrigen Gründe: Haft (35 Prozent, 300 Euro), Abstammung mit begehrtem Betrag unter
    der Staffel (150 Euro), Abstammung mit höherem begehrtem Betrag (gedeckelt auf 300 Euro), Abstammung
    ohne Angabe von `begehrt` (`none`), eigene Einkünfte von 100 Euro (voll angerechnet),
    selbsterhaltungsfähig. -/
theorem beispiel_sondervorschuss :
    let b : Bemessung := { hoechst := hoechstbetrag2026, alterMonate := 63, beantragt := 0,
                           titelbetrag := 0, gesetzlich := 0, begehrt := none }
    vorschuss .haft b = some 30000 ∧
    vorschuss .festsetzung { b with alterMonate := 100 } = some 42800 ∧
    vorschuss .abstammung { b with begehrt := some 15000 } = some 15000 ∧
    vorschuss .abstammung { b with begehrt := some 50000 } = some 30000 ∧
    vorschuss .abstammung b = none ∧
    vorschuss .haft { b with eigene := 10000 } = some 20000 ∧
    vorschuss .haft { b with selbsterhaltungsfaehig := true } = some 0 := by
  decide

/-- Beispiele zur Dauer, Weitergewährung, Rückzahlung und Verteilung. -/
theorem beispiel_dauer_rueckzahlung :
    gewaehrungsmonate 63 100 = 60 ∧ gewaehrungsmonate 63 24 = 24 ∧ gewaehrungsmonate 200 100 = 17 ∧
    weitergewaehrung ⟨2027, 4, 15⟩ ⟨2027, 8, 2⟩ false false = none ∧
    weitergewaehrung ⟨2027, 4, 15⟩ ⟨2027, 7, 30⟩ false false = some true ∧
    weitergewaehrung ⟨2027, 3, 1⟩ ⟨2027, 6, 30⟩ false false = some true ∧
    weitergewaehrung ⟨2027, 3, 31⟩ ⟨2027, 7, 1⟩ false false = some false ∧
    weitergewaehrung ⟨2027, 3, 1⟩ ⟨2027, 6, 30⟩ true false = some false ∧
    weitergewaehrung ⟨2027, 3, 1⟩ ⟨2027, 6, 30⟩ false true = some false ∧
    rueckzahler .titel = .kindSoweitHereingebracht ∧ rueckzahler .festsetzung = .schuldnerAnBund ∧
    rueckzahler .haft = .schuldnerNachBilligkeit ∧
    rueckzahlungZ2 16900 5000 = 5000 ∧ kindZahltZurueck 20000 40000 = 20000 ∧
    haftetFuerUnrecht true false true = true ∧ haftetFuerUnrecht true false false = false ∧
    pauschalgebuehr 40000 = 40000 ∧
    verteile27 50000 40000 30000 20000 = { laufend := 40000, bund := 10000, rueckstand := 0 } ∧
    verteile27 90000 40000 30000 20000 = { laufend := 40000, bund := 30000, rueckstand := 20000 } := by
  decide

end AustrianLawLean.UVG.Hoehe
