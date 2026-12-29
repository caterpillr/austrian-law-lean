# Prüfung vor dem PR: religion-bekenntnis-anerkennung (29. 12. 2026)

Geprüft gegen die lokalen Gesetzestexte (10009173, 10010098) und die lokalen Rechtssätze. Kein Bau, kein RIS-Abruf; die „…“-Zitate wurden mit den Texten verglichen.
Abkürzungen: A = `AustrianLawLean/AnerkennungG1874/Anerkennung.lean`, B = `AustrianLawLean/BekenntnisgemeinschaftenG/Rechtspersoenlichkeit.lean`, F = `AustrianLawLean/Fragen/Religionsgesellschaften.lean`.

## Funde

1. **Klasse 1** · A:43. Der Kopf sagt noch: „§ 1 Z 2 verlangt wenigstens eine Cultusgemeinde; die Zahl ist eine Tatsache (`0` heißt nein).“ Gesetz: „daß die Errichtung und der Bestand wenigstens Einer … Cultusgemeinde gesichert ist“. Das widerspricht dem Code und der Lesart A:45. *Fix:* A:43 streichen.
2. **Klasse 2** · B:132–133, F:35–38, B:39. „Eine Erklärung dort ist ein Austritt (`ja`)“ setzt nicht voraus, wer erklärt. Nach § 5 RelKEG (im Projekt: `RelKEG.religionsmuendig`) entscheidet erst ab 14 das Kind selbst; die Erklärung eines Zwölfjährigen ist nicht ohne Weiteres ein Austritt. *Fix:* Voraussetzung „erklärungsberechtigt“ als Eingabe, oder im Docstring, in der Frage und unter „Nicht modelliert“ nennen (Alter, Vertretung nach RelKEG nicht geprüft).
3. **Klasse 2** · F:37–38. „Andere Wege schließt der Text nicht aus, und er regelt sie nicht.“ § 4 Abs 1 Z 4: Die Statuten haben „Bestimmungen betreffend den Beginn der Mitgliedschaft und die Beendigung der Mitgliedschaft“ zu enthalten, „wobei die Beendigung jedenfalls gemäß § 8 Abs. 1 gewährleistet sein muß“. Die schriftliche Erklärung kann also nach den Statuten wirken. *Fix:* „Andere Wege regeln die Statuten (§ 4 Abs 1 Z 4); sie sind nicht geprüft.“
4. **Klasse 2** · A:36–39. „eine Entscheidung haben wir nicht gelesen. Es steht als Spannung offen“. Laut Themenindex gibt es VwGH-Rechtssätze vom 25. 4. 2023 zu Ro 2020/10/0018 (J01, J02); nach meiner Kenntnis (nicht lokal geprüft) hat der EuGH am 2. 2. 2023, C-372/21, entschieden. *Fix:* „offen“ und „Spannung“ streichen: „Spätere Entscheidungen (VwGH 25. 4. 2023, Ro 2020/10/0018) nicht gelesen; betrifft Subventionen, nicht modelliert.“
5. **Klasse 2** · A:123, A:171, F:60–62. `anstellungFrei` gibt bei berührtem Frühjahr 2020 für jedes `heute` `offen`, auch 2026. Nach beiden Lesarten ist die Frist längst abgelaufen (§ 2 VwBG: um 30 Tage verlängert; § 1: neu ab 1. 5., Ende spätestens 2. 6. 2020), ohne Einwendung also `ja`. *Fix:* `GrundverkehrFrist.leistungsfristAnhaengig anzeige (anzeige.plusTage 30) (⟨2020,5,1⟩.plusTage 30) heute` verwenden (offen bis zum spätesten Ende); Beispiel und Frage um einen Tag danach ergänzen.
6. **Klasse 3** · A:67 nennt „§ 11 Satz 5 (Bestätigung durch den Minister)“; die Bestätigung ist Satz 6 (Befund 9 des ersten Reviews nicht ganz erledigt). „§ 10 zur Anstellung auch bei mehr als einer Gemeinde“ ist sinnlos. A:61 nennt auch Z 2 bei Sittenwidrigkeit.
7. **Klasse 3** · A:136–141: Der Docstring zu `anerkennung_ohne_cultusgemeinde` steht an `und_nein_rechts`; der Name ist im Projekt schon mehrfach vergeben. *Fix:* Hilfssatz `private`, Docstring verschieben.
8. **Klasse 3** · B:159: „und die Tatsachen gelten“ beweist der Satz nicht (nur `z3 = .ja ∧ z4 = .ja`). Streichen oder mitbeweisen.
9. **Klasse 3** · B:48–49: „galten andere Zahlen in § 11“ ist eine Aussage über eine nicht gelesene Fassung; der Satz davor („… sind unterschiedlich“) sagt nichts. B:20 „Z 1 wie oben“ ohne „oben“. A:34 „VfGH hat Anerkennungsbescheide … behandelt“ stützt sich nur auf ein Zitat in X04.
10. **Klasse 3** · B:77, B:127, B:147: `zweiVermille 0 0 = true` (unmögliche Eingabe; `none`/offen bei Bevölkerung 0). Dass § 11a nur nach dem Gesetz von 1874 anerkannte Religionsgesellschaften betrifft, steht nicht am `def`. Zur Jahresfrist fehlt die Zeile, warum 2020 nichts hemmt (materielle Frist).
11. **Klasse 3** · A:120: Einwendungen „unter Angabe der Gründe (§. 10)“ (§ 11 Satz 2) stehen nicht unter den Annahmen. A:4 importiert B, ohne es zu verwenden.
12. **Klasse 3** · Beide Köpfe haben keine Abschnitte `## Rechtsprechung` und `## Befunde`. `work/…/UEBERSICHT.md` hat eine Zeile für `site/fristen.md`, dort ist aber nichts eingetragen.

## Geprüft je Gesetz

| Punkt | Anerkennungsgesetz 1874 | BekenntnisgemeinschaftenG |
| --- | --- | --- |
| Übergang/Inkrafttreten | § 16 (mit Kundmachung), ohne Folge | § 12 gelesen; § 11 vor 19. 8. 2011 `offen`, ältere Fassungen nicht gelesen |
| Fristende | 30 Tage (2. 3. → 1. 4. 2026), freier Tag offen: richtig; 2020 siehe 5 | Jahrestag, 29. 2. → 28. 2. als Lesart genannt |
| Reichweite der Erlaubnis | § 5 Satz 2, § 10: nur notwendige Bedingung, richtig; § 11 Satz 6 in F genannt | § 8 siehe 2 und 3; § 5 nur Versagungsgründe: richtig |
| Zahlen und und/oder | vier Merkmale und, Z 2 Wertung, § 11 zusätzlich: richtig | 300; 240/120/60; 1200/120; 2400; 2 vT; (a∨b∨c)∧d; § 11a Z 1 nur § 11 Z 2–4: richtig |
| Nur-Definition-Sätze | keine als Befund verkauft | keine als Befund verkauft |
| Fragen (vorab selbst beantwortet) | Cultusgemeinde, Frist, Gymnasium: gleich (2020 siehe 5) | 2 vT, Grundeinstellung: gleich; Austritt „offen“: gleich, Begründung siehe 3 |

## Erledigung

* 1, 3, 4: Kopf und Frage berichtigt. 2: Erklärungsberechtigung ist jetzt als nicht geprüfte Voraussetzung in Docstring, Lesart und Frage genannt.
* 5: `anstellungFrei` rechnet mit `GrundverkehrFrist.leistungsfristAnhaengig`: `offen` bis zum spätesten verlängerten Ende, danach `ja`.
* 6 bis 9: berichtigt. 10 bis 12 (Klasse 3): nur die Zeile zur Jahresfrist ergänzt; der Rest bleibt, ohne Ergebnis zu ändern.
