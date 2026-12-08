import AustrianLawLean.WFBG.Wohnbaufoerderungsbeitrag

/-!
# Zweitwohnsitz-, Freizeitwohnsitz- und Leerstandsabgaben der Gemeinden (Landesrecht, Rahmen)

Fassung: RIS, Landesrecht in der geltenden Fassung am 7. Dezember 2026, CC BY 4.0 (Abruf mit
`ris.py gesetz ... --land ... --datum 2026-12-07`). Die Fassung ab 1. Jänner 2027 (Abruf mit `--datum 2027-01-01`) ist
bei Tirol, Steiermark, Salzburg und Vorarlberg gleich (gleiche Dokumente, gleiche Inkrafttretensdaten); **Kärnten
wechselt zum 1. 1. 2027 das Gesetz** (K-ZWAG außer Kraft, Kärntner Zweitwohnungsabgabegesetz 2027, LGBl. Nr. 40/2026),
und die Salzburger Höchstbeträge ändern sich durch eine Verordnung (LGBl. Nr. 114/2026). Beides ist als `Fassung` modelliert.

Rechtsgrundlage der Gemeinden: § 16 Abs 1 Z 4 und Z 4a FAG 2024 (Zweitwohnsitzabgaben und Abgaben auf Wohnungsleerstände
als ausschließliche Gemeindeabgaben, `NOR40261443`), § 8 Abs 5 F-VG 1948: Das **Höchstausmaß** muss im Landesgesetz stehen.
Deshalb liegt der Rahmen im Landesgesetz oder (wo das Gesetz es zulässt) in einer Verordnung der Landesregierung; den
Satz setzt der Gemeinderat durch Verordnung fest. Das Modell gibt daher den **Rahmen** an und prüft einen Satz der
Gemeinde (Eingabe) gegen ihn. Die Verordnungen der Gemeinden sind nicht gelesen.

| Land | Gesetz | RIS-Dokumente der gelesenen Bestimmungen |
|---|---|---|
| Tirol | Freizeitwohnsitz- und Leerstandsabgabegesetz (TFLAG), §§ 1 bis 10; Verordnung LGBl. Nr. 85/2025 (Höchstbeträge) | `LTI40055435`, `LTI40048097`, `LTI40048098`, `LTI40048099`, `LTI40051374`, `LTI40052278`, `LTI40052279`, `LTI40052280`, `LTI40055436`, `LTI40052282` |
| Steiermark | Zweitwohnsitz- und Wohnungsleerstandsabgabegesetz (StZWAG), §§ 1 bis 12 | `LST40029464` bis `LST40029475` (`LST40029466` Gegenstand, `LST40029467` Ausnahmen, `LST40029468` Pflichtige, `LST40029470` Höhe, `LST40029471` Leerstand, `LST40029475` Höhe) |
| Salzburg | Zweitwohnsitz- und Wohnungsleerstandsabgabengesetz (ZWAG), §§ 1 bis 14; Verordnungen LGBl. Nr. 88/2024 und 114/2026 | `LSB40026209`, `LSB40026211`, `LSB40026212`, `LSB40026213`, `LSB40026215`, `LSB40027832`, `LSB40026217`, `LSB40026218`, `LSB40026219`, `LSB40026221`; `LSB40028685`, `LSB40028686` (bis 31. 12. 2026), `LSB40032063`, `LSB40032064` (ab 1. 1. 2027) |
| Vorarlberg | Zweitwohnungsabgabegesetz (ZAG), §§ 1 bis 7 | `LVB40043709`, `LVB40043984`, `LVB40043711`, `LVB40043712`, `LVB40043985`, `LVB40043714`, `LVB40043986` |
| Kärnten | K-ZWAG (bis 31. 12. 2026), §§ 1 bis 7; K-ZwaHV LGBl. Nr. 87/2013; Zweitwohnungsabgabegesetz 2027 (K-ZWAG 2027), §§ 1 bis 8 und 12 | `LKT40004687`, `LKT40004688`, `LKT40004689`, `LKT40009630`, `LKT40004692`, `LKT40004693`, `LKT40004694`, `LKT40017634`; `LKT40021111`, `LKT40021112`, `LKT40021113`, `LKT40021114`, `LKT40021115`, `LKT40021116`, `LKT40021117`, `LKT40021118`, `LKT40021122` |
| Burgenland, Niederösterreich, Oberösterreich, Wien | **nicht gefunden** (siehe Befunde) | – |

## Die Abgabenarten je Land

**Zweitwohnsitz- und Freizeitwohnsitzabgabe**

| Land | Rahmen (Gesetz) | Befreiungen (Auswahl) | Schuldner | Zeitraum |
|---|---|---|---|---|
| Tirol (Freizeitwohnsitz, § 4) | jährlich nach Nutzfläche in sieben Stufen, Mindest- und Höchstbetrag (bis 30 m² 115 bis 280 Euro, über 250 m² 1.060 bis 2.530 Euro); die Landesregierung passt die **Höchstbeträge** an, wenn der VPI um mehr als 10 v.H. gestiegen ist (Verordnung LGBl. Nr. 85/2025 ab 1. 1. 2026: 309 bis 2.788 Euro) | Gastgewerbebetriebe, Kur- und Erholungsheime, Privatzimmervermietung, Ferienwohnungen (höchstens drei Wohnungen, zwölf Betten) (§ 2) | Eigentümer; bei Überlassung für unbefristet oder länger als ein Jahr der Inhaber, der Eigentümer haftet mit (§ 3) | Kalenderjahr, Anspruch zu Jahresbeginn; Selbstbemessung bis 30. April (§ 5) |
| Steiermark (Zweitwohnsitz, § 7) | Höhe für 100 m² Nutzfläche höchstens 1000 Euro im Kalenderjahr, für größere und kleinere Wohnungen entsprechend | Pendler, Ausbildung, Land- und Forstwirtschaft, Gesundheit und Alter, Pflege (§ 4) | Eigentümer; bei Überlassung unbefristet oder mindestens sechs Monate der Inhaber (§ 5) | Anspruch mit Ablauf des Kalenderjahres, Selbstberechnung bis 31. März (§ 2) |
| Salzburg (Zweitwohnsitz, § 7) | Höchstbetrag im Kalenderjahr nach Nutzfläche in acht Stufen (Gesetz: bis 40 m² 400 Euro bis über 220 m² 2.500 Euro); Anpassung durch Verordnung bei VPI-Änderung um mehr als 5 % (2025 und 2026: 420 bis 2.625 Euro; ab 2027: 441 bis 2.756 Euro) | Hauptwohnsitz, touristische Beherbergung, Wohnungen nach § 31 Abs 2 Z 1 ROG 2009 (§ 4) | Eigentümer; bei Überlassung unbefristet oder mindestens sechs Monate der Inhaber (§ 5) | Kalenderjahr, angefangene Monate (§§ 6, 8); Abgabenerklärung bis 15. Februar |
| Vorarlberg (§ 5) | je m² Geschoßfläche und Jahr höchstens 18,50 Euro (Kategorie a, mehr als 30 % ohne Hauptwohnsitzmeldung), 14,10 Euro (b, mehr als 15 %), 8,20 Euro (c), dazu Jahreshöchstbeträge 2.775, 2.115 und 1.230 Euro; die Beträge ändern sich jährlich mit dem VPI 2020 (Abs 3) | gewerbliche Beherbergung, Privatzimmervermietung über die Tourismusorganisation, Arbeitsstätten (§ 2 Abs 4) | Eigentümer; Inhaber nur auf schriftliche Bekanntgabe des Eigentümers (§ 3) | Anspruch mit Ablauf des Kalenderjahres, Fälligkeit 15. Februar (§ 6) |
| Kärnten bis 31. 12. 2026 (§ 7) | je Monat nach Nutzfläche (bis 30 m² 10 Euro, bis 60 m² 20 Euro, bis 90 m² 35 Euro, darüber 55 Euro); ab 21. 12. 2013 laut RIS-Anmerkung 11,80, 23,60, 41,30 und 64,80 Euro (K-ZwaHV) | gewerbliche Beherbergung und Privatzimmer, land- und forstwirtschaftliche Betriebe, Schule und Beruf, Dienstnehmer, Hauptwohnsitz, Gesundheit und Alter, Kleingärten, Wohnwagen (§ 3) | Eigentümer; bei Überlassung länger als ein Jahr der Inhaber (§ 4) | Kalenderjahr, Anspruch ab Monatsbeginn (§ 5); fällig 1. Dezember (§ 6) |
| Kärnten ab 1. 1. 2027 (§ 8) | je Monat bis 30 m² 24 Euro, bis 60 m² 47 Euro, bis 90 m² 83 Euro, ab 90 m² 130 Euro; Index erstmals im ersten Quartal 2028 (§ 12 Abs 3); Abschläge für fehlende Ausstattung und für pauschalierte Aufenthaltsabgabe | wie bisher, dazu u. a. Bauträgerwohnungen, kleine Gebäude, Verlassenschaft, Sanierung (§ 3) | Eigentümer; bei Überlassung länger als ein Jahr der Inhaber (§ 4) | Kalenderjahr; fällig 1. März des Folgejahres (§ 6) |

**Leerstandsabgabe**

| Land | Rahmen (Gesetz) | Gegenstand | Befreiungen (Auswahl) | Schuldner |
|---|---|---|---|---|
| Tirol (§§ 6 bis 10) | je Monat und m² Nutzfläche bis zu 30 v.H. des Basismietwerts der Gemeinde (Verordnung der Landesregierung, Basismietwerteverordnung LGBl. Nr. 47/2025, nicht gelesen) | Wohnungen ohne Hauptwohnsitzmeldung über sechs Monate durchgehend | Freizeitwohnsitze, Erwerbstätigkeit und Ausbildung, nicht nutzbare Wohnungen, Eigenbedarf binnen drei Jahren, Verlassenschaft u. a. (§ 7) | Eigentümer, bei Überlassung der Inhaber (§ 8) |
| Steiermark (§§ 8 bis 12) | wie Zweitwohnsitz: 1000 Euro je 100 m² Nutzfläche im Kalenderjahr | mehr als 26 Kalenderwochen im Jahr weder Haupt- noch sonstiger Wohnsitz gemeldet | gemeinnützige Bauvereinigungen, Gebietskörperschaften, Bauten mit bis zu drei Wohnungen mit Hauptwohnsitz des Eigentümers, Denkmale u. a. (§ 9) | Eigentümer (§ 10) |
| Salzburg (§§ 9 bis 14) | Höchstbetrag im Kalenderjahr nach Nutzfläche für sonstige Wohnungen wie beim Zweitwohnsitz, für Neubauwohnungen (Fertigstellungsanzeige nicht länger als fünf Jahre) das Doppelte laut Gesetz | mehr als 26 Kalenderwochen im Jahr kein Wohnsitz gemeldet | Baugebrechen, Ein- und Zweifamilienhäuser mit Hauptwohnsitz, betrieblich bedingte Wohnungen, Pflege, Vorsorgewohnungen für Kinder, nicht vermietbare Wohnungen, gemeinnützige Bauträger, Gemeinde (§ 10) | Eigentümer; bei Fruchtgenuss- oder Wohnungsgebrauchsrecht deren Inhaber (§ 11) |
| Vorarlberg (§ 2 Abs 2 lit a) | in der Zweitwohnungsabgabe (§ 5) mitgeregelt: Wohnungen mit mehr als 26 Wochen ohne Hauptwohnsitzmeldung | siehe Zweitwohnsitz | siehe Zweitwohnsitz | Eigentümer |
| Kärnten | im Wortlaut der beiden Gesetze nicht geregelt (nur Zweitwohnsitz) | – | – | – |

Zitate (Wortlaut RIS):
* **Tirol, § 4 Abs 3 (`LTI40048099`):** „Die Höhe der jährlichen Abgabe ist abhängig von der Nutzfläche des Freizeitwohnsitzes mit Verordnung des Gemeinderates festzulegen“. § 9 Abs 4 (`LTI40055436`): „Die Höhe der monatlichen Abgabe kann mit Verordnung des Gemeinderates pro Quadratmeter Nutzfläche einheitlich für alle Kategorien mit bis zu 30 v.H. der für die jeweilige Gemeinde mit Verordnung nach Abs. 3 erlassenen Basismietwerte festgelegt werden.“
* **Steiermark, § 7 Abs 2 (`LST40029470`):** „Die Höhe der Abgabe für eine Wohnung mit 100 m² Nutzfläche darf im Kalenderjahr 1000 Euro nicht überschreiten. Für größere bzw. kleinere Wohnungen erhöht bzw. vermindert sich dieser Betrag entsprechend.“ § 8 (`LST40029471`): „an denen nach den Daten des Zentralen Melderegisters mehr als 26 Kalenderwochen im Jahr weder eine Meldung als Hauptwohnsitz noch als sonstiger Wohnsitz vorliegt“.
* **Salzburg, § 7 Abs 4 (`LSB40026215`):** Die Höchstbeträge sind anzupassen, „sobald sich der von der Bundesanstalt Statistik Austria jeweils verlautbarte aktuelle Verbraucherpreisindex oder der an dessen Stelle tretende Index um mehr als 5 % geändert hat“.
* **Vorarlberg, § 5 Abs 1 (`LVB40043985`):** „in Gemeinden, in denen bei mehr als 30 % der Wohnungen keine Meldung als Hauptwohnsitz vorliegt, höchstens 18,50 Euro betragen“.
* **Kärnten 2027, § 2 (`LKT40021112`):** Eine Zweitwohnung liegt vor, „wenn für eine Wohnung in Summe mehr als zwölf Wochen im Abgabenzeitraum keine Meldung als Hauptwohnsitz nach den Daten des Zentralen Melderegisters vorliegt“. § 8 Abs 1 (`LKT40021118`): „Die Höhe der Abgabe darf pro Monat nicht übersteigen“. Kärnten bis 2026, Anmerkung zu § 7 Abs 2 (`LKT40004694`): „Ab 21.12.2013 gelten folgende Höchstsätze: Statt 10 Euro 11,80 Euro, statt 20 Euro 23,60 Euro, statt 35 Euro 41,30 Euro und statt 55 Euro 64,80 Euro“.

## Rechtsprechung

* VfGH 2. 3. 2026, V220/2025 (Steiermark, Zweitwohnsitzabgabeverordnung Irdning-Donnersbachtal, StZWAG § 7): Rechtssatz: Wer
  den Höchstsatz ausschöpft, muss überdurchschnittliche Belastungen darlegen; hier genügten die landesweiten Erhebungen der Landesregierung
  (durchschnittliche Belastung einer Gemeinde 53.013,53 Euro, durchschnittlicher Verkehrswert 61,40 Euro je m²) und das Verhältnis der
  Haupt- zu den Nebenwohnsitzmeldungen. Keine Aufhebung. Keine eigene Rechenregel daraus (die Begründung liegt im Verordnungsakt der Gemeinde, nicht im Rahmen).
* VfGH 21. 9. 2026, V236/2025 (Tirol, Freizeitwohnsitz- und Leerstandsabgabeverordnung Reith im Alpbachtal vom 4. 4. 2024, TFLAG § 4 Abs 3 und § 9): Rechtssatz:
  Aufhebung der Sätze, weil ein zu hoher Abgabesatz ohne Begründung und ohne Auseinandersetzung mit den Verkehrswerten gewählt wurde, und
  wegen rückwirkender Inkraftsetzung ohne ausdrückliche gesetzliche Ermächtigung. Die Freizeitwohnsitzabgabe ist finanzverfassungsrechtlich eine Zweitwohnsitzabgabe (Aufwandsteuer).
* VfGH 9. 3. 2023, V260/2022 (Kärnten, Zweitwohnsitzabgabeverordnung Malta, K-ZWAG § 7): Rechtssatz: Aufhebung, weil die Gemeinde mit rund 68 % bzw. 80 %
  der Höchstbeträge ohne Differenzierung nach Belastung und Verkehrswert festgelegt hat und der Verordnungsakt keine Berechnungen zeigt.
* Die Rechtsprechung enthält Zahlen aus den Verordnungsakten, aber keinen Satz, der sich als Rechenregel in das Modell übernehmen ließe.
  **Kein Praxisfall**: Ein Beispiel mit einem Satz wäre eine Annahme über die Begründung der Gemeinde (genannt in der Paketdatei unter `offen`).

## Befunde

* **Kein Landesgesetz gefunden für Burgenland, Niederösterreich, Oberösterreich und Wien.** Suche im RIS (Landesrecht, geltende Fassung am
  7. Dezember 2026) nach den Suchworten „Zweitwohnsitz“, „Freizeitwohnsitz“, „Leerstandsabgabe“ und „Ferienwohnung“: in Oberösterreich nur das Grundverkehrsgesetz
  und die Beitragsgruppenordnung, im Burgenland das Grundverkehrsgesetz, die Grundverkehrsverordnung und das Tourismusgesetz 2021, in Niederösterreich und Wien kein Treffer.
  Das heißt: **nicht gefunden, nicht „gibt es nicht“**. Die Gemeinden können sich unmittelbar auf § 16 Abs 1 Z 4 FAG 2024 stützen; ob eine Landesabgabe
  der Länder oder Gemeindeverordnungen bestehen, ist nicht geprüft (`Ergebnis.nichtGefunden`).
* **Tirol: Grundbetrag und geltender Wert.** Das Gesetz nennt Höchstbeträge von 280 bis 2.530 Euro; die Verordnung der Landesregierung LGBl. Nr. 85/2025
  setzt sie ab 1. 1. 2026 auf 309 bis 2.788 Euro. Die Mindestbeträge bleiben (115 bis 1.060 Euro). Eine Verordnung für 2027 ist im RIS am 7. 12. 2026 nicht kundgemacht;
  das Modell rechnet für 2027 mit dem Wert 2026 (`tirol_geltend_beide_fassungen`).
* **Salzburg: drei Stufen.** Gesetz (400 bis 2.500 Euro), Verordnung 2025 und 2026 (420 bis 2.625 Euro), Verordnung ab 2027 (441 bis 2.756 Euro). Bei den
  Neubauwohnungen im Leerstand sind die Beträge ab 2027 **nicht** das Doppelte der Beträge für sonstige Wohnungen (z. B. 100 m²: 2.205 Euro statt 2.206 Euro,
  `sbg_neubau_2027_nicht_doppelt`).
* **Kärnten: neues Gesetz ab 2027 mit höheren Höchstsätzen und kürzerer Schwelle.** 2026 steht im Gesetz der Grundbetrag (10 bis 55 Euro), geltend sind nach der Verordnung
  K-ZwaHV 11,80 bis 64,80 Euro; ab 2027 stehen 24 bis 130 Euro im Gesetz, und ein Leerstand von mehr als zwölf Wochen ohne Hauptwohnsitzmeldung genügt
  (`ktn_2027_hoeher`, `schwelle_ktn_2027`). Genau 90 m² fallen nach dem Wortlaut von § 8 Abs 1 des Gesetzes 2027 unter Z 3 („mehr als 60 m² bis 90 m²“) und unter Z 4 („ab 90 m²“); das Modell
  wendet den niedrigeren Höchstbetrag an (Lesart, `ktn_2027_neunzig_quadratmeter`).
* **Vorarlberg: nur Grundbetrag.** Die Beträge ändern sich jährlich mit dem VPI 2020 (§ 5 Abs 3), und die Landesregierung veröffentlicht die Kategorie der Gemeinde auf ihrer
  Homepage (§ 5 Abs 2); beides steht nicht im RIS-Landesrecht. Für den geltenden Wert antwortet das Modell mit `geltenderWertNichtGelesen`.
* **Steiermark: der Höchstbetrag wächst linear mit der Nutzfläche** („erhöht bzw. vermindert sich dieser Betrag entsprechend“): 10 Euro je m² (`stmk_linear`).
* **Tirol Leerstandsabgabe: der Höchstsatz hängt vom Basismietwert der Gemeinde ab,** den die Verordnung LGBl. Nr. 47/2025 enthält; das Modell nimmt ihn als Eingabe. Fehlt die Eingabe (`basismietwert = 0`), antwortet es mit `geltenderWertNichtGelesen`
  (`tirol_leerstand_ohne_basismietwert`), nicht mit einem Höchstbetrag von null.

**Annahmen:** (1) Beträge in Cent; Flächen in ganzen m² (die Gesetze sprechen von Nutzfläche, in Vorarlberg von Geschoßfläche). (2) `rahmen` gibt den Rahmen für die **Jahresabgabe**
(Kärnten und Tirol-Leerstand: Monatsbetrag mal `monate`); der Rahmen gilt für den Betrag der Gemeinde vor Abschlägen. (3) Tirol-Leerstand: der Höchstsatz je m² und Monat ist 30 v.H. des Basismietwerts,
kaufmännisch auf ganze Cent gerundet (§ 9 Abs 4 letzter Satz: „nötigenfalls auf ganze Cent kaufmännisch zu runden“). (4) Steiermark: lineare Skalierung auf ganze m²; Rundung nicht geregelt (bei ganzen m² entfällt sie).
(5) Kärnten 2027: die Abschläge für fehlende Ausstattung (10, 15 oder 20 %) und für die pauschalierte Aufenthaltsabgabe (25 %) beziehen sich jeweils auf den festgelegten Betrag (Lesart: Summe der Prozentsätze);
der Abzug wird abgerundet (der Wortlaut regelt keine Rundung). (6) `schuldner`: `none` als Dauer heißt „unbefristet überlassen“; Tirol-Leerstand: jede Überlassung macht den Inhaber zum Schuldner; Vorarlberg-Zweitwohnsitz, Salzburg- und Steiermark-Leerstand: vereinfachend der Eigentümer bzw. bei Überlassung der Inhaber
(Lesart, die Gesetze stellen feiner auf Nutzungsberechtigte, Mieter und Bauberechtigte ab). (7) `stmk_linear` ist eine Lesart: § 7 Abs 2 StZWAG nennt den Höchstbetrag für eine Bezugsgröße und lässt ihn „entsprechend“ wachsen oder sinken;
die Skalierung mit 10 Euro je m² folgt daraus, ist aber nicht ausdrücklich geregelt. (8) Kärnten bis 2026: § 4 Abs 2 K-ZWAG (alt) macht den Inhaber nur bei **entgeltlicher** Überlassung (länger als ein Jahr) zum Schuldner, bei unentgeltlicher Überlassung bleibt der Eigentümer Schuldner (§ 4 Abs 1); `schuldner` unterscheidet das nicht und
nimmt für jede Überlassung den Inhaber.

## Nicht modelliert

* Die Verordnungen der Gemeinden und die Begründung des Satzes (Verkehrswert, Belastung der Gemeinde), an der die Verordnungen scheitern können (VfGH V220/2025, V236/2025, V260/2022).
* Die Ausnahmen im Einzelnen, die Bemessung der Nutzfläche (Wandstärken, Keller, Balkone), die Aliquotierung im Jahr der Änderung, Fälligkeiten und Erklärungsfristen, Anzeigepflichten, Datenverarbeitung.
* Die Kürzung in Tirol und Salzburg bei gleichzeitiger Nächtigungs- oder Ferienwohnungsabgabe (Salzburg § 7 Abs 3: höchstens 50 %; Steiermark § 17 nur für 2022), die Mindestbeträge außerhalb Tirols (es gibt keine).
* Wohnwagen (Vorarlberg § 7: 127,40 Euro je Halbjahr; Kärnten: Wohnwagen sind ausgenommen).
* Die VPI-Anpassung in Vorarlberg und ab 2028 in Kärnten (Index nicht gelesen).
* Kärnten bis 31. 12. 2026: der Abschlag von je 10 vH der festgesetzten Beträge bei fehlender Zentralheizung, elektrischer Energieversorgung oder Wasserentnahmestelle (§ 7 Abs 4 K-ZWAG alt), die Haftung des Eigentümers (§ 4 Abs 3 und 4).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.LandesAbg.Wohnsitzabgaben

/-- Das Land (wie beim Wohnbauförderungsbeitrag, `WFBG.Wohnbaufoerderungsbeitrag.Land`). -/
abbrev Land := WFBG.Wohnbaufoerderungsbeitrag.Land

/-- Die Art der Abgabe: Zweitwohnsitz (Tirol: Freizeitwohnsitz) oder Leerstand. -/
inductive Art where
  /-- Zweitwohnsitz- bzw. Freizeitwohnsitzabgabe. -/
  | zweitwohnsitz
  /-- Leerstandsabgabe (Abgabe auf Wohnungen ohne Wohnsitz). -/
  | leerstand
  deriving DecidableEq, Repr

/-- Die Fassung: die am 7. Dezember 2026 geltende oder die ab 1. Jänner 2027 kundgemachte. -/
inductive Fassung where
  /-- Geltende Fassung am 7. Dezember 2026. -/
  | stichtag2026
  /-- Fassung ab 1. Jänner 2027 (Kärnten: neues Gesetz, Salzburg: neue Verordnung). -/
  | ab2027
  deriving DecidableEq, Repr

/-- Grundbetrag (Wortlaut des Gesetzes) oder geltender Wert (Verordnung der Landesregierung, Kundmachung, Index). -/
inductive Stufe where
  /-- Der im Landesgesetz genannte Betrag. -/
  | grundbetrag
  /-- Der geltende Wert nach Verordnung der Landesregierung. -/
  | geltend
  deriving DecidableEq, Repr

/-- Vorarlberg: Kategorie der Gemeinde nach dem Anteil der Wohnungen ohne Hauptwohnsitzmeldung (§ 5 Abs 1 lit a bis c). -/
inductive Kat where
  /-- Mehr als 30 % der Wohnungen ohne Hauptwohnsitzmeldung. -/
  | a
  /-- Mehr als 15 %. -/
  | b
  /-- Bis zu 15 %. -/
  | c
  deriving DecidableEq, Repr

/-- Die Wohnung: Nutzfläche in m², Kalendermonate der Abgabe, Neubau (Salzburg-Leerstand), Kategorie (Vorarlberg),
    Basismietwert in Cent je m² und Monat (Tirol-Leerstand, Eingabe aus der Verordnung der Landesregierung). -/
structure Wohnung where
  /-- Nutzfläche in ganzen m². -/
  nutzflaeche : Nat
  /-- Kalendermonate, für die die Abgabe anfällt (zwölf bei vollem Jahr). -/
  monate : Nat := 12
  /-- Neubauwohnung im Sinn von § 13 Abs 3 ZWAG (Salzburg). -/
  neubau : Bool := false
  /-- Kategorie der Gemeinde (Vorarlberg). -/
  kat : Kat := .c
  /-- Basismietwert der Gemeinde in Cent je m² und Monat (Tirol-Leerstand). -/
  basismietwert : Nat := 0
  deriving DecidableEq, Repr

/-- Der Rahmen für die Jahresabgabe in Cent. -/
structure Rahmen where
  /-- Mindestbetrag (nur Tirol-Freizeitwohnsitz, sonst null). -/
  min : Nat
  /-- Höchstbetrag. -/
  max : Nat
  deriving DecidableEq, Repr

/-- Das Ergebnis der Rahmenabfrage. -/
inductive Ergebnis where
  /-- Der Rahmen der Jahresabgabe in Cent. -/
  | rahmen (r : Rahmen)
  /-- Der geltende Wert steht nicht im gelesenen Landesrecht (Vorarlberg: VPI und Kategorie; Tirol-Leerstand: Basismietwert der Gemeinde nicht angegeben, `basismietwert = 0`). -/
  | geltenderWertNichtGelesen
  /-- Kein Landesgesetz gefunden: **nicht gefunden, nicht „gibt es nicht“**. -/
  | nichtGefunden
  deriving DecidableEq, Repr

/-- Die Stufe einer Nutzfläche: Anzahl der oberen Stufengrenzen, die unter der Fläche liegen
    (bei Grenzen `[30, 60, 90]` gehört 30 m² in Stufe 0, 31 m² in Stufe 1). -/
def stufe (grenzen : List Nat) (n : Nat) : Nat :=
  (grenzen.filter (fun g => g < n)).length

/-- Der Wert an Stelle `i` der Liste (null, wenn die Liste kürzer ist). -/
def wert (l : List Nat) (i : Nat) : Nat := l.getD i 0

/-- Tirol, § 4 Abs 3: Stufengrenzen der Nutzfläche in m². -/
def tirolGrenzen : List Nat := [30, 60, 90, 150, 200, 250]
/-- Tirol, § 4 Abs 3: Mindestbeträge in Cent je Stufe. -/
def tirolMin : List Nat := [11500, 23000, 34000, 49000, 68000, 88000, 106000]
/-- Tirol, § 4 Abs 3: Höchstbeträge des Gesetzes in Cent je Stufe (Grundbetrag). -/
def tirolMaxGrund : List Nat := [28000, 56000, 81000, 115000, 161000, 207000, 253000]
/-- Tirol, Verordnung LGBl. Nr. 85/2025 § 1: Höchstbeträge ab 1. 1. 2026 in Cent je Stufe (geltender Wert). -/
def tirolMaxGeltend : List Nat := [30900, 61700, 89300, 126700, 177400, 228100, 278800]

/-- Salzburg, § 7 Abs 2 und § 13 Abs 2: Stufengrenzen der Nutzfläche in m². -/
def sbgGrenzen : List Nat := [40, 70, 100, 130, 160, 190, 220]
/-- Salzburg, § 7 Abs 2: Höchstbeträge des Gesetzes in Cent (Grundbetrag, sonstige Wohnungen). -/
def sbgGrund : List Nat := [40000, 70000, 100000, 130000, 160000, 190000, 220000, 250000]
/-- Salzburg, Verordnung LGBl. Nr. 88/2024 § 1 und § 2: Beträge 2025 und 2026 in Cent (sonstige Wohnungen). -/
def sbg2026 : List Nat := [42000, 73500, 105000, 136500, 168000, 199500, 231000, 262500]
/-- Salzburg, Verordnung LGBl. Nr. 114/2026 § 1 und § 2: Beträge ab 2027 in Cent (sonstige Wohnungen). -/
def sbg2027 : List Nat := [44100, 77200, 110300, 143300, 176400, 209500, 242600, 275600]
/-- Salzburg, Verordnung LGBl. Nr. 114/2026 § 2: Beträge ab 2027 in Cent für Neubauwohnungen. -/
def sbg2027Neubau : List Nat := [88200, 154400, 220500, 286700, 352800, 419000, 485100, 551300]

/-- Vorarlberg, § 5 Abs 1: Höchstbetrag je m² Geschoßfläche und Jahr in Cent je Kategorie. -/
def vbgJeQm : Kat → Nat
  | .a => 1850
  | .b => 1410
  | .c => 820

/-- Vorarlberg, § 5 Abs 1: Höchstbetrag im Jahr in Cent je Kategorie. -/
def vbgJahr : Kat → Nat
  | .a => 277500
  | .b => 211500
  | .c => 123000

/-- Kärnten, § 7 Abs 2 K-ZWAG: Stufengrenzen in m² (bis 30, über 30 bis 60, über 60 bis 90, darüber).
    Das Gesetz 2027 verwendet dieselben Grenzen (§ 8 Abs 1, Lesart bei genau 90 m² siehe Befunde). -/
def ktnGrenzen : List Nat := [30, 60, 90]
/-- Kärnten, K-ZWAG § 7 Abs 2: Höchstsätze des Gesetzes je Monat in Cent (Grundbetrag, bis 31. 12. 2026). -/
def ktnGrund : List Nat := [1000, 2000, 3500, 5500]
/-- Kärnten, K-ZwaHV (RIS-Anmerkung zu § 7 Abs 2 K-ZWAG): Höchstsätze ab 21. 12. 2013 je Monat in Cent (geltend bis 31. 12. 2026). -/
def ktnGeltend2026 : List Nat := [1180, 2360, 4130, 6480]
/-- Kärnten, K-ZWAG 2027 § 8 Abs 1: Höchstsätze je Monat in Cent (ab 1. 1. 2027; Index erstmals im ersten Quartal 2028). -/
def ktn2027 : List Nat := [2400, 4700, 8300, 13000]

/-- Der Rahmen der Jahresabgabe in Cent nach Land, Art, Fassung und Stufe (Grundbetrag oder geltender Wert). -/
def rahmen (l : Land) (a : Art) (f : Fassung) (s : Stufe) (w : Wohnung) : Ergebnis :=
  match l, a with
  | .tirol, .zweitwohnsitz =>
      let i := stufe tirolGrenzen w.nutzflaeche
      .rahmen ⟨wert tirolMin i, wert (match s with | .grundbetrag => tirolMaxGrund | .geltend => tirolMaxGeltend) i⟩
  | .tirol, .leerstand =>
      if w.basismietwert = 0 then .geltenderWertNichtGelesen
      else .rahmen ⟨0, ((30 * w.basismietwert + 50) / 100) * w.nutzflaeche * w.monate⟩
  | .steiermark, _ => .rahmen ⟨0, 1000 * w.nutzflaeche⟩
  | .salzburg, art =>
      let i := stufe sbgGrenzen w.nutzflaeche
      let liste : List Nat :=
        match s, f, art, w.neubau with
        | .grundbetrag, _, .leerstand, true => (sbgGrund.map (· * 2))
        | .grundbetrag, _, _, _ => sbgGrund
        | .geltend, .stichtag2026, .leerstand, true => (sbg2026.map (· * 2))
        | .geltend, .stichtag2026, _, _ => sbg2026
        | .geltend, .ab2027, .leerstand, true => sbg2027Neubau
        | .geltend, .ab2027, _, _ => sbg2027
      .rahmen ⟨0, wert liste i⟩
  | .vorarlberg, _ =>
      match s with
      | .grundbetrag => .rahmen ⟨0, min (vbgJeQm w.kat * w.nutzflaeche) (vbgJahr w.kat)⟩
      | .geltend => .geltenderWertNichtGelesen
  | .kaernten, .zweitwohnsitz =>
      let i := stufe ktnGrenzen w.nutzflaeche
      let liste : List Nat :=
        match s, f with
        | _, .ab2027 => ktn2027
        | .grundbetrag, .stichtag2026 => ktnGrund
        | .geltend, .stichtag2026 => ktnGeltend2026
      .rahmen ⟨0, wert liste i * w.monate⟩
  | _, _ => .nichtGefunden

/-- Die Prüfung eines Satzes der Gemeinde gegen den Rahmen. -/
inductive Pruefung where
  /-- Der Betrag liegt im Rahmen. -/
  | innerhalb
  /-- Der Betrag liegt außerhalb des Rahmens (zu niedrig in Tirol, zu hoch überall). -/
  | ausserhalb
  /-- Der geltende Wert steht nicht im gelesenen Landesrecht. -/
  | geltenderWertNichtGelesen
  /-- Kein Landesgesetz gefunden. -/
  | nichtGefunden
  deriving DecidableEq, Repr

/-- Ein Jahresbetrag `betrag` (Cent) der Gemeinde gegen den Rahmen des Landes. -/
def pruefe (l : Land) (a : Art) (f : Fassung) (s : Stufe) (w : Wohnung) (betrag : Nat) : Pruefung :=
  match rahmen l a f s w with
  | .rahmen r => if r.min ≤ betrag ∧ betrag ≤ r.max then .innerhalb else .ausserhalb
  | .geltenderWertNichtGelesen => .geltenderWertNichtGelesen
  | .nichtGefunden => .nichtGefunden

/-- Die Schwelle in Wochen ohne Meldung, ab der (mehr als) die Abgabe anfällt, soweit das Gesetz sie in Wochen angibt.
    Gemeint ist je Land: Vorarlberg und Kärnten 2027 keine Hauptwohnsitzmeldung, Steiermark und Salzburg-Leerstand kein Wohnsitz gemeldet.
    Tirol-Leerstand (sechs Monate durchgehend) ist hier nicht abgebildet. -/
def schwelleWochen (l : Land) (a : Art) (f : Fassung) : Option Nat :=
  match l, a, f with
  | .vorarlberg, _, _ => some 26
  | .steiermark, .leerstand, _ => some 26
  | .salzburg, .leerstand, _ => some 26
  | .kaernten, .zweitwohnsitz, .ab2027 => some 12
  | _, _, _ => none

/-- Liegen `wochen` über der Schwelle des Landes? (`none`, wenn das Gesetz keine Wochenschwelle nennt: **nicht geregelt, nicht „nein“**.) -/
def ueberSchwelle (l : Land) (a : Art) (f : Fassung) (wochen : Nat) : Option Bool :=
  match schwelleWochen l a f with
  | some s => some (decide (s < wochen))
  | none => none

/-- Der Schuldner: Eigentümer oder (bei Überlassung) der Inhaber. -/
inductive Schuldner where
  /-- Der Eigentümer (Baurechtsberechtigte). -/
  | eigentuemer
  /-- Der Inhaber (Mieter, Pächter, Fruchtnießer). -/
  | inhaber
  deriving DecidableEq, Repr

/-- Länger als `grenze` Monate (`none` = unbefristet). -/
def laenger (m : Option Nat) (grenze : Nat) : Bool :=
  match m with
  | none => true
  | some k => decide (grenze < k)

/-- Mindestens `grenze` Monate (`none` = unbefristet). -/
def mindestens (m : Option Nat) (grenze : Nat) : Bool :=
  match m with
  | none => true
  | some k => decide (grenze ≤ k)

/-- Der Schuldner bei Überlassung der Wohnung für `m` Monate (`none` = unbefristet); `none` im Ergebnis: kein Gesetz gefunden. -/
def schuldner (l : Land) (a : Art) (m : Option Nat) : Option Schuldner :=
  match l, a with
  | .tirol, .zweitwohnsitz => some (if laenger m 12 then .inhaber else .eigentuemer)
  | .tirol, .leerstand => some .inhaber
  | .steiermark, .zweitwohnsitz => some (if mindestens m 6 then .inhaber else .eigentuemer)
  | .steiermark, .leerstand => some .eigentuemer
  | .salzburg, .zweitwohnsitz => some (if mindestens m 6 then .inhaber else .eigentuemer)
  | .salzburg, .leerstand => some .eigentuemer
  | .kaernten, .zweitwohnsitz => some (if laenger m 12 then .inhaber else .eigentuemer)
  | .vorarlberg, _ => some .eigentuemer
  | _, _ => none

/-- Kärnten 2027, § 8 Abs 3 und 4: Abschlag in Prozent bei `fehlende` fehlenden Ausstattungsmerkmalen (Zentralheizung, Strom, Wasser)
    und bei pauschalierter Aufenthaltsabgabe (Lesart: Summe der Prozentsätze). -/
def ktnAbschlagProzent (fehlende : Nat) (pauschale : Bool) : Nat :=
  (match fehlende with | 0 => 0 | 1 => 10 | 2 => 15 | _ => 20) + (if pauschale then 25 else 0)

/-- Der Betrag nach dem Abschlag (der Abschlag wird abgerundet, Rundung nicht geregelt). -/
def nachAbschlag (betrag prozent : Nat) : Nat := betrag - betrag * prozent / 100

/-- Tirol: Staffel des Gesetzes: bis 30 m² 115 bis 280 Euro, über 30 bis 60 m² 230 bis 560 Euro, über 250 m² 1.060 bis 2.530 Euro. -/
theorem tirol_staffel :
    rahmen .tirol .zweitwohnsitz .stichtag2026 .grundbetrag ⟨30, 12, false, .c, 0⟩ = .rahmen ⟨11500, 28000⟩ ∧
    rahmen .tirol .zweitwohnsitz .stichtag2026 .grundbetrag ⟨31, 12, false, .c, 0⟩ = .rahmen ⟨23000, 56000⟩ ∧
    rahmen .tirol .zweitwohnsitz .stichtag2026 .grundbetrag ⟨100, 12, false, .c, 0⟩ = .rahmen ⟨49000, 115000⟩ ∧
    rahmen .tirol .zweitwohnsitz .stichtag2026 .grundbetrag ⟨251, 12, false, .c, 0⟩ = .rahmen ⟨106000, 253000⟩ := by decide

/-- Tirol: Der geltende Höchstbetrag (Verordnung LGBl. Nr. 85/2025) liegt über dem Grundbetrag des Gesetzes, der Mindestbetrag bleibt;
    das gilt im Modell für beide Fassungen (eine Verordnung für 2027 ist nicht kundgemacht). -/
theorem tirol_geltend_beide_fassungen :
    rahmen .tirol .zweitwohnsitz .stichtag2026 .geltend ⟨30, 12, false, .c, 0⟩ = .rahmen ⟨11500, 30900⟩ ∧
    rahmen .tirol .zweitwohnsitz .ab2027 .geltend ⟨30, 12, false, .c, 0⟩ = .rahmen ⟨11500, 30900⟩ ∧
    rahmen .tirol .zweitwohnsitz .stichtag2026 .geltend ⟨251, 12, false, .c, 0⟩ = .rahmen ⟨106000, 278800⟩ := by decide

/-- Tirol, Leerstand: Bei einem Basismietwert von 10 Euro je m² (1000 Cent) beträgt der Höchstsatz 3 Euro je m² und Monat;
    für 65 m² und zwölf Monate 2.340 Euro. -/
theorem tirol_leerstand_dreissig_prozent :
    rahmen .tirol .leerstand .stichtag2026 .geltend ⟨65, 12, false, .c, 1000⟩ = .rahmen ⟨0, 234000⟩ := by decide

/-- Tirol: Ein Satz unter dem Mindestbetrag ist unzulässig, ebenso einer über dem Höchstbetrag (Grundbetrag 280 Euro, geltend 309 Euro). -/
theorem tirol_pruefung :
    pruefe .tirol .zweitwohnsitz .stichtag2026 .grundbetrag ⟨30, 12, false, .c, 0⟩ 11499 = .ausserhalb ∧
    pruefe .tirol .zweitwohnsitz .stichtag2026 .grundbetrag ⟨30, 12, false, .c, 0⟩ 11500 = .innerhalb ∧
    pruefe .tirol .zweitwohnsitz .stichtag2026 .grundbetrag ⟨30, 12, false, .c, 0⟩ 28000 = .innerhalb ∧
    pruefe .tirol .zweitwohnsitz .stichtag2026 .grundbetrag ⟨30, 12, false, .c, 0⟩ 28001 = .ausserhalb ∧
    pruefe .tirol .zweitwohnsitz .stichtag2026 .geltend ⟨30, 12, false, .c, 0⟩ 28001 = .innerhalb ∧
    pruefe .tirol .zweitwohnsitz .stichtag2026 .geltend ⟨30, 12, false, .c, 0⟩ 30901 = .ausserhalb := by decide

/-- Steiermark: Der Höchstbetrag wächst linear mit der Nutzfläche, 1000 Euro je 100 m²: 10 Euro je m². -/
theorem stmk_linear :
    rahmen .steiermark .zweitwohnsitz .stichtag2026 .grundbetrag ⟨100, 12, false, .c, 0⟩ = .rahmen ⟨0, 100000⟩ ∧
    rahmen .steiermark .leerstand .ab2027 .geltend ⟨150, 12, false, .c, 0⟩ = .rahmen ⟨0, 150000⟩ ∧
    pruefe .steiermark .zweitwohnsitz .stichtag2026 .grundbetrag ⟨100, 12, false, .c, 0⟩ 100001 = .ausserhalb := by decide

/-- Salzburg, Zweitwohnsitz, 40 m²: Gesetz 400 Euro, Verordnung 2026 420 Euro, Verordnung ab 2027 441 Euro; über 220 m²: 2.500, 2.625 und 2.756 Euro. -/
theorem sbg_drei_stufen :
    rahmen .salzburg .zweitwohnsitz .stichtag2026 .grundbetrag ⟨40, 12, false, .c, 0⟩ = .rahmen ⟨0, 40000⟩ ∧
    rahmen .salzburg .zweitwohnsitz .stichtag2026 .geltend ⟨40, 12, false, .c, 0⟩ = .rahmen ⟨0, 42000⟩ ∧
    rahmen .salzburg .zweitwohnsitz .ab2027 .geltend ⟨40, 12, false, .c, 0⟩ = .rahmen ⟨0, 44100⟩ ∧
    rahmen .salzburg .zweitwohnsitz .stichtag2026 .grundbetrag ⟨221, 12, false, .c, 0⟩ = .rahmen ⟨0, 250000⟩ ∧
    rahmen .salzburg .zweitwohnsitz .stichtag2026 .geltend ⟨221, 12, false, .c, 0⟩ = .rahmen ⟨0, 262500⟩ ∧
    rahmen .salzburg .zweitwohnsitz .ab2027 .geltend ⟨221, 12, false, .c, 0⟩ = .rahmen ⟨0, 275600⟩ := by decide

/-- Salzburg, Leerstand, Neubauwohnung: das Doppelte (Gesetz und Verordnung 2026), ab 2027 laut Verordnung nicht überall das Doppelte:
    100 m² sonstige Wohnung 1.103 Euro, Neubau 2.205 Euro und nicht 2.206 Euro. -/
theorem sbg_neubau_2027_nicht_doppelt :
    rahmen .salzburg .leerstand .stichtag2026 .geltend ⟨100, 12, true, .c, 0⟩ = .rahmen ⟨0, 210000⟩ ∧
    rahmen .salzburg .leerstand .ab2027 .geltend ⟨100, 12, false, .c, 0⟩ = .rahmen ⟨0, 110300⟩ ∧
    rahmen .salzburg .leerstand .ab2027 .geltend ⟨100, 12, true, .c, 0⟩ = .rahmen ⟨0, 220500⟩ ∧
    220500 ≠ 2 * 110300 := by decide

/-- Vorarlberg: 150 m² in einer Gemeinde der Kategorie a: 18,50 Euro je m² ergeben 2.775 Euro, genau der Jahreshöchstbetrag;
    ab 151 m² begrenzt der Jahreshöchstbetrag; 50 m² in Kategorie c: 410 Euro. Der geltende Wert (VPI) ist nicht gelesen. -/
theorem vbg_hoechstbetrag :
    rahmen .vorarlberg .zweitwohnsitz .stichtag2026 .grundbetrag ⟨150, 12, false, .a, 0⟩ = .rahmen ⟨0, 277500⟩ ∧
    rahmen .vorarlberg .zweitwohnsitz .stichtag2026 .grundbetrag ⟨200, 12, false, .a, 0⟩ = .rahmen ⟨0, 277500⟩ ∧
    rahmen .vorarlberg .zweitwohnsitz .stichtag2026 .grundbetrag ⟨50, 12, false, .c, 0⟩ = .rahmen ⟨0, 41000⟩ ∧
    rahmen .vorarlberg .zweitwohnsitz .stichtag2026 .geltend ⟨150, 12, false, .a, 0⟩ = .geltenderWertNichtGelesen := by decide

/-- Kärnten 2026: 30 m² zwölf Monate: Gesetz 120 Euro, geltend (K-ZwaHV) 141,60 Euro; 2027: 288 Euro. -/
theorem ktn_2026_und_2027 :
    rahmen .kaernten .zweitwohnsitz .stichtag2026 .grundbetrag ⟨30, 12, false, .c, 0⟩ = .rahmen ⟨0, 12000⟩ ∧
    rahmen .kaernten .zweitwohnsitz .stichtag2026 .geltend ⟨30, 12, false, .c, 0⟩ = .rahmen ⟨0, 14160⟩ ∧
    rahmen .kaernten .zweitwohnsitz .ab2027 .geltend ⟨30, 12, false, .c, 0⟩ = .rahmen ⟨0, 28800⟩ := by decide

/-- Kärnten: Die Höchstsätze 2027 liegen in jeder Stufe über dem geltenden Wert 2026 (Stufen 1 bis 4, je Monat). -/
theorem ktn_2027_hoeher :
    (List.zip ktnGeltend2026 ktn2027).all (fun p => decide (p.1 < p.2)) = true := by decide

/-- Kärnten 2027: Genau 90 m² fallen unter Z 3 und Z 4; das Modell wendet den niedrigeren Höchstsatz (83 Euro) an, ab 91 m² gelten 130 Euro. -/
theorem ktn_2027_neunzig_quadratmeter :
    rahmen .kaernten .zweitwohnsitz .ab2027 .geltend ⟨90, 1, false, .c, 0⟩ = .rahmen ⟨0, 8300⟩ ∧
    rahmen .kaernten .zweitwohnsitz .ab2027 .geltend ⟨91, 1, false, .c, 0⟩ = .rahmen ⟨0, 13000⟩ := by decide

/-- Kärnten kennt im Wortlaut keine Leerstandsabgabe; Burgenland, Niederösterreich, Oberösterreich und Wien: kein Gesetz gefunden. -/
theorem nicht_gefunden (a : Art) (f : Fassung) (s : Stufe) (w : Wohnung) :
    rahmen .kaernten .leerstand f s w = .nichtGefunden ∧ rahmen .burgenland a f s w = .nichtGefunden ∧
    rahmen .niederoesterreich a f s w = .nichtGefunden ∧ rahmen .oberoesterreich a f s w = .nichtGefunden ∧
    rahmen .wien a f s w = .nichtGefunden := by
  cases a <;> simp [rahmen]

/-- Schwellen: Vorarlberg 26 Wochen, Kärnten 2027 zwölf Wochen; Kärnten 2026 hat keine Wochenschwelle im Gesetz (`none`, nicht „nein“). -/
theorem schwelle_ktn_2027 :
    ueberSchwelle .vorarlberg .zweitwohnsitz .stichtag2026 26 = some false ∧ ueberSchwelle .vorarlberg .zweitwohnsitz .stichtag2026 27 = some true ∧
    ueberSchwelle .kaernten .zweitwohnsitz .ab2027 12 = some false ∧ ueberSchwelle .kaernten .zweitwohnsitz .ab2027 13 = some true ∧
    ueberSchwelle .kaernten .zweitwohnsitz .stichtag2026 52 = none ∧ ueberSchwelle .steiermark .leerstand .ab2027 27 = some true := by decide

/-- Tirol-Leerstand: ohne Angabe des Basismietwerts (`basismietwert = 0`) liefert das Modell keinen Rahmen, statt eines Höchstbetrags von null. -/
theorem tirol_leerstand_ohne_basismietwert :
    rahmen .tirol .leerstand .stichtag2026 .geltend ⟨65, 12, false, .c, 0⟩ = .geltenderWertNichtGelesen ∧
    pruefe .tirol .leerstand .stichtag2026 .geltend ⟨65, 12, false, .c, 0⟩ 100 = .geltenderWertNichtGelesen := by decide

/-- Schuldner: Tirol Inhaber erst bei Überlassung für länger als zwölf Monate, Steiermark und Salzburg ab sechs Monaten, unbefristet immer. -/
theorem schuldner_ueberlassung :
    schuldner .tirol .zweitwohnsitz (some 12) = some .eigentuemer ∧ schuldner .tirol .zweitwohnsitz (some 13) = some .inhaber ∧
    schuldner .steiermark .zweitwohnsitz (some 5) = some .eigentuemer ∧ schuldner .steiermark .zweitwohnsitz (some 6) = some .inhaber ∧
    schuldner .salzburg .zweitwohnsitz none = some .inhaber ∧ schuldner .steiermark .leerstand none = some .eigentuemer ∧
    schuldner .wien .zweitwohnsitz none = none := by decide

/-- Kärnten 2027: Ein fehlendes Ausstattungsmerkmal und pauschalierte Aufenthaltsabgabe geben 35 % Abschlag: 24 Euro werden 15,60 Euro. -/
theorem ktn_abschlag :
    ktnAbschlagProzent 1 true = 35 ∧ nachAbschlag 2400 35 = 1560 ∧ ktnAbschlagProzent 3 false = 20 ∧
    ktnAbschlagProzent 0 false = 0 := by decide

/-- Ausgewiesen (Definitionssatz): Kein Landesgesetz ist für Wien kein Beleg, dass es keine Abgabe gibt; das Modell sagt nur `nichtGefunden`. -/
theorem wien_nichtGefunden_ausgewiesen (a : Art) (f : Fassung) (s : Stufe) (w : Wohnung) :
    rahmen .wien a f s w = .nichtGefunden := by
  cases a <;> rfl

end AustrianLawLean.LandesAbg.Wohnsitzabgaben
