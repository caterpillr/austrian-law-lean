# Review vor dem PR: Tierrecht des Bundes (TTG 2007, TVG 2012)

Geprüft: `TTG/Transport.lean`, `TVG/Genehmigung.lean`, `Fragen/Tierrecht.lean` gegen die RIS-Texte vom 23. 12. 2026 und die
zwischengespeicherten früheren Fassungen (`NOR40089267`, `NOR40089270`, `NOR40145520`). Nur gelesen, nicht gebaut, kein Mutationstest,
keine RIS-Abfrage.

Die Zitate in „…“ der drei Dateien finden sich (an `…` geteilt) im Gesetzestext. Zahlen und Grenzen (270/480/510 Minuten, 480/600,
21/28 Tage, Strafbeträge, 30 vH, 6 und 3 Wochen, 15 Werktage, Stichtage) stimmen. Die frühere Fassung des § 21 Abs 1 TTG ist im Kopf
richtig wiedergegeben.

## Befunde

### Klasse 1

Keine.

### Klasse 2

1. **§ 18 Abs 2 TTG, Bezug von „am Ende ihrer Nutzungsdauer, die für die Schlachtung vorgesehen sind“** (`TTG.nutztierDauerZulaessig`,
   Kopf unter „Modellierte Bestimmungen“ und „Lesarten: Legehennen“). Das Modell bezieht den Zusatz auf die ganze Aufzählung. Damit hätten
   Nutz- und Zuchttiere, die nicht zur Schlachtung gehen, keine Grenze aus § 18, und für ein zur Schlachtung bestimmtes Nutzrind stünden
   Abs 1 („Schlachttiere“, 4,5 Stunden) und Abs 2 (8 Stunden) nebeneinander. Näher liegt: Abs 1 erfasst Schlachttiere, Abs 2 Nutz- und
   Zuchttiere überhaupt „sowie Legehennen am Ende ihrer Nutzungsdauer, die für die Schlachtung vorgesehen sind“. Vorschlag: diese Lesart
   in Kopf und Docstring führen, die andere als Gegenlesart nennen. Die Zahlen im Code bleiben.

### Klasse 3

2. **`TTG.kaelber_regel_nur_ab_2025`, Docstring:** „ist ein 25 Tage altes Kalb mit schlechter Gesundheit zulässig“. Bewiesen ist nur
   die Altersbedingung; Abs 3, 5 und die Verordnung (EG) Nr. 1/2005 bleiben offen. Vorschlag: „erfüllt … die Altersbedingung“.
3. **Anwendungsbereich fehlt als Annahme.** § 1 TTG verlangt eine Verbindung „mit einer wirtschaftlichen Tätigkeit“. § 1 Abs 1 TVG nennt
   die geschützten Tiere, Abs 2 nimmt Praktiken aus (Landwirtschaft, Tiermedizin, Tierhaltung, Kennzeichnung, unter der
   Kanüleneinstich-Schwelle, freigelassene Tiere). Keines der beiden Module nennt das. So ist `unzulaessig true w = .ja` nur für einen
   Tierversuch im Anwendungsbereich richtig. Vorschlag: je ein Satz im Kopf unter „Nicht modelliert“ („vorausgesetzt, § 1“).
4. **`TVG.entscheidungsfristTage`:** § 26 Abs 3 Z 2 und 3 sind Tatsachen, die das Modul kennt (`Schwere`, Primaten). Bei einem
   „schweren“ Versuch oder bei Primaten steht fest, dass Abs 3 nicht greift (42 Tage), auch wenn Z 1 offen ist. Die Eingabe
   `vereinfacht : Wertung` sagt das nirgends. Vorschlag: im Docstring nennen („der Aufrufer setzt `.nein`“) oder die beiden Tatsachen
   als Eingaben aufnehmen.
5. **`Fragen.Tierrecht.frage_schlachtrinder_sieben_stunden`:** Die Frage sagt „über Land“, § 18 gilt nur für „innerösterreichische
   Transporte“. Ins Ausland gilt diese Antwort nicht. Vorschlag: „innerhalb Österreichs“ in die Frage.
6. **`TTG.zuchttierVerbotAbs6`, `staat : String`:** Jede andere Schreibweise ergibt „verboten“ (etwa `"Russland"` statt
   `"Russische Föderation"`). Vorschlag: im Docstring sagen, dass die Namen wie in Anlage 2 zu schreiben sind, oder die Zugehörigkeit zur
   Anlage als Tatsache übergeben.

### Klasse 4

7. Kopfzitate lassen mit `…` eine tragende Bedingung weg: § 20a Abs 5 („welche sich bereits im Prozess der Integration von
   EU-Rechtsvorschriften befinden“), § 9 Abs 1 („für den auch andere, zuvor noch nicht verwendete Tiere verwendet werden könnten“).
8. `TTG.exportAltersbedingung`: `gesundheitGut` umfasst nach dem Text auch die „regelmäßige tierärztliche Bestandsbetreuung“; der
   Docstring nennt nur die Gesundheit.
9. `TVG.erneuteVerwendung true .keineWiederherstellung …` ergibt `offen`, obwohl das Tier aus einem solchen Versuch nicht mehr erwacht
   (§ 3 Abs 1 Z 1). Unmögliche Eingabe im Docstring nennen. Dort auch: `ja` heißt nur „§ 9 steht nicht entgegen“.
10. `TTG.strafklasse_vollstaendig`: Der Satz beweist `isSome`, nicht „genau einen“, und die Zuordnung einzelner Ziffern zu den Klassen ist
    nur für wenige durch Beispiele festgehalten. Vorschlag: ein Satz je Klasse, etwa
    `(List.range' 1 29).filter (fun z => strafklasse z = some .bis2000) = [8, 9, 10, 11, 12, 14, 16, 24]`, ebenso für die zwei anderen.
11. „Nicht modelliert“: In TTG sind §§ 16 und 17 keine Zulassung, sondern Pflichten beim Luft- und Eisenbahntransport, und §§ 14 und 20
    fehlen. In TVG fehlen §§ 5, 6, 10 bis 15, 27, 28, 31 und 43. Der erste Punkt dort ist kein verständlicher Satz (die Subsidiarität ist
    modelliert: `verwaltungsuebertretungSubsidiaer`).
12. `stand/TVG-2012-20008142.json`, § 42: Die Notiz sagt „nicht modelliert“, Abs 10 ist aber in `unzulaessigAm` modelliert.
13. TVG „Befunde“: „Schwere ist der Maßstab“ ist zu eng, Behördenanordnung und Primaten lösen die Pflicht ebenso aus.
14. `reviews/2026-12-23-tierrecht-bund-tvg-ttg.md`, „Erledigung“: Zeilen 2 und 4 sagen „nie `nein`“, die Funktion gibt jetzt `nein`.
    Zeile 13 nennt `hoechststrafeAm`, das es nicht gibt. Vorschlag: einen Nachtrag anfügen.

## Blinde Nachrechnung

Die eigenen Antworten standen vor dem Lesen der `.lean`-Dateien fest, aus Gesetzestext und Fragen. Einschränkung: Die mitgegebenen
Signaturen enthielten Docstrings und einzelne Werte des Modells.

* Schlachtrinder 7 Stunden: nur bei Notwendigkeit, im Inland. Grenzen 270 ja; 271 und 480 bei Notwendigkeit; 481 und 510 zusätzlich
  nur mit Lenkerpausen; 511 nein. Nutztiere 480 ja, 481 und 600 nur wenn unumgänglich, 601 nein nach § 18. Gleich (Befunde 1, 5).
* Kalb 25 Tage: Altersbedingung erfüllt. 20 Tage nein; 21 und 28 mit Gesundheitsbedingung ab 1. 1. 2025 (28 als Lesart), 29 ohne;
  31. 12. 2024 ohne Bedingung. Gleich.
* Zuchtrinder: Georgien nach Abs 6 nicht verboten, Brasilien nur bei einer Ruhezeit nicht; am 31. 8. 2022 gilt Abs 6 noch nicht,
  ab 1. 9. 2022 schon. Gleich.
* § 21 Abs 1 Z 26 wiederholt: 7 500 Euro. Z 29 vor dem 1. 9. 2022 aus dem geltenden Text nicht ableitbar. Gleich.
* Schimpansen: unzulässig. § 4 Z 10 am 10. 7. 2013 nicht anzuwenden, am 11. 7. 2013 schon. Gleich.
* Erneute Verwendung: mittel, dann schwer: nein; schwer, dann gering: nur mit Genehmigung nach Abs 2; ohne Erholung: nein. Gleich.
* Rückblick bei nur geringen Versuchen: nein, außer die Behörde ordnet ihn an. Gleich.
* § 39 Abs 2 Z 4 fahrlässig wiederholt: 5 000 Euro. Gleich.

## Als „ohne Wirkung“ oder „nicht modelliert“ nachgelesen

* § 1 TTG: nicht ohne Wirkung, er begrenzt den Anwendungsbereich (Befund 3).
* § 1 TVG: ebenso, Abs 2 schließt die Anwendung aus (Befund 3).
* § 13 TVG: eigenes Verbot mit Bedingungen für andere Primaten, zu Recht „nicht modelliert“; `unzulaessig` sagt deshalb nie `nein`. Im
  Kopf fehlt es in der Liste (Befund 11).
* Zusätzlich § 15 TTG und § 29 TVG: Einstufung in Ordnung.

## Erledigung

| Befund | Was getan wurde |
|---|---|
| Klasse 2, § 18 Abs 2 | Als offene Frage im Kopf geführt (keine der beiden Lesarten im Code entschieden; `nutztierDauerZulaessig` setzt die Anwendbarkeit voraus). |
| Klasse 3, 2 bis 6 | Satzbeschreibung berichtigt, Geltungsbereich in beiden Köpfen als Voraussetzung, Hinweis zu Abs 3 bei `entscheidungsfristTage`, „innerhalb Österreichs“ in der Frage, Schreibweise der Anlage 2. |
| Klasse 4, 7 bis 14 | Zitate vervollständigt, Docstrings ergänzt, `strafklasse_vollstaendig` als Äquivalenz und `strafklasse_zuordnung`, „Nicht modelliert“ neu geschrieben, Notiz im Stand, Befund umbenannt, Nachtrag im ersten Bericht. |

Zusätzlich aus einer Prüfung nur der Lean-Aussagen: `schlacht_ueber_verlaengerung_nein` (scharfe Grenze je nach Lenkerpausen) und
`schlacht_ohne_verlaengerung_nein`; die Kälbergesundheit ist eine `Wertung`; `direktausfuhrVerbotAbs5` und `verwaltungsuebertretungNachAbs3`
heißen nach ihrem Inhalt; Fragen beginnen mit Ja oder Nein bzw. Offen; fehlende Beispiele ergänzt.

## Nachtrag: Schlussdurchsicht

Zahlen, Grenzen und Stichtage beider Gesetze, die früheren Fassungen (`NOR40089267`, `NOR40089270`, `NOR40145520`) und die Übergangsregeln (§ 24 TTG,
§§ 42 und 44 TVG) noch einmal gegen den Wortlaut gelesen: kein sachlicher Fehler. Geändert:

* Befunde, die nur eine Definition entfalten, gestrichen; statt zweier Beispiele zur Kälberregel jetzt der Satz `kaelber_regel_gdw`.
* Beispielland in `zuchttierVerbotAbs6` und der Frage: Türkei statt Brasilien (Abs 6 betrifft Transporte auf der Straße).
* LVwG Kärnten KLVwG-732/4/2024 zu § 21 Abs 1 Z 26 TTG im Kopf genannt: Die Ziffer gilt nur für Transporte im Inland.
* TVG: § 42 Abs 5 und § 4 Z 9a im Kopf genannt; Docstring von `rueckblickendPflichtig` sagt, was `false` bei „mittel“ heißt.
* Mutationstest (`tools/mutiere.py`): 321 gültige Mutanten, 308 getötet, jeder Satz wird von mindestens einem gebrochen; für die 13 überlebenden
  sind Grenzbeispiele ergänzt.
