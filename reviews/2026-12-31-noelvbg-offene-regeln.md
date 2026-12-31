# Review: NÖ LVBG – Nebengebühren, Freistellung, Gesundheit, Sondergruppen

Geprüft: `NOeLVBG/Nebengebuehren.lean`, `Freistellung.lean`, `Gesundheit.lean`, `Sondergruppen.lean`, `Fragen/NOeLvbgRegeln.lean` gegen die Gesamtfassung zum 1. 1. 2027; zuerst Fragen, Signaturen und Grenztage selbst gelöst. Alle neun Antworten stimmen im Ergebnis, ebenso die Grenztage (Angebot 15. 1. und 13. 1. 2027: Ende je 15. 2.; § 59: 30. 6. → 1. 7., 2. 7. → 1. 1. 2028, 1. 7. offen; § 5: 1. 9. 2028; Rufbereitschaft Wechsel 1. 1. 2023; Krankheit Tag 42/43). RS0125343 und RS0125344 wortgleich (Abfrage „NÖ LVBG §58“ wiederholt: zwei Treffer). Kein eigener Build oder Gate-Lauf.

## Klasse 1 (falsches oder zu sicheres Ergebnis)

1. `Freistellung.bezuege`: Für `.amt` (Abs 2, für die Dauer der Funktion freigestellt, etwa Mitglied der Bundes- oder Landesregierung) kommt `some` mit dem vollen Dienstbezug heraus. § 50 sagt zum Bezug dieser Personen nichts; `.nein` aus `abs4Anwendbar` heißt nur „keine Kürzung nach Abs 7“, nicht „voller Bezug“. Vorschlag: `none`.
2. `Gesundheit.erfuellt` mit `zweiIL = true`: immer `.nein`. Für Dienstverhältnisse vor 2003 gilt § 69 alt (§ 71 Abs 10), den das RIS nicht führt; `Sondergruppen.giltFuerVertragslehrer` gibt dafür richtig `none`. Die beiden Module widersprechen sich. Vorschlag: Dienstbeginn als Eingabe, vor 2003 `.offen`.

## Klasse 2 (irreführend, stille Annahme)

3. `Gesundheit.angebotspflicht`: Docstring und `beweislast_beim_arbeitgeber` sagen, ohne Beweis bleibe es bei der Pflicht. `angebotspflicht true .ja .offen false` gibt aber `.offen`. Nach RS0125343 geht die Unklarheit, ob Aufgaben angeboten werden können, zulasten des Arbeitgebers. Entweder das Ergebnis ändern oder sagen, dass die Zumutbarkeit von der Beweislast nicht erfasst sein soll.
4. `Sondergruppen.pruefungsfristReicht` (`abs4 = true`): § 5 Abs 4 verlangt „mindestens zwei Jahren“ ohne „ab Dienstantritt“ (das steht nur in Abs 2). Das Modell setzt den Beginn still; `pruefungsfrist_grenzen` legt darauf 1. 3. 2029 fest. Als Lesart nennen oder den Fristbeginn als Eingabe führen.
5. `Gesundheit.ausgleichszulage`: § 58 Abs 5 Satz 2 („Dies gilt auch für die erstmalige Ermittlung“) fehlt; der Betrag ist vor der Anpassung, der Docstring nennt ihn „die jährliche Ausgleichszulage“. „Nicht modelliert“ nennt nur die „Anpassung“.
6. `Freistellung.freigestelltBezug`: Der Deckel ist der Bezug, „der dem Vertragsbediensteten gemäß Abs. 7 zukäme“. Die Funktion setzt immer 75 % an, also gebührenden Mandatsbezug und keine ausgenommenen Ansprüche. Beides ist weder Eingabe noch Annahme; `freigestellt_nie_ueber_dem_gekuerzten_bezug` sagt damit mehr als § 50 Abs 8.
7. `Freistellung.bezuege`, Wortlautfrage fehlt: Abs 7 knüpft bei National- und Bundesrat an einen Bezug nach dem „Bezügegesetz, BGBl.Nr. 273/1972“. Heute regelt das Bundesbezügegesetz (BGBl I 1997/64) die Bezüge; Kopf und Frage setzen still voraus, dass der Verweis das erfasst (Übergangs- oder Verweisregel nicht geprüft). Der Docstring zu `mandatsbezug` lässt zudem „oder einer entsprechenden landesgesetzlichen Vorschrift“ weg, was gerade für `.andererLandtag` zählt.
8. `Sondergruppen.lehrer_ohne_urlaubsrecht` und sein Docstring („Die Urlaubsbestimmungen gelten für Vertragslehrer keines Schemas“): bewiesen ist nur, dass § 44 nicht gilt; nach § 69 Abs 3 gilt § 47 VBG 1948 (Ferien und Urlaub). Vorschlag: `lehrer_ohne_paragraph44`, Modultabelle mitziehen.
9. `Gesundheit.ersatzbeginn_nach_erfuellung`: Name sagt „nach Erfüllung“, bewiesen ist nur „1. Jänner oder 1. Juli“, nicht dass der Beginn nach dem Stichtag liegt. Satz ergänzen oder umbenennen.
10. `site/beitraege/befunde/APneu.md`, neuer Eintrag: „Arbeit anbieten, sonst läuft die Uhr nicht“ und der Text lassen weg, dass RS0125344 die Jahresfrist des § 60 Abs 2 (unkündbare oder aus Gesundheitsgründen nicht übernommene Bedienstete), einen rechtzeitigen Antrag und keinen Krankenstand bei der neuen Aufgabe voraussetzt.
11. Frage `frage_noe_dienstpruefung_frist`: § 5 gilt für das Entlohnungsschema I (Überschrift); die Frage nennt das nicht. Ein Sondervertrag (§ 3) kann abweichen.

## Klasse 3 (klein)

12. `Nebengebuehren.rufbereitschaft_beispiel`, Docstring: „20 000 000 Zehntausendstel Cent sind 2 000 Cent“ ist falsch; der Satz beweist 2 000 000, das sind 200 Cent (2,00 €).
13. `Nebengebuehren.verpflegsPromille`: Die Einleitung von Abs 12 erfasst den Verpflegungsaufwand, „der durch Dienstortwechsel entsteht“; das ist weder Eingabe noch Annahme (auch nicht bei „ohne ständig wechselnden Dienstort“).
14. `Nebengebuehren.mehrdienstQualitativ`: Laut Docstring kommt `none`, wenn „vorübergehend“ nicht feststeht; der Code gibt `none` auch bei feststehendem `.nein` (mit höherem Lohn). Docstring ergänzen.
15. `Sondergruppen.zweigeAbs3` wird von keiner Funktion gelesen; `einschraenkungGilt` prüft den Dienstzweig nicht (stille Annahme zu Abs 3 und 6).
16. `Gesundheit`: Das `example : (181700 : Nat) ≤ 200000` nach `ersatzbetrag_monoton` wendet den Satz nicht an und belegt seine Annahmen nicht.
17. Prüfblatt: §§ 2, 3 und 70a bis 70c nachgelesen, „keine Wirkung“ trägt; bei § 3 fehlt der Vorbehalt in Köpfen und Fragen, § 70d fehlt in der Tabelle. Die Grenztage wurden laut Prüfblatt nicht unabhängig vom Modell gerechnet (hier nachgeholt, ohne Abweichung).

## Erledigung

| Fund | Erledigt durch |
|---|---|
| 1 | `bezuege` gibt für `.amt` `none` |
| 2 | Dienstbeginn als Eingabe; II L vor 2003 höchstens `.offen` |
| 3 | Docstring: die Beweislast betrifft nur die Anbietbarkeit; Parameter umbenannt, Zumutbarkeit bleibt eigene Wertung |
| 4 | Parameter `fristbeginn`; Abs 4 nennt keinen Beginn |
| 5 | umbenannt in `ausgleichszulageVorAnpassung`, Kopf ergänzt |
| 6 | `freigestelltBezug` mit ausgenommenen Ansprüchen und `mandatsbezug`; Satz nur noch zum Ruhebezug |
| 7 | `mandatsbezug` ist eine Wertung; Wortlautfrage im Kopf, Frage nennt die Annahme |
| 8 | `lehrer_ohne_paragraph44`, Docstring mit § 47 VBG 1948 |
| 9 | Satz beweist auch, dass der Beginn nach dem Stichtag liegt |
| 10 | Befund nennt die Voraussetzungen des RS0125344 |
| 11 | Frage nennt Schema I und Sondervertrag |
| 12, 14 | Docstrings berichtigt |
| 13 | Eingabe `durchDienstortwechsel` |
| 15 | `gruppeE` liest den Dienstzweig |
| 16 | `example` wendet den Satz an |
| 17 | Sondervertrag in zwei Köpfen; Prüfblatt ergänzt (§ 70d, Grenztage) |
