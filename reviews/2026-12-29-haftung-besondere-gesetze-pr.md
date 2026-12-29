# Prüfung: Haftung nach besonderen Gesetzen (OrgHG, RHPG, LuftEG), 29. 12. 2026

Gegen die lokalen Gesetzestexte geprüft, ohne Lean-Lauf und ohne RIS-Abruf. Zeilen = Zeilen der neuen Dateien.
Die RHPG-Rechtssätze (RS0072317, RS0072362, RS0072382, RS0072323, RS0072329, RS0072378) liegen nicht lokal vor: **nicht geprüft**.

## Funde

1. **Klasse 1**, `uebergabe.json`, `befund` (geht auf die Seite „Befunde“): „sperrt nur ein Widerspruch innerhalb von zwei Wochen ab Zustellung die Aufrechnung“. § 6 Abs 1: „ist nur zulässig, wenn … nicht widersprochen wird“ ist eine notwendige Bedingung; auch anderes kann die Aufrechnung hindern, und Abs 2 nimmt die Aufrechnung auf Grund eines rechtskräftigen Urteils aus. Fix: „Ein Widerspruch … innerhalb von zwei Wochen ab Zustellung macht die Aufrechnung nach § 6 Abs 1 unzulässig (nicht bei rechtskräftiger gerichtlicher Entscheidung).“
2. **Klasse 2**, `UEBERSICHT.md`, Zeile OrgHG § 5: „aus einer vorsätzlichen Straftat“. § 5 Satz 2 verlangt eine Tat, „die nur vorsätzlich begangen werden kann und mit mehr als einjähriger Freiheitsstrafe bedroht ist“. Fix: diese Bedingung ergänzen.
3. **Klasse 2**, `UEBERSICHT.md`, Zeile OrgHG § 7: „Klage nach drei Monaten ab Zustellung“. Nach Satz 3 kann schon bei Verweigerung „innerhalb dieser Frist“ geklagt werden. Fix: „ohne Antwort nach drei Monaten; bei Verweigerung schon früher“.
4. **Klasse 2**, `UEBERSICHT.md`, Zeilen RHPG § 7b und LuftEG § 3: Es fehlen die Ausnahme „gelten nicht für die Beschädigung von Grundstücken“ (§ 7b Abs 3) und die zweite Grenze, der festgestellte Einnahmenausfall (§ 3 Satz 1). Fix: beides ergänzen.
5. **Klasse 2**, `Fragen/HaftungBesondereGesetze.lean:30-33`, `frage_aufrechnung_widerspruch`: Die Frage lautet „Kann der Bund sein Organ mit einem Anspruch aufrechnen …“, die Antwort „Nein“. § 6 Abs 1 erfasst nur Ansprüche „nach diesem Bundesgesetz“ gegen „Ansprüche auf Geldleistungen, die dem Haftpflichtigen aus seiner Eigenschaft als Organ … zustehen“. Für andere Forderungen sagt die Bestimmung nichts. Fix: beide Einschränkungen in die Frage.
6. **Klasse 2**, `OrgHG/Haftung.lean:54-55`, Befund: „Ein Klagerecht entsteht mit dem Ablauf der Dreimonatsfrist, außer bei einer Verweigerung innerhalb der Frist.“ Bei Anerkennung entsteht keines (Satz 3 nennt nur Schweigen, Verweigerung, Widerspruch), und das Modell sagt nach dem Ablauf `offen`, nie `ja`. Fix: „Ohne Erklärung binnen drei Monaten kann nach Ablauf geklagt werden; bei Verweigerung innerhalb der Frist schon ab dieser. Das Modell sagt nach dem Ablauf ‚offen‘.“
7. **Klasse 2**, `OrgHG/Haftung.lean:187-196`, `klageWertung`: `.keineErklaerung` bleibt auch Jahre nach dem Ablauf `offen`. Die genannte Begründung (verschobenes Ende) trägt nur wenige Tage; § 7 Satz 3 sagt hier klar „kann … durch Klage … geltend machen“. Kein falsches Ja/Nein, aber die Begründung reicht weiter als der Grund. Fix: nach dem nächsten Werktag nach dem rechnerischen Ende `.ja`, oder unter „Nicht modelliert“ sagen, dass das Modell das Klagerecht nach Ablauf nie bejaht.
8. **Klasse 2**, `Fragen/…:49-52`, `frage_sachschaden_zwei`: „zwei Sachschäden“ ohne „keine Grundstücke“. Sind es Grundstücke, gilt die Grenze nicht (§ 7b Abs 3), und die Antwort ist falsch. Fix: „zwei Sachschäden an beweglichen Sachen“.
9. **Klasse 3**, `OrgHG/Haftung.lean:172-176` und `192-195`: Unmögliche Eingaben liefern ein Ergebnis (Widerspruch vor der Zustellung ergibt `.nein`; Verweigerung vor der Aufforderung ergibt `.ja`). Fix: `.offen`.
10. **Klasse 3**, `OrgHG/Haftung.lean:87-89`: Der alte Wortlaut „aus einem Verbrechen“ (`NOR12006798`) trägt im RIS selbst die Anmerkung, dass seit dem Strafrechtsanpassungsgesetz (BGBl. Nr. 422/1974) die heutige Umschreibung an seine Stelle tritt. Der Satz „verlangte … ein Verbrechen“ verschweigt das. Fix: Anmerkung nennen.
11. **Klasse 3**, `Fragen/…:33`: „die Bedingung ist dann erfüllt“. Endet die Frist an einem Wochenende, kann ein Widerspruch am Folgetag noch rechtzeitig sein (Verschiebung, laut Modul offen). Fix: „dann steht nicht fest, dass die Aufrechnung unzulässig ist“.
12. **Klasse 3**, `Fragen/…:92-95`: `frage_luftfahrt_ausfall` entfaltet nur `min` (im Satz darunter ausgewiesen, in der Frage nicht). `RHPG/Haftung.lean:53-67`: Die Spannung hat weder wörtliches Gesetzeszitat noch Rechtssatzwortlaut. `OrgHG/Haftung.lean:114`: überflüssige Zeile „Ende des Modellteils.“

## Geprüft je Gesetz

| Gesetz | Übergang/Inkrafttreten gelesen | Fristende, Frühjahr 2020 | Reichweite der Ergebnisse | Nur entfaltende Sätze |
|---|---|---|---|---|
| OrgHG | § 13, Art. 3 (1984), alte Fassung § 5: stimmig | nach dem Ende `offen`; 2020 im Kopf begründet | §§ 2, 3 nicht modelliert; Funde 5, 7 | `widerspruchstag_unerheblich`, `belehrung_unerheblich` (Zweck: Unerheblichkeit) |
| RHPG | § 9c–9g, Art. 10, 32, 41, 96: Stichtage 1. 4. 2022 und 1. 7. 1998 richtig | ebenso | Ausschluss nie „ja“; §§ 9, 9a beachtet; Fund 8 | keine als Befund verkauft |
| LuftEG | keine Übergangsbestimmungen | keine Frist | nur 11. bis 14. 9. 2001 | zwei `hoechstbetrag_…` (ausgewiesen); Fund 12 |

Zahlen und Grenzen (140 000; 1 340 000; 4/365; 2 Wochen; 3 Monate; 3, 10, 30 Jahre; und/oder in § 1a Abs 3) stimmen mit dem Wortlaut. Die Gesetzeszitate in den Köpfen stimmen mit den lokalen Texten überein. Die OrgHG-Rechtssätze sind gegen die lokalen Texte geprüft: keine Funde.

## Erledigung

* 1 bis 5 und 8: Texte berichtigt (Befund, Übersichtszeilen, zwei Fragen).
* 6 und 7: Befund neu gefasst; er sagt jetzt, dass das Modell das Klagerecht nach Ablauf ohne Erklärung nie bejaht.
* 9: Widerspruch vor der Zustellung und Verweigerung vor der Aufforderung ergeben `offen`.
* 10, 11: Anmerkung des RIS genannt, Wortlaut der Antwort geändert. 12 (Klasse 3): nur die überflüssige Zeile entfernt.

## Schlusskontrolle
**Klasse 3**, `RHPG/Haftung.lean`, „Nicht modelliert“ zu § 8 Satz 2: Die Verjährung beginnt mit dem Tod dessen, der Unterhalt zu gewähren hatte, nicht des Unterhaltsberechtigten. Text berichtigt.
