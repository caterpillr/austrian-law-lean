# Review: Fertigstellung Wettunternehmer Burgenland, Niederösterreich, Kärnten

Geprüft gegen die RIS-Texte im Zwischenspeicher (Gesamtfassungen der drei Gesetze, dort vorhandene Entscheidungen), ohne Netzabfrage,
Gegenprobe vor dem Lesen der Modellrümpfe. Kein Gate gelaufen, keine Lean-Prüfung. Pfade relativ zu `AustrianLawLean/`.
Klassen: 1 falsches Ergebnis, 2 falsche Aussage in Prosa oder Name, 3 Lücke oder fehlende Lesart, 4 Wortlaut.

## Funde

### Klasse 1

1. **Hoch. `KrntTBWG/Strafen.lean`, `schwerHoechstbetrag`, `schwerLesartM`, `schwerLesartN`, Kopf; `Fragen/WettenLaender.lean`, Fragen zu § 12e.**
   § 12e Abs 2 erfasst nicht jeden schweren Verstoß gegen § 9c, sondern nur die ‚sinngemäß für anwendbar erklärten Bestimmungen‘ einer
   Aufzählung: § 5 Z 1, 2, 4, 5, § 6 Abs 1 Z 1 bis 5, Abs 2 Z 1, Abs 3, § 7 Abs 5 bis 7, § 9 Abs 3, § 9a Abs 1, § 11 Abs 1, 3, 4,
   § 16 Abs 1, 2, 4, 5, § 17, § 21 Abs 1 Z 3, § 23 Abs 4, § 24 Abs 1 bis 4 und 6 FM-GwG. Das Zitat im Kopf kürzt gerade diese Liste mit
   „…“ weg. Die Risikoanalyse nach § 9c Abs 1 (§ 4 FM-GwG) steht nicht darin: auch schwer oder wiederholt verletzt bleibt es bei
   Abs 1 (22 000 Euro). Das Modell liefert dafür bis zu 1 000 000 Euro. Die Frage „Bei schweren Fällen gilt Abs 2“ ist in dieser
   Allgemeinheit falsch.
   Ändern: Eingabe, ob die verletzte Bestimmung in der Liste des Abs 2 steht (sonst 22 000 Euro), Liste wörtlich zitieren, Frage und
   Befund anpassen, Beispiel Risikoanalyse.

2. **Mittel bis hoch. `NOeWettG/Wettschutz.lean`, `abstandGewahrt`.**
   § 31 Abs 6: ‚Der Mindestabstand nach § 4 Abs. 2 und die Anhörung nach § 5 Abs. 7 gilt nicht für jene Wettannahmestellen, die nach dem
   Gesetz über die Tätigkeit der Totalisateure und Buchmacher zum Zeitpunkt des Inkrafttretens dieses Gesetzes betrieben werden durften.‘
   Das ist kein ausgelaufenes Übergangsrecht, sondern eine dauerhafte Ausnahme für Altbestand. Für eine solche Stelle mit 50 m Abstand
   gibt die Funktion am Stichtag 2026 `some false`. Der Kopf nennt § 31 nur pauschal als nicht modelliert, das Prüfblatt führt ihn als
   Übergang. Ändern: Parameter `altbestand` (dann `some true`), Grenzfall als Beispiel.

### Klasse 2

3. **Mittel. `NOeWettG/Strafen.lean`, Kopf ‚Lesarten‘ und ‚Befunde‘.** „Die Lesarten unterscheiden sich erst ab einem Gewinn von mehr
   als 10 000 Euro“ ist falsch für den nicht bezifferbaren Gewinn: Lesart A gibt 1 000 000 Euro, Lesart B (Deckel 20 000 Euro bleibt)
   20 000 Euro. Im Abschnitt ‚Befunde‘ steht der Satz
   unmittelbar neben Lesart C, die schon unterhalb von 10 000 Euro abweicht. Ändern: Satz auf A und B bei beziffertem Gewinn beschränken.
4. **Mittel. `Fragen/WettenLaender.lean`, Burgenland, 1 001 Heller Gewinn.** „**Offen** … 110 Heller?“: Anlage 1 Anmerkung 3 ist
   zwingend, 110 Heller scheiden fest aus. Offen ist nur, was stattdessen gilt (51 oder gerundet 50, Anmerkung 2). Ändern: entweder
   „**Nein**“ zu 110 Heller oder die Frage nach dem richtigen Betrag stellen.
5. **Niedrig. `KrntTBWG/Bewilligung.lean`, Kopf.** (a) „Das Modell nimmt kein Datum an“: `reichtAm`, `gesamtRahmenAm` und
   `voruebergehendAm` nehmen einen Stichtag. (b) „‚im Kalenderjahr‘ gilt für beide Grenzen; das Modell nimmt die Zahl der Tage ohne
   Kalenderjahr-Bezug“ widerspricht sich und passt nicht zur Frage, die die Lesart offen nennt. Ändern: beide Sätze neu fassen.

### Klasse 3

6. **Mittel. `NOeWettG/Strafen.lean`, `schwerGeldstrafeAm`.** Die Funktion entscheidet die offene Lesart (immer A), die Gegenstücke in
   Burgenland und Kärnten geben bei Abweichung `none`. A und B gehen auseinander bei nicht bezifferbarem Gewinn und über 10 000 Euro,
   A und die im Kopf ebenfalls als offen geführte Lesart C auch bei jedem Gewinn unter 10 000 Euro. Ändern: `none`, wo die Lesarten
   auseinandergehen, oder „LesartA“ in den Funktionsnamen (auch `some 0` ergibt heute eine Höchststrafe von 0 Euro).
7. **Niedrig bis mittel. `false` liest sich als „erlaubt“.** `KrntTBWG/Wettschutz.lean`, `liveVerboten` (`some false` für Endergebnis
   und Teilspielzeit, obwohl § 10a Abs 1 weiter verbietet); `NOeWettG/Wettschutz.lean`, `liveWetteUnzulaessig` (§ 8 Abs 1 bleibt),
   `sorgfaltBetrag`, `sorgfaltTransfer` (§ 15 Abs 1 Z 1, 4, 5 lösen unabhängig vom Betrag aus); `BgldWettGebG/Sorgfalt.lean`,
   `sorgfaltJeSpieltag`, `ausweisBeiGewinn` (§ 2e Abs 1 andere Ziffern). Nur `verbotenAlterOderEinsatz` sagt, dass `false` bloß „diese
   Verbote greifen nicht“ heißt. Ändern: diesen Satz in die übrigen Docstrings; bei `ohne_karte_unter_hoechsteinsatz` nicht „darf“.
8. **Niedrig. `BgldWettGebG/Strafen.lean`.** § 11 Abs 1 Satz 2 (‚Für jeden Wiederholungsfall und bei fortgesetzter Außerachtlassung,
   für jede fruchtlose Mahnung kann eine weitere Ordnungsstrafe bis zum genannten Höchstbetrage verhängt werden.‘) ist weder modelliert
   noch unter ‚Nicht modelliert‘ genannt; 2 180 Euro ist damit kein Gesamtdeckel. Ändern: nennen.
9. **Niedrig. `BgldWettGebG/Gebuehren.lean`, ‚Nicht modelliert‘; Prüfblatt, Zeile §§ 6 bis 8.** „ändert keinen Betrag“ stimmt nicht:
   § 6 Abs 3 (Buchwetten: Einsatzgebühr nur nach dem tatsächlich geleisteten Einsatz, Gutschriften gleichgestellt) und § 6 Abs 4
   (Rückvergütung bei rückgängig gemachter Wette) ändern die geschuldete Einsatzgebühr. Ändern: nennen oder den Einsatz als
   „tatsächlich geleistet“ bezeichnen.

### Klasse 4

10. **Niedrig. `BgldWettGebG/Gebuehren.lean`, ‚Befunde‘ und Beispielkommentar.** „bis zumindest 1 055“, „1 055 noch offen, 1 060 nicht
    mehr“: die Grenze liegt genau bei 1 059 Heller (Deckel 109 < 110), ab 1 060 Heller gilt wieder 110. Ändern: 1 059 nennen und als
    Beispiel prüfen.

### Hinweise ohne Nummer

* `BgldWettGebG/Sorgfalt.lean`, `meldungDrittland`: Der Docstring nennt die Zusammenrechnung verbundener Transaktionen nach § 2g Abs 3
  nicht.
* `BgldWettGebG/Strafen.lean`, Kopf: Zum zitierten Text (LBG40022531) gehört die Inkrafttretensregel des § 19 Abs 3 (LGBl 36/2020),
  nicht nur § 19 Abs 2.
* `BgldWettGebG/Sorgfalt.lean` und die Strafen-Module haben teils keine Abschnitte ‚Befunde‘ und ‚Rechtsprechung‘.
* Die neuen Module fehlten in der erzeugten `AustrianLawLean.lean` (Integration mit `tools/module_erzeugen.py`).

## Nachgeprüft ohne Befund

* Anlage 1: Stufen und Grenze 20 Heller, Deckel aus Anmerkung 3 (51 Heller bei 1 001 auf 1 000), `none` über dem Deckel.
* Burgenland: 6, 5, 20 Prozent, Mindestbetrag 10 Heller, 48 Stunden (§ 9), zehnfache Gebühr (§ 10), Schwellen §§ 2a Abs 7, 2b, 2e, 2g.
* Höchstbeträge 2 180, 7 260, 20 000, 22 000 und 1 000 000 Euro.
* Niederösterreich: 18 Jahre, mehr als 500 Euro, mehr als 100 Euro (Karte, Terminal), mehr als 2 000 und 1 000 Euro, mehr als 100 m,
  150 000 Euro.
* Kärnten: mehr als 70 Euro, ab 2 000 Euro, 2 bis 8 Uhr, zwei und drei Jahre. § 5 Abs 1a: 0 vorhanden und 6 beantragt 435 600,
  7 beantragt 500 000; 4 und 3 offen ist eine vertretbare Lesart.
* § 23 Abs 2 NÖ (halber Monat 15 von 30, 16 von 31). Frist für März 2027: 15. Mai Samstag, 17. Mai Pfingstmontag, Ende 18. Mai.
  April 2027: 15. Juni.
* Die Stichtage der Module passen zu den Fassungsdaten; die nachgelesenen Zitate stehen im genannten Absatz.
* Prüfblatt, drei Abschnitte „ohne Wirkung“ nachgelesen: Niederösterreich §§ 16 bis 20 (keine weitere Schwelle) und Kärnten §§ 6 bis 9
  (kein Betrag) bestätigt; Burgenland §§ 6 bis 8 nicht (Fund 9).
* Rechtsprechung nachgeprüft (Kärnten, lokale Falldatei): In den Normlisten steht § 5 nicht; ‚gemäß § 5‘ kommt im Text der
  Entscheidungen vom 24. Jänner 2024 und vom 5. Juni 2015 ohne Auslegung vor. Die Entscheidung von 2024 zitiert § 12 Abs 3 nur und hebt
  das Straferkenntnis mangels Nachweises auf. Bestätigt. Eine Entscheidung steht in der Liste doppelt (KLVwG-1623/6/2015), es sind also
  vier verschiedene, nicht fünf.
* Niederösterreich: LVwG-S-2542/001-2023, Strafe von 1 000 auf 250 Euro herabgesetzt, wie im Kopf.

## Gegenprobe

* Burgenland: 20 Heller Gewinn keine Gewinnstgebühr; 1 000 auf 1 000 Heller 50; 1 001 bis 1 059 offen (nie 110); ab 1 060 wieder 110.
  Schwere Übertretung ohne bezifferbaren Gewinn: eine Million Euro, nur für §§ 2a bis 2h. Abweichung: Fund 10, Frage in Fund 4.
* Niederösterreich: 500 Euro nicht, 500,01 Euro verboten; 100 m zu wenig, außer Tabakfachgeschäft oder Altbestand nach § 31 Abs 6
  (Fund 2). Gewinn nicht bezifferbar: je nach Lesart 1 000 000 oder 20 000 Euro (Funde 3 und 6).
* Kärnten: 70 Euro ohne Karte, 70,01 Euro mit. Schwere Verletzung der Risikoanalyse: 22 000 Euro (Fund 1); schwere Verletzung einer
  Bestimmung aus der Liste, Nutzen 100 Euro: offen.

## Erledigung

| Nr | Erledigt durch |
|---|---|
| 1 | `KrntTBWG.schwerHoechstbetrag` hat die Eingabe `gelistet`; die Liste steht im Kopf von `KrntTBWG/Strafen.lean`; Frage angepasst |
| 2 | `NOeWettG.abstandGewahrt` hat die Eingabe `altbestand` (§ 31 Abs 6) |
| 3 | Aussage auf A gegen B bei beziffertem Gewinn eingeschränkt |
| 4 | Frage zu 1 001 Heller beginnt mit Nein |
| 5 | Kopf von `KrntTBWG/Bewilligung.lean` berichtigt |
| 6 | umbenannt in `schwerGeldstrafeLesartAAm` |
| 7 | Doc-Kommentare sagen, dass `some false` nur diesen Auslöser verneint; „darf“ gestrichen |
| 8 | § 11 Abs 1 zweiter Satz unter „Nicht modelliert“ |
| 9 | § 6 Abs 3 und 4 im Kopf und im Prüfblatt |
| 10 | 1 059 Heller genannt und als Beispiel geprüft |
| Anmerkungen | § 2g Verbundregel, § 19 Abs 3, Abschnitte Befunde und Rechtsprechung ergänzt; Sammeldatei bei der Integration erzeugt |
