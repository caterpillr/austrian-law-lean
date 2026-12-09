import AustrianLawLean.LandesAbg.Wohnsitzabgaben

/-!
# Landesumlagen der Gemeinden und Bezirksumlage Oberösterreichs (Landesrecht, Rahmen und gelesene Sätze)

Fassung: RIS, Landesrecht in der geltenden Fassung am 7. Dezember 2026, CC BY 4.0 (Abruf mit
`ris.py gesetz ... --land ... --datum 2026-12-07`; Kundmachungen im Landesgesetzblatt über die Landesgesetzblatt-Suche des RIS,
Anwendung `LgblAuth`, ohne Dokumentnummer). Die Fassung ab 1. Jänner 2027 (Abruf mit `--datum 2027-01-01`) ist bei allen gelesenen
Gesetzen gleich (gleiche Dokumente, gleiche Inkrafttretensdaten); die Sätze für 2027 stehen teils schon im Gesetz (Burgenland bis 2028, Kärnten bis 2028,
Oberösterreich, Steiermark, Tirol), in Vorarlberg gilt die Verordnung für das jeweilige Jahr, für 2027 wurde keine gefunden.

Die **Landesumlage** ist eine Abgabe der Gemeinden an das Land, die vom Land von den Ertragsanteilen der Gemeinden an den gemeinschaftlichen Bundesabgaben
**einbehalten** wird (monatliche Vorschüsse, endgültige Abrechnung nach dem Rechnungsabschluss des Bundes). Die Höhe ist ein **Hundertsatz der ungekürzten rechnungsmäßigen Ertragsanteile**;
die Obergrenze setzt das **Finanzausgleichsgesetz 2024 § 7** (Höchstsatz 7,66 %). Die Aufteilung auf die einzelnen Gemeinden folgt der **Finanzkraft**.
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
* VfGH 23. 6. 1984, A6/83 (Vorarlberger Landesumlagegesetz § 2): Rechtssatz: keine Bedenken gegen die Finanzkraftregelung. **Rechtsprechung mit Zahlen** (durchgerechneter Umlagebetrag) liegt nicht vor; der **Fall** (`Faelle.Landesabgaben2`) enthält keine Umlage und ist erfunden.

## Befunde

* **Die Obergrenze steht in § 7 FAG 2024, nicht in § 6 Abs 2.** Der Arbeitsauftrag nannte „§ 6 Abs 2“; § 6 FAG 2024 regelt den Ersatz der Besoldungskosten der Landeslehrer. Die Landesumlage deckelt **§ 7 FAG 2024: 7,66 %** der ungekürzten rechnungsmäßigen Ertragsanteile.
* **Alle gelesenen Sätze liegen im Rahmen.** Burgenland 7,6 %, Kärnten 4,9 % (2026) und 5,6 % (2027) nach den Abschlägen, Tirol 7,46 %, Oberösterreich 6,93 % plus 3 Mio. Euro; Salzburg, Steiermark und Vorarlberg (2026) schöpfen den Höchstsatz mit 7,66 % voll aus (`satz_im_fag_rahmen`, `stmk_hoechstsatz`).
* **Kärnten: der Satz des Gesetzes (7,0 vH) gilt nur ab 2029.** In den Jahren 2025 bis 2028 wird er stufenweise vermindert (4,2, 4,9, 5,6 und 6,3 vH); die Verminderung läuft mit Ablauf des 31. 12. 2028 aus (`ktn_abschlaege`).
* **Oberösterreich: der feste Zusatzbetrag von 3 Mio. Euro kann den Rahmen sprengen.** Der Satz 6,93 % liegt unter dem Höchstsatz, die Summe mit den 3 Mio. Euro aber nur bei Ertragsanteilen von mindestens rund 410,96 Mio. Euro (Lesart: Der Höchstsatz gilt für die Landesumlage insgesamt, auch für den Festbetrag; der Wortlaut des § 7 FAG 2024 spricht von „der Landesumlage“).
  Das ist bei oberösterreichischen Gemeinden mit Milliarden an Ertragsanteilen so (`ooe_rahmen_haengt_von_ertragsanteilen`).
* **Vorarlberg: Satz jährlich durch Verordnung.** Das Gesetz legt den Hundertsatz nicht fest; er ergibt sich aus dem Verhältnis zwischen den erwarteten Ertragsanteilen und dem Voranschlagsansatz „Ertrag der Landesumlage“, begrenzt durch das Bundesgesetz (§ 2 Abs 2 und 3). Für 2026 sind es 7,66 %; für 2027 wurde keine Verordnung gefunden (`vbg_2027_nicht_gelesen`).
* **Steiermark: Satz im Ausmaß des Höchstsatzes.** Das Gesetz nennt keinen Prozentsatz, es verpflichtet die Landesregierung, den jeweiligen Höchstsatz des Finanzausgleichs durch Verordnung festzusetzen; die Verordnung nennt 7,66 % seit 1. 1. 2017.
* **Nicht gefunden (nicht „gibt es nicht“):** Landesumlage oder Gemeindeumlage in Niederösterreich (die Suche nach „Landesumlage“ und „Gemeindeumlage“ im Landesrecht ergab nur Haftungsobergrenzen und Landeshaushaltsgesetze), Landesumlage in Wien (Wien ist zugleich Gemeinde; die Volltextsuche nach „Landesumlage“ ergab nur die Art.-15a-Vereinbarungen). **Salzburg:** die Landesumlage steht nicht in einem eigenen Gesetz, sondern in § 36 ALHG 2018 (Unterabschnitt „Landesumlage“); sie wurde über die Volltextsuche nach „Landesumlage“ gefunden, die Titelsuche nach „Landesumlagegesetz“ ergibt nichts. Der Auftrag nannte eine niederösterreichische Gemeindeumlage; sie wurde nicht gefunden.
* **Finanzkraft: drei Schlüssel.** Kärnten, Oberösterreich, Salzburg (§ 36 Abs 2 und 3 ALHG 2018: 360 vH und 39 vH der Kommunalsteuer), Steiermark und Tirol nehmen die Grundsteuer zu 360 vH und 39 vH der Kommunalsteuer (Kärnten, Steiermark und Tirol dazu der Lohnsummensteuer); Vorarlberg nimmt die Grundsteuer zu 500 vH und 100 vH der Kommunalsteuer (`finanzkraft_schluessel`);
  Burgenland verweist auf § 27 Abs 2 Z 2 FAG 2024 (nicht modelliert).

**Annahmen:** (1) Sätze in Hundertstel Prozent (7,6 % = 760), Beträge in Cent, der Betrag ist Ertragsanteile mal Satz, auf ganze Cent **abgerundet** (der Wortlaut regelt die Rundung nicht; Lesart). (2) Die Kärntner Verminderung wirkt auf den Satz: 7,0 vH × (100 − 30) / 100 = 4,9 vH (Lesart von ‚die darin vorgesehene Höhe der Umlage … um 30 vH vermindert‘; die Höhe der Umlage ist hier der Satz). (3) Oberösterreich: „bis zum Jahr 2043“ schließt das Jahr 2043 ein (Lesart).
(4) Die Finanzkraft ist die dem Schlüssel entsprechende Summe; negative Beträge (Burgenland, Kärnten, Vorarlberg: „rechnungsmäßig unter Null sinkende Finanzkraft ist gleich Null zu setzen“) kommen im Modell nicht vor, da die Eingaben natürliche Zahlen sind. (5) Die Aufteilung auf Gemeinden rundet je Gemeinde ab; die Summe der Anteile kann daher unter dem Gesamtbetrag liegen.

## Nicht modelliert

* Die Befristung des FAG 2024 (§ 7, Höchstsatz der Landesumlage): § 33 Abs 1 Z 1 FAG 2024 (`NOR40258562`): „Es treten außer Kraft: 1. dieses Bundesgesetz mit Ausnahme des Abs. 2 dieses Paragrafen und des § 32 Abs. 2 mit Ablauf des 31. Dezember 2028;“. Das Modell hat dafür keinen Stichtag: `imFagRahmen` und `satzImRahmen` vergleichen auch Jahre ab 2029 mit 7,66 % (Kärnten hat für 2029 und später 7,0 vH, die Sätze von Oberösterreich, Salzburg, der Steiermark und Tirol haben keine Jahresgrenze). Ob 7,66 % nach 2028 noch gilt, hängt am Nachfolgegesetz oder an der vorläufigen Weitergeltung nach § 33 Abs 2 FAG 2024 (Lesart, keine Rechtsprechung).
* Einbehaltung in monatlichen Teilbeträgen und endgültige Abrechnung, Berechnung der Ertragsanteile (§ 13 FAG 2024), die Finanzkraft nach § 27 Abs 2 Z 2 FAG 2024 (Burgenland), die Ausnahmen der Tiroler Bemessungsgrundlage (Spielbankabgabe, Werbeabgabe, Selbstträgerschaft) als Beträge, Hebesatz-Festsetzung der Bezirksgemeindeverbände im Einzelnen, Bezirksumlage anderer Länder (Sozialhilfeverbände Niederösterreich, Steiermark und andere), die Berechnungsgrundlage der Oö. Bezirksumlage (§ 3 Abs 1) als Eingabe.
* Die Landesumlage vor 2024 (Burgenland), vor 2025 (Kärnten) und die Vorarlberger Verordnungen 2024 und 2025 (im RIS als „Landesumlage 2024“ und „Landesumlage 2025“ vorhanden).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.LandesAbg.Umlagen

open Wohnsitzabgaben (Land)

/-- Höchstsatz der Landesumlage nach § 7 FAG 2024 in Hundertstel Prozent (7,66 %). -/
def fagHoechstsatz : Nat := 766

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
  | .oberoesterreich => .hundertstelProzent 693
  | .salzburg => .hundertstelProzent 766
  | .steiermark => .hundertstelProzent 766
  | .tirol => .hundertstelProzent 746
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
`none`, wo der Satz nicht gelesen ist (**nicht** „im Rahmen“). -/
def imFagRahmen (l : Land) (jahr ertragsanteile : Nat) : Option Bool :=
  match landesumlage l jahr ertragsanteile with
  | some b => some (decide (b * 10000 ≤ ertragsanteile * fagHoechstsatz))
  | none => none

/-- Ist der Satz (ohne Festbetrag) höchstens der Höchstsatz? `none`, wo der Satz nicht gelesen ist oder nicht gefunden wurde (**nicht** „im Rahmen“). -/
def satzImRahmen (l : Land) (jahr : Nat) : Option Bool :=
  match landesumlageSatz l jahr with
  | .hundertstelProzent n => some (decide (n ≤ fagHoechstsatz))
  | _ => none

/-- Oberösterreich, Bezirksumlage: Ist der Hebesatz (v. H. der Berechnungsgrundlage) zulässig? Bis 25 v. H.; darüber nur durch Verordnung der Landesregierung bei
unbedingt notwendigem Bedarf (§ 3 Abs 4). `verordnung`: es besteht eine Verordnung der Landesregierung nach Abs 4. -/
def bezirksHebesatzZulaessig (hebesatzVh : Nat) (verordnung : Bool) : Bool :=
  decide (hebesatzVh ≤ 25) || verordnung

/-- Oberösterreich, Bezirksumlage in Cent aus der Berechnungsgrundlage (Cent) und dem Hebesatz in v. H., abgerundet. -/
def bezirksumlage (grundlage hebesatzVh : Nat) : Nat := grundlage * hebesatzVh / 100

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

/-- Oberösterreich Bezirksumlage: bis 25 v. H. frei, 26 v. H. nur mit Verordnung der Landesregierung. -/
theorem bezirks_hebesatz :
    bezirksHebesatzZulaessig 25 false = true ∧ bezirksHebesatzZulaessig 26 false = false ∧
    bezirksHebesatzZulaessig 26 true = true := by decide

/-- Ausgewiesen (Beispiel mit erfundenen Zahlen): Berechnungsgrundlage 40 Mio. Euro, Hebesatz 20 v. H.: 8 Mio. Euro. -/
theorem bezirksumlage_beispiel : bezirksumlage 4000000000 20 = 800000000 := by decide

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
