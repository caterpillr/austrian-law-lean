# Semantische Prüfung: K-SFG (Kärnten) und WrLSFG (Wien), Fristenmodule

Stand: 30. Dezember 2026. Geprüft: `KtnSFG/Fristen.lean`, `WrSFG/Fristen.lean`, `Fragen/StiftungenLaender.lean` gegen die gespeicherten Gesetzestexte (Achsen 1 und 2). Kein Build, kein RIS-Abruf.

## Blindprobe

Die fünf Fragen wurden zuerst allein aus dem Gesetzestext beantwortet: Kärnten Kurator ja (15. 9. 2027); Organmeldung am 13. 9. 2027 nur mit Verschiebung; Wien Kurator nein (15. 6. 2027); Abschluss am 30. 6. 2028 ja; genau 1 Million Euro nein. Alle stimmen mit dem Modell überein.

Klasse 1 (verdrehte Ungleichung, Rundung): kein Fund. Dauern, Grenzen (28 Tage, „mehr als“ 1 Million Euro), Zitate und Kalendertage der Beispiele stimmen. Die Angaben zur Novelle LGBl. 59/2020 stimmen mit den alten und neuen Fassungen von §§ 6 und 10 im Zwischenspeicher überein.

## Klasse 2: Widerspruch

**F1. `WrSFG/Fristen.lean:108-114` (`rechtzeitig`): Frühjahr 2020 macht auch feststehend rechtzeitige Handlungen `offen`.**
- Code: Berührt die Frist den 22. 3. bis 30. 4. 2020, ist jeder Tag `offen`. Beispiel: `rechtzeitig .kuratorSatzung ⟨2020,1,10⟩ ⟨2020,2,1⟩ = .offen`.
- Text: § 7 Abs 1 „binnen drei Monaten ab seiner Bestellung“. Der 1. 2. 2020 liegt darin, und eine Hemmung könnte das Ende nur hinausschieben.
- Das Kärntner Modul gibt hier richtig `ja` bis zum rechnerischen Ende (`KtnSFG/Fristen.lean:108-110`). AGENTS.md: Feststehendes geht Offenem vor.
- Der Docstring (`:106-107`) nennt den COVID-Zweig gar nicht.
- Vorschlag: wie in Kärnten `if Datum.le tag ende then .ja else .offen`; Docstring und Kopf (`:17-18`) anpassen; je ein Satz für beide Seiten.

## Klasse 3 und 4: Prosa

**F2 (4). `WrSFG/Fristen.lean:34`: falscher Satz als Beleg.** Der Befund nennt den Abschluss 2027 (30. 6. und 1. 7. 2028) mit `abschluss_ende_juni`. Dieser Satz beweist aber 2026 (30. 6. und 1. 7. 2027) und 2010. Vorschlag: den Befund auf 2026 umstellen oder den Satz um die Daten von 2028 ergänzen.

**F3 (3). `Fragen/StiftungenLaender.lean:23`: „ein Stiftungsorgan bestellt“ ist weiter als das Gesetz.** § 10 Abs 4 K-SFG: „Jede **weitere** Bestellung oder die Abberufung“. Die erstmalige Bestellung nimmt nach Abs 3 die Behörde selbst vor. Vorschlag: „wird ein weiteres Stiftungsorgan bestellt“. Ebenso `KtnSFG/Fristen.lean:37` und `:120` („nach einer weiteren Bestellung“).

**F4 (4). `KtnSFG/Fristen.lean:60-61`: aus „kann“ wird „dann kein Kurator“.** § 6 Abs 7: „Die Behörde **kann** von der Bestellung eines Stiftungskurators absehen“. Vorschlag: „dann kann die Behörde vom Kurator absehen; in diesem Fall läuft die Frist nicht“.

**F5 (4). `KtnSFG/Fristen.lean:87`: Docstring von `satzungAuftrag` ist entstellt** („„nicht binnen acht Wochen nach“ nicht nach“). Vorschlag: „Kommen die Organe einem Auftrag nach § 15 Abs 3 nicht binnen acht Wochen nach, …“.

**F6 (4). `WrSFG/Fristen.lean:144`: „gilt erst seit 14. April 2018“ sagt zu viel.** Belegt ist nur, dass die *Fassung* seit diesem Tag gilt; der Kopf (`:13`) sagt, frühere Fassungen seien nicht gelesen. Vorschlag: „Die gelesene Fassung von § 8 gilt seit 14. April 2018“.

## Klasse 4: fehlende Sätze (Schwellen nicht beidseitig abgesichert)

**F7. Mehrere Fristen haben kein Beispiel; eine geänderte Dauer bliebe unbemerkt.**
- Kärnten: `neuerVorschlag`, `satzungNachVersagung` (je 3 Monate), `satzungAuftrag` (8 Wochen).
- Wien: `satzungNachVersagung`, `kommissaerVorschlag`, `satzungAuftrag`, `fondsSatzung`, `fondsKommissaerVorschlag`, `fondsSatzungAuftrag`. `neuerVorschlag` hat nur ein `ja` weit vor dem Ende (`:148`).
- Vorschlag: je Frist ein Satz mit `ja` am letzten Tag und `nein` am Tag danach (auf Werktagen).

**F8. Zweige ohne Satz:** COVID in beiden Modulen; `fassungStichtag` in Kärnten (18./19. 5. 1984). Vorschlag: je ein Grenzfallpaar.

**F9. `KtnSFG/Fristen.lean`, „Nicht modelliert“:** § 35a Abs 3 K-SFG (Verordnungen „für höchstens zwei Monate“) ist eine Höchstfrist und fehlt dort. Vorschlag: eine Zeile ergänzen.

## Erledigung

* F1: behoben, `ja` bis zum rechnerischen Ende auch in Wien; Docstring und Kopf angepasst.
* F2: behoben, `abschluss_ende_juni` beweist jetzt auch das Jahr 2027.
* F3, F4, F5, F6: Wortlaut berichtigt.
* F7: behoben, Grenzsätze `wrlsfg_grenzen_uebrige` und `ksfg_grenzen_uebrige`.
* F8: behoben, `wrlsfg_fruehjahr_2020` und `ksfg_stichtag_und_fruehjahr_2020`.
* F9: behoben, § 35a Abs 3 unter „Nicht modelliert“.
