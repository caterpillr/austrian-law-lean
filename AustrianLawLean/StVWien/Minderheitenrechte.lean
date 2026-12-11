import AustrianLawLean.StVStGermain.Grundsaetze

/-!
# Staatsvertrag von Wien 1955, Art 7: Rechte der slowenischen und kroatischen Minderheiten (Z 1 bis 5)

**Karte „Grundrechte“:** Grundrecht: Minderheitenrechte der slowenischen und kroatischen Minderheiten in Kärnten, Burgenland und Steiermark (Art 7 Z 1 bis 5 StV Wien): gleiche Rechte, Elementarunterricht, Amtssprache, zweisprachige topographische Aufschriften, Teilnahme an Einrichtungen.
Schablone: kein Gleichheitsprüfschema, sondern **Ansprüche mit Voraussetzungen als Wertungen** (wie `StVStGermain.Volksschule`); der Rang kommt aus dem RIS-Hinweis zu den einzelnen Ziffern (`Ziffer.verfassungsbestimmung`).
Gleichheit nach Sprache und Rasse für alle Staatsangehörigen: `StVStGermain.Gleichheit` (Schablone `StGG.Grundrechte.gleichheit_pruefe`).

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Staatsvertrag betreffend die Wiederherstellung eines unabhängigen und demokratischen Österreich, BGBl. Nr. 152/1955 (Gesetzesnummer 10000265), Art 7 `NOR12005177` (in Kraft ab 27. 7. 1955).
Hinweis des RIS bei Art 7: „Z 2, 3 und 4: Verfassungsbestimmung (gem. Art. II Z 3 BVG, BGBl. Nr. 59/1964)“. Der RIS-Eintrag § 0 des Staatsvertrags (`NOR30002357`) listet BGBl. Nr. 59/1964 unter den Änderungen (Nationalrat GP X RV 287 AB 373). Der Staatsvertrag von Wien ist in Art 149 Abs 1 B-VG **nicht** genannt (gelesen: nur „Abschnitt V des III. Teiles des Staatsvertrages von Saint-Germain“, `NOR40197306`); die Quelle des Rangs ist im RIS also das Bundesverfassungsgesetz BGBl. Nr. 59/1964.

* **Art 7:** „Artikel 7. Rechte der slowenischen und kroatischen Minderheiten 1. Österreichische Staatsangehörige der slowenischen und kroatischen Minderheiten in Kärnten, Burgenland und Steiermark genießen dieselben Rechte auf Grund gleicher Bedingungen wie alle anderen österreichischen Staatsangehörigen einschließlich des Rechtes auf ihre eigenen Organisationen, Versammlungen und Presse in ihrer eigenen Sprache.
  2. Sie haben Anspruch auf Elementarunterricht in slowenischer oder kroatischer Sprache und auf eine verhältnismäßige Anzahl eigener Mittelschulen; in diesem Zusammenhang werden Schullehrpläne überprüft und eine Abteilung der Schulaufsichtsbehörde wird für slowenische und kroatische Schulen errichtet werden.
  3. In den Verwaltungs- und Gerichtsbezirken Kärntens, des Burgenlandes und der Steiermark mit slowenischer, kroatischer oder gemischter Bevölkerung wird die slowenische oder kroatische Sprache zusätzlich zum Deutschen als Amtssprache zugelassen. In solchen Bezirken werden die Bezeichnungen und Aufschriften topographischer Natur sowohl in slowenischer oder kroatischer Sprache wie in Deutsch verfaßt.
  4. Österreichische Staatsangehörige der slowenischen und kroatischen Minderheiten in Kärnten, Burgenland und Steiermark nehmen an den kulturellen, Verwaltungs- und Gerichtseinrichtungen in diesen Gebieten auf Grund gleicher Bedingungen wie andere österreichische Staatsangehörige teil.
  5. Die Tätigkeit von Organisationen, die darauf abzielen, der kroatischen oder slowenischen Bevölkerung ihre Eigenschaft und ihre Rechte als Minderheit zu nehmen, ist zu verbieten.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung (Rechtssätze des VfGH, gelesen am 11. Dezember 2026)

Abgefragt: `ris.py judikatur "StV Wien Art7" --gericht Vfgh --anzahl 50` (37 Treffer; die Liste gelesen, die Rechtssätze der folgenden Entscheidungen im Wortlaut).

* **VfGH G55/87 ua** (12. 12. 1987, `JFR_10128788_87G00055_01`), im Wortlaut des Rechtssatzes: „Es kann sich nämlich in den in Art7 Z3 des Staatsvertrages von Wien bezeichneten Gebieten jedermann, der in der Sprache der Minderheit verhandeln will, ohne Nachweis seiner Zugehörigkeit zu einer Minderheit der Sprache der Minderheit bedienen.“
  Und: „Art7 Z3 erster Satz des Staatsvertrages von Wien geht über die Norm des Art66 Abs4 des Staatsvertrages von St. Germain […] hinaus, der bestimmte, daß den nicht deutsch sprechenden österreichischen Staatsangehörigen bloß angemessene Erleichterungen beim Gebrauch der Minderheitensprache zu bieten sind.“ Leitsatz: „Unmittelbare Anwendbarkeit des Art7 Z3 erster Satz Staatsvertrag von Wien“.
  Das trägt: Der Anspruch hängt nicht an der Zugehörigkeit zur Minderheit (`pruefeAmtssprache` hat keinen Parameter dafür).
* **VfGH G233/89; G234/89** (15. 12. 1989, `JFR_10108785_89G00233_01`), Leitsatz: „Recht auf Elementarunterricht in slowenischer Sprache für Minderheitsangehörige in Kärnten - grundsätzlich landesweit - verfassungsgesetzlich gewährleistet; verfassungswidrige Beschränkung der Ausübung dieses Rechtes durch örtliche Festlegung der für Minderheitsangehörige bestimmten Schulen; […] außerhalb des autochthonen Siedlungsgebietes Einrichtung der Schulen von tatsächlichem Bedarf abhängig; nachhaltiger Bedarf für Klagenfurt gegeben“.
* **VfGH G2/00 ua** (9. 3. 2000, `JFR_09999691_00G00002_01`), im Wortlaut: „Ein Elementarunterricht in slowenischer Sprache ist dann nicht mehr gewährleistet, wenn Slowenisch - wenn auch als Pflichtfach - nur wie eine andere Fremdsprache unterrichtet wird, während der übrige Fachunterricht - ausgenommen der Religionsunterricht - in deutscher Sprache erteilt wird.“
  Leitsatz: Aufhebung von Teilen des Minderheiten-SchulG für Kärnten betreffend „die im Hinblick auf den StV Wien 1955 unzulässige Beschränkung des Anspruchs auf Elementarunterricht in slowenischer Sprache auf die ersten drei Schulstufen der Volksschule“.
* **VfGH B1230/01 ua** (27. 6. 2002, `JFR_09979373_01B01230_2_01`): „im autochthonen Siedlungsgebiet der slowenischen Minderheit in Kärnten, wie es sich aus Art7 Z3 StV Wien ergibt, für die Minderheit in Betracht kommende Elementarschulen schon von der Zielsetzung des Art7 StV Wien her notwendig für jede Gemeinde bestimmt werden müssen“; die Organisationsform des Unterrichts (Expositur statt eigener Schule) spielt „keine Rolle“ („auf die schulrechtliche Organisationsform dieses Unterrichtes kommt es dabei nämlich nicht an“).
* **VfGH V124/10 ua** (25. 2. 2011, ECLI:AT:VFGH:2011:V124.2010, `JFR_09889775_10V00124_01`), im Wortlaut des Rechtssatzes: „Einheitliches Verständnis des Begriffes "gemischte[r] Bevölkerung" in Art7 Z3 zweiter Satz StV Wien im Verhältnis zu jenem im ersten Satz; jedoch verschiedenes Verständnis des Begriffs "Verwaltungsbezirk" im ersten und zweiten Satz dieser Bestimmung. Beim Begriff "Verwaltungsbezirk" gemäß Art7 Z3 erster Satz StV Wien Orientierung an den tatsächlichen, dh gemeindebezogenen, Siedlungsschwerpunkten der Volksgruppen. […] Beim Begriff "Verwaltungsbezirk" gemäß Art7 Z3 zweiter Satz StV Wien Orientierung an den tatsächlichen, dh ortschaftsbezogenen, Siedlungsschwerpunkten der betreffenden Volksgruppe. Ortschaften demnach als Verwaltungsbezirke zu verstehen.“
  Und: „Statistische Erhebungen im Rahmen der Volkszählungen geeignet zur Feststellung "gemischter Bevölkerung".“ Und: „Die genannten Ortschaften weisen - über einen längeren Zeitraum betrachtet - einen Minderheitenprozentsatz von jedenfalls mehr als 10% auf; sie sind daher als Verwaltungsbezirke mit gemischter Bevölkerung iSd Art7 Z3 zweiter Satz StV Wien zu qualifizieren.“
  Die Aufhebung der Topographieverordnung Kärnten (BGBl. II Nr. 245/2006) trat mit Ablauf des 30. 9. 2011 in Kraft (Frist im Spruch).
* **VfGH G213/01, V62/01 ua** (13. 12. 2001, VfSlg 16404/2001, `JFR_09988787_01G00213_01`), im Wortlaut des Rechtssatzes: „Auch eine Ortschaft, die wie die Ortschaft St. Kanzian am Klopeiner See in der gleichnamigen Gemeinde, (auf Grund der Ergebnisse der Volkszählungen) über einen längeren Zeitraum betrachtet, einen Minderheitenprozentsatz von mehr als 10% aufweist, ist noch als Verwaltungsbezirk mit gemischter Bevölkerung iSd Art7 Z3 zweiter Satz StV Wien 1955 zu qualifizieren.“ Und: „im Verfassungsrang stehenden Bestimmung des Art7 Z3 StV Wien 1955“.
  Das trägt: die 10-%-Marke als **hinreichende** Bedingung; ein Satz, dass sie auch notwendig ist, steht dort nicht (Schluss des Modells, siehe unten).
* **VfGH V91/99** (4. 10. 2000, `JFR_09998996_99V00091_01`), Rechtssatz: Unter „gemischter Bevölkerung“ falle „auch (schon)“ eine Gemeinde mit 10,4 % slowenisch sprechender Wohnbevölkerung (Eberndorf, Volkszählung 1991); Bezugsgröße des ersten Satzes ist die Gemeinde. Zusätzlich gebiete Z 3 die Zulassung der Minderheitensprache vor den Bezirksverwaltungsbehörden, in deren Sprengel die Minderheit bezirksweit einen „nicht ganz unbedeutenden Prozentsatz“ ausmache (**nicht modelliert**).
* **VfGH B610/12 ua** (11. 10. 2012, ECLI:AT:VFGH:2012:B610.2012, `JFR_09878989_12B00610_01`), Leitsatz: „verfassungsgesetzliche Regelungen über die zur Anwendung der Minderheitensprachen verpflichteten Behörden nicht (mehr) am Maßstab des Staatsvertrages von Wien messbar“; im Rechtssatz: Die slowenische Amtssprachen-Verordnung, BGBl. 307/1977, ist „auf Grund der Novellierung durch BGBl I 46/2011 gemäß §24 Abs6 Z6 VolksgruppenG mit Ablauf des 26.07.11 außer Kraft getreten“ (siehe `VoGrG.Amtssprache`).
* **VfGH B1489/06 ua** (12. 12. 2007, Beschluss, `JFR_09928788_06B01489_01`), Rechtssatz: „Ablehnung der Behandlung der Beschwerde wegen Bestrafung infolge Geschwindigkeitsüberschreitung im Ortsgebiet von Gallizien mangels Vorhandenseins zweisprachiger Ortstafeln in Hinblick auf die Vorjudikatur; Annahme eines Anteils slowenisch Sprechender an der Wohnbevölkerung von unter 10 Prozent.“

Außerdem gelesen, aber ohne Aussage zu den Prüfpunkten: V104/11 (6. 10. 2011, Zurückweisung eines Antrags auf bloße Auslegung), B867/11 (1. 3. 2012, Art 7 Z 4: kein Recht auf ein slowenisches Hörfunkprogramm), B2075/99 (13. 12. 2001, Abweisung; kein subjektives Recht auf Hinweiszeichen). Nicht gelesen: die Rechtssätze der übrigen der 37 Treffer, die EGMR-Rechtsprechung, die Materialien zum Bundesverfassungsgesetz BGBl. Nr. 59/1964.

## Modell

* **Rang (`Ziffer.verfassungsbestimmung`):** Z 2, 3 und 4 sind nach dem RIS-Hinweis Verfassungsbestimmungen (`ja`); die Rechtsprechung bestätigt das für Z 3 und Z 2 ausdrücklich (G55/87 und G213/01: Art 7 Z 3 „im Verfassungsrang“; G233/89: „Verfassungsnorm des Art7 Z2“), für Z 4 nicht ausdrücklich gelesen. Für Z 1 und Z 5 weist das RIS keine aus; das Modell sagt `offen` (**kein** „kein Verfassungsrang“: der Hinweis sagt nur, wo das RIS die Verfassungsbestimmung vermerkt).
* **Z 3 Satz 1, Amtssprache (`pruefeAmtssprache`):** Voraussetzung ist ein Verwaltungs- oder Gerichtsbezirk „mit slowenischer, kroatischer oder gemischter Bevölkerung“ in Kärnten, Burgenland oder Steiermark; der Anspruch gilt für **jedermann** (G55/87). Die Bezugsgröße ist nach V124/10 die Gemeinde (`Bezugsgroesse.gemeinde`).
  Die Wertung ist `bevoelkerung` (Wertung, keine Voreinstellung außer `offen`).
* **Z 3 Satz 2, topographische Aufschriften (`pruefeTopographie`):** Bezugsgröße ist die Ortschaft (`Bezugsgroesse.ortschaft`, V124/10). Eine Ortschaft, die über einen längeren Zeitraum betrachtet einen Minderheitenanteil von jedenfalls mehr als 10 Prozent aufweist, ist ein Verwaltungsbezirk mit gemischter Bevölkerung (`ja`). Der VfGH nennt die Marke als **hinreichend** (G213/01, VfSlg 16404/2001: eine Ortschaft mit mehr als 10 % über einen längeren Zeitraum „ist noch“ ein Verwaltungsbezirk mit gemischter Bevölkerung; V124/10 stellt für die geprüften Ortschaften „jedenfalls mehr als 10%“ fest und wendet das an). Dass sie **nicht notwendig** ist, ist ein **Schluss des Modells** (bewusste Vorsicht), kein gelesener Rechtssatz: Unter dieser Marke bleibt die Antwort `offen`, nie `nein`
  (`unter_zehn_prozent_nie_nein`). Ob der Zeitraum „länger“ ist und welche Volkszählungen herangezogen werden, ist eine Wertung (`laengerUeberZehnProzent`); `mehrAlsZehnProzent` rechnet nur einen einzelnen Anteil (in Promille) gegen die Marke von 10 Prozent.
* **Z 2, Elementarunterricht (`pruefeElementarunterricht`, `genuegtElementarunterricht`):** Anspruch österreichischer Staatsangehöriger der slowenischen oder kroatischen Minderheit in den drei Ländern. Im autochthonen Siedlungsgebiet (Wertung) besteht der Anspruch; außerhalb hängt die Einrichtung vom tatsächlichen Bedarf ab (G233/89).
  `genuegtElementarunterricht` sagt `nein`, wenn die Sprache nur wie eine andere Fremdsprache unterrichtet oder der Anspruch auf die ersten drei Schulstufen beschränkt wird (G2/00), sonst `offen` (eine hinreichende Bedingung ist nicht gelesen).
* **Z 1, 4, 5:** Z 1 und Z 4 knüpfen an dieselbe Personengruppe wie Z 2 und verlangen gleiche Rechte „auf Grund gleicher Bedingungen“; das Modell prüft nur den Personenkreis (`personenkreis`), nicht die Gleichbehandlung (Schablone: `StVStGermain.Gleichheit`). Z 5 (Verbot minderheitsfeindlicher Organisationen) ist nicht modelliert.

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

Ob ein Bezirk oder eine Ortschaft „gemischte Bevölkerung“ hat, ob der Zeitraum „länger“ ist, ob eine Ortschaft im autochthonen Siedlungsgebiet liegt und ob ein Bedarf besteht, sind Wertungen ohne Voreinstellung (der Aufrufer gibt `ja`, `nein` oder `offen` an). Jeder Ergebnistyp hat den Ausgang `offen`; er heißt nie „Anspruch besteht“ oder „besteht nicht“.
Aus einer Zahl unter 10 Prozent folgt nie „keine zweisprachige Aufschrift“ (G213/01 und V124/10 nennen „mehr als 10%“ über einen längeren Zeitraum als hinreichend; dass es nicht notwendig ist, ist ein Schluss des Modells, kein Rechtssatz).

## Befunde

* **Amtssprache hängt nicht an der Zugehörigkeit (Entwurfsentscheidung, kein Satz):** Die Prüfung von Z 3 Satz 1 (`pruefeAmtssprache`) kennt keinen Parameter für die Zugehörigkeit der Person zur Minderheit (G55/87); Z 1, 2 und 4 verlangen sie dagegen (`personenkreis`).
* **Bezugsgröße verschieden (`bezugsgroesse_satz1_gemeinde_satz2_ortschaft`):** Nach V124/10 ist „Verwaltungsbezirk“ in Satz 1 die Gemeinde, in Satz 2 die Ortschaft; die Kombination beider ist unzulässig.
* **10-Prozent-Marke (`grenze_zehn_prozent`):** 100 Promille ist nicht „mehr als 10 Prozent“, 101 Promille schon.
* **Z 2 und Fremdsprachenunterricht (`fremdsprache_genuegt_nicht`):** Der bloße Fremdsprachenunterricht in der Minderheitensprache ist kein Elementarunterricht im Sinn der Z 2 (G2/00).

## Spannungen

### „Bezirke“ im Wortlaut von Z 3 Satz 2, „Ortschaften“ in der Rechtsprechung
**Art:** Höchstgericht

**Wortlaut:** Art 7 Z 3 StV Wien: „In den Verwaltungs- und Gerichtsbezirken Kärntens, des Burgenlandes und der Steiermark mit slowenischer, kroatischer oder gemischter Bevölkerung wird die slowenische oder kroatische Sprache zusätzlich zum Deutschen als Amtssprache zugelassen. In solchen Bezirken werden die Bezeichnungen und Aufschriften topographischer Natur sowohl in slowenischer oder kroatischer Sprache wie in Deutsch verfaßt.“ (`NOR12005177`)

**Rechtsprechung:** VfGH V124/10 ua (25. 2. 2011): „Beim Begriff "Verwaltungsbezirk" gemäß Art7 Z3 zweiter Satz StV Wien Orientierung an den tatsächlichen, dh ortschaftsbezogenen, Siedlungsschwerpunkten der betreffenden Volksgruppe. Ortschaften demnach als Verwaltungsbezirke zu verstehen.“

**Modell:** folgt der Rechtsprechung: die Bezugsgröße für Satz 2 ist die Ortschaft (`Bezugsgroesse.ortschaft`), für Satz 1 die Gemeinde; die Marke „mehr als 10 Prozent über einen längeren Zeitraum“ (G213/01, V124/10) ist als hinreichende Bedingung modelliert; dass sie nicht notwendig ist, ist ein Schluss des Modells (`pruefeTopographie`).

### Verfassungsrang des Volksgruppengesetzes und Maßstab Art 7 StV Wien
**Art:** Novelle

**Wortlaut:** Art 7 Z 3 StV Wien (Verfassungsbestimmung nach dem RIS-Hinweis) verlangt die Zulassung der Minderheitensprache als Amtssprache in Bezirken mit „gemischter Bevölkerung“; § 13 Abs 1 und Anlage 2 des Volksgruppengesetzes nennen die Behörden, vor denen kroatisch, slowenisch oder ungarisch zugelassen ist (Verfassungsbestimmung, `NOR40129756`).

**Rechtsprechung:** VfGH G55/87 ua (12. 12. 1987): Widerspruch der in § 13 VolksgruppenG vorgesehenen Regelungen zu Art 7 Z 3 StV Wien, Aufhebung von Bestimmungen in § 13 (Leitsatz). VfGH B610/12 ua (11. 10. 2012), Leitsatz: „verfassungsgesetzliche Regelungen über die zur Anwendung der Minderheitensprachen verpflichteten Behörden nicht (mehr) am Maßstab des Staatsvertrages von Wien messbar“ (nach der Novellierung durch BGBl. I Nr. 46/2011).

**Modell:** Die Stufung ist in `VoGrG.Amtssprache` abgebildet; dieses Modul bildet nur Art 7 selbst ab. Die Kundmachung BGBl. I Nr. 46/2011 selbst ist nicht gelesen; gelesen sind die Hinweise darauf im Inkrafttretensteil des Volksgruppengesetzes (§ 24) und in B610/12.

## Nicht modelliert

* Z 2: die „verhältnismäßige Anzahl eigener Mittelschulen“, die Überprüfung der Lehrpläne und die Abteilung der Schulaufsichtsbehörde (keine Rechtsprechung gelesen); das Minderheiten-Schulgesetz für Kärnten und das Burgenland.
* Z 3: Anlagen des Volksgruppengesetzes (welche Gebiete und Behörden im Einzelnen), Einzelfälle der Topographieverordnungen und der Verfahren; die Volkszählungsdaten selbst.
* Z 1, Z 4 (Gleichheit der Staatsangehörigen der Minderheiten in Organisationen, Versammlungen, Presse und Einrichtungen), Z 5 (Verbot minderheitsfeindlicher Organisationen).
* Ob sich auch Nicht-Staatsangehörige auf Z 3 Satz 1 berufen können: Der Wortlaut nennt keine Staatsangehörigkeit, G55/87 sagt „jedermann“; `pruefeAmtssprache` hat keinen Parameter dafür und sagt dazu nichts (kein Satz im Modell).
* Die EGMR-Rechtsprechung, das Unionsrecht und die Materialien zu BGBl. Nr. 59/1964.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StVWien.Minderheitenrechte

open Grundlagen.Wertung

/-- Die fünf Ziffern von Art 7 StV Wien. -/
inductive Ziffer where
  | z1
  | z2
  | z3
  | z4
  | z5
  deriving DecidableEq, Repr

/-- Der RIS-Hinweis „Z 2, 3 und 4: Verfassungsbestimmung (gem. Art. II Z 3 BVG, BGBl. Nr. 59/1964)“: `ja` für Z 2, 3 und 4; für Z 1 und Z 5 weist das RIS keine aus: `offen` (nicht „nein“). -/
def Ziffer.verfassungsbestimmung : Ziffer → Wertung
  | .z2 => .ja
  | .z3 => .ja
  | .z4 => .ja
  | .z1 => .offen
  | .z5 => .offen

theorem rang_z2_z3_z4_ja : Ziffer.z2.verfassungsbestimmung = .ja ∧ Ziffer.z3.verfassungsbestimmung = .ja ∧ Ziffer.z4.verfassungsbestimmung = .ja := by
  decide

/-- Z 1 und Z 5: das RIS vermerkt keine Verfassungsbestimmung; das Modell sagt `offen` und nie `nein`. -/
theorem rang_z1_z5_nie_nein (z : Ziffer) : z.verfassungsbestimmung ≠ .nein := by
  cases z <;> decide

/-- Die Länder, auf die Art 7 sich bezieht: Kärnten, Burgenland, Steiermark; `anderes` ist jedes andere Land. -/
inductive Land where
  | kaernten
  | burgenland
  | steiermark
  | anderes
  deriving DecidableEq, Repr

/-- Die Minderheiten des Art 7: slowenisch, kroatisch; `andere` ist jede sonstige Gruppe (nicht genannt). -/
inductive Minderheit where
  | slowenisch
  | kroatisch
  | andere
  deriving DecidableEq, Repr

/-- Gehört das Land zu den drei genannten? -/
def Land.genannt : Land → Bool
  | .anderes => false
  | _ => true

/-- Gehört die Gruppe zu den zwei genannten? -/
def Minderheit.genannt : Minderheit → Bool
  | .andere => false
  | _ => true

/-- **Personenkreis von Z 1, 2 und 4:** österreichischer Staatsangehöriger (Tatsache), Angehöriger der slowenischen oder kroatischen Minderheit, in Kärnten, Burgenland oder Steiermark. -/
def personenkreis (staatsangehoeriger : Bool) (m : Minderheit) (l : Land) : Bool :=
  staatsangehoeriger && m.genannt && l.genannt

theorem personenkreis_beispiele :
    personenkreis true .slowenisch .kaernten = true ∧ personenkreis true .kroatisch .burgenland = true ∧
    personenkreis false .slowenisch .kaernten = false ∧ personenkreis true .andere .kaernten = false ∧
    personenkreis true .slowenisch .anderes = false := by
  decide

/-- Wofür der Begriff „Verwaltungsbezirk“ in Z 3 steht (V124/10): in Satz 1 die Gemeinde, in Satz 2 die Ortschaft. -/
inductive Bezugsgroesse where
  | gemeinde
  | ortschaft
  deriving DecidableEq, Repr

/-- Bezugsgröße für die Amtssprache (Z 3 Satz 1): die Gemeinde (V124/10). -/
def amtssprachBezug : Bezugsgroesse := .gemeinde

/-- Bezugsgröße für die topographischen Aufschriften (Z 3 Satz 2): die Ortschaft (V124/10). -/
def topographieBezug : Bezugsgroesse := .ortschaft

theorem bezugsgroesse_satz1_gemeinde_satz2_ortschaft :
    amtssprachBezug = .gemeinde ∧ topographieBezug = .ortschaft ∧ amtssprachBezug ≠ topographieBezug := by
  decide

/-- Ergebnis der Prüfung der Amtssprache nach Z 3 Satz 1. -/
inductive AmtsspracheErgebnis where
  /-- Land oder Sprache nicht genannt (andere Volksgruppe, anderes Land): Z 3 nicht eröffnet. -/
  | nichtErfasst
  /-- Der Bezirk (Gemeinde) hat keine slowenische, kroatische oder gemischte Bevölkerung: Z 3 Satz 1 greift nicht. Kein Verbot der Sprache. -/
  | bevoelkerungFehlt
  /-- Die Sprache ist zusätzlich zum Deutschen als Amtssprache zuzulassen; „jedermann“ kann sich darauf berufen (G55/87). -/
  | amtsspracheZuzulassen
  | offen
  deriving DecidableEq, Repr

/-- **Z 3 Satz 1:** Es kommt nicht auf die Zugehörigkeit der Person zur Minderheit an (kein Parameter dafür). `sprache` und `land` sind Tatsachen; `bevoelkerung` ist die Wertung „slowenische, kroatische oder gemischte Bevölkerung“. -/
def pruefeAmtssprache (sprache : Minderheit) (land : Land) (bevoelkerung : Wertung) : AmtsspracheErgebnis :=
  if sprache.genannt = false ∨ land.genannt = false then .nichtErfasst
  else match bevoelkerung with
    | .nein => .bevoelkerungFehlt
    | .ja => .amtsspracheZuzulassen
    | .offen => .offen

theorem amtssprache_alle_ausgaenge :
    pruefeAmtssprache .andere .kaernten .ja = .nichtErfasst ∧ pruefeAmtssprache .slowenisch .anderes .ja = .nichtErfasst ∧
    pruefeAmtssprache .slowenisch .kaernten .nein = .bevoelkerungFehlt ∧
    pruefeAmtssprache .kroatisch .burgenland .ja = .amtsspracheZuzulassen ∧ pruefeAmtssprache .slowenisch .steiermark .offen = .offen := by
  decide

/-- **Offene Bevölkerung ergibt nie die Zulassung.** -/
theorem bevoelkerung_offen_nie_zulassung (s : Minderheit) (l : Land) :
    pruefeAmtssprache s l .offen ≠ .amtsspracheZuzulassen := by
  cases s <;> cases l <;> decide

/-- Ein einzelner Minderheitenanteil in Promille liegt über der Marke von 10 Prozent („mehr als 10%“, V124/10): mehr als 100 Promille. -/
def mehrAlsZehnProzent (anteilPromille : Nat) : Bool := decide (100 < anteilPromille)

/-- Grenze beidseitig: 100 Promille (genau 10 Prozent) sind nicht „mehr als 10%“, 101 Promille schon; 0 nicht. -/
theorem grenze_zehn_prozent :
    mehrAlsZehnProzent 100 = false ∧ mehrAlsZehnProzent 101 = true ∧ mehrAlsZehnProzent 0 = false ∧ mehrAlsZehnProzent 1000 = true := by
  decide

/-- Ergebnis der Prüfung der topographischen Aufschriften nach Z 3 Satz 2. -/
inductive TopographieErgebnis where
  /-- Land oder Sprache nicht genannt: Z 3 nicht eröffnet. -/
  | nichtErfasst
  /-- Die Ortschaft ist ein Verwaltungsbezirk mit gemischter Bevölkerung (mehr als 10 Prozent über einen längeren Zeitraum): Aufschriften sind zweisprachig zu verfassen. -/
  | zweisprachigZuVerfassen
  /-- Nicht entschieden. Auch bei einem Anteil unter 10 Prozent: die Marke von 10 % ist als hinreichend gelesen (G213/01); dass sie nicht notwendig ist, ist ein Schluss des Modells, kein Rechtssatz. -/
  | offen
  deriving DecidableEq, Repr

/-- **Z 3 Satz 2:** `laengerUeberZehnProzent` (Wertung): Weist die Ortschaft, über einen längeren Zeitraum betrachtet, einen Minderheitenanteil von mehr als 10 Prozent auf (Volkszählungen)? `ja`: `zweisprachigZuVerfassen`; `nein` und `offen`: `offen`, nie ein Ausgang „nein“. -/
def pruefeTopographie (sprache : Minderheit) (land : Land) (laengerUeberZehnProzent : Wertung) : TopographieErgebnis :=
  if sprache.genannt = false ∨ land.genannt = false then .nichtErfasst
  else match laengerUeberZehnProzent with
    | .ja => .zweisprachigZuVerfassen
    | _ => .offen

theorem topographie_alle_ausgaenge :
    pruefeTopographie .andere .kaernten .ja = .nichtErfasst ∧ pruefeTopographie .slowenisch .kaernten .ja = .zweisprachigZuVerfassen ∧
    pruefeTopographie .slowenisch .kaernten .offen = .offen := by
  decide

/-- **Unter 10 Prozent ist kein „nein“:** Ist die Marke nicht erreicht (`nein`), bleibt das Ergebnis `offen`; das Modell hat keinen Ausgang „keine zweisprachige Aufschrift“. -/
theorem unter_zehn_prozent_nie_nein (s : Minderheit) (l : Land) (h1 : s.genannt = true) (h2 : l.genannt = true) :
    pruefeTopographie s l .nein = .offen := by
  simp [pruefeTopographie, h1, h2]

/-- Ergebnis der Prüfung von Z 2 (Elementarunterricht). -/
inductive ElementarErgebnis where
  /-- Kein Staatsangehöriger der Minderheit im genannten Land: Z 2 nicht eröffnet. -/
  | nichtBetroffen
  /-- Anspruch auf Elementarunterricht in der Minderheitensprache (im autochthonen Siedlungsgebiet; außerhalb bei tatsächlichem Bedarf). -/
  | anspruchFestgestellt
  /-- Außerhalb des autochthonen Siedlungsgebiets und ohne tatsächlichen Bedarf: keine Pflicht zur Einrichtung (G233/89). Weder „zulässig“ noch „unzulässig“. -/
  | keinBedarf
  | offen
  deriving DecidableEq, Repr

/-- **Z 2:** Personenkreis (Tatsache), Siedlungsgebiet (Wertung), Bedarf (Wertung). Im autochthonen Siedlungsgebiet (`ja`) besteht der Anspruch; außerhalb (`nein`) entscheidet der Bedarf. Bei offenem Siedlungsgebiet entscheidet ein feststehender Bedarf (`ja`): `anspruchFestgestellt`, sonst `offen`. -/
def pruefeElementarunterricht (staatsangehoeriger : Bool) (m : Minderheit) (l : Land) (autochthon bedarf : Wertung) : ElementarErgebnis :=
  if personenkreis staatsangehoeriger m l = false then .nichtBetroffen
  else match autochthon, bedarf with
    | .ja, _ => .anspruchFestgestellt
    | _, .ja => .anspruchFestgestellt
    | .nein, .nein => .keinBedarf
    | _, _ => .offen

theorem elementar_alle_ausgaenge :
    pruefeElementarunterricht false .slowenisch .kaernten .ja .ja = .nichtBetroffen ∧
    pruefeElementarunterricht true .slowenisch .kaernten .ja .nein = .anspruchFestgestellt ∧
    pruefeElementarunterricht true .slowenisch .kaernten .nein .ja = .anspruchFestgestellt ∧
    pruefeElementarunterricht true .slowenisch .kaernten .nein .nein = .keinBedarf ∧
    pruefeElementarunterricht true .slowenisch .kaernten .offen .nein = .offen := by
  decide

/-- Unterricht in der Minderheitensprache genügt als Elementarunterricht? `nein`, wenn die Sprache nur wie eine andere Fremdsprache unterrichtet wird (G2/00) oder der Anspruch auf die ersten drei Schulstufen beschränkt ist (G2/00); sonst `offen` (eine hinreichende Bedingung ist nicht gelesen). -/
def genuegtElementarunterricht (nurWieFremdsprache nurErsteDreiStufen : Bool) : Wertung :=
  if nurWieFremdsprache = true ∨ nurErsteDreiStufen = true then .nein else .offen

/-- **Fremdsprachenunterricht genügt nicht (G2/00):** Wird die Sprache nur wie eine Fremdsprache unterrichtet, ist es kein Elementarunterricht im Sinn der Z 2; ohne diese Einschränkungen bleibt es `offen`, nie `ja`. -/
theorem fremdsprache_genuegt_nicht (b : Bool) :
    genuegtElementarunterricht true b = .nein ∧ genuegtElementarunterricht b true = .nein ∧ genuegtElementarunterricht false false = .offen := by
  cases b <;> decide

end AustrianLawLean.StVWien.Minderheitenrechte
