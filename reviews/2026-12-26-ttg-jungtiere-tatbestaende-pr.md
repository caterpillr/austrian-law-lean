Inoffiziell, keine Rechtsauskunft.

# Review: TTG 2007, Jungtiere, Tatbestände, Pflichten (zweite Prüfung, 26. 12. 2026)

Geprüft: der Diff zu `TTG/Jungtiere.lean`, `TTG/Tatbestaende.lean`, `TTG/Pflichten.lean`, `TTG/Transport.lean`,
`Fragen/Tiertransport.lean` und die Zeile in `site/befunde.md`. Normtext aus `.ris-cache/`, VO (EG) Nr. 1/2005 über CELLAR
(Art. 1, Anhang I Kapitel I und V). Lean wurde nicht gebaut; die Aussagen stützen sich auf die Definitionen und vorhandene Sätze.

## Erster Schritt (vor dem Lesen der Modelle)

Eigene Antworten zu den Fragen und Grenztagen decken sich mit den Beispielen: 21 oder 22 Tage, 479 oder 480 Minuten, 2. April und
7. April 2026, 30. Juni und 1. Juli 2027, 100 oder 500 Euro Grenze. Abweichende Gegenfälle führten zu F1 (Anordnungen nach § 5 Abs 2),
F2 (Unionsrecht in der öffentlichen Prosa) und F4 (§ 4 Abs 4, erste Halbsätze).

## Die Korrekturen des ersten Reviews

* `euZuJung`: Alter und Strecke stimmen mit Anhang I Kapitel I Nr. 2 lit. e überein („weniger als“ beim Alter, ab 100 km). Trägt.
  In `site/befunde.md` fehlt die Regel aber (F2), und der Hinweis auf die Nabelwunde beim Kalb fehlt in der Frage (F3).
* `meldefenster`: Beide Zählweisen am Monatsletzten sind für 30. September, 28. Februar und 31. August stimmig; Abweichungen sind `offen`.
  Kein Fund.
* `gesperrt`: Zwischen rechnerischem und verschobenem Ende `offen`, Vorlage beendet die Sperre. Kein Fund außer F8.
* `eingabeWiderspruechlich`: nur die eine Hälfte des früheren F7 erledigt (F6).

## Klasse 1

Keine Funde.

## Klasse 2

**F1. Z 22: jede Verletzung von § 5 Abs 2 ist sicher eine Übertretung** (`TTG/Tatbestaende.lean` Zeilen 146 bis 152).
§ 5 Abs 2 Satz 1 verlangt, „den Anordnungen der Kontrollorgane unverzüglich Folge zu leisten“. Z 22 nennt nur: „Kontrollen nicht duldet,
Kontrollorgane nicht entsprechend unterstützt, die Einsichtnahme in die für die Kontrolle maßgeblichen Unterlagen oder erforderliche
Auskünfte verweigert“. Wer nur eine Anordnung nicht befolgt, bekommt bei `verletztAbs2 = true` dennoch `ja`.
Kleinste Korrektur: die Eingabe auf die vier Handlungen beziehen (Name und Docstring, etwa `z22Handlung`) und sagen, dass das bloße
Nichtbefolgen einer Anordnung nicht darunter fällt bzw. offen ist.

**F2. Befundseite: „dürfen“ ohne Unionsrecht und ohne Bedingungen** (`site/befunde.md` Zeile 743).
„Kälber, Lämmer, Kitze, Fohlen und Ferkel bis drei Wochen dürfen einmalig zur Bestandsergänzung in ein anderes Bundesland, ‚bis höchstens
100 km‘.“ Nach Anhang I Kapitel I Nr. 2 lit. e sind Ferkel unter drei Wochen, Lämmer unter einer Woche und Kälber unter zehn Tagen ab
100 km nicht transportfähig. Außerdem fehlen „innerösterreichisch“, „direkt zwischen zwei landwirtschaftlichen Betrieben“ und „älter als
drei Wochen ist nicht gemeint“. Die Erledigungstabelle des ersten Reviews nennt diese Ergänzung als erfolgt.
Kleinste Korrektur: „Nach dem Tiertransportgesetz … direkt von Betrieb zu Betrieb … Das Unionsrecht setzt für ganz junge Ferkel, Lämmer
und Kälber zusätzlich ‚weniger als 100 km‘.“

## Klasse 3

**F3. Kalb zur Alm: unbedingtes „Ja“** (`Fragen/Tiertransport.lean` Zeile 18). Anhang I Kapitel I Nr. 2 lit. d: „neugeborene Säugetiere,
deren Nabelwunde noch nicht vollständig verheilt ist“, gelten als nicht transportfähig. Kleinste Korrektur: „Nach dem TTG ja; das Kalb
muss außerdem transportfähig sein, etwa mit verheilter Nabelwunde (Verordnung (EG) Nr. 1/2005).“

**F4. § 4 Abs 4: Z 8 und Z 14 ganz statt nur erster Halbsatz** (`TTG/Tatbestaende.lean` Zeilen 64 und 199 bis 203).
„8 erster Halbsatz, 10, 14 erster Halbsatz“. `polizeiWirktMit 8 true` ist sicher `true`, auch wenn es um das Nichtvorlegen bei der
Behörde geht. Die Einschränkung steht nur am Docstring von `polizeiZiffern`. Zudem sagt Befund und Docstring „Straßenaufsicht“; Abs 4
betrifft nur Organe des öffentlichen Sicherheitsdienstes, andere Straßenaufsichtsorgane wirken nach Abs 3 ohne Ziffernbeschränkung mit.
Kleinste Korrektur: Docstring und Befund ergänzen („bei Z 8 und Z 14 nur das Mitführen“, „Organe des öffentlichen Sicherheitsdienstes“).

**F5. Befund „ein Fünftel“ ist mit `widmung_summe` nicht bewiesen** (`TTG/Tatbestaende.lean` Zeilen 66 und 234).
§ 22 Abs 3: „fließen 20 vH … der Gebietskörperschaft zu“. Der Satz sagt nur, dass beide Anteile das Ganze ergeben; er gilt auch bei
jedem anderen Bruchteil. Kleinste Korrektur: Satz `(widmung s true).2 = (s : Rat) / 5` ergänzen und im Befund und in der Modultabelle
nennen.

**F6. `imBundesland = true` mit Strecke außerhalb bleibt sicher `erlaubt`** (`TTG/Jungtiere.lean` Zeilen 124 bis 130 und 159).
„1. innerhalb des Bundeslandes, in dem sich der Betrieb befindet“. Die Eingabe `imLand = true, km = 250, kmAus = 250` ist
widersprüchlich und ergibt `erlaubt`; `im_bundesland_ohne_grenze` beweist das für alle `kmAus ≤ km`. Ob eine Fahrt zu einem Ziel im
Bundesland über fremdes Gebiet noch „innerhalb“ ist, sagt der Text nicht. Kleinste Korrektur: `imLand && kmAus != 0` ergibt `offen`,
Satz und Beispiel auf `kmAus = 0`. Nebenbei: der Zweig `.offen` innerhalb von `km ≤ 100` ist unerreichbar.

## Klasse 4

**F7.** `sofortEinhebbar` (`TTG/Tatbestaende.lean` Zeile 170): „Kann … sofort eingehoben werden“ prüft nur die Betragsgrenze; § 50 VStG
verlangt außerdem die Ermächtigung der Organe. Korrektur: im Docstring „nach der Betragsgrenze“.

**F8.** `gesperrt` und `verbotZulaessig` (`TTG/Pflichten.lean` Zeilen 140 und 273): Voraussetzungen stehen weder als Eingabe noch als
Annahme im Docstring („Langstreckentransport in Drittstaaten von Österreich aus“, Auftraggeber; „auf Grund von Kontrollen oder Meldungen
gemäß § 5 Abs. 5 festgestellt“). Korrektur: je ein Satz „vorausgesetzt“.

**F9.** `TTG/Pflichten.lean` Zeile 71: Der allgemeine Befund „mehr als sechs Monate … zu früh“ stützt sich auf `fenster_beispiel`, also
auf ein Beispiel. Korrektur: „zum Beispiel“.

## Stichproben

* „no effect“: §§ 3, 9, 23 und 25 im RIS gelesen; Behördenzuständigkeit, Krisenpläne, Verweisungen, Vollziehung. Trifft zu.
* Rechtsprechung wiederholt: `judikatur "TTG 2007 §21" --gericht Vwgh`, 9 Treffer wie im Modul.
* Frühere Fassung `NOR40089270`: Z 22 nur § 5 Abs 2, Z 29 nur § 20, 100 Euro. Trifft zu.

## Erledigung

| Fund | Behandlung |
|---|---|
| F1 | Docstring: `verletztAbs2` meint nur die vier Handlungen der Z 22. |
| F2 | Befunde-Seite: »nach dem TTG«, beide Bedingungen, Unionsrecht genannt. |
| F3 | Antwort: »nach dem TTG«, Nabelwunde genannt. |
| F4 | Docstring und Befund: öffentlicher Sicherheitsdienst, erste Halbsätze. |
| F5 | Neuer Satz `widmung_fuenftel`; Befund und Modultabelle nennen ihn. |
| F6 | Ziel im Bundesland mit Strecke außerhalb: `offen`; Satz und Beispiele angepasst. |
| F7 | Docstring: nur die Betragsgrenze. |
| F8 | Beide Voraussetzungen als vorausgesetzt genannt. |
| F9 | Befund als Beispiel formuliert. |

## Nachtrag der Endkontrolle (26. 12. 2026)

* `meldefenster` (§ 10 Abs 2) sagte im Frühjahr 2020 `nein` für eine Meldung nach dem Dreimonatstag, obwohl § 2 Abs 1 Z 1 COVID-19-VwBG
  (`NOR40222503`) die Zeit vom 22. März bis 30. April 2020 in Antragsfristen nicht einrechnet. Jetzt `offen`, mit Beispielen auf beiden
  Seiten und im Kopf genannt.
* Rechtssätze zu § 21 (9 Treffer, VwGH) und das Zitat aus L05 erneut gelesen: stimmen.
* Zwei Fragen (Lamm ins Nachbarland, Hund im Flugzeug) sprachlich berichtigt.
