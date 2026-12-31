# Semantische Prüfung: GebAG (Sachverständige, Dolmetscher, Laienrichter)

Geprüft: `AustrianLawLean/GebAG/{Sachverstaendige,SachverstaendigeAntrag,Dolmetscher,Laienrichter}.lean`, `AustrianLawLean/Fragen/SachverstaendigenGebuehr.lean`, das Prüfblatt. Grundlage: `SKILL.md`, RIS-Text (§§ 24 bis 70, VO BGBl. II 430/2023), frühere Fassungen der §§ 38 bis 41 und 54, § 222 ZPO, § 23 AußStrG.

Die Antworten auf die öffentlichen Fragen und die Grenztage wurden blind aus dem Gesetzestext berechnet, bevor das Modell geöffnet wurde. Abweichungen stehen unten; die übrigen Grenztage und die Antworten zu Warnpflicht, Vierwochenfrist, Sonntagsdolmetschen (101 Euro), Mindestbetrag 20 Euro und Schöffenpauschale stimmen im Grundfall.

## Klasse 1: falsches Ergebnis

1. **Rekursfrist ohne Fristenhemmung** (`SachverstaendigeAntrag.rechtsmittelEnde`). § 222 Abs 1 ZPO hemmt die Notfristen im Rekursverfahren vom 15. 7. bis 17. 8. und vom 24. 12. bis 6. 1.; das Modell rechnet nur § 126 Abs 2 ZPO.
   * Zustellung 12. 12. 2026, Zivilsache: Modell und Prüfblatt 28. 12. 2026, richtig 11. 1. 2027. Zustellung 10. 7. 2026: Modell 24. 7., richtig 27. 8.
   * Keine Hemmung in Strafsachen, außer Streitsachen (§ 23 Abs 1 AußStrG), in Arbeits- und Sozialrechtssachen (§ 39 Abs 4 ASGG) und in den Fällen des § 222 Abs 2: Die Verfahrensart muss Eingabe sein. Der Baustein ist da (`ZPO/Fristberechnung125`, `hemmung222`, `notfristEndeTag`).
   * Ebenso wendet die Funktion die Unterbrechung 2020 nach § 1 1. COVID-19-JuBG auf die Beschwerde in Strafsachen an; der Baustein `GerichtsfristFruehjahr2020` nimmt Strafsachen ausdrücklich aus (§ 9, Verordnungen).
2. **„Unter 29 Euro geht es nie“** (`Sachverstaendige.satzZulaessig`, Satz `mindestsatz`, `Fragen.…frage_mindestsatz`). Falsch: § 34 Abs 2 Satz 2 zieht in Tarifverfahren (etwa Strafsachen) 20 % ab, § 25 Abs 3 mindert um ein Viertel, für vor 2024 begonnene Tätigkeiten gilt 20 Euro. Das Modell widerspricht sich selbst: `mitAbschlag` macht aus 29 Euro 23,20 Euro.
   * `satzZulaessig` kennt den Abschlag nicht: Strafsache, Universität, 92,80 Euro (116 minus 20 %) ergibt ohne Nachweis `nein`. VwGH 2012/03/0061 wendet den Abschlag auf die nach Abs 1 und 3 bemessene Gebühr an. Ob der Abschlag unter den Mindestsatz führen darf, ist als offene Lesart zu führen; die Antwort „Nein, nie“ ist zu ändern.

## Klasse 2: fehlende Bedingung oder irreführende Aussage

3. **§ 54 gilt nur, wenn nach Tarif zu bestimmen ist** (`Dolmetscher.dolmetschGebuehr`, `uebersetzungsGebuehr`, `frage_dolmetsch_sonntag`, `frage_mindestuebersetzung`). Sonst (§ 53 Abs 1 mit § 34 Abs 1 und 2, etwa Zivilsache ohne Verfahrenshilfe mit Verzicht auf Amtsgelder) gilt der Rahmen des § 53 Abs 1 Z 1. Weder Kopf noch Fragen nennen das; nur der Doc-Kommentar von `zeilensatzImRahmen` deutet es an.
4. **Revisor-Rechtsmittel ohne Parteistellung** (`rechtsmittelZusteht`). § 41 Abs 1 gibt es nur den „im § 40 genannten Personen“. Verzeichnet 200 Euro, Aberkennung von 100 Euro begehrt: `revisorPartei` sagt nein, `rechtsmittelZusteht` ja. Ebenso bei Deckung durch Vorschuss oder Verzicht.
5. **Warnpflicht ohne § 25 Abs 1a Satz 3** (`warnpflicht`): Dringende, unaufschiebbare Tätigkeiten dürfen vor der Warnung begonnen werden. Weder Eingabe noch unter „Nicht modelliert“; `verspaetet false` kürzt auch dort.
6. **§ 55 Abs 2 neben der Pauschale** (`Laienrichter.zeitentschaedigung`): Die Sozialversicherungsbeiträge werden zur Pauschale des § 18 Abs 1 Z 1 addiert. Näher liegt, dass sie den Ersatz des entgangenen Verdienstes (Z 2, nicht modelliert) ergänzen; jedenfalls eine Lesart, die als solche oder als `offen` auszuweisen ist.
7. **Antragsfrist 2020 nur nach § 2 JuBG** (`SachverstaendigeAntrag.rechtzeitig`): Offen ist auch, ob § 38 Abs 1 eine verfahrensrechtliche Frist nach § 1 ist. Abschluss 16. 3. 2020: nach § 1 Neubeginn am 1. 5., Ende 15. 5.; das Modell sagt schon davor `nein`. Das `offen` muss bis zum späteren der beiden Enden reichen.

## Klasse 3: kleiner

8. `gebuehrenRundung` und `revisorPartei` knüpfen falsch an: Art 39 BGBl. I 111/2010 stellt auf die Geltendmachung ab (Tätigkeit 2010, Antrag 2011: abrunden), Art XIV Abs 3 BGBl. I 30/2009 auf den Antrag (nicht auf den Beschluss).
9. `Laienrichter.pauschaleJeStunde` rundet den Stundensatz vor dem Vervielfachen: 2002 bis Juni 2007 ergeben 2 Stunden 36,40 statt 36,30 Euro (§ 20 Abs 3 rundet den Gebührenbetrag).
10. `saetze_aus_verordnung` rechnet nur Zahlenliterale und bindet `rahmen`, `teilnahmeSatz`, `aktenstudium` nicht; „Prüft die Zahlen des Modells“ ist zu stark.
11. `stundenJeFall` (erst teilen, dann je Fall aufrunden) ist eine nicht ausgewiesene Lesart des § 32 Abs 3.
12. RL0000180 erging 2017 zur früheren Fassung des § 31 Abs 1 Z 3 (Kopf ergänzen). RWZ0000200 (keine Warnpflicht bei Schätzung in der Zwangsversteigerung mit Verfahrenshilfe) fehlt, auch unter „Nicht modelliert“. Schreibfehler „, Die Befreiung“ im Kopf.

## Prüfblatt

* § 64, § 66, § 69 („no effect“) nachgelesen: trifft zu. § 26 ebenfalls ohne Rechengröße, aber „ist zu gewähren“: Ermessen nur zur Höhe.
* Abfrage `judikatur "GebAG §25"` (Justiz) wiederholt: 32 Treffer wie angegeben, RL0000247 und RG0000084 im Wortlaut bestätigt.
* Die Zeile Rechtsmittelfrist in § 4 („12.12.2026: 28.12.“) und die Zeile § 126 Abs 2 ZPO in § 2 (§ 222 fehlt) sind zu berichtigen; RW0000967 und RL0000180 stehen bei § 39 statt § 31.
* `tools/zitate.py` über die vier Module: OK; `tools/hinweise.py --nur-fehler`: 0 Fehler. Kein Lean-Build in diesem Review.

## Erledigung

| Fund | was geschah |
| --- | --- |
| 1 | `rechtsmittelEnde` nimmt das Verfahren als Eingabe (`Gebuehrenverfahren`): Zivilprozess mit § 222 ZPO (`Fristberechnung125.notfristEndeTag`), ohne Hemmung, Strafsache (Frühjahr 2020: `none`); Beispiele mit 11. 1. 2027 und 27. 8. 2026. Die Einordnung als Notfrist im Rekursverfahren steht als Lesart im Kopf |
| 2 | `satzZulaessig` hat die Eingabe `abschlag`; unter 29 Euro mit Abschlag `offen`; `mindestsatz` gilt ohne Abschlag; Antwort der Frage geändert |
| 3 | `nachTarif` ist Eingabe aller festen Gebühren des § 54; Abschnitt im Kopf; Fragen nennen die Strafsache |
| 4 | `Rechtsmittelwerber.revisor` trägt die Parteistellung nach § 40 |
| 5 | Eingabe `dringend` in der Warnlage; verspäteter Hinweis bei unaufschiebbarer Tätigkeit ist `offen` |
| 6 | Bei Lohnentgang gibt `zeitentschaedigung` `none`; Lesart im Kopf |
| 7 | Antragsfrist (Sachverständige und Laienrichter) `offen` bis zum späteren der Enden nach § 1 und § 2 JuBG |
| 8 | `gebuehrenRundung` nimmt Tätigkeit und Geltendmachung, `revisorPartei` den Antragstag |
| 9 | Pauschale ungerundet, gerundet wird der Betrag (2006: 2 Stunden 36,30) |
| 10 | `saetze_aus_verordnung` bindet Rahmen, Teilnahmesätze und Aktenstudium |
| 11 | als Lesart gekennzeichnet |
| 12 | RL0000180 als frühere Fassung gekennzeichnet, RWZ0000200 unter „Nicht modelliert“, Schreibfehler behoben |
| Prüfblatt | Rechtsmittelfrist, § 222 und die Zeile zu § 39 berichtigt |
