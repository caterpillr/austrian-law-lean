# Nachprüfung der Korrekturen vom 28. Dezember 2026

Unabhängige Prüfung der Korrekturen an FeZG, NÖ Vater-Karenzurlaub, Heizungsprüfung (Burgenland, Oberösterreich, Salzburg,
Wien), HebG, Salzburger Gemeinde-VBG, Vorarlberger Straßengesetz und Volksabstimmung (Burgenland, Steiermark) gegen die
gespeicherten RIS-Texte. Geprüft: (A) jede geänderte Definition gegen die Klausel; (B) Lean-Aussagen und Prosa für NÖ VKUG,
Volksrechte, FeZG und Heizung. Kein voller Build, keine RIS-Abfrage.

## Klasse 1 (falsches Ergebnis)

Keine gefunden.

## Klasse 2 (ungenau oder überzogen)

1. **`Fragen/FeuerpolizeiHeizung.lean`, `frage_bgld_12kw_ja`.** Die Antwort sagt, für Sachverhalte vor dem 13. Oktober 2021
   sei bei 12 kW die Antwort offen. `klimaWaermepumpePruefung 12000 true` ergibt seit der Korrektur `nichtGeregelt`
   (`fassungsgrenze_offen`). Behebung: „Vor dem 13. Oktober 2021 erfasste der Wortlaut nur Klimaanlagen mit mehr als 12 kW;
   eine Anlage mit genau 12 kW war davon nicht erfasst.“
2. **`FeZG/Zuschuss.lean`, „Nicht modelliert“, Punkt „Frühere Fassung“.** „Die Einkommensgrenze der Gehörlosen von 2010 bis
   2023“ ist ein Rest der alten Lesart; laut Kopf und `NOR40125547` galt der Schlussteil für Z 1 bis 8. Behebung: „auch nicht
   die damalige Einkommensgrenze (Z 1 bis 8)“.
3. **`BgldVolksabstG/Abstimmung.lean`, „Nicht modelliert“.** „Die Verweise auf die Landtagswahlordnung 1995 (§§ 2, 11, 13,
   17, 24) sind nicht geprüft“ widerspricht `fristende`, das § 24 mit § 88 LTWO umsetzt. Behebung: 24 streichen und „außer
   § 24 mit § 88 LTWO“ ergänzen.
4. **`WHLKG/Ueberpruefung.lean`, `klimaDreiJahreFassung` und Abschnitt „Geltungsbeginn“.** § 30 Abs 7 verwies in der Fassung
   `LWI40014760` (bis Juli 2026) auf die Kriterien des § 31a, nicht des § 23a. Die Funktion wendet die Eingabe
   `kriterien23a` trotzdem ab dem 1. Juni 2025 an. Verglichen sind laut Kopf nur Abs 1 und 3. Behebung: Stichtag auf den
   15. Juli 2026 setzen (davor `offen`), Docstring und `fassung_offen_wien` nachziehen; den Unterschied in Abs 7 im Kopf nennen.
5. **`OoeLuftEG/Kehrpflicht.lean`, Modultabelle `vorStichtag_offen`.** Der Satz entfaltet nur `dichtheitFrist`, ist aber
   nicht als ausgewiesen gekennzeichnet und steht als Schlüsselsatz in der Tabelle (AGENTS.md, „Namen, Überschriften und
   Befunde halten, was bewiesen ist“). Die beiden als ausgewiesen markierten Sätze stehen weiter unter „Befunde“. Behebung:
   Docstring „Ausgewiesen“, Satznamen aus Tabelle und Befunden nehmen, `tools/module_erzeugen.py` laufen lassen.
6. **`FeZG/Zuschuss.lean`, `ueber_grenze_kein_anspruch`** (Modultabelle, Befunde, `site/befunde.md`). Der Satz entfaltet
   `pruefeAbs2` samt `einkommenInGrenze`. Die Lesart des Schlussteils ist ein Befund, der Satz beweist sie nicht. Behebung:
   im Docstring „Ausgewiesen: entfaltet nur die Definition“, als Schlüsselsatz streichen; den Befund ohne Satznamen als
   Aussage zum Wortlaut führen.

## Klasse 3 (kosmetisch)

* `SbgGVBG/Mehrdienst.lean`, `freizeitMinuten`: „Zeiten nach Abs 6 sind stets 1 : 1 auszugleichen“, der Code gibt bei
  `empfang` auch für `.abs6` null. „stets“ durch „außer bei Empfängen (§ 92 Abs 7)“ einschränken.
* `StmkVolksrechteG/Volksrechte.lean`: „Nicht modelliert“ nennt §§ 78 bis 81 samt Kundmachung, `kundzumachen` setzt aber
  § 81 um. § 81 fehlt in Dokumentnummernliste und Modultabelle.
* `StmkVolksrechteG/Volksrechte.lean`, `auflageRechtzeitig`: ohne Untergrenze (Auflage vor der Kundmachung ergibt `ja`) und
  vor 2000 ohne Verschiebung mit festem `ja`/`nein`, während `binnen` dort `offen` gibt.
* `WHLKG/Ueberpruefung.lean`, „Nicht modelliert“, § 23a: am Ende des Punktes steht ein doppelter Klammersatz
  („(`LWI40014759`, 14. Juli 2021 bis 14. Juli 2026).“) ohne Bezug.
* `OoeLuftEG/Ueberpruefung.lean`: „Die Fassungen vom 1. Juni 2025 gelten seit dem 11. Dezember 2020“ besser „Die am
  1. Juni 2025 geltenden Fassungen (`LOO40021774`, `LOO40021781`) gelten seit dem 11. Dezember 2020“; vor „## Nicht
  modelliert“ fehlt eine Leerzeile.

## Ohne Befund

NÖ VKUG: Beginn, Fristenden am Monatsende, Teilung, Aufschub mit gemeinsamem Monat, gleichzeitige Karenz und die Fragen
passen zu §§ 3 bis 7. Burgenländische und steirische Fristrechnung, Mehrheiten, HebG-Stichtage der Pflichten,
Vorarlberger Widerruf, Rückersatz und Rechtserwerb, Salzburger Pausen, Untersuchung und Kinderzulage: keine falschen
Ergebnisse gefunden. Nicht eigens nachgelesen: die Stichtage der §§ 6a und 9a HebG in § 62a über die Modulangaben hinaus.

## Erledigung

| Nr. | Erledigung |
| --- | --- |
| Klasse 2, 1 bis 3 | Behoben: Antworttext, Aussage zur früheren Fassung, Verweis auf § 24. |
| Klasse 2, 4 | Behoben: Stichtag 15. Juli 2026 für § 30 WHLKG (Abs 7 verwies davor auf § 31a). |
| Klasse 2, 5 und 6 | Behoben: Entfaltungssätze gekennzeichnet und aus Befunden und Modultabelle genommen. |
| Klasse 3 | Behoben: Docstring zu § 30 Abs 6, § 81 Stmk genannt und im Stand, Untergrenze und Jahr 2000 bei `auflageRechtzeitig`, Formulierungen. |
