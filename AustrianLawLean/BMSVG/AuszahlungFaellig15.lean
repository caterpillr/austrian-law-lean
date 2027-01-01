import AustrianLawLean.BMSVG.Abfertigung
import AustrianLawLean.BMSVG.KassenAuswahl9
import AustrianLawLean.BMSVG.GeltungBegriffe2
import AustrianLawLean.Grundlagen.Fassungsstichtag

/-!
# Verfügung, Fälligkeit und Mindestanspruch (§§ 15 bis 17, 24 Abs 1, Teile des § 14 BMSVG)

Fassung: RIS, geltende Fassung vom 27. Dezember 2026, CC BY 4.0, BMSVG (Gesetzesnummer `20002088`): § 14 (`NOR40270655`), § 15 (`NOR40227694`), § 16 (`NOR40227695`), § 17 (`NOR40168637`), § 24 (`NOR40263086`).

Zitate:
* **§ 15 BMSVG** (`NOR40227694`):
  * § 15: „Die Höhe der Abfertigung ergibt sich aus der Abfertigungsanwartschaft zum Ende jenes Monats, zu dem ein Anspruch gemäß § 16 ermittelt wurde, einschließlich einer allfälligen Garantieleistung gemäß § 24 bei Verfügung gemäß § 17 Abs. 1 Z 1, 3 und 4, Abs. 2a oder Abs. 3.“
* **§ 16 BMSVG** (`NOR40227695`):
  * § 16 Abs 1 Satz 1: „Die Abfertigung ist am Ende des zweitfolgenden Kalendermonats nach der Geltendmachung des Anspruchs gemäß § 14 Abs. 6 fällig und binnen fünf Bankarbeitstagen entsprechend der Verfügung des Arbeitnehmers/der Arbeitnehmerin nach § 17 Abs. 1 Z 1, 3 oder 4 zu leisten, wobei die Frist für die Fälligkeit frühestens mit dem Ende des Tages der Beendigung des Arbeitsverhältnisses oder dem sich aus § 14 Abs. 4 oder § 17 Abs. 2a erster Satz ergebenden Zeitpunkt zu laufen beginnt.“
  * § 16 Abs 1 Satz 2: „Abweichend vom ersten Satz kann die Frist für die Fälligkeit verkürzt werden, wenn die Beiträge gemäß § 27 Abs. 8 abgeführt wurden.“
  * § 16 Abs 1 Satz 3: „Nach einer Auszahlung auf Grund einer Verfügung gemäß § 17 Abs. 1 Z 1, 3 oder 4 oder einer Auszahlung nach § 17 Abs. 3 hervorkommende, noch zu dieser Abfertigungsanwartschaft gehörige Beträge sind als Nachtragszahlung unverzüglich fällig.“
  * § 16 Abs 1 Satz 4: „Änderungen der monatlichen Bemessungsgrundlage innerhalb von zwölf Monaten nach Beendigung des Arbeitsverhältnisses begründen bei einer Verfügung gemäß § 17 Abs. 1 Z 1, 3 oder 4 oder nach Auszahlungen nach § 17 Abs. 3 eine Rückzahlungsverpflichtung des/der Anwartschaftsberechtigten, sofern § 69 ASVG nicht zur Anwendung kommt.“
  * § 16 Abs 1 Satz 5: „Rückzahlungen des/der Anwartschaftsberechtigten, die gemäß § 69 ASVG nicht mehr an den/die Arbeitgeber/in zurückzuzahlen sind, sind den Veranlagungserträgen nach § 14 Abs. 8 zuzuweisen.“
  * § 16 Abs 2 Satz 1: „Der Anwartschaftsberechtigte kann die BV-Kasse einmalig anweisen, die Durchführung von Verfügungen nach § 17 Abs. 1 Z 1, 3 oder 4 oder Abs. 2a ein bis sechs ganze Monate nach Fälligkeit gemäß Abs. 1 erster Satz vorzunehmen.“
  * § 16 Abs 2 Satz 2: „An eine solche Anweisung ist die BV-Kasse nur dann gebunden, wenn sie spätestens 14 Tage vor der Auszahlung gemäß Abs. 1 bei ihr einlangt.“
  * § 16 Abs 2 Satz 3: „Im Aufschubzeitraum ist die Abfertigung im Rahmen der Veranlagungsgemeinschaft weiter zu veranlagen.“
  * § 16 Abs 2 Satz 4: „Mit dem Ende des letzten vollen Monats des Aufschubzeitraumes ist eine ergänzende Ergebniszuweisung vorzunehmen.“
* **§ 17 BMSVG** (`NOR40168637`):
  * § 17 Abs 1 Satz 1: „Nach Beendigung des Arbeitsverhältnisses kann der Anwartschaftsberechtigte, ausgenommen in den in § 14 Abs. 2 genannten Fällen,“
  * § 17 Abs 1 Z 1: „die Auszahlung der gesamten Abfertigung als Kapitalbetrag verlangen;“
  * § 17 Abs 1 Z 2: „die Weiterveranlagung der gesamten Abfertigung bis zum Vorliegen der Voraussetzungen des Abs. 3 weiterhin in der BV-Kasse verlangen;“
  * § 17 Abs 1 Z 3: „die Übertragung der gesamten Abfertigung in die BV-Kasse des neuen Arbeitgebers oder in eine für die Selbständigenvorsorge ausgewählte BV-Kasse verlangen;“
  * § 17 Abs 1 Z 4 Satz 1: „die Überweisung der gesamten Abfertigung“
  * § 17 Abs 1 Z 4 lit a: „an ein Versicherungsunternehmen, bei dem der Arbeitnehmer bereits Versicherter im Rahmen einer betrieblichen Kollektivversicherung (§ 93 des Versicherungsaufsichtsgesetzes 2016 – VAG 2016, BGBl. I Nr. 34/2015) ist oder an ein Versicherungsunternehmen seiner Wahl als Einmalprämie für eine vom Anwartschaftsberechtigten nachweislich abgeschlossene Pensionszusatzversicherung (§ 108b des Einkommensteuergesetzes 1988 – EStG 1988, BGBl. Nr. 400) oder“
  * § 17 Abs 1 Z 4 lit b: „an eine Pensionskasse oder an eine Einrichtung im Sinne des § 5 Z 4 des Pensionskassengesetzes (PKG), BGBl. Nr. 281/1990, bei der der Anwartschaftsberechtigte bereits Berechtigter im Sinne des § 5 PKG ist, als Beitrag gemäß § 15 Abs. 3 Z 10 PKG oder an eine Einrichtung der zusätzlichen Pensionsversicherung nach § 479 ASVG, in der der Anwartschaftsberechtige versichert ist,“
  * § 17 Abs 1 Z 4 Schlussteil: „verlangen.“
  * § 17 Abs 2 Satz 1: „Gibt der Anwartschaftsberechtigte die Erklärung über die Verwendung des Abfertigungsbetrages nicht binnen sechs Monaten nach Beendigung des Arbeitsverhältnisses oder nach den sich aus § 14 Abs. 4 Z 2 oder 3 ergebenden Zeitpunkten ab, ist der Abfertigungsbetrag weiter zu veranlagen.“
  * § 17 Abs 2 Satz 2: „Im Falle eines innerhalb der Verfügungsfrist eingeleiteten arbeitsgerichtlichen Verfahrens über abfertigungsrelevante Umstände (etwa Entgeltansprüche oder die Art der Beendigung des Arbeitsverhältnisses) kann der Arbeitnehmer entweder innerhalb der Frist nach dem ersten Satz oder innerhalb von sechs Monaten nach dem Eintritt der Rechtskraft des Gerichtsurteils verfügen.“
  * § 17 Abs 2a Satz 1: „Der Anwartschaftsberechtigte kann, auch wenn die Voraussetzungen des § 14 Abs. 2 für eine Verfügung über die Abfertigung nicht vorliegen, sowie nach einer Verfügung im Sinne des Abs. 1 Z 2 (abweichend von Abs. 2) eine Verfügung über die gesamte Abfertigung in der jeweiligen BV-Kasse im Sinne des Abs. 1 Z 3 verlangen, wenn die Abfertigungsanwartschaft seit der Beendigung des Arbeitsverhältnisses mindestens drei Jahre beitragsfrei gestellt ist.“
  * § 17 Abs 2a Satz 2: „Die Verfügung kann frühestens nach dem Ablauf der Dreijahresfrist vorgenommen werden.“
  * § 17 Abs 3: „Die BV-Kasse hat nach dem Ablauf von drei Monaten ab dem Zeitpunkt der Verständigung nach § 27 Abs. 4 über die Inanspruchnahme einer Eigenpension aus der gesetzlichen Pensionsversicherung oder gleichartigen Rechtsvorschriften der Mitgliedstaaten des Europäischen Wirtschaftsraumes durch den Anwartschaftsberechtigten die Abfertigung als Kapitalbetrag zum Ende des Folgemonats (Fälligkeit der Abfertigung) auszuzahlen, sofern der Anwartschaftsberechtigte nicht vorher über die Abfertigung verfügt hat.“
* **§ 17 BMSVG ab 1. Jänner 2028** (`NOR40280896`):
  * § 17 Abs 1 Z 4 lit a: „an ein Versicherungsunternehmen, bei dem der Arbeitnehmer bereits Versicherter im Rahmen einer betrieblichen Kollektivversicherung (§ 93 des Versicherungsaufsichtsgesetzes 2016 – VAG 2016, BGBl. I Nr. 34/2015) ist oder an ein Versicherungsunternehmen seiner Wahl als Einmalprämie für eine vom Anwartschaftsberechtigten im Verfügungszeitpunkt bereits nachweislich abgeschlossene Pensionszusatzversicherung (§ 108b des Einkommensteuergesetzes 1988 – EStG 1988, BGBl. Nr. 400) oder als Einmalprämie in eine im Verfügungszeitpunkt bereits nachweislich abgeschlossene Lebensversicherung oder“
* **§ 24 BMSVG** (`NOR40263086`):
  * § 24 Abs 1 Satz 1: „In den Fällen des § 14 Abs. 5 und § 17 Abs. 1 Z 1, 3 und 4, Abs. 2a sowie Abs. 3 beträgt der Mindestanspruch des Anwartschaftsberechtigten gegenüber der BV-Kasse“
  * § 24 Abs 1 Z 1: „die Summe der dieser BV-Kasse zugeflossenen Abfertigungsbeiträge zuzüglich“
  * § 24 Abs 1 Z 2: „einer allenfalls übertragenen Altabfertigungsanwartschaft sowie“
  * § 24 Abs 1 Z 3: „der allenfalls aus einer anderen BV-Kasse übertragenen Abfertigungsanwartschaft.“
  * § 24 Abs 1 Schlussteil: „Bei Übertragung einer Abfertigungsanwartschaft gemäß § 12 Abs. 3 erhöht sich der Mindestanspruch gegenüber der neuen BV-Kasse im Ausmaß der der übertragenden BV-Kasse zugeflossenen Abfertigungsbeiträge.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. § 14 (`NOR40270655`) siehe
auch `BMSVG.Abfertigung`.

## Übergangsregeln

* § 73 Abs 26: § 16 Abs 1 und § 14 Abs 8, 9 in der Fassung BGBl. I Nr. 79/2015 ab 1. Jänner 2019,
  § 16 für Beitragszeiträume nach dem 31. Dezember 2018. Für frühere Tage geben `faelligAm`,
  `zahlungBis`, `rueckzahlungspflicht` und `zuweisungAnErtraege` `offen` (die Vorfassungen sind nicht
  gelesen).
* § 73 Abs 13: § 14 Abs 5 in der Fassung BGBl. I Nr. 135/2009 ab 1. Jänner 2010; für einen
  früheren Todestag geben die Funktionen zum Todesfall `offen`.

* § 73 Abs 43 (BGBl. I Nr. 88/2026): Ab 1. Jänner 2028 nennt § 17 Abs 1 Z 4 lit a zusätzlich die
  Einmalprämie in eine schon abgeschlossene Lebensversicherung (`NOR40280896`); `zielZulaessig`
  rechnet nach dem Tag der Verfügung. Der neue § 17 Abs 4 (Standardprodukt) steht in
  `PKG.Standardprodukt`.

## Rechtsprechung

Abgefragt am 27. Dezember 2026. OGH (Justiz), Normsuchen: `BMSVG §14` und `BMVG §14` je 0, `BMSVG
§16` 0, `BMSVG §17` 2, `BMVG §17` 0, `BMSVG §24` 2, `BMSVG §15` 0 Treffer. VwGH: Suche `BMSVG`, 26
Treffer (20 Rechtssätze gelesen); VfGH 4. Entscheidungstextsuchen `Abfertigung neu Fälligkeit BV-Kasse` und
`BMSVG Anwartschaftsberechtigte Ehegatte Verlassenschaft`: je 0 Treffer.

* OGH **RS0128484** (`ECLI:AT:OGH0002:2012:RS0128484`, 9ObA120/12f; 2012-11-26): »Bei einer nach
  § 17 Abs 1 Z 1 BMSVG ausbezahlten Abfertigung kommt im Falle einer nachträglichen Korrektur des
  Beitragsgrundlagennachweises durch den Arbeitgeber eine Rückforderung nach § 107 ASVG nicht in
  Betracht; vielmehr ist der Rückforderungsanspruch nach allgemeinen arbeitsrechtlichen Kriterien zu
  beurteilen, insbesondere im Hinblick auf einen gutgläubigen Verbrauch.«
* OGH **RS0132120** (`ECLI:AT:OGH0002:2018:RS0132120`, 6Ob76/18x; 2018-05-24): zu § 17: Eine
  Auszahlung muss der Unterhaltspflichtige nur bei einer Notlage der Familie verlangen
  (Anspannung).
* OGH **RS0134053** (`ECLI:AT:OGH0002:2022:RS0134053`, 8ObA96/21g; 2022-02-22): Maßgeblich sind die
  der BV-Kasse zugeflossenen Beiträge (Zuflussprinzip).
* OGH **RS0130115** (`ECLI:AT:OGH0002:2015:RS0130115`, 3Ob192/14b; 2015-04-21): zur Kapitalgarantie
  beim Wechsel der BV-Kasse (§ 24).
* VfGH **G103/2018** (`ECLI:AT:VFGH:2018:G103.2018`; 2018-12-03): Die dreimonatige Frist des § 14
  Abs 5 ist verfassungsgemäß; die Abfertigung verfällt nicht, sondern geht in den Nachlass.
* VfGH **G18/2012** (`ECLI:AT:VFGH:2013:G18.2012`; 2013-12-04): Antrag gegen den letzten Satz des
  § 24 Abs 1 zurückgewiesen.
* VwGH **Ro 2024/08/0002** (`ECLI:AT:VWGH:2025:RO2024080002.J05`; 2025-06-30): Streit über
  Leistungen der BV-Kasse ist eine Arbeitsrechtssache.

## Spannungen

### § 15 und § 24 Abs 1: Garantie bei Tod
**Art:** Wortlaut
§ 24 Abs 1 nennt den Todesfall (§ 14 Abs 5) unter den Fällen mit Mindestanspruch; die Aufzählung der
Garantie in § 15 nennt ihn nicht. Das Modell folgt § 24 (`garantiert`).

### § 16 Abs 1 Satz 4: Rückforderung nach nachträglicher Korrektur
**Art:** Novelle
RS0128484 (2012) lehnt eine Rückforderung nach § 107 ASVG ab. § 16 Abs 1 Satz 4 ordnet für
Änderungen innerhalb von zwölf Monaten nach der Beendigung eine Rückzahlungspflicht an. Der
Rechtssatz stammt aus der Zeit davor; ob er daneben noch gilt, ist hier nicht entschieden.

## Befunde

* **Die Auszahlung ist nicht sofort (`bmsvg_faelligkeit_beispiel`):** Fällig ist am Ende des
  zweitfolgenden Monats nach der Geltendmachung, dann folgen fünf Bankarbeitstage.
* **Verfahren vor dem Arbeitsgericht (`bmsvg_verfahren_verlaengert`).**
* **Weiterveranlagung hat keine Garantie (`bmsvg_garantie_nur_bei_ausscheiden`).**

**Annahmen:** Beträge in Cent. Ob ein Anspruch zu einem Beitragszeitraum vor 2019 gehört, sagt die
Eingabe. Die Fristen des § 14 Abs 5 und § 17 enden mit dem entsprechenden
Monatstag; bei Fristen, die der Anwartschaftsberechtigte wahren muss, rückt ein freier letzter Tag
(`inFrist`). Bankarbeitstage sind Montag bis Freitag ohne die eingegebenen Feiertage. Beim Wechsel
der BV-Kasse nach § 12 zählen die bei der alten Kasse zugeflossenen Beiträge (§ 24 Abs 1
Schlussteil), nicht zusätzlich der übertragene Betrag. Ein früher übertragener Altabfertigungsbetrag
fällt dabei aus der Garantie (Lesart, `mindestNachWechselCent`). Für freie Dienstverhältnisse gilt
§ 14 Abs 2 Z 4 letzter Satz nicht (`BMSVG.GeltungBegriffe2.anwendbar`), siehe `beitragsmonate`.

## Nicht modelliert


* @nicht-modelliert p16/abs1/satz2: Verkürzung der Fälligkeit bei Abfuhr nach § 27 Abs 8.
* @nicht-modelliert p14/abs3: Aufschub der Verfügung bis zu einem späteren Anspruch; das
  Grundmodul gibt dafür die Weiterveranlagung, gerechnet wird der spätere Anspruch nicht mit.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14 bis 17, 24 Abs 1 BMSVG | `bmsvg_faelligkeit_beispiel`, `bmsvg_garantie_nur_bei_ausscheiden`, `bmsvg_verfahren_verlaengert`, `bmsvg_wechsel_lesarten`, `bmsvg_stichtage_offen`, `bmsvg_lebensversicherung_ab_2028`

namespace AustrianLawLean.BMSVG.AuszahlungFaellig15

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)
open AustrianLawLean.BMSVG.Abfertigung (Beendigung Lage)
open AustrianLawLean.Grundlagen.Fassungsstichtag (seit abStichtag)
open AustrianLawLean.BMSVG.KassenAuswahl9 (monatsEndeNach)

/-- Der Anlass, aus dem über die Abfertigung verfügt wird. -/
inductive Anlass where
  | auszahlung
  | weiterveranlagung
  | uebertragung
  | ueberweisung
  | nachDreiJahren
  | pension
  | tod
  deriving DecidableEq, Repr

/-- § 24 Abs 1 Satz 1: Mindestanspruch in den Fällen § 14 Abs 5, § 17 Abs 1 Z 1, 3 und 4, Abs 2a und
    Abs 3; nicht bei der Weiterveranlagung (Z 2).
    @key p24/abs1/satz1 -/
def garantiert : Anlass → Bool
  | .weiterveranlagung => false
  | _ => true

/-- § 24 Abs 1 Z 1 bis 3: Mindestanspruch aus zugeflossenen Beiträgen, übertragener Altabfertigung
    und aus einer anderen Kasse übertragener Anwartschaft.
    @key p24/abs1/z1
    @key p24/abs1/z2
    @key p24/abs1/z3 -/
def mindestanspruchCent (beitraegeZugeflossen altabfertigung uebertragen : Nat) : Nat :=
  beitraegeZugeflossen + altabfertigung + uebertragen

/-- § 24 Abs 1 Schlussteil: Nach einem Wechsel der Kasse (§ 12 Abs 3) zählen gegen die neue Kasse
    auch die der alten zugeflossenen Beiträge. **Lesart:** Gezählt werden die neuen und die alten
    Beiträge, nicht der übertragene Betrag. Ein früher übertragener Altabfertigungsbetrag (Z 2) fällt
    damit aus der Garantie, obwohl der Schlussteil den Anspruch nur „erhöht“; nach der anderen Lesart
    bliebe er darin (`bmsvg_wechsel_lesarten`).
    @key p24/abs1/s1 -/
def mindestNachWechselCent (neueBeitraege alteZugeflosseneBeitraege : Nat) : Nat :=
  neueBeitraege + alteZugeflosseneBeitraege

/-- § 15: Die Anwartschaft zählt zum Ende des Monats, zu dem der Anspruch nach § 16 ermittelt
    wurde.
    @key p15/t1 -/
def ermittlungsStichtag (ermittelt : Datum) : Datum := monatsEndeNach ermittelt 0

/-- § 15: Höhe der Abfertigung ist die Anwartschaft zum Ende des Monats der Ermittlung, mit
    allfälliger Garantie (§ 24); bei Weiterveranlagung ohne sie.
    @key p15/t1 -/
def hoeheCent (a : Anlass) (anwartschaft mindest : Nat) : Nat :=
  if garantiert a then max anwartschaft mindest else anwartschaft

/-- Beginn der Fälligkeitsfrist: die Geltendmachung, frühestens aber der Tag der Beendigung (oder
    der spätere Zeitpunkt nach § 14 Abs 4 oder § 17 Abs 2a). -/
def fristBeginn (geltendmachung frueheste : Datum) : Datum :=
  if Datum.lt geltendmachung frueheste then frueheste else geltendmachung

/-- § 73 Abs 26: § 16 Abs 1 in der geltenden Fassung gilt für Beitragszeiträume nach dem 31.
    Dezember 2018. -/
def fassung16Ab : Datum := ⟨2019, 1, 1⟩

/-- § 16 Abs 1 Satz 1: fällig am Ende des zweitfolgenden Kalendermonats (`none`: Beitragszeitraum vor
    2019, Vorfassung nicht gelesen).
    @key p16/abs1/satz1 -/
def faelligAm (beitragszeitraum geltendmachung frueheste : Datum) : Option Datum :=
  abStichtag fassung16Ab beitragszeitraum (monatsEndeNach (fristBeginn geltendmachung frueheste) 2)

/-- § 16 Abs 1 Satz 1: Leistung binnen fünf Bankarbeitstagen nach der Fälligkeit (`none`: vor 2019
    galt eine andere Zahlungsfrist).
    @key p16/abs1/satz1 -/
def zahlungBis (beitragszeitraum : Datum) (feiertage : List Datum) (faellig : Datum) : Option Datum :=
  abStichtag fassung16Ab beitragszeitraum (ESAEG.Erstattung.plusArbeitstage feiertage 5 faellig)

/-- § 16 Abs 1 Satz 3: Nachträglich hervorkommende Beträge sind unverzüglich fällig.
    @key p16/abs1/satz3 -/
def nachtragSofortFaellig (spaeterHervorgekommen : Bool) : Wertung :=
  if spaeterHervorgekommen then .ja else .offen

/-- § 16 Abs 1 Satz 4: Rückzahlung, wenn sich die Bemessungsgrundlage binnen zwölf Monaten nach der
    Beendigung zum Nachteil ändert, bei Verfügung nach Z 1, 3, 4 oder Auszahlung nach Abs 3, und
    § 69 ASVG nicht anwendbar ist. Vor der Beendigung liegende Änderungen zählen nicht; ob der Tag der
    Beendigung selbst zählt, ist eine Lesart (er zählt hier nicht: „nach Beendigung“).
    @key p16/abs1/satz4 -/
def rueckzahlungspflicht (a : Anlass) (zuVielGezahlt paragraph69 : Bool)
    (beitragszeitraum beendigung aenderung : Datum) : Wertung :=
  seit fassung16Ab beitragszeitraum <|
    if paragraph69 then .nein
    else if a = .weiterveranlagung || a = .tod || a = .nachDreiJahren then .offen
    else if zuVielGezahlt && Datum.lt beendigung aenderung && Datum.le aenderung (beendigung.plusMonate 12)
    then .ja else .offen

/-- § 16 Abs 1 Satz 5: Rückzahlungen, die nach § 69 ASVG nicht an den Arbeitgeber zurückgehen, sind
    den Veranlagungserträgen zuzuweisen.
    @key p16/abs1/satz5 -/
def rueckzahlungZuErtraegen (nichtAnArbeitgeber : Bool) : Wertung :=
  if nichtAnArbeitgeber then .ja else .offen

/-- § 16 Abs 2 Satz 1 und 2: Aufschub um ein bis sechs ganze Monate, einmalig, bei Z 1, 3, 4 und
    Abs 2a; die Anweisung muss spätestens 14 Tage vor der Auszahlung einlangen.
    @key p16/abs2/satz1
    @key p16/abs2/satz2 -/
def aufschubWirksam (a : Anlass) (monate : Nat) (erstmals : Bool) (einlangen auszahlung : Datum) :
    Wertung :=
  if a = .weiterveranlagung || a = .pension || a = .tod then .nein
  else Wertung.ofBool (erstmals && decide (1 ≤ monate ∧ monate ≤ 6) &&
    Datum.le (einlangen.plusTage 14) auszahlung)

/-- § 16 Abs 2 Satz 3 und 4: Im Aufschub wird weiter veranlagt; am Ende des letzten vollen Monats
    ergänzende Ergebniszuweisung.
    @key p16/abs2/satz3
    @key p16/abs2/satz4 -/
def ergebniszuweisungNachAufschub (faellig : Datum) (monate : Nat) : Datum := monatsEndeNach faellig monate

/-- § 17 Abs 1 Z 4: die Empfänger der Überweisung. Die Lebensversicherung (jede, die nicht schon
    Pensionszusatzversicherung nach § 108b EStG ist) steht erst in der Fassung ab 1. Jänner 2028 darin. -/
inductive Ziel where
  | kollektivversicherung
  | pensionszusatzversicherung
  | lebensversicherung
  | pensionskasse
  | zusatzpensionAsvg
  deriving DecidableEq, Repr

/-- Beginn der Neufassung des § 17 Abs 1 Z 4 lit a (§ 73 Abs 43, BGBl. I Nr. 88/2026). -/
def lebensversicherungAb : Datum := ⟨2028, 1, 1⟩

/-- § 17 Abs 1 Z 4 lit a und b: Bestehende Kollektivversicherung, Pensionskasse oder
    Zusatzpensionsversicherung nur, wenn man dort schon versichert oder berechtigt ist; die
    Pensionszusatzversicherung muss nachweislich abgeschlossen sein (ab 2028: „im Verfügungszeitpunkt
    bereits“). Die Einmalprämie in eine andere Lebensversicherung kann erst ab 2028 verlangt werden,
    auch nur bei schon abgeschlossener. Maßgeblich ist nach Lesart der Tag der Verfügung
    (§ 73 Abs 43 hat keine Übergangsregel). `abgeschlossen` meint den Stand an diesem Tag.
    @key p17/abs1/z4/satz1
    @key p17/abs1/z4/lita
    @key p17/abs1/z4/litb
    @key p17/abs1/z4/s1 -/
def zielZulaessig (verfuegungAm : Datum) (z : Ziel) (dortSchonBerechtigtOderVersichert abgeschlossen : Bool) :
    Wertung :=
  match z with
  | .pensionszusatzversicherung => Wertung.ofBool abgeschlossen
  | .lebensversicherung => Wertung.ofBool (abgeschlossen && !verfuegungAm.lt lebensversicherungAb)
  | _ => Wertung.ofBool dortSchonBerechtigtOderVersichert

/-- § 17 Abs 1 Satz 1 und Z 1 bis 3, § 14 Abs 2 und 4a: die Verfügungen, gerechnet im Grundmodul
    (`Abfertigung.moeglicheVerfuegungen`); § 14 Abs 4a (`Lage.pensionsfall`) beschränkt auf
    Auszahlung und Überweisung, ohne die Voraussetzungen des Abs 2.
    @key p17/abs1/satz1
    @key p17/abs1/z1
    @key p17/abs1/z2
    @key p17/abs1/z3
    @key p14/abs4a/satz1
    @key p14/abs4a/satz2 -/
def verfuegungen (l : Lage) : List Abfertigung.Verfuegung := Abfertigung.moeglicheVerfuegungen l

/-- § 14 Abs 2 Z 2 und 3 und Z 4 Satz 1, Abs 4 Z 1 und 3: der Ausschluss und die Ausnahmen, wie im
    Grundmodul gerechnet.
    @key p14/abs1
    @key p14/abs2/satz1
    @key p14/abs2/z1
    @key p14/abs2/z2
    @key p14/abs2/z3
    @key p14/abs4/z2
    @key p14/abs4/satz1
    @key p14/abs4/z1
    @key p14/abs4/z3 -/
def ohneVoraussetzungen (l : Lage) : Bool := Abfertigung.ausschluss l && !Abfertigung.ausnahmeAbs4 l

/-- § 14 Abs 2 Z 4 Satz 1: Beginnt nach dieser Verfügung die Zählung der 36 Beitragsmonate neu?
    Ausgenommen sind Weiterveranlagung (Z 2), Übertragung (Z 3) und die nach Abs 2a; nach Auszahlung
    und Überweisung ja. Zur Auszahlung der Kasse bei Pension (§ 17 Abs 3) und zum Tod sagt die
    Stelle nichts.
    @key p14/abs2/z4/satz1 -/
def setztZaehlungNeu : Anlass → Wertung
  | .auszahlung | .ueberweisung => .ja
  | .weiterveranlagung | .uebertragung | .nachDreiJahren => .nein
  | .pension | .tod => .offen

/-- Zeiten eines Arbeitsverhältnisses für die 36 Beitragsmonate. `weiterAufrecht`: bei
    Geltendmachung noch aufrecht; `nachEnde`: Monate nach der Beendigung, die durch
    Kündigungsentschädigung, Urlaubsersatzleistung oder Entgeltfortzahlung belegt sind. -/
structure Zeit where
  monate : Nat
  weiterAufrecht : Bool
  nachEnde : Nat
  deriving DecidableEq, Repr

/-- § 14 Abs 2 Z 4 Sätze 2 bis 4: über alle Arbeitgeber zusammen, ohne noch aufrechte
    Arbeitsverhältnisse, mit den Zeiten nach der Beendigung. Der letzte Satz (Zeiten nach der
    Beendigung) gilt nicht für freie Dienstverhältnisse (§ 1 Abs 1a Z 2,
    `GeltungBegriffe2.anwendbar`); dort gibt die Eingabe `nachEnde` 0 an.
    @key p14/abs2/z4/satz2
    @key p14/abs2/z4/satz3
    @key p14/abs2/z4/satz4 -/
def beitragsmonate (zeiten : List Zeit) : Nat :=
  zeiten.foldr (fun z s => if z.weiterAufrecht then s else s + z.monate + z.nachEnde) 0

/-- § 73 Abs 13: § 14 Abs 5 in der geltenden Fassung ab 1. Jänner 2010. -/
def fassung145Ab : Datum := ⟨2010, 1, 1⟩

/-- Welche Personen die Abfertigung nach dem Tod bekommen. -/
inductive Nachfolge where
  | angehoerige
  | verlassenschaft
  | offen
  deriving DecidableEq, Repr

/-- Wer nach dem Tod der Person in Betracht kommt. -/
inductive Angehoerig where
  | ehegatte
  | eingetragenerPartner
  | kind
  | lebensgefaehrte
  deriving DecidableEq, Repr

/-- § 14 Abs 5 Satz 1 und 2: direkt bezugsberechtigt (nur Auszahlung) sind Ehegatte, eingetragener
    Partner und Kinder, für die beim Tod Familienbeihilfe bezogen wird; Lebensgefährten nennt die
    Stelle nicht. Vor dem 1. Jänner 2010 (`todestag`) offen.
    @key p14/abs5/satz1
    @key p14/abs5/satz2 -/
def direktBerechtigt (todestag : Datum) (a : Angehoerig) (familienbeihilfeBeimTod : Bool) : Wertung :=
  seit fassung145Ab todestag <|
    match a with
    | .ehegatte | .eingetragenerPartner => .ja
    | .kind => Wertung.ofBool familienbeihilfeBeimTod
    | .lebensgefaehrte => .nein

/-- § 14 Abs 5 Satz 1: „zu gleichen Teilen“, der Anteil je Berechtigten in Cent (abgerundet; `none`:
    niemand berechtigt oder Todestag vor 2010).
    @key p14/abs5/satz1 -/
def anteilCent (todestag : Datum) (abfertigungCent berechtigte : Nat) : Option Nat :=
  if berechtigte = 0 then none else abStichtag fassung145Ab todestag (abfertigungCent / berechtigte)

/-- § 14 Abs 5 Satz 6: Meldet sich niemand binnen drei Monaten, fällt sie in die Verlassenschaft.
    @key p14/abs5/satz6 -/
def nachTod (todestag : Datum) (jemandGemeldet : Bool) : Nachfolge :=
  if Datum.lt todestag fassung145Ab then .offen
  else if jemandGemeldet then .angehoerige else .verlassenschaft

/-- § 14 Abs 5 Satz 3: schriftliche Geltendmachung binnen drei Monaten ab dem Tod.
    @key p14/abs5/satz3 -/
def anspruchRechtzeitig (k : Fristkalender) (tod geltendmachung : Datum) (schriftlich : Bool) : Wertung :=
  seit fassung145Ab tod (if schriftlich then inFrist k (tod.plusMonate 3) geltendmachung else .nein)

/-- Der erste Monatsletzte nach dem Tag `ablauf`. -/
def monatsLetzterNach (ablauf : Datum) : Datum :=
  let letzter := monatsEndeNach ablauf 0
  if Datum.le letzter ablauf then monatsEndeNach ablauf 1 else letzter

/-- Ende der drei Monate ab dem Tod als Fristbaustein: ein freier letzter Tag rückt. -/
def todFristEnde (k : Fristkalender) (tod : Datum) : Grundlagen.Fristende.Ende :=
  Grundlagen.Fristende.Regel.zivilrecht.ende k (tod.plusMonate 3).toTag

/-- § 14 Abs 5 Satz 4: binnen fünf Bankarbeitstagen nach dem nächstfolgenden Monatsletzten nach Ablauf
    der (verschobenen) Frist. `none`: Todestag vor 2010, oder das Fristende ist offen (Karfreitag) und
    die beiden Enden führen zu verschiedenen Monatsletzten.
    @key p14/abs5/satz4 -/
def todAuszahlungBis (k : Fristkalender) (feiertage : List Datum) (tod : Datum) : Option Datum :=
  let e := todFristEnde k tod
  let frueh := monatsLetzterNach (Datum.ofTag e.frueh)
  let spaet := monatsLetzterNach (Datum.ofTag e.spaet)
  if frueh = spaet then
    abStichtag fassung145Ab tod (ESAEG.Erstattung.plusArbeitstage feiertage 5 frueh)
  else none

/-- § 14 Abs 5 Satz 5: Wer anspruchsberechtigt ist (`direktBerechtigt`), die Frist versäumt hat, kann
    anteilig von denen verlangen, an die schon ausgezahlt wurde. Ohne Anspruchsberechtigung sagt der
    Satz nichts, die Antwort ist `nein` nur, wenn die Berechtigung `nein` ist.
    @key p14/abs5/satz5 -/
def spaetBerechtigt (berechtigt : Wertung) (rechtzeitig ausgezahlt : Bool) : Wertung :=
  match berechtigt with
  | .nein => .nein
  | .offen => .offen
  | .ja => if !rechtzeitig && ausgezahlt then .ja else .offen

/-- § 14 Abs 6 Satz 1 und 2: Die beabsichtigte Verfügung ist schriftlich bekannt zu geben; dabei
    darf die Kasse beauftragt werden, Verfügungen über Abfertigungen aus anderen Kassen zu
    veranlassen.
    @key p14/abs6/satz1
    @key p14/abs6/satz2 -/
def erklaerungFormgerecht (schriftlich : Bool) : Wertung := Wertung.ofBool schriftlich

/-- § 14 Abs 7: Die Kasse prüft begründete Einwendungen und Urgenzen und leitet sie, wenn die
    Ursache nicht bei ihr liegt, an den Träger der Krankenversicherung.
    @key p14/abs7 -/
def anTraegerWeiter (begruendet ursacheBeiKasse : Bool) : Wertung :=
  if begruendet && !ursacheBeiKasse then .ja else .offen

/-- § 14 Abs 8 und 9: Zuweisung von Kleinstanwartschaften zu den Veranlagungserträgen: weniger als
    36 Beitragsmonate, zehn Jahre ohne Beiträge, höchstens 2,5 vH der 30-fachen Höchstbeitragsgrundlage
    (`tagesHbglCent`), keine Auszahlung verlangt und beide Aufforderungen dokumentiert. `fristAblauf`:
    Ablauf der Zehn-Jahres-Frist; vor 2019 (§ 73 Abs 26) offen.
    @key p14/abs8
    @key p14/abs9 -/
def zuweisungAnErtraege (fristAblauf : Datum) (monate anwartschaftCent tagesHbglCent : Nat)
    (zehnJahreOhneBeitraege auszahlungVerlangt beideAufforderungen : Bool) : Wertung :=
  seit fassung16Ab fristAblauf <| Wertung.ofBool (decide (monate < 36) && zehnJahreOhneBeitraege &&
    decide (anwartschaftCent ≤ 30 * tagesHbglCent * 25 / 1000) && !auszahlungVerlangt &&
    beideAufforderungen)

/-- § 14 Abs 8: Zuweisung zum letzten Tag des sechsten Monats nach Ablauf der Zehn-Jahres-Frist. -/
def zuweisungAm (zehnJahresAblauf : Datum) : Datum := monatsEndeNach zehnJahresAblauf 6

/-- § 17 Abs 2 Satz 1 und 2: Erklärung rechtzeitig? Ohne Verfahren binnen sechs Monaten
    (`Abfertigung.weiterveranlagtWeilFristVersaeumt`). Wurde innerhalb dieser Frist ein
    arbeitsgerichtliches Verfahren über abfertigungsrelevante Umstände eingeleitet, auch binnen sechs
    Monaten ab Rechtskraft; zwischen Fristablauf und Rechtskraft sagt der Wortlaut nichts, und eine
    nach Fristablauf, aber vor der Rechtskraft abgegebene Erklärung ist `offen`.
    @key p17/abs2/satz1
    @key p17/abs2/satz2 -/
def erklaerungRechtzeitig (k : Fristkalender) (beginn : Datum) (verfahren : Option Datum)
    (rechtskraft : Option Datum) (erklaertAm : Datum) : Wertung :=
  let grund := inFrist k (beginn.plusMonate 6) erklaertAm
  match verfahren with
  | none => grund
  | some e =>
    match inFrist k (beginn.plusMonate 6) e with
    | .ja =>
      match rechtskraft with
      | some r => Wertung.oder grund (if Datum.le r erklaertAm then inFrist k (r.plusMonate 6) erklaertAm else .offen)
      | none => Wertung.oder grund .offen
    | .nein => grund
    | .offen => Wertung.oder grund .offen

/-- § 17 Abs 2a: Nach drei beitragsfreien Jahren seit der Beendigung darf, auch ohne die
    Voraussetzungen des § 14 Abs 2 und nach einer Weiterveranlagung, die Übertragung in eine neue
    Kasse verlangt werden; die Verfügung geht frühestens nach Ablauf.
    @key p17/abs2a/satz1
    @key p17/abs2a/satz2 -/
def uebertragungNachDreiJahren (ende verfuegungAm : Datum) (beitragsfrei : Bool) : Wertung :=
  Wertung.ofBool (beitragsfrei && Datum.lt (ende.plusJahre 3) verfuegungAm)

/-- § 17 Abs 3: Bei Eigenpension zahlt die Kasse drei Monate nach der Verständigung zum Ende des
    Folgemonats aus, wenn nicht vorher verfügt wurde (`none`).
    @key p17/abs3 -/
def pensionsAuszahlung (verstaendigung : Datum) (vorherVerfuegt : Bool) : Option Datum :=
  if vorherVerfuegt then none else some (monatsEndeNach (verstaendigung.plusMonate 3) 1)

/-! ## Sätze und Beispiele -/

/-- Geltendmachung am 10. Juni: fällig am 31. August, gezahlt bis 7. September. Geltendmachung
    vor dem Ende des Arbeitsverhältnisses zählt ab dem Ende. -/
theorem bmsvg_faelligkeit_beispiel :
    faelligAm ⟨2026, 5, 31⟩ ⟨2026, 6, 10⟩ ⟨2026, 5, 31⟩ = some ⟨2026, 8, 31⟩ ∧
    zahlungBis ⟨2026, 5, 31⟩ [] ⟨2026, 8, 31⟩ = some ⟨2026, 9, 7⟩ ∧
    faelligAm ⟨2026, 6, 30⟩ ⟨2026, 4, 1⟩ ⟨2026, 6, 30⟩ = some ⟨2026, 8, 31⟩ := by decide +kernel

/-- Garantie gibt es bei Auszahlung, Übertragung, Überweisung, Tod; nicht bei Weiterveranlagung. -/
theorem bmsvg_garantie_nur_bei_ausscheiden :
    hoeheCent .auszahlung 9000 10000 = 10000 ∧ hoeheCent .weiterveranlagung 9000 10000 = 9000 := by decide

/-- Mit Verfahren innerhalb der Frist reicht die Erklärung binnen sechs Monaten nach der
    Rechtskraft; ohne Verfahren nicht. -/
theorem bmsvg_verfahren_verlaengert :
    erklaerungRechtzeitig argKalender ⟨2025, 1, 31⟩ (some ⟨2025, 3, 3⟩) (some ⟨2026, 3, 2⟩) ⟨2026, 9, 1⟩ = .ja ∧
    erklaerungRechtzeitig argKalender ⟨2025, 1, 31⟩ none none ⟨2026, 9, 1⟩ = .nein ∧
    erklaerungRechtzeitig argKalender ⟨2025, 1, 31⟩ (some ⟨2025, 9, 1⟩) (some ⟨2026, 3, 2⟩) ⟨2026, 9, 1⟩ = .nein := by
  decide +kernel

/-- Die zwei Lesarten beim Kassenwechsel: Mit einer früher übertragenen Altabfertigung von 5 gibt die
    gewählte Lesart 30, die Gegenlesart (der Altbetrag bleibt in der Garantie) 35. -/
theorem bmsvg_wechsel_lesarten :
    mindestNachWechselCent 10 20 = 30 ∧ mindestanspruchCent 10 5 20 = 35 := by decide

/-- Vor den Stichtagen antwortet das Modell `offen`, nie mit der geltenden Regel. -/
theorem bmsvg_stichtage_offen :
    rueckzahlungspflicht .auszahlung true false ⟨2010, 1, 31⟩ ⟨2010, 1, 31⟩ ⟨2010, 3, 1⟩ = .offen ∧
    faelligAm ⟨2018, 12, 31⟩ ⟨2019, 1, 10⟩ ⟨2018, 12, 31⟩ = none ∧
    zahlungBis ⟨2018, 12, 31⟩ [] ⟨2019, 3, 31⟩ = none ∧
    direktBerechtigt ⟨2009, 12, 31⟩ .ehegatte false = .offen ∧
    nachTod ⟨2009, 12, 31⟩ false = .offen ∧
    todAuszahlungBis argKalender [] ⟨2009, 6, 1⟩ = none := by decide +kernel

example :
    direktBerechtigt ⟨2026, 3, 1⟩ .ehegatte false = .ja ∧ direktBerechtigt ⟨2026, 3, 1⟩ .kind false = .nein ∧
    direktBerechtigt ⟨2026, 3, 1⟩ .kind true = .ja ∧ direktBerechtigt ⟨2026, 3, 1⟩ .lebensgefaehrte true = .nein ∧
    direktBerechtigt ⟨2010, 1, 1⟩ .eingetragenerPartner false = .ja ∧ garantiert .tod = true ∧
    mindestanspruchCent 10 20 30 = 60 ∧ mindestNachWechselCent 10 20 = 30 ∧
    nachtragSofortFaellig true = .ja ∧ rueckzahlungZuErtraegen true = .ja ∧
    nachTod ⟨2026, 3, 1⟩ false = .verlassenschaft ∧ nachTod ⟨2026, 3, 1⟩ true = .angehoerige ∧
    erklaerungFormgerecht false = .nein ∧ anTraegerWeiter true false = .ja ∧
    spaetBerechtigt .ja false true = .ja ∧ spaetBerechtigt .nein false true = .nein ∧
    spaetBerechtigt .offen false true = .offen ∧
    anteilCent ⟨2026, 3, 1⟩ 100 3 = some 33 ∧ anteilCent ⟨2026, 3, 1⟩ 100 0 = none ∧
    anteilCent ⟨2009, 3, 1⟩ 100 3 = none ∧
    ermittlungsStichtag ⟨2026, 6, 10⟩ = ⟨2026, 6, 30⟩ ∧
    setztZaehlungNeu .auszahlung = .ja ∧ setztZaehlungNeu .ueberweisung = .ja ∧
    setztZaehlungNeu .uebertragung = .nein ∧ setztZaehlungNeu .weiterveranlagung = .nein ∧
    setztZaehlungNeu .nachDreiJahren = .nein ∧ setztZaehlungNeu .pension = .offen ∧
    setztZaehlungNeu .tod = .offen ∧
    beitragsmonate [⟨24, false, 0⟩, ⟨10, true, 0⟩, ⟨11, false, 1⟩] = 36 ∧
    zielZulaessig ⟨2027, 1, 1⟩ .pensionskasse false false = .nein ∧
    zielZulaessig ⟨2027, 1, 1⟩ .pensionszusatzversicherung false true = .ja ∧
    verfuegungen { beendigung := .kuendigungDurchArbeitnehmer, beitragsmonate := 3,
                   pensionsfall := .nachPensionBegruendet }
      = [.auszahlung, .ueberweisungAnVersicherungOderPensionskasse] ∧
    verfuegungen { beendigung := .tod, beitragsmonate := 3, pensionsfall := .nachPensionBegruendet } = [.auszahlung] ∧
    ohneVoraussetzungen { beendigung := .entlassungVerschuldet, beitragsmonate := 99, pensionsfall := .keiner } = true := by
  decide

example :
    rueckzahlungspflicht .auszahlung true false ⟨2026, 1, 31⟩ ⟨2026, 1, 31⟩ ⟨2027, 1, 31⟩ = .ja ∧
    rueckzahlungspflicht .auszahlung true true ⟨2026, 1, 31⟩ ⟨2026, 1, 31⟩ ⟨2026, 2, 1⟩ = .nein ∧
    rueckzahlungspflicht .auszahlung true false ⟨2026, 1, 31⟩ ⟨2026, 1, 31⟩ ⟨2027, 2, 1⟩ = .offen ∧
    rueckzahlungspflicht .auszahlung true false ⟨2026, 1, 31⟩ ⟨2026, 1, 31⟩ ⟨2020, 1, 1⟩ = .offen ∧
    rueckzahlungspflicht .auszahlung true false ⟨2026, 1, 31⟩ ⟨2026, 1, 31⟩ ⟨2026, 1, 31⟩ = .offen ∧
    rueckzahlungspflicht .auszahlung true false ⟨2026, 1, 31⟩ ⟨2026, 1, 31⟩ ⟨2026, 2, 1⟩ = .ja ∧
    aufschubWirksam .auszahlung 6 true ⟨2026, 8, 17⟩ ⟨2026, 8, 31⟩ = .ja ∧
    aufschubWirksam .auszahlung 6 true ⟨2026, 8, 18⟩ ⟨2026, 8, 31⟩ = .nein ∧
    aufschubWirksam .auszahlung 7 true ⟨2026, 8, 1⟩ ⟨2026, 8, 31⟩ = .nein ∧
    aufschubWirksam .pension 2 true ⟨2026, 8, 1⟩ ⟨2026, 8, 31⟩ = .nein ∧
    ergebniszuweisungNachAufschub ⟨2026, 8, 31⟩ 2 = ⟨2026, 10, 31⟩ ∧
    zuweisungAnErtraege ⟨2030, 3, 15⟩ 20 100000 6000 true false true = .nein ∧
    zuweisungAnErtraege ⟨2030, 3, 15⟩ 20 4000 6000 true false true = .ja ∧
    zuweisungAnErtraege ⟨2030, 3, 15⟩ 20 4000 6000 true true true = .nein ∧
    zuweisungAnErtraege ⟨2018, 12, 31⟩ 20 4000 6000 true false true = .offen ∧
    zuweisungAm ⟨2030, 3, 15⟩ = ⟨2030, 9, 30⟩ ∧
    uebertragungNachDreiJahren ⟨2023, 5, 31⟩ ⟨2026, 5, 31⟩ true = .nein ∧
    uebertragungNachDreiJahren ⟨2023, 5, 31⟩ ⟨2026, 6, 1⟩ true = .ja ∧
    pensionsAuszahlung ⟨2026, 3, 10⟩ false = some ⟨2026, 7, 31⟩ ∧ pensionsAuszahlung ⟨2026, 3, 10⟩ true = none ∧
    anspruchRechtzeitig argKalender ⟨2026, 3, 16⟩ ⟨2026, 6, 16⟩ true = .ja ∧
    anspruchRechtzeitig argKalender ⟨2026, 3, 16⟩ ⟨2026, 6, 17⟩ true = .nein ∧
    anspruchRechtzeitig argKalender ⟨2009, 3, 16⟩ ⟨2009, 4, 1⟩ true = .offen ∧
    todAuszahlungBis argKalender [] ⟨2026, 3, 16⟩ = some ⟨2026, 7, 7⟩ := by
  decide +kernel

/-- Bis 31. Dezember 2027 kann die Abfertigung nicht als Einmalprämie in eine (andere) Lebensversicherung
    überwiesen werden, ab 1. Jänner 2028 in eine schon abgeschlossene; ohne Abschluss nie. -/
theorem bmsvg_lebensversicherung_ab_2028 :
    zielZulaessig ⟨2027, 12, 31⟩ .lebensversicherung false true = .nein ∧
    zielZulaessig ⟨2028, 1, 1⟩ .lebensversicherung false true = .ja ∧
    zielZulaessig ⟨2028, 1, 1⟩ .lebensversicherung true false = .nein := by decide

example :
    zielZulaessig ⟨2028, 1, 1⟩ .kollektivversicherung true false = .ja ∧
    zielZulaessig ⟨2028, 1, 1⟩ .pensionszusatzversicherung true false = .nein ∧
    zielZulaessig ⟨2027, 12, 31⟩ .zusatzpensionAsvg true false = .ja := by decide

/-! ### Grenzfälle -/

example :
    nachtragSofortFaellig false = .offen ∧ rueckzahlungZuErtraegen false = .offen ∧
    rueckzahlungspflicht .weiterveranlagung true false ⟨2026, 1, 31⟩ ⟨2026, 1, 31⟩ ⟨2026, 2, 1⟩ = .offen ∧
    rueckzahlungspflicht .tod true false ⟨2026, 1, 31⟩ ⟨2026, 1, 31⟩ ⟨2026, 2, 1⟩ = .offen ∧
    rueckzahlungspflicht .nachDreiJahren true false ⟨2026, 1, 31⟩ ⟨2026, 1, 31⟩ ⟨2026, 2, 1⟩ = .offen ∧
    rueckzahlungspflicht .uebertragung true false ⟨2026, 1, 31⟩ ⟨2026, 1, 31⟩ ⟨2026, 2, 1⟩ = .ja ∧
    rueckzahlungspflicht .pension true false ⟨2026, 1, 31⟩ ⟨2026, 1, 31⟩ ⟨2026, 2, 1⟩ = .ja ∧
    aufschubWirksam .uebertragung 1 true ⟨2026, 8, 1⟩ ⟨2026, 8, 31⟩ = .ja ∧
    aufschubWirksam .auszahlung 0 true ⟨2026, 8, 1⟩ ⟨2026, 8, 31⟩ = .nein ∧
    ohneVoraussetzungen { beendigung := .kuendigungDurchArbeitgeber, beitragsmonate := 99, pensionsfall := .keiner } = false ∧
    spaetBerechtigt .ja true true = .offen ∧ spaetBerechtigt .ja false false = .offen ∧
    anTraegerWeiter false false = .offen ∧ anTraegerWeiter true true = .offen ∧
    zuweisungAnErtraege ⟨2030, 1, 1⟩ 35 4500 6000 true false true = .ja ∧
    zuweisungAnErtraege ⟨2030, 1, 1⟩ 36 4500 6000 true false true = .nein ∧
    zuweisungAnErtraege ⟨2019, 1, 1⟩ 20 4500 6000 true false true = .ja ∧
    zuweisungAnErtraege ⟨2030, 1, 1⟩ 20 4501 6000 true false true = .nein ∧
    zuweisungAnErtraege ⟨2030, 1, 1⟩ 20 4500000 6000000 true false true = .ja ∧
    zuweisungAnErtraege ⟨2030, 1, 1⟩ 20 4500001 6000000 true false true = .nein := by
  decide

example :
    anspruchRechtzeitig argKalender ⟨2026, 3, 16⟩ ⟨2026, 4, 1⟩ false = .nein ∧
    todAuszahlungBis argKalender [] ⟨2026, 3, 31⟩ = some ⟨2026, 8, 7⟩ ∧
    -- Tod am 30. Oktober: die Frist endet am Samstag, 30. Jänner 2027, also am 1. Februar; der nächste
    -- Monatsletzte danach ist der 28. Februar.
    todAuszahlungBis argKalender [] ⟨2026, 10, 30⟩ = some ⟨2027, 3, 5⟩ ∧
    anspruchRechtzeitig argKalender ⟨2026, 10, 30⟩ ⟨2027, 2, 1⟩ true = .ja ∧
    erklaerungRechtzeitig argKalender ⟨2025, 1, 31⟩ (some ⟨2025, 3, 3⟩) (some ⟨2026, 3, 2⟩) ⟨2025, 9, 1⟩ = .offen ∧
    erklaerungRechtzeitig argKalender ⟨2025, 1, 31⟩ none none ⟨2025, 7, 31⟩ = .ja ∧
    erklaerungRechtzeitig argKalender ⟨2025, 1, 31⟩ none none ⟨2025, 8, 1⟩ = .nein ∧
    erklaerungRechtzeitig argKalender ⟨2025, 1, 31⟩ (some ⟨2025, 7, 31⟩) none ⟨2025, 9, 1⟩ = .offen ∧
    erklaerungRechtzeitig argKalender ⟨2025, 1, 31⟩ (some ⟨2025, 3, 3⟩) (some ⟨2026, 3, 2⟩) ⟨2026, 9, 2⟩ = .ja ∧
    erklaerungRechtzeitig argKalender ⟨2025, 1, 31⟩ (some ⟨2025, 3, 3⟩) (some ⟨2026, 3, 2⟩) ⟨2026, 9, 3⟩ = .nein := by
  decide +kernel

/-- Die Todesfall-Regeln gelten ab 1. Jänner 2010, nicht erst ab dem Stichtag von 2019. -/
example :
    anteilCent ⟨2010, 1, 1⟩ 100 3 = some 33 ∧ nachTod ⟨2010, 1, 1⟩ false = .verlassenschaft ∧
    anspruchRechtzeitig argKalender ⟨2015, 3, 16⟩ ⟨2015, 4, 1⟩ true = .ja ∧
    todAuszahlungBis argKalender [] ⟨2015, 3, 16⟩ ≠ none := by
  decide +kernel

/-- Verfahren: Erklärung am Tag der Rechtskraft; und eine Verfahrenseinleitung, deren Rechtzeitigkeit
    offen ist (Fristende am Karfreitag, 3. April 2026). -/
example :
    erklaerungRechtzeitig argKalender ⟨2025, 1, 31⟩ (some ⟨2025, 3, 3⟩) (some ⟨2026, 3, 2⟩) ⟨2026, 3, 2⟩ = .ja ∧
    erklaerungRechtzeitig argKalender ⟨2025, 10, 3⟩ (some ⟨2026, 4, 7⟩) none ⟨2025, 11, 3⟩ = .ja ∧
    erklaerungRechtzeitig argKalender ⟨2025, 10, 3⟩ (some ⟨2026, 4, 7⟩) none ⟨2026, 5, 4⟩ = .offen := by
  decide +kernel

end AustrianLawLean.BMSVG.AuszahlungFaellig15
