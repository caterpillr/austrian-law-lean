# Review: Gemeindesanitätsdienst und Landessanitätsrat (Burgenland, Steiermark, Tirol)

Geprüft: `AustrianLawLean/BgldGSG/Gesetz.lean`, `StmkGSDG/Gesetz.lean`, `TirLSRGO/Geschaeftsordnung.lean`,
`TirGSDGDV/Durchfuehrung.lean`, `Fragen/GemeindearztLSR.lean`, `site/beitraege/befunde/APneu.md`. Maßstab: der Normtext
der vier Vorschriften und des Tiroler Gemeindesanitätsdienstgesetzes (Gesetzesnummer 20000193).

Klassen: 1 verdrehte Ungleichung oder Rundung, 2 sachlicher Widerspruch zum Rechtstext, 3 überzogene Behauptung oder
fehlender Fall, 4 kleinere Unschärfe. Befunde der Klasse 1: keine.

| Nr. | Klasse | Datei, Deklaration | Quelle | Befund | Vorschlag |
| --- | --- | --- | --- | --- | --- |
| 1 | 2 | `StmkGSDG/Gesetz.lean`, `paragraphen1bis4GeltenFuerGemeinde` (Docstring, Annahme „Übergang“) | § 6 Abs 1: „nicht ein Distriktsarzt … bestellt und im Aktivstand tätig ist“; Abs 2: „solange ein Distriktsarzt dort im Aktivstand tätig ist“ | Docstring und Annahme stellen auf den Tag des Inkrafttretens ab. Der Text nennt keinen solchen Tag. Fall: Distriktsarzt 2003 tätig, 2015 ausgeschieden. Nach dem Modell gelten §§ 1 bis 4 weiterhin nicht, nach dem Text gelten sie (Vertragspflicht nach § 3 Abs 3). | Eingabe als „am Tag der Frage ist ein Distriktsarzt bestellt und im Aktivstand tätig“ fassen; Docstring, Annahme und Befund ändern. |
| 2 | 2 | `BgldGSG/Gesetz.lean`, `paragraphen1bis3GeltenFuerGemeinde`, Befund „Übergang nur für Gemeinden ohne altes Amt“ | § 4 Abs 1: „im Zeitpunkt des Inkrafttretens … bestellt und im Aktivstand tätig ist“; Abs 3: Bestand nur „solange“ eine Kreisärztin oder ein Kreisarzt im Aktivstand tätig ist | Der Zeitpunkt bezeichnet, wer erfasst ist; „im Aktivstand tätig ist“ steht in der Gegenwart. Das Modell schließt §§ 1 bis 3 für die Gemeinde auf Dauer aus („Hat am 1. Jänner 2014 … gewirkt“). Fall: die 2014 tätige Kreisärztin ist 2020 ausgeschieden; dann gelten §§ 1 bis 3. | Eingabe: „die bei Inkrafttreten bestellte Gemeinde- oder Kreisärztin ist am Tag der Frage noch im Aktivstand tätig“; Docstring und Befund: „solange“. |
| 3 | 2 | `StmkGSDG/Gesetz.lean`, `paragraphen1bis4GeltenFuerGemeinde` | § 1: „für alle Gemeinden außer der Stadt Graz“ | `paragraphen1bis4GeltenFuerGemeinde false = true` auch für Graz. Die Nennung unter „Nicht modelliert“ ändert die falsche Antwort nicht. | Eingabe `stadtGraz : Bool`; bei `true` Ergebnis `false`, mit Beispiel. |
| 4 | 2 | `TirGSDGDV/Durchfuehrung.lean`, `sargRegel`, Befund „Sarg nach Transportdauer“ | § 4 Abs 1: Bedingungen sind „bei Erteilung der Bewilligung (Ausstellung des Leichenpasses …)“ vorzuschreiben; Gesetz 20000193 § 42 Abs 1 (Begriff der Überführung), Abs 2 (Bewilligung), Abs 8 (Ausnahmen) | Die Regel gilt nur für bewilligungspflichtige Überführungen. Das Modell gibt für jeden Transport eine Antwort, etwa „Blech Pflicht“ für eine Beförderung innerhalb einer Tiroler Gemeinde ohne Bedenken, die keine Überführung ist. Befund: „In allen anderen Fällen … Pflicht“. | Eingabe `bewilligungspflichtigeUeberfuehrung`; sonst dritter Ausgang „in dieser Verordnung nicht geregelt“; Befund und Docstring einschränken. |
| 5 | 2 | `TirLSRGO/Geschaeftsordnung.lean`, Annahme „Umlauf: Ergebnis“ | § 5 Abs 2: „Der Landessanitätsrat fasst seine Beschlüsse mit Stimmenmehrheit.“ | Die Annahme sagt, der Text bestimme für den Umlauf nicht die Mehrheit der Zustimmungen. § 5 Abs 2 gilt für die Beschlüsse des Rates ohne Ausnahme. Acht Nein-Stimmen ergeben einen zustande gekommenen, aber ablehnenden Umlauf. | Annahme berichtigen: `umlaufGueltig` prüft nur das Zustandekommen, angenommen ist der Antrag erst mit Stimmenmehrheit (§ 5 Abs 2); in `frage_tirol_umlauf` und im Befund dazusagen. |
| 6 | 2 | `TirLSRGO/Geschaeftsordnung.lean`, `funktionsendeAm`, `imAmt`, Annahme „Funktionsperiode“ | § 2 Abs 2: Nachbestellung „für die restliche Funktionsperiode“; § 3 Abs 2: „Zu Beginn jeder Funktionsperiode des Landessanitätsrates“ | Die Periode ist die des Rates. Das Modell lässt sie mit der Bestellung der Person beginnen. Fall: Periode seit 1. März 2025, Nachbestellung am 1. März 2027, neue Mitglieder am 1. März 2029 bestellt: `imAmt ⟨2027,3,1⟩ ⟨2030,1,1⟩ true = true`, das Mitglied ist aber nicht mehr im Amt. | Parameter auf den Beginn der Funktionsperiode des Rates umstellen (`periodenBeginn`), Annahme ändern, Beispiel für die Nachbestellung. |
| 7 | 3 | `TirGSDGDV/Durchfuehrung.lean`, `sargRegel` | § 5 Abs 1: für Leichen für das Anatomische Institut „genügt ein gut verschließbarer Metalleinsatzkoffer“ | Die Ausnahme fehlt; `sargRegel 30 true true` verlangt auch dort den Holzsarg mit Blech. § 5 steht nicht im Abschnitt als Einschränkung der Sargregel. | Eingabe `fuerAnatomie` mit eigenem Ausgang, oder die Einschränkung in Docstring und Befund nennen. |
| 8 | 3 | `TirGSDGDV/Durchfuehrung.lean`, `aschenBeisetzungZulaessig` | Gesetz 20000193 § 47 Abs 3 (Urne im Erdgrab biologisch abbaubar), § 33 Abs 3 und § 41a (außerhalb des Friedhofs nur mit Genehmigung) | „Zulässig“ sagt mehr als § 3 der Verordnung prüft. | Umbenennen (etwa `aschenBeisetzungNachParagraph3`) und die weiteren Voraussetzungen als nicht geprüft nennen. |
| 9 | 3 | `TirGSDGDV/Durchfuehrung.lean`, `gruftOeffnenErlaubt`, `sargRegel` (`holzOhneBlechGenuegt`) | § 2 Abs 2 „dürfen … nicht vor Ablauf“; § 4 Abs 1 lit a „kann … als entsprechend angesehen werden“ | Der Ablauf ist nur notwendig (Exhumierung, Friedhofsordnung bleiben ungeprüft); lit a ist eine Befugnis. Die Namen sagen „erlaubt“ und „genügt“, anders als `exhumierungNichtausgeschlossen`. | `gruftFristAbgelaufen`, `holzOhneBlechKannGenuegen`. |
| 10 | 3 | `StmkGSDG/Gesetz.lean`, `kostenersatz` | § 6 Abs 4 Satz 1: „im Verhältnis ihrer … Einwohnerzahl“ | Unmögliche Eingaben liefern ein Ergebnis: Einwohner über der Bezugsgröße (mehr als 80 %), Bezugsgröße 0 (Nenner 0). | `Option` mit `none` für `bezug = 0` oder `bezug < einwohner`. |
| 11 | 3 | `site/beitraege/befunde/APneu.md`, `frage_tirol_umlauf` | § 4 Abs 8: „In dringenden Angelegenheiten“, „darunter jedenfalls der Vorsitzende oder sein Stellvertreter“ | Der Befund sagt „ein Umlaufbeschluss braucht acht Stimmen binnen sieben Tagen“ ohne Vorsitz oder Stellvertretung; Befund und Frage nennen die Dringlichkeit nicht. | Beides ergänzen. |
| 12 | 4 | `Fragen/GemeindearztLSR.lean`, `frage_bgld_fassung` (ebenso `fassung2025Gilt`) | Bgld § 6 Abs 2 | Auf „Gilt die Fassung von 2025 …?“ für 2020 lautet die Antwort „offen“. Dass sie 2020 noch nicht galt, steht fest; offen ist nur der Inhalt der früheren Fassung. | Antwort: „Im Mai 2020 galt sie noch nicht; was damals galt, sagt das Modell nicht.“ |
| 13 | 4 | `Fragen/GemeindearztLSR.lean`, `frage_tirol_grabtiefe`, `frage_stmk_volkszaehlung` | Fragetext | „Wie tief …?“ wird mit „Ja.“, „Ab wann …?“ mit „Nein“ beantwortet. | Antworten umformulieren. |
| 14 | 4 | `Fragen/GemeindearztLSR.lean`, Tiroler Friedhofsfragen | Präambel der Verordnung; Gesetz 20000193 § 33 Abs 4 und 5, § 34 | Die Fragen sagen nicht, dass sich die Verordnung auf das Gesetz von 1952 stützt, dessen Nummerierung sich geändert hat, und dass daneben die Friedhofsordnung gilt. | Je Frage ein Satz. |
| 15 | 4 | `TirLSRGO/Geschaeftsordnung.lean`, Kopf; `pflichtSitzungenErfuellt` | § 4 Abs 1 | Kopf: Die Funktionen zu § 4 geben vor dem 21. Dezember 2024 `none`. `pflichtSitzungenErfuellt` hat kein Datum. | Kopf einschränken oder Datum ergänzen. |
| 16 | 4 | `BgldGSG/Gesetz.lean`, `vertreterVertragErfuellt` | § 2 Abs 6: „Die Abs. 3 bis 5 sind … sinngemäß anzuwenden“ | Nur Abs 3 ist abgebildet; dass Angelobung (Abs 4) und Stellung (Abs 5) auch für Vertreter gelten, steht nicht unter „Nicht modelliert“. | Dort ergänzen. |
| 17 | 4 | `TirGSDGDV/Durchfuehrung.lean`, Kopf | § 4 Abs 1 lit b Satz 2 (etwa 5 cm säureverzehrender Stoff) | Die Bodenschicht fehlt ohne Hinweis. Außerdem steht „Sarglänge“ statt „Sargtiefe“. | Unter „Nicht modelliert“ nennen; Wort berichtigen. |

## Erledigung

| Nr. | Was getan wurde |
|---|---|
| 1, 2 | Eingabe ist die Lage am Tag der Frage (Arzt noch im Aktivstand tätig); Docstring und Befund sagen ‚solange‘. |
| 3 | Eingabe `stadtGraz`. |
| 4, 7 | `sargRegel` hat die Eingaben Bewilligungspflicht und Anatomie und den Ausgang `hierNichtGeregelt`. |
| 5 | Annahme zum Umlauf berichtigt; Frage und Befund nennen die Stimmenmehrheit nach § 5 Abs 2. |
| 6 | Die Periode ist die des Rates (`periodenBeginn`), mit Beispiel zur Nachbestellung. |
| 8, 9 | Umbenannt in `aschenBeisetzungNachParagraph3`, `gruftFristAbgelaufen`, `holzOhneBlechKannGenuegen`. |
| 10 | `kostenersatz` gibt bei unmöglichen Eingaben `none`. |
| 11 | Befund nennt Dringlichkeit und Vorsitz. |
| 12 bis 14 | Antworten umformuliert. |
| 15 | Kopf eingeschränkt. |
| 16, 17 | Unter ‚Nicht modelliert‘ ergänzt; ‚Sargtiefe‘. |

## Nachtrag der Schlussprüfung

| Klasse | Fund | Was getan wurde |
|---|---|---|
| 2 | `wiederbelegung`, `frage_tirol_wiederbelegung`: § 33 Abs 5 GSDG (Gesetzesnummer 20000193) verlangt bei Erdgräbern mindestens zehn Jahre Ruhefrist ohne Ausnahme für tiefe Särge, der Verstoß ist strafbar (§ 50 Abs 1 lit g). Modul und Antwort nannten das nicht. | In Annahmen, Befund, Kommentar und Antwort genannt; das Ergebnis bleibt offen. |
