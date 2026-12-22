# Review: Gemeindewahlordnungen Burgenland, Salzburg, Steiermark (Lean-Module)

Datum: 22. Dezember 2026. Unabhängige Gegenprüfung der Module unter `AustrianLawLean/` (`BgldGWO`, `SbgGWO`, `StmkGWO`,
`GemeindeWahl`, `Fragen/Gemeindewahl`) gegen die Gesetzestexte in der Fassung vom 18. Dezember 2026 samt Übergangs- und
Schlussbestimmungen. Kein `lake`-Lauf, kein RIS-Abruf. Von den Grundlagen wurden nur die benutzten Definitionen
nachgesehen (`Fristende.Regel.zpo126`, `argKalender`, `vollendetAmAnfang`, `vollendetBisAblauf`).

Klassen: 1 falsches Ergebnis, 2 fehlende Voraussetzung oder Ausnahme, die ein Ergebnis ändern kann, 3 Lesart oder
Lücke nicht ausgewiesen, 4 Prosa.

## Ergebnis

Kein Fund der Klasse 1. Keine unerfüllbaren Hypothesen. Ein Fund der Klasse 2, zwei der Klasse 3, der Rest Klasse 4.

## Klasse 2

### 2.1 Ende des Wahlrechtsausschlusses nach dem Stichtag

`BgldGWO/Wahlrecht.lean` (`Person.gerichtlichAusgeschlossen`, `wahlberechtigt`), `SbgGWO/Wahlrecht.lean`
(`wahlberechtigt`, dadurch auch `waehlbar`), `StmkGWO/Wahlrecht.lean` (`wahlberechtigt`).

§ 18 Abs 2 GWO Bgld, § 21 Abs 2 SGWO und § 23 Abs 2 GWO Stmk haben je einen letzten Satz: Fällt das Ende des
Ausschlusses in die Zeit nach dem Stichtag, kann bis zum Ende des Einsichtszeitraums (der Einsichtsfrist) die Aufnahme
in das Wählerverzeichnis begehrt werden. Das ist eine Ausnahme von der Beurteilung nach dem Stichtag. Die Module geben
für eine am Stichtag ausgeschlossene Person ohne Vorbehalt `.nein` bzw. `false`. „Nicht modelliert“ nennt nur die Dauer
des Ausschlusses, nicht diese Ausnahme. Im Burgenland sagt der Doc-Kommentar des Feldes außerdem nicht, auf welchen Tag
es sich bezieht („Ein Gericht hat … ausgeschlossen“); ein längst beendeter Ausschluss ließe sich so als `true` eingeben.

Vorschlag: die Ausnahme als Eingabe führen (Ende nach dem Stichtag und Aufnahme begehrt) oder mindestens im Kopf und am
Feld nennen.

## Klasse 3

### 3.1 Widerruf der bedingten Nachsicht

`GemeindeWahl/Gemeinsam.lean` (`Verurteilung.schliesstAus`).

Nach dem letzten Satz von § 19a Abs 2 GWO Bgld, § 36 Abs 4 SGWO und § 41 Abs 4 GWO Stmk tritt mit der Rechtskraft des
Widerrufsbeschlusses der Ausschluss ein. Das Modell hat dafür keine Eingabe. Gibt jemand die widerrufene Strafe als
`.ganz` (höchstens zwölf Monate) oder mit `ausschlussBeendet = true` ein, ist das Ergebnis `.nein`. Der Kopf nennt den
Widerruf unter „Nicht modelliert“; an der Funktion, wo das Ergebnis gelesen wird, steht nichts.

### 3.2 Eintragung in die Wählerevidenz als Bedingung der Wählbarkeit

`BgldGWO/Wahlrecht.lean` (`grundvoraussetzungen`, `waehlbar`).

§ 19 Abs 1 Satz 2 GWO Bgld sagt „gilt die Wahlberechtigung nur, sofern“, obwohl die Bestimmung die Wählbarkeit regelt.
Das Modell liest das als Bedingung der Wählbarkeit und überträgt auch den Ersatz durch den Antrag (§ 19 Abs 2 Satz 2).
Die Lesart ist vertretbar (§ 19 Abs 2 spricht von derselben Voraussetzung), steht aber nicht unter „Annahmen“, und das
Zitat im Kopf lässt den Satz bei § 19 Abs 1 weg.

## Klasse 4

1. `BgldGWO/Wahlvorschlag.lean`, „Befunde“: `fristEnde_nie_frueher` steht als Beleg für „rückt auf den nächsten
   Werktag“. Der Satz zeigt nur, dass das Ende nicht früher liegt; dass es ein Werktag und der nächste ist, zeigt nur
   das Beispiel `frist_karfreitag`.
2. `SbgGWO/Wahlrecht.lean`, „Befunde“, `wahlalter_grenze`: „Wer am Tag nach dem Wahltag 16 wird, ist noch
   wahlberechtigt“ ohne den Hinweis auf Annahme 1 (nach der Gegenlesart nein) und ohne die übrigen Voraussetzungen.
3. `StmkGWO/Wahlrecht.lean`, „Befunde“: „16 oder 18: offen“ nennt nur `wahlalter_grenze`; für 18 ist es
   `wahlbar_alter_grenze`.
4. `StmkGWO/Wahlrecht.lean`, `wahlrechtsausschluss_offen`: Der Doc-Kommentar formuliert allgemein („ob er wählbar ist,
   bleibt offen“), bewiesen ist ein Beispiel. Allgemein gilt es nicht: Ohne Hauptwohnsitz ist das Ergebnis `.nein`.
5. `BgldGWO/Wahlrecht.lean`, `wohnsitz_mittelpunkt` (und der Befund dazu): „ohne Niederlassung nichts“, „braucht …
   mindestens zwei“ sind Allaussagen, bewiesen sind fünf Eingaben. „Ohne Niederlassung“ gilt zudem nur ohne
   Hauptwohnsitz, was der Satzkopf in Klammern, der Fließtext aber nicht sagt.
6. `GemeindeWahl/Gemeinsam.lean`, `unbedingt_gdw`: „Bei nicht bedingt nachgesehener Strafe entscheidet genau das
   Übersteigen der sechs Monate“ lässt die Annahmen von `musterVerurteilung` weg (vorsätzliches Offizialdelikt,
   rechtskräftig, nicht beendet, Rechtsfolgen nicht entfallen).
7. Sätze, die nur die Definition entfalten und als Befund oder Schlüsselsatz stehen, ohne so gekennzeichnet zu sein:
   `mitglied_lesarten`, `ohne_hauptwohnsitz_nichts`, `ohne_meldung_kein_wohnsitz`, `unterstuetzung_monoton`,
   `mitgliederzahl_monoton`, `anzahl_monoton`, `wahlalter_gegenlesart`.
8. `SbgGWO/Wahlvorschlag.lean`, `frist_ostermontag`: „am Dienstag danach ist es zu spät“ und der Ausgang `.verspaetet`
   gelten nur für § 37 Abs 1; Mitglieder der Gemeindevertretung können unter den Bedingungen des § 37 Abs 6 noch bis zum
   28. Tag einbringen. Der Kopf nennt die Nachfrist, der Satz nicht.
9. `BgldGWO/Wahlrecht.lean`, `Ausschlussurteil`: „durch ein inländisches Gericht“ (§ 18 Abs 1) ist weder Feld noch
   genannte Annahme.
10. `GemeindeWahl/Gemeinsam.lean`, Kopf: „Wortlaut Bgld; Salzburg gleich, Steiermark mit ‚der/dem Verurteilten‘“. Die
    Steiermark weicht auch sonst ab („Der Ausschluss nach Abs. 2 endet“, „so ist sie/er“).

## Geprüft ohne Fund

* Stufengrenzen: § 31 Abs 3 GWO Bgld, § 5 Abs 1 und § 37 Abs 2 SGWO, § 3 Abs 2 und § 42 Abs 2 GWO Stmk.
* Ausschlussgrenzen (mindestens ein Jahr, mehr als fünf Jahre, mehr als sechs bzw. zwölf Monate) und Z 3.
* Fristen nachgerechnet: Burgenland 14. 3. 2027 → 15. 1.; 23. 5. 2027 → 58. Tag Karfreitag 26. 3., verschoben auf
  Dienstag 30. 3. Salzburg 55 Tage → 18. 1. bzw. Ostermontag 29. 3., ohne Verschiebung (§ 88 Abs 1). Steiermark
  37 Tage → 5. 2. bzw. Karfreitag 26. 3., ohne Verschiebung (§ 95 Abs 1). Die freien Tage von `zpo126` passen zu
  § 106 Abs 1 GWO Bgld.
* Stichtag (84 Tage, nicht vor der Ausschreibung).
* Die Antworten in `Fragen/Gemeindewahl.lean` entsprechen den Aussagen und nennen ihre Lesarten.
* Übergang und Inkrafttreten (§ 110 GWO Bgld, §§ 121, 122 SGWO, §§ 98 bis 100 GWO Stmk): keine Bestimmung ändert für
  die Fassung vom 18. Dezember 2026 etwas am Modellierten.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 2.1 | Neue Eingabe `ausschlussEndetNachStichtag` in allen drei `Person`-Strukturen, `GemeindeWahl.nichtAusgeschlossen`: liegt das Ende nach dem Stichtag, ist das Ergebnis offen. `SbgGWO.Wahlrecht.wahlberechtigt` ist dafür eine `Wertung`. Feld nennt den Bezugstag. |
| 3.1 | Hinweis am Doc-Kommentar von `Verurteilung.schliesstAus`. |
| 3.2 | Als Annahme 6 in `BgldGWO.Wahlrecht` geführt, § 19 Abs 1 Satz 2 im Kopf zitiert. |
| 4.1 bis 4.6, 4.8 bis 4.10 | Prosa in Kopf und Doc-Kommentaren berichtigt. |
| 4.7 | `ohne_hauptwohnsitz_nichts`, `ohne_meldung_kein_wohnsitz`, `wahlalter_gegenlesart`, `mitglied_lesarten` als ausgewiesen gekennzeichnet und aus der Modultabelle genommen, soweit sie dort standen. Die Monotoniesätze bleiben: Sie gelten für alle Eingaben und brauchen einen Beweis. |

Eine Blind-Nachrechnung der neun Fragen allein aus dem Gesetzestext kam zu denselben Ergebnissen; zur Unterschriftenzahl bei
1 001 Einwohnern hält sie die Rundung für offen und die Aufrundung für näherliegend. Die Antwort nennt diese Lesart.

## Nachtrag: letzte Durchsicht vor dem PR (22. Dezember 2026, KI-Agent)

| Fund | Klasse | Was geschehen ist |
|---|---|---|
| Die Eingabe zu 2.1 hieß „Ende nach dem Stichtag“. Das trifft auf jeden Ausschluss zu, der am Stichtag noch besteht; der Fall „ausgeschlossen, Ergebnis nein“ hätte danach nicht vorkommen können. | 2 | Das Feld heißt jetzt `ausschlussEndetInEinsichtsfrist` (Ende nach dem Stichtag, aber bis zum Ende der Einsichtsfrist): offen. Endet der Ausschluss erst später, bleibt es bei nein (als Lesart genannt). |
| Die Beispiele zum Alter nahmen als Wahltag den 15. Dezember 2026, einen Dienstag; die Wahl ist an einem Sonntag oder Feiertag. | 4 | Wahltag ist jetzt Sonntag, 14. März 2027. |
| Der Befund auf der Webseite nannte das Wahlalter in Salzburg ohne die Lesart. | 3 | Lesart und Gegenlesart stehen im Befund. |
| Rechtsprechung zum Geburtstag am Tag nach der Wahl war nicht eigens gesucht. | 3 | Suche beim VfGH und VwGH ohne Treffer; Suchworte in `GemeindeWahl/Gemeinsam.lean`. |
