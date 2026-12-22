import AustrianLawLean.Grundlagen.Datum

/-!
# Gerichtskommissionstarif: die Gebühr des Notars im Verlassenschaftsverfahren (§§ 7, 11, 12a, 13, 14, 23 GKTG)

Fassung: RIS, geltende Fassung am 12. Dezember 2026, CC BY 4.0. Gerichtskommissionstarifgesetz (GKTG), BGBl. Nr. 108/1971,
Gesetzesnummer `10002206`: § 7 (`NOR40021698`, ab 1. 1. 2002), § 11 (`NOR40021699`, ab 1. 1. 2002), § 12a (`NOR40023531`,
ab 1. 1. 2002), § 13 (`NOR40173196`, ab 17. 8. 2015), § 14 (`NOR40173197`, ab 17. 8. 2015), § 23 (`NOR40095072`, ab
1. 1. 2008); zum Vergleich § 13 in der Schilling-Fassung vom 1. 6. 2001 (`NOR12039986`, historisch). Beträge: Verordnung der Bundesministerin für Justiz über die Festsetzung eines Zuschlags zu den im
Gerichtskommissionstarifgesetz angeführten festen Gebührenbeträgen, BGBl. II Nr. 217/2010 (Gesetzesnummer `20012553`, § 1
`NOR40260874`, § 2 `NOR40260875`, Anlage `NOR40260876`), und die gleichnamige Verordnung BGBl. II Nr. 133/2023 (Gesetzesnummer
`20012555`, § 1 `NOR40260882`, § 2 `NOR40260883`; ihre Anlage `NOR40260884` steht im RIS nur als PDF
(https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40260884/II_133_2023_Anlage.pdf); die Beträge ab 1. 5. 2023 stehen auch in den Anmerkungen
der konsolidierten Fassung von § 13 und § 14, „gemäß BGBl. II Nr. 133/2023 ab 1.5.2023“, und sind gegen die PDF-Anlage geprüft
(alle 34 gleich, Review 13. 12. 2026)).

Zitate:
* **§ 7 GKTG:** „Überschreitet der Wert des Gegenstandes der Amtshandlung 40 Euro nicht, so ist keine Gebühr zu entrichten.
  Dies gilt nicht, wenn die Amtshandlung einen Teil eines Vermögens betrifft, das den Wert von 40 Euro übersteigt.“
* **§ 11 GKTG:** „Die Gebührenbeträge werden auf volle 10 Cent aufgerundet.“
* **§ 12a GKTG:** „Soweit in den §§ 13 und 14 innerhalb eines betragsmäßig umgrenzten Bemessungsgrundlagenrahmens eine
  Steigerung der Entlohnung in Abhängigkeit von einem angefangenen weiteren Eurobetrag angeordnet wird, tritt eine weitere
  Steigerung dann nicht mehr ein, wenn die sich rechnerisch ergebende letzte Steigerungsstufe dieses Rahmens weniger als 50 vH
  des Steigerungsbetrags ausmacht. In diesem Fall erhöht sich die letzte Bemessungsgrundlagenstufe um den jeweiligen
  Restbetrag.“
* **§ 13 Abs 1 GKTG** (gekürzt, ohne die Anmerkungen): „Für die Durchführung aller oder doch des größten Teils der zur
  Einantwortung, zur Feststellung der Erblosigkeit, zur Überlassung an Zahlungs statt an mehrere Gläubiger oder zur
  Ausfolgung der Verlassenschaft erforderlichen Amtshandlungen sowie für die Durchführung der Abhandlung gemäß § 183 Abs. 1
  bis 3 AußStrG beträgt die Gebühr bei einer Bemessungsgrundlage 1. – vorbehaltlich des § 7 – bis einschließlich 70 Euro
  10,90 Euro […], 2. über 70 Euro bis einschließlich 110 Euro 16,40 Euro […], 3. über 110 Euro bis einschließlich 150 Euro
  21,80 Euro […], 4. über 150 Euro bis einschließlich 1 090 Euro für je angefangene weitere 70 Euro um 8,20 Euro […] mehr,
  […] 7. über 4 360 Euro bis einschließlich 5 090 Euro um 29 Euro […] mehr, 8. über 5 090 Euro bis einschließlich 5 810 Euro
  um 93,20 Euro […] und 36,20 Euro […] mehr, […] 14. über 363 360 Euro für je angefangene weitere 7 270 Euro um 36,20 Euro
  […] mehr, jedoch nie mehr, als einer Bemessungsgrundlage von 3 633 640 Euro entspräche.“ Die Z 5, 6 und 9 bis 13 stehen
  mit ihren Grenzen und Beträgen in `rahmen13`.
* **§ 13 Abs 2 GKTG** (gekürzt): „Betrifft jedoch die im Abs. 1 genannte Tätigkeit hauptsächlich Liegenschaften, die der
  Land- oder Forstwirtschaft gewidmet und überwiegend vom Verstorbenen selbst bewirtschaftet worden sind, so beträgt die
  Gebühr bei einer Bemessungsgrundlage […] 7. bei einem Wert über 4 360 Euro bis einschließlich 5 090 Euro die Gebühr nach
  dem Abs. 1, vermindert um 81,80 Euro […], 8. bei einem Wert über 5 090 Euro bis einschließlich 1 090 090 Euro die Gebühr
  nach dem Abs. 1, vermindert um 102,30 Euro […], 9. bei einem Wert über 1 090 090 Euro die Gebühr nach dem Abs. 1, vermindert
  um 204,40 Euro […].“ Die Z 1 bis 6 haben dieselben Grenzen wie in Abs 1, mit kleineren Beträgen (`betraege13Lw`).
* **§ 13 Abs 3 GKTG:** „Die Gebühr erfasst alle Amtshandlungen nach Abs. 1 einschließlich der Todesfallaufnahme und der
  Erbteilung.“
* **§ 14 Abs 1 GKTG** (gekürzt): „Für die Todesfallaufnahme allein beträgt die Gebühr bei einer Bemessungsgrundlage 1. –
  vorbehaltlich des § 7 – bis einschließlich 360 Euro 1,70 Euro, […] 9. über 14 530 Euro bis einschließlich 363 360 Euro für
  je angefangene weitere 7 270 Euro um 17,80 Euro […] mehr, 10. über 363 360 Euro für je angefangene weitere 7 270 Euro um
  9 Euro […] mehr, jedoch nie mehr, als einer Bemessungsgrundlage von 1 816 820 Euro entspräche.“
* **§ 14 Abs 2 GKTG:** „Betrifft die Todesfallaufnahme hauptsächlich Liegenschaften, die der Land- oder Forstwirtschaft
  gewidmet und überwiegend vom Verstorbenen selbst bewirtschaftet worden sind, so beträgt die Gebühr 75 vH der Gebühr nach
  dem Abs. 1.“
* **§ 23 GKTG** (Satz 2): „Die sich hiernach ergebenden Gebührenbeträge sind in der Verordnung festzustellen; die Beträge
  sind auf volle 10 Cent aufzurunden.“
* **Verordnung BGBl. II Nr. 217/2010, § 1 Abs 1 und § 2:** „Zu den im Gerichtskommissionstarifgesetz, in der Fassung der
  Verordnungen des Bundesministers für Justiz BGBl. Nr. 603/1978, BGBl. Nr. 100/1985 und BGBl. II Nr. 148/1997, angeführten
  festen Gebührenbeträgen wird ein Zuschlag von 20 vH festgesetzt.“ „(1) Diese Verordnung tritt mit 1. August 2010 in Kraft.
  (2) Sie ist auf Amtshandlungen der Notare anzuwenden, die nach dem 31. Juli 2010 beendet werden.“
* **Verordnung BGBl. II Nr. 133/2023, § 1 Abs 1 und § 2:** „Zu den im Gerichtskommissionstarifgesetz, in der Fassung der
  Verordnungen BGBl. Nr. 603/1978, BGBl. Nr. 100/1985, BGBl. II Nr. 148/1997 und BGBl. II Nr. 217/2010, angeführten festen
  Gebührenbeträgen wird ein Zuschlag von 30 vH festgesetzt.“ „(1) Diese Verordnung tritt mit 1. Mai 2023 in Kraft. (2) Sie
  ist auf Amtshandlungen der Notare anzuwenden, die nach dem 30. April 2023 beendet werden.“

**Materialien zu § 12a** (Regierungsvorlage 760 BlgNR XXI. GP, Erläuterungen, Besonderer Teil »Zu Art. II
(Gerichtskommissionstarifgesetz) und III (Notariatstarifgesetz)«, S. 7 der Vorlage; auf parlament.gv.at nur als gescanntes
Original, gelesen über eine Texterkennung am 12. 12. 2026; offensichtliche Erkennungsfehler wie „&“ für „§“ oder „Il“ für
„II“ sind berichtigt; die Seite zusätzlich als Bild gelesen): »Auch dort tritt im Bereich der betragsmäßig umgrenzten
Bemessungsgrundlagenrahmen, in denen eine Steigerung der Entlohnung in Abhängigkeit von einem angefangenen weiteren
Eurobetrag angeordnet wird, teilweise der Fall ein, dass auf Grund der vorgenommenen "Glättung" der umgerechneten
Eurobeträge die letzte Steigerungsstufe dieses Rahmens nicht mehr dem jeweiligen Steigerungsbetrag entspricht.« »Auch diese
allgemeinen Regelungen haben primär den Zweck, eine im Verhältnis zur bisherigen Rechtslage eintretende Erhöhung der
Bemessungsgrundlagen-Steigerungsstufen, und damit eine ungewollte Erhöhung der Tarife zu vermeiden. Durch die gewählte
Formulierung wird aber auf der anderen Seite auch verhindert, dass eine - ebenfalls ungewollte - Verringerung der
Bemessungsgrundlagenstufen, und somit eine Honorarkürzung eintritt.« Und: »Bei dieser Gelegenheit wird unter einem ein bei
der Kundmachung des 1. Euro-Umstellungsgesetzes - Bund unterlaufenes Redaktionsversehen im § 13 Abs. 1 Z 8
Gerichtskommissionstarifgesetz richtiggestellt.« Die Vorlage gibt Z 8 in der heutigen Fassung wieder (»um 93,20 Euro und
36,20 Euro mehr«).

## Modell

* **Beträge in Cent.** Die Bemessungsgrundlage ist eine natürliche Zahl in Cent; „über 70 Euro“ heißt „ab 70,01 Euro“.
* **Drei Betragsstände** (`GKTG.Tarif.Stand`): die Eurobeträge im Gesetzestext (seit 1. 1. 2002), die der Verordnung 2010 und die der
  Verordnung 2023. Welcher gilt, entscheidet der Tag, an dem die Amtshandlung beendet wird (`standAm`, § 2 Abs 2 der
  Verordnungen). Vor 2002 rechnete der Tarif in Schilling; das Modell gibt dann *none*.
* **Rahmen** (`GKTG.Tarif.Rahmen`): Ein Bemessungsgrundlagenrahmen (über *von* bis einschließlich *bis*) erhöht die Gebühr „für je
  angefangene weitere“ *schritt* Cent um *betrag*. Die einmaligen Erhöhungen der Z 7 und 8 („um 29 Euro mehr“) sind Rahmen
  mit einem einzigen Schritt über die ganze Breite.
* **§ 12a** (`hoechstStufen`): Die letzte, rechnerisch angebrochene Stufe eines Rahmens zählt nur, wenn sie mindestens die
  Hälfte des Schritts ausmacht; sonst wird sie der vorletzten Stufe zugeschlagen. „Steigerungsbetrag“ ist danach der Schritt
  der Bemessungsgrundlage (etwa 70 Euro), nicht die Erhöhung der Gebühr (etwa 8,20 Euro). Das ist eine **Lesart**; die
  Materialien stützen sie (»die letzte Steigerungsstufe dieses Rahmens nicht mehr dem jeweiligen Steigerungsbetrag
  entspricht« kann nur eine Stufe der Bemessungsgrundlage meinen).
* **Erhöhungen zählen fort** (**Lesart**): „um … mehr“ in Z 4 bis 14 heißt, dass die Gebühr der vorigen Stufe um den Betrag
  steigt und die Erhöhung in allen höheren Stufen bleibt; so auch die einmaligen Erhöhungen der Z 7 und 8 (`rahmenAb4360`).
  Der Wortlaut „für je angefangene weitere“ und die Euro-Umstellung (gleich viele Stufen wie zuvor, Materialien) tragen das.
* **Höchstgrenze:** „nie mehr, als einer Bemessungsgrundlage von 3 633 640 Euro entspräche“: Die Gebühr wird für
  `min b obergrenze13` gerechnet (§ 14: 1 816 820 Euro).

## Befunde

* **Die Gebühr nach § 13 Abs 1 und nach § 14 Abs 1 sinkt nie, wenn das Vermögen steigt** (`gebuehr13_monoton`,
  `gebuehr14_monoton`): für jede Bemessungsgrundlage und jeden Betragsstand, trotz der Stufen und der Regel des § 12a (für
  § 13 Abs 2 gilt das nicht, siehe unten). Ab 3 633 640 Euro bleibt sie gleich (`gebuehr13_ab_obergrenze`), erreicht ist der
  Höchstbetrag schon über 3 627 590 Euro, wo die letzte Stufe beginnt (`obergrenze13_grenze`); die Höchstgebühr nach § 13 Abs 1 beträgt seit 1. 5. 2023 30 275,20 Euro
  (`hoechstgebuehren`), die für die Todesfallaufnahme allein 4 213,60 Euro.
* **§ 12a verhindert die Mini-Stufen der Euro-Umstellung** (`regel12a_beispiel`, `mit12a_nie_hoeher`): Von 1 060 Euro auf
  1 060,01 Euro begänne rechnerisch eine 14. Stufe von 70 Euro, von der nur 30 Euro im Rahmen liegen. Nach § 12a bleibt die
  Gebühr bei 201,80 Euro, ohne § 12a wären es 214,70 Euro. Allgemein: § 12a erhöht die Gebühr nie. § 12a wirkt in § 13 Abs 1
  in den Z 4, 5, 6, 11 und 12 und in Abs 2 in den Z 4 bis 6; in Z 10, 13 und 14 und in § 14 nicht, weil dort die letzte Stufe
  mindestens die Hälfte des Schritts ausmacht (`regel12a_wo`).
* **Ein Cent über 5 090 Euro erhöht die Gebühr um 202,10 Euro** (`sprung_5090`): § 13 Abs 1 Z 8 erhöht die Gebühr auf einen
  Schlag um 93,20 und 36,20 Euro (Gesetzestext; seit 1. 5. 2023 145,50 und 56,60 Euro). Die Materialien nennen die heutige
  Fassung der Z 8 die Berichtigung eines Redaktionsversehens, und schon die Schilling-Fassung war so gebaut (im RIS, Fassung
  vom 1. 6. 2001: „8. über 70 000 S bis einschließlich 80 000 S um 1 283 S und 498 S mehr“); der Sprung
  gehört damit zur berichtigten, geltenden Fassung (das Redaktionsversehen betraf die Kundmachung des 1. Euro-Umstellungsgesetzes). Kein anderer Rahmen des § 13 Abs 1 erhöht um mehr als
  70,50 Euro je Stufe (`groesste_einzelstufe`).
* **Der land- und forstwirtschaftliche Tarif ist nie teurer** (`landwirtschaft_nie_teurer`), **aber nicht monoton**
  (`landwirtschaft_nicht_monoton`): Über 1 090 090 Euro zieht § 13 Abs 2 Z 9 einen fast doppelt so hohen Betrag ab wie Z 8 (im Gesetzestext 204,40 gegen 102,30 Euro, seit 1. 5. 2023 318,90 gegen 159,70 Euro). Ein
  Hof im Wert von 1 090 090,01 Euro kostet daher seit 1. 5. 2023 159,20 Euro weniger Gebühr als einer im Wert von
  1 090 090 Euro. Das folgt aus dem Wortlaut; eine Entscheidung dazu ist nicht bekannt (siehe Rechtsprechung).
* **Die Verordnungen sind mit der Zuschlagsformel nachgerechnet, aber zweimal gerundet** (`vo2010_nachgerechnet`, `vo2023_nachgerechnet`,
  `zweimal_gerundet`): Jeder der 34 Beträge der Verordnung 2010 ist der Gesetzesbetrag plus 20 vH, auf 10 Cent aufgerundet;
  jeder der Verordnung 2023 der Betrag von 2010 plus 30 vH, aufgerundet (§ 23 Satz 2). Weil die Verordnung 2023 ausdrücklich
  auf die gerundeten Beträge von 2010 aufschlägt, liegen 18 der 34 Beträge um 10 Cent über dem Gesetzesbetrag mal 1,56,
  etwa 25,70 statt 25,60 Euro in § 13 Abs 1 Z 2.

## Rechtsprechung

Abgefragt (OGD-Schnittstelle des RIS, 12. 12. 2026): Justiz, Normen GKTG § 13, § 12a, § 5, § 19 (je 0 Treffer), § 3 und § 6
(je ein Treffer, nicht zum Tarif); Suchwort ‚GKTG‘ (12 Rechtssätze, alle gelesen; keiner legt §§ 12a, 13 oder 14 aus);
VfGH, Suchwort ‚GKTG‘ (ein Treffer). Der VfGH (7. 10. 2014, G 27/2014 ua, VfSlg 19.903, `ECLI:AT:VFGH:2014:G27.2014`) beschreibt die Tarife im Rechtssatz so: »Zum anderen sehen die in §13 ff GKTG geregelten Tarife eine relativ moderate
stufenweise Erhöhung unter Einziehung einer Maximalgrenze vor.« Er hielt die Bewertung von Liegenschaften mit dem dreifachen
Einheitswert bei der Gebührenbemessung für gleichheitskonform (Näheres in `GKTG/Amtshandlungen.lean`). Zur Regel des § 12a,
zur Z 8 und zum Abzug in § 13 Abs 2 Z 9 fand sich keine Entscheidung.

## Nicht modelliert

* Die Beträge vor 2002 (Schilling) und die Verordnungen von 1978, 1985 und 1997 einzeln; der Gesetzestext enthält die Beträge
  nach der Verordnung von 1997, auf Euro umgestellt.
* Die Anlage der Verordnung 2023 als Text (im RIS nur als PDF); die Beträge stehen in den Anmerkungen des RIS und sind gegen die
  PDF-Anlage geprüft.
* Was „hauptsächlich Liegenschaften“ und „überwiegend vom Verstorbenen selbst bewirtschaftet“ heißt: Das Modell nimmt die
  Wahl des Tarifs (Abs 1 oder Abs 2) als Eingabe.
* Die Ermittlung der Bemessungsgrundlage (§§ 3, 12) und die Einzelamtshandlungen (§§ 15 bis 22): `GKTG/Amtshandlungen.lean`.
* Frühere Fassungen der §§ 12 bis 22: Die Stände `euro2002` und `vo2010` tragen nur die Beträge; die Regeln (etwa die
  Einleitung des § 13 Abs 1 in der Fassung BGBl. I Nr. 87/2015) sind die der geltenden Fassung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 11, 12a, 13, 14, 23 GKTG, Zuschlagsverordnungen 2010 und 2023, RV 760 BlgNR XXI. GP | `gebuehr13_monoton`, `regel12a_beispiel`, `sprung_5090`, `landwirtschaft_nicht_monoton`, `zweimal_gerundet`

namespace AustrianLawLean.GKTG.Tarif

open Grundlagen

/-! ## Rundung und Betragsstand -/

/-- § 11 und § 23 Satz 2 GKTG: auf volle 10 Cent aufrunden. -/
def aufZehnCent (c : Nat) : Nat := (c + 9) / 10 * 10

/-- *p* vH eines Betrags in Cent, auf volle 10 Cent aufgerundet (§ 11 GKTG). Gerundet wird der genaue Wert, nicht ein schon
    auf Cent gerundeter: `⌈p · betrag / 1000⌉ · 10`. -/
def vH (p betrag : Nat) : Nat := (p * betrag + 999) / 1000 * 10

/-- Der Stand der festen Gebührenbeträge. -/
inductive Stand where
  /-- Eurobeträge im Gesetzestext (§§ 13, 14 in der Fassung BGBl. I Nr. 98/2001 und Nr. 132/2001). -/
  | euro2002
  /-- Beträge der Verordnung BGBl. II Nr. 217/2010 (Zuschlag 20 vH). -/
  | vo2010
  /-- Beträge der Verordnung BGBl. II Nr. 133/2023 (Zuschlag 30 vH auf die Beträge von 2010). -/
  | vo2023
  deriving DecidableEq, Repr

/-- Welcher Betragsstand gilt für eine Amtshandlung, die am Tag beendet wird: Die Eurobeträge gelten für
    Amtshandlungen, die nach dem 31. 12. 2001 beendet werden (Art. 96 Z 20 BGBl. I Nr. 98/2001, `NOR40021703`), die
    Verordnung 2010 für solche, die nach dem 31. 7. 2010 beendet werden, die Verordnung 2023 für solche nach dem 30. 4. 2023
    (je § 2 Abs 2). Vorher: *none* (Schilling, nicht modelliert). -/
def standAm (beendet : Datum) : Option Stand :=
  if Datum.lt beendet ⟨2002, 1, 1⟩ then none
  else if Datum.le beendet ⟨2010, 7, 31⟩ then some .euro2002
  else if Datum.le beendet ⟨2023, 4, 30⟩ then some .vo2010
  else some .vo2023

/-! ## Rahmen und § 12a -/

/-- Ein Bemessungsgrundlagenrahmen über *von* bis einschließlich *bis* (Cent), in dem die Gebühr „für je angefangene
    weitere“ *schritt* Cent um *betrag* Cent steigt. -/
structure Rahmen where
  /-- Untere Grenze, ausschließlich. -/
  von : Nat
  /-- Obere Grenze, einschließlich. -/
  bis : Nat
  /-- Der angefangene weitere Eurobetrag (in Cent). -/
  schritt : Nat
  /-- Die Erhöhung je Stufe (in Cent). -/
  betrag : Nat
  deriving Repr

/-- „je angefangene weitere“ *schritt*: die Zahl der angefangenen Schritte in einer Überschreitung *d*. -/
def angefangen (d schritt : Nat) : Nat := (d + schritt - 1) / schritt

/-- § 12a GKTG: die höchste Zahl der Steigerungen in einem Rahmen der Breite *breite*. Die rechnerisch letzte, angebrochene
    Stufe (der Rest `breite % schritt`) zählt nur, wenn sie mindestens 50 vH des Schritts ausmacht; ist der Rest null, gibt
    es keine angebrochene Stufe. Lesart von „Steigerungsbetrag“ als Schritt der Bemessungsgrundlage (siehe Kopf). -/
def hoechstStufen (breite schritt : Nat) : Nat :=
  if 2 * (breite % schritt) < schritt then breite / schritt else breite / schritt + 1

/-- Die Zahl der Steigerungen des Rahmens *r* bei der Bemessungsgrundlage *b*, mit § 12a: „tritt eine weitere Steigerung
    dann nicht mehr ein“; die letzte Bemessungsgrundlagenstufe reicht dann bis zur oberen Grenze. -/
def Rahmen.stufen (r : Rahmen) (b : Nat) : Nat :=
  if b ≤ r.von then 0
  else min (angefangen (min b r.bis - r.von) r.schritt) (hoechstStufen (r.bis - r.von) r.schritt)

/-- Zum Vergleich: die Zahl der Steigerungen ohne § 12a (jede angefangene Stufe zählt). -/
def Rahmen.stufenOhne12a (r : Rahmen) (b : Nat) : Nat :=
  if b ≤ r.von then 0 else angefangen (min b r.bis - r.von) r.schritt

/-- Die Erhöhung, die der Rahmen *r* bei der Bemessungsgrundlage *b* beiträgt. -/
def Rahmen.zuschlag (r : Rahmen) (b : Nat) : Nat := r.stufen b * r.betrag

/-- Dasselbe ohne § 12a. -/
def Rahmen.zuschlagOhne12a (r : Rahmen) (b : Nat) : Nat := r.stufenOhne12a b * r.betrag

/-- Summe der Erhöhungen einer Liste von Rahmen. -/
def summe (rs : List Rahmen) (b : Nat) : Nat := rs.foldr (fun r acc => r.zuschlag b + acc) 0

/-- Summe ohne § 12a. -/
def summeOhne12a (rs : List Rahmen) (b : Nat) : Nat := rs.foldr (fun r acc => r.zuschlagOhne12a b + acc) 0

/-! ## § 13 GKTG: Durchführung des Verlassenschaftsverfahrens -/

/-- Die festen Beträge des § 13 Abs 1 Z 1 bis 14 (Cent); Z 8 hat zwei Beträge. -/
structure Betraege13 where
  z1 : Nat
  z2 : Nat
  z3 : Nat
  z4 : Nat
  z5 : Nat
  z6 : Nat
  z7 : Nat
  z8a : Nat
  z8b : Nat
  z9 : Nat
  z10 : Nat
  z11 : Nat
  z12 : Nat
  z13 : Nat
  z14 : Nat
  deriving Repr

/-- § 13 Abs 1 GKTG: die Beträge je Stand (Gesetzestext; Anlage Z 1 der Verordnung 2010; Anmerkungen 1 bis 12 der
    konsolidierten Fassung für die Verordnung 2023). -/
def betraege13 : Stand → Betraege13
  | .euro2002 => ⟨1090, 1640, 2180, 820, 1420, 2180, 2900, 9320, 3620, 3620, 4510, 3750, 3480, 3550, 3620⟩
  | .vo2010 => ⟨1310, 1970, 2620, 990, 1710, 2620, 3480, 11190, 4350, 4350, 5420, 4500, 4180, 4260, 4350⟩
  | .vo2023 => ⟨1710, 2570, 3410, 1290, 2230, 3410, 4530, 14550, 5660, 5660, 7050, 5850, 5440, 5540, 5660⟩

/-- § 13 Abs 1 Z 14 GKTG: „jedoch nie mehr, als einer Bemessungsgrundlage von 3 633 640 Euro entspräche“ (Cent). -/
def obergrenze13 : Nat := 363364000

/-- § 13 Abs 1 Z 1 bis 3 GKTG: die Gebühr bis 150 Euro (bis 70 Euro, über 70 bis 110 Euro, darüber). -/
def sockel (z1 z2 z3 b : Nat) : Nat :=
  if b ≤ 7000 then z1 else if b ≤ 11000 then z2 else z3

/-- § 13 Abs 1 Z 4 bis 6 GKTG: die drei Rahmen bis 4 360 Euro (Schritte 70, 180 und 360 Euro). Sie gelten mit anderen
    Beträgen auch für Abs 2 Z 4 bis 6. -/
def rahmenBis4360 (z4 z5 z6 : Nat) : List Rahmen :=
  [⟨15000, 109000, 7000, z4⟩, ⟨109000, 218000, 18000, z5⟩, ⟨218000, 436000, 36000, z6⟩]

/-- § 13 Abs 1 Z 7 bis 14 GKTG: die Rahmen über 4 360 Euro. Z 7 und Z 8 sind einmalige Erhöhungen (ein Schritt über die
    ganze Breite), Z 8 mit zwei Beträgen; Z 14 endet an der Höchstgrenze. -/
def rahmenAb4360 (a : Betraege13) : List Rahmen :=
  [⟨436000, 509000, 73000, a.z7⟩, ⟨509000, 581000, 72000, a.z8a⟩, ⟨509000, 581000, 72000, a.z8b⟩,
   ⟨581000, 727000, 73000, a.z9⟩, ⟨727000, 3634000, 182000, a.z10⟩, ⟨3634000, 5087000, 363000, a.z11⟩,
   ⟨5087000, 7267000, 363000, a.z12⟩, ⟨7267000, 36336000, 727000, a.z13⟩,
   ⟨36336000, obergrenze13, 727000, a.z14⟩]

/-- Alle Rahmen des § 13 Abs 1 GKTG (Z 4 bis 14). -/
def rahmen13 (a : Betraege13) : List Rahmen := rahmenBis4360 a.z4 a.z5 a.z6 ++ rahmenAb4360 a

/-- § 13 Abs 1 GKTG: die Gebühr für die Durchführung des Verlassenschaftsverfahrens bei der Bemessungsgrundlage *b* (Cent),
    ohne § 7 (Entfall bis 40 Euro, siehe `GKTG.Tarif.entfaellt`). -/
def gebuehr13 (st : Stand) (b : Nat) : Nat :=
  let a := betraege13 st
  let b' := min b obergrenze13
  sockel a.z1 a.z2 a.z3 b' + summe (rahmen13 a) b'

/-- Zum Vergleich: § 13 Abs 1 ohne die Regel des § 12a. -/
def gebuehr13Ohne12a (st : Stand) (b : Nat) : Nat :=
  let a := betraege13 st
  let b' := min b obergrenze13
  sockel a.z1 a.z2 a.z3 b' + summeOhne12a (rahmen13 a) b'

/-- Die Beträge des § 13 Abs 2 GKTG (Land- und Forstwirtschaft): Z 1 bis 6 und die Abzüge der Z 7, 8 und 9 (Cent). -/
structure Betraege13Lw where
  z1 : Nat
  z2 : Nat
  z3 : Nat
  z4 : Nat
  z5 : Nat
  z6 : Nat
  abzug7 : Nat
  abzug8 : Nat
  abzug9 : Nat
  deriving Repr

/-- § 13 Abs 2 GKTG: die Beträge je Stand (Anmerkungen 13 bis 20 und 1, 17 für 2023). -/
def betraege13Lw : Stand → Betraege13Lw
  | .euro2002 => ⟨690, 1030, 1370, 550, 1090, 1690, 8180, 10230, 20440⟩
  | .vo2010 => ⟨830, 1240, 1650, 660, 1310, 2030, 9820, 12280, 24530⟩
  | .vo2023 => ⟨1080, 1620, 2150, 860, 1710, 2640, 12770, 15970, 31890⟩

/-- § 13 Abs 2 GKTG: die Gebühr, wenn die Tätigkeit hauptsächlich selbst bewirtschaftete land- oder forstwirtschaftliche
    Liegenschaften betrifft. Bis 4 360 Euro ein eigener Tarif (Z 1 bis 6), darüber die Gebühr nach Abs 1, vermindert um
    81,80 Euro (Z 7, bis 5 090 Euro), 102,30 Euro (Z 8, bis 1 090 090 Euro) oder 204,40 Euro (Z 9), je nach Stand. -/
def gebuehr13Lw (st : Stand) (b : Nat) : Nat :=
  let l := betraege13Lw st
  if b ≤ 436000 then sockel l.z1 l.z2 l.z3 b + summe (rahmenBis4360 l.z4 l.z5 l.z6) b
  else if b ≤ 509000 then gebuehr13 st b - l.abzug7
  else if b ≤ 109009000 then gebuehr13 st b - l.abzug8
  else gebuehr13 st b - l.abzug9

/-! ## § 7 GKTG: Entfall der Gebühr -/

/-- § 7 GKTG: Keine Gebühr, wenn der Wert des Gegenstands der Amtshandlung 40 Euro nicht überschreitet, außer die
    Amtshandlung betrifft einen Teil eines Vermögens, das 40 Euro übersteigt. *vermoegen* ist der Wert des Vermögens, von dem
    der Gegenstand ein Teil ist (betrifft die Amtshandlung das ganze Vermögen, ist er gleich *wert*). -/
def entfaellt (wert vermoegen : Nat) : Bool :=
  decide (wert ≤ 4000) && decide (vermoegen ≤ 4000)

/-- § 13 Abs 1 mit § 7: die Gebühr für die Durchführung des Verfahrens, wenn die Amtshandlung das ganze Vermögen
    betrifft (Wert gleich Vermögen); bis 40 Euro keine Gebühr. -/
def gebuehr13Mit7 (st : Stand) (b : Nat) : Nat := if entfaellt b b then 0 else gebuehr13 st b

/-- § 7 mit § 13 Abs 1 beidseitig (2023): 40 Euro kosten nichts, 40,01 Euro 17,10 Euro (Z 1). Ohne § 7 ergäbe schon eine
    Bemessungsgrundlage von 0 Euro 17,10 Euro (`gebuehr13` allein nennt § 7 nicht). -/
theorem paragraph7_grenze :
    gebuehr13Mit7 .vo2023 4000 = 0 ∧ gebuehr13Mit7 .vo2023 4001 = 1710 ∧ gebuehr13 .vo2023 0 = 1710 := by decide

/-! ## § 14 GKTG: Todesfallaufnahme allein -/

/-- Die Beträge des § 14 Abs 1 Z 1 bis 10 GKTG (Cent). -/
structure Betraege14 where
  z1 : Nat
  z2 : Nat
  z3 : Nat
  z4 : Nat
  z5 : Nat
  z6 : Nat
  z7 : Nat
  z8 : Nat
  z9 : Nat
  z10 : Nat
  deriving Repr

/-- § 14 Abs 1 GKTG: die Beträge je Stand (Gesetzestext; Anlage Z 3 der Verordnung 2010; Anmerkungen 1 bis 10 für 2023). -/
def betraege14 : Stand → Betraege14
  | .euro2002 => ⟨170, 280, 550, 820, 1040, 1300, 2120, 3480, 1780, 900⟩
  | .vo2010 => ⟨210, 340, 660, 990, 1250, 1560, 2550, 4180, 2140, 1080⟩
  | .vo2023 => ⟨280, 450, 860, 1290, 1630, 2030, 3320, 5440, 2790, 1410⟩

/-- § 14 Abs 1 Z 10 GKTG: Höchstgrenze 1 816 820 Euro (Cent). -/
def obergrenze14 : Nat := 181682000

/-- § 14 Abs 1 Z 1 bis 8 GKTG: feste Beträge bis 14 530 Euro. -/
def fest14 (c : Betraege14) (b : Nat) : Nat :=
  if b ≤ 36000 then c.z1 else if b ≤ 73000 then c.z2 else if b ≤ 145000 then c.z3
  else if b ≤ 363000 then c.z4 else if b ≤ 509000 then c.z5 else if b ≤ 727000 then c.z6
  else if b ≤ 1090000 then c.z7 else c.z8

/-- § 14 Abs 1 Z 9 und 10 GKTG: die Rahmen über 14 530 Euro (Schritt 7 270 Euro). -/
def rahmen14 (c : Betraege14) : List Rahmen :=
  [⟨1453000, 36336000, 727000, c.z9⟩, ⟨36336000, obergrenze14, 727000, c.z10⟩]

/-- § 14 Abs 1 GKTG: die Gebühr für die Todesfallaufnahme allein (ohne § 7). -/
def gebuehr14 (st : Stand) (b : Nat) : Nat :=
  let c := betraege14 st
  let b' := min b obergrenze14
  fest14 c b' + summe (rahmen14 c) b'

/-- § 14 Abs 2 GKTG: 75 vH der Gebühr nach Abs 1 bei hauptsächlich land- oder forstwirtschaftlichen Liegenschaften, nach
    § 11 auf volle 10 Cent aufgerundet. -/
def gebuehr14Lw (st : Stand) (b : Nat) : Nat := vH 75 (gebuehr14 st b)

/-! ## Monotonie -/

theorem min_mono_links {a b : Nat} (c : Nat) (h : a ≤ b) : min a c ≤ min b c := by omega

theorem angefangen_mono {d d' : Nat} (s : Nat) (h : d ≤ d') : angefangen d s ≤ angefangen d' s :=
  Nat.div_le_div_right (by omega)

/-- Die Zahl der Steigerungen eines Rahmens wächst mit der Bemessungsgrundlage (mit § 12a). -/
theorem stufen_mono (r : Rahmen) {b b' : Nat} (h : b ≤ b') : r.stufen b ≤ r.stufen b' := by
  unfold Rahmen.stufen
  by_cases h1 : b ≤ r.von
  · simp [h1]
  · have h2 : ¬ b' ≤ r.von := by omega
    simp only [h1, h2, ite_false]
    exact min_mono_links _ (angefangen_mono _ (by omega))

theorem zuschlag_mono (r : Rahmen) {b b' : Nat} (h : b ≤ b') : r.zuschlag b ≤ r.zuschlag b' :=
  Nat.mul_le_mul_right _ (stufen_mono r h)

theorem summe_mono (rs : List Rahmen) {b b' : Nat} (h : b ≤ b') : summe rs b ≤ summe rs b' := by
  induction rs with
  | nil => exact Nat.le_refl _
  | cons r rs ih =>
    simp only [summe, List.foldr] at ih ⊢
    exact Nat.add_le_add (zuschlag_mono r h) ih

theorem summe_append (r1 r2 : List Rahmen) (b : Nat) : summe (r1 ++ r2) b = summe r1 b + summe r2 b := by
  induction r1 with
  | nil => simp [summe]
  | cons r rs ih =>
    simp only [summe, List.cons_append, List.foldr] at ih ⊢
    omega

/-- Die festen Beträge der Z 1 bis 3 steigen, wenn die Beträge selbst steigen. -/
theorem sockel_mono {z1 z2 z3 b b' : Nat} (h12 : z1 ≤ z2) (h23 : z2 ≤ z3) (h : b ≤ b') :
    sockel z1 z2 z3 b ≤ sockel z1 z2 z3 b' := by
  unfold sockel
  split <;> split <;> (try split) <;> (try split) <;> omega

theorem sockel_stufen (st : Stand) : (betraege13 st).z1 ≤ (betraege13 st).z2 ∧ (betraege13 st).z2 ≤ (betraege13 st).z3 := by
  cases st <;> decide

/-- **§ 13 Abs 1 GKTG: Die Gebühr sinkt nie, wenn die Bemessungsgrundlage steigt**, für jede Bemessungsgrundlage und jeden
    Betragsstand, mit der Regel des § 12a und der Höchstgrenze. -/
theorem gebuehr13_monoton (st : Stand) {b b' : Nat} (h : b ≤ b') : gebuehr13 st b ≤ gebuehr13 st b' := by
  have hm : min b obergrenze13 ≤ min b' obergrenze13 := min_mono_links _ h
  obtain ⟨h12, h23⟩ := sockel_stufen st
  exact Nat.add_le_add (sockel_mono h12 h23 hm) (summe_mono _ hm)

/-- Die festen Beträge des § 14 Abs 1 Z 1 bis 8 steigen von Stufe zu Stufe. -/
def Betraege14.steigend (c : Betraege14) : Prop :=
  c.z1 ≤ c.z2 ∧ c.z2 ≤ c.z3 ∧ c.z3 ≤ c.z4 ∧ c.z4 ≤ c.z5 ∧ c.z5 ≤ c.z6 ∧ c.z6 ≤ c.z7 ∧ c.z7 ≤ c.z8

theorem betraege14_steigend (st : Stand) : (betraege14 st).steigend := by
  cases st <;> (unfold Betraege14.steigend; decide)

theorem fest14_mono (c : Betraege14) (hc : c.steigend) {b b' : Nat} (h : b ≤ b') : fest14 c b ≤ fest14 c b' := by
  obtain ⟨h1, h2, h3, h4, h5, h6, h7⟩ := hc
  unfold fest14
  repeat' split
  all_goals omega

/-- **§ 14 Abs 1 GKTG: Auch die Gebühr der Todesfallaufnahme sinkt nie, wenn die Bemessungsgrundlage steigt.** -/
theorem gebuehr14_monoton (st : Stand) {b b' : Nat} (h : b ≤ b') : gebuehr14 st b ≤ gebuehr14 st b' := by
  have hm : min b obergrenze14 ≤ min b' obergrenze14 := min_mono_links _ h
  exact Nat.add_le_add (fest14_mono _ (betraege14_steigend st) hm) (summe_mono _ hm)

/-! ## Höchstgrenze -/

/-- **Höchstgrenze (§ 13 Abs 1 Z 14):** Ab 3 633 640 Euro hängt die Gebühr nicht mehr von der Bemessungsgrundlage ab. -/
theorem gebuehr13_ab_obergrenze (st : Stand) {b : Nat} (h : obergrenze13 ≤ b) :
    gebuehr13 st b = gebuehr13 st obergrenze13 := by
  simp only [gebuehr13, Nat.min_eq_right h, Nat.min_self]

/-- Die Höchstgebühr nach § 13 Abs 1 je Stand: 19 365,60 Euro (Gesetzestext), 23 268,90 Euro (2010), 30 275,20 Euro (2023);
    nach § 14 Abs 1: 2 689,20, 3 229 und 4 213,60 Euro. -/
theorem hoechstgebuehren :
    gebuehr13 .euro2002 obergrenze13 = 1936560 ∧ gebuehr13 .vo2010 obergrenze13 = 2326890 ∧
    gebuehr13 .vo2023 obergrenze13 = 3027520 ∧
    gebuehr14 .euro2002 obergrenze14 = 268920 ∧ gebuehr14 .vo2010 obergrenze14 = 322900 ∧
    gebuehr14 .vo2023 obergrenze14 = 421360 := by decide

/-- Die Höchstgrenze beidseitig (2023): Die letzte, 450. Stufe der Z 14 beginnt über 3 627 590 Euro (363 360 Euro und 449
    volle Stufen von 7 270 Euro); bei 3 627 590 Euro ist die Gebühr um 56,60 Euro niedriger, bei 3 627 590,01 Euro schon
    die Höchstgebühr, die einen Cent unter und einen Cent über 3 633 640 Euro gleich bleibt. -/
theorem obergrenze13_grenze :
    gebuehr13 .vo2023 362759000 = 3027520 - 5660 ∧ gebuehr13 .vo2023 362759001 = 3027520 ∧
    gebuehr13 .vo2023 (obergrenze13 - 1) = 3027520 ∧ gebuehr13 .vo2023 (obergrenze13 + 1) = 3027520 := by
  decide

/-! ## Die Grenzen des Tarifs, beidseitig (Stand 2023) -/

/-- § 7 GKTG: Bis 40 Euro entfällt die Gebühr, ab 40,01 Euro nicht; für einen Teil eines größeren Vermögens entfällt sie
    auch bei 40 Euro nicht. -/
theorem entfall_grenze :
    entfaellt 4000 4000 = true ∧ entfaellt 4001 4001 = false ∧ entfaellt 4000 4001 = false := by decide

/-- § 13 Abs 1 Z 1 bis 4 (2023): 70 Euro kosten 17,10 Euro, 70,01 Euro 25,70 Euro; 110 Euro 25,70 und 110,01 Euro
    34,10 Euro; 150 Euro 34,10 und 150,01 Euro 47 Euro (erste angefangene Stufe von 70 Euro); 220 Euro 47 und 220,01 Euro
    59,90 Euro (zweite Stufe). -/
theorem grenzen_bis_220 :
    gebuehr13 .vo2023 7000 = 1710 ∧ gebuehr13 .vo2023 7001 = 2570 ∧
    gebuehr13 .vo2023 11000 = 2570 ∧ gebuehr13 .vo2023 11001 = 3410 ∧
    gebuehr13 .vo2023 15000 = 3410 ∧ gebuehr13 .vo2023 15001 = 4700 ∧
    gebuehr13 .vo2023 22000 = 4700 ∧ gebuehr13 .vo2023 22001 = 5990 := by decide

/-- Die Grenzen der Z 4 bis 8 (2023): 1 090 Euro 201,80 und 1 090,01 Euro 224,10 Euro; 4 360 Euro 540,20 und 4 360,01 Euro
    585,50 Euro (Z 7); 5 090 Euro 585,50 und 5 090,01 Euro 787,60 Euro (Z 8); 5 810 Euro 787,60 und 5 810,01 Euro 844,20 Euro
    (Z 9); 7 270 Euro 900,80 und 7 270,01 Euro 971,30 Euro (Z 10). -/
theorem grenzen_bis_7270 :
    gebuehr13 .vo2023 109000 = 20180 ∧ gebuehr13 .vo2023 109001 = 22410 ∧
    gebuehr13 .vo2023 436000 = 54020 ∧ gebuehr13 .vo2023 436001 = 58550 ∧
    gebuehr13 .vo2023 509000 = 58550 ∧ gebuehr13 .vo2023 509001 = 78760 ∧
    gebuehr13 .vo2023 581000 = 78760 ∧ gebuehr13 .vo2023 581001 = 84420 ∧
    gebuehr13 .vo2023 727000 = 90080 ∧ gebuehr13 .vo2023 727001 = 97130 := by decide

/-- Die Grenzen der Z 10 bis 14 (2023): 36 340 Euro und 36 340,01 Euro (Z 11), 50 870 und 50 870,01 Euro (Z 12),
    72 670 und 72 670,01 Euro (Z 13), 363 360 und 363 360,01 Euro (Z 14). -/
theorem grenzen_bis_363360 :
    gebuehr13 .vo2023 3634000 = 202880 ∧ gebuehr13 .vo2023 3634001 = 208730 ∧
    gebuehr13 .vo2023 5087000 = 226280 ∧ gebuehr13 .vo2023 5087001 = 231720 ∧
    gebuehr13 .vo2023 7267000 = 258920 ∧ gebuehr13 .vo2023 7267001 = 264460 ∧
    gebuehr13 .vo2023 36336000 = 480520 ∧ gebuehr13 .vo2023 36336001 = 486180 := by decide

/-! ## § 12a -/

/-- **§ 12a an der Grenze (2023):** 1 060 Euro sind 150 Euro und 13 volle Stufen von 70 Euro. Für 1 060,01 Euro begänne
    rechnerisch eine 14. Stufe, von der nur 30 Euro im Rahmen der Z 4 liegen (weniger als 50 vH von 70 Euro): Nach § 12a
    bleibt die Gebühr bei 201,80 Euro, ohne § 12a wären es 214,70 Euro. -/
theorem regel12a_beispiel :
    gebuehr13 .vo2023 106000 = 20180 ∧ gebuehr13 .vo2023 106001 = 20180 ∧ gebuehr13 .vo2023 109000 = 20180 ∧
    gebuehr13Ohne12a .vo2023 106001 = 21470 := by decide

/-- § 12a wirkt nur, wo die letzte angebrochene Stufe kürzer als der halbe Schritt ist: in § 13 Abs 1 Z 4, 5, 6, 11 und 12
    (je die erste Zeile: Zahl der Stufen mit § 12a kleiner als die der angefangenen Schritte); in Z 10, 13 und 14 und in
    § 14 Z 9 und 10 nicht (zweite Zeile: gleich). Z 9 hat keinen Rest. -/
theorem regel12a_wo :
    (hoechstStufen 94000 7000, hoechstStufen 109000 18000, hoechstStufen 218000 36000, hoechstStufen 1453000 363000,
      hoechstStufen 2180000 363000) = (13, 6, 6, 4, 6) ∧
    (angefangen 94000 7000, angefangen 109000 18000, angefangen 218000 36000, angefangen 1453000 363000,
      angefangen 2180000 363000) = (14, 7, 7, 5, 7) ∧
    (hoechstStufen 2907000 182000, hoechstStufen 29069000 727000, hoechstStufen 327028000 727000,
      hoechstStufen 34883000 727000, hoechstStufen 145346000 727000) =
    (angefangen 2907000 182000, angefangen 29069000 727000, angefangen 327028000 727000,
      angefangen 34883000 727000, angefangen 145346000 727000) ∧
    hoechstStufen 146000 73000 = 2 ∧ 146000 % 73000 = 0 := by decide

theorem stufen_le_ohne12a (r : Rahmen) (b : Nat) : r.stufen b ≤ r.stufenOhne12a b := by
  unfold Rahmen.stufen Rahmen.stufenOhne12a
  split
  · exact Nat.le_refl _
  · exact Nat.min_le_left _ _

theorem summe_le_ohne12a (rs : List Rahmen) (b : Nat) : summe rs b ≤ summeOhne12a rs b := by
  induction rs with
  | nil => exact Nat.le_refl _
  | cons r rs ih =>
    simp only [summe, summeOhne12a, List.foldr] at ih ⊢
    exact Nat.add_le_add (Nat.mul_le_mul_right _ (stufen_le_ohne12a r b)) ih

/-- **§ 12a erhöht die Gebühr nie**, für jede Bemessungsgrundlage und jeden Stand. -/
theorem mit12a_nie_hoeher (st : Stand) (b : Nat) : gebuehr13 st b ≤ gebuehr13Ohne12a st b :=
  Nat.add_le_add_left (summe_le_ohne12a _ _) _

/-! ## Sprung bei 5 090 Euro -/

/-- **Ein Cent über 5 090 Euro kostet 202,10 Euro** (2023; § 13 Abs 1 Z 8: 145,50 und 56,60 Euro auf einmal). Im
    Gesetzestext 129,40 Euro, nach der Verordnung 2010 155,40 Euro. -/
theorem sprung_5090 :
    gebuehr13 .vo2023 509001 = gebuehr13 .vo2023 509000 + 20210 ∧
    gebuehr13 .euro2002 509001 = gebuehr13 .euro2002 509000 + 12940 ∧
    gebuehr13 .vo2010 509001 = gebuehr13 .vo2010 509000 + 15540 := by decide

/-- Keine Erhöhung in einem anderen Rahmen des § 13 Abs 1 ist größer als 70,50 Euro (2023, Z 10); die zwei Beträge der Z 8
    zusammen sind 202,10 Euro. Ausgewiesen: Vergleich der festgesetzten Beträge. -/
theorem groesste_einzelstufe :
    let a := betraege13 .vo2023
    [a.z4, a.z5, a.z6, a.z7, a.z9, a.z10, a.z11, a.z12, a.z13, a.z14].all (· ≤ 7050) = true ∧ a.z8a + a.z8b = 20210 := by
  decide

/-! ## Land- und Forstwirtschaft (§ 13 Abs 2) -/

theorem lw_betraege (st : Stand) :
    (betraege13Lw st).z1 ≤ (betraege13 st).z1 ∧ (betraege13Lw st).z2 ≤ (betraege13 st).z2 ∧
    (betraege13Lw st).z3 ≤ (betraege13 st).z3 ∧ (betraege13Lw st).z4 ≤ (betraege13 st).z4 ∧
    (betraege13Lw st).z5 ≤ (betraege13 st).z5 ∧ (betraege13Lw st).z6 ≤ (betraege13 st).z6 := by
  cases st <;> decide

theorem sockel_le {x1 x2 x3 y1 y2 y3 : Nat} (b : Nat) (h1 : x1 ≤ y1) (h2 : x2 ≤ y2) (h3 : x3 ≤ y3) :
    sockel x1 x2 x3 b ≤ sockel y1 y2 y3 b := by
  unfold sockel; split <;> (try split) <;> omega

theorem rahmenBis4360_le {x4 x5 x6 y4 y5 y6 : Nat} (b : Nat) (h4 : x4 ≤ y4) (h5 : x5 ≤ y5) (h6 : x6 ≤ y6) :
    summe (rahmenBis4360 x4 x5 x6) b ≤ summe (rahmenBis4360 y4 y5 y6) b := by
  simp only [summe, rahmenBis4360, List.foldr, Rahmen.zuschlag]
  have := Nat.mul_le_mul_left (Rahmen.stufen ⟨15000, 109000, 7000, x4⟩ b) h4
  have := Nat.mul_le_mul_left (Rahmen.stufen ⟨109000, 218000, 18000, x5⟩ b) h5
  have := Nat.mul_le_mul_left (Rahmen.stufen ⟨218000, 436000, 36000, x6⟩ b) h6
  simp only [Rahmen.stufen] at *
  omega

/-- **§ 13 Abs 2 GKTG: Der land- und forstwirtschaftliche Tarif ist nie teurer als der allgemeine**, für jede
    Bemessungsgrundlage und jeden Stand. -/
theorem landwirtschaft_nie_teurer (st : Stand) (b : Nat) : gebuehr13Lw st b ≤ gebuehr13 st b := by
  unfold gebuehr13Lw
  split
  · rename_i hb
    obtain ⟨h1, h2, h3, h4, h5, h6⟩ := lw_betraege st
    have hmin : min b obergrenze13 = b := Nat.min_eq_left (by unfold obergrenze13; omega)
    simp only [gebuehr13, hmin, rahmen13, summe_append]
    have := sockel_le b h1 h2 h3
    have := rahmenBis4360_le b h4 h5 h6
    omega
  · split <;> (try split) <;> exact Nat.sub_le _ _

/-- **Der land- und forstwirtschaftliche Tarif ist nicht monoton** (§ 13 Abs 2 Z 8 und 9): Ein Hof im Wert von
    1 090 090,01 Euro kostet weniger Gebühr als einer im Wert von 1 090 090 Euro, seit 1. 5. 2023 um 159,20 Euro (10 305,50
    gegen 10 146,30 Euro); im Gesetzestext um 102,10 Euro, nach der Verordnung 2010 um 122,50 Euro. -/
theorem landwirtschaft_nicht_monoton :
    gebuehr13Lw .vo2023 109009000 = 1030550 ∧ gebuehr13Lw .vo2023 109009001 = 1014630 ∧
    gebuehr13Lw .euro2002 109009001 + 10210 = gebuehr13Lw .euro2002 109009000 ∧
    gebuehr13Lw .vo2010 109009001 + 12250 = gebuehr13Lw .vo2010 109009000 := by decide

/-- Die Grenzen des § 13 Abs 2 (2023): 4 360 Euro 394,30 und 4 360,01 Euro 457,80 Euro (Z 7: 585,50 minus 127,70 Euro);
    5 090 Euro 457,80 und 5 090,01 Euro 627,90 Euro (Z 8: 787,60 minus 159,70 Euro); 70 und 70,01 Euro 10,80 und 16,20 Euro. -/
theorem landwirtschaft_grenzen :
    gebuehr13Lw .vo2023 7000 = 1080 ∧ gebuehr13Lw .vo2023 7001 = 1620 ∧
    gebuehr13Lw .vo2023 436000 = 39430 ∧ gebuehr13Lw .vo2023 436001 = 45780 ∧
    gebuehr13Lw .vo2023 509000 = 45780 ∧ gebuehr13Lw .vo2023 509001 = 62790 := by decide

/-! ## § 14: Todesfallaufnahme -/

/-- Die Grenzen des § 14 Abs 1 (2023): 360 Euro 2,80 und 360,01 Euro 4,50 Euro; 14 530 Euro 54,40 und 14 530,01 Euro 82,30
    Euro (erste Stufe der Z 9); 363 360 Euro 1 393,60 und 363 360,01 Euro 1 407,70 Euro (Z 10). § 14 Abs 2: 75 vH,
    aufgerundet (75 vH von 2,80 Euro sind 2,10 Euro, von 4,50 Euro 3,375 Euro, aufgerundet 3,40 Euro). -/
theorem grenzen14 :
    gebuehr14 .vo2023 36000 = 280 ∧ gebuehr14 .vo2023 36001 = 450 ∧
    gebuehr14 .vo2023 1453000 = 5440 ∧ gebuehr14 .vo2023 1453001 = 8230 ∧
    gebuehr14 .vo2023 36336000 = 139360 ∧ gebuehr14 .vo2023 36336001 = 140770 ∧
    gebuehr14Lw .vo2023 36000 = 210 ∧ gebuehr14Lw .vo2023 36001 = 340 := by decide

/-- Die übrigen Grenzen des § 14 Abs 1 Z 2 bis 7 (2023), je auf der Grenze und einen Cent darüber: 730, 1 450, 3 630,
    5 090, 7 270 und 10 900 Euro. -/
theorem grenzen14_z2_bis_z7 :
    gebuehr14 .vo2023 73000 = 450 ∧ gebuehr14 .vo2023 73001 = 860 ∧
    gebuehr14 .vo2023 145000 = 860 ∧ gebuehr14 .vo2023 145001 = 1290 ∧
    gebuehr14 .vo2023 363000 = 1290 ∧ gebuehr14 .vo2023 363001 = 1630 ∧
    gebuehr14 .vo2023 509000 = 1630 ∧ gebuehr14 .vo2023 509001 = 2030 ∧
    gebuehr14 .vo2023 727000 = 2030 ∧ gebuehr14 .vo2023 727001 = 3320 ∧
    gebuehr14 .vo2023 1090000 = 3320 ∧ gebuehr14 .vo2023 1090001 = 5440 := by decide

/-- § 13 Abs 2 Z 4 bis 6 (2023) an den Grenzen 1 090 und 2 180 Euro, je einen Cent darüber. -/
theorem landwirtschaft_grenzen_z5_z6 :
    gebuehr13Lw .vo2023 109000 = 13330 ∧ gebuehr13Lw .vo2023 109001 = 15040 ∧
    gebuehr13Lw .vo2023 218000 = 23590 ∧ gebuehr13Lw .vo2023 218001 = 26230 := by decide

/-- Dieselben Grenzen in den älteren Ständen (Gesetzestext und 2010): 70 und 70,01 Euro, 5 090 und 5 090,01 Euro. -/
theorem grenzen_aeltere_staende :
    gebuehr13 .euro2002 7000 = 1090 ∧ gebuehr13 .euro2002 7001 = 1640 ∧
    gebuehr13 .vo2010 7000 = 1310 ∧ gebuehr13 .vo2010 7001 = 1970 ∧
    gebuehr13 .euro2002 509000 = 37340 ∧ gebuehr13 .vo2010 509000 = 44950 ∧
    gebuehr13 .euro2002 509001 = 50280 ∧ gebuehr13 .vo2010 509001 = 60490 := by decide

/-- **Die 50-vH-Schwelle des § 12a beidseitig** (Rahmen mit Schritt 70 Euro): Ein Rest von 35 Euro (genau 50 vH) zählt als
    weitere Stufe, ein Rest von 34,99 Euro nicht; ebenso bei 105 Euro (eine volle Stufe und 35 Euro) und 104,99 Euro. -/
theorem regel12a_schwelle :
    hoechstStufen 3500 7000 = 1 ∧ hoechstStufen 3499 7000 = 0 ∧
    hoechstStufen 10500 7000 = 2 ∧ hoechstStufen 10499 7000 = 1 := by decide

/-- **Innere Stufengrenzen (2023):** In einem Rahmen mit mehreren Schritten steigt die Gebühr auch an der Grenze des zweiten
    Schritts, nicht nur am Anfang und am Ende des Rahmens: bei 6 540 Euro (Z 9, 5 810 Euro und ein Schritt von 730 Euro), 9 090 Euro
    (Z 10), 39 970 Euro (Z 11), 54 500 Euro (Z 12), 79 940 Euro (Z 13) und 370 630 Euro (Z 14) je auf der Grenze und einen Cent
    darüber; die Erhöhung ist der Betrag des Rahmens (56,60, 70,50, 58,50, 54,40, 55,40 und 56,60 Euro). Ebenso § 14 Abs 1 Z 9 und 10
    bei 21 800 und 370 630 Euro (27,90 und 14,10 Euro). -/
theorem stufen_innen :
    gebuehr13 .vo2023 654000 = 84420 ∧ gebuehr13 .vo2023 654001 = 84420 + 5660 ∧
    gebuehr13 .vo2023 909000 = 97130 ∧ gebuehr13 .vo2023 909001 = 97130 + 7050 ∧
    gebuehr13 .vo2023 3997000 = 208730 ∧ gebuehr13 .vo2023 3997001 = 208730 + 5850 ∧
    gebuehr13 .vo2023 5450000 = 231720 ∧ gebuehr13 .vo2023 5450001 = 231720 + 5440 ∧
    gebuehr13 .vo2023 7994000 = 264460 ∧ gebuehr13 .vo2023 7994001 = 264460 + 5540 ∧
    gebuehr13 .vo2023 37063000 = 486180 ∧ gebuehr13 .vo2023 37063001 = 486180 + 5660 ∧
    gebuehr14 .vo2023 2180000 = 8230 ∧ gebuehr14 .vo2023 2180001 = 8230 + 2790 ∧
    gebuehr14 .vo2023 37063000 = 140770 ∧ gebuehr14 .vo2023 37063001 = 140770 + 1410 := by decide

/-- **§ 11 GKTG genau:** `vH p b` ist das kleinste Vielfache von 10 Cent, das *p* vH von *b* nicht unterschreitet
    (in Hundertsteln gerechnet: `p * b ≤ 100 * vH p b < p * b + 1000`). -/
theorem vH_aufrunden (p b : Nat) : p * b ≤ 100 * vH p b ∧ 100 * vH p b < p * b + 1000 := by
  unfold vH
  generalize p * b = x
  omega

/-- Die Aufrundung auf volle 10 Cent (§ 11, § 23 Satz 2) ist der Sonderfall 100 vH von `vH`. -/
theorem aufZehnCent_eq_vH (c : Nat) : aufZehnCent c = vH 100 c := by
  unfold aufZehnCent vH
  omega

/-! ## Die Zuschlagsverordnungen nachgerechnet -/

/-- Alle 34 festen Beträge eines Stands als Liste (§ 13 Abs 1, § 13 Abs 2, § 14 Abs 1). -/
def alleBetraege (st : Stand) : List Nat :=
  let a := betraege13 st
  let l := betraege13Lw st
  let c := betraege14 st
  [a.z1, a.z2, a.z3, a.z4, a.z5, a.z6, a.z7, a.z8a, a.z8b, a.z9, a.z10, a.z11, a.z12, a.z13, a.z14,
   l.z1, l.z2, l.z3, l.z4, l.z5, l.z6, l.abzug7, l.abzug8, l.abzug9,
   c.z1, c.z2, c.z3, c.z4, c.z5, c.z6, c.z7, c.z8, c.z9, c.z10]

/-- **Verordnung 2010 nachgerechnet:** Jeder Betrag ist der Gesetzesbetrag plus 20 vH, auf volle 10 Cent aufgerundet
    (§ 1 Abs 1 der Verordnung, § 23 Satz 2 GKTG). -/
theorem vo2010_nachgerechnet : alleBetraege .vo2010 = (alleBetraege .euro2002).map (vH 120) := by decide

/-- **Verordnung 2023 nachgerechnet:** Jeder Betrag ist der Betrag von 2010 plus 30 vH, aufgerundet. -/
theorem vo2023_nachgerechnet : alleBetraege .vo2023 = (alleBetraege .vo2010).map (vH 130) := by decide

/-- **Zweimal gerundet:** Weil die Verordnung 2023 auf die gerundeten Beträge von 2010 aufschlägt, liegen 18 der 34 Beträge
    um 10 Cent über dem Gesetzesbetrag mal 1,56 (etwa § 13 Abs 1 Z 2: 25,70 statt 25,60 Euro); keiner liegt darunter oder
    weiter darüber. -/
theorem zweimal_gerundet :
    ((alleBetraege .vo2023).zip ((alleBetraege .euro2002).map (vH 156))).countP (fun p => p.1 = p.2 + 10) = 18 ∧
    ((alleBetraege .vo2023).zip ((alleBetraege .euro2002).map (vH 156))).all (fun p => p.1 = p.2 || p.1 = p.2 + 10) = true ∧
    (betraege13 .vo2023).z2 = 2570 ∧ vH 156 (betraege13 .euro2002).z2 = 2560 := by decide

/-! ## Stichtag -/

/-- Der Betragsstand an seinen Stichtagen beidseitig: Am 31. 7. 2010 beendet gilt der Gesetzestext, am 1. 8. 2010 die
    Verordnung 2010; am 30. 4. 2023 noch diese, am 1. 5. 2023 die Verordnung 2023; vor 2002 nichts. -/
theorem stand_grenzen :
    standAm ⟨2001, 12, 31⟩ = none ∧ standAm ⟨2002, 1, 1⟩ = some .euro2002 ∧
    standAm ⟨2010, 7, 31⟩ = some .euro2002 ∧ standAm ⟨2010, 8, 1⟩ = some .vo2010 ∧
    standAm ⟨2023, 4, 30⟩ = some .vo2010 ∧ standAm ⟨2023, 5, 1⟩ = some .vo2023 ∧
    standAm ⟨2026, 12, 12⟩ = some .vo2023 := by decide

/-- Dieselbe Verlassenschaft von 100 000 Euro kostete 2002 bis Juli 2010 1 797,60 Euro, ab August 2010 2 160,30 Euro und
    kostet seit Mai 2023 2 810,80 Euro (nur § 13 Abs 1; Umsatzsteuer und Barauslagen kommen nach § 10 dazu). -/
theorem beispiel_100000 :
    gebuehr13 .euro2002 10000000 = 179760 ∧ gebuehr13 .vo2010 10000000 = 216030 ∧
    gebuehr13 .vo2023 10000000 = 281080 := by decide

end AustrianLawLean.GKTG.Tarif
