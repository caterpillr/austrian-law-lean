# Review WGG Paket 6 (Commit a6ccc53a, Stand 69079667), 22. 12. 2026

## Befunde

1. **Klasse 1, Art 4 Abs 1 Z 8/Z 9 (`art4@NOR40268887/z8`, `/z9`), `WGG/Inkrafttreten.lean:190`.** `inKraftAm` heißt laut Docstring „Ist die Fassung am Tag in Kraft“, prüft aber nur, ob der Beginn erreicht ist: `inKraftAm .z8 none ⟨2026,12,22⟩ = .ja` (nachgerechnet), obwohl § 14 Abs 1 idF 606/1991 ab demselben Wirksamkeitstag (1. 10. 1992, `.z9a`) durch 827/1992 ersetzt ist; ebenso bei allen später neu gefassten Bestimmungen (§§ 20, 22, 14d …). Richtig: Name und Docstring auf „Ist der genannte Beginn eingetreten“ einschränken, im Kopf sagen, dass Ablösung durch spätere Fassungen nicht gerechnet ist (Außerkrafttreten nur Abs 1d, 1e), und bei `.z8` die Ablösung nennen oder `.offen` liefern.

2. **Klasse 1, Art 4 Abs 1q (`abs1q`), `Inkrafttreten.lean:156`, `:190`, `:205`.** Zwei Funktionen antworten verschieden: `inKraftAm .abs1q none ⟨2016,3,1⟩ = .ja` (nachgerechnet), für § 13 Abs 6, § 14 Abs 7a, § 14d Abs 2 und § 39 Abs 18 ist das falsch (`wertsicherung2016InKraft` sagt `false`). Richtig: zwei Zeilen wie `z9a`/`z9b` (`abs1qa` 1. 1. 2016, `abs1qb` 1. 7. 2016) und `wertsicherung2016InKraft` daran binden.

3. **Klasse 2, Art 4 Abs 1s und 1v (`abs1s`, `abs1v`), `Inkrafttreten.lean:190` und Kopf.** Der Halbsatz „wobei sich der zeitliche Anwendungsbereich gemäß § 8 ABGB bestimmt“ ist nirgends gerechnet und nicht als nicht modelliert geführt; `inKraftAm .abs1v` liefert vor der Kundmachung `.nein`, obwohl § 8 ABGB (authentische Erklärung) die Anwendung auf alle noch zu entscheidenden Rechtsfälle verlangt. Richtig: eigene Anwendungsregel für § 5 Abs 1, § 20 Abs 1 Z 2a und § 10a mit Brücke zu `ABGB.EinleitungGeltung.authentischAnzuwenden`, mindestens ein Eintrag unter „Nicht modelliert“/Spannungen und im Docstring.

4. **Klasse 2, Art 4 Abs 1x Satz 2 (`abs1x/satz2`), `Inkrafttreten.lean:212`.** `betragNachInflationslinderung` gibt für jeden anderen Termin `veraendert` zurück (z. B. 1. 4. 2024), obwohl der Satz dazu nichts sagt und der Docstring das selbst so festhält; `inkrafttreten4_abs1x` schreibt diesen Umkehrschluss fest. Richtig: `Option Nat` (bzw. Maßgabe „nicht geregelt“) außerhalb des 1. 4. 2025.

5. **Klasse 2, Art 4 Abs 3 (`abs3`), `Inkrafttreten.lean:300`.** Ohne Absatz liefert `verordnungsressort` für § 7, § 19 und § 23 `.wirtschaft` (nachgerechnet für § 7 und § 19), obwohl die Ausnahme (§ 7 Abs 6a) bzw. das Einvernehmen (§ 19 Abs 3, § 23 Abs 4) vom Absatz abhängt; `vollziehung` und der eigene Zweig für § 39 Abs 18 antworten in dieser Lage `.offen`. Richtig: `.offen` bei `absatz = none` für diese Paragraphen (§ 39 ebenso).

6. **Klasse 2, Art 5 Abs 4 Satz 1 (`art5/abs4/satz1`), `UebergangNovellen.lean:191`.** `geschaeftsjahr1991` hat den Tatbestand „Art I Z 5, 6, 7 sowie Art III Z 1“ nicht als Eingabe und meldet für jede Bestimmung ab 1992 `.neu`. Richtig: Ziffer als Eingabe wie bei `geschaeftsjahr1993`, sonst `.nichtGeregelt`.

7. **Klasse 2, Art 5 Abs 3 (`art5/abs3/satz1`), `UebergangNovellen.lean:163`, `:185`.** Die Regel gilt nur „für bestehende Vertragsverhältnisse und anhängige Verfahren“ und nur „soweit Art. I Z 1 und Z 8 keine gesonderten Regelungen vorsehen“: `ersatzregel1991` hat die erste Voraussetzung nicht, `verfahren1991` (Z 3) die Sonderregel nicht. Richtig: beide Voraussetzungen als Eingabe (oder die Auslassung im Docstring und unter „Nicht modelliert“ nennen).

8. **Klasse 2 (gering), Art 10 § 2 Abs 1 (`art10p2/abs1/satz1`), `UebergangNovellen.lean:327`.** `verfahren2003` meldet `.neu` auch für ein längst rechtskräftig beendetes Verfahren (`anhaengigGeworden` 1980, nachgerechnet), anders als alle übrigen Verfahrensregeln des Pakets. Richtig: Erledigungstag als `Option` und `anhaengigAm` wie bei Abs 1p, vor dem Inkrafttreten Erledigtes `.nichtGeregelt`.

9. **Klasse 4, Paketbericht, Liste „Module, die das Übergangsrecht nicht beachten“** (`reviews/2026-12-22-wgg-paket-6.md:40`). Die Zeilen sind richtig, aber unvollständig (siehe Zusatzfrage 7): § 13 Abs 4b hat keine Funktion in der Zeile, Art 9 Z 6 und Abs 1s/1v fehlen. Richtig: ergänzen, bevor das nächste Paket darauf aufbaut.

10. **Klasse 3 (gering), `uebergang1991_zwanzigstel_nie_weniger`, `UebergangNovellen.lean` (Sätze).** Der Satz vergleicht zwei Abschreibungssätze der heutigen `Mietrecht.ersatz`; Art 5 ordnet keinen solchen Vergleich an, er prüft nur Arithmetik der Brücke. Zudem sagt kein Docstring, dass die Brücke voraussetzt, § 20 Abs 5 idF 1991 rechne (vollendete Jahre, Ausschluss nach 20 Jahren) wie die heutige Fassung. Richtig: Annahme im Docstring von `ersatzBetrag1991` nennen; der Satz kann entfallen oder als Rechenprobe benannt werden.

## Zusatzfragen

1. **Tabelle.** Alle Tage der Zeilen Z 3 bis Abs 1x stimmen mit Art 4; „dem der Kundmachung folgenden Tag“ (1t bis 1x) ist strikt nach dem Kundmachungstag, ohne Tag `.offen`; Abs 1s `.offen`. Keine Zeile fehlt oder ist doppelt (Z 1 und Z 2 eigene Funktionen; 1b, 1c, 1r sind Anwendungsregeln; 1g aufgehoben). Die betroffenen Bestimmungen stehen nur im Zitat, nicht im Modell: `inKraftAm` fragt nach einer Zeile, nicht nach einer Bestimmung, eine nicht eingetragene Bestimmung kann daher nicht als „nicht in Kraft“ erscheinen. Mehrere Fassungen: der Aufrufer wählt die Zeile, jede begonnene bleibt `.ja` (Befund 1). Außerkrafttreten nur Abs 1d und 1e. Abs 1q: Befund 2.
2. **Anwendungsregeln.** Grenztage und Richtung stimmen: 1b „beginnen nach 31. 12. 1997“; 1c „nach 28. 2. 1997 anhängig gemacht“/am Tag anhängig; 1d „vor 1. 1. 1998 eingelangt“; 1e „vor 1. 6. 2000 begründet“; 1p, 1q „nach 31. 12. 2015 geschlossen“; 1r Stichtage 31. 12. 2015 und 30. 6. 2016; Art 9 Z 3a „nach 31. 8. 1999 erworben“; Z 4/5 ab 1. 9. 1999; Z 6 erste Instanz nicht bis Ablauf 31. 12. 1999; Art 32 Z 14 zweite Instanz nach 31. 12. 1997; Art 6 Z 13 Periodenbeginn und Ausführung der Leistung; Art 2 lit b Vortag des Wirtschaftsjahres; Art 79 Abs 2 Urteil erster Instanz. Außerhalb steht durchwegs `.nichtGeregelt`/`none`/`.offen`, nirgends wird die alte Fassung erfunden. Ausnahmen: Befunde 4, 6, 7, 8. Bei 1d/1e ist `false` richtig (Aufhebung).
3. **Abs 1p** trägt: „am 1. Jänner 2015 bereits anhängig geworden“ erfasst auch die Einbringung an diesem Tag, und das Ergebnis `.neu` folgt jedenfalls aus Satz 1 und 2. **Abs 1q**: Die 1.-7.-2016-Bestimmungen gelten ungeachtet der Vereinbarungen; keine Vereinbarungseingabe ist richtig (Problem nur die Tabellenzeile, Befund 2). Für Altverträge mit Z 2b liefert `gefahrenauftrag1q` `none`; das ist zurückhaltend und vertretbar.
4. **Art 5 Abs 3 Z 1.** Der 1. 1. 1982 fällt weder unter lit a noch lit c und damit über Z 2 zu `.unanwendbar`; das folgt dem Wortlaut und steht als Auffälligkeit im Bericht. „Nach dem 1. März 1991 fällig“ ist strikt. Die Brücke (20 Jahre, vollendete Jahre, `aufwand * (20 - j) / 20`, nach mehr als 20 Jahren 0) rechnet die heutige Fassung; Annahme nennen (Befund 10).
5. **Art 9 Z 4 und 5**: „insoweit“ als `vereinbart - hoechstNeu`, ab 1. 9. 1999 einschließlich, nur alte Vereinbarungen: in Ordnung.
6. **Vollziehung.** Zuordnung, „soweit“ (§ 10a), „unbeschadet des Abs. 3“, Auffangregel und § 30-Lesart passen; heutige Ministeriumsnamen sind aus dem Text nicht ableitbar und richtig unter „Nicht modelliert“. § 13 Abs 4a geht wörtlich an die Länder („4, 5 und 6“ ist eine Aufzählung), anders als § 14 Abs 3a im Bereich „1 bis 6“; vertretbar, ein Hinweis im Docstring wäre gut. Abs 3 ohne Absatz: Befund 5.
7. **Liste im Bericht.** Die sieben Zeilen stimmen nach Wortlaut und genannten Funktionen. Ergänzen: (a) § 13 Abs 4b: `Entgelt.geltendmachungMonate` und `Entgelt.unwirksamerTeil` rechnen die Neuregelung ohne Vertragstag (Abs 1q); (b) `Nutzflaechenschluessel`, Funktionen zu § 16 Abs 2: Art 9 Z 6 bindet die Fassung 1999 in am 1. 1. 2000 anhängigen Verfahren an die fehlende Entscheidung erster Instanz (historisch, gering); (c) `WGG.Inkrafttreten.inKraftAm` selbst gegen Abs 1q letzter Halbsatz (Befund 2) und Abs 1s/1v § 8 ABGB (Befund 3). Art 9 Z 3a (§ 13 Abs 2 Z 3): kein Modul rechnet die Bestimmung, keine Zeile nötig. Abs 1a, 1f, 1h bis 1o, 1t bis 1w sind reine Inkrafttretensregeln; die Module rechnen die geltende Fassung. Abs 1x Satz 2: kein anderes Modul rechnet eine Valorisierung zum 1. 4. 2025 (per Suche geprüft, nicht Modul für Modul gelesen).
8. **Häufige Fehler**: Umkehrschluss Befund 4; fehlendes `.offen` Befund 5; fehlender Tatbestand Befunde 6 bis 8; zwei Antworten Befund 2; Satz ohne Rechtsgehalt Befund 10. Keine Wertung als Bool gefunden, die das Ergebnis verfälscht; keine unmöglichen Daten (Einbringung am 1. 1. ist nur ungewöhnlich); der Kundmachungstag 31. 7. 2019 ist als Annahme gekennzeichnet.

## §§ 16 und 29 (~/scratch/wgg6-p16-p29/, kurz mitgelesen)

Keine sachlichen Fehler gesehen. § 16 Abs 2 und 3 und § 29 Abs 7 (Stichtage 1. 10./31. 12./1. 10. 1992, frühestens 1. 1. 1994, nur notwendige Vereinbarung) passen zum Wortlaut. Gering: `verweisung1987` hat „in anderen Bundesgesetzen“ nicht als Voraussetzung. Die Datei stammt von vor der letzten Änderung an `ersatzregel1991` (lit c mit zusätzlicher Obergrenze, `if_true` statt `ite_true`): beim Übernehmen nur die §§-Teile übertragen, nicht die ganze Datei.

## Werkzeuge

* stellen (`--streng`): 60/60 Absätze, 87/87 Sätze, 0 Fehler, 0 Warnungen. Die `@nicht-modelliert`-Begründungen (RIS-Anmerkungen, Änderungsanweisungen) tragen.
* hinweise: 0 Fehler, 0 Hinweise.
* mutiere (aus Bericht und Modulköpfen, nicht neu gelaufen): Inkrafttreten 570/563 gültig/561 getötet, 2 überlebt (gleichwertig, begründet); AnwendungSchlussbestimmung 114/105/105; UebergangNovellen 263/232/232; `uebergang2009_urteil` ohne brechenden Mutanten (begründet). Unbehandelte Zeilen: keine.

## Satz für Satz

* Art. 4 NOR40268887: Z 1, 2, 3 bis 11, 1a, 1d bis 1p in Ordnung (Z 8: Befund 1); 1b, 1c, 1r in Ordnung; 1q Befund 2; 1s, 1v Befund 3; 1x Befund 4; Abs 2 in Ordnung; Abs 3 Befund 5.
* Art. 4 NOR12162005 (1985): in Ordnung.
* Art. 2 und 6 (1993): in Ordnung.
* Art. 5 (1991): Abs 1, 2, Abs 3 Z 1 und 2 (bis auf Befund 7), Abs 4 Satz 2 in Ordnung; Abs 3 Befund 7; Abs 4 Satz 1 Befund 6.
* Art. 9 (1999): in Ordnung.
* Art. 10 § 2: Befund 8.
* Art. 32: in Ordnung.
* Art. 79: in Ordnung.

Gelesen wurde anhand von `stellen.md` (Paketordner) und des Codes, nicht über `tools/saetze.py`. Schlusssatz „Keine Rechtsauskunft“ in allen drei Modulen vorhanden.

## Eigene Mutanten

Keine. Stattdessen eine Auswertungsprobe (`~/scratch/mut/wgg6-review/Probe.lean`) zu den Befunden 1, 2, 4, 5, 8.

## Gegenprobe Offenes Recht

nicht gemacht.

## Nicht geprüft

Gate, Vollbau, Linkprüfung, Stand-Hashes, Zitate (Automatik); Mutationslauf nicht wiederholt; Rechtsprechungsabfragen nicht nachgeprüft; die übrigen Module nur gezielt für die Liste (Signaturen und Suche), nicht vollständig gelesen; die §§-16/29-Datei nicht übersetzt.

## Behebung

Jeden Befund am Wortlaut in `stellen.md` bzw. § 8 ABGB nachgelesen; alle zehn tragen.

1. Behoben: `inKraftAm` heißt `beginnEingetreten`; `abgeloest` rechnet nur Z 8 durch Z 9 (sonst `.offen`), Grenze unter „Nicht modelliert“.
2. Behoben: Zeilen `abs1qa` (1. 1. 2016) und `abs1qb` (1. 7. 2016); `wertsicherung2016BeginnEingetreten` (umbenannt) liest die Tabelle.
3. Behoben: `AnwendungSchlussbestimmung.anwendung1s1v` mit Brücke zu `authentischAnzuwenden`; Spannungen und Befunde ergänzt. Der Tag in Abs 1s bleibt offen.
4. Behoben: `betragNachInflationslinderung` liefert `Option Nat`, außerhalb des 1. 4. 2025 `none`.
5. Behoben: ohne Absatz `.offen` bei §§ 7, 19, 23, 39; Hinweis zu § 13 Abs 4a im Docstring.
6. Behoben: `geschaeftsjahr1991` verlangt die Ziffer (`Ziffer1991`).
7. Behoben: `ersatzregel1991` verlangt bestehendes Vertragsverhältnis oder anhängiges Verfahren, `verfahren1991` die Sonderregel.
8. Behoben: `verfahren2003` verlangt den Erledigungstag (`anhaengigAm` am Inkrafttreten).
9. Behoben: Liste im Paketbericht ergänzt (§ 13 Abs 4b, Art 9 Z 6, § 5 Abs 1, § 10a, § 20 Abs 1 Z 2a).
10. Behoben: `uebergang1991_zwanzigstel_nie_weniger` gestrichen, Annahme im Docstring von `ersatzBetrag1991`.
