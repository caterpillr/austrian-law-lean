import AustrianLawLean.GSVG.Pflicht
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# GSVG: Übergangsbestimmungen zur Pflichtversicherung (§§ 273, 274, 276, 291, 306 Abs 3, 3a und 6)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. GSVG § 273 (`NOR40122589`),
§ 274 (`NOR40027142`), § 276 (`NOR40027146`), § 291 (`NOR40022501`), § 306 (`NOR40251090`). BGBl. I Nr. 147/2026 ändert
diese Paragraphen nicht.

Gerechnet ist, was für heute lebende Personen noch wirkt: wer wegen eines früheren Zustands weiter so versichert ist wie bisher
(Geschäftsführer-Gesellschafter von 1998, Kommanditisten mit altem Vertrag, freiberufliche Künstler, Tierärzte, Dentisten,
Pensionisten mit alter Ausnahme von der Krankenversicherung), die Befreiungen von 1998 bis 2001, die Kündigung einer privaten
Krankenversicherung und das alte Recht für vor 1955 Geborene.

Personenkreis: selbständig Erwerbstätige und Pensionisten nach dem GSVG, jeweils mit dem genannten Stichtag oder Jahrgang.

Zitate:
* **§ 273 Abs 6 GSVG:** „so lange die selbständige Erwerbstätigkeit, welche die Pflichtversicherung nach den bisherigen
  Vorschriften begründet hat, weiter ausgeübt wird und keine Änderung des maßgeblichen Sachverhaltes eintritt.“
* **§ 273 Abs 13 GSVG:** „können den Versicherungsvertrag innerhalb von sechs Monaten nach dem Eintritt der
  Pflichtversicherung zum Ablauf des auf die Aufkündigung folgenden Kalendermonates aufkündigen.“
* **§ 276 Abs 3 GSVG:** „bleiben weiterhin nach dem Gewerblichen Sozialversicherungsgesetz pflichtversichert, so lange die
  Tätigkeit, welche die Pflichtversicherung nach den bisherigen Vorschriften begründet hat, weiter ausgeübt wird“
* **§ 276 Abs 4 GSVG:** „gilt nur für Kommanditisten, deren Gesellschaftsverhältnis nach dem 30. Juni 1998 begründet wurde.“
* **§ 306 Abs 3 GSVG:** „Auf Personen, die vor dem 1. Jänner 1955 geboren sind, ist § 3 Abs. 3 in der Fassung des
  Bundesgesetzes BGBl. I Nr. 142/2004 nicht anzuwenden“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 31. Dezember 2026, Rechtssätze: `GSVG §273` Justiz 1, VwGH 6; `GSVG §276` Justiz 0, VwGH 1; `GSVG §306` je 0.
Volltextsuche Justiz ‚§ 273 Abs 13 GSVG‘: 0. VfGH und BVwG nicht abgefragt. Die VwGH-Sätze sind als Rechtssätze gelesen,
die Entscheidungen nicht.

* **Ro 2014/08/0059** (`ECLI:AT:VWGH:2016:RO2014080059.J01`): spricht von der »durch § 276 Abs. 4 GSVG geschaffenen Ausnahme
  von der Pflichtversicherung von Kommanditisten, deren Gesellschaftsverhältnis vor dem 30. Juni 1998 begründet worden ist«,
  und lehnt eine Auslegung über den Wortlaut hinaus ab. Er stützt `kommanditistAlt`.
* **Ra 2021/08/0085** (`ECLI:AT:VWGH:2022:RA2021080085.L03` und `L04`): Zu § 273 Abs 6 müssen die Tätigkeit weiter ausgeübt
  werden, die Voraussetzungen nach dem früheren ASVG-Tatbestand und nach § 2 Abs 1 Z 4 GSVG vorliegen; Pensionsanfall und
  Ruhen nach § 22a K-SVFG sind keine Änderung, auch wenn die Pension Hauptquelle der Einnahmen wird.
* **2008/08/0269** (`ECLI:AT:VWGH:2009:2008080269.X01`): § 273 Abs 3a unterscheidet sich der Sache nach nicht von einer
  Inkrafttretensbestimmung.
* **RS0110615** (`ECLI:AT:OGH0002:1998:RS0110615`, 10 ObS 160/98x): betrifft § 273 Abs 8 und 9 und den Personenkreis des § 2
  Abs 1 Z 4; gelesen, nicht gerechnet.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz**
* § 276 Abs 4 nennt „nach dem 30. Juni 1998“; der VwGH schreibt von Verhältnissen „vor dem 30. Juni 1998“. Ein Verhältnis vom
  30. Juni 1998 selbst folgt hier dem Wortlaut.
* § 273 Abs 13 steht im Übergangsrecht von 1997, nennt aber keine zeitliche Grenze. Ob er auch für jede spätere Einbeziehung
  gilt, ist offen: `kvVertragKuendbar` gibt dann offen aus.
* § 306 Abs 3 nennt den Ausschluss des § 3 Abs 3 für vor 1955 Geborene; `GSVG.Pflicht.pvTeil` kennt das Geburtsdatum nicht.
  `teilversichert306` setzt es davor.

## Befunde

* **Kommanditisten mit altem Vertrag (`kommanditist_stichtag`):** Die Regel für die neuen Selbständigen erfasst einen
  Kommanditisten erst, wenn sein Gesellschaftsverhältnis nach dem 30. Juni 1998 begründet wurde.
* **Pension beendet die alte Versicherung nicht (`pension_aendert_nichts_273`):** Wer als Tierarzt, Dentist oder Künstler nach dem
  alten Recht beim ASVG versichert blieb, bleibt es auch als Pensionsbezieher bei unveränderter Tätigkeit.

## Annahmen

* Ob sich der maßgebliche Sachverhalt geändert hat, ist eine `Wertung`; die Eigenschaft der Tätigkeit als Haupteinnahme ist Teil davon.
* Ob ein Antrag auf Befreiung binnen einem Jahr ab der Verständigung gestellt wurde, ist Eingabe.
* Die Frist des § 273 Abs 13 läuft ab dem Eintritt der Pflichtversicherung bis zum gleich bezeichneten Tag sechs Monate später
  und endet an einem Samstag, Sonntag oder Feiertag am nächsten Werktag (Art 5 EuFrÜb).

## Nicht modelliert

@nicht-modelliert p273/abs1-2: Inkrafttreten und Außerkrafttreten der 22. Novelle
@nicht-modelliert p273/abs3a/satz2: aufgehoben
@nicht-modelliert p273/abs7/satz2: Befreiung wirkt rückwirkend ab 1. Jänner 1998; Zeitraum der Folge, kein eigener Tatbestand
@nicht-modelliert p273/abs9: Ersatzzeiten der neuen Selbständigen: nur § 116 Abs 1 Z 2 bis 6, Abs 2 und 7, mit betrieblicher Tätigkeit statt selbständiger Erwerbstätigkeit; wirkt auf die Anwendung des § 116, die `GSVG.PvZeiten` rechnet, ohne diesen Personenkreis zu kennen
@nicht-modelliert p273/abs11: Meldung binnen einem Monat und vorläufige Grundlage für Tätigkeiten am 1. Jänner 1998, abgelaufen
@nicht-modelliert p273/abs12: vorläufige Grundlage 1998 bis 2000
@nicht-modelliert p273/abs13/satz3: auf Verlangen ist dem Versicherer die Pflichtversicherung nachzuweisen; eine Nachweispflicht ohne weitere Voraussetzung oder Folge
@nicht-modelliert p273/abs14: § 5 BHG in der Fassung 1997 für § 102 Abs 5 Z 2, nicht gelesen
@nicht-modelliert p273/abs15: Anwendung des § 33 Abs 9 bei Weiterversicherung mit Pflege, mit Anträgen bis 1998; dafür Bundesbeitrag
@nicht-modelliert p273/abs16: Bezüge als Erwerbseinkommen erst bei Antritt nach 2000; wirkt auf Funktionsbezüge, Folge bei § 60 Abs 1
@nicht-modelliert p273/abs17: alte Erwerbsunfähigkeitspensionen mit Stichtag vor 2001 und Übergangsgeld Ende 2000
@nicht-modelliert p273/abs19: Anrechnungsbetrag 2001 bis 2004
@nicht-modelliert p273/abs20-21: Neubemessung mit Kindererziehungsmonaten rückwirkend ab 1996
@nicht-modelliert p273/abs22-23: Gleitpensionen mit Stichtag vor 1998 und Anpassung 1998
@nicht-modelliert p273/abs24-28: zusätzliche Ausgleichszulage Jänner und Juli 1998
@nicht-modelliert p274/abs1: Inkrafttreten
@nicht-modelliert p274/abs1a: Inkrafttreten
@nicht-modelliert p274/abs2: Außerkrafttreten
@nicht-modelliert p274/abs3/satz2: Weitergeltung des § 102 Abs 5 in der Fassung 1999 für die Ausgenommenen, nicht gelesen
@nicht-modelliert p274/abs4: gestaffelte Beiträge 2000 bis 2008 (ein bis neun Zehntel)
@nicht-modelliert p276/abs1-2: Inkrafttreten der 23. Novelle
@nicht-modelliert p276/abs5: verschiebt die Befreiung des § 273 auf den 1. Jänner 2000; in `befreit273` als Bezugstag
@nicht-modelliert p276/abs6-7: Rückerstattung für 1998 und Grundlagen 1998 bis 2000 auf Antrag, Fristen abgelaufen
@nicht-modelliert p276/abs8: Feststellungsbescheid zur Kunstschaffenden-Ausnahme bis 2000
@nicht-modelliert p276/abs9: Ausnahme beruflich vertretener Selbständiger bis Ende 1999
@nicht-modelliert p276/abs10-11: Mindestbeitragsgrundlage für Neubeginner ab 1999 (§ 25 Abs 4 Z 1 in der Fassung von 1998) und Gleichhaltung 1997 bis 1999
@nicht-modelliert p276/abs12: erstmalige Anwendung für 1998
@nicht-modelliert p276/abs13-18: Krankengeldruhen, Stichtage 1998 bis 1999, alte Gleitpensionen, Witwenpensionen vor 2001, Überweisungssätze 2001 bis 2003
@nicht-modelliert p291/abs1-2: Inkrafttreten und Außerkrafttreten der 25. Novelle
@nicht-modelliert p291/abs7: Meldepflicht und vorläufige Grundlage der Kunstschaffenden ab 2001, abgelaufen
@nicht-modelliert p291/abs8: Anwendung des § 55 Abs 2 Z 2 lit b auf Stichtage nach Juli 2001
@nicht-modelliert p306/abs5: Einbehalt 4,25 vH im Kalenderjahr 2005
@nicht-modelliert p306/abs6a: § 34 Abs 1 für Geschäftsjahre vor 2005
@nicht-modelliert p306/abs8: § 127b in der Fassung 2004 für Beiträge für Zeiträume vor 2005
@nicht-modelliert p306/abs4: Tragung der Beiträge für Teilversicherte 2005 bis 2009 durch Fonds und Bund

Die Ausnahmen und Grenzen des § 4, die Befreiung nach § 5 und die Beitragsgrundlagen (siehe `GSVG.Ausnahmen`,
`GSVG.Beitragsgrundlage`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 273, 274, 276, 291, 306 GSVG, VwGH Ro 2014/08/0059, Ra 2021/08/0085 | `kommanditist_stichtag`, `pension_aendert_nichts_273`, `kvVertrag_beispiele`

namespace AustrianLawLean.GSVG.UebergangPflicht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (argKalender Regel)

/-- Die Gruppen des § 2 Abs 1 Z 4 nach ihrem Beginn. -/
inductive Gruppe where
  /-- Freiberufler nach § 273 Abs 3 Z 1 bis 4. -/
  | freiberufler
  /-- Kunstschaffende. -/
  | kunstschaffende
  /-- Alle übrigen. -/
  | uebrige
  deriving DecidableEq, Repr

/-- § 273 Abs 1 Z 1, Abs 3 und 3a: Ab welchem Tag gilt § 2 Abs 1 Z 4?
    @key p273/abs3
    @key p273/abs3a/satz1 -/
def z4Ab : Gruppe → Datum
  | .freiberufler => ⟨2000, 1, 1⟩
  | .kunstschaffende => ⟨2001, 1, 1⟩
  | .uebrige => ⟨1998, 1, 1⟩

/-- § 276 Abs 4: Kommanditist, dessen Gesellschaftsverhältnis nicht nach dem 30. Juni 1998 begründet wurde: § 2 Abs 1 Z 4
    erfasst ihn nicht.
    @key p276/abs4 -/
def kommanditistAlt (begruendet : Datum) : Bool := begruendet.le ⟨1998, 6, 30⟩

/-- § 276 Abs 3: Weiter nach dem GSVG versichert? Nur Gesellschafter-Geschäftsführer, die am 31. Dezember 1998 nach § 2
    Abs 1 Z 3 (bei Wirtschaftstreuhänder-Gesellschaften am 31. Dezember 1999 nach § 3 Abs 3) versichert waren und wegen der 55.
    ASVG-Novelle ins ASVG fielen; solange die Tätigkeit weitergeht und der Sachverhalt sich nicht ändert.
    @key p276/abs3 -/
def fortbestandGf (versichertStichtag wuerdeAsvg taetigkeitWeiter : Bool) (sachverhaltGeaendert : Wertung) : Wertung :=
  if versichertStichtag && wuerdeAsvg && taetigkeitWeiter then nicht sachverhaltGeaendert else nein

/-- Freiberufliche Gruppen des § 273 Abs 5 und 6. -/
inductive Beruf where
  /-- Bildende Künstler. -/
  | bildendeKunst
  /-- Pflichtmitglieder der Tierärztekammern. -/
  | tierarzt
  /-- Mitglieder der Österreichischen Dentistenkammer. -/
  | dentist
  /-- Mitglieder der Kammer der Wirtschaftstreuhänder. -/
  | wirtschaftstreuhaender
  /-- Freiberuflich tätige Journalisten. -/
  | journalist
  deriving DecidableEq, Repr

/-- Was sich seit 1999 geändert hat. -/
inductive Aenderung where
  /-- Nichts. -/
  | keine
  /-- Nur eine Pension ist angefallen oder die Versicherung ruht nach § 22a K-SVFG. -/
  | pensionOderRuhen
  /-- Der maßgebliche Sachverhalt hat sich geändert. -/
  | andere
  /-- Unklar. -/
  | unklar
  deriving DecidableEq, Repr

/-- § 273 Abs 6: Bleibt die Kranken- und Unfallversicherung nach dem ASVG? Nur bildende Künstler, Tierärzte und Dentisten, die
    am 31. Dezember 1999 nach dem ASVG versichert waren, nach dem GSVG zu versichern wären und die Tätigkeit weiter ausüben.
    @key p273/abs6/satz1
    @key p273/abs6/satz2 -/
def fortbestandAsvg273 (beruf : Beruf) (asvgEnde1999 waereGsvg taetigkeitWeiter : Bool) (a : Aenderung) : Wertung :=
  let gruppe : Bool := decide (beruf = .bildendeKunst) || decide (beruf = .tierarzt) || decide (beruf = .dentist)
  if gruppe && asvgEnde1999 && waereGsvg && taetigkeitWeiter then
    (match a with
      | .keine => ja
      | .pensionOderRuhen => ja
      | .andere => nein
      | .unklar => offen)
  else nein

/-- § 273 Abs 5: Bleibt die Pensionsversicherung nach dem GSVG trotz der Ausnahme des § 4 Abs 1 Z 5 ab 2000? Nur auf Antrag
    bis 31. Dezember 2003; `false` heißt: Abs 5 hält nicht (ohne Ausnahme besteht die Versicherung ohnehin).
    @key p273/abs5/satz1
    @key p273/abs5/satz2 -/
def bleibtPv273 (versichertEnde1999 ausgenommenAb2000 : Bool) (antrag : Option Datum) : Bool :=
  versichertEnde1999 && ausgenommenAb2000 && antrag.any (fun a => a.le ⟨2003, 12, 31⟩)

/-- § 291 Abs 3: Ziviltechniker-Künstler bleiben auf Antrag bis 180 Beitragsmonate pflichtversichert.
    @key p291/abs3/satz1
    @key p291/abs3/satz2 -/
def bisMonate180 (kuenstlerEnde2000 ausgenommenNach5 ziviltechnikerBefugnis : Bool) (antrag : Option Datum)
    (beitragsmonate : Nat) : Bool :=
  kuenstlerEnde2000 && ausgenommenNach5 && ziviltechnikerBefugnis && antrag.any (fun a => a.le ⟨2003, 12, 31⟩) &&
    decide (beitragsmonate < 180)

/-- § 291 Abs 4: andere am 31. Dezember 2000 nach § 281 Abs 4a oder § 581 Abs 1a ASVG Versicherte, ab 2001 nach § 4 Abs 1
    Z 5 oder 6 ausgenommen, bleiben auf Antrag bis Ende 2003 versichert.
    @key p291/abs4/satz1
    @key p291/abs4/satz2 -/
def bleibtPv291 (versichertEnde2000 ausgenommenAb2001 : Bool) (antrag : Option Datum) : Bool :=
  versichertEnde2000 && ausgenommenAb2001 && antrag.any (fun a => a.le ⟨2003, 12, 31⟩)

/-- Der Bezugstag der Befreiung: § 273 Abs 7, verschoben durch § 276 Abs 5 und § 291 Abs 5. -/
inductive Bezug where
  /-- Ursprüngliche Einbeziehung 1998. -/
  | j1998
  /-- Durch die 23. Novelle Einbezogene (§ 276 Abs 5). -/
  | j2000
  /-- Kunstschaffende (§ 291 Abs 5). -/
  | j2001
  deriving DecidableEq, Repr

def Bezug.tag : Bezug → Datum
  | .j1998 => ⟨1998, 1, 1⟩
  | .j2000 => ⟨2000, 1, 1⟩
  | .j2001 => ⟨2001, 1, 1⟩

/-- § 273 Abs 7: Befreiung für Personen, die erst durch § 2 Abs 1 Z 4 pensionsversichert würden (`neuNachZ4`), von der Pensionsversicherung mit 50 am Bezugstag und weniger als 180 Beitragsmonaten, Antrag binnen
    einem Jahr ab der Verständigung (Eingabe) und spätestens am 31. Dezember 2001, nicht bei Auswirkung auf eine schon zuerkannte
    Leistung.
    @key p273/abs7/satz1
    @key p273/abs7/satz5
    @key p291/abs5 -/
def befreit273 (b : Bezug) (neuNachZ4 : Bool) (geburt : Datum) (beitragsmonate : Nat) (antrag : Option Datum) (binnenJahr wirktAufLeistung : Bool) :
    Bool :=
  neuNachZ4 && Datum.vollendetBisAblauf geburt b.tag 50 && decide (beitragsmonate < 180) &&
    antrag.any (fun a => a.le ⟨2001, 12, 31⟩) && binnenJahr && !wirktAufLeistung

/-- § 273 Abs 7 Satz 3 und 4: Widerruf des Befreiungsantrags bis 31. Dezember 2002, ausgeschlossen, wenn er sich schon auf eine
    Leistung ausgewirkt hat.
    @key p273/abs7/satz3
    @key p273/abs7/satz4 -/
def widerrufMoeglich (am : Datum) (ausgewirkt : Bool) : Bool := am.le ⟨2002, 12, 31⟩ && !ausgewirkt

/-- § 273 Abs 8: ausgenommen, wer am 1. Jänner 1998 das Anfallsalter für die vorzeitige Alterspension wegen Erwerbsunfähigkeit
    erreicht hatte, außer er war am 31. Dezember 1997 nach § 3 Abs 3 oder § 4 Abs 3 ASVG versichert.
    @key p273/abs8/satz1
    @key p273/abs8/satz2 -/
def ausgenommen273Abs8 (anfallsalterErreicht versichertEnde1997 : Bool) : Bool :=
  anfallsalterErreicht && !versichertEnde1997

/-- § 291 Abs 6: Kunstschaffende mit 55 am 1. Jänner 2001 sind ausgenommen, außer sie waren am 31. Dezember 2000 nach § 3
    Abs 3 Z 4 oder § 4 Abs 3 Z 3 ASVG (Fassung Ende 1999) versichert.
    @key p291/abs6/satz1
    @key p291/abs6/satz2 -/
def ausgenommen291Abs6 (kunstschaffend : Bool) (geburt : Datum) (versichertEnde2000 : Bool) : Bool :=
  kunstschaffend && Datum.vollendetBisAblauf geburt ⟨2001, 1, 1⟩ 55 && !versichertEnde2000

/-- Wie die Person in die Krankenversicherung kam. -/
inductive Einbeziehung where
  /-- Durch die Neuregelung ab 1998. -/
  | uebergang
  /-- Durch einen späteren Eintritt der Pflichtversicherung. -/
  | spaeter
  deriving DecidableEq, Repr

/-- § 273 Abs 13 Satz 1: Kann der private Krankenversicherungsvertrag aufgekündigt werden? Nur wenn er beim Eintritt bestand und
    die Kündigung innerhalb von sechs Monaten erklärt wird; für spätere Einbeziehungen ist offen, ob die Bestimmung gilt.
    @key p273/abs13/satz1 -/
def kvVertragKuendbar (e : Einbeziehung) (privatVersichert : Bool) (eintritt kuendigung : Datum) : Wertung :=
  if privatVersichert then
    und ((Regel.art5.ende (argKalender .offen) (Datum.plusMonate eintritt 6).toTag).rechtzeitig kuendigung.toTag)
      (match e with | .uebergang => ja | .spaeter => offen)
  else nein

/-- § 273 Abs 13 Satz 2: Prämien für die Zeit nach dem Erlöschen des Vertrages sind nicht zu erstatten; für die Zeit davor
    sagt der Satz nichts.
    @key p273/abs13/satz2 -/
def praemienErstattung (nachErloeschen : Bool) : Wertung := if nachErloeschen then nein else offen

/-- § 274 Abs 3: Die Ausnahme von der Krankenversicherung aus 1999 bleibt, solange der damals
    maßgebliche Sachverhalt unverändert ist.
    @key p274/abs3/satz1 -/
def kvAusnahmeBleibt274 (pensionEnde1999 ausgenommenEnde1999 : Bool) (sachverhaltGeaendert : Wertung) : Wertung :=
  if pensionEnde1999 && ausgenommenEnde1999 then nicht sachverhaltGeaendert else nein

/-- Die Vorschriften, deren alte Fassung § 306 Abs 3, 3a und 6 weiter gelten lassen. -/
inductive Vorschrift where
  /-- § 3 Abs 3. -/
  | p3abs3
  /-- § 26 Abs 4 und 5. -/
  | p26abs45
  /-- § 33 Abs 1. -/
  | p33abs1
  deriving DecidableEq, Repr

/-- Welche Fassung gilt für diese Person? -/
inductive Fassung where
  /-- Die geltende Fassung. -/
  | geltend
  /-- Die Fassung vom 31. Dezember 2004 (nicht modelliert). -/
  | ende2004
  /-- §§ 116 und 116a an Stelle des § 3 Abs 3. -/
  | p116und116a
  deriving DecidableEq, Repr

/-- § 306 Abs 3, 3a und 6: Für vor 1955 Geborene gilt statt § 3 Abs 3 das Recht der §§ 116 und 116a, und §§ 26 Abs 4 und 5
    sowie 33 Abs 1 in der Fassung 2004.
    @key p306/abs3a
    @key p306/abs6 -/
def fassung306 (geburt : Datum) (v : Vorschrift) : Fassung :=
  if geburt.lt ⟨1955, 1, 1⟩ then
    (match v with | .p3abs3 => .p116und116a | .p26abs45 => .ende2004 | .p33abs1 => .ende2004)
  else .geltend

/-- § 306 Abs 3: die Teilversicherung des § 3 Abs 3 nur für ab 1955 Geborene.
    @key p306/abs3 -/
def teilversichert306 (geburt : Datum) (zuletzt : Pflicht.Zuletzt) (f : Pflicht.PvFall) : Bool :=
  !geburt.lt ⟨1955, 1, 1⟩ && Pflicht.pvTeil zuletzt f

/-! ## Sätze -/

theorem z4_beginn :
    z4Ab .uebrige = ⟨1998, 1, 1⟩ ∧ z4Ab .freiberufler = ⟨2000, 1, 1⟩ ∧ z4Ab .kunstschaffende = ⟨2001, 1, 1⟩ := by decide

/-- § 276 Abs 4 beidseitig des 30. Juni 1998. -/
theorem kommanditist_stichtag :
    kommanditistAlt ⟨1998, 6, 30⟩ = true ∧ kommanditistAlt ⟨1998, 7, 1⟩ = false := by decide

theorem gf_fortbestand_beispiele :
    fortbestandGf true true true nein = ja ∧ fortbestandGf true true true ja = nein ∧
    fortbestandGf true true true offen = offen ∧ fortbestandGf false true true nein = nein ∧
    fortbestandGf true false true nein = nein ∧ fortbestandGf true true false offen = nein := by decide

/-- Ein Pensionsbezug beendet die ASVG-Versicherung eines Tierarzts nicht; ein geänderter Sachverhalt schon. -/
theorem pension_aendert_nichts_273 :
    fortbestandAsvg273 .tierarzt true true true .pensionOderRuhen = ja ∧
    fortbestandAsvg273 .tierarzt true true true .keine = ja ∧
    fortbestandAsvg273 .dentist true true true .andere = nein ∧
    fortbestandAsvg273 .bildendeKunst true true true .unklar = offen ∧
    fortbestandAsvg273 .dentist true true true .keine = ja ∧
    fortbestandAsvg273 .wirtschaftstreuhaender true true true .keine = nein ∧
    fortbestandAsvg273 .journalist true true true .keine = nein ∧
    fortbestandAsvg273 .tierarzt false true true .keine = nein ∧
    fortbestandAsvg273 .tierarzt true false true .keine = nein ∧
    fortbestandAsvg273 .tierarzt true true false .keine = nein := by decide

theorem pv_antrag_2003 :
    bleibtPv273 true true (some ⟨2003, 12, 31⟩) = true ∧ bleibtPv273 true true (some ⟨2004, 1, 1⟩) = false ∧
    bleibtPv273 true true none = false ∧ bleibtPv273 false true (some ⟨2003, 1, 1⟩) = false ∧
    bleibtPv273 true false (some ⟨2003, 1, 1⟩) = false ∧
    bleibtPv291 true true (some ⟨2003, 12, 31⟩) = true ∧ bleibtPv291 true true (some ⟨2004, 1, 1⟩) = false ∧
    bleibtPv291 false true (some ⟨2003, 1, 1⟩) = false ∧ bleibtPv291 true false (some ⟨2003, 1, 1⟩) = false := by decide

theorem ziviltechniker_180 :
    bisMonate180 true true true (some ⟨2003, 12, 31⟩) 179 = true ∧ bisMonate180 true true true (some ⟨2003, 12, 31⟩) 180 = false ∧
    bisMonate180 true true true (some ⟨2004, 1, 1⟩) 0 = false ∧ bisMonate180 true true false (some ⟨2003, 1, 1⟩) 0 = false ∧
    bisMonate180 true false true (some ⟨2003, 1, 1⟩) 0 = false ∧ bisMonate180 false true true (some ⟨2003, 1, 1⟩) 0 = false := by
  decide

/-- Mit 50 am 1. Jänner 1998, das heißt geboren bis 2. Jänner 1948; 179 Beitragsmonate, Antrag bis Ende 2001. -/
theorem befreiung_grenzen :
    befreit273 .j1998 true ⟨1948, 1, 2⟩ 179 (some ⟨2001, 12, 31⟩) true false = true ∧
    befreit273 .j1998 true ⟨1948, 1, 3⟩ 179 (some ⟨2001, 12, 31⟩) true false = false ∧
    befreit273 .j1998 true ⟨1948, 1, 2⟩ 180 (some ⟨2001, 12, 31⟩) true false = false ∧
    befreit273 .j1998 true ⟨1948, 1, 2⟩ 179 (some ⟨2002, 1, 1⟩) true false = false ∧
    befreit273 .j1998 true ⟨1948, 1, 2⟩ 179 (some ⟨2001, 1, 1⟩) false false = false ∧
    befreit273 .j1998 true ⟨1948, 1, 2⟩ 179 (some ⟨2001, 1, 1⟩) true true = false ∧
    befreit273 .j1998 true ⟨1948, 1, 2⟩ 179 none true false = false ∧
    befreit273 .j2000 true ⟨1950, 1, 2⟩ 0 (some ⟨2001, 1, 1⟩) true false = true ∧
    befreit273 .j2000 true ⟨1950, 1, 3⟩ 0 (some ⟨2001, 1, 1⟩) true false = false ∧
    befreit273 .j2001 true ⟨1951, 1, 2⟩ 0 (some ⟨2001, 1, 1⟩) true false = true ∧
    befreit273 .j2001 true ⟨1951, 1, 3⟩ 0 (some ⟨2001, 1, 1⟩) true false = false ∧
    befreit273 .j1998 false ⟨1948, 1, 2⟩ 0 (some ⟨2001, 1, 1⟩) true false = false := by decide

theorem widerruf273_grenzen :
    widerrufMoeglich ⟨2002, 12, 31⟩ false = true ∧ widerrufMoeglich ⟨2003, 1, 1⟩ false = false ∧
    widerrufMoeglich ⟨2000, 1, 1⟩ true = false := by decide

theorem abs8_und_abs6 :
    ausgenommen273Abs8 true false = true ∧ ausgenommen273Abs8 true true = false ∧ ausgenommen273Abs8 false false = false ∧
    ausgenommen291Abs6 true ⟨1946, 1, 2⟩ false = true ∧ ausgenommen291Abs6 true ⟨1946, 1, 3⟩ false = false ∧
    ausgenommen291Abs6 true ⟨1946, 1, 2⟩ true = false ∧ ausgenommen291Abs6 false ⟨1946, 1, 2⟩ false = false := by decide

/-- Eintritt am 1. März 2027, Kündigung bis 1. September 2027; danach nichts, und für spätere Einbeziehungen offen. -/
theorem kvVertrag_beispiele :
    kvVertragKuendbar .uebergang true ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ = ja ∧
    kvVertragKuendbar .uebergang true ⟨2027, 3, 1⟩ ⟨2027, 9, 2⟩ = nein ∧
    kvVertragKuendbar .uebergang false ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = nein ∧
    kvVertragKuendbar .spaeter true ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ = offen ∧
    kvVertragKuendbar .spaeter true ⟨2027, 3, 1⟩ ⟨2027, 9, 2⟩ = nein := by decide +kernel

/-- Endet die Frist am Karfreitag 2027 (26. März), ist eine Erklärung am Ostermontag offen: rechtzeitig nur, wenn der Karfreitag
    als freier Tag zählt. -/
theorem kvVertrag_karfreitag :
    kvVertragKuendbar .uebergang true ⟨2026, 9, 26⟩ ⟨2027, 3, 26⟩ = ja ∧
    kvVertragKuendbar .uebergang true ⟨2026, 9, 26⟩ ⟨2027, 3, 29⟩ = offen ∧
    kvVertragKuendbar .uebergang true ⟨2026, 9, 26⟩ ⟨2027, 3, 31⟩ = nein := by decide +kernel

theorem praemien_nach_erloeschen : praemienErstattung true = nein ∧ praemienErstattung false = offen := by decide

theorem kvAusnahme_274 :
    kvAusnahmeBleibt274 true true nein = ja ∧ kvAusnahmeBleibt274 true true ja = nein ∧
    kvAusnahmeBleibt274 true true offen = offen ∧ kvAusnahmeBleibt274 false true nein = nein ∧
    kvAusnahmeBleibt274 true false nein = nein := by decide

theorem fassung_306_grenze :
    fassung306 ⟨1954, 12, 31⟩ .p3abs3 = .p116und116a ∧ fassung306 ⟨1954, 12, 31⟩ .p26abs45 = .ende2004 ∧
    fassung306 ⟨1954, 12, 31⟩ .p33abs1 = .ende2004 ∧ fassung306 ⟨1955, 1, 1⟩ .p3abs3 = .geltend ∧
    fassung306 ⟨1955, 1, 1⟩ .p33abs1 = .geltend := by decide

/-- Der 1954 Geborene ist trotz Kindererziehung nicht teilversichert, der 1955 Geborene schon. -/
theorem teilversichert_306_grenze :
    teilversichert306 ⟨1954, 12, 31⟩ .gsvgOderFsvg (.erziehung 1 false true) = false ∧
    teilversichert306 ⟨1955, 1, 1⟩ .gsvgOderFsvg (.erziehung 1 false true) = true ∧
    teilversichert306 ⟨1955, 1, 1⟩ .gsvgOderFsvg (.erziehung 49 false true) = false := by decide

end AustrianLawLean.GSVG.UebergangPflicht
