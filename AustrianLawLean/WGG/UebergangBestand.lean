import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.GmbHG.Uebergang1980
import AustrianLawLean.WGG.AnwendungSchlussbestimmung
import AustrianLawLean.WGG.AnerkennungAufbau

/-!
# Übergangsrecht für den Bestand der Bauvereinigungen (§ 39 Abs 1 bis 7, 6b bis 6f, 13, 14, 16, 17, 17a und 20 WGG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WGG (Gesetzesnummer `10011509`): § 39 (`NOR40268886`).

Zitate:
* **§ 39 WGG (Auszug):**
  * § 39 Abs 1 Satz 1: „Bauvereinigungen, die im Zeitpunkt des Inkrafttretens dieses Bundesgesetzes auf Grund der Bestimmungen des Gesetzes über die Gemeinnützigkeit im Wohnungswesen vom 29. Feber 1940, deutsches RGBl. I S. 438, und der Verordnung zur Durchführung des Gesetzes über die Gemeinnützigkeit im Wohnungswesen vom 23. Juli 1940, deutsches RGBl. I S. 1012, als gemeinnützige Wohnungsunternehmen anerkannt sind, gelten unter Wahrung ihres örtlichen Geschäftsbereiches als auf Grund dieses Bundesgesetzes als gemeinnützig anerkannte Bauvereinigungen.“
  * § 39 Abs 1 Satz 2: „Auf solche Bauvereinigungen finden die Bestimmungen dieses Bundesgesetzes mit Ausnahme der in § 6 Abs. 1 enthaltenen Regelung über die Mindestanzahl der Genossenschafter Anwendung.“
  * § 39 Abs 3 Satz 1: „Bauvereinigungen gemäß Abs. 1, die im Zeitpunkt des Inkrafttretens der Bestimmungen dieses Bundesgesetzes weniger als 2 000 Wohnungen verwalten und innerhalb eines Zeitraumes von fünf Jahren nach Inkrafttreten der Bestimmungen dieses Bundesgesetzes der Landesregierung schriftlich mitteilen, daß sie keine Bautätigkeit im Sinne des § 7 mehr entfalten werden, gelten als gemeinnützige Verwaltungsvereinigungen.“
  * § 39 Abs 3 Satz 2: „Auf solche Verwaltungsvereinigungen finden die Bestimmungen dieses Bundesgesetzes mit Ausnahme des § 7 Abs. 1 hinsichtlich der Verpflichtung zur Errichtung von Baulichkeiten, des § 7 Abs. 1a Z 1, des § 7 Abs. 3 Z 1 bis 3, 5, 7 bis 9, Abs. 5 und 6 sowie mit Ausnahme des § 14 Abs. 7 Z 4 Anwendung; § 7 Abs. 3 Z. 8 findet jedoch mit der Maßgabe Anwendung, dass ein Erwerb von Baustoffen und Ausstattungsgegenständen nur zur Vornahme von Instandhaltungs-, Instandsetzungs- und Verbesserungsarbeiten an verwalteten Baulichkeiten zulässig ist.“
  * § 39 Abs 3a: „Gemeinnützige Bauvereinigungen gemäß § 1, die mit 31. Dezember 2018 weniger als 2000 Wohnungen verwaltet haben und innerhalb eines Zeitraumes von zwei Jahren ab Inkrafttreten des Bundesgesetzes, BGBl. I Nr. 85/2019, der Landesregierung schriftlich mitteilen, dass sie keine Bautätigkeit im Sinne des § 7 mehr entfalten werden, gelten als gemeinnützige Verwaltungsvereinigungen gemäß Abs. 3.“
  * § 39 Abs 6: „Unternehmen, die als Organe der staatlichen Wohnungspolitik gemäß § 28 des Gesetzes über die Gemeinnützigkeit im Wohnungswesen anerkannt wurden, gelten, sofern die im Abs. 2 angeführten Voraussetzungen mit Ausnahme des § 1 Abs. 1 erfüllt sind, als gemeinnützige Bauvereinigungen im Sinne dieses Bundesgesetzes.“
  * § 39 Abs 6b: „Die Bestimmung des § 7 Abs. 3 Z 6a ist auf Bauvereinigungen gemäß Abs. 6a weiterhin sinngemäß anzuwenden, sofern es sich um Baulichkeiten handelt, die dem § 20 Abs. 1 Z 3 unterliegen.“
  * § 39 Abs 6c: „§ 23 Abs. 2 findet für Bauvereinigungen gemäß Abs. 6a nur auf Geschäftsjahre Anwendung, die vor dem 1. April 2001 enden. Nur insoweit sind die §§ 27 bis 29 auch nach dem 31. März 2001 weiterhin sinngemäß anzuwenden.“
  * § 39 Abs 6e: „Bauvereinigungen gemäß Abs. 6a können unbeschadet der Bestimmung des Abs. 6c auch nach dem 31. März 2001 einem Revisionsverband gemäß § 5 angehören und von diesem Leistungen im Sinne des § 28 Abs. 3 und § 19 Abs. 3 des Genossenschaftsrevisionsgesetzes 1997 in Anspruch nehmen.“
  * § 39 Abs 6f: „Die Bestimmungen des Abs. 6e sind sinngemäß auch auf Gesellschaften gemäß § 7 Abs. 4b anzuwenden.“
  * § 39 Abs 7: „Bauvereinigungen der im Abs. 1 bezeichneten Art, die in einer anderen Rechtsform als der einer Genossenschaft, einer Gesellschaft mit beschränkter Haftung oder einer Aktiengesellschaft errichtet sind, gelten, sofern die im Abs. 2 vorgesehenen Voraussetzungen mit Ausnahme des § 1 Abs. 1 erfüllt sind, als gemeinnützige Bauvereinigungen im Sinne dieses Bundesgesetzes.“
  * § 39 Abs 13: „Die Bauvereinigung darf eine ihr gemäß § 8 des Gesetzes über die Gemeinnützigkeit im Wohnungswesen eingeräumte Sicherung solange geltend machen, als sie Gläubiger des Eigentümers eines Siedlungshauses ist; bei der Ausübung eines Vorkaufsrechtes ist eine vom vollständigen Kaufpreis abweichende Verabredung (§ 1077 ABGB) rechtsunwirksam.“
  * § 39 Abs 14: „§ 14 Abs. 1 Z 4 in der Fassung des Bundesgesetzes BGBl. Nr. 800/1993 gilt auch dann, wenn der Baurechtsvertrag vor dem Inkrafttreten der Baurechtsgesetznovelle 1990, BGBl. Nr. 258 (1. Juli 1990), abgeschlossen wurde.“
  * § 39 Abs 16: „Die im Zeitpunkt des Inkrafttretens der Bestimmungen dieses Bundesgesetzes bei Gericht anhängigen Verfahren sind nach den bisher geltenden Vorschriften durchzuführen.“
  * § 39 Abs 17: „Bauvereinigungen gemäß Abs. 1, die vor dem Inkrafttreten der Bestimmungen dieses Bundesgesetzes bei der technischen Vorbereitung von Baulichkeiten (§ 2 Z. 1) die Verfassung von Plänen für die Einreichung bei der Behörde selbst durchgeführt haben, dürfen diese Arbeiten auch weiterhin selbst vornehmen.“
  * § 39 Abs 17a: „Unter Vermögensverwaltung im Sinne des § 5 Z 10 KöStG 1988 ist die verzinsliche Anlage von Kapitalvermögen oder die Vermietung, Verpachtung oder Überlassung zur sonstigen Nutzung mit der Einschränkung des § 7 Abs. 6 zu verstehen.“
  * § 39 Abs 20: „Für Bauvereinigungen, die am 31. Dezember 1993 als gemeinnützig anerkannt waren, gilt weiterhin § 6 Abs. 1 und 2 in der zu diesem Zeitpunkt geltenden Fassung (BGBl. Nr. 139/1979); für Bauvereinigungen in der Rechtsform einer Kapitalgesellschaft, die am 31. Dezember 2015 als gemeinnützig anerkannt waren, gilt weiterhin § 6 Abs. 2 in der zu diesem Zeitpunkt geltenden Fassung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz, Abfrage „WGG §39“: unter den ersten 10 der 31 Treffer keiner zu diesen Absätzen. VwGH und VfGH nicht abgefragt.

## Spannungen

**Wortlautfragen ohne Entscheidung im Gelesenen:**
* Abs 16 nennt das Inkrafttreten ohne Tag; § 22 trat erst am 1. Jänner 1980 in Kraft. `verfahren16` rechnet beide Tage.
* Abs 3 und 3a sagen ‚innerhalb eines Zeitraumes von … nach (ab) Inkrafttreten‘. Ob der rechnerische letzte Tag dazugehört und ob ein
  freier letzter Tag hier nach § 903 Satz 3 ABGB bzw. Art 5 EuFrÜb rückt, ist eine Lesart (Mitteilung an die Landesregierung): vom
  rechnerischen bis zum verschobenen Ende offen. Abs 3: je nach Inkrafttretenstag 31. März bis 2. April 1984 oder 1. bis
  2. Jänner 1985, und dazwischen, weil die Lesarten auseinandergehen; Abs 3a: 1. und 2. August 2021.
* Abs 3 rechnet die Zahl der Wohnungen ‚im Zeitpunkt des Inkrafttretens‘; ob sie an beiden Tagen gleich war, sagt die Eingabe nicht.

## Befunde

* **Die Altvereinigungen sind von der Mindestzahl der Genossenschafter ausgenommen (`abs1_mindestzahl`):** Die Zahl 60 des § 6 Abs 1 gilt für sie nicht.
* **Die Verwaltungsvereinigung darf weder bauen noch nach § 14 Abs 7 Z 4 verfahren (`abs3_bestimmungen`):** Die Baustoffbeschaffung nach § 7 Abs 3 Z 8 bleibt nur für Arbeiten an verwalteten Baulichkeiten.
* **Für am 31. Dezember 1993 anerkannte Bauvereinigungen gilt § 6 Abs 1 und 2 in der alten Fassung (`abs20_fassungen`).**

**Annahmen:** (1) ‚Gelten als‘ wird als Fiktion mit den genannten Voraussetzungen gerechnet; ob sie erfüllt sind, ist Eingabe. (2) Die Fassungen BGBl. Nr. 139/1979 und zum 31. Dezember 2015 des § 6 sind nicht gelesen und nicht gerechnet.

## Nicht modelliert

* @nicht-modelliert p39/abs2: Pflicht zur Satzungsänderung binnen zwei Jahren ab 1979 samt § 35 bei Säumnis; die Frist ist seit 1981 abgelaufen.
* @nicht-modelliert p39/abs4a: Unberührtheit alter Bezugsverträge durch § 26 idF BGBl. Nr. 800/1993; diese Fassung des § 26 ist nicht Teil des Modells.
* @nicht-modelliert p39/abs5: Überleitung der alten Prüfungsverbände in die Revisionsverbände mit Anpassungsfrist von einem Jahr ab 1979; abgelaufen.
* @nicht-modelliert p39/abs6d: Nachweis fehlender Berechtigungen bis 31. März 2002; die Frist ist abgelaufen.

## Mutationstest

Nach der Behebung der Review-Befunde (22. Dezember 2026, `tools/mutiere.py -j 1`, nur die geänderten Definitionen): 75 gültig, 54 getötet, 21 überlebt, alle gleichwertig (andere Paragraphennummern und der Schalter Art II mit demselben Inkrafttretenstag, rechnerische Enden mit demselben verschobenen Ende, Jahresgrenze 2000 ohne Fristende in diesem Jahr, Karfreitagsannahme mit demselben Ergebnis, vertauschte Argumente von `Wertung.und`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 39 Abs 1 bis 7, 6b bis 6f, 13, 14, 16, 17, 17a und 20 WGG | `abs1_mindestzahl`, `abs3_bestimmungen`, `abs16_verfahren`, `abs20_fassungen`

namespace AustrianLawLean.WGG.UebergangBestand

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.WGG.AnwendungSchlussbestimmung (Massgabe anhaengigAm)
open AustrianLawLean.WGG.AnerkennungAufbau (Rechtsform genossenschafterzahl6)
open AustrianLawLean.WGG.Inkrafttreten (stammfassungBeginn)
open AustrianLawLean.Grundlagen.Fristende (Regel argKalender)
open AustrianLawLean.GmbHG.Uebergang1980 (tag1980 kalender1980)

/-! ## Abs 1, 6 und 7: Anerkennung kraft Gesetzes -/

/-- Abs 1 Satz 1: Eine nach dem Gesetz von 1940 bei Inkrafttreten anerkannte Bauvereinigung gilt als nach diesem Gesetz anerkannt.
    Für andere sagt der Satz nichts.

    @key p39/abs1/satz1 -/
def giltAlsAnerkannt1 (anerkanntNach1940BeiInkrafttreten : Wertung) : Wertung :=
  match anerkanntNach1940BeiInkrafttreten with
  | .ja => .ja
  | _ => .offen

/-- Abs 6: Organe der staatlichen Wohnungspolitik nach § 28 des Gesetzes von 1940 gelten als gemeinnützig, sofern die
    Voraussetzungen des Abs 2 mit Ausnahme des § 1 Abs 1 erfüllt sind.

    @key p39/abs6 -/
def organGiltAlsGemeinnuetzig6 (anerkanntNachPar28 voraussetzungenAbs2 : Wertung) : Wertung :=
  match anerkanntNachPar28 with
  | .ja => voraussetzungenAbs2
  | _ => .offen

/-- Abs 7: Altvereinigungen in anderer Rechtsform als Genossenschaft, GmbH oder AG gelten unter derselben Bedingung als
    gemeinnützig.

    @key p39/abs7 -/
def andereRechtsformGiltAlsGemeinnuetzig7 (altvereinigung : Bool) (form : Rechtsform) (voraussetzungenAbs2 : Wertung) : Wertung :=
  if altvereinigung && form == .sonstige then voraussetzungenAbs2 else .offen

/-- Abs 1 Satz 2 mit Abs 20: Ist die Mindestzahl der Genossenschafter (§ 6 Abs 1, 60) erfüllt? Altvereinigungen (Abs 1) sind
    ausgenommen. Für am 31. Dezember 1993 anerkannte gilt § 6 Abs 1 in der alten Fassung (Abs 20); ihren Inhalt kennt das Modell
    nicht (offen).

    @key p39/abs1/satz2 -/
def mindestzahlErfuellt (altvereinigung anerkannt31121993 : Bool) (zahl : Nat) : Wertung :=
  if altvereinigung then .ja
  else if anerkannt31121993 then .offen
  else Wertung.ofBool (genossenschafterzahl6 zahl)

/-! ## Fristen mit Verschiebung am freien Tag -/

/-- Ist eine Handlung am Tag `tag` rechtzeitig, wenn die Frist frühestens vor `sicherVor` und rechnerisch am Tag `rechnerisch` endet?
    Vor `sicherVor` ja. Danach entscheidet die Verschiebung eines freien Endtags (Art 5 EuFrÜb, § 903 Satz 3 ABGB, `Regel.zivilrecht`):
    nach dem verschobenen Ende nein, bis dahin offen, weil entweder die Zählung des letzten Tages oder die Verschiebung bei dieser Frist
    nicht entschieden ist (Lesart). Ab 2000 bleibt der Karfreitag wie in `Grundlagen.Fristende` offen; davor gilt der Kalender
    `GmbHG.Uebergang1980.kalender1980`, weil `Datum.toTag` bis Dezember 2026 erst ab 2000 zählte. -/
def fristBis (sicherVor rechnerisch tag : Datum) : Wertung :=
  if Datum.lt tag sicherVor then .ja
  else
    let ergebnis :=
      if rechnerisch.jahr < 2000 then (Regel.zivilrecht.ende kalender1980 (tag1980 rechnerisch)).rechtzeitig (tag1980 tag)
      else (Regel.zivilrecht.ende (argKalender .offen) rechnerisch.toTag).rechtzeitig tag.toTag
    if ergebnis = .nein then .nein else .offen

/-! ## Abs 3 und 3a: Verwaltungsvereinigungen -/

/-- Abs 3 Satz 1 bei einer Lesart des Inkrafttretens: Mitteilung vorher offen, sonst binnen fünf Jahren ab diesem Tag. -/
def mitteilungBinnen3 (inkrafttreten mitteilung : Datum) : Wertung :=
  if Datum.lt mitteilung inkrafttreten then .offen
  else fristBis (Datum.plusJahre inkrafttreten 5) (Datum.plusJahre inkrafttreten 5) mitteilung

/-- Abs 3 Satz 1: Gilt die Altvereinigung als Verwaltungsvereinigung? Weniger als 2000 verwaltete Wohnungen bei Inkrafttreten und
    die schriftliche Mitteilung innerhalb von fünf Jahren. Das Inkrafttreten hat zwei Lesarten (31. März 1979, 1. Jänner 1980,
    `WGG.Inkrafttreten.stammfassungBeginn`); wo sie verschieden antworten, ist es offen.

    @key p39/abs3/satz1 -/
def verwaltungsvereinigung3 (altvereinigung : Bool) (wohnungenBeiInkrafttreten : Nat) (mitteilung : Option Datum) : Wertung :=
  if altvereinigung && decide (wohnungenBeiInkrafttreten < 2000) then
    match mitteilung with
    | none => .nein
    | some t =>
      if mitteilungBinnen3 (stammfassungBeginn 39 false) t = mitteilungBinnen3 (stammfassungBeginn 13 false) t then
        mitteilungBinnen3 (stammfassungBeginn 39 false) t
      else .offen
  else .nein

/-- Abs 3a: Eine gemeinnützige Bauvereinigung mit weniger als 2000 Wohnungen am 31. Dezember 2018, die binnen zwei Jahren ab
    1. August 2019 schriftlich mitteilt, keine Bautätigkeit mehr zu entfalten. Das rechnerische Ende, der 1. August 2021, ist ein
    Sonntag: an ihm und am 2. August offen.

    @key p39/abs3a -/
def verwaltungsvereinigung3a (gemeinnuetzig : Bool) (wohnungen2018 : Nat) (mitteilung : Option Datum) : Wertung :=
  if gemeinnuetzig && decide (wohnungen2018 < 2000) then
    match mitteilung with
    | none => .nein
    | some t =>
      if Datum.lt t ⟨2019, 8, 1⟩ then .offen
      else fristBis ⟨2021, 8, 1⟩ ⟨2021, 8, 1⟩ t
  else .nein

/-- Bestimmungen, die Abs 3 Satz 2 unterscheidet. -/
inductive Bestimmung3 where
  /-- § 7 Abs 1, soweit er zur Errichtung verpflichtet. -/
  | par7Abs1Errichtungspflicht
  | par7Abs1aZ1
  /-- § 7 Abs 3 mit der Ziffer. -/
  | par7Abs3 (ziffer : Nat)
  | par7Abs5
  | par7Abs6
  | par14Abs7Z4
  /-- Jede andere Bestimmung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Ergebnis je Bestimmung für die Verwaltungsvereinigung. -/
inductive Anwendung3 where
  | ja
  | nein
  /-- § 7 Abs 3 Z 8: nur für Instandhaltung, Instandsetzung und Verbesserung an verwalteten Baulichkeiten. -/
  | nurFuerArbeitenAnVerwalteten
  deriving DecidableEq, Repr

/-- Abs 3 Satz 2: Welche Bestimmungen gelten für die Verwaltungsvereinigung?

    @key p39/abs3/satz2 -/
def anwendung3S2 : Bestimmung3 → Anwendung3
  | .par7Abs1Errichtungspflicht => .nein
  | .par7Abs1aZ1 => .nein
  | .par7Abs3 z =>
    if z == 8 then .nurFuerArbeitenAnVerwalteten
    else if z == 1 || z == 2 || z == 3 || z == 5 || z == 7 || z == 9 then .nein
    else .ja
  | .par7Abs5 => .nein
  | .par7Abs6 => .nein
  | .par14Abs7Z4 => .nein
  | .sonstige => .ja

/-! ## Abs 6b bis 6f: Bauvereinigungen nach Abs 6a -/

/-- Abs 6b: § 7 Abs 3 Z 6a gilt für Bauvereinigungen nach Abs 6a sinngemäß weiter bei Baulichkeiten des § 20 Abs 1 Z 3. Für andere
    Fälle ordnet der Absatz nichts an (offen).

    @key p39/abs6b -/
def par7Abs3Z6aWeiter6b (abs6a unterliegt20Abs1Z3 : Wertung) : Wertung :=
  if Wertung.und abs6a unterliegt20Abs1Z3 = .ja then .ja else .offen

/-- Abs 6c: § 23 Abs 2 (und nur insoweit die §§ 27 bis 29) gelten für eine Bauvereinigung nach Abs 6a nur für Geschäftsjahre, die
    vor dem 1. April 2001 enden.

    @key p39/abs6c/satz1 p39/abs6c/satz2 -/
def rechnungslegung6cGilt (geschaeftsjahrEnde : Datum) : Bool := Datum.lt geschaeftsjahrEnde ⟨2001, 4, 1⟩

/-- Abs 6e und 6f: Darf sie einem Revisionsverband angehören und dessen Leistungen nehmen? Bauvereinigungen nach Abs 6a und
    Gesellschaften nach § 7 Abs 4b; für andere sagen die Absätze nichts.

    @key p39/abs6e p39/abs6f -/
def darfVerbandAngehoeren (abs6a gesellschaftNachPar7Abs4b : Bool) : Wertung :=
  if abs6a || gesellschaftNachPar7Abs4b then .ja else .offen

/-! ## Abs 13, 14, 17 und 17a -/

/-- Abs 13 erster Halbsatz: Die Sicherung nach § 8 des Gesetzes von 1940 kann geltend gemacht werden, solange die Bauvereinigung
    Gläubiger ist, sonst nicht.

    @key p39/abs13 -/
def sicherungGeltendMachbar13 (glaeubigerDesEigentuemers : Bool) : Wertung := Wertung.ofBool glaeubigerDesEigentuemers

/-- Abs 13 zweiter Halbsatz: Beim Vorkaufsrecht ist eine vom vollständigen Kaufpreis abweichende Verabredung unwirksam; zu anderen
    sagt er nichts.

    @key p39/abs13 -/
def vorkaufsabredeUnwirksam13 (ausuebungVorkaufsrecht abweichendVomKaufpreis : Bool) : Wertung :=
  if ausuebungVorkaufsrecht && abweichendVomKaufpreis then .ja else .offen

/-- Abs 14: § 14 Abs 1 Z 4 idF BGBl. Nr. 800/1993 gilt auch für Baurechtsverträge vor dem 1. Juli 1990. Für spätere sagt dieser
    Absatz nichts.

    @key p39/abs14 -/
def bauzinsZiffer4Gilt14 (baurechtsvertrag : Datum) : Wertung :=
  if Datum.lt baurechtsvertrag ⟨1990, 7, 1⟩ then .ja else .offen

/-- Abs 17: Die Altvereinigung darf die Einreichpläne weiter selbst verfassen, wenn sie das vor dem Inkrafttreten getan hat.

    @key p39/abs17 -/
def planverfassungBleibt17 (altvereinigung vorInkrafttretenSelbstVerfasst : Bool) : Wertung :=
  if altvereinigung && vorInkrafttretenSelbstVerfasst then .ja else .offen

/-- Die Art der Vermögensnutzung. -/
inductive Nutzung17a where
  | verzinslicheAnlage
  | vermietung
  | verpachtung
  | sonstigeUeberlassung
  /-- Eine Tätigkeit, die der Absatz nicht nennt. -/
  | andere
  deriving DecidableEq, Repr

/-- Abs 17a: Ist es Vermögensverwaltung im Sinn des § 5 Z 10 KöStG 1988? Bei der Überlassung zur Nutzung nur mit der Einschränkung
    des § 7 Abs 6. Annahme: Die Einschränkung betrifft nicht die verzinsliche Anlage.

    @key p39/abs17a -/
def vermoegensverwaltung17a (n : Nutzung17a) (par7Abs6Eingehalten : Wertung) : Wertung :=
  match n with
  | .verzinslicheAnlage => .ja
  | .vermietung | .verpachtung | .sonstigeUeberlassung => par7Abs6Eingehalten
  | .andere => .nein

/-! ## Abs 16: anhängige Verfahren -/

/-- Abs 16 bei einer Lesart des Stichtags: bei Gericht anhängige Verfahren nach den bisherigen Vorschriften. -/
def verfahren16Am (stichtag eingebracht : Datum) (erledigt : Option Datum) : Massgabe :=
  WGG.AnwendungSchlussbestimmung.wennAnhaengig (anhaengigAm eingebracht erledigt stichtag) .bisherig

/-- Abs 16: bisherige Vorschriften, wenn beide Lesarten des Stichtags (31. März 1979, 1. Jänner 1980) übereinstimmen.

    @key p39/abs16 -/
def verfahren16 (eingebracht : Datum) (erledigt : Option Datum) : Massgabe :=
  if verfahren16Am (stammfassungBeginn 39 false) eingebracht erledigt =
      verfahren16Am (stammfassungBeginn 13 false) eingebracht erledigt then
    verfahren16Am (stammfassungBeginn 39 false) eingebracht erledigt
  else .offen

/-! ## Abs 20: Fassung des § 6 -/

/-- Die Fassung, die für § 6 Abs 1 oder 2 gilt. -/
inductive Fassung6 where
  /-- BGBl. Nr. 139/1979. -/
  | alt1979
  /-- Die am 31. Dezember 2015 geltende. -/
  | alt2015
  | geltend
  deriving DecidableEq, Repr

/-- Abs 20: die Fassungen für (§ 6 Abs 1, § 6 Abs 2). Die Anerkennung am 31. Dezember 1993 geht vor (für sie galt 2015 weiter die
    alte Fassung).

    @key p39/abs20 -/
def fassungPar6 (anerkannt31121993 kapitalgesellschaft anerkannt31122015 : Bool) : Fassung6 × Fassung6 :=
  if anerkannt31121993 then (.alt1979, .alt1979)
  else if kapitalgesellschaft && anerkannt31122015 then (.geltend, .alt2015)
  else (.geltend, .geltend)

/-! ## Sätze -/

/-- Abs 1: Nur die festgestellte Anerkennung führt zur Fiktion; Abs 6 und 7 verlangen die Voraussetzungen. -/
theorem abs1_anerkennung :
    giltAlsAnerkannt1 .ja = .ja ∧ giltAlsAnerkannt1 .nein = .offen ∧ giltAlsAnerkannt1 .offen = .offen ∧
    organGiltAlsGemeinnuetzig6 .ja .ja = .ja ∧ organGiltAlsGemeinnuetzig6 .ja .nein = .nein ∧
    organGiltAlsGemeinnuetzig6 .nein .ja = .offen ∧
    andereRechtsformGiltAlsGemeinnuetzig7 true .sonstige .ja = .ja ∧ andereRechtsformGiltAlsGemeinnuetzig7 true .gmbh .ja = .offen ∧
    andereRechtsformGiltAlsGemeinnuetzig7 false .sonstige .ja = .offen ∧
    andereRechtsformGiltAlsGemeinnuetzig7 true .sonstige .nein = .nein := by decide

/-- Abs 1 Satz 2: 1 Genossenschafter genügt der Altvereinigung; sonst 60. -/
theorem abs1_mindestzahl :
    mindestzahlErfuellt true false 1 = .ja ∧ mindestzahlErfuellt false false 59 = .nein ∧
    mindestzahlErfuellt false false 60 = .ja ∧ mindestzahlErfuellt false true 1 = .offen := by decide

/-- Abs 3 und 3a, Grenztage und Grenzzahl. -/
theorem abs3_fristen :
    verwaltungsvereinigung3 true 1999 (some ⟨1984, 3, 30⟩) = .ja ∧ verwaltungsvereinigung3 true 1999 (some ⟨1984, 3, 31⟩) = .offen ∧
    verwaltungsvereinigung3 true 1999 (some ⟨1984, 4, 2⟩) = .offen ∧ verwaltungsvereinigung3 true 1999 (some ⟨1984, 6, 1⟩) = .offen ∧
    verwaltungsvereinigung3 true 1999 (some ⟨1985, 1, 2⟩) = .offen ∧ verwaltungsvereinigung3 true 1999 (some ⟨1985, 1, 3⟩) = .nein ∧
    verwaltungsvereinigung3 true 1999 (some ⟨1979, 3, 30⟩) = .offen ∧ verwaltungsvereinigung3 true 1999 (some ⟨1979, 12, 31⟩) = .offen ∧
    verwaltungsvereinigung3 true 1999 (some ⟨1980, 1, 1⟩) = .ja ∧ verwaltungsvereinigung3a true 1999 (some ⟨2019, 8, 1⟩) = .ja ∧
    verwaltungsvereinigung3 true 2000 (some ⟨1980, 1, 1⟩) = .nein ∧
    verwaltungsvereinigung3 false 100 (some ⟨1980, 1, 1⟩) = .nein ∧ verwaltungsvereinigung3 true 100 none = .nein ∧
    verwaltungsvereinigung3a true 1999 (some ⟨2021, 7, 31⟩) = .ja ∧ verwaltungsvereinigung3a true 1999 (some ⟨2021, 8, 1⟩) = .offen ∧
    verwaltungsvereinigung3a true 1999 (some ⟨2021, 8, 2⟩) = .offen ∧
    verwaltungsvereinigung3a true 1999 (some ⟨2021, 8, 3⟩) = .nein ∧ verwaltungsvereinigung3a true 2000 (some ⟨2020, 1, 1⟩) = .nein ∧
    verwaltungsvereinigung3a false 100 (some ⟨2020, 1, 1⟩) = .nein ∧ verwaltungsvereinigung3a true 100 (some ⟨2019, 7, 31⟩) = .offen ∧
    verwaltungsvereinigung3a true 100 none = .nein := by decide +kernel

/-- Abs 3 Satz 2: die Ausnahmen der Aufzählung, alle anderen Bestimmungen gelten. -/
theorem abs3_bestimmungen :
    anwendung3S2 .par7Abs1Errichtungspflicht = .nein ∧ anwendung3S2 .par7Abs1aZ1 = .nein ∧
    (List.range 13).map (fun z => anwendung3S2 (.par7Abs3 z)) =
      [.ja, .nein, .nein, .nein, .ja, .nein, .ja, .nein, .nurFuerArbeitenAnVerwalteten, .nein, .ja, .ja, .ja] ∧
    anwendung3S2 .par7Abs5 = .nein ∧ anwendung3S2 .par7Abs6 = .nein ∧ anwendung3S2 .par14Abs7Z4 = .nein ∧
    anwendung3S2 .sonstige = .ja := by decide

/-- Abs 6b bis 6f. -/
theorem abs6_faelle :
    par7Abs3Z6aWeiter6b .ja .ja = .ja ∧ par7Abs3Z6aWeiter6b .ja .nein = .offen ∧ par7Abs3Z6aWeiter6b .nein .ja = .offen ∧
    rechnungslegung6cGilt ⟨2001, 3, 31⟩ = true ∧ rechnungslegung6cGilt ⟨2001, 4, 1⟩ = false ∧
    darfVerbandAngehoeren true false = .ja ∧ darfVerbandAngehoeren false true = .ja ∧
    darfVerbandAngehoeren false false = .offen := by decide

/-- Abs 13, 14 und 17. -/
theorem abs13_14_17 :
    sicherungGeltendMachbar13 true = .ja ∧ sicherungGeltendMachbar13 false = .nein ∧
    vorkaufsabredeUnwirksam13 true true = .ja ∧ vorkaufsabredeUnwirksam13 true false = .offen ∧
    vorkaufsabredeUnwirksam13 false true = .offen ∧ bauzinsZiffer4Gilt14 ⟨1990, 6, 30⟩ = .ja ∧
    bauzinsZiffer4Gilt14 ⟨1990, 7, 1⟩ = .offen ∧ planverfassungBleibt17 true true = .ja ∧
    planverfassungBleibt17 true false = .offen ∧ planverfassungBleibt17 false true = .offen := by decide

/-- Abs 17a: die Anlage immer, die Überlassung nur mit § 7 Abs 6, anderes nicht. -/
theorem abs17a_faelle :
    vermoegensverwaltung17a .verzinslicheAnlage .nein = .ja ∧ vermoegensverwaltung17a .vermietung .nein = .nein ∧
    vermoegensverwaltung17a .verpachtung .ja = .ja ∧ vermoegensverwaltung17a .sonstigeUeberlassung .offen = .offen ∧
    vermoegensverwaltung17a .andere .ja = .nein := by decide

/-- Abs 16: anhängig an beiden Stichtagen, an keinem, oder nur an einem. -/
theorem abs16_verfahren :
    verfahren16 ⟨1979, 1, 1⟩ none = .bisherig ∧ verfahren16 ⟨1979, 1, 1⟩ (some ⟨1980, 2, 1⟩) = .bisherig ∧
    verfahren16 ⟨1979, 4, 1⟩ none = .offen ∧ verfahren16 ⟨1979, 1, 1⟩ (some ⟨1979, 6, 1⟩) = .offen ∧
    verfahren16 ⟨1980, 2, 1⟩ none = .nichtGeregelt ∧
    verfahren16 ⟨1978, 1, 1⟩ (some ⟨1979, 1, 1⟩) = .nichtGeregelt ∧
    verfahren16 ⟨1979, 3, 31⟩ none = .bisherig ∧ verfahren16 ⟨1979, 12, 31⟩ none = .offen ∧
    verfahren16 ⟨1980, 1, 1⟩ none = .offen ∧ verfahren16 ⟨1980, 1, 2⟩ none = .nichtGeregelt ∧
    verfahren16 ⟨1978, 1, 1⟩ (some ⟨1979, 3, 30⟩) = .nichtGeregelt ∧ verfahren16 ⟨1978, 1, 1⟩ (some ⟨1979, 3, 31⟩) = .offen ∧
    verfahren16 ⟨1978, 1, 1⟩ (some ⟨1980, 1, 1⟩) = .offen ∧ verfahren16 ⟨1978, 1, 1⟩ (some ⟨1980, 1, 2⟩) = .bisherig ∧ verfahren16 ⟨1979, 4, 1⟩ (some ⟨1979, 5, 1⟩) = .nichtGeregelt := by decide +kernel

/-- Abs 20: alle Kombinationen. -/
theorem abs20_fassungen :
    fassungPar6 true false false = (.alt1979, .alt1979) ∧ fassungPar6 true true true = (.alt1979, .alt1979) ∧
    fassungPar6 false true true = (.geltend, .alt2015) ∧ fassungPar6 false false true = (.geltend, .geltend) ∧
    fassungPar6 false true false = (.geltend, .geltend) := by decide

end AustrianLawLean.WGG.UebergangBestand
