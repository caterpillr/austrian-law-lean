import AustrianLawLean.LandesAbg.Wohnsitzabgaben
import AustrianLawLean.Grundlagen.Wertung

/-!
# Landesumlagen der Gemeinden und Bezirksumlage Oberösterreichs (Landesrecht, Rahmen und gelesene Sätze)

Fassung: RIS, Landesrecht in der geltenden Fassung am 7. Dezember 2026, CC BY 4.0 (Abruf mit
`ris.py gesetz ... --land ... --datum 2026-12-07`; Kundmachungen im Landesgesetzblatt über die Landesgesetzblatt-Suche des RIS,
Anwendung `LgblAuth`, ohne Dokumentnummer). Die Fassung ab 1. Jänner 2027 (Abruf mit `--datum 2027-01-01`) ist bei allen gelesenen
Gesetzen gleich (gleiche Dokumente, gleiche Inkrafttretensdaten); die Sätze für 2027 stehen teils schon im Gesetz (Burgenland bis 2028, Kärnten bis 2028,
Oberösterreich, Steiermark, Tirol), in Vorarlberg gilt die Verordnung für das jeweilige Jahr, für 2027 wurde keine gefunden.

Die **Landesumlage** ist eine Abgabe der Gemeinden an das Land, die vom Land von den Ertragsanteilen der Gemeinden an den gemeinschaftlichen Bundesabgaben
**einbehalten** wird (monatliche Vorschüsse, endgültige Abrechnung nach dem Rechnungsabschluss des Bundes). Die Höhe ist ein **Hundertsatz der ungekürzten rechnungsmäßigen Ertragsanteile**;
die Obergrenze setzt das **Finanzausgleichsgesetz 2024 § 7** (Höchstsatz 7,66 %, `NOR40258535`, 1. 1. 2024 bis 31. 12. 2028). Die Aufteilung auf die einzelnen Gemeinden folgt der **Finanzkraft**.
Die **Bezirksumlage** (Oberösterreich) ist eine Umlage der Gemeinden an die Bezirksgemeindeverbände (Sozialhilfeverbände) mit einem Hebesatz von höchstens 25 v. H. der Berechnungsgrundlage.

| Land | Gesetz | Satz (vH der ungekürzten Ertragsanteile) | RIS-Dokumente der gelesenen Bestimmungen |
|---|---|---|---|
| Burgenland | Landesumlagegesetz §§ 1 bis 4 | 7,6 % für die Jahre 2024 bis 2028 | `LBG12004871`, `LBG40026263`, `LBG40027466`, `LBG12004872` |
| Kärnten | K-LUG §§ 1 bis 3 | 7,0 vH, vermindert für 2025 um 40 vH, 2026 um 30 vH, 2027 um 20 vH, 2028 um 10 vH | `LKT40020081`, `LKT12000120`, `LKT12000121` |
| Niederösterreich | **Gemeindeumlage nicht gefunden** | – | – |
| Oberösterreich | Oö. Landesumlagegesetz 2008 §§ 1, 2; Oö. Bezirksumlagegesetz 1960 §§ 1, 3 | 6,93 % zuzüglich 3 Mio. Euro jährlich bis 2043; Bezirksumlage höchstens 25 v. H. der Berechnungsgrundlage | `LOO40017421`, `LOO40008433`, `LOO40022455`, `LOO40022456` |
| Salzburg | Allgemeines Landeshaushaltsgesetz 2018 (ALHG) § 36 Abs 1 bis 3 | 7,66 % (im Gesetz festgelegt) | `LSB40020584` |
| Steiermark | Gesetz über die Landesumlage §§ 1, 2; Verordnung LGBl. Nr. 92/2012 (i. d. F. LGBl. Nr. 92/2017) | 7,66 % durch Verordnung im Ausmaß des finanzausgleichsgesetzlichen Höchstsatzes | `LST40010300`, `LST40010301`, `LST40021532` |
| Tirol | Landesumlage, Einhebung, Gesetz §§ 1, 2 | 7,46 v. H. (ohne Spielbankabgabe, Werbeabgabe und Ausgleich für die Selbstträgerschaft) | `LTI40023058`, `LTI40023059` |
| Vorarlberg | Landesumlagegesetz §§ 2, 3; Verordnung Landesumlage 2026 (LGBl. Nr. 92/2025) | 7,66 % für 2026; jährlich durch Verordnung | `LVB40028073`, `LVB40041267`, `LVB40045446` |
| Wien | **nicht gefunden** | – | – |

Zitate (Wortlaut RIS):
* **FAG 2024 § 7 (`NOR40258535`):** „Die Landesumlage darf 7,66 % der ungekürzten rechnungsmäßigen Ertragsanteile der Gemeinden an den gemeinschaftlichen Bundesabgaben (§ 13 Abs. 1 erster Satz) nicht übersteigen.“
* **Burgenland, § 2 (`LBG40026263`):** „Die Höhe der Landesumlage wird für die Jahre 2024 bis 2028 mit jeweils 7,6 % der ungekürzten rechnungsmäßigen Ertragsanteile der Gemeinden an den gemeinschaftlichen Bundesabgaben festgesetzt.“
* **Kärnten, § 1 Abs 2 und 3 (`LKT40020081`):** „Die Höhe der Landesumlage wird mit 7,0 vH der ungekürzten rechnungsmäßigen Ertragsanteile der Gemeinden an den gemeinschaftlichen Bundesabgaben“ und „In Abweichung von Abs. 2 wird die darin vorgesehene Höhe der Umlage 1. für das Jahr 2025 um 40 vH, 2. für das Jahr 2026 um 30 vH, 3. für das Jahr 2027 um 20 vH und 4. für das Jahr 2028 um 10 vH vermindert.“
* **Oberösterreich, § 1 Abs 2 Landesumlagegesetz 2008 (`LOO40017421`):** „Die Landesumlage beträgt 6,93 % der ungekürzten rechnungsmäßigen Ertragsanteile der Gemeinden an den gemeinschaftlichen Bundesabgaben zuzüglich eines jährlichen Betrags in Höhe von 3 Mio. Euro bis zum Jahr 2043.“
* **Oberösterreich, § 3 Abs 2 und 4 Bezirksumlagegesetz 1960 (`LOO40022456`):** „Der Hebesatz für die Bezirksumlage ist mit höchstens 25 v.H. der Berechnungsgrundlage am Beginn des Verwaltungsjahres festzusetzen.“ und „Wenn der unbedingt notwendige Bedarf durch die gemäß Abs. 2 festgelegte Bezirksumlage nicht mehr gedeckt werden kann, so ist die Landesregierung ermächtigt, durch Verordnung einen dem unbedingt notwendigen Bedarf entsprechenden höheren Hebesatz festzusetzen.“
* **Oö. Bezirksumlage, § 1 Abs 1 (`LOO40022455`, in Kraft seit 14. 7. 2021):** „Die Gemeinden, mit Ausnahme der Städte mit eigenem Statut, sind verpflichtet, den Bezirksgemeindeverbänden zur Bestreitung des durch sonstige Einzahlungen nicht gedeckten Finanzbedarfes“; § 3 Abs 3 (`LOO40022456`): „Während des Kalenderjahres kann der Hebesatz vom Bezirksgemeindeverband nur einmal geändert werden.“
* **Oö. Bezirksumlage, § 3 Abs 1 (`LOO40022456`):** „1. der Grundsteuer für Steuergegenstände gemäß § 1 Abs. 2 des Grundsteuergesetzes 1955, BGBl. Nr. 149/1955, unter Zugrundelegung eines Hebesatzes von 500 v.H.; 2. der Kommunalsteuer; 3. der Getränkesteuer; 4. der Nettoertragsanteile der Gemeinden an den gemeinschaftlichen Bundesabgaben gemäß Zwischenabrechnung (ungekürzte Ertragsanteile abzüglich der für die Gewährung von Bedarfszuweisungen an Gemeinden und Gemeindeverbände bestimmten zweckgebundenen Landesmittel und des Zweckzuschusses für Eisenbahnkreuzungen) abzüglich der Landesumlage gemäß Zwischenabrechnung jeweils des zweitvorhergegangenen Jahres.“
  Artikel II Abs 2 LGBl. Nr. 71/2021 (`LOO40022454`): „Dieses Landesgesetz ist erstmals für Vorschreibungen der Bezirksumlage für das Verwaltungsjahr 2022 anzuwenden.“
  Die Fassung bis 13. 7. 2021 (`LOO12000417`, abgerufen mit `--datum 2010-01-01`) zählte auch Lohnsummensteuer und Gewerbesteuer und zog keinen Zweckzuschuss ab; § 3 Abs 2 bis 4 und die Ausnahme der Statutarstädte lauteten gleich.
* **Steiermark, § 1 (`LST40010300`):** „Die Landesregierung hat die Höhe der Landesumlage im Ausmaß des finanzausgleichsgesetzlich jeweils festgelegten Höchstsatzes durch Verordnung festzusetzen.“;
  Verordnung § 1 (`LST40021532`): „Die Höhe der Landesumlage wird mit 7,66 % der ungekürzten rechnungsmäßigen Ertragsanteile der Landeshauptstadt Graz und der übrigen Gemeinden der Steiermark an den gemeinschaftlichen Bundesabgaben festgesetzt.“
* **Tirol, § 1 (`LTI40023058`):** „Das Land Tirol hat von den Gemeinden jährlich eine Landesumlage in der Höhe von 7,46 v. H. der ungekürzten rechnungsmäßigen Ertragsanteile der Gemeinden an den gemeinschaftlichen Bundesabgaben mit Ausnahme der Spielbankabgabe, der Werbeabgabe und des Ausgleichs für die Abschaffung der Selbstträgerschaft einzuheben.“
* **Vorarlberg, § 2 Abs 1 und 3 (`LVB40028073`):** „Die Landesregierung muss das Ausmaß der Landesumlage alljährlich durch Verordnung mit einem Hundertsatz festsetzen.“ und „Der Hundertsatz darf das Höchstausmaß, das durch Bundesgesetz festgelegt ist, nicht überschreiten.“;
  Verordnung Landesumlage 2026 § 1 (`LVB40045446`): „Das Ausmaß der von den Gemeinden im Jahr 2026 einzuhebenden Landesumlage wird mit 7,66 % der ungekürzten rechnungsmäßigen Ertragsanteile der Gemeinden an den gemeinschaftlichen Bundesabgaben festgesetzt.“
* **Salzburg, § 36 Abs 1 und 3 ALHG 2018 (`LSB40020584`):** „Die Landesumlage beträgt 7,66 % der ungekürzten rechnungsmäßigen Ertragsanteile der Gemeinden an den gemeinschaftlichen Bundesabgaben.“ und „Die Finanzkraft des Vorjahres gemäß Abs 2 wird ermittelt durch Heranziehung der Grundsteuer für Steuergegenstände gemäß § 1 Abs 2 des Grundsteuergesetzes 1955 unter Zugrundelegung der Messbeträge des Vorjahres und eines Hebesatzes von 360 % sowie von 39 % der tatsächlichen Erträge der Kommunalsteuer des zweitvorangegangenen Jahres.“
* **Finanzkraft:** Kärnten § 2 Abs 2 (`LKT12000120`): „a) der Grundsteuer für Steuergegenstände gemäß § 1 Abs. 2 des Grundsteuergesetzes 1955, BGBl Nr 149, unter Zugrundelegung der Messbeträge des Vorjahres und eines Hebesatzes von 360 vH und b) von 39 vH der tatsächlichen Erträge der Kommunalsteuer und der Lohnsummensteuer des zweitvorangegangenen Jahres.“;
  Oberösterreich § 2 (`LOO40008433`): „1. der Grundsteuer für Steuergegenstände gemäß § 1 Abs. 2 des Grundsteuergesetzes 1955, BGBl. Nr. 149, unter Zugrundelegung der Messbeträge des Vorjahres und eines Hebesatzes von 360%; 2. von 39% der tatsächlichen Erträge der Kommunalsteuer des zweitvorangegangenen Jahres.“;
  Vorarlberg § 3 Abs 2 (`LVB40041267`): „a) Grundsteuer für Steuergegenstände gemäß § 1 Abs. 2 des Grundsteuergesetzes 1955 unter Zugrundelegung eines Hebesatzes von 500 %; b) 100 % des Aufkommens an Kommunalsteuer“.

## Rechtsprechung

* VfGH 1. 10. 2005, A31/04 (Oö. Landesumlagegesetz 2001 § 2): Rechtssatz: Kein Verstoß gegen das finanzausgleichsrechtliche Sachlichkeitsgebot (§ 4 F-VG 1948): Verteilungsmaßstab der Landesumlage ist die **Finanzkraft** des Vorjahres,
  ermittelt aus der Grundsteuer (Messbeträge, Hebesatz 360 vH) und 39 vH der Kommunalsteuer und Lohnsummensteuer des zweitvorangegangenen Jahres; ein solcher modifizierter Maßstab ist nicht zu beanstanden.
* Oö. Bezirksumlagegesetz, Stand der Suche (24. 12. 2026): beim VwGH ein Rechtssatz (2005/11/0175) ohne Bezug zur Umlage selbst, beim VfGH keiner.
* VfGH 23. 6. 1984, A6/83 (Vorarlberger Landesumlagegesetz § 2): Rechtssatz: keine Bedenken gegen die Finanzkraftregelung. **Rechtsprechung mit Zahlen** (durchgerechneter Umlagebetrag) liegt nicht vor; der **Fall** (`Faelle.Landesabgaben2`) enthält keine Umlage und ist erfunden.

## Befunde

* **Die Obergrenze steht in § 7 FAG 2024, nicht in § 6 Abs 2.** Der Arbeitsauftrag nannte „§ 6 Abs 2“; § 6 FAG 2024 regelt den Ersatz der Besoldungskosten der Landeslehrer. Die Landesumlage deckelt **§ 7 FAG 2024: 7,66 %** der ungekürzten rechnungsmäßigen Ertragsanteile.
* **Alle gelesenen Sätze liegen 2026 und 2027 im Rahmen.** Burgenland 7,6 %, Kärnten 4,9 % (2026) und 5,6 % (2027) nach den Abschlägen, Tirol 7,46 %, Oberösterreich 6,93 % plus 3 Mio. Euro; Salzburg, Steiermark und Vorarlberg (2026) schöpfen den Höchstsatz mit 7,66 % voll aus (`satz_im_fag_rahmen`, `stmk_hoechstsatz`).
* **Kärnten: der Satz des Gesetzes (7,0 vH) gilt nur ab 2029.** In den Jahren 2025 bis 2028 wird er stufenweise vermindert (4,2, 4,9, 5,6 und 6,3 vH); die Verminderung läuft mit Ablauf des 31. 12. 2028 aus (`ktn_abschlaege`).
* **Oberösterreich: der feste Zusatzbetrag von 3 Mio. Euro kann den Rahmen sprengen.** Der Satz 6,93 % liegt unter dem Höchstsatz, die Summe mit den 3 Mio. Euro aber nur bei Ertragsanteilen von mindestens rund 410,96 Mio. Euro (Lesart: Der Höchstsatz gilt für die Landesumlage insgesamt, auch für den Festbetrag; der Wortlaut des § 7 FAG 2024 spricht von „der Landesumlage“).
  Das ist bei oberösterreichischen Gemeinden mit Milliarden an Ertragsanteilen so (`ooe_rahmen_haengt_von_ertragsanteilen`).
* **Oö. Bezirksumlage: über 25 v. H. kommt es auf den Bedarf an.** Ohne Verordnung der Landesregierung ist ein höherer Hebesatz nicht gedeckt, auch wenn der Bedarf unstreitig nicht anders zu decken wäre (`hebesatz_ohne_verordnung_nein`); mit Verordnung nur, wenn die beiden Bedarfsfragen bejaht sind (`hebesatz_ja_gdw`).
* **Vorarlberg: Satz jährlich durch Verordnung.** Das Gesetz legt den Hundertsatz nicht fest; er ergibt sich aus dem Verhältnis zwischen den erwarteten Ertragsanteilen und dem Voranschlagsansatz „Ertrag der Landesumlage“, begrenzt durch das Bundesgesetz (§ 2 Abs 2 und 3). Für 2026 sind es 7,66 %; für 2027 wurde keine Verordnung gefunden (`vbg_2027_nicht_gelesen`).
* **Steiermark: Satz im Ausmaß des Höchstsatzes.** Das Gesetz nennt keinen Prozentsatz, es verpflichtet die Landesregierung, den jeweiligen Höchstsatz des Finanzausgleichs durch Verordnung festzusetzen; die Verordnung nennt 7,66 % seit 1. 1. 2017.
* **Nicht gefunden (nicht „gibt es nicht“):** Landesumlage oder Gemeindeumlage in Niederösterreich (die Suche nach „Landesumlage“ und „Gemeindeumlage“ im Landesrecht ergab nur Haftungsobergrenzen und Landeshaushaltsgesetze), Landesumlage in Wien (Wien ist zugleich Gemeinde; die Volltextsuche nach „Landesumlage“ ergab nur die Art.-15a-Vereinbarungen). **Salzburg:** die Landesumlage steht nicht in einem eigenen Gesetz, sondern in § 36 ALHG 2018 (Unterabschnitt „Landesumlage“); sie wurde über die Volltextsuche nach „Landesumlage“ gefunden, die Titelsuche nach „Landesumlagegesetz“ ergibt nichts. Der Auftrag nannte eine niederösterreichische Gemeindeumlage; sie wurde nicht gefunden.
* **Finanzkraft: drei Schlüssel.** Kärnten, Oberösterreich, Salzburg (§ 36 Abs 2 und 3 ALHG 2018: 360 vH und 39 vH der Kommunalsteuer), Steiermark und Tirol nehmen die Grundsteuer zu 360 vH und 39 vH der Kommunalsteuer (Kärnten, Steiermark und Tirol dazu der Lohnsummensteuer); Vorarlberg nimmt die Grundsteuer zu 500 vH und 100 vH der Kommunalsteuer (`finanzkraft_schluessel`);
  Burgenland verweist auf § 27 Abs 2 Z 2 FAG 2024 (nicht modelliert).

**Annahmen:** (0) Oö. Bezirksumlage: Die Umlage je Gemeinde ist der Hebesatz mal der Berechnungsgrundlage der Gemeinde (Lesart von § 3 Abs 1). (1) Sätze in Hundertstel Prozent (7,6 % = 760), Beträge in Cent, der Betrag ist Ertragsanteile mal Satz, auf ganze Cent **abgerundet** (der Wortlaut regelt die Rundung nicht; Lesart). (2) Die Kärntner Verminderung wirkt auf den Satz: 7,0 vH × (100 − 30) / 100 = 4,9 vH (Lesart von ‚die darin vorgesehene Höhe der Umlage … um 30 vH vermindert‘; die Höhe der Umlage ist hier der Satz). (3) Oberösterreich: „bis zum Jahr 2043“ schließt das Jahr 2043 ein (Lesart).
(4) Die Finanzkraft ist die dem Schlüssel entsprechende Summe; negative Beträge (Burgenland, Kärnten, Vorarlberg: „rechnungsmäßig unter Null sinkende Finanzkraft ist gleich Null zu setzen“) kommen im Modell nicht vor, da die Eingaben natürliche Zahlen sind. (5) Die Aufteilung auf Gemeinden rundet je Gemeinde ab; die Summe der Anteile kann daher unter dem Gesamtbetrag liegen.

## Nicht modelliert

* **FAG 2024 ab 2029.** § 33 Abs 1 Z 1 FAG 2024 (`NOR40258562`): „Es treten außer Kraft: 1. dieses Bundesgesetz mit Ausnahme des Abs. 2 dieses Paragrafen und des § 32 Abs. 2 mit Ablauf des 31. Dezember 2028;“. `imFagRahmen` und `satzImRahmen` geben deshalb außerhalb von 2024 bis 2028 `none`. Ob 7,66 % nach 2028 gilt, hängt am Nachfolgegesetz oder an der vorläufigen Weitergeltung nach § 33 Abs 2 FAG 2024; ebenso nicht modelliert sind die Finanzausgleichsgesetze vor 2024.
* Die Sätze der Länder vor dem Inkrafttreten der gelesenen Fassung: Oberösterreich vor 2017 (LGBl. Nr. 86/2016), Steiermark vor 2017 (LGBl. Nr. 92/2017), Salzburg vor 2018, Tirol vor 2008, Burgenland vor 2024, Kärnten vor 2025 (`geltenderWertNichtGelesen`); die Vorarlberger Verordnungen 2024 und 2025.
* Die Vorschreibung und die vier Teilbeträge der Bezirksumlage (§ 2 Oö. Bezirksumlagegesetz 1960) und die Abgabenerhebung durch das Land (§ 4). Einbehaltung in monatlichen Teilbeträgen und endgültige Abrechnung, Berechnung der Ertragsanteile (§ 13 FAG 2024), die Finanzkraft nach § 27 Abs 2 Z 2 FAG 2024 (Burgenland), die Ausnahmen der Tiroler Bemessungsgrundlage (Spielbankabgabe, Werbeabgabe, Selbstträgerschaft) als Beträge.
* Oö. Bezirksumlage: die Berechnungsgrundlage für die Verwaltungsjahre bis 2021 (ältere Fassung), § 1 Abs 2 (eigener Wirkungsbereich), § 3 Abs 5, die Erhebung der Statistik Österreich selbst (die Beträge sind Eingaben), die Bedachtnahme auf den Bedarf und das Haushaltsgleichgewicht bei der Festsetzung (§ 3 Abs 2 Satz 2), die Geltung einer rechtswidrigen Verordnung bis zu ihrer Aufhebung. Bezirksumlagen anderer Länder.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Landesumlagen der Gemeinden (Burgenland 7,6 %, Kärnten mit auslaufender Verminderung, Oberösterreich 6,93 % plus 3 Mio. Euro bis 2043, Salzburg 7,66 % (§ 36 ALHG 2018), Steiermark 7,66 %, Tirol 7,46 %, Vorarlberg 7,66 % für 2026) im Rahmen des Höchstsatzes nach § 7 FAG 2024, Bezirksumlage Oberösterreich (Hebesatz höchstens 25 v. H.), Finanzkraft-Schlüssel und Aufteilung; Niederösterreich und Wien: nicht gefunden (nicht „gibt es nicht“), Vorarlberg 2027 nicht gelesen; VfGH A31/04, A6/83 | `satz_laender_2026`, `rahmen_nur_fag_jahre`, `hebesatz_ja_gdw`, `hebesatz_ohne_verordnung_nein`, `grundlage_beispiel`, `umlage_nicht_gefunden`, `ktn_abschlaege`, `vbg_2027_nicht_gelesen`, `stmk_hoechstsatz`, `satz_im_fag_rahmen`, `ooe_rahmen_haengt_von_ertragsanteilen`, `umlage_beispiele`, `ooe_festbetrag_bis_2043`, `bezirks_hebesatz`, `finanzkraft_schluessel`, `anteil_beispiel`

namespace AustrianLawLean.LandesAbg.Umlagen

open Wohnsitzabgaben (Land)

/-- Höchstsatz der Landesumlage nach § 7 FAG 2024 in Hundertstel Prozent (7,66 %). -/
def fagHoechstsatz : Nat := 766

/-- Das FAG 2024 (§ 7, § 33 Abs 1 Z 1) gilt für die Jahre 2024 bis 2028. -/
def fagGilt (jahr : Nat) : Bool := decide (2024 ≤ jahr ∧ jahr ≤ 2028)

/-- Der Satz der Landesumlage in Hundertstel Prozent. -/
inductive Satz where
  | hundertstelProzent (n : Nat)
  /-- Der Satz steht nicht im gelesenen Landesrecht (Vorarlberg: Verordnung für das Jahr nicht gelesen). -/
  | geltenderWertNichtGelesen
  /-- Kein Landesgesetz gefunden: **nicht gefunden, nicht „gibt es nicht“**. -/
  | nichtGefunden
  deriving DecidableEq, Repr

/-- Kärnten: Satz nach Verminderung gemäß § 1 Abs 3: 7,0 vH mal (100 − Verminderung) / 100, in Hundertstel Prozent (Annahme 2). -/
def ktnSatz (verminderungVh : Nat) : Nat := 700 * (100 - verminderungVh) / 100

/-- Der Satz der Landesumlage nach Land und Jahr (ohne Festbetrag), in Hundertstel Prozent der ungekürzten Ertragsanteile. -/
def landesumlageSatz (l : Land) (jahr : Nat) : Satz :=
  match l with
  | .burgenland =>
      if 2024 ≤ jahr ∧ jahr ≤ 2028 then .hundertstelProzent 760 else .geltenderWertNichtGelesen
  | .kaernten =>
      if jahr = 2025 then .hundertstelProzent (ktnSatz 40)
      else if jahr = 2026 then .hundertstelProzent (ktnSatz 30)
      else if jahr = 2027 then .hundertstelProzent (ktnSatz 20)
      else if jahr = 2028 then .hundertstelProzent (ktnSatz 10)
      else if 2029 ≤ jahr then .hundertstelProzent 700
      else .geltenderWertNichtGelesen
  | .oberoesterreich => if 2017 ≤ jahr then .hundertstelProzent 693 else .geltenderWertNichtGelesen
  | .salzburg => if 2018 ≤ jahr then .hundertstelProzent 766 else .geltenderWertNichtGelesen
  | .steiermark => if 2017 ≤ jahr then .hundertstelProzent 766 else .geltenderWertNichtGelesen
  | .tirol => if 2008 ≤ jahr then .hundertstelProzent 746 else .geltenderWertNichtGelesen
  | .vorarlberg => if jahr = 2026 then .hundertstelProzent 766 else .geltenderWertNichtGelesen
  | _ => .nichtGefunden

/-- Oberösterreich: fester Jahresbetrag der Landesumlage in Cent (3 Mio. Euro) bis zum Jahr 2043 (Annahme 3). -/
def ooeFestbetrag (jahr : Nat) : Nat := if jahr ≤ 2043 then 300000000 else 0

/-- Die Landesumlage insgesamt in Cent aus den ungekürzten Ertragsanteilen (Cent), wo der Satz gelesen ist. -/
def landesumlage (l : Land) (jahr ertragsanteile : Nat) : Option Nat :=
  match landesumlageSatz l jahr with
  | .hundertstelProzent n =>
      let festbetrag := match l with
        | .oberoesterreich => ooeFestbetrag jahr
        | _ => 0
      some (ertragsanteile * n / 10000 + festbetrag)
  | _ => none

/-- Die Landesumlage liegt im Rahmen des § 7 FAG 2024 (Kreuzmultiplikation, ohne Rundung): Betrag mal 10.000 höchstens Ertragsanteile mal 766.
`none`, wo der Satz nicht gelesen ist oder das FAG 2024 nicht gilt (**nicht** „im Rahmen“). -/
def imFagRahmen (l : Land) (jahr ertragsanteile : Nat) : Option Bool :=
  if fagGilt jahr then
    (landesumlage l jahr ertragsanteile).map fun b => decide (b * 10000 ≤ ertragsanteile * fagHoechstsatz)
  else none

/-- Ist der Satz (ohne Festbetrag) höchstens der Höchstsatz des § 7 FAG 2024? `none`, wo der Satz nicht gelesen ist oder nicht gefunden wurde oder
das FAG 2024 nicht gilt (**nicht** „im Rahmen“). -/
def satzImRahmen (l : Land) (jahr : Nat) : Option Bool :=
  if fagGilt jahr then
    match landesumlageSatz l jahr with
    | .hundertstelProzent n => some (decide (n ≤ fagHoechstsatz))
    | _ => none
  else none

/-! ### Oberösterreich: Bezirksumlage (Oö. Bezirksumlagegesetz 1960) -/

open Grundlagen.Wertung

/-- Ist der Hebesatz (in Hundertstel Prozent der Berechnungsgrundlage) vom Gesetz gedeckt? § 3 Abs 2 Satz 1: bis 25 v. H. (2500) liegt er im Höchstmaß
(die Bedachtnahme nach Satz 2 ist nicht geprüft). Darüber nur durch Verordnung der Landesregierung (§ 3 Abs 4), und diese nur, wenn der unbedingt
notwendige Bedarf durch die Umlage nach Abs 2 nicht mehr gedeckt werden kann (`bedarfNichtGedeckt`) und der Hebesatz diesem Bedarf entspricht
(`entsprichtBedarf`). Beides sind Wertungen. `verordnungssatz`: der von der Verordnung festgesetzte Hebesatz (Hundertstel Prozent), `none` ohne
Verordnung. Ohne Verordnung und über ihrem Satz steht das Nein fest. Lesart: Ein Hebesatz über 25 v. H., aber unter dem verordneten, ist mitgedeckt
(§ 3 Abs 4 sagt „festzusetzen“; das Modell liest den verordneten Satz als Obergrenze). -/
def hebesatzImRahmen (hebesatz : Nat) (verordnungssatz : Option Nat) (bedarfNichtGedeckt entsprichtBedarf : Wertung) : Wertung :=
  if hebesatz ≤ 2500 then .ja
  else match verordnungssatz with
    | some satz => if hebesatz ≤ satz then bedarfNichtGedeckt.und entsprichtBedarf else .nein
    | none => .nein

/-- § 3 Abs 3: Der Bezirksgemeindeverband kann den Hebesatz im Kalenderjahr nur einmal ändern. `verbandsAenderungen`: Änderungen des Hebesatzes durch den
Bezirksgemeindeverband in diesem Kalenderjahr; eine Festsetzung durch Verordnung der Landesregierung (Abs 4) zählt nicht mit. Notwendige Bedingung einer
weiteren Änderung durch den Verband. -/
def aenderungsgrenzeEingehalten (verbandsAenderungen : Nat) : Bool := decide (verbandsAenderungen = 0)

/-- § 3 Abs 1 Z 1 bis 4: die Beträge (Cent) eines Jahres in den bezirksangehörigen Gemeinden. -/
structure Aufkommen where
  /-- Z 1: Messbetrag der Grundsteuer für Steuergegenstände gemäß § 1 Abs 2 GrStG 1955. -/
  grundsteuerMessbetrag : Nat
  /-- Z 2. -/
  kommunalsteuer : Nat
  /-- Z 3. -/
  getraenkesteuer : Nat
  /-- Z 4: ungekürzte Ertragsanteile gemäß Zwischenabrechnung. -/
  ertragsanteile : Nat
  /-- Z 4: für Bedarfszuweisungen zweckgebundene Landesmittel. -/
  bedarfszuweisungsMittel : Nat
  /-- Z 4: Zweckzuschuss für Eisenbahnkreuzungen. -/
  zweckzuschussEisenbahnkreuzungen : Nat
  /-- Z 4: Landesumlage gemäß Zwischenabrechnung. -/
  landesumlage : Nat

/-- § 3 Abs 1 Z 4: Ertragsanteile abzüglich der zweckgebundenen Mittel, des Zweckzuschusses und der Landesumlage; `none`, wenn die Abzüge höher sind
(dazu sagt das Gesetz nichts). -/
def nettoertragsanteile (a : Aufkommen) : Option Nat :=
  if a.bedarfszuweisungsMittel + a.zweckzuschussEisenbahnkreuzungen + a.landesumlage ≤ a.ertragsanteile then
    some (a.ertragsanteile - (a.bedarfszuweisungsMittel + a.zweckzuschussEisenbahnkreuzungen + a.landesumlage))
  else none

/-- § 3 Abs 1: Die Berechnungsgrundlage eines Verwaltungsjahres aus dem Aufkommen des **zweitvorhergegangenen** Jahres: Grundsteuer-Messbetrag bei
500 v. H., Kommunalsteuer, Getränkesteuer und Nettoertragsanteile. `none` vor 2022 (ältere Fassung; Art II Abs 2 LGBl. Nr. 71/2021). `aufkommen j`: die Beträge des Jahres `j`. -/
def berechnungsgrundlage (verwaltungsjahr : Nat) (aufkommen : Nat → Aufkommen) : Option Nat :=
  if verwaltungsjahr < 2022 then none
  else
    let a := aufkommen (verwaltungsjahr - 2)
    (nettoertragsanteile a).map fun n => a.grundsteuerMessbetrag * 500 / 100 + a.kommunalsteuer + a.getraenkesteuer + n

/-- Die Bezirksumlage in Cent aus der Berechnungsgrundlage (Cent) und dem Hebesatz in Hundertstel Prozent, abgerundet (Rundung nicht geregelt). -/
def bezirksumlage (grundlage hebesatz : Nat) : Nat := grundlage * hebesatz / 10000

/-- § 1 Abs 1: Die Städte mit eigenem Statut sind von der Bezirksumlage ausgenommen. -/
def bezirksumlageGemeinde (statutarstadt : Bool) (grundlage hebesatz : Nat) : Nat :=
  if statutarstadt then 0 else bezirksumlage grundlage hebesatz

/-- Der Schlüssel der Finanzkraft: Hebesatz für die Grundsteuer-Messbeträge (vH) und Anteil der Kommunalsteuer (vH). -/
def finanzkraftSchluessel (l : Land) : Option (Nat × Nat) :=
  match l with
  | .kaernten | .oberoesterreich | .salzburg | .steiermark | .tirol => some (360, 39)
  | .vorarlberg => some (500, 100)
  | _ => none

/-- Die Finanzkraft einer Gemeinde in Cent aus dem Grundsteuer-Messbetrag und dem Kommunalsteuer-Ertrag (je in Cent), wo der Schlüssel gelesen ist. -/
def finanzkraft (l : Land) (messbetrag kommunalsteuer : Nat) : Option Nat :=
  match finanzkraftSchluessel l with
  | some (h, a) => some (messbetrag * h / 100 + kommunalsteuer * a / 100)
  | none => none

/-- Der Anteil einer Gemeinde an der Landesumlage nach der Finanzkraft (Cent, abgerundet); bei Summe 0 kein Anteil. -/
def anteil (gesamt fk summe : Nat) : Nat := if summe = 0 then 0 else gesamt * fk / summe

/-! ## Sätze und Rahmen -/

/-- Die gelesenen Sätze 2026: Burgenland 7,6 %, Kärnten 4,9 %, Oberösterreich 6,93 %, Salzburg 7,66 %, Steiermark 7,66 %, Tirol 7,46 %, Vorarlberg 7,66 %. -/
theorem satz_laender_2026 :
    landesumlageSatz .burgenland 2026 = .hundertstelProzent 760 ∧
    landesumlageSatz .kaernten 2026 = .hundertstelProzent 490 ∧
    landesumlageSatz .oberoesterreich 2026 = .hundertstelProzent 693 ∧
    landesumlageSatz .salzburg 2026 = .hundertstelProzent 766 ∧
    landesumlageSatz .steiermark 2026 = .hundertstelProzent 766 ∧
    landesumlageSatz .tirol 2026 = .hundertstelProzent 746 ∧
    landesumlageSatz .vorarlberg 2026 = .hundertstelProzent 766 := by decide

/-- Nicht gefunden (nicht „gibt es nicht“): Niederösterreich und Wien. -/
theorem umlage_nicht_gefunden :
    (∀ j, landesumlageSatz .niederoesterreich j = .nichtGefunden) ∧
    (∀ j, landesumlageSatz .wien j = .nichtGefunden) :=
  ⟨fun _ => rfl, fun _ => rfl⟩

/-- Kärnten: die Verminderung läuft aus: 4,2 vH (2025), 4,9 (2026), 5,6 (2027), 6,3 (2028), danach 7,0 vH. -/
theorem ktn_abschlaege :
    landesumlageSatz .kaernten 2025 = .hundertstelProzent 420 ∧
    landesumlageSatz .kaernten 2026 = .hundertstelProzent 490 ∧
    landesumlageSatz .kaernten 2027 = .hundertstelProzent 560 ∧
    landesumlageSatz .kaernten 2028 = .hundertstelProzent 630 ∧
    landesumlageSatz .kaernten 2029 = .hundertstelProzent 700 := by decide

/-- Vorarlberg: für 2027 ist die Verordnung nicht gelesen. Burgenland: vor 2024 steht der Satz nicht im gelesenen Gesetz. -/
theorem vbg_2027_nicht_gelesen :
    landesumlageSatz .vorarlberg 2027 = .geltenderWertNichtGelesen ∧
    landesumlageSatz .burgenland 2023 = .geltenderWertNichtGelesen := by decide

/-- Salzburg, Steiermark und Vorarlberg (2026) schöpfen den Höchstsatz des FAG 2024 § 7 voll aus. -/
theorem stmk_hoechstsatz :
    landesumlageSatz .salzburg 2027 = .hundertstelProzent fagHoechstsatz ∧
    landesumlageSatz .steiermark 2027 = .hundertstelProzent fagHoechstsatz ∧
    landesumlageSatz .vorarlberg 2026 = .hundertstelProzent fagHoechstsatz := by decide

/-- Ausgewiesen (Prüfung durch Berechnung): Kein gelesener Satz liegt 2026 oder 2027 über dem Höchstsatz des § 7 FAG 2024; wo kein Satz gelesen ist
(Niederösterreich, Wien, Vorarlberg 2027), ist die Antwort `none`, nicht „im Rahmen“. -/
theorem satz_im_fag_rahmen :
    (∀ l, satzImRahmen l 2026 ≠ some false) ∧ (∀ l, satzImRahmen l 2027 ≠ some false) ∧
    satzImRahmen .tirol 2026 = some true ∧ satzImRahmen .salzburg 2027 = some true ∧
    satzImRahmen .wien 2026 = none ∧ satzImRahmen .vorarlberg 2027 = none := by
  refine ⟨fun l => ?_, fun l => ?_, by decide, by decide, by decide, by decide⟩ <;> cases l <;> decide

/-- Oberösterreich: der Festbetrag von 3 Mio. Euro hält den Rahmen nur bei genügend Ertragsanteilen ein: bei 2 Mrd. Euro ja, bei 400 Mio. Euro nein (Lesart). -/
theorem ooe_rahmen_haengt_von_ertragsanteilen :
    imFagRahmen .oberoesterreich 2026 200000000000 = some true ∧
    imFagRahmen .oberoesterreich 2026 40000000000 = some false := by decide

/-- Ausgewiesen (Beispiel mit erfundener Zahl, kein Beweis für jeden Betrag): Burgenland, Kärnten, Steiermark und Tirol (ohne Festbetrag): bei Ertragsanteilen von 1.234.567,89 Euro liegt die Umlage im Rahmen; für alle Beträge folgt das aus Satz höchstens 7,66 % (`satz_im_fag_rahmen`). -/
theorem ohne_festbetrag_im_rahmen :
    imFagRahmen .burgenland 2026 123456789 = some true ∧ imFagRahmen .kaernten 2026 123456789 = some true ∧
    imFagRahmen .tirol 2026 123456789 = some true ∧ imFagRahmen .steiermark 2026 123456789 = some true := by decide

/-- Der Kärntner Satz 2027 (7,0 vH vermindert um 20 vH: 5,6 vH) liegt deutlich unter dem Höchstsatz des § 7 FAG 2024 (Satz, nicht Obergrenze). -/
theorem ktn_2027_unter_hoechstsatz : ktnSatz 20 < fagHoechstsatz := by decide

/-- Die Grenzjahre: Außerhalb von 2024 bis 2028 gibt es keine Antwort auf die Frage nach dem Rahmen; die Sätze der Länder beginnen mit dem
Inkrafttreten der gelesenen Fassung. -/
theorem rahmen_nur_fag_jahre :
    satzImRahmen .tirol 2023 = none ∧ satzImRahmen .tirol 2024 = some true ∧ satzImRahmen .tirol 2028 = some true ∧
    satzImRahmen .tirol 2029 = none ∧
    landesumlageSatz .oberoesterreich 2016 = .geltenderWertNichtGelesen ∧ landesumlageSatz .steiermark 2016 = .geltenderWertNichtGelesen ∧
    landesumlageSatz .salzburg 2017 = .geltenderWertNichtGelesen ∧ landesumlageSatz .tirol 2007 = .geltenderWertNichtGelesen ∧
    landesumlageSatz .oberoesterreich 2017 = .hundertstelProzent 693 ∧ landesumlageSatz .steiermark 2017 = .hundertstelProzent 766 ∧
    landesumlageSatz .salzburg 2018 = .hundertstelProzent 766 ∧ landesumlageSatz .tirol 2008 = .hundertstelProzent 746 := by decide

/-! ## Beträge -/

/-- Ausgewiesen (Beispiel mit erfundenen Zahlen): ungekürzte Ertragsanteile der Gemeinden 10 Mio. Euro: Burgenland 760.000 Euro, Kärnten 2026 490.000 Euro, Tirol 746.000 Euro. -/
theorem umlage_beispiele :
    landesumlage .burgenland 2026 1000000000 = some 76000000 ∧
    landesumlage .kaernten 2026 1000000000 = some 49000000 ∧
    landesumlage .tirol 2026 1000000000 = some 74600000 := by decide

/-- Ausgewiesen (Beispiel mit erfundenen Zahlen): Oberösterreich, Ertragsanteile 2 Mrd. Euro: 6,93 % sind 138,6 Mio. Euro, dazu 3 Mio. Euro: 141,6 Mio. Euro. -/
theorem ooe_beispiel :
    landesumlage .oberoesterreich 2026 200000000000 = some 14160000000 := by decide

/-- Oberösterreich: der Festbetrag entfällt nach 2043. -/
theorem ooe_festbetrag_bis_2043 : ooeFestbetrag 2043 = 300000000 ∧ ooeFestbetrag 2044 = 0 := by decide

/-! ## Bezirksumlage -/

/-- Oberösterreich Bezirksumlage: 25 v. H. liegen im Höchstmaß, 25,01 v. H. ohne Verordnung nicht; mit Verordnung hängt es an ihrem Satz und an den
beiden Wertungen zum Bedarf. -/
theorem bezirks_hebesatz :
    hebesatzImRahmen 2500 none .offen .offen = .ja ∧ hebesatzImRahmen 2501 none .ja .ja = .nein ∧
    hebesatzImRahmen 2564 (some 2564) .ja .ja = .ja ∧ hebesatzImRahmen 2565 (some 2564) .ja .ja = .nein ∧
    hebesatzImRahmen 2564 (some 2564) .offen .ja = .offen ∧ hebesatzImRahmen 2564 (some 2564) .nein .offen = .nein := by decide

/-- Genau dann steht „gedeckt“ fest, wenn der Hebesatz höchstens 25 v. H. beträgt oder eine Verordnung mit mindestens diesem Satz da ist und beide
Wertungen „ja“ sind. -/
theorem hebesatz_ja_gdw (h : Nat) (v : Option Nat) (b e : Grundlagen.Wertung.Wertung) :
    hebesatzImRahmen h v b e = .ja ↔ h ≤ 2500 ∨ ((∃ s, v = some s ∧ h ≤ s) ∧ b = .ja ∧ e = .ja) := by
  unfold hebesatzImRahmen
  by_cases h1 : h ≤ 2500
  · simp [h1]
  · cases v with
    | none => simp [h1]
    | some s =>
      by_cases h2 : h ≤ s
      · cases b <;> cases e <;> simp [h1, h2, Grundlagen.Wertung.Wertung.und]
      · simp [h1, h2]

/-- Ohne Verordnung steht das Nein über 25 v. H. fest, was immer über den Bedarf gesagt wird. -/
theorem hebesatz_ohne_verordnung_nein (h : Nat) (hh : 2500 < h) (b e : Grundlagen.Wertung.Wertung) :
    hebesatzImRahmen h none b e = .nein := by
  unfold hebesatzImRahmen
  have : ¬ h ≤ 2500 := by omega
  simp [this]

/-- Wird eine offene Wertung entschieden, bleibt jedes feststehende Ergebnis. -/
theorem hebesatz_monoton (h : Nat) (v : Option Nat) (b b' e e' : Grundlagen.Wertung.Wertung)
    (hb : Grundlagen.Wertung.Wertung.Verfeinert b b') (he : Grundlagen.Wertung.Wertung.Verfeinert e e') :
    Grundlagen.Wertung.Wertung.Verfeinert (hebesatzImRahmen h v b e) (hebesatzImRahmen h v b' e') := by
  unfold hebesatzImRahmen Grundlagen.Wertung.Wertung.Verfeinert at *
  by_cases h1 : h ≤ 2500
  · simp [h1]
  · cases v with
    | none => simp [h1]
    | some s =>
      by_cases h2 : h ≤ s
      · cases b <;> cases b' <;> cases e <;> cases e' <;> simp_all [Grundlagen.Wertung.Wertung.und]
      · simp [h1, h2]

/-- § 3 Abs 3: Nach einer Änderung im Kalenderjahr ist keine weitere möglich (Definitionssatz, ausgewiesen). -/
theorem aenderungsgrenze (n : Nat) : aenderungsgrenzeEingehalten n = true ↔ n = 0 := by
  simp [aenderungsgrenzeEingehalten]

/-- § 3 Abs 1: Es zählt nur das zweitvorhergegangene Jahr: Stimmen zwei Verläufe dort überein, ist die Berechnungsgrundlage dieselbe. -/
theorem grundlage_nur_zweitvorjahr (vj : Nat) (a a' : Nat → Aufkommen) (h : a (vj - 2) = a' (vj - 2)) :
    berechnungsgrundlage vj a = berechnungsgrundlage vj a' := by
  unfold berechnungsgrundlage
  rw [h]

/-- Beispiel (erfundene Zahlen): Messbetrag 100.000 Euro, Kommunalsteuer 2 Mio. Euro, Ertragsanteile 10 Mio. Euro, davon ab 1 Mio. Euro
zweckgebundene Mittel und 700.000 Euro Landesumlage: 500.000 + 2 Mio. + 8,3 Mio. = 10,8 Mio. Euro; bei einer Statutarstadt fällt nichts an. Für 2021
gibt das Modell keine Grundlage an. -/
theorem grundlage_beispiel :
    berechnungsgrundlage 2026 (fun _ => ⟨10000000, 200000000, 0, 1000000000, 100000000, 0, 70000000⟩) = some 1080000000 ∧
    berechnungsgrundlage 2021 (fun _ => ⟨10000000, 200000000, 0, 1000000000, 100000000, 0, 70000000⟩) = none ∧
    (berechnungsgrundlage 2022 (fun _ => ⟨10000000, 200000000, 0, 1000000000, 100000000, 0, 70000000⟩)).isSome = true ∧
    berechnungsgrundlage 2026 (fun _ => ⟨0, 0, 0, 100, 101, 0, 0⟩) = none ∧
    bezirksumlageGemeinde false 1080000000 2500 = 270000000 ∧ bezirksumlageGemeinde true 1080000000 2500 = 0 := by decide

/-- Ausgewiesen (Beispiel mit erfundenen Zahlen): Berechnungsgrundlage 40 Mio. Euro, Hebesatz 20 v. H.: 8 Mio. Euro; 25,64 v. H.: 10.256.000 Euro. -/
theorem bezirksumlage_beispiel : bezirksumlage 4000000000 2000 = 800000000 ∧ bezirksumlage 4000000000 2564 = 1025600000 := by decide

/-! ## Finanzkraft und Aufteilung -/

/-- Der Schlüssel der Finanzkraft: 360 und 39 vH (Kärnten, Oberösterreich, Salzburg, Steiermark, Tirol), 500 und 100 vH (Vorarlberg); sonst nicht gelesen. -/
theorem finanzkraft_schluessel :
    finanzkraftSchluessel .kaernten = some (360, 39) ∧ finanzkraftSchluessel .tirol = some (360, 39) ∧
    finanzkraftSchluessel .vorarlberg = some (500, 100) ∧ finanzkraftSchluessel .burgenland = none := by decide

/-- Ausgewiesen (Beispiel mit erfundenen Zahlen): Messbetrag 1.000 Euro mal 360 vH sind 3.600 Euro, dazu 39 vH von 20.000 Euro Kommunalsteuer (7.800 Euro): Finanzkraft 11.400 Euro (Tirol). -/
theorem finanzkraft_beispiel :
    finanzkraft .tirol 100000 2000000 = some 1140000 ∧ finanzkraft .vorarlberg 100000 2000000 = some 2500000 := by decide

/-- Eine Gemeinde mit Finanzkraft null zahlt keinen Anteil. -/
theorem anteil_null_finanzkraft (g s : Nat) : anteil g 0 s = 0 := by
  unfold anteil
  split <;> simp

/-- Die Anteile zweier Gemeinden übersteigen zusammen nie den Gesamtbetrag (die Rundung erfolgt nach unten). -/
theorem anteil_summe_zwei (g a b : Nat) (h : 0 < a + b) :
    anteil g a (a + b) + anteil g b (a + b) ≤ g := by
  unfold anteil
  have hs : a + b ≠ 0 := by omega
  simp only [hs, ite_false]
  have h1 := Nat.div_mul_le_self (g * a) (a + b)
  have h2 := Nat.div_mul_le_self (g * b) (a + b)
  have h3 : (g * a / (a + b) + g * b / (a + b)) * (a + b) ≤ g * (a + b) := by
    rw [Nat.add_mul]
    calc g * a / (a + b) * (a + b) + g * b / (a + b) * (a + b) ≤ g * a + g * b := Nat.add_le_add h1 h2
      _ = g * (a + b) := by rw [Nat.mul_add]
  exact Nat.le_of_mul_le_mul_right h3 h

/-- Ausgewiesen (Beispiel mit erfundenen Zahlen): Umlage 100.000 Euro, Finanzkraft 3 und 7: 30.000 und 70.000 Euro. -/
theorem anteil_beispiel :
    anteil 10000000 3 10 = 3000000 ∧ anteil 10000000 7 10 = 7000000 := by decide

end AustrianLawLean.LandesAbg.Umlagen
