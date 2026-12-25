import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.GewO.Aussage
import AustrianLawLean.GewO.Endigung85
import AustrianLawLean.GewO.Nachsicht26

/-!
# Gewerbeordnung: Wann die Behörde die Gewerbeberechtigung entzieht (§§ 87, 88, 89, 91 GewO 1994)

‚Entziehung‘ heißt: Die Behörde nimmt die Berechtigung mit Bescheid weg. In den meisten Fällen ‚ist‘ sie zu entziehen (die Behörde hat keine Wahl), in wenigen ‚kann‘ sie davon absehen. Eine Verurteilung
allein reicht nicht: Bei strafbaren Handlungen muss zusätzlich zu befürchten sein, dass die Person bei der Gewerbeausübung wieder so etwas tut. Betrifft ein Grund den Geschäftsführer oder eine Person mit
großem Einfluss auf das Unternehmen, trifft es zuerst diese Person.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 87 (`NOR40263414`), § 88 (`NOR40150223`), § 89 (`NOR40224718`), § 91 (`NOR40263415`). § 87 und § 91 seit 23. Juli 2024, § 88 seit 1. Jänner 2014, § 89
seit 22. Juli 2020. Das Modul gibt vor dem jeweiligen Beginn keine Antwort.

Zitate:
* **§ 87 GewO 1994:**
  * § 87 Abs 1 Satz 1: „Die Gewerbeberechtigung ist von der Behörde (§ 361) zu entziehen, wenn“
  * § 87 Abs 1 Z 1: „auf den Gewerbeinhaber die Ausschlußgründe gemäß § 13 Abs. 1 oder 2 zutreffen und nach der Eigenart der strafbaren Handlung und nach der Persönlichkeit des Verurteilten die Begehung der gleichen oder einer ähnlichen Straftat bei Ausübung des Gewerbes zu befürchten ist oder“
  * § 87 Abs 1 Z 2: „einer der im § 13 Abs. 4 oder Abs. 5 zweiter Satz angeführten Umstände, die den Gewerbeausschluss bewirken, vorliegt oder“
  * § 87 Abs 1 Z 3: „der Gewerbeinhaber infolge schwerwiegender Verstöße gegen die im Zusammenhang mit dem betreffenden Gewerbe zu beachtenden Rechtsvorschriften und Schutzinteressen, insbesondere auch zur Wahrung des Ansehens des Berufsstandes, die für die Ausübung dieses Gewerbes erforderliche Zuverlässigkeit nicht mehr besitzt oder“
  * § 87 Abs 1 Z 3a: „der Gewerbeinhaber, der gewerberechtliche Geschäftsführer oder eine Person mit maßgebendem Einfluss auf den Betrieb der Geschäfte eine wahrheitswidrige eidesstattliche Erklärung im Sinne des § 344 abgegeben hat oder“
  * § 87 Abs 1 Z 4: „der Gewerbeinhaber wegen Beihilfe zur Begehung einer Verwaltungsübertretung gemäß § 366 Abs. 1 Z 1 oder § 366 Abs. 1 Z 10 bestraft worden ist und diesbezüglich ein weiteres vorschriftswidriges Verhalten zu befürchten ist oder“
  * § 87 Abs 1 Z 4a: „im Sinne des § 117 Abs. 7 eine Vermögensschadenhaftpflichtversicherung wegfällt oder ein Nachweis im Sinne des § 376 Z 16a nicht rechtzeitig erfolgt oder“
  * § 87 Abs 1 Z 4b: „im Sinne des § 136a Abs. 5 oder des § 136b Abs. 3 das letzte Vertretungsverhältnis oder im Sinne des § 136a Abs. 10 das Vertretungsverhältnis weggefallen ist oder“
  * § 87 Abs 1 Z 4c: „im Sinne des § 136a Abs. 12 eine Vermögensschadenhaftpflichtversicherung wegfällt oder ein Nachweis im Sinne des § 376 Z 2 nicht rechtzeitig erfolgt oder“
  * § 87 Abs 1 Z 4d: „im Sinne des § 99 Abs. 7 eine Haftpflichtversicherung für Personen-, Sach- oder Vermögensschäden wegfällt oder ein Nachweis im Sinne des § 376 Z 13 nicht rechtzeitig erfolgt oder“
  * § 87 Abs 1 Z 5: „im Sinne des § 137c Abs. 5 eine Berufshaftpflichtversicherung oder eine sonstige Haftungsabsicherung wegfällt oder“
  * § 87 Abs 1 Z 6 Satz 1: „die folgenden Anforderungen wiederholt nicht erfüllt sind:“
  * § 87 Abs 1 Z 6 lit a: „die gemäß § 136a Abs. 6 vorgesehene ständige berufliche Schulung und Weiterbildung für Gewerbliche Vermögensberater und deren Personal oder“
  * § 87 Abs 1 Z 6 lit b: „die gemäß § 137b Abs. 1 bestimmte erforderliche fachliche Eignung gemäß den in der Anlage 9 festgelegten Mindestanforderungen für das Leitungsorgan eines Unternehmens hinsichtlich derjenigen Personen, die für die Versicherungsvermittlung maßgeblich verantwortlich sind sowie direkt bei der Versicherungsvermittlung mitwirkende Beschäftigte oder“
  * § 87 Abs 1 Z 6 lit c: „die gemäß § 137b Abs. 3 bestimmten Anforderungen ständiger beruflicher Schulung und Weiterbildung von mindestens 15 Stunden pro Jahr für den Einzelunternehmer sowie das Leitungsorgan eines Unternehmens hinsichtlich derjenigen Personen, die für die Versicherungsvermittlung maßgeblich verantwortlich sind, sowie für direkt bei der Versicherungsvermittlung mitwirkende Beschäftigte.“
  * § 87 Abs 1 Schlussteil Satz 1: „Schutzinteressen gemäß Z 3 sind insbesondere die Hintanhaltung der illegalen Beschäftigung, von bildlichem sexualbezogenen Kindesmissbrauchsmaterial und bildlichen sexualbezogenen Darstellungen minderjähriger Personen, des Suchtgiftkonsums, des Suchtgiftverkehrs, der illegalen Prostitution sowie der Diskriminierung von Personen aus dem Grund ihrer Rasse, ihrer Hautfarbe, ihrer nationalen oder ethnischen Herkunft, ihres religiösen Bekenntnisses oder einer Behinderung (Art. III Abs. 1 Z 3 des Einführungsgesetzes zu den Verwaltungsverfahrensgesetzen 2008 – EGVG, BGBl. I Nr. 87/2008).“
  * § 87 Abs 1 Schlussteil Satz 2: „Die erforderliche Zuverlässigkeit im Sinne der Z 3 liegt auch dann nicht vor, wenn eine Eintragung eines Unternehmens in die Liste gemäß § 8 Abs. 10 Sozialbetrugsbekämpfungsgesetz – SBBG, BGBl. I Nr. 113/2015, aufgrund des § 8 Abs. 3 Z 4 SBBG vorliegt.“
  * § 87 Abs 2: „Die Behörde kann im Falle des Vorliegens einer Berechtigung zu Tätigkeiten der Versicherungsvermittlung von der im Abs. 1 Z 2 vorgeschriebenen Entziehung der Gewerbeberechtigung wegen der Eröffnung des Insolvenzverfahrens absehen, wenn die Gewerbeausübung vorwiegend im Interesse der Gläubiger gelegen ist.“
  * § 87 Abs 3: „Die Behörde kann die Gewerbeberechtigung auch nur für eine bestimmte Zeit entziehen, wenn nach den Umständen des Falles erwartet werden kann, daß diese Maßnahme ausreicht, um ein späteres einwandfreies Verhalten des Gewerbeinhabers zu sichern.“
  * § 87 Abs 4: „Von der Entziehung der Gewerbeberechtigung kann abgesehen werden, wenn auf Grund des § 4 des Berufsausbildungsgesetzes, BGBl. Nr. 142/1969, ein Verbot des Ausbildens von Lehrlingen besteht und dieses Verbot im Hinblick auf die Eigenart des strafbaren Verhaltens ausreicht.“
  * § 87 Abs 5: „Von der Entziehung der Gewerbeberechtigung kann abgesehen werden, wenn auf Grund des § 31 des Bundesgesetzes über die Beschäftigung von Kindern und Jugendlichen 1987, BGBl. Nr. 599, ein Verbot der Beschäftigung Jugendlicher besteht und dieses Verbot im Hinblick auf die Eigenart des strafbaren Verhaltens ausreicht.“
  * § 87 Abs 6: „Treffen die für die Entziehung der Gewerbeberechtigung vorgesehenen Voraussetzungen nur auf einen Teil der gewerblichen Tätigkeit zu, so kann die Gewerbeberechtigung auch nur zum Teil entzogen werden, wenn auch durch die nur teilweise Entziehung der Gewerbeberechtigung der Zweck der Maßnahme erreicht wird.“
  * § 87 Abs 7: „Das Insolvenzgericht hat die Behörde in den Fällen des Abs. 1 Z 2 und des § 85 Z 2 vom Vorliegen des jeweiligen Ausschlusstatbestandes unverzüglich zu verständigen.“
  * § 87 Abs 8: „Das Strafgericht hat die Behörde von den einen Entziehungstatbestand gemäß Abs. 1 Z 1 bildenden rechtskräftigen Verurteilungen unverzüglich zu verständigen.“
  * § 87 Abs 9: „Die Einleitung des Gewerbeentziehungsverfahrens gemäß Abs. 1 Z 3a und die Einleitung des Verfahrens des Widerrufs eines Geschäftsführers oder Filialgeschäftsführers gemäß § 91 Abs. 1 aus dem Grund des Abs. 1 Z 3a oder der Entfernung einer natürlichen Person, der ein maßgebender Einfluss auf den Betrieb der Geschäfte zusteht, gemäß § 91 Abs. 2 aus dem Grund des Abs. 1 Z 3a, ist im GISA zu vermerken.“
* **§ 88 GewO 1994:**
  * § 88 Abs 1: „Die Gewerbeberechtigung ist von der Behörde (§ 361) zu entziehen, wenn sich der Gewerbeinhaber nach den für ihn in Betracht kommenden Rechtsvorschriften nicht mehr zulässigerweise in Österreich aufhält.“
  * § 88 Abs 2 Satz 1: „Die Gewerbeberechtigung ist von der Behörde zu entziehen, wenn das Gewerbe während der letzten drei Jahre nicht ausgeübt worden ist und der Gewerbeinhaber mit der Entrichtung der Umlage an die Landeskammer der gewerblichen Wirtschaft mehr als drei Jahre im Rückstand ist.“
  * § 88 Abs 2 Satz 2: „Vor der Erlassung des Entziehungsbescheides ist der Gewerbeinhaber auf die Rechtsfolge der Entziehung nachweislich aufmerksam zu machen.“
  * § 88 Abs 2 Satz 3: „Von der Entziehung ist abzusehen, wenn spätestens zugleich mit der Beschwerde gegen den erstinstanzlichen Bescheid, mit dem die Entziehung verfügt worden ist, die Bezahlung des gesamten Umlagenrückstandes nachgewiesen wird.“
  * § 88 Abs 4: „Die Gewerbeberechtigung ist von der Behörde (§ 361) zu entziehen, wenn das Gewerbe während der letzten fünf Jahre nicht ausgeübt worden ist und der Gewerbeinhaber unbekannten Aufenthaltes ist.“
  * § 88 Abs 5: „Die Gewerbeberechtigung für die Ausübung eines Gewerbes in der Form eines Industriebetriebes ist von der Behörde (§ 361) zu entziehen, wenn gemäß § 347 Abs. 2 festgestellt worden ist, daß der Betrieb nicht in der Form eines Industriebetriebes ausgeübt wird, und der Gewerbeinhaber den erforderlichen Befähigungsnachweis nicht erbringen kann.“
* **§ 89 GewO 1994:**
  * § 89 Abs 1: „Die Gewerbeberechtigung ist von der Behörde zu entziehen, wenn der Gewerbeinhaber eine natürliche Person ist, welche Tätigkeiten gemäß § 365m1 Abs. 2 Z 2, 3 oder 4 oder als Edelmetall- und Edelsteinhändler ausübt und als Mittelsmann einer gemäß § 13 Abs. 1 und 2 ausgeschlossenen Person tätig ist.“
  * § 89 Abs 2 Satz 1: „Die Behörde hat einem Gewerbetreibenden, welcher Tätigkeiten gemäß § 365m1 Abs. 2 Z 2, 3 oder 4 oder als Edelmetall- und Edelsteinhändler ausübt und bei dem ein Mittelsmann einer gemäß § 13 Abs. 1 und 2 ausgeschlossenen Person eine leitende Funktion innehat oder wirtschaftlicher Eigentümer (§ 2 Wirtschaftliche Eigentümer Registergesetz – WiEReG, BGBl. I Nr. 136/2017, in der jeweils geltenden Fassung) ist, eine Frist bekanntzugeben, innerhalb der der Gewerbetreibende diesen Mittelsmann zu entfernen hat.“
  * § 89 Abs 2 Satz 2: „Hat der Gewerbetreibende diesen Mittelsmann innerhalb der gesetzten Frist nicht entfernt, so hat die Behörde die Gewerbeberechtigung zu entziehen.“
* **§ 91 GewO 1994:**
  * § 91 Abs 1 Satz 1: „Beziehen sich die im § 87 Abs. 1 Z 1, 3, 3a und 4 oder im § 88 Abs. 1 genannten Entziehungsgründe auf die Person des Geschäftsführers oder Filialgeschäftsführers, so hat die Behörde (§ 361) die Bestellung des Geschäftsführers oder Filialgeschäftsführers für die Ausübung des Gewerbes zu widerrufen.“
  * § 91 Abs 1 Satz 2: „In diesen Fällen gilt § 9 Abs. 2 nicht.“
  * § 91 Abs 2 Satz 1: „Ist der Gewerbetreibende eine juristische Person oder eine eingetragene Personengesellschaft und beziehen sich die im § 87 angeführten Entziehungsgründe oder der in § 85 Z 2 angeführte Endigungsgrund sinngemäß auf eine natürliche Person, der ein maßgebender Einfluß auf den Betrieb der Geschäfte zusteht, so hat die Behörde (§ 361) dem Gewerbetreibenden eine Frist bekanntzugeben, innerhalb der der Gewerbetreibende diese Person zu entfernen hat.“
  * § 91 Abs 2 Satz 2: „Hat der Gewerbetreibende die genannte natürliche Person innerhalb der gesetzten Frist nicht entfernt, so hat die Behörde die Gewerbeberechtigung zu entziehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **Verurteilung allein reicht nicht.** VwGH Ra 2024/04/0308 (ECLI:AT:VWGH:2026:RA2024040308.L01): Die Behörde braucht eine eigene, nachvollziehbar begründete Prognose aus den Tatsachen der Verurteilung.
* **Die bedingte Nachsicht des Gerichts entscheidet nicht für die Behörde.** VwGH Ra 2025/04/0182 (ECLI:AT:VWGH:2025:RA2025040182.L01) und 2008/04/0121 (ECLI:AT:VWGH:2008:2008040121.X02): Sie ist für die
  Prognose nicht von Belang, bei besonderen Umständen aber näher zu erörtern.
* **Schwerwiegend können auch viele kleine Verstöße sein.** VwGH Ra 2020/04/0100 (ECLI:AT:VWGH:2020:RA2020040100.L01): auch »eine Vielzahl geringfügiger Verletzungen«. Bei nicht getilgten schwerwiegenden
  Verstößen folgt der Verlust der Zuverlässigkeit als Rechtsvermutung (VwGH Ra 2021/04/0106, ECLI:AT:VWGH:2021:RA2021040106.L03).
* **Entziehungsbegründende Tatsachen verjähren nicht.** VwGH Ra 2018/04/0135 (ECLI:AT:VWGH:2018:RA2018040135.L01).
* **Beim Widerruf der Geschäftsführerbestellung kommt es nicht auf den maßgebenden Einfluss an.** VwGH 2011/04/0200 (ECLI:AT:VWGH:2011:2011040200.X03).
* **Entfernen heißt wirklich abberufen.** VwGH Ra 2018/03/0040 (ECLI:AT:VWGH:2018:RA2018030040.L03) zu § 91 Abs 2: Ein handelsrechtlicher Geschäftsführer ist innerhalb der Frist abzuberufen; eine interne
  Vereinbarung genügt nicht.
* **Zwei Voraussetzungen beim Nichtausüben.** VwGH 2006/04/0149 (ECLI:AT:VWGH:2010:2006040149.X01): Nichtausübung und Umlagenrückstand müssen beide vorliegen.

## Spannungen

### Nach dem Wegfall der Baumeisterversicherung lässt § 99 Abs 10 Zeit, § 87 Abs 1 Z 4d nicht

**Art:** Einschränkung

**Wortlaut:** § 87 Abs 1 Z 4d verlangt die Entziehung, wenn »eine Haftpflichtversicherung für Personen-, Sach- oder Vermögensschäden wegfällt«. § 99 Abs 10 verlangt sie nur, wenn nicht unverzüglich eine neue
Versicherung nachgewiesen wird.

**Modell:** Nach der einen Lesart ist § 99 Abs 10 die speziellere Regel mit Ausnahme, die Z 4d einschränkt. Nach der Gegenlesart verweist Z 4d auf die Versicherung im Sinn des § 99 Abs 7 und greift mit dem
Wegfall. `grundZ4d` lässt den Fall einer unverzüglich nachgewiesenen neuen Versicherung offen.

## Befunde

* **Eine Verurteilung führt nicht von selbst zur Entziehung (`verurteilung_allein_reicht_nicht`).**
* **Bei manchen Finanzgründen wirkt die Berechtigung erst durch Entziehung, nicht von selbst (`finanzgrund_entzieht_nur_mit_bescheid`).**
* **Die Entziehung wegen Insolvenz kann nur bei Versicherungsvermittlern und nur bei überwiegendem Interesse der Gläubiger unterbleiben (`absehen_bei_insolvenz`).**
* **Wer das Gewerbe drei Jahre nicht ausübt und mehr als drei Jahre mit der Umlage im Rückstand ist, verliert die Berechtigung, aber erst nach einem Hinweis; die nachgewiesene Zahlung bis zur Beschwerde rettet sie
  (`nichtausuebung_und_umlage`).**
* **Wer nach dem Bescheid zahlt und keine Beschwerde erhebt, verliert die Berechtigung trotzdem (`zahlung_nur_mit_beschwerde`).**
* **Wird der Geschäftsführer widerrufen, gibt es keine sechs Monate zum Weitermachen (`nach_widerruf_keine_frist`).**
* **Eine falsche eidesstattliche Erklärung sperrt zusätzlich fünf Jahre (`erklaerung_sperrt_fuenf_jahre`).**

## Annahmen

* ‚Während der letzten drei Jahre nicht ausgeübt‘: War die letzte Ausübung am selben Tag drei Jahre zurück, ist es offen.
* ‚Mehr als drei Jahre im Rückstand‘: genau drei Jahre sind nicht mehr als drei Jahre.
* Ein Nachweis der Zahlung bis zur Zustellung des Bescheids führt zum Absehen. Nach dem Bescheid zählt nur ein Nachweis spätestens zugleich mit einer rechtzeitigen Beschwerde; ohne eine solche rettet
  eine spätere Zahlung nicht. Die Beschwerdefrist sind vier Wochen ab Zustellung (§ 7 Abs 4 VwGVG), verschoben nach § 33 Abs 2 AVG; ob sie noch läuft, ist offen.
* Die Gründe des § 87, die auf strafbarem Verhalten beruhen und daher das Verbot nach § 4 des Berufsausbildungsgesetzes oder § 31 KJBG ‚ausreichen‘ lassen, sind jedenfalls Z 1; bei den anderen Ziffern ist es offen.

## Nicht modelliert

* @nicht-modelliert 10007517/p87/abs3: Die Behörde darf befristet entziehen; ob die Befristung reicht, ist ihre Prognose, und die Rechtsfolge wäre nur diese Eingabe.
* @nicht-modelliert 10007517/p87/abs6: Teilentziehung, wenn nur ein Teil betroffen ist und das den Zweck erreicht; beides sind Wertungen der Behörde, die Folge wäre nur die Eingabe.
* @nicht-modelliert 10007517/p87/abs7: Verständigungspflicht des Insolvenzgerichts.
* @nicht-modelliert 10007517/p87/abs8: Verständigungspflicht des Strafgerichts.
* @nicht-modelliert 10007517/p87/abs9: Vermerk im Gewerbeinformationssystem (GISA).
* @nicht-modelliert 10007517/p88/abs2/satz4: redaktionelle Anmerkung.

Die §§ 344, 361 und 365m1 (Pakete 8 bis 10) sowie die verwiesenen §§ 117, 136a, 136b, 137b, 137c und 376 sind hier Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 87, 88, 89, 91 GewO 1994 | `verurteilung_allein_reicht_nicht`, `finanzgrund_entzieht_nur_mit_bescheid`, `absehen_bei_insolvenz`, `nichtausuebung_und_umlage`, `nach_widerruf_keine_frist`, `erklaerung_sperrt_fuenf_jahre`, `zahlung_nur_mit_beschwerde`

namespace AustrianLawLean.GewO.Entziehung87

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (fristendeAvg33)
open AustrianLawLean.GewO (Aussage)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.GewO.Endigung85 (Finanzgrund finanzgrundWirkung)
open AustrianLawLean.GewO.Voraussetzungen8 (Rechtsform eingetragenePersonengesellschaft Weiter9 weiterausuebung9)

/-- Beginn der gelesenen Fassung der §§ 87 und 91. -/
def fassung87 : Datum := ⟨2024, 7, 23⟩
/-- Beginn der gelesenen Fassung des § 88. -/
def fassung88 : Datum := ⟨2014, 1, 1⟩
/-- Beginn der gelesenen Fassung des § 89. -/
def fassung89 : Datum := ⟨2020, 7, 22⟩

/-! ## § 87 Abs 1: die Entziehungsgründe -/

/-- Die Ziffern des § 87 Abs 1. -/
inductive Ziffer87 where
  | z1
  | z2
  | z3
  | z3a
  | z4
  | z4a
  | z4b
  | z4c
  | z4d
  | z5
  | z6
  deriving DecidableEq, Repr

/-- **§ 87 Abs 1 Z 1:** Ausschlussgrund nach § 13 Abs 1 oder 2 und, nach Art der Tat und Persönlichkeit, die Befürchtung einer gleichen oder ähnlichen Tat bei der Gewerbeausübung. Beides muss vorliegen.
    * @key 10007517/p87/abs1/z1 -/
def grundZ1 (tag : Datum) (ausschluss befuerchtung : Wertung) : Option Wertung :=
  seit fassung87 tag (ausschluss.und befuerchtung)

/-- **§ 87 Abs 1 Z 2:** Ein Grund nach § 13 Abs 4 oder Abs 5 zweiter Satz; die anderen Finanzgründe beenden die Berechtigung schon nach § 85 Z 2 (`finanzgrundWirkung`).
    * @key 10007517/p87/abs1/z2 -/
def grundZ2 (tag : Datum) (grund : Finanzgrund) : Option Bool :=
  seit fassung87 tag () |>.bind (fun _ => (finanzgrundWirkung tag grund).map (fun w => decide (w = .entziehungNoetig)))

/-- Die Schutzinteressen, die der Schlussteil zu Z 3 nennt. -/
inductive Schutzinteresse where
  | illegaleBeschaeftigung
  | kindesmissbrauchsdarstellungen
  | suchtgift
  | illegaleProstitution
  | diskriminierung
  | anderes
  deriving DecidableEq, Repr

/-- **§ 87 Abs 1 Schlussteil Satz 1:** Schutzinteressen nach Z 3 sind ‚insbesondere‘ die genannten; für andere sagt der Satz nichts.
    * @key 10007517/p87/abs1/s1/satz1 -/
def alsSchutzinteresseGenannt (tag : Datum) (i : Schutzinteresse) : Option (Aussage Bool) :=
  seit fassung87 tag (match i with
    | .anderes => .nichtGeregelt
    | _ => .gilt true)

/-- **§ 87 Abs 1 Z 3 und Schlussteil Satz 2:** Schwerwiegende Verstöße, durch die die Zuverlässigkeit verloren ging, oder die Eintragung als Scheinunternehmen in die Liste nach § 8 Abs 10 SBBG wegen § 8
    Abs 3 Z 4 SBBG.
    * @key 10007517/p87/abs1/z3
    * @key 10007517/p87/abs1/s1/satz2 -/
def grundZ3 (tag : Datum) (schwerwiegendeVerstoesse zuverlaessigkeitVerloren : Wertung) (scheinunternehmen : Bool) : Option Wertung :=
  seit fassung87 tag ((schwerwiegendeVerstoesse.und zuverlaessigkeitVerloren).oder (Wertung.ofBool scheinunternehmen))

/-- Wer die eidesstattliche Erklärung nach § 344 abgegeben hat. -/
inductive Erklaerende where
  | gewerbeinhaber
  | geschaeftsfuehrer
  | massgebenderEinfluss
  | andere
  deriving DecidableEq, Repr

/-- **§ 87 Abs 1 Z 3a:** Eine wahrheitswidrige eidesstattliche Erklärung nach § 344 durch den Inhaber, den gewerberechtlichen Geschäftsführer oder eine Person mit maßgebendem Einfluss.
    * @key 10007517/p87/abs1/z3a -/
def grundZ3a (tag : Datum) (wer : Erklaerende) (wahrheitswidrig : Bool) : Option Bool :=
  seit fassung87 tag (wahrheitswidrig && decide (wer ≠ .andere))

/-- **§ 87 Abs 1 Z 4:** Bestraft wegen Beihilfe zu § 366 Abs 1 Z 1 oder Z 10, und weiteres vorschriftswidriges Verhalten ist zu befürchten.
    * @key 10007517/p87/abs1/z4 -/
def grundZ4 (tag : Datum) (wegenBeihilfeBestraft : Bool) (weiteresBefuerchtet : Wertung) : Option Wertung :=
  seit fassung87 tag ((Wertung.ofBool wegenBeihilfeBestraft).und weiteresBefuerchtet)

/-- Die Gründe, die an eine Haftpflichtversicherung oder ein Vertretungsverhältnis anknüpfen. -/
structure Absicherung87 where
  /-- Weggefallene Versicherung oder weggefallenes Vertretungsverhältnis oder Haftungsabsicherung. -/
  weggefallen : Bool
  /-- Der Nachweis nach der Übergangsbestimmung ist nicht rechtzeitig erbracht. -/
  nachweisVerspaetet : Bool
  deriving DecidableEq, Repr

/-- **§ 87 Abs 1 Z 4a, 4b, 4c und 5:** Wegfall der vorgeschriebenen Versicherung (Z 4a Immobilientreuhänder, Z 4c Gewerbliche Vermögensberater, Z 5 Versicherungsvermittler) oder des
    Vertretungsverhältnisses (Z 4b), bei Z 4a und 4c auch der verspätete Nachweis nach § 376.
    * @key 10007517/p87/abs1/z4a
    * @key 10007517/p87/abs1/z4b
    * @key 10007517/p87/abs1/z4c
    * @key 10007517/p87/abs1/z5 -/
def grundAbsicherung (tag : Datum) (ziffer : Ziffer87) (a : Absicherung87) : Option (Aussage Bool) :=
  seit fassung87 tag (match ziffer with
    | .z4a | .z4c => .gilt (a.weggefallen || a.nachweisVerspaetet)
    | .z4b | .z5 => .gilt a.weggefallen
    | _ => .nichtGeregelt)

/-- **§ 87 Abs 1 Z 4d:** Wegfall der Haftpflichtversicherung des Baumeisters oder verspäteter Nachweis nach § 376 Z 13. Wird nach dem Wegfall unverzüglich eine neue nachgewiesen, ist es offen, weil
    § 99 Abs 10 dann keine Entziehung verlangt.
    * @key 10007517/p87/abs1/z4d -/
def grundZ4d (tag : Datum) (weggefallen nachweisVerspaetet neueUnverzueglichNachgewiesen : Bool) : Option Wertung :=
  seit fassung87 tag (
    if nachweisVerspaetet then .ja
    else if !weggefallen then .nein
    else if neueUnverzueglichNachgewiesen then .offen else .ja)

/-- Die Anforderungen an Schulung und Eignung nach Z 6. -/
structure Schulung87 where
  /-- § 136a Abs 6: Vermögensberater und Personal. -/
  vermoegensberater : Bool
  /-- § 137b Abs 1: fachliche Eignung in der Versicherungsvermittlung. -/
  fachlicheEignung : Bool
  /-- § 137b Abs 3: Weiterbildung von mindestens 15 Stunden pro Jahr. -/
  weiterbildung : Bool
  deriving DecidableEq, Repr

/-- **§ 87 Abs 1 Z 6:** Eine der drei Anforderungen ist wiederholt nicht erfüllt.
    * @key 10007517/p87/abs1/z6/satz1
    * @key 10007517/p87/abs1/z6/lita
    * @key 10007517/p87/abs1/z6/litb
    * @key 10007517/p87/abs1/z6/litc -/
def grundZ6 (tag : Datum) (wiederholtVerfehlt : Schulung87) : Option Bool :=
  seit fassung87 tag (wiederholtVerfehlt.vermoegensberater || wiederholtVerfehlt.fachlicheEignung || wiederholtVerfehlt.weiterbildung)

/-! ## § 87 Abs 1 Satz 1, Abs 2, 4 und 5: muss oder kann -/

/-- Was die Behörde bei einem Grund tut. -/
inductive Folge87 where
  /-- Sie hat zu entziehen. -/
  | muss
  /-- Sie kann davon absehen. -/
  | kannAbsehen
  /-- Aus dieser Ziffer folgt keine Entziehung. -/
  | nichtAusDieserZiffer
  | offen
  deriving DecidableEq, Repr

/-- Die Lage des § 87 Abs 2: Versicherungsvermittlung, Eröffnung des Insolvenzverfahrens und ob die Ausübung vorwiegend im Interesse der Gläubiger liegt. -/
structure Insolvenzlage87 where
  versicherungsvermittlung : Bool
  eroeffnetesInsolvenzverfahren : Bool
  vorwiegendGlaeubigerinteresse : Wertung
  deriving DecidableEq, Repr

/-- **§ 87 Abs 1 Satz 1, Abs 2, 4 und 5:** Ist der Grund erfüllt, ist zu entziehen. Davon absehen kann die Behörde bei einem Versicherungsvermittler wegen der Insolvenz (nur Z 2), oder wenn ein
    Ausbildungs- oder Beschäftigungsverbot (§ 4 BAG, § 31 KJBG) im Hinblick auf das strafbare Verhalten ausreicht (`verbot`: `none` ohne Verbot, sonst ob es ausreicht).
    * @key 10007517/p87/abs1/satz1
    * @key 10007517/p87/abs2
    * @key 10007517/p87/abs4
    * @key 10007517/p87/abs5 -/
def entziehungFolge (tag : Datum) (ziffer : Ziffer87) (erfuellt : Wertung) (insolvenz : Insolvenzlage87) (verbot : Option Wertung) : Option Folge87 :=
  seit fassung87 tag (match erfuellt with
    | .nein => .nichtAusDieserZiffer
    | .offen => .offen
    | .ja =>
      if ziffer = .z2 && insolvenz.versicherungsvermittlung && insolvenz.eroeffnetesInsolvenzverfahren then
        match insolvenz.vorwiegendGlaeubigerinteresse with
        | .ja => .kannAbsehen
        | .nein => .muss
        | .offen => .offen
      else match verbot with
        | none => .muss
        | some .nein => .muss
        | some w => if ziffer = .z1 && w = .ja then .kannAbsehen else .offen)

/-! ## § 88: Aufenthalt, Nichtausübung, Industriebetrieb -/

/-- Was aus § 88 folgt. -/
inductive Folge88 where
  | mussEntziehen
  /-- Vorher ist auf die Rechtsfolge nachweislich hinzuweisen. -/
  | erstHinweisen
  | absehen
  | nichtAusDiesemAbsatz
  | offen
  deriving DecidableEq, Repr

/-- **§ 88 Abs 1:** Der Inhaber hält sich nach den für ihn geltenden Vorschriften nicht mehr zulässig in Österreich auf.
    * @key 10007517/p88/abs1 -/
def aufenthaltEntziehung (tag : Datum) (nichtMehrZulaessig : Wertung) : Option Folge88 :=
  seit fassung88 tag (match nichtMehrZulaessig with
    | .ja => .mussEntziehen
    | .nein => .nichtAusDiesemAbsatz
    | .offen => .offen)

/-- Die Eingaben zu Abs 2. -/
structure Nichtausuebung88 where
  letzteAusuebung : Datum
  /-- Seit wann die Umlage an die Landeskammer offen ist (`none`: kein Rückstand). -/
  rueckstandSeit : Option Datum
  /-- Nachweislich auf die Rechtsfolge aufmerksam gemacht. -/
  hingewiesen : Bool
  /-- Tag der Zustellung des erstinstanzlichen Entziehungsbescheids (`none`: noch keiner). -/
  bescheid : Option Datum
  /-- Tag, an dem die Zahlung des ganzen Rückstands nachgewiesen wird. -/
  zahlungNachgewiesen : Option Datum
  /-- Tag der Beschwerde. -/
  beschwerde : Option Datum
  deriving DecidableEq, Repr

/-- Sind es drei Jahre ohne Ausübung? Am Jahrestag selbst offen. -/
def dreiJahreOhne (tag letzte : Datum) : Wertung :=
  if Datum.lt (Datum.plusJahre letzte 3) tag then .ja else if tag = Datum.plusJahre letzte 3 then .offen else .nein

/-- Das Ende der Frist für die Beschwerde gegen den am Tag `bescheid` zugestellten Bescheid: vier Wochen, verschoben nach § 33 Abs 2 AVG. -/
private def beschwerdefristEnde (bescheid : Datum) : Datum := fristendeAvg33 (Datum.plusTage bescheid 28)

/-- § 88 Abs 2, wenn Nichtausübung und Rückstand feststehen. -/
private def folgeZahlung (tag : Datum) (n : Nichtausuebung88) : Folge88 :=
  match n.bescheid with
  | none => if n.zahlungNachgewiesen.isSome then .absehen else if !n.hingewiesen then .erstHinweisen else .mussEntziehen
  | some s =>
    let ende := beschwerdefristEnde s
    let beschwerde := n.beschwerde.filter (Datum.le · ende)
    let bezahlt := (n.zahlungNachgewiesen.map (fun z => Datum.le z s || (beschwerde.map (Datum.le z ·)).getD false)).getD false
    if bezahlt then .absehen
    else match beschwerde with
      | some _ => if n.hingewiesen then .mussEntziehen else .offen
      | none => if Datum.le tag ende then .offen else .mussEntziehen

/-- **§ 88 Abs 2 Satz 1 bis 3:** Drei Jahre nicht ausgeübt **und** mehr als drei Jahre Umlagenrückstand. Vorher ist hinzuweisen. Abzusehen ist, wenn der ganze Rückstand bis zur Zustellung des Bescheids
    oder spätestens zugleich mit einer rechtzeitigen Beschwerde nachweislich bezahlt ist. Läuft die Beschwerdefrist ohne Beschwerde noch, ist es offen.
    * @key 10007517/p88/abs2/satz1
    * @key 10007517/p88/abs2/satz2
    * @key 10007517/p88/abs2/satz3 -/
def nichtausuebungEntziehung (tag : Datum) (n : Nichtausuebung88) : Option Folge88 :=
  seit fassung88 tag (match n.rueckstandSeit with
    | none => .nichtAusDiesemAbsatz
    | some r =>
      if !Datum.lt (Datum.plusJahre r 3) tag then .nichtAusDiesemAbsatz
      else match dreiJahreOhne tag n.letzteAusuebung with
        | .nein => .nichtAusDiesemAbsatz
        | .offen => .offen
        | .ja => folgeZahlung tag n)

/-- **§ 88 Abs 4:** Fünf Jahre nicht ausgeübt **und** unbekannten Aufenthalts. Am Jahrestag selbst offen.
    * @key 10007517/p88/abs4 -/
def unbekannterAufenthalt (tag letzteAusuebung : Datum) (aufenthaltUnbekannt : Bool) : Option Folge88 :=
  seit fassung88 tag (
    if !aufenthaltUnbekannt || Datum.lt tag (Datum.plusJahre letzteAusuebung 5) then .nichtAusDiesemAbsatz
    else if tag = Datum.plusJahre letzteAusuebung 5 then .offen else .mussEntziehen)

/-- **§ 88 Abs 5:** Industriebetrieb: Es ist nach § 347 Abs 2 festgestellt, dass nicht in dieser Form ausgeübt wird, und der Befähigungsnachweis fehlt.
    * @key 10007517/p88/abs5 -/
def industrieEntziehung (tag : Datum) (festgestelltKeinIndustriebetrieb befaehigungsnachweis : Bool) : Option Folge88 :=
  seit fassung88 tag (if festgestelltKeinIndustriebetrieb && !befaehigungsnachweis then .mussEntziehen else .nichtAusDiesemAbsatz)

/-! ## § 89: Mittelsmann -/

/-- Die Tätigkeit: nach § 365m1 Abs 2 Z 2 bis 4 oder Handel mit Edelmetallen und Edelsteinen. -/
structure Mittelsmann89 where
  taetigkeitGeldwaesche : Bool
  natuerlichePerson : Bool
  /-- Der Inhaber selbst ist als Mittelsmann einer nach § 13 Abs 1 und 2 Ausgeschlossenen tätig. -/
  inhaberIstMittelsmann : Bool
  /-- Ein Mittelsmann hat eine leitende Funktion oder ist wirtschaftlicher Eigentümer. -/
  mittelsmannLeitendOderEigentuemer : Bool
  /-- Nach der gesetzten Frist: Ist der Mittelsmann entfernt? `none`: Die Frist läuft noch. -/
  nachFristEntfernt : Option Bool
  deriving DecidableEq, Repr

/-- Was aus § 89 folgt. -/
inductive Folge89 where
  | mussEntziehen
  | fristZurEntfernung
  | nichtAusDiesemAbsatz
  deriving DecidableEq, Repr

/-- **§ 89 Abs 1 und 2:** Ist der Inhaber selbst der Mittelsmann, ist zu entziehen. Ist es eine andere Person in leitender Funktion oder als wirtschaftlicher Eigentümer, ist eine Frist zu setzen und bei
    Nichtentfernung zu entziehen.
    * @key 10007517/p89/abs1
    * @key 10007517/p89/abs2/satz1
    * @key 10007517/p89/abs2/satz2 -/
def mittelsmannFolge (tag : Datum) (m : Mittelsmann89) : Option Folge89 :=
  seit fassung89 tag (
    if !m.taetigkeitGeldwaesche then .nichtAusDiesemAbsatz
    else if m.natuerlichePerson && m.inhaberIstMittelsmann then .mussEntziehen
    else if !m.mittelsmannLeitendOderEigentuemer then .nichtAusDiesemAbsatz
    else match m.nachFristEntfernt with
      | none => .fristZurEntfernung
      | some true => .nichtAusDiesemAbsatz
      | some false => .mussEntziehen)

/-! ## § 91: Geschäftsführer und Personen mit maßgebendem Einfluss -/

/-- Die Gründe, die beim Geschäftsführer zum Widerruf führen können. -/
inductive Widerrufsgrund where
  | ziffer (z : Ziffer87)
  /-- § 88 Abs 1: unzulässiger Aufenthalt. -/
  | aufenthalt
  deriving DecidableEq, Repr

/-- **§ 91 Abs 1 Satz 1:** Gründe nach § 87 Abs 1 Z 1, 3, 3a und 4 oder § 88 Abs 1 in der Person des (Filial-)Geschäftsführers führen zum Widerruf der Bestellung. Für die anderen Ziffern sagt der Absatz nichts.
    * @key 10007517/p91/abs1/satz1 -/
def widerrufGeschaeftsfuehrer (tag : Datum) (grund : Widerrufsgrund) : Option (Aussage Bool) :=
  seit fassung87 tag (match grund with
    | .aufenthalt | .ziffer .z1 | .ziffer .z3 | .ziffer .z3a | .ziffer .z4 => .gilt true
    | _ => .nichtGeregelt)

/-- **§ 91 Abs 1 Satz 2:** ‚In diesen Fällen gilt § 9 Abs. 2 nicht.‘ Ist ein Geschäftsführer erforderlich, darf ab dem Widerruf nicht weiter ausgeübt werden, solange keiner bestellt ist. Am Tag des
    Widerrufs selbst ist es offen.
    * @key 10007517/p91/abs1/satz2 -/
def weiterNachWiderruf (tag widerruf : Datum) (geschaeftsfuehrerErforderlich neuBestellt : Bool) : Option (Aussage Weiter9) :=
  seit fassung87 tag (
    if !geschaeftsfuehrerErforderlich || Datum.lt tag widerruf then .nichtGeregelt
    else if neuBestellt then .gilt .mitNeuemGeschaeftsfuehrer
    else if tag = widerruf then .gilt .offen else .gilt .darfNicht)

/-- Die Lage des § 91 Abs 2. -/
structure Einflussfall91 where
  rechtsform : Rechtsform
  /-- Die Person hat maßgebenden Einfluss auf den Betrieb der Geschäfte. -/
  massgebenderEinfluss : Wertung
  /-- Ein Entziehungsgrund des § 87 oder der Endigungsgrund des § 85 Z 2 trifft sinngemäß auf sie zu. -/
  grundTrifftZu : Wertung
  /-- Nach der gesetzten Frist: entfernt? `none`: Die Frist läuft noch. -/
  nachFristEntfernt : Option Bool
  deriving DecidableEq, Repr

/-- Was aus § 91 Abs 2 folgt. -/
inductive Folge91 where
  | fristZurEntfernung
  | mussEntziehen
  | nichtAusDiesemAbsatz
  | offen
  deriving DecidableEq, Repr

/-- **§ 91 Abs 2:** Bei juristischen Personen und eingetragenen Personengesellschaften: Trifft ein Grund auf eine Person mit maßgebendem Einfluss zu, ist eine Frist zur Entfernung zu setzen und bei
    Nichtentfernung zu entziehen.
    * @key 10007517/p91/abs2/satz1
    * @key 10007517/p91/abs2/satz2 -/
def einflussFolge (tag : Datum) (f : Einflussfall91) : Option Folge91 :=
  seit fassung87 tag (
    if f.rechtsform = .natuerlich then .nichtAusDiesemAbsatz
    else match f.massgebenderEinfluss.und f.grundTrifftZu with
      | .nein => .nichtAusDiesemAbsatz
      | .offen => .offen
      | .ja => match f.nachFristEntfernt with
        | none => .fristZurEntfernung
        | some true => .nichtAusDiesemAbsatz
        | some false => .mussEntziehen)

/-! ## Sätze -/

/-- § 87 Abs 1 Z 1: die Verurteilung allein reicht nicht; die Befürchtung muss dazukommen. -/
theorem verurteilung_allein_reicht_nicht :
    grundZ1 ⟨2026, 1, 1⟩ .ja .nein = some .nein ∧ grundZ1 ⟨2026, 1, 1⟩ .ja .ja = some .ja ∧
    grundZ1 ⟨2026, 1, 1⟩ .nein .ja = some .nein ∧ grundZ1 ⟨2026, 1, 1⟩ .ja .offen = some .offen ∧
    entziehungFolge ⟨2026, 1, 1⟩ .z1 .nein ⟨false, false, .nein⟩ none = some .nichtAusDieserZiffer := by decide

/-- § 87 Abs 1 Z 2 greift nur dort, wo § 85 Z 2 nicht schon von selbst beendet. -/
theorem finanzgrund_entzieht_nur_mit_bescheid :
    grundZ2 ⟨2026, 1, 1⟩ .abs4 = some true ∧ grundZ2 ⟨2026, 1, 1⟩ .abs5Satz2 = some true ∧
    grundZ2 ⟨2026, 1, 1⟩ .abs3 = some false ∧ grundZ2 ⟨2026, 1, 1⟩ .abs5Satz1 = some false := by decide

/-- § 87 Abs 1 Z 3 und Schlussteil: Verstöße und Verlust der Zuverlässigkeit oder die Liste der Scheinunternehmen. -/
theorem zuverlaessigkeit_oder_scheinunternehmen :
    grundZ3 ⟨2026, 1, 1⟩ .ja .nein false = some .nein ∧ grundZ3 ⟨2026, 1, 1⟩ .nein .nein true = some .ja ∧
    grundZ3 ⟨2026, 1, 1⟩ .ja .ja false = some .ja ∧
    alsSchutzinteresseGenannt ⟨2026, 1, 1⟩ .illegaleBeschaeftigung = some (.gilt true) ∧
    alsSchutzinteresseGenannt ⟨2026, 1, 1⟩ .anderes = some .nichtGeregelt := by decide

/-- § 87 Abs 1 Z 3a und § 13 Abs 8: die falsche Erklärung entzieht und sperrt fünf Jahre. -/
theorem erklaerung_sperrt_fuenf_jahre :
    grundZ3a ⟨2026, 1, 1⟩ .geschaeftsfuehrer true = some true ∧ grundZ3a ⟨2026, 1, 1⟩ .andere true = some false ∧
    grundZ3a ⟨2026, 1, 1⟩ .gewerbeinhaber false = some false ∧
    (AustrianLawLean.GewO.Nachsicht26.sperreAbs8 ⟨2031, 3, 1⟩ ⟨2026, 3, 1⟩ true false).map (·.umfang) = some .jedesGewerbe := by decide

/-- § 87 Abs 1 Z 4, 4a bis 4d, 5 und 6. -/
theorem weitere_gruende :
    grundZ4 ⟨2026, 1, 1⟩ true .nein = some .nein ∧
    grundAbsicherung ⟨2026, 1, 1⟩ .z4a ⟨false, true⟩ = some (.gilt true) ∧ grundAbsicherung ⟨2026, 1, 1⟩ .z4b ⟨false, true⟩ = some (.gilt false) ∧
    grundAbsicherung ⟨2026, 1, 1⟩ .z5 ⟨true, false⟩ = some (.gilt true) ∧ grundAbsicherung ⟨2026, 1, 1⟩ .z3 ⟨true, true⟩ = some .nichtGeregelt ∧
    grundZ4d ⟨2026, 1, 1⟩ true false true = some .offen ∧ grundZ4d ⟨2026, 1, 1⟩ true false false = some .ja ∧
    grundZ4d ⟨2026, 1, 1⟩ false false false = some .nein ∧ grundZ4d ⟨2026, 1, 1⟩ false true false = some .ja ∧
    grundZ6 ⟨2026, 1, 1⟩ ⟨false, false, true⟩ = some true ∧ grundZ6 ⟨2026, 1, 1⟩ ⟨false, false, false⟩ = some false := by decide

/-- § 87 Abs 2: Absehen nur bei Versicherungsvermittlung, eröffneter Insolvenz und überwiegendem Gläubigerinteresse. -/
theorem absehen_bei_insolvenz :
    entziehungFolge ⟨2026, 1, 1⟩ .z2 .ja ⟨true, true, .ja⟩ none = some .kannAbsehen ∧
    entziehungFolge ⟨2026, 1, 1⟩ .z2 .ja ⟨true, true, .nein⟩ none = some .muss ∧
    entziehungFolge ⟨2026, 1, 1⟩ .z2 .ja ⟨false, true, .ja⟩ none = some .muss ∧
    entziehungFolge ⟨2026, 1, 1⟩ .z3 .ja ⟨true, true, .ja⟩ none = some .muss ∧
    entziehungFolge ⟨2026, 1, 1⟩ .z1 .ja ⟨false, false, .nein⟩ (some .ja) = some .kannAbsehen ∧
    entziehungFolge ⟨2026, 1, 1⟩ .z1 .ja ⟨false, false, .nein⟩ (some .nein) = some .muss ∧
    entziehungFolge ⟨2026, 1, 1⟩ .z3 .ja ⟨false, false, .nein⟩ (some .ja) = some .offen := by decide

/-- § 88 Abs 2: beide Voraussetzungen, Hinweis, rechtzeitige Zahlung. Bescheid zugestellt am 1. Juni 2026, Beschwerdefrist bis 29. Juni 2026. -/
theorem nichtausuebung_und_umlage :
    nichtausuebungEntziehung ⟨2026, 6, 2⟩ ⟨⟨2023, 6, 1⟩, some ⟨2023, 6, 1⟩, true, none, none, none⟩ = some .mussEntziehen ∧
    nichtausuebungEntziehung ⟨2026, 6, 2⟩ ⟨⟨2023, 6, 1⟩, none, true, none, none, none⟩ = some .nichtAusDiesemAbsatz ∧
    nichtausuebungEntziehung ⟨2026, 6, 1⟩ ⟨⟨2020, 1, 1⟩, some ⟨2023, 6, 1⟩, true, none, none, none⟩ = some .nichtAusDiesemAbsatz ∧
    nichtausuebungEntziehung ⟨2026, 6, 1⟩ ⟨⟨2023, 6, 1⟩, some ⟨2020, 1, 1⟩, true, none, none, none⟩ = some .offen ∧
    nichtausuebungEntziehung ⟨2026, 6, 2⟩ ⟨⟨2023, 6, 1⟩, some ⟨2023, 6, 1⟩, false, none, none, none⟩ = some .erstHinweisen ∧
    nichtausuebungEntziehung ⟨2026, 6, 2⟩ ⟨⟨2023, 6, 1⟩, some ⟨2023, 6, 1⟩, true, none, some ⟨2026, 5, 1⟩, none⟩ = some .absehen ∧
    nichtausuebungEntziehung ⟨2026, 7, 2⟩ ⟨⟨2023, 6, 1⟩, some ⟨2023, 6, 1⟩, true, some ⟨2026, 6, 1⟩, some ⟨2026, 6, 1⟩, none⟩ = some .absehen ∧
    nichtausuebungEntziehung ⟨2026, 7, 2⟩ ⟨⟨2023, 6, 1⟩, some ⟨2023, 6, 1⟩, true, some ⟨2026, 6, 1⟩, some ⟨2026, 6, 15⟩, some ⟨2026, 6, 15⟩⟩ = some .absehen ∧
    nichtausuebungEntziehung ⟨2026, 7, 2⟩ ⟨⟨2023, 6, 1⟩, some ⟨2023, 6, 1⟩, true, some ⟨2026, 6, 1⟩, some ⟨2026, 6, 16⟩, some ⟨2026, 6, 15⟩⟩ = some .mussEntziehen ∧
    nichtausuebungEntziehung ⟨2026, 7, 2⟩ ⟨⟨2023, 6, 1⟩, some ⟨2023, 6, 1⟩, false, some ⟨2026, 6, 1⟩, none, some ⟨2026, 6, 15⟩⟩ = some .offen := by decide +kernel

/-- § 88 Abs 2 Satz 3: ohne rechtzeitige Beschwerde hilft die Zahlung nach dem Bescheid nicht. Am letzten Tag der Frist ist noch offen. -/
theorem zahlung_nur_mit_beschwerde :
    nichtausuebungEntziehung ⟨2026, 6, 29⟩ ⟨⟨2023, 6, 1⟩, some ⟨2023, 6, 1⟩, true, some ⟨2026, 6, 1⟩, some ⟨2026, 6, 2⟩, none⟩ = some .offen ∧
    nichtausuebungEntziehung ⟨2026, 6, 30⟩ ⟨⟨2023, 6, 1⟩, some ⟨2023, 6, 1⟩, true, some ⟨2026, 6, 1⟩, some ⟨2026, 6, 2⟩, none⟩ = some .mussEntziehen ∧
    nichtausuebungEntziehung ⟨2026, 7, 2⟩ ⟨⟨2023, 6, 1⟩, some ⟨2023, 6, 1⟩, true, some ⟨2026, 6, 1⟩, some ⟨2026, 6, 29⟩, some ⟨2026, 6, 29⟩⟩ = some .absehen ∧
    nichtausuebungEntziehung ⟨2026, 7, 2⟩ ⟨⟨2023, 6, 1⟩, some ⟨2023, 6, 1⟩, true, some ⟨2026, 6, 1⟩, some ⟨2026, 6, 30⟩, some ⟨2026, 6, 30⟩⟩ = some .mussEntziehen ∧
    -- Zustellung am Dienstag, 2. Juni: die vier Wochen enden am Dienstag, 30. Juni
    nichtausuebungEntziehung ⟨2026, 6, 30⟩ ⟨⟨2023, 6, 1⟩, some ⟨2023, 6, 1⟩, true, some ⟨2026, 6, 2⟩, none, none⟩ = some .offen ∧
    nichtausuebungEntziehung ⟨2026, 7, 1⟩ ⟨⟨2023, 6, 1⟩, some ⟨2023, 6, 1⟩, true, some ⟨2026, 6, 2⟩, none, none⟩ = some .mussEntziehen := by decide +kernel

/-- § 88 Abs 1, 4 und 5. -/
theorem uebrige_gruende_88 :
    aufenthaltEntziehung ⟨2026, 1, 1⟩ .ja = some .mussEntziehen ∧ aufenthaltEntziehung ⟨2026, 1, 1⟩ .nein = some .nichtAusDiesemAbsatz ∧
    unbekannterAufenthalt ⟨2026, 6, 1⟩ ⟨2021, 6, 1⟩ true = some .offen ∧
    unbekannterAufenthalt ⟨2026, 6, 2⟩ ⟨2021, 6, 1⟩ true = some .mussEntziehen ∧
    unbekannterAufenthalt ⟨2026, 5, 31⟩ ⟨2021, 6, 1⟩ true = some .nichtAusDiesemAbsatz ∧
    unbekannterAufenthalt ⟨2030, 1, 1⟩ ⟨2021, 6, 1⟩ false = some .nichtAusDiesemAbsatz ∧
    industrieEntziehung ⟨2026, 1, 1⟩ true false = some .mussEntziehen ∧ industrieEntziehung ⟨2026, 1, 1⟩ true true = some .nichtAusDiesemAbsatz := by decide

/-- § 89: selbst Mittelsmann sofort, ein anderer erst nach der Frist. -/
theorem mittelsmann :
    mittelsmannFolge ⟨2026, 1, 1⟩ ⟨true, true, true, false, none⟩ = some .mussEntziehen ∧
    mittelsmannFolge ⟨2026, 1, 1⟩ ⟨true, false, false, true, none⟩ = some .fristZurEntfernung ∧
    mittelsmannFolge ⟨2026, 1, 1⟩ ⟨true, false, false, true, some false⟩ = some .mussEntziehen ∧
    mittelsmannFolge ⟨2026, 1, 1⟩ ⟨true, false, false, true, some true⟩ = some .nichtAusDiesemAbsatz ∧
    mittelsmannFolge ⟨2026, 1, 1⟩ ⟨false, true, true, true, none⟩ = some .nichtAusDiesemAbsatz := by decide

/-- § 91 Abs 1: beim Widerruf läuft die Sechs-Monate-Frist des § 9 Abs 2 nicht, die sonst gälte. -/
theorem nach_widerruf_keine_frist :
    widerrufGeschaeftsfuehrer ⟨2026, 1, 1⟩ (.ziffer .z1) = some (.gilt true) ∧ widerrufGeschaeftsfuehrer ⟨2026, 1, 1⟩ (.ziffer .z2) = some .nichtGeregelt ∧
    widerrufGeschaeftsfuehrer ⟨2026, 1, 1⟩ .aufenthalt = some (.gilt true) ∧
    weiterNachWiderruf ⟨2026, 2, 1⟩ ⟨2026, 1, 1⟩ true false = some (.gilt .darfNicht) ∧
    weiterausuebung9 ⟨2026, 2, 1⟩ ⟨2026, 1, 1⟩ .paragraf9OderAnderes none none = some .darfOhne ∧
    weiterNachWiderruf ⟨2026, 2, 1⟩ ⟨2026, 1, 1⟩ true true = some (.gilt .mitNeuemGeschaeftsfuehrer) ∧
    weiterNachWiderruf ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ true false = some (.gilt .offen) ∧
    weiterNachWiderruf ⟨2026, 2, 1⟩ ⟨2026, 1, 1⟩ false false = some .nichtGeregelt := by decide

/-- § 91 Abs 2: Frist, dann Entziehung; bei natürlichen Personen gilt der Absatz nicht. -/
theorem einfluss :
    einflussFolge ⟨2026, 1, 1⟩ ⟨.juristisch, .ja, .ja, none⟩ = some .fristZurEntfernung ∧
    einflussFolge ⟨2026, 1, 1⟩ ⟨.offeneGesellschaft, .ja, .ja, some false⟩ = some .mussEntziehen ∧
    einflussFolge ⟨2026, 1, 1⟩ ⟨.juristisch, .ja, .ja, some true⟩ = some .nichtAusDiesemAbsatz ∧
    einflussFolge ⟨2026, 1, 1⟩ ⟨.natuerlich, .ja, .ja, none⟩ = some .nichtAusDiesemAbsatz ∧
    einflussFolge ⟨2026, 1, 1⟩ ⟨.juristisch, .offen, .ja, none⟩ = some .offen := by decide

theorem stichtage_entziehung :
    grundZ1 ⟨2024, 7, 22⟩ .ja .ja = none ∧ aufenthaltEntziehung ⟨2013, 12, 31⟩ .ja = none ∧
    mittelsmannFolge ⟨2020, 7, 21⟩ ⟨true, true, true, false, none⟩ = none := by decide

/-- **Jede Funktion antwortet ab ihrer Fassung.** -/
theorem beginn_je_funktion_87 :
    ((grundZ2 ⟨2024, 7, 23⟩ .abs3).isSome &&
    (grundZ2 ⟨2024, 7, 22⟩ .abs3).isNone &&
    (alsSchutzinteresseGenannt ⟨2024, 7, 23⟩ .suchtgift).isSome &&
    (grundZ3 ⟨2024, 7, 23⟩ .ja .ja false).isSome &&
    (grundZ3a ⟨2024, 7, 23⟩ .andere false).isSome &&
    (grundZ4 ⟨2024, 7, 23⟩ true .ja).isSome &&
    (grundAbsicherung ⟨2024, 7, 23⟩ .z5 ⟨true, false⟩).isSome &&
    (grundZ4d ⟨2024, 7, 23⟩ true false false).isSome &&
    (grundZ6 ⟨2024, 7, 23⟩ ⟨true, false, false⟩).isSome &&
    (entziehungFolge ⟨2024, 7, 23⟩ .z1 .ja ⟨false, false, .nein⟩ none).isSome &&
    (widerrufGeschaeftsfuehrer ⟨2024, 7, 23⟩ .aufenthalt).isSome &&
    (weiterNachWiderruf ⟨2024, 7, 23⟩ ⟨2024, 7, 23⟩ true false).isSome &&
    (einflussFolge ⟨2024, 7, 23⟩ ⟨.juristisch, .ja, .ja, none⟩).isSome &&
    (aufenthaltEntziehung ⟨2014, 1, 1⟩ .ja).isSome &&
    (nichtausuebungEntziehung ⟨2014, 1, 1⟩ ⟨⟨2010, 1, 1⟩, none, true, none, none, none⟩).isSome &&
    (unbekannterAufenthalt ⟨2014, 1, 1⟩ ⟨2010, 1, 1⟩ true).isSome &&
    (industrieEntziehung ⟨2014, 1, 1⟩ true false).isSome &&
    (mittelsmannFolge ⟨2020, 7, 22⟩ ⟨true, true, true, false, none⟩).isSome) = true := by decide +kernel

/-- **Grenzfälle zu § 87 Abs 1 Z 4 und 6, § 88 Abs 2, §§ 89 und 91.** -/
theorem grenzfaelle_87 :
    (decide (grundZ4 ⟨2024, 7, 23⟩ true .ja = some .ja) &&
    decide (grundZ4 ⟨2024, 7, 23⟩ false .ja = some .nein) &&
    decide (grundZ6 ⟨2024, 7, 23⟩ ⟨true, false, false⟩ = some true) &&
    decide (grundZ6 ⟨2024, 7, 23⟩ ⟨false, true, false⟩ = some true) &&
    decide (nichtausuebungEntziehung ⟨2026, 6, 1⟩ ⟨⟨2025, 1, 1⟩, some ⟨2020, 1, 1⟩, true, none, none, none⟩ = some .nichtAusDiesemAbsatz) &&
    decide (mittelsmannFolge ⟨2024, 7, 23⟩ ⟨true, true, false, false, none⟩ = some .nichtAusDiesemAbsatz) &&
    decide (mittelsmannFolge ⟨2024, 7, 23⟩ ⟨true, false, true, false, none⟩ = some .nichtAusDiesemAbsatz) &&
    decide (einflussFolge ⟨2024, 7, 23⟩ ⟨.juristisch, .nein, .ja, none⟩ = some .nichtAusDiesemAbsatz)) = true := by decide +kernel

/-- **Am Tag vor der Fassung des § 87 gibt es keine Antwort.** -/
theorem vorher_keine_antwort_87 :
    ((alsSchutzinteresseGenannt ⟨2024, 7, 22⟩ .suchtgift).isNone &&
    (grundZ3 ⟨2024, 7, 22⟩ .ja .ja false).isNone &&
    (grundZ3a ⟨2024, 7, 22⟩ .andere false).isNone &&
    (grundZ4 ⟨2024, 7, 22⟩ true .ja).isNone &&
    (grundAbsicherung ⟨2024, 7, 22⟩ .z5 ⟨true, false⟩).isNone &&
    (grundZ4d ⟨2024, 7, 22⟩ true false false).isNone &&
    (grundZ6 ⟨2024, 7, 22⟩ ⟨true, false, false⟩).isNone &&
    (entziehungFolge ⟨2024, 7, 22⟩ .z1 .ja ⟨false, false, .nein⟩ none).isNone &&
    (widerrufGeschaeftsfuehrer ⟨2024, 7, 22⟩ .aufenthalt).isNone &&
    (weiterNachWiderruf ⟨2024, 7, 22⟩ ⟨2024, 7, 22⟩ true false).isNone &&
    (einflussFolge ⟨2024, 7, 22⟩ ⟨.juristisch, .ja, .ja, none⟩).isNone) = true := by decide +kernel

end AustrianLawLean.GewO.Entziehung87
