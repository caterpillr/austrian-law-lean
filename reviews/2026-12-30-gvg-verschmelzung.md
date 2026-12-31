# Review: Genossenschaftsverschmelzungsgesetz (GenVG 10002491)

Unabhängige Gegenprüfung durch einen frischen Prüfer (Sonnet), zwei Schritte: erst nur Gesetzestext, dann Modell. Erstfassung des Berichts: 30. 12. 2026.

# Gegenprüfung GenVG (10002491) - Schritt 1 (ohne Modell)
| F | Antwort | Quelle |
|---|---|---|
|1| 2024: nein (nur gleiche Haftungsart); 2026: ja | § 1 Abs 1 alt / neu, § 18a |
|2| 2/3 ja; 59/90 nein (60 nötig); 0 Stimmen: kein Beschluss (nein/offen) | § 2 Abs 1 |
|3| 1.3.: ja; 28.2.: offen (Monatsende, nach § 902 ABGB eher ja) | § 2 Abs 2 |
|4| 28.3./28.12.: ja; 27.3./28.12.: nein (27.12. Sonntag: Verschiebung höchstens offen); 31.3./31.12.: ja | § 4 Abs 3 |
|5| 10.7.: nein (Frist noch nicht abgelaufen); 11.7.: ja | § 7 Abs 3 |
|6| 10.6.: rechtzeitig; 11.6.: verspätet | § 8 Abs 2 |
|7| 15.4.: ja; 16.4.: nein | § 9 Abs 3 |
|8| Zugestimmt: nein; zu Unrecht nicht zugelassen: ja; Abgeordnetenversammlung: jeder ja, Delegierte nur nach Abs 1 | § 9 Abs 1, 2 |
|9| alt: 1.000 (Deckel nur bei beschränkter Haftung); neu: offen/1.000 (kein Haftungsbetrag vorhanden) | § 10 Abs 3 |
|10| 31.12.2029 nicht verjährt; 1.1.2030 verjährt | § 11 |
|11| 1.3.2031 (Samstag): nicht verjährt; 2.3.: offen (§ 903 ABGB: bis Mo 3.3.) | § 12 Abs 3 |
|12| § 3 Form, § 5 Vermögensübergang, § 6 Gläubigerschutz, § 7 Abs 1/2/4, § 8 Abs 2 Z 1-5 Inhalt, § 10 Abs 1/2 (Anspruch nur auf Geschäftsanteil), § 12 Abs 1/2 Haftung, § 13 Neubildung | |

## Schritt 2: Vergleich (Ergebnisse aus Code und `decide`-Sätzen gelesen, nicht neu gebaut)
| F | Modell | gleich | Abweichung |
|---|---|---|---|
|1| nein / ja | ja | - |
|2| ja / nein / none | ja | - |
|3| 1.3.: offen; 28.2.: offen | nein | 1.3. ist bei jeder Monatsende-Lesart mehr als ein Monat (Befund 1.2) |
|4| ja / nein / 31.12.: offen | nein | 31.3./31.12. existiert ohne Klemmung (Befund 1.2) |
|5-7| nein, ja / ja, nein / ja, nein | ja | - |
|8| ja-Fälle gleich; Abgeordnetenversammlung: immer true | nein | Befund 1.1 |
|9| alt 1.000; neu none | ja | Zuordnung des Haftungsbetrags siehe Befund 1.3 |
|10| ja / offen | ja | "offen" statt "verjährt" wegen Hemmung vertretbar |
|11| ja / offen | ja | - |

## Befunde
**1.1 (Klasse 1)** `Austritt.kuendigungsrecht`: `abgeordnetenVersammlung` allein gibt true. § 9 Abs 2 Satz 2: "Für die abgeordneten Genossenschafter gilt Abs. 1." Ein Abgeordneter, der zugestimmt hat, darf nach dem Text nicht kündigen. `Versammlung` hat kein Feld "Mitglied ist selbst Abgeordneter". Docstring "jedes Mitglied" ebenso falsch.
**1.2 (Klasse 1, offen statt feststehend)** Tage 29 bis 31 werden pauschal `offen`, auch weit weg von jeder Grenze: `schlussbilanzRechtzeitig` (Stichtag 1.1.2026, Anmeldung 31.12.2026: klar nein; 30.12./31.12.: klar ja), `vetoBeschluss` (erste 31.1., zweite 1.6.: auch bei 0 von 3 Stimmen `offen` statt nein), `innerhalbMonate`/`kuendigungRechtzeitig`/`befriedigungRechtzeitig`/`obergrenzeGewahrt` (Zugang 31.3., Kündigung 1.4.), `nachMonaten` (Veröffentlichung 31.1.2026, Tag 1.1.2027), `schadenersatzNichtVerjaehrt` (Eintragung 30.6.2026, Tag 1.7.2026). Verstößt gegen "feststehend schlägt offen"; offen sollte nur das Fenster um das Monatsende sein. Ebenso `schlussbilanzRechtzeitig` bei Stichtag vor 2000 und Anmeldung 2026: `offen` statt nein.
**1.3 (Klasse 1)** `Austritt.fehlbetragZahlung`, Fassung ab 2025: Der Docstring deckelt mit dem Haftungsbetrag der *übernehmenden* Genossenschaft, als stünde das im Text. § 10 Abs 3 sagt nur "Haftungsbetrag". Nach § 10 Abs 1 gilt die Mitgliedschaft bei der übernehmenden als nicht erworben, und Verlust, Bilanz und Verteilungsschlüssel sind die der übertragenden. Näher liegt deren Haftungsbetrag, mindestens ist es offen. Wer nach Docstring eingibt, kann eine falsche Summe erhalten. Die "Lesart" ist nur für den alten Wortlaut ausgewiesen.
**2.1 (Klasse 2)** Kopf `Austritt`: "Für Stichtage davor [1991] gibt das Modell kein Ergebnis." Stimmt nicht: `auszahlungZulaessig`, `nichtVerjaehrt`, `schadenersatzNichtVerjaehrt`, `fehlbetragZahlung`, `kuendigungsrecht` liefern auch davor Ergebnisse (nur `innerhalbMonate` vor 2000 `offen`). `paragraf1Erlaubt` rechnet auch vor Inkrafttreten 1980.
**2.2 (Klasse 2)** `befriedigungRechtzeitig`: nach sechs Monaten `nein`, auch wenn die Auszahlung nach demselben Satz noch verboten ist (Gläubiger offen, oder sechs Monate seit Veröffentlichung später als seit Kündigung). Das "jedoch" schränkt die Frist ein; kein Hinweis oder offener Ausgang.
**2.3 (Klasse 2)** Befund "Obergrenze für alle" (`fehlbetragZahlung`): bei unbeschränkter Haftung ohne Haftungsbetrag gibt es gar keine Zahl; "für alle" ist nicht belegt.
**2.4 (Klasse 2)** `Fragen`: `frage_gvg_zwei_drittel` antwortet "Ja", ohne Revisor-Veto (zwei Versammlungen) und Beschluss der anderen Genossenschaft zu nennen. `frage_gvg_nichtzugelassen` sagt "Ohne einen solchen Mangel nein", lässt die nicht gehörige Ankündigung und die Abgeordnetenversammlung (§ 9 Abs 2) weg.
**3.1 (Klasse 3)** § 3 (Schriftform) und § 6 (Gläubigerschutz, § 226 AktG sinngemäß) fehlen in Modell und "Nicht modelliert". § 5 Abs 1 ist nur über das Vorkaufsrecht erwähnt (Vermögensübergang samt Schulden fehlt). § 10 Abs 2 Satz 3 (kein Anspruch auf Reservefonds) ist eine Wirkung für Mitglieder; der Kopf spricht von nicht berechneten "Ansprüchen auf Rücklagen", die es nach dem Text ohne Vertragsregel nicht gibt.
**3.2 (Klasse 3)** Kündigung ohne Zugang der Mitteilung (nur Sechsmonatsgrenze) nicht eingebbar; Schriftform der Kündigung (§ 9 Abs 1), "aufeinanderfolgend" (§ 2 Abs 2) und Beschluss *jeder* Genossenschaft (§ 2 Abs 1) nicht geprüft.
**4.1 (Klasse 4)** `@key p10/abs2/satz2` meint Satz 4; derselbe Schlüssel steht zugleich unter `@nicht-modelliert`. `p1/abs2` ist ebenfalls zugleich `@key` und `@nicht-modelliert`.
**4.2 (Klasse 4)** COVID-19-Absatz im Kopf `Austritt` ist unverständlich und unbelegt (ohne Tag). `nachMonaten`: dass das Ende einer Wartefrist nicht verschoben wird (Zeitablauf-Lesart), ist nicht gesagt. Die Zählweise (Anfangstag zählt nicht) steht nur im Docstring von `monatsfristEnde`, nicht im Kopf. `fehlbetragZahlung`: nicht gesagt, welches Ereignis `stichtag` ist. § 4 Abs 3: `none` hängt am Stichtag statt am Anmeldetag. `ueberschuss` hat kein Beispiel.
**Nicht geprüft:** Rechtssätze nicht nachgelesen; kein Lean-Build.

## Erledigung

| Befund | Erledigung |
|---|---|
| 1.1 Abgeordnete (§ 9 Abs 2) | erledigt: Feld `istAbgeordneter`, Abs 2 Satz 2 wirkt; Beispiele und Frage angepasst |
| 1.2 Monatsende zu weit offen | erledigt: `monatsGrenze` (offen nur im Klemmfenster); Schlussbilanz rechnet Monatsende exakt, wo der Monat den Tag hat; Veto nur im Fenster; § 12 nur 29. Februar offen |
| 1.3 Haftungsbetrag der übernehmenden | teilweise: als Lesart im Docstring und Befund benannt; das Ergebnis bei Zweifel ist nicht als offen gesetzt, offen in PR.md |
| 2.1 Geltungsbeginn vor 1991 | erledigt: Kopf korrigiert (Funktionen rechnen den heutigen Wortlaut) |
| 2.2 Befriedigung, Auszahlung | teilweise: Kopf sagt, dass `befriedigungRechtzeitig` nur die Frist ist; die Auszahlungssperre steht in `auszahlungZulaessig`; offen |
| 2.3 "für alle" | erledigt: Befund korrigiert |
| 2.4 Fragen | erledigt: Revisor, Mängel nach § 9 Abs 1 Z 2, Abgeordnetenversammlung ergänzt |
| 3.1 §§ 3, 5, 6, 10 Abs 2 Satz 3 fehlen | erledigt in "Nicht modelliert" (§ 5 Vermögensübergang mit RS0035032); § 6 sinngemäß § 226 AktG |
| 3.2 Schriftform, Beschluss jeder Genossenschaft | teilweise: Schriftform und Beschluss jeder Genossenschaft als nicht modellierte Stellen; "aufeinanderfolgend" offen |
| 4.1 Schlüssel | erledigt: `p10/abs2`, `p1/abs2` nicht doppelt; `stellen` ohne Warnung außer einem Satz |
| 4.2 Kopf, Zählweise, Fehlbetrag-Stichtag, Beispiel `ueberschuss` | teilweise: COVID-Absatz umformuliert; Zählweise steht im Docstring von `monatsfristEnde`, nicht im Kopf; Stichtag-Bedeutung und Beispiel `ueberschuss` offen |
