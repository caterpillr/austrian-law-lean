import AustrianLawLean.BAO.Fristen
import AustrianLawLean.Grundlagen.Bundesland

/-!
# Inkrafttreten und Erstanwendung der BAO-Novellen (§§ 323 und 323a BAO)

Fassung: RIS, geltende Fassung seit 1. Jänner 2027, CC BY 4.0, BAO (Gesetzesnummer `10003940`): § 323
(`NOR40282812`), § 323a (`NOR40118966`).

Zitate:
* **§ 323 Abs 1 BAO:** „Dieses Bundesgesetz tritt am 1. Jänner 1962 in Kraft.“
* **§ 323 Abs 7 Satz 2 BAO:** § 205 ist erstmals auf Abgaben mit Anspruch „nach dem 31. Dezember 1999“ anzuwenden;
  für Ansprüche „vor dem 1. Jänner 2001“ ist „anstelle des 1. Juli der 1. Oktober 2001 für den Beginn der Verzinsung
  maßgebend.“
* **§ 323 Abs 7 Satz 3 BAO:** § 214 Abs. 4 lit. e ist erstmals auf Abgaben anzuwenden, „für die der Abgabenanspruch am
  31. Dezember 2000 entstanden ist.“
* **§ 323 Abs 45 Satz 3 BAO:** §§ 131b und 132a für Automaten ab 1. Jänner 2017, für „vor dem 1. Jänner 2016 in Betrieb
  genommene“, nicht entsprechende Automaten „erst ab 1. Jänner 2029“ (BGBl. I Nr. 129/2026, Art 13 Z 23 lit a; davor
  „2027“).
* **§ 323a Abs 1 Z 1 BAO:** Die Fassung BGBl. I Nr. 20/2009 gilt für Landes- und Gemeindeabgaben ab „1. Jänner 2010“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt: §§ 323 und 323a sind Inkrafttretens- und Erstanwendungsregeln; die Judikatur zu den geänderten
Vorschriften steht in deren Modulen.

## Befunde

* **Automatenregel läuft mit Ende 2028 aus (`automaten_bis_2029`):** Für vor 2016 aufgestellte Warenausgabe- und
  Dienstleistungsautomaten, die §§ 131b und 132a nicht entsprechen, gelten diese erst ab 1. Jänner 2029.
* **Ein Satz mit ‚am‘ statt ‚nach‘ (`stichtag_am_31_12_2000`):** § 323 Abs 7 Satz 3 nennt Ansprüche, die *am*
  31. Dezember 2000 entstanden sind, die Nachbarsätze ‚nach‘ diesem Tag. Das Modell folgt dem Wortlaut.

Die Anwendung des § 205c (§ 323 Abs 75) rechnet `BAO.Verzinsung205a.ustAnwendbar`, den Zeitraum des § 205a
(§ 323 Abs 29) `BAO.Verzinsung205a.beginn205a`.

**Annahmen:** Bei Sätzen mit ‚ab‘ zählt der Stichtag mit, bei ‚nach‘ nicht. Der Tag einer Kundmachung oder des
Inkrafttretens, den der Text nicht nennt, ist Eingabe. ‚Erstmals auf im Jahr 2002 ausgeführte Umsätze‘ gilt auch für
spätere.

## Nicht modelliert

Reine Inkrafttretens- und Außerkrafttretenssätze: Die Rechtsfolge hängt nur an der Fassung der geänderten Vorschrift, die in
deren Modul am geltenden Text geprüft wird. Ferner Organisationsregeln des unabhängigen Finanzsenats,
Verordnungsermächtigungen, Evaluierungsaufträge, Anmerkungen und Landesgesetze, die § 323a Abs 3 nennt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 323, 323a BAO | `automaten_bis_2029`, `stichtag_am_31_12_2000`, `erstanwendung_grenztage`, `uebergang_323_sonderfaelle`, `uebergang_323a_faelle`, `bao323_unerledigt_und_laender`

-- @nicht-modelliert p323/abs91: reines Inkrafttreten (§ 211 Abs 8 und § 211a ab 1. Jänner 2026)
-- @nicht-modelliert p323/abs93/satz1: reines Inkrafttreten der Fassungen aus BGBl. I Nr. 129/2026
-- @nicht-modelliert p323/abs93/satz2: Einleitung der Anwendungsregeln
-- @nicht-modelliert p323/abs93/z2: Anwendung von § 211a Abs 3 auf Grundstücksveräußerungen nach dem 31. Dezember 2026; § 211a ist nicht erfasst
-- @nicht-modelliert p323/abs93/z3: Anwendung des § 215a Abs 2 und 3 erst nach Kundmachung der technischen Voraussetzungen; § 215a ist nicht erfasst
-- @nicht-modelliert p323/abs94: Inkrafttreten des § 239 Abs 2 und 3 am 1. Jänner 2028 (gerechnet in `BAO.Rueckzahlung239`), der Rest sind RIS-Anmerkungen
-- @nicht-modelliert p323/abs1: Inkrafttreten der BAO 1962; Grundlage von `BAO.Uebergang317.neueFristGilt`
-- @nicht-modelliert p323/abs2/satz1: reines Inkrafttreten; wirkt nur mit Satz 2 (`neuBeiAnhaengig1993`)
-- @nicht-modelliert p323/abs3/satz1: reines Inkrafttreten
-- @nicht-modelliert p323/abs5/satz1: reines Inkrafttreten
-- @nicht-modelliert p323/abs6/satz2: Regel zur Auslegung bei der Prüfung nach dem nicht mehr geltenden § 187
-- @nicht-modelliert p323/abs7/satz1: Stichtag ist das im Satz nicht genannte Inkrafttreten der Neufassung des § 131
-- @nicht-modelliert p323/abs9/satz2: reines Inkrafttreten
-- @nicht-modelliert p323/abs11/satz3: Fortgeltung des § 292 alter Fassung für Senatsentscheidungen (Organisation)
-- @nicht-modelliert p323/abs12/satz3: Überleitungsfiktion für Verhandlungsanträge von 2002
-- @nicht-modelliert p323/abs13: Organisation und Entsendungen des unabhängigen Finanzsenats
-- @nicht-modelliert p323/abs15/satz1: reines Inkrafttreten
-- @nicht-modelliert p323/abs15/satz2: Verständigungspflicht; Folge steht in `anbringenBeiAlterBehoerde`
-- @nicht-modelliert p323/abs16/satz1: reines Inkrafttreten
-- @nicht-modelliert p323/abs17/satz1: reines Inkrafttreten
-- @nicht-modelliert p323/abs17/satz2: Verständigungspflicht; Folge steht in `anbringenBeiAlterBehoerde`
-- @nicht-modelliert p323/abs18/satz3: sinngemäße Geltung für Amtshandlungen von 2004
-- @nicht-modelliert p323/abs18/satz4: sinngemäße Geltung des § 209a Abs 1 und 2, reiner Verweis
-- @nicht-modelliert p323/abs18/satz5: die Verkürzung ist kein Aufhebungsgrund nach § 299; `BAO.Aufhebung299` nimmt ihn nicht an
-- @nicht-modelliert p323/abs19: reines Inkrafttreten
-- @nicht-modelliert p323/abs20: Verordnungsermächtigung
-- @nicht-modelliert p323/abs23/satz3: reines Inkrafttreten
-- @nicht-modelliert p323/abs24: Außerkrafttreten von Zuständigkeitsvorschriften mit Ausnahme für die ausgelaufene Erbschaftssteuer
-- @nicht-modelliert p323/abs25: reines Inkrafttreten
-- @nicht-modelliert p323/abs26/satz1: reines Inkrafttreten
-- @nicht-modelliert p323/abs30: reines Inkrafttreten
-- @nicht-modelliert p323/abs31: reines Inkrafttreten
-- @nicht-modelliert p323/abs32: reines Inkrafttreten
-- @nicht-modelliert p323/abs33/satz1: reines Inkrafttreten
-- @nicht-modelliert p323/abs34: reines Inkrafttreten
-- @nicht-modelliert p323/abs35: Erstanwendung nach dem Bewertungsgesetz (Einheitswerte nach § 20c), keine Zeitgrenze im Text
-- @nicht-modelliert p323/abs36: In- und Außerkrafttreten
-- @nicht-modelliert p323/abs37: In- und Außerkrafttreten
-- @nicht-modelliert p323/abs39: Fortbestand der Vertretungsbefugnisse
-- @nicht-modelliert p323/abs40: reines Inkrafttreten
-- @nicht-modelliert p323/abs41: reines Inkrafttreten
-- @nicht-modelliert p323/abs45/satz1: reines Inkrafttreten
-- @nicht-modelliert p323/abs45/satz2: reines Inkrafttreten
-- @nicht-modelliert p323/abs45/satz4: Verordnungsgrenze
-- @nicht-modelliert p323/abs45/satz5: Bezugsumsätze für die Registrierkassenpflicht 2016
-- @nicht-modelliert p323/abs46/satz1: reines Inkrafttreten
-- @nicht-modelliert p323/abs47: reines Inkrafttreten
-- @nicht-modelliert p323/abs49: reines Inkrafttreten
-- @nicht-modelliert p323/abs50: reines Inkrafttreten
-- @nicht-modelliert p323/abs51: reines Inkrafttreten
-- @nicht-modelliert p323/abs52: Inkrafttreten und Pilotierung in der Verordnung
-- @nicht-modelliert p323/abs53: reines Inkrafttreten
-- @nicht-modelliert p323/abs54: reines Inkrafttreten
-- @nicht-modelliert p323/abs55/satz1: reines Inkrafttreten
-- @nicht-modelliert p323/abs55/z3: Evaluierungsauftrag
-- @nicht-modelliert p323/abs56: reines Inkrafttreten
-- @nicht-modelliert p323/abs58: reines Inkrafttreten
-- @nicht-modelliert p323/abs59: reines Inkrafttreten
-- @nicht-modelliert p323/abs60/satz1: Anwendung auf alle offenen Verfahren, ohne Zeitgrenze
-- @nicht-modelliert p323/abs61: Stichtag hängt am Teilnehmerverzeichnis nach § 28a ZustG, im Text nicht genannt
-- @nicht-modelliert p323/abs62: reines Inkrafttreten
-- @nicht-modelliert p323/abs63: In- und Außerkrafttreten
-- @nicht-modelliert p323/abs64: Vorschriften treten nicht in Kraft
-- @nicht-modelliert p323/abs65: Inkrafttreten; aufgehobene Bewilligungsbescheide nach § 90a alter Fassung
-- @nicht-modelliert p323/abs67: reines Inkrafttreten
-- @nicht-modelliert p323/abs68: rückwirkende Umsatzgrenze des § 125, die hier nicht genannt ist, und Verordnungsfiktion
-- @nicht-modelliert p323/abs70: reines Inkrafttreten
-- @nicht-modelliert p323/abs71: Außerkrafttreten des § 323c Abs 18
-- @nicht-modelliert p323/abs72/satz1: reines Inkrafttreten
-- @nicht-modelliert p323/abs72/satz3: Evaluierungsauftrag
-- @nicht-modelliert p323/abs72/satz4: Berichtspflicht an den Nationalrat
-- @nicht-modelliert p323/abs73/satz1: reines Inkrafttreten
-- @nicht-modelliert p323/abs73/satz3: reines Inkrafttreten
-- @nicht-modelliert p323/abs76/satz1: reines Außerkrafttreten
-- @nicht-modelliert p323/abs76/satz3: reines Inkrafttreten
-- @nicht-modelliert p323/abs76/satz5: reines Inkrafttreten
-- @nicht-modelliert p323/abs77/satz2: Verordnungsermächtigung
-- @nicht-modelliert p323/abs77/satz3: Verordnungsgrenze
-- @nicht-modelliert p323/abs77/satz4: Beobachtungsauftrag an die Finanzämter
-- @nicht-modelliert p323/abs78: reines Inkrafttreten
-- @nicht-modelliert p323/abs79: reines Inkrafttreten
-- @nicht-modelliert p323/abs80: reines Inkrafttreten
-- @nicht-modelliert p323/abs81: reines Inkrafttreten
-- @nicht-modelliert p323/abs83/satz1: reines Inkrafttreten
-- @nicht-modelliert p323/abs84: Inkrafttreten und Verordnungen
-- @nicht-modelliert p323/abs85: reines Inkrafttreten
-- @nicht-modelliert p323/abs86/satz1: reines Inkrafttreten
-- @nicht-modelliert p323/abs86/satz3: Fortführung anhängiger Verfahren durch das Finanzamt Österreich (Organisation)
-- @nicht-modelliert p323/abs87: reines Inkrafttreten
-- @nicht-modelliert p323/abs88: Außer- und Inkrafttreten; § 85a gilt bis Ende 2026
-- @nicht-modelliert p323/abs89: Inkrafttreten, teils abhängig von technischen Voraussetzungen
-- @nicht-modelliert p323/abs90: reines Inkrafttreten
-- @nicht-modelliert p323/abs92: Inkrafttreten ab 2027 und Anmerkungen
-- @nicht-modelliert p323a/abs1/satz1: Einleitungssatz
-- @nicht-modelliert p323a/abs1/z1: Inkrafttreten für Landes- und Gemeindeabgaben ab 2010 (`Regel.landesabgaben2010`) und Verordnungen
-- @nicht-modelliert p323a/abs1/z4: Vertrauensschutz für vor 2010 erlassene Zurückweisungsbescheide
-- @nicht-modelliert p323a/abs1/z5/satz3: sinngemäße Geltung des § 209a Abs 1 und 2
-- @nicht-modelliert p323a/abs1/z5/satz4: die Einführung des § 209 Abs 3 ist kein Aufhebungsgrund nach § 299
-- @nicht-modelliert p323a/abs2: Datenschutzrechtliche Befugnis zur Personenbezeichnung
-- @nicht-modelliert p323a/abs3/z1: Landesgesetz
-- @nicht-modelliert p323a/abs3/z2: Landesgesetz
-- @nicht-modelliert p323a/abs3/z3: Landesgesetz
-- @nicht-modelliert p323a/abs3/z4: Landesgesetz
-- @nicht-modelliert p323a/abs3/z5: Landesgesetz
-- @nicht-modelliert p323a/abs3/z6: Landesgesetz
-- @nicht-modelliert p323a/abs3/z7: Landesgesetz
-- @nicht-modelliert p323a/abs3/z8: Landesgesetz
-- @nicht-modelliert p323a/abs3/z9: Landesgesetz

namespace AustrianLawLean.BAO.Uebergang323

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.BAO.Fristen (Frist)

/-- Erstanwendungsregeln, deren Stichtag der Text nennt. Der Tag ist jeweils der, auf den die Regel abstellt. -/
inductive Regel where
  /-- Abs 4: § 189 ist *nicht mehr* anzuwenden; der Zeitpunkt. -/
  | ende189
  /-- Abs 6: § 187 *nicht mehr* auf Einkünfte; Ende des Wirtschaftsjahres. -/
  | ende187
  /-- Abs 7 Satz 2: § 205 (Fassung 2000); Entstehen des Anspruchs. -/
  | paragraf205_2000
  /-- Abs 7 Satz 4: § 240; Entstehen des Anspruchs. -/
  | paragraf240_2001
  /-- Abs 8: §§ 210 Abs 6, 212, 212a Abs 7, 214 Abs 5, 217, 230; Entstehen des Anspruchs. -/
  | stundung2002
  /-- Abs 9 Satz 1: §§ 45a, 125 Abs 1 lit a; Ausführung des Umsatzes. -/
  | umsatz2002
  /-- Abs 9 Satz 3: § 125 Abs 1 lit b; Stichtag der Werte. -/
  | wert2002
  /-- Abs 10: die Verfahrensnovelle 2002 (Inkrafttreten). -/
  | berufungsreform2003
  /-- Abs 11 Satz 1: §§ 201, 214 Abs 2; Entstehen des Anspruchs. -/
  | paragraf201_2003
  /-- Abs 11 Satz 2: Bindungswirkung von Berufungsentscheidungen; Tag der Erlassung. -/
  | bindung2003
  /-- Abs 17 Satz 6: § 205 Abs 2; Entstehen des Anspruchs (ESt, KSt). -/
  | paragraf205abs2_2005
  /-- Abs 17 Satz 7: §§ 212 Abs 2, 212a Abs 9; Zeitraum. -/
  | zinsen2005
  /-- Abs 17 Satz 5: § 80; Beendigung der Liquidation. -/
  | liquidation2005
  /-- Abs 21: §§ 124, 125; Beginn des Wirtschaftsjahres. -/
  | wirtschaftsjahr2007
  /-- Abs 22 Satz 1: §§ 121a, 160 Abs 1; Erwerb. -/
  | erwerb2008
  /-- Abs 23 Satz 2: § 214 Abs 4; Entstehen des Anspruchs. -/
  | paragraf214_2010
  /-- Abs 23 Satz 4: § 239a; Entstehen des Anspruchs. -/
  | paragraf239a_2001
  /-- Abs 27: §§ 207 Abs 2, 209 Abs 4; Entstehen des Anspruchs. -/
  | verjaehrung2003
  /-- Abs 43: § 125 Abs 1 lit a; Ausführung des Umsatzes (2013 und 2014). -/
  | umsatz2013
  /-- Abs 44 Satz 2: § 240a; Tag der Einbehaltung. -/
  | einbehaltung2015
  /-- Abs 46 Satz 2: § 209 Abs 5; Entstehen der Steuerschuld. -/
  | paragraf209abs5_2006
  /-- Abs 48: § 45 Abs 1a; Tag der Veranstaltung. -/
  | veranstaltung2016
  /-- Abs 57: § 22; Verwirklichung des Sachverhalts. -/
  | paragraf22_2019
  /-- Abs 66 Satz 1: § 158 Abs 4f; Tag der Auszahlung. -/
  | auszahlung2020
  /-- Abs 72 Satz 2: Anträge auf Begleitung der Unternehmensübertragung. -/
  | uebertragung2025
  /-- Abs 73 Satz 2: §§ 183 Abs 3, 270; Eingang der Beschwerde bzw. Vorlage. -/
  | vorlage2022
  /-- Abs 73 Satz 4: § 126 Abs 3; Tag des Zuflusses. -/
  | zufluss2023
  /-- Abs 74: §§ 202, 205, 240, 240a; Tag der Vorausmeldung oder des Antrags. -/
  | antrag2023
  /-- Abs 76 Satz 2: § 61 Abs 4 Z 6 alter Fassung *weiter* anzuwenden; Zeitraum. -/
  | altzeitraum2024
  /-- Abs 76 Satz 6 und 7: §§ 212, 227a Z 1; Antrag bzw. Bekanntgabe des Mahnschreibens. -/
  | antrag2024
  /-- Abs 77 und 82: § 134a; Ende des Veranlagungszeitraums. -/
  | veranlagung2023
  /-- § 323a Abs 1 Z 1 und 5 Satz 1: Landes- und Gemeindeabgaben. -/
  | landesabgaben2010
  /-- § 323a Abs 1 Z 6: Entstehen des Anspruchs. -/
  | landesAnspruch2010
  /-- § 323a Abs 4: § 239a für Länder; Entstehen des Anspruchs. -/
  | landes239a_1995
  deriving DecidableEq, Repr

/-- Ist der Tag erfasst? Bei `ende189` und `ende187` heißt `true`: die alte Vorschrift ist nicht mehr anzuwenden; bei
    `altzeitraum2024`: die alte Vorschrift gilt weiter.
    @key p323/abs4
    @key p323/abs6/satz1
    @key p323/abs7/satz4
    @key p323/abs8/satz1
    @key p323/abs9/satz1
    @key p323/abs9/satz3
    @key p323/abs11/satz1
    @key p323/abs11/satz2
    @key p323/abs17/satz5
    @key p323/abs17/satz6
    @key p323/abs17/satz7
    @key p323/abs21
    @key p323/abs22/satz1
    @key p323/abs23/satz2
    @key p323/abs23/satz4
    @key p323/abs27
    @key p323/abs43
    @key p323/abs44/satz2
    @key p323/abs46/satz2
    @key p323/abs48
    @key p323/abs57
    @key p323/abs66/satz1
    @key p323/abs72/satz2
    @key p323/abs73/satz2
    @key p323/abs73/satz4
    @key p323/abs74
    @key p323/abs76/satz2
    @key p323/abs76/satz6
    @key p323/abs76/satz7
    @key p323/abs77/satz1
    @key p323/abs82
    @key p323a/abs1/z5/satz1
    @key p323a/abs1/z6
    @key p323a/abs4 -/
def erfasst (r : Regel) (tag : Datum) : Bool :=
  match r with
  | .ende189 => Datum.lt ⟨1993, 12, 31⟩ tag
  | .ende187 => Datum.lt ⟨1996, 12, 31⟩ tag
  | .paragraf205_2000 => Datum.lt ⟨1999, 12, 31⟩ tag
  | .paragraf240_2001 | .paragraf239a_2001 => Datum.lt ⟨2000, 12, 31⟩ tag
  | .stundung2002 => Datum.lt ⟨2001, 12, 31⟩ tag
  | .umsatz2002 => Datum.le ⟨2002, 1, 1⟩ tag
  | .wert2002 => Datum.le ⟨2002, 1, 1⟩ tag
  | .berufungsreform2003 | .bindung2003 => Datum.le ⟨2003, 1, 1⟩ tag
  | .paragraf201_2003 | .verjaehrung2003 => Datum.lt ⟨2002, 12, 31⟩ tag
  | .paragraf205abs2_2005 => Datum.lt ⟨2004, 12, 31⟩ tag
  | .zinsen2005 | .liquidation2005 => Datum.lt ⟨2005, 1, 31⟩ tag
  | .wirtschaftsjahr2007 => Datum.lt ⟨2006, 12, 31⟩ tag
  | .erwerb2008 => Datum.lt ⟨2008, 7, 31⟩ tag
  | .paragraf214_2010 => Datum.lt ⟨2009, 12, 31⟩ tag
  | .umsatz2013 => Datum.le ⟨2013, 1, 1⟩ tag
  | .einbehaltung2015 => Datum.lt ⟨2014, 12, 31⟩ tag
  | .paragraf209abs5_2006 => Datum.lt ⟨2005, 12, 31⟩ tag
  | .veranstaltung2016 => Datum.le ⟨2016, 1, 1⟩ tag
  | .paragraf22_2019 => Datum.lt ⟨2019, 1, 1⟩ tag
  | .auszahlung2020 => Datum.lt ⟨2019, 12, 31⟩ tag
  | .uebertragung2025 => Datum.le ⟨2025, 1, 1⟩ tag
  | .vorlage2022 => Datum.lt ⟨2022, 8, 31⟩ tag
  | .zufluss2023 => Datum.lt ⟨2023, 1, 1⟩ tag
  | .antrag2023 => Datum.lt ⟨2022, 12, 31⟩ tag
  | .altzeitraum2024 => Datum.lt tag ⟨2024, 1, 1⟩
  | .antrag2024 => Datum.lt ⟨2023, 12, 31⟩ tag
  | .veranlagung2023 => Datum.lt ⟨2022, 12, 31⟩ tag
  | .landesabgaben2010 => Datum.le ⟨2010, 1, 1⟩ tag
  | .landesAnspruch2010 => Datum.lt ⟨2009, 12, 31⟩ tag
  | .landes239a_1995 => Datum.lt ⟨1994, 12, 31⟩ tag

/-- Abs 10: Gilt die Verfahrensnovelle 2002? Ab 1. Jänner 2003 und, soweit sie Berufungen und Devolutionsanträge
    betrifft, auch für alle an diesem Tag unerledigten (`betrifftUnerledigt2003`), gleich wann sie eingebracht wurden.
    @key p323/abs10 -/
def neufassung2003Gilt (tag : Datum) (betrifftUnerledigt2003 : Bool) : Bool :=
  erfasst .berufungsreform2003 tag || betrifftUnerledigt2003

/-- § 323a Abs 1 Z 7: § 212a in Burgenland, Tirol und Vorarlberg erstmals für nach dem 31. Dezember 2009 eingebrachte
    Anträge auf Aussetzung. `none`: Für die anderen Länder sagt die Ziffer nichts.
    @key p323a/abs1/z7 -/
def aussetzungLandNeu2010 (land : AustrianLawLean.Grundlagen.Bundesland) (antragAm : Datum) : Option Bool :=
  match land with
  | .burgenland | .tirol | .vorarlberg => some (Datum.lt ⟨2009, 12, 31⟩ antragAm)
  | _ => none

/-! ## Verzinsung, Anbringen und Verfügungen -/

/-- Abs 7 Satz 2: Beginn der Anspruchsverzinsung nach § 205 (Fassung 2000) für die Abgabe eines Jahres: statt 1. Juli
    der 1. Oktober 2001 für Ansprüche vor 2001. `none`: § 205 nicht anzuwenden (Anspruch bis Ende 1999).
    `folgejahr` ist der 1. Juli des Folgejahres.
    @key p323/abs7/satz2 -/
def verzinsungsbeginn205 (anspruch folgejahr : Datum) : Option Datum :=
  if !erfasst .paragraf205_2000 anspruch then none
  else if Datum.lt anspruch ⟨2001, 1, 1⟩ then some ⟨2001, 10, 1⟩
  else some folgejahr

/-- Abs 7 Satz 3: § 214 Abs 4 lit e, Wortlaut: der Anspruch ist *am* 31. Dezember 2000 entstanden.
    @key p323/abs7/satz3 -/
def paragraf214e (anspruch : Datum) : Bool := anspruch == ⟨2000, 12, 31⟩

/-- Abs 8 Satz 2: Für Ansprüche vor 2002 gelten die Zweiwochenfristen der §§ 212 Abs 3, 218 Abs 2 und 6 alter Fassung
    als Monatsfrist. `none`: neue Regeln.
    @key p323/abs8/satz2 -/
def alteZweiwochenfrist (anspruch : Datum) : Option Frist :=
  if Datum.lt anspruch ⟨2002, 1, 1⟩ then some (.monate 1) else none

/-- Abs 9 Satz 4: § 188 alter Fassung letztmalig für Feststellungen betreffend das Jahr 2000.
    @key p323/abs9/satz4 -/
def altes188 (jahr : Nat) : Bool := decide (jahr ≤ 2000)

/-- Abs 12: Anträge auf Entscheidung durch den ganzen Senat bzw. auf mündliche Berufungsverhandlung bis 31. Jänner 2003.
    @key p323/abs12/satz1
    @key p323/abs12/satz2 -/
def antragAbs12Rechtzeitig (antragAm : Datum) : Bool := Datum.le antragAm ⟨2003, 1, 31⟩

/-- Abs 3, 5, 15 und 17: Kann nach einem Zuständigkeitsübergang noch bei der alten Behörde eingebracht werden? Solange
    die Verständigung nicht ergangen ist.
    @key p323/abs3/satz3
    @key p323/abs5/satz3
    @key p323/abs15/satz3
    @key p323/abs17/satz3 -/
def anbringenBeiAlterBehoerde (anbringenAm : Datum) (verstaendigtAm : Option Datum) : Bool :=
  match verstaendigtAm with
  | none => true
  | some v => Datum.lt anbringenAm v

/-- Abs 3, 5, 15 und 17: Verliert eine Verfügung nach § 71 (Delegierung) ihre Wirkung? Soweit sie der Neufassung
    entgegensteht, ab deren Inkrafttreten.
    @key p323/abs3/satz2
    @key p323/abs5/satz2
    @key p323/abs15/satz4
    @key p323/abs17/satz4 -/
def verfuegungUnwirksam (widerspricht : Bool) (inkraft tag : Datum) : Bool := widerspricht && Datum.le inkraft tag

/-- Abs 2 Satz 2: §§ 44 Abs 2 und die neue Paragrafenbezeichnung gelten auf am 1. Juli 1993 anhängige Verfahren noch
    nicht.
    @key p323/abs2/satz2 -/
def neuBeiAnhaengig1993 (tag : Datum) (verfahrenAnhaengigAm1Juli : Bool) : Bool :=
  Datum.le ⟨1993, 7, 1⟩ tag && !verfahrenAnhaengigAm1Juli

/-! ## Verjährung, Aufzählungen und Übergänge -/

/-- Abs 16 und 18: Ab wann gelten § 209 Abs 3 (Fassung 2004) bzw. § 209 Abs 1: ab 1. Jänner 2005, für
    Nachforderungen und Gutschriften nach einer vor 2005 begonnenen Außenprüfung erst ab 1. Jänner 2006.
    @key p323/abs16/satz2
    @key p323/abs18/satz1
    @key p323/abs18/satz2 -/
def paragraf209Ab (pruefungsbeginnVor2005 : Bool) : Datum :=
  if pruefungsbeginnVor2005 then ⟨2006, 1, 1⟩ else ⟨2005, 1, 1⟩

/-- § 323a Abs 1 Z 5 Satz 2: Für Nachschaufolgen gilt Landesrecht noch 2010, wenn die Amtshandlung vor 2010 begann;
    dann gilt § 209 erst ab 1. Jänner 2011.
    @key p323a/abs1/z5/satz2 -/
def landes209Ab (nachschauBeginnVor2010 : Bool) : Datum :=
  if nachschauBeginnVor2010 then ⟨2011, 1, 1⟩ else ⟨2010, 1, 1⟩

/-- Abs 22 Satz 2: Bei der Zusammenrechnung nach § 121a Abs 2 zählen Erwerbe vor dem 1. August 2008 nicht.
    @key p323/abs22/satz2 -/
def zaehltBeiZusammenrechnung (erwerb : Datum) : Bool := Datum.le ⟨2008, 8, 1⟩ erwerb

/-- Abs 23 Satz 1: § 188 Abs 4 lit c (Fassung 2009) erstmals auf Feststellungen, die das Jahr 2008 betreffen.
    @key p323/abs23/satz1 -/
def neues188lit_c (jahr : Nat) : Bool := decide (2008 ≤ jahr)

/-- Abs 26: § 14 Abs 2: neu, wenn das Insolvenzverfahren nach dem 30. Juni 2010 eröffnet wurde, sonst alt.
    @key p323/abs26/satz2
    @key p323/abs26/satz3 -/
def neues14Abs2 (eroeffnet : Datum) : Bool := Datum.lt ⟨2010, 6, 30⟩ eroeffnet

/-- Abs 28: § 240 Abs 2 letztmalig für Erstattungsanträge bis Ende 2011.
    @key p323/abs28 -/
def altes240Abs2 (antragAm : Datum) : Bool := Datum.le antragAm ⟨2011, 12, 31⟩

/-- Abs 33 Satz 2: Bleiben §§ 208 Abs 1 lit f und 293c (Fassung 2011) für eine Berichtigung anwendbar? Nur, wenn sie
    oder der Antrag vor 2013 liegen.
    @key p323/abs33/satz2 -/
def altes293c (berichtigtOderBeantragtAm : Datum) : Bool := Datum.lt berichtigtOderBeantragtAm ⟨2013, 1, 1⟩

/-- Wer eine Rechtsmittelsache nach dem 1. Jänner 2014 trägt. -/
inductive Rechtsmittelstelle where
  /-- Unabhängiger Finanzsenat. -/
  | ufs
  /-- Bundesfinanzgericht. -/
  | bfg
  deriving DecidableEq, Repr

/-- Abs 38 Satz 3 und 4: Wem ist eine Entscheidung zuzurechnen? Eine vor 2014 verkündete wird noch im Namen des
    Finanzsenates ausgefertigt, eine sonst nach 2013 wirksame gilt als Entscheidung des Bundesfinanzgerichtes.
    @key p323/abs38/satz3
    @key p323/abs38/satz4 -/
def stelle38 (verkuendetVor2014 wirksamNach2013 : Bool) : Rechtsmittelstelle :=
  if verkuendetVor2014 then .ufs else if wirksamNach2013 then .bfg else .ufs

/-- Abs 38 Satz 1: Wer erledigt eine Berufung oder einen Devolutionsantrag, die am 31. Dezember 2013 beim
    Finanzsenat anhängig waren? `none`: nicht anhängig, der Satz erfasst sie nicht.
    @key p323/abs38/satz1 -/
def erledigung38 (anhaengigAm31Dez2013 : Bool) : Option Rechtsmittelstelle :=
  if anhaengigAm31Dez2013 then some .bfg else none

/-- Abs 38 Satz 2: Wirkt ein Anbringen zu einem solchen Verfahren auch gegenüber dem Bundesfinanzgericht? Ab
    1. Jänner 2014.
    @key p323/abs38/satz2 -/
def wirktGegenueberBfg (anhaengigAm31Dez2013 : Bool) (anbringenAm : Datum) : Bool :=
  anhaengigAm31Dez2013 && Datum.le ⟨2014, 1, 1⟩ anbringenAm

/-- Abs 42: Ist § 262 (Beschwerdevorentscheidung) anwendbar? Nicht, wenn die Berufung vor 2014 ohne
    Berufungsvorentscheidung vorgelegt wurde.
    @key p323/abs42 -/
def paragraf262Anwendbar (vorgelegtAm : Datum) (mitVorentscheidung : Bool) : Bool :=
  !(Datum.lt vorgelegtAm ⟨2014, 1, 1⟩ && !mitVorentscheidung)

/-- Abs 44 Satz 1: § 188 Abs 4 lit d: Wirtschaftsjahr beginnt nach 2014 und Auftragswert nach 2014 vereinbart.
    @key p323/abs44/satz1 -/
def neues188lit_d (wirtschaftsjahrBeginn auftragsvergabe : Datum) : Bool :=
  Datum.lt ⟨2014, 12, 31⟩ wirtschaftsjahrBeginn && Datum.lt ⟨2014, 12, 31⟩ auftragsvergabe

/-- Abs 45 Satz 3: Ab wann sind die §§ 131b und 132a auf einen Warenausgabe- oder Dienstleistungsautomaten zeitlich
    anzuwenden? Ob eine Pflicht zur Registrierkasse oder zum Beleg besteht, rechnet `AufzeichnungenUndKasse.erstmalig`.
    @key p323/abs45/satz3 -/
def automatenregelGilt (tag inBetriebSeit : Datum) (entspricht : Bool) : Bool :=
  if Datum.lt inBetriebSeit ⟨2016, 1, 1⟩ && !entspricht then Datum.le ⟨2029, 1, 1⟩ tag
  else Datum.le ⟨2017, 1, 1⟩ tag

/-- Abs 55 Z 2: Ist das Pilotprojekt ‚Horizontal Monitoring‘ fortzusetzen? Unternehmer: Teilnahme am 31. Dezember 2018,
    Antrag nach § 153b bis 30. Juni 2019 bzw. bei Privatstiftungen bis 31. Dezember 2019, alle Voraussetzungen bei
    Antragstellung.
    @key p323/abs55/z2/satz1
    @key p323/abs55/z2/satz2 -/
def pilotFortsetzen (teilnehmer2018 privatstiftung : Bool) (antragAm : Datum) (voraussetzungen : Bool) : Bool :=
  teilnehmer2018 && voraussetzungen &&
    Datum.le antragAm (if privatstiftung then ⟨2019, 12, 31⟩ else ⟨2019, 6, 30⟩)

/-- Abs 60 Satz 2: Ist eine für § 40b nötige Satzungsänderung im offenen Verfahren zu berücksichtigen? Wenn sie vor dem
    30. Juni 2019 erfolgt.
    @key p323/abs60/satz2 -/
def satzungsaenderungBeachten (geaendertAm : Datum) : Bool := Datum.lt geaendertAm ⟨2019, 6, 30⟩

/-- Abs 66 Satz 2 und 3: Daten und Unterlagen zu Auszahlungen des Jahres 2019 sind bis 30. Juni 2020 zu übermitteln.
    `none`: nicht erfasst.
    @key p323/abs66/satz2
    @key p323/abs66/satz3 -/
def uebermittlungBis2020 (auszahlung : Datum) : Option Datum :=
  if Datum.lt ⟨2018, 12, 31⟩ auszahlung && Datum.lt auszahlung ⟨2019, 12, 31⟩ then some ⟨2020, 6, 30⟩ else none

/-- Abs 76 Satz 4: Erster Abfragetag nach § 158 Abs 4e Z 1: acht Wochen nach der Kundmachung.
    @key p323/abs76/satz4 -/
def abfrageAb (kundmachung : Datum) : Datum := Datum.ofTag (BAO.Fristen.rohEnde (.wochen 8) kundmachung)

/-- Abs 83 Satz 2: § 27a ist auf Fälle anzuwenden, in denen der Festsetzungsbescheid bei Inkrafttreten noch nicht
    bekanntgegeben ist. `bekanntgegeben`: `none`, wenn noch nicht.
    @key p323/abs83/satz2 -/
def paragraf27aAnwendbar (inkraft : Datum) (bekanntgegeben : Option Datum) : Bool :=
  match bekanntgegeben with
  | none => true
  | some b => Datum.le inkraft b

/-- Abs 86 Satz 2 und 4: Tritt das Finanzamt Österreich an die Stelle des Finanzamtes für Großbetriebe? Bei erfülltem
    Tatbestand zum 31. Dezember 2025, und für vorher genehmigte, erst 2026 wirksame Erledigungen.
    @key p323/abs86/satz2
    @key p323/abs86/satz4 -/
def finanzamtOesterreichStatt (tatbestandAm31Dez wirksamNach2025 genehmigtVor2026 : Bool) : Bool :=
  tatbestandAm31Dez || (wirksamNach2025 && genehmigtVor2026)

/-! ## § 323a: Landes- und Gemeindeabgaben -/

/-- § 323a Abs 1 Z 2: Bleibt eine am 1. Jänner 2010 nach bisherigem Recht zuerkannte Begünstigung aufrecht?
    @key p323a/abs1/z2 -/
def landesBegünstigungBleibt (zuerkanntAm2010 widerrufen : Bool) : Option Bool :=
  if zuerkanntAm2010 then some (!widerrufen) else none

/-- § 323a Abs 1 Z 3: Gelten die neuen Fristen für eine am 1. Jänner 2010 noch offene Frist? Nicht für
    Verjährungsfristen.
    @key p323a/abs1/z3 -/
def landesFristGiltNeu (altesEnde : Datum) (verjaehrung : Bool) : Bool :=
  !verjaehrung && Datum.le ⟨2010, 1, 1⟩ altesEnde

/-- § 323a Abs 3 Satz 1: Sind die genannten Landesbestimmungen weiter anzuwenden? Für vor 2010 entstandene Ansprüche.
    @key p323a/abs3/satz1 -/
def landesAltrechtWeiter (anspruch : Datum) : Bool := Datum.lt anspruch ⟨2010, 1, 1⟩

/-! ## Sätze -/

/-- Die Automaten-Grenze 2029. -/
theorem automaten_bis_2029 :
    automatenregelGilt ⟨2028, 12, 31⟩ ⟨2015, 12, 31⟩ false = false ∧
    automatenregelGilt ⟨2029, 1, 1⟩ ⟨2015, 12, 31⟩ false = true ∧
    automatenregelGilt ⟨2027, 1, 1⟩ ⟨2015, 12, 31⟩ false = false ∧
    automatenregelGilt ⟨2017, 1, 1⟩ ⟨2015, 12, 31⟩ true = true ∧
    automatenregelGilt ⟨2016, 12, 31⟩ ⟨2016, 1, 1⟩ false = false ∧
    automatenregelGilt ⟨2017, 1, 1⟩ ⟨2016, 1, 1⟩ false = true := by
  decide

/-- § 214 Abs 4 lit e knüpft *am* 31. Dezember 2000 an, die Nachbarsätze an Tage *danach*. -/
theorem stichtag_am_31_12_2000 :
    paragraf214e ⟨2000, 12, 31⟩ = true ∧ paragraf214e ⟨2001, 1, 1⟩ = false ∧
    erfasst .paragraf240_2001 ⟨2000, 12, 31⟩ = false ∧ erfasst .paragraf240_2001 ⟨2001, 1, 1⟩ = true := by
  decide

/-- Jeder Stichtag, je ein Tag davor und danach. -/
theorem erstanwendung_grenztage :
    erfasst .ende189 ⟨1993, 12, 31⟩ = false ∧ erfasst .ende189 ⟨1994, 1, 1⟩ = true ∧
    erfasst .ende187 ⟨1996, 12, 31⟩ = false ∧ erfasst .ende187 ⟨1997, 1, 1⟩ = true ∧
    erfasst .paragraf205_2000 ⟨1999, 12, 31⟩ = false ∧ erfasst .stundung2002 ⟨2001, 12, 31⟩ = false ∧
    erfasst .stundung2002 ⟨2002, 1, 1⟩ = true ∧ erfasst .umsatz2002 ⟨2001, 12, 31⟩ = false ∧
    erfasst .wert2002 ⟨2002, 1, 1⟩ = true ∧ erfasst .berufungsreform2003 ⟨2002, 12, 31⟩ = false ∧
    erfasst .bindung2003 ⟨2003, 1, 1⟩ = true ∧ erfasst .paragraf201_2003 ⟨2003, 1, 1⟩ = true ∧
    erfasst .verjaehrung2003 ⟨2002, 12, 31⟩ = false ∧ erfasst .paragraf205abs2_2005 ⟨2005, 1, 1⟩ = true ∧
    erfasst .zinsen2005 ⟨2005, 1, 31⟩ = false ∧ erfasst .liquidation2005 ⟨2005, 2, 1⟩ = true ∧
    erfasst .wirtschaftsjahr2007 ⟨2006, 12, 31⟩ = false ∧ erfasst .erwerb2008 ⟨2008, 8, 1⟩ = true ∧
    erfasst .paragraf214_2010 ⟨2009, 12, 31⟩ = false ∧ erfasst .paragraf239a_2001 ⟨2001, 1, 1⟩ = true ∧
    erfasst .umsatz2013 ⟨2013, 1, 1⟩ = true ∧
    erfasst .einbehaltung2015 ⟨2014, 12, 31⟩ = false ∧ erfasst .paragraf209abs5_2006 ⟨2006, 1, 1⟩ = true ∧
    erfasst .veranstaltung2016 ⟨2015, 12, 31⟩ = false ∧ erfasst .paragraf22_2019 ⟨2019, 1, 1⟩ = false ∧
    erfasst .paragraf22_2019 ⟨2019, 1, 2⟩ = true ∧ erfasst .auszahlung2020 ⟨2019, 12, 31⟩ = false ∧
    erfasst .uebertragung2025 ⟨2024, 12, 31⟩ = false ∧ erfasst .vorlage2022 ⟨2022, 9, 1⟩ = true ∧
    erfasst .zufluss2023 ⟨2023, 1, 1⟩ = false ∧ erfasst .antrag2023 ⟨2023, 1, 1⟩ = true ∧
    erfasst .altzeitraum2024 ⟨2023, 12, 31⟩ = true ∧ erfasst .altzeitraum2024 ⟨2024, 1, 1⟩ = false ∧
    erfasst .antrag2024 ⟨2024, 1, 1⟩ = true ∧ erfasst .veranlagung2023 ⟨2022, 12, 31⟩ = false ∧
    erfasst .landesabgaben2010 ⟨2010, 1, 1⟩ = true ∧ erfasst .landesAnspruch2010 ⟨2009, 12, 31⟩ = false ∧
    erfasst .landes239a_1995 ⟨1995, 1, 1⟩ = true := by
  decide

/-- Die Sonderfälle des § 323. -/
theorem uebergang_323_sonderfaelle :
    verzinsungsbeginn205 ⟨1999, 12, 31⟩ ⟨2000, 7, 1⟩ = none ∧
    verzinsungsbeginn205 ⟨2000, 12, 31⟩ ⟨2001, 7, 1⟩ = some ⟨2001, 10, 1⟩ ∧
    verzinsungsbeginn205 ⟨2001, 1, 1⟩ ⟨2002, 7, 1⟩ = some ⟨2002, 7, 1⟩ ∧
    alteZweiwochenfrist ⟨2001, 12, 31⟩ = some (.monate 1) ∧ alteZweiwochenfrist ⟨2002, 1, 1⟩ = none ∧
    altes188 2000 = true ∧ altes188 2001 = false ∧
    antragAbs12Rechtzeitig ⟨2003, 1, 31⟩ = true ∧ antragAbs12Rechtzeitig ⟨2003, 2, 1⟩ = false ∧
    anbringenBeiAlterBehoerde ⟨2004, 4, 1⟩ none = true ∧
    anbringenBeiAlterBehoerde ⟨2004, 4, 1⟩ (some ⟨2004, 4, 1⟩) = false ∧
    verfuegungUnwirksam true ⟨2004, 3, 1⟩ ⟨2004, 3, 1⟩ = true ∧
    verfuegungUnwirksam false ⟨2004, 3, 1⟩ ⟨2004, 3, 1⟩ = false ∧
    neuBeiAnhaengig1993 ⟨1993, 7, 1⟩ false = true ∧ neuBeiAnhaengig1993 ⟨1993, 7, 1⟩ true = false ∧
    paragraf209Ab true = ⟨2006, 1, 1⟩ ∧ paragraf209Ab false = ⟨2005, 1, 1⟩ ∧
    zaehltBeiZusammenrechnung ⟨2008, 7, 31⟩ = false ∧ zaehltBeiZusammenrechnung ⟨2008, 8, 1⟩ = true ∧
    neues188lit_c 2007 = false ∧ neues188lit_c 2008 = true ∧
    neues14Abs2 ⟨2010, 6, 30⟩ = false ∧ neues14Abs2 ⟨2010, 7, 1⟩ = true ∧
    altes240Abs2 ⟨2011, 12, 31⟩ = true ∧ altes240Abs2 ⟨2012, 1, 1⟩ = false ∧
    altes293c ⟨2012, 12, 31⟩ = true ∧ altes293c ⟨2013, 1, 1⟩ = false := by
  decide

/-- Die übrigen Sonderfälle: Rechtsmittel 2014, Automaten, Pilotprojekt und Zuständigkeiten. -/
theorem uebergang_323_spaet :
    stelle38 true true = .ufs ∧ stelle38 false true = .bfg ∧ stelle38 false false = .ufs ∧
    erledigung38 true = some .bfg ∧ erledigung38 false = none ∧
    wirktGegenueberBfg true ⟨2013, 12, 31⟩ = false ∧ wirktGegenueberBfg true ⟨2014, 1, 1⟩ = true ∧
    wirktGegenueberBfg false ⟨2014, 1, 1⟩ = false ∧
    paragraf262Anwendbar ⟨2013, 12, 31⟩ false = false ∧ paragraf262Anwendbar ⟨2013, 12, 31⟩ true = true ∧
    paragraf262Anwendbar ⟨2014, 1, 1⟩ false = true ∧
    neues188lit_d ⟨2015, 1, 1⟩ ⟨2015, 1, 1⟩ = true ∧ neues188lit_d ⟨2014, 12, 31⟩ ⟨2015, 1, 1⟩ = false ∧
    neues188lit_d ⟨2015, 1, 1⟩ ⟨2014, 12, 31⟩ = false ∧
    pilotFortsetzen true false ⟨2019, 6, 30⟩ true = true ∧ pilotFortsetzen true false ⟨2019, 7, 1⟩ true = false ∧
    pilotFortsetzen true true ⟨2019, 12, 31⟩ true = true ∧ pilotFortsetzen false false ⟨2019, 1, 1⟩ true = false ∧
    pilotFortsetzen true false ⟨2019, 1, 1⟩ false = false ∧
    satzungsaenderungBeachten ⟨2019, 6, 29⟩ = true ∧ satzungsaenderungBeachten ⟨2019, 6, 30⟩ = false ∧
    uebermittlungBis2020 ⟨2019, 1, 1⟩ = some ⟨2020, 6, 30⟩ ∧ uebermittlungBis2020 ⟨2018, 12, 31⟩ = none ∧
    uebermittlungBis2020 ⟨2019, 12, 31⟩ = none ∧
    paragraf27aAnwendbar ⟨2024, 7, 1⟩ none = true ∧ paragraf27aAnwendbar ⟨2024, 7, 1⟩ (some ⟨2024, 6, 30⟩) = false ∧
    paragraf27aAnwendbar ⟨2024, 7, 1⟩ (some ⟨2024, 7, 1⟩) = true ∧
    finanzamtOesterreichStatt true false false = true ∧ finanzamtOesterreichStatt false true true = true ∧
    finanzamtOesterreichStatt false true false = false ∧ finanzamtOesterreichStatt false false true = false := by
  decide

/-- Acht Wochen nach Kundmachung. -/
theorem abfrage_beispiel : abfrageAb ⟨2023, 12, 1⟩ = ⟨2024, 1, 26⟩ := by decide +kernel

/-- § 323 Abs 10 und § 323a Abs 1 Z 7: Eine am 1. Jänner 2003 unerledigte Berufung bekommt die neuen Regeln auch bei
    früherem Tag; die Aussetzungsregel 2010 gilt nur in drei Ländern, für die anderen sagt sie nichts. -/
theorem bao323_unerledigt_und_laender :
    neufassung2003Gilt ⟨2002, 6, 1⟩ true = true ∧ neufassung2003Gilt ⟨2002, 6, 1⟩ false = false ∧
    neufassung2003Gilt ⟨2003, 1, 1⟩ false = true ∧
    aussetzungLandNeu2010 .tirol ⟨2009, 12, 31⟩ = some false ∧
    aussetzungLandNeu2010 .vorarlberg ⟨2010, 1, 1⟩ = some true ∧
    aussetzungLandNeu2010 .burgenland ⟨2010, 1, 1⟩ = some true ∧
    aussetzungLandNeu2010 .wien ⟨2010, 1, 1⟩ = none := by
  decide

/-- § 323a an den Grenzen. -/
theorem uebergang_323a_faelle :
    landes209Ab true = ⟨2011, 1, 1⟩ ∧ landes209Ab false = ⟨2010, 1, 1⟩ ∧
    landesBegünstigungBleibt true false = some true ∧ landesBegünstigungBleibt true true = some false ∧
    landesBegünstigungBleibt false false = none ∧
    landesFristGiltNeu ⟨2010, 1, 1⟩ false = true ∧ landesFristGiltNeu ⟨2009, 12, 31⟩ false = false ∧
    landesFristGiltNeu ⟨2010, 1, 1⟩ true = false ∧
    landesAltrechtWeiter ⟨2009, 12, 31⟩ = true ∧ landesAltrechtWeiter ⟨2010, 1, 1⟩ = false := by
  decide

/-- Jeder Stichtag von beiden Seiten: je Regel der letzte nicht erfasste und der erste erfasste Tag. -/
theorem jeder_stichtag_323 :
    ([(.ende189, ⟨1993, 12, 31⟩, ⟨1994, 1, 1⟩),
   (.ende187, ⟨1996, 12, 31⟩, ⟨1997, 1, 1⟩),
   (.paragraf205_2000, ⟨1999, 12, 31⟩, ⟨2000, 1, 1⟩),
   (.paragraf240_2001, ⟨2000, 12, 31⟩, ⟨2001, 1, 1⟩),
   (.paragraf239a_2001, ⟨2000, 12, 31⟩, ⟨2001, 1, 1⟩),
   (.stundung2002, ⟨2001, 12, 31⟩, ⟨2002, 1, 1⟩),
   (.umsatz2002, ⟨2001, 12, 31⟩, ⟨2002, 1, 1⟩),
   (.wert2002, ⟨2001, 12, 31⟩, ⟨2002, 1, 1⟩),
   (.berufungsreform2003, ⟨2002, 12, 31⟩, ⟨2003, 1, 1⟩),
   (.bindung2003, ⟨2002, 12, 31⟩, ⟨2003, 1, 1⟩),
   (.paragraf201_2003, ⟨2002, 12, 31⟩, ⟨2003, 1, 1⟩),
   (.verjaehrung2003, ⟨2002, 12, 31⟩, ⟨2003, 1, 1⟩),
   (.paragraf205abs2_2005, ⟨2004, 12, 31⟩, ⟨2005, 1, 1⟩),
   (.zinsen2005, ⟨2005, 1, 31⟩, ⟨2005, 2, 1⟩),
   (.liquidation2005, ⟨2005, 1, 31⟩, ⟨2005, 2, 1⟩),
   (.wirtschaftsjahr2007, ⟨2006, 12, 31⟩, ⟨2007, 1, 1⟩),
   (.erwerb2008, ⟨2008, 7, 31⟩, ⟨2008, 8, 1⟩),
   (.paragraf214_2010, ⟨2009, 12, 31⟩, ⟨2010, 1, 1⟩),
   (.umsatz2013, ⟨2012, 12, 31⟩, ⟨2013, 1, 1⟩),
   (.einbehaltung2015, ⟨2014, 12, 31⟩, ⟨2015, 1, 1⟩),
   (.paragraf209abs5_2006, ⟨2005, 12, 31⟩, ⟨2006, 1, 1⟩),
   (.veranstaltung2016, ⟨2015, 12, 31⟩, ⟨2016, 1, 1⟩),
   (.paragraf22_2019, ⟨2019, 1, 1⟩, ⟨2019, 1, 2⟩),
   (.auszahlung2020, ⟨2019, 12, 31⟩, ⟨2020, 1, 1⟩),
   (.uebertragung2025, ⟨2024, 12, 31⟩, ⟨2025, 1, 1⟩),
   (.vorlage2022, ⟨2022, 8, 31⟩, ⟨2022, 9, 1⟩),
   (.zufluss2023, ⟨2023, 1, 1⟩, ⟨2023, 1, 2⟩),
   (.antrag2023, ⟨2022, 12, 31⟩, ⟨2023, 1, 1⟩),
   (.altzeitraum2024, ⟨2024, 1, 1⟩, ⟨2023, 12, 31⟩),
   (.antrag2024, ⟨2023, 12, 31⟩, ⟨2024, 1, 1⟩),
   (.veranlagung2023, ⟨2022, 12, 31⟩, ⟨2023, 1, 1⟩),
   (.landesabgaben2010, ⟨2009, 12, 31⟩, ⟨2010, 1, 1⟩),
   (.landesAnspruch2010, ⟨2009, 12, 31⟩, ⟨2010, 1, 1⟩),
   (.landes239a_1995, ⟨1994, 12, 31⟩, ⟨1995, 1, 1⟩)] : List (Regel × Datum × Datum)).all
      (fun (r, aus, ein) => !erfasst r aus && erfasst r ein) = true := by
  decide +kernel

/-- Grenztage der Sonderfälle von beiden Seiten. -/
theorem sonderfaelle_grenztage :
    anbringenBeiAlterBehoerde ⟨2004, 3, 31⟩ (some ⟨2004, 4, 1⟩) = true ∧
    anbringenBeiAlterBehoerde ⟨2004, 5, 1⟩ (some ⟨2004, 4, 1⟩) = false ∧
    verfuegungUnwirksam true ⟨2004, 3, 1⟩ ⟨2004, 2, 29⟩ = false ∧
    verfuegungUnwirksam true ⟨2004, 3, 1⟩ ⟨2004, 3, 2⟩ = true ∧
    neuBeiAnhaengig1993 ⟨1993, 6, 30⟩ false = false ∧
    neuBeiAnhaengig1993 ⟨1993, 7, 2⟩ false = true ∧
    pilotFortsetzen true true ⟨2020, 1, 1⟩ true = false ∧
    uebermittlungBis2020 ⟨2019, 12, 30⟩ = some ⟨2020, 6, 30⟩ := by
  decide +kernel

end AustrianLawLean.BAO.Uebergang323
