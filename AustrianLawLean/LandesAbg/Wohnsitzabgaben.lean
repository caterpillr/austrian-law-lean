import AustrianLawLean.WFBG.Wohnbaufoerderungsbeitrag

/-!
# Zweitwohnsitz-, Freizeitwohnsitz- und Leerstandsabgaben der Gemeinden (Landesrecht, Rahmen)

Fassung: RIS, Landesrecht in der geltenden Fassung am 7. Dezember 2026, CC BY 4.0 (Abruf mit
`ris.py gesetz ... --land ... --datum 2026-12-07`). Die Fassung ab 1. Jänner 2027 (Abruf mit `--datum 2027-01-01`) ist
bei Tirol, Steiermark, Salzburg und Vorarlberg gleich (gleiche Dokumente, gleiche Inkrafttretensdaten); **Kärnten
wechselt zum 1. 1. 2027 das Gesetz** (K-ZWAG außer Kraft, Kärntner Zweitwohnungsabgabegesetz 2027, LGBl. Nr. 40/2026),
und die Salzburger Höchstbeträge ändern sich durch eine Verordnung (LGBl. Nr. 114/2026). Beides ist als `Fassung` modelliert.

Einordnung als Gemeindeabgaben: § 16 Abs 1 Z 4 und Z 4a FAG 2024 (Zweitwohnsitzabgaben und Abgaben auf Wohnungsleerstände
als ausschließliche Gemeindeabgaben, `NOR40261443`), § 8 Abs 5 F-VG 1948: Das **Höchstausmaß** muss im Landesgesetz stehen.
Deshalb liegt der Rahmen im Landesgesetz oder (wo das Gesetz es zulässt) in einer Verordnung der Landesregierung; den
Satz setzt der Gemeinderat durch Verordnung fest. Das Modell gibt daher den **Rahmen** an und prüft einen Satz der
Gemeinde (Eingabe) gegen ihn. Die Verordnungen der Gemeinden sind nicht gelesen.

| Land | Gesetz | RIS-Dokumente der gelesenen Bestimmungen |
|---|---|---|
| Tirol | Freizeitwohnsitz- und Leerstandsabgabegesetz (TFLAG), §§ 1 bis 10; Verordnung LGBl. Nr. 85/2025 (Höchstbeträge) | `LTI40055435`, `LTI40048097`, `LTI40048098`, `LTI40048099`, `LTI40051374`, `LTI40052278`, `LTI40052279`, `LTI40052280`, `LTI40055436`, `LTI40052282`; Verordnung § 1 `LTI40053571` |
| Steiermark | Zweitwohnsitz- und Wohnungsleerstandsabgabegesetz (StZWAG), §§ 1 bis 12 | `LST40029464` bis `LST40029475` (`LST40029466` Gegenstand, `LST40029467` Ausnahmen, `LST40029468` Pflichtige, `LST40029470` Höhe, `LST40029471` Leerstand, `LST40029475` Höhe) |
| Salzburg | Zweitwohnsitz- und Wohnungsleerstandsabgabengesetz (ZWAG), §§ 1 bis 14; Verordnungen LGBl. Nr. 88/2024 und 114/2026 | `LSB40026209`, `LSB40026211`, `LSB40026212`, `LSB40026213`, `LSB40026215`, `LSB40027832`, `LSB40026217`, `LSB40026218`, `LSB40026219`, `LSB40026221`; `LSB40028685`, `LSB40028686` (bis 31. 12. 2026), `LSB40032063`, `LSB40032064` (ab 1. 1. 2027) |
| Vorarlberg | Zweitwohnungsabgabegesetz (ZAG), §§ 1 bis 7 | `LVB40043709`, `LVB40043984`, `LVB40043711`, `LVB40043712`, `LVB40043985`, `LVB40043714`, `LVB40043986` |
| Kärnten | K-ZWAG (bis 31. 12. 2026), §§ 1 bis 7; K-ZwaHV LGBl. Nr. 87/2013; Zweitwohnungsabgabegesetz 2027 (K-ZWAG 2027), §§ 1 bis 8 und 12 | `LKT40004687`, `LKT40004688`, `LKT40004689`, `LKT40009630`, `LKT40004692`, `LKT40004693`, `LKT40004694`, `LKT40017634`; `LKT40021111`, `LKT40021112`, `LKT40021113`, `LKT40021114`, `LKT40021115`, `LKT40021116`, `LKT40021117`, `LKT40021118`, `LKT40021122` |
| Burgenland, Niederösterreich, Oberösterreich, Wien | **kein eigenes Zweitwohnsitz- oder Leerstandsabgabengesetz gefunden** (siehe Befunde; Oberösterreich und Burgenland kennen Abgaben auf Ferienwohnungen in den Tourismusgesetzen) | – |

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
* **Tirol, § 4 Abs 3 (`LTI40048099`):** „Die Höhe der jährlichen Abgabe ist abhängig von der Nutzfläche des Freizeitwohnsitzes mit Verordnung des Gemeinderates festzulegen“,
  die Stufen „a) bis 30 m 2“, „b) von mehr als 30 m 2 bis 60 m 2“ bis „g) von mehr als 250 m 2“. § 4 Abs 4: Die Landesregierung hat die Höchstbeträge
  „durch Verordnung entsprechend anzupassen, sobald sich der von der Bundesanstalt Statistik Austria jeweils verlautbarte aktuelle Verbraucherpreisindex oder der an
  dessen Stelle tretende Index um mehr als 10 v.H. geändert hat“; „Die Beträge sind nötigenfalls auf ganze Euro kaufmännisch zu runden.“ Verordnung LGBl. Nr. 85/2025
  § 1 (`LTI40053571`): „a) bis 30 m 2 mit 309,- Euro, b) von mehr als 30 m 2 bis 60 m 2 mit 617,- Euro“ … „g) von mehr als 250 m 2 mit 2.788,- Euro“ (einen Faktor nennt
  die Verordnung nicht). § 9 Abs 4 (`LTI40055436`): „Die Höhe der monatlichen Abgabe kann mit Verordnung des Gemeinderates pro Quadratmeter Nutzfläche einheitlich für alle Kategorien mit bis zu 30 v.H. der für die jeweilige Gemeinde mit Verordnung nach Abs. 3 erlassenen Basismietwerte festgelegt werden.“
* **Steiermark, § 7 Abs 2 (`LST40029470`):** „Die Höhe der Abgabe für eine Wohnung mit 100 m² Nutzfläche darf im Kalenderjahr 1000 Euro nicht überschreiten. Für größere bzw. kleinere Wohnungen erhöht bzw. vermindert sich dieser Betrag entsprechend.“ § 8 (`LST40029471`): „an denen nach den Daten des Zentralen Melderegisters mehr als 26 Kalenderwochen im Jahr weder eine Meldung als Hauptwohnsitz noch als sonstiger Wohnsitz vorliegt“.
* **Salzburg, § 7 Abs 4 (`LSB40026215`):** Die Höchstbeträge sind anzupassen, „sobald sich der von der Bundesanstalt Statistik Austria jeweils verlautbarte aktuelle Verbraucherpreisindex oder der an dessen Stelle tretende Index um mehr als 5 % geändert hat“;
  „Die Beträge können dabei auf ganze Euro kaufmännisch gerundet werden.“ § 13 Abs 4 (`LSB40026221`): „§ 7 Abs 4 gilt sinngemäß.“ Die Verordnungen LGBl. Nr. 88/2024 und
  114/2026 nennen nur die Beträge (`LSB40028685`, `LSB40028686`, `LSB40032063`, `LSB40032064`), keinen Faktor.
* **Vorarlberg, § 5 Abs 1 (`LVB40043985`):** „in Gemeinden, in denen bei mehr als 30 % der Wohnungen keine Meldung als Hauptwohnsitz vorliegt, höchstens 18,50 Euro betragen“;
  „Zusätzlich zu den in den lit. a bis c genannten Höchstsätzen gelten folgende Höchstbeträge im Jahr: 2.775,00 Euro (in Gemeinden gemäß lit. a), 2.115,00 Euro (in Gemeinden gemäß lit. b) und 1.230,00 Euro (in Gemeinden gemäß lit. c).“
* **Kärnten 2027, § 2 (`LKT40021112`):** Eine Zweitwohnung liegt vor, „wenn für eine Wohnung in Summe mehr als zwölf Wochen im Abgabenzeitraum keine Meldung als Hauptwohnsitz nach den Daten des Zentralen Melderegisters vorliegt“. § 8 Abs 1 (`LKT40021118`): „Die Höhe der Abgabe darf pro Monat nicht übersteigen“. Kärnten bis 2026, § 7 Abs 2 (`LKT40004694`): „a) bei Wohnungen mit einer Nutzfläche bis 30 m2 10 Euro, b) bei Wohnungen mit einer Nutzfläche von mehr als 30 m2 bis 60 m2 20 Euro, c) bei Wohnungen mit einer Nutzfläche von mehr als 60 m2 bis 90 m2 35 Euro und d) bei Wohnungen mit einer Nutzfläche von mehr als 90 m2 55 Euro“;
  § 7 Abs 3: „Die sich so ergebende Höhe der Abgabenhöchstbeträge ist auf zehn Cent aufzurunden oder abzurunden, wobei Beträge über 5 Cent aufzurunden anderenfalls abzurunden sind.“ (gleicher Wortlaut in der Fassung vom 17. 12. 2013, dem Tag der K-ZwaHV);
  Anmerkung zu § 7 Abs 2: „Ab 21.12.2013 gelten folgende Höchstsätze: Statt 10 Euro 11,80 Euro, statt 20 Euro 23,60 Euro, statt 35 Euro 41,30 Euro und statt 55 Euro 64,80 Euro“.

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

* **Kein eigenes Zweitwohnsitz- oder Leerstandsabgabengesetz gefunden für Burgenland, Niederösterreich, Oberösterreich und Wien.** Suche im RIS (Landesrecht, geltende Fassung am
  7. Dezember 2026) nach den Suchworten „Zweitwohnsitz“, „Freizeitwohnsitz“, „Leerstandsabgabe“ und „Ferienwohnung“: in Oberösterreich nur das Grundverkehrsgesetz
  und die Beitragsgruppenordnung, im Burgenland das Grundverkehrsgesetz, die Grundverkehrsverordnung und das Tourismusgesetz 2021, in Niederösterreich und Wien kein Treffer.
  Diese Suche übersah die Freizeitwohnungspauschale des Oö. Tourismusgesetzes 2018 (§§ 54 bis 57) und den Tourismusbeitrag für Ferienwohnungen im Burgenland (§ 22):
  beide modelliert `AustrianLawLean/TourismusAbg/Ferienwohnungen.lean` (26. 12. 2026). Die Funktionen dieses Moduls antworten für diese Länder weiterhin `nichtGefunden`, weil sie nur Zweitwohnsitz- und Leerstandsabgaben rechnen.
  Das heißt: **nicht gefunden, nicht „gibt es nicht“**. § 16 Abs 1 Z 4 FAG 2024 ordnet Zweitwohnsitzabgaben nur als Gemeindeabgaben ein; das freie Beschlussrecht der Gemeinden in § 17 Abs 3 nennt sie nicht (Lesart: ohne Landesgesetz kann die Gemeinde sie nicht selbst beschließen). Ob eine Landesabgabe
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
* **Tirol Leerstandsabgabe: der Höchstsatz hängt vom Basismietwert der Gemeinde ab,** den die Verordnung LGBl. Nr. 47/2025 enthält; das Modell nimmt ihn als Eingabe (`Option Nat`). Fehlt die Eingabe (`basismietwert = none`; Pflichtfeld ohne Voreinstellung), antwortet es mit `geltenderWertNichtGelesen`
  (`tirol_leerstand_ohne_basismietwert`), nicht mit einem Höchstbetrag von null.

* **Vertiefung: Stufen für jede Fläche (`tirol_stufen`, `sbg_stufen`, `ktn_stufen`).** Das Modell zählt die Stufengrenzen unter der Nutzfläche; für jede Fläche
  ergibt das genau die Zeile der Tabelle im Gesetz (Tirol: „bis 30 m 2“, „von mehr als 30 m 2 bis 60 m 2“ …). Jede Grenzfläche (30, 60, 90 m² usw.) gehört zur unteren Zeile,
  die nächste ganze Fläche zur oberen (`tirol_grenzen_beidseitig`, `sbg_grenzen_beidseitig`, `ktn_grenzen_beidseitig`).
* **Eine größere Wohnung hat nie einen niedrigeren Rahmen (`rahmen_monoton`),** für jedes Land, für das das Modell einen Rahmen liefert, jede Art, Fassung und Stufe. Daraus folgt: Ein Jahresbetrag, der für
  eine Wohnung im Rahmen liegt, liegt es für jede größere auch (`innerhalb_bleibt_ausser_tirol`), **außer in Tirol**, wo der Mindestbetrag mitwächst: 200 Euro sind für
  30 m² zulässig, für 31 m² nicht mehr (`tirol_mindestbetrag_steigt`).
* **Vorarlberg: Der Jahreshöchstbetrag wirkt wie eine Flächengrenze von 150 m² (`vbg_deckel_150`).** In allen drei Kategorien ist er genau das 150-Fache des Satzes je
  m² (2.775 = 150 · 18,50; 2.115 = 150 · 14,10; 1.230 = 150 · 8,20 Euro); ab 150 m² Geschoßfläche steigt der Höchstbetrag nicht mehr (Beträge des Gesetzes; die
  indexierten Beträge nach § 5 Abs 3 sind nicht gelesen).
* **Die Anpassungsverordnungen, nachgerechnet (Lesart: ein Faktor je Verordnung; die Indexwerte sind nicht gelesen, sie stehen nicht im RIS).** Tirol (LGBl. Nr.
  85/2025): alle sieben Höchstbeträge sind die Beträge des Gesetzes mal 1,102, kaufmännisch auf ganze Euro gerundet; in Promille passt nur dieser Faktor
  (`tirol_vo_faktor`, `tirol_vo_faktor_eindeutig`, `tirol_vo_faktor_nachbarn`). Salzburg: Die Beträge der Verordnung ab 2025 sind genau das 1,05-Fache der Beträge des Gesetzes (ohne
  Rundung), die ab 2027 sind die Beträge ab 2025 noch einmal mal 1,05, kaufmännisch gerundet, auf vier Kommastellen eindeutig (`sbg_vo_fuenf_prozent`,
  `sbg_vo_faktor_eindeutig`); 5 % ist zugleich die Schwelle, deren Überschreiten § 7 Abs 4 ZWAG für eine Anpassung verlangt („um mehr als 5 %“).
  Gerundete Beträge legen den Faktor nur auf ein Intervall fest (ab 2027 von 1,05 bis knapp 1,0501), „genau 5 %“ ist daher eine Aussage auf vier Kommastellen. Weil die Spalte der Neubauwohnungen
  für sich gerundet ist, weicht sie vom Doppelten um bis zu einen Euro ab, **in beide Richtungen** (2.205 statt 2.206 Euro bei 70 bis 100 m², 2.867 statt 2.866 Euro
  bei 100 bis 130 m², `sbg_neubau_rundung`). Kärnten (K-ZwaHV 2013): Die vier Höchstsätze passen mit der Rundung des § 7 Abs 3 K-ZWAG auf zehn Cent zu einem
  gemeinsamen Faktor, in Promille nur zu 1,179, nicht zu 1,18 (damit wären es 64,90 statt 64,80 Euro; `ktn_vo_faktor`, `ktn_vo_faktor_eindeutig`).

**Annahmen:** (1) Beträge in Cent; Flächen in ganzen m² (die Gesetze sprechen von Nutzfläche, in Vorarlberg von Geschoßfläche). (2) `rahmen` gibt den Rahmen für die **Jahresabgabe**
(Kärnten und Tirol-Leerstand: Monatsbetrag mal `monate`); der Rahmen gilt für den Betrag der Gemeinde vor Abschlägen. (3) Tirol-Leerstand: der Höchstsatz je m² und Monat ist 30 v.H. des Basismietwerts,
kaufmännisch auf ganze Cent gerundet (§ 9 Abs 4 letzter Satz: „nötigenfalls auf ganze Cent kaufmännisch zu runden“). (4) Steiermark: lineare Skalierung auf ganze m²; Rundung nicht geregelt (bei ganzen m² entfällt sie).
(5) Kärnten 2027: die Abschläge für fehlende Ausstattung (10, 15 oder 20 %) und für die pauschalierte Aufenthaltsabgabe (25 %) beziehen sich jeweils auf den festgelegten Betrag (Lesart: Summe der Prozentsätze);
der Abzug wird abgerundet (der Wortlaut regelt keine Rundung). (6) `schuldner`: `none` als Dauer heißt „unbefristet überlassen“; Tirol-Leerstand: jede Überlassung macht den Inhaber zum Schuldner; Vorarlberg-Zweitwohnsitz, Salzburg- und Steiermark-Leerstand: vereinfachend der Eigentümer bzw. bei Überlassung der Inhaber
(Lesart, die Gesetze stellen feiner auf Nutzungsberechtigte, Mieter und Bauberechtigte ab). (7) `stmk_linear` ist eine Lesart: § 7 Abs 2 StZWAG nennt den Höchstbetrag für eine Bezugsgröße und lässt ihn „entsprechend“ wachsen oder sinken;
die Skalierung mit 10 Euro je m² folgt daraus, ist aber nicht ausdrücklich geregelt. (8) Kärnten bis 2026: § 4 Abs 2 K-ZWAG (alt) macht den Inhaber nur bei **entgeltlicher** Überlassung (länger als ein Jahr) zum Schuldner, bei unentgeltlicher Überlassung bleibt der Eigentümer Schuldner (§ 4 Abs 1); `schuldner` unterscheidet das nicht und
nimmt für jede Überlassung den Inhaber.
(9) Anpassungsverordnungen (`anpassenEuro`, `anpassenZehnCentKtn`): Lesart, dass alle Beträge einer Verordnung mit demselben Faktor aus den vorigen Beträgen entstehen
(„entsprechend anzupassen“); der Faktor steht in keiner der gelesenen Verordnungen. Bei Kärnten heißt „Beträge über 5 Cent“: ein Rest über volle zehn Cent von mehr als
5 Cent, auch mit Bruchteilen eines Cents; genau 5 Cent werden abgerundet (`ktn_rundung_grenze`).

## Nicht modelliert

* Die Verordnungen der Gemeinden und die Begründung des Satzes (Verkehrswert, Belastung der Gemeinde), an der die Verordnungen scheitern können (VfGH V220/2025, V236/2025, V260/2022).
* Die Ausnahmen im Einzelnen, die Bemessung der Nutzfläche (Wandstärken, Keller, Balkone), die Aliquotierung im Jahr der Änderung, Fälligkeiten und Erklärungsfristen, Anzeigepflichten, Datenverarbeitung.
* Die Kürzung in Tirol und Salzburg bei gleichzeitiger Nächtigungs- oder Ferienwohnungsabgabe (Salzburg § 7 Abs 3: höchstens 50 %; Steiermark § 17 nur für 2022), die Mindestbeträge außerhalb Tirols (es gibt keine).
* Wohnwagen (Vorarlberg § 7: 127,40 Euro je Halbjahr; Kärnten: Wohnwagen sind ausgenommen).
* Die VPI-Anpassung in Vorarlberg und ab 2028 in Kärnten (Index nicht gelesen).
* Kärnten bis 31. 12. 2026: der Abschlag von je 10 vH der festgesetzten Beträge bei fehlender Zentralheizung, elektrischer Energieversorgung oder Wasserentnahmestelle (§ 7 Abs 4 K-ZWAG alt), die Haftung des Eigentümers (§ 4 Abs 3 und 4).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Zweitwohnsitz-, Freizeitwohnsitz- und Leerstandsabgaben nach den Landesgesetzen von Kärnten (K-ZWAG bis 2026, K-ZWAG 2027 ab 1. 1. 2027), Salzburg, Steiermark, Tirol und Vorarlberg: Rahmen (Höchstbetrag nach Nutzfläche oder Geschoßfläche) mit Grundbetrag und geltendem Wert getrennt (Tiroler Verordnung LGBl. Nr. 85/2025, Salzburger Verordnungen 2025/2026 und ab 2027, Kärntner Höchstsatzverordnung), Schwelle der Leerstandstage (`none` statt „nein“, wo das Gesetz keine Wochenschwelle nennt), Schuldner bei Überlassung, Kärntner Abschläge; Burgenland, Niederösterreich, Oberösterreich und Wien: kein eigenes Gesetz gefunden (nicht „gibt es nicht“; Ferienwohnungen: `TourismusAbg/Ferienwohnungen.lean`); VfGH V220/2025, V236/2025, V260/2022 | `tirol_staffel`, `tirol_geltend_beide_fassungen`, `tirol_leerstand_dreissig_prozent`, `tirol_leerstand_ohne_basismietwert`, `tirol_pruefung`, `stmk_linear`, `sbg_drei_stufen`, `sbg_neubau_2027_nicht_doppelt`, `vbg_hoechstbetrag`, `ktn_2026_und_2027`, `ktn_2027_hoeher`, `ktn_2027_neunzig_quadratmeter`, `nicht_gefunden`, `schwelle_ktn_2027`, `schuldner_ueberlassung`, `ktn_abschlag`, `wien_nichtGefunden_ausgewiesen`, `tirol_stufen`, `sbg_stufen`, `ktn_stufen`, `rahmen_monoton`, `innerhalb_bleibt_ausser_tirol`, `tirol_mindestbetrag_steigt`, `vbg_deckel_150`, `tirol_vo_faktor`, `sbg_vo_fuenf_prozent`, `sbg_neubau_rundung`, `ktn_vo_faktor`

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
  /-- Kalendermonate, für die die Abgabe anfällt (zwölf bei vollem Jahr). Pflichtfeld ohne Voreinstellung (Tatsache, AGENTS.md 3.2;
      Paket H1): Es rechnet in Kärnten und im Tiroler Leerstand direkt in den Höchstbetrag ein, ein stilles `12` wäre eine Annahme über
      den Sachverhalt. -/
  monate : Nat
  /-- Neubauwohnung im Sinn von § 13 Abs 3 ZWAG (Salzburg). Pflichtfeld ohne Voreinstellung (Tatsache, AGENTS.md 3.2). -/
  neubau : Bool
  /-- Kategorie der Gemeinde (Vorarlberg). Pflichtfeld ohne Voreinstellung (Tatsache, AGENTS.md 3.2). -/
  kat : Kat
  /-- Basismietwert der Gemeinde in Cent je m² und Monat (Tirol-Leerstand). Pflichtfeld ohne Voreinstellung: `none` heißt
      »nicht angegeben« (`Ergebnis.geltenderWertNichtGelesen`), `some b` ist der ausdrücklich angegebene Wert in Cent (einschließlich
      `some 0` → Höchstbetrag 0, kein Sentinel). Nur der Tiroler Leerstand liest das Feld, die anderen Rahmen ignorieren es. -/
  basismietwert : Option Nat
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
  /-- Der geltende Wert steht nicht im gelesenen Landesrecht (Vorarlberg: VPI und Kategorie; Tirol-Leerstand: Basismietwert der Gemeinde nicht angegeben, `basismietwert = none`). -/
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
      match w.basismietwert with
      | none => .geltenderWertNichtGelesen
      | some b => .rahmen ⟨0, ((30 * b + 50) / 100) * w.nutzflaeche * w.monate⟩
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
    rahmen .tirol .zweitwohnsitz .stichtag2026 .grundbetrag ⟨30, 12, false, .c, none⟩ = .rahmen ⟨11500, 28000⟩ ∧
    rahmen .tirol .zweitwohnsitz .stichtag2026 .grundbetrag ⟨31, 12, false, .c, none⟩ = .rahmen ⟨23000, 56000⟩ ∧
    rahmen .tirol .zweitwohnsitz .stichtag2026 .grundbetrag ⟨100, 12, false, .c, none⟩ = .rahmen ⟨49000, 115000⟩ ∧
    rahmen .tirol .zweitwohnsitz .stichtag2026 .grundbetrag ⟨251, 12, false, .c, none⟩ = .rahmen ⟨106000, 253000⟩ := by decide

/-- Tirol: Der geltende Höchstbetrag (Verordnung LGBl. Nr. 85/2025) liegt über dem Grundbetrag des Gesetzes, der Mindestbetrag bleibt;
    das gilt im Modell für beide Fassungen (eine Verordnung für 2027 ist nicht kundgemacht). -/
theorem tirol_geltend_beide_fassungen :
    rahmen .tirol .zweitwohnsitz .stichtag2026 .geltend ⟨30, 12, false, .c, none⟩ = .rahmen ⟨11500, 30900⟩ ∧
    rahmen .tirol .zweitwohnsitz .ab2027 .geltend ⟨30, 12, false, .c, none⟩ = .rahmen ⟨11500, 30900⟩ ∧
    rahmen .tirol .zweitwohnsitz .stichtag2026 .geltend ⟨251, 12, false, .c, none⟩ = .rahmen ⟨106000, 278800⟩ := by decide

/-- Tirol, Leerstand: Bei einem Basismietwert von 10 Euro je m² (1000 Cent) beträgt der Höchstsatz 3 Euro je m² und Monat;
    für 65 m² und zwölf Monate 2.340 Euro. -/
theorem tirol_leerstand_dreissig_prozent :
    rahmen .tirol .leerstand .stichtag2026 .geltend ⟨65, 12, false, .c, some 1000⟩ = .rahmen ⟨0, 234000⟩ := by decide

/-- Tirol: Ein Satz unter dem Mindestbetrag ist unzulässig, ebenso einer über dem Höchstbetrag (Grundbetrag 280 Euro, geltend 309 Euro). -/
theorem tirol_pruefung :
    pruefe .tirol .zweitwohnsitz .stichtag2026 .grundbetrag ⟨30, 12, false, .c, none⟩ 11499 = .ausserhalb ∧
    pruefe .tirol .zweitwohnsitz .stichtag2026 .grundbetrag ⟨30, 12, false, .c, none⟩ 11500 = .innerhalb ∧
    pruefe .tirol .zweitwohnsitz .stichtag2026 .grundbetrag ⟨30, 12, false, .c, none⟩ 28000 = .innerhalb ∧
    pruefe .tirol .zweitwohnsitz .stichtag2026 .grundbetrag ⟨30, 12, false, .c, none⟩ 28001 = .ausserhalb ∧
    pruefe .tirol .zweitwohnsitz .stichtag2026 .geltend ⟨30, 12, false, .c, none⟩ 28001 = .innerhalb ∧
    pruefe .tirol .zweitwohnsitz .stichtag2026 .geltend ⟨30, 12, false, .c, none⟩ 30901 = .ausserhalb := by decide

/-- Steiermark: Der Höchstbetrag wächst linear mit der Nutzfläche, 1000 Euro je 100 m²: 10 Euro je m². -/
theorem stmk_linear :
    rahmen .steiermark .zweitwohnsitz .stichtag2026 .grundbetrag ⟨100, 12, false, .c, none⟩ = .rahmen ⟨0, 100000⟩ ∧
    rahmen .steiermark .leerstand .ab2027 .geltend ⟨150, 12, false, .c, none⟩ = .rahmen ⟨0, 150000⟩ ∧
    pruefe .steiermark .zweitwohnsitz .stichtag2026 .grundbetrag ⟨100, 12, false, .c, none⟩ 100001 = .ausserhalb := by decide

/-- Salzburg, Zweitwohnsitz, 40 m²: Gesetz 400 Euro, Verordnung 2026 420 Euro, Verordnung ab 2027 441 Euro; über 220 m²: 2.500, 2.625 und 2.756 Euro. -/
theorem sbg_drei_stufen :
    rahmen .salzburg .zweitwohnsitz .stichtag2026 .grundbetrag ⟨40, 12, false, .c, none⟩ = .rahmen ⟨0, 40000⟩ ∧
    rahmen .salzburg .zweitwohnsitz .stichtag2026 .geltend ⟨40, 12, false, .c, none⟩ = .rahmen ⟨0, 42000⟩ ∧
    rahmen .salzburg .zweitwohnsitz .ab2027 .geltend ⟨40, 12, false, .c, none⟩ = .rahmen ⟨0, 44100⟩ ∧
    rahmen .salzburg .zweitwohnsitz .stichtag2026 .grundbetrag ⟨221, 12, false, .c, none⟩ = .rahmen ⟨0, 250000⟩ ∧
    rahmen .salzburg .zweitwohnsitz .stichtag2026 .geltend ⟨221, 12, false, .c, none⟩ = .rahmen ⟨0, 262500⟩ ∧
    rahmen .salzburg .zweitwohnsitz .ab2027 .geltend ⟨221, 12, false, .c, none⟩ = .rahmen ⟨0, 275600⟩ := by decide

/-- Salzburg, Leerstand, Neubauwohnung: das Doppelte (Gesetz und Verordnung 2026), ab 2027 laut Verordnung nicht überall das Doppelte:
    100 m² sonstige Wohnung 1.103 Euro, Neubau 2.205 Euro und nicht 2.206 Euro. -/
theorem sbg_neubau_2027_nicht_doppelt :
    rahmen .salzburg .leerstand .stichtag2026 .geltend ⟨100, 12, true, .c, none⟩ = .rahmen ⟨0, 210000⟩ ∧
    rahmen .salzburg .leerstand .ab2027 .geltend ⟨100, 12, false, .c, none⟩ = .rahmen ⟨0, 110300⟩ ∧
    rahmen .salzburg .leerstand .ab2027 .geltend ⟨100, 12, true, .c, none⟩ = .rahmen ⟨0, 220500⟩ ∧
    220500 ≠ 2 * 110300 := by decide

/-- Vorarlberg: 150 m² in einer Gemeinde der Kategorie a: 18,50 Euro je m² ergeben 2.775 Euro, genau der Jahreshöchstbetrag;
    ab 151 m² begrenzt der Jahreshöchstbetrag; 50 m² in Kategorie c: 410 Euro. Der geltende Wert (VPI) ist nicht gelesen. -/
theorem vbg_hoechstbetrag :
    rahmen .vorarlberg .zweitwohnsitz .stichtag2026 .grundbetrag ⟨150, 12, false, .a, none⟩ = .rahmen ⟨0, 277500⟩ ∧
    rahmen .vorarlberg .zweitwohnsitz .stichtag2026 .grundbetrag ⟨200, 12, false, .a, none⟩ = .rahmen ⟨0, 277500⟩ ∧
    rahmen .vorarlberg .zweitwohnsitz .stichtag2026 .grundbetrag ⟨50, 12, false, .c, none⟩ = .rahmen ⟨0, 41000⟩ ∧
    rahmen .vorarlberg .zweitwohnsitz .stichtag2026 .geltend ⟨150, 12, false, .a, none⟩ = .geltenderWertNichtGelesen := by decide

/-- Kärnten 2026: 30 m² zwölf Monate: Gesetz 120 Euro, geltend (K-ZwaHV) 141,60 Euro; 2027: 288 Euro. -/
theorem ktn_2026_und_2027 :
    rahmen .kaernten .zweitwohnsitz .stichtag2026 .grundbetrag ⟨30, 12, false, .c, none⟩ = .rahmen ⟨0, 12000⟩ ∧
    rahmen .kaernten .zweitwohnsitz .stichtag2026 .geltend ⟨30, 12, false, .c, none⟩ = .rahmen ⟨0, 14160⟩ ∧
    rahmen .kaernten .zweitwohnsitz .ab2027 .geltend ⟨30, 12, false, .c, none⟩ = .rahmen ⟨0, 28800⟩ := by decide

/-- Kärnten: Die Höchstsätze 2027 liegen in jeder Stufe über dem geltenden Wert 2026 (Stufen 1 bis 4, je Monat). -/
theorem ktn_2027_hoeher :
    (List.zip ktnGeltend2026 ktn2027).all (fun p => decide (p.1 < p.2)) = true := by decide

/-- Kärnten 2027: Genau 90 m² fallen unter Z 3 und Z 4; das Modell wendet den niedrigeren Höchstsatz (83 Euro) an, ab 91 m² gelten 130 Euro. -/
theorem ktn_2027_neunzig_quadratmeter :
    rahmen .kaernten .zweitwohnsitz .ab2027 .geltend ⟨90, 1, false, .c, none⟩ = .rahmen ⟨0, 8300⟩ ∧
    rahmen .kaernten .zweitwohnsitz .ab2027 .geltend ⟨91, 1, false, .c, none⟩ = .rahmen ⟨0, 13000⟩ := by decide

/-- Kärnten kennt im Wortlaut keine Leerstandsabgabe; Burgenland, Niederösterreich, Oberösterreich und Wien: kein Zweitwohnsitz- oder Leerstandsabgabengesetz gefunden. -/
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

/-- Tirol-Leerstand: ohne Angabe des Basismietwerts (`basismietwert = none`) liefert das Modell keinen Rahmen, statt eines
    Höchstbetrags von null; ein ausdrücklich angegebener Wert `some 0` liefert den berechneten Rahmen `⟨0, 0⟩` (kein Sentinel). -/
theorem tirol_leerstand_ohne_basismietwert :
    rahmen .tirol .leerstand .stichtag2026 .geltend ⟨65, 12, false, .c, none⟩ = .geltenderWertNichtGelesen ∧
    pruefe .tirol .leerstand .stichtag2026 .geltend ⟨65, 12, false, .c, none⟩ 100 = .geltenderWertNichtGelesen ∧
    rahmen .tirol .leerstand .stichtag2026 .geltend ⟨65, 12, false, .c, some 0⟩ = .rahmen ⟨0, 0⟩ := by decide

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

/-! ## Vertiefung: Stufen für jede Nutzfläche, Monotonie, Vorarlberger Deckel, Anpassungsverordnungen

Die Sätze oben prüfen einzelne Flächen. Die folgenden sagen etwas für **jede** Nutzfläche: Das Modell zählt die Stufe als Zahl
der Stufengrenzen unter der Fläche (`stufe`); die Gesetze sprechen von „bis 30 m 2“ und „von mehr als 30 m 2 bis 60 m 2“ (Tirol, RIS-Schreibweise). Die
Äquivalenzsätze `tirol_stufen`, `sbg_stufen` und `ktn_stufen` zeigen, dass beides für jede Fläche dasselbe ergibt. -/

/-- Hilfssatz (ausgewiesen, Definitionssatz): Ohne Stufengrenzen ist jede Fläche in Stufe 0. -/
theorem stufe_nil (n : Nat) : stufe [] n = 0 := rfl

/-- Hilfssatz: Eine weitere Stufengrenze `g` zählt genau dann, wenn die Fläche über ihr liegt. -/
theorem stufe_cons (g : Nat) (gs : List Nat) (n : Nat) :
    stufe (g :: gs) n = (if g < n then 1 else 0) + stufe gs n := by
  unfold stufe; by_cases h : g < n <;> simp [List.filter, h] <;> omega

/-- Eine größere Fläche liegt nie in einer niedrigeren Stufe (für jede Liste von Stufengrenzen). -/
theorem stufe_mono (gs : List Nat) {n n' : Nat} (h : n ≤ n') : stufe gs n ≤ stufe gs n' := by
  induction gs with
  | nil => simp [stufe_nil]
  | cons g gs ih => rw [stufe_cons, stufe_cons]; split <;> split <;> omega

/-- Die Stufe ist höchstens die Zahl der Stufengrenzen: Es gibt nie eine Stufe hinter der letzten Zeile der Tabelle. -/
theorem stufe_le_laenge (gs : List Nat) (n : Nat) : stufe gs n ≤ gs.length := by
  induction gs with
  | nil => simp [stufe_nil]
  | cons g gs ih => rw [stufe_cons]; simp; split <;> omega

/-- Beispiel zu `stufe_mono` und `stufe_le_laenge`: 100 m² liegen in Tirol nicht in einer höheren Stufe als 160 m², und auch
    500 m² liegen in Salzburg nicht hinter der letzten Zeile der Tabelle. -/
example : stufe tirolGrenzen 100 ≤ stufe tirolGrenzen 160 ∧ stufe sbgGrenzen 500 ≤ sbgGrenzen.length :=
  ⟨stufe_mono tirolGrenzen (by decide), stufe_le_laenge sbgGrenzen 500⟩

/-- **Äquivalenz mit § 4 Abs 3 lit a bis g TFLAG** (`LTI40048099`; und § 1 der Verordnung LGBl. Nr. 85/2025, `LTI40053571`, gleiche Grenzen): „a) bis 30 m 2“,
    „b) von mehr als 30 m 2 bis 60 m 2“, … „g) von mehr als 250 m 2“. Für jede Nutzfläche `n` ergibt die Zählung `stufe` die Stufe
    der Tabelle (0 für lit a, 6 für lit g); die Grenzwerte 30, 60, 90, 150, 200 und 250 m² gehören jeweils zur unteren Stufe. -/
theorem tirol_stufen (n : Nat) :
    (n ≤ 30 → stufe tirolGrenzen n = 0) ∧ (30 < n → n ≤ 60 → stufe tirolGrenzen n = 1) ∧
    (60 < n → n ≤ 90 → stufe tirolGrenzen n = 2) ∧ (90 < n → n ≤ 150 → stufe tirolGrenzen n = 3) ∧
    (150 < n → n ≤ 200 → stufe tirolGrenzen n = 4) ∧ (200 < n → n ≤ 250 → stufe tirolGrenzen n = 5) ∧
    (250 < n → stufe tirolGrenzen n = 6) := by
  simp only [tirolGrenzen, stufe_cons, stufe_nil]
  by_cases h1 : 30 < n <;> by_cases h2 : 60 < n <;> by_cases h3 : 90 < n <;> by_cases h4 : 150 < n <;>
    by_cases h5 : 200 < n <;> by_cases h6 : 250 < n <;>
    simp only [h1, h2, h3, h4, h5, h6, ↓reduceIte] <;>
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> intros <;> first | trivial | omega

/-- **Äquivalenz mit § 7 Abs 2 und § 13 Abs 2 ZWAG** (`LSB40026215`, `LSB40026221`; und §§ 1, 2 der Verordnungen LGBl. Nr. 88/2024
    und 114/2026, `LSB40028685`, `LSB40028686`, `LSB40032063`, `LSB40032064`, gleiche Spalte): „bis 40 m²“, „> 40 bis 70 m²“, … „> 220 m²“. Für jede Nutzfläche ergibt `stufe` die Zeile der Tabelle (0 bis 7);
    die Grenzwerte 40, 70, 100, 130, 160, 190 und 220 m² gehören jeweils zur unteren Zeile. -/
theorem sbg_stufen (n : Nat) :
    (n ≤ 40 → stufe sbgGrenzen n = 0) ∧ (40 < n → n ≤ 70 → stufe sbgGrenzen n = 1) ∧
    (70 < n → n ≤ 100 → stufe sbgGrenzen n = 2) ∧ (100 < n → n ≤ 130 → stufe sbgGrenzen n = 3) ∧
    (130 < n → n ≤ 160 → stufe sbgGrenzen n = 4) ∧ (160 < n → n ≤ 190 → stufe sbgGrenzen n = 5) ∧
    (190 < n → n ≤ 220 → stufe sbgGrenzen n = 6) ∧ (220 < n → stufe sbgGrenzen n = 7) := by
  simp only [sbgGrenzen, stufe_cons, stufe_nil]
  by_cases h1 : 40 < n <;> by_cases h2 : 70 < n <;> by_cases h3 : 100 < n <;> by_cases h4 : 130 < n <;>
    by_cases h5 : 160 < n <;> by_cases h6 : 190 < n <;> by_cases h7 : 220 < n <;>
    simp only [h1, h2, h3, h4, h5, h6, h7, ↓reduceIte] <;>
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> intros <;> first | trivial | omega

/-- **Äquivalenz mit § 7 Abs 2 lit a bis d K-ZWAG** (`LKT40004694`: „bis 30 m2“, „von mehr als 30 m2 bis 60 m2“, „von mehr als 60 m2 bis
    90 m2“, „von mehr als 90 m2“) für jede Nutzfläche. Für § 8 Abs 1 K-ZWAG 2027 (`LKT40021118`) gilt dasselbe bis auf genau 90 m², die nach dem
    Wortlaut unter Z 3 und Z 4 fallen; das Modell ordnet sie Z 3 zu (Lesart, `ktn_2027_neunzig_quadratmeter`). -/
theorem ktn_stufen (n : Nat) :
    (n ≤ 30 → stufe ktnGrenzen n = 0) ∧ (30 < n → n ≤ 60 → stufe ktnGrenzen n = 1) ∧
    (60 < n → n ≤ 90 → stufe ktnGrenzen n = 2) ∧ (90 < n → stufe ktnGrenzen n = 3) := by
  simp only [ktnGrenzen, stufe_cons, stufe_nil]
  by_cases h1 : 30 < n <;> by_cases h2 : 60 < n <;> by_cases h3 : 90 < n <;>
    simp only [h1, h2, h3, ↓reduceIte] <;>
    refine ⟨?_, ?_, ?_, ?_⟩ <;> intros <;> first | trivial | omega

/-- Beispiele zu `tirol_stufen`, `sbg_stufen` und `ktn_stufen` an den Grenzen: 30 m² in Tirol lit a, 31 m² lit b, 251 m² lit g;
    40 m² in Salzburg in der ersten Zeile, 41 m² in der zweiten, 221 m² in der letzten; 90 m² in Kärnten lit c, 91 m² lit d. -/
example : stufe tirolGrenzen 30 = 0 ∧ stufe tirolGrenzen 31 = 1 ∧ stufe tirolGrenzen 251 = 6 ∧
    stufe sbgGrenzen 40 = 0 ∧ stufe sbgGrenzen 41 = 1 ∧ stufe sbgGrenzen 221 = 7 ∧
    stufe ktnGrenzen 90 = 2 ∧ stufe ktnGrenzen 91 = 3 :=
  ⟨(tirol_stufen 30).1 (by decide), (tirol_stufen 31).2.1 (by decide) (by decide),
    (tirol_stufen 251).2.2.2.2.2.2 (by decide),
    (sbg_stufen 40).1 (by decide), (sbg_stufen 41).2.1 (by decide) (by decide),
    (sbg_stufen 221).2.2.2.2.2.2.2 (by decide),
    (ktn_stufen 90).2.2.1 (by decide) (by decide), (ktn_stufen 91).2.2.2 (by decide)⟩

/-- Tirol, geltende Höchstbeträge (Verordnung LGBl. Nr. 85/2025), **beide Seiten jeder Stufengrenze**: 60 und 61 m², 90 und
    91 m², 150 und 151 m², 200 und 201 m², 250 und 251 m² (30 und 31 m²: `tirol_staffel`, `tirol_pruefung`). -/
theorem tirol_grenzen_beidseitig :
    rahmen .tirol .zweitwohnsitz .stichtag2026 .geltend ⟨60, 12, false, .c, none⟩ = .rahmen ⟨23000, 61700⟩ ∧
    rahmen .tirol .zweitwohnsitz .stichtag2026 .geltend ⟨61, 12, false, .c, none⟩ = .rahmen ⟨34000, 89300⟩ ∧
    rahmen .tirol .zweitwohnsitz .stichtag2026 .geltend ⟨90, 12, false, .c, none⟩ = .rahmen ⟨34000, 89300⟩ ∧
    rahmen .tirol .zweitwohnsitz .stichtag2026 .geltend ⟨91, 12, false, .c, none⟩ = .rahmen ⟨49000, 126700⟩ ∧
    rahmen .tirol .zweitwohnsitz .stichtag2026 .geltend ⟨150, 12, false, .c, none⟩ = .rahmen ⟨49000, 126700⟩ ∧
    rahmen .tirol .zweitwohnsitz .stichtag2026 .geltend ⟨151, 12, false, .c, none⟩ = .rahmen ⟨68000, 177400⟩ ∧
    rahmen .tirol .zweitwohnsitz .stichtag2026 .geltend ⟨200, 12, false, .c, none⟩ = .rahmen ⟨68000, 177400⟩ ∧
    rahmen .tirol .zweitwohnsitz .stichtag2026 .geltend ⟨201, 12, false, .c, none⟩ = .rahmen ⟨88000, 228100⟩ ∧
    rahmen .tirol .zweitwohnsitz .stichtag2026 .geltend ⟨250, 12, false, .c, none⟩ = .rahmen ⟨88000, 228100⟩ ∧
    rahmen .tirol .zweitwohnsitz .stichtag2026 .geltend ⟨251, 12, false, .c, none⟩ = .rahmen ⟨106000, 278800⟩ := by
  decide

/-- Salzburg ab 2027 (Verordnung LGBl. Nr. 114/2026, sonstige Wohnungen), **beide Seiten jeder Zeilengrenze**: 40/41, 70/71,
    100/101, 130/131, 160/161, 190/191 und 220/221 m². -/
theorem sbg_grenzen_beidseitig :
    rahmen .salzburg .zweitwohnsitz .ab2027 .geltend ⟨40, 12, false, .c, none⟩ = .rahmen ⟨0, 44100⟩ ∧
    rahmen .salzburg .zweitwohnsitz .ab2027 .geltend ⟨41, 12, false, .c, none⟩ = .rahmen ⟨0, 77200⟩ ∧
    rahmen .salzburg .zweitwohnsitz .ab2027 .geltend ⟨70, 12, false, .c, none⟩ = .rahmen ⟨0, 77200⟩ ∧
    rahmen .salzburg .zweitwohnsitz .ab2027 .geltend ⟨71, 12, false, .c, none⟩ = .rahmen ⟨0, 110300⟩ ∧
    rahmen .salzburg .zweitwohnsitz .ab2027 .geltend ⟨100, 12, false, .c, none⟩ = .rahmen ⟨0, 110300⟩ ∧
    rahmen .salzburg .zweitwohnsitz .ab2027 .geltend ⟨101, 12, false, .c, none⟩ = .rahmen ⟨0, 143300⟩ ∧
    rahmen .salzburg .zweitwohnsitz .ab2027 .geltend ⟨130, 12, false, .c, none⟩ = .rahmen ⟨0, 143300⟩ ∧
    rahmen .salzburg .zweitwohnsitz .ab2027 .geltend ⟨131, 12, false, .c, none⟩ = .rahmen ⟨0, 176400⟩ ∧
    rahmen .salzburg .zweitwohnsitz .ab2027 .geltend ⟨160, 12, false, .c, none⟩ = .rahmen ⟨0, 176400⟩ ∧
    rahmen .salzburg .zweitwohnsitz .ab2027 .geltend ⟨161, 12, false, .c, none⟩ = .rahmen ⟨0, 209500⟩ ∧
    rahmen .salzburg .zweitwohnsitz .ab2027 .geltend ⟨190, 12, false, .c, none⟩ = .rahmen ⟨0, 209500⟩ ∧
    rahmen .salzburg .zweitwohnsitz .ab2027 .geltend ⟨191, 12, false, .c, none⟩ = .rahmen ⟨0, 242600⟩ ∧
    rahmen .salzburg .zweitwohnsitz .ab2027 .geltend ⟨220, 12, false, .c, none⟩ = .rahmen ⟨0, 242600⟩ ∧
    rahmen .salzburg .zweitwohnsitz .ab2027 .geltend ⟨221, 12, false, .c, none⟩ = .rahmen ⟨0, 275600⟩ := by
  decide

/-- Kärnten bis 31. 12. 2026 (geltende Höchstsätze der K-ZwaHV, je Monat), **beide Seiten jeder Stufengrenze**: 30/31, 60/61 und
    90/91 m² (für 2027 siehe `ktn_2027_neunzig_quadratmeter`). -/
theorem ktn_grenzen_beidseitig :
    rahmen .kaernten .zweitwohnsitz .stichtag2026 .geltend ⟨30, 1, false, .c, none⟩ = .rahmen ⟨0, 1180⟩ ∧
    rahmen .kaernten .zweitwohnsitz .stichtag2026 .geltend ⟨31, 1, false, .c, none⟩ = .rahmen ⟨0, 2360⟩ ∧
    rahmen .kaernten .zweitwohnsitz .stichtag2026 .geltend ⟨60, 1, false, .c, none⟩ = .rahmen ⟨0, 2360⟩ ∧
    rahmen .kaernten .zweitwohnsitz .stichtag2026 .geltend ⟨61, 1, false, .c, none⟩ = .rahmen ⟨0, 4130⟩ ∧
    rahmen .kaernten .zweitwohnsitz .stichtag2026 .geltend ⟨90, 1, false, .c, none⟩ = .rahmen ⟨0, 4130⟩ ∧
    rahmen .kaernten .zweitwohnsitz .stichtag2026 .geltend ⟨91, 1, false, .c, none⟩ = .rahmen ⟨0, 6480⟩ := by
  decide

/-- Hilfssatz: Ist eine Betragsliste aufsteigend (geprüft für alle Stellen bis zur Zahl der Stufen), dann ist der Betrag der Stufe
    einer größeren Fläche nie kleiner. -/
theorem wert_stufe_mono (gs l : List Nat)
    (hl : ∀ i, i < gs.length + 1 → ∀ j, j < gs.length + 1 → i ≤ j → wert l i ≤ wert l j)
    {n n' : Nat} (h : n ≤ n') : wert l (stufe gs n) ≤ wert l (stufe gs n') :=
  hl _ (Nat.lt_succ_of_le (stufe_le_laenge gs n)) _ (Nat.lt_succ_of_le (stufe_le_laenge gs n')) (stufe_mono gs h)

/-- Hilfssatz (geprüft für alle Stellen): Jede Spalte der Tiroler Tabelle (Mindestbeträge, Höchstbeträge des Gesetzes und der
    Verordnung) steigt von Stufe zu Stufe nie ab. -/
theorem tirol_listen_aufsteigend :
    (∀ i, i < 7 → ∀ j, j < 7 → i ≤ j → wert tirolMin i ≤ wert tirolMin j) ∧
    (∀ i, i < 7 → ∀ j, j < 7 → i ≤ j → wert tirolMaxGrund i ≤ wert tirolMaxGrund j) ∧
    (∀ i, i < 7 → ∀ j, j < 7 → i ≤ j → wert tirolMaxGeltend i ≤ wert tirolMaxGeltend j) := by
  decide

/-- Hilfssatz (geprüft für alle Stellen): Jede Salzburger Spalte (Gesetz, Verordnungen 2025 und 2027, sonstige Wohnungen und
    Neubauwohnungen) steigt von Zeile zu Zeile nie ab. -/
theorem sbg_listen_aufsteigend :
    (∀ i, i < 8 → ∀ j, j < 8 → i ≤ j → wert sbgGrund i ≤ wert sbgGrund j) ∧
    (∀ i, i < 8 → ∀ j, j < 8 → i ≤ j → wert (sbgGrund.map (· * 2)) i ≤ wert (sbgGrund.map (· * 2)) j) ∧
    (∀ i, i < 8 → ∀ j, j < 8 → i ≤ j → wert sbg2026 i ≤ wert sbg2026 j) ∧
    (∀ i, i < 8 → ∀ j, j < 8 → i ≤ j → wert (sbg2026.map (· * 2)) i ≤ wert (sbg2026.map (· * 2)) j) ∧
    (∀ i, i < 8 → ∀ j, j < 8 → i ≤ j → wert sbg2027 i ≤ wert sbg2027 j) ∧
    (∀ i, i < 8 → ∀ j, j < 8 → i ≤ j → wert sbg2027Neubau i ≤ wert sbg2027Neubau j) := by
  decide

/-- Hilfssatz (geprüft für alle Stellen): Jede Kärntner Spalte (Gesetz bis 2026, K-ZwaHV, Gesetz 2027) steigt nie ab. -/
theorem ktn_listen_aufsteigend :
    (∀ i, i < 4 → ∀ j, j < 4 → i ≤ j → wert ktnGrund i ≤ wert ktnGrund j) ∧
    (∀ i, i < 4 → ∀ j, j < 4 → i ≤ j → wert ktnGeltend2026 i ≤ wert ktnGeltend2026 j) ∧
    (∀ i, i < 4 → ∀ j, j < 4 → i ≤ j → wert ktn2027 i ≤ wert ktn2027 j) := by
  decide

/-- Beispiel zu `wert_stufe_mono` mit `tirol_listen_aufsteigend`: Der geltende Tiroler Höchstbetrag für 45 m² ist nicht höher als
    der für 160 m². -/
example : wert tirolMaxGeltend (stufe tirolGrenzen 45) ≤ wert tirolMaxGeltend (stufe tirolGrenzen 160) :=
  wert_stufe_mono tirolGrenzen tirolMaxGeltend tirol_listen_aufsteigend.2.2 (by decide)

/-- **Befund (alle Länder mit gelesenem Rahmen): Eine größere Wohnung hat nie einen niedrigeren Rahmen.** Für jedes Land, jede Art,
    jede Fassung, Grundbetrag wie geltenden Wert und jede Wohnung: Ergibt das Modell für die Wohnung und für dieselbe Wohnung mit
    größerer Nutzfläche `n` je einen Rahmen, dann sind Mindest- und Höchstbetrag der größeren mindestens so hoch. Das folgt aus den
    Tabellen der Gesetze und Verordnungen (jede Spalte steigt von Zeile zu Zeile) und aus den linearen Regeln (Steiermark, Tiroler
    Leerstand, Vorarlberg bis zum Jahreshöchstbetrag); es ist keine eigene Anordnung des Gesetzes. Gleich hoch bleibt der Rahmen
    innerhalb einer Stufe und in Vorarlberg ab 150 m² (`vbg_deckel_150`). -/
theorem rahmen_monoton (l : Land) (a : Art) (f : Fassung) (s : Stufe) (w : Wohnung) (n : Nat)
    (h : w.nutzflaeche ≤ n) {r r' : Rahmen} (hr : rahmen l a f s w = .rahmen r)
    (hr' : rahmen l a f s { w with nutzflaeche := n } = .rahmen r') : r.min ≤ r'.min ∧ r.max ≤ r'.max := by
  obtain ⟨m, mo, nb, k, b⟩ := w
  simp only at h
  have ht := tirol_listen_aufsteigend
  have hs := sbg_listen_aufsteigend
  have hk := ktn_listen_aufsteigend
  cases l <;> cases a <;> simp only [rahmen] at hr hr'
  all_goals try (cases hr; done)
  case kaernten.zweitwohnsitz =>
    cases f <;> cases s <;> simp only at hr hr' <;> cases hr <;> cases hr' <;>
      first
      | exact ⟨Nat.le_refl _, Nat.mul_le_mul_right _ (wert_stufe_mono ktnGrenzen _ hk.1 h)⟩
      | exact ⟨Nat.le_refl _, Nat.mul_le_mul_right _ (wert_stufe_mono ktnGrenzen _ hk.2.1 h)⟩
      | exact ⟨Nat.le_refl _, Nat.mul_le_mul_right _ (wert_stufe_mono ktnGrenzen _ hk.2.2 h)⟩
  case tirol.zweitwohnsitz =>
    cases s <;> simp only at hr hr' <;> cases hr <;> cases hr' <;>
      first
      | exact ⟨wert_stufe_mono tirolGrenzen _ ht.1 h, wert_stufe_mono tirolGrenzen _ ht.2.1 h⟩
      | exact ⟨wert_stufe_mono tirolGrenzen _ ht.1 h, wert_stufe_mono tirolGrenzen _ ht.2.2 h⟩
  case tirol.leerstand =>
    cases b with
    | none => simp at hr
    | some b =>
      simp only at hr hr'
      cases hr; cases hr'
      exact ⟨Nat.le_refl _, Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ h)⟩
  case steiermark.zweitwohnsitz =>
    cases hr; cases hr'; exact ⟨Nat.le_refl _, Nat.mul_le_mul_left _ h⟩
  case steiermark.leerstand =>
    cases hr; cases hr'; exact ⟨Nat.le_refl _, Nat.mul_le_mul_left _ h⟩
  all_goals first
    | (cases s <;> simp only at hr hr' <;> (try (cases hr; done)) <;> cases hr <;> cases hr' <;>
        exact ⟨Nat.le_refl _, by
          have := Nat.mul_le_mul_left (vbgJeQm k) h
          simp only [Nat.min_def]; split <;> split <;> omega⟩)
    | (cases f <;> cases s <;> cases nb <;> simp only at hr hr' <;> cases hr <;> cases hr' <;>
        first
        | exact ⟨Nat.le_refl _, wert_stufe_mono sbgGrenzen _ hs.1 h⟩
        | exact ⟨Nat.le_refl _, wert_stufe_mono sbgGrenzen _ hs.2.1 h⟩
        | exact ⟨Nat.le_refl _, wert_stufe_mono sbgGrenzen _ hs.2.2.1 h⟩
        | exact ⟨Nat.le_refl _, wert_stufe_mono sbgGrenzen _ hs.2.2.2.1 h⟩
        | exact ⟨Nat.le_refl _, wert_stufe_mono sbgGrenzen _ hs.2.2.2.2.1 h⟩
        | exact ⟨Nat.le_refl _, wert_stufe_mono sbgGrenzen _ hs.2.2.2.2.2 h⟩)

/-- Beispiel zu `rahmen_monoton`: Salzburg ab 2027, 100 m² und 101 m²: der Höchstbetrag steigt von 1.103 auf 1.433 Euro
    (Mindestbetrag in beiden Fällen null); Tirol, 30 und 31 m²: Mindestbetrag 115 und 230 Euro, Höchstbetrag 309 und 617 Euro. -/
example : (44100 : Nat) ≤ 77200 ∧ (110300 : Nat) ≤ 143300 :=
  ⟨(rahmen_monoton .salzburg .zweitwohnsitz .ab2027 .geltend ⟨40, 12, false, .c, none⟩ 41 (by decide)
      (r := ⟨0, 44100⟩) (r' := ⟨0, 77200⟩) (by decide) (by decide)).2,
    (rahmen_monoton .salzburg .zweitwohnsitz .ab2027 .geltend ⟨100, 12, false, .c, none⟩ 101 (by decide)
      (r := ⟨0, 110300⟩) (r' := ⟨0, 143300⟩) (by decide) (by decide)).2⟩

example : (11500 : Nat) ≤ 23000 ∧ (30900 : Nat) ≤ 61700 :=
  rahmen_monoton .tirol .zweitwohnsitz .stichtag2026 .geltend ⟨30, 12, false, .c, none⟩ 31 (by decide)
    (r := ⟨11500, 30900⟩) (r' := ⟨23000, 61700⟩) (by decide) (by decide)

/-- Hilfssatz: Ob das Modell einen Rahmen liefert, hängt nicht von der Nutzfläche ab (nur von Land, Art, Stufe und, im Tiroler
    Leerstand, davon, ob ein Basismietwert angegeben ist). -/
theorem rahmen_unabhaengig_von_flaeche (l : Land) (a : Art) (f : Fassung) (s : Stufe) (w : Wohnung) (n : Nat) {r : Rahmen}
    (hr : rahmen l a f s w = .rahmen r) : ∃ r', rahmen l a f s { w with nutzflaeche := n } = .rahmen r' := by
  obtain ⟨m, mo, nb, k, b⟩ := w
  cases l <;> cases a <;> cases f <;> cases s <;> cases nb <;> simp only [rahmen] at hr ⊢ <;>
    (try (cases b <;> simp at hr ⊢)) <;>
    (try simp at hr) <;> (try simp) <;> (try exact hr)

/-- Hilfssatz: Außerhalb der Tiroler Freizeitwohnsitzabgabe hat jeder Rahmen den Mindestbetrag null. -/
theorem min_null_ausser_tirol (l : Land) (a : Art) (f : Fassung) (s : Stufe) (w : Wohnung) {r : Rahmen}
    (hl : ¬ (l = .tirol ∧ a = .zweitwohnsitz)) (hr : rahmen l a f s w = .rahmen r) : r.min = 0 := by
  obtain ⟨m, mo, nb, k, b⟩ := w
  cases l <;> cases a <;> cases f <;> cases s <;> cases nb <;> simp only [rahmen] at hr <;>
    (try (cases b <;> simp at hr)) <;>
    (try simp at hr) <;> (try simp at hl) <;> (try (cases hr; rfl)) <;> (try (obtain ⟨_, rfl⟩ := hr; rfl))

/-- Beispiele zu `rahmen_unabhaengig_von_flaeche` und `min_null_ausser_tirol`: Salzburg ab 2027 liefert für 100 m² einen Rahmen
    (bis 1.103 Euro), also auch für 500 m²; sein Mindestbetrag ist null. -/
example : ∃ r', rahmen .salzburg .zweitwohnsitz .ab2027 .geltend ⟨500, 12, false, .c, none⟩ = .rahmen r' :=
  rahmen_unabhaengig_von_flaeche .salzburg .zweitwohnsitz .ab2027 .geltend ⟨100, 12, false, .c, none⟩ 500
    (r := ⟨0, 110300⟩) (by decide)

example : (⟨0, 110300⟩ : Rahmen).min = 0 :=
  min_null_ausser_tirol .salzburg .zweitwohnsitz .ab2027 .geltend ⟨100, 12, false, .c, none⟩ (by decide) (by decide)

/-- **Befund: Ein Jahresbetrag, der für eine Wohnung im Rahmen liegt, liegt es auch für jede größere, außer in Tirol.** Für jedes
    Land und jede Art außer der Tiroler Freizeitwohnsitzabgabe, jede Fassung und Stufe: Liegt `betrag` für die Wohnung im Rahmen,
    dann auch für dieselbe Wohnung mit größerer Nutzfläche. Grund: Dort gibt es keinen Mindestbetrag, und der Höchstbetrag fällt nie
    (`rahmen_monoton`). In Tirol gilt das nicht, weil § 4 Abs 3 TFLAG auch einen Mindestbetrag je Stufe vorschreibt, der mit der
    Fläche steigt (`tirol_mindestbetrag_steigt`). -/
theorem innerhalb_bleibt_ausser_tirol (l : Land) (a : Art) (f : Fassung) (s : Stufe) (w : Wohnung) (n betrag : Nat)
    (hl : ¬ (l = .tirol ∧ a = .zweitwohnsitz)) (h : w.nutzflaeche ≤ n)
    (hp : pruefe l a f s w betrag = .innerhalb) : pruefe l a f s { w with nutzflaeche := n } betrag = .innerhalb := by
  unfold pruefe at hp ⊢
  cases hr : rahmen l a f s w with
  | geltenderWertNichtGelesen => rw [hr] at hp; cases hp
  | nichtGefunden => rw [hr] at hp; cases hp
  | rahmen r =>
    rw [hr] at hp
    obtain ⟨r', hr'⟩ := rahmen_unabhaengig_von_flaeche l a f s w n hr
    rw [hr']
    have hm := rahmen_monoton l a f s w n h hr hr'
    have h0 := min_null_ausser_tirol l a f s _ hl hr'
    simp only at hp ⊢
    by_cases hb : r.min ≤ betrag ∧ betrag ≤ r.max
    · have hb' : r'.min ≤ betrag ∧ betrag ≤ r'.max := ⟨by omega, Nat.le_trans hb.2 hm.2⟩
      simp only [hb', and_self, ↓reduceIte]
    · simp only [hb, ↓reduceIte] at hp; cases hp

/-- Beispiel zu `innerhalb_bleibt_ausser_tirol`: Salzburg ab 2027, 1.000 Euro für 100 m² liegen im Rahmen (1.103 Euro), also auch
    für 150 m². -/
example : pruefe .salzburg .zweitwohnsitz .ab2027 .geltend ⟨150, 12, false, .c, none⟩ 100000 = .innerhalb :=
  innerhalb_bleibt_ausser_tirol .salzburg .zweitwohnsitz .ab2027 .geltend ⟨100, 12, false, .c, none⟩ 150 100000
    (by decide) (by decide) (by decide)

/-- **Grenze des Befunds (Tirol): Der Mindestbetrag steigt mit der Fläche.** 200 Euro im Jahr liegen für einen Freizeitwohnsitz
    mit 30 m² im Rahmen (115 bis 309 Euro), für 31 m² nicht mehr (Mindestbetrag 230 Euro, § 4 Abs 3 lit b TFLAG). Ein Betrag der
    kleineren Stufe, der unter dem Mindestbetrag der nächsten liegt, passt also nicht für die größere Wohnung; einer zwischen 230 und
    309 Euro passt für beide (250 Euro). -/
theorem tirol_mindestbetrag_steigt :
    pruefe .tirol .zweitwohnsitz .stichtag2026 .geltend ⟨30, 12, false, .c, none⟩ 20000 = .innerhalb ∧
    pruefe .tirol .zweitwohnsitz .stichtag2026 .geltend ⟨31, 12, false, .c, none⟩ 20000 = .ausserhalb ∧
    pruefe .tirol .zweitwohnsitz .stichtag2026 .geltend ⟨30, 12, false, .c, none⟩ 25000 = .innerhalb ∧
    pruefe .tirol .zweitwohnsitz .stichtag2026 .geltend ⟨31, 12, false, .c, none⟩ 25000 = .innerhalb := by
  decide

/-! ### Vorarlberg: der Jahreshöchstbetrag wirkt wie eine Flächengrenze von 150 m² -/

/-- **Befund (§ 5 Abs 1 ZAG, Beträge des Gesetzes): In jeder der drei Kategorien ist der Jahreshöchstbetrag genau das 150-Fache
    des Höchstsatzes je m²** (2.775 = 150 · 18,50; 2.115 = 150 · 14,10; 1.230 = 150 · 8,20 Euro). Für jede Geschoßfläche `n` ist der
    Höchstbetrag daher der Satz je m² mal der kleineren Zahl aus `n` und 150: Bis 150 m² wächst er mit der Fläche, ab 150 m² nicht
    mehr. Das steht so nicht im Gesetz, es folgt aus seinen Zahlen. Nach § 5 Abs 3 ZAG (`LVB40043985`) ändern sich alle Beträge des Abs 1 „in dem
    Ausmaß“ der Indexänderung, also Sätze und Höchstbeträge im selben Verhältnis; ohne Rundung bliebe die Grenze bei 150 m². Eine
    Rundungsregel nennt Abs 3 nicht, die indexierten Werte sind nicht gelesen; für sie ist der Satz nicht bewiesen. -/
theorem vbg_deckel_150 (a : Art) (f : Fassung) (n mo : Nat) (b : Option Nat) (nb : Bool) (k : Kat) :
    vbgJahr k = 150 * vbgJeQm k ∧
    rahmen .vorarlberg a f .grundbetrag ⟨n, mo, nb, k, b⟩ = .rahmen ⟨0, vbgJeQm k * Nat.min n 150⟩ := by
  cases k <;> refine ⟨rfl, ?_⟩ <;> simp only [rahmen, vbgJeQm, vbgJahr] <;>
    congr 2 <;> simp only [Nat.min_def] <;> split <;> split <;> omega

/-- Beispiel zu `vbg_deckel_150`: Für 200 m² in Kategorie a ist der Höchstbetrag 18,50 Euro mal 150, also 2.775 Euro. -/
example : rahmen .vorarlberg .zweitwohnsitz .stichtag2026 .grundbetrag ⟨200, 12, false, .a, none⟩ = .rahmen ⟨0, 277500⟩ :=
  (vbg_deckel_150 .zweitwohnsitz .stichtag2026 200 12 none false .a).2

/-- Vorarlberg, beide Seiten der 150 m² in jeder Kategorie: bei 149 m² liegt der Höchstbetrag unter dem Jahreshöchstbetrag
    (2.756,50, 2.100,90 und 1.221,80 Euro), bei 150 m² ist er zugleich Flächenbetrag und Jahreshöchstbetrag, bei 151 m² bleibt er
    gleich (statt 2.793,50, 2.129,10 oder 1.238,20 Euro nach dem Satz je m²). -/
theorem vbg_150_beidseitig :
    rahmen .vorarlberg .zweitwohnsitz .stichtag2026 .grundbetrag ⟨149, 12, false, .a, none⟩ = .rahmen ⟨0, 275650⟩ ∧
    rahmen .vorarlberg .zweitwohnsitz .stichtag2026 .grundbetrag ⟨150, 12, false, .a, none⟩ = .rahmen ⟨0, 277500⟩ ∧
    rahmen .vorarlberg .zweitwohnsitz .stichtag2026 .grundbetrag ⟨149, 12, false, .b, none⟩ = .rahmen ⟨0, 210090⟩ ∧
    rahmen .vorarlberg .zweitwohnsitz .stichtag2026 .grundbetrag ⟨149, 12, false, .c, none⟩ = .rahmen ⟨0, 122180⟩ ∧
    rahmen .vorarlberg .zweitwohnsitz .stichtag2026 .grundbetrag ⟨151, 12, false, .a, none⟩ = .rahmen ⟨0, 277500⟩ ∧
    rahmen .vorarlberg .zweitwohnsitz .stichtag2026 .grundbetrag ⟨150, 12, false, .b, none⟩ = .rahmen ⟨0, 211500⟩ ∧
    rahmen .vorarlberg .zweitwohnsitz .stichtag2026 .grundbetrag ⟨151, 12, false, .b, none⟩ = .rahmen ⟨0, 211500⟩ ∧
    rahmen .vorarlberg .zweitwohnsitz .stichtag2026 .grundbetrag ⟨150, 12, false, .c, none⟩ = .rahmen ⟨0, 123000⟩ ∧
    rahmen .vorarlberg .zweitwohnsitz .stichtag2026 .grundbetrag ⟨151, 12, false, .c, none⟩ = .rahmen ⟨0, 123000⟩ ∧
    vbgJeQm .a * 151 = 279350 ∧ vbgJeQm .b * 151 = 212910 ∧ vbgJeQm .c * 151 = 123820 := by
  decide

/-! ### Die Anpassungsverordnungen, nachgerechnet

§ 4 Abs 4 TFLAG (`LTI40048099`) und § 7 Abs 4 ZWAG (`LSB40026215`) verlangen, die Höchstbeträge „entsprechend anzupassen“, sobald sich der Index um mehr als
10 v.H. bzw. 5 % geändert hat; § 7 Abs 3 K-ZWAG (`LKT40004694`) verlangt die Neufestsetzung „entsprechend den Änderungen“ des Index ab 5 vH. Ein
Faktor steht in den Verordnungen von Tirol und Salzburg nicht (RIS-Text gelesen); von der K-ZwaHV gibt das RIS nur die Beträge in der
Anmerkung zu § 7 Abs 2 K-ZWAG wieder. Die folgenden Sätze zeigen, welcher eine Faktor alle Beträge einer Verordnung zugleich
erklärt, mit der Rundungsregel des jeweiligen Gesetzes (Lesart: alle Beträge einer Verordnung mit demselben Faktor; die
Indexwerte selbst sind nicht gelesen, sie stehen nicht im RIS). -/

/-- § 4 Abs 4 Satz 3 TFLAG (`LTI40048099`: „auf ganze Euro kaufmännisch zu runden“), § 7 Abs 4 Satz 3 ZWAG (`LSB40026215`: „können dabei auf ganze Euro
    kaufmännisch gerundet werden“): der Betrag `betragCent` mal `zaehler / nenner`, auf ganze Euro gerundet, ab 50 Cent auf. -/
def anpassenEuro (betragCent zaehler nenner : Nat) : Nat :=
  (betragCent * zaehler + 50 * nenner) / (100 * nenner) * 100

/-- § 7 Abs 3 Satz 2 K-ZWAG (`LKT40004694`): der Betrag `betragCent` mal `zaehler / nenner`, auf zehn Cent gerundet, „wobei Beträge über 5 Cent
    aufzurunden anderenfalls abzurunden sind“ (Lesart: ein Rest von genau 5 Cent wird abgerundet, ein Rest darüber, auch mit
    Bruchteilen eines Cents, aufgerundet). Setzt `nenner ≥ 1` voraus. -/
def anpassenZehnCentKtn (betragCent zaehler nenner : Nat) : Nat :=
  (betragCent * zaehler + 5 * nenner - 1) / (10 * nenner) * 10

/-- **Befund (Tirol, Verordnung LGBl. Nr. 85/2025): Alle sieben Höchstbeträge ergeben sich aus den Beträgen des § 4 Abs 3 TFLAG
    mit demselben Faktor 1,102 (plus 10,2 %) und kaufmännischer Rundung auf ganze Euro** (280 Euro werden 308,56, gerundet 309 Euro;
    2.530 Euro werden 2.788,06, gerundet 2.788 Euro). Die Mindestbeträge passt die Verordnung nicht an; § 4 Abs 4 nennt nur die
    Höchstbeträge. -/
theorem tirol_vo_faktor : tirolMaxGrund.map (anpassenEuro · 1102 1000) = tirolMaxGeltend := by decide

/-- Tirol: Der Faktor ist in Promille eindeutig. Jeder Faktor `p / 1000`, der schon die ersten beiden Stufen (280 → 309 und
    560 → 617 Euro) trifft, ist 1,102. -/
theorem tirol_vo_faktor_eindeutig (p : Nat)
    (h1 : anpassenEuro 28000 p 1000 = 30900) (h2 : anpassenEuro 56000 p 1000 = 61700) : p = 1102 := by
  unfold anpassenEuro at h1 h2; omega

/-- Beispiel zu `tirol_vo_faktor_eindeutig`: Die Annahmen sind mit 1,102 erfüllt; eine Erhöhung um genau 10 % (1,100) trifft die
    ersten beiden Stufen nicht zugleich. -/
example : (anpassenEuro 28000 1102 1000 = 30900 ∧ anpassenEuro 56000 1102 1000 = 61700) ∧
    ¬ (anpassenEuro 28000 1100 1000 = 30900 ∧ anpassenEuro 56000 1100 1000 = 61700) :=
  ⟨by decide, fun ⟨h1, h2⟩ => absurd (tirol_vo_faktor_eindeutig 1100 h1 h2) (by decide)⟩

/-- Tirol, beide Seiten des Faktors: 1,101 und 1,103 treffen die Verordnung nicht (560 Euro würden 617 bzw. 618 Euro, 280 Euro
    würden 308 bzw. 309 Euro; schon eine Stufe weicht ab). -/
theorem tirol_vo_faktor_nachbarn :
    tirolMaxGrund.map (anpassenEuro · 1101 1000) ≠ tirolMaxGeltend ∧
    tirolMaxGrund.map (anpassenEuro · 1103 1000) ≠ tirolMaxGeltend := by
  decide

/-- **Befund (Salzburg): Beide Verordnungen sind mit einer Erhöhung um 5 % erklärt.** Die Beträge der Verordnung LGBl. Nr. 88/2024
    (ab 2025) sind ohne Rundung genau das 1,05-Fache der Beträge des § 7 Abs 2 und § 13 Abs 2 ZWAG (400 → 420 Euro, 2.500 → 2.625
    Euro); die der Verordnung LGBl. Nr. 114/2026 (ab 2027) sind die Beträge ab 2025 mal 1,05, kaufmännisch auf ganze Euro gerundet
    (1.050 Euro werden 1.102,50, gerundet 1.103 Euro), und zwar die Spalte der Neubauwohnungen für sich. Welcher Faktor genau
    zugrunde lag, legen gerundete Beträge nur auf ein Intervall fest (ab 2027: von 1,05 bis knapp 1,0501; auf vier Kommastellen nur
    1,0500, `sbg_vo_faktor_eindeutig`). -/
theorem sbg_vo_fuenf_prozent :
    sbgGrund.map (· * 105 / 100) = sbg2026 ∧ sbgGrund.map (anpassenEuro · 105 100) = sbg2026 ∧
    sbg2026.map (anpassenEuro · 105 100) = sbg2027 ∧
    (sbg2026.map (· * 2)).map (anpassenEuro · 105 100) = sbg2027Neubau := by
  decide

/-- Die Spalte der Neubauwohnungen der Verordnung LGBl. Nr. 88/2024 § 2 (`LSB40028686`, gelesen: „bis 40 m² 840 € 420 €“ bis
    „> 220 m² 5.250 € 2.625 €“) ist genau das Doppelte der Spalte der sonstigen Wohnungen; `sbg2026.map (· * 2)` gibt sie wieder, mit
    den Beträgen der Verordnung verglichen. -/
example : sbg2026.map (· * 2) = [84000, 147000, 210000, 273000, 336000, 399000, 462000, 525000] := by decide

/-- Salzburg 2027: Der Faktor ist auf vier Kommastellen eindeutig. Jeder Faktor `p / 10000`, der die Zeilen „> 70 bis 100 m²“
    von § 1 der Verordnungen LGBl. Nr. 88/2024 und 114/2026 (`LSB40028685`, `LSB40032063`) (1.050 → 1.103 Euro) und „> 220 m²“ (2.625 → 2.756 Euro) trifft, ist 1,0500. -/
theorem sbg_vo_faktor_eindeutig (p : Nat)
    (h1 : anpassenEuro 105000 p 10000 = 110300) (h2 : anpassenEuro 262500 p 10000 = 275600) : p = 10500 := by
  unfold anpassenEuro at h1 h2; omega

/-- Beispiel zu `sbg_vo_faktor_eindeutig`: Die Annahmen sind mit 1,0500 erfüllt; 1,0400 trifft die beiden Zeilen nicht zugleich. -/
example : (anpassenEuro 105000 10500 10000 = 110300 ∧ anpassenEuro 262500 10500 10000 = 275600) ∧
    ¬ (anpassenEuro 105000 10400 10000 = 110300 ∧ anpassenEuro 262500 10400 10000 = 275600) :=
  ⟨by decide, fun ⟨h1, h2⟩ => absurd (sbg_vo_faktor_eindeutig 10400 h1 h2) (by decide)⟩

/-- **Befund (Salzburg ab 2027): Weil jede Spalte für sich gerundet wird, weicht der Neubaubetrag vom Doppelten des Betrags für
    sonstige Wohnungen um bis zu einen Euro ab, in beide Richtungen.** In jeder Zeile liegt der Unterschied bei höchstens 100 Cent;
    bei 70 bis 100 m² ist der Neubaubetrag um einen Euro niedriger (2.205 statt 2.206 Euro, `sbg_neubau_2027_nicht_doppelt`), bei
    100 bis 130 m² um einen Euro höher (2.867 statt 2.866 Euro). -/
theorem sbg_neubau_rundung :
    (∀ i, i < 8 → wert sbg2027Neubau i ≤ 2 * wert sbg2027 i + 100 ∧ 2 * wert sbg2027 i ≤ wert sbg2027Neubau i + 100) ∧
    wert sbg2027Neubau 2 + 100 = 2 * wert sbg2027 2 ∧ wert sbg2027Neubau 3 = 2 * wert sbg2027 3 + 100 := by
  decide

/-- **Befund (Kärnten, K-ZwaHV LGBl. Nr. 87/2013): Die vier Höchstsätze ab 21. 12. 2013 passen zu einem gemeinsamen Faktor,
    aber nicht zu 1,18.** Mit dem Faktor 1,179 und der Rundung des § 7 Abs 3 K-ZWAG auf zehn Cent ergeben sich 11,80, 23,60, 41,30
    und 64,80 Euro aus 10, 20, 35 und 55 Euro (55 · 1,179 = 64,845: Rest 4,5 Cent, abgerundet). Mit 1,18 wären es 64,90 Euro in der
    letzten Stufe (und 41,30 in der dritten). -/
theorem ktn_vo_faktor :
    ktnGrund.map (anpassenZehnCentKtn · 1179 1000) = ktnGeltend2026 ∧
    ktnGrund.map (anpassenZehnCentKtn · 1180 1000) = [1180, 2360, 4130, 6490] := by
  decide

/-- Kärnten: Der Faktor ist in Promille eindeutig. Jeder Faktor `p / 1000`, der die dritte und vierte Stufe (35 → 41,30 und
    55 → 64,80 Euro) trifft, ist 1,179. -/
theorem ktn_vo_faktor_eindeutig (p : Nat)
    (h3 : anpassenZehnCentKtn 3500 p 1000 = 4130) (h4 : anpassenZehnCentKtn 5500 p 1000 = 6480) : p = 1179 := by
  unfold anpassenZehnCentKtn at h3 h4; omega

/-- Beispiel zu `ktn_vo_faktor_eindeutig`: Die Annahmen sind mit 1,179 erfüllt; 1,180 trifft die dritte und vierte Stufe nicht
    zugleich. -/
example : (anpassenZehnCentKtn 3500 1179 1000 = 4130 ∧ anpassenZehnCentKtn 5500 1179 1000 = 6480) ∧
    ¬ (anpassenZehnCentKtn 3500 1180 1000 = 4130 ∧ anpassenZehnCentKtn 5500 1180 1000 = 6480) :=
  ⟨by decide, fun ⟨h3, h4⟩ => absurd (ktn_vo_faktor_eindeutig 1180 h3 h4) (by decide)⟩

/-- Die Rundungsregel des § 7 Abs 3 K-ZWAG an ihrer Grenze (Lesart): Ein Rest von genau 5 Cent wird abgerundet (41,25 → 41,20
    Euro), 6 Cent werden aufgerundet (41,26 → 41,30 Euro), 4 Cent abgerundet. Anders der Wortlaut des § 8 Abs 2 K-ZWAG 2027 (`LKT40021118`) für die
    Indexanpassung ab 2028 („ab fünf Cent aufzurunden“, nicht modelliert). Hier mit dem Faktor 1, also nur die Rundung. -/
theorem ktn_rundung_grenze :
    anpassenZehnCentKtn 4125 1 1 = 4120 ∧ anpassenZehnCentKtn 4126 1 1 = 4130 ∧ anpassenZehnCentKtn 4124 1 1 = 4120 := by
  decide

/-! ### Grenzbeispiele aus dem Mutationstest (Review PR #888)

Die folgenden Beispiele fassen Stellen, die der Mutationstest als ungeprüft gezeigt hat (Beträge des Gesetzes in Tirol und
Kärnten, Neubau nur im Leerstand, Schwellen, Schuldner, Rundung); sie ändern kein Modell. -/

/-- Tirol, Grundbetrag (Höchstbeträge des Gesetzes, § 4 Abs 3 lit a bis g TFLAG), jede Stufe an ihrer oberen Grenze und die
    erste Fläche der obersten Stufe: Mindest- und Höchstbetrag in Cent. -/
example :
    rahmen .tirol .zweitwohnsitz .stichtag2026 .grundbetrag ⟨30, 12, false, .c, none⟩ = .rahmen ⟨11500, 28000⟩ ∧
    rahmen .tirol .zweitwohnsitz .stichtag2026 .grundbetrag ⟨60, 12, false, .c, none⟩ = .rahmen ⟨23000, 56000⟩ ∧
    rahmen .tirol .zweitwohnsitz .stichtag2026 .grundbetrag ⟨90, 12, false, .c, none⟩ = .rahmen ⟨34000, 81000⟩ ∧
    rahmen .tirol .zweitwohnsitz .stichtag2026 .grundbetrag ⟨150, 12, false, .c, none⟩ = .rahmen ⟨49000, 115000⟩ ∧
    rahmen .tirol .zweitwohnsitz .stichtag2026 .grundbetrag ⟨200, 12, false, .c, none⟩ = .rahmen ⟨68000, 161000⟩ ∧
    rahmen .tirol .zweitwohnsitz .stichtag2026 .grundbetrag ⟨250, 12, false, .c, none⟩ = .rahmen ⟨88000, 207000⟩ ∧
    rahmen .tirol .zweitwohnsitz .stichtag2026 .grundbetrag ⟨251, 12, false, .c, none⟩ = .rahmen ⟨106000, 253000⟩ := by
  decide

/-- Kärnten: Höchstsätze je Monat in jeder Stufe, Grundbetrag bis 2026 (§ 7 Abs 2 lit a bis d K-ZWAG: 10, 20, 35, 55 Euro) und
    ab 2027 (§ 8 Abs 1 K-ZWAG 2027: 24, 47, 83, 130 Euro), je an der oberen Grenze der Stufe und eine Fläche darüber. -/
example :
    rahmen .kaernten .zweitwohnsitz .stichtag2026 .grundbetrag ⟨30, 1, false, .c, none⟩ = .rahmen ⟨0, 1000⟩ ∧
    rahmen .kaernten .zweitwohnsitz .stichtag2026 .grundbetrag ⟨60, 1, false, .c, none⟩ = .rahmen ⟨0, 2000⟩ ∧
    rahmen .kaernten .zweitwohnsitz .stichtag2026 .grundbetrag ⟨90, 1, false, .c, none⟩ = .rahmen ⟨0, 3500⟩ ∧
    rahmen .kaernten .zweitwohnsitz .stichtag2026 .grundbetrag ⟨91, 1, false, .c, none⟩ = .rahmen ⟨0, 5500⟩ ∧
    rahmen .kaernten .zweitwohnsitz .ab2027 .geltend ⟨30, 1, false, .c, none⟩ = .rahmen ⟨0, 2400⟩ ∧
    rahmen .kaernten .zweitwohnsitz .ab2027 .geltend ⟨31, 1, false, .c, none⟩ = .rahmen ⟨0, 4700⟩ ∧
    rahmen .kaernten .zweitwohnsitz .ab2027 .geltend ⟨60, 1, false, .c, none⟩ = .rahmen ⟨0, 4700⟩ ∧
    rahmen .kaernten .zweitwohnsitz .ab2027 .geltend ⟨61, 1, false, .c, none⟩ = .rahmen ⟨0, 8300⟩ := by
  decide

/-- Tirol-Leerstand: 30 v.H. des Basismietwerts, kaufmännisch auf ganze Cent gerundet: 30 % von 15 Cent sind 4,5 Cent, gerundet
    5 Cent (10 m², zwölf Monate: 6,00 Euro); 30 % von 14 Cent sind 4,2 Cent, gerundet 4 Cent (4,80 Euro). -/
example :
    rahmen .tirol .leerstand .stichtag2026 .geltend ⟨10, 12, false, .c, some 15⟩ = .rahmen ⟨0, 600⟩ ∧
    rahmen .tirol .leerstand .stichtag2026 .geltend ⟨10, 12, false, .c, some 14⟩ = .rahmen ⟨0, 480⟩ := by
  decide

/-- Salzburg, Grundbetrag: Nur beim Leerstand gilt für Neubauwohnungen das Doppelte (§ 13 Abs 2 ZWAG: 2.000 statt 1.000 Euro für
    mehr als 70 bis 100 m²); bei der Zweitwohnsitzabgabe (§ 7 Abs 2) gibt es keine Neubau-Spalte. -/
example :
    rahmen .salzburg .leerstand .stichtag2026 .grundbetrag ⟨100, 12, true, .c, none⟩ = .rahmen ⟨0, 200000⟩ ∧
    rahmen .salzburg .leerstand .stichtag2026 .grundbetrag ⟨100, 12, false, .c, none⟩ = .rahmen ⟨0, 100000⟩ ∧
    rahmen .salzburg .zweitwohnsitz .stichtag2026 .grundbetrag ⟨100, 12, true, .c, none⟩ = .rahmen ⟨0, 100000⟩ := by
  decide

/-- Ohne gelesenes Landesgesetz bleibt es bei `nichtGefunden`, auch in der Prüfung (nicht `geltenderWertNichtGelesen`). -/
example :
    pruefe .burgenland .zweitwohnsitz .stichtag2026 .geltend ⟨50, 12, false, .c, none⟩ 1000 = .nichtGefunden ∧
    pruefe .kaernten .leerstand .stichtag2026 .geltend ⟨50, 12, false, .c, none⟩ 1000 = .nichtGefunden := by
  decide

/-- Wochenschwellen an beiden Seiten: Steiermark und Salzburg (Leerstand) 26 Wochen; Vorarlberg 26 (`schwelle_ktn_2027`);
    Salzburg und Steiermark als Zweitwohnsitzabgabe und Tirol nennen keine Wochenschwelle (`none`). -/
example :
    ueberSchwelle .steiermark .leerstand .stichtag2026 26 = some false ∧ ueberSchwelle .steiermark .leerstand .stichtag2026 27 = some true ∧
    ueberSchwelle .salzburg .leerstand .stichtag2026 26 = some false ∧ ueberSchwelle .salzburg .leerstand .stichtag2026 27 = some true ∧
    ueberSchwelle .salzburg .zweitwohnsitz .stichtag2026 30 = none ∧ ueberSchwelle .steiermark .zweitwohnsitz .stichtag2026 30 = none ∧
    ueberSchwelle .tirol .leerstand .stichtag2026 30 = none := by
  decide

/-- Schuldner bei Überlassung, beidseitig der Grenzen und für jedes Land: Salzburg Zweitwohnsitz ab sechs Monaten der Inhaber, Leerstand
    immer der Eigentümer; Tirol-Leerstand der Inhaber; Kärnten Zweitwohnsitz nur bei Überlassung für länger als zwölf Monate der Inhaber,
    Kärnten-Leerstand nicht gefunden (`none`); Vorarlberg der Eigentümer. -/
example :
    schuldner .salzburg .zweitwohnsitz (some 5) = some .eigentuemer ∧ schuldner .salzburg .zweitwohnsitz (some 6) = some .inhaber ∧
    schuldner .salzburg .leerstand (some 12) = some .eigentuemer ∧ schuldner .tirol .leerstand (some 3) = some .inhaber ∧
    schuldner .kaernten .zweitwohnsitz (some 12) = some .eigentuemer ∧ schuldner .kaernten .zweitwohnsitz (some 13) = some .inhaber ∧
    schuldner .kaernten .zweitwohnsitz none = some .inhaber ∧ schuldner .kaernten .leerstand none = none ∧
    schuldner .vorarlberg .zweitwohnsitz (some 24) = some .eigentuemer := by
  decide

/-- Kärntner Abschlag (§ 8 Abs 3 und 4 K-ZWAG 2027): 0, 10, 15 und 20 vH je nach Zahl der fehlenden Ausstattungsmerkmale, dazu 25 vH bei
    pauschalierter Aufenthaltsabgabe. -/
example :
    ktnAbschlagProzent 0 false = 0 ∧ ktnAbschlagProzent 1 false = 10 ∧ ktnAbschlagProzent 2 false = 15 ∧
    ktnAbschlagProzent 3 false = 20 ∧ ktnAbschlagProzent 0 true = 25 ∧ ktnAbschlagProzent 2 true = 40 := by
  decide

/-- Kaufmännische Rundung auf ganze Euro an der Grenze (`anpassenEuro`): 50,49 Euro werden 50 Euro, 50,50 Euro werden 51 Euro. -/
example : anpassenEuro 10098 1 2 = 5000 ∧ anpassenEuro 10100 1 2 = 5100 := by
  decide

end AustrianLawLean.LandesAbg.Wohnsitzabgaben
